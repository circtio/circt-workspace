# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FetchTargetQueue.sv:46 (fixed configuration)
class FetchTargetQueue < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FetchTargetQueue"
  end

  input :clock
  input :reset
  output :io_enq_ready
  input :io_enq_valid
  input :io_enq_bits_pc, width: 40
  input :io_enq_bits_cfi_idx_valid
  input :io_enq_bits_cfi_idx_bits, width: 2
  input :io_enq_bits_cfi_type, width: 3
  input :io_enq_bits_cfi_is_call
  input :io_enq_bits_cfi_is_ret
  input :io_enq_bits_ras_top, width: 40
  input :io_enq_bits_mask, width: 4
  input :io_enq_bits_br_mask, width: 4
  input :io_enq_bits_ghist_old_history, width: 64
  input :io_enq_bits_ghist_current_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_taken
  input :io_enq_bits_ghist_ras_idx, width: 5
  input :io_enq_bits_bpd_meta_0, width: 120
  output :io_enq_idx, width: 4
  input :io_deq_valid
  input :io_deq_bits, width: 4
  input :io_get_ftq_pc_0_ftq_idx, width: 4
  output :io_get_ftq_pc_0_entry_cfi_idx_valid
  output :io_get_ftq_pc_0_entry_cfi_idx_bits, width: 2
  output :io_get_ftq_pc_0_entry_ras_idx, width: 5
  output :io_get_ftq_pc_0_entry_start_bank
  output :io_get_ftq_pc_0_pc, width: 40
  output :io_get_ftq_pc_0_com_pc, width: 40
  output :io_get_ftq_pc_0_next_val
  output :io_get_ftq_pc_0_next_pc, width: 40
  input :io_get_ftq_pc_1_ftq_idx, width: 4
  output :io_get_ftq_pc_1_entry_cfi_idx_bits, width: 2
  output :io_get_ftq_pc_1_entry_br_mask, width: 4
  output :io_get_ftq_pc_1_entry_cfi_is_call
  output :io_get_ftq_pc_1_entry_cfi_is_ret
  output :io_get_ftq_pc_1_entry_start_bank
  output :io_get_ftq_pc_1_ghist_old_history, width: 64
  output :io_get_ftq_pc_1_ghist_current_saw_branch_not_taken
  output :io_get_ftq_pc_1_ghist_new_saw_branch_not_taken
  output :io_get_ftq_pc_1_ghist_new_saw_branch_taken
  output :io_get_ftq_pc_1_ghist_ras_idx, width: 5
  output :io_get_ftq_pc_1_pc, width: 40
  input :io_redirect_valid
  input :io_redirect_bits, width: 4
  input :io_brupdate_b2_uop_ftq_idx, width: 4
  input :io_brupdate_b2_uop_pc_lob, width: 6
  input :io_brupdate_b2_mispredict
  input :io_brupdate_b2_taken
  output :io_bpdupdate_valid
  output :io_bpdupdate_bits_is_mispredict_update
  output :io_bpdupdate_bits_is_repair_update
  output :io_bpdupdate_bits_pc, width: 40
  output :io_bpdupdate_bits_br_mask, width: 4
  output :io_bpdupdate_bits_cfi_idx_valid
  output :io_bpdupdate_bits_cfi_idx_bits, width: 2
  output :io_bpdupdate_bits_cfi_taken
  output :io_bpdupdate_bits_cfi_mispredicted
  output :io_bpdupdate_bits_cfi_is_br
  output :io_bpdupdate_bits_cfi_is_jal
  output :io_bpdupdate_bits_ghist_old_history, width: 64
  output :io_bpdupdate_bits_target, width: 40
  output :io_bpdupdate_bits_meta_0, width: 120
  output :io_ras_update
  output :io_ras_update_idx, width: 5
  output :io_ras_update_pc, width: 40

  wire :io_enq_ready_REG
  wire :new_ghist_ras_idx, width: 5
  wire :new_ghist_new_saw_branch_taken
  wire :new_ghist_new_saw_branch_not_taken
  wire :new_ghist_old_history, width: 64
  wire :_ghist_1_R0_data, width: 72
  wire :_ghist_0_R0_data, width: 72
  wire :bpd_ptr, width: 4
  wire :deq_ptr, width: 4
  wire :enq_ptr, width: 4
  wire :pcs_0, width: 40
  wire :pcs_1, width: 40
  wire :pcs_2, width: 40
  wire :pcs_3, width: 40
  wire :pcs_4, width: 40
  wire :pcs_5, width: 40
  wire :pcs_6, width: 40
  wire :pcs_7, width: 40
  wire :pcs_8, width: 40
  wire :pcs_9, width: 40
  wire :pcs_10, width: 40
  wire :pcs_11, width: 40
  wire :pcs_12, width: 40
  wire :pcs_13, width: 40
  wire :pcs_14, width: 40
  wire :pcs_15, width: 40
  wire :ram_0_cfi_idx_valid
  wire :ram_0_cfi_idx_bits, width: 2
  wire :ram_0_cfi_taken
  wire :ram_0_cfi_mispredicted
  wire :ram_0_cfi_type, width: 3
  wire :ram_0_br_mask, width: 4
  wire :ram_0_cfi_is_call
  wire :ram_0_cfi_is_ret
  wire :ram_0_ras_top, width: 40
  wire :ram_0_ras_idx, width: 5
  wire :ram_0_start_bank
  wire :ram_1_cfi_idx_valid
  wire :ram_1_cfi_idx_bits, width: 2
  wire :ram_1_cfi_taken
  wire :ram_1_cfi_mispredicted
  wire :ram_1_cfi_type, width: 3
  wire :ram_1_br_mask, width: 4
  wire :ram_1_cfi_is_call
  wire :ram_1_cfi_is_ret
  wire :ram_1_ras_top, width: 40
  wire :ram_1_ras_idx, width: 5
  wire :ram_1_start_bank
  wire :ram_2_cfi_idx_valid
  wire :ram_2_cfi_idx_bits, width: 2
  wire :ram_2_cfi_taken
  wire :ram_2_cfi_mispredicted
  wire :ram_2_cfi_type, width: 3
  wire :ram_2_br_mask, width: 4
  wire :ram_2_cfi_is_call
  wire :ram_2_cfi_is_ret
  wire :ram_2_ras_top, width: 40
  wire :ram_2_ras_idx, width: 5
  wire :ram_2_start_bank
  wire :ram_3_cfi_idx_valid
  wire :ram_3_cfi_idx_bits, width: 2
  wire :ram_3_cfi_taken
  wire :ram_3_cfi_mispredicted
  wire :ram_3_cfi_type, width: 3
  wire :ram_3_br_mask, width: 4
  wire :ram_3_cfi_is_call
  wire :ram_3_cfi_is_ret
  wire :ram_3_ras_top, width: 40
  wire :ram_3_ras_idx, width: 5
  wire :ram_3_start_bank
  wire :ram_4_cfi_idx_valid
  wire :ram_4_cfi_idx_bits, width: 2
  wire :ram_4_cfi_taken
  wire :ram_4_cfi_mispredicted
  wire :ram_4_cfi_type, width: 3
  wire :ram_4_br_mask, width: 4
  wire :ram_4_cfi_is_call
  wire :ram_4_cfi_is_ret
  wire :ram_4_ras_top, width: 40
  wire :ram_4_ras_idx, width: 5
  wire :ram_4_start_bank
  wire :ram_5_cfi_idx_valid
  wire :ram_5_cfi_idx_bits, width: 2
  wire :ram_5_cfi_taken
  wire :ram_5_cfi_mispredicted
  wire :ram_5_cfi_type, width: 3
  wire :ram_5_br_mask, width: 4
  wire :ram_5_cfi_is_call
  wire :ram_5_cfi_is_ret
  wire :ram_5_ras_top, width: 40
  wire :ram_5_ras_idx, width: 5
  wire :ram_5_start_bank
  wire :ram_6_cfi_idx_valid
  wire :ram_6_cfi_idx_bits, width: 2
  wire :ram_6_cfi_taken
  wire :ram_6_cfi_mispredicted
  wire :ram_6_cfi_type, width: 3
  wire :ram_6_br_mask, width: 4
  wire :ram_6_cfi_is_call
  wire :ram_6_cfi_is_ret
  wire :ram_6_ras_top, width: 40
  wire :ram_6_ras_idx, width: 5
  wire :ram_6_start_bank
  wire :ram_7_cfi_idx_valid
  wire :ram_7_cfi_idx_bits, width: 2
  wire :ram_7_cfi_taken
  wire :ram_7_cfi_mispredicted
  wire :ram_7_cfi_type, width: 3
  wire :ram_7_br_mask, width: 4
  wire :ram_7_cfi_is_call
  wire :ram_7_cfi_is_ret
  wire :ram_7_ras_top, width: 40
  wire :ram_7_ras_idx, width: 5
  wire :ram_7_start_bank
  wire :ram_8_cfi_idx_valid
  wire :ram_8_cfi_idx_bits, width: 2
  wire :ram_8_cfi_taken
  wire :ram_8_cfi_mispredicted
  wire :ram_8_cfi_type, width: 3
  wire :ram_8_br_mask, width: 4
  wire :ram_8_cfi_is_call
  wire :ram_8_cfi_is_ret
  wire :ram_8_ras_top, width: 40
  wire :ram_8_ras_idx, width: 5
  wire :ram_8_start_bank
  wire :ram_9_cfi_idx_valid
  wire :ram_9_cfi_idx_bits, width: 2
  wire :ram_9_cfi_taken
  wire :ram_9_cfi_mispredicted
  wire :ram_9_cfi_type, width: 3
  wire :ram_9_br_mask, width: 4
  wire :ram_9_cfi_is_call
  wire :ram_9_cfi_is_ret
  wire :ram_9_ras_top, width: 40
  wire :ram_9_ras_idx, width: 5
  wire :ram_9_start_bank
  wire :ram_10_cfi_idx_valid
  wire :ram_10_cfi_idx_bits, width: 2
  wire :ram_10_cfi_taken
  wire :ram_10_cfi_mispredicted
  wire :ram_10_cfi_type, width: 3
  wire :ram_10_br_mask, width: 4
  wire :ram_10_cfi_is_call
  wire :ram_10_cfi_is_ret
  wire :ram_10_ras_top, width: 40
  wire :ram_10_ras_idx, width: 5
  wire :ram_10_start_bank
  wire :ram_11_cfi_idx_valid
  wire :ram_11_cfi_idx_bits, width: 2
  wire :ram_11_cfi_taken
  wire :ram_11_cfi_mispredicted
  wire :ram_11_cfi_type, width: 3
  wire :ram_11_br_mask, width: 4
  wire :ram_11_cfi_is_call
  wire :ram_11_cfi_is_ret
  wire :ram_11_ras_top, width: 40
  wire :ram_11_ras_idx, width: 5
  wire :ram_11_start_bank
  wire :ram_12_cfi_idx_valid
  wire :ram_12_cfi_idx_bits, width: 2
  wire :ram_12_cfi_taken
  wire :ram_12_cfi_mispredicted
  wire :ram_12_cfi_type, width: 3
  wire :ram_12_br_mask, width: 4
  wire :ram_12_cfi_is_call
  wire :ram_12_cfi_is_ret
  wire :ram_12_ras_top, width: 40
  wire :ram_12_ras_idx, width: 5
  wire :ram_12_start_bank
  wire :ram_13_cfi_idx_valid
  wire :ram_13_cfi_idx_bits, width: 2
  wire :ram_13_cfi_taken
  wire :ram_13_cfi_mispredicted
  wire :ram_13_cfi_type, width: 3
  wire :ram_13_br_mask, width: 4
  wire :ram_13_cfi_is_call
  wire :ram_13_cfi_is_ret
  wire :ram_13_ras_top, width: 40
  wire :ram_13_ras_idx, width: 5
  wire :ram_13_start_bank
  wire :ram_14_cfi_idx_valid
  wire :ram_14_cfi_idx_bits, width: 2
  wire :ram_14_cfi_taken
  wire :ram_14_cfi_mispredicted
  wire :ram_14_cfi_type, width: 3
  wire :ram_14_br_mask, width: 4
  wire :ram_14_cfi_is_call
  wire :ram_14_cfi_is_ret
  wire :ram_14_ras_top, width: 40
  wire :ram_14_ras_idx, width: 5
  wire :ram_14_start_bank
  wire :ram_15_cfi_idx_valid
  wire :ram_15_cfi_idx_bits, width: 2
  wire :ram_15_cfi_taken
  wire :ram_15_cfi_mispredicted
  wire :ram_15_cfi_type, width: 3
  wire :ram_15_br_mask, width: 4
  wire :ram_15_cfi_is_call
  wire :ram_15_cfi_is_ret
  wire :ram_15_ras_top, width: 40
  wire :ram_15_ras_idx, width: 5
  wire :ram_15_start_bank
  wire :_GEN, width: 72
  wire :do_enq
  wire :prev_ghist_old_history, width: 64
  wire :prev_ghist_current_saw_branch_not_taken
  wire :prev_ghist_ras_idx, width: 5
  wire :prev_entry_cfi_idx_valid
  wire :prev_entry_cfi_idx_bits, width: 2
  wire :prev_entry_cfi_taken
  wire :prev_entry_br_mask, width: 4
  wire :prev_entry_cfi_is_call
  wire :prev_entry_cfi_is_ret
  wire :_GEN_0, width: 4
  wire :_new_ghist_T, width: 4
  wire :new_ghist_cfi_idx_oh, width: 4
  wire :_GEN_1, width: 3
  wire :_GEN_2, width: 2
  wire :_new_ghist_new_history_old_history_T
  wire :_new_ghist_new_history_old_history_T_6, width: 64
  wire :_new_ghist_new_history_ras_idx_T
  wire :_new_ghist_new_history_ras_idx_T_1, width: 5
  wire :_new_ghist_new_history_ras_idx_T_4
  wire :_new_ghist_new_history_ras_idx_T_5, width: 5
  wire :first_empty
  wire :io_ras_update_REG
  wire :io_ras_update_pc_REG, width: 40
  wire :io_ras_update_idx_REG, width: 5
  wire :bpd_update_mispredict
  wire :bpd_update_repair
  wire :bpd_repair_idx, width: 4
  wire :bpd_end_idx, width: 4
  wire :bpd_repair_pc, width: 40
  wire :bpd_idx, width: 4
  wire :bpd_entry_cfi_idx_valid
  wire :bpd_entry_cfi_idx_bits, width: 2
  wire :bpd_entry_cfi_taken
  wire :bpd_entry_cfi_mispredicted
  wire :bpd_entry_cfi_type, width: 3
  wire :bpd_entry_br_mask, width: 4
  wire :bpd_pc, width: 40
  wire :bpd_target, width: 40
  wire :REG
  wire :bpd_repair_idx_REG, width: 4
  wire :bpd_end_idx_REG, width: 4
  wire :REG_1
  wire :do_commit_update_REG
  wire :REG_2
  wire :io_bpdupdate_valid_REG
  wire :io_bpdupdate_bits_is_mispredict_update_REG
  wire :io_bpdupdate_bits_is_repair_update_REG
  wire :_GEN_3, width: 4
  wire :_io_bpdupdate_bits_br_mask_T_1, width: 4
  wire :_GEN_4, width: 3
  wire :_GEN_5, width: 2
  wire :_io_bpdupdate_bits_cfi_is_br_T, width: 4
  wire :REG_3
  wire :prev_entry_REG_cfi_idx_valid
  wire :prev_entry_REG_cfi_idx_bits, width: 2
  wire :prev_entry_REG_cfi_taken
  wire :prev_entry_REG_br_mask, width: 4
  wire :prev_entry_REG_cfi_is_call
  wire :prev_entry_REG_cfi_is_ret
  wire :REG_4, width: 4
  wire :ram_REG_cfi_idx_valid
  wire :ram_REG_cfi_idx_bits, width: 2
  wire :ram_REG_cfi_taken
  wire :ram_REG_cfi_mispredicted
  wire :ram_REG_cfi_type, width: 3
  wire :ram_REG_br_mask, width: 4
  wire :ram_REG_cfi_is_call
  wire :ram_REG_cfi_is_ret
  wire :ram_REG_ras_top, width: 40
  wire :ram_REG_ras_idx, width: 5
  wire :ram_REG_start_bank
  wire :io_get_ftq_pc_0_entry_REG_cfi_idx_valid
  wire :io_get_ftq_pc_0_entry_REG_cfi_idx_bits, width: 2
  wire :io_get_ftq_pc_0_entry_REG_ras_idx, width: 5
  wire :io_get_ftq_pc_0_entry_REG_start_bank
  wire :io_get_ftq_pc_0_pc_REG, width: 40
  wire :io_get_ftq_pc_0_next_pc_REG, width: 40
  wire :io_get_ftq_pc_0_next_val_REG
  wire :io_get_ftq_pc_0_com_pc_REG, width: 40
  wire :io_get_ftq_pc_1_entry_REG_cfi_idx_bits, width: 2
  wire :io_get_ftq_pc_1_entry_REG_br_mask, width: 4
  wire :io_get_ftq_pc_1_entry_REG_cfi_is_call
  wire :io_get_ftq_pc_1_entry_REG_cfi_is_ret
  wire :io_get_ftq_pc_1_entry_REG_start_bank
  wire :io_get_ftq_pc_1_pc_REG, width: 40
  wire :_enq_ptr_T, width: 4
  wire :_GEN_6
  wire :_GEN_7
  wire :_GEN_8
  wire :_GEN_9
  wire :_GEN_10
  wire :_GEN_11
  wire :_GEN_12
  wire :_GEN_13
  wire :_GEN_14
  wire :_GEN_15
  wire :_GEN_16
  wire :_GEN_17
  wire :_GEN_18
  wire :_GEN_19
  wire :_GEN_20
  wire :_GEN_21
  wire :new_entry_br_mask, width: 4
  wire :_GEN_22, width: 16
  wire :_GEN_23, width: 32
  wire :_GEN_24, width: 16
  wire :_GEN_25, width: 16
  wire :_GEN_26, width: 48
  wire :_GEN_27, width: 64
  wire :_GEN_28, width: 640
  wire :_GEN_29
  wire :_bpd_repair_idx_T_6, width: 4
  wire :_bpd_ptr_T, width: 4
  wire :do_commit_update
  wire :_GEN_30, width: 16
  wire :_GEN_31, width: 16
  wire :_GEN_32, width: 640
  wire :_GEN_33, width: 80
  wire :_GEN_34, width: 16
  wire :_GEN_35
  wire :redirect_new_entry_cfi_idx_valid
  wire :redirect_new_entry_cfi_idx_bits, width: 2
  wire :redirect_new_entry_cfi_taken
  wire :_GEN_36
  wire :redirect_new_entry_cfi_is_call
  wire :redirect_new_entry_cfi_is_ret
  wire :_GEN_37
  wire :_GEN_38
  wire :_GEN_39
  wire :_GEN_40
  wire :_GEN_41
  wire :_GEN_42
  wire :_GEN_43
  wire :_GEN_44
  wire :_GEN_45
  wire :_GEN_46
  wire :_GEN_47
  wire :_GEN_48
  wire :_GEN_49
  wire :_GEN_50
  wire :_GEN_51
  wire :_GEN_52
  wire :_next_idx_T, width: 4
  wire :next_is_enq

  instance :meta_0, Meta00
  port :bpd_idx => [:meta_0, :R0_addr]
  port :clock => [:meta_0, :R0_clk]
  port [:meta_0, :R0_data] => :io_bpdupdate_bits_meta_0
  port :enq_ptr => [:meta_0, :W0_addr]
  port :do_enq => [:meta_0, :W0_en]
  port :clock => [:meta_0, :W0_clk]
  port :io_enq_bits_bpd_meta_0 => [:meta_0, :W0_data]

  instance :ghist_0, Ghist0
  port :bpd_idx => [:ghist_0, :R0_addr]
  port :clock => [:ghist_0, :R0_clk]
  port [:ghist_0, :R0_data] => :_ghist_0_R0_data
  port :enq_ptr => [:ghist_0, :W0_addr]
  port :do_enq => [:ghist_0, :W0_en]
  port :clock => [:ghist_0, :W0_clk]
  port :_GEN => [:ghist_0, :W0_data]

  instance :ghist_1, Ghist1
  port :io_get_ftq_pc_1_ftq_idx => [:ghist_1, :R0_addr]
  port :clock => [:ghist_1, :R0_clk]
  port [:ghist_1, :R0_data] => :_ghist_1_R0_data
  port :enq_ptr => [:ghist_1, :W0_addr]
  port :do_enq => [:ghist_1, :W0_en]
  port :clock => [:ghist_1, :W0_clk]
  port :_GEN => [:ghist_1, :W0_data]

  sequential clock: :clock do
    bpd_ptr <= mux(reset, lit(0, width: 4), mux(do_commit_update, _bpd_ptr_T, bpd_ptr))
    deq_ptr <= mux(reset, lit(0, width: 4), mux(io_deq_valid, io_deq_bits, deq_ptr))
    _enq_ptr_1 = mux(io_redirect_valid, (io_redirect_bits + lit(1, width: 4)).resize(4), mux(do_enq, _enq_ptr_T, enq_ptr))
    enq_ptr <= mux(reset, lit(1, width: 4), _enq_ptr_1)
    _prev_ghist_old_history_2 = mux(io_enq_bits_ghist_current_saw_branch_not_taken, io_enq_bits_ghist_old_history, _new_ghist_new_history_old_history_T_6)
    _prev_ghist_old_history_3 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, _prev_ghist_old_history_2, prev_ghist_old_history), _ghist_0_R0_data[63..0])
    prev_ghist_old_history <= mux(reset, lit(0, width: 64), _prev_ghist_old_history_3)
    _prev_ghist_current_saw_branch_not_taken_4 = mux(do_enq, io_enq_bits_ghist_current_saw_branch_not_taken, prev_ghist_current_saw_branch_not_taken)
    _prev_ghist_current_saw_branch_not_taken_5 = mux((io_redirect_valid | (~self.REG_3)), _prev_ghist_current_saw_branch_not_taken_4, _ghist_0_R0_data[64])
    prev_ghist_current_saw_branch_not_taken <= mux(reset, lit(0, width: 1), _prev_ghist_current_saw_branch_not_taken_5)
    _prev_ghist_ras_idx_6 = mux(_new_ghist_new_history_ras_idx_T, _new_ghist_new_history_ras_idx_T_1, mux(_new_ghist_new_history_ras_idx_T_4, _new_ghist_new_history_ras_idx_T_5, prev_ghist_ras_idx))
    _prev_ghist_ras_idx_7 = mux(io_enq_bits_ghist_current_saw_branch_not_taken, io_enq_bits_ghist_ras_idx, _prev_ghist_ras_idx_6)
    _prev_ghist_ras_idx_8 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, _prev_ghist_ras_idx_7, prev_ghist_ras_idx), _ghist_0_R0_data[71..67])
    prev_ghist_ras_idx <= mux(reset, lit(0, width: 5), _prev_ghist_ras_idx_8)
    _prev_entry_cfi_idx_valid_9 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, io_enq_bits_cfi_idx_valid, prev_entry_cfi_idx_valid), prev_entry_REG_cfi_idx_valid)
    prev_entry_cfi_idx_valid <= mux(reset, lit(0, width: 1), _prev_entry_cfi_idx_valid_9)
    _prev_entry_cfi_idx_bits_10 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, io_enq_bits_cfi_idx_bits, prev_entry_cfi_idx_bits), prev_entry_REG_cfi_idx_bits)
    prev_entry_cfi_idx_bits <= mux(reset, lit(0, width: 2), _prev_entry_cfi_idx_bits_10)
    _prev_entry_cfi_taken_11 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, io_enq_bits_cfi_idx_valid, prev_entry_cfi_taken), prev_entry_REG_cfi_taken)
    prev_entry_cfi_taken <= mux(reset, lit(0, width: 1), _prev_entry_cfi_taken_11)
    _prev_entry_br_mask_12 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, new_entry_br_mask, prev_entry_br_mask), prev_entry_REG_br_mask)
    prev_entry_br_mask <= mux(reset, lit(0, width: 4), _prev_entry_br_mask_12)
    _prev_entry_cfi_is_call_13 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, io_enq_bits_cfi_is_call, prev_entry_cfi_is_call), prev_entry_REG_cfi_is_call)
    prev_entry_cfi_is_call <= mux(reset, lit(0, width: 1), _prev_entry_cfi_is_call_13)
    _prev_entry_cfi_is_ret_14 = mux((io_redirect_valid | (~self.REG_3)), mux(do_enq, io_enq_bits_cfi_is_ret, prev_entry_cfi_is_ret), prev_entry_REG_cfi_is_ret)
    prev_entry_cfi_is_ret <= mux(reset, lit(0, width: 1), _prev_entry_cfi_is_ret_14)
    first_empty <= mux(reset, lit(1, width: 1), ((~self.REG_2) & first_empty))
    bpd_update_mispredict <= mux(reset, lit(0, width: 1), ((~io_redirect_valid) & self.REG))
    _bpd_update_repair_15 = (_GEN_29 | (~(bpd_update_repair & ((_bpd_repair_idx_T_6 == bpd_end_idx) | (bpd_pc == bpd_repair_pc)))))
    _bpd_update_repair_16 = mux(self.REG, bpd_update_repair, (bpd_update_mispredict | (_bpd_update_repair_15 & bpd_update_repair)))
    bpd_update_repair <= mux(reset, lit(0, width: 1), ((~io_redirect_valid) & _bpd_update_repair_16))
    pcs_0 <= mux(_GEN_6, io_enq_bits_pc, pcs_0)
    pcs_1 <= mux(_GEN_7, io_enq_bits_pc, pcs_1)
    pcs_2 <= mux(_GEN_8, io_enq_bits_pc, pcs_2)
    pcs_3 <= mux(_GEN_9, io_enq_bits_pc, pcs_3)
    pcs_4 <= mux(_GEN_10, io_enq_bits_pc, pcs_4)
    pcs_5 <= mux(_GEN_11, io_enq_bits_pc, pcs_5)
    pcs_6 <= mux(_GEN_12, io_enq_bits_pc, pcs_6)
    pcs_7 <= mux(_GEN_13, io_enq_bits_pc, pcs_7)
    pcs_8 <= mux(_GEN_14, io_enq_bits_pc, pcs_8)
    pcs_9 <= mux(_GEN_15, io_enq_bits_pc, pcs_9)
    pcs_10 <= mux(_GEN_16, io_enq_bits_pc, pcs_10)
    pcs_11 <= mux(_GEN_17, io_enq_bits_pc, pcs_11)
    pcs_12 <= mux(_GEN_18, io_enq_bits_pc, pcs_12)
    pcs_13 <= mux(_GEN_19, io_enq_bits_pc, pcs_13)
    pcs_14 <= mux(_GEN_20, io_enq_bits_pc, pcs_14)
    pcs_15 <= mux(_GEN_21, io_enq_bits_pc, pcs_15)
    ram_0_cfi_idx_valid <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_cfi_idx_valid, ram_0_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_0_cfi_idx_bits <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_cfi_idx_bits, ram_0_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_0_cfi_taken <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_cfi_idx_valid, ram_0_cfi_taken), ram_REG_cfi_taken)
    ram_0_cfi_mispredicted <= mux(_GEN_37, ((~_GEN_6) & ram_0_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_0_cfi_type <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_cfi_type, ram_0_cfi_type), ram_REG_cfi_type)
    ram_0_br_mask <= mux(_GEN_37, mux(_GEN_6, new_entry_br_mask, ram_0_br_mask), ram_REG_br_mask)
    ram_0_cfi_is_call <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_cfi_is_call, ram_0_cfi_is_call), ram_REG_cfi_is_call)
    ram_0_cfi_is_ret <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_cfi_is_ret, ram_0_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_0_ras_top <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_ras_top, ram_0_ras_top), ram_REG_ras_top)
    ram_0_ras_idx <= mux(_GEN_37, mux(_GEN_6, io_enq_bits_ghist_ras_idx, ram_0_ras_idx), ram_REG_ras_idx)
    ram_0_start_bank <= mux(_GEN_37, ((~_GEN_6) & ram_0_start_bank), ram_REG_start_bank)
    ram_1_cfi_idx_valid <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_cfi_idx_valid, ram_1_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_1_cfi_idx_bits <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_cfi_idx_bits, ram_1_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_1_cfi_taken <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_cfi_idx_valid, ram_1_cfi_taken), ram_REG_cfi_taken)
    ram_1_cfi_mispredicted <= mux(_GEN_38, ((~_GEN_7) & ram_1_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_1_cfi_type <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_cfi_type, ram_1_cfi_type), ram_REG_cfi_type)
    ram_1_br_mask <= mux(_GEN_38, mux(_GEN_7, new_entry_br_mask, ram_1_br_mask), ram_REG_br_mask)
    ram_1_cfi_is_call <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_cfi_is_call, ram_1_cfi_is_call), ram_REG_cfi_is_call)
    ram_1_cfi_is_ret <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_cfi_is_ret, ram_1_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_1_ras_top <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_ras_top, ram_1_ras_top), ram_REG_ras_top)
    ram_1_ras_idx <= mux(_GEN_38, mux(_GEN_7, io_enq_bits_ghist_ras_idx, ram_1_ras_idx), ram_REG_ras_idx)
    ram_1_start_bank <= mux(_GEN_38, ((~_GEN_7) & ram_1_start_bank), ram_REG_start_bank)
    ram_2_cfi_idx_valid <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_cfi_idx_valid, ram_2_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_2_cfi_idx_bits <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_cfi_idx_bits, ram_2_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_2_cfi_taken <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_cfi_idx_valid, ram_2_cfi_taken), ram_REG_cfi_taken)
    ram_2_cfi_mispredicted <= mux(_GEN_39, ((~_GEN_8) & ram_2_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_2_cfi_type <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_cfi_type, ram_2_cfi_type), ram_REG_cfi_type)
    ram_2_br_mask <= mux(_GEN_39, mux(_GEN_8, new_entry_br_mask, ram_2_br_mask), ram_REG_br_mask)
    ram_2_cfi_is_call <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_cfi_is_call, ram_2_cfi_is_call), ram_REG_cfi_is_call)
    ram_2_cfi_is_ret <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_cfi_is_ret, ram_2_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_2_ras_top <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_ras_top, ram_2_ras_top), ram_REG_ras_top)
    ram_2_ras_idx <= mux(_GEN_39, mux(_GEN_8, io_enq_bits_ghist_ras_idx, ram_2_ras_idx), ram_REG_ras_idx)
    ram_2_start_bank <= mux(_GEN_39, ((~_GEN_8) & ram_2_start_bank), ram_REG_start_bank)
    ram_3_cfi_idx_valid <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_cfi_idx_valid, ram_3_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_3_cfi_idx_bits <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_cfi_idx_bits, ram_3_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_3_cfi_taken <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_cfi_idx_valid, ram_3_cfi_taken), ram_REG_cfi_taken)
    ram_3_cfi_mispredicted <= mux(_GEN_40, ((~_GEN_9) & ram_3_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_3_cfi_type <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_cfi_type, ram_3_cfi_type), ram_REG_cfi_type)
    ram_3_br_mask <= mux(_GEN_40, mux(_GEN_9, new_entry_br_mask, ram_3_br_mask), ram_REG_br_mask)
    ram_3_cfi_is_call <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_cfi_is_call, ram_3_cfi_is_call), ram_REG_cfi_is_call)
    ram_3_cfi_is_ret <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_cfi_is_ret, ram_3_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_3_ras_top <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_ras_top, ram_3_ras_top), ram_REG_ras_top)
    ram_3_ras_idx <= mux(_GEN_40, mux(_GEN_9, io_enq_bits_ghist_ras_idx, ram_3_ras_idx), ram_REG_ras_idx)
    ram_3_start_bank <= mux(_GEN_40, ((~_GEN_9) & ram_3_start_bank), ram_REG_start_bank)
    ram_4_cfi_idx_valid <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_cfi_idx_valid, ram_4_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_4_cfi_idx_bits <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_cfi_idx_bits, ram_4_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_4_cfi_taken <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_cfi_idx_valid, ram_4_cfi_taken), ram_REG_cfi_taken)
    ram_4_cfi_mispredicted <= mux(_GEN_41, ((~_GEN_10) & ram_4_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_4_cfi_type <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_cfi_type, ram_4_cfi_type), ram_REG_cfi_type)
    ram_4_br_mask <= mux(_GEN_41, mux(_GEN_10, new_entry_br_mask, ram_4_br_mask), ram_REG_br_mask)
    ram_4_cfi_is_call <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_cfi_is_call, ram_4_cfi_is_call), ram_REG_cfi_is_call)
    ram_4_cfi_is_ret <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_cfi_is_ret, ram_4_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_4_ras_top <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_ras_top, ram_4_ras_top), ram_REG_ras_top)
    ram_4_ras_idx <= mux(_GEN_41, mux(_GEN_10, io_enq_bits_ghist_ras_idx, ram_4_ras_idx), ram_REG_ras_idx)
    ram_4_start_bank <= mux(_GEN_41, ((~_GEN_10) & ram_4_start_bank), ram_REG_start_bank)
    ram_5_cfi_idx_valid <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_cfi_idx_valid, ram_5_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_5_cfi_idx_bits <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_cfi_idx_bits, ram_5_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_5_cfi_taken <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_cfi_idx_valid, ram_5_cfi_taken), ram_REG_cfi_taken)
    ram_5_cfi_mispredicted <= mux(_GEN_42, ((~_GEN_11) & ram_5_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_5_cfi_type <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_cfi_type, ram_5_cfi_type), ram_REG_cfi_type)
    ram_5_br_mask <= mux(_GEN_42, mux(_GEN_11, new_entry_br_mask, ram_5_br_mask), ram_REG_br_mask)
    ram_5_cfi_is_call <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_cfi_is_call, ram_5_cfi_is_call), ram_REG_cfi_is_call)
    ram_5_cfi_is_ret <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_cfi_is_ret, ram_5_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_5_ras_top <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_ras_top, ram_5_ras_top), ram_REG_ras_top)
    ram_5_ras_idx <= mux(_GEN_42, mux(_GEN_11, io_enq_bits_ghist_ras_idx, ram_5_ras_idx), ram_REG_ras_idx)
    ram_5_start_bank <= mux(_GEN_42, ((~_GEN_11) & ram_5_start_bank), ram_REG_start_bank)
    ram_6_cfi_idx_valid <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_cfi_idx_valid, ram_6_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_6_cfi_idx_bits <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_cfi_idx_bits, ram_6_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_6_cfi_taken <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_cfi_idx_valid, ram_6_cfi_taken), ram_REG_cfi_taken)
    ram_6_cfi_mispredicted <= mux(_GEN_43, ((~_GEN_12) & ram_6_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_6_cfi_type <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_cfi_type, ram_6_cfi_type), ram_REG_cfi_type)
    ram_6_br_mask <= mux(_GEN_43, mux(_GEN_12, new_entry_br_mask, ram_6_br_mask), ram_REG_br_mask)
    ram_6_cfi_is_call <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_cfi_is_call, ram_6_cfi_is_call), ram_REG_cfi_is_call)
    ram_6_cfi_is_ret <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_cfi_is_ret, ram_6_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_6_ras_top <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_ras_top, ram_6_ras_top), ram_REG_ras_top)
    ram_6_ras_idx <= mux(_GEN_43, mux(_GEN_12, io_enq_bits_ghist_ras_idx, ram_6_ras_idx), ram_REG_ras_idx)
    ram_6_start_bank <= mux(_GEN_43, ((~_GEN_12) & ram_6_start_bank), ram_REG_start_bank)
    ram_7_cfi_idx_valid <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_cfi_idx_valid, ram_7_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_7_cfi_idx_bits <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_cfi_idx_bits, ram_7_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_7_cfi_taken <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_cfi_idx_valid, ram_7_cfi_taken), ram_REG_cfi_taken)
    ram_7_cfi_mispredicted <= mux(_GEN_44, ((~_GEN_13) & ram_7_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_7_cfi_type <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_cfi_type, ram_7_cfi_type), ram_REG_cfi_type)
    ram_7_br_mask <= mux(_GEN_44, mux(_GEN_13, new_entry_br_mask, ram_7_br_mask), ram_REG_br_mask)
    ram_7_cfi_is_call <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_cfi_is_call, ram_7_cfi_is_call), ram_REG_cfi_is_call)
    ram_7_cfi_is_ret <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_cfi_is_ret, ram_7_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_7_ras_top <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_ras_top, ram_7_ras_top), ram_REG_ras_top)
    ram_7_ras_idx <= mux(_GEN_44, mux(_GEN_13, io_enq_bits_ghist_ras_idx, ram_7_ras_idx), ram_REG_ras_idx)
    ram_7_start_bank <= mux(_GEN_44, ((~_GEN_13) & ram_7_start_bank), ram_REG_start_bank)
    ram_8_cfi_idx_valid <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_cfi_idx_valid, ram_8_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_8_cfi_idx_bits <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_cfi_idx_bits, ram_8_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_8_cfi_taken <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_cfi_idx_valid, ram_8_cfi_taken), ram_REG_cfi_taken)
    ram_8_cfi_mispredicted <= mux(_GEN_45, ((~_GEN_14) & ram_8_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_8_cfi_type <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_cfi_type, ram_8_cfi_type), ram_REG_cfi_type)
    ram_8_br_mask <= mux(_GEN_45, mux(_GEN_14, new_entry_br_mask, ram_8_br_mask), ram_REG_br_mask)
    ram_8_cfi_is_call <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_cfi_is_call, ram_8_cfi_is_call), ram_REG_cfi_is_call)
    ram_8_cfi_is_ret <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_cfi_is_ret, ram_8_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_8_ras_top <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_ras_top, ram_8_ras_top), ram_REG_ras_top)
    ram_8_ras_idx <= mux(_GEN_45, mux(_GEN_14, io_enq_bits_ghist_ras_idx, ram_8_ras_idx), ram_REG_ras_idx)
    ram_8_start_bank <= mux(_GEN_45, ((~_GEN_14) & ram_8_start_bank), ram_REG_start_bank)
    ram_9_cfi_idx_valid <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_cfi_idx_valid, ram_9_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_9_cfi_idx_bits <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_cfi_idx_bits, ram_9_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_9_cfi_taken <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_cfi_idx_valid, ram_9_cfi_taken), ram_REG_cfi_taken)
    ram_9_cfi_mispredicted <= mux(_GEN_46, ((~_GEN_15) & ram_9_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_9_cfi_type <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_cfi_type, ram_9_cfi_type), ram_REG_cfi_type)
    ram_9_br_mask <= mux(_GEN_46, mux(_GEN_15, new_entry_br_mask, ram_9_br_mask), ram_REG_br_mask)
    ram_9_cfi_is_call <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_cfi_is_call, ram_9_cfi_is_call), ram_REG_cfi_is_call)
    ram_9_cfi_is_ret <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_cfi_is_ret, ram_9_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_9_ras_top <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_ras_top, ram_9_ras_top), ram_REG_ras_top)
    ram_9_ras_idx <= mux(_GEN_46, mux(_GEN_15, io_enq_bits_ghist_ras_idx, ram_9_ras_idx), ram_REG_ras_idx)
    ram_9_start_bank <= mux(_GEN_46, ((~_GEN_15) & ram_9_start_bank), ram_REG_start_bank)
    ram_10_cfi_idx_valid <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_cfi_idx_valid, ram_10_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_10_cfi_idx_bits <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_cfi_idx_bits, ram_10_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_10_cfi_taken <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_cfi_idx_valid, ram_10_cfi_taken), ram_REG_cfi_taken)
    ram_10_cfi_mispredicted <= mux(_GEN_47, ((~_GEN_16) & ram_10_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_10_cfi_type <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_cfi_type, ram_10_cfi_type), ram_REG_cfi_type)
    ram_10_br_mask <= mux(_GEN_47, mux(_GEN_16, new_entry_br_mask, ram_10_br_mask), ram_REG_br_mask)
    ram_10_cfi_is_call <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_cfi_is_call, ram_10_cfi_is_call), ram_REG_cfi_is_call)
    ram_10_cfi_is_ret <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_cfi_is_ret, ram_10_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_10_ras_top <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_ras_top, ram_10_ras_top), ram_REG_ras_top)
    ram_10_ras_idx <= mux(_GEN_47, mux(_GEN_16, io_enq_bits_ghist_ras_idx, ram_10_ras_idx), ram_REG_ras_idx)
    ram_10_start_bank <= mux(_GEN_47, ((~_GEN_16) & ram_10_start_bank), ram_REG_start_bank)
    ram_11_cfi_idx_valid <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_cfi_idx_valid, ram_11_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_11_cfi_idx_bits <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_cfi_idx_bits, ram_11_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_11_cfi_taken <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_cfi_idx_valid, ram_11_cfi_taken), ram_REG_cfi_taken)
    ram_11_cfi_mispredicted <= mux(_GEN_48, ((~_GEN_17) & ram_11_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_11_cfi_type <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_cfi_type, ram_11_cfi_type), ram_REG_cfi_type)
    ram_11_br_mask <= mux(_GEN_48, mux(_GEN_17, new_entry_br_mask, ram_11_br_mask), ram_REG_br_mask)
    ram_11_cfi_is_call <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_cfi_is_call, ram_11_cfi_is_call), ram_REG_cfi_is_call)
    ram_11_cfi_is_ret <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_cfi_is_ret, ram_11_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_11_ras_top <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_ras_top, ram_11_ras_top), ram_REG_ras_top)
    ram_11_ras_idx <= mux(_GEN_48, mux(_GEN_17, io_enq_bits_ghist_ras_idx, ram_11_ras_idx), ram_REG_ras_idx)
    ram_11_start_bank <= mux(_GEN_48, ((~_GEN_17) & ram_11_start_bank), ram_REG_start_bank)
    ram_12_cfi_idx_valid <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_cfi_idx_valid, ram_12_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_12_cfi_idx_bits <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_cfi_idx_bits, ram_12_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_12_cfi_taken <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_cfi_idx_valid, ram_12_cfi_taken), ram_REG_cfi_taken)
    ram_12_cfi_mispredicted <= mux(_GEN_49, ((~_GEN_18) & ram_12_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_12_cfi_type <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_cfi_type, ram_12_cfi_type), ram_REG_cfi_type)
    ram_12_br_mask <= mux(_GEN_49, mux(_GEN_18, new_entry_br_mask, ram_12_br_mask), ram_REG_br_mask)
    ram_12_cfi_is_call <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_cfi_is_call, ram_12_cfi_is_call), ram_REG_cfi_is_call)
    ram_12_cfi_is_ret <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_cfi_is_ret, ram_12_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_12_ras_top <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_ras_top, ram_12_ras_top), ram_REG_ras_top)
    ram_12_ras_idx <= mux(_GEN_49, mux(_GEN_18, io_enq_bits_ghist_ras_idx, ram_12_ras_idx), ram_REG_ras_idx)
    ram_12_start_bank <= mux(_GEN_49, ((~_GEN_18) & ram_12_start_bank), ram_REG_start_bank)
    ram_13_cfi_idx_valid <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_cfi_idx_valid, ram_13_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_13_cfi_idx_bits <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_cfi_idx_bits, ram_13_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_13_cfi_taken <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_cfi_idx_valid, ram_13_cfi_taken), ram_REG_cfi_taken)
    ram_13_cfi_mispredicted <= mux(_GEN_50, ((~_GEN_19) & ram_13_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_13_cfi_type <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_cfi_type, ram_13_cfi_type), ram_REG_cfi_type)
    ram_13_br_mask <= mux(_GEN_50, mux(_GEN_19, new_entry_br_mask, ram_13_br_mask), ram_REG_br_mask)
    ram_13_cfi_is_call <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_cfi_is_call, ram_13_cfi_is_call), ram_REG_cfi_is_call)
    ram_13_cfi_is_ret <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_cfi_is_ret, ram_13_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_13_ras_top <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_ras_top, ram_13_ras_top), ram_REG_ras_top)
    ram_13_ras_idx <= mux(_GEN_50, mux(_GEN_19, io_enq_bits_ghist_ras_idx, ram_13_ras_idx), ram_REG_ras_idx)
    ram_13_start_bank <= mux(_GEN_50, ((~_GEN_19) & ram_13_start_bank), ram_REG_start_bank)
    ram_14_cfi_idx_valid <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_cfi_idx_valid, ram_14_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_14_cfi_idx_bits <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_cfi_idx_bits, ram_14_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_14_cfi_taken <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_cfi_idx_valid, ram_14_cfi_taken), ram_REG_cfi_taken)
    ram_14_cfi_mispredicted <= mux(_GEN_51, ((~_GEN_20) & ram_14_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_14_cfi_type <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_cfi_type, ram_14_cfi_type), ram_REG_cfi_type)
    ram_14_br_mask <= mux(_GEN_51, mux(_GEN_20, new_entry_br_mask, ram_14_br_mask), ram_REG_br_mask)
    ram_14_cfi_is_call <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_cfi_is_call, ram_14_cfi_is_call), ram_REG_cfi_is_call)
    ram_14_cfi_is_ret <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_cfi_is_ret, ram_14_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_14_ras_top <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_ras_top, ram_14_ras_top), ram_REG_ras_top)
    ram_14_ras_idx <= mux(_GEN_51, mux(_GEN_20, io_enq_bits_ghist_ras_idx, ram_14_ras_idx), ram_REG_ras_idx)
    ram_14_start_bank <= mux(_GEN_51, ((~_GEN_20) & ram_14_start_bank), ram_REG_start_bank)
    ram_15_cfi_idx_valid <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_cfi_idx_valid, ram_15_cfi_idx_valid), ram_REG_cfi_idx_valid)
    ram_15_cfi_idx_bits <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_cfi_idx_bits, ram_15_cfi_idx_bits), ram_REG_cfi_idx_bits)
    ram_15_cfi_taken <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_cfi_idx_valid, ram_15_cfi_taken), ram_REG_cfi_taken)
    ram_15_cfi_mispredicted <= mux(_GEN_52, ((~_GEN_21) & ram_15_cfi_mispredicted), ram_REG_cfi_mispredicted)
    ram_15_cfi_type <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_cfi_type, ram_15_cfi_type), ram_REG_cfi_type)
    ram_15_br_mask <= mux(_GEN_52, mux(_GEN_21, new_entry_br_mask, ram_15_br_mask), ram_REG_br_mask)
    ram_15_cfi_is_call <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_cfi_is_call, ram_15_cfi_is_call), ram_REG_cfi_is_call)
    ram_15_cfi_is_ret <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_cfi_is_ret, ram_15_cfi_is_ret), ram_REG_cfi_is_ret)
    ram_15_ras_top <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_ras_top, ram_15_ras_top), ram_REG_ras_top)
    ram_15_ras_idx <= mux(_GEN_52, mux(_GEN_21, io_enq_bits_ghist_ras_idx, ram_15_ras_idx), ram_REG_ras_idx)
    ram_15_start_bank <= mux(_GEN_52, ((~_GEN_21) & ram_15_start_bank), ram_REG_start_bank)
    io_ras_update_REG <= io_redirect_valid
    io_ras_update_pc_REG <= mux(io_redirect_valid, (_GEN_32 >> (io_redirect_bits.resize(11) * lit(40, width: 11)).resize(11))[39..0], lit(0, width: 40))
    io_ras_update_idx_REG <= mux(io_redirect_valid, (_GEN_33 >> (io_redirect_bits.resize(8) * lit(5, width: 8)).resize(8))[4..0], lit(0, width: 5))
    _bpd_repair_idx_17 = mux(_GEN_29, (bpd_repair_idx + lit(1, width: 4)).resize(4), mux(bpd_update_repair, _bpd_repair_idx_T_6, bpd_repair_idx))
    _bpd_repair_idx_18 = mux(self.REG, bpd_repair_idx_REG, mux(bpd_update_mispredict, (bpd_repair_idx + lit(1, width: 4)).resize(4), _bpd_repair_idx_17))
    bpd_repair_idx <= mux(io_redirect_valid, bpd_repair_idx, _bpd_repair_idx_18)
    bpd_end_idx <= mux((io_redirect_valid | (~self.REG)), bpd_end_idx, bpd_end_idx_REG)
    bpd_repair_pc <= mux((((io_redirect_valid | self.REG) | bpd_update_mispredict) | (~_GEN_29)), bpd_repair_pc, bpd_pc)
    bpd_entry_cfi_idx_valid <= (_GEN_22 >> bpd_idx)[0]
    bpd_entry_cfi_idx_bits <= (_GEN_23 >> (bpd_idx.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    bpd_entry_cfi_taken <= (_GEN_24 >> bpd_idx)[0]
    bpd_entry_cfi_mispredicted <= (_GEN_25 >> bpd_idx)[0]
    bpd_entry_cfi_type <= (_GEN_26 >> (bpd_idx.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    bpd_entry_br_mask <= (_GEN_27 >> (bpd_idx.resize(7) * lit(4, width: 7)).resize(7))[3..0]
    bpd_pc <= (_GEN_28 >> (bpd_idx.resize(11) * lit(40, width: 11)).resize(11))[39..0]
    _bpd_target_19 = (_GEN_28 >> ((bpd_idx + lit(1, width: 4)).resize(4).resize(11) * lit(40, width: 11)).resize(11))
    bpd_target <= _bpd_target_19[39..0]
    self.REG <= io_brupdate_b2_mispredict
    bpd_repair_idx_REG <= io_brupdate_b2_uop_ftq_idx
    bpd_end_idx_REG <= enq_ptr
    self.REG_1 <= bpd_update_mispredict
    do_commit_update_REG <= io_redirect_valid
    self.REG_2 <= ((do_commit_update | bpd_update_repair) | bpd_update_mispredict)
    io_bpdupdate_valid_REG <= bpd_update_repair
    io_bpdupdate_bits_is_mispredict_update_REG <= bpd_update_mispredict
    io_bpdupdate_bits_is_repair_update_REG <= bpd_update_repair
    io_enq_ready_REG <= ((~(((enq_ptr + lit(2, width: 4)).resize(4) == bpd_ptr) | (_enq_ptr_T == bpd_ptr))) | do_commit_update)
    self.REG_3 <= io_redirect_valid
    prev_entry_REG_cfi_idx_valid <= redirect_new_entry_cfi_idx_valid
    prev_entry_REG_cfi_idx_bits <= redirect_new_entry_cfi_idx_bits
    prev_entry_REG_cfi_taken <= redirect_new_entry_cfi_taken
    prev_entry_REG_br_mask <= (_GEN_27 >> (io_redirect_bits.resize(7) * lit(4, width: 7)).resize(7))[3..0]
    prev_entry_REG_cfi_is_call <= redirect_new_entry_cfi_is_call
    prev_entry_REG_cfi_is_ret <= redirect_new_entry_cfi_is_ret
    self.REG_4 <= io_redirect_bits
    ram_REG_cfi_idx_valid <= redirect_new_entry_cfi_idx_valid
    ram_REG_cfi_idx_bits <= redirect_new_entry_cfi_idx_bits
    ram_REG_cfi_taken <= redirect_new_entry_cfi_taken
    ram_REG_cfi_mispredicted <= (_GEN_35 | (_GEN_25 >> io_redirect_bits)[0])
    ram_REG_cfi_type <= (_GEN_26 >> (io_redirect_bits.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    ram_REG_br_mask <= (_GEN_27 >> (io_redirect_bits.resize(7) * lit(4, width: 7)).resize(7))[3..0]
    ram_REG_cfi_is_call <= redirect_new_entry_cfi_is_call
    ram_REG_cfi_is_ret <= redirect_new_entry_cfi_is_ret
    ram_REG_ras_top <= (_GEN_32 >> (io_redirect_bits.resize(11) * lit(40, width: 11)).resize(11))[39..0]
    ram_REG_ras_idx <= (_GEN_33 >> (io_redirect_bits.resize(8) * lit(5, width: 8)).resize(8))[4..0]
    ram_REG_start_bank <= (_GEN_34 >> io_redirect_bits)[0]
    io_get_ftq_pc_0_entry_REG_cfi_idx_valid <= (_GEN_22 >> io_get_ftq_pc_0_ftq_idx)[0]
    io_get_ftq_pc_0_entry_REG_cfi_idx_bits <= (_GEN_23 >> (io_get_ftq_pc_0_ftq_idx.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_get_ftq_pc_0_entry_REG_ras_idx <= (_GEN_33 >> (io_get_ftq_pc_0_ftq_idx.resize(8) * lit(5, width: 8)).resize(8))[4..0]
    io_get_ftq_pc_0_entry_REG_start_bank <= (_GEN_34 >> io_get_ftq_pc_0_ftq_idx)[0]
    io_get_ftq_pc_0_pc_REG <= (_GEN_28 >> (io_get_ftq_pc_0_ftq_idx.resize(11) * lit(40, width: 11)).resize(11))[39..0]
    io_get_ftq_pc_0_next_pc_REG <= mux(next_is_enq, io_enq_bits_pc, (_GEN_28 >> (_next_idx_T.resize(11) * lit(40, width: 11)).resize(11))[39..0])
    io_get_ftq_pc_0_next_val_REG <= ((_next_idx_T != enq_ptr) | next_is_enq)
    _io_get_ftq_pc_0_com_pc_reg_20 = (_GEN_28 >> (mux(io_deq_valid, io_deq_bits, deq_ptr).resize(11) * lit(40, width: 11)).resize(11))
    io_get_ftq_pc_0_com_pc_REG <= _io_get_ftq_pc_0_com_pc_reg_20[39..0]
    io_get_ftq_pc_1_entry_REG_cfi_idx_bits <= (_GEN_23 >> (io_get_ftq_pc_1_ftq_idx.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_get_ftq_pc_1_entry_REG_br_mask <= (_GEN_27 >> (io_get_ftq_pc_1_ftq_idx.resize(7) * lit(4, width: 7)).resize(7))[3..0]
    io_get_ftq_pc_1_entry_REG_cfi_is_call <= (_GEN_30 >> io_get_ftq_pc_1_ftq_idx)[0]
    io_get_ftq_pc_1_entry_REG_cfi_is_ret <= (_GEN_31 >> io_get_ftq_pc_1_ftq_idx)[0]
    io_get_ftq_pc_1_entry_REG_start_bank <= (_GEN_34 >> io_get_ftq_pc_1_ftq_idx)[0]
    io_get_ftq_pc_1_pc_REG <= (_GEN_28 >> (io_get_ftq_pc_1_ftq_idx.resize(11) * lit(40, width: 11)).resize(11))[39..0]
  end

  behavior do
    _GEN <= cat(
      new_ghist_ras_idx, new_ghist_new_saw_branch_taken, new_ghist_new_saw_branch_not_taken,
      io_enq_bits_ghist_current_saw_branch_not_taken, new_ghist_old_history
    )
    do_enq <= (io_enq_ready_REG & io_enq_valid)
    _GEN_0 <= cat(lit(0, width: 2), prev_entry_cfi_idx_bits)
    _new_ghist_T <= (prev_entry_br_mask >> _GEN_0)
    new_ghist_cfi_idx_oh <= (lit(1, width: 4) << _GEN_0)
    _GEN_1 <= (new_ghist_cfi_idx_oh[2..0] | new_ghist_cfi_idx_oh[3..1])
    _GEN_2 <= (_GEN_1[1..0] | new_ghist_cfi_idx_oh[3..2])
    _new_ghist_new_history_old_history_T <= (_new_ghist_T[0] & prev_entry_cfi_taken)
    __new_ghist_new_history_old_history_t_6_21 = cat(
      reduce_and(prev_entry_cfi_idx_bits), _GEN_1[2], _GEN_2[1],
      (_GEN_2[0] | reduce_and(prev_entry_cfi_idx_bits))
    )
    __new_ghist_new_history_old_history_t_6_22 = (__new_ghist_new_history_old_history_t_6_21 & (~mux(_new_ghist_new_history_old_history_T, new_ghist_cfi_idx_oh, lit(0, width: 4))))
    __new_ghist_new_history_old_history_t_6_23 = (prev_entry_br_mask & mux(prev_entry_cfi_idx_valid, __new_ghist_new_history_old_history_t_6_22, lit(15, width: 4)))
    __new_ghist_new_history_old_history_t_6_24 = (reduce_or(__new_ghist_new_history_old_history_t_6_23) | prev_ghist_current_saw_branch_not_taken)
    __new_ghist_new_history_old_history_t_6_25 = mux(__new_ghist_new_history_old_history_t_6_24, cat(prev_ghist_old_history[62..0], lit(0, width: 1)), prev_ghist_old_history)
    _new_ghist_new_history_old_history_T_6 <= mux((_new_ghist_new_history_old_history_T & prev_entry_cfi_idx_valid), cat(prev_ghist_old_history[62..0], lit(1, width: 1)), __new_ghist_new_history_old_history_t_6_25)
    _new_ghist_new_history_ras_idx_T <= (prev_entry_cfi_idx_valid & prev_entry_cfi_is_call)
    _new_ghist_new_history_ras_idx_T_1 <= (prev_ghist_ras_idx + lit(1, width: 5)).resize(5)
    _new_ghist_new_history_ras_idx_T_4 <= (prev_entry_cfi_idx_valid & prev_entry_cfi_is_ret)
    _new_ghist_new_history_ras_idx_T_5 <= (prev_ghist_ras_idx - lit(1, width: 5))
    new_ghist_old_history <= mux(io_enq_bits_ghist_current_saw_branch_not_taken, io_enq_bits_ghist_old_history, _new_ghist_new_history_old_history_T_6)
    new_ghist_new_saw_branch_not_taken <= (io_enq_bits_ghist_current_saw_branch_not_taken & io_enq_bits_ghist_new_saw_branch_not_taken)
    new_ghist_new_saw_branch_taken <= (io_enq_bits_ghist_current_saw_branch_not_taken & io_enq_bits_ghist_new_saw_branch_taken)
    _new_ghist_ras_idx_26 = mux(_new_ghist_new_history_ras_idx_T, _new_ghist_new_history_ras_idx_T_1, mux(_new_ghist_new_history_ras_idx_T_4, _new_ghist_new_history_ras_idx_T_5, prev_ghist_ras_idx))
    new_ghist_ras_idx <= mux(io_enq_bits_ghist_current_saw_branch_not_taken, io_enq_bits_ghist_ras_idx, _new_ghist_ras_idx_26)
    bpd_idx <= mux(io_redirect_valid, io_redirect_bits, mux((bpd_update_repair | bpd_update_mispredict), bpd_repair_idx, bpd_ptr))
    _GEN_3 <= cat(lit(0, width: 2), bpd_entry_cfi_idx_bits)
    _io_bpdupdate_bits_br_mask_T_1 <= (lit(1, width: 4) << _GEN_3)
    _GEN_4 <= (_io_bpdupdate_bits_br_mask_T_1[2..0] | _io_bpdupdate_bits_br_mask_T_1[3..1])
    _GEN_5 <= (_GEN_4[1..0] | _io_bpdupdate_bits_br_mask_T_1[3..2])
    _io_bpdupdate_bits_cfi_is_br_T <= (bpd_entry_br_mask >> _GEN_3)
    _enq_ptr_T <= (enq_ptr + lit(1, width: 4)).resize(4)
    _GEN_6 <= (do_enq & (enq_ptr == lit(0, width: 4)))
    _GEN_7 <= (do_enq & (enq_ptr == lit(1, width: 4)))
    _GEN_8 <= (do_enq & (enq_ptr == lit(2, width: 4)))
    _GEN_9 <= (do_enq & (enq_ptr == lit(3, width: 4)))
    _GEN_10 <= (do_enq & (enq_ptr == lit(4, width: 4)))
    _GEN_11 <= (do_enq & (enq_ptr == lit(5, width: 4)))
    _GEN_12 <= (do_enq & (enq_ptr == lit(6, width: 4)))
    _GEN_13 <= (do_enq & (enq_ptr == lit(7, width: 4)))
    _GEN_14 <= (do_enq & (enq_ptr == lit(8, width: 4)))
    _GEN_15 <= (do_enq & (enq_ptr == lit(9, width: 4)))
    _GEN_16 <= (do_enq & (enq_ptr == lit(10, width: 4)))
    _GEN_17 <= (do_enq & (enq_ptr == lit(11, width: 4)))
    _GEN_18 <= (do_enq & (enq_ptr == lit(12, width: 4)))
    _GEN_19 <= (do_enq & (enq_ptr == lit(13, width: 4)))
    _GEN_20 <= (do_enq & (enq_ptr == lit(14, width: 4)))
    _GEN_21 <= (do_enq & reduce_and(enq_ptr))
    new_entry_br_mask <= (io_enq_bits_br_mask & io_enq_bits_mask)
    _GEN_22 <= cat(
      ram_15_cfi_idx_valid, ram_14_cfi_idx_valid, ram_13_cfi_idx_valid, ram_12_cfi_idx_valid,
      ram_11_cfi_idx_valid, ram_10_cfi_idx_valid, ram_9_cfi_idx_valid, ram_8_cfi_idx_valid,
      ram_7_cfi_idx_valid, ram_6_cfi_idx_valid, ram_5_cfi_idx_valid, ram_4_cfi_idx_valid,
      ram_3_cfi_idx_valid, ram_2_cfi_idx_valid, ram_1_cfi_idx_valid, ram_0_cfi_idx_valid
    )
    _GEN_23 <= cat(
      ram_15_cfi_idx_bits, ram_14_cfi_idx_bits, ram_13_cfi_idx_bits, ram_12_cfi_idx_bits,
      ram_11_cfi_idx_bits, ram_10_cfi_idx_bits, ram_9_cfi_idx_bits, ram_8_cfi_idx_bits,
      ram_7_cfi_idx_bits, ram_6_cfi_idx_bits, ram_5_cfi_idx_bits, ram_4_cfi_idx_bits,
      ram_3_cfi_idx_bits, ram_2_cfi_idx_bits, ram_1_cfi_idx_bits, ram_0_cfi_idx_bits
    )
    _GEN_24 <= cat(
      ram_15_cfi_taken, ram_14_cfi_taken, ram_13_cfi_taken, ram_12_cfi_taken, ram_11_cfi_taken,
      ram_10_cfi_taken, ram_9_cfi_taken, ram_8_cfi_taken, ram_7_cfi_taken, ram_6_cfi_taken,
      ram_5_cfi_taken, ram_4_cfi_taken, ram_3_cfi_taken, ram_2_cfi_taken, ram_1_cfi_taken,
      ram_0_cfi_taken
    )
    _GEN_25 <= cat(
      ram_15_cfi_mispredicted, ram_14_cfi_mispredicted, ram_13_cfi_mispredicted,
      ram_12_cfi_mispredicted, ram_11_cfi_mispredicted, ram_10_cfi_mispredicted,
      ram_9_cfi_mispredicted, ram_8_cfi_mispredicted, ram_7_cfi_mispredicted, ram_6_cfi_mispredicted,
      ram_5_cfi_mispredicted, ram_4_cfi_mispredicted, ram_3_cfi_mispredicted, ram_2_cfi_mispredicted,
      ram_1_cfi_mispredicted, ram_0_cfi_mispredicted
    )
    _GEN_26 <= cat(
      ram_15_cfi_type, ram_14_cfi_type, ram_13_cfi_type, ram_12_cfi_type, ram_11_cfi_type,
      ram_10_cfi_type, ram_9_cfi_type, ram_8_cfi_type, ram_7_cfi_type, ram_6_cfi_type, ram_5_cfi_type,
      ram_4_cfi_type, ram_3_cfi_type, ram_2_cfi_type, ram_1_cfi_type, ram_0_cfi_type
    )
    _GEN_27 <= cat(
      ram_15_br_mask, ram_14_br_mask, ram_13_br_mask, ram_12_br_mask, ram_11_br_mask, ram_10_br_mask,
      ram_9_br_mask, ram_8_br_mask, ram_7_br_mask, ram_6_br_mask, ram_5_br_mask, ram_4_br_mask,
      ram_3_br_mask, ram_2_br_mask, ram_1_br_mask, ram_0_br_mask
    )
    _GEN_28 <= cat(
      pcs_15, pcs_14, pcs_13, pcs_12, pcs_11, pcs_10, pcs_9, pcs_8, pcs_7, pcs_6, pcs_5, pcs_4, pcs_3,
      pcs_2, pcs_1, pcs_0
    )
    _GEN_29 <= (bpd_update_repair & self.REG_1)
    _bpd_repair_idx_T_6 <= (bpd_repair_idx + lit(1, width: 4)).resize(4)
    _bpd_ptr_T <= (bpd_ptr + lit(1, width: 4)).resize(4)
    _do_commit_update_27 = ((((~bpd_update_mispredict) & (~bpd_update_repair)) & (bpd_ptr != deq_ptr)) & (enq_ptr != _bpd_ptr_T))
    do_commit_update <= (((_do_commit_update_27 & (~io_brupdate_b2_mispredict)) & (~io_redirect_valid)) & (~do_commit_update_REG))
    _GEN_30 <= cat(
      ram_15_cfi_is_call, ram_14_cfi_is_call, ram_13_cfi_is_call, ram_12_cfi_is_call,
      ram_11_cfi_is_call, ram_10_cfi_is_call, ram_9_cfi_is_call, ram_8_cfi_is_call, ram_7_cfi_is_call,
      ram_6_cfi_is_call, ram_5_cfi_is_call, ram_4_cfi_is_call, ram_3_cfi_is_call, ram_2_cfi_is_call,
      ram_1_cfi_is_call, ram_0_cfi_is_call
    )
    _GEN_31 <= cat(
      ram_15_cfi_is_ret, ram_14_cfi_is_ret, ram_13_cfi_is_ret, ram_12_cfi_is_ret, ram_11_cfi_is_ret,
      ram_10_cfi_is_ret, ram_9_cfi_is_ret, ram_8_cfi_is_ret, ram_7_cfi_is_ret, ram_6_cfi_is_ret,
      ram_5_cfi_is_ret, ram_4_cfi_is_ret, ram_3_cfi_is_ret, ram_2_cfi_is_ret, ram_1_cfi_is_ret,
      ram_0_cfi_is_ret
    )
    _GEN_32 <= cat(
      ram_15_ras_top, ram_14_ras_top, ram_13_ras_top, ram_12_ras_top, ram_11_ras_top, ram_10_ras_top,
      ram_9_ras_top, ram_8_ras_top, ram_7_ras_top, ram_6_ras_top, ram_5_ras_top, ram_4_ras_top,
      ram_3_ras_top, ram_2_ras_top, ram_1_ras_top, ram_0_ras_top
    )
    _GEN_33 <= cat(
      ram_15_ras_idx, ram_14_ras_idx, ram_13_ras_idx, ram_12_ras_idx, ram_11_ras_idx, ram_10_ras_idx,
      ram_9_ras_idx, ram_8_ras_idx, ram_7_ras_idx, ram_6_ras_idx, ram_5_ras_idx, ram_4_ras_idx,
      ram_3_ras_idx, ram_2_ras_idx, ram_1_ras_idx, ram_0_ras_idx
    )
    _GEN_34 <= cat(
      ram_15_start_bank, ram_14_start_bank, ram_13_start_bank, ram_12_start_bank, ram_11_start_bank,
      ram_10_start_bank, ram_9_start_bank, ram_8_start_bank, ram_7_start_bank, ram_6_start_bank,
      ram_5_start_bank, ram_4_start_bank, ram_3_start_bank, ram_2_start_bank, ram_1_start_bank,
      ram_0_start_bank
    )
    _GEN_35 <= (io_redirect_valid & io_brupdate_b2_mispredict)
    redirect_new_entry_cfi_idx_valid <= (_GEN_35 | (_GEN_22 >> io_redirect_bits)[0])
    redirect_new_entry_cfi_idx_bits <= mux(_GEN_35, io_brupdate_b2_uop_pc_lob[2..1], (_GEN_23 >> (io_redirect_bits.resize(6) * lit(2, width: 6)).resize(6))[1..0])
    redirect_new_entry_cfi_taken <= mux(_GEN_35, io_brupdate_b2_taken, (_GEN_24 >> io_redirect_bits)[0])
    __gen_36_28 = ((_GEN_23 >> (io_redirect_bits.resize(6) * lit(2, width: 6)).resize(6))[1..0] == io_brupdate_b2_uop_pc_lob[2..1])
    _GEN_36 <= ((~_GEN_35) | __gen_36_28)
    redirect_new_entry_cfi_is_call <= (_GEN_36 & (_GEN_30 >> io_redirect_bits)[0])
    redirect_new_entry_cfi_is_ret <= (_GEN_36 & (_GEN_31 >> io_redirect_bits)[0])
    _GEN_37 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(0, width: 4)))))
    _GEN_38 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(1, width: 4)))))
    _GEN_39 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(2, width: 4)))))
    _GEN_40 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(3, width: 4)))))
    _GEN_41 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(4, width: 4)))))
    _GEN_42 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(5, width: 4)))))
    _GEN_43 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(6, width: 4)))))
    _GEN_44 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(7, width: 4)))))
    _GEN_45 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(8, width: 4)))))
    _GEN_46 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(9, width: 4)))))
    _GEN_47 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(10, width: 4)))))
    _GEN_48 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(11, width: 4)))))
    _GEN_49 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(12, width: 4)))))
    _GEN_50 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(13, width: 4)))))
    _GEN_51 <= (io_redirect_valid | (~(self.REG_3 & (self.REG_4 == lit(14, width: 4)))))
    _GEN_52 <= (io_redirect_valid | (~(self.REG_3 & reduce_and(self.REG_4))))
    _next_idx_T <= (io_get_ftq_pc_0_ftq_idx + lit(1, width: 4)).resize(4)
    next_is_enq <= ((_next_idx_T == enq_ptr) & do_enq)
    io_enq_ready <= io_enq_ready_REG
    io_enq_idx <= enq_ptr
    io_get_ftq_pc_0_entry_cfi_idx_valid <= io_get_ftq_pc_0_entry_REG_cfi_idx_valid
    io_get_ftq_pc_0_entry_cfi_idx_bits <= io_get_ftq_pc_0_entry_REG_cfi_idx_bits
    io_get_ftq_pc_0_entry_ras_idx <= io_get_ftq_pc_0_entry_REG_ras_idx
    io_get_ftq_pc_0_entry_start_bank <= io_get_ftq_pc_0_entry_REG_start_bank
    io_get_ftq_pc_0_pc <= io_get_ftq_pc_0_pc_REG
    io_get_ftq_pc_0_com_pc <= io_get_ftq_pc_0_com_pc_REG
    io_get_ftq_pc_0_next_val <= io_get_ftq_pc_0_next_val_REG
    io_get_ftq_pc_0_next_pc <= io_get_ftq_pc_0_next_pc_REG
    io_get_ftq_pc_1_entry_cfi_idx_bits <= io_get_ftq_pc_1_entry_REG_cfi_idx_bits
    io_get_ftq_pc_1_entry_br_mask <= io_get_ftq_pc_1_entry_REG_br_mask
    io_get_ftq_pc_1_entry_cfi_is_call <= io_get_ftq_pc_1_entry_REG_cfi_is_call
    io_get_ftq_pc_1_entry_cfi_is_ret <= io_get_ftq_pc_1_entry_REG_cfi_is_ret
    io_get_ftq_pc_1_entry_start_bank <= io_get_ftq_pc_1_entry_REG_start_bank
    io_get_ftq_pc_1_ghist_old_history <= _ghist_1_R0_data[63..0]
    io_get_ftq_pc_1_ghist_current_saw_branch_not_taken <= _ghist_1_R0_data[64]
    io_get_ftq_pc_1_ghist_new_saw_branch_not_taken <= _ghist_1_R0_data[65]
    io_get_ftq_pc_1_ghist_new_saw_branch_taken <= _ghist_1_R0_data[66]
    io_get_ftq_pc_1_ghist_ras_idx <= _ghist_1_R0_data[71..67]
    io_get_ftq_pc_1_pc <= io_get_ftq_pc_1_pc_REG
    io_bpdupdate_valid <= (((self.REG_2 & (~first_empty)) & reduce_or(cat(bpd_entry_cfi_idx_valid, bpd_entry_br_mask))) & (~(io_bpdupdate_valid_REG & (bpd_pc == bpd_repair_pc))))
    io_bpdupdate_bits_is_mispredict_update <= io_bpdupdate_bits_is_mispredict_update_REG
    io_bpdupdate_bits_is_repair_update <= io_bpdupdate_bits_is_repair_update_REG
    io_bpdupdate_bits_pc <= bpd_pc
    _io_bpdupdate_bits_br_mask_29 = cat(
      reduce_and(bpd_entry_cfi_idx_bits), _GEN_4[2], _GEN_5[1],
      (_GEN_5[0] | reduce_and(bpd_entry_cfi_idx_bits))
    )
    io_bpdupdate_bits_br_mask <= (((~bpd_entry_cfi_idx_valid).replicate(4) | _io_bpdupdate_bits_br_mask_29) & bpd_entry_br_mask)
    io_bpdupdate_bits_cfi_idx_valid <= bpd_entry_cfi_idx_valid
    io_bpdupdate_bits_cfi_idx_bits <= bpd_entry_cfi_idx_bits
    io_bpdupdate_bits_cfi_taken <= bpd_entry_cfi_taken
    io_bpdupdate_bits_cfi_mispredicted <= bpd_entry_cfi_mispredicted
    io_bpdupdate_bits_cfi_is_br <= _io_bpdupdate_bits_cfi_is_br_T[0]
    io_bpdupdate_bits_cfi_is_jal <= ((bpd_entry_cfi_type == lit(2, width: 3)) | (bpd_entry_cfi_type == lit(3, width: 3)))
    io_bpdupdate_bits_ghist_old_history <= _ghist_0_R0_data[63..0]
    io_bpdupdate_bits_target <= bpd_target
    io_ras_update <= io_ras_update_REG
    io_ras_update_idx <= io_ras_update_idx_REG
    io_ras_update_pc <= io_ras_update_pc_REG
  end
end
