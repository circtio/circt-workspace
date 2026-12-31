# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ALUExeUnit_1.sv:20 (fixed configuration)
class AluExeUnit1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ALUExeUnit_1"
  end

  input :clock
  input :reset
  output :io_fu_types, width: 10
  input :io_req_valid
  input :io_req_bits_uop_uopc, width: 7
  input :io_req_bits_uop_inst, width: 32
  input :io_req_bits_uop_debug_inst, width: 32
  input :io_req_bits_uop_is_rvc
  input :io_req_bits_uop_debug_pc, width: 40
  input :io_req_bits_uop_iq_type, width: 3
  input :io_req_bits_uop_fu_code, width: 10
  input :io_req_bits_uop_ctrl_br_type, width: 4
  input :io_req_bits_uop_ctrl_op1_sel, width: 2
  input :io_req_bits_uop_ctrl_op2_sel, width: 3
  input :io_req_bits_uop_ctrl_imm_sel, width: 3
  input :io_req_bits_uop_ctrl_op_fcn, width: 5
  input :io_req_bits_uop_ctrl_fcn_dw
  input :io_req_bits_uop_ctrl_csr_cmd, width: 3
  input :io_req_bits_uop_ctrl_is_load
  input :io_req_bits_uop_ctrl_is_sta
  input :io_req_bits_uop_ctrl_is_std
  input :io_req_bits_uop_iw_state, width: 2
  input :io_req_bits_uop_is_br
  input :io_req_bits_uop_is_jalr
  input :io_req_bits_uop_is_jal
  input :io_req_bits_uop_is_sfb
  input :io_req_bits_uop_br_mask, width: 8
  input :io_req_bits_uop_br_tag, width: 3
  input :io_req_bits_uop_ftq_idx, width: 4
  input :io_req_bits_uop_edge_inst
  input :io_req_bits_uop_pc_lob, width: 6
  input :io_req_bits_uop_taken
  input :io_req_bits_uop_imm_packed, width: 20
  input :io_req_bits_uop_csr_addr, width: 12
  input :io_req_bits_uop_rob_idx, width: 5
  input :io_req_bits_uop_ldq_idx, width: 3
  input :io_req_bits_uop_stq_idx, width: 3
  input :io_req_bits_uop_rxq_idx, width: 2
  input :io_req_bits_uop_pdst, width: 6
  input :io_req_bits_uop_prs1, width: 6
  input :io_req_bits_uop_prs2, width: 6
  input :io_req_bits_uop_prs3, width: 6
  input :io_req_bits_uop_ppred, width: 4
  input :io_req_bits_uop_prs1_busy
  input :io_req_bits_uop_prs2_busy
  input :io_req_bits_uop_prs3_busy
  input :io_req_bits_uop_ppred_busy
  input :io_req_bits_uop_stale_pdst, width: 6
  input :io_req_bits_uop_exception
  input :io_req_bits_uop_exc_cause, width: 64
  input :io_req_bits_uop_bypassable
  input :io_req_bits_uop_mem_cmd, width: 5
  input :io_req_bits_uop_mem_size, width: 2
  input :io_req_bits_uop_mem_signed
  input :io_req_bits_uop_is_fence
  input :io_req_bits_uop_is_fencei
  input :io_req_bits_uop_is_amo
  input :io_req_bits_uop_uses_ldq
  input :io_req_bits_uop_uses_stq
  input :io_req_bits_uop_is_sys_pc2epc
  input :io_req_bits_uop_is_unique
  input :io_req_bits_uop_flush_on_commit
  input :io_req_bits_uop_ldst_is_rs1
  input :io_req_bits_uop_ldst, width: 6
  input :io_req_bits_uop_lrs1, width: 6
  input :io_req_bits_uop_lrs2, width: 6
  input :io_req_bits_uop_lrs3, width: 6
  input :io_req_bits_uop_ldst_val
  input :io_req_bits_uop_dst_rtype, width: 2
  input :io_req_bits_uop_lrs1_rtype, width: 2
  input :io_req_bits_uop_lrs2_rtype, width: 2
  input :io_req_bits_uop_frs3_en
  input :io_req_bits_uop_fp_val
  input :io_req_bits_uop_fp_single
  input :io_req_bits_uop_xcpt_pf_if
  input :io_req_bits_uop_xcpt_ae_if
  input :io_req_bits_uop_xcpt_ma_if
  input :io_req_bits_uop_bp_debug_if
  input :io_req_bits_uop_bp_xcpt_if
  input :io_req_bits_uop_debug_fsrc, width: 2
  input :io_req_bits_uop_debug_tsrc, width: 2
  input :io_req_bits_rs1_data, width: 65
  input :io_req_bits_rs2_data, width: 65
  input :io_req_bits_kill
  output :io_iresp_valid
  output :io_iresp_bits_uop_ctrl_csr_cmd, width: 3
  output :io_iresp_bits_uop_csr_addr, width: 12
  output :io_iresp_bits_uop_rob_idx, width: 5
  output :io_iresp_bits_uop_pdst, width: 6
  output :io_iresp_bits_uop_bypassable
  output :io_iresp_bits_uop_is_amo
  output :io_iresp_bits_uop_uses_stq
  output :io_iresp_bits_uop_dst_rtype, width: 2
  output :io_iresp_bits_data, width: 65
  input :io_ll_fresp_ready
  output :io_ll_fresp_valid
  output :io_ll_fresp_bits_uop_uopc, width: 7
  output :io_ll_fresp_bits_uop_br_mask, width: 8
  output :io_ll_fresp_bits_uop_rob_idx, width: 5
  output :io_ll_fresp_bits_uop_stq_idx, width: 3
  output :io_ll_fresp_bits_uop_pdst, width: 6
  output :io_ll_fresp_bits_uop_is_amo
  output :io_ll_fresp_bits_uop_uses_stq
  output :io_ll_fresp_bits_uop_dst_rtype, width: 2
  output :io_ll_fresp_bits_uop_fp_val
  output :io_ll_fresp_bits_data, width: 65
  output :io_ll_fresp_bits_predicated
  output :io_ll_fresp_bits_fflags_valid
  output :io_ll_fresp_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_ll_fresp_bits_fflags_bits_flags, width: 5
  output :io_bypass_0_valid
  output :io_bypass_0_bits_uop_pdst, width: 6
  output :io_bypass_0_bits_uop_dst_rtype, width: 2
  output :io_bypass_0_bits_data, width: 65
  output :io_bypass_1_valid
  output :io_bypass_1_bits_uop_pdst, width: 6
  output :io_bypass_1_bits_uop_dst_rtype, width: 2
  output :io_bypass_1_bits_data, width: 65
  output :io_bypass_2_valid
  output :io_bypass_2_bits_uop_pdst, width: 6
  output :io_bypass_2_bits_uop_dst_rtype, width: 2
  output :io_bypass_2_bits_data, width: 65
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  output :io_brinfo_uop_is_rvc
  output :io_brinfo_uop_br_mask, width: 8
  output :io_brinfo_uop_br_tag, width: 3
  output :io_brinfo_uop_ftq_idx, width: 4
  output :io_brinfo_uop_edge_inst
  output :io_brinfo_uop_pc_lob, width: 6
  output :io_brinfo_uop_rob_idx, width: 5
  output :io_brinfo_uop_ldq_idx, width: 3
  output :io_brinfo_uop_stq_idx, width: 3
  output :io_brinfo_valid
  output :io_brinfo_mispredict
  output :io_brinfo_taken
  output :io_brinfo_cfi_type, width: 3
  output :io_brinfo_pc_sel, width: 2
  output :io_brinfo_jalr_target, width: 40
  output :io_brinfo_target_offset, width: 21
  input :io_get_ftq_pc_entry_cfi_idx_valid
  input :io_get_ftq_pc_entry_cfi_idx_bits, width: 2
  input :io_get_ftq_pc_entry_start_bank
  input :io_get_ftq_pc_pc, width: 40
  input :io_get_ftq_pc_next_val
  input :io_get_ftq_pc_next_pc, width: 40
  input :io_fcsr_rm, width: 3

  wire :div_busy
  wire :_DivUnit_io_req_ready
  wire :_DivUnit_io_resp_valid
  wire :_DivUnit_io_resp_bits_uop_rob_idx, width: 5
  wire :_DivUnit_io_resp_bits_uop_pdst, width: 6
  wire :_DivUnit_io_resp_bits_uop_bypassable
  wire :_DivUnit_io_resp_bits_uop_is_amo
  wire :_DivUnit_io_resp_bits_uop_uses_stq
  wire :_DivUnit_io_resp_bits_uop_dst_rtype, width: 2
  wire :_DivUnit_io_resp_bits_data, width: 64
  wire :_queue_io_enq_ready
  wire :_queue_io_empty
  wire :_IntToFPUnit_io_resp_valid
  wire :_IntToFPUnit_io_resp_bits_uop_uopc, width: 7
  wire :_IntToFPUnit_io_resp_bits_uop_inst, width: 32
  wire :_IntToFPUnit_io_resp_bits_uop_debug_inst, width: 32
  wire :_IntToFPUnit_io_resp_bits_uop_is_rvc
  wire :_IntToFPUnit_io_resp_bits_uop_debug_pc, width: 40
  wire :_IntToFPUnit_io_resp_bits_uop_iq_type, width: 3
  wire :_IntToFPUnit_io_resp_bits_uop_fu_code, width: 10
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_br_type, width: 4
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_op1_sel, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_op2_sel, width: 3
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_imm_sel, width: 3
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_op_fcn, width: 5
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_fcn_dw
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_csr_cmd, width: 3
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_is_load
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_is_sta
  wire :_IntToFPUnit_io_resp_bits_uop_ctrl_is_std
  wire :_IntToFPUnit_io_resp_bits_uop_iw_state, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_iw_p1_poisoned
  wire :_IntToFPUnit_io_resp_bits_uop_iw_p2_poisoned
  wire :_IntToFPUnit_io_resp_bits_uop_is_br
  wire :_IntToFPUnit_io_resp_bits_uop_is_jalr
  wire :_IntToFPUnit_io_resp_bits_uop_is_jal
  wire :_IntToFPUnit_io_resp_bits_uop_is_sfb
  wire :_IntToFPUnit_io_resp_bits_uop_br_mask, width: 8
  wire :_IntToFPUnit_io_resp_bits_uop_br_tag, width: 3
  wire :_IntToFPUnit_io_resp_bits_uop_ftq_idx, width: 4
  wire :_IntToFPUnit_io_resp_bits_uop_edge_inst
  wire :_IntToFPUnit_io_resp_bits_uop_pc_lob, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_taken
  wire :_IntToFPUnit_io_resp_bits_uop_imm_packed, width: 20
  wire :_IntToFPUnit_io_resp_bits_uop_csr_addr, width: 12
  wire :_IntToFPUnit_io_resp_bits_uop_rob_idx, width: 5
  wire :_IntToFPUnit_io_resp_bits_uop_ldq_idx, width: 3
  wire :_IntToFPUnit_io_resp_bits_uop_stq_idx, width: 3
  wire :_IntToFPUnit_io_resp_bits_uop_rxq_idx, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_pdst, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_prs1, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_prs2, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_prs3, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_ppred, width: 4
  wire :_IntToFPUnit_io_resp_bits_uop_prs1_busy
  wire :_IntToFPUnit_io_resp_bits_uop_prs2_busy
  wire :_IntToFPUnit_io_resp_bits_uop_prs3_busy
  wire :_IntToFPUnit_io_resp_bits_uop_ppred_busy
  wire :_IntToFPUnit_io_resp_bits_uop_stale_pdst, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_exception
  wire :_IntToFPUnit_io_resp_bits_uop_exc_cause, width: 64
  wire :_IntToFPUnit_io_resp_bits_uop_bypassable
  wire :_IntToFPUnit_io_resp_bits_uop_mem_cmd, width: 5
  wire :_IntToFPUnit_io_resp_bits_uop_mem_size, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_mem_signed
  wire :_IntToFPUnit_io_resp_bits_uop_is_fence
  wire :_IntToFPUnit_io_resp_bits_uop_is_fencei
  wire :_IntToFPUnit_io_resp_bits_uop_is_amo
  wire :_IntToFPUnit_io_resp_bits_uop_uses_ldq
  wire :_IntToFPUnit_io_resp_bits_uop_uses_stq
  wire :_IntToFPUnit_io_resp_bits_uop_is_sys_pc2epc
  wire :_IntToFPUnit_io_resp_bits_uop_is_unique
  wire :_IntToFPUnit_io_resp_bits_uop_flush_on_commit
  wire :_IntToFPUnit_io_resp_bits_uop_ldst_is_rs1
  wire :_IntToFPUnit_io_resp_bits_uop_ldst, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_lrs1, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_lrs2, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_lrs3, width: 6
  wire :_IntToFPUnit_io_resp_bits_uop_ldst_val
  wire :_IntToFPUnit_io_resp_bits_uop_dst_rtype, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_lrs1_rtype, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_lrs2_rtype, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_frs3_en
  wire :_IntToFPUnit_io_resp_bits_uop_fp_val
  wire :_IntToFPUnit_io_resp_bits_uop_fp_single
  wire :_IntToFPUnit_io_resp_bits_uop_xcpt_pf_if
  wire :_IntToFPUnit_io_resp_bits_uop_xcpt_ae_if
  wire :_IntToFPUnit_io_resp_bits_uop_xcpt_ma_if
  wire :_IntToFPUnit_io_resp_bits_uop_bp_debug_if
  wire :_IntToFPUnit_io_resp_bits_uop_bp_xcpt_if
  wire :_IntToFPUnit_io_resp_bits_uop_debug_fsrc, width: 2
  wire :_IntToFPUnit_io_resp_bits_uop_debug_tsrc, width: 2
  wire :_IntToFPUnit_io_resp_bits_data, width: 65
  wire :_IntToFPUnit_io_resp_bits_fflags_valid
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uopc, width: 7
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_inst, width: 32
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_inst, width: 32
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_rvc
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_pc, width: 40
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iq_type, width: 3
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fu_code, width: 10
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_br_type, width: 4
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op1_sel, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op2_sel, width: 3
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_imm_sel, width: 3
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op_fcn, width: 5
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_fcn_dw
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_csr_cmd, width: 3
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_load
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_sta
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_std
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_state, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_p1_poisoned
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_p2_poisoned
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_br
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_jalr
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_jal
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_sfb
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_br_mask, width: 8
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_br_tag, width: 3
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ftq_idx, width: 4
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_edge_inst
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_pc_lob, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_taken
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_imm_packed, width: 20
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_csr_addr, width: 12
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldq_idx, width: 3
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_stq_idx, width: 3
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_rxq_idx, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_pdst, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs1, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs2, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs3, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ppred, width: 4
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs1_busy
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs2_busy
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs3_busy
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ppred_busy
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_stale_pdst, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_exception
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_exc_cause, width: 64
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bypassable
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_cmd, width: 5
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_size, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_signed
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_fence
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_fencei
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_amo
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uses_ldq
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uses_stq
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_sys_pc2epc
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_unique
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_flush_on_commit
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst_is_rs1
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs1, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs2, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs3, width: 6
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst_val
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_dst_rtype, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs1_rtype, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs2_rtype, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_frs3_en
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fp_val
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fp_single
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_pf_if
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_ae_if
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_ma_if
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bp_debug_if
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bp_xcpt_if
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_fsrc, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_tsrc, width: 2
  wire :_IntToFPUnit_io_resp_bits_fflags_bits_flags, width: 5
  wire :_PipelinedMulUnit_io_resp_valid
  wire :_PipelinedMulUnit_io_resp_bits_uop_rob_idx, width: 5
  wire :_PipelinedMulUnit_io_resp_bits_uop_pdst, width: 6
  wire :_PipelinedMulUnit_io_resp_bits_uop_bypassable
  wire :_PipelinedMulUnit_io_resp_bits_uop_is_amo
  wire :_PipelinedMulUnit_io_resp_bits_uop_uses_stq
  wire :_PipelinedMulUnit_io_resp_bits_uop_dst_rtype, width: 2
  wire :_PipelinedMulUnit_io_resp_bits_data, width: 64
  wire :_ALUUnit_io_resp_valid
  wire :_ALUUnit_io_resp_bits_uop_imm_packed, width: 20
  wire :_ALUUnit_io_resp_bits_uop_rob_idx, width: 5
  wire :_ALUUnit_io_resp_bits_uop_pdst, width: 6
  wire :_ALUUnit_io_resp_bits_uop_bypassable
  wire :_ALUUnit_io_resp_bits_uop_is_amo
  wire :_ALUUnit_io_resp_bits_uop_uses_stq
  wire :_ALUUnit_io_resp_bits_uop_dst_rtype, width: 2
  wire :_ALUUnit_io_resp_bits_data, width: 64
  wire :_ALUUnit_io_bypass_0_bits_data, width: 64
  wire :_ALUUnit_io_bypass_1_bits_data, width: 64
  wire :_ALUUnit_io_bypass_2_bits_data, width: 64
  wire :_io_iresp_valid_T
  wire :ALUUnit_io_req_valid
  wire :ALUUnit_io_req_bits_rs1_data, width: 64
  wire :ALUUnit_io_req_bits_rs2_data, width: 64
  wire :PipelinedMulUnit_io_req_valid
  wire :PipelinedMulUnit_io_req_bits_rs1_data, width: 64
  wire :PipelinedMulUnit_io_req_bits_rs2_data, width: 64
  wire :IntToFPUnit_io_req_valid
  wire :DivUnit_io_req_valid
  wire :DivUnit_io_req_bits_rs1_data, width: 64
  wire :DivUnit_io_req_bits_rs2_data, width: 64
  wire :DivUnit_io_resp_ready

  instance :ALUUnit, AluUnit
  port :clock => [:ALUUnit, :clock]
  port :reset => [:ALUUnit, :reset]
  port :ALUUnit_io_req_valid => [:ALUUnit, :io_req_valid]
  port :io_req_bits_uop_uopc => [:ALUUnit, :io_req_bits_uop_uopc]
  port :io_req_bits_uop_is_rvc => [:ALUUnit, :io_req_bits_uop_is_rvc]
  port :io_req_bits_uop_ctrl_br_type => [:ALUUnit, :io_req_bits_uop_ctrl_br_type]
  port :io_req_bits_uop_ctrl_op1_sel => [:ALUUnit, :io_req_bits_uop_ctrl_op1_sel]
  port :io_req_bits_uop_ctrl_op2_sel => [:ALUUnit, :io_req_bits_uop_ctrl_op2_sel]
  port :io_req_bits_uop_ctrl_imm_sel => [:ALUUnit, :io_req_bits_uop_ctrl_imm_sel]
  port :io_req_bits_uop_ctrl_op_fcn => [:ALUUnit, :io_req_bits_uop_ctrl_op_fcn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:ALUUnit, :io_req_bits_uop_ctrl_fcn_dw]
  port :io_req_bits_uop_ctrl_csr_cmd => [:ALUUnit, :io_req_bits_uop_ctrl_csr_cmd]
  port :io_req_bits_uop_is_br => [:ALUUnit, :io_req_bits_uop_is_br]
  port :io_req_bits_uop_is_jalr => [:ALUUnit, :io_req_bits_uop_is_jalr]
  port :io_req_bits_uop_is_jal => [:ALUUnit, :io_req_bits_uop_is_jal]
  port :io_req_bits_uop_is_sfb => [:ALUUnit, :io_req_bits_uop_is_sfb]
  port :io_req_bits_uop_br_mask => [:ALUUnit, :io_req_bits_uop_br_mask]
  port :io_req_bits_uop_br_tag => [:ALUUnit, :io_req_bits_uop_br_tag]
  port :io_req_bits_uop_ftq_idx => [:ALUUnit, :io_req_bits_uop_ftq_idx]
  port :io_req_bits_uop_edge_inst => [:ALUUnit, :io_req_bits_uop_edge_inst]
  port :io_req_bits_uop_pc_lob => [:ALUUnit, :io_req_bits_uop_pc_lob]
  port :io_req_bits_uop_taken => [:ALUUnit, :io_req_bits_uop_taken]
  port :io_req_bits_uop_imm_packed => [:ALUUnit, :io_req_bits_uop_imm_packed]
  port :io_req_bits_uop_rob_idx => [:ALUUnit, :io_req_bits_uop_rob_idx]
  port :io_req_bits_uop_ldq_idx => [:ALUUnit, :io_req_bits_uop_ldq_idx]
  port :io_req_bits_uop_stq_idx => [:ALUUnit, :io_req_bits_uop_stq_idx]
  port :io_req_bits_uop_pdst => [:ALUUnit, :io_req_bits_uop_pdst]
  port :io_req_bits_uop_prs1 => [:ALUUnit, :io_req_bits_uop_prs1]
  port :io_req_bits_uop_bypassable => [:ALUUnit, :io_req_bits_uop_bypassable]
  port :io_req_bits_uop_is_amo => [:ALUUnit, :io_req_bits_uop_is_amo]
  port :io_req_bits_uop_uses_stq => [:ALUUnit, :io_req_bits_uop_uses_stq]
  port :io_req_bits_uop_dst_rtype => [:ALUUnit, :io_req_bits_uop_dst_rtype]
  port :ALUUnit_io_req_bits_rs1_data => [:ALUUnit, :io_req_bits_rs1_data]
  port :ALUUnit_io_req_bits_rs2_data => [:ALUUnit, :io_req_bits_rs2_data]
  port :io_req_bits_kill => [:ALUUnit, :io_req_bits_kill]
  port [:ALUUnit, :io_resp_valid] => :_ALUUnit_io_resp_valid
  port [:ALUUnit, :io_resp_bits_uop_ctrl_csr_cmd] => :io_iresp_bits_uop_ctrl_csr_cmd
  port [:ALUUnit, :io_resp_bits_uop_imm_packed] => :_ALUUnit_io_resp_bits_uop_imm_packed
  port [:ALUUnit, :io_resp_bits_uop_rob_idx] => :_ALUUnit_io_resp_bits_uop_rob_idx
  port [:ALUUnit, :io_resp_bits_uop_pdst] => :_ALUUnit_io_resp_bits_uop_pdst
  port [:ALUUnit, :io_resp_bits_uop_bypassable] => :_ALUUnit_io_resp_bits_uop_bypassable
  port [:ALUUnit, :io_resp_bits_uop_is_amo] => :_ALUUnit_io_resp_bits_uop_is_amo
  port [:ALUUnit, :io_resp_bits_uop_uses_stq] => :_ALUUnit_io_resp_bits_uop_uses_stq
  port [:ALUUnit, :io_resp_bits_uop_dst_rtype] => :_ALUUnit_io_resp_bits_uop_dst_rtype
  port [:ALUUnit, :io_resp_bits_data] => :_ALUUnit_io_resp_bits_data
  port :io_brupdate_b1_resolve_mask => [:ALUUnit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:ALUUnit, :io_brupdate_b1_mispredict_mask]
  port [:ALUUnit, :io_bypass_0_valid] => :io_bypass_0_valid
  port [:ALUUnit, :io_bypass_0_bits_uop_pdst] => :io_bypass_0_bits_uop_pdst
  port [:ALUUnit, :io_bypass_0_bits_uop_dst_rtype] => :io_bypass_0_bits_uop_dst_rtype
  port [:ALUUnit, :io_bypass_0_bits_data] => :_ALUUnit_io_bypass_0_bits_data
  port [:ALUUnit, :io_bypass_1_valid] => :io_bypass_1_valid
  port [:ALUUnit, :io_bypass_1_bits_uop_pdst] => :io_bypass_1_bits_uop_pdst
  port [:ALUUnit, :io_bypass_1_bits_uop_dst_rtype] => :io_bypass_1_bits_uop_dst_rtype
  port [:ALUUnit, :io_bypass_1_bits_data] => :_ALUUnit_io_bypass_1_bits_data
  port [:ALUUnit, :io_bypass_2_valid] => :io_bypass_2_valid
  port [:ALUUnit, :io_bypass_2_bits_uop_pdst] => :io_bypass_2_bits_uop_pdst
  port [:ALUUnit, :io_bypass_2_bits_uop_dst_rtype] => :io_bypass_2_bits_uop_dst_rtype
  port [:ALUUnit, :io_bypass_2_bits_data] => :_ALUUnit_io_bypass_2_bits_data
  port [:ALUUnit, :io_brinfo_uop_is_rvc] => :io_brinfo_uop_is_rvc
  port [:ALUUnit, :io_brinfo_uop_br_mask] => :io_brinfo_uop_br_mask
  port [:ALUUnit, :io_brinfo_uop_br_tag] => :io_brinfo_uop_br_tag
  port [:ALUUnit, :io_brinfo_uop_ftq_idx] => :io_brinfo_uop_ftq_idx
  port [:ALUUnit, :io_brinfo_uop_edge_inst] => :io_brinfo_uop_edge_inst
  port [:ALUUnit, :io_brinfo_uop_pc_lob] => :io_brinfo_uop_pc_lob
  port [:ALUUnit, :io_brinfo_uop_rob_idx] => :io_brinfo_uop_rob_idx
  port [:ALUUnit, :io_brinfo_uop_ldq_idx] => :io_brinfo_uop_ldq_idx
  port [:ALUUnit, :io_brinfo_uop_stq_idx] => :io_brinfo_uop_stq_idx
  port [:ALUUnit, :io_brinfo_valid] => :io_brinfo_valid
  port [:ALUUnit, :io_brinfo_mispredict] => :io_brinfo_mispredict
  port [:ALUUnit, :io_brinfo_taken] => :io_brinfo_taken
  port [:ALUUnit, :io_brinfo_cfi_type] => :io_brinfo_cfi_type
  port [:ALUUnit, :io_brinfo_pc_sel] => :io_brinfo_pc_sel
  port [:ALUUnit, :io_brinfo_jalr_target] => :io_brinfo_jalr_target
  port [:ALUUnit, :io_brinfo_target_offset] => :io_brinfo_target_offset
  port :io_get_ftq_pc_entry_cfi_idx_valid => [:ALUUnit, :io_get_ftq_pc_entry_cfi_idx_valid]
  port :io_get_ftq_pc_entry_cfi_idx_bits => [:ALUUnit, :io_get_ftq_pc_entry_cfi_idx_bits]
  port :io_get_ftq_pc_entry_start_bank => [:ALUUnit, :io_get_ftq_pc_entry_start_bank]
  port :io_get_ftq_pc_pc => [:ALUUnit, :io_get_ftq_pc_pc]
  port :io_get_ftq_pc_next_val => [:ALUUnit, :io_get_ftq_pc_next_val]
  port :io_get_ftq_pc_next_pc => [:ALUUnit, :io_get_ftq_pc_next_pc]

  instance :PipelinedMulUnit, PipelinedMulUnit
  port :clock => [:PipelinedMulUnit, :clock]
  port :reset => [:PipelinedMulUnit, :reset]
  port :PipelinedMulUnit_io_req_valid => [:PipelinedMulUnit, :io_req_valid]
  port :io_req_bits_uop_ctrl_op_fcn => [:PipelinedMulUnit, :io_req_bits_uop_ctrl_op_fcn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:PipelinedMulUnit, :io_req_bits_uop_ctrl_fcn_dw]
  port :io_req_bits_uop_br_mask => [:PipelinedMulUnit, :io_req_bits_uop_br_mask]
  port :io_req_bits_uop_rob_idx => [:PipelinedMulUnit, :io_req_bits_uop_rob_idx]
  port :io_req_bits_uop_pdst => [:PipelinedMulUnit, :io_req_bits_uop_pdst]
  port :io_req_bits_uop_bypassable => [:PipelinedMulUnit, :io_req_bits_uop_bypassable]
  port :io_req_bits_uop_is_amo => [:PipelinedMulUnit, :io_req_bits_uop_is_amo]
  port :io_req_bits_uop_uses_stq => [:PipelinedMulUnit, :io_req_bits_uop_uses_stq]
  port :io_req_bits_uop_dst_rtype => [:PipelinedMulUnit, :io_req_bits_uop_dst_rtype]
  port :PipelinedMulUnit_io_req_bits_rs1_data => [:PipelinedMulUnit, :io_req_bits_rs1_data]
  port :PipelinedMulUnit_io_req_bits_rs2_data => [:PipelinedMulUnit, :io_req_bits_rs2_data]
  port :io_req_bits_kill => [:PipelinedMulUnit, :io_req_bits_kill]
  port [:PipelinedMulUnit, :io_resp_valid] => :_PipelinedMulUnit_io_resp_valid
  port [:PipelinedMulUnit, :io_resp_bits_uop_rob_idx] => :_PipelinedMulUnit_io_resp_bits_uop_rob_idx
  port [:PipelinedMulUnit, :io_resp_bits_uop_pdst] => :_PipelinedMulUnit_io_resp_bits_uop_pdst
  port [:PipelinedMulUnit, :io_resp_bits_uop_bypassable] => :_PipelinedMulUnit_io_resp_bits_uop_bypassable
  port [:PipelinedMulUnit, :io_resp_bits_uop_is_amo] => :_PipelinedMulUnit_io_resp_bits_uop_is_amo
  port [:PipelinedMulUnit, :io_resp_bits_uop_uses_stq] => :_PipelinedMulUnit_io_resp_bits_uop_uses_stq
  port [:PipelinedMulUnit, :io_resp_bits_uop_dst_rtype] => :_PipelinedMulUnit_io_resp_bits_uop_dst_rtype
  port [:PipelinedMulUnit, :io_resp_bits_data] => :_PipelinedMulUnit_io_resp_bits_data
  port :io_brupdate_b1_resolve_mask => [:PipelinedMulUnit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:PipelinedMulUnit, :io_brupdate_b1_mispredict_mask]

  instance :IntToFPUnit, IntToFpUnit
  port :clock => [:IntToFPUnit, :clock]
  port :reset => [:IntToFPUnit, :reset]
  port :IntToFPUnit_io_req_valid => [:IntToFPUnit, :io_req_valid]
  port :io_req_bits_uop_uopc => [:IntToFPUnit, :io_req_bits_uop_uopc]
  port :io_req_bits_uop_inst => [:IntToFPUnit, :io_req_bits_uop_inst]
  port :io_req_bits_uop_debug_inst => [:IntToFPUnit, :io_req_bits_uop_debug_inst]
  port :io_req_bits_uop_is_rvc => [:IntToFPUnit, :io_req_bits_uop_is_rvc]
  port :io_req_bits_uop_debug_pc => [:IntToFPUnit, :io_req_bits_uop_debug_pc]
  port :io_req_bits_uop_iq_type => [:IntToFPUnit, :io_req_bits_uop_iq_type]
  port :io_req_bits_uop_fu_code => [:IntToFPUnit, :io_req_bits_uop_fu_code]
  port :io_req_bits_uop_ctrl_br_type => [:IntToFPUnit, :io_req_bits_uop_ctrl_br_type]
  port :io_req_bits_uop_ctrl_op1_sel => [:IntToFPUnit, :io_req_bits_uop_ctrl_op1_sel]
  port :io_req_bits_uop_ctrl_op2_sel => [:IntToFPUnit, :io_req_bits_uop_ctrl_op2_sel]
  port :io_req_bits_uop_ctrl_imm_sel => [:IntToFPUnit, :io_req_bits_uop_ctrl_imm_sel]
  port :io_req_bits_uop_ctrl_op_fcn => [:IntToFPUnit, :io_req_bits_uop_ctrl_op_fcn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:IntToFPUnit, :io_req_bits_uop_ctrl_fcn_dw]
  port :io_req_bits_uop_ctrl_csr_cmd => [:IntToFPUnit, :io_req_bits_uop_ctrl_csr_cmd]
  port :io_req_bits_uop_ctrl_is_load => [:IntToFPUnit, :io_req_bits_uop_ctrl_is_load]
  port :io_req_bits_uop_ctrl_is_sta => [:IntToFPUnit, :io_req_bits_uop_ctrl_is_sta]
  port :io_req_bits_uop_ctrl_is_std => [:IntToFPUnit, :io_req_bits_uop_ctrl_is_std]
  port :io_req_bits_uop_iw_state => [:IntToFPUnit, :io_req_bits_uop_iw_state]
  port :io_req_bits_uop_is_br => [:IntToFPUnit, :io_req_bits_uop_is_br]
  port :io_req_bits_uop_is_jalr => [:IntToFPUnit, :io_req_bits_uop_is_jalr]
  port :io_req_bits_uop_is_jal => [:IntToFPUnit, :io_req_bits_uop_is_jal]
  port :io_req_bits_uop_is_sfb => [:IntToFPUnit, :io_req_bits_uop_is_sfb]
  port :io_req_bits_uop_br_mask => [:IntToFPUnit, :io_req_bits_uop_br_mask]
  port :io_req_bits_uop_br_tag => [:IntToFPUnit, :io_req_bits_uop_br_tag]
  port :io_req_bits_uop_ftq_idx => [:IntToFPUnit, :io_req_bits_uop_ftq_idx]
  port :io_req_bits_uop_edge_inst => [:IntToFPUnit, :io_req_bits_uop_edge_inst]
  port :io_req_bits_uop_pc_lob => [:IntToFPUnit, :io_req_bits_uop_pc_lob]
  port :io_req_bits_uop_taken => [:IntToFPUnit, :io_req_bits_uop_taken]
  port :io_req_bits_uop_imm_packed => [:IntToFPUnit, :io_req_bits_uop_imm_packed]
  port :io_req_bits_uop_csr_addr => [:IntToFPUnit, :io_req_bits_uop_csr_addr]
  port :io_req_bits_uop_rob_idx => [:IntToFPUnit, :io_req_bits_uop_rob_idx]
  port :io_req_bits_uop_ldq_idx => [:IntToFPUnit, :io_req_bits_uop_ldq_idx]
  port :io_req_bits_uop_stq_idx => [:IntToFPUnit, :io_req_bits_uop_stq_idx]
  port :io_req_bits_uop_rxq_idx => [:IntToFPUnit, :io_req_bits_uop_rxq_idx]
  port :io_req_bits_uop_pdst => [:IntToFPUnit, :io_req_bits_uop_pdst]
  port :io_req_bits_uop_prs1 => [:IntToFPUnit, :io_req_bits_uop_prs1]
  port :io_req_bits_uop_prs2 => [:IntToFPUnit, :io_req_bits_uop_prs2]
  port :io_req_bits_uop_prs3 => [:IntToFPUnit, :io_req_bits_uop_prs3]
  port :io_req_bits_uop_ppred => [:IntToFPUnit, :io_req_bits_uop_ppred]
  port :io_req_bits_uop_prs1_busy => [:IntToFPUnit, :io_req_bits_uop_prs1_busy]
  port :io_req_bits_uop_prs2_busy => [:IntToFPUnit, :io_req_bits_uop_prs2_busy]
  port :io_req_bits_uop_prs3_busy => [:IntToFPUnit, :io_req_bits_uop_prs3_busy]
  port :io_req_bits_uop_ppred_busy => [:IntToFPUnit, :io_req_bits_uop_ppred_busy]
  port :io_req_bits_uop_stale_pdst => [:IntToFPUnit, :io_req_bits_uop_stale_pdst]
  port :io_req_bits_uop_exception => [:IntToFPUnit, :io_req_bits_uop_exception]
  port :io_req_bits_uop_exc_cause => [:IntToFPUnit, :io_req_bits_uop_exc_cause]
  port :io_req_bits_uop_bypassable => [:IntToFPUnit, :io_req_bits_uop_bypassable]
  port :io_req_bits_uop_mem_cmd => [:IntToFPUnit, :io_req_bits_uop_mem_cmd]
  port :io_req_bits_uop_mem_size => [:IntToFPUnit, :io_req_bits_uop_mem_size]
  port :io_req_bits_uop_mem_signed => [:IntToFPUnit, :io_req_bits_uop_mem_signed]
  port :io_req_bits_uop_is_fence => [:IntToFPUnit, :io_req_bits_uop_is_fence]
  port :io_req_bits_uop_is_fencei => [:IntToFPUnit, :io_req_bits_uop_is_fencei]
  port :io_req_bits_uop_is_amo => [:IntToFPUnit, :io_req_bits_uop_is_amo]
  port :io_req_bits_uop_uses_ldq => [:IntToFPUnit, :io_req_bits_uop_uses_ldq]
  port :io_req_bits_uop_uses_stq => [:IntToFPUnit, :io_req_bits_uop_uses_stq]
  port :io_req_bits_uop_is_sys_pc2epc => [:IntToFPUnit, :io_req_bits_uop_is_sys_pc2epc]
  port :io_req_bits_uop_is_unique => [:IntToFPUnit, :io_req_bits_uop_is_unique]
  port :io_req_bits_uop_flush_on_commit => [:IntToFPUnit, :io_req_bits_uop_flush_on_commit]
  port :io_req_bits_uop_ldst_is_rs1 => [:IntToFPUnit, :io_req_bits_uop_ldst_is_rs1]
  port :io_req_bits_uop_ldst => [:IntToFPUnit, :io_req_bits_uop_ldst]
  port :io_req_bits_uop_lrs1 => [:IntToFPUnit, :io_req_bits_uop_lrs1]
  port :io_req_bits_uop_lrs2 => [:IntToFPUnit, :io_req_bits_uop_lrs2]
  port :io_req_bits_uop_lrs3 => [:IntToFPUnit, :io_req_bits_uop_lrs3]
  port :io_req_bits_uop_ldst_val => [:IntToFPUnit, :io_req_bits_uop_ldst_val]
  port :io_req_bits_uop_dst_rtype => [:IntToFPUnit, :io_req_bits_uop_dst_rtype]
  port :io_req_bits_uop_lrs1_rtype => [:IntToFPUnit, :io_req_bits_uop_lrs1_rtype]
  port :io_req_bits_uop_lrs2_rtype => [:IntToFPUnit, :io_req_bits_uop_lrs2_rtype]
  port :io_req_bits_uop_frs3_en => [:IntToFPUnit, :io_req_bits_uop_frs3_en]
  port :io_req_bits_uop_fp_val => [:IntToFPUnit, :io_req_bits_uop_fp_val]
  port :io_req_bits_uop_fp_single => [:IntToFPUnit, :io_req_bits_uop_fp_single]
  port :io_req_bits_uop_xcpt_pf_if => [:IntToFPUnit, :io_req_bits_uop_xcpt_pf_if]
  port :io_req_bits_uop_xcpt_ae_if => [:IntToFPUnit, :io_req_bits_uop_xcpt_ae_if]
  port :io_req_bits_uop_xcpt_ma_if => [:IntToFPUnit, :io_req_bits_uop_xcpt_ma_if]
  port :io_req_bits_uop_bp_debug_if => [:IntToFPUnit, :io_req_bits_uop_bp_debug_if]
  port :io_req_bits_uop_bp_xcpt_if => [:IntToFPUnit, :io_req_bits_uop_bp_xcpt_if]
  port :io_req_bits_uop_debug_fsrc => [:IntToFPUnit, :io_req_bits_uop_debug_fsrc]
  port :io_req_bits_uop_debug_tsrc => [:IntToFPUnit, :io_req_bits_uop_debug_tsrc]
  port :io_req_bits_rs1_data => [:IntToFPUnit, :io_req_bits_rs1_data]
  port :io_req_bits_kill => [:IntToFPUnit, :io_req_bits_kill]
  port [:IntToFPUnit, :io_resp_valid] => :_IntToFPUnit_io_resp_valid
  port [:IntToFPUnit, :io_resp_bits_uop_uopc] => :_IntToFPUnit_io_resp_bits_uop_uopc
  port [:IntToFPUnit, :io_resp_bits_uop_inst] => :_IntToFPUnit_io_resp_bits_uop_inst
  port [:IntToFPUnit, :io_resp_bits_uop_debug_inst] => :_IntToFPUnit_io_resp_bits_uop_debug_inst
  port [:IntToFPUnit, :io_resp_bits_uop_is_rvc] => :_IntToFPUnit_io_resp_bits_uop_is_rvc
  port [:IntToFPUnit, :io_resp_bits_uop_debug_pc] => :_IntToFPUnit_io_resp_bits_uop_debug_pc
  port [:IntToFPUnit, :io_resp_bits_uop_iq_type] => :_IntToFPUnit_io_resp_bits_uop_iq_type
  port [:IntToFPUnit, :io_resp_bits_uop_fu_code] => :_IntToFPUnit_io_resp_bits_uop_fu_code
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_br_type] => :_IntToFPUnit_io_resp_bits_uop_ctrl_br_type
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_op1_sel] => :_IntToFPUnit_io_resp_bits_uop_ctrl_op1_sel
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_op2_sel] => :_IntToFPUnit_io_resp_bits_uop_ctrl_op2_sel
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_imm_sel] => :_IntToFPUnit_io_resp_bits_uop_ctrl_imm_sel
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_op_fcn] => :_IntToFPUnit_io_resp_bits_uop_ctrl_op_fcn
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_fcn_dw] => :_IntToFPUnit_io_resp_bits_uop_ctrl_fcn_dw
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_csr_cmd] => :_IntToFPUnit_io_resp_bits_uop_ctrl_csr_cmd
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_is_load] => :_IntToFPUnit_io_resp_bits_uop_ctrl_is_load
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_is_sta] => :_IntToFPUnit_io_resp_bits_uop_ctrl_is_sta
  port [:IntToFPUnit, :io_resp_bits_uop_ctrl_is_std] => :_IntToFPUnit_io_resp_bits_uop_ctrl_is_std
  port [:IntToFPUnit, :io_resp_bits_uop_iw_state] => :_IntToFPUnit_io_resp_bits_uop_iw_state
  port [:IntToFPUnit, :io_resp_bits_uop_iw_p1_poisoned] => :_IntToFPUnit_io_resp_bits_uop_iw_p1_poisoned
  port [:IntToFPUnit, :io_resp_bits_uop_iw_p2_poisoned] => :_IntToFPUnit_io_resp_bits_uop_iw_p2_poisoned
  port [:IntToFPUnit, :io_resp_bits_uop_is_br] => :_IntToFPUnit_io_resp_bits_uop_is_br
  port [:IntToFPUnit, :io_resp_bits_uop_is_jalr] => :_IntToFPUnit_io_resp_bits_uop_is_jalr
  port [:IntToFPUnit, :io_resp_bits_uop_is_jal] => :_IntToFPUnit_io_resp_bits_uop_is_jal
  port [:IntToFPUnit, :io_resp_bits_uop_is_sfb] => :_IntToFPUnit_io_resp_bits_uop_is_sfb
  port [:IntToFPUnit, :io_resp_bits_uop_br_mask] => :_IntToFPUnit_io_resp_bits_uop_br_mask
  port [:IntToFPUnit, :io_resp_bits_uop_br_tag] => :_IntToFPUnit_io_resp_bits_uop_br_tag
  port [:IntToFPUnit, :io_resp_bits_uop_ftq_idx] => :_IntToFPUnit_io_resp_bits_uop_ftq_idx
  port [:IntToFPUnit, :io_resp_bits_uop_edge_inst] => :_IntToFPUnit_io_resp_bits_uop_edge_inst
  port [:IntToFPUnit, :io_resp_bits_uop_pc_lob] => :_IntToFPUnit_io_resp_bits_uop_pc_lob
  port [:IntToFPUnit, :io_resp_bits_uop_taken] => :_IntToFPUnit_io_resp_bits_uop_taken
  port [:IntToFPUnit, :io_resp_bits_uop_imm_packed] => :_IntToFPUnit_io_resp_bits_uop_imm_packed
  port [:IntToFPUnit, :io_resp_bits_uop_csr_addr] => :_IntToFPUnit_io_resp_bits_uop_csr_addr
  port [:IntToFPUnit, :io_resp_bits_uop_rob_idx] => :_IntToFPUnit_io_resp_bits_uop_rob_idx
  port [:IntToFPUnit, :io_resp_bits_uop_ldq_idx] => :_IntToFPUnit_io_resp_bits_uop_ldq_idx
  port [:IntToFPUnit, :io_resp_bits_uop_stq_idx] => :_IntToFPUnit_io_resp_bits_uop_stq_idx
  port [:IntToFPUnit, :io_resp_bits_uop_rxq_idx] => :_IntToFPUnit_io_resp_bits_uop_rxq_idx
  port [:IntToFPUnit, :io_resp_bits_uop_pdst] => :_IntToFPUnit_io_resp_bits_uop_pdst
  port [:IntToFPUnit, :io_resp_bits_uop_prs1] => :_IntToFPUnit_io_resp_bits_uop_prs1
  port [:IntToFPUnit, :io_resp_bits_uop_prs2] => :_IntToFPUnit_io_resp_bits_uop_prs2
  port [:IntToFPUnit, :io_resp_bits_uop_prs3] => :_IntToFPUnit_io_resp_bits_uop_prs3
  port [:IntToFPUnit, :io_resp_bits_uop_ppred] => :_IntToFPUnit_io_resp_bits_uop_ppred
  port [:IntToFPUnit, :io_resp_bits_uop_prs1_busy] => :_IntToFPUnit_io_resp_bits_uop_prs1_busy
  port [:IntToFPUnit, :io_resp_bits_uop_prs2_busy] => :_IntToFPUnit_io_resp_bits_uop_prs2_busy
  port [:IntToFPUnit, :io_resp_bits_uop_prs3_busy] => :_IntToFPUnit_io_resp_bits_uop_prs3_busy
  port [:IntToFPUnit, :io_resp_bits_uop_ppred_busy] => :_IntToFPUnit_io_resp_bits_uop_ppred_busy
  port [:IntToFPUnit, :io_resp_bits_uop_stale_pdst] => :_IntToFPUnit_io_resp_bits_uop_stale_pdst
  port [:IntToFPUnit, :io_resp_bits_uop_exception] => :_IntToFPUnit_io_resp_bits_uop_exception
  port [:IntToFPUnit, :io_resp_bits_uop_exc_cause] => :_IntToFPUnit_io_resp_bits_uop_exc_cause
  port [:IntToFPUnit, :io_resp_bits_uop_bypassable] => :_IntToFPUnit_io_resp_bits_uop_bypassable
  port [:IntToFPUnit, :io_resp_bits_uop_mem_cmd] => :_IntToFPUnit_io_resp_bits_uop_mem_cmd
  port [:IntToFPUnit, :io_resp_bits_uop_mem_size] => :_IntToFPUnit_io_resp_bits_uop_mem_size
  port [:IntToFPUnit, :io_resp_bits_uop_mem_signed] => :_IntToFPUnit_io_resp_bits_uop_mem_signed
  port [:IntToFPUnit, :io_resp_bits_uop_is_fence] => :_IntToFPUnit_io_resp_bits_uop_is_fence
  port [:IntToFPUnit, :io_resp_bits_uop_is_fencei] => :_IntToFPUnit_io_resp_bits_uop_is_fencei
  port [:IntToFPUnit, :io_resp_bits_uop_is_amo] => :_IntToFPUnit_io_resp_bits_uop_is_amo
  port [:IntToFPUnit, :io_resp_bits_uop_uses_ldq] => :_IntToFPUnit_io_resp_bits_uop_uses_ldq
  port [:IntToFPUnit, :io_resp_bits_uop_uses_stq] => :_IntToFPUnit_io_resp_bits_uop_uses_stq
  port [:IntToFPUnit, :io_resp_bits_uop_is_sys_pc2epc] => :_IntToFPUnit_io_resp_bits_uop_is_sys_pc2epc
  port [:IntToFPUnit, :io_resp_bits_uop_is_unique] => :_IntToFPUnit_io_resp_bits_uop_is_unique
  port [:IntToFPUnit, :io_resp_bits_uop_flush_on_commit] => :_IntToFPUnit_io_resp_bits_uop_flush_on_commit
  port [:IntToFPUnit, :io_resp_bits_uop_ldst_is_rs1] => :_IntToFPUnit_io_resp_bits_uop_ldst_is_rs1
  port [:IntToFPUnit, :io_resp_bits_uop_ldst] => :_IntToFPUnit_io_resp_bits_uop_ldst
  port [:IntToFPUnit, :io_resp_bits_uop_lrs1] => :_IntToFPUnit_io_resp_bits_uop_lrs1
  port [:IntToFPUnit, :io_resp_bits_uop_lrs2] => :_IntToFPUnit_io_resp_bits_uop_lrs2
  port [:IntToFPUnit, :io_resp_bits_uop_lrs3] => :_IntToFPUnit_io_resp_bits_uop_lrs3
  port [:IntToFPUnit, :io_resp_bits_uop_ldst_val] => :_IntToFPUnit_io_resp_bits_uop_ldst_val
  port [:IntToFPUnit, :io_resp_bits_uop_dst_rtype] => :_IntToFPUnit_io_resp_bits_uop_dst_rtype
  port [:IntToFPUnit, :io_resp_bits_uop_lrs1_rtype] => :_IntToFPUnit_io_resp_bits_uop_lrs1_rtype
  port [:IntToFPUnit, :io_resp_bits_uop_lrs2_rtype] => :_IntToFPUnit_io_resp_bits_uop_lrs2_rtype
  port [:IntToFPUnit, :io_resp_bits_uop_frs3_en] => :_IntToFPUnit_io_resp_bits_uop_frs3_en
  port [:IntToFPUnit, :io_resp_bits_uop_fp_val] => :_IntToFPUnit_io_resp_bits_uop_fp_val
  port [:IntToFPUnit, :io_resp_bits_uop_fp_single] => :_IntToFPUnit_io_resp_bits_uop_fp_single
  port [:IntToFPUnit, :io_resp_bits_uop_xcpt_pf_if] => :_IntToFPUnit_io_resp_bits_uop_xcpt_pf_if
  port [:IntToFPUnit, :io_resp_bits_uop_xcpt_ae_if] => :_IntToFPUnit_io_resp_bits_uop_xcpt_ae_if
  port [:IntToFPUnit, :io_resp_bits_uop_xcpt_ma_if] => :_IntToFPUnit_io_resp_bits_uop_xcpt_ma_if
  port [:IntToFPUnit, :io_resp_bits_uop_bp_debug_if] => :_IntToFPUnit_io_resp_bits_uop_bp_debug_if
  port [:IntToFPUnit, :io_resp_bits_uop_bp_xcpt_if] => :_IntToFPUnit_io_resp_bits_uop_bp_xcpt_if
  port [:IntToFPUnit, :io_resp_bits_uop_debug_fsrc] => :_IntToFPUnit_io_resp_bits_uop_debug_fsrc
  port [:IntToFPUnit, :io_resp_bits_uop_debug_tsrc] => :_IntToFPUnit_io_resp_bits_uop_debug_tsrc
  port [:IntToFPUnit, :io_resp_bits_data] => :_IntToFPUnit_io_resp_bits_data
  port [:IntToFPUnit, :io_resp_bits_fflags_valid] => :_IntToFPUnit_io_resp_bits_fflags_valid
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_uopc] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uopc
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_inst] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_inst
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_debug_inst] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_inst
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_rvc] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_rvc
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_debug_pc] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_pc
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_iq_type] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iq_type
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_fu_code] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fu_code
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_br_type] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_br_type
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_op1_sel] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op1_sel
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_op2_sel] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op2_sel
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_imm_sel] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_imm_sel
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_op_fcn] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op_fcn
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_fcn_dw] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_fcn_dw
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_csr_cmd] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_csr_cmd
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_is_load] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_load
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_is_sta] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_sta
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ctrl_is_std] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_std
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_iw_state] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_state
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_iw_p1_poisoned] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_p1_poisoned
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_iw_p2_poisoned] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_p2_poisoned
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_br] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_br
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_jalr] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_jalr
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_jal] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_jal
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_sfb] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_sfb
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_br_mask] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_br_mask
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_br_tag] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_br_tag
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ftq_idx] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ftq_idx
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_edge_inst] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_edge_inst
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_pc_lob] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_pc_lob
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_taken] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_taken
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_imm_packed] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_imm_packed
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_csr_addr] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_csr_addr
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_rob_idx] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_rob_idx
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ldq_idx] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldq_idx
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_stq_idx] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_stq_idx
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_rxq_idx] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_rxq_idx
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_pdst] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_pdst
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_prs1] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs1
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_prs2] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs2
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_prs3] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs3
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ppred] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ppred
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_prs1_busy] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs1_busy
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_prs2_busy] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs2_busy
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_prs3_busy] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs3_busy
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ppred_busy] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ppred_busy
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_stale_pdst] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_stale_pdst
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_exception] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_exception
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_exc_cause] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_exc_cause
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_bypassable] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bypassable
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_mem_cmd] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_cmd
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_mem_size] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_size
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_mem_signed] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_signed
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_fence] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_fence
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_fencei] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_fencei
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_amo] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_amo
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_uses_ldq] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uses_ldq
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_uses_stq] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uses_stq
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_sys_pc2epc] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_sys_pc2epc
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_is_unique] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_unique
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_flush_on_commit] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_flush_on_commit
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ldst_is_rs1] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst_is_rs1
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ldst] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_lrs1] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs1
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_lrs2] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs2
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_lrs3] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs3
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_ldst_val] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst_val
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_dst_rtype] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_dst_rtype
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_lrs1_rtype] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs1_rtype
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_lrs2_rtype] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs2_rtype
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_frs3_en] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_frs3_en
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_fp_val] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fp_val
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_fp_single] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fp_single
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_xcpt_pf_if] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_pf_if
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_xcpt_ae_if] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_ae_if
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_xcpt_ma_if] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_ma_if
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_bp_debug_if] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bp_debug_if
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_bp_xcpt_if] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bp_xcpt_if
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_debug_fsrc] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_fsrc
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_uop_debug_tsrc] => :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_tsrc
  port [:IntToFPUnit, :io_resp_bits_fflags_bits_flags] => :_IntToFPUnit_io_resp_bits_fflags_bits_flags
  port :io_brupdate_b1_resolve_mask => [:IntToFPUnit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:IntToFPUnit, :io_brupdate_b1_mispredict_mask]
  port :io_fcsr_rm => [:IntToFPUnit, :io_fcsr_rm]

  instance :queue, BranchKillableQueue3
  port :clock => [:queue, :clock]
  port :reset => [:queue, :reset]
  port [:queue, :io_enq_ready] => :_queue_io_enq_ready
  port :_IntToFPUnit_io_resp_valid => [:queue, :io_enq_valid]
  port :_IntToFPUnit_io_resp_bits_uop_uopc => [:queue, :io_enq_bits_uop_uopc]
  port :_IntToFPUnit_io_resp_bits_uop_inst => [:queue, :io_enq_bits_uop_inst]
  port :_IntToFPUnit_io_resp_bits_uop_debug_inst => [:queue, :io_enq_bits_uop_debug_inst]
  port :_IntToFPUnit_io_resp_bits_uop_is_rvc => [:queue, :io_enq_bits_uop_is_rvc]
  port :_IntToFPUnit_io_resp_bits_uop_debug_pc => [:queue, :io_enq_bits_uop_debug_pc]
  port :_IntToFPUnit_io_resp_bits_uop_iq_type => [:queue, :io_enq_bits_uop_iq_type]
  port :_IntToFPUnit_io_resp_bits_uop_fu_code => [:queue, :io_enq_bits_uop_fu_code]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_br_type => [:queue, :io_enq_bits_uop_ctrl_br_type]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_op1_sel => [:queue, :io_enq_bits_uop_ctrl_op1_sel]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_op2_sel => [:queue, :io_enq_bits_uop_ctrl_op2_sel]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_imm_sel => [:queue, :io_enq_bits_uop_ctrl_imm_sel]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_op_fcn => [:queue, :io_enq_bits_uop_ctrl_op_fcn]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_fcn_dw => [:queue, :io_enq_bits_uop_ctrl_fcn_dw]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_csr_cmd => [:queue, :io_enq_bits_uop_ctrl_csr_cmd]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_is_load => [:queue, :io_enq_bits_uop_ctrl_is_load]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_is_sta => [:queue, :io_enq_bits_uop_ctrl_is_sta]
  port :_IntToFPUnit_io_resp_bits_uop_ctrl_is_std => [:queue, :io_enq_bits_uop_ctrl_is_std]
  port :_IntToFPUnit_io_resp_bits_uop_iw_state => [:queue, :io_enq_bits_uop_iw_state]
  port :_IntToFPUnit_io_resp_bits_uop_iw_p1_poisoned => [:queue, :io_enq_bits_uop_iw_p1_poisoned]
  port :_IntToFPUnit_io_resp_bits_uop_iw_p2_poisoned => [:queue, :io_enq_bits_uop_iw_p2_poisoned]
  port :_IntToFPUnit_io_resp_bits_uop_is_br => [:queue, :io_enq_bits_uop_is_br]
  port :_IntToFPUnit_io_resp_bits_uop_is_jalr => [:queue, :io_enq_bits_uop_is_jalr]
  port :_IntToFPUnit_io_resp_bits_uop_is_jal => [:queue, :io_enq_bits_uop_is_jal]
  port :_IntToFPUnit_io_resp_bits_uop_is_sfb => [:queue, :io_enq_bits_uop_is_sfb]
  port :_IntToFPUnit_io_resp_bits_uop_br_mask => [:queue, :io_enq_bits_uop_br_mask]
  port :_IntToFPUnit_io_resp_bits_uop_br_tag => [:queue, :io_enq_bits_uop_br_tag]
  port :_IntToFPUnit_io_resp_bits_uop_ftq_idx => [:queue, :io_enq_bits_uop_ftq_idx]
  port :_IntToFPUnit_io_resp_bits_uop_edge_inst => [:queue, :io_enq_bits_uop_edge_inst]
  port :_IntToFPUnit_io_resp_bits_uop_pc_lob => [:queue, :io_enq_bits_uop_pc_lob]
  port :_IntToFPUnit_io_resp_bits_uop_taken => [:queue, :io_enq_bits_uop_taken]
  port :_IntToFPUnit_io_resp_bits_uop_imm_packed => [:queue, :io_enq_bits_uop_imm_packed]
  port :_IntToFPUnit_io_resp_bits_uop_csr_addr => [:queue, :io_enq_bits_uop_csr_addr]
  port :_IntToFPUnit_io_resp_bits_uop_rob_idx => [:queue, :io_enq_bits_uop_rob_idx]
  port :_IntToFPUnit_io_resp_bits_uop_ldq_idx => [:queue, :io_enq_bits_uop_ldq_idx]
  port :_IntToFPUnit_io_resp_bits_uop_stq_idx => [:queue, :io_enq_bits_uop_stq_idx]
  port :_IntToFPUnit_io_resp_bits_uop_rxq_idx => [:queue, :io_enq_bits_uop_rxq_idx]
  port :_IntToFPUnit_io_resp_bits_uop_pdst => [:queue, :io_enq_bits_uop_pdst]
  port :_IntToFPUnit_io_resp_bits_uop_prs1 => [:queue, :io_enq_bits_uop_prs1]
  port :_IntToFPUnit_io_resp_bits_uop_prs2 => [:queue, :io_enq_bits_uop_prs2]
  port :_IntToFPUnit_io_resp_bits_uop_prs3 => [:queue, :io_enq_bits_uop_prs3]
  port :_IntToFPUnit_io_resp_bits_uop_ppred => [:queue, :io_enq_bits_uop_ppred]
  port :_IntToFPUnit_io_resp_bits_uop_prs1_busy => [:queue, :io_enq_bits_uop_prs1_busy]
  port :_IntToFPUnit_io_resp_bits_uop_prs2_busy => [:queue, :io_enq_bits_uop_prs2_busy]
  port :_IntToFPUnit_io_resp_bits_uop_prs3_busy => [:queue, :io_enq_bits_uop_prs3_busy]
  port :_IntToFPUnit_io_resp_bits_uop_ppred_busy => [:queue, :io_enq_bits_uop_ppred_busy]
  port :_IntToFPUnit_io_resp_bits_uop_stale_pdst => [:queue, :io_enq_bits_uop_stale_pdst]
  port :_IntToFPUnit_io_resp_bits_uop_exception => [:queue, :io_enq_bits_uop_exception]
  port :_IntToFPUnit_io_resp_bits_uop_exc_cause => [:queue, :io_enq_bits_uop_exc_cause]
  port :_IntToFPUnit_io_resp_bits_uop_bypassable => [:queue, :io_enq_bits_uop_bypassable]
  port :_IntToFPUnit_io_resp_bits_uop_mem_cmd => [:queue, :io_enq_bits_uop_mem_cmd]
  port :_IntToFPUnit_io_resp_bits_uop_mem_size => [:queue, :io_enq_bits_uop_mem_size]
  port :_IntToFPUnit_io_resp_bits_uop_mem_signed => [:queue, :io_enq_bits_uop_mem_signed]
  port :_IntToFPUnit_io_resp_bits_uop_is_fence => [:queue, :io_enq_bits_uop_is_fence]
  port :_IntToFPUnit_io_resp_bits_uop_is_fencei => [:queue, :io_enq_bits_uop_is_fencei]
  port :_IntToFPUnit_io_resp_bits_uop_is_amo => [:queue, :io_enq_bits_uop_is_amo]
  port :_IntToFPUnit_io_resp_bits_uop_uses_ldq => [:queue, :io_enq_bits_uop_uses_ldq]
  port :_IntToFPUnit_io_resp_bits_uop_uses_stq => [:queue, :io_enq_bits_uop_uses_stq]
  port :_IntToFPUnit_io_resp_bits_uop_is_sys_pc2epc => [:queue, :io_enq_bits_uop_is_sys_pc2epc]
  port :_IntToFPUnit_io_resp_bits_uop_is_unique => [:queue, :io_enq_bits_uop_is_unique]
  port :_IntToFPUnit_io_resp_bits_uop_flush_on_commit => [:queue, :io_enq_bits_uop_flush_on_commit]
  port :_IntToFPUnit_io_resp_bits_uop_ldst_is_rs1 => [:queue, :io_enq_bits_uop_ldst_is_rs1]
  port :_IntToFPUnit_io_resp_bits_uop_ldst => [:queue, :io_enq_bits_uop_ldst]
  port :_IntToFPUnit_io_resp_bits_uop_lrs1 => [:queue, :io_enq_bits_uop_lrs1]
  port :_IntToFPUnit_io_resp_bits_uop_lrs2 => [:queue, :io_enq_bits_uop_lrs2]
  port :_IntToFPUnit_io_resp_bits_uop_lrs3 => [:queue, :io_enq_bits_uop_lrs3]
  port :_IntToFPUnit_io_resp_bits_uop_ldst_val => [:queue, :io_enq_bits_uop_ldst_val]
  port :_IntToFPUnit_io_resp_bits_uop_dst_rtype => [:queue, :io_enq_bits_uop_dst_rtype]
  port :_IntToFPUnit_io_resp_bits_uop_lrs1_rtype => [:queue, :io_enq_bits_uop_lrs1_rtype]
  port :_IntToFPUnit_io_resp_bits_uop_lrs2_rtype => [:queue, :io_enq_bits_uop_lrs2_rtype]
  port :_IntToFPUnit_io_resp_bits_uop_frs3_en => [:queue, :io_enq_bits_uop_frs3_en]
  port :_IntToFPUnit_io_resp_bits_uop_fp_val => [:queue, :io_enq_bits_uop_fp_val]
  port :_IntToFPUnit_io_resp_bits_uop_fp_single => [:queue, :io_enq_bits_uop_fp_single]
  port :_IntToFPUnit_io_resp_bits_uop_xcpt_pf_if => [:queue, :io_enq_bits_uop_xcpt_pf_if]
  port :_IntToFPUnit_io_resp_bits_uop_xcpt_ae_if => [:queue, :io_enq_bits_uop_xcpt_ae_if]
  port :_IntToFPUnit_io_resp_bits_uop_xcpt_ma_if => [:queue, :io_enq_bits_uop_xcpt_ma_if]
  port :_IntToFPUnit_io_resp_bits_uop_bp_debug_if => [:queue, :io_enq_bits_uop_bp_debug_if]
  port :_IntToFPUnit_io_resp_bits_uop_bp_xcpt_if => [:queue, :io_enq_bits_uop_bp_xcpt_if]
  port :_IntToFPUnit_io_resp_bits_uop_debug_fsrc => [:queue, :io_enq_bits_uop_debug_fsrc]
  port :_IntToFPUnit_io_resp_bits_uop_debug_tsrc => [:queue, :io_enq_bits_uop_debug_tsrc]
  port :_IntToFPUnit_io_resp_bits_data => [:queue, :io_enq_bits_data]
  port :_IntToFPUnit_io_resp_bits_fflags_valid => [:queue, :io_enq_bits_fflags_valid]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uopc => [:queue, :io_enq_bits_fflags_bits_uop_uopc]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_inst => [:queue, :io_enq_bits_fflags_bits_uop_inst]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_inst => [:queue, :io_enq_bits_fflags_bits_uop_debug_inst]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_rvc => [:queue, :io_enq_bits_fflags_bits_uop_is_rvc]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_pc => [:queue, :io_enq_bits_fflags_bits_uop_debug_pc]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iq_type => [:queue, :io_enq_bits_fflags_bits_uop_iq_type]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fu_code => [:queue, :io_enq_bits_fflags_bits_uop_fu_code]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_br_type => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_br_type]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op1_sel => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_op1_sel]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op2_sel => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_op2_sel]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_imm_sel => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_imm_sel]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_op_fcn => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_op_fcn]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_fcn_dw => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_fcn_dw]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_csr_cmd => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_csr_cmd]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_load => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_is_load]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_sta => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_is_sta]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ctrl_is_std => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_is_std]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_state => [:queue, :io_enq_bits_fflags_bits_uop_iw_state]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_p1_poisoned => [:queue, :io_enq_bits_fflags_bits_uop_iw_p1_poisoned]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_iw_p2_poisoned => [:queue, :io_enq_bits_fflags_bits_uop_iw_p2_poisoned]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_br => [:queue, :io_enq_bits_fflags_bits_uop_is_br]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_jalr => [:queue, :io_enq_bits_fflags_bits_uop_is_jalr]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_jal => [:queue, :io_enq_bits_fflags_bits_uop_is_jal]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_sfb => [:queue, :io_enq_bits_fflags_bits_uop_is_sfb]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_br_mask => [:queue, :io_enq_bits_fflags_bits_uop_br_mask]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_br_tag => [:queue, :io_enq_bits_fflags_bits_uop_br_tag]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ftq_idx => [:queue, :io_enq_bits_fflags_bits_uop_ftq_idx]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_edge_inst => [:queue, :io_enq_bits_fflags_bits_uop_edge_inst]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_pc_lob => [:queue, :io_enq_bits_fflags_bits_uop_pc_lob]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_taken => [:queue, :io_enq_bits_fflags_bits_uop_taken]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_imm_packed => [:queue, :io_enq_bits_fflags_bits_uop_imm_packed]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_csr_addr => [:queue, :io_enq_bits_fflags_bits_uop_csr_addr]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_rob_idx => [:queue, :io_enq_bits_fflags_bits_uop_rob_idx]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldq_idx => [:queue, :io_enq_bits_fflags_bits_uop_ldq_idx]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_stq_idx => [:queue, :io_enq_bits_fflags_bits_uop_stq_idx]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_rxq_idx => [:queue, :io_enq_bits_fflags_bits_uop_rxq_idx]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_pdst => [:queue, :io_enq_bits_fflags_bits_uop_pdst]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs1 => [:queue, :io_enq_bits_fflags_bits_uop_prs1]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs2 => [:queue, :io_enq_bits_fflags_bits_uop_prs2]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs3 => [:queue, :io_enq_bits_fflags_bits_uop_prs3]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ppred => [:queue, :io_enq_bits_fflags_bits_uop_ppred]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs1_busy => [:queue, :io_enq_bits_fflags_bits_uop_prs1_busy]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs2_busy => [:queue, :io_enq_bits_fflags_bits_uop_prs2_busy]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_prs3_busy => [:queue, :io_enq_bits_fflags_bits_uop_prs3_busy]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ppred_busy => [:queue, :io_enq_bits_fflags_bits_uop_ppred_busy]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_stale_pdst => [:queue, :io_enq_bits_fflags_bits_uop_stale_pdst]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_exception => [:queue, :io_enq_bits_fflags_bits_uop_exception]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_exc_cause => [:queue, :io_enq_bits_fflags_bits_uop_exc_cause]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bypassable => [:queue, :io_enq_bits_fflags_bits_uop_bypassable]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_cmd => [:queue, :io_enq_bits_fflags_bits_uop_mem_cmd]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_size => [:queue, :io_enq_bits_fflags_bits_uop_mem_size]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_mem_signed => [:queue, :io_enq_bits_fflags_bits_uop_mem_signed]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_fence => [:queue, :io_enq_bits_fflags_bits_uop_is_fence]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_fencei => [:queue, :io_enq_bits_fflags_bits_uop_is_fencei]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_amo => [:queue, :io_enq_bits_fflags_bits_uop_is_amo]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uses_ldq => [:queue, :io_enq_bits_fflags_bits_uop_uses_ldq]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_uses_stq => [:queue, :io_enq_bits_fflags_bits_uop_uses_stq]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_sys_pc2epc => [:queue, :io_enq_bits_fflags_bits_uop_is_sys_pc2epc]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_is_unique => [:queue, :io_enq_bits_fflags_bits_uop_is_unique]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_flush_on_commit => [:queue, :io_enq_bits_fflags_bits_uop_flush_on_commit]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst_is_rs1 => [:queue, :io_enq_bits_fflags_bits_uop_ldst_is_rs1]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst => [:queue, :io_enq_bits_fflags_bits_uop_ldst]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs1 => [:queue, :io_enq_bits_fflags_bits_uop_lrs1]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs2 => [:queue, :io_enq_bits_fflags_bits_uop_lrs2]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs3 => [:queue, :io_enq_bits_fflags_bits_uop_lrs3]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_ldst_val => [:queue, :io_enq_bits_fflags_bits_uop_ldst_val]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_dst_rtype => [:queue, :io_enq_bits_fflags_bits_uop_dst_rtype]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs1_rtype => [:queue, :io_enq_bits_fflags_bits_uop_lrs1_rtype]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_lrs2_rtype => [:queue, :io_enq_bits_fflags_bits_uop_lrs2_rtype]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_frs3_en => [:queue, :io_enq_bits_fflags_bits_uop_frs3_en]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fp_val => [:queue, :io_enq_bits_fflags_bits_uop_fp_val]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_fp_single => [:queue, :io_enq_bits_fflags_bits_uop_fp_single]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_pf_if => [:queue, :io_enq_bits_fflags_bits_uop_xcpt_pf_if]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_ae_if => [:queue, :io_enq_bits_fflags_bits_uop_xcpt_ae_if]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_xcpt_ma_if => [:queue, :io_enq_bits_fflags_bits_uop_xcpt_ma_if]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bp_debug_if => [:queue, :io_enq_bits_fflags_bits_uop_bp_debug_if]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_bp_xcpt_if => [:queue, :io_enq_bits_fflags_bits_uop_bp_xcpt_if]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_fsrc => [:queue, :io_enq_bits_fflags_bits_uop_debug_fsrc]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_uop_debug_tsrc => [:queue, :io_enq_bits_fflags_bits_uop_debug_tsrc]
  port :_IntToFPUnit_io_resp_bits_fflags_bits_flags => [:queue, :io_enq_bits_fflags_bits_flags]
  port :io_ll_fresp_ready => [:queue, :io_deq_ready]
  port [:queue, :io_deq_valid] => :io_ll_fresp_valid
  port [:queue, :io_deq_bits_uop_uopc] => :io_ll_fresp_bits_uop_uopc
  port [:queue, :io_deq_bits_uop_br_mask] => :io_ll_fresp_bits_uop_br_mask
  port [:queue, :io_deq_bits_uop_rob_idx] => :io_ll_fresp_bits_uop_rob_idx
  port [:queue, :io_deq_bits_uop_stq_idx] => :io_ll_fresp_bits_uop_stq_idx
  port [:queue, :io_deq_bits_uop_pdst] => :io_ll_fresp_bits_uop_pdst
  port [:queue, :io_deq_bits_uop_is_amo] => :io_ll_fresp_bits_uop_is_amo
  port [:queue, :io_deq_bits_uop_uses_stq] => :io_ll_fresp_bits_uop_uses_stq
  port [:queue, :io_deq_bits_uop_dst_rtype] => :io_ll_fresp_bits_uop_dst_rtype
  port [:queue, :io_deq_bits_uop_fp_val] => :io_ll_fresp_bits_uop_fp_val
  port [:queue, :io_deq_bits_data] => :io_ll_fresp_bits_data
  port [:queue, :io_deq_bits_predicated] => :io_ll_fresp_bits_predicated
  port [:queue, :io_deq_bits_fflags_valid] => :io_ll_fresp_bits_fflags_valid
  port [:queue, :io_deq_bits_fflags_bits_uop_rob_idx] => :io_ll_fresp_bits_fflags_bits_uop_rob_idx
  port [:queue, :io_deq_bits_fflags_bits_flags] => :io_ll_fresp_bits_fflags_bits_flags
  port :io_brupdate_b1_resolve_mask => [:queue, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:queue, :io_brupdate_b1_mispredict_mask]
  port :io_req_bits_kill => [:queue, :io_flush]
  port [:queue, :io_empty] => :_queue_io_empty

  instance :DivUnit, DivUnit
  port :clock => [:DivUnit, :clock]
  port :reset => [:DivUnit, :reset]
  port [:DivUnit, :io_req_ready] => :_DivUnit_io_req_ready
  port :DivUnit_io_req_valid => [:DivUnit, :io_req_valid]
  port :io_req_bits_uop_ctrl_op_fcn => [:DivUnit, :io_req_bits_uop_ctrl_op_fcn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:DivUnit, :io_req_bits_uop_ctrl_fcn_dw]
  port :io_req_bits_uop_br_mask => [:DivUnit, :io_req_bits_uop_br_mask]
  port :io_req_bits_uop_rob_idx => [:DivUnit, :io_req_bits_uop_rob_idx]
  port :io_req_bits_uop_pdst => [:DivUnit, :io_req_bits_uop_pdst]
  port :io_req_bits_uop_bypassable => [:DivUnit, :io_req_bits_uop_bypassable]
  port :io_req_bits_uop_is_amo => [:DivUnit, :io_req_bits_uop_is_amo]
  port :io_req_bits_uop_uses_stq => [:DivUnit, :io_req_bits_uop_uses_stq]
  port :io_req_bits_uop_dst_rtype => [:DivUnit, :io_req_bits_uop_dst_rtype]
  port :DivUnit_io_req_bits_rs1_data => [:DivUnit, :io_req_bits_rs1_data]
  port :DivUnit_io_req_bits_rs2_data => [:DivUnit, :io_req_bits_rs2_data]
  port :io_req_bits_kill => [:DivUnit, :io_req_bits_kill]
  port :DivUnit_io_resp_ready => [:DivUnit, :io_resp_ready]
  port [:DivUnit, :io_resp_valid] => :_DivUnit_io_resp_valid
  port [:DivUnit, :io_resp_bits_uop_rob_idx] => :_DivUnit_io_resp_bits_uop_rob_idx
  port [:DivUnit, :io_resp_bits_uop_pdst] => :_DivUnit_io_resp_bits_uop_pdst
  port [:DivUnit, :io_resp_bits_uop_bypassable] => :_DivUnit_io_resp_bits_uop_bypassable
  port [:DivUnit, :io_resp_bits_uop_is_amo] => :_DivUnit_io_resp_bits_uop_is_amo
  port [:DivUnit, :io_resp_bits_uop_uses_stq] => :_DivUnit_io_resp_bits_uop_uses_stq
  port [:DivUnit, :io_resp_bits_uop_dst_rtype] => :_DivUnit_io_resp_bits_uop_dst_rtype
  port [:DivUnit, :io_resp_bits_data] => :_DivUnit_io_resp_bits_data
  port :io_brupdate_b1_resolve_mask => [:DivUnit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:DivUnit, :io_brupdate_b1_mispredict_mask]

  behavior do
    _io_iresp_valid_T <= (_ALUUnit_io_resp_valid | _PipelinedMulUnit_io_resp_valid)
    div_busy <= ((~_DivUnit_io_req_ready) | (io_req_valid & io_req_bits_uop_fu_code[4]))
    io_fu_types <= cat(lit(0, width: 1), _queue_io_empty, lit(1, width: 3), (~div_busy), lit(11, width: 4))
    io_iresp_valid <= (_io_iresp_valid_T | _DivUnit_io_resp_valid)
    io_iresp_bits_uop_csr_addr <= _ALUUnit_io_resp_bits_uop_imm_packed[19..8]
    _io_iresp_bits_uop_rob_idx_1 = mux(_PipelinedMulUnit_io_resp_valid, _PipelinedMulUnit_io_resp_bits_uop_rob_idx, _DivUnit_io_resp_bits_uop_rob_idx)
    io_iresp_bits_uop_rob_idx <= mux(_ALUUnit_io_resp_valid, _ALUUnit_io_resp_bits_uop_rob_idx, _io_iresp_bits_uop_rob_idx_1)
    _io_iresp_bits_uop_pdst_2 = mux(_PipelinedMulUnit_io_resp_valid, _PipelinedMulUnit_io_resp_bits_uop_pdst, _DivUnit_io_resp_bits_uop_pdst)
    io_iresp_bits_uop_pdst <= mux(_ALUUnit_io_resp_valid, _ALUUnit_io_resp_bits_uop_pdst, _io_iresp_bits_uop_pdst_2)
    _io_iresp_bits_uop_bypassable_3 = mux(_PipelinedMulUnit_io_resp_valid, _PipelinedMulUnit_io_resp_bits_uop_bypassable, _DivUnit_io_resp_bits_uop_bypassable)
    io_iresp_bits_uop_bypassable <= mux(_ALUUnit_io_resp_valid, _ALUUnit_io_resp_bits_uop_bypassable, _io_iresp_bits_uop_bypassable_3)
    _io_iresp_bits_uop_is_amo_4 = mux(_PipelinedMulUnit_io_resp_valid, _PipelinedMulUnit_io_resp_bits_uop_is_amo, _DivUnit_io_resp_bits_uop_is_amo)
    io_iresp_bits_uop_is_amo <= mux(_ALUUnit_io_resp_valid, _ALUUnit_io_resp_bits_uop_is_amo, _io_iresp_bits_uop_is_amo_4)
    _io_iresp_bits_uop_uses_stq_5 = mux(_PipelinedMulUnit_io_resp_valid, _PipelinedMulUnit_io_resp_bits_uop_uses_stq, _DivUnit_io_resp_bits_uop_uses_stq)
    io_iresp_bits_uop_uses_stq <= mux(_ALUUnit_io_resp_valid, _ALUUnit_io_resp_bits_uop_uses_stq, _io_iresp_bits_uop_uses_stq_5)
    _io_iresp_bits_uop_dst_rtype_6 = mux(_PipelinedMulUnit_io_resp_valid, _PipelinedMulUnit_io_resp_bits_uop_dst_rtype, _DivUnit_io_resp_bits_uop_dst_rtype)
    io_iresp_bits_uop_dst_rtype <= mux(_ALUUnit_io_resp_valid, _ALUUnit_io_resp_bits_uop_dst_rtype, _io_iresp_bits_uop_dst_rtype_6)
    _io_iresp_bits_data_7 = mux(_PipelinedMulUnit_io_resp_valid, _PipelinedMulUnit_io_resp_bits_data, _DivUnit_io_resp_bits_data)
    io_iresp_bits_data <= cat(
      lit(0, width: 1),
      mux(_ALUUnit_io_resp_valid, _ALUUnit_io_resp_bits_data, _io_iresp_bits_data_7)
    )
    io_bypass_0_bits_data <= cat(lit(0, width: 1), _ALUUnit_io_bypass_0_bits_data)
    io_bypass_1_bits_data <= cat(lit(0, width: 1), _ALUUnit_io_bypass_1_bits_data)
    io_bypass_2_bits_data <= cat(lit(0, width: 1), _ALUUnit_io_bypass_2_bits_data)
    _aluunit_io_req_valid_8 = ((io_req_bits_uop_fu_code == lit(1, width: 10)) | (io_req_bits_uop_fu_code == lit(2, width: 10)))
    _aluunit_io_req_valid_9 = ((io_req_bits_uop_fu_code == lit(32, width: 10)) & (io_req_bits_uop_uopc != lit(108, width: 7)))
    self.ALUUnit_io_req_valid <= (io_req_valid & (_aluunit_io_req_valid_8 | _aluunit_io_req_valid_9))
    self.ALUUnit_io_req_bits_rs1_data <= io_req_bits_rs1_data[63..0]
    self.ALUUnit_io_req_bits_rs2_data <= io_req_bits_rs2_data[63..0]
    self.PipelinedMulUnit_io_req_valid <= (io_req_valid & io_req_bits_uop_fu_code[3])
    self.PipelinedMulUnit_io_req_bits_rs1_data <= io_req_bits_rs1_data[63..0]
    self.PipelinedMulUnit_io_req_bits_rs2_data <= io_req_bits_rs2_data[63..0]
    self.IntToFPUnit_io_req_valid <= (io_req_valid & io_req_bits_uop_fu_code[8])
    self.DivUnit_io_req_valid <= (io_req_valid & io_req_bits_uop_fu_code[4])
    self.DivUnit_io_req_bits_rs1_data <= io_req_bits_rs1_data[63..0]
    self.DivUnit_io_req_bits_rs2_data <= io_req_bits_rs2_data[63..0]
    self.DivUnit_io_resp_ready <= (~_io_iresp_valid_T)
  end
end
