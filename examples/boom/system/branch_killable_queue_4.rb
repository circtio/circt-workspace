# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BranchKillableQueue_4.sv:59 (fixed configuration)
class BranchKillableQueue4 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BranchKillableQueue_4"
  end

  input :clock
  input :reset
  output :io_enq_ready
  input :io_enq_valid
  input :io_enq_bits_uop_uopc, width: 7
  input :io_enq_bits_uop_inst, width: 32
  input :io_enq_bits_uop_debug_inst, width: 32
  input :io_enq_bits_uop_is_rvc
  input :io_enq_bits_uop_debug_pc, width: 40
  input :io_enq_bits_uop_iq_type, width: 3
  input :io_enq_bits_uop_fu_code, width: 10
  input :io_enq_bits_uop_ctrl_br_type, width: 4
  input :io_enq_bits_uop_ctrl_op1_sel, width: 2
  input :io_enq_bits_uop_ctrl_op2_sel, width: 3
  input :io_enq_bits_uop_ctrl_imm_sel, width: 3
  input :io_enq_bits_uop_ctrl_op_fcn, width: 5
  input :io_enq_bits_uop_ctrl_fcn_dw
  input :io_enq_bits_uop_ctrl_csr_cmd, width: 3
  input :io_enq_bits_uop_ctrl_is_load
  input :io_enq_bits_uop_ctrl_is_sta
  input :io_enq_bits_uop_ctrl_is_std
  input :io_enq_bits_uop_iw_state, width: 2
  input :io_enq_bits_uop_iw_p1_poisoned
  input :io_enq_bits_uop_iw_p2_poisoned
  input :io_enq_bits_uop_is_br
  input :io_enq_bits_uop_is_jalr
  input :io_enq_bits_uop_is_jal
  input :io_enq_bits_uop_is_sfb
  input :io_enq_bits_uop_br_mask, width: 8
  input :io_enq_bits_uop_br_tag, width: 3
  input :io_enq_bits_uop_ftq_idx, width: 4
  input :io_enq_bits_uop_edge_inst
  input :io_enq_bits_uop_pc_lob, width: 6
  input :io_enq_bits_uop_taken
  input :io_enq_bits_uop_imm_packed, width: 20
  input :io_enq_bits_uop_csr_addr, width: 12
  input :io_enq_bits_uop_rob_idx, width: 5
  input :io_enq_bits_uop_ldq_idx, width: 3
  input :io_enq_bits_uop_stq_idx, width: 3
  input :io_enq_bits_uop_rxq_idx, width: 2
  input :io_enq_bits_uop_pdst, width: 6
  input :io_enq_bits_uop_prs1, width: 6
  input :io_enq_bits_uop_prs2, width: 6
  input :io_enq_bits_uop_prs3, width: 6
  input :io_enq_bits_uop_ppred, width: 4
  input :io_enq_bits_uop_prs1_busy
  input :io_enq_bits_uop_prs2_busy
  input :io_enq_bits_uop_prs3_busy
  input :io_enq_bits_uop_ppred_busy
  input :io_enq_bits_uop_stale_pdst, width: 6
  input :io_enq_bits_uop_exception
  input :io_enq_bits_uop_exc_cause, width: 64
  input :io_enq_bits_uop_bypassable
  input :io_enq_bits_uop_mem_cmd, width: 5
  input :io_enq_bits_uop_mem_size, width: 2
  input :io_enq_bits_uop_mem_signed
  input :io_enq_bits_uop_is_fence
  input :io_enq_bits_uop_is_fencei
  input :io_enq_bits_uop_is_amo
  input :io_enq_bits_uop_uses_ldq
  input :io_enq_bits_uop_uses_stq
  input :io_enq_bits_uop_is_sys_pc2epc
  input :io_enq_bits_uop_is_unique
  input :io_enq_bits_uop_flush_on_commit
  input :io_enq_bits_uop_ldst_is_rs1
  input :io_enq_bits_uop_ldst, width: 6
  input :io_enq_bits_uop_lrs1, width: 6
  input :io_enq_bits_uop_lrs2, width: 6
  input :io_enq_bits_uop_lrs3, width: 6
  input :io_enq_bits_uop_ldst_val
  input :io_enq_bits_uop_dst_rtype, width: 2
  input :io_enq_bits_uop_lrs1_rtype, width: 2
  input :io_enq_bits_uop_lrs2_rtype, width: 2
  input :io_enq_bits_uop_frs3_en
  input :io_enq_bits_uop_fp_val
  input :io_enq_bits_uop_fp_single
  input :io_enq_bits_uop_xcpt_pf_if
  input :io_enq_bits_uop_xcpt_ae_if
  input :io_enq_bits_uop_xcpt_ma_if
  input :io_enq_bits_uop_bp_debug_if
  input :io_enq_bits_uop_bp_xcpt_if
  input :io_enq_bits_uop_debug_fsrc, width: 2
  input :io_enq_bits_uop_debug_tsrc, width: 2
  input :io_enq_bits_data, width: 65
  input :io_enq_bits_fflags_valid
  input :io_enq_bits_fflags_bits_uop_uopc, width: 7
  input :io_enq_bits_fflags_bits_uop_inst, width: 32
  input :io_enq_bits_fflags_bits_uop_debug_inst, width: 32
  input :io_enq_bits_fflags_bits_uop_is_rvc
  input :io_enq_bits_fflags_bits_uop_debug_pc, width: 40
  input :io_enq_bits_fflags_bits_uop_iq_type, width: 3
  input :io_enq_bits_fflags_bits_uop_fu_code, width: 10
  input :io_enq_bits_fflags_bits_uop_ctrl_br_type, width: 4
  input :io_enq_bits_fflags_bits_uop_ctrl_op1_sel, width: 2
  input :io_enq_bits_fflags_bits_uop_ctrl_op2_sel, width: 3
  input :io_enq_bits_fflags_bits_uop_ctrl_imm_sel, width: 3
  input :io_enq_bits_fflags_bits_uop_ctrl_op_fcn, width: 5
  input :io_enq_bits_fflags_bits_uop_ctrl_fcn_dw
  input :io_enq_bits_fflags_bits_uop_ctrl_csr_cmd, width: 3
  input :io_enq_bits_fflags_bits_uop_ctrl_is_load
  input :io_enq_bits_fflags_bits_uop_ctrl_is_sta
  input :io_enq_bits_fflags_bits_uop_ctrl_is_std
  input :io_enq_bits_fflags_bits_uop_iw_state, width: 2
  input :io_enq_bits_fflags_bits_uop_iw_p1_poisoned
  input :io_enq_bits_fflags_bits_uop_iw_p2_poisoned
  input :io_enq_bits_fflags_bits_uop_is_br
  input :io_enq_bits_fflags_bits_uop_is_jalr
  input :io_enq_bits_fflags_bits_uop_is_jal
  input :io_enq_bits_fflags_bits_uop_is_sfb
  input :io_enq_bits_fflags_bits_uop_br_mask, width: 8
  input :io_enq_bits_fflags_bits_uop_br_tag, width: 3
  input :io_enq_bits_fflags_bits_uop_ftq_idx, width: 4
  input :io_enq_bits_fflags_bits_uop_edge_inst
  input :io_enq_bits_fflags_bits_uop_pc_lob, width: 6
  input :io_enq_bits_fflags_bits_uop_taken
  input :io_enq_bits_fflags_bits_uop_imm_packed, width: 20
  input :io_enq_bits_fflags_bits_uop_csr_addr, width: 12
  input :io_enq_bits_fflags_bits_uop_rob_idx, width: 5
  input :io_enq_bits_fflags_bits_uop_ldq_idx, width: 3
  input :io_enq_bits_fflags_bits_uop_stq_idx, width: 3
  input :io_enq_bits_fflags_bits_uop_rxq_idx, width: 2
  input :io_enq_bits_fflags_bits_uop_pdst, width: 6
  input :io_enq_bits_fflags_bits_uop_prs1, width: 6
  input :io_enq_bits_fflags_bits_uop_prs2, width: 6
  input :io_enq_bits_fflags_bits_uop_prs3, width: 6
  input :io_enq_bits_fflags_bits_uop_ppred, width: 4
  input :io_enq_bits_fflags_bits_uop_prs1_busy
  input :io_enq_bits_fflags_bits_uop_prs2_busy
  input :io_enq_bits_fflags_bits_uop_prs3_busy
  input :io_enq_bits_fflags_bits_uop_ppred_busy
  input :io_enq_bits_fflags_bits_uop_stale_pdst, width: 6
  input :io_enq_bits_fflags_bits_uop_exception
  input :io_enq_bits_fflags_bits_uop_exc_cause, width: 64
  input :io_enq_bits_fflags_bits_uop_bypassable
  input :io_enq_bits_fflags_bits_uop_mem_cmd, width: 5
  input :io_enq_bits_fflags_bits_uop_mem_size, width: 2
  input :io_enq_bits_fflags_bits_uop_mem_signed
  input :io_enq_bits_fflags_bits_uop_is_fence
  input :io_enq_bits_fflags_bits_uop_is_fencei
  input :io_enq_bits_fflags_bits_uop_is_amo
  input :io_enq_bits_fflags_bits_uop_uses_ldq
  input :io_enq_bits_fflags_bits_uop_uses_stq
  input :io_enq_bits_fflags_bits_uop_is_sys_pc2epc
  input :io_enq_bits_fflags_bits_uop_is_unique
  input :io_enq_bits_fflags_bits_uop_flush_on_commit
  input :io_enq_bits_fflags_bits_uop_ldst_is_rs1
  input :io_enq_bits_fflags_bits_uop_ldst, width: 6
  input :io_enq_bits_fflags_bits_uop_lrs1, width: 6
  input :io_enq_bits_fflags_bits_uop_lrs2, width: 6
  input :io_enq_bits_fflags_bits_uop_lrs3, width: 6
  input :io_enq_bits_fflags_bits_uop_ldst_val
  input :io_enq_bits_fflags_bits_uop_dst_rtype, width: 2
  input :io_enq_bits_fflags_bits_uop_lrs1_rtype, width: 2
  input :io_enq_bits_fflags_bits_uop_lrs2_rtype, width: 2
  input :io_enq_bits_fflags_bits_uop_frs3_en
  input :io_enq_bits_fflags_bits_uop_fp_val
  input :io_enq_bits_fflags_bits_uop_fp_single
  input :io_enq_bits_fflags_bits_uop_xcpt_pf_if
  input :io_enq_bits_fflags_bits_uop_xcpt_ae_if
  input :io_enq_bits_fflags_bits_uop_xcpt_ma_if
  input :io_enq_bits_fflags_bits_uop_bp_debug_if
  input :io_enq_bits_fflags_bits_uop_bp_xcpt_if
  input :io_enq_bits_fflags_bits_uop_debug_fsrc, width: 2
  input :io_enq_bits_fflags_bits_uop_debug_tsrc, width: 2
  input :io_enq_bits_fflags_bits_flags, width: 5
  input :io_deq_ready
  output :io_deq_valid
  output :io_deq_bits_uop_uopc, width: 7
  output :io_deq_bits_uop_br_mask, width: 8
  output :io_deq_bits_uop_rob_idx, width: 5
  output :io_deq_bits_uop_stq_idx, width: 3
  output :io_deq_bits_uop_pdst, width: 6
  output :io_deq_bits_uop_is_amo
  output :io_deq_bits_uop_uses_stq
  output :io_deq_bits_uop_dst_rtype, width: 2
  output :io_deq_bits_uop_fp_val
  output :io_deq_bits_data, width: 65
  output :io_deq_bits_predicated
  output :io_deq_bits_fflags_valid
  output :io_deq_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_deq_bits_fflags_bits_flags, width: 5
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_flush
  output :io_empty

  wire :_ram_ext_R0_data, width: 77
  wire :valids_0
  wire :valids_1
  wire :valids_2
  wire :valids_3
  wire :valids_4
  wire :valids_5
  wire :valids_6
  wire :valids_7
  wire :valids_8
  wire :valids_9
  wire :valids_10
  wire :valids_11
  wire :valids_12
  wire :valids_13
  wire :uops_0_uopc, width: 7
  wire :uops_0_br_mask, width: 8
  wire :uops_0_rob_idx, width: 5
  wire :uops_0_stq_idx, width: 3
  wire :uops_0_pdst, width: 6
  wire :uops_0_is_amo
  wire :uops_0_uses_stq
  wire :uops_0_dst_rtype, width: 2
  wire :uops_0_fp_val
  wire :uops_1_uopc, width: 7
  wire :uops_1_br_mask, width: 8
  wire :uops_1_rob_idx, width: 5
  wire :uops_1_stq_idx, width: 3
  wire :uops_1_pdst, width: 6
  wire :uops_1_is_amo
  wire :uops_1_uses_stq
  wire :uops_1_dst_rtype, width: 2
  wire :uops_1_fp_val
  wire :uops_2_uopc, width: 7
  wire :uops_2_br_mask, width: 8
  wire :uops_2_rob_idx, width: 5
  wire :uops_2_stq_idx, width: 3
  wire :uops_2_pdst, width: 6
  wire :uops_2_is_amo
  wire :uops_2_uses_stq
  wire :uops_2_dst_rtype, width: 2
  wire :uops_2_fp_val
  wire :uops_3_uopc, width: 7
  wire :uops_3_br_mask, width: 8
  wire :uops_3_rob_idx, width: 5
  wire :uops_3_stq_idx, width: 3
  wire :uops_3_pdst, width: 6
  wire :uops_3_is_amo
  wire :uops_3_uses_stq
  wire :uops_3_dst_rtype, width: 2
  wire :uops_3_fp_val
  wire :uops_4_uopc, width: 7
  wire :uops_4_br_mask, width: 8
  wire :uops_4_rob_idx, width: 5
  wire :uops_4_stq_idx, width: 3
  wire :uops_4_pdst, width: 6
  wire :uops_4_is_amo
  wire :uops_4_uses_stq
  wire :uops_4_dst_rtype, width: 2
  wire :uops_4_fp_val
  wire :uops_5_uopc, width: 7
  wire :uops_5_br_mask, width: 8
  wire :uops_5_rob_idx, width: 5
  wire :uops_5_stq_idx, width: 3
  wire :uops_5_pdst, width: 6
  wire :uops_5_is_amo
  wire :uops_5_uses_stq
  wire :uops_5_dst_rtype, width: 2
  wire :uops_5_fp_val
  wire :uops_6_uopc, width: 7
  wire :uops_6_br_mask, width: 8
  wire :uops_6_rob_idx, width: 5
  wire :uops_6_stq_idx, width: 3
  wire :uops_6_pdst, width: 6
  wire :uops_6_is_amo
  wire :uops_6_uses_stq
  wire :uops_6_dst_rtype, width: 2
  wire :uops_6_fp_val
  wire :uops_7_uopc, width: 7
  wire :uops_7_br_mask, width: 8
  wire :uops_7_rob_idx, width: 5
  wire :uops_7_stq_idx, width: 3
  wire :uops_7_pdst, width: 6
  wire :uops_7_is_amo
  wire :uops_7_uses_stq
  wire :uops_7_dst_rtype, width: 2
  wire :uops_7_fp_val
  wire :uops_8_uopc, width: 7
  wire :uops_8_br_mask, width: 8
  wire :uops_8_rob_idx, width: 5
  wire :uops_8_stq_idx, width: 3
  wire :uops_8_pdst, width: 6
  wire :uops_8_is_amo
  wire :uops_8_uses_stq
  wire :uops_8_dst_rtype, width: 2
  wire :uops_8_fp_val
  wire :uops_9_uopc, width: 7
  wire :uops_9_br_mask, width: 8
  wire :uops_9_rob_idx, width: 5
  wire :uops_9_stq_idx, width: 3
  wire :uops_9_pdst, width: 6
  wire :uops_9_is_amo
  wire :uops_9_uses_stq
  wire :uops_9_dst_rtype, width: 2
  wire :uops_9_fp_val
  wire :uops_10_uopc, width: 7
  wire :uops_10_br_mask, width: 8
  wire :uops_10_rob_idx, width: 5
  wire :uops_10_stq_idx, width: 3
  wire :uops_10_pdst, width: 6
  wire :uops_10_is_amo
  wire :uops_10_uses_stq
  wire :uops_10_dst_rtype, width: 2
  wire :uops_10_fp_val
  wire :uops_11_uopc, width: 7
  wire :uops_11_br_mask, width: 8
  wire :uops_11_rob_idx, width: 5
  wire :uops_11_stq_idx, width: 3
  wire :uops_11_pdst, width: 6
  wire :uops_11_is_amo
  wire :uops_11_uses_stq
  wire :uops_11_dst_rtype, width: 2
  wire :uops_11_fp_val
  wire :uops_12_uopc, width: 7
  wire :uops_12_br_mask, width: 8
  wire :uops_12_rob_idx, width: 5
  wire :uops_12_stq_idx, width: 3
  wire :uops_12_pdst, width: 6
  wire :uops_12_is_amo
  wire :uops_12_uses_stq
  wire :uops_12_dst_rtype, width: 2
  wire :uops_12_fp_val
  wire :uops_13_uopc, width: 7
  wire :uops_13_br_mask, width: 8
  wire :uops_13_rob_idx, width: 5
  wire :uops_13_stq_idx, width: 3
  wire :uops_13_pdst, width: 6
  wire :uops_13_is_amo
  wire :uops_13_uses_stq
  wire :uops_13_dst_rtype, width: 2
  wire :uops_13_fp_val
  wire :enq_ptr_value, width: 4
  wire :deq_ptr_value, width: 4
  wire :maybe_full
  wire :ptr_match
  wire :io_empty_0
  wire :full
  wire :_GEN, width: 16
  wire :_GEN_0
  wire :_GEN_1, width: 112
  wire :_GEN_2, width: 128
  wire :out_uop_br_mask, width: 8
  wire :_GEN_3, width: 80
  wire :_GEN_4, width: 48
  wire :_GEN_5, width: 96
  wire :_GEN_6, width: 16
  wire :_GEN_7, width: 16
  wire :_GEN_8, width: 32
  wire :_GEN_9, width: 16
  wire :do_deq
  wire :do_enq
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
  wire :_GEN_22
  wire :_GEN_23
  wire :_GEN_24
  wire :_GEN_25
  wire :_GEN_26
  wire :_GEN_27
  wire :_GEN_28
  wire :_GEN_29
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33
  wire :_GEN_34
  wire :_GEN_35
  wire :_GEN_36
  wire :_GEN_37
  wire :_uops_br_mask_T_1, width: 8
  wire :ram_ext_R0_en
  wire :ram_ext_W0_data, width: 77

  instance :ram_ext, Ram14x77
  port :deq_ptr_value => [:ram_ext, :R0_addr]
  port :ram_ext_R0_en => [:ram_ext, :R0_en]
  port :clock => [:ram_ext, :R0_clk]
  port [:ram_ext, :R0_data] => :_ram_ext_R0_data
  port :enq_ptr_value => [:ram_ext, :W0_addr]
  port :do_enq => [:ram_ext, :W0_en]
  port :clock => [:ram_ext, :W0_clk]
  port :ram_ext_W0_data => [:ram_ext, :W0_data]

  sequential clock: :clock do
    _valids_0_1 = ((valids_0 & ((io_brupdate_b1_mispredict_mask & uops_0_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_0 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(0, width: 4)))) & (_GEN_11 | _valids_0_1)))
    _valids_1_2 = ((valids_1 & ((io_brupdate_b1_mispredict_mask & uops_1_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_1 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(1, width: 4)))) & (_GEN_13 | _valids_1_2)))
    _valids_2_3 = ((valids_2 & ((io_brupdate_b1_mispredict_mask & uops_2_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_2 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(2, width: 4)))) & (_GEN_15 | _valids_2_3)))
    _valids_3_4 = ((valids_3 & ((io_brupdate_b1_mispredict_mask & uops_3_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_3 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(3, width: 4)))) & (_GEN_17 | _valids_3_4)))
    _valids_4_5 = ((valids_4 & ((io_brupdate_b1_mispredict_mask & uops_4_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_4 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(4, width: 4)))) & (_GEN_19 | _valids_4_5)))
    _valids_5_6 = ((valids_5 & ((io_brupdate_b1_mispredict_mask & uops_5_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_5 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(5, width: 4)))) & (_GEN_21 | _valids_5_6)))
    _valids_6_7 = ((valids_6 & ((io_brupdate_b1_mispredict_mask & uops_6_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_6 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(6, width: 4)))) & (_GEN_23 | _valids_6_7)))
    _valids_7_8 = ((valids_7 & ((io_brupdate_b1_mispredict_mask & uops_7_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_7 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(7, width: 4)))) & (_GEN_25 | _valids_7_8)))
    _valids_8_9 = ((valids_8 & ((io_brupdate_b1_mispredict_mask & uops_8_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_8 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(8, width: 4)))) & (_GEN_27 | _valids_8_9)))
    _valids_9_10 = ((valids_9 & ((io_brupdate_b1_mispredict_mask & uops_9_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_9 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(9, width: 4)))) & (_GEN_29 | _valids_9_10)))
    _valids_10_11 = ((valids_10 & ((io_brupdate_b1_mispredict_mask & uops_10_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_10 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(10, width: 4)))) & (_GEN_31 | _valids_10_11)))
    _valids_11_12 = ((valids_11 & ((io_brupdate_b1_mispredict_mask & uops_11_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_11 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(11, width: 4)))) & (_GEN_33 | _valids_11_12)))
    _valids_12_13 = ((valids_12 & ((io_brupdate_b1_mispredict_mask & uops_12_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_12 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(12, width: 4)))) & (_GEN_35 | _valids_12_13)))
    _valids_13_14 = ((valids_13 & ((io_brupdate_b1_mispredict_mask & uops_13_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_13 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(13, width: 4)))) & (_GEN_37 | _valids_13_14)))
    _enq_ptr_value_15 = mux((enq_ptr_value == lit(13, width: 4)), lit(0, width: 4), (enq_ptr_value + lit(1, width: 4)).resize(4))
    enq_ptr_value <= mux(reset, lit(0, width: 4), mux(do_enq, _enq_ptr_value_15, enq_ptr_value))
    _deq_ptr_value_16 = mux((deq_ptr_value == lit(13, width: 4)), lit(0, width: 4), (deq_ptr_value + lit(1, width: 4)).resize(4))
    deq_ptr_value <= mux(reset, lit(0, width: 4), mux(do_deq, _deq_ptr_value_16, deq_ptr_value))
    maybe_full <= mux(reset, lit(0, width: 1), mux((~(do_enq == do_deq)), do_enq, maybe_full))
    uops_0_uopc <= mux(_GEN_11, io_enq_bits_uop_uopc, uops_0_uopc)
    uops_0_rob_idx <= mux(_GEN_11, io_enq_bits_uop_rob_idx, uops_0_rob_idx)
    uops_0_stq_idx <= mux(_GEN_11, io_enq_bits_uop_stq_idx, uops_0_stq_idx)
    uops_0_pdst <= mux(_GEN_11, io_enq_bits_uop_pdst, uops_0_pdst)
    uops_0_is_amo <= mux(_GEN_11, io_enq_bits_uop_is_amo, uops_0_is_amo)
    uops_0_uses_stq <= mux(_GEN_11, io_enq_bits_uop_uses_stq, uops_0_uses_stq)
    uops_0_dst_rtype <= mux(_GEN_11, io_enq_bits_uop_dst_rtype, uops_0_dst_rtype)
    uops_0_fp_val <= mux(_GEN_11, io_enq_bits_uop_fp_val, uops_0_fp_val)
    uops_0_br_mask <= mux((do_enq & _GEN_10), _uops_br_mask_T_1, (((~valids_0).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_0_br_mask))
    uops_1_uopc <= mux(_GEN_13, io_enq_bits_uop_uopc, uops_1_uopc)
    uops_1_rob_idx <= mux(_GEN_13, io_enq_bits_uop_rob_idx, uops_1_rob_idx)
    uops_1_stq_idx <= mux(_GEN_13, io_enq_bits_uop_stq_idx, uops_1_stq_idx)
    uops_1_pdst <= mux(_GEN_13, io_enq_bits_uop_pdst, uops_1_pdst)
    uops_1_is_amo <= mux(_GEN_13, io_enq_bits_uop_is_amo, uops_1_is_amo)
    uops_1_uses_stq <= mux(_GEN_13, io_enq_bits_uop_uses_stq, uops_1_uses_stq)
    uops_1_dst_rtype <= mux(_GEN_13, io_enq_bits_uop_dst_rtype, uops_1_dst_rtype)
    uops_1_fp_val <= mux(_GEN_13, io_enq_bits_uop_fp_val, uops_1_fp_val)
    uops_1_br_mask <= mux((do_enq & _GEN_12), _uops_br_mask_T_1, (((~valids_1).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_1_br_mask))
    uops_2_uopc <= mux(_GEN_15, io_enq_bits_uop_uopc, uops_2_uopc)
    uops_2_rob_idx <= mux(_GEN_15, io_enq_bits_uop_rob_idx, uops_2_rob_idx)
    uops_2_stq_idx <= mux(_GEN_15, io_enq_bits_uop_stq_idx, uops_2_stq_idx)
    uops_2_pdst <= mux(_GEN_15, io_enq_bits_uop_pdst, uops_2_pdst)
    uops_2_is_amo <= mux(_GEN_15, io_enq_bits_uop_is_amo, uops_2_is_amo)
    uops_2_uses_stq <= mux(_GEN_15, io_enq_bits_uop_uses_stq, uops_2_uses_stq)
    uops_2_dst_rtype <= mux(_GEN_15, io_enq_bits_uop_dst_rtype, uops_2_dst_rtype)
    uops_2_fp_val <= mux(_GEN_15, io_enq_bits_uop_fp_val, uops_2_fp_val)
    uops_2_br_mask <= mux((do_enq & _GEN_14), _uops_br_mask_T_1, (((~valids_2).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_2_br_mask))
    uops_3_uopc <= mux(_GEN_17, io_enq_bits_uop_uopc, uops_3_uopc)
    uops_3_rob_idx <= mux(_GEN_17, io_enq_bits_uop_rob_idx, uops_3_rob_idx)
    uops_3_stq_idx <= mux(_GEN_17, io_enq_bits_uop_stq_idx, uops_3_stq_idx)
    uops_3_pdst <= mux(_GEN_17, io_enq_bits_uop_pdst, uops_3_pdst)
    uops_3_is_amo <= mux(_GEN_17, io_enq_bits_uop_is_amo, uops_3_is_amo)
    uops_3_uses_stq <= mux(_GEN_17, io_enq_bits_uop_uses_stq, uops_3_uses_stq)
    uops_3_dst_rtype <= mux(_GEN_17, io_enq_bits_uop_dst_rtype, uops_3_dst_rtype)
    uops_3_fp_val <= mux(_GEN_17, io_enq_bits_uop_fp_val, uops_3_fp_val)
    uops_3_br_mask <= mux((do_enq & _GEN_16), _uops_br_mask_T_1, (((~valids_3).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_3_br_mask))
    uops_4_uopc <= mux(_GEN_19, io_enq_bits_uop_uopc, uops_4_uopc)
    uops_4_rob_idx <= mux(_GEN_19, io_enq_bits_uop_rob_idx, uops_4_rob_idx)
    uops_4_stq_idx <= mux(_GEN_19, io_enq_bits_uop_stq_idx, uops_4_stq_idx)
    uops_4_pdst <= mux(_GEN_19, io_enq_bits_uop_pdst, uops_4_pdst)
    uops_4_is_amo <= mux(_GEN_19, io_enq_bits_uop_is_amo, uops_4_is_amo)
    uops_4_uses_stq <= mux(_GEN_19, io_enq_bits_uop_uses_stq, uops_4_uses_stq)
    uops_4_dst_rtype <= mux(_GEN_19, io_enq_bits_uop_dst_rtype, uops_4_dst_rtype)
    uops_4_fp_val <= mux(_GEN_19, io_enq_bits_uop_fp_val, uops_4_fp_val)
    uops_4_br_mask <= mux((do_enq & _GEN_18), _uops_br_mask_T_1, (((~valids_4).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_4_br_mask))
    uops_5_uopc <= mux(_GEN_21, io_enq_bits_uop_uopc, uops_5_uopc)
    uops_5_rob_idx <= mux(_GEN_21, io_enq_bits_uop_rob_idx, uops_5_rob_idx)
    uops_5_stq_idx <= mux(_GEN_21, io_enq_bits_uop_stq_idx, uops_5_stq_idx)
    uops_5_pdst <= mux(_GEN_21, io_enq_bits_uop_pdst, uops_5_pdst)
    uops_5_is_amo <= mux(_GEN_21, io_enq_bits_uop_is_amo, uops_5_is_amo)
    uops_5_uses_stq <= mux(_GEN_21, io_enq_bits_uop_uses_stq, uops_5_uses_stq)
    uops_5_dst_rtype <= mux(_GEN_21, io_enq_bits_uop_dst_rtype, uops_5_dst_rtype)
    uops_5_fp_val <= mux(_GEN_21, io_enq_bits_uop_fp_val, uops_5_fp_val)
    uops_5_br_mask <= mux((do_enq & _GEN_20), _uops_br_mask_T_1, (((~valids_5).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_5_br_mask))
    uops_6_uopc <= mux(_GEN_23, io_enq_bits_uop_uopc, uops_6_uopc)
    uops_6_rob_idx <= mux(_GEN_23, io_enq_bits_uop_rob_idx, uops_6_rob_idx)
    uops_6_stq_idx <= mux(_GEN_23, io_enq_bits_uop_stq_idx, uops_6_stq_idx)
    uops_6_pdst <= mux(_GEN_23, io_enq_bits_uop_pdst, uops_6_pdst)
    uops_6_is_amo <= mux(_GEN_23, io_enq_bits_uop_is_amo, uops_6_is_amo)
    uops_6_uses_stq <= mux(_GEN_23, io_enq_bits_uop_uses_stq, uops_6_uses_stq)
    uops_6_dst_rtype <= mux(_GEN_23, io_enq_bits_uop_dst_rtype, uops_6_dst_rtype)
    uops_6_fp_val <= mux(_GEN_23, io_enq_bits_uop_fp_val, uops_6_fp_val)
    uops_6_br_mask <= mux((do_enq & _GEN_22), _uops_br_mask_T_1, (((~valids_6).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_6_br_mask))
    uops_7_uopc <= mux(_GEN_25, io_enq_bits_uop_uopc, uops_7_uopc)
    uops_7_rob_idx <= mux(_GEN_25, io_enq_bits_uop_rob_idx, uops_7_rob_idx)
    uops_7_stq_idx <= mux(_GEN_25, io_enq_bits_uop_stq_idx, uops_7_stq_idx)
    uops_7_pdst <= mux(_GEN_25, io_enq_bits_uop_pdst, uops_7_pdst)
    uops_7_is_amo <= mux(_GEN_25, io_enq_bits_uop_is_amo, uops_7_is_amo)
    uops_7_uses_stq <= mux(_GEN_25, io_enq_bits_uop_uses_stq, uops_7_uses_stq)
    uops_7_dst_rtype <= mux(_GEN_25, io_enq_bits_uop_dst_rtype, uops_7_dst_rtype)
    uops_7_fp_val <= mux(_GEN_25, io_enq_bits_uop_fp_val, uops_7_fp_val)
    uops_7_br_mask <= mux((do_enq & _GEN_24), _uops_br_mask_T_1, (((~valids_7).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_7_br_mask))
    uops_8_uopc <= mux(_GEN_27, io_enq_bits_uop_uopc, uops_8_uopc)
    uops_8_rob_idx <= mux(_GEN_27, io_enq_bits_uop_rob_idx, uops_8_rob_idx)
    uops_8_stq_idx <= mux(_GEN_27, io_enq_bits_uop_stq_idx, uops_8_stq_idx)
    uops_8_pdst <= mux(_GEN_27, io_enq_bits_uop_pdst, uops_8_pdst)
    uops_8_is_amo <= mux(_GEN_27, io_enq_bits_uop_is_amo, uops_8_is_amo)
    uops_8_uses_stq <= mux(_GEN_27, io_enq_bits_uop_uses_stq, uops_8_uses_stq)
    uops_8_dst_rtype <= mux(_GEN_27, io_enq_bits_uop_dst_rtype, uops_8_dst_rtype)
    uops_8_fp_val <= mux(_GEN_27, io_enq_bits_uop_fp_val, uops_8_fp_val)
    uops_8_br_mask <= mux((do_enq & _GEN_26), _uops_br_mask_T_1, (((~valids_8).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_8_br_mask))
    uops_9_uopc <= mux(_GEN_29, io_enq_bits_uop_uopc, uops_9_uopc)
    uops_9_rob_idx <= mux(_GEN_29, io_enq_bits_uop_rob_idx, uops_9_rob_idx)
    uops_9_stq_idx <= mux(_GEN_29, io_enq_bits_uop_stq_idx, uops_9_stq_idx)
    uops_9_pdst <= mux(_GEN_29, io_enq_bits_uop_pdst, uops_9_pdst)
    uops_9_is_amo <= mux(_GEN_29, io_enq_bits_uop_is_amo, uops_9_is_amo)
    uops_9_uses_stq <= mux(_GEN_29, io_enq_bits_uop_uses_stq, uops_9_uses_stq)
    uops_9_dst_rtype <= mux(_GEN_29, io_enq_bits_uop_dst_rtype, uops_9_dst_rtype)
    uops_9_fp_val <= mux(_GEN_29, io_enq_bits_uop_fp_val, uops_9_fp_val)
    uops_9_br_mask <= mux((do_enq & _GEN_28), _uops_br_mask_T_1, (((~valids_9).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_9_br_mask))
    uops_10_uopc <= mux(_GEN_31, io_enq_bits_uop_uopc, uops_10_uopc)
    uops_10_rob_idx <= mux(_GEN_31, io_enq_bits_uop_rob_idx, uops_10_rob_idx)
    uops_10_stq_idx <= mux(_GEN_31, io_enq_bits_uop_stq_idx, uops_10_stq_idx)
    uops_10_pdst <= mux(_GEN_31, io_enq_bits_uop_pdst, uops_10_pdst)
    uops_10_is_amo <= mux(_GEN_31, io_enq_bits_uop_is_amo, uops_10_is_amo)
    uops_10_uses_stq <= mux(_GEN_31, io_enq_bits_uop_uses_stq, uops_10_uses_stq)
    uops_10_dst_rtype <= mux(_GEN_31, io_enq_bits_uop_dst_rtype, uops_10_dst_rtype)
    uops_10_fp_val <= mux(_GEN_31, io_enq_bits_uop_fp_val, uops_10_fp_val)
    uops_10_br_mask <= mux((do_enq & _GEN_30), _uops_br_mask_T_1, (((~valids_10).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_10_br_mask))
    uops_11_uopc <= mux(_GEN_33, io_enq_bits_uop_uopc, uops_11_uopc)
    uops_11_rob_idx <= mux(_GEN_33, io_enq_bits_uop_rob_idx, uops_11_rob_idx)
    uops_11_stq_idx <= mux(_GEN_33, io_enq_bits_uop_stq_idx, uops_11_stq_idx)
    uops_11_pdst <= mux(_GEN_33, io_enq_bits_uop_pdst, uops_11_pdst)
    uops_11_is_amo <= mux(_GEN_33, io_enq_bits_uop_is_amo, uops_11_is_amo)
    uops_11_uses_stq <= mux(_GEN_33, io_enq_bits_uop_uses_stq, uops_11_uses_stq)
    uops_11_dst_rtype <= mux(_GEN_33, io_enq_bits_uop_dst_rtype, uops_11_dst_rtype)
    uops_11_fp_val <= mux(_GEN_33, io_enq_bits_uop_fp_val, uops_11_fp_val)
    uops_11_br_mask <= mux((do_enq & _GEN_32), _uops_br_mask_T_1, (((~valids_11).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_11_br_mask))
    uops_12_uopc <= mux(_GEN_35, io_enq_bits_uop_uopc, uops_12_uopc)
    uops_12_rob_idx <= mux(_GEN_35, io_enq_bits_uop_rob_idx, uops_12_rob_idx)
    uops_12_stq_idx <= mux(_GEN_35, io_enq_bits_uop_stq_idx, uops_12_stq_idx)
    uops_12_pdst <= mux(_GEN_35, io_enq_bits_uop_pdst, uops_12_pdst)
    uops_12_is_amo <= mux(_GEN_35, io_enq_bits_uop_is_amo, uops_12_is_amo)
    uops_12_uses_stq <= mux(_GEN_35, io_enq_bits_uop_uses_stq, uops_12_uses_stq)
    uops_12_dst_rtype <= mux(_GEN_35, io_enq_bits_uop_dst_rtype, uops_12_dst_rtype)
    uops_12_fp_val <= mux(_GEN_35, io_enq_bits_uop_fp_val, uops_12_fp_val)
    uops_12_br_mask <= mux((do_enq & _GEN_34), _uops_br_mask_T_1, (((~valids_12).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_12_br_mask))
    uops_13_uopc <= mux(_GEN_37, io_enq_bits_uop_uopc, uops_13_uopc)
    uops_13_rob_idx <= mux(_GEN_37, io_enq_bits_uop_rob_idx, uops_13_rob_idx)
    uops_13_stq_idx <= mux(_GEN_37, io_enq_bits_uop_stq_idx, uops_13_stq_idx)
    uops_13_pdst <= mux(_GEN_37, io_enq_bits_uop_pdst, uops_13_pdst)
    uops_13_is_amo <= mux(_GEN_37, io_enq_bits_uop_is_amo, uops_13_is_amo)
    uops_13_uses_stq <= mux(_GEN_37, io_enq_bits_uop_uses_stq, uops_13_uses_stq)
    uops_13_dst_rtype <= mux(_GEN_37, io_enq_bits_uop_dst_rtype, uops_13_dst_rtype)
    uops_13_fp_val <= mux(_GEN_37, io_enq_bits_uop_fp_val, uops_13_fp_val)
    uops_13_br_mask <= mux((do_enq & _GEN_36), _uops_br_mask_T_1, (((~valids_13).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_13_br_mask))
  end

  behavior do
    ptr_match <= (enq_ptr_value == deq_ptr_value)
    io_empty_0 <= (ptr_match & (~maybe_full))
    full <= (ptr_match & maybe_full)
    _GEN <= cat(
      valids_0, valids_0, valids_13, valids_12, valids_11, valids_10, valids_9, valids_8, valids_7,
      valids_6, valids_5, valids_4, valids_3, valids_2, valids_1, valids_0
    )
    _GEN_0 <= (_GEN >> deq_ptr_value)[0]
    _GEN_1 <= cat(
      uops_0_uopc, uops_0_uopc, uops_13_uopc, uops_12_uopc, uops_11_uopc, uops_10_uopc, uops_9_uopc,
      uops_8_uopc, uops_7_uopc, uops_6_uopc, uops_5_uopc, uops_4_uopc, uops_3_uopc, uops_2_uopc,
      uops_1_uopc, uops_0_uopc
    )
    _GEN_2 <= cat(
      uops_0_br_mask, uops_0_br_mask, uops_13_br_mask, uops_12_br_mask, uops_11_br_mask,
      uops_10_br_mask, uops_9_br_mask, uops_8_br_mask, uops_7_br_mask, uops_6_br_mask, uops_5_br_mask,
      uops_4_br_mask, uops_3_br_mask, uops_2_br_mask, uops_1_br_mask, uops_0_br_mask
    )
    out_uop_br_mask <= (_GEN_2 >> (deq_ptr_value.resize(8) * lit(8, width: 8)).resize(8))[7..0]
    _GEN_3 <= cat(
      uops_0_rob_idx, uops_0_rob_idx, uops_13_rob_idx, uops_12_rob_idx, uops_11_rob_idx,
      uops_10_rob_idx, uops_9_rob_idx, uops_8_rob_idx, uops_7_rob_idx, uops_6_rob_idx, uops_5_rob_idx,
      uops_4_rob_idx, uops_3_rob_idx, uops_2_rob_idx, uops_1_rob_idx, uops_0_rob_idx
    )
    _GEN_4 <= cat(
      uops_0_stq_idx, uops_0_stq_idx, uops_13_stq_idx, uops_12_stq_idx, uops_11_stq_idx,
      uops_10_stq_idx, uops_9_stq_idx, uops_8_stq_idx, uops_7_stq_idx, uops_6_stq_idx, uops_5_stq_idx,
      uops_4_stq_idx, uops_3_stq_idx, uops_2_stq_idx, uops_1_stq_idx, uops_0_stq_idx
    )
    _GEN_5 <= cat(
      uops_0_pdst, uops_0_pdst, uops_13_pdst, uops_12_pdst, uops_11_pdst, uops_10_pdst, uops_9_pdst,
      uops_8_pdst, uops_7_pdst, uops_6_pdst, uops_5_pdst, uops_4_pdst, uops_3_pdst, uops_2_pdst,
      uops_1_pdst, uops_0_pdst
    )
    _GEN_6 <= cat(
      uops_0_is_amo, uops_0_is_amo, uops_13_is_amo, uops_12_is_amo, uops_11_is_amo, uops_10_is_amo,
      uops_9_is_amo, uops_8_is_amo, uops_7_is_amo, uops_6_is_amo, uops_5_is_amo, uops_4_is_amo,
      uops_3_is_amo, uops_2_is_amo, uops_1_is_amo, uops_0_is_amo
    )
    _GEN_7 <= cat(
      uops_0_uses_stq, uops_0_uses_stq, uops_13_uses_stq, uops_12_uses_stq, uops_11_uses_stq,
      uops_10_uses_stq, uops_9_uses_stq, uops_8_uses_stq, uops_7_uses_stq, uops_6_uses_stq,
      uops_5_uses_stq, uops_4_uses_stq, uops_3_uses_stq, uops_2_uses_stq, uops_1_uses_stq,
      uops_0_uses_stq
    )
    _GEN_8 <= cat(
      uops_0_dst_rtype, uops_0_dst_rtype, uops_13_dst_rtype, uops_12_dst_rtype, uops_11_dst_rtype,
      uops_10_dst_rtype, uops_9_dst_rtype, uops_8_dst_rtype, uops_7_dst_rtype, uops_6_dst_rtype,
      uops_5_dst_rtype, uops_4_dst_rtype, uops_3_dst_rtype, uops_2_dst_rtype, uops_1_dst_rtype,
      uops_0_dst_rtype
    )
    _GEN_9 <= cat(
      uops_0_fp_val, uops_0_fp_val, uops_13_fp_val, uops_12_fp_val, uops_11_fp_val, uops_10_fp_val,
      uops_9_fp_val, uops_8_fp_val, uops_7_fp_val, uops_6_fp_val, uops_5_fp_val, uops_4_fp_val,
      uops_3_fp_val, uops_2_fp_val, uops_1_fp_val, uops_0_fp_val
    )
    do_deq <= (((~io_empty_0) & (io_deq_ready | (~_GEN_0))) & (~io_empty_0))
    do_enq <= (((~(io_empty_0 & io_deq_ready)) & (~full)) & io_enq_valid)
    _GEN_10 <= (enq_ptr_value == lit(0, width: 4))
    _GEN_11 <= (do_enq & _GEN_10)
    _GEN_12 <= (enq_ptr_value == lit(1, width: 4))
    _GEN_13 <= (do_enq & _GEN_12)
    _GEN_14 <= (enq_ptr_value == lit(2, width: 4))
    _GEN_15 <= (do_enq & _GEN_14)
    _GEN_16 <= (enq_ptr_value == lit(3, width: 4))
    _GEN_17 <= (do_enq & _GEN_16)
    _GEN_18 <= (enq_ptr_value == lit(4, width: 4))
    _GEN_19 <= (do_enq & _GEN_18)
    _GEN_20 <= (enq_ptr_value == lit(5, width: 4))
    _GEN_21 <= (do_enq & _GEN_20)
    _GEN_22 <= (enq_ptr_value == lit(6, width: 4))
    _GEN_23 <= (do_enq & _GEN_22)
    _GEN_24 <= (enq_ptr_value == lit(7, width: 4))
    _GEN_25 <= (do_enq & _GEN_24)
    _GEN_26 <= (enq_ptr_value == lit(8, width: 4))
    _GEN_27 <= (do_enq & _GEN_26)
    _GEN_28 <= (enq_ptr_value == lit(9, width: 4))
    _GEN_29 <= (do_enq & _GEN_28)
    _GEN_30 <= (enq_ptr_value == lit(10, width: 4))
    _GEN_31 <= (do_enq & _GEN_30)
    _GEN_32 <= (enq_ptr_value == lit(11, width: 4))
    _GEN_33 <= (do_enq & _GEN_32)
    _GEN_34 <= (enq_ptr_value == lit(12, width: 4))
    _GEN_35 <= (do_enq & _GEN_34)
    _GEN_36 <= (enq_ptr_value == lit(13, width: 4))
    _GEN_37 <= (do_enq & _GEN_36)
    _uops_br_mask_T_1 <= (io_enq_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    io_enq_ready <= (~full)
    _io_deq_valid_17 = (((~io_empty_0) & _GEN_0) & ((io_brupdate_b1_mispredict_mask & out_uop_br_mask) == lit(0, width: 8)))
    io_deq_valid <= mux(io_empty_0, io_enq_valid, (_io_deq_valid_17 & (~io_flush)))
    io_deq_bits_uop_uopc <= mux(io_empty_0, io_enq_bits_uop_uopc, (_GEN_1 >> (deq_ptr_value.resize(8) * lit(7, width: 8)).resize(8))[6..0])
    io_deq_bits_uop_br_mask <= mux(io_empty_0, (io_enq_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask)), (out_uop_br_mask & (~io_brupdate_b1_resolve_mask)))
    io_deq_bits_uop_rob_idx <= mux(io_empty_0, io_enq_bits_uop_rob_idx, (_GEN_3 >> (deq_ptr_value.resize(8) * lit(5, width: 8)).resize(8))[4..0])
    io_deq_bits_uop_stq_idx <= mux(io_empty_0, io_enq_bits_uop_stq_idx, (_GEN_4 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0])
    io_deq_bits_uop_pdst <= mux(io_empty_0, io_enq_bits_uop_pdst, (_GEN_5 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0])
    io_deq_bits_uop_is_amo <= mux(io_empty_0, io_enq_bits_uop_is_amo, (_GEN_6 >> deq_ptr_value)[0])
    io_deq_bits_uop_uses_stq <= mux(io_empty_0, io_enq_bits_uop_uses_stq, (_GEN_7 >> deq_ptr_value)[0])
    io_deq_bits_uop_dst_rtype <= mux(io_empty_0, io_enq_bits_uop_dst_rtype, (_GEN_8 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0])
    io_deq_bits_uop_fp_val <= mux(io_empty_0, io_enq_bits_uop_fp_val, (_GEN_9 >> deq_ptr_value)[0])
    io_deq_bits_data <= mux(io_empty_0, io_enq_bits_data, _ram_ext_R0_data[64..0])
    io_deq_bits_predicated <= ((~io_empty_0) & _ram_ext_R0_data[65])
    io_deq_bits_fflags_valid <= mux(io_empty_0, io_enq_bits_fflags_valid, _ram_ext_R0_data[66])
    io_deq_bits_fflags_bits_uop_rob_idx <= mux(io_empty_0, io_enq_bits_fflags_bits_uop_rob_idx, _ram_ext_R0_data[71..67])
    io_deq_bits_fflags_bits_flags <= mux(io_empty_0, io_enq_bits_fflags_bits_flags, _ram_ext_R0_data[76..72])
    io_empty <= io_empty_0
    ram_ext_R0_en <= lit(1, width: 1)
    ram_ext_W0_data <= cat(
      io_enq_bits_fflags_bits_flags, io_enq_bits_fflags_bits_uop_rob_idx, io_enq_bits_fflags_valid,
      lit(0, width: 1), io_enq_bits_data
    )
  end
end
