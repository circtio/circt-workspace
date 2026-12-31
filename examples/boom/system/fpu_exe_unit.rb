# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FPUExeUnit.sv:20 (fixed configuration)
class FpuExeUnit < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "FPUExeUnit"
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
  input :io_req_bits_uop_iw_p1_poisoned
  input :io_req_bits_uop_iw_p2_poisoned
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
  input :io_req_bits_rs3_data, width: 65
  input :io_req_bits_kill
  output :io_fresp_valid
  output :io_fresp_bits_uop_rob_idx, width: 5
  output :io_fresp_bits_uop_pdst, width: 6
  output :io_fresp_bits_uop_is_amo
  output :io_fresp_bits_uop_uses_ldq
  output :io_fresp_bits_uop_uses_stq
  output :io_fresp_bits_uop_dst_rtype, width: 2
  output :io_fresp_bits_uop_fp_val
  output :io_fresp_bits_data, width: 65
  output :io_fresp_bits_fflags_valid
  output :io_fresp_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_fresp_bits_fflags_bits_flags, width: 5
  input :io_ll_iresp_ready
  output :io_ll_iresp_valid
  output :io_ll_iresp_bits_uop_uopc, width: 7
  output :io_ll_iresp_bits_uop_br_mask, width: 8
  output :io_ll_iresp_bits_uop_rob_idx, width: 5
  output :io_ll_iresp_bits_uop_stq_idx, width: 3
  output :io_ll_iresp_bits_uop_pdst, width: 6
  output :io_ll_iresp_bits_uop_is_amo
  output :io_ll_iresp_bits_uop_uses_stq
  output :io_ll_iresp_bits_uop_dst_rtype, width: 2
  output :io_ll_iresp_bits_data, width: 65
  output :io_ll_iresp_bits_predicated
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_fcsr_rm, width: 3

  wire :_fpiu_busy_T
  wire :fdiv_busy
  wire :_resp_arb_io_in_0_ready
  wire :_resp_arb_io_in_1_ready
  wire :_fp_sdq_io_enq_ready
  wire :_fp_sdq_io_deq_valid
  wire :_fp_sdq_io_deq_bits_uop_uopc, width: 7
  wire :_fp_sdq_io_deq_bits_uop_br_mask, width: 8
  wire :_fp_sdq_io_deq_bits_uop_rob_idx, width: 5
  wire :_fp_sdq_io_deq_bits_uop_stq_idx, width: 3
  wire :_fp_sdq_io_deq_bits_uop_pdst, width: 6
  wire :_fp_sdq_io_deq_bits_uop_is_amo
  wire :_fp_sdq_io_deq_bits_uop_uses_stq
  wire :_fp_sdq_io_deq_bits_uop_dst_rtype, width: 2
  wire :_fp_sdq_io_deq_bits_uop_fp_val
  wire :_fp_sdq_io_deq_bits_data, width: 65
  wire :_fp_sdq_io_deq_bits_predicated
  wire :_fp_sdq_io_deq_bits_fflags_valid
  wire :_fp_sdq_io_deq_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_fp_sdq_io_deq_bits_fflags_bits_flags, width: 5
  wire :_fp_sdq_io_empty
  wire :_queue_io_enq_ready
  wire :_queue_io_deq_valid
  wire :_queue_io_deq_bits_uop_uopc, width: 7
  wire :_queue_io_deq_bits_uop_br_mask, width: 8
  wire :_queue_io_deq_bits_uop_rob_idx, width: 5
  wire :_queue_io_deq_bits_uop_stq_idx, width: 3
  wire :_queue_io_deq_bits_uop_pdst, width: 6
  wire :_queue_io_deq_bits_uop_is_amo
  wire :_queue_io_deq_bits_uop_uses_stq
  wire :_queue_io_deq_bits_uop_dst_rtype, width: 2
  wire :_queue_io_deq_bits_uop_fp_val
  wire :_queue_io_deq_bits_data, width: 65
  wire :_queue_io_deq_bits_predicated
  wire :_queue_io_deq_bits_fflags_valid
  wire :_queue_io_deq_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_queue_io_deq_bits_fflags_bits_flags, width: 5
  wire :_queue_io_empty
  wire :_FDivSqrtUnit_io_req_ready
  wire :_FDivSqrtUnit_io_resp_valid
  wire :_FDivSqrtUnit_io_resp_bits_uop_rob_idx, width: 5
  wire :_FDivSqrtUnit_io_resp_bits_uop_pdst, width: 6
  wire :_FDivSqrtUnit_io_resp_bits_uop_is_amo
  wire :_FDivSqrtUnit_io_resp_bits_uop_uses_ldq
  wire :_FDivSqrtUnit_io_resp_bits_uop_uses_stq
  wire :_FDivSqrtUnit_io_resp_bits_uop_dst_rtype, width: 2
  wire :_FDivSqrtUnit_io_resp_bits_uop_fp_val
  wire :_FDivSqrtUnit_io_resp_bits_data, width: 65
  wire :_FDivSqrtUnit_io_resp_bits_fflags_valid
  wire :_FDivSqrtUnit_io_resp_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_FDivSqrtUnit_io_resp_bits_fflags_bits_flags, width: 5
  wire :_FPUUnit_io_resp_valid
  wire :_FPUUnit_io_resp_bits_uop_uopc, width: 7
  wire :_FPUUnit_io_resp_bits_uop_inst, width: 32
  wire :_FPUUnit_io_resp_bits_uop_debug_inst, width: 32
  wire :_FPUUnit_io_resp_bits_uop_is_rvc
  wire :_FPUUnit_io_resp_bits_uop_debug_pc, width: 40
  wire :_FPUUnit_io_resp_bits_uop_iq_type, width: 3
  wire :_FPUUnit_io_resp_bits_uop_fu_code, width: 10
  wire :_FPUUnit_io_resp_bits_uop_ctrl_br_type, width: 4
  wire :_FPUUnit_io_resp_bits_uop_ctrl_op1_sel, width: 2
  wire :_FPUUnit_io_resp_bits_uop_ctrl_op2_sel, width: 3
  wire :_FPUUnit_io_resp_bits_uop_ctrl_imm_sel, width: 3
  wire :_FPUUnit_io_resp_bits_uop_ctrl_op_fcn, width: 5
  wire :_FPUUnit_io_resp_bits_uop_ctrl_fcn_dw
  wire :_FPUUnit_io_resp_bits_uop_ctrl_csr_cmd, width: 3
  wire :_FPUUnit_io_resp_bits_uop_ctrl_is_load
  wire :_FPUUnit_io_resp_bits_uop_ctrl_is_sta
  wire :_FPUUnit_io_resp_bits_uop_ctrl_is_std
  wire :_FPUUnit_io_resp_bits_uop_iw_state, width: 2
  wire :_FPUUnit_io_resp_bits_uop_iw_p1_poisoned
  wire :_FPUUnit_io_resp_bits_uop_iw_p2_poisoned
  wire :_FPUUnit_io_resp_bits_uop_is_br
  wire :_FPUUnit_io_resp_bits_uop_is_jalr
  wire :_FPUUnit_io_resp_bits_uop_is_jal
  wire :_FPUUnit_io_resp_bits_uop_is_sfb
  wire :_FPUUnit_io_resp_bits_uop_br_mask, width: 8
  wire :_FPUUnit_io_resp_bits_uop_br_tag, width: 3
  wire :_FPUUnit_io_resp_bits_uop_ftq_idx, width: 4
  wire :_FPUUnit_io_resp_bits_uop_edge_inst
  wire :_FPUUnit_io_resp_bits_uop_pc_lob, width: 6
  wire :_FPUUnit_io_resp_bits_uop_taken
  wire :_FPUUnit_io_resp_bits_uop_imm_packed, width: 20
  wire :_FPUUnit_io_resp_bits_uop_csr_addr, width: 12
  wire :_FPUUnit_io_resp_bits_uop_rob_idx, width: 5
  wire :_FPUUnit_io_resp_bits_uop_ldq_idx, width: 3
  wire :_FPUUnit_io_resp_bits_uop_stq_idx, width: 3
  wire :_FPUUnit_io_resp_bits_uop_rxq_idx, width: 2
  wire :_FPUUnit_io_resp_bits_uop_pdst, width: 6
  wire :_FPUUnit_io_resp_bits_uop_prs1, width: 6
  wire :_FPUUnit_io_resp_bits_uop_prs2, width: 6
  wire :_FPUUnit_io_resp_bits_uop_prs3, width: 6
  wire :_FPUUnit_io_resp_bits_uop_ppred, width: 4
  wire :_FPUUnit_io_resp_bits_uop_prs1_busy
  wire :_FPUUnit_io_resp_bits_uop_prs2_busy
  wire :_FPUUnit_io_resp_bits_uop_prs3_busy
  wire :_FPUUnit_io_resp_bits_uop_ppred_busy
  wire :_FPUUnit_io_resp_bits_uop_stale_pdst, width: 6
  wire :_FPUUnit_io_resp_bits_uop_exception
  wire :_FPUUnit_io_resp_bits_uop_exc_cause, width: 64
  wire :_FPUUnit_io_resp_bits_uop_bypassable
  wire :_FPUUnit_io_resp_bits_uop_mem_cmd, width: 5
  wire :_FPUUnit_io_resp_bits_uop_mem_size, width: 2
  wire :_FPUUnit_io_resp_bits_uop_mem_signed
  wire :_FPUUnit_io_resp_bits_uop_is_fence
  wire :_FPUUnit_io_resp_bits_uop_is_fencei
  wire :_FPUUnit_io_resp_bits_uop_is_amo
  wire :_FPUUnit_io_resp_bits_uop_uses_ldq
  wire :_FPUUnit_io_resp_bits_uop_uses_stq
  wire :_FPUUnit_io_resp_bits_uop_is_sys_pc2epc
  wire :_FPUUnit_io_resp_bits_uop_is_unique
  wire :_FPUUnit_io_resp_bits_uop_flush_on_commit
  wire :_FPUUnit_io_resp_bits_uop_ldst_is_rs1
  wire :_FPUUnit_io_resp_bits_uop_ldst, width: 6
  wire :_FPUUnit_io_resp_bits_uop_lrs1, width: 6
  wire :_FPUUnit_io_resp_bits_uop_lrs2, width: 6
  wire :_FPUUnit_io_resp_bits_uop_lrs3, width: 6
  wire :_FPUUnit_io_resp_bits_uop_ldst_val
  wire :_FPUUnit_io_resp_bits_uop_dst_rtype, width: 2
  wire :_FPUUnit_io_resp_bits_uop_lrs1_rtype, width: 2
  wire :_FPUUnit_io_resp_bits_uop_lrs2_rtype, width: 2
  wire :_FPUUnit_io_resp_bits_uop_frs3_en
  wire :_FPUUnit_io_resp_bits_uop_fp_val
  wire :_FPUUnit_io_resp_bits_uop_fp_single
  wire :_FPUUnit_io_resp_bits_uop_xcpt_pf_if
  wire :_FPUUnit_io_resp_bits_uop_xcpt_ae_if
  wire :_FPUUnit_io_resp_bits_uop_xcpt_ma_if
  wire :_FPUUnit_io_resp_bits_uop_bp_debug_if
  wire :_FPUUnit_io_resp_bits_uop_bp_xcpt_if
  wire :_FPUUnit_io_resp_bits_uop_debug_fsrc, width: 2
  wire :_FPUUnit_io_resp_bits_uop_debug_tsrc, width: 2
  wire :_FPUUnit_io_resp_bits_data, width: 65
  wire :_FPUUnit_io_resp_bits_fflags_valid
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_uopc, width: 7
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_inst, width: 32
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_inst, width: 32
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_rvc
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_pc, width: 40
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_iq_type, width: 3
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_fu_code, width: 10
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_br_type, width: 4
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op1_sel, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op2_sel, width: 3
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_imm_sel, width: 3
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op_fcn, width: 5
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_fcn_dw
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_csr_cmd, width: 3
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_load
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_sta
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_std
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_state, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_p1_poisoned
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_p2_poisoned
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_br
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_jalr
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_jal
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_sfb
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_br_mask, width: 8
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_br_tag, width: 3
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ftq_idx, width: 4
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_edge_inst
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_pc_lob, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_taken
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_imm_packed, width: 20
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_csr_addr, width: 12
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ldq_idx, width: 3
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_stq_idx, width: 3
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_rxq_idx, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_pdst, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_prs1, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_prs2, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_prs3, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ppred, width: 4
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_prs1_busy
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_prs2_busy
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_prs3_busy
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ppred_busy
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_stale_pdst, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_exception
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_exc_cause, width: 64
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_bypassable
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_cmd, width: 5
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_size, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_signed
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_fence
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_fencei
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_amo
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_uses_ldq
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_uses_stq
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_sys_pc2epc
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_is_unique
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_flush_on_commit
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst_is_rs1
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs1, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs2, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs3, width: 6
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst_val
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_dst_rtype, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs1_rtype, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs2_rtype, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_frs3_en
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_fp_val
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_fp_single
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_pf_if
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_ae_if
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_ma_if
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_bp_debug_if
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_bp_xcpt_if
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_fsrc, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_tsrc, width: 2
  wire :_FPUUnit_io_resp_bits_fflags_bits_flags, width: 5
  wire :fp_sdq_io_enq_valid
  wire :fp_sdq_io_enq_bits_data_unrecoded_rawIn_isInf
  wire :fp_sdq_io_enq_bits_data_unrecoded_isSubnormal
  wire :_fp_sdq_io_enq_bits_data_unrecoded_denormFract_T_1, width: 53
  wire :fp_sdq_io_enq_bits_data_unrecoded_fractOut, width: 52
  wire :_fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isSpecial_T, width: 2
  wire :fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isInf
  wire :fp_sdq_io_enq_bits_data_prevUnrecoded_isSubnormal
  wire :_fp_sdq_io_enq_bits_data_prevUnrecoded_denormFract_T_1, width: 24
  wire :FPUUnit_io_req_valid
  wire :FDivSqrtUnit_io_req_valid
  wire :FDivSqrtUnit_io_resp_ready
  wire :queue_io_enq_valid
  wire :fp_sdq_io_enq_bits_data, width: 65

  instance :FPUUnit, FpuUnit
  port :clock => [:FPUUnit, :clock]
  port :reset => [:FPUUnit, :reset]
  port :FPUUnit_io_req_valid => [:FPUUnit, :io_req_valid]
  port :io_req_bits_uop_uopc => [:FPUUnit, :io_req_bits_uop_uopc]
  port :io_req_bits_uop_inst => [:FPUUnit, :io_req_bits_uop_inst]
  port :io_req_bits_uop_debug_inst => [:FPUUnit, :io_req_bits_uop_debug_inst]
  port :io_req_bits_uop_is_rvc => [:FPUUnit, :io_req_bits_uop_is_rvc]
  port :io_req_bits_uop_debug_pc => [:FPUUnit, :io_req_bits_uop_debug_pc]
  port :io_req_bits_uop_iq_type => [:FPUUnit, :io_req_bits_uop_iq_type]
  port :io_req_bits_uop_fu_code => [:FPUUnit, :io_req_bits_uop_fu_code]
  port :io_req_bits_uop_ctrl_br_type => [:FPUUnit, :io_req_bits_uop_ctrl_br_type]
  port :io_req_bits_uop_ctrl_op1_sel => [:FPUUnit, :io_req_bits_uop_ctrl_op1_sel]
  port :io_req_bits_uop_ctrl_op2_sel => [:FPUUnit, :io_req_bits_uop_ctrl_op2_sel]
  port :io_req_bits_uop_ctrl_imm_sel => [:FPUUnit, :io_req_bits_uop_ctrl_imm_sel]
  port :io_req_bits_uop_ctrl_op_fcn => [:FPUUnit, :io_req_bits_uop_ctrl_op_fcn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:FPUUnit, :io_req_bits_uop_ctrl_fcn_dw]
  port :io_req_bits_uop_ctrl_csr_cmd => [:FPUUnit, :io_req_bits_uop_ctrl_csr_cmd]
  port :io_req_bits_uop_ctrl_is_load => [:FPUUnit, :io_req_bits_uop_ctrl_is_load]
  port :io_req_bits_uop_ctrl_is_sta => [:FPUUnit, :io_req_bits_uop_ctrl_is_sta]
  port :io_req_bits_uop_ctrl_is_std => [:FPUUnit, :io_req_bits_uop_ctrl_is_std]
  port :io_req_bits_uop_iw_state => [:FPUUnit, :io_req_bits_uop_iw_state]
  port :io_req_bits_uop_iw_p1_poisoned => [:FPUUnit, :io_req_bits_uop_iw_p1_poisoned]
  port :io_req_bits_uop_iw_p2_poisoned => [:FPUUnit, :io_req_bits_uop_iw_p2_poisoned]
  port :io_req_bits_uop_is_br => [:FPUUnit, :io_req_bits_uop_is_br]
  port :io_req_bits_uop_is_jalr => [:FPUUnit, :io_req_bits_uop_is_jalr]
  port :io_req_bits_uop_is_jal => [:FPUUnit, :io_req_bits_uop_is_jal]
  port :io_req_bits_uop_is_sfb => [:FPUUnit, :io_req_bits_uop_is_sfb]
  port :io_req_bits_uop_br_mask => [:FPUUnit, :io_req_bits_uop_br_mask]
  port :io_req_bits_uop_br_tag => [:FPUUnit, :io_req_bits_uop_br_tag]
  port :io_req_bits_uop_ftq_idx => [:FPUUnit, :io_req_bits_uop_ftq_idx]
  port :io_req_bits_uop_edge_inst => [:FPUUnit, :io_req_bits_uop_edge_inst]
  port :io_req_bits_uop_pc_lob => [:FPUUnit, :io_req_bits_uop_pc_lob]
  port :io_req_bits_uop_taken => [:FPUUnit, :io_req_bits_uop_taken]
  port :io_req_bits_uop_imm_packed => [:FPUUnit, :io_req_bits_uop_imm_packed]
  port :io_req_bits_uop_csr_addr => [:FPUUnit, :io_req_bits_uop_csr_addr]
  port :io_req_bits_uop_rob_idx => [:FPUUnit, :io_req_bits_uop_rob_idx]
  port :io_req_bits_uop_ldq_idx => [:FPUUnit, :io_req_bits_uop_ldq_idx]
  port :io_req_bits_uop_stq_idx => [:FPUUnit, :io_req_bits_uop_stq_idx]
  port :io_req_bits_uop_rxq_idx => [:FPUUnit, :io_req_bits_uop_rxq_idx]
  port :io_req_bits_uop_pdst => [:FPUUnit, :io_req_bits_uop_pdst]
  port :io_req_bits_uop_prs1 => [:FPUUnit, :io_req_bits_uop_prs1]
  port :io_req_bits_uop_prs2 => [:FPUUnit, :io_req_bits_uop_prs2]
  port :io_req_bits_uop_prs3 => [:FPUUnit, :io_req_bits_uop_prs3]
  port :io_req_bits_uop_ppred => [:FPUUnit, :io_req_bits_uop_ppred]
  port :io_req_bits_uop_prs1_busy => [:FPUUnit, :io_req_bits_uop_prs1_busy]
  port :io_req_bits_uop_prs2_busy => [:FPUUnit, :io_req_bits_uop_prs2_busy]
  port :io_req_bits_uop_prs3_busy => [:FPUUnit, :io_req_bits_uop_prs3_busy]
  port :io_req_bits_uop_ppred_busy => [:FPUUnit, :io_req_bits_uop_ppred_busy]
  port :io_req_bits_uop_stale_pdst => [:FPUUnit, :io_req_bits_uop_stale_pdst]
  port :io_req_bits_uop_exception => [:FPUUnit, :io_req_bits_uop_exception]
  port :io_req_bits_uop_exc_cause => [:FPUUnit, :io_req_bits_uop_exc_cause]
  port :io_req_bits_uop_bypassable => [:FPUUnit, :io_req_bits_uop_bypassable]
  port :io_req_bits_uop_mem_cmd => [:FPUUnit, :io_req_bits_uop_mem_cmd]
  port :io_req_bits_uop_mem_size => [:FPUUnit, :io_req_bits_uop_mem_size]
  port :io_req_bits_uop_mem_signed => [:FPUUnit, :io_req_bits_uop_mem_signed]
  port :io_req_bits_uop_is_fence => [:FPUUnit, :io_req_bits_uop_is_fence]
  port :io_req_bits_uop_is_fencei => [:FPUUnit, :io_req_bits_uop_is_fencei]
  port :io_req_bits_uop_is_amo => [:FPUUnit, :io_req_bits_uop_is_amo]
  port :io_req_bits_uop_uses_ldq => [:FPUUnit, :io_req_bits_uop_uses_ldq]
  port :io_req_bits_uop_uses_stq => [:FPUUnit, :io_req_bits_uop_uses_stq]
  port :io_req_bits_uop_is_sys_pc2epc => [:FPUUnit, :io_req_bits_uop_is_sys_pc2epc]
  port :io_req_bits_uop_is_unique => [:FPUUnit, :io_req_bits_uop_is_unique]
  port :io_req_bits_uop_flush_on_commit => [:FPUUnit, :io_req_bits_uop_flush_on_commit]
  port :io_req_bits_uop_ldst_is_rs1 => [:FPUUnit, :io_req_bits_uop_ldst_is_rs1]
  port :io_req_bits_uop_ldst => [:FPUUnit, :io_req_bits_uop_ldst]
  port :io_req_bits_uop_lrs1 => [:FPUUnit, :io_req_bits_uop_lrs1]
  port :io_req_bits_uop_lrs2 => [:FPUUnit, :io_req_bits_uop_lrs2]
  port :io_req_bits_uop_lrs3 => [:FPUUnit, :io_req_bits_uop_lrs3]
  port :io_req_bits_uop_ldst_val => [:FPUUnit, :io_req_bits_uop_ldst_val]
  port :io_req_bits_uop_dst_rtype => [:FPUUnit, :io_req_bits_uop_dst_rtype]
  port :io_req_bits_uop_lrs1_rtype => [:FPUUnit, :io_req_bits_uop_lrs1_rtype]
  port :io_req_bits_uop_lrs2_rtype => [:FPUUnit, :io_req_bits_uop_lrs2_rtype]
  port :io_req_bits_uop_frs3_en => [:FPUUnit, :io_req_bits_uop_frs3_en]
  port :io_req_bits_uop_fp_val => [:FPUUnit, :io_req_bits_uop_fp_val]
  port :io_req_bits_uop_fp_single => [:FPUUnit, :io_req_bits_uop_fp_single]
  port :io_req_bits_uop_xcpt_pf_if => [:FPUUnit, :io_req_bits_uop_xcpt_pf_if]
  port :io_req_bits_uop_xcpt_ae_if => [:FPUUnit, :io_req_bits_uop_xcpt_ae_if]
  port :io_req_bits_uop_xcpt_ma_if => [:FPUUnit, :io_req_bits_uop_xcpt_ma_if]
  port :io_req_bits_uop_bp_debug_if => [:FPUUnit, :io_req_bits_uop_bp_debug_if]
  port :io_req_bits_uop_bp_xcpt_if => [:FPUUnit, :io_req_bits_uop_bp_xcpt_if]
  port :io_req_bits_uop_debug_fsrc => [:FPUUnit, :io_req_bits_uop_debug_fsrc]
  port :io_req_bits_uop_debug_tsrc => [:FPUUnit, :io_req_bits_uop_debug_tsrc]
  port :io_req_bits_rs1_data => [:FPUUnit, :io_req_bits_rs1_data]
  port :io_req_bits_rs2_data => [:FPUUnit, :io_req_bits_rs2_data]
  port :io_req_bits_rs3_data => [:FPUUnit, :io_req_bits_rs3_data]
  port :io_req_bits_kill => [:FPUUnit, :io_req_bits_kill]
  port [:FPUUnit, :io_resp_valid] => :_FPUUnit_io_resp_valid
  port [:FPUUnit, :io_resp_bits_uop_uopc] => :_FPUUnit_io_resp_bits_uop_uopc
  port [:FPUUnit, :io_resp_bits_uop_inst] => :_FPUUnit_io_resp_bits_uop_inst
  port [:FPUUnit, :io_resp_bits_uop_debug_inst] => :_FPUUnit_io_resp_bits_uop_debug_inst
  port [:FPUUnit, :io_resp_bits_uop_is_rvc] => :_FPUUnit_io_resp_bits_uop_is_rvc
  port [:FPUUnit, :io_resp_bits_uop_debug_pc] => :_FPUUnit_io_resp_bits_uop_debug_pc
  port [:FPUUnit, :io_resp_bits_uop_iq_type] => :_FPUUnit_io_resp_bits_uop_iq_type
  port [:FPUUnit, :io_resp_bits_uop_fu_code] => :_FPUUnit_io_resp_bits_uop_fu_code
  port [:FPUUnit, :io_resp_bits_uop_ctrl_br_type] => :_FPUUnit_io_resp_bits_uop_ctrl_br_type
  port [:FPUUnit, :io_resp_bits_uop_ctrl_op1_sel] => :_FPUUnit_io_resp_bits_uop_ctrl_op1_sel
  port [:FPUUnit, :io_resp_bits_uop_ctrl_op2_sel] => :_FPUUnit_io_resp_bits_uop_ctrl_op2_sel
  port [:FPUUnit, :io_resp_bits_uop_ctrl_imm_sel] => :_FPUUnit_io_resp_bits_uop_ctrl_imm_sel
  port [:FPUUnit, :io_resp_bits_uop_ctrl_op_fcn] => :_FPUUnit_io_resp_bits_uop_ctrl_op_fcn
  port [:FPUUnit, :io_resp_bits_uop_ctrl_fcn_dw] => :_FPUUnit_io_resp_bits_uop_ctrl_fcn_dw
  port [:FPUUnit, :io_resp_bits_uop_ctrl_csr_cmd] => :_FPUUnit_io_resp_bits_uop_ctrl_csr_cmd
  port [:FPUUnit, :io_resp_bits_uop_ctrl_is_load] => :_FPUUnit_io_resp_bits_uop_ctrl_is_load
  port [:FPUUnit, :io_resp_bits_uop_ctrl_is_sta] => :_FPUUnit_io_resp_bits_uop_ctrl_is_sta
  port [:FPUUnit, :io_resp_bits_uop_ctrl_is_std] => :_FPUUnit_io_resp_bits_uop_ctrl_is_std
  port [:FPUUnit, :io_resp_bits_uop_iw_state] => :_FPUUnit_io_resp_bits_uop_iw_state
  port [:FPUUnit, :io_resp_bits_uop_iw_p1_poisoned] => :_FPUUnit_io_resp_bits_uop_iw_p1_poisoned
  port [:FPUUnit, :io_resp_bits_uop_iw_p2_poisoned] => :_FPUUnit_io_resp_bits_uop_iw_p2_poisoned
  port [:FPUUnit, :io_resp_bits_uop_is_br] => :_FPUUnit_io_resp_bits_uop_is_br
  port [:FPUUnit, :io_resp_bits_uop_is_jalr] => :_FPUUnit_io_resp_bits_uop_is_jalr
  port [:FPUUnit, :io_resp_bits_uop_is_jal] => :_FPUUnit_io_resp_bits_uop_is_jal
  port [:FPUUnit, :io_resp_bits_uop_is_sfb] => :_FPUUnit_io_resp_bits_uop_is_sfb
  port [:FPUUnit, :io_resp_bits_uop_br_mask] => :_FPUUnit_io_resp_bits_uop_br_mask
  port [:FPUUnit, :io_resp_bits_uop_br_tag] => :_FPUUnit_io_resp_bits_uop_br_tag
  port [:FPUUnit, :io_resp_bits_uop_ftq_idx] => :_FPUUnit_io_resp_bits_uop_ftq_idx
  port [:FPUUnit, :io_resp_bits_uop_edge_inst] => :_FPUUnit_io_resp_bits_uop_edge_inst
  port [:FPUUnit, :io_resp_bits_uop_pc_lob] => :_FPUUnit_io_resp_bits_uop_pc_lob
  port [:FPUUnit, :io_resp_bits_uop_taken] => :_FPUUnit_io_resp_bits_uop_taken
  port [:FPUUnit, :io_resp_bits_uop_imm_packed] => :_FPUUnit_io_resp_bits_uop_imm_packed
  port [:FPUUnit, :io_resp_bits_uop_csr_addr] => :_FPUUnit_io_resp_bits_uop_csr_addr
  port [:FPUUnit, :io_resp_bits_uop_rob_idx] => :_FPUUnit_io_resp_bits_uop_rob_idx
  port [:FPUUnit, :io_resp_bits_uop_ldq_idx] => :_FPUUnit_io_resp_bits_uop_ldq_idx
  port [:FPUUnit, :io_resp_bits_uop_stq_idx] => :_FPUUnit_io_resp_bits_uop_stq_idx
  port [:FPUUnit, :io_resp_bits_uop_rxq_idx] => :_FPUUnit_io_resp_bits_uop_rxq_idx
  port [:FPUUnit, :io_resp_bits_uop_pdst] => :_FPUUnit_io_resp_bits_uop_pdst
  port [:FPUUnit, :io_resp_bits_uop_prs1] => :_FPUUnit_io_resp_bits_uop_prs1
  port [:FPUUnit, :io_resp_bits_uop_prs2] => :_FPUUnit_io_resp_bits_uop_prs2
  port [:FPUUnit, :io_resp_bits_uop_prs3] => :_FPUUnit_io_resp_bits_uop_prs3
  port [:FPUUnit, :io_resp_bits_uop_ppred] => :_FPUUnit_io_resp_bits_uop_ppred
  port [:FPUUnit, :io_resp_bits_uop_prs1_busy] => :_FPUUnit_io_resp_bits_uop_prs1_busy
  port [:FPUUnit, :io_resp_bits_uop_prs2_busy] => :_FPUUnit_io_resp_bits_uop_prs2_busy
  port [:FPUUnit, :io_resp_bits_uop_prs3_busy] => :_FPUUnit_io_resp_bits_uop_prs3_busy
  port [:FPUUnit, :io_resp_bits_uop_ppred_busy] => :_FPUUnit_io_resp_bits_uop_ppred_busy
  port [:FPUUnit, :io_resp_bits_uop_stale_pdst] => :_FPUUnit_io_resp_bits_uop_stale_pdst
  port [:FPUUnit, :io_resp_bits_uop_exception] => :_FPUUnit_io_resp_bits_uop_exception
  port [:FPUUnit, :io_resp_bits_uop_exc_cause] => :_FPUUnit_io_resp_bits_uop_exc_cause
  port [:FPUUnit, :io_resp_bits_uop_bypassable] => :_FPUUnit_io_resp_bits_uop_bypassable
  port [:FPUUnit, :io_resp_bits_uop_mem_cmd] => :_FPUUnit_io_resp_bits_uop_mem_cmd
  port [:FPUUnit, :io_resp_bits_uop_mem_size] => :_FPUUnit_io_resp_bits_uop_mem_size
  port [:FPUUnit, :io_resp_bits_uop_mem_signed] => :_FPUUnit_io_resp_bits_uop_mem_signed
  port [:FPUUnit, :io_resp_bits_uop_is_fence] => :_FPUUnit_io_resp_bits_uop_is_fence
  port [:FPUUnit, :io_resp_bits_uop_is_fencei] => :_FPUUnit_io_resp_bits_uop_is_fencei
  port [:FPUUnit, :io_resp_bits_uop_is_amo] => :_FPUUnit_io_resp_bits_uop_is_amo
  port [:FPUUnit, :io_resp_bits_uop_uses_ldq] => :_FPUUnit_io_resp_bits_uop_uses_ldq
  port [:FPUUnit, :io_resp_bits_uop_uses_stq] => :_FPUUnit_io_resp_bits_uop_uses_stq
  port [:FPUUnit, :io_resp_bits_uop_is_sys_pc2epc] => :_FPUUnit_io_resp_bits_uop_is_sys_pc2epc
  port [:FPUUnit, :io_resp_bits_uop_is_unique] => :_FPUUnit_io_resp_bits_uop_is_unique
  port [:FPUUnit, :io_resp_bits_uop_flush_on_commit] => :_FPUUnit_io_resp_bits_uop_flush_on_commit
  port [:FPUUnit, :io_resp_bits_uop_ldst_is_rs1] => :_FPUUnit_io_resp_bits_uop_ldst_is_rs1
  port [:FPUUnit, :io_resp_bits_uop_ldst] => :_FPUUnit_io_resp_bits_uop_ldst
  port [:FPUUnit, :io_resp_bits_uop_lrs1] => :_FPUUnit_io_resp_bits_uop_lrs1
  port [:FPUUnit, :io_resp_bits_uop_lrs2] => :_FPUUnit_io_resp_bits_uop_lrs2
  port [:FPUUnit, :io_resp_bits_uop_lrs3] => :_FPUUnit_io_resp_bits_uop_lrs3
  port [:FPUUnit, :io_resp_bits_uop_ldst_val] => :_FPUUnit_io_resp_bits_uop_ldst_val
  port [:FPUUnit, :io_resp_bits_uop_dst_rtype] => :_FPUUnit_io_resp_bits_uop_dst_rtype
  port [:FPUUnit, :io_resp_bits_uop_lrs1_rtype] => :_FPUUnit_io_resp_bits_uop_lrs1_rtype
  port [:FPUUnit, :io_resp_bits_uop_lrs2_rtype] => :_FPUUnit_io_resp_bits_uop_lrs2_rtype
  port [:FPUUnit, :io_resp_bits_uop_frs3_en] => :_FPUUnit_io_resp_bits_uop_frs3_en
  port [:FPUUnit, :io_resp_bits_uop_fp_val] => :_FPUUnit_io_resp_bits_uop_fp_val
  port [:FPUUnit, :io_resp_bits_uop_fp_single] => :_FPUUnit_io_resp_bits_uop_fp_single
  port [:FPUUnit, :io_resp_bits_uop_xcpt_pf_if] => :_FPUUnit_io_resp_bits_uop_xcpt_pf_if
  port [:FPUUnit, :io_resp_bits_uop_xcpt_ae_if] => :_FPUUnit_io_resp_bits_uop_xcpt_ae_if
  port [:FPUUnit, :io_resp_bits_uop_xcpt_ma_if] => :_FPUUnit_io_resp_bits_uop_xcpt_ma_if
  port [:FPUUnit, :io_resp_bits_uop_bp_debug_if] => :_FPUUnit_io_resp_bits_uop_bp_debug_if
  port [:FPUUnit, :io_resp_bits_uop_bp_xcpt_if] => :_FPUUnit_io_resp_bits_uop_bp_xcpt_if
  port [:FPUUnit, :io_resp_bits_uop_debug_fsrc] => :_FPUUnit_io_resp_bits_uop_debug_fsrc
  port [:FPUUnit, :io_resp_bits_uop_debug_tsrc] => :_FPUUnit_io_resp_bits_uop_debug_tsrc
  port [:FPUUnit, :io_resp_bits_data] => :_FPUUnit_io_resp_bits_data
  port [:FPUUnit, :io_resp_bits_fflags_valid] => :_FPUUnit_io_resp_bits_fflags_valid
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_uopc] => :_FPUUnit_io_resp_bits_fflags_bits_uop_uopc
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_inst] => :_FPUUnit_io_resp_bits_fflags_bits_uop_inst
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_debug_inst] => :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_inst
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_rvc] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_rvc
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_debug_pc] => :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_pc
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_iq_type] => :_FPUUnit_io_resp_bits_fflags_bits_uop_iq_type
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_fu_code] => :_FPUUnit_io_resp_bits_fflags_bits_uop_fu_code
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_br_type] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_br_type
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_op1_sel] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op1_sel
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_op2_sel] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op2_sel
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_imm_sel] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_imm_sel
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_op_fcn] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op_fcn
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_fcn_dw] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_fcn_dw
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_csr_cmd] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_csr_cmd
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_is_load] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_load
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_is_sta] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_sta
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ctrl_is_std] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_std
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_iw_state] => :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_state
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_iw_p1_poisoned] => :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_p1_poisoned
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_iw_p2_poisoned] => :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_p2_poisoned
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_br] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_br
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_jalr] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_jalr
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_jal] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_jal
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_sfb] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_sfb
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_br_mask] => :_FPUUnit_io_resp_bits_fflags_bits_uop_br_mask
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_br_tag] => :_FPUUnit_io_resp_bits_fflags_bits_uop_br_tag
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ftq_idx] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ftq_idx
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_edge_inst] => :_FPUUnit_io_resp_bits_fflags_bits_uop_edge_inst
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_pc_lob] => :_FPUUnit_io_resp_bits_fflags_bits_uop_pc_lob
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_taken] => :_FPUUnit_io_resp_bits_fflags_bits_uop_taken
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_imm_packed] => :_FPUUnit_io_resp_bits_fflags_bits_uop_imm_packed
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_csr_addr] => :_FPUUnit_io_resp_bits_fflags_bits_uop_csr_addr
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_rob_idx] => :_FPUUnit_io_resp_bits_fflags_bits_uop_rob_idx
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ldq_idx] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ldq_idx
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_stq_idx] => :_FPUUnit_io_resp_bits_fflags_bits_uop_stq_idx
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_rxq_idx] => :_FPUUnit_io_resp_bits_fflags_bits_uop_rxq_idx
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_pdst] => :_FPUUnit_io_resp_bits_fflags_bits_uop_pdst
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_prs1] => :_FPUUnit_io_resp_bits_fflags_bits_uop_prs1
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_prs2] => :_FPUUnit_io_resp_bits_fflags_bits_uop_prs2
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_prs3] => :_FPUUnit_io_resp_bits_fflags_bits_uop_prs3
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ppred] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ppred
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_prs1_busy] => :_FPUUnit_io_resp_bits_fflags_bits_uop_prs1_busy
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_prs2_busy] => :_FPUUnit_io_resp_bits_fflags_bits_uop_prs2_busy
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_prs3_busy] => :_FPUUnit_io_resp_bits_fflags_bits_uop_prs3_busy
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ppred_busy] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ppred_busy
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_stale_pdst] => :_FPUUnit_io_resp_bits_fflags_bits_uop_stale_pdst
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_exception] => :_FPUUnit_io_resp_bits_fflags_bits_uop_exception
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_exc_cause] => :_FPUUnit_io_resp_bits_fflags_bits_uop_exc_cause
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_bypassable] => :_FPUUnit_io_resp_bits_fflags_bits_uop_bypassable
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_mem_cmd] => :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_cmd
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_mem_size] => :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_size
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_mem_signed] => :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_signed
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_fence] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_fence
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_fencei] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_fencei
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_amo] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_amo
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_uses_ldq] => :_FPUUnit_io_resp_bits_fflags_bits_uop_uses_ldq
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_uses_stq] => :_FPUUnit_io_resp_bits_fflags_bits_uop_uses_stq
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_sys_pc2epc] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_sys_pc2epc
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_is_unique] => :_FPUUnit_io_resp_bits_fflags_bits_uop_is_unique
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_flush_on_commit] => :_FPUUnit_io_resp_bits_fflags_bits_uop_flush_on_commit
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ldst_is_rs1] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst_is_rs1
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ldst] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_lrs1] => :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs1
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_lrs2] => :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs2
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_lrs3] => :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs3
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_ldst_val] => :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst_val
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_dst_rtype] => :_FPUUnit_io_resp_bits_fflags_bits_uop_dst_rtype
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_lrs1_rtype] => :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs1_rtype
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_lrs2_rtype] => :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs2_rtype
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_frs3_en] => :_FPUUnit_io_resp_bits_fflags_bits_uop_frs3_en
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_fp_val] => :_FPUUnit_io_resp_bits_fflags_bits_uop_fp_val
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_fp_single] => :_FPUUnit_io_resp_bits_fflags_bits_uop_fp_single
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_xcpt_pf_if] => :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_pf_if
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_xcpt_ae_if] => :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_ae_if
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_xcpt_ma_if] => :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_ma_if
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_bp_debug_if] => :_FPUUnit_io_resp_bits_fflags_bits_uop_bp_debug_if
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_bp_xcpt_if] => :_FPUUnit_io_resp_bits_fflags_bits_uop_bp_xcpt_if
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_debug_fsrc] => :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_fsrc
  port [:FPUUnit, :io_resp_bits_fflags_bits_uop_debug_tsrc] => :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_tsrc
  port [:FPUUnit, :io_resp_bits_fflags_bits_flags] => :_FPUUnit_io_resp_bits_fflags_bits_flags
  port :io_brupdate_b1_resolve_mask => [:FPUUnit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:FPUUnit, :io_brupdate_b1_mispredict_mask]
  port :io_fcsr_rm => [:FPUUnit, :io_fcsr_rm]

  instance :FDivSqrtUnit, FDivSqrtUnit
  port :clock => [:FDivSqrtUnit, :clock]
  port :reset => [:FDivSqrtUnit, :reset]
  port [:FDivSqrtUnit, :io_req_ready] => :_FDivSqrtUnit_io_req_ready
  port :FDivSqrtUnit_io_req_valid => [:FDivSqrtUnit, :io_req_valid]
  port :io_req_bits_uop_uopc => [:FDivSqrtUnit, :io_req_bits_uop_uopc]
  port :io_req_bits_uop_br_mask => [:FDivSqrtUnit, :io_req_bits_uop_br_mask]
  port :io_req_bits_uop_imm_packed => [:FDivSqrtUnit, :io_req_bits_uop_imm_packed]
  port :io_req_bits_uop_rob_idx => [:FDivSqrtUnit, :io_req_bits_uop_rob_idx]
  port :io_req_bits_uop_pdst => [:FDivSqrtUnit, :io_req_bits_uop_pdst]
  port :io_req_bits_uop_is_amo => [:FDivSqrtUnit, :io_req_bits_uop_is_amo]
  port :io_req_bits_uop_uses_ldq => [:FDivSqrtUnit, :io_req_bits_uop_uses_ldq]
  port :io_req_bits_uop_uses_stq => [:FDivSqrtUnit, :io_req_bits_uop_uses_stq]
  port :io_req_bits_uop_dst_rtype => [:FDivSqrtUnit, :io_req_bits_uop_dst_rtype]
  port :io_req_bits_uop_fp_val => [:FDivSqrtUnit, :io_req_bits_uop_fp_val]
  port :io_req_bits_rs1_data => [:FDivSqrtUnit, :io_req_bits_rs1_data]
  port :io_req_bits_rs2_data => [:FDivSqrtUnit, :io_req_bits_rs2_data]
  port :io_req_bits_kill => [:FDivSqrtUnit, :io_req_bits_kill]
  port :FDivSqrtUnit_io_resp_ready => [:FDivSqrtUnit, :io_resp_ready]
  port [:FDivSqrtUnit, :io_resp_valid] => :_FDivSqrtUnit_io_resp_valid
  port [:FDivSqrtUnit, :io_resp_bits_uop_rob_idx] => :_FDivSqrtUnit_io_resp_bits_uop_rob_idx
  port [:FDivSqrtUnit, :io_resp_bits_uop_pdst] => :_FDivSqrtUnit_io_resp_bits_uop_pdst
  port [:FDivSqrtUnit, :io_resp_bits_uop_is_amo] => :_FDivSqrtUnit_io_resp_bits_uop_is_amo
  port [:FDivSqrtUnit, :io_resp_bits_uop_uses_ldq] => :_FDivSqrtUnit_io_resp_bits_uop_uses_ldq
  port [:FDivSqrtUnit, :io_resp_bits_uop_uses_stq] => :_FDivSqrtUnit_io_resp_bits_uop_uses_stq
  port [:FDivSqrtUnit, :io_resp_bits_uop_dst_rtype] => :_FDivSqrtUnit_io_resp_bits_uop_dst_rtype
  port [:FDivSqrtUnit, :io_resp_bits_uop_fp_val] => :_FDivSqrtUnit_io_resp_bits_uop_fp_val
  port [:FDivSqrtUnit, :io_resp_bits_data] => :_FDivSqrtUnit_io_resp_bits_data
  port [:FDivSqrtUnit, :io_resp_bits_fflags_valid] => :_FDivSqrtUnit_io_resp_bits_fflags_valid
  port [:FDivSqrtUnit, :io_resp_bits_fflags_bits_uop_rob_idx] => :_FDivSqrtUnit_io_resp_bits_fflags_bits_uop_rob_idx
  port [:FDivSqrtUnit, :io_resp_bits_fflags_bits_flags] => :_FDivSqrtUnit_io_resp_bits_fflags_bits_flags
  port :io_brupdate_b1_resolve_mask => [:FDivSqrtUnit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:FDivSqrtUnit, :io_brupdate_b1_mispredict_mask]
  port :io_fcsr_rm => [:FDivSqrtUnit, :io_fcsr_rm]

  instance :queue, BranchKillableQueue4
  port :clock => [:queue, :clock]
  port :reset => [:queue, :reset]
  port [:queue, :io_enq_ready] => :_queue_io_enq_ready
  port :queue_io_enq_valid => [:queue, :io_enq_valid]
  port :_FPUUnit_io_resp_bits_uop_uopc => [:queue, :io_enq_bits_uop_uopc]
  port :_FPUUnit_io_resp_bits_uop_inst => [:queue, :io_enq_bits_uop_inst]
  port :_FPUUnit_io_resp_bits_uop_debug_inst => [:queue, :io_enq_bits_uop_debug_inst]
  port :_FPUUnit_io_resp_bits_uop_is_rvc => [:queue, :io_enq_bits_uop_is_rvc]
  port :_FPUUnit_io_resp_bits_uop_debug_pc => [:queue, :io_enq_bits_uop_debug_pc]
  port :_FPUUnit_io_resp_bits_uop_iq_type => [:queue, :io_enq_bits_uop_iq_type]
  port :_FPUUnit_io_resp_bits_uop_fu_code => [:queue, :io_enq_bits_uop_fu_code]
  port :_FPUUnit_io_resp_bits_uop_ctrl_br_type => [:queue, :io_enq_bits_uop_ctrl_br_type]
  port :_FPUUnit_io_resp_bits_uop_ctrl_op1_sel => [:queue, :io_enq_bits_uop_ctrl_op1_sel]
  port :_FPUUnit_io_resp_bits_uop_ctrl_op2_sel => [:queue, :io_enq_bits_uop_ctrl_op2_sel]
  port :_FPUUnit_io_resp_bits_uop_ctrl_imm_sel => [:queue, :io_enq_bits_uop_ctrl_imm_sel]
  port :_FPUUnit_io_resp_bits_uop_ctrl_op_fcn => [:queue, :io_enq_bits_uop_ctrl_op_fcn]
  port :_FPUUnit_io_resp_bits_uop_ctrl_fcn_dw => [:queue, :io_enq_bits_uop_ctrl_fcn_dw]
  port :_FPUUnit_io_resp_bits_uop_ctrl_csr_cmd => [:queue, :io_enq_bits_uop_ctrl_csr_cmd]
  port :_FPUUnit_io_resp_bits_uop_ctrl_is_load => [:queue, :io_enq_bits_uop_ctrl_is_load]
  port :_FPUUnit_io_resp_bits_uop_ctrl_is_sta => [:queue, :io_enq_bits_uop_ctrl_is_sta]
  port :_FPUUnit_io_resp_bits_uop_ctrl_is_std => [:queue, :io_enq_bits_uop_ctrl_is_std]
  port :_FPUUnit_io_resp_bits_uop_iw_state => [:queue, :io_enq_bits_uop_iw_state]
  port :_FPUUnit_io_resp_bits_uop_iw_p1_poisoned => [:queue, :io_enq_bits_uop_iw_p1_poisoned]
  port :_FPUUnit_io_resp_bits_uop_iw_p2_poisoned => [:queue, :io_enq_bits_uop_iw_p2_poisoned]
  port :_FPUUnit_io_resp_bits_uop_is_br => [:queue, :io_enq_bits_uop_is_br]
  port :_FPUUnit_io_resp_bits_uop_is_jalr => [:queue, :io_enq_bits_uop_is_jalr]
  port :_FPUUnit_io_resp_bits_uop_is_jal => [:queue, :io_enq_bits_uop_is_jal]
  port :_FPUUnit_io_resp_bits_uop_is_sfb => [:queue, :io_enq_bits_uop_is_sfb]
  port :_FPUUnit_io_resp_bits_uop_br_mask => [:queue, :io_enq_bits_uop_br_mask]
  port :_FPUUnit_io_resp_bits_uop_br_tag => [:queue, :io_enq_bits_uop_br_tag]
  port :_FPUUnit_io_resp_bits_uop_ftq_idx => [:queue, :io_enq_bits_uop_ftq_idx]
  port :_FPUUnit_io_resp_bits_uop_edge_inst => [:queue, :io_enq_bits_uop_edge_inst]
  port :_FPUUnit_io_resp_bits_uop_pc_lob => [:queue, :io_enq_bits_uop_pc_lob]
  port :_FPUUnit_io_resp_bits_uop_taken => [:queue, :io_enq_bits_uop_taken]
  port :_FPUUnit_io_resp_bits_uop_imm_packed => [:queue, :io_enq_bits_uop_imm_packed]
  port :_FPUUnit_io_resp_bits_uop_csr_addr => [:queue, :io_enq_bits_uop_csr_addr]
  port :_FPUUnit_io_resp_bits_uop_rob_idx => [:queue, :io_enq_bits_uop_rob_idx]
  port :_FPUUnit_io_resp_bits_uop_ldq_idx => [:queue, :io_enq_bits_uop_ldq_idx]
  port :_FPUUnit_io_resp_bits_uop_stq_idx => [:queue, :io_enq_bits_uop_stq_idx]
  port :_FPUUnit_io_resp_bits_uop_rxq_idx => [:queue, :io_enq_bits_uop_rxq_idx]
  port :_FPUUnit_io_resp_bits_uop_pdst => [:queue, :io_enq_bits_uop_pdst]
  port :_FPUUnit_io_resp_bits_uop_prs1 => [:queue, :io_enq_bits_uop_prs1]
  port :_FPUUnit_io_resp_bits_uop_prs2 => [:queue, :io_enq_bits_uop_prs2]
  port :_FPUUnit_io_resp_bits_uop_prs3 => [:queue, :io_enq_bits_uop_prs3]
  port :_FPUUnit_io_resp_bits_uop_ppred => [:queue, :io_enq_bits_uop_ppred]
  port :_FPUUnit_io_resp_bits_uop_prs1_busy => [:queue, :io_enq_bits_uop_prs1_busy]
  port :_FPUUnit_io_resp_bits_uop_prs2_busy => [:queue, :io_enq_bits_uop_prs2_busy]
  port :_FPUUnit_io_resp_bits_uop_prs3_busy => [:queue, :io_enq_bits_uop_prs3_busy]
  port :_FPUUnit_io_resp_bits_uop_ppred_busy => [:queue, :io_enq_bits_uop_ppred_busy]
  port :_FPUUnit_io_resp_bits_uop_stale_pdst => [:queue, :io_enq_bits_uop_stale_pdst]
  port :_FPUUnit_io_resp_bits_uop_exception => [:queue, :io_enq_bits_uop_exception]
  port :_FPUUnit_io_resp_bits_uop_exc_cause => [:queue, :io_enq_bits_uop_exc_cause]
  port :_FPUUnit_io_resp_bits_uop_bypassable => [:queue, :io_enq_bits_uop_bypassable]
  port :_FPUUnit_io_resp_bits_uop_mem_cmd => [:queue, :io_enq_bits_uop_mem_cmd]
  port :_FPUUnit_io_resp_bits_uop_mem_size => [:queue, :io_enq_bits_uop_mem_size]
  port :_FPUUnit_io_resp_bits_uop_mem_signed => [:queue, :io_enq_bits_uop_mem_signed]
  port :_FPUUnit_io_resp_bits_uop_is_fence => [:queue, :io_enq_bits_uop_is_fence]
  port :_FPUUnit_io_resp_bits_uop_is_fencei => [:queue, :io_enq_bits_uop_is_fencei]
  port :_FPUUnit_io_resp_bits_uop_is_amo => [:queue, :io_enq_bits_uop_is_amo]
  port :_FPUUnit_io_resp_bits_uop_uses_ldq => [:queue, :io_enq_bits_uop_uses_ldq]
  port :_FPUUnit_io_resp_bits_uop_uses_stq => [:queue, :io_enq_bits_uop_uses_stq]
  port :_FPUUnit_io_resp_bits_uop_is_sys_pc2epc => [:queue, :io_enq_bits_uop_is_sys_pc2epc]
  port :_FPUUnit_io_resp_bits_uop_is_unique => [:queue, :io_enq_bits_uop_is_unique]
  port :_FPUUnit_io_resp_bits_uop_flush_on_commit => [:queue, :io_enq_bits_uop_flush_on_commit]
  port :_FPUUnit_io_resp_bits_uop_ldst_is_rs1 => [:queue, :io_enq_bits_uop_ldst_is_rs1]
  port :_FPUUnit_io_resp_bits_uop_ldst => [:queue, :io_enq_bits_uop_ldst]
  port :_FPUUnit_io_resp_bits_uop_lrs1 => [:queue, :io_enq_bits_uop_lrs1]
  port :_FPUUnit_io_resp_bits_uop_lrs2 => [:queue, :io_enq_bits_uop_lrs2]
  port :_FPUUnit_io_resp_bits_uop_lrs3 => [:queue, :io_enq_bits_uop_lrs3]
  port :_FPUUnit_io_resp_bits_uop_ldst_val => [:queue, :io_enq_bits_uop_ldst_val]
  port :_FPUUnit_io_resp_bits_uop_dst_rtype => [:queue, :io_enq_bits_uop_dst_rtype]
  port :_FPUUnit_io_resp_bits_uop_lrs1_rtype => [:queue, :io_enq_bits_uop_lrs1_rtype]
  port :_FPUUnit_io_resp_bits_uop_lrs2_rtype => [:queue, :io_enq_bits_uop_lrs2_rtype]
  port :_FPUUnit_io_resp_bits_uop_frs3_en => [:queue, :io_enq_bits_uop_frs3_en]
  port :_FPUUnit_io_resp_bits_uop_fp_val => [:queue, :io_enq_bits_uop_fp_val]
  port :_FPUUnit_io_resp_bits_uop_fp_single => [:queue, :io_enq_bits_uop_fp_single]
  port :_FPUUnit_io_resp_bits_uop_xcpt_pf_if => [:queue, :io_enq_bits_uop_xcpt_pf_if]
  port :_FPUUnit_io_resp_bits_uop_xcpt_ae_if => [:queue, :io_enq_bits_uop_xcpt_ae_if]
  port :_FPUUnit_io_resp_bits_uop_xcpt_ma_if => [:queue, :io_enq_bits_uop_xcpt_ma_if]
  port :_FPUUnit_io_resp_bits_uop_bp_debug_if => [:queue, :io_enq_bits_uop_bp_debug_if]
  port :_FPUUnit_io_resp_bits_uop_bp_xcpt_if => [:queue, :io_enq_bits_uop_bp_xcpt_if]
  port :_FPUUnit_io_resp_bits_uop_debug_fsrc => [:queue, :io_enq_bits_uop_debug_fsrc]
  port :_FPUUnit_io_resp_bits_uop_debug_tsrc => [:queue, :io_enq_bits_uop_debug_tsrc]
  port :_FPUUnit_io_resp_bits_data => [:queue, :io_enq_bits_data]
  port :_FPUUnit_io_resp_bits_fflags_valid => [:queue, :io_enq_bits_fflags_valid]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_uopc => [:queue, :io_enq_bits_fflags_bits_uop_uopc]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_inst => [:queue, :io_enq_bits_fflags_bits_uop_inst]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_inst => [:queue, :io_enq_bits_fflags_bits_uop_debug_inst]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_rvc => [:queue, :io_enq_bits_fflags_bits_uop_is_rvc]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_pc => [:queue, :io_enq_bits_fflags_bits_uop_debug_pc]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_iq_type => [:queue, :io_enq_bits_fflags_bits_uop_iq_type]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_fu_code => [:queue, :io_enq_bits_fflags_bits_uop_fu_code]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_br_type => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_br_type]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op1_sel => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_op1_sel]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op2_sel => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_op2_sel]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_imm_sel => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_imm_sel]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_op_fcn => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_op_fcn]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_fcn_dw => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_fcn_dw]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_csr_cmd => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_csr_cmd]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_load => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_is_load]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_sta => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_is_sta]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ctrl_is_std => [:queue, :io_enq_bits_fflags_bits_uop_ctrl_is_std]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_state => [:queue, :io_enq_bits_fflags_bits_uop_iw_state]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_p1_poisoned => [:queue, :io_enq_bits_fflags_bits_uop_iw_p1_poisoned]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_iw_p2_poisoned => [:queue, :io_enq_bits_fflags_bits_uop_iw_p2_poisoned]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_br => [:queue, :io_enq_bits_fflags_bits_uop_is_br]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_jalr => [:queue, :io_enq_bits_fflags_bits_uop_is_jalr]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_jal => [:queue, :io_enq_bits_fflags_bits_uop_is_jal]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_sfb => [:queue, :io_enq_bits_fflags_bits_uop_is_sfb]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_br_mask => [:queue, :io_enq_bits_fflags_bits_uop_br_mask]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_br_tag => [:queue, :io_enq_bits_fflags_bits_uop_br_tag]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ftq_idx => [:queue, :io_enq_bits_fflags_bits_uop_ftq_idx]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_edge_inst => [:queue, :io_enq_bits_fflags_bits_uop_edge_inst]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_pc_lob => [:queue, :io_enq_bits_fflags_bits_uop_pc_lob]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_taken => [:queue, :io_enq_bits_fflags_bits_uop_taken]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_imm_packed => [:queue, :io_enq_bits_fflags_bits_uop_imm_packed]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_csr_addr => [:queue, :io_enq_bits_fflags_bits_uop_csr_addr]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_rob_idx => [:queue, :io_enq_bits_fflags_bits_uop_rob_idx]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ldq_idx => [:queue, :io_enq_bits_fflags_bits_uop_ldq_idx]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_stq_idx => [:queue, :io_enq_bits_fflags_bits_uop_stq_idx]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_rxq_idx => [:queue, :io_enq_bits_fflags_bits_uop_rxq_idx]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_pdst => [:queue, :io_enq_bits_fflags_bits_uop_pdst]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_prs1 => [:queue, :io_enq_bits_fflags_bits_uop_prs1]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_prs2 => [:queue, :io_enq_bits_fflags_bits_uop_prs2]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_prs3 => [:queue, :io_enq_bits_fflags_bits_uop_prs3]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ppred => [:queue, :io_enq_bits_fflags_bits_uop_ppred]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_prs1_busy => [:queue, :io_enq_bits_fflags_bits_uop_prs1_busy]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_prs2_busy => [:queue, :io_enq_bits_fflags_bits_uop_prs2_busy]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_prs3_busy => [:queue, :io_enq_bits_fflags_bits_uop_prs3_busy]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ppred_busy => [:queue, :io_enq_bits_fflags_bits_uop_ppred_busy]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_stale_pdst => [:queue, :io_enq_bits_fflags_bits_uop_stale_pdst]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_exception => [:queue, :io_enq_bits_fflags_bits_uop_exception]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_exc_cause => [:queue, :io_enq_bits_fflags_bits_uop_exc_cause]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_bypassable => [:queue, :io_enq_bits_fflags_bits_uop_bypassable]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_cmd => [:queue, :io_enq_bits_fflags_bits_uop_mem_cmd]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_size => [:queue, :io_enq_bits_fflags_bits_uop_mem_size]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_mem_signed => [:queue, :io_enq_bits_fflags_bits_uop_mem_signed]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_fence => [:queue, :io_enq_bits_fflags_bits_uop_is_fence]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_fencei => [:queue, :io_enq_bits_fflags_bits_uop_is_fencei]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_amo => [:queue, :io_enq_bits_fflags_bits_uop_is_amo]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_uses_ldq => [:queue, :io_enq_bits_fflags_bits_uop_uses_ldq]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_uses_stq => [:queue, :io_enq_bits_fflags_bits_uop_uses_stq]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_sys_pc2epc => [:queue, :io_enq_bits_fflags_bits_uop_is_sys_pc2epc]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_is_unique => [:queue, :io_enq_bits_fflags_bits_uop_is_unique]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_flush_on_commit => [:queue, :io_enq_bits_fflags_bits_uop_flush_on_commit]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst_is_rs1 => [:queue, :io_enq_bits_fflags_bits_uop_ldst_is_rs1]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst => [:queue, :io_enq_bits_fflags_bits_uop_ldst]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs1 => [:queue, :io_enq_bits_fflags_bits_uop_lrs1]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs2 => [:queue, :io_enq_bits_fflags_bits_uop_lrs2]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs3 => [:queue, :io_enq_bits_fflags_bits_uop_lrs3]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_ldst_val => [:queue, :io_enq_bits_fflags_bits_uop_ldst_val]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_dst_rtype => [:queue, :io_enq_bits_fflags_bits_uop_dst_rtype]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs1_rtype => [:queue, :io_enq_bits_fflags_bits_uop_lrs1_rtype]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_lrs2_rtype => [:queue, :io_enq_bits_fflags_bits_uop_lrs2_rtype]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_frs3_en => [:queue, :io_enq_bits_fflags_bits_uop_frs3_en]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_fp_val => [:queue, :io_enq_bits_fflags_bits_uop_fp_val]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_fp_single => [:queue, :io_enq_bits_fflags_bits_uop_fp_single]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_pf_if => [:queue, :io_enq_bits_fflags_bits_uop_xcpt_pf_if]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_ae_if => [:queue, :io_enq_bits_fflags_bits_uop_xcpt_ae_if]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_xcpt_ma_if => [:queue, :io_enq_bits_fflags_bits_uop_xcpt_ma_if]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_bp_debug_if => [:queue, :io_enq_bits_fflags_bits_uop_bp_debug_if]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_bp_xcpt_if => [:queue, :io_enq_bits_fflags_bits_uop_bp_xcpt_if]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_fsrc => [:queue, :io_enq_bits_fflags_bits_uop_debug_fsrc]
  port :_FPUUnit_io_resp_bits_fflags_bits_uop_debug_tsrc => [:queue, :io_enq_bits_fflags_bits_uop_debug_tsrc]
  port :_FPUUnit_io_resp_bits_fflags_bits_flags => [:queue, :io_enq_bits_fflags_bits_flags]
  port :_resp_arb_io_in_0_ready => [:queue, :io_deq_ready]
  port [:queue, :io_deq_valid] => :_queue_io_deq_valid
  port [:queue, :io_deq_bits_uop_uopc] => :_queue_io_deq_bits_uop_uopc
  port [:queue, :io_deq_bits_uop_br_mask] => :_queue_io_deq_bits_uop_br_mask
  port [:queue, :io_deq_bits_uop_rob_idx] => :_queue_io_deq_bits_uop_rob_idx
  port [:queue, :io_deq_bits_uop_stq_idx] => :_queue_io_deq_bits_uop_stq_idx
  port [:queue, :io_deq_bits_uop_pdst] => :_queue_io_deq_bits_uop_pdst
  port [:queue, :io_deq_bits_uop_is_amo] => :_queue_io_deq_bits_uop_is_amo
  port [:queue, :io_deq_bits_uop_uses_stq] => :_queue_io_deq_bits_uop_uses_stq
  port [:queue, :io_deq_bits_uop_dst_rtype] => :_queue_io_deq_bits_uop_dst_rtype
  port [:queue, :io_deq_bits_uop_fp_val] => :_queue_io_deq_bits_uop_fp_val
  port [:queue, :io_deq_bits_data] => :_queue_io_deq_bits_data
  port [:queue, :io_deq_bits_predicated] => :_queue_io_deq_bits_predicated
  port [:queue, :io_deq_bits_fflags_valid] => :_queue_io_deq_bits_fflags_valid
  port [:queue, :io_deq_bits_fflags_bits_uop_rob_idx] => :_queue_io_deq_bits_fflags_bits_uop_rob_idx
  port [:queue, :io_deq_bits_fflags_bits_flags] => :_queue_io_deq_bits_fflags_bits_flags
  port :io_brupdate_b1_resolve_mask => [:queue, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:queue, :io_brupdate_b1_mispredict_mask]
  port :io_req_bits_kill => [:queue, :io_flush]
  port [:queue, :io_empty] => :_queue_io_empty

  instance :fp_sdq, BranchKillableQueue5
  port :clock => [:fp_sdq, :clock]
  port :reset => [:fp_sdq, :reset]
  port [:fp_sdq, :io_enq_ready] => :_fp_sdq_io_enq_ready
  port :fp_sdq_io_enq_valid => [:fp_sdq, :io_enq_valid]
  port :io_req_bits_uop_uopc => [:fp_sdq, :io_enq_bits_uop_uopc]
  port :io_req_bits_uop_inst => [:fp_sdq, :io_enq_bits_uop_inst]
  port :io_req_bits_uop_debug_inst => [:fp_sdq, :io_enq_bits_uop_debug_inst]
  port :io_req_bits_uop_is_rvc => [:fp_sdq, :io_enq_bits_uop_is_rvc]
  port :io_req_bits_uop_debug_pc => [:fp_sdq, :io_enq_bits_uop_debug_pc]
  port :io_req_bits_uop_iq_type => [:fp_sdq, :io_enq_bits_uop_iq_type]
  port :io_req_bits_uop_fu_code => [:fp_sdq, :io_enq_bits_uop_fu_code]
  port :io_req_bits_uop_ctrl_br_type => [:fp_sdq, :io_enq_bits_uop_ctrl_br_type]
  port :io_req_bits_uop_ctrl_op1_sel => [:fp_sdq, :io_enq_bits_uop_ctrl_op1_sel]
  port :io_req_bits_uop_ctrl_op2_sel => [:fp_sdq, :io_enq_bits_uop_ctrl_op2_sel]
  port :io_req_bits_uop_ctrl_imm_sel => [:fp_sdq, :io_enq_bits_uop_ctrl_imm_sel]
  port :io_req_bits_uop_ctrl_op_fcn => [:fp_sdq, :io_enq_bits_uop_ctrl_op_fcn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:fp_sdq, :io_enq_bits_uop_ctrl_fcn_dw]
  port :io_req_bits_uop_ctrl_csr_cmd => [:fp_sdq, :io_enq_bits_uop_ctrl_csr_cmd]
  port :io_req_bits_uop_ctrl_is_load => [:fp_sdq, :io_enq_bits_uop_ctrl_is_load]
  port :io_req_bits_uop_ctrl_is_sta => [:fp_sdq, :io_enq_bits_uop_ctrl_is_sta]
  port :io_req_bits_uop_ctrl_is_std => [:fp_sdq, :io_enq_bits_uop_ctrl_is_std]
  port :io_req_bits_uop_iw_state => [:fp_sdq, :io_enq_bits_uop_iw_state]
  port :io_req_bits_uop_iw_p1_poisoned => [:fp_sdq, :io_enq_bits_uop_iw_p1_poisoned]
  port :io_req_bits_uop_iw_p2_poisoned => [:fp_sdq, :io_enq_bits_uop_iw_p2_poisoned]
  port :io_req_bits_uop_is_br => [:fp_sdq, :io_enq_bits_uop_is_br]
  port :io_req_bits_uop_is_jalr => [:fp_sdq, :io_enq_bits_uop_is_jalr]
  port :io_req_bits_uop_is_jal => [:fp_sdq, :io_enq_bits_uop_is_jal]
  port :io_req_bits_uop_is_sfb => [:fp_sdq, :io_enq_bits_uop_is_sfb]
  port :io_req_bits_uop_br_mask => [:fp_sdq, :io_enq_bits_uop_br_mask]
  port :io_req_bits_uop_br_tag => [:fp_sdq, :io_enq_bits_uop_br_tag]
  port :io_req_bits_uop_ftq_idx => [:fp_sdq, :io_enq_bits_uop_ftq_idx]
  port :io_req_bits_uop_edge_inst => [:fp_sdq, :io_enq_bits_uop_edge_inst]
  port :io_req_bits_uop_pc_lob => [:fp_sdq, :io_enq_bits_uop_pc_lob]
  port :io_req_bits_uop_taken => [:fp_sdq, :io_enq_bits_uop_taken]
  port :io_req_bits_uop_imm_packed => [:fp_sdq, :io_enq_bits_uop_imm_packed]
  port :io_req_bits_uop_csr_addr => [:fp_sdq, :io_enq_bits_uop_csr_addr]
  port :io_req_bits_uop_rob_idx => [:fp_sdq, :io_enq_bits_uop_rob_idx]
  port :io_req_bits_uop_ldq_idx => [:fp_sdq, :io_enq_bits_uop_ldq_idx]
  port :io_req_bits_uop_stq_idx => [:fp_sdq, :io_enq_bits_uop_stq_idx]
  port :io_req_bits_uop_rxq_idx => [:fp_sdq, :io_enq_bits_uop_rxq_idx]
  port :io_req_bits_uop_pdst => [:fp_sdq, :io_enq_bits_uop_pdst]
  port :io_req_bits_uop_prs1 => [:fp_sdq, :io_enq_bits_uop_prs1]
  port :io_req_bits_uop_prs2 => [:fp_sdq, :io_enq_bits_uop_prs2]
  port :io_req_bits_uop_prs3 => [:fp_sdq, :io_enq_bits_uop_prs3]
  port :io_req_bits_uop_ppred => [:fp_sdq, :io_enq_bits_uop_ppred]
  port :io_req_bits_uop_prs1_busy => [:fp_sdq, :io_enq_bits_uop_prs1_busy]
  port :io_req_bits_uop_prs2_busy => [:fp_sdq, :io_enq_bits_uop_prs2_busy]
  port :io_req_bits_uop_prs3_busy => [:fp_sdq, :io_enq_bits_uop_prs3_busy]
  port :io_req_bits_uop_ppred_busy => [:fp_sdq, :io_enq_bits_uop_ppred_busy]
  port :io_req_bits_uop_stale_pdst => [:fp_sdq, :io_enq_bits_uop_stale_pdst]
  port :io_req_bits_uop_exception => [:fp_sdq, :io_enq_bits_uop_exception]
  port :io_req_bits_uop_exc_cause => [:fp_sdq, :io_enq_bits_uop_exc_cause]
  port :io_req_bits_uop_bypassable => [:fp_sdq, :io_enq_bits_uop_bypassable]
  port :io_req_bits_uop_mem_cmd => [:fp_sdq, :io_enq_bits_uop_mem_cmd]
  port :io_req_bits_uop_mem_size => [:fp_sdq, :io_enq_bits_uop_mem_size]
  port :io_req_bits_uop_mem_signed => [:fp_sdq, :io_enq_bits_uop_mem_signed]
  port :io_req_bits_uop_is_fence => [:fp_sdq, :io_enq_bits_uop_is_fence]
  port :io_req_bits_uop_is_fencei => [:fp_sdq, :io_enq_bits_uop_is_fencei]
  port :io_req_bits_uop_is_amo => [:fp_sdq, :io_enq_bits_uop_is_amo]
  port :io_req_bits_uop_uses_ldq => [:fp_sdq, :io_enq_bits_uop_uses_ldq]
  port :io_req_bits_uop_uses_stq => [:fp_sdq, :io_enq_bits_uop_uses_stq]
  port :io_req_bits_uop_is_sys_pc2epc => [:fp_sdq, :io_enq_bits_uop_is_sys_pc2epc]
  port :io_req_bits_uop_is_unique => [:fp_sdq, :io_enq_bits_uop_is_unique]
  port :io_req_bits_uop_flush_on_commit => [:fp_sdq, :io_enq_bits_uop_flush_on_commit]
  port :io_req_bits_uop_ldst_is_rs1 => [:fp_sdq, :io_enq_bits_uop_ldst_is_rs1]
  port :io_req_bits_uop_ldst => [:fp_sdq, :io_enq_bits_uop_ldst]
  port :io_req_bits_uop_lrs1 => [:fp_sdq, :io_enq_bits_uop_lrs1]
  port :io_req_bits_uop_lrs2 => [:fp_sdq, :io_enq_bits_uop_lrs2]
  port :io_req_bits_uop_lrs3 => [:fp_sdq, :io_enq_bits_uop_lrs3]
  port :io_req_bits_uop_ldst_val => [:fp_sdq, :io_enq_bits_uop_ldst_val]
  port :io_req_bits_uop_dst_rtype => [:fp_sdq, :io_enq_bits_uop_dst_rtype]
  port :io_req_bits_uop_lrs1_rtype => [:fp_sdq, :io_enq_bits_uop_lrs1_rtype]
  port :io_req_bits_uop_lrs2_rtype => [:fp_sdq, :io_enq_bits_uop_lrs2_rtype]
  port :io_req_bits_uop_frs3_en => [:fp_sdq, :io_enq_bits_uop_frs3_en]
  port :io_req_bits_uop_fp_val => [:fp_sdq, :io_enq_bits_uop_fp_val]
  port :io_req_bits_uop_fp_single => [:fp_sdq, :io_enq_bits_uop_fp_single]
  port :io_req_bits_uop_xcpt_pf_if => [:fp_sdq, :io_enq_bits_uop_xcpt_pf_if]
  port :io_req_bits_uop_xcpt_ae_if => [:fp_sdq, :io_enq_bits_uop_xcpt_ae_if]
  port :io_req_bits_uop_xcpt_ma_if => [:fp_sdq, :io_enq_bits_uop_xcpt_ma_if]
  port :io_req_bits_uop_bp_debug_if => [:fp_sdq, :io_enq_bits_uop_bp_debug_if]
  port :io_req_bits_uop_bp_xcpt_if => [:fp_sdq, :io_enq_bits_uop_bp_xcpt_if]
  port :io_req_bits_uop_debug_fsrc => [:fp_sdq, :io_enq_bits_uop_debug_fsrc]
  port :io_req_bits_uop_debug_tsrc => [:fp_sdq, :io_enq_bits_uop_debug_tsrc]
  port :fp_sdq_io_enq_bits_data => [:fp_sdq, :io_enq_bits_data]
  port :_resp_arb_io_in_1_ready => [:fp_sdq, :io_deq_ready]
  port [:fp_sdq, :io_deq_valid] => :_fp_sdq_io_deq_valid
  port [:fp_sdq, :io_deq_bits_uop_uopc] => :_fp_sdq_io_deq_bits_uop_uopc
  port [:fp_sdq, :io_deq_bits_uop_br_mask] => :_fp_sdq_io_deq_bits_uop_br_mask
  port [:fp_sdq, :io_deq_bits_uop_rob_idx] => :_fp_sdq_io_deq_bits_uop_rob_idx
  port [:fp_sdq, :io_deq_bits_uop_stq_idx] => :_fp_sdq_io_deq_bits_uop_stq_idx
  port [:fp_sdq, :io_deq_bits_uop_pdst] => :_fp_sdq_io_deq_bits_uop_pdst
  port [:fp_sdq, :io_deq_bits_uop_is_amo] => :_fp_sdq_io_deq_bits_uop_is_amo
  port [:fp_sdq, :io_deq_bits_uop_uses_stq] => :_fp_sdq_io_deq_bits_uop_uses_stq
  port [:fp_sdq, :io_deq_bits_uop_dst_rtype] => :_fp_sdq_io_deq_bits_uop_dst_rtype
  port [:fp_sdq, :io_deq_bits_uop_fp_val] => :_fp_sdq_io_deq_bits_uop_fp_val
  port [:fp_sdq, :io_deq_bits_data] => :_fp_sdq_io_deq_bits_data
  port [:fp_sdq, :io_deq_bits_predicated] => :_fp_sdq_io_deq_bits_predicated
  port [:fp_sdq, :io_deq_bits_fflags_valid] => :_fp_sdq_io_deq_bits_fflags_valid
  port [:fp_sdq, :io_deq_bits_fflags_bits_uop_rob_idx] => :_fp_sdq_io_deq_bits_fflags_bits_uop_rob_idx
  port [:fp_sdq, :io_deq_bits_fflags_bits_flags] => :_fp_sdq_io_deq_bits_fflags_bits_flags
  port :io_brupdate_b1_resolve_mask => [:fp_sdq, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:fp_sdq, :io_brupdate_b1_mispredict_mask]
  port :io_req_bits_kill => [:fp_sdq, :io_flush]
  port [:fp_sdq, :io_empty] => :_fp_sdq_io_empty

  instance :resp_arb, Arbiter2ExeUnitResp
  port [:resp_arb, :io_in_0_ready] => :_resp_arb_io_in_0_ready
  port :_queue_io_deq_valid => [:resp_arb, :io_in_0_valid]
  port :_queue_io_deq_bits_uop_uopc => [:resp_arb, :io_in_0_bits_uop_uopc]
  port :_queue_io_deq_bits_uop_br_mask => [:resp_arb, :io_in_0_bits_uop_br_mask]
  port :_queue_io_deq_bits_uop_rob_idx => [:resp_arb, :io_in_0_bits_uop_rob_idx]
  port :_queue_io_deq_bits_uop_stq_idx => [:resp_arb, :io_in_0_bits_uop_stq_idx]
  port :_queue_io_deq_bits_uop_pdst => [:resp_arb, :io_in_0_bits_uop_pdst]
  port :_queue_io_deq_bits_uop_is_amo => [:resp_arb, :io_in_0_bits_uop_is_amo]
  port :_queue_io_deq_bits_uop_uses_stq => [:resp_arb, :io_in_0_bits_uop_uses_stq]
  port :_queue_io_deq_bits_uop_dst_rtype => [:resp_arb, :io_in_0_bits_uop_dst_rtype]
  port :_queue_io_deq_bits_uop_fp_val => [:resp_arb, :io_in_0_bits_uop_fp_val]
  port :_queue_io_deq_bits_data => [:resp_arb, :io_in_0_bits_data]
  port :_queue_io_deq_bits_predicated => [:resp_arb, :io_in_0_bits_predicated]
  port :_queue_io_deq_bits_fflags_valid => [:resp_arb, :io_in_0_bits_fflags_valid]
  port :_queue_io_deq_bits_fflags_bits_uop_rob_idx => [:resp_arb, :io_in_0_bits_fflags_bits_uop_rob_idx]
  port :_queue_io_deq_bits_fflags_bits_flags => [:resp_arb, :io_in_0_bits_fflags_bits_flags]
  port [:resp_arb, :io_in_1_ready] => :_resp_arb_io_in_1_ready
  port :_fp_sdq_io_deq_valid => [:resp_arb, :io_in_1_valid]
  port :_fp_sdq_io_deq_bits_uop_uopc => [:resp_arb, :io_in_1_bits_uop_uopc]
  port :_fp_sdq_io_deq_bits_uop_br_mask => [:resp_arb, :io_in_1_bits_uop_br_mask]
  port :_fp_sdq_io_deq_bits_uop_rob_idx => [:resp_arb, :io_in_1_bits_uop_rob_idx]
  port :_fp_sdq_io_deq_bits_uop_stq_idx => [:resp_arb, :io_in_1_bits_uop_stq_idx]
  port :_fp_sdq_io_deq_bits_uop_pdst => [:resp_arb, :io_in_1_bits_uop_pdst]
  port :_fp_sdq_io_deq_bits_uop_is_amo => [:resp_arb, :io_in_1_bits_uop_is_amo]
  port :_fp_sdq_io_deq_bits_uop_uses_stq => [:resp_arb, :io_in_1_bits_uop_uses_stq]
  port :_fp_sdq_io_deq_bits_uop_dst_rtype => [:resp_arb, :io_in_1_bits_uop_dst_rtype]
  port :_fp_sdq_io_deq_bits_uop_fp_val => [:resp_arb, :io_in_1_bits_uop_fp_val]
  port :_fp_sdq_io_deq_bits_data => [:resp_arb, :io_in_1_bits_data]
  port :_fp_sdq_io_deq_bits_predicated => [:resp_arb, :io_in_1_bits_predicated]
  port :_fp_sdq_io_deq_bits_fflags_valid => [:resp_arb, :io_in_1_bits_fflags_valid]
  port :_fp_sdq_io_deq_bits_fflags_bits_uop_rob_idx => [:resp_arb, :io_in_1_bits_fflags_bits_uop_rob_idx]
  port :_fp_sdq_io_deq_bits_fflags_bits_flags => [:resp_arb, :io_in_1_bits_fflags_bits_flags]
  port :io_ll_iresp_ready => [:resp_arb, :io_out_ready]
  port [:resp_arb, :io_out_valid] => :io_ll_iresp_valid
  port [:resp_arb, :io_out_bits_uop_uopc] => :io_ll_iresp_bits_uop_uopc
  port [:resp_arb, :io_out_bits_uop_br_mask] => :io_ll_iresp_bits_uop_br_mask
  port [:resp_arb, :io_out_bits_uop_rob_idx] => :io_ll_iresp_bits_uop_rob_idx
  port [:resp_arb, :io_out_bits_uop_stq_idx] => :io_ll_iresp_bits_uop_stq_idx
  port [:resp_arb, :io_out_bits_uop_pdst] => :io_ll_iresp_bits_uop_pdst
  port [:resp_arb, :io_out_bits_uop_is_amo] => :io_ll_iresp_bits_uop_is_amo
  port [:resp_arb, :io_out_bits_uop_uses_stq] => :io_ll_iresp_bits_uop_uses_stq
  port [:resp_arb, :io_out_bits_uop_dst_rtype] => :io_ll_iresp_bits_uop_dst_rtype
  port [:resp_arb, :io_out_bits_data] => :io_ll_iresp_bits_data
  port [:resp_arb, :io_out_bits_predicated] => :io_ll_iresp_bits_predicated

  behavior do
    fdiv_busy <= ((~_FDivSqrtUnit_io_req_ready) | (io_req_valid & io_req_bits_uop_fu_code[7]))
    fp_sdq_io_enq_valid <= ((io_req_valid & (io_req_bits_uop_uopc == lit(2, width: 7))) & ((io_brupdate_b1_mispredict_mask & io_req_bits_uop_br_mask) == lit(0, width: 8)))
    fp_sdq_io_enq_bits_data_unrecoded_rawIn_isInf <= (reduce_and(io_req_bits_rs2_data[63..62]) & (~io_req_bits_rs2_data[61]))
    fp_sdq_io_enq_bits_data_unrecoded_isSubnormal <= cat(lit(0, width: 1), io_req_bits_rs2_data[63..52]).slt(lit(0x402, width: 13))
    _fp_sdq_io_enq_bits_data_unrecoded_denormFract_T_1 <= (cat(lit(0, width: 1), reduce_or(io_req_bits_rs2_data[63..61]), io_req_bits_rs2_data[51..1]) >> (lit(1, width: 6) - io_req_bits_rs2_data[57..52]))
    _fp_sdq_io_enq_bits_data_unrecoded_fractout_1 = mux(fp_sdq_io_enq_bits_data_unrecoded_rawIn_isInf, lit(0, width: 52), io_req_bits_rs2_data[51..0])
    fp_sdq_io_enq_bits_data_unrecoded_fractOut <= mux(fp_sdq_io_enq_bits_data_unrecoded_isSubnormal, _fp_sdq_io_enq_bits_data_unrecoded_denormFract_T_1[51..0], _fp_sdq_io_enq_bits_data_unrecoded_fractout_1)
    _fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isSpecial_T <= cat(io_req_bits_rs2_data[52], io_req_bits_rs2_data[30])
    fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isInf <= (reduce_and(_fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isSpecial_T) & (~io_req_bits_rs2_data[29]))
    fp_sdq_io_enq_bits_data_prevUnrecoded_isSubnormal <= cat(lit(0, width: 1), io_req_bits_rs2_data[52], io_req_bits_rs2_data[30..23]).slt(lit(130, width: 10))
    __fp_sdq_io_enq_bits_data_prevunrecoded_denormfract_t_1_2 = cat(
      lit(0, width: 1), reduce_or(cat(io_req_bits_rs2_data[52], io_req_bits_rs2_data[30..29])),
      io_req_bits_rs2_data[22..1]
    )
    _fp_sdq_io_enq_bits_data_prevUnrecoded_denormFract_T_1 <= (__fp_sdq_io_enq_bits_data_prevunrecoded_denormfract_t_1_2 >> (lit(1, width: 5) - io_req_bits_rs2_data[27..23]))
    _fpiu_busy_T <= (_queue_io_empty & _fp_sdq_io_empty)
    io_fu_types <= cat(_fpiu_busy_T, lit(0, width: 1), (~fdiv_busy), lit(64, width: 7))
    io_fresp_valid <= ((_FPUUnit_io_resp_valid | _FDivSqrtUnit_io_resp_valid) & (~(_FPUUnit_io_resp_valid & _FPUUnit_io_resp_bits_uop_fu_code[9])))
    io_fresp_bits_uop_rob_idx <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_uop_rob_idx, _FDivSqrtUnit_io_resp_bits_uop_rob_idx)
    io_fresp_bits_uop_pdst <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_uop_pdst, _FDivSqrtUnit_io_resp_bits_uop_pdst)
    io_fresp_bits_uop_is_amo <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_uop_is_amo, _FDivSqrtUnit_io_resp_bits_uop_is_amo)
    io_fresp_bits_uop_uses_ldq <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_uop_uses_ldq, _FDivSqrtUnit_io_resp_bits_uop_uses_ldq)
    io_fresp_bits_uop_uses_stq <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_uop_uses_stq, _FDivSqrtUnit_io_resp_bits_uop_uses_stq)
    io_fresp_bits_uop_dst_rtype <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_uop_dst_rtype, _FDivSqrtUnit_io_resp_bits_uop_dst_rtype)
    io_fresp_bits_uop_fp_val <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_uop_fp_val, _FDivSqrtUnit_io_resp_bits_uop_fp_val)
    io_fresp_bits_data <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_data, _FDivSqrtUnit_io_resp_bits_data)
    io_fresp_bits_fflags_valid <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_fflags_valid, _FDivSqrtUnit_io_resp_bits_fflags_valid)
    io_fresp_bits_fflags_bits_uop_rob_idx <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_fflags_bits_uop_rob_idx, _FDivSqrtUnit_io_resp_bits_fflags_bits_uop_rob_idx)
    io_fresp_bits_fflags_bits_flags <= mux(_FPUUnit_io_resp_valid, _FPUUnit_io_resp_bits_fflags_bits_flags, _FDivSqrtUnit_io_resp_bits_fflags_bits_flags)
    self.FPUUnit_io_req_valid <= (io_req_valid & reduce_or(cat(io_req_bits_uop_fu_code[6], io_req_bits_uop_fu_code[9])))
    self.FDivSqrtUnit_io_req_valid <= (io_req_valid & io_req_bits_uop_fu_code[7])
    self.FDivSqrtUnit_io_resp_ready <= (~_FPUUnit_io_resp_valid)
    queue_io_enq_valid <= ((_FPUUnit_io_resp_valid & _FPUUnit_io_resp_bits_uop_fu_code[9]) & (_FPUUnit_io_resp_bits_uop_uopc != lit(2, width: 7)))
    _fp_sdq_io_enq_bits_data_3 = mux(fp_sdq_io_enq_bits_data_unrecoded_isSubnormal, lit(0, width: 11), (io_req_bits_rs2_data[62..52] + lit(0x3ff, width: 11)).resize(11))
    _fp_sdq_io_enq_bits_data_4 = ((reduce_and(io_req_bits_rs2_data[63..62]) & io_req_bits_rs2_data[61]) | fp_sdq_io_enq_bits_data_unrecoded_rawIn_isInf)
    _fp_sdq_io_enq_bits_data_5 = mux(fp_sdq_io_enq_bits_data_prevUnrecoded_isSubnormal, lit(0, width: 8), (io_req_bits_rs2_data[30..23] + lit(127, width: 8)).resize(8))
    _fp_sdq_io_enq_bits_data_6 = (reduce_and(_fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isSpecial_T) & io_req_bits_rs2_data[29])
    _fp_sdq_io_enq_bits_data_7 = (_fp_sdq_io_enq_bits_data_5 | (_fp_sdq_io_enq_bits_data_6 | fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isInf).replicate(8))
    _fp_sdq_io_enq_bits_data_8 = mux(fp_sdq_io_enq_bits_data_prevUnrecoded_rawIn_isInf, lit(0, width: 23), io_req_bits_rs2_data[22..0])
    _fp_sdq_io_enq_bits_data_9 = mux(fp_sdq_io_enq_bits_data_prevUnrecoded_isSubnormal, _fp_sdq_io_enq_bits_data_prevUnrecoded_denormFract_T_1[22..0], _fp_sdq_io_enq_bits_data_8)
    _fp_sdq_io_enq_bits_data_10 = mux(reduce_and(io_req_bits_rs2_data[63..61]), cat(io_req_bits_rs2_data[31], _fp_sdq_io_enq_bits_data_7, _fp_sdq_io_enq_bits_data_9), fp_sdq_io_enq_bits_data_unrecoded_fractOut[31..0])
    fp_sdq_io_enq_bits_data <= cat(
      lit(0, width: 1), io_req_bits_rs2_data[64],
      (_fp_sdq_io_enq_bits_data_3 | _fp_sdq_io_enq_bits_data_4.replicate(11)),
      fp_sdq_io_enq_bits_data_unrecoded_fractOut[51..32], _fp_sdq_io_enq_bits_data_10
    )
  end
end
