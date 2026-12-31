# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BranchKillableQueue.sv:59 (fixed configuration)
class BranchKillableQueue < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BranchKillableQueue"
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
  input :io_enq_bits_addr, width: 40
  input :io_enq_bits_data, width: 64
  input :io_enq_bits_is_hella
  input :io_enq_bits_tag_match
  input :io_enq_bits_old_meta_coh_state, width: 2
  input :io_enq_bits_old_meta_tag, width: 20
  input :io_enq_bits_way_en, width: 4
  input :io_enq_bits_sdq_id, width: 5
  input :io_deq_ready
  output :io_deq_valid
  output :io_deq_bits_uop_uopc, width: 7
  output :io_deq_bits_uop_inst, width: 32
  output :io_deq_bits_uop_debug_inst, width: 32
  output :io_deq_bits_uop_is_rvc
  output :io_deq_bits_uop_debug_pc, width: 40
  output :io_deq_bits_uop_iq_type, width: 3
  output :io_deq_bits_uop_fu_code, width: 10
  output :io_deq_bits_uop_ctrl_br_type, width: 4
  output :io_deq_bits_uop_ctrl_op1_sel, width: 2
  output :io_deq_bits_uop_ctrl_op2_sel, width: 3
  output :io_deq_bits_uop_ctrl_imm_sel, width: 3
  output :io_deq_bits_uop_ctrl_op_fcn, width: 5
  output :io_deq_bits_uop_ctrl_fcn_dw
  output :io_deq_bits_uop_ctrl_csr_cmd, width: 3
  output :io_deq_bits_uop_ctrl_is_load
  output :io_deq_bits_uop_ctrl_is_sta
  output :io_deq_bits_uop_ctrl_is_std
  output :io_deq_bits_uop_iw_state, width: 2
  output :io_deq_bits_uop_iw_p1_poisoned
  output :io_deq_bits_uop_iw_p2_poisoned
  output :io_deq_bits_uop_is_br
  output :io_deq_bits_uop_is_jalr
  output :io_deq_bits_uop_is_jal
  output :io_deq_bits_uop_is_sfb
  output :io_deq_bits_uop_br_mask, width: 8
  output :io_deq_bits_uop_br_tag, width: 3
  output :io_deq_bits_uop_ftq_idx, width: 4
  output :io_deq_bits_uop_edge_inst
  output :io_deq_bits_uop_pc_lob, width: 6
  output :io_deq_bits_uop_taken
  output :io_deq_bits_uop_imm_packed, width: 20
  output :io_deq_bits_uop_csr_addr, width: 12
  output :io_deq_bits_uop_rob_idx, width: 5
  output :io_deq_bits_uop_ldq_idx, width: 3
  output :io_deq_bits_uop_stq_idx, width: 3
  output :io_deq_bits_uop_rxq_idx, width: 2
  output :io_deq_bits_uop_pdst, width: 6
  output :io_deq_bits_uop_prs1, width: 6
  output :io_deq_bits_uop_prs2, width: 6
  output :io_deq_bits_uop_prs3, width: 6
  output :io_deq_bits_uop_ppred, width: 4
  output :io_deq_bits_uop_prs1_busy
  output :io_deq_bits_uop_prs2_busy
  output :io_deq_bits_uop_prs3_busy
  output :io_deq_bits_uop_ppred_busy
  output :io_deq_bits_uop_stale_pdst, width: 6
  output :io_deq_bits_uop_exception
  output :io_deq_bits_uop_exc_cause, width: 64
  output :io_deq_bits_uop_bypassable
  output :io_deq_bits_uop_mem_cmd, width: 5
  output :io_deq_bits_uop_mem_size, width: 2
  output :io_deq_bits_uop_mem_signed
  output :io_deq_bits_uop_is_fence
  output :io_deq_bits_uop_is_fencei
  output :io_deq_bits_uop_is_amo
  output :io_deq_bits_uop_uses_ldq
  output :io_deq_bits_uop_uses_stq
  output :io_deq_bits_uop_is_sys_pc2epc
  output :io_deq_bits_uop_is_unique
  output :io_deq_bits_uop_flush_on_commit
  output :io_deq_bits_uop_ldst_is_rs1
  output :io_deq_bits_uop_ldst, width: 6
  output :io_deq_bits_uop_lrs1, width: 6
  output :io_deq_bits_uop_lrs2, width: 6
  output :io_deq_bits_uop_lrs3, width: 6
  output :io_deq_bits_uop_ldst_val
  output :io_deq_bits_uop_dst_rtype, width: 2
  output :io_deq_bits_uop_lrs1_rtype, width: 2
  output :io_deq_bits_uop_lrs2_rtype, width: 2
  output :io_deq_bits_uop_frs3_en
  output :io_deq_bits_uop_fp_val
  output :io_deq_bits_uop_fp_single
  output :io_deq_bits_uop_xcpt_pf_if
  output :io_deq_bits_uop_xcpt_ae_if
  output :io_deq_bits_uop_xcpt_ma_if
  output :io_deq_bits_uop_bp_debug_if
  output :io_deq_bits_uop_bp_xcpt_if
  output :io_deq_bits_uop_debug_fsrc, width: 2
  output :io_deq_bits_uop_debug_tsrc, width: 2
  output :io_deq_bits_addr, width: 40
  output :io_deq_bits_is_hella
  output :io_deq_bits_sdq_id, width: 5
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_flush
  output :io_empty

  wire :_ram_ext_R0_data, width: 46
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
  wire :valids_14
  wire :valids_15
  wire :uops_0_uopc, width: 7
  wire :uops_0_inst, width: 32
  wire :uops_0_debug_inst, width: 32
  wire :uops_0_is_rvc
  wire :uops_0_debug_pc, width: 40
  wire :uops_0_iq_type, width: 3
  wire :uops_0_fu_code, width: 10
  wire :uops_0_ctrl_br_type, width: 4
  wire :uops_0_ctrl_op1_sel, width: 2
  wire :uops_0_ctrl_op2_sel, width: 3
  wire :uops_0_ctrl_imm_sel, width: 3
  wire :uops_0_ctrl_op_fcn, width: 5
  wire :uops_0_ctrl_fcn_dw
  wire :uops_0_ctrl_csr_cmd, width: 3
  wire :uops_0_ctrl_is_load
  wire :uops_0_ctrl_is_sta
  wire :uops_0_ctrl_is_std
  wire :uops_0_iw_state, width: 2
  wire :uops_0_iw_p1_poisoned
  wire :uops_0_iw_p2_poisoned
  wire :uops_0_is_br
  wire :uops_0_is_jalr
  wire :uops_0_is_jal
  wire :uops_0_is_sfb
  wire :uops_0_br_mask, width: 8
  wire :uops_0_br_tag, width: 3
  wire :uops_0_ftq_idx, width: 4
  wire :uops_0_edge_inst
  wire :uops_0_pc_lob, width: 6
  wire :uops_0_taken
  wire :uops_0_imm_packed, width: 20
  wire :uops_0_csr_addr, width: 12
  wire :uops_0_rob_idx, width: 5
  wire :uops_0_ldq_idx, width: 3
  wire :uops_0_stq_idx, width: 3
  wire :uops_0_rxq_idx, width: 2
  wire :uops_0_pdst, width: 6
  wire :uops_0_prs1, width: 6
  wire :uops_0_prs2, width: 6
  wire :uops_0_prs3, width: 6
  wire :uops_0_ppred, width: 4
  wire :uops_0_prs1_busy
  wire :uops_0_prs2_busy
  wire :uops_0_prs3_busy
  wire :uops_0_ppred_busy
  wire :uops_0_stale_pdst, width: 6
  wire :uops_0_exception
  wire :uops_0_exc_cause, width: 64
  wire :uops_0_bypassable
  wire :uops_0_mem_cmd, width: 5
  wire :uops_0_mem_size, width: 2
  wire :uops_0_mem_signed
  wire :uops_0_is_fence
  wire :uops_0_is_fencei
  wire :uops_0_is_amo
  wire :uops_0_uses_ldq
  wire :uops_0_uses_stq
  wire :uops_0_is_sys_pc2epc
  wire :uops_0_is_unique
  wire :uops_0_flush_on_commit
  wire :uops_0_ldst_is_rs1
  wire :uops_0_ldst, width: 6
  wire :uops_0_lrs1, width: 6
  wire :uops_0_lrs2, width: 6
  wire :uops_0_lrs3, width: 6
  wire :uops_0_ldst_val
  wire :uops_0_dst_rtype, width: 2
  wire :uops_0_lrs1_rtype, width: 2
  wire :uops_0_lrs2_rtype, width: 2
  wire :uops_0_frs3_en
  wire :uops_0_fp_val
  wire :uops_0_fp_single
  wire :uops_0_xcpt_pf_if
  wire :uops_0_xcpt_ae_if
  wire :uops_0_xcpt_ma_if
  wire :uops_0_bp_debug_if
  wire :uops_0_bp_xcpt_if
  wire :uops_0_debug_fsrc, width: 2
  wire :uops_0_debug_tsrc, width: 2
  wire :uops_1_uopc, width: 7
  wire :uops_1_inst, width: 32
  wire :uops_1_debug_inst, width: 32
  wire :uops_1_is_rvc
  wire :uops_1_debug_pc, width: 40
  wire :uops_1_iq_type, width: 3
  wire :uops_1_fu_code, width: 10
  wire :uops_1_ctrl_br_type, width: 4
  wire :uops_1_ctrl_op1_sel, width: 2
  wire :uops_1_ctrl_op2_sel, width: 3
  wire :uops_1_ctrl_imm_sel, width: 3
  wire :uops_1_ctrl_op_fcn, width: 5
  wire :uops_1_ctrl_fcn_dw
  wire :uops_1_ctrl_csr_cmd, width: 3
  wire :uops_1_ctrl_is_load
  wire :uops_1_ctrl_is_sta
  wire :uops_1_ctrl_is_std
  wire :uops_1_iw_state, width: 2
  wire :uops_1_iw_p1_poisoned
  wire :uops_1_iw_p2_poisoned
  wire :uops_1_is_br
  wire :uops_1_is_jalr
  wire :uops_1_is_jal
  wire :uops_1_is_sfb
  wire :uops_1_br_mask, width: 8
  wire :uops_1_br_tag, width: 3
  wire :uops_1_ftq_idx, width: 4
  wire :uops_1_edge_inst
  wire :uops_1_pc_lob, width: 6
  wire :uops_1_taken
  wire :uops_1_imm_packed, width: 20
  wire :uops_1_csr_addr, width: 12
  wire :uops_1_rob_idx, width: 5
  wire :uops_1_ldq_idx, width: 3
  wire :uops_1_stq_idx, width: 3
  wire :uops_1_rxq_idx, width: 2
  wire :uops_1_pdst, width: 6
  wire :uops_1_prs1, width: 6
  wire :uops_1_prs2, width: 6
  wire :uops_1_prs3, width: 6
  wire :uops_1_ppred, width: 4
  wire :uops_1_prs1_busy
  wire :uops_1_prs2_busy
  wire :uops_1_prs3_busy
  wire :uops_1_ppred_busy
  wire :uops_1_stale_pdst, width: 6
  wire :uops_1_exception
  wire :uops_1_exc_cause, width: 64
  wire :uops_1_bypassable
  wire :uops_1_mem_cmd, width: 5
  wire :uops_1_mem_size, width: 2
  wire :uops_1_mem_signed
  wire :uops_1_is_fence
  wire :uops_1_is_fencei
  wire :uops_1_is_amo
  wire :uops_1_uses_ldq
  wire :uops_1_uses_stq
  wire :uops_1_is_sys_pc2epc
  wire :uops_1_is_unique
  wire :uops_1_flush_on_commit
  wire :uops_1_ldst_is_rs1
  wire :uops_1_ldst, width: 6
  wire :uops_1_lrs1, width: 6
  wire :uops_1_lrs2, width: 6
  wire :uops_1_lrs3, width: 6
  wire :uops_1_ldst_val
  wire :uops_1_dst_rtype, width: 2
  wire :uops_1_lrs1_rtype, width: 2
  wire :uops_1_lrs2_rtype, width: 2
  wire :uops_1_frs3_en
  wire :uops_1_fp_val
  wire :uops_1_fp_single
  wire :uops_1_xcpt_pf_if
  wire :uops_1_xcpt_ae_if
  wire :uops_1_xcpt_ma_if
  wire :uops_1_bp_debug_if
  wire :uops_1_bp_xcpt_if
  wire :uops_1_debug_fsrc, width: 2
  wire :uops_1_debug_tsrc, width: 2
  wire :uops_2_uopc, width: 7
  wire :uops_2_inst, width: 32
  wire :uops_2_debug_inst, width: 32
  wire :uops_2_is_rvc
  wire :uops_2_debug_pc, width: 40
  wire :uops_2_iq_type, width: 3
  wire :uops_2_fu_code, width: 10
  wire :uops_2_ctrl_br_type, width: 4
  wire :uops_2_ctrl_op1_sel, width: 2
  wire :uops_2_ctrl_op2_sel, width: 3
  wire :uops_2_ctrl_imm_sel, width: 3
  wire :uops_2_ctrl_op_fcn, width: 5
  wire :uops_2_ctrl_fcn_dw
  wire :uops_2_ctrl_csr_cmd, width: 3
  wire :uops_2_ctrl_is_load
  wire :uops_2_ctrl_is_sta
  wire :uops_2_ctrl_is_std
  wire :uops_2_iw_state, width: 2
  wire :uops_2_iw_p1_poisoned
  wire :uops_2_iw_p2_poisoned
  wire :uops_2_is_br
  wire :uops_2_is_jalr
  wire :uops_2_is_jal
  wire :uops_2_is_sfb
  wire :uops_2_br_mask, width: 8
  wire :uops_2_br_tag, width: 3
  wire :uops_2_ftq_idx, width: 4
  wire :uops_2_edge_inst
  wire :uops_2_pc_lob, width: 6
  wire :uops_2_taken
  wire :uops_2_imm_packed, width: 20
  wire :uops_2_csr_addr, width: 12
  wire :uops_2_rob_idx, width: 5
  wire :uops_2_ldq_idx, width: 3
  wire :uops_2_stq_idx, width: 3
  wire :uops_2_rxq_idx, width: 2
  wire :uops_2_pdst, width: 6
  wire :uops_2_prs1, width: 6
  wire :uops_2_prs2, width: 6
  wire :uops_2_prs3, width: 6
  wire :uops_2_ppred, width: 4
  wire :uops_2_prs1_busy
  wire :uops_2_prs2_busy
  wire :uops_2_prs3_busy
  wire :uops_2_ppred_busy
  wire :uops_2_stale_pdst, width: 6
  wire :uops_2_exception
  wire :uops_2_exc_cause, width: 64
  wire :uops_2_bypassable
  wire :uops_2_mem_cmd, width: 5
  wire :uops_2_mem_size, width: 2
  wire :uops_2_mem_signed
  wire :uops_2_is_fence
  wire :uops_2_is_fencei
  wire :uops_2_is_amo
  wire :uops_2_uses_ldq
  wire :uops_2_uses_stq
  wire :uops_2_is_sys_pc2epc
  wire :uops_2_is_unique
  wire :uops_2_flush_on_commit
  wire :uops_2_ldst_is_rs1
  wire :uops_2_ldst, width: 6
  wire :uops_2_lrs1, width: 6
  wire :uops_2_lrs2, width: 6
  wire :uops_2_lrs3, width: 6
  wire :uops_2_ldst_val
  wire :uops_2_dst_rtype, width: 2
  wire :uops_2_lrs1_rtype, width: 2
  wire :uops_2_lrs2_rtype, width: 2
  wire :uops_2_frs3_en
  wire :uops_2_fp_val
  wire :uops_2_fp_single
  wire :uops_2_xcpt_pf_if
  wire :uops_2_xcpt_ae_if
  wire :uops_2_xcpt_ma_if
  wire :uops_2_bp_debug_if
  wire :uops_2_bp_xcpt_if
  wire :uops_2_debug_fsrc, width: 2
  wire :uops_2_debug_tsrc, width: 2
  wire :uops_3_uopc, width: 7
  wire :uops_3_inst, width: 32
  wire :uops_3_debug_inst, width: 32
  wire :uops_3_is_rvc
  wire :uops_3_debug_pc, width: 40
  wire :uops_3_iq_type, width: 3
  wire :uops_3_fu_code, width: 10
  wire :uops_3_ctrl_br_type, width: 4
  wire :uops_3_ctrl_op1_sel, width: 2
  wire :uops_3_ctrl_op2_sel, width: 3
  wire :uops_3_ctrl_imm_sel, width: 3
  wire :uops_3_ctrl_op_fcn, width: 5
  wire :uops_3_ctrl_fcn_dw
  wire :uops_3_ctrl_csr_cmd, width: 3
  wire :uops_3_ctrl_is_load
  wire :uops_3_ctrl_is_sta
  wire :uops_3_ctrl_is_std
  wire :uops_3_iw_state, width: 2
  wire :uops_3_iw_p1_poisoned
  wire :uops_3_iw_p2_poisoned
  wire :uops_3_is_br
  wire :uops_3_is_jalr
  wire :uops_3_is_jal
  wire :uops_3_is_sfb
  wire :uops_3_br_mask, width: 8
  wire :uops_3_br_tag, width: 3
  wire :uops_3_ftq_idx, width: 4
  wire :uops_3_edge_inst
  wire :uops_3_pc_lob, width: 6
  wire :uops_3_taken
  wire :uops_3_imm_packed, width: 20
  wire :uops_3_csr_addr, width: 12
  wire :uops_3_rob_idx, width: 5
  wire :uops_3_ldq_idx, width: 3
  wire :uops_3_stq_idx, width: 3
  wire :uops_3_rxq_idx, width: 2
  wire :uops_3_pdst, width: 6
  wire :uops_3_prs1, width: 6
  wire :uops_3_prs2, width: 6
  wire :uops_3_prs3, width: 6
  wire :uops_3_ppred, width: 4
  wire :uops_3_prs1_busy
  wire :uops_3_prs2_busy
  wire :uops_3_prs3_busy
  wire :uops_3_ppred_busy
  wire :uops_3_stale_pdst, width: 6
  wire :uops_3_exception
  wire :uops_3_exc_cause, width: 64
  wire :uops_3_bypassable
  wire :uops_3_mem_cmd, width: 5
  wire :uops_3_mem_size, width: 2
  wire :uops_3_mem_signed
  wire :uops_3_is_fence
  wire :uops_3_is_fencei
  wire :uops_3_is_amo
  wire :uops_3_uses_ldq
  wire :uops_3_uses_stq
  wire :uops_3_is_sys_pc2epc
  wire :uops_3_is_unique
  wire :uops_3_flush_on_commit
  wire :uops_3_ldst_is_rs1
  wire :uops_3_ldst, width: 6
  wire :uops_3_lrs1, width: 6
  wire :uops_3_lrs2, width: 6
  wire :uops_3_lrs3, width: 6
  wire :uops_3_ldst_val
  wire :uops_3_dst_rtype, width: 2
  wire :uops_3_lrs1_rtype, width: 2
  wire :uops_3_lrs2_rtype, width: 2
  wire :uops_3_frs3_en
  wire :uops_3_fp_val
  wire :uops_3_fp_single
  wire :uops_3_xcpt_pf_if
  wire :uops_3_xcpt_ae_if
  wire :uops_3_xcpt_ma_if
  wire :uops_3_bp_debug_if
  wire :uops_3_bp_xcpt_if
  wire :uops_3_debug_fsrc, width: 2
  wire :uops_3_debug_tsrc, width: 2
  wire :uops_4_uopc, width: 7
  wire :uops_4_inst, width: 32
  wire :uops_4_debug_inst, width: 32
  wire :uops_4_is_rvc
  wire :uops_4_debug_pc, width: 40
  wire :uops_4_iq_type, width: 3
  wire :uops_4_fu_code, width: 10
  wire :uops_4_ctrl_br_type, width: 4
  wire :uops_4_ctrl_op1_sel, width: 2
  wire :uops_4_ctrl_op2_sel, width: 3
  wire :uops_4_ctrl_imm_sel, width: 3
  wire :uops_4_ctrl_op_fcn, width: 5
  wire :uops_4_ctrl_fcn_dw
  wire :uops_4_ctrl_csr_cmd, width: 3
  wire :uops_4_ctrl_is_load
  wire :uops_4_ctrl_is_sta
  wire :uops_4_ctrl_is_std
  wire :uops_4_iw_state, width: 2
  wire :uops_4_iw_p1_poisoned
  wire :uops_4_iw_p2_poisoned
  wire :uops_4_is_br
  wire :uops_4_is_jalr
  wire :uops_4_is_jal
  wire :uops_4_is_sfb
  wire :uops_4_br_mask, width: 8
  wire :uops_4_br_tag, width: 3
  wire :uops_4_ftq_idx, width: 4
  wire :uops_4_edge_inst
  wire :uops_4_pc_lob, width: 6
  wire :uops_4_taken
  wire :uops_4_imm_packed, width: 20
  wire :uops_4_csr_addr, width: 12
  wire :uops_4_rob_idx, width: 5
  wire :uops_4_ldq_idx, width: 3
  wire :uops_4_stq_idx, width: 3
  wire :uops_4_rxq_idx, width: 2
  wire :uops_4_pdst, width: 6
  wire :uops_4_prs1, width: 6
  wire :uops_4_prs2, width: 6
  wire :uops_4_prs3, width: 6
  wire :uops_4_ppred, width: 4
  wire :uops_4_prs1_busy
  wire :uops_4_prs2_busy
  wire :uops_4_prs3_busy
  wire :uops_4_ppred_busy
  wire :uops_4_stale_pdst, width: 6
  wire :uops_4_exception
  wire :uops_4_exc_cause, width: 64
  wire :uops_4_bypassable
  wire :uops_4_mem_cmd, width: 5
  wire :uops_4_mem_size, width: 2
  wire :uops_4_mem_signed
  wire :uops_4_is_fence
  wire :uops_4_is_fencei
  wire :uops_4_is_amo
  wire :uops_4_uses_ldq
  wire :uops_4_uses_stq
  wire :uops_4_is_sys_pc2epc
  wire :uops_4_is_unique
  wire :uops_4_flush_on_commit
  wire :uops_4_ldst_is_rs1
  wire :uops_4_ldst, width: 6
  wire :uops_4_lrs1, width: 6
  wire :uops_4_lrs2, width: 6
  wire :uops_4_lrs3, width: 6
  wire :uops_4_ldst_val
  wire :uops_4_dst_rtype, width: 2
  wire :uops_4_lrs1_rtype, width: 2
  wire :uops_4_lrs2_rtype, width: 2
  wire :uops_4_frs3_en
  wire :uops_4_fp_val
  wire :uops_4_fp_single
  wire :uops_4_xcpt_pf_if
  wire :uops_4_xcpt_ae_if
  wire :uops_4_xcpt_ma_if
  wire :uops_4_bp_debug_if
  wire :uops_4_bp_xcpt_if
  wire :uops_4_debug_fsrc, width: 2
  wire :uops_4_debug_tsrc, width: 2
  wire :uops_5_uopc, width: 7
  wire :uops_5_inst, width: 32
  wire :uops_5_debug_inst, width: 32
  wire :uops_5_is_rvc
  wire :uops_5_debug_pc, width: 40
  wire :uops_5_iq_type, width: 3
  wire :uops_5_fu_code, width: 10
  wire :uops_5_ctrl_br_type, width: 4
  wire :uops_5_ctrl_op1_sel, width: 2
  wire :uops_5_ctrl_op2_sel, width: 3
  wire :uops_5_ctrl_imm_sel, width: 3
  wire :uops_5_ctrl_op_fcn, width: 5
  wire :uops_5_ctrl_fcn_dw
  wire :uops_5_ctrl_csr_cmd, width: 3
  wire :uops_5_ctrl_is_load
  wire :uops_5_ctrl_is_sta
  wire :uops_5_ctrl_is_std
  wire :uops_5_iw_state, width: 2
  wire :uops_5_iw_p1_poisoned
  wire :uops_5_iw_p2_poisoned
  wire :uops_5_is_br
  wire :uops_5_is_jalr
  wire :uops_5_is_jal
  wire :uops_5_is_sfb
  wire :uops_5_br_mask, width: 8
  wire :uops_5_br_tag, width: 3
  wire :uops_5_ftq_idx, width: 4
  wire :uops_5_edge_inst
  wire :uops_5_pc_lob, width: 6
  wire :uops_5_taken
  wire :uops_5_imm_packed, width: 20
  wire :uops_5_csr_addr, width: 12
  wire :uops_5_rob_idx, width: 5
  wire :uops_5_ldq_idx, width: 3
  wire :uops_5_stq_idx, width: 3
  wire :uops_5_rxq_idx, width: 2
  wire :uops_5_pdst, width: 6
  wire :uops_5_prs1, width: 6
  wire :uops_5_prs2, width: 6
  wire :uops_5_prs3, width: 6
  wire :uops_5_ppred, width: 4
  wire :uops_5_prs1_busy
  wire :uops_5_prs2_busy
  wire :uops_5_prs3_busy
  wire :uops_5_ppred_busy
  wire :uops_5_stale_pdst, width: 6
  wire :uops_5_exception
  wire :uops_5_exc_cause, width: 64
  wire :uops_5_bypassable
  wire :uops_5_mem_cmd, width: 5
  wire :uops_5_mem_size, width: 2
  wire :uops_5_mem_signed
  wire :uops_5_is_fence
  wire :uops_5_is_fencei
  wire :uops_5_is_amo
  wire :uops_5_uses_ldq
  wire :uops_5_uses_stq
  wire :uops_5_is_sys_pc2epc
  wire :uops_5_is_unique
  wire :uops_5_flush_on_commit
  wire :uops_5_ldst_is_rs1
  wire :uops_5_ldst, width: 6
  wire :uops_5_lrs1, width: 6
  wire :uops_5_lrs2, width: 6
  wire :uops_5_lrs3, width: 6
  wire :uops_5_ldst_val
  wire :uops_5_dst_rtype, width: 2
  wire :uops_5_lrs1_rtype, width: 2
  wire :uops_5_lrs2_rtype, width: 2
  wire :uops_5_frs3_en
  wire :uops_5_fp_val
  wire :uops_5_fp_single
  wire :uops_5_xcpt_pf_if
  wire :uops_5_xcpt_ae_if
  wire :uops_5_xcpt_ma_if
  wire :uops_5_bp_debug_if
  wire :uops_5_bp_xcpt_if
  wire :uops_5_debug_fsrc, width: 2
  wire :uops_5_debug_tsrc, width: 2
  wire :uops_6_uopc, width: 7
  wire :uops_6_inst, width: 32
  wire :uops_6_debug_inst, width: 32
  wire :uops_6_is_rvc
  wire :uops_6_debug_pc, width: 40
  wire :uops_6_iq_type, width: 3
  wire :uops_6_fu_code, width: 10
  wire :uops_6_ctrl_br_type, width: 4
  wire :uops_6_ctrl_op1_sel, width: 2
  wire :uops_6_ctrl_op2_sel, width: 3
  wire :uops_6_ctrl_imm_sel, width: 3
  wire :uops_6_ctrl_op_fcn, width: 5
  wire :uops_6_ctrl_fcn_dw
  wire :uops_6_ctrl_csr_cmd, width: 3
  wire :uops_6_ctrl_is_load
  wire :uops_6_ctrl_is_sta
  wire :uops_6_ctrl_is_std
  wire :uops_6_iw_state, width: 2
  wire :uops_6_iw_p1_poisoned
  wire :uops_6_iw_p2_poisoned
  wire :uops_6_is_br
  wire :uops_6_is_jalr
  wire :uops_6_is_jal
  wire :uops_6_is_sfb
  wire :uops_6_br_mask, width: 8
  wire :uops_6_br_tag, width: 3
  wire :uops_6_ftq_idx, width: 4
  wire :uops_6_edge_inst
  wire :uops_6_pc_lob, width: 6
  wire :uops_6_taken
  wire :uops_6_imm_packed, width: 20
  wire :uops_6_csr_addr, width: 12
  wire :uops_6_rob_idx, width: 5
  wire :uops_6_ldq_idx, width: 3
  wire :uops_6_stq_idx, width: 3
  wire :uops_6_rxq_idx, width: 2
  wire :uops_6_pdst, width: 6
  wire :uops_6_prs1, width: 6
  wire :uops_6_prs2, width: 6
  wire :uops_6_prs3, width: 6
  wire :uops_6_ppred, width: 4
  wire :uops_6_prs1_busy
  wire :uops_6_prs2_busy
  wire :uops_6_prs3_busy
  wire :uops_6_ppred_busy
  wire :uops_6_stale_pdst, width: 6
  wire :uops_6_exception
  wire :uops_6_exc_cause, width: 64
  wire :uops_6_bypassable
  wire :uops_6_mem_cmd, width: 5
  wire :uops_6_mem_size, width: 2
  wire :uops_6_mem_signed
  wire :uops_6_is_fence
  wire :uops_6_is_fencei
  wire :uops_6_is_amo
  wire :uops_6_uses_ldq
  wire :uops_6_uses_stq
  wire :uops_6_is_sys_pc2epc
  wire :uops_6_is_unique
  wire :uops_6_flush_on_commit
  wire :uops_6_ldst_is_rs1
  wire :uops_6_ldst, width: 6
  wire :uops_6_lrs1, width: 6
  wire :uops_6_lrs2, width: 6
  wire :uops_6_lrs3, width: 6
  wire :uops_6_ldst_val
  wire :uops_6_dst_rtype, width: 2
  wire :uops_6_lrs1_rtype, width: 2
  wire :uops_6_lrs2_rtype, width: 2
  wire :uops_6_frs3_en
  wire :uops_6_fp_val
  wire :uops_6_fp_single
  wire :uops_6_xcpt_pf_if
  wire :uops_6_xcpt_ae_if
  wire :uops_6_xcpt_ma_if
  wire :uops_6_bp_debug_if
  wire :uops_6_bp_xcpt_if
  wire :uops_6_debug_fsrc, width: 2
  wire :uops_6_debug_tsrc, width: 2
  wire :uops_7_uopc, width: 7
  wire :uops_7_inst, width: 32
  wire :uops_7_debug_inst, width: 32
  wire :uops_7_is_rvc
  wire :uops_7_debug_pc, width: 40
  wire :uops_7_iq_type, width: 3
  wire :uops_7_fu_code, width: 10
  wire :uops_7_ctrl_br_type, width: 4
  wire :uops_7_ctrl_op1_sel, width: 2
  wire :uops_7_ctrl_op2_sel, width: 3
  wire :uops_7_ctrl_imm_sel, width: 3
  wire :uops_7_ctrl_op_fcn, width: 5
  wire :uops_7_ctrl_fcn_dw
  wire :uops_7_ctrl_csr_cmd, width: 3
  wire :uops_7_ctrl_is_load
  wire :uops_7_ctrl_is_sta
  wire :uops_7_ctrl_is_std
  wire :uops_7_iw_state, width: 2
  wire :uops_7_iw_p1_poisoned
  wire :uops_7_iw_p2_poisoned
  wire :uops_7_is_br
  wire :uops_7_is_jalr
  wire :uops_7_is_jal
  wire :uops_7_is_sfb
  wire :uops_7_br_mask, width: 8
  wire :uops_7_br_tag, width: 3
  wire :uops_7_ftq_idx, width: 4
  wire :uops_7_edge_inst
  wire :uops_7_pc_lob, width: 6
  wire :uops_7_taken
  wire :uops_7_imm_packed, width: 20
  wire :uops_7_csr_addr, width: 12
  wire :uops_7_rob_idx, width: 5
  wire :uops_7_ldq_idx, width: 3
  wire :uops_7_stq_idx, width: 3
  wire :uops_7_rxq_idx, width: 2
  wire :uops_7_pdst, width: 6
  wire :uops_7_prs1, width: 6
  wire :uops_7_prs2, width: 6
  wire :uops_7_prs3, width: 6
  wire :uops_7_ppred, width: 4
  wire :uops_7_prs1_busy
  wire :uops_7_prs2_busy
  wire :uops_7_prs3_busy
  wire :uops_7_ppred_busy
  wire :uops_7_stale_pdst, width: 6
  wire :uops_7_exception
  wire :uops_7_exc_cause, width: 64
  wire :uops_7_bypassable
  wire :uops_7_mem_cmd, width: 5
  wire :uops_7_mem_size, width: 2
  wire :uops_7_mem_signed
  wire :uops_7_is_fence
  wire :uops_7_is_fencei
  wire :uops_7_is_amo
  wire :uops_7_uses_ldq
  wire :uops_7_uses_stq
  wire :uops_7_is_sys_pc2epc
  wire :uops_7_is_unique
  wire :uops_7_flush_on_commit
  wire :uops_7_ldst_is_rs1
  wire :uops_7_ldst, width: 6
  wire :uops_7_lrs1, width: 6
  wire :uops_7_lrs2, width: 6
  wire :uops_7_lrs3, width: 6
  wire :uops_7_ldst_val
  wire :uops_7_dst_rtype, width: 2
  wire :uops_7_lrs1_rtype, width: 2
  wire :uops_7_lrs2_rtype, width: 2
  wire :uops_7_frs3_en
  wire :uops_7_fp_val
  wire :uops_7_fp_single
  wire :uops_7_xcpt_pf_if
  wire :uops_7_xcpt_ae_if
  wire :uops_7_xcpt_ma_if
  wire :uops_7_bp_debug_if
  wire :uops_7_bp_xcpt_if
  wire :uops_7_debug_fsrc, width: 2
  wire :uops_7_debug_tsrc, width: 2
  wire :uops_8_uopc, width: 7
  wire :uops_8_inst, width: 32
  wire :uops_8_debug_inst, width: 32
  wire :uops_8_is_rvc
  wire :uops_8_debug_pc, width: 40
  wire :uops_8_iq_type, width: 3
  wire :uops_8_fu_code, width: 10
  wire :uops_8_ctrl_br_type, width: 4
  wire :uops_8_ctrl_op1_sel, width: 2
  wire :uops_8_ctrl_op2_sel, width: 3
  wire :uops_8_ctrl_imm_sel, width: 3
  wire :uops_8_ctrl_op_fcn, width: 5
  wire :uops_8_ctrl_fcn_dw
  wire :uops_8_ctrl_csr_cmd, width: 3
  wire :uops_8_ctrl_is_load
  wire :uops_8_ctrl_is_sta
  wire :uops_8_ctrl_is_std
  wire :uops_8_iw_state, width: 2
  wire :uops_8_iw_p1_poisoned
  wire :uops_8_iw_p2_poisoned
  wire :uops_8_is_br
  wire :uops_8_is_jalr
  wire :uops_8_is_jal
  wire :uops_8_is_sfb
  wire :uops_8_br_mask, width: 8
  wire :uops_8_br_tag, width: 3
  wire :uops_8_ftq_idx, width: 4
  wire :uops_8_edge_inst
  wire :uops_8_pc_lob, width: 6
  wire :uops_8_taken
  wire :uops_8_imm_packed, width: 20
  wire :uops_8_csr_addr, width: 12
  wire :uops_8_rob_idx, width: 5
  wire :uops_8_ldq_idx, width: 3
  wire :uops_8_stq_idx, width: 3
  wire :uops_8_rxq_idx, width: 2
  wire :uops_8_pdst, width: 6
  wire :uops_8_prs1, width: 6
  wire :uops_8_prs2, width: 6
  wire :uops_8_prs3, width: 6
  wire :uops_8_ppred, width: 4
  wire :uops_8_prs1_busy
  wire :uops_8_prs2_busy
  wire :uops_8_prs3_busy
  wire :uops_8_ppred_busy
  wire :uops_8_stale_pdst, width: 6
  wire :uops_8_exception
  wire :uops_8_exc_cause, width: 64
  wire :uops_8_bypassable
  wire :uops_8_mem_cmd, width: 5
  wire :uops_8_mem_size, width: 2
  wire :uops_8_mem_signed
  wire :uops_8_is_fence
  wire :uops_8_is_fencei
  wire :uops_8_is_amo
  wire :uops_8_uses_ldq
  wire :uops_8_uses_stq
  wire :uops_8_is_sys_pc2epc
  wire :uops_8_is_unique
  wire :uops_8_flush_on_commit
  wire :uops_8_ldst_is_rs1
  wire :uops_8_ldst, width: 6
  wire :uops_8_lrs1, width: 6
  wire :uops_8_lrs2, width: 6
  wire :uops_8_lrs3, width: 6
  wire :uops_8_ldst_val
  wire :uops_8_dst_rtype, width: 2
  wire :uops_8_lrs1_rtype, width: 2
  wire :uops_8_lrs2_rtype, width: 2
  wire :uops_8_frs3_en
  wire :uops_8_fp_val
  wire :uops_8_fp_single
  wire :uops_8_xcpt_pf_if
  wire :uops_8_xcpt_ae_if
  wire :uops_8_xcpt_ma_if
  wire :uops_8_bp_debug_if
  wire :uops_8_bp_xcpt_if
  wire :uops_8_debug_fsrc, width: 2
  wire :uops_8_debug_tsrc, width: 2
  wire :uops_9_uopc, width: 7
  wire :uops_9_inst, width: 32
  wire :uops_9_debug_inst, width: 32
  wire :uops_9_is_rvc
  wire :uops_9_debug_pc, width: 40
  wire :uops_9_iq_type, width: 3
  wire :uops_9_fu_code, width: 10
  wire :uops_9_ctrl_br_type, width: 4
  wire :uops_9_ctrl_op1_sel, width: 2
  wire :uops_9_ctrl_op2_sel, width: 3
  wire :uops_9_ctrl_imm_sel, width: 3
  wire :uops_9_ctrl_op_fcn, width: 5
  wire :uops_9_ctrl_fcn_dw
  wire :uops_9_ctrl_csr_cmd, width: 3
  wire :uops_9_ctrl_is_load
  wire :uops_9_ctrl_is_sta
  wire :uops_9_ctrl_is_std
  wire :uops_9_iw_state, width: 2
  wire :uops_9_iw_p1_poisoned
  wire :uops_9_iw_p2_poisoned
  wire :uops_9_is_br
  wire :uops_9_is_jalr
  wire :uops_9_is_jal
  wire :uops_9_is_sfb
  wire :uops_9_br_mask, width: 8
  wire :uops_9_br_tag, width: 3
  wire :uops_9_ftq_idx, width: 4
  wire :uops_9_edge_inst
  wire :uops_9_pc_lob, width: 6
  wire :uops_9_taken
  wire :uops_9_imm_packed, width: 20
  wire :uops_9_csr_addr, width: 12
  wire :uops_9_rob_idx, width: 5
  wire :uops_9_ldq_idx, width: 3
  wire :uops_9_stq_idx, width: 3
  wire :uops_9_rxq_idx, width: 2
  wire :uops_9_pdst, width: 6
  wire :uops_9_prs1, width: 6
  wire :uops_9_prs2, width: 6
  wire :uops_9_prs3, width: 6
  wire :uops_9_ppred, width: 4
  wire :uops_9_prs1_busy
  wire :uops_9_prs2_busy
  wire :uops_9_prs3_busy
  wire :uops_9_ppred_busy
  wire :uops_9_stale_pdst, width: 6
  wire :uops_9_exception
  wire :uops_9_exc_cause, width: 64
  wire :uops_9_bypassable
  wire :uops_9_mem_cmd, width: 5
  wire :uops_9_mem_size, width: 2
  wire :uops_9_mem_signed
  wire :uops_9_is_fence
  wire :uops_9_is_fencei
  wire :uops_9_is_amo
  wire :uops_9_uses_ldq
  wire :uops_9_uses_stq
  wire :uops_9_is_sys_pc2epc
  wire :uops_9_is_unique
  wire :uops_9_flush_on_commit
  wire :uops_9_ldst_is_rs1
  wire :uops_9_ldst, width: 6
  wire :uops_9_lrs1, width: 6
  wire :uops_9_lrs2, width: 6
  wire :uops_9_lrs3, width: 6
  wire :uops_9_ldst_val
  wire :uops_9_dst_rtype, width: 2
  wire :uops_9_lrs1_rtype, width: 2
  wire :uops_9_lrs2_rtype, width: 2
  wire :uops_9_frs3_en
  wire :uops_9_fp_val
  wire :uops_9_fp_single
  wire :uops_9_xcpt_pf_if
  wire :uops_9_xcpt_ae_if
  wire :uops_9_xcpt_ma_if
  wire :uops_9_bp_debug_if
  wire :uops_9_bp_xcpt_if
  wire :uops_9_debug_fsrc, width: 2
  wire :uops_9_debug_tsrc, width: 2
  wire :uops_10_uopc, width: 7
  wire :uops_10_inst, width: 32
  wire :uops_10_debug_inst, width: 32
  wire :uops_10_is_rvc
  wire :uops_10_debug_pc, width: 40
  wire :uops_10_iq_type, width: 3
  wire :uops_10_fu_code, width: 10
  wire :uops_10_ctrl_br_type, width: 4
  wire :uops_10_ctrl_op1_sel, width: 2
  wire :uops_10_ctrl_op2_sel, width: 3
  wire :uops_10_ctrl_imm_sel, width: 3
  wire :uops_10_ctrl_op_fcn, width: 5
  wire :uops_10_ctrl_fcn_dw
  wire :uops_10_ctrl_csr_cmd, width: 3
  wire :uops_10_ctrl_is_load
  wire :uops_10_ctrl_is_sta
  wire :uops_10_ctrl_is_std
  wire :uops_10_iw_state, width: 2
  wire :uops_10_iw_p1_poisoned
  wire :uops_10_iw_p2_poisoned
  wire :uops_10_is_br
  wire :uops_10_is_jalr
  wire :uops_10_is_jal
  wire :uops_10_is_sfb
  wire :uops_10_br_mask, width: 8
  wire :uops_10_br_tag, width: 3
  wire :uops_10_ftq_idx, width: 4
  wire :uops_10_edge_inst
  wire :uops_10_pc_lob, width: 6
  wire :uops_10_taken
  wire :uops_10_imm_packed, width: 20
  wire :uops_10_csr_addr, width: 12
  wire :uops_10_rob_idx, width: 5
  wire :uops_10_ldq_idx, width: 3
  wire :uops_10_stq_idx, width: 3
  wire :uops_10_rxq_idx, width: 2
  wire :uops_10_pdst, width: 6
  wire :uops_10_prs1, width: 6
  wire :uops_10_prs2, width: 6
  wire :uops_10_prs3, width: 6
  wire :uops_10_ppred, width: 4
  wire :uops_10_prs1_busy
  wire :uops_10_prs2_busy
  wire :uops_10_prs3_busy
  wire :uops_10_ppred_busy
  wire :uops_10_stale_pdst, width: 6
  wire :uops_10_exception
  wire :uops_10_exc_cause, width: 64
  wire :uops_10_bypassable
  wire :uops_10_mem_cmd, width: 5
  wire :uops_10_mem_size, width: 2
  wire :uops_10_mem_signed
  wire :uops_10_is_fence
  wire :uops_10_is_fencei
  wire :uops_10_is_amo
  wire :uops_10_uses_ldq
  wire :uops_10_uses_stq
  wire :uops_10_is_sys_pc2epc
  wire :uops_10_is_unique
  wire :uops_10_flush_on_commit
  wire :uops_10_ldst_is_rs1
  wire :uops_10_ldst, width: 6
  wire :uops_10_lrs1, width: 6
  wire :uops_10_lrs2, width: 6
  wire :uops_10_lrs3, width: 6
  wire :uops_10_ldst_val
  wire :uops_10_dst_rtype, width: 2
  wire :uops_10_lrs1_rtype, width: 2
  wire :uops_10_lrs2_rtype, width: 2
  wire :uops_10_frs3_en
  wire :uops_10_fp_val
  wire :uops_10_fp_single
  wire :uops_10_xcpt_pf_if
  wire :uops_10_xcpt_ae_if
  wire :uops_10_xcpt_ma_if
  wire :uops_10_bp_debug_if
  wire :uops_10_bp_xcpt_if
  wire :uops_10_debug_fsrc, width: 2
  wire :uops_10_debug_tsrc, width: 2
  wire :uops_11_uopc, width: 7
  wire :uops_11_inst, width: 32
  wire :uops_11_debug_inst, width: 32
  wire :uops_11_is_rvc
  wire :uops_11_debug_pc, width: 40
  wire :uops_11_iq_type, width: 3
  wire :uops_11_fu_code, width: 10
  wire :uops_11_ctrl_br_type, width: 4
  wire :uops_11_ctrl_op1_sel, width: 2
  wire :uops_11_ctrl_op2_sel, width: 3
  wire :uops_11_ctrl_imm_sel, width: 3
  wire :uops_11_ctrl_op_fcn, width: 5
  wire :uops_11_ctrl_fcn_dw
  wire :uops_11_ctrl_csr_cmd, width: 3
  wire :uops_11_ctrl_is_load
  wire :uops_11_ctrl_is_sta
  wire :uops_11_ctrl_is_std
  wire :uops_11_iw_state, width: 2
  wire :uops_11_iw_p1_poisoned
  wire :uops_11_iw_p2_poisoned
  wire :uops_11_is_br
  wire :uops_11_is_jalr
  wire :uops_11_is_jal
  wire :uops_11_is_sfb
  wire :uops_11_br_mask, width: 8
  wire :uops_11_br_tag, width: 3
  wire :uops_11_ftq_idx, width: 4
  wire :uops_11_edge_inst
  wire :uops_11_pc_lob, width: 6
  wire :uops_11_taken
  wire :uops_11_imm_packed, width: 20
  wire :uops_11_csr_addr, width: 12
  wire :uops_11_rob_idx, width: 5
  wire :uops_11_ldq_idx, width: 3
  wire :uops_11_stq_idx, width: 3
  wire :uops_11_rxq_idx, width: 2
  wire :uops_11_pdst, width: 6
  wire :uops_11_prs1, width: 6
  wire :uops_11_prs2, width: 6
  wire :uops_11_prs3, width: 6
  wire :uops_11_ppred, width: 4
  wire :uops_11_prs1_busy
  wire :uops_11_prs2_busy
  wire :uops_11_prs3_busy
  wire :uops_11_ppred_busy
  wire :uops_11_stale_pdst, width: 6
  wire :uops_11_exception
  wire :uops_11_exc_cause, width: 64
  wire :uops_11_bypassable
  wire :uops_11_mem_cmd, width: 5
  wire :uops_11_mem_size, width: 2
  wire :uops_11_mem_signed
  wire :uops_11_is_fence
  wire :uops_11_is_fencei
  wire :uops_11_is_amo
  wire :uops_11_uses_ldq
  wire :uops_11_uses_stq
  wire :uops_11_is_sys_pc2epc
  wire :uops_11_is_unique
  wire :uops_11_flush_on_commit
  wire :uops_11_ldst_is_rs1
  wire :uops_11_ldst, width: 6
  wire :uops_11_lrs1, width: 6
  wire :uops_11_lrs2, width: 6
  wire :uops_11_lrs3, width: 6
  wire :uops_11_ldst_val
  wire :uops_11_dst_rtype, width: 2
  wire :uops_11_lrs1_rtype, width: 2
  wire :uops_11_lrs2_rtype, width: 2
  wire :uops_11_frs3_en
  wire :uops_11_fp_val
  wire :uops_11_fp_single
  wire :uops_11_xcpt_pf_if
  wire :uops_11_xcpt_ae_if
  wire :uops_11_xcpt_ma_if
  wire :uops_11_bp_debug_if
  wire :uops_11_bp_xcpt_if
  wire :uops_11_debug_fsrc, width: 2
  wire :uops_11_debug_tsrc, width: 2
  wire :uops_12_uopc, width: 7
  wire :uops_12_inst, width: 32
  wire :uops_12_debug_inst, width: 32
  wire :uops_12_is_rvc
  wire :uops_12_debug_pc, width: 40
  wire :uops_12_iq_type, width: 3
  wire :uops_12_fu_code, width: 10
  wire :uops_12_ctrl_br_type, width: 4
  wire :uops_12_ctrl_op1_sel, width: 2
  wire :uops_12_ctrl_op2_sel, width: 3
  wire :uops_12_ctrl_imm_sel, width: 3
  wire :uops_12_ctrl_op_fcn, width: 5
  wire :uops_12_ctrl_fcn_dw
  wire :uops_12_ctrl_csr_cmd, width: 3
  wire :uops_12_ctrl_is_load
  wire :uops_12_ctrl_is_sta
  wire :uops_12_ctrl_is_std
  wire :uops_12_iw_state, width: 2
  wire :uops_12_iw_p1_poisoned
  wire :uops_12_iw_p2_poisoned
  wire :uops_12_is_br
  wire :uops_12_is_jalr
  wire :uops_12_is_jal
  wire :uops_12_is_sfb
  wire :uops_12_br_mask, width: 8
  wire :uops_12_br_tag, width: 3
  wire :uops_12_ftq_idx, width: 4
  wire :uops_12_edge_inst
  wire :uops_12_pc_lob, width: 6
  wire :uops_12_taken
  wire :uops_12_imm_packed, width: 20
  wire :uops_12_csr_addr, width: 12
  wire :uops_12_rob_idx, width: 5
  wire :uops_12_ldq_idx, width: 3
  wire :uops_12_stq_idx, width: 3
  wire :uops_12_rxq_idx, width: 2
  wire :uops_12_pdst, width: 6
  wire :uops_12_prs1, width: 6
  wire :uops_12_prs2, width: 6
  wire :uops_12_prs3, width: 6
  wire :uops_12_ppred, width: 4
  wire :uops_12_prs1_busy
  wire :uops_12_prs2_busy
  wire :uops_12_prs3_busy
  wire :uops_12_ppred_busy
  wire :uops_12_stale_pdst, width: 6
  wire :uops_12_exception
  wire :uops_12_exc_cause, width: 64
  wire :uops_12_bypassable
  wire :uops_12_mem_cmd, width: 5
  wire :uops_12_mem_size, width: 2
  wire :uops_12_mem_signed
  wire :uops_12_is_fence
  wire :uops_12_is_fencei
  wire :uops_12_is_amo
  wire :uops_12_uses_ldq
  wire :uops_12_uses_stq
  wire :uops_12_is_sys_pc2epc
  wire :uops_12_is_unique
  wire :uops_12_flush_on_commit
  wire :uops_12_ldst_is_rs1
  wire :uops_12_ldst, width: 6
  wire :uops_12_lrs1, width: 6
  wire :uops_12_lrs2, width: 6
  wire :uops_12_lrs3, width: 6
  wire :uops_12_ldst_val
  wire :uops_12_dst_rtype, width: 2
  wire :uops_12_lrs1_rtype, width: 2
  wire :uops_12_lrs2_rtype, width: 2
  wire :uops_12_frs3_en
  wire :uops_12_fp_val
  wire :uops_12_fp_single
  wire :uops_12_xcpt_pf_if
  wire :uops_12_xcpt_ae_if
  wire :uops_12_xcpt_ma_if
  wire :uops_12_bp_debug_if
  wire :uops_12_bp_xcpt_if
  wire :uops_12_debug_fsrc, width: 2
  wire :uops_12_debug_tsrc, width: 2
  wire :uops_13_uopc, width: 7
  wire :uops_13_inst, width: 32
  wire :uops_13_debug_inst, width: 32
  wire :uops_13_is_rvc
  wire :uops_13_debug_pc, width: 40
  wire :uops_13_iq_type, width: 3
  wire :uops_13_fu_code, width: 10
  wire :uops_13_ctrl_br_type, width: 4
  wire :uops_13_ctrl_op1_sel, width: 2
  wire :uops_13_ctrl_op2_sel, width: 3
  wire :uops_13_ctrl_imm_sel, width: 3
  wire :uops_13_ctrl_op_fcn, width: 5
  wire :uops_13_ctrl_fcn_dw
  wire :uops_13_ctrl_csr_cmd, width: 3
  wire :uops_13_ctrl_is_load
  wire :uops_13_ctrl_is_sta
  wire :uops_13_ctrl_is_std
  wire :uops_13_iw_state, width: 2
  wire :uops_13_iw_p1_poisoned
  wire :uops_13_iw_p2_poisoned
  wire :uops_13_is_br
  wire :uops_13_is_jalr
  wire :uops_13_is_jal
  wire :uops_13_is_sfb
  wire :uops_13_br_mask, width: 8
  wire :uops_13_br_tag, width: 3
  wire :uops_13_ftq_idx, width: 4
  wire :uops_13_edge_inst
  wire :uops_13_pc_lob, width: 6
  wire :uops_13_taken
  wire :uops_13_imm_packed, width: 20
  wire :uops_13_csr_addr, width: 12
  wire :uops_13_rob_idx, width: 5
  wire :uops_13_ldq_idx, width: 3
  wire :uops_13_stq_idx, width: 3
  wire :uops_13_rxq_idx, width: 2
  wire :uops_13_pdst, width: 6
  wire :uops_13_prs1, width: 6
  wire :uops_13_prs2, width: 6
  wire :uops_13_prs3, width: 6
  wire :uops_13_ppred, width: 4
  wire :uops_13_prs1_busy
  wire :uops_13_prs2_busy
  wire :uops_13_prs3_busy
  wire :uops_13_ppred_busy
  wire :uops_13_stale_pdst, width: 6
  wire :uops_13_exception
  wire :uops_13_exc_cause, width: 64
  wire :uops_13_bypassable
  wire :uops_13_mem_cmd, width: 5
  wire :uops_13_mem_size, width: 2
  wire :uops_13_mem_signed
  wire :uops_13_is_fence
  wire :uops_13_is_fencei
  wire :uops_13_is_amo
  wire :uops_13_uses_ldq
  wire :uops_13_uses_stq
  wire :uops_13_is_sys_pc2epc
  wire :uops_13_is_unique
  wire :uops_13_flush_on_commit
  wire :uops_13_ldst_is_rs1
  wire :uops_13_ldst, width: 6
  wire :uops_13_lrs1, width: 6
  wire :uops_13_lrs2, width: 6
  wire :uops_13_lrs3, width: 6
  wire :uops_13_ldst_val
  wire :uops_13_dst_rtype, width: 2
  wire :uops_13_lrs1_rtype, width: 2
  wire :uops_13_lrs2_rtype, width: 2
  wire :uops_13_frs3_en
  wire :uops_13_fp_val
  wire :uops_13_fp_single
  wire :uops_13_xcpt_pf_if
  wire :uops_13_xcpt_ae_if
  wire :uops_13_xcpt_ma_if
  wire :uops_13_bp_debug_if
  wire :uops_13_bp_xcpt_if
  wire :uops_13_debug_fsrc, width: 2
  wire :uops_13_debug_tsrc, width: 2
  wire :uops_14_uopc, width: 7
  wire :uops_14_inst, width: 32
  wire :uops_14_debug_inst, width: 32
  wire :uops_14_is_rvc
  wire :uops_14_debug_pc, width: 40
  wire :uops_14_iq_type, width: 3
  wire :uops_14_fu_code, width: 10
  wire :uops_14_ctrl_br_type, width: 4
  wire :uops_14_ctrl_op1_sel, width: 2
  wire :uops_14_ctrl_op2_sel, width: 3
  wire :uops_14_ctrl_imm_sel, width: 3
  wire :uops_14_ctrl_op_fcn, width: 5
  wire :uops_14_ctrl_fcn_dw
  wire :uops_14_ctrl_csr_cmd, width: 3
  wire :uops_14_ctrl_is_load
  wire :uops_14_ctrl_is_sta
  wire :uops_14_ctrl_is_std
  wire :uops_14_iw_state, width: 2
  wire :uops_14_iw_p1_poisoned
  wire :uops_14_iw_p2_poisoned
  wire :uops_14_is_br
  wire :uops_14_is_jalr
  wire :uops_14_is_jal
  wire :uops_14_is_sfb
  wire :uops_14_br_mask, width: 8
  wire :uops_14_br_tag, width: 3
  wire :uops_14_ftq_idx, width: 4
  wire :uops_14_edge_inst
  wire :uops_14_pc_lob, width: 6
  wire :uops_14_taken
  wire :uops_14_imm_packed, width: 20
  wire :uops_14_csr_addr, width: 12
  wire :uops_14_rob_idx, width: 5
  wire :uops_14_ldq_idx, width: 3
  wire :uops_14_stq_idx, width: 3
  wire :uops_14_rxq_idx, width: 2
  wire :uops_14_pdst, width: 6
  wire :uops_14_prs1, width: 6
  wire :uops_14_prs2, width: 6
  wire :uops_14_prs3, width: 6
  wire :uops_14_ppred, width: 4
  wire :uops_14_prs1_busy
  wire :uops_14_prs2_busy
  wire :uops_14_prs3_busy
  wire :uops_14_ppred_busy
  wire :uops_14_stale_pdst, width: 6
  wire :uops_14_exception
  wire :uops_14_exc_cause, width: 64
  wire :uops_14_bypassable
  wire :uops_14_mem_cmd, width: 5
  wire :uops_14_mem_size, width: 2
  wire :uops_14_mem_signed
  wire :uops_14_is_fence
  wire :uops_14_is_fencei
  wire :uops_14_is_amo
  wire :uops_14_uses_ldq
  wire :uops_14_uses_stq
  wire :uops_14_is_sys_pc2epc
  wire :uops_14_is_unique
  wire :uops_14_flush_on_commit
  wire :uops_14_ldst_is_rs1
  wire :uops_14_ldst, width: 6
  wire :uops_14_lrs1, width: 6
  wire :uops_14_lrs2, width: 6
  wire :uops_14_lrs3, width: 6
  wire :uops_14_ldst_val
  wire :uops_14_dst_rtype, width: 2
  wire :uops_14_lrs1_rtype, width: 2
  wire :uops_14_lrs2_rtype, width: 2
  wire :uops_14_frs3_en
  wire :uops_14_fp_val
  wire :uops_14_fp_single
  wire :uops_14_xcpt_pf_if
  wire :uops_14_xcpt_ae_if
  wire :uops_14_xcpt_ma_if
  wire :uops_14_bp_debug_if
  wire :uops_14_bp_xcpt_if
  wire :uops_14_debug_fsrc, width: 2
  wire :uops_14_debug_tsrc, width: 2
  wire :uops_15_uopc, width: 7
  wire :uops_15_inst, width: 32
  wire :uops_15_debug_inst, width: 32
  wire :uops_15_is_rvc
  wire :uops_15_debug_pc, width: 40
  wire :uops_15_iq_type, width: 3
  wire :uops_15_fu_code, width: 10
  wire :uops_15_ctrl_br_type, width: 4
  wire :uops_15_ctrl_op1_sel, width: 2
  wire :uops_15_ctrl_op2_sel, width: 3
  wire :uops_15_ctrl_imm_sel, width: 3
  wire :uops_15_ctrl_op_fcn, width: 5
  wire :uops_15_ctrl_fcn_dw
  wire :uops_15_ctrl_csr_cmd, width: 3
  wire :uops_15_ctrl_is_load
  wire :uops_15_ctrl_is_sta
  wire :uops_15_ctrl_is_std
  wire :uops_15_iw_state, width: 2
  wire :uops_15_iw_p1_poisoned
  wire :uops_15_iw_p2_poisoned
  wire :uops_15_is_br
  wire :uops_15_is_jalr
  wire :uops_15_is_jal
  wire :uops_15_is_sfb
  wire :uops_15_br_mask, width: 8
  wire :uops_15_br_tag, width: 3
  wire :uops_15_ftq_idx, width: 4
  wire :uops_15_edge_inst
  wire :uops_15_pc_lob, width: 6
  wire :uops_15_taken
  wire :uops_15_imm_packed, width: 20
  wire :uops_15_csr_addr, width: 12
  wire :uops_15_rob_idx, width: 5
  wire :uops_15_ldq_idx, width: 3
  wire :uops_15_stq_idx, width: 3
  wire :uops_15_rxq_idx, width: 2
  wire :uops_15_pdst, width: 6
  wire :uops_15_prs1, width: 6
  wire :uops_15_prs2, width: 6
  wire :uops_15_prs3, width: 6
  wire :uops_15_ppred, width: 4
  wire :uops_15_prs1_busy
  wire :uops_15_prs2_busy
  wire :uops_15_prs3_busy
  wire :uops_15_ppred_busy
  wire :uops_15_stale_pdst, width: 6
  wire :uops_15_exception
  wire :uops_15_exc_cause, width: 64
  wire :uops_15_bypassable
  wire :uops_15_mem_cmd, width: 5
  wire :uops_15_mem_size, width: 2
  wire :uops_15_mem_signed
  wire :uops_15_is_fence
  wire :uops_15_is_fencei
  wire :uops_15_is_amo
  wire :uops_15_uses_ldq
  wire :uops_15_uses_stq
  wire :uops_15_is_sys_pc2epc
  wire :uops_15_is_unique
  wire :uops_15_flush_on_commit
  wire :uops_15_ldst_is_rs1
  wire :uops_15_ldst, width: 6
  wire :uops_15_lrs1, width: 6
  wire :uops_15_lrs2, width: 6
  wire :uops_15_lrs3, width: 6
  wire :uops_15_ldst_val
  wire :uops_15_dst_rtype, width: 2
  wire :uops_15_lrs1_rtype, width: 2
  wire :uops_15_lrs2_rtype, width: 2
  wire :uops_15_frs3_en
  wire :uops_15_fp_val
  wire :uops_15_fp_single
  wire :uops_15_xcpt_pf_if
  wire :uops_15_xcpt_ae_if
  wire :uops_15_xcpt_ma_if
  wire :uops_15_bp_debug_if
  wire :uops_15_bp_xcpt_if
  wire :uops_15_debug_fsrc, width: 2
  wire :uops_15_debug_tsrc, width: 2
  wire :enq_ptr_value, width: 4
  wire :deq_ptr_value, width: 4
  wire :maybe_full
  wire :ptr_match
  wire :io_empty_0
  wire :full
  wire :do_enq
  wire :_GEN, width: 16
  wire :_GEN_0
  wire :_GEN_1, width: 112
  wire :_GEN_2, width: 512
  wire :_GEN_3, width: 512
  wire :_GEN_4, width: 16
  wire :_GEN_5, width: 640
  wire :_GEN_6, width: 48
  wire :_GEN_7, width: 160
  wire :_GEN_8, width: 64
  wire :_GEN_9, width: 32
  wire :_GEN_10, width: 48
  wire :_GEN_11, width: 48
  wire :_GEN_12, width: 80
  wire :_GEN_13, width: 16
  wire :_GEN_14, width: 48
  wire :_GEN_15, width: 16
  wire :_GEN_16, width: 16
  wire :_GEN_17, width: 16
  wire :_GEN_18, width: 32
  wire :_GEN_19, width: 16
  wire :_GEN_20, width: 16
  wire :_GEN_21, width: 16
  wire :_GEN_22, width: 16
  wire :_GEN_23, width: 16
  wire :_GEN_24, width: 16
  wire :_GEN_25, width: 128
  wire :out_uop_br_mask, width: 8
  wire :_GEN_26, width: 48
  wire :_GEN_27, width: 64
  wire :_GEN_28, width: 16
  wire :_GEN_29, width: 96
  wire :_GEN_30, width: 16
  wire :_GEN_31, width: 320
  wire :_GEN_32, width: 192
  wire :_GEN_33, width: 80
  wire :_GEN_34, width: 48
  wire :_GEN_35, width: 48
  wire :_GEN_36, width: 32
  wire :_GEN_37, width: 96
  wire :_GEN_38, width: 96
  wire :_GEN_39, width: 96
  wire :_GEN_40, width: 96
  wire :_GEN_41, width: 64
  wire :_GEN_42, width: 16
  wire :_GEN_43, width: 16
  wire :_GEN_44, width: 16
  wire :_GEN_45, width: 16
  wire :_GEN_46, width: 96
  wire :_GEN_47, width: 16
  wire :_GEN_48, width: 1024
  wire :_GEN_49, width: 16
  wire :_GEN_50, width: 80
  wire :_GEN_51, width: 32
  wire :_GEN_52, width: 16
  wire :_GEN_53, width: 16
  wire :_GEN_54, width: 16
  wire :_GEN_55, width: 16
  wire :_GEN_56, width: 16
  wire :out_uop_uses_ldq
  wire :_GEN_57, width: 16
  wire :_GEN_58, width: 16
  wire :_GEN_59, width: 16
  wire :_GEN_60, width: 16
  wire :_GEN_61, width: 16
  wire :_GEN_62, width: 96
  wire :_GEN_63, width: 96
  wire :_GEN_64, width: 96
  wire :_GEN_65, width: 96
  wire :_GEN_66, width: 16
  wire :_GEN_67, width: 32
  wire :_GEN_68, width: 32
  wire :_GEN_69, width: 32
  wire :_GEN_70, width: 16
  wire :_GEN_71, width: 16
  wire :_GEN_72, width: 16
  wire :_GEN_73, width: 16
  wire :_GEN_74, width: 16
  wire :_GEN_75, width: 16
  wire :_GEN_76, width: 16
  wire :_GEN_77, width: 16
  wire :_GEN_78, width: 32
  wire :_GEN_79, width: 32
  wire :do_deq
  wire :_GEN_80
  wire :_GEN_81
  wire :_GEN_82
  wire :_GEN_83
  wire :_GEN_84
  wire :_GEN_85
  wire :_GEN_86
  wire :_GEN_87
  wire :_GEN_88
  wire :_GEN_89
  wire :_GEN_90
  wire :_GEN_91
  wire :_GEN_92
  wire :_GEN_93
  wire :_GEN_94
  wire :_GEN_95
  wire :_GEN_96
  wire :_GEN_97
  wire :_GEN_98
  wire :_GEN_99
  wire :_GEN_100
  wire :_GEN_101
  wire :_GEN_102
  wire :_GEN_103
  wire :_GEN_104
  wire :_GEN_105
  wire :_GEN_106
  wire :_GEN_107
  wire :_GEN_108
  wire :_GEN_109
  wire :_GEN_110
  wire :_uops_br_mask_T_1, width: 8
  wire :ram_ext_R0_en
  wire :ram_ext_W0_data, width: 46

  instance :ram_ext, Ram16x46
  port :deq_ptr_value => [:ram_ext, :R0_addr]
  port :ram_ext_R0_en => [:ram_ext, :R0_en]
  port :clock => [:ram_ext, :R0_clk]
  port [:ram_ext, :R0_data] => :_ram_ext_R0_data
  port :enq_ptr_value => [:ram_ext, :W0_addr]
  port :do_enq => [:ram_ext, :W0_en]
  port :clock => [:ram_ext, :W0_clk]
  port :ram_ext_W0_data => [:ram_ext, :W0_data]

  sequential clock: :clock do
    _valids_0_1 = ((valids_0 & ((io_brupdate_b1_mispredict_mask & uops_0_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_0_uses_ldq)))
    valids_0 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(0, width: 4)))) & (_GEN_81 | _valids_0_1)))
    _valids_1_2 = ((valids_1 & ((io_brupdate_b1_mispredict_mask & uops_1_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_1_uses_ldq)))
    valids_1 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(1, width: 4)))) & (_GEN_83 | _valids_1_2)))
    _valids_2_3 = ((valids_2 & ((io_brupdate_b1_mispredict_mask & uops_2_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_2_uses_ldq)))
    valids_2 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(2, width: 4)))) & (_GEN_85 | _valids_2_3)))
    _valids_3_4 = ((valids_3 & ((io_brupdate_b1_mispredict_mask & uops_3_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_3_uses_ldq)))
    valids_3 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(3, width: 4)))) & (_GEN_87 | _valids_3_4)))
    _valids_4_5 = ((valids_4 & ((io_brupdate_b1_mispredict_mask & uops_4_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_4_uses_ldq)))
    valids_4 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(4, width: 4)))) & (_GEN_89 | _valids_4_5)))
    _valids_5_6 = ((valids_5 & ((io_brupdate_b1_mispredict_mask & uops_5_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_5_uses_ldq)))
    valids_5 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(5, width: 4)))) & (_GEN_91 | _valids_5_6)))
    _valids_6_7 = ((valids_6 & ((io_brupdate_b1_mispredict_mask & uops_6_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_6_uses_ldq)))
    valids_6 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(6, width: 4)))) & (_GEN_93 | _valids_6_7)))
    _valids_7_8 = ((valids_7 & ((io_brupdate_b1_mispredict_mask & uops_7_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_7_uses_ldq)))
    valids_7 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(7, width: 4)))) & (_GEN_95 | _valids_7_8)))
    _valids_8_9 = ((valids_8 & ((io_brupdate_b1_mispredict_mask & uops_8_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_8_uses_ldq)))
    valids_8 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(8, width: 4)))) & (_GEN_97 | _valids_8_9)))
    _valids_9_10 = ((valids_9 & ((io_brupdate_b1_mispredict_mask & uops_9_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_9_uses_ldq)))
    valids_9 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(9, width: 4)))) & (_GEN_99 | _valids_9_10)))
    _valids_10_11 = ((valids_10 & ((io_brupdate_b1_mispredict_mask & uops_10_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_10_uses_ldq)))
    valids_10 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(10, width: 4)))) & (_GEN_101 | _valids_10_11)))
    _valids_11_12 = ((valids_11 & ((io_brupdate_b1_mispredict_mask & uops_11_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_11_uses_ldq)))
    valids_11 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(11, width: 4)))) & (_GEN_103 | _valids_11_12)))
    _valids_12_13 = ((valids_12 & ((io_brupdate_b1_mispredict_mask & uops_12_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_12_uses_ldq)))
    valids_12 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(12, width: 4)))) & (_GEN_105 | _valids_12_13)))
    _valids_13_14 = ((valids_13 & ((io_brupdate_b1_mispredict_mask & uops_13_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_13_uses_ldq)))
    valids_13 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(13, width: 4)))) & (_GEN_107 | _valids_13_14)))
    _valids_14_15 = ((valids_14 & ((io_brupdate_b1_mispredict_mask & uops_14_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_14_uses_ldq)))
    valids_14 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(14, width: 4)))) & (_GEN_109 | _valids_14_15)))
    _valids_15_16 = ((valids_15 & ((io_brupdate_b1_mispredict_mask & uops_15_br_mask) == lit(0, width: 8))) & (~(io_flush & uops_15_uses_ldq)))
    valids_15 <= mux(reset, lit(0, width: 1), ((~(do_deq & reduce_and(deq_ptr_value))) & (_GEN_110 | _valids_15_16)))
    enq_ptr_value <= mux(reset, lit(0, width: 4), mux(do_enq, (enq_ptr_value + lit(1, width: 4)).resize(4), enq_ptr_value))
    deq_ptr_value <= mux(reset, lit(0, width: 4), mux(do_deq, (deq_ptr_value + lit(1, width: 4)).resize(4), deq_ptr_value))
    maybe_full <= mux(reset, lit(0, width: 1), mux((~(do_enq == do_deq)), do_enq, maybe_full))
    uops_0_uopc <= mux(_GEN_81, io_enq_bits_uop_uopc, uops_0_uopc)
    uops_0_inst <= mux(_GEN_81, io_enq_bits_uop_inst, uops_0_inst)
    uops_0_debug_inst <= mux(_GEN_81, io_enq_bits_uop_debug_inst, uops_0_debug_inst)
    uops_0_is_rvc <= mux(_GEN_81, io_enq_bits_uop_is_rvc, uops_0_is_rvc)
    uops_0_debug_pc <= mux(_GEN_81, io_enq_bits_uop_debug_pc, uops_0_debug_pc)
    uops_0_iq_type <= mux(_GEN_81, io_enq_bits_uop_iq_type, uops_0_iq_type)
    uops_0_fu_code <= mux(_GEN_81, io_enq_bits_uop_fu_code, uops_0_fu_code)
    uops_0_ctrl_br_type <= mux(_GEN_81, io_enq_bits_uop_ctrl_br_type, uops_0_ctrl_br_type)
    uops_0_ctrl_op1_sel <= mux(_GEN_81, io_enq_bits_uop_ctrl_op1_sel, uops_0_ctrl_op1_sel)
    uops_0_ctrl_op2_sel <= mux(_GEN_81, io_enq_bits_uop_ctrl_op2_sel, uops_0_ctrl_op2_sel)
    uops_0_ctrl_imm_sel <= mux(_GEN_81, io_enq_bits_uop_ctrl_imm_sel, uops_0_ctrl_imm_sel)
    uops_0_ctrl_op_fcn <= mux(_GEN_81, io_enq_bits_uop_ctrl_op_fcn, uops_0_ctrl_op_fcn)
    uops_0_ctrl_fcn_dw <= mux(_GEN_81, io_enq_bits_uop_ctrl_fcn_dw, uops_0_ctrl_fcn_dw)
    uops_0_ctrl_csr_cmd <= mux(_GEN_81, io_enq_bits_uop_ctrl_csr_cmd, uops_0_ctrl_csr_cmd)
    uops_0_ctrl_is_load <= mux(_GEN_81, io_enq_bits_uop_ctrl_is_load, uops_0_ctrl_is_load)
    uops_0_ctrl_is_sta <= mux(_GEN_81, io_enq_bits_uop_ctrl_is_sta, uops_0_ctrl_is_sta)
    uops_0_ctrl_is_std <= mux(_GEN_81, io_enq_bits_uop_ctrl_is_std, uops_0_ctrl_is_std)
    uops_0_iw_state <= mux(_GEN_81, io_enq_bits_uop_iw_state, uops_0_iw_state)
    uops_0_iw_p1_poisoned <= mux(_GEN_81, io_enq_bits_uop_iw_p1_poisoned, uops_0_iw_p1_poisoned)
    uops_0_iw_p2_poisoned <= mux(_GEN_81, io_enq_bits_uop_iw_p2_poisoned, uops_0_iw_p2_poisoned)
    uops_0_is_br <= mux(_GEN_81, io_enq_bits_uop_is_br, uops_0_is_br)
    uops_0_is_jalr <= mux(_GEN_81, io_enq_bits_uop_is_jalr, uops_0_is_jalr)
    uops_0_is_jal <= mux(_GEN_81, io_enq_bits_uop_is_jal, uops_0_is_jal)
    uops_0_is_sfb <= mux(_GEN_81, io_enq_bits_uop_is_sfb, uops_0_is_sfb)
    uops_0_br_tag <= mux(_GEN_81, io_enq_bits_uop_br_tag, uops_0_br_tag)
    uops_0_ftq_idx <= mux(_GEN_81, io_enq_bits_uop_ftq_idx, uops_0_ftq_idx)
    uops_0_edge_inst <= mux(_GEN_81, io_enq_bits_uop_edge_inst, uops_0_edge_inst)
    uops_0_pc_lob <= mux(_GEN_81, io_enq_bits_uop_pc_lob, uops_0_pc_lob)
    uops_0_taken <= mux(_GEN_81, io_enq_bits_uop_taken, uops_0_taken)
    uops_0_imm_packed <= mux(_GEN_81, io_enq_bits_uop_imm_packed, uops_0_imm_packed)
    uops_0_csr_addr <= mux(_GEN_81, io_enq_bits_uop_csr_addr, uops_0_csr_addr)
    uops_0_rob_idx <= mux(_GEN_81, io_enq_bits_uop_rob_idx, uops_0_rob_idx)
    uops_0_ldq_idx <= mux(_GEN_81, io_enq_bits_uop_ldq_idx, uops_0_ldq_idx)
    uops_0_stq_idx <= mux(_GEN_81, io_enq_bits_uop_stq_idx, uops_0_stq_idx)
    uops_0_rxq_idx <= mux(_GEN_81, io_enq_bits_uop_rxq_idx, uops_0_rxq_idx)
    uops_0_pdst <= mux(_GEN_81, io_enq_bits_uop_pdst, uops_0_pdst)
    uops_0_prs1 <= mux(_GEN_81, io_enq_bits_uop_prs1, uops_0_prs1)
    uops_0_prs2 <= mux(_GEN_81, io_enq_bits_uop_prs2, uops_0_prs2)
    uops_0_prs3 <= mux(_GEN_81, io_enq_bits_uop_prs3, uops_0_prs3)
    uops_0_ppred <= mux(_GEN_81, io_enq_bits_uop_ppred, uops_0_ppred)
    uops_0_prs1_busy <= mux(_GEN_81, io_enq_bits_uop_prs1_busy, uops_0_prs1_busy)
    uops_0_prs2_busy <= mux(_GEN_81, io_enq_bits_uop_prs2_busy, uops_0_prs2_busy)
    uops_0_prs3_busy <= mux(_GEN_81, io_enq_bits_uop_prs3_busy, uops_0_prs3_busy)
    uops_0_ppred_busy <= mux(_GEN_81, io_enq_bits_uop_ppred_busy, uops_0_ppred_busy)
    uops_0_stale_pdst <= mux(_GEN_81, io_enq_bits_uop_stale_pdst, uops_0_stale_pdst)
    uops_0_exception <= mux(_GEN_81, io_enq_bits_uop_exception, uops_0_exception)
    uops_0_exc_cause <= mux(_GEN_81, io_enq_bits_uop_exc_cause, uops_0_exc_cause)
    uops_0_bypassable <= mux(_GEN_81, io_enq_bits_uop_bypassable, uops_0_bypassable)
    uops_0_mem_cmd <= mux(_GEN_81, io_enq_bits_uop_mem_cmd, uops_0_mem_cmd)
    uops_0_mem_size <= mux(_GEN_81, io_enq_bits_uop_mem_size, uops_0_mem_size)
    uops_0_mem_signed <= mux(_GEN_81, io_enq_bits_uop_mem_signed, uops_0_mem_signed)
    uops_0_is_fence <= mux(_GEN_81, io_enq_bits_uop_is_fence, uops_0_is_fence)
    uops_0_is_fencei <= mux(_GEN_81, io_enq_bits_uop_is_fencei, uops_0_is_fencei)
    uops_0_is_amo <= mux(_GEN_81, io_enq_bits_uop_is_amo, uops_0_is_amo)
    uops_0_uses_ldq <= mux(_GEN_81, io_enq_bits_uop_uses_ldq, uops_0_uses_ldq)
    uops_0_uses_stq <= mux(_GEN_81, io_enq_bits_uop_uses_stq, uops_0_uses_stq)
    uops_0_is_sys_pc2epc <= mux(_GEN_81, io_enq_bits_uop_is_sys_pc2epc, uops_0_is_sys_pc2epc)
    uops_0_is_unique <= mux(_GEN_81, io_enq_bits_uop_is_unique, uops_0_is_unique)
    uops_0_flush_on_commit <= mux(_GEN_81, io_enq_bits_uop_flush_on_commit, uops_0_flush_on_commit)
    uops_0_ldst_is_rs1 <= mux(_GEN_81, io_enq_bits_uop_ldst_is_rs1, uops_0_ldst_is_rs1)
    uops_0_ldst <= mux(_GEN_81, io_enq_bits_uop_ldst, uops_0_ldst)
    uops_0_lrs1 <= mux(_GEN_81, io_enq_bits_uop_lrs1, uops_0_lrs1)
    uops_0_lrs2 <= mux(_GEN_81, io_enq_bits_uop_lrs2, uops_0_lrs2)
    uops_0_lrs3 <= mux(_GEN_81, io_enq_bits_uop_lrs3, uops_0_lrs3)
    uops_0_ldst_val <= mux(_GEN_81, io_enq_bits_uop_ldst_val, uops_0_ldst_val)
    uops_0_dst_rtype <= mux(_GEN_81, io_enq_bits_uop_dst_rtype, uops_0_dst_rtype)
    uops_0_lrs1_rtype <= mux(_GEN_81, io_enq_bits_uop_lrs1_rtype, uops_0_lrs1_rtype)
    uops_0_lrs2_rtype <= mux(_GEN_81, io_enq_bits_uop_lrs2_rtype, uops_0_lrs2_rtype)
    uops_0_frs3_en <= mux(_GEN_81, io_enq_bits_uop_frs3_en, uops_0_frs3_en)
    uops_0_fp_val <= mux(_GEN_81, io_enq_bits_uop_fp_val, uops_0_fp_val)
    uops_0_fp_single <= mux(_GEN_81, io_enq_bits_uop_fp_single, uops_0_fp_single)
    uops_0_xcpt_pf_if <= mux(_GEN_81, io_enq_bits_uop_xcpt_pf_if, uops_0_xcpt_pf_if)
    uops_0_xcpt_ae_if <= mux(_GEN_81, io_enq_bits_uop_xcpt_ae_if, uops_0_xcpt_ae_if)
    uops_0_xcpt_ma_if <= mux(_GEN_81, io_enq_bits_uop_xcpt_ma_if, uops_0_xcpt_ma_if)
    uops_0_bp_debug_if <= mux(_GEN_81, io_enq_bits_uop_bp_debug_if, uops_0_bp_debug_if)
    uops_0_bp_xcpt_if <= mux(_GEN_81, io_enq_bits_uop_bp_xcpt_if, uops_0_bp_xcpt_if)
    uops_0_debug_fsrc <= mux(_GEN_81, io_enq_bits_uop_debug_fsrc, uops_0_debug_fsrc)
    uops_0_debug_tsrc <= mux(_GEN_81, io_enq_bits_uop_debug_tsrc, uops_0_debug_tsrc)
    uops_0_br_mask <= mux((do_enq & _GEN_80), _uops_br_mask_T_1, (((~valids_0).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_0_br_mask))
    uops_1_uopc <= mux(_GEN_83, io_enq_bits_uop_uopc, uops_1_uopc)
    uops_1_inst <= mux(_GEN_83, io_enq_bits_uop_inst, uops_1_inst)
    uops_1_debug_inst <= mux(_GEN_83, io_enq_bits_uop_debug_inst, uops_1_debug_inst)
    uops_1_is_rvc <= mux(_GEN_83, io_enq_bits_uop_is_rvc, uops_1_is_rvc)
    uops_1_debug_pc <= mux(_GEN_83, io_enq_bits_uop_debug_pc, uops_1_debug_pc)
    uops_1_iq_type <= mux(_GEN_83, io_enq_bits_uop_iq_type, uops_1_iq_type)
    uops_1_fu_code <= mux(_GEN_83, io_enq_bits_uop_fu_code, uops_1_fu_code)
    uops_1_ctrl_br_type <= mux(_GEN_83, io_enq_bits_uop_ctrl_br_type, uops_1_ctrl_br_type)
    uops_1_ctrl_op1_sel <= mux(_GEN_83, io_enq_bits_uop_ctrl_op1_sel, uops_1_ctrl_op1_sel)
    uops_1_ctrl_op2_sel <= mux(_GEN_83, io_enq_bits_uop_ctrl_op2_sel, uops_1_ctrl_op2_sel)
    uops_1_ctrl_imm_sel <= mux(_GEN_83, io_enq_bits_uop_ctrl_imm_sel, uops_1_ctrl_imm_sel)
    uops_1_ctrl_op_fcn <= mux(_GEN_83, io_enq_bits_uop_ctrl_op_fcn, uops_1_ctrl_op_fcn)
    uops_1_ctrl_fcn_dw <= mux(_GEN_83, io_enq_bits_uop_ctrl_fcn_dw, uops_1_ctrl_fcn_dw)
    uops_1_ctrl_csr_cmd <= mux(_GEN_83, io_enq_bits_uop_ctrl_csr_cmd, uops_1_ctrl_csr_cmd)
    uops_1_ctrl_is_load <= mux(_GEN_83, io_enq_bits_uop_ctrl_is_load, uops_1_ctrl_is_load)
    uops_1_ctrl_is_sta <= mux(_GEN_83, io_enq_bits_uop_ctrl_is_sta, uops_1_ctrl_is_sta)
    uops_1_ctrl_is_std <= mux(_GEN_83, io_enq_bits_uop_ctrl_is_std, uops_1_ctrl_is_std)
    uops_1_iw_state <= mux(_GEN_83, io_enq_bits_uop_iw_state, uops_1_iw_state)
    uops_1_iw_p1_poisoned <= mux(_GEN_83, io_enq_bits_uop_iw_p1_poisoned, uops_1_iw_p1_poisoned)
    uops_1_iw_p2_poisoned <= mux(_GEN_83, io_enq_bits_uop_iw_p2_poisoned, uops_1_iw_p2_poisoned)
    uops_1_is_br <= mux(_GEN_83, io_enq_bits_uop_is_br, uops_1_is_br)
    uops_1_is_jalr <= mux(_GEN_83, io_enq_bits_uop_is_jalr, uops_1_is_jalr)
    uops_1_is_jal <= mux(_GEN_83, io_enq_bits_uop_is_jal, uops_1_is_jal)
    uops_1_is_sfb <= mux(_GEN_83, io_enq_bits_uop_is_sfb, uops_1_is_sfb)
    uops_1_br_tag <= mux(_GEN_83, io_enq_bits_uop_br_tag, uops_1_br_tag)
    uops_1_ftq_idx <= mux(_GEN_83, io_enq_bits_uop_ftq_idx, uops_1_ftq_idx)
    uops_1_edge_inst <= mux(_GEN_83, io_enq_bits_uop_edge_inst, uops_1_edge_inst)
    uops_1_pc_lob <= mux(_GEN_83, io_enq_bits_uop_pc_lob, uops_1_pc_lob)
    uops_1_taken <= mux(_GEN_83, io_enq_bits_uop_taken, uops_1_taken)
    uops_1_imm_packed <= mux(_GEN_83, io_enq_bits_uop_imm_packed, uops_1_imm_packed)
    uops_1_csr_addr <= mux(_GEN_83, io_enq_bits_uop_csr_addr, uops_1_csr_addr)
    uops_1_rob_idx <= mux(_GEN_83, io_enq_bits_uop_rob_idx, uops_1_rob_idx)
    uops_1_ldq_idx <= mux(_GEN_83, io_enq_bits_uop_ldq_idx, uops_1_ldq_idx)
    uops_1_stq_idx <= mux(_GEN_83, io_enq_bits_uop_stq_idx, uops_1_stq_idx)
    uops_1_rxq_idx <= mux(_GEN_83, io_enq_bits_uop_rxq_idx, uops_1_rxq_idx)
    uops_1_pdst <= mux(_GEN_83, io_enq_bits_uop_pdst, uops_1_pdst)
    uops_1_prs1 <= mux(_GEN_83, io_enq_bits_uop_prs1, uops_1_prs1)
    uops_1_prs2 <= mux(_GEN_83, io_enq_bits_uop_prs2, uops_1_prs2)
    uops_1_prs3 <= mux(_GEN_83, io_enq_bits_uop_prs3, uops_1_prs3)
    uops_1_ppred <= mux(_GEN_83, io_enq_bits_uop_ppred, uops_1_ppred)
    uops_1_prs1_busy <= mux(_GEN_83, io_enq_bits_uop_prs1_busy, uops_1_prs1_busy)
    uops_1_prs2_busy <= mux(_GEN_83, io_enq_bits_uop_prs2_busy, uops_1_prs2_busy)
    uops_1_prs3_busy <= mux(_GEN_83, io_enq_bits_uop_prs3_busy, uops_1_prs3_busy)
    uops_1_ppred_busy <= mux(_GEN_83, io_enq_bits_uop_ppred_busy, uops_1_ppred_busy)
    uops_1_stale_pdst <= mux(_GEN_83, io_enq_bits_uop_stale_pdst, uops_1_stale_pdst)
    uops_1_exception <= mux(_GEN_83, io_enq_bits_uop_exception, uops_1_exception)
    uops_1_exc_cause <= mux(_GEN_83, io_enq_bits_uop_exc_cause, uops_1_exc_cause)
    uops_1_bypassable <= mux(_GEN_83, io_enq_bits_uop_bypassable, uops_1_bypassable)
    uops_1_mem_cmd <= mux(_GEN_83, io_enq_bits_uop_mem_cmd, uops_1_mem_cmd)
    uops_1_mem_size <= mux(_GEN_83, io_enq_bits_uop_mem_size, uops_1_mem_size)
    uops_1_mem_signed <= mux(_GEN_83, io_enq_bits_uop_mem_signed, uops_1_mem_signed)
    uops_1_is_fence <= mux(_GEN_83, io_enq_bits_uop_is_fence, uops_1_is_fence)
    uops_1_is_fencei <= mux(_GEN_83, io_enq_bits_uop_is_fencei, uops_1_is_fencei)
    uops_1_is_amo <= mux(_GEN_83, io_enq_bits_uop_is_amo, uops_1_is_amo)
    uops_1_uses_ldq <= mux(_GEN_83, io_enq_bits_uop_uses_ldq, uops_1_uses_ldq)
    uops_1_uses_stq <= mux(_GEN_83, io_enq_bits_uop_uses_stq, uops_1_uses_stq)
    uops_1_is_sys_pc2epc <= mux(_GEN_83, io_enq_bits_uop_is_sys_pc2epc, uops_1_is_sys_pc2epc)
    uops_1_is_unique <= mux(_GEN_83, io_enq_bits_uop_is_unique, uops_1_is_unique)
    uops_1_flush_on_commit <= mux(_GEN_83, io_enq_bits_uop_flush_on_commit, uops_1_flush_on_commit)
    uops_1_ldst_is_rs1 <= mux(_GEN_83, io_enq_bits_uop_ldst_is_rs1, uops_1_ldst_is_rs1)
    uops_1_ldst <= mux(_GEN_83, io_enq_bits_uop_ldst, uops_1_ldst)
    uops_1_lrs1 <= mux(_GEN_83, io_enq_bits_uop_lrs1, uops_1_lrs1)
    uops_1_lrs2 <= mux(_GEN_83, io_enq_bits_uop_lrs2, uops_1_lrs2)
    uops_1_lrs3 <= mux(_GEN_83, io_enq_bits_uop_lrs3, uops_1_lrs3)
    uops_1_ldst_val <= mux(_GEN_83, io_enq_bits_uop_ldst_val, uops_1_ldst_val)
    uops_1_dst_rtype <= mux(_GEN_83, io_enq_bits_uop_dst_rtype, uops_1_dst_rtype)
    uops_1_lrs1_rtype <= mux(_GEN_83, io_enq_bits_uop_lrs1_rtype, uops_1_lrs1_rtype)
    uops_1_lrs2_rtype <= mux(_GEN_83, io_enq_bits_uop_lrs2_rtype, uops_1_lrs2_rtype)
    uops_1_frs3_en <= mux(_GEN_83, io_enq_bits_uop_frs3_en, uops_1_frs3_en)
    uops_1_fp_val <= mux(_GEN_83, io_enq_bits_uop_fp_val, uops_1_fp_val)
    uops_1_fp_single <= mux(_GEN_83, io_enq_bits_uop_fp_single, uops_1_fp_single)
    uops_1_xcpt_pf_if <= mux(_GEN_83, io_enq_bits_uop_xcpt_pf_if, uops_1_xcpt_pf_if)
    uops_1_xcpt_ae_if <= mux(_GEN_83, io_enq_bits_uop_xcpt_ae_if, uops_1_xcpt_ae_if)
    uops_1_xcpt_ma_if <= mux(_GEN_83, io_enq_bits_uop_xcpt_ma_if, uops_1_xcpt_ma_if)
    uops_1_bp_debug_if <= mux(_GEN_83, io_enq_bits_uop_bp_debug_if, uops_1_bp_debug_if)
    uops_1_bp_xcpt_if <= mux(_GEN_83, io_enq_bits_uop_bp_xcpt_if, uops_1_bp_xcpt_if)
    uops_1_debug_fsrc <= mux(_GEN_83, io_enq_bits_uop_debug_fsrc, uops_1_debug_fsrc)
    uops_1_debug_tsrc <= mux(_GEN_83, io_enq_bits_uop_debug_tsrc, uops_1_debug_tsrc)
    uops_1_br_mask <= mux((do_enq & _GEN_82), _uops_br_mask_T_1, (((~valids_1).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_1_br_mask))
    uops_2_uopc <= mux(_GEN_85, io_enq_bits_uop_uopc, uops_2_uopc)
    uops_2_inst <= mux(_GEN_85, io_enq_bits_uop_inst, uops_2_inst)
    uops_2_debug_inst <= mux(_GEN_85, io_enq_bits_uop_debug_inst, uops_2_debug_inst)
    uops_2_is_rvc <= mux(_GEN_85, io_enq_bits_uop_is_rvc, uops_2_is_rvc)
    uops_2_debug_pc <= mux(_GEN_85, io_enq_bits_uop_debug_pc, uops_2_debug_pc)
    uops_2_iq_type <= mux(_GEN_85, io_enq_bits_uop_iq_type, uops_2_iq_type)
    uops_2_fu_code <= mux(_GEN_85, io_enq_bits_uop_fu_code, uops_2_fu_code)
    uops_2_ctrl_br_type <= mux(_GEN_85, io_enq_bits_uop_ctrl_br_type, uops_2_ctrl_br_type)
    uops_2_ctrl_op1_sel <= mux(_GEN_85, io_enq_bits_uop_ctrl_op1_sel, uops_2_ctrl_op1_sel)
    uops_2_ctrl_op2_sel <= mux(_GEN_85, io_enq_bits_uop_ctrl_op2_sel, uops_2_ctrl_op2_sel)
    uops_2_ctrl_imm_sel <= mux(_GEN_85, io_enq_bits_uop_ctrl_imm_sel, uops_2_ctrl_imm_sel)
    uops_2_ctrl_op_fcn <= mux(_GEN_85, io_enq_bits_uop_ctrl_op_fcn, uops_2_ctrl_op_fcn)
    uops_2_ctrl_fcn_dw <= mux(_GEN_85, io_enq_bits_uop_ctrl_fcn_dw, uops_2_ctrl_fcn_dw)
    uops_2_ctrl_csr_cmd <= mux(_GEN_85, io_enq_bits_uop_ctrl_csr_cmd, uops_2_ctrl_csr_cmd)
    uops_2_ctrl_is_load <= mux(_GEN_85, io_enq_bits_uop_ctrl_is_load, uops_2_ctrl_is_load)
    uops_2_ctrl_is_sta <= mux(_GEN_85, io_enq_bits_uop_ctrl_is_sta, uops_2_ctrl_is_sta)
    uops_2_ctrl_is_std <= mux(_GEN_85, io_enq_bits_uop_ctrl_is_std, uops_2_ctrl_is_std)
    uops_2_iw_state <= mux(_GEN_85, io_enq_bits_uop_iw_state, uops_2_iw_state)
    uops_2_iw_p1_poisoned <= mux(_GEN_85, io_enq_bits_uop_iw_p1_poisoned, uops_2_iw_p1_poisoned)
    uops_2_iw_p2_poisoned <= mux(_GEN_85, io_enq_bits_uop_iw_p2_poisoned, uops_2_iw_p2_poisoned)
    uops_2_is_br <= mux(_GEN_85, io_enq_bits_uop_is_br, uops_2_is_br)
    uops_2_is_jalr <= mux(_GEN_85, io_enq_bits_uop_is_jalr, uops_2_is_jalr)
    uops_2_is_jal <= mux(_GEN_85, io_enq_bits_uop_is_jal, uops_2_is_jal)
    uops_2_is_sfb <= mux(_GEN_85, io_enq_bits_uop_is_sfb, uops_2_is_sfb)
    uops_2_br_tag <= mux(_GEN_85, io_enq_bits_uop_br_tag, uops_2_br_tag)
    uops_2_ftq_idx <= mux(_GEN_85, io_enq_bits_uop_ftq_idx, uops_2_ftq_idx)
    uops_2_edge_inst <= mux(_GEN_85, io_enq_bits_uop_edge_inst, uops_2_edge_inst)
    uops_2_pc_lob <= mux(_GEN_85, io_enq_bits_uop_pc_lob, uops_2_pc_lob)
    uops_2_taken <= mux(_GEN_85, io_enq_bits_uop_taken, uops_2_taken)
    uops_2_imm_packed <= mux(_GEN_85, io_enq_bits_uop_imm_packed, uops_2_imm_packed)
    uops_2_csr_addr <= mux(_GEN_85, io_enq_bits_uop_csr_addr, uops_2_csr_addr)
    uops_2_rob_idx <= mux(_GEN_85, io_enq_bits_uop_rob_idx, uops_2_rob_idx)
    uops_2_ldq_idx <= mux(_GEN_85, io_enq_bits_uop_ldq_idx, uops_2_ldq_idx)
    uops_2_stq_idx <= mux(_GEN_85, io_enq_bits_uop_stq_idx, uops_2_stq_idx)
    uops_2_rxq_idx <= mux(_GEN_85, io_enq_bits_uop_rxq_idx, uops_2_rxq_idx)
    uops_2_pdst <= mux(_GEN_85, io_enq_bits_uop_pdst, uops_2_pdst)
    uops_2_prs1 <= mux(_GEN_85, io_enq_bits_uop_prs1, uops_2_prs1)
    uops_2_prs2 <= mux(_GEN_85, io_enq_bits_uop_prs2, uops_2_prs2)
    uops_2_prs3 <= mux(_GEN_85, io_enq_bits_uop_prs3, uops_2_prs3)
    uops_2_ppred <= mux(_GEN_85, io_enq_bits_uop_ppred, uops_2_ppred)
    uops_2_prs1_busy <= mux(_GEN_85, io_enq_bits_uop_prs1_busy, uops_2_prs1_busy)
    uops_2_prs2_busy <= mux(_GEN_85, io_enq_bits_uop_prs2_busy, uops_2_prs2_busy)
    uops_2_prs3_busy <= mux(_GEN_85, io_enq_bits_uop_prs3_busy, uops_2_prs3_busy)
    uops_2_ppred_busy <= mux(_GEN_85, io_enq_bits_uop_ppred_busy, uops_2_ppred_busy)
    uops_2_stale_pdst <= mux(_GEN_85, io_enq_bits_uop_stale_pdst, uops_2_stale_pdst)
    uops_2_exception <= mux(_GEN_85, io_enq_bits_uop_exception, uops_2_exception)
    uops_2_exc_cause <= mux(_GEN_85, io_enq_bits_uop_exc_cause, uops_2_exc_cause)
    uops_2_bypassable <= mux(_GEN_85, io_enq_bits_uop_bypassable, uops_2_bypassable)
    uops_2_mem_cmd <= mux(_GEN_85, io_enq_bits_uop_mem_cmd, uops_2_mem_cmd)
    uops_2_mem_size <= mux(_GEN_85, io_enq_bits_uop_mem_size, uops_2_mem_size)
    uops_2_mem_signed <= mux(_GEN_85, io_enq_bits_uop_mem_signed, uops_2_mem_signed)
    uops_2_is_fence <= mux(_GEN_85, io_enq_bits_uop_is_fence, uops_2_is_fence)
    uops_2_is_fencei <= mux(_GEN_85, io_enq_bits_uop_is_fencei, uops_2_is_fencei)
    uops_2_is_amo <= mux(_GEN_85, io_enq_bits_uop_is_amo, uops_2_is_amo)
    uops_2_uses_ldq <= mux(_GEN_85, io_enq_bits_uop_uses_ldq, uops_2_uses_ldq)
    uops_2_uses_stq <= mux(_GEN_85, io_enq_bits_uop_uses_stq, uops_2_uses_stq)
    uops_2_is_sys_pc2epc <= mux(_GEN_85, io_enq_bits_uop_is_sys_pc2epc, uops_2_is_sys_pc2epc)
    uops_2_is_unique <= mux(_GEN_85, io_enq_bits_uop_is_unique, uops_2_is_unique)
    uops_2_flush_on_commit <= mux(_GEN_85, io_enq_bits_uop_flush_on_commit, uops_2_flush_on_commit)
    uops_2_ldst_is_rs1 <= mux(_GEN_85, io_enq_bits_uop_ldst_is_rs1, uops_2_ldst_is_rs1)
    uops_2_ldst <= mux(_GEN_85, io_enq_bits_uop_ldst, uops_2_ldst)
    uops_2_lrs1 <= mux(_GEN_85, io_enq_bits_uop_lrs1, uops_2_lrs1)
    uops_2_lrs2 <= mux(_GEN_85, io_enq_bits_uop_lrs2, uops_2_lrs2)
    uops_2_lrs3 <= mux(_GEN_85, io_enq_bits_uop_lrs3, uops_2_lrs3)
    uops_2_ldst_val <= mux(_GEN_85, io_enq_bits_uop_ldst_val, uops_2_ldst_val)
    uops_2_dst_rtype <= mux(_GEN_85, io_enq_bits_uop_dst_rtype, uops_2_dst_rtype)
    uops_2_lrs1_rtype <= mux(_GEN_85, io_enq_bits_uop_lrs1_rtype, uops_2_lrs1_rtype)
    uops_2_lrs2_rtype <= mux(_GEN_85, io_enq_bits_uop_lrs2_rtype, uops_2_lrs2_rtype)
    uops_2_frs3_en <= mux(_GEN_85, io_enq_bits_uop_frs3_en, uops_2_frs3_en)
    uops_2_fp_val <= mux(_GEN_85, io_enq_bits_uop_fp_val, uops_2_fp_val)
    uops_2_fp_single <= mux(_GEN_85, io_enq_bits_uop_fp_single, uops_2_fp_single)
    uops_2_xcpt_pf_if <= mux(_GEN_85, io_enq_bits_uop_xcpt_pf_if, uops_2_xcpt_pf_if)
    uops_2_xcpt_ae_if <= mux(_GEN_85, io_enq_bits_uop_xcpt_ae_if, uops_2_xcpt_ae_if)
    uops_2_xcpt_ma_if <= mux(_GEN_85, io_enq_bits_uop_xcpt_ma_if, uops_2_xcpt_ma_if)
    uops_2_bp_debug_if <= mux(_GEN_85, io_enq_bits_uop_bp_debug_if, uops_2_bp_debug_if)
    uops_2_bp_xcpt_if <= mux(_GEN_85, io_enq_bits_uop_bp_xcpt_if, uops_2_bp_xcpt_if)
    uops_2_debug_fsrc <= mux(_GEN_85, io_enq_bits_uop_debug_fsrc, uops_2_debug_fsrc)
    uops_2_debug_tsrc <= mux(_GEN_85, io_enq_bits_uop_debug_tsrc, uops_2_debug_tsrc)
    uops_2_br_mask <= mux((do_enq & _GEN_84), _uops_br_mask_T_1, (((~valids_2).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_2_br_mask))
    uops_3_uopc <= mux(_GEN_87, io_enq_bits_uop_uopc, uops_3_uopc)
    uops_3_inst <= mux(_GEN_87, io_enq_bits_uop_inst, uops_3_inst)
    uops_3_debug_inst <= mux(_GEN_87, io_enq_bits_uop_debug_inst, uops_3_debug_inst)
    uops_3_is_rvc <= mux(_GEN_87, io_enq_bits_uop_is_rvc, uops_3_is_rvc)
    uops_3_debug_pc <= mux(_GEN_87, io_enq_bits_uop_debug_pc, uops_3_debug_pc)
    uops_3_iq_type <= mux(_GEN_87, io_enq_bits_uop_iq_type, uops_3_iq_type)
    uops_3_fu_code <= mux(_GEN_87, io_enq_bits_uop_fu_code, uops_3_fu_code)
    uops_3_ctrl_br_type <= mux(_GEN_87, io_enq_bits_uop_ctrl_br_type, uops_3_ctrl_br_type)
    uops_3_ctrl_op1_sel <= mux(_GEN_87, io_enq_bits_uop_ctrl_op1_sel, uops_3_ctrl_op1_sel)
    uops_3_ctrl_op2_sel <= mux(_GEN_87, io_enq_bits_uop_ctrl_op2_sel, uops_3_ctrl_op2_sel)
    uops_3_ctrl_imm_sel <= mux(_GEN_87, io_enq_bits_uop_ctrl_imm_sel, uops_3_ctrl_imm_sel)
    uops_3_ctrl_op_fcn <= mux(_GEN_87, io_enq_bits_uop_ctrl_op_fcn, uops_3_ctrl_op_fcn)
    uops_3_ctrl_fcn_dw <= mux(_GEN_87, io_enq_bits_uop_ctrl_fcn_dw, uops_3_ctrl_fcn_dw)
    uops_3_ctrl_csr_cmd <= mux(_GEN_87, io_enq_bits_uop_ctrl_csr_cmd, uops_3_ctrl_csr_cmd)
    uops_3_ctrl_is_load <= mux(_GEN_87, io_enq_bits_uop_ctrl_is_load, uops_3_ctrl_is_load)
    uops_3_ctrl_is_sta <= mux(_GEN_87, io_enq_bits_uop_ctrl_is_sta, uops_3_ctrl_is_sta)
    uops_3_ctrl_is_std <= mux(_GEN_87, io_enq_bits_uop_ctrl_is_std, uops_3_ctrl_is_std)
    uops_3_iw_state <= mux(_GEN_87, io_enq_bits_uop_iw_state, uops_3_iw_state)
    uops_3_iw_p1_poisoned <= mux(_GEN_87, io_enq_bits_uop_iw_p1_poisoned, uops_3_iw_p1_poisoned)
    uops_3_iw_p2_poisoned <= mux(_GEN_87, io_enq_bits_uop_iw_p2_poisoned, uops_3_iw_p2_poisoned)
    uops_3_is_br <= mux(_GEN_87, io_enq_bits_uop_is_br, uops_3_is_br)
    uops_3_is_jalr <= mux(_GEN_87, io_enq_bits_uop_is_jalr, uops_3_is_jalr)
    uops_3_is_jal <= mux(_GEN_87, io_enq_bits_uop_is_jal, uops_3_is_jal)
    uops_3_is_sfb <= mux(_GEN_87, io_enq_bits_uop_is_sfb, uops_3_is_sfb)
    uops_3_br_tag <= mux(_GEN_87, io_enq_bits_uop_br_tag, uops_3_br_tag)
    uops_3_ftq_idx <= mux(_GEN_87, io_enq_bits_uop_ftq_idx, uops_3_ftq_idx)
    uops_3_edge_inst <= mux(_GEN_87, io_enq_bits_uop_edge_inst, uops_3_edge_inst)
    uops_3_pc_lob <= mux(_GEN_87, io_enq_bits_uop_pc_lob, uops_3_pc_lob)
    uops_3_taken <= mux(_GEN_87, io_enq_bits_uop_taken, uops_3_taken)
    uops_3_imm_packed <= mux(_GEN_87, io_enq_bits_uop_imm_packed, uops_3_imm_packed)
    uops_3_csr_addr <= mux(_GEN_87, io_enq_bits_uop_csr_addr, uops_3_csr_addr)
    uops_3_rob_idx <= mux(_GEN_87, io_enq_bits_uop_rob_idx, uops_3_rob_idx)
    uops_3_ldq_idx <= mux(_GEN_87, io_enq_bits_uop_ldq_idx, uops_3_ldq_idx)
    uops_3_stq_idx <= mux(_GEN_87, io_enq_bits_uop_stq_idx, uops_3_stq_idx)
    uops_3_rxq_idx <= mux(_GEN_87, io_enq_bits_uop_rxq_idx, uops_3_rxq_idx)
    uops_3_pdst <= mux(_GEN_87, io_enq_bits_uop_pdst, uops_3_pdst)
    uops_3_prs1 <= mux(_GEN_87, io_enq_bits_uop_prs1, uops_3_prs1)
    uops_3_prs2 <= mux(_GEN_87, io_enq_bits_uop_prs2, uops_3_prs2)
    uops_3_prs3 <= mux(_GEN_87, io_enq_bits_uop_prs3, uops_3_prs3)
    uops_3_ppred <= mux(_GEN_87, io_enq_bits_uop_ppred, uops_3_ppred)
    uops_3_prs1_busy <= mux(_GEN_87, io_enq_bits_uop_prs1_busy, uops_3_prs1_busy)
    uops_3_prs2_busy <= mux(_GEN_87, io_enq_bits_uop_prs2_busy, uops_3_prs2_busy)
    uops_3_prs3_busy <= mux(_GEN_87, io_enq_bits_uop_prs3_busy, uops_3_prs3_busy)
    uops_3_ppred_busy <= mux(_GEN_87, io_enq_bits_uop_ppred_busy, uops_3_ppred_busy)
    uops_3_stale_pdst <= mux(_GEN_87, io_enq_bits_uop_stale_pdst, uops_3_stale_pdst)
    uops_3_exception <= mux(_GEN_87, io_enq_bits_uop_exception, uops_3_exception)
    uops_3_exc_cause <= mux(_GEN_87, io_enq_bits_uop_exc_cause, uops_3_exc_cause)
    uops_3_bypassable <= mux(_GEN_87, io_enq_bits_uop_bypassable, uops_3_bypassable)
    uops_3_mem_cmd <= mux(_GEN_87, io_enq_bits_uop_mem_cmd, uops_3_mem_cmd)
    uops_3_mem_size <= mux(_GEN_87, io_enq_bits_uop_mem_size, uops_3_mem_size)
    uops_3_mem_signed <= mux(_GEN_87, io_enq_bits_uop_mem_signed, uops_3_mem_signed)
    uops_3_is_fence <= mux(_GEN_87, io_enq_bits_uop_is_fence, uops_3_is_fence)
    uops_3_is_fencei <= mux(_GEN_87, io_enq_bits_uop_is_fencei, uops_3_is_fencei)
    uops_3_is_amo <= mux(_GEN_87, io_enq_bits_uop_is_amo, uops_3_is_amo)
    uops_3_uses_ldq <= mux(_GEN_87, io_enq_bits_uop_uses_ldq, uops_3_uses_ldq)
    uops_3_uses_stq <= mux(_GEN_87, io_enq_bits_uop_uses_stq, uops_3_uses_stq)
    uops_3_is_sys_pc2epc <= mux(_GEN_87, io_enq_bits_uop_is_sys_pc2epc, uops_3_is_sys_pc2epc)
    uops_3_is_unique <= mux(_GEN_87, io_enq_bits_uop_is_unique, uops_3_is_unique)
    uops_3_flush_on_commit <= mux(_GEN_87, io_enq_bits_uop_flush_on_commit, uops_3_flush_on_commit)
    uops_3_ldst_is_rs1 <= mux(_GEN_87, io_enq_bits_uop_ldst_is_rs1, uops_3_ldst_is_rs1)
    uops_3_ldst <= mux(_GEN_87, io_enq_bits_uop_ldst, uops_3_ldst)
    uops_3_lrs1 <= mux(_GEN_87, io_enq_bits_uop_lrs1, uops_3_lrs1)
    uops_3_lrs2 <= mux(_GEN_87, io_enq_bits_uop_lrs2, uops_3_lrs2)
    uops_3_lrs3 <= mux(_GEN_87, io_enq_bits_uop_lrs3, uops_3_lrs3)
    uops_3_ldst_val <= mux(_GEN_87, io_enq_bits_uop_ldst_val, uops_3_ldst_val)
    uops_3_dst_rtype <= mux(_GEN_87, io_enq_bits_uop_dst_rtype, uops_3_dst_rtype)
    uops_3_lrs1_rtype <= mux(_GEN_87, io_enq_bits_uop_lrs1_rtype, uops_3_lrs1_rtype)
    uops_3_lrs2_rtype <= mux(_GEN_87, io_enq_bits_uop_lrs2_rtype, uops_3_lrs2_rtype)
    uops_3_frs3_en <= mux(_GEN_87, io_enq_bits_uop_frs3_en, uops_3_frs3_en)
    uops_3_fp_val <= mux(_GEN_87, io_enq_bits_uop_fp_val, uops_3_fp_val)
    uops_3_fp_single <= mux(_GEN_87, io_enq_bits_uop_fp_single, uops_3_fp_single)
    uops_3_xcpt_pf_if <= mux(_GEN_87, io_enq_bits_uop_xcpt_pf_if, uops_3_xcpt_pf_if)
    uops_3_xcpt_ae_if <= mux(_GEN_87, io_enq_bits_uop_xcpt_ae_if, uops_3_xcpt_ae_if)
    uops_3_xcpt_ma_if <= mux(_GEN_87, io_enq_bits_uop_xcpt_ma_if, uops_3_xcpt_ma_if)
    uops_3_bp_debug_if <= mux(_GEN_87, io_enq_bits_uop_bp_debug_if, uops_3_bp_debug_if)
    uops_3_bp_xcpt_if <= mux(_GEN_87, io_enq_bits_uop_bp_xcpt_if, uops_3_bp_xcpt_if)
    uops_3_debug_fsrc <= mux(_GEN_87, io_enq_bits_uop_debug_fsrc, uops_3_debug_fsrc)
    uops_3_debug_tsrc <= mux(_GEN_87, io_enq_bits_uop_debug_tsrc, uops_3_debug_tsrc)
    uops_3_br_mask <= mux((do_enq & _GEN_86), _uops_br_mask_T_1, (((~valids_3).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_3_br_mask))
    uops_4_uopc <= mux(_GEN_89, io_enq_bits_uop_uopc, uops_4_uopc)
    uops_4_inst <= mux(_GEN_89, io_enq_bits_uop_inst, uops_4_inst)
    uops_4_debug_inst <= mux(_GEN_89, io_enq_bits_uop_debug_inst, uops_4_debug_inst)
    uops_4_is_rvc <= mux(_GEN_89, io_enq_bits_uop_is_rvc, uops_4_is_rvc)
    uops_4_debug_pc <= mux(_GEN_89, io_enq_bits_uop_debug_pc, uops_4_debug_pc)
    uops_4_iq_type <= mux(_GEN_89, io_enq_bits_uop_iq_type, uops_4_iq_type)
    uops_4_fu_code <= mux(_GEN_89, io_enq_bits_uop_fu_code, uops_4_fu_code)
    uops_4_ctrl_br_type <= mux(_GEN_89, io_enq_bits_uop_ctrl_br_type, uops_4_ctrl_br_type)
    uops_4_ctrl_op1_sel <= mux(_GEN_89, io_enq_bits_uop_ctrl_op1_sel, uops_4_ctrl_op1_sel)
    uops_4_ctrl_op2_sel <= mux(_GEN_89, io_enq_bits_uop_ctrl_op2_sel, uops_4_ctrl_op2_sel)
    uops_4_ctrl_imm_sel <= mux(_GEN_89, io_enq_bits_uop_ctrl_imm_sel, uops_4_ctrl_imm_sel)
    uops_4_ctrl_op_fcn <= mux(_GEN_89, io_enq_bits_uop_ctrl_op_fcn, uops_4_ctrl_op_fcn)
    uops_4_ctrl_fcn_dw <= mux(_GEN_89, io_enq_bits_uop_ctrl_fcn_dw, uops_4_ctrl_fcn_dw)
    uops_4_ctrl_csr_cmd <= mux(_GEN_89, io_enq_bits_uop_ctrl_csr_cmd, uops_4_ctrl_csr_cmd)
    uops_4_ctrl_is_load <= mux(_GEN_89, io_enq_bits_uop_ctrl_is_load, uops_4_ctrl_is_load)
    uops_4_ctrl_is_sta <= mux(_GEN_89, io_enq_bits_uop_ctrl_is_sta, uops_4_ctrl_is_sta)
    uops_4_ctrl_is_std <= mux(_GEN_89, io_enq_bits_uop_ctrl_is_std, uops_4_ctrl_is_std)
    uops_4_iw_state <= mux(_GEN_89, io_enq_bits_uop_iw_state, uops_4_iw_state)
    uops_4_iw_p1_poisoned <= mux(_GEN_89, io_enq_bits_uop_iw_p1_poisoned, uops_4_iw_p1_poisoned)
    uops_4_iw_p2_poisoned <= mux(_GEN_89, io_enq_bits_uop_iw_p2_poisoned, uops_4_iw_p2_poisoned)
    uops_4_is_br <= mux(_GEN_89, io_enq_bits_uop_is_br, uops_4_is_br)
    uops_4_is_jalr <= mux(_GEN_89, io_enq_bits_uop_is_jalr, uops_4_is_jalr)
    uops_4_is_jal <= mux(_GEN_89, io_enq_bits_uop_is_jal, uops_4_is_jal)
    uops_4_is_sfb <= mux(_GEN_89, io_enq_bits_uop_is_sfb, uops_4_is_sfb)
    uops_4_br_tag <= mux(_GEN_89, io_enq_bits_uop_br_tag, uops_4_br_tag)
    uops_4_ftq_idx <= mux(_GEN_89, io_enq_bits_uop_ftq_idx, uops_4_ftq_idx)
    uops_4_edge_inst <= mux(_GEN_89, io_enq_bits_uop_edge_inst, uops_4_edge_inst)
    uops_4_pc_lob <= mux(_GEN_89, io_enq_bits_uop_pc_lob, uops_4_pc_lob)
    uops_4_taken <= mux(_GEN_89, io_enq_bits_uop_taken, uops_4_taken)
    uops_4_imm_packed <= mux(_GEN_89, io_enq_bits_uop_imm_packed, uops_4_imm_packed)
    uops_4_csr_addr <= mux(_GEN_89, io_enq_bits_uop_csr_addr, uops_4_csr_addr)
    uops_4_rob_idx <= mux(_GEN_89, io_enq_bits_uop_rob_idx, uops_4_rob_idx)
    uops_4_ldq_idx <= mux(_GEN_89, io_enq_bits_uop_ldq_idx, uops_4_ldq_idx)
    uops_4_stq_idx <= mux(_GEN_89, io_enq_bits_uop_stq_idx, uops_4_stq_idx)
    uops_4_rxq_idx <= mux(_GEN_89, io_enq_bits_uop_rxq_idx, uops_4_rxq_idx)
    uops_4_pdst <= mux(_GEN_89, io_enq_bits_uop_pdst, uops_4_pdst)
    uops_4_prs1 <= mux(_GEN_89, io_enq_bits_uop_prs1, uops_4_prs1)
    uops_4_prs2 <= mux(_GEN_89, io_enq_bits_uop_prs2, uops_4_prs2)
    uops_4_prs3 <= mux(_GEN_89, io_enq_bits_uop_prs3, uops_4_prs3)
    uops_4_ppred <= mux(_GEN_89, io_enq_bits_uop_ppred, uops_4_ppred)
    uops_4_prs1_busy <= mux(_GEN_89, io_enq_bits_uop_prs1_busy, uops_4_prs1_busy)
    uops_4_prs2_busy <= mux(_GEN_89, io_enq_bits_uop_prs2_busy, uops_4_prs2_busy)
    uops_4_prs3_busy <= mux(_GEN_89, io_enq_bits_uop_prs3_busy, uops_4_prs3_busy)
    uops_4_ppred_busy <= mux(_GEN_89, io_enq_bits_uop_ppred_busy, uops_4_ppred_busy)
    uops_4_stale_pdst <= mux(_GEN_89, io_enq_bits_uop_stale_pdst, uops_4_stale_pdst)
    uops_4_exception <= mux(_GEN_89, io_enq_bits_uop_exception, uops_4_exception)
    uops_4_exc_cause <= mux(_GEN_89, io_enq_bits_uop_exc_cause, uops_4_exc_cause)
    uops_4_bypassable <= mux(_GEN_89, io_enq_bits_uop_bypassable, uops_4_bypassable)
    uops_4_mem_cmd <= mux(_GEN_89, io_enq_bits_uop_mem_cmd, uops_4_mem_cmd)
    uops_4_mem_size <= mux(_GEN_89, io_enq_bits_uop_mem_size, uops_4_mem_size)
    uops_4_mem_signed <= mux(_GEN_89, io_enq_bits_uop_mem_signed, uops_4_mem_signed)
    uops_4_is_fence <= mux(_GEN_89, io_enq_bits_uop_is_fence, uops_4_is_fence)
    uops_4_is_fencei <= mux(_GEN_89, io_enq_bits_uop_is_fencei, uops_4_is_fencei)
    uops_4_is_amo <= mux(_GEN_89, io_enq_bits_uop_is_amo, uops_4_is_amo)
    uops_4_uses_ldq <= mux(_GEN_89, io_enq_bits_uop_uses_ldq, uops_4_uses_ldq)
    uops_4_uses_stq <= mux(_GEN_89, io_enq_bits_uop_uses_stq, uops_4_uses_stq)
    uops_4_is_sys_pc2epc <= mux(_GEN_89, io_enq_bits_uop_is_sys_pc2epc, uops_4_is_sys_pc2epc)
    uops_4_is_unique <= mux(_GEN_89, io_enq_bits_uop_is_unique, uops_4_is_unique)
    uops_4_flush_on_commit <= mux(_GEN_89, io_enq_bits_uop_flush_on_commit, uops_4_flush_on_commit)
    uops_4_ldst_is_rs1 <= mux(_GEN_89, io_enq_bits_uop_ldst_is_rs1, uops_4_ldst_is_rs1)
    uops_4_ldst <= mux(_GEN_89, io_enq_bits_uop_ldst, uops_4_ldst)
    uops_4_lrs1 <= mux(_GEN_89, io_enq_bits_uop_lrs1, uops_4_lrs1)
    uops_4_lrs2 <= mux(_GEN_89, io_enq_bits_uop_lrs2, uops_4_lrs2)
    uops_4_lrs3 <= mux(_GEN_89, io_enq_bits_uop_lrs3, uops_4_lrs3)
    uops_4_ldst_val <= mux(_GEN_89, io_enq_bits_uop_ldst_val, uops_4_ldst_val)
    uops_4_dst_rtype <= mux(_GEN_89, io_enq_bits_uop_dst_rtype, uops_4_dst_rtype)
    uops_4_lrs1_rtype <= mux(_GEN_89, io_enq_bits_uop_lrs1_rtype, uops_4_lrs1_rtype)
    uops_4_lrs2_rtype <= mux(_GEN_89, io_enq_bits_uop_lrs2_rtype, uops_4_lrs2_rtype)
    uops_4_frs3_en <= mux(_GEN_89, io_enq_bits_uop_frs3_en, uops_4_frs3_en)
    uops_4_fp_val <= mux(_GEN_89, io_enq_bits_uop_fp_val, uops_4_fp_val)
    uops_4_fp_single <= mux(_GEN_89, io_enq_bits_uop_fp_single, uops_4_fp_single)
    uops_4_xcpt_pf_if <= mux(_GEN_89, io_enq_bits_uop_xcpt_pf_if, uops_4_xcpt_pf_if)
    uops_4_xcpt_ae_if <= mux(_GEN_89, io_enq_bits_uop_xcpt_ae_if, uops_4_xcpt_ae_if)
    uops_4_xcpt_ma_if <= mux(_GEN_89, io_enq_bits_uop_xcpt_ma_if, uops_4_xcpt_ma_if)
    uops_4_bp_debug_if <= mux(_GEN_89, io_enq_bits_uop_bp_debug_if, uops_4_bp_debug_if)
    uops_4_bp_xcpt_if <= mux(_GEN_89, io_enq_bits_uop_bp_xcpt_if, uops_4_bp_xcpt_if)
    uops_4_debug_fsrc <= mux(_GEN_89, io_enq_bits_uop_debug_fsrc, uops_4_debug_fsrc)
    uops_4_debug_tsrc <= mux(_GEN_89, io_enq_bits_uop_debug_tsrc, uops_4_debug_tsrc)
    uops_4_br_mask <= mux((do_enq & _GEN_88), _uops_br_mask_T_1, (((~valids_4).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_4_br_mask))
    uops_5_uopc <= mux(_GEN_91, io_enq_bits_uop_uopc, uops_5_uopc)
    uops_5_inst <= mux(_GEN_91, io_enq_bits_uop_inst, uops_5_inst)
    uops_5_debug_inst <= mux(_GEN_91, io_enq_bits_uop_debug_inst, uops_5_debug_inst)
    uops_5_is_rvc <= mux(_GEN_91, io_enq_bits_uop_is_rvc, uops_5_is_rvc)
    uops_5_debug_pc <= mux(_GEN_91, io_enq_bits_uop_debug_pc, uops_5_debug_pc)
    uops_5_iq_type <= mux(_GEN_91, io_enq_bits_uop_iq_type, uops_5_iq_type)
    uops_5_fu_code <= mux(_GEN_91, io_enq_bits_uop_fu_code, uops_5_fu_code)
    uops_5_ctrl_br_type <= mux(_GEN_91, io_enq_bits_uop_ctrl_br_type, uops_5_ctrl_br_type)
    uops_5_ctrl_op1_sel <= mux(_GEN_91, io_enq_bits_uop_ctrl_op1_sel, uops_5_ctrl_op1_sel)
    uops_5_ctrl_op2_sel <= mux(_GEN_91, io_enq_bits_uop_ctrl_op2_sel, uops_5_ctrl_op2_sel)
    uops_5_ctrl_imm_sel <= mux(_GEN_91, io_enq_bits_uop_ctrl_imm_sel, uops_5_ctrl_imm_sel)
    uops_5_ctrl_op_fcn <= mux(_GEN_91, io_enq_bits_uop_ctrl_op_fcn, uops_5_ctrl_op_fcn)
    uops_5_ctrl_fcn_dw <= mux(_GEN_91, io_enq_bits_uop_ctrl_fcn_dw, uops_5_ctrl_fcn_dw)
    uops_5_ctrl_csr_cmd <= mux(_GEN_91, io_enq_bits_uop_ctrl_csr_cmd, uops_5_ctrl_csr_cmd)
    uops_5_ctrl_is_load <= mux(_GEN_91, io_enq_bits_uop_ctrl_is_load, uops_5_ctrl_is_load)
    uops_5_ctrl_is_sta <= mux(_GEN_91, io_enq_bits_uop_ctrl_is_sta, uops_5_ctrl_is_sta)
    uops_5_ctrl_is_std <= mux(_GEN_91, io_enq_bits_uop_ctrl_is_std, uops_5_ctrl_is_std)
    uops_5_iw_state <= mux(_GEN_91, io_enq_bits_uop_iw_state, uops_5_iw_state)
    uops_5_iw_p1_poisoned <= mux(_GEN_91, io_enq_bits_uop_iw_p1_poisoned, uops_5_iw_p1_poisoned)
    uops_5_iw_p2_poisoned <= mux(_GEN_91, io_enq_bits_uop_iw_p2_poisoned, uops_5_iw_p2_poisoned)
    uops_5_is_br <= mux(_GEN_91, io_enq_bits_uop_is_br, uops_5_is_br)
    uops_5_is_jalr <= mux(_GEN_91, io_enq_bits_uop_is_jalr, uops_5_is_jalr)
    uops_5_is_jal <= mux(_GEN_91, io_enq_bits_uop_is_jal, uops_5_is_jal)
    uops_5_is_sfb <= mux(_GEN_91, io_enq_bits_uop_is_sfb, uops_5_is_sfb)
    uops_5_br_tag <= mux(_GEN_91, io_enq_bits_uop_br_tag, uops_5_br_tag)
    uops_5_ftq_idx <= mux(_GEN_91, io_enq_bits_uop_ftq_idx, uops_5_ftq_idx)
    uops_5_edge_inst <= mux(_GEN_91, io_enq_bits_uop_edge_inst, uops_5_edge_inst)
    uops_5_pc_lob <= mux(_GEN_91, io_enq_bits_uop_pc_lob, uops_5_pc_lob)
    uops_5_taken <= mux(_GEN_91, io_enq_bits_uop_taken, uops_5_taken)
    uops_5_imm_packed <= mux(_GEN_91, io_enq_bits_uop_imm_packed, uops_5_imm_packed)
    uops_5_csr_addr <= mux(_GEN_91, io_enq_bits_uop_csr_addr, uops_5_csr_addr)
    uops_5_rob_idx <= mux(_GEN_91, io_enq_bits_uop_rob_idx, uops_5_rob_idx)
    uops_5_ldq_idx <= mux(_GEN_91, io_enq_bits_uop_ldq_idx, uops_5_ldq_idx)
    uops_5_stq_idx <= mux(_GEN_91, io_enq_bits_uop_stq_idx, uops_5_stq_idx)
    uops_5_rxq_idx <= mux(_GEN_91, io_enq_bits_uop_rxq_idx, uops_5_rxq_idx)
    uops_5_pdst <= mux(_GEN_91, io_enq_bits_uop_pdst, uops_5_pdst)
    uops_5_prs1 <= mux(_GEN_91, io_enq_bits_uop_prs1, uops_5_prs1)
    uops_5_prs2 <= mux(_GEN_91, io_enq_bits_uop_prs2, uops_5_prs2)
    uops_5_prs3 <= mux(_GEN_91, io_enq_bits_uop_prs3, uops_5_prs3)
    uops_5_ppred <= mux(_GEN_91, io_enq_bits_uop_ppred, uops_5_ppred)
    uops_5_prs1_busy <= mux(_GEN_91, io_enq_bits_uop_prs1_busy, uops_5_prs1_busy)
    uops_5_prs2_busy <= mux(_GEN_91, io_enq_bits_uop_prs2_busy, uops_5_prs2_busy)
    uops_5_prs3_busy <= mux(_GEN_91, io_enq_bits_uop_prs3_busy, uops_5_prs3_busy)
    uops_5_ppred_busy <= mux(_GEN_91, io_enq_bits_uop_ppred_busy, uops_5_ppred_busy)
    uops_5_stale_pdst <= mux(_GEN_91, io_enq_bits_uop_stale_pdst, uops_5_stale_pdst)
    uops_5_exception <= mux(_GEN_91, io_enq_bits_uop_exception, uops_5_exception)
    uops_5_exc_cause <= mux(_GEN_91, io_enq_bits_uop_exc_cause, uops_5_exc_cause)
    uops_5_bypassable <= mux(_GEN_91, io_enq_bits_uop_bypassable, uops_5_bypassable)
    uops_5_mem_cmd <= mux(_GEN_91, io_enq_bits_uop_mem_cmd, uops_5_mem_cmd)
    uops_5_mem_size <= mux(_GEN_91, io_enq_bits_uop_mem_size, uops_5_mem_size)
    uops_5_mem_signed <= mux(_GEN_91, io_enq_bits_uop_mem_signed, uops_5_mem_signed)
    uops_5_is_fence <= mux(_GEN_91, io_enq_bits_uop_is_fence, uops_5_is_fence)
    uops_5_is_fencei <= mux(_GEN_91, io_enq_bits_uop_is_fencei, uops_5_is_fencei)
    uops_5_is_amo <= mux(_GEN_91, io_enq_bits_uop_is_amo, uops_5_is_amo)
    uops_5_uses_ldq <= mux(_GEN_91, io_enq_bits_uop_uses_ldq, uops_5_uses_ldq)
    uops_5_uses_stq <= mux(_GEN_91, io_enq_bits_uop_uses_stq, uops_5_uses_stq)
    uops_5_is_sys_pc2epc <= mux(_GEN_91, io_enq_bits_uop_is_sys_pc2epc, uops_5_is_sys_pc2epc)
    uops_5_is_unique <= mux(_GEN_91, io_enq_bits_uop_is_unique, uops_5_is_unique)
    uops_5_flush_on_commit <= mux(_GEN_91, io_enq_bits_uop_flush_on_commit, uops_5_flush_on_commit)
    uops_5_ldst_is_rs1 <= mux(_GEN_91, io_enq_bits_uop_ldst_is_rs1, uops_5_ldst_is_rs1)
    uops_5_ldst <= mux(_GEN_91, io_enq_bits_uop_ldst, uops_5_ldst)
    uops_5_lrs1 <= mux(_GEN_91, io_enq_bits_uop_lrs1, uops_5_lrs1)
    uops_5_lrs2 <= mux(_GEN_91, io_enq_bits_uop_lrs2, uops_5_lrs2)
    uops_5_lrs3 <= mux(_GEN_91, io_enq_bits_uop_lrs3, uops_5_lrs3)
    uops_5_ldst_val <= mux(_GEN_91, io_enq_bits_uop_ldst_val, uops_5_ldst_val)
    uops_5_dst_rtype <= mux(_GEN_91, io_enq_bits_uop_dst_rtype, uops_5_dst_rtype)
    uops_5_lrs1_rtype <= mux(_GEN_91, io_enq_bits_uop_lrs1_rtype, uops_5_lrs1_rtype)
    uops_5_lrs2_rtype <= mux(_GEN_91, io_enq_bits_uop_lrs2_rtype, uops_5_lrs2_rtype)
    uops_5_frs3_en <= mux(_GEN_91, io_enq_bits_uop_frs3_en, uops_5_frs3_en)
    uops_5_fp_val <= mux(_GEN_91, io_enq_bits_uop_fp_val, uops_5_fp_val)
    uops_5_fp_single <= mux(_GEN_91, io_enq_bits_uop_fp_single, uops_5_fp_single)
    uops_5_xcpt_pf_if <= mux(_GEN_91, io_enq_bits_uop_xcpt_pf_if, uops_5_xcpt_pf_if)
    uops_5_xcpt_ae_if <= mux(_GEN_91, io_enq_bits_uop_xcpt_ae_if, uops_5_xcpt_ae_if)
    uops_5_xcpt_ma_if <= mux(_GEN_91, io_enq_bits_uop_xcpt_ma_if, uops_5_xcpt_ma_if)
    uops_5_bp_debug_if <= mux(_GEN_91, io_enq_bits_uop_bp_debug_if, uops_5_bp_debug_if)
    uops_5_bp_xcpt_if <= mux(_GEN_91, io_enq_bits_uop_bp_xcpt_if, uops_5_bp_xcpt_if)
    uops_5_debug_fsrc <= mux(_GEN_91, io_enq_bits_uop_debug_fsrc, uops_5_debug_fsrc)
    uops_5_debug_tsrc <= mux(_GEN_91, io_enq_bits_uop_debug_tsrc, uops_5_debug_tsrc)
    uops_5_br_mask <= mux((do_enq & _GEN_90), _uops_br_mask_T_1, (((~valids_5).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_5_br_mask))
    uops_6_uopc <= mux(_GEN_93, io_enq_bits_uop_uopc, uops_6_uopc)
    uops_6_inst <= mux(_GEN_93, io_enq_bits_uop_inst, uops_6_inst)
    uops_6_debug_inst <= mux(_GEN_93, io_enq_bits_uop_debug_inst, uops_6_debug_inst)
    uops_6_is_rvc <= mux(_GEN_93, io_enq_bits_uop_is_rvc, uops_6_is_rvc)
    uops_6_debug_pc <= mux(_GEN_93, io_enq_bits_uop_debug_pc, uops_6_debug_pc)
    uops_6_iq_type <= mux(_GEN_93, io_enq_bits_uop_iq_type, uops_6_iq_type)
    uops_6_fu_code <= mux(_GEN_93, io_enq_bits_uop_fu_code, uops_6_fu_code)
    uops_6_ctrl_br_type <= mux(_GEN_93, io_enq_bits_uop_ctrl_br_type, uops_6_ctrl_br_type)
    uops_6_ctrl_op1_sel <= mux(_GEN_93, io_enq_bits_uop_ctrl_op1_sel, uops_6_ctrl_op1_sel)
    uops_6_ctrl_op2_sel <= mux(_GEN_93, io_enq_bits_uop_ctrl_op2_sel, uops_6_ctrl_op2_sel)
    uops_6_ctrl_imm_sel <= mux(_GEN_93, io_enq_bits_uop_ctrl_imm_sel, uops_6_ctrl_imm_sel)
    uops_6_ctrl_op_fcn <= mux(_GEN_93, io_enq_bits_uop_ctrl_op_fcn, uops_6_ctrl_op_fcn)
    uops_6_ctrl_fcn_dw <= mux(_GEN_93, io_enq_bits_uop_ctrl_fcn_dw, uops_6_ctrl_fcn_dw)
    uops_6_ctrl_csr_cmd <= mux(_GEN_93, io_enq_bits_uop_ctrl_csr_cmd, uops_6_ctrl_csr_cmd)
    uops_6_ctrl_is_load <= mux(_GEN_93, io_enq_bits_uop_ctrl_is_load, uops_6_ctrl_is_load)
    uops_6_ctrl_is_sta <= mux(_GEN_93, io_enq_bits_uop_ctrl_is_sta, uops_6_ctrl_is_sta)
    uops_6_ctrl_is_std <= mux(_GEN_93, io_enq_bits_uop_ctrl_is_std, uops_6_ctrl_is_std)
    uops_6_iw_state <= mux(_GEN_93, io_enq_bits_uop_iw_state, uops_6_iw_state)
    uops_6_iw_p1_poisoned <= mux(_GEN_93, io_enq_bits_uop_iw_p1_poisoned, uops_6_iw_p1_poisoned)
    uops_6_iw_p2_poisoned <= mux(_GEN_93, io_enq_bits_uop_iw_p2_poisoned, uops_6_iw_p2_poisoned)
    uops_6_is_br <= mux(_GEN_93, io_enq_bits_uop_is_br, uops_6_is_br)
    uops_6_is_jalr <= mux(_GEN_93, io_enq_bits_uop_is_jalr, uops_6_is_jalr)
    uops_6_is_jal <= mux(_GEN_93, io_enq_bits_uop_is_jal, uops_6_is_jal)
    uops_6_is_sfb <= mux(_GEN_93, io_enq_bits_uop_is_sfb, uops_6_is_sfb)
    uops_6_br_tag <= mux(_GEN_93, io_enq_bits_uop_br_tag, uops_6_br_tag)
    uops_6_ftq_idx <= mux(_GEN_93, io_enq_bits_uop_ftq_idx, uops_6_ftq_idx)
    uops_6_edge_inst <= mux(_GEN_93, io_enq_bits_uop_edge_inst, uops_6_edge_inst)
    uops_6_pc_lob <= mux(_GEN_93, io_enq_bits_uop_pc_lob, uops_6_pc_lob)
    uops_6_taken <= mux(_GEN_93, io_enq_bits_uop_taken, uops_6_taken)
    uops_6_imm_packed <= mux(_GEN_93, io_enq_bits_uop_imm_packed, uops_6_imm_packed)
    uops_6_csr_addr <= mux(_GEN_93, io_enq_bits_uop_csr_addr, uops_6_csr_addr)
    uops_6_rob_idx <= mux(_GEN_93, io_enq_bits_uop_rob_idx, uops_6_rob_idx)
    uops_6_ldq_idx <= mux(_GEN_93, io_enq_bits_uop_ldq_idx, uops_6_ldq_idx)
    uops_6_stq_idx <= mux(_GEN_93, io_enq_bits_uop_stq_idx, uops_6_stq_idx)
    uops_6_rxq_idx <= mux(_GEN_93, io_enq_bits_uop_rxq_idx, uops_6_rxq_idx)
    uops_6_pdst <= mux(_GEN_93, io_enq_bits_uop_pdst, uops_6_pdst)
    uops_6_prs1 <= mux(_GEN_93, io_enq_bits_uop_prs1, uops_6_prs1)
    uops_6_prs2 <= mux(_GEN_93, io_enq_bits_uop_prs2, uops_6_prs2)
    uops_6_prs3 <= mux(_GEN_93, io_enq_bits_uop_prs3, uops_6_prs3)
    uops_6_ppred <= mux(_GEN_93, io_enq_bits_uop_ppred, uops_6_ppred)
    uops_6_prs1_busy <= mux(_GEN_93, io_enq_bits_uop_prs1_busy, uops_6_prs1_busy)
    uops_6_prs2_busy <= mux(_GEN_93, io_enq_bits_uop_prs2_busy, uops_6_prs2_busy)
    uops_6_prs3_busy <= mux(_GEN_93, io_enq_bits_uop_prs3_busy, uops_6_prs3_busy)
    uops_6_ppred_busy <= mux(_GEN_93, io_enq_bits_uop_ppred_busy, uops_6_ppred_busy)
    uops_6_stale_pdst <= mux(_GEN_93, io_enq_bits_uop_stale_pdst, uops_6_stale_pdst)
    uops_6_exception <= mux(_GEN_93, io_enq_bits_uop_exception, uops_6_exception)
    uops_6_exc_cause <= mux(_GEN_93, io_enq_bits_uop_exc_cause, uops_6_exc_cause)
    uops_6_bypassable <= mux(_GEN_93, io_enq_bits_uop_bypassable, uops_6_bypassable)
    uops_6_mem_cmd <= mux(_GEN_93, io_enq_bits_uop_mem_cmd, uops_6_mem_cmd)
    uops_6_mem_size <= mux(_GEN_93, io_enq_bits_uop_mem_size, uops_6_mem_size)
    uops_6_mem_signed <= mux(_GEN_93, io_enq_bits_uop_mem_signed, uops_6_mem_signed)
    uops_6_is_fence <= mux(_GEN_93, io_enq_bits_uop_is_fence, uops_6_is_fence)
    uops_6_is_fencei <= mux(_GEN_93, io_enq_bits_uop_is_fencei, uops_6_is_fencei)
    uops_6_is_amo <= mux(_GEN_93, io_enq_bits_uop_is_amo, uops_6_is_amo)
    uops_6_uses_ldq <= mux(_GEN_93, io_enq_bits_uop_uses_ldq, uops_6_uses_ldq)
    uops_6_uses_stq <= mux(_GEN_93, io_enq_bits_uop_uses_stq, uops_6_uses_stq)
    uops_6_is_sys_pc2epc <= mux(_GEN_93, io_enq_bits_uop_is_sys_pc2epc, uops_6_is_sys_pc2epc)
    uops_6_is_unique <= mux(_GEN_93, io_enq_bits_uop_is_unique, uops_6_is_unique)
    uops_6_flush_on_commit <= mux(_GEN_93, io_enq_bits_uop_flush_on_commit, uops_6_flush_on_commit)
    uops_6_ldst_is_rs1 <= mux(_GEN_93, io_enq_bits_uop_ldst_is_rs1, uops_6_ldst_is_rs1)
    uops_6_ldst <= mux(_GEN_93, io_enq_bits_uop_ldst, uops_6_ldst)
    uops_6_lrs1 <= mux(_GEN_93, io_enq_bits_uop_lrs1, uops_6_lrs1)
    uops_6_lrs2 <= mux(_GEN_93, io_enq_bits_uop_lrs2, uops_6_lrs2)
    uops_6_lrs3 <= mux(_GEN_93, io_enq_bits_uop_lrs3, uops_6_lrs3)
    uops_6_ldst_val <= mux(_GEN_93, io_enq_bits_uop_ldst_val, uops_6_ldst_val)
    uops_6_dst_rtype <= mux(_GEN_93, io_enq_bits_uop_dst_rtype, uops_6_dst_rtype)
    uops_6_lrs1_rtype <= mux(_GEN_93, io_enq_bits_uop_lrs1_rtype, uops_6_lrs1_rtype)
    uops_6_lrs2_rtype <= mux(_GEN_93, io_enq_bits_uop_lrs2_rtype, uops_6_lrs2_rtype)
    uops_6_frs3_en <= mux(_GEN_93, io_enq_bits_uop_frs3_en, uops_6_frs3_en)
    uops_6_fp_val <= mux(_GEN_93, io_enq_bits_uop_fp_val, uops_6_fp_val)
    uops_6_fp_single <= mux(_GEN_93, io_enq_bits_uop_fp_single, uops_6_fp_single)
    uops_6_xcpt_pf_if <= mux(_GEN_93, io_enq_bits_uop_xcpt_pf_if, uops_6_xcpt_pf_if)
    uops_6_xcpt_ae_if <= mux(_GEN_93, io_enq_bits_uop_xcpt_ae_if, uops_6_xcpt_ae_if)
    uops_6_xcpt_ma_if <= mux(_GEN_93, io_enq_bits_uop_xcpt_ma_if, uops_6_xcpt_ma_if)
    uops_6_bp_debug_if <= mux(_GEN_93, io_enq_bits_uop_bp_debug_if, uops_6_bp_debug_if)
    uops_6_bp_xcpt_if <= mux(_GEN_93, io_enq_bits_uop_bp_xcpt_if, uops_6_bp_xcpt_if)
    uops_6_debug_fsrc <= mux(_GEN_93, io_enq_bits_uop_debug_fsrc, uops_6_debug_fsrc)
    uops_6_debug_tsrc <= mux(_GEN_93, io_enq_bits_uop_debug_tsrc, uops_6_debug_tsrc)
    uops_6_br_mask <= mux((do_enq & _GEN_92), _uops_br_mask_T_1, (((~valids_6).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_6_br_mask))
    uops_7_uopc <= mux(_GEN_95, io_enq_bits_uop_uopc, uops_7_uopc)
    uops_7_inst <= mux(_GEN_95, io_enq_bits_uop_inst, uops_7_inst)
    uops_7_debug_inst <= mux(_GEN_95, io_enq_bits_uop_debug_inst, uops_7_debug_inst)
    uops_7_is_rvc <= mux(_GEN_95, io_enq_bits_uop_is_rvc, uops_7_is_rvc)
    uops_7_debug_pc <= mux(_GEN_95, io_enq_bits_uop_debug_pc, uops_7_debug_pc)
    uops_7_iq_type <= mux(_GEN_95, io_enq_bits_uop_iq_type, uops_7_iq_type)
    uops_7_fu_code <= mux(_GEN_95, io_enq_bits_uop_fu_code, uops_7_fu_code)
    uops_7_ctrl_br_type <= mux(_GEN_95, io_enq_bits_uop_ctrl_br_type, uops_7_ctrl_br_type)
    uops_7_ctrl_op1_sel <= mux(_GEN_95, io_enq_bits_uop_ctrl_op1_sel, uops_7_ctrl_op1_sel)
    uops_7_ctrl_op2_sel <= mux(_GEN_95, io_enq_bits_uop_ctrl_op2_sel, uops_7_ctrl_op2_sel)
    uops_7_ctrl_imm_sel <= mux(_GEN_95, io_enq_bits_uop_ctrl_imm_sel, uops_7_ctrl_imm_sel)
    uops_7_ctrl_op_fcn <= mux(_GEN_95, io_enq_bits_uop_ctrl_op_fcn, uops_7_ctrl_op_fcn)
    uops_7_ctrl_fcn_dw <= mux(_GEN_95, io_enq_bits_uop_ctrl_fcn_dw, uops_7_ctrl_fcn_dw)
    uops_7_ctrl_csr_cmd <= mux(_GEN_95, io_enq_bits_uop_ctrl_csr_cmd, uops_7_ctrl_csr_cmd)
    uops_7_ctrl_is_load <= mux(_GEN_95, io_enq_bits_uop_ctrl_is_load, uops_7_ctrl_is_load)
    uops_7_ctrl_is_sta <= mux(_GEN_95, io_enq_bits_uop_ctrl_is_sta, uops_7_ctrl_is_sta)
    uops_7_ctrl_is_std <= mux(_GEN_95, io_enq_bits_uop_ctrl_is_std, uops_7_ctrl_is_std)
    uops_7_iw_state <= mux(_GEN_95, io_enq_bits_uop_iw_state, uops_7_iw_state)
    uops_7_iw_p1_poisoned <= mux(_GEN_95, io_enq_bits_uop_iw_p1_poisoned, uops_7_iw_p1_poisoned)
    uops_7_iw_p2_poisoned <= mux(_GEN_95, io_enq_bits_uop_iw_p2_poisoned, uops_7_iw_p2_poisoned)
    uops_7_is_br <= mux(_GEN_95, io_enq_bits_uop_is_br, uops_7_is_br)
    uops_7_is_jalr <= mux(_GEN_95, io_enq_bits_uop_is_jalr, uops_7_is_jalr)
    uops_7_is_jal <= mux(_GEN_95, io_enq_bits_uop_is_jal, uops_7_is_jal)
    uops_7_is_sfb <= mux(_GEN_95, io_enq_bits_uop_is_sfb, uops_7_is_sfb)
    uops_7_br_tag <= mux(_GEN_95, io_enq_bits_uop_br_tag, uops_7_br_tag)
    uops_7_ftq_idx <= mux(_GEN_95, io_enq_bits_uop_ftq_idx, uops_7_ftq_idx)
    uops_7_edge_inst <= mux(_GEN_95, io_enq_bits_uop_edge_inst, uops_7_edge_inst)
    uops_7_pc_lob <= mux(_GEN_95, io_enq_bits_uop_pc_lob, uops_7_pc_lob)
    uops_7_taken <= mux(_GEN_95, io_enq_bits_uop_taken, uops_7_taken)
    uops_7_imm_packed <= mux(_GEN_95, io_enq_bits_uop_imm_packed, uops_7_imm_packed)
    uops_7_csr_addr <= mux(_GEN_95, io_enq_bits_uop_csr_addr, uops_7_csr_addr)
    uops_7_rob_idx <= mux(_GEN_95, io_enq_bits_uop_rob_idx, uops_7_rob_idx)
    uops_7_ldq_idx <= mux(_GEN_95, io_enq_bits_uop_ldq_idx, uops_7_ldq_idx)
    uops_7_stq_idx <= mux(_GEN_95, io_enq_bits_uop_stq_idx, uops_7_stq_idx)
    uops_7_rxq_idx <= mux(_GEN_95, io_enq_bits_uop_rxq_idx, uops_7_rxq_idx)
    uops_7_pdst <= mux(_GEN_95, io_enq_bits_uop_pdst, uops_7_pdst)
    uops_7_prs1 <= mux(_GEN_95, io_enq_bits_uop_prs1, uops_7_prs1)
    uops_7_prs2 <= mux(_GEN_95, io_enq_bits_uop_prs2, uops_7_prs2)
    uops_7_prs3 <= mux(_GEN_95, io_enq_bits_uop_prs3, uops_7_prs3)
    uops_7_ppred <= mux(_GEN_95, io_enq_bits_uop_ppred, uops_7_ppred)
    uops_7_prs1_busy <= mux(_GEN_95, io_enq_bits_uop_prs1_busy, uops_7_prs1_busy)
    uops_7_prs2_busy <= mux(_GEN_95, io_enq_bits_uop_prs2_busy, uops_7_prs2_busy)
    uops_7_prs3_busy <= mux(_GEN_95, io_enq_bits_uop_prs3_busy, uops_7_prs3_busy)
    uops_7_ppred_busy <= mux(_GEN_95, io_enq_bits_uop_ppred_busy, uops_7_ppred_busy)
    uops_7_stale_pdst <= mux(_GEN_95, io_enq_bits_uop_stale_pdst, uops_7_stale_pdst)
    uops_7_exception <= mux(_GEN_95, io_enq_bits_uop_exception, uops_7_exception)
    uops_7_exc_cause <= mux(_GEN_95, io_enq_bits_uop_exc_cause, uops_7_exc_cause)
    uops_7_bypassable <= mux(_GEN_95, io_enq_bits_uop_bypassable, uops_7_bypassable)
    uops_7_mem_cmd <= mux(_GEN_95, io_enq_bits_uop_mem_cmd, uops_7_mem_cmd)
    uops_7_mem_size <= mux(_GEN_95, io_enq_bits_uop_mem_size, uops_7_mem_size)
    uops_7_mem_signed <= mux(_GEN_95, io_enq_bits_uop_mem_signed, uops_7_mem_signed)
    uops_7_is_fence <= mux(_GEN_95, io_enq_bits_uop_is_fence, uops_7_is_fence)
    uops_7_is_fencei <= mux(_GEN_95, io_enq_bits_uop_is_fencei, uops_7_is_fencei)
    uops_7_is_amo <= mux(_GEN_95, io_enq_bits_uop_is_amo, uops_7_is_amo)
    uops_7_uses_ldq <= mux(_GEN_95, io_enq_bits_uop_uses_ldq, uops_7_uses_ldq)
    uops_7_uses_stq <= mux(_GEN_95, io_enq_bits_uop_uses_stq, uops_7_uses_stq)
    uops_7_is_sys_pc2epc <= mux(_GEN_95, io_enq_bits_uop_is_sys_pc2epc, uops_7_is_sys_pc2epc)
    uops_7_is_unique <= mux(_GEN_95, io_enq_bits_uop_is_unique, uops_7_is_unique)
    uops_7_flush_on_commit <= mux(_GEN_95, io_enq_bits_uop_flush_on_commit, uops_7_flush_on_commit)
    uops_7_ldst_is_rs1 <= mux(_GEN_95, io_enq_bits_uop_ldst_is_rs1, uops_7_ldst_is_rs1)
    uops_7_ldst <= mux(_GEN_95, io_enq_bits_uop_ldst, uops_7_ldst)
    uops_7_lrs1 <= mux(_GEN_95, io_enq_bits_uop_lrs1, uops_7_lrs1)
    uops_7_lrs2 <= mux(_GEN_95, io_enq_bits_uop_lrs2, uops_7_lrs2)
    uops_7_lrs3 <= mux(_GEN_95, io_enq_bits_uop_lrs3, uops_7_lrs3)
    uops_7_ldst_val <= mux(_GEN_95, io_enq_bits_uop_ldst_val, uops_7_ldst_val)
    uops_7_dst_rtype <= mux(_GEN_95, io_enq_bits_uop_dst_rtype, uops_7_dst_rtype)
    uops_7_lrs1_rtype <= mux(_GEN_95, io_enq_bits_uop_lrs1_rtype, uops_7_lrs1_rtype)
    uops_7_lrs2_rtype <= mux(_GEN_95, io_enq_bits_uop_lrs2_rtype, uops_7_lrs2_rtype)
    uops_7_frs3_en <= mux(_GEN_95, io_enq_bits_uop_frs3_en, uops_7_frs3_en)
    uops_7_fp_val <= mux(_GEN_95, io_enq_bits_uop_fp_val, uops_7_fp_val)
    uops_7_fp_single <= mux(_GEN_95, io_enq_bits_uop_fp_single, uops_7_fp_single)
    uops_7_xcpt_pf_if <= mux(_GEN_95, io_enq_bits_uop_xcpt_pf_if, uops_7_xcpt_pf_if)
    uops_7_xcpt_ae_if <= mux(_GEN_95, io_enq_bits_uop_xcpt_ae_if, uops_7_xcpt_ae_if)
    uops_7_xcpt_ma_if <= mux(_GEN_95, io_enq_bits_uop_xcpt_ma_if, uops_7_xcpt_ma_if)
    uops_7_bp_debug_if <= mux(_GEN_95, io_enq_bits_uop_bp_debug_if, uops_7_bp_debug_if)
    uops_7_bp_xcpt_if <= mux(_GEN_95, io_enq_bits_uop_bp_xcpt_if, uops_7_bp_xcpt_if)
    uops_7_debug_fsrc <= mux(_GEN_95, io_enq_bits_uop_debug_fsrc, uops_7_debug_fsrc)
    uops_7_debug_tsrc <= mux(_GEN_95, io_enq_bits_uop_debug_tsrc, uops_7_debug_tsrc)
    uops_7_br_mask <= mux((do_enq & _GEN_94), _uops_br_mask_T_1, (((~valids_7).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_7_br_mask))
    uops_8_uopc <= mux(_GEN_97, io_enq_bits_uop_uopc, uops_8_uopc)
    uops_8_inst <= mux(_GEN_97, io_enq_bits_uop_inst, uops_8_inst)
    uops_8_debug_inst <= mux(_GEN_97, io_enq_bits_uop_debug_inst, uops_8_debug_inst)
    uops_8_is_rvc <= mux(_GEN_97, io_enq_bits_uop_is_rvc, uops_8_is_rvc)
    uops_8_debug_pc <= mux(_GEN_97, io_enq_bits_uop_debug_pc, uops_8_debug_pc)
    uops_8_iq_type <= mux(_GEN_97, io_enq_bits_uop_iq_type, uops_8_iq_type)
    uops_8_fu_code <= mux(_GEN_97, io_enq_bits_uop_fu_code, uops_8_fu_code)
    uops_8_ctrl_br_type <= mux(_GEN_97, io_enq_bits_uop_ctrl_br_type, uops_8_ctrl_br_type)
    uops_8_ctrl_op1_sel <= mux(_GEN_97, io_enq_bits_uop_ctrl_op1_sel, uops_8_ctrl_op1_sel)
    uops_8_ctrl_op2_sel <= mux(_GEN_97, io_enq_bits_uop_ctrl_op2_sel, uops_8_ctrl_op2_sel)
    uops_8_ctrl_imm_sel <= mux(_GEN_97, io_enq_bits_uop_ctrl_imm_sel, uops_8_ctrl_imm_sel)
    uops_8_ctrl_op_fcn <= mux(_GEN_97, io_enq_bits_uop_ctrl_op_fcn, uops_8_ctrl_op_fcn)
    uops_8_ctrl_fcn_dw <= mux(_GEN_97, io_enq_bits_uop_ctrl_fcn_dw, uops_8_ctrl_fcn_dw)
    uops_8_ctrl_csr_cmd <= mux(_GEN_97, io_enq_bits_uop_ctrl_csr_cmd, uops_8_ctrl_csr_cmd)
    uops_8_ctrl_is_load <= mux(_GEN_97, io_enq_bits_uop_ctrl_is_load, uops_8_ctrl_is_load)
    uops_8_ctrl_is_sta <= mux(_GEN_97, io_enq_bits_uop_ctrl_is_sta, uops_8_ctrl_is_sta)
    uops_8_ctrl_is_std <= mux(_GEN_97, io_enq_bits_uop_ctrl_is_std, uops_8_ctrl_is_std)
    uops_8_iw_state <= mux(_GEN_97, io_enq_bits_uop_iw_state, uops_8_iw_state)
    uops_8_iw_p1_poisoned <= mux(_GEN_97, io_enq_bits_uop_iw_p1_poisoned, uops_8_iw_p1_poisoned)
    uops_8_iw_p2_poisoned <= mux(_GEN_97, io_enq_bits_uop_iw_p2_poisoned, uops_8_iw_p2_poisoned)
    uops_8_is_br <= mux(_GEN_97, io_enq_bits_uop_is_br, uops_8_is_br)
    uops_8_is_jalr <= mux(_GEN_97, io_enq_bits_uop_is_jalr, uops_8_is_jalr)
    uops_8_is_jal <= mux(_GEN_97, io_enq_bits_uop_is_jal, uops_8_is_jal)
    uops_8_is_sfb <= mux(_GEN_97, io_enq_bits_uop_is_sfb, uops_8_is_sfb)
    uops_8_br_tag <= mux(_GEN_97, io_enq_bits_uop_br_tag, uops_8_br_tag)
    uops_8_ftq_idx <= mux(_GEN_97, io_enq_bits_uop_ftq_idx, uops_8_ftq_idx)
    uops_8_edge_inst <= mux(_GEN_97, io_enq_bits_uop_edge_inst, uops_8_edge_inst)
    uops_8_pc_lob <= mux(_GEN_97, io_enq_bits_uop_pc_lob, uops_8_pc_lob)
    uops_8_taken <= mux(_GEN_97, io_enq_bits_uop_taken, uops_8_taken)
    uops_8_imm_packed <= mux(_GEN_97, io_enq_bits_uop_imm_packed, uops_8_imm_packed)
    uops_8_csr_addr <= mux(_GEN_97, io_enq_bits_uop_csr_addr, uops_8_csr_addr)
    uops_8_rob_idx <= mux(_GEN_97, io_enq_bits_uop_rob_idx, uops_8_rob_idx)
    uops_8_ldq_idx <= mux(_GEN_97, io_enq_bits_uop_ldq_idx, uops_8_ldq_idx)
    uops_8_stq_idx <= mux(_GEN_97, io_enq_bits_uop_stq_idx, uops_8_stq_idx)
    uops_8_rxq_idx <= mux(_GEN_97, io_enq_bits_uop_rxq_idx, uops_8_rxq_idx)
    uops_8_pdst <= mux(_GEN_97, io_enq_bits_uop_pdst, uops_8_pdst)
    uops_8_prs1 <= mux(_GEN_97, io_enq_bits_uop_prs1, uops_8_prs1)
    uops_8_prs2 <= mux(_GEN_97, io_enq_bits_uop_prs2, uops_8_prs2)
    uops_8_prs3 <= mux(_GEN_97, io_enq_bits_uop_prs3, uops_8_prs3)
    uops_8_ppred <= mux(_GEN_97, io_enq_bits_uop_ppred, uops_8_ppred)
    uops_8_prs1_busy <= mux(_GEN_97, io_enq_bits_uop_prs1_busy, uops_8_prs1_busy)
    uops_8_prs2_busy <= mux(_GEN_97, io_enq_bits_uop_prs2_busy, uops_8_prs2_busy)
    uops_8_prs3_busy <= mux(_GEN_97, io_enq_bits_uop_prs3_busy, uops_8_prs3_busy)
    uops_8_ppred_busy <= mux(_GEN_97, io_enq_bits_uop_ppred_busy, uops_8_ppred_busy)
    uops_8_stale_pdst <= mux(_GEN_97, io_enq_bits_uop_stale_pdst, uops_8_stale_pdst)
    uops_8_exception <= mux(_GEN_97, io_enq_bits_uop_exception, uops_8_exception)
    uops_8_exc_cause <= mux(_GEN_97, io_enq_bits_uop_exc_cause, uops_8_exc_cause)
    uops_8_bypassable <= mux(_GEN_97, io_enq_bits_uop_bypassable, uops_8_bypassable)
    uops_8_mem_cmd <= mux(_GEN_97, io_enq_bits_uop_mem_cmd, uops_8_mem_cmd)
    uops_8_mem_size <= mux(_GEN_97, io_enq_bits_uop_mem_size, uops_8_mem_size)
    uops_8_mem_signed <= mux(_GEN_97, io_enq_bits_uop_mem_signed, uops_8_mem_signed)
    uops_8_is_fence <= mux(_GEN_97, io_enq_bits_uop_is_fence, uops_8_is_fence)
    uops_8_is_fencei <= mux(_GEN_97, io_enq_bits_uop_is_fencei, uops_8_is_fencei)
    uops_8_is_amo <= mux(_GEN_97, io_enq_bits_uop_is_amo, uops_8_is_amo)
    uops_8_uses_ldq <= mux(_GEN_97, io_enq_bits_uop_uses_ldq, uops_8_uses_ldq)
    uops_8_uses_stq <= mux(_GEN_97, io_enq_bits_uop_uses_stq, uops_8_uses_stq)
    uops_8_is_sys_pc2epc <= mux(_GEN_97, io_enq_bits_uop_is_sys_pc2epc, uops_8_is_sys_pc2epc)
    uops_8_is_unique <= mux(_GEN_97, io_enq_bits_uop_is_unique, uops_8_is_unique)
    uops_8_flush_on_commit <= mux(_GEN_97, io_enq_bits_uop_flush_on_commit, uops_8_flush_on_commit)
    uops_8_ldst_is_rs1 <= mux(_GEN_97, io_enq_bits_uop_ldst_is_rs1, uops_8_ldst_is_rs1)
    uops_8_ldst <= mux(_GEN_97, io_enq_bits_uop_ldst, uops_8_ldst)
    uops_8_lrs1 <= mux(_GEN_97, io_enq_bits_uop_lrs1, uops_8_lrs1)
    uops_8_lrs2 <= mux(_GEN_97, io_enq_bits_uop_lrs2, uops_8_lrs2)
    uops_8_lrs3 <= mux(_GEN_97, io_enq_bits_uop_lrs3, uops_8_lrs3)
    uops_8_ldst_val <= mux(_GEN_97, io_enq_bits_uop_ldst_val, uops_8_ldst_val)
    uops_8_dst_rtype <= mux(_GEN_97, io_enq_bits_uop_dst_rtype, uops_8_dst_rtype)
    uops_8_lrs1_rtype <= mux(_GEN_97, io_enq_bits_uop_lrs1_rtype, uops_8_lrs1_rtype)
    uops_8_lrs2_rtype <= mux(_GEN_97, io_enq_bits_uop_lrs2_rtype, uops_8_lrs2_rtype)
    uops_8_frs3_en <= mux(_GEN_97, io_enq_bits_uop_frs3_en, uops_8_frs3_en)
    uops_8_fp_val <= mux(_GEN_97, io_enq_bits_uop_fp_val, uops_8_fp_val)
    uops_8_fp_single <= mux(_GEN_97, io_enq_bits_uop_fp_single, uops_8_fp_single)
    uops_8_xcpt_pf_if <= mux(_GEN_97, io_enq_bits_uop_xcpt_pf_if, uops_8_xcpt_pf_if)
    uops_8_xcpt_ae_if <= mux(_GEN_97, io_enq_bits_uop_xcpt_ae_if, uops_8_xcpt_ae_if)
    uops_8_xcpt_ma_if <= mux(_GEN_97, io_enq_bits_uop_xcpt_ma_if, uops_8_xcpt_ma_if)
    uops_8_bp_debug_if <= mux(_GEN_97, io_enq_bits_uop_bp_debug_if, uops_8_bp_debug_if)
    uops_8_bp_xcpt_if <= mux(_GEN_97, io_enq_bits_uop_bp_xcpt_if, uops_8_bp_xcpt_if)
    uops_8_debug_fsrc <= mux(_GEN_97, io_enq_bits_uop_debug_fsrc, uops_8_debug_fsrc)
    uops_8_debug_tsrc <= mux(_GEN_97, io_enq_bits_uop_debug_tsrc, uops_8_debug_tsrc)
    uops_8_br_mask <= mux((do_enq & _GEN_96), _uops_br_mask_T_1, (((~valids_8).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_8_br_mask))
    uops_9_uopc <= mux(_GEN_99, io_enq_bits_uop_uopc, uops_9_uopc)
    uops_9_inst <= mux(_GEN_99, io_enq_bits_uop_inst, uops_9_inst)
    uops_9_debug_inst <= mux(_GEN_99, io_enq_bits_uop_debug_inst, uops_9_debug_inst)
    uops_9_is_rvc <= mux(_GEN_99, io_enq_bits_uop_is_rvc, uops_9_is_rvc)
    uops_9_debug_pc <= mux(_GEN_99, io_enq_bits_uop_debug_pc, uops_9_debug_pc)
    uops_9_iq_type <= mux(_GEN_99, io_enq_bits_uop_iq_type, uops_9_iq_type)
    uops_9_fu_code <= mux(_GEN_99, io_enq_bits_uop_fu_code, uops_9_fu_code)
    uops_9_ctrl_br_type <= mux(_GEN_99, io_enq_bits_uop_ctrl_br_type, uops_9_ctrl_br_type)
    uops_9_ctrl_op1_sel <= mux(_GEN_99, io_enq_bits_uop_ctrl_op1_sel, uops_9_ctrl_op1_sel)
    uops_9_ctrl_op2_sel <= mux(_GEN_99, io_enq_bits_uop_ctrl_op2_sel, uops_9_ctrl_op2_sel)
    uops_9_ctrl_imm_sel <= mux(_GEN_99, io_enq_bits_uop_ctrl_imm_sel, uops_9_ctrl_imm_sel)
    uops_9_ctrl_op_fcn <= mux(_GEN_99, io_enq_bits_uop_ctrl_op_fcn, uops_9_ctrl_op_fcn)
    uops_9_ctrl_fcn_dw <= mux(_GEN_99, io_enq_bits_uop_ctrl_fcn_dw, uops_9_ctrl_fcn_dw)
    uops_9_ctrl_csr_cmd <= mux(_GEN_99, io_enq_bits_uop_ctrl_csr_cmd, uops_9_ctrl_csr_cmd)
    uops_9_ctrl_is_load <= mux(_GEN_99, io_enq_bits_uop_ctrl_is_load, uops_9_ctrl_is_load)
    uops_9_ctrl_is_sta <= mux(_GEN_99, io_enq_bits_uop_ctrl_is_sta, uops_9_ctrl_is_sta)
    uops_9_ctrl_is_std <= mux(_GEN_99, io_enq_bits_uop_ctrl_is_std, uops_9_ctrl_is_std)
    uops_9_iw_state <= mux(_GEN_99, io_enq_bits_uop_iw_state, uops_9_iw_state)
    uops_9_iw_p1_poisoned <= mux(_GEN_99, io_enq_bits_uop_iw_p1_poisoned, uops_9_iw_p1_poisoned)
    uops_9_iw_p2_poisoned <= mux(_GEN_99, io_enq_bits_uop_iw_p2_poisoned, uops_9_iw_p2_poisoned)
    uops_9_is_br <= mux(_GEN_99, io_enq_bits_uop_is_br, uops_9_is_br)
    uops_9_is_jalr <= mux(_GEN_99, io_enq_bits_uop_is_jalr, uops_9_is_jalr)
    uops_9_is_jal <= mux(_GEN_99, io_enq_bits_uop_is_jal, uops_9_is_jal)
    uops_9_is_sfb <= mux(_GEN_99, io_enq_bits_uop_is_sfb, uops_9_is_sfb)
    uops_9_br_tag <= mux(_GEN_99, io_enq_bits_uop_br_tag, uops_9_br_tag)
    uops_9_ftq_idx <= mux(_GEN_99, io_enq_bits_uop_ftq_idx, uops_9_ftq_idx)
    uops_9_edge_inst <= mux(_GEN_99, io_enq_bits_uop_edge_inst, uops_9_edge_inst)
    uops_9_pc_lob <= mux(_GEN_99, io_enq_bits_uop_pc_lob, uops_9_pc_lob)
    uops_9_taken <= mux(_GEN_99, io_enq_bits_uop_taken, uops_9_taken)
    uops_9_imm_packed <= mux(_GEN_99, io_enq_bits_uop_imm_packed, uops_9_imm_packed)
    uops_9_csr_addr <= mux(_GEN_99, io_enq_bits_uop_csr_addr, uops_9_csr_addr)
    uops_9_rob_idx <= mux(_GEN_99, io_enq_bits_uop_rob_idx, uops_9_rob_idx)
    uops_9_ldq_idx <= mux(_GEN_99, io_enq_bits_uop_ldq_idx, uops_9_ldq_idx)
    uops_9_stq_idx <= mux(_GEN_99, io_enq_bits_uop_stq_idx, uops_9_stq_idx)
    uops_9_rxq_idx <= mux(_GEN_99, io_enq_bits_uop_rxq_idx, uops_9_rxq_idx)
    uops_9_pdst <= mux(_GEN_99, io_enq_bits_uop_pdst, uops_9_pdst)
    uops_9_prs1 <= mux(_GEN_99, io_enq_bits_uop_prs1, uops_9_prs1)
    uops_9_prs2 <= mux(_GEN_99, io_enq_bits_uop_prs2, uops_9_prs2)
    uops_9_prs3 <= mux(_GEN_99, io_enq_bits_uop_prs3, uops_9_prs3)
    uops_9_ppred <= mux(_GEN_99, io_enq_bits_uop_ppred, uops_9_ppred)
    uops_9_prs1_busy <= mux(_GEN_99, io_enq_bits_uop_prs1_busy, uops_9_prs1_busy)
    uops_9_prs2_busy <= mux(_GEN_99, io_enq_bits_uop_prs2_busy, uops_9_prs2_busy)
    uops_9_prs3_busy <= mux(_GEN_99, io_enq_bits_uop_prs3_busy, uops_9_prs3_busy)
    uops_9_ppred_busy <= mux(_GEN_99, io_enq_bits_uop_ppred_busy, uops_9_ppred_busy)
    uops_9_stale_pdst <= mux(_GEN_99, io_enq_bits_uop_stale_pdst, uops_9_stale_pdst)
    uops_9_exception <= mux(_GEN_99, io_enq_bits_uop_exception, uops_9_exception)
    uops_9_exc_cause <= mux(_GEN_99, io_enq_bits_uop_exc_cause, uops_9_exc_cause)
    uops_9_bypassable <= mux(_GEN_99, io_enq_bits_uop_bypassable, uops_9_bypassable)
    uops_9_mem_cmd <= mux(_GEN_99, io_enq_bits_uop_mem_cmd, uops_9_mem_cmd)
    uops_9_mem_size <= mux(_GEN_99, io_enq_bits_uop_mem_size, uops_9_mem_size)
    uops_9_mem_signed <= mux(_GEN_99, io_enq_bits_uop_mem_signed, uops_9_mem_signed)
    uops_9_is_fence <= mux(_GEN_99, io_enq_bits_uop_is_fence, uops_9_is_fence)
    uops_9_is_fencei <= mux(_GEN_99, io_enq_bits_uop_is_fencei, uops_9_is_fencei)
    uops_9_is_amo <= mux(_GEN_99, io_enq_bits_uop_is_amo, uops_9_is_amo)
    uops_9_uses_ldq <= mux(_GEN_99, io_enq_bits_uop_uses_ldq, uops_9_uses_ldq)
    uops_9_uses_stq <= mux(_GEN_99, io_enq_bits_uop_uses_stq, uops_9_uses_stq)
    uops_9_is_sys_pc2epc <= mux(_GEN_99, io_enq_bits_uop_is_sys_pc2epc, uops_9_is_sys_pc2epc)
    uops_9_is_unique <= mux(_GEN_99, io_enq_bits_uop_is_unique, uops_9_is_unique)
    uops_9_flush_on_commit <= mux(_GEN_99, io_enq_bits_uop_flush_on_commit, uops_9_flush_on_commit)
    uops_9_ldst_is_rs1 <= mux(_GEN_99, io_enq_bits_uop_ldst_is_rs1, uops_9_ldst_is_rs1)
    uops_9_ldst <= mux(_GEN_99, io_enq_bits_uop_ldst, uops_9_ldst)
    uops_9_lrs1 <= mux(_GEN_99, io_enq_bits_uop_lrs1, uops_9_lrs1)
    uops_9_lrs2 <= mux(_GEN_99, io_enq_bits_uop_lrs2, uops_9_lrs2)
    uops_9_lrs3 <= mux(_GEN_99, io_enq_bits_uop_lrs3, uops_9_lrs3)
    uops_9_ldst_val <= mux(_GEN_99, io_enq_bits_uop_ldst_val, uops_9_ldst_val)
    uops_9_dst_rtype <= mux(_GEN_99, io_enq_bits_uop_dst_rtype, uops_9_dst_rtype)
    uops_9_lrs1_rtype <= mux(_GEN_99, io_enq_bits_uop_lrs1_rtype, uops_9_lrs1_rtype)
    uops_9_lrs2_rtype <= mux(_GEN_99, io_enq_bits_uop_lrs2_rtype, uops_9_lrs2_rtype)
    uops_9_frs3_en <= mux(_GEN_99, io_enq_bits_uop_frs3_en, uops_9_frs3_en)
    uops_9_fp_val <= mux(_GEN_99, io_enq_bits_uop_fp_val, uops_9_fp_val)
    uops_9_fp_single <= mux(_GEN_99, io_enq_bits_uop_fp_single, uops_9_fp_single)
    uops_9_xcpt_pf_if <= mux(_GEN_99, io_enq_bits_uop_xcpt_pf_if, uops_9_xcpt_pf_if)
    uops_9_xcpt_ae_if <= mux(_GEN_99, io_enq_bits_uop_xcpt_ae_if, uops_9_xcpt_ae_if)
    uops_9_xcpt_ma_if <= mux(_GEN_99, io_enq_bits_uop_xcpt_ma_if, uops_9_xcpt_ma_if)
    uops_9_bp_debug_if <= mux(_GEN_99, io_enq_bits_uop_bp_debug_if, uops_9_bp_debug_if)
    uops_9_bp_xcpt_if <= mux(_GEN_99, io_enq_bits_uop_bp_xcpt_if, uops_9_bp_xcpt_if)
    uops_9_debug_fsrc <= mux(_GEN_99, io_enq_bits_uop_debug_fsrc, uops_9_debug_fsrc)
    uops_9_debug_tsrc <= mux(_GEN_99, io_enq_bits_uop_debug_tsrc, uops_9_debug_tsrc)
    uops_9_br_mask <= mux((do_enq & _GEN_98), _uops_br_mask_T_1, (((~valids_9).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_9_br_mask))
    uops_10_uopc <= mux(_GEN_101, io_enq_bits_uop_uopc, uops_10_uopc)
    uops_10_inst <= mux(_GEN_101, io_enq_bits_uop_inst, uops_10_inst)
    uops_10_debug_inst <= mux(_GEN_101, io_enq_bits_uop_debug_inst, uops_10_debug_inst)
    uops_10_is_rvc <= mux(_GEN_101, io_enq_bits_uop_is_rvc, uops_10_is_rvc)
    uops_10_debug_pc <= mux(_GEN_101, io_enq_bits_uop_debug_pc, uops_10_debug_pc)
    uops_10_iq_type <= mux(_GEN_101, io_enq_bits_uop_iq_type, uops_10_iq_type)
    uops_10_fu_code <= mux(_GEN_101, io_enq_bits_uop_fu_code, uops_10_fu_code)
    uops_10_ctrl_br_type <= mux(_GEN_101, io_enq_bits_uop_ctrl_br_type, uops_10_ctrl_br_type)
    uops_10_ctrl_op1_sel <= mux(_GEN_101, io_enq_bits_uop_ctrl_op1_sel, uops_10_ctrl_op1_sel)
    uops_10_ctrl_op2_sel <= mux(_GEN_101, io_enq_bits_uop_ctrl_op2_sel, uops_10_ctrl_op2_sel)
    uops_10_ctrl_imm_sel <= mux(_GEN_101, io_enq_bits_uop_ctrl_imm_sel, uops_10_ctrl_imm_sel)
    uops_10_ctrl_op_fcn <= mux(_GEN_101, io_enq_bits_uop_ctrl_op_fcn, uops_10_ctrl_op_fcn)
    uops_10_ctrl_fcn_dw <= mux(_GEN_101, io_enq_bits_uop_ctrl_fcn_dw, uops_10_ctrl_fcn_dw)
    uops_10_ctrl_csr_cmd <= mux(_GEN_101, io_enq_bits_uop_ctrl_csr_cmd, uops_10_ctrl_csr_cmd)
    uops_10_ctrl_is_load <= mux(_GEN_101, io_enq_bits_uop_ctrl_is_load, uops_10_ctrl_is_load)
    uops_10_ctrl_is_sta <= mux(_GEN_101, io_enq_bits_uop_ctrl_is_sta, uops_10_ctrl_is_sta)
    uops_10_ctrl_is_std <= mux(_GEN_101, io_enq_bits_uop_ctrl_is_std, uops_10_ctrl_is_std)
    uops_10_iw_state <= mux(_GEN_101, io_enq_bits_uop_iw_state, uops_10_iw_state)
    uops_10_iw_p1_poisoned <= mux(_GEN_101, io_enq_bits_uop_iw_p1_poisoned, uops_10_iw_p1_poisoned)
    uops_10_iw_p2_poisoned <= mux(_GEN_101, io_enq_bits_uop_iw_p2_poisoned, uops_10_iw_p2_poisoned)
    uops_10_is_br <= mux(_GEN_101, io_enq_bits_uop_is_br, uops_10_is_br)
    uops_10_is_jalr <= mux(_GEN_101, io_enq_bits_uop_is_jalr, uops_10_is_jalr)
    uops_10_is_jal <= mux(_GEN_101, io_enq_bits_uop_is_jal, uops_10_is_jal)
    uops_10_is_sfb <= mux(_GEN_101, io_enq_bits_uop_is_sfb, uops_10_is_sfb)
    uops_10_br_tag <= mux(_GEN_101, io_enq_bits_uop_br_tag, uops_10_br_tag)
    uops_10_ftq_idx <= mux(_GEN_101, io_enq_bits_uop_ftq_idx, uops_10_ftq_idx)
    uops_10_edge_inst <= mux(_GEN_101, io_enq_bits_uop_edge_inst, uops_10_edge_inst)
    uops_10_pc_lob <= mux(_GEN_101, io_enq_bits_uop_pc_lob, uops_10_pc_lob)
    uops_10_taken <= mux(_GEN_101, io_enq_bits_uop_taken, uops_10_taken)
    uops_10_imm_packed <= mux(_GEN_101, io_enq_bits_uop_imm_packed, uops_10_imm_packed)
    uops_10_csr_addr <= mux(_GEN_101, io_enq_bits_uop_csr_addr, uops_10_csr_addr)
    uops_10_rob_idx <= mux(_GEN_101, io_enq_bits_uop_rob_idx, uops_10_rob_idx)
    uops_10_ldq_idx <= mux(_GEN_101, io_enq_bits_uop_ldq_idx, uops_10_ldq_idx)
    uops_10_stq_idx <= mux(_GEN_101, io_enq_bits_uop_stq_idx, uops_10_stq_idx)
    uops_10_rxq_idx <= mux(_GEN_101, io_enq_bits_uop_rxq_idx, uops_10_rxq_idx)
    uops_10_pdst <= mux(_GEN_101, io_enq_bits_uop_pdst, uops_10_pdst)
    uops_10_prs1 <= mux(_GEN_101, io_enq_bits_uop_prs1, uops_10_prs1)
    uops_10_prs2 <= mux(_GEN_101, io_enq_bits_uop_prs2, uops_10_prs2)
    uops_10_prs3 <= mux(_GEN_101, io_enq_bits_uop_prs3, uops_10_prs3)
    uops_10_ppred <= mux(_GEN_101, io_enq_bits_uop_ppred, uops_10_ppred)
    uops_10_prs1_busy <= mux(_GEN_101, io_enq_bits_uop_prs1_busy, uops_10_prs1_busy)
    uops_10_prs2_busy <= mux(_GEN_101, io_enq_bits_uop_prs2_busy, uops_10_prs2_busy)
    uops_10_prs3_busy <= mux(_GEN_101, io_enq_bits_uop_prs3_busy, uops_10_prs3_busy)
    uops_10_ppred_busy <= mux(_GEN_101, io_enq_bits_uop_ppred_busy, uops_10_ppred_busy)
    uops_10_stale_pdst <= mux(_GEN_101, io_enq_bits_uop_stale_pdst, uops_10_stale_pdst)
    uops_10_exception <= mux(_GEN_101, io_enq_bits_uop_exception, uops_10_exception)
    uops_10_exc_cause <= mux(_GEN_101, io_enq_bits_uop_exc_cause, uops_10_exc_cause)
    uops_10_bypassable <= mux(_GEN_101, io_enq_bits_uop_bypassable, uops_10_bypassable)
    uops_10_mem_cmd <= mux(_GEN_101, io_enq_bits_uop_mem_cmd, uops_10_mem_cmd)
    uops_10_mem_size <= mux(_GEN_101, io_enq_bits_uop_mem_size, uops_10_mem_size)
    uops_10_mem_signed <= mux(_GEN_101, io_enq_bits_uop_mem_signed, uops_10_mem_signed)
    uops_10_is_fence <= mux(_GEN_101, io_enq_bits_uop_is_fence, uops_10_is_fence)
    uops_10_is_fencei <= mux(_GEN_101, io_enq_bits_uop_is_fencei, uops_10_is_fencei)
    uops_10_is_amo <= mux(_GEN_101, io_enq_bits_uop_is_amo, uops_10_is_amo)
    uops_10_uses_ldq <= mux(_GEN_101, io_enq_bits_uop_uses_ldq, uops_10_uses_ldq)
    uops_10_uses_stq <= mux(_GEN_101, io_enq_bits_uop_uses_stq, uops_10_uses_stq)
    uops_10_is_sys_pc2epc <= mux(_GEN_101, io_enq_bits_uop_is_sys_pc2epc, uops_10_is_sys_pc2epc)
    uops_10_is_unique <= mux(_GEN_101, io_enq_bits_uop_is_unique, uops_10_is_unique)
    uops_10_flush_on_commit <= mux(_GEN_101, io_enq_bits_uop_flush_on_commit, uops_10_flush_on_commit)
    uops_10_ldst_is_rs1 <= mux(_GEN_101, io_enq_bits_uop_ldst_is_rs1, uops_10_ldst_is_rs1)
    uops_10_ldst <= mux(_GEN_101, io_enq_bits_uop_ldst, uops_10_ldst)
    uops_10_lrs1 <= mux(_GEN_101, io_enq_bits_uop_lrs1, uops_10_lrs1)
    uops_10_lrs2 <= mux(_GEN_101, io_enq_bits_uop_lrs2, uops_10_lrs2)
    uops_10_lrs3 <= mux(_GEN_101, io_enq_bits_uop_lrs3, uops_10_lrs3)
    uops_10_ldst_val <= mux(_GEN_101, io_enq_bits_uop_ldst_val, uops_10_ldst_val)
    uops_10_dst_rtype <= mux(_GEN_101, io_enq_bits_uop_dst_rtype, uops_10_dst_rtype)
    uops_10_lrs1_rtype <= mux(_GEN_101, io_enq_bits_uop_lrs1_rtype, uops_10_lrs1_rtype)
    uops_10_lrs2_rtype <= mux(_GEN_101, io_enq_bits_uop_lrs2_rtype, uops_10_lrs2_rtype)
    uops_10_frs3_en <= mux(_GEN_101, io_enq_bits_uop_frs3_en, uops_10_frs3_en)
    uops_10_fp_val <= mux(_GEN_101, io_enq_bits_uop_fp_val, uops_10_fp_val)
    uops_10_fp_single <= mux(_GEN_101, io_enq_bits_uop_fp_single, uops_10_fp_single)
    uops_10_xcpt_pf_if <= mux(_GEN_101, io_enq_bits_uop_xcpt_pf_if, uops_10_xcpt_pf_if)
    uops_10_xcpt_ae_if <= mux(_GEN_101, io_enq_bits_uop_xcpt_ae_if, uops_10_xcpt_ae_if)
    uops_10_xcpt_ma_if <= mux(_GEN_101, io_enq_bits_uop_xcpt_ma_if, uops_10_xcpt_ma_if)
    uops_10_bp_debug_if <= mux(_GEN_101, io_enq_bits_uop_bp_debug_if, uops_10_bp_debug_if)
    uops_10_bp_xcpt_if <= mux(_GEN_101, io_enq_bits_uop_bp_xcpt_if, uops_10_bp_xcpt_if)
    uops_10_debug_fsrc <= mux(_GEN_101, io_enq_bits_uop_debug_fsrc, uops_10_debug_fsrc)
    uops_10_debug_tsrc <= mux(_GEN_101, io_enq_bits_uop_debug_tsrc, uops_10_debug_tsrc)
    uops_10_br_mask <= mux((do_enq & _GEN_100), _uops_br_mask_T_1, (((~valids_10).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_10_br_mask))
    uops_11_uopc <= mux(_GEN_103, io_enq_bits_uop_uopc, uops_11_uopc)
    uops_11_inst <= mux(_GEN_103, io_enq_bits_uop_inst, uops_11_inst)
    uops_11_debug_inst <= mux(_GEN_103, io_enq_bits_uop_debug_inst, uops_11_debug_inst)
    uops_11_is_rvc <= mux(_GEN_103, io_enq_bits_uop_is_rvc, uops_11_is_rvc)
    uops_11_debug_pc <= mux(_GEN_103, io_enq_bits_uop_debug_pc, uops_11_debug_pc)
    uops_11_iq_type <= mux(_GEN_103, io_enq_bits_uop_iq_type, uops_11_iq_type)
    uops_11_fu_code <= mux(_GEN_103, io_enq_bits_uop_fu_code, uops_11_fu_code)
    uops_11_ctrl_br_type <= mux(_GEN_103, io_enq_bits_uop_ctrl_br_type, uops_11_ctrl_br_type)
    uops_11_ctrl_op1_sel <= mux(_GEN_103, io_enq_bits_uop_ctrl_op1_sel, uops_11_ctrl_op1_sel)
    uops_11_ctrl_op2_sel <= mux(_GEN_103, io_enq_bits_uop_ctrl_op2_sel, uops_11_ctrl_op2_sel)
    uops_11_ctrl_imm_sel <= mux(_GEN_103, io_enq_bits_uop_ctrl_imm_sel, uops_11_ctrl_imm_sel)
    uops_11_ctrl_op_fcn <= mux(_GEN_103, io_enq_bits_uop_ctrl_op_fcn, uops_11_ctrl_op_fcn)
    uops_11_ctrl_fcn_dw <= mux(_GEN_103, io_enq_bits_uop_ctrl_fcn_dw, uops_11_ctrl_fcn_dw)
    uops_11_ctrl_csr_cmd <= mux(_GEN_103, io_enq_bits_uop_ctrl_csr_cmd, uops_11_ctrl_csr_cmd)
    uops_11_ctrl_is_load <= mux(_GEN_103, io_enq_bits_uop_ctrl_is_load, uops_11_ctrl_is_load)
    uops_11_ctrl_is_sta <= mux(_GEN_103, io_enq_bits_uop_ctrl_is_sta, uops_11_ctrl_is_sta)
    uops_11_ctrl_is_std <= mux(_GEN_103, io_enq_bits_uop_ctrl_is_std, uops_11_ctrl_is_std)
    uops_11_iw_state <= mux(_GEN_103, io_enq_bits_uop_iw_state, uops_11_iw_state)
    uops_11_iw_p1_poisoned <= mux(_GEN_103, io_enq_bits_uop_iw_p1_poisoned, uops_11_iw_p1_poisoned)
    uops_11_iw_p2_poisoned <= mux(_GEN_103, io_enq_bits_uop_iw_p2_poisoned, uops_11_iw_p2_poisoned)
    uops_11_is_br <= mux(_GEN_103, io_enq_bits_uop_is_br, uops_11_is_br)
    uops_11_is_jalr <= mux(_GEN_103, io_enq_bits_uop_is_jalr, uops_11_is_jalr)
    uops_11_is_jal <= mux(_GEN_103, io_enq_bits_uop_is_jal, uops_11_is_jal)
    uops_11_is_sfb <= mux(_GEN_103, io_enq_bits_uop_is_sfb, uops_11_is_sfb)
    uops_11_br_tag <= mux(_GEN_103, io_enq_bits_uop_br_tag, uops_11_br_tag)
    uops_11_ftq_idx <= mux(_GEN_103, io_enq_bits_uop_ftq_idx, uops_11_ftq_idx)
    uops_11_edge_inst <= mux(_GEN_103, io_enq_bits_uop_edge_inst, uops_11_edge_inst)
    uops_11_pc_lob <= mux(_GEN_103, io_enq_bits_uop_pc_lob, uops_11_pc_lob)
    uops_11_taken <= mux(_GEN_103, io_enq_bits_uop_taken, uops_11_taken)
    uops_11_imm_packed <= mux(_GEN_103, io_enq_bits_uop_imm_packed, uops_11_imm_packed)
    uops_11_csr_addr <= mux(_GEN_103, io_enq_bits_uop_csr_addr, uops_11_csr_addr)
    uops_11_rob_idx <= mux(_GEN_103, io_enq_bits_uop_rob_idx, uops_11_rob_idx)
    uops_11_ldq_idx <= mux(_GEN_103, io_enq_bits_uop_ldq_idx, uops_11_ldq_idx)
    uops_11_stq_idx <= mux(_GEN_103, io_enq_bits_uop_stq_idx, uops_11_stq_idx)
    uops_11_rxq_idx <= mux(_GEN_103, io_enq_bits_uop_rxq_idx, uops_11_rxq_idx)
    uops_11_pdst <= mux(_GEN_103, io_enq_bits_uop_pdst, uops_11_pdst)
    uops_11_prs1 <= mux(_GEN_103, io_enq_bits_uop_prs1, uops_11_prs1)
    uops_11_prs2 <= mux(_GEN_103, io_enq_bits_uop_prs2, uops_11_prs2)
    uops_11_prs3 <= mux(_GEN_103, io_enq_bits_uop_prs3, uops_11_prs3)
    uops_11_ppred <= mux(_GEN_103, io_enq_bits_uop_ppred, uops_11_ppred)
    uops_11_prs1_busy <= mux(_GEN_103, io_enq_bits_uop_prs1_busy, uops_11_prs1_busy)
    uops_11_prs2_busy <= mux(_GEN_103, io_enq_bits_uop_prs2_busy, uops_11_prs2_busy)
    uops_11_prs3_busy <= mux(_GEN_103, io_enq_bits_uop_prs3_busy, uops_11_prs3_busy)
    uops_11_ppred_busy <= mux(_GEN_103, io_enq_bits_uop_ppred_busy, uops_11_ppred_busy)
    uops_11_stale_pdst <= mux(_GEN_103, io_enq_bits_uop_stale_pdst, uops_11_stale_pdst)
    uops_11_exception <= mux(_GEN_103, io_enq_bits_uop_exception, uops_11_exception)
    uops_11_exc_cause <= mux(_GEN_103, io_enq_bits_uop_exc_cause, uops_11_exc_cause)
    uops_11_bypassable <= mux(_GEN_103, io_enq_bits_uop_bypassable, uops_11_bypassable)
    uops_11_mem_cmd <= mux(_GEN_103, io_enq_bits_uop_mem_cmd, uops_11_mem_cmd)
    uops_11_mem_size <= mux(_GEN_103, io_enq_bits_uop_mem_size, uops_11_mem_size)
    uops_11_mem_signed <= mux(_GEN_103, io_enq_bits_uop_mem_signed, uops_11_mem_signed)
    uops_11_is_fence <= mux(_GEN_103, io_enq_bits_uop_is_fence, uops_11_is_fence)
    uops_11_is_fencei <= mux(_GEN_103, io_enq_bits_uop_is_fencei, uops_11_is_fencei)
    uops_11_is_amo <= mux(_GEN_103, io_enq_bits_uop_is_amo, uops_11_is_amo)
    uops_11_uses_ldq <= mux(_GEN_103, io_enq_bits_uop_uses_ldq, uops_11_uses_ldq)
    uops_11_uses_stq <= mux(_GEN_103, io_enq_bits_uop_uses_stq, uops_11_uses_stq)
    uops_11_is_sys_pc2epc <= mux(_GEN_103, io_enq_bits_uop_is_sys_pc2epc, uops_11_is_sys_pc2epc)
    uops_11_is_unique <= mux(_GEN_103, io_enq_bits_uop_is_unique, uops_11_is_unique)
    uops_11_flush_on_commit <= mux(_GEN_103, io_enq_bits_uop_flush_on_commit, uops_11_flush_on_commit)
    uops_11_ldst_is_rs1 <= mux(_GEN_103, io_enq_bits_uop_ldst_is_rs1, uops_11_ldst_is_rs1)
    uops_11_ldst <= mux(_GEN_103, io_enq_bits_uop_ldst, uops_11_ldst)
    uops_11_lrs1 <= mux(_GEN_103, io_enq_bits_uop_lrs1, uops_11_lrs1)
    uops_11_lrs2 <= mux(_GEN_103, io_enq_bits_uop_lrs2, uops_11_lrs2)
    uops_11_lrs3 <= mux(_GEN_103, io_enq_bits_uop_lrs3, uops_11_lrs3)
    uops_11_ldst_val <= mux(_GEN_103, io_enq_bits_uop_ldst_val, uops_11_ldst_val)
    uops_11_dst_rtype <= mux(_GEN_103, io_enq_bits_uop_dst_rtype, uops_11_dst_rtype)
    uops_11_lrs1_rtype <= mux(_GEN_103, io_enq_bits_uop_lrs1_rtype, uops_11_lrs1_rtype)
    uops_11_lrs2_rtype <= mux(_GEN_103, io_enq_bits_uop_lrs2_rtype, uops_11_lrs2_rtype)
    uops_11_frs3_en <= mux(_GEN_103, io_enq_bits_uop_frs3_en, uops_11_frs3_en)
    uops_11_fp_val <= mux(_GEN_103, io_enq_bits_uop_fp_val, uops_11_fp_val)
    uops_11_fp_single <= mux(_GEN_103, io_enq_bits_uop_fp_single, uops_11_fp_single)
    uops_11_xcpt_pf_if <= mux(_GEN_103, io_enq_bits_uop_xcpt_pf_if, uops_11_xcpt_pf_if)
    uops_11_xcpt_ae_if <= mux(_GEN_103, io_enq_bits_uop_xcpt_ae_if, uops_11_xcpt_ae_if)
    uops_11_xcpt_ma_if <= mux(_GEN_103, io_enq_bits_uop_xcpt_ma_if, uops_11_xcpt_ma_if)
    uops_11_bp_debug_if <= mux(_GEN_103, io_enq_bits_uop_bp_debug_if, uops_11_bp_debug_if)
    uops_11_bp_xcpt_if <= mux(_GEN_103, io_enq_bits_uop_bp_xcpt_if, uops_11_bp_xcpt_if)
    uops_11_debug_fsrc <= mux(_GEN_103, io_enq_bits_uop_debug_fsrc, uops_11_debug_fsrc)
    uops_11_debug_tsrc <= mux(_GEN_103, io_enq_bits_uop_debug_tsrc, uops_11_debug_tsrc)
    uops_11_br_mask <= mux((do_enq & _GEN_102), _uops_br_mask_T_1, (((~valids_11).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_11_br_mask))
    uops_12_uopc <= mux(_GEN_105, io_enq_bits_uop_uopc, uops_12_uopc)
    uops_12_inst <= mux(_GEN_105, io_enq_bits_uop_inst, uops_12_inst)
    uops_12_debug_inst <= mux(_GEN_105, io_enq_bits_uop_debug_inst, uops_12_debug_inst)
    uops_12_is_rvc <= mux(_GEN_105, io_enq_bits_uop_is_rvc, uops_12_is_rvc)
    uops_12_debug_pc <= mux(_GEN_105, io_enq_bits_uop_debug_pc, uops_12_debug_pc)
    uops_12_iq_type <= mux(_GEN_105, io_enq_bits_uop_iq_type, uops_12_iq_type)
    uops_12_fu_code <= mux(_GEN_105, io_enq_bits_uop_fu_code, uops_12_fu_code)
    uops_12_ctrl_br_type <= mux(_GEN_105, io_enq_bits_uop_ctrl_br_type, uops_12_ctrl_br_type)
    uops_12_ctrl_op1_sel <= mux(_GEN_105, io_enq_bits_uop_ctrl_op1_sel, uops_12_ctrl_op1_sel)
    uops_12_ctrl_op2_sel <= mux(_GEN_105, io_enq_bits_uop_ctrl_op2_sel, uops_12_ctrl_op2_sel)
    uops_12_ctrl_imm_sel <= mux(_GEN_105, io_enq_bits_uop_ctrl_imm_sel, uops_12_ctrl_imm_sel)
    uops_12_ctrl_op_fcn <= mux(_GEN_105, io_enq_bits_uop_ctrl_op_fcn, uops_12_ctrl_op_fcn)
    uops_12_ctrl_fcn_dw <= mux(_GEN_105, io_enq_bits_uop_ctrl_fcn_dw, uops_12_ctrl_fcn_dw)
    uops_12_ctrl_csr_cmd <= mux(_GEN_105, io_enq_bits_uop_ctrl_csr_cmd, uops_12_ctrl_csr_cmd)
    uops_12_ctrl_is_load <= mux(_GEN_105, io_enq_bits_uop_ctrl_is_load, uops_12_ctrl_is_load)
    uops_12_ctrl_is_sta <= mux(_GEN_105, io_enq_bits_uop_ctrl_is_sta, uops_12_ctrl_is_sta)
    uops_12_ctrl_is_std <= mux(_GEN_105, io_enq_bits_uop_ctrl_is_std, uops_12_ctrl_is_std)
    uops_12_iw_state <= mux(_GEN_105, io_enq_bits_uop_iw_state, uops_12_iw_state)
    uops_12_iw_p1_poisoned <= mux(_GEN_105, io_enq_bits_uop_iw_p1_poisoned, uops_12_iw_p1_poisoned)
    uops_12_iw_p2_poisoned <= mux(_GEN_105, io_enq_bits_uop_iw_p2_poisoned, uops_12_iw_p2_poisoned)
    uops_12_is_br <= mux(_GEN_105, io_enq_bits_uop_is_br, uops_12_is_br)
    uops_12_is_jalr <= mux(_GEN_105, io_enq_bits_uop_is_jalr, uops_12_is_jalr)
    uops_12_is_jal <= mux(_GEN_105, io_enq_bits_uop_is_jal, uops_12_is_jal)
    uops_12_is_sfb <= mux(_GEN_105, io_enq_bits_uop_is_sfb, uops_12_is_sfb)
    uops_12_br_tag <= mux(_GEN_105, io_enq_bits_uop_br_tag, uops_12_br_tag)
    uops_12_ftq_idx <= mux(_GEN_105, io_enq_bits_uop_ftq_idx, uops_12_ftq_idx)
    uops_12_edge_inst <= mux(_GEN_105, io_enq_bits_uop_edge_inst, uops_12_edge_inst)
    uops_12_pc_lob <= mux(_GEN_105, io_enq_bits_uop_pc_lob, uops_12_pc_lob)
    uops_12_taken <= mux(_GEN_105, io_enq_bits_uop_taken, uops_12_taken)
    uops_12_imm_packed <= mux(_GEN_105, io_enq_bits_uop_imm_packed, uops_12_imm_packed)
    uops_12_csr_addr <= mux(_GEN_105, io_enq_bits_uop_csr_addr, uops_12_csr_addr)
    uops_12_rob_idx <= mux(_GEN_105, io_enq_bits_uop_rob_idx, uops_12_rob_idx)
    uops_12_ldq_idx <= mux(_GEN_105, io_enq_bits_uop_ldq_idx, uops_12_ldq_idx)
    uops_12_stq_idx <= mux(_GEN_105, io_enq_bits_uop_stq_idx, uops_12_stq_idx)
    uops_12_rxq_idx <= mux(_GEN_105, io_enq_bits_uop_rxq_idx, uops_12_rxq_idx)
    uops_12_pdst <= mux(_GEN_105, io_enq_bits_uop_pdst, uops_12_pdst)
    uops_12_prs1 <= mux(_GEN_105, io_enq_bits_uop_prs1, uops_12_prs1)
    uops_12_prs2 <= mux(_GEN_105, io_enq_bits_uop_prs2, uops_12_prs2)
    uops_12_prs3 <= mux(_GEN_105, io_enq_bits_uop_prs3, uops_12_prs3)
    uops_12_ppred <= mux(_GEN_105, io_enq_bits_uop_ppred, uops_12_ppred)
    uops_12_prs1_busy <= mux(_GEN_105, io_enq_bits_uop_prs1_busy, uops_12_prs1_busy)
    uops_12_prs2_busy <= mux(_GEN_105, io_enq_bits_uop_prs2_busy, uops_12_prs2_busy)
    uops_12_prs3_busy <= mux(_GEN_105, io_enq_bits_uop_prs3_busy, uops_12_prs3_busy)
    uops_12_ppred_busy <= mux(_GEN_105, io_enq_bits_uop_ppred_busy, uops_12_ppred_busy)
    uops_12_stale_pdst <= mux(_GEN_105, io_enq_bits_uop_stale_pdst, uops_12_stale_pdst)
    uops_12_exception <= mux(_GEN_105, io_enq_bits_uop_exception, uops_12_exception)
    uops_12_exc_cause <= mux(_GEN_105, io_enq_bits_uop_exc_cause, uops_12_exc_cause)
    uops_12_bypassable <= mux(_GEN_105, io_enq_bits_uop_bypassable, uops_12_bypassable)
    uops_12_mem_cmd <= mux(_GEN_105, io_enq_bits_uop_mem_cmd, uops_12_mem_cmd)
    uops_12_mem_size <= mux(_GEN_105, io_enq_bits_uop_mem_size, uops_12_mem_size)
    uops_12_mem_signed <= mux(_GEN_105, io_enq_bits_uop_mem_signed, uops_12_mem_signed)
    uops_12_is_fence <= mux(_GEN_105, io_enq_bits_uop_is_fence, uops_12_is_fence)
    uops_12_is_fencei <= mux(_GEN_105, io_enq_bits_uop_is_fencei, uops_12_is_fencei)
    uops_12_is_amo <= mux(_GEN_105, io_enq_bits_uop_is_amo, uops_12_is_amo)
    uops_12_uses_ldq <= mux(_GEN_105, io_enq_bits_uop_uses_ldq, uops_12_uses_ldq)
    uops_12_uses_stq <= mux(_GEN_105, io_enq_bits_uop_uses_stq, uops_12_uses_stq)
    uops_12_is_sys_pc2epc <= mux(_GEN_105, io_enq_bits_uop_is_sys_pc2epc, uops_12_is_sys_pc2epc)
    uops_12_is_unique <= mux(_GEN_105, io_enq_bits_uop_is_unique, uops_12_is_unique)
    uops_12_flush_on_commit <= mux(_GEN_105, io_enq_bits_uop_flush_on_commit, uops_12_flush_on_commit)
    uops_12_ldst_is_rs1 <= mux(_GEN_105, io_enq_bits_uop_ldst_is_rs1, uops_12_ldst_is_rs1)
    uops_12_ldst <= mux(_GEN_105, io_enq_bits_uop_ldst, uops_12_ldst)
    uops_12_lrs1 <= mux(_GEN_105, io_enq_bits_uop_lrs1, uops_12_lrs1)
    uops_12_lrs2 <= mux(_GEN_105, io_enq_bits_uop_lrs2, uops_12_lrs2)
    uops_12_lrs3 <= mux(_GEN_105, io_enq_bits_uop_lrs3, uops_12_lrs3)
    uops_12_ldst_val <= mux(_GEN_105, io_enq_bits_uop_ldst_val, uops_12_ldst_val)
    uops_12_dst_rtype <= mux(_GEN_105, io_enq_bits_uop_dst_rtype, uops_12_dst_rtype)
    uops_12_lrs1_rtype <= mux(_GEN_105, io_enq_bits_uop_lrs1_rtype, uops_12_lrs1_rtype)
    uops_12_lrs2_rtype <= mux(_GEN_105, io_enq_bits_uop_lrs2_rtype, uops_12_lrs2_rtype)
    uops_12_frs3_en <= mux(_GEN_105, io_enq_bits_uop_frs3_en, uops_12_frs3_en)
    uops_12_fp_val <= mux(_GEN_105, io_enq_bits_uop_fp_val, uops_12_fp_val)
    uops_12_fp_single <= mux(_GEN_105, io_enq_bits_uop_fp_single, uops_12_fp_single)
    uops_12_xcpt_pf_if <= mux(_GEN_105, io_enq_bits_uop_xcpt_pf_if, uops_12_xcpt_pf_if)
    uops_12_xcpt_ae_if <= mux(_GEN_105, io_enq_bits_uop_xcpt_ae_if, uops_12_xcpt_ae_if)
    uops_12_xcpt_ma_if <= mux(_GEN_105, io_enq_bits_uop_xcpt_ma_if, uops_12_xcpt_ma_if)
    uops_12_bp_debug_if <= mux(_GEN_105, io_enq_bits_uop_bp_debug_if, uops_12_bp_debug_if)
    uops_12_bp_xcpt_if <= mux(_GEN_105, io_enq_bits_uop_bp_xcpt_if, uops_12_bp_xcpt_if)
    uops_12_debug_fsrc <= mux(_GEN_105, io_enq_bits_uop_debug_fsrc, uops_12_debug_fsrc)
    uops_12_debug_tsrc <= mux(_GEN_105, io_enq_bits_uop_debug_tsrc, uops_12_debug_tsrc)
    uops_12_br_mask <= mux((do_enq & _GEN_104), _uops_br_mask_T_1, (((~valids_12).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_12_br_mask))
    uops_13_uopc <= mux(_GEN_107, io_enq_bits_uop_uopc, uops_13_uopc)
    uops_13_inst <= mux(_GEN_107, io_enq_bits_uop_inst, uops_13_inst)
    uops_13_debug_inst <= mux(_GEN_107, io_enq_bits_uop_debug_inst, uops_13_debug_inst)
    uops_13_is_rvc <= mux(_GEN_107, io_enq_bits_uop_is_rvc, uops_13_is_rvc)
    uops_13_debug_pc <= mux(_GEN_107, io_enq_bits_uop_debug_pc, uops_13_debug_pc)
    uops_13_iq_type <= mux(_GEN_107, io_enq_bits_uop_iq_type, uops_13_iq_type)
    uops_13_fu_code <= mux(_GEN_107, io_enq_bits_uop_fu_code, uops_13_fu_code)
    uops_13_ctrl_br_type <= mux(_GEN_107, io_enq_bits_uop_ctrl_br_type, uops_13_ctrl_br_type)
    uops_13_ctrl_op1_sel <= mux(_GEN_107, io_enq_bits_uop_ctrl_op1_sel, uops_13_ctrl_op1_sel)
    uops_13_ctrl_op2_sel <= mux(_GEN_107, io_enq_bits_uop_ctrl_op2_sel, uops_13_ctrl_op2_sel)
    uops_13_ctrl_imm_sel <= mux(_GEN_107, io_enq_bits_uop_ctrl_imm_sel, uops_13_ctrl_imm_sel)
    uops_13_ctrl_op_fcn <= mux(_GEN_107, io_enq_bits_uop_ctrl_op_fcn, uops_13_ctrl_op_fcn)
    uops_13_ctrl_fcn_dw <= mux(_GEN_107, io_enq_bits_uop_ctrl_fcn_dw, uops_13_ctrl_fcn_dw)
    uops_13_ctrl_csr_cmd <= mux(_GEN_107, io_enq_bits_uop_ctrl_csr_cmd, uops_13_ctrl_csr_cmd)
    uops_13_ctrl_is_load <= mux(_GEN_107, io_enq_bits_uop_ctrl_is_load, uops_13_ctrl_is_load)
    uops_13_ctrl_is_sta <= mux(_GEN_107, io_enq_bits_uop_ctrl_is_sta, uops_13_ctrl_is_sta)
    uops_13_ctrl_is_std <= mux(_GEN_107, io_enq_bits_uop_ctrl_is_std, uops_13_ctrl_is_std)
    uops_13_iw_state <= mux(_GEN_107, io_enq_bits_uop_iw_state, uops_13_iw_state)
    uops_13_iw_p1_poisoned <= mux(_GEN_107, io_enq_bits_uop_iw_p1_poisoned, uops_13_iw_p1_poisoned)
    uops_13_iw_p2_poisoned <= mux(_GEN_107, io_enq_bits_uop_iw_p2_poisoned, uops_13_iw_p2_poisoned)
    uops_13_is_br <= mux(_GEN_107, io_enq_bits_uop_is_br, uops_13_is_br)
    uops_13_is_jalr <= mux(_GEN_107, io_enq_bits_uop_is_jalr, uops_13_is_jalr)
    uops_13_is_jal <= mux(_GEN_107, io_enq_bits_uop_is_jal, uops_13_is_jal)
    uops_13_is_sfb <= mux(_GEN_107, io_enq_bits_uop_is_sfb, uops_13_is_sfb)
    uops_13_br_tag <= mux(_GEN_107, io_enq_bits_uop_br_tag, uops_13_br_tag)
    uops_13_ftq_idx <= mux(_GEN_107, io_enq_bits_uop_ftq_idx, uops_13_ftq_idx)
    uops_13_edge_inst <= mux(_GEN_107, io_enq_bits_uop_edge_inst, uops_13_edge_inst)
    uops_13_pc_lob <= mux(_GEN_107, io_enq_bits_uop_pc_lob, uops_13_pc_lob)
    uops_13_taken <= mux(_GEN_107, io_enq_bits_uop_taken, uops_13_taken)
    uops_13_imm_packed <= mux(_GEN_107, io_enq_bits_uop_imm_packed, uops_13_imm_packed)
    uops_13_csr_addr <= mux(_GEN_107, io_enq_bits_uop_csr_addr, uops_13_csr_addr)
    uops_13_rob_idx <= mux(_GEN_107, io_enq_bits_uop_rob_idx, uops_13_rob_idx)
    uops_13_ldq_idx <= mux(_GEN_107, io_enq_bits_uop_ldq_idx, uops_13_ldq_idx)
    uops_13_stq_idx <= mux(_GEN_107, io_enq_bits_uop_stq_idx, uops_13_stq_idx)
    uops_13_rxq_idx <= mux(_GEN_107, io_enq_bits_uop_rxq_idx, uops_13_rxq_idx)
    uops_13_pdst <= mux(_GEN_107, io_enq_bits_uop_pdst, uops_13_pdst)
    uops_13_prs1 <= mux(_GEN_107, io_enq_bits_uop_prs1, uops_13_prs1)
    uops_13_prs2 <= mux(_GEN_107, io_enq_bits_uop_prs2, uops_13_prs2)
    uops_13_prs3 <= mux(_GEN_107, io_enq_bits_uop_prs3, uops_13_prs3)
    uops_13_ppred <= mux(_GEN_107, io_enq_bits_uop_ppred, uops_13_ppred)
    uops_13_prs1_busy <= mux(_GEN_107, io_enq_bits_uop_prs1_busy, uops_13_prs1_busy)
    uops_13_prs2_busy <= mux(_GEN_107, io_enq_bits_uop_prs2_busy, uops_13_prs2_busy)
    uops_13_prs3_busy <= mux(_GEN_107, io_enq_bits_uop_prs3_busy, uops_13_prs3_busy)
    uops_13_ppred_busy <= mux(_GEN_107, io_enq_bits_uop_ppred_busy, uops_13_ppred_busy)
    uops_13_stale_pdst <= mux(_GEN_107, io_enq_bits_uop_stale_pdst, uops_13_stale_pdst)
    uops_13_exception <= mux(_GEN_107, io_enq_bits_uop_exception, uops_13_exception)
    uops_13_exc_cause <= mux(_GEN_107, io_enq_bits_uop_exc_cause, uops_13_exc_cause)
    uops_13_bypassable <= mux(_GEN_107, io_enq_bits_uop_bypassable, uops_13_bypassable)
    uops_13_mem_cmd <= mux(_GEN_107, io_enq_bits_uop_mem_cmd, uops_13_mem_cmd)
    uops_13_mem_size <= mux(_GEN_107, io_enq_bits_uop_mem_size, uops_13_mem_size)
    uops_13_mem_signed <= mux(_GEN_107, io_enq_bits_uop_mem_signed, uops_13_mem_signed)
    uops_13_is_fence <= mux(_GEN_107, io_enq_bits_uop_is_fence, uops_13_is_fence)
    uops_13_is_fencei <= mux(_GEN_107, io_enq_bits_uop_is_fencei, uops_13_is_fencei)
    uops_13_is_amo <= mux(_GEN_107, io_enq_bits_uop_is_amo, uops_13_is_amo)
    uops_13_uses_ldq <= mux(_GEN_107, io_enq_bits_uop_uses_ldq, uops_13_uses_ldq)
    uops_13_uses_stq <= mux(_GEN_107, io_enq_bits_uop_uses_stq, uops_13_uses_stq)
    uops_13_is_sys_pc2epc <= mux(_GEN_107, io_enq_bits_uop_is_sys_pc2epc, uops_13_is_sys_pc2epc)
    uops_13_is_unique <= mux(_GEN_107, io_enq_bits_uop_is_unique, uops_13_is_unique)
    uops_13_flush_on_commit <= mux(_GEN_107, io_enq_bits_uop_flush_on_commit, uops_13_flush_on_commit)
    uops_13_ldst_is_rs1 <= mux(_GEN_107, io_enq_bits_uop_ldst_is_rs1, uops_13_ldst_is_rs1)
    uops_13_ldst <= mux(_GEN_107, io_enq_bits_uop_ldst, uops_13_ldst)
    uops_13_lrs1 <= mux(_GEN_107, io_enq_bits_uop_lrs1, uops_13_lrs1)
    uops_13_lrs2 <= mux(_GEN_107, io_enq_bits_uop_lrs2, uops_13_lrs2)
    uops_13_lrs3 <= mux(_GEN_107, io_enq_bits_uop_lrs3, uops_13_lrs3)
    uops_13_ldst_val <= mux(_GEN_107, io_enq_bits_uop_ldst_val, uops_13_ldst_val)
    uops_13_dst_rtype <= mux(_GEN_107, io_enq_bits_uop_dst_rtype, uops_13_dst_rtype)
    uops_13_lrs1_rtype <= mux(_GEN_107, io_enq_bits_uop_lrs1_rtype, uops_13_lrs1_rtype)
    uops_13_lrs2_rtype <= mux(_GEN_107, io_enq_bits_uop_lrs2_rtype, uops_13_lrs2_rtype)
    uops_13_frs3_en <= mux(_GEN_107, io_enq_bits_uop_frs3_en, uops_13_frs3_en)
    uops_13_fp_val <= mux(_GEN_107, io_enq_bits_uop_fp_val, uops_13_fp_val)
    uops_13_fp_single <= mux(_GEN_107, io_enq_bits_uop_fp_single, uops_13_fp_single)
    uops_13_xcpt_pf_if <= mux(_GEN_107, io_enq_bits_uop_xcpt_pf_if, uops_13_xcpt_pf_if)
    uops_13_xcpt_ae_if <= mux(_GEN_107, io_enq_bits_uop_xcpt_ae_if, uops_13_xcpt_ae_if)
    uops_13_xcpt_ma_if <= mux(_GEN_107, io_enq_bits_uop_xcpt_ma_if, uops_13_xcpt_ma_if)
    uops_13_bp_debug_if <= mux(_GEN_107, io_enq_bits_uop_bp_debug_if, uops_13_bp_debug_if)
    uops_13_bp_xcpt_if <= mux(_GEN_107, io_enq_bits_uop_bp_xcpt_if, uops_13_bp_xcpt_if)
    uops_13_debug_fsrc <= mux(_GEN_107, io_enq_bits_uop_debug_fsrc, uops_13_debug_fsrc)
    uops_13_debug_tsrc <= mux(_GEN_107, io_enq_bits_uop_debug_tsrc, uops_13_debug_tsrc)
    uops_13_br_mask <= mux((do_enq & _GEN_106), _uops_br_mask_T_1, (((~valids_13).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_13_br_mask))
    uops_14_uopc <= mux(_GEN_109, io_enq_bits_uop_uopc, uops_14_uopc)
    uops_14_inst <= mux(_GEN_109, io_enq_bits_uop_inst, uops_14_inst)
    uops_14_debug_inst <= mux(_GEN_109, io_enq_bits_uop_debug_inst, uops_14_debug_inst)
    uops_14_is_rvc <= mux(_GEN_109, io_enq_bits_uop_is_rvc, uops_14_is_rvc)
    uops_14_debug_pc <= mux(_GEN_109, io_enq_bits_uop_debug_pc, uops_14_debug_pc)
    uops_14_iq_type <= mux(_GEN_109, io_enq_bits_uop_iq_type, uops_14_iq_type)
    uops_14_fu_code <= mux(_GEN_109, io_enq_bits_uop_fu_code, uops_14_fu_code)
    uops_14_ctrl_br_type <= mux(_GEN_109, io_enq_bits_uop_ctrl_br_type, uops_14_ctrl_br_type)
    uops_14_ctrl_op1_sel <= mux(_GEN_109, io_enq_bits_uop_ctrl_op1_sel, uops_14_ctrl_op1_sel)
    uops_14_ctrl_op2_sel <= mux(_GEN_109, io_enq_bits_uop_ctrl_op2_sel, uops_14_ctrl_op2_sel)
    uops_14_ctrl_imm_sel <= mux(_GEN_109, io_enq_bits_uop_ctrl_imm_sel, uops_14_ctrl_imm_sel)
    uops_14_ctrl_op_fcn <= mux(_GEN_109, io_enq_bits_uop_ctrl_op_fcn, uops_14_ctrl_op_fcn)
    uops_14_ctrl_fcn_dw <= mux(_GEN_109, io_enq_bits_uop_ctrl_fcn_dw, uops_14_ctrl_fcn_dw)
    uops_14_ctrl_csr_cmd <= mux(_GEN_109, io_enq_bits_uop_ctrl_csr_cmd, uops_14_ctrl_csr_cmd)
    uops_14_ctrl_is_load <= mux(_GEN_109, io_enq_bits_uop_ctrl_is_load, uops_14_ctrl_is_load)
    uops_14_ctrl_is_sta <= mux(_GEN_109, io_enq_bits_uop_ctrl_is_sta, uops_14_ctrl_is_sta)
    uops_14_ctrl_is_std <= mux(_GEN_109, io_enq_bits_uop_ctrl_is_std, uops_14_ctrl_is_std)
    uops_14_iw_state <= mux(_GEN_109, io_enq_bits_uop_iw_state, uops_14_iw_state)
    uops_14_iw_p1_poisoned <= mux(_GEN_109, io_enq_bits_uop_iw_p1_poisoned, uops_14_iw_p1_poisoned)
    uops_14_iw_p2_poisoned <= mux(_GEN_109, io_enq_bits_uop_iw_p2_poisoned, uops_14_iw_p2_poisoned)
    uops_14_is_br <= mux(_GEN_109, io_enq_bits_uop_is_br, uops_14_is_br)
    uops_14_is_jalr <= mux(_GEN_109, io_enq_bits_uop_is_jalr, uops_14_is_jalr)
    uops_14_is_jal <= mux(_GEN_109, io_enq_bits_uop_is_jal, uops_14_is_jal)
    uops_14_is_sfb <= mux(_GEN_109, io_enq_bits_uop_is_sfb, uops_14_is_sfb)
    uops_14_br_tag <= mux(_GEN_109, io_enq_bits_uop_br_tag, uops_14_br_tag)
    uops_14_ftq_idx <= mux(_GEN_109, io_enq_bits_uop_ftq_idx, uops_14_ftq_idx)
    uops_14_edge_inst <= mux(_GEN_109, io_enq_bits_uop_edge_inst, uops_14_edge_inst)
    uops_14_pc_lob <= mux(_GEN_109, io_enq_bits_uop_pc_lob, uops_14_pc_lob)
    uops_14_taken <= mux(_GEN_109, io_enq_bits_uop_taken, uops_14_taken)
    uops_14_imm_packed <= mux(_GEN_109, io_enq_bits_uop_imm_packed, uops_14_imm_packed)
    uops_14_csr_addr <= mux(_GEN_109, io_enq_bits_uop_csr_addr, uops_14_csr_addr)
    uops_14_rob_idx <= mux(_GEN_109, io_enq_bits_uop_rob_idx, uops_14_rob_idx)
    uops_14_ldq_idx <= mux(_GEN_109, io_enq_bits_uop_ldq_idx, uops_14_ldq_idx)
    uops_14_stq_idx <= mux(_GEN_109, io_enq_bits_uop_stq_idx, uops_14_stq_idx)
    uops_14_rxq_idx <= mux(_GEN_109, io_enq_bits_uop_rxq_idx, uops_14_rxq_idx)
    uops_14_pdst <= mux(_GEN_109, io_enq_bits_uop_pdst, uops_14_pdst)
    uops_14_prs1 <= mux(_GEN_109, io_enq_bits_uop_prs1, uops_14_prs1)
    uops_14_prs2 <= mux(_GEN_109, io_enq_bits_uop_prs2, uops_14_prs2)
    uops_14_prs3 <= mux(_GEN_109, io_enq_bits_uop_prs3, uops_14_prs3)
    uops_14_ppred <= mux(_GEN_109, io_enq_bits_uop_ppred, uops_14_ppred)
    uops_14_prs1_busy <= mux(_GEN_109, io_enq_bits_uop_prs1_busy, uops_14_prs1_busy)
    uops_14_prs2_busy <= mux(_GEN_109, io_enq_bits_uop_prs2_busy, uops_14_prs2_busy)
    uops_14_prs3_busy <= mux(_GEN_109, io_enq_bits_uop_prs3_busy, uops_14_prs3_busy)
    uops_14_ppred_busy <= mux(_GEN_109, io_enq_bits_uop_ppred_busy, uops_14_ppred_busy)
    uops_14_stale_pdst <= mux(_GEN_109, io_enq_bits_uop_stale_pdst, uops_14_stale_pdst)
    uops_14_exception <= mux(_GEN_109, io_enq_bits_uop_exception, uops_14_exception)
    uops_14_exc_cause <= mux(_GEN_109, io_enq_bits_uop_exc_cause, uops_14_exc_cause)
    uops_14_bypassable <= mux(_GEN_109, io_enq_bits_uop_bypassable, uops_14_bypassable)
    uops_14_mem_cmd <= mux(_GEN_109, io_enq_bits_uop_mem_cmd, uops_14_mem_cmd)
    uops_14_mem_size <= mux(_GEN_109, io_enq_bits_uop_mem_size, uops_14_mem_size)
    uops_14_mem_signed <= mux(_GEN_109, io_enq_bits_uop_mem_signed, uops_14_mem_signed)
    uops_14_is_fence <= mux(_GEN_109, io_enq_bits_uop_is_fence, uops_14_is_fence)
    uops_14_is_fencei <= mux(_GEN_109, io_enq_bits_uop_is_fencei, uops_14_is_fencei)
    uops_14_is_amo <= mux(_GEN_109, io_enq_bits_uop_is_amo, uops_14_is_amo)
    uops_14_uses_ldq <= mux(_GEN_109, io_enq_bits_uop_uses_ldq, uops_14_uses_ldq)
    uops_14_uses_stq <= mux(_GEN_109, io_enq_bits_uop_uses_stq, uops_14_uses_stq)
    uops_14_is_sys_pc2epc <= mux(_GEN_109, io_enq_bits_uop_is_sys_pc2epc, uops_14_is_sys_pc2epc)
    uops_14_is_unique <= mux(_GEN_109, io_enq_bits_uop_is_unique, uops_14_is_unique)
    uops_14_flush_on_commit <= mux(_GEN_109, io_enq_bits_uop_flush_on_commit, uops_14_flush_on_commit)
    uops_14_ldst_is_rs1 <= mux(_GEN_109, io_enq_bits_uop_ldst_is_rs1, uops_14_ldst_is_rs1)
    uops_14_ldst <= mux(_GEN_109, io_enq_bits_uop_ldst, uops_14_ldst)
    uops_14_lrs1 <= mux(_GEN_109, io_enq_bits_uop_lrs1, uops_14_lrs1)
    uops_14_lrs2 <= mux(_GEN_109, io_enq_bits_uop_lrs2, uops_14_lrs2)
    uops_14_lrs3 <= mux(_GEN_109, io_enq_bits_uop_lrs3, uops_14_lrs3)
    uops_14_ldst_val <= mux(_GEN_109, io_enq_bits_uop_ldst_val, uops_14_ldst_val)
    uops_14_dst_rtype <= mux(_GEN_109, io_enq_bits_uop_dst_rtype, uops_14_dst_rtype)
    uops_14_lrs1_rtype <= mux(_GEN_109, io_enq_bits_uop_lrs1_rtype, uops_14_lrs1_rtype)
    uops_14_lrs2_rtype <= mux(_GEN_109, io_enq_bits_uop_lrs2_rtype, uops_14_lrs2_rtype)
    uops_14_frs3_en <= mux(_GEN_109, io_enq_bits_uop_frs3_en, uops_14_frs3_en)
    uops_14_fp_val <= mux(_GEN_109, io_enq_bits_uop_fp_val, uops_14_fp_val)
    uops_14_fp_single <= mux(_GEN_109, io_enq_bits_uop_fp_single, uops_14_fp_single)
    uops_14_xcpt_pf_if <= mux(_GEN_109, io_enq_bits_uop_xcpt_pf_if, uops_14_xcpt_pf_if)
    uops_14_xcpt_ae_if <= mux(_GEN_109, io_enq_bits_uop_xcpt_ae_if, uops_14_xcpt_ae_if)
    uops_14_xcpt_ma_if <= mux(_GEN_109, io_enq_bits_uop_xcpt_ma_if, uops_14_xcpt_ma_if)
    uops_14_bp_debug_if <= mux(_GEN_109, io_enq_bits_uop_bp_debug_if, uops_14_bp_debug_if)
    uops_14_bp_xcpt_if <= mux(_GEN_109, io_enq_bits_uop_bp_xcpt_if, uops_14_bp_xcpt_if)
    uops_14_debug_fsrc <= mux(_GEN_109, io_enq_bits_uop_debug_fsrc, uops_14_debug_fsrc)
    uops_14_debug_tsrc <= mux(_GEN_109, io_enq_bits_uop_debug_tsrc, uops_14_debug_tsrc)
    uops_14_br_mask <= mux((do_enq & _GEN_108), _uops_br_mask_T_1, (((~valids_14).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_14_br_mask))
    uops_15_uopc <= mux(_GEN_110, io_enq_bits_uop_uopc, uops_15_uopc)
    uops_15_inst <= mux(_GEN_110, io_enq_bits_uop_inst, uops_15_inst)
    uops_15_debug_inst <= mux(_GEN_110, io_enq_bits_uop_debug_inst, uops_15_debug_inst)
    uops_15_is_rvc <= mux(_GEN_110, io_enq_bits_uop_is_rvc, uops_15_is_rvc)
    uops_15_debug_pc <= mux(_GEN_110, io_enq_bits_uop_debug_pc, uops_15_debug_pc)
    uops_15_iq_type <= mux(_GEN_110, io_enq_bits_uop_iq_type, uops_15_iq_type)
    uops_15_fu_code <= mux(_GEN_110, io_enq_bits_uop_fu_code, uops_15_fu_code)
    uops_15_ctrl_br_type <= mux(_GEN_110, io_enq_bits_uop_ctrl_br_type, uops_15_ctrl_br_type)
    uops_15_ctrl_op1_sel <= mux(_GEN_110, io_enq_bits_uop_ctrl_op1_sel, uops_15_ctrl_op1_sel)
    uops_15_ctrl_op2_sel <= mux(_GEN_110, io_enq_bits_uop_ctrl_op2_sel, uops_15_ctrl_op2_sel)
    uops_15_ctrl_imm_sel <= mux(_GEN_110, io_enq_bits_uop_ctrl_imm_sel, uops_15_ctrl_imm_sel)
    uops_15_ctrl_op_fcn <= mux(_GEN_110, io_enq_bits_uop_ctrl_op_fcn, uops_15_ctrl_op_fcn)
    uops_15_ctrl_fcn_dw <= mux(_GEN_110, io_enq_bits_uop_ctrl_fcn_dw, uops_15_ctrl_fcn_dw)
    uops_15_ctrl_csr_cmd <= mux(_GEN_110, io_enq_bits_uop_ctrl_csr_cmd, uops_15_ctrl_csr_cmd)
    uops_15_ctrl_is_load <= mux(_GEN_110, io_enq_bits_uop_ctrl_is_load, uops_15_ctrl_is_load)
    uops_15_ctrl_is_sta <= mux(_GEN_110, io_enq_bits_uop_ctrl_is_sta, uops_15_ctrl_is_sta)
    uops_15_ctrl_is_std <= mux(_GEN_110, io_enq_bits_uop_ctrl_is_std, uops_15_ctrl_is_std)
    uops_15_iw_state <= mux(_GEN_110, io_enq_bits_uop_iw_state, uops_15_iw_state)
    uops_15_iw_p1_poisoned <= mux(_GEN_110, io_enq_bits_uop_iw_p1_poisoned, uops_15_iw_p1_poisoned)
    uops_15_iw_p2_poisoned <= mux(_GEN_110, io_enq_bits_uop_iw_p2_poisoned, uops_15_iw_p2_poisoned)
    uops_15_is_br <= mux(_GEN_110, io_enq_bits_uop_is_br, uops_15_is_br)
    uops_15_is_jalr <= mux(_GEN_110, io_enq_bits_uop_is_jalr, uops_15_is_jalr)
    uops_15_is_jal <= mux(_GEN_110, io_enq_bits_uop_is_jal, uops_15_is_jal)
    uops_15_is_sfb <= mux(_GEN_110, io_enq_bits_uop_is_sfb, uops_15_is_sfb)
    uops_15_br_tag <= mux(_GEN_110, io_enq_bits_uop_br_tag, uops_15_br_tag)
    uops_15_ftq_idx <= mux(_GEN_110, io_enq_bits_uop_ftq_idx, uops_15_ftq_idx)
    uops_15_edge_inst <= mux(_GEN_110, io_enq_bits_uop_edge_inst, uops_15_edge_inst)
    uops_15_pc_lob <= mux(_GEN_110, io_enq_bits_uop_pc_lob, uops_15_pc_lob)
    uops_15_taken <= mux(_GEN_110, io_enq_bits_uop_taken, uops_15_taken)
    uops_15_imm_packed <= mux(_GEN_110, io_enq_bits_uop_imm_packed, uops_15_imm_packed)
    uops_15_csr_addr <= mux(_GEN_110, io_enq_bits_uop_csr_addr, uops_15_csr_addr)
    uops_15_rob_idx <= mux(_GEN_110, io_enq_bits_uop_rob_idx, uops_15_rob_idx)
    uops_15_ldq_idx <= mux(_GEN_110, io_enq_bits_uop_ldq_idx, uops_15_ldq_idx)
    uops_15_stq_idx <= mux(_GEN_110, io_enq_bits_uop_stq_idx, uops_15_stq_idx)
    uops_15_rxq_idx <= mux(_GEN_110, io_enq_bits_uop_rxq_idx, uops_15_rxq_idx)
    uops_15_pdst <= mux(_GEN_110, io_enq_bits_uop_pdst, uops_15_pdst)
    uops_15_prs1 <= mux(_GEN_110, io_enq_bits_uop_prs1, uops_15_prs1)
    uops_15_prs2 <= mux(_GEN_110, io_enq_bits_uop_prs2, uops_15_prs2)
    uops_15_prs3 <= mux(_GEN_110, io_enq_bits_uop_prs3, uops_15_prs3)
    uops_15_ppred <= mux(_GEN_110, io_enq_bits_uop_ppred, uops_15_ppred)
    uops_15_prs1_busy <= mux(_GEN_110, io_enq_bits_uop_prs1_busy, uops_15_prs1_busy)
    uops_15_prs2_busy <= mux(_GEN_110, io_enq_bits_uop_prs2_busy, uops_15_prs2_busy)
    uops_15_prs3_busy <= mux(_GEN_110, io_enq_bits_uop_prs3_busy, uops_15_prs3_busy)
    uops_15_ppred_busy <= mux(_GEN_110, io_enq_bits_uop_ppred_busy, uops_15_ppred_busy)
    uops_15_stale_pdst <= mux(_GEN_110, io_enq_bits_uop_stale_pdst, uops_15_stale_pdst)
    uops_15_exception <= mux(_GEN_110, io_enq_bits_uop_exception, uops_15_exception)
    uops_15_exc_cause <= mux(_GEN_110, io_enq_bits_uop_exc_cause, uops_15_exc_cause)
    uops_15_bypassable <= mux(_GEN_110, io_enq_bits_uop_bypassable, uops_15_bypassable)
    uops_15_mem_cmd <= mux(_GEN_110, io_enq_bits_uop_mem_cmd, uops_15_mem_cmd)
    uops_15_mem_size <= mux(_GEN_110, io_enq_bits_uop_mem_size, uops_15_mem_size)
    uops_15_mem_signed <= mux(_GEN_110, io_enq_bits_uop_mem_signed, uops_15_mem_signed)
    uops_15_is_fence <= mux(_GEN_110, io_enq_bits_uop_is_fence, uops_15_is_fence)
    uops_15_is_fencei <= mux(_GEN_110, io_enq_bits_uop_is_fencei, uops_15_is_fencei)
    uops_15_is_amo <= mux(_GEN_110, io_enq_bits_uop_is_amo, uops_15_is_amo)
    uops_15_uses_ldq <= mux(_GEN_110, io_enq_bits_uop_uses_ldq, uops_15_uses_ldq)
    uops_15_uses_stq <= mux(_GEN_110, io_enq_bits_uop_uses_stq, uops_15_uses_stq)
    uops_15_is_sys_pc2epc <= mux(_GEN_110, io_enq_bits_uop_is_sys_pc2epc, uops_15_is_sys_pc2epc)
    uops_15_is_unique <= mux(_GEN_110, io_enq_bits_uop_is_unique, uops_15_is_unique)
    uops_15_flush_on_commit <= mux(_GEN_110, io_enq_bits_uop_flush_on_commit, uops_15_flush_on_commit)
    uops_15_ldst_is_rs1 <= mux(_GEN_110, io_enq_bits_uop_ldst_is_rs1, uops_15_ldst_is_rs1)
    uops_15_ldst <= mux(_GEN_110, io_enq_bits_uop_ldst, uops_15_ldst)
    uops_15_lrs1 <= mux(_GEN_110, io_enq_bits_uop_lrs1, uops_15_lrs1)
    uops_15_lrs2 <= mux(_GEN_110, io_enq_bits_uop_lrs2, uops_15_lrs2)
    uops_15_lrs3 <= mux(_GEN_110, io_enq_bits_uop_lrs3, uops_15_lrs3)
    uops_15_ldst_val <= mux(_GEN_110, io_enq_bits_uop_ldst_val, uops_15_ldst_val)
    uops_15_dst_rtype <= mux(_GEN_110, io_enq_bits_uop_dst_rtype, uops_15_dst_rtype)
    uops_15_lrs1_rtype <= mux(_GEN_110, io_enq_bits_uop_lrs1_rtype, uops_15_lrs1_rtype)
    uops_15_lrs2_rtype <= mux(_GEN_110, io_enq_bits_uop_lrs2_rtype, uops_15_lrs2_rtype)
    uops_15_frs3_en <= mux(_GEN_110, io_enq_bits_uop_frs3_en, uops_15_frs3_en)
    uops_15_fp_val <= mux(_GEN_110, io_enq_bits_uop_fp_val, uops_15_fp_val)
    uops_15_fp_single <= mux(_GEN_110, io_enq_bits_uop_fp_single, uops_15_fp_single)
    uops_15_xcpt_pf_if <= mux(_GEN_110, io_enq_bits_uop_xcpt_pf_if, uops_15_xcpt_pf_if)
    uops_15_xcpt_ae_if <= mux(_GEN_110, io_enq_bits_uop_xcpt_ae_if, uops_15_xcpt_ae_if)
    uops_15_xcpt_ma_if <= mux(_GEN_110, io_enq_bits_uop_xcpt_ma_if, uops_15_xcpt_ma_if)
    uops_15_bp_debug_if <= mux(_GEN_110, io_enq_bits_uop_bp_debug_if, uops_15_bp_debug_if)
    uops_15_bp_xcpt_if <= mux(_GEN_110, io_enq_bits_uop_bp_xcpt_if, uops_15_bp_xcpt_if)
    uops_15_debug_fsrc <= mux(_GEN_110, io_enq_bits_uop_debug_fsrc, uops_15_debug_fsrc)
    uops_15_debug_tsrc <= mux(_GEN_110, io_enq_bits_uop_debug_tsrc, uops_15_debug_tsrc)
    uops_15_br_mask <= mux((do_enq & reduce_and(enq_ptr_value)), _uops_br_mask_T_1, (((~valids_15).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_15_br_mask))
  end

  behavior do
    ptr_match <= (enq_ptr_value == deq_ptr_value)
    io_empty_0 <= (ptr_match & (~maybe_full))
    full <= (ptr_match & maybe_full)
    do_enq <= ((~full) & io_enq_valid)
    _GEN <= cat(
      valids_15, valids_14, valids_13, valids_12, valids_11, valids_10, valids_9, valids_8, valids_7,
      valids_6, valids_5, valids_4, valids_3, valids_2, valids_1, valids_0
    )
    _GEN_0 <= (_GEN >> deq_ptr_value)[0]
    _GEN_1 <= cat(
      uops_15_uopc, uops_14_uopc, uops_13_uopc, uops_12_uopc, uops_11_uopc, uops_10_uopc, uops_9_uopc,
      uops_8_uopc, uops_7_uopc, uops_6_uopc, uops_5_uopc, uops_4_uopc, uops_3_uopc, uops_2_uopc,
      uops_1_uopc, uops_0_uopc
    )
    _GEN_2 <= cat(
      uops_15_inst, uops_14_inst, uops_13_inst, uops_12_inst, uops_11_inst, uops_10_inst, uops_9_inst,
      uops_8_inst, uops_7_inst, uops_6_inst, uops_5_inst, uops_4_inst, uops_3_inst, uops_2_inst,
      uops_1_inst, uops_0_inst
    )
    _GEN_3 <= cat(
      uops_15_debug_inst, uops_14_debug_inst, uops_13_debug_inst, uops_12_debug_inst,
      uops_11_debug_inst, uops_10_debug_inst, uops_9_debug_inst, uops_8_debug_inst, uops_7_debug_inst,
      uops_6_debug_inst, uops_5_debug_inst, uops_4_debug_inst, uops_3_debug_inst, uops_2_debug_inst,
      uops_1_debug_inst, uops_0_debug_inst
    )
    _GEN_4 <= cat(
      uops_15_is_rvc, uops_14_is_rvc, uops_13_is_rvc, uops_12_is_rvc, uops_11_is_rvc, uops_10_is_rvc,
      uops_9_is_rvc, uops_8_is_rvc, uops_7_is_rvc, uops_6_is_rvc, uops_5_is_rvc, uops_4_is_rvc,
      uops_3_is_rvc, uops_2_is_rvc, uops_1_is_rvc, uops_0_is_rvc
    )
    _GEN_5 <= cat(
      uops_15_debug_pc, uops_14_debug_pc, uops_13_debug_pc, uops_12_debug_pc, uops_11_debug_pc,
      uops_10_debug_pc, uops_9_debug_pc, uops_8_debug_pc, uops_7_debug_pc, uops_6_debug_pc,
      uops_5_debug_pc, uops_4_debug_pc, uops_3_debug_pc, uops_2_debug_pc, uops_1_debug_pc,
      uops_0_debug_pc
    )
    _GEN_6 <= cat(
      uops_15_iq_type, uops_14_iq_type, uops_13_iq_type, uops_12_iq_type, uops_11_iq_type,
      uops_10_iq_type, uops_9_iq_type, uops_8_iq_type, uops_7_iq_type, uops_6_iq_type, uops_5_iq_type,
      uops_4_iq_type, uops_3_iq_type, uops_2_iq_type, uops_1_iq_type, uops_0_iq_type
    )
    _GEN_7 <= cat(
      uops_15_fu_code, uops_14_fu_code, uops_13_fu_code, uops_12_fu_code, uops_11_fu_code,
      uops_10_fu_code, uops_9_fu_code, uops_8_fu_code, uops_7_fu_code, uops_6_fu_code, uops_5_fu_code,
      uops_4_fu_code, uops_3_fu_code, uops_2_fu_code, uops_1_fu_code, uops_0_fu_code
    )
    _GEN_8 <= cat(
      uops_15_ctrl_br_type, uops_14_ctrl_br_type, uops_13_ctrl_br_type, uops_12_ctrl_br_type,
      uops_11_ctrl_br_type, uops_10_ctrl_br_type, uops_9_ctrl_br_type, uops_8_ctrl_br_type,
      uops_7_ctrl_br_type, uops_6_ctrl_br_type, uops_5_ctrl_br_type, uops_4_ctrl_br_type,
      uops_3_ctrl_br_type, uops_2_ctrl_br_type, uops_1_ctrl_br_type, uops_0_ctrl_br_type
    )
    _GEN_9 <= cat(
      uops_15_ctrl_op1_sel, uops_14_ctrl_op1_sel, uops_13_ctrl_op1_sel, uops_12_ctrl_op1_sel,
      uops_11_ctrl_op1_sel, uops_10_ctrl_op1_sel, uops_9_ctrl_op1_sel, uops_8_ctrl_op1_sel,
      uops_7_ctrl_op1_sel, uops_6_ctrl_op1_sel, uops_5_ctrl_op1_sel, uops_4_ctrl_op1_sel,
      uops_3_ctrl_op1_sel, uops_2_ctrl_op1_sel, uops_1_ctrl_op1_sel, uops_0_ctrl_op1_sel
    )
    _GEN_10 <= cat(
      uops_15_ctrl_op2_sel, uops_14_ctrl_op2_sel, uops_13_ctrl_op2_sel, uops_12_ctrl_op2_sel,
      uops_11_ctrl_op2_sel, uops_10_ctrl_op2_sel, uops_9_ctrl_op2_sel, uops_8_ctrl_op2_sel,
      uops_7_ctrl_op2_sel, uops_6_ctrl_op2_sel, uops_5_ctrl_op2_sel, uops_4_ctrl_op2_sel,
      uops_3_ctrl_op2_sel, uops_2_ctrl_op2_sel, uops_1_ctrl_op2_sel, uops_0_ctrl_op2_sel
    )
    _GEN_11 <= cat(
      uops_15_ctrl_imm_sel, uops_14_ctrl_imm_sel, uops_13_ctrl_imm_sel, uops_12_ctrl_imm_sel,
      uops_11_ctrl_imm_sel, uops_10_ctrl_imm_sel, uops_9_ctrl_imm_sel, uops_8_ctrl_imm_sel,
      uops_7_ctrl_imm_sel, uops_6_ctrl_imm_sel, uops_5_ctrl_imm_sel, uops_4_ctrl_imm_sel,
      uops_3_ctrl_imm_sel, uops_2_ctrl_imm_sel, uops_1_ctrl_imm_sel, uops_0_ctrl_imm_sel
    )
    _GEN_12 <= cat(
      uops_15_ctrl_op_fcn, uops_14_ctrl_op_fcn, uops_13_ctrl_op_fcn, uops_12_ctrl_op_fcn,
      uops_11_ctrl_op_fcn, uops_10_ctrl_op_fcn, uops_9_ctrl_op_fcn, uops_8_ctrl_op_fcn,
      uops_7_ctrl_op_fcn, uops_6_ctrl_op_fcn, uops_5_ctrl_op_fcn, uops_4_ctrl_op_fcn,
      uops_3_ctrl_op_fcn, uops_2_ctrl_op_fcn, uops_1_ctrl_op_fcn, uops_0_ctrl_op_fcn
    )
    _GEN_13 <= cat(
      uops_15_ctrl_fcn_dw, uops_14_ctrl_fcn_dw, uops_13_ctrl_fcn_dw, uops_12_ctrl_fcn_dw,
      uops_11_ctrl_fcn_dw, uops_10_ctrl_fcn_dw, uops_9_ctrl_fcn_dw, uops_8_ctrl_fcn_dw,
      uops_7_ctrl_fcn_dw, uops_6_ctrl_fcn_dw, uops_5_ctrl_fcn_dw, uops_4_ctrl_fcn_dw,
      uops_3_ctrl_fcn_dw, uops_2_ctrl_fcn_dw, uops_1_ctrl_fcn_dw, uops_0_ctrl_fcn_dw
    )
    _GEN_14 <= cat(
      uops_15_ctrl_csr_cmd, uops_14_ctrl_csr_cmd, uops_13_ctrl_csr_cmd, uops_12_ctrl_csr_cmd,
      uops_11_ctrl_csr_cmd, uops_10_ctrl_csr_cmd, uops_9_ctrl_csr_cmd, uops_8_ctrl_csr_cmd,
      uops_7_ctrl_csr_cmd, uops_6_ctrl_csr_cmd, uops_5_ctrl_csr_cmd, uops_4_ctrl_csr_cmd,
      uops_3_ctrl_csr_cmd, uops_2_ctrl_csr_cmd, uops_1_ctrl_csr_cmd, uops_0_ctrl_csr_cmd
    )
    _GEN_15 <= cat(
      uops_15_ctrl_is_load, uops_14_ctrl_is_load, uops_13_ctrl_is_load, uops_12_ctrl_is_load,
      uops_11_ctrl_is_load, uops_10_ctrl_is_load, uops_9_ctrl_is_load, uops_8_ctrl_is_load,
      uops_7_ctrl_is_load, uops_6_ctrl_is_load, uops_5_ctrl_is_load, uops_4_ctrl_is_load,
      uops_3_ctrl_is_load, uops_2_ctrl_is_load, uops_1_ctrl_is_load, uops_0_ctrl_is_load
    )
    _GEN_16 <= cat(
      uops_15_ctrl_is_sta, uops_14_ctrl_is_sta, uops_13_ctrl_is_sta, uops_12_ctrl_is_sta,
      uops_11_ctrl_is_sta, uops_10_ctrl_is_sta, uops_9_ctrl_is_sta, uops_8_ctrl_is_sta,
      uops_7_ctrl_is_sta, uops_6_ctrl_is_sta, uops_5_ctrl_is_sta, uops_4_ctrl_is_sta,
      uops_3_ctrl_is_sta, uops_2_ctrl_is_sta, uops_1_ctrl_is_sta, uops_0_ctrl_is_sta
    )
    _GEN_17 <= cat(
      uops_15_ctrl_is_std, uops_14_ctrl_is_std, uops_13_ctrl_is_std, uops_12_ctrl_is_std,
      uops_11_ctrl_is_std, uops_10_ctrl_is_std, uops_9_ctrl_is_std, uops_8_ctrl_is_std,
      uops_7_ctrl_is_std, uops_6_ctrl_is_std, uops_5_ctrl_is_std, uops_4_ctrl_is_std,
      uops_3_ctrl_is_std, uops_2_ctrl_is_std, uops_1_ctrl_is_std, uops_0_ctrl_is_std
    )
    _GEN_18 <= cat(
      uops_15_iw_state, uops_14_iw_state, uops_13_iw_state, uops_12_iw_state, uops_11_iw_state,
      uops_10_iw_state, uops_9_iw_state, uops_8_iw_state, uops_7_iw_state, uops_6_iw_state,
      uops_5_iw_state, uops_4_iw_state, uops_3_iw_state, uops_2_iw_state, uops_1_iw_state,
      uops_0_iw_state
    )
    _GEN_19 <= cat(
      uops_15_iw_p1_poisoned, uops_14_iw_p1_poisoned, uops_13_iw_p1_poisoned, uops_12_iw_p1_poisoned,
      uops_11_iw_p1_poisoned, uops_10_iw_p1_poisoned, uops_9_iw_p1_poisoned, uops_8_iw_p1_poisoned,
      uops_7_iw_p1_poisoned, uops_6_iw_p1_poisoned, uops_5_iw_p1_poisoned, uops_4_iw_p1_poisoned,
      uops_3_iw_p1_poisoned, uops_2_iw_p1_poisoned, uops_1_iw_p1_poisoned, uops_0_iw_p1_poisoned
    )
    _GEN_20 <= cat(
      uops_15_iw_p2_poisoned, uops_14_iw_p2_poisoned, uops_13_iw_p2_poisoned, uops_12_iw_p2_poisoned,
      uops_11_iw_p2_poisoned, uops_10_iw_p2_poisoned, uops_9_iw_p2_poisoned, uops_8_iw_p2_poisoned,
      uops_7_iw_p2_poisoned, uops_6_iw_p2_poisoned, uops_5_iw_p2_poisoned, uops_4_iw_p2_poisoned,
      uops_3_iw_p2_poisoned, uops_2_iw_p2_poisoned, uops_1_iw_p2_poisoned, uops_0_iw_p2_poisoned
    )
    _GEN_21 <= cat(
      uops_15_is_br, uops_14_is_br, uops_13_is_br, uops_12_is_br, uops_11_is_br, uops_10_is_br,
      uops_9_is_br, uops_8_is_br, uops_7_is_br, uops_6_is_br, uops_5_is_br, uops_4_is_br,
      uops_3_is_br, uops_2_is_br, uops_1_is_br, uops_0_is_br
    )
    _GEN_22 <= cat(
      uops_15_is_jalr, uops_14_is_jalr, uops_13_is_jalr, uops_12_is_jalr, uops_11_is_jalr,
      uops_10_is_jalr, uops_9_is_jalr, uops_8_is_jalr, uops_7_is_jalr, uops_6_is_jalr, uops_5_is_jalr,
      uops_4_is_jalr, uops_3_is_jalr, uops_2_is_jalr, uops_1_is_jalr, uops_0_is_jalr
    )
    _GEN_23 <= cat(
      uops_15_is_jal, uops_14_is_jal, uops_13_is_jal, uops_12_is_jal, uops_11_is_jal, uops_10_is_jal,
      uops_9_is_jal, uops_8_is_jal, uops_7_is_jal, uops_6_is_jal, uops_5_is_jal, uops_4_is_jal,
      uops_3_is_jal, uops_2_is_jal, uops_1_is_jal, uops_0_is_jal
    )
    _GEN_24 <= cat(
      uops_15_is_sfb, uops_14_is_sfb, uops_13_is_sfb, uops_12_is_sfb, uops_11_is_sfb, uops_10_is_sfb,
      uops_9_is_sfb, uops_8_is_sfb, uops_7_is_sfb, uops_6_is_sfb, uops_5_is_sfb, uops_4_is_sfb,
      uops_3_is_sfb, uops_2_is_sfb, uops_1_is_sfb, uops_0_is_sfb
    )
    _GEN_25 <= cat(
      uops_15_br_mask, uops_14_br_mask, uops_13_br_mask, uops_12_br_mask, uops_11_br_mask,
      uops_10_br_mask, uops_9_br_mask, uops_8_br_mask, uops_7_br_mask, uops_6_br_mask, uops_5_br_mask,
      uops_4_br_mask, uops_3_br_mask, uops_2_br_mask, uops_1_br_mask, uops_0_br_mask
    )
    out_uop_br_mask <= (_GEN_25 >> (deq_ptr_value.resize(8) * lit(8, width: 8)).resize(8))[7..0]
    _GEN_26 <= cat(
      uops_15_br_tag, uops_14_br_tag, uops_13_br_tag, uops_12_br_tag, uops_11_br_tag, uops_10_br_tag,
      uops_9_br_tag, uops_8_br_tag, uops_7_br_tag, uops_6_br_tag, uops_5_br_tag, uops_4_br_tag,
      uops_3_br_tag, uops_2_br_tag, uops_1_br_tag, uops_0_br_tag
    )
    _GEN_27 <= cat(
      uops_15_ftq_idx, uops_14_ftq_idx, uops_13_ftq_idx, uops_12_ftq_idx, uops_11_ftq_idx,
      uops_10_ftq_idx, uops_9_ftq_idx, uops_8_ftq_idx, uops_7_ftq_idx, uops_6_ftq_idx, uops_5_ftq_idx,
      uops_4_ftq_idx, uops_3_ftq_idx, uops_2_ftq_idx, uops_1_ftq_idx, uops_0_ftq_idx
    )
    _GEN_28 <= cat(
      uops_15_edge_inst, uops_14_edge_inst, uops_13_edge_inst, uops_12_edge_inst, uops_11_edge_inst,
      uops_10_edge_inst, uops_9_edge_inst, uops_8_edge_inst, uops_7_edge_inst, uops_6_edge_inst,
      uops_5_edge_inst, uops_4_edge_inst, uops_3_edge_inst, uops_2_edge_inst, uops_1_edge_inst,
      uops_0_edge_inst
    )
    _GEN_29 <= cat(
      uops_15_pc_lob, uops_14_pc_lob, uops_13_pc_lob, uops_12_pc_lob, uops_11_pc_lob, uops_10_pc_lob,
      uops_9_pc_lob, uops_8_pc_lob, uops_7_pc_lob, uops_6_pc_lob, uops_5_pc_lob, uops_4_pc_lob,
      uops_3_pc_lob, uops_2_pc_lob, uops_1_pc_lob, uops_0_pc_lob
    )
    _GEN_30 <= cat(
      uops_15_taken, uops_14_taken, uops_13_taken, uops_12_taken, uops_11_taken, uops_10_taken,
      uops_9_taken, uops_8_taken, uops_7_taken, uops_6_taken, uops_5_taken, uops_4_taken,
      uops_3_taken, uops_2_taken, uops_1_taken, uops_0_taken
    )
    _GEN_31 <= cat(
      uops_15_imm_packed, uops_14_imm_packed, uops_13_imm_packed, uops_12_imm_packed,
      uops_11_imm_packed, uops_10_imm_packed, uops_9_imm_packed, uops_8_imm_packed, uops_7_imm_packed,
      uops_6_imm_packed, uops_5_imm_packed, uops_4_imm_packed, uops_3_imm_packed, uops_2_imm_packed,
      uops_1_imm_packed, uops_0_imm_packed
    )
    _GEN_32 <= cat(
      uops_15_csr_addr, uops_14_csr_addr, uops_13_csr_addr, uops_12_csr_addr, uops_11_csr_addr,
      uops_10_csr_addr, uops_9_csr_addr, uops_8_csr_addr, uops_7_csr_addr, uops_6_csr_addr,
      uops_5_csr_addr, uops_4_csr_addr, uops_3_csr_addr, uops_2_csr_addr, uops_1_csr_addr,
      uops_0_csr_addr
    )
    _GEN_33 <= cat(
      uops_15_rob_idx, uops_14_rob_idx, uops_13_rob_idx, uops_12_rob_idx, uops_11_rob_idx,
      uops_10_rob_idx, uops_9_rob_idx, uops_8_rob_idx, uops_7_rob_idx, uops_6_rob_idx, uops_5_rob_idx,
      uops_4_rob_idx, uops_3_rob_idx, uops_2_rob_idx, uops_1_rob_idx, uops_0_rob_idx
    )
    _GEN_34 <= cat(
      uops_15_ldq_idx, uops_14_ldq_idx, uops_13_ldq_idx, uops_12_ldq_idx, uops_11_ldq_idx,
      uops_10_ldq_idx, uops_9_ldq_idx, uops_8_ldq_idx, uops_7_ldq_idx, uops_6_ldq_idx, uops_5_ldq_idx,
      uops_4_ldq_idx, uops_3_ldq_idx, uops_2_ldq_idx, uops_1_ldq_idx, uops_0_ldq_idx
    )
    _GEN_35 <= cat(
      uops_15_stq_idx, uops_14_stq_idx, uops_13_stq_idx, uops_12_stq_idx, uops_11_stq_idx,
      uops_10_stq_idx, uops_9_stq_idx, uops_8_stq_idx, uops_7_stq_idx, uops_6_stq_idx, uops_5_stq_idx,
      uops_4_stq_idx, uops_3_stq_idx, uops_2_stq_idx, uops_1_stq_idx, uops_0_stq_idx
    )
    _GEN_36 <= cat(
      uops_15_rxq_idx, uops_14_rxq_idx, uops_13_rxq_idx, uops_12_rxq_idx, uops_11_rxq_idx,
      uops_10_rxq_idx, uops_9_rxq_idx, uops_8_rxq_idx, uops_7_rxq_idx, uops_6_rxq_idx, uops_5_rxq_idx,
      uops_4_rxq_idx, uops_3_rxq_idx, uops_2_rxq_idx, uops_1_rxq_idx, uops_0_rxq_idx
    )
    _GEN_37 <= cat(
      uops_15_pdst, uops_14_pdst, uops_13_pdst, uops_12_pdst, uops_11_pdst, uops_10_pdst, uops_9_pdst,
      uops_8_pdst, uops_7_pdst, uops_6_pdst, uops_5_pdst, uops_4_pdst, uops_3_pdst, uops_2_pdst,
      uops_1_pdst, uops_0_pdst
    )
    _GEN_38 <= cat(
      uops_15_prs1, uops_14_prs1, uops_13_prs1, uops_12_prs1, uops_11_prs1, uops_10_prs1, uops_9_prs1,
      uops_8_prs1, uops_7_prs1, uops_6_prs1, uops_5_prs1, uops_4_prs1, uops_3_prs1, uops_2_prs1,
      uops_1_prs1, uops_0_prs1
    )
    _GEN_39 <= cat(
      uops_15_prs2, uops_14_prs2, uops_13_prs2, uops_12_prs2, uops_11_prs2, uops_10_prs2, uops_9_prs2,
      uops_8_prs2, uops_7_prs2, uops_6_prs2, uops_5_prs2, uops_4_prs2, uops_3_prs2, uops_2_prs2,
      uops_1_prs2, uops_0_prs2
    )
    _GEN_40 <= cat(
      uops_15_prs3, uops_14_prs3, uops_13_prs3, uops_12_prs3, uops_11_prs3, uops_10_prs3, uops_9_prs3,
      uops_8_prs3, uops_7_prs3, uops_6_prs3, uops_5_prs3, uops_4_prs3, uops_3_prs3, uops_2_prs3,
      uops_1_prs3, uops_0_prs3
    )
    _GEN_41 <= cat(
      uops_15_ppred, uops_14_ppred, uops_13_ppred, uops_12_ppred, uops_11_ppred, uops_10_ppred,
      uops_9_ppred, uops_8_ppred, uops_7_ppred, uops_6_ppred, uops_5_ppred, uops_4_ppred,
      uops_3_ppred, uops_2_ppred, uops_1_ppred, uops_0_ppred
    )
    _GEN_42 <= cat(
      uops_15_prs1_busy, uops_14_prs1_busy, uops_13_prs1_busy, uops_12_prs1_busy, uops_11_prs1_busy,
      uops_10_prs1_busy, uops_9_prs1_busy, uops_8_prs1_busy, uops_7_prs1_busy, uops_6_prs1_busy,
      uops_5_prs1_busy, uops_4_prs1_busy, uops_3_prs1_busy, uops_2_prs1_busy, uops_1_prs1_busy,
      uops_0_prs1_busy
    )
    _GEN_43 <= cat(
      uops_15_prs2_busy, uops_14_prs2_busy, uops_13_prs2_busy, uops_12_prs2_busy, uops_11_prs2_busy,
      uops_10_prs2_busy, uops_9_prs2_busy, uops_8_prs2_busy, uops_7_prs2_busy, uops_6_prs2_busy,
      uops_5_prs2_busy, uops_4_prs2_busy, uops_3_prs2_busy, uops_2_prs2_busy, uops_1_prs2_busy,
      uops_0_prs2_busy
    )
    _GEN_44 <= cat(
      uops_15_prs3_busy, uops_14_prs3_busy, uops_13_prs3_busy, uops_12_prs3_busy, uops_11_prs3_busy,
      uops_10_prs3_busy, uops_9_prs3_busy, uops_8_prs3_busy, uops_7_prs3_busy, uops_6_prs3_busy,
      uops_5_prs3_busy, uops_4_prs3_busy, uops_3_prs3_busy, uops_2_prs3_busy, uops_1_prs3_busy,
      uops_0_prs3_busy
    )
    _GEN_45 <= cat(
      uops_15_ppred_busy, uops_14_ppred_busy, uops_13_ppred_busy, uops_12_ppred_busy,
      uops_11_ppred_busy, uops_10_ppred_busy, uops_9_ppred_busy, uops_8_ppred_busy, uops_7_ppred_busy,
      uops_6_ppred_busy, uops_5_ppred_busy, uops_4_ppred_busy, uops_3_ppred_busy, uops_2_ppred_busy,
      uops_1_ppred_busy, uops_0_ppred_busy
    )
    _GEN_46 <= cat(
      uops_15_stale_pdst, uops_14_stale_pdst, uops_13_stale_pdst, uops_12_stale_pdst,
      uops_11_stale_pdst, uops_10_stale_pdst, uops_9_stale_pdst, uops_8_stale_pdst, uops_7_stale_pdst,
      uops_6_stale_pdst, uops_5_stale_pdst, uops_4_stale_pdst, uops_3_stale_pdst, uops_2_stale_pdst,
      uops_1_stale_pdst, uops_0_stale_pdst
    )
    _GEN_47 <= cat(
      uops_15_exception, uops_14_exception, uops_13_exception, uops_12_exception, uops_11_exception,
      uops_10_exception, uops_9_exception, uops_8_exception, uops_7_exception, uops_6_exception,
      uops_5_exception, uops_4_exception, uops_3_exception, uops_2_exception, uops_1_exception,
      uops_0_exception
    )
    _GEN_48 <= cat(
      uops_15_exc_cause, uops_14_exc_cause, uops_13_exc_cause, uops_12_exc_cause, uops_11_exc_cause,
      uops_10_exc_cause, uops_9_exc_cause, uops_8_exc_cause, uops_7_exc_cause, uops_6_exc_cause,
      uops_5_exc_cause, uops_4_exc_cause, uops_3_exc_cause, uops_2_exc_cause, uops_1_exc_cause,
      uops_0_exc_cause
    )
    _GEN_49 <= cat(
      uops_15_bypassable, uops_14_bypassable, uops_13_bypassable, uops_12_bypassable,
      uops_11_bypassable, uops_10_bypassable, uops_9_bypassable, uops_8_bypassable, uops_7_bypassable,
      uops_6_bypassable, uops_5_bypassable, uops_4_bypassable, uops_3_bypassable, uops_2_bypassable,
      uops_1_bypassable, uops_0_bypassable
    )
    _GEN_50 <= cat(
      uops_15_mem_cmd, uops_14_mem_cmd, uops_13_mem_cmd, uops_12_mem_cmd, uops_11_mem_cmd,
      uops_10_mem_cmd, uops_9_mem_cmd, uops_8_mem_cmd, uops_7_mem_cmd, uops_6_mem_cmd, uops_5_mem_cmd,
      uops_4_mem_cmd, uops_3_mem_cmd, uops_2_mem_cmd, uops_1_mem_cmd, uops_0_mem_cmd
    )
    _GEN_51 <= cat(
      uops_15_mem_size, uops_14_mem_size, uops_13_mem_size, uops_12_mem_size, uops_11_mem_size,
      uops_10_mem_size, uops_9_mem_size, uops_8_mem_size, uops_7_mem_size, uops_6_mem_size,
      uops_5_mem_size, uops_4_mem_size, uops_3_mem_size, uops_2_mem_size, uops_1_mem_size,
      uops_0_mem_size
    )
    _GEN_52 <= cat(
      uops_15_mem_signed, uops_14_mem_signed, uops_13_mem_signed, uops_12_mem_signed,
      uops_11_mem_signed, uops_10_mem_signed, uops_9_mem_signed, uops_8_mem_signed, uops_7_mem_signed,
      uops_6_mem_signed, uops_5_mem_signed, uops_4_mem_signed, uops_3_mem_signed, uops_2_mem_signed,
      uops_1_mem_signed, uops_0_mem_signed
    )
    _GEN_53 <= cat(
      uops_15_is_fence, uops_14_is_fence, uops_13_is_fence, uops_12_is_fence, uops_11_is_fence,
      uops_10_is_fence, uops_9_is_fence, uops_8_is_fence, uops_7_is_fence, uops_6_is_fence,
      uops_5_is_fence, uops_4_is_fence, uops_3_is_fence, uops_2_is_fence, uops_1_is_fence,
      uops_0_is_fence
    )
    _GEN_54 <= cat(
      uops_15_is_fencei, uops_14_is_fencei, uops_13_is_fencei, uops_12_is_fencei, uops_11_is_fencei,
      uops_10_is_fencei, uops_9_is_fencei, uops_8_is_fencei, uops_7_is_fencei, uops_6_is_fencei,
      uops_5_is_fencei, uops_4_is_fencei, uops_3_is_fencei, uops_2_is_fencei, uops_1_is_fencei,
      uops_0_is_fencei
    )
    _GEN_55 <= cat(
      uops_15_is_amo, uops_14_is_amo, uops_13_is_amo, uops_12_is_amo, uops_11_is_amo, uops_10_is_amo,
      uops_9_is_amo, uops_8_is_amo, uops_7_is_amo, uops_6_is_amo, uops_5_is_amo, uops_4_is_amo,
      uops_3_is_amo, uops_2_is_amo, uops_1_is_amo, uops_0_is_amo
    )
    _GEN_56 <= cat(
      uops_15_uses_ldq, uops_14_uses_ldq, uops_13_uses_ldq, uops_12_uses_ldq, uops_11_uses_ldq,
      uops_10_uses_ldq, uops_9_uses_ldq, uops_8_uses_ldq, uops_7_uses_ldq, uops_6_uses_ldq,
      uops_5_uses_ldq, uops_4_uses_ldq, uops_3_uses_ldq, uops_2_uses_ldq, uops_1_uses_ldq,
      uops_0_uses_ldq
    )
    out_uop_uses_ldq <= (_GEN_56 >> deq_ptr_value)[0]
    _GEN_57 <= cat(
      uops_15_uses_stq, uops_14_uses_stq, uops_13_uses_stq, uops_12_uses_stq, uops_11_uses_stq,
      uops_10_uses_stq, uops_9_uses_stq, uops_8_uses_stq, uops_7_uses_stq, uops_6_uses_stq,
      uops_5_uses_stq, uops_4_uses_stq, uops_3_uses_stq, uops_2_uses_stq, uops_1_uses_stq,
      uops_0_uses_stq
    )
    _GEN_58 <= cat(
      uops_15_is_sys_pc2epc, uops_14_is_sys_pc2epc, uops_13_is_sys_pc2epc, uops_12_is_sys_pc2epc,
      uops_11_is_sys_pc2epc, uops_10_is_sys_pc2epc, uops_9_is_sys_pc2epc, uops_8_is_sys_pc2epc,
      uops_7_is_sys_pc2epc, uops_6_is_sys_pc2epc, uops_5_is_sys_pc2epc, uops_4_is_sys_pc2epc,
      uops_3_is_sys_pc2epc, uops_2_is_sys_pc2epc, uops_1_is_sys_pc2epc, uops_0_is_sys_pc2epc
    )
    _GEN_59 <= cat(
      uops_15_is_unique, uops_14_is_unique, uops_13_is_unique, uops_12_is_unique, uops_11_is_unique,
      uops_10_is_unique, uops_9_is_unique, uops_8_is_unique, uops_7_is_unique, uops_6_is_unique,
      uops_5_is_unique, uops_4_is_unique, uops_3_is_unique, uops_2_is_unique, uops_1_is_unique,
      uops_0_is_unique
    )
    _GEN_60 <= cat(
      uops_15_flush_on_commit, uops_14_flush_on_commit, uops_13_flush_on_commit,
      uops_12_flush_on_commit, uops_11_flush_on_commit, uops_10_flush_on_commit,
      uops_9_flush_on_commit, uops_8_flush_on_commit, uops_7_flush_on_commit, uops_6_flush_on_commit,
      uops_5_flush_on_commit, uops_4_flush_on_commit, uops_3_flush_on_commit, uops_2_flush_on_commit,
      uops_1_flush_on_commit, uops_0_flush_on_commit
    )
    _GEN_61 <= cat(
      uops_15_ldst_is_rs1, uops_14_ldst_is_rs1, uops_13_ldst_is_rs1, uops_12_ldst_is_rs1,
      uops_11_ldst_is_rs1, uops_10_ldst_is_rs1, uops_9_ldst_is_rs1, uops_8_ldst_is_rs1,
      uops_7_ldst_is_rs1, uops_6_ldst_is_rs1, uops_5_ldst_is_rs1, uops_4_ldst_is_rs1,
      uops_3_ldst_is_rs1, uops_2_ldst_is_rs1, uops_1_ldst_is_rs1, uops_0_ldst_is_rs1
    )
    _GEN_62 <= cat(
      uops_15_ldst, uops_14_ldst, uops_13_ldst, uops_12_ldst, uops_11_ldst, uops_10_ldst, uops_9_ldst,
      uops_8_ldst, uops_7_ldst, uops_6_ldst, uops_5_ldst, uops_4_ldst, uops_3_ldst, uops_2_ldst,
      uops_1_ldst, uops_0_ldst
    )
    _GEN_63 <= cat(
      uops_15_lrs1, uops_14_lrs1, uops_13_lrs1, uops_12_lrs1, uops_11_lrs1, uops_10_lrs1, uops_9_lrs1,
      uops_8_lrs1, uops_7_lrs1, uops_6_lrs1, uops_5_lrs1, uops_4_lrs1, uops_3_lrs1, uops_2_lrs1,
      uops_1_lrs1, uops_0_lrs1
    )
    _GEN_64 <= cat(
      uops_15_lrs2, uops_14_lrs2, uops_13_lrs2, uops_12_lrs2, uops_11_lrs2, uops_10_lrs2, uops_9_lrs2,
      uops_8_lrs2, uops_7_lrs2, uops_6_lrs2, uops_5_lrs2, uops_4_lrs2, uops_3_lrs2, uops_2_lrs2,
      uops_1_lrs2, uops_0_lrs2
    )
    _GEN_65 <= cat(
      uops_15_lrs3, uops_14_lrs3, uops_13_lrs3, uops_12_lrs3, uops_11_lrs3, uops_10_lrs3, uops_9_lrs3,
      uops_8_lrs3, uops_7_lrs3, uops_6_lrs3, uops_5_lrs3, uops_4_lrs3, uops_3_lrs3, uops_2_lrs3,
      uops_1_lrs3, uops_0_lrs3
    )
    _GEN_66 <= cat(
      uops_15_ldst_val, uops_14_ldst_val, uops_13_ldst_val, uops_12_ldst_val, uops_11_ldst_val,
      uops_10_ldst_val, uops_9_ldst_val, uops_8_ldst_val, uops_7_ldst_val, uops_6_ldst_val,
      uops_5_ldst_val, uops_4_ldst_val, uops_3_ldst_val, uops_2_ldst_val, uops_1_ldst_val,
      uops_0_ldst_val
    )
    _GEN_67 <= cat(
      uops_15_dst_rtype, uops_14_dst_rtype, uops_13_dst_rtype, uops_12_dst_rtype, uops_11_dst_rtype,
      uops_10_dst_rtype, uops_9_dst_rtype, uops_8_dst_rtype, uops_7_dst_rtype, uops_6_dst_rtype,
      uops_5_dst_rtype, uops_4_dst_rtype, uops_3_dst_rtype, uops_2_dst_rtype, uops_1_dst_rtype,
      uops_0_dst_rtype
    )
    _GEN_68 <= cat(
      uops_15_lrs1_rtype, uops_14_lrs1_rtype, uops_13_lrs1_rtype, uops_12_lrs1_rtype,
      uops_11_lrs1_rtype, uops_10_lrs1_rtype, uops_9_lrs1_rtype, uops_8_lrs1_rtype, uops_7_lrs1_rtype,
      uops_6_lrs1_rtype, uops_5_lrs1_rtype, uops_4_lrs1_rtype, uops_3_lrs1_rtype, uops_2_lrs1_rtype,
      uops_1_lrs1_rtype, uops_0_lrs1_rtype
    )
    _GEN_69 <= cat(
      uops_15_lrs2_rtype, uops_14_lrs2_rtype, uops_13_lrs2_rtype, uops_12_lrs2_rtype,
      uops_11_lrs2_rtype, uops_10_lrs2_rtype, uops_9_lrs2_rtype, uops_8_lrs2_rtype, uops_7_lrs2_rtype,
      uops_6_lrs2_rtype, uops_5_lrs2_rtype, uops_4_lrs2_rtype, uops_3_lrs2_rtype, uops_2_lrs2_rtype,
      uops_1_lrs2_rtype, uops_0_lrs2_rtype
    )
    _GEN_70 <= cat(
      uops_15_frs3_en, uops_14_frs3_en, uops_13_frs3_en, uops_12_frs3_en, uops_11_frs3_en,
      uops_10_frs3_en, uops_9_frs3_en, uops_8_frs3_en, uops_7_frs3_en, uops_6_frs3_en, uops_5_frs3_en,
      uops_4_frs3_en, uops_3_frs3_en, uops_2_frs3_en, uops_1_frs3_en, uops_0_frs3_en
    )
    _GEN_71 <= cat(
      uops_15_fp_val, uops_14_fp_val, uops_13_fp_val, uops_12_fp_val, uops_11_fp_val, uops_10_fp_val,
      uops_9_fp_val, uops_8_fp_val, uops_7_fp_val, uops_6_fp_val, uops_5_fp_val, uops_4_fp_val,
      uops_3_fp_val, uops_2_fp_val, uops_1_fp_val, uops_0_fp_val
    )
    _GEN_72 <= cat(
      uops_15_fp_single, uops_14_fp_single, uops_13_fp_single, uops_12_fp_single, uops_11_fp_single,
      uops_10_fp_single, uops_9_fp_single, uops_8_fp_single, uops_7_fp_single, uops_6_fp_single,
      uops_5_fp_single, uops_4_fp_single, uops_3_fp_single, uops_2_fp_single, uops_1_fp_single,
      uops_0_fp_single
    )
    _GEN_73 <= cat(
      uops_15_xcpt_pf_if, uops_14_xcpt_pf_if, uops_13_xcpt_pf_if, uops_12_xcpt_pf_if,
      uops_11_xcpt_pf_if, uops_10_xcpt_pf_if, uops_9_xcpt_pf_if, uops_8_xcpt_pf_if, uops_7_xcpt_pf_if,
      uops_6_xcpt_pf_if, uops_5_xcpt_pf_if, uops_4_xcpt_pf_if, uops_3_xcpt_pf_if, uops_2_xcpt_pf_if,
      uops_1_xcpt_pf_if, uops_0_xcpt_pf_if
    )
    _GEN_74 <= cat(
      uops_15_xcpt_ae_if, uops_14_xcpt_ae_if, uops_13_xcpt_ae_if, uops_12_xcpt_ae_if,
      uops_11_xcpt_ae_if, uops_10_xcpt_ae_if, uops_9_xcpt_ae_if, uops_8_xcpt_ae_if, uops_7_xcpt_ae_if,
      uops_6_xcpt_ae_if, uops_5_xcpt_ae_if, uops_4_xcpt_ae_if, uops_3_xcpt_ae_if, uops_2_xcpt_ae_if,
      uops_1_xcpt_ae_if, uops_0_xcpt_ae_if
    )
    _GEN_75 <= cat(
      uops_15_xcpt_ma_if, uops_14_xcpt_ma_if, uops_13_xcpt_ma_if, uops_12_xcpt_ma_if,
      uops_11_xcpt_ma_if, uops_10_xcpt_ma_if, uops_9_xcpt_ma_if, uops_8_xcpt_ma_if, uops_7_xcpt_ma_if,
      uops_6_xcpt_ma_if, uops_5_xcpt_ma_if, uops_4_xcpt_ma_if, uops_3_xcpt_ma_if, uops_2_xcpt_ma_if,
      uops_1_xcpt_ma_if, uops_0_xcpt_ma_if
    )
    _GEN_76 <= cat(
      uops_15_bp_debug_if, uops_14_bp_debug_if, uops_13_bp_debug_if, uops_12_bp_debug_if,
      uops_11_bp_debug_if, uops_10_bp_debug_if, uops_9_bp_debug_if, uops_8_bp_debug_if,
      uops_7_bp_debug_if, uops_6_bp_debug_if, uops_5_bp_debug_if, uops_4_bp_debug_if,
      uops_3_bp_debug_if, uops_2_bp_debug_if, uops_1_bp_debug_if, uops_0_bp_debug_if
    )
    _GEN_77 <= cat(
      uops_15_bp_xcpt_if, uops_14_bp_xcpt_if, uops_13_bp_xcpt_if, uops_12_bp_xcpt_if,
      uops_11_bp_xcpt_if, uops_10_bp_xcpt_if, uops_9_bp_xcpt_if, uops_8_bp_xcpt_if, uops_7_bp_xcpt_if,
      uops_6_bp_xcpt_if, uops_5_bp_xcpt_if, uops_4_bp_xcpt_if, uops_3_bp_xcpt_if, uops_2_bp_xcpt_if,
      uops_1_bp_xcpt_if, uops_0_bp_xcpt_if
    )
    _GEN_78 <= cat(
      uops_15_debug_fsrc, uops_14_debug_fsrc, uops_13_debug_fsrc, uops_12_debug_fsrc,
      uops_11_debug_fsrc, uops_10_debug_fsrc, uops_9_debug_fsrc, uops_8_debug_fsrc, uops_7_debug_fsrc,
      uops_6_debug_fsrc, uops_5_debug_fsrc, uops_4_debug_fsrc, uops_3_debug_fsrc, uops_2_debug_fsrc,
      uops_1_debug_fsrc, uops_0_debug_fsrc
    )
    _GEN_79 <= cat(
      uops_15_debug_tsrc, uops_14_debug_tsrc, uops_13_debug_tsrc, uops_12_debug_tsrc,
      uops_11_debug_tsrc, uops_10_debug_tsrc, uops_9_debug_tsrc, uops_8_debug_tsrc, uops_7_debug_tsrc,
      uops_6_debug_tsrc, uops_5_debug_tsrc, uops_4_debug_tsrc, uops_3_debug_tsrc, uops_2_debug_tsrc,
      uops_1_debug_tsrc, uops_0_debug_tsrc
    )
    do_deq <= ((io_deq_ready | (~_GEN_0)) & (~io_empty_0))
    _GEN_80 <= (enq_ptr_value == lit(0, width: 4))
    _GEN_81 <= (do_enq & _GEN_80)
    _GEN_82 <= (enq_ptr_value == lit(1, width: 4))
    _GEN_83 <= (do_enq & _GEN_82)
    _GEN_84 <= (enq_ptr_value == lit(2, width: 4))
    _GEN_85 <= (do_enq & _GEN_84)
    _GEN_86 <= (enq_ptr_value == lit(3, width: 4))
    _GEN_87 <= (do_enq & _GEN_86)
    _GEN_88 <= (enq_ptr_value == lit(4, width: 4))
    _GEN_89 <= (do_enq & _GEN_88)
    _GEN_90 <= (enq_ptr_value == lit(5, width: 4))
    _GEN_91 <= (do_enq & _GEN_90)
    _GEN_92 <= (enq_ptr_value == lit(6, width: 4))
    _GEN_93 <= (do_enq & _GEN_92)
    _GEN_94 <= (enq_ptr_value == lit(7, width: 4))
    _GEN_95 <= (do_enq & _GEN_94)
    _GEN_96 <= (enq_ptr_value == lit(8, width: 4))
    _GEN_97 <= (do_enq & _GEN_96)
    _GEN_98 <= (enq_ptr_value == lit(9, width: 4))
    _GEN_99 <= (do_enq & _GEN_98)
    _GEN_100 <= (enq_ptr_value == lit(10, width: 4))
    _GEN_101 <= (do_enq & _GEN_100)
    _GEN_102 <= (enq_ptr_value == lit(11, width: 4))
    _GEN_103 <= (do_enq & _GEN_102)
    _GEN_104 <= (enq_ptr_value == lit(12, width: 4))
    _GEN_105 <= (do_enq & _GEN_104)
    _GEN_106 <= (enq_ptr_value == lit(13, width: 4))
    _GEN_107 <= (do_enq & _GEN_106)
    _GEN_108 <= (enq_ptr_value == lit(14, width: 4))
    _GEN_109 <= (do_enq & _GEN_108)
    _GEN_110 <= (do_enq & reduce_and(enq_ptr_value))
    _uops_br_mask_T_1 <= (io_enq_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    io_enq_ready <= (~full)
    _io_deq_valid_17 = (((~io_empty_0) & _GEN_0) & ((io_brupdate_b1_mispredict_mask & out_uop_br_mask) == lit(0, width: 8)))
    io_deq_valid <= (_io_deq_valid_17 & (~(io_flush & out_uop_uses_ldq)))
    io_deq_bits_uop_uopc <= (_GEN_1 >> (deq_ptr_value.resize(8) * lit(7, width: 8)).resize(8))[6..0]
    io_deq_bits_uop_inst <= (_GEN_2 >> (deq_ptr_value.resize(10) * lit(32, width: 10)).resize(10))[31..0]
    io_deq_bits_uop_debug_inst <= (_GEN_3 >> (deq_ptr_value.resize(10) * lit(32, width: 10)).resize(10))[31..0]
    io_deq_bits_uop_is_rvc <= (_GEN_4 >> deq_ptr_value)[0]
    io_deq_bits_uop_debug_pc <= (_GEN_5 >> (deq_ptr_value.resize(11) * lit(40, width: 11)).resize(11))[39..0]
    io_deq_bits_uop_iq_type <= (_GEN_6 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    io_deq_bits_uop_fu_code <= (_GEN_7 >> (deq_ptr_value.resize(9) * lit(10, width: 9)).resize(9))[9..0]
    io_deq_bits_uop_ctrl_br_type <= (_GEN_8 >> (deq_ptr_value.resize(7) * lit(4, width: 7)).resize(7))[3..0]
    io_deq_bits_uop_ctrl_op1_sel <= (_GEN_9 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_ctrl_op2_sel <= (_GEN_10 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    io_deq_bits_uop_ctrl_imm_sel <= (_GEN_11 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    io_deq_bits_uop_ctrl_op_fcn <= (_GEN_12 >> (deq_ptr_value.resize(8) * lit(5, width: 8)).resize(8))[4..0]
    io_deq_bits_uop_ctrl_fcn_dw <= (_GEN_13 >> deq_ptr_value)[0]
    io_deq_bits_uop_ctrl_csr_cmd <= (_GEN_14 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    io_deq_bits_uop_ctrl_is_load <= (_GEN_15 >> deq_ptr_value)[0]
    io_deq_bits_uop_ctrl_is_sta <= (_GEN_16 >> deq_ptr_value)[0]
    io_deq_bits_uop_ctrl_is_std <= (_GEN_17 >> deq_ptr_value)[0]
    io_deq_bits_uop_iw_state <= (_GEN_18 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_iw_p1_poisoned <= (_GEN_19 >> deq_ptr_value)[0]
    io_deq_bits_uop_iw_p2_poisoned <= (_GEN_20 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_br <= (_GEN_21 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_jalr <= (_GEN_22 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_jal <= (_GEN_23 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_sfb <= (_GEN_24 >> deq_ptr_value)[0]
    io_deq_bits_uop_br_mask <= (out_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    io_deq_bits_uop_br_tag <= (_GEN_26 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    io_deq_bits_uop_ftq_idx <= (_GEN_27 >> (deq_ptr_value.resize(7) * lit(4, width: 7)).resize(7))[3..0]
    io_deq_bits_uop_edge_inst <= (_GEN_28 >> deq_ptr_value)[0]
    io_deq_bits_uop_pc_lob <= (_GEN_29 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_taken <= (_GEN_30 >> deq_ptr_value)[0]
    io_deq_bits_uop_imm_packed <= (_GEN_31 >> (deq_ptr_value.resize(10) * lit(20, width: 10)).resize(10))[19..0]
    io_deq_bits_uop_csr_addr <= (_GEN_32 >> (deq_ptr_value.resize(9) * lit(12, width: 9)).resize(9))[11..0]
    io_deq_bits_uop_rob_idx <= (_GEN_33 >> (deq_ptr_value.resize(8) * lit(5, width: 8)).resize(8))[4..0]
    io_deq_bits_uop_ldq_idx <= (_GEN_34 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    io_deq_bits_uop_stq_idx <= (_GEN_35 >> (deq_ptr_value.resize(7) * lit(3, width: 7)).resize(7))[2..0]
    io_deq_bits_uop_rxq_idx <= (_GEN_36 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_pdst <= (_GEN_37 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_prs1 <= (_GEN_38 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_prs2 <= (_GEN_39 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_prs3 <= (_GEN_40 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_ppred <= (_GEN_41 >> (deq_ptr_value.resize(7) * lit(4, width: 7)).resize(7))[3..0]
    io_deq_bits_uop_prs1_busy <= (_GEN_42 >> deq_ptr_value)[0]
    io_deq_bits_uop_prs2_busy <= (_GEN_43 >> deq_ptr_value)[0]
    io_deq_bits_uop_prs3_busy <= (_GEN_44 >> deq_ptr_value)[0]
    io_deq_bits_uop_ppred_busy <= (_GEN_45 >> deq_ptr_value)[0]
    io_deq_bits_uop_stale_pdst <= (_GEN_46 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_exception <= (_GEN_47 >> deq_ptr_value)[0]
    io_deq_bits_uop_exc_cause <= (_GEN_48 >> (deq_ptr_value.resize(11) * lit(64, width: 11)).resize(11))[63..0]
    io_deq_bits_uop_bypassable <= (_GEN_49 >> deq_ptr_value)[0]
    io_deq_bits_uop_mem_cmd <= (_GEN_50 >> (deq_ptr_value.resize(8) * lit(5, width: 8)).resize(8))[4..0]
    io_deq_bits_uop_mem_size <= (_GEN_51 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_mem_signed <= (_GEN_52 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_fence <= (_GEN_53 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_fencei <= (_GEN_54 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_amo <= (_GEN_55 >> deq_ptr_value)[0]
    io_deq_bits_uop_uses_ldq <= out_uop_uses_ldq
    io_deq_bits_uop_uses_stq <= (_GEN_57 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_sys_pc2epc <= (_GEN_58 >> deq_ptr_value)[0]
    io_deq_bits_uop_is_unique <= (_GEN_59 >> deq_ptr_value)[0]
    io_deq_bits_uop_flush_on_commit <= (_GEN_60 >> deq_ptr_value)[0]
    io_deq_bits_uop_ldst_is_rs1 <= (_GEN_61 >> deq_ptr_value)[0]
    io_deq_bits_uop_ldst <= (_GEN_62 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_lrs1 <= (_GEN_63 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_lrs2 <= (_GEN_64 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_lrs3 <= (_GEN_65 >> (deq_ptr_value.resize(8) * lit(6, width: 8)).resize(8))[5..0]
    io_deq_bits_uop_ldst_val <= (_GEN_66 >> deq_ptr_value)[0]
    io_deq_bits_uop_dst_rtype <= (_GEN_67 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_lrs1_rtype <= (_GEN_68 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_lrs2_rtype <= (_GEN_69 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_frs3_en <= (_GEN_70 >> deq_ptr_value)[0]
    io_deq_bits_uop_fp_val <= (_GEN_71 >> deq_ptr_value)[0]
    io_deq_bits_uop_fp_single <= (_GEN_72 >> deq_ptr_value)[0]
    io_deq_bits_uop_xcpt_pf_if <= (_GEN_73 >> deq_ptr_value)[0]
    io_deq_bits_uop_xcpt_ae_if <= (_GEN_74 >> deq_ptr_value)[0]
    io_deq_bits_uop_xcpt_ma_if <= (_GEN_75 >> deq_ptr_value)[0]
    io_deq_bits_uop_bp_debug_if <= (_GEN_76 >> deq_ptr_value)[0]
    io_deq_bits_uop_bp_xcpt_if <= (_GEN_77 >> deq_ptr_value)[0]
    io_deq_bits_uop_debug_fsrc <= (_GEN_78 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_uop_debug_tsrc <= (_GEN_79 >> (deq_ptr_value.resize(6) * lit(2, width: 6)).resize(6))[1..0]
    io_deq_bits_addr <= _ram_ext_R0_data[39..0]
    io_deq_bits_is_hella <= _ram_ext_R0_data[40]
    io_deq_bits_sdq_id <= _ram_ext_R0_data[45..41]
    io_empty <= io_empty_0
    ram_ext_R0_en <= lit(1, width: 1)
    ram_ext_W0_data <= cat(io_enq_bits_sdq_id, io_enq_bits_is_hella, io_enq_bits_addr)
  end
end
