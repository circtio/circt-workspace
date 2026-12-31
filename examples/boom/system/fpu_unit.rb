# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FPUUnit.sv:46 (fixed configuration)
class FpuUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FPUUnit"
  end

  input :clock
  input :reset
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
  output :io_resp_valid
  output :io_resp_bits_uop_uopc, width: 7
  output :io_resp_bits_uop_inst, width: 32
  output :io_resp_bits_uop_debug_inst, width: 32
  output :io_resp_bits_uop_is_rvc
  output :io_resp_bits_uop_debug_pc, width: 40
  output :io_resp_bits_uop_iq_type, width: 3
  output :io_resp_bits_uop_fu_code, width: 10
  output :io_resp_bits_uop_ctrl_br_type, width: 4
  output :io_resp_bits_uop_ctrl_op1_sel, width: 2
  output :io_resp_bits_uop_ctrl_op2_sel, width: 3
  output :io_resp_bits_uop_ctrl_imm_sel, width: 3
  output :io_resp_bits_uop_ctrl_op_fcn, width: 5
  output :io_resp_bits_uop_ctrl_fcn_dw
  output :io_resp_bits_uop_ctrl_csr_cmd, width: 3
  output :io_resp_bits_uop_ctrl_is_load
  output :io_resp_bits_uop_ctrl_is_sta
  output :io_resp_bits_uop_ctrl_is_std
  output :io_resp_bits_uop_iw_state, width: 2
  output :io_resp_bits_uop_iw_p1_poisoned
  output :io_resp_bits_uop_iw_p2_poisoned
  output :io_resp_bits_uop_is_br
  output :io_resp_bits_uop_is_jalr
  output :io_resp_bits_uop_is_jal
  output :io_resp_bits_uop_is_sfb
  output :io_resp_bits_uop_br_mask, width: 8
  output :io_resp_bits_uop_br_tag, width: 3
  output :io_resp_bits_uop_ftq_idx, width: 4
  output :io_resp_bits_uop_edge_inst
  output :io_resp_bits_uop_pc_lob, width: 6
  output :io_resp_bits_uop_taken
  output :io_resp_bits_uop_imm_packed, width: 20
  output :io_resp_bits_uop_csr_addr, width: 12
  output :io_resp_bits_uop_rob_idx, width: 5
  output :io_resp_bits_uop_ldq_idx, width: 3
  output :io_resp_bits_uop_stq_idx, width: 3
  output :io_resp_bits_uop_rxq_idx, width: 2
  output :io_resp_bits_uop_pdst, width: 6
  output :io_resp_bits_uop_prs1, width: 6
  output :io_resp_bits_uop_prs2, width: 6
  output :io_resp_bits_uop_prs3, width: 6
  output :io_resp_bits_uop_ppred, width: 4
  output :io_resp_bits_uop_prs1_busy
  output :io_resp_bits_uop_prs2_busy
  output :io_resp_bits_uop_prs3_busy
  output :io_resp_bits_uop_ppred_busy
  output :io_resp_bits_uop_stale_pdst, width: 6
  output :io_resp_bits_uop_exception
  output :io_resp_bits_uop_exc_cause, width: 64
  output :io_resp_bits_uop_bypassable
  output :io_resp_bits_uop_mem_cmd, width: 5
  output :io_resp_bits_uop_mem_size, width: 2
  output :io_resp_bits_uop_mem_signed
  output :io_resp_bits_uop_is_fence
  output :io_resp_bits_uop_is_fencei
  output :io_resp_bits_uop_is_amo
  output :io_resp_bits_uop_uses_ldq
  output :io_resp_bits_uop_uses_stq
  output :io_resp_bits_uop_is_sys_pc2epc
  output :io_resp_bits_uop_is_unique
  output :io_resp_bits_uop_flush_on_commit
  output :io_resp_bits_uop_ldst_is_rs1
  output :io_resp_bits_uop_ldst, width: 6
  output :io_resp_bits_uop_lrs1, width: 6
  output :io_resp_bits_uop_lrs2, width: 6
  output :io_resp_bits_uop_lrs3, width: 6
  output :io_resp_bits_uop_ldst_val
  output :io_resp_bits_uop_dst_rtype, width: 2
  output :io_resp_bits_uop_lrs1_rtype, width: 2
  output :io_resp_bits_uop_lrs2_rtype, width: 2
  output :io_resp_bits_uop_frs3_en
  output :io_resp_bits_uop_fp_val
  output :io_resp_bits_uop_fp_single
  output :io_resp_bits_uop_xcpt_pf_if
  output :io_resp_bits_uop_xcpt_ae_if
  output :io_resp_bits_uop_xcpt_ma_if
  output :io_resp_bits_uop_bp_debug_if
  output :io_resp_bits_uop_bp_xcpt_if
  output :io_resp_bits_uop_debug_fsrc, width: 2
  output :io_resp_bits_uop_debug_tsrc, width: 2
  output :io_resp_bits_data, width: 65
  output :io_resp_bits_fflags_valid
  output :io_resp_bits_fflags_bits_uop_uopc, width: 7
  output :io_resp_bits_fflags_bits_uop_inst, width: 32
  output :io_resp_bits_fflags_bits_uop_debug_inst, width: 32
  output :io_resp_bits_fflags_bits_uop_is_rvc
  output :io_resp_bits_fflags_bits_uop_debug_pc, width: 40
  output :io_resp_bits_fflags_bits_uop_iq_type, width: 3
  output :io_resp_bits_fflags_bits_uop_fu_code, width: 10
  output :io_resp_bits_fflags_bits_uop_ctrl_br_type, width: 4
  output :io_resp_bits_fflags_bits_uop_ctrl_op1_sel, width: 2
  output :io_resp_bits_fflags_bits_uop_ctrl_op2_sel, width: 3
  output :io_resp_bits_fflags_bits_uop_ctrl_imm_sel, width: 3
  output :io_resp_bits_fflags_bits_uop_ctrl_op_fcn, width: 5
  output :io_resp_bits_fflags_bits_uop_ctrl_fcn_dw
  output :io_resp_bits_fflags_bits_uop_ctrl_csr_cmd, width: 3
  output :io_resp_bits_fflags_bits_uop_ctrl_is_load
  output :io_resp_bits_fflags_bits_uop_ctrl_is_sta
  output :io_resp_bits_fflags_bits_uop_ctrl_is_std
  output :io_resp_bits_fflags_bits_uop_iw_state, width: 2
  output :io_resp_bits_fflags_bits_uop_iw_p1_poisoned
  output :io_resp_bits_fflags_bits_uop_iw_p2_poisoned
  output :io_resp_bits_fflags_bits_uop_is_br
  output :io_resp_bits_fflags_bits_uop_is_jalr
  output :io_resp_bits_fflags_bits_uop_is_jal
  output :io_resp_bits_fflags_bits_uop_is_sfb
  output :io_resp_bits_fflags_bits_uop_br_mask, width: 8
  output :io_resp_bits_fflags_bits_uop_br_tag, width: 3
  output :io_resp_bits_fflags_bits_uop_ftq_idx, width: 4
  output :io_resp_bits_fflags_bits_uop_edge_inst
  output :io_resp_bits_fflags_bits_uop_pc_lob, width: 6
  output :io_resp_bits_fflags_bits_uop_taken
  output :io_resp_bits_fflags_bits_uop_imm_packed, width: 20
  output :io_resp_bits_fflags_bits_uop_csr_addr, width: 12
  output :io_resp_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_resp_bits_fflags_bits_uop_ldq_idx, width: 3
  output :io_resp_bits_fflags_bits_uop_stq_idx, width: 3
  output :io_resp_bits_fflags_bits_uop_rxq_idx, width: 2
  output :io_resp_bits_fflags_bits_uop_pdst, width: 6
  output :io_resp_bits_fflags_bits_uop_prs1, width: 6
  output :io_resp_bits_fflags_bits_uop_prs2, width: 6
  output :io_resp_bits_fflags_bits_uop_prs3, width: 6
  output :io_resp_bits_fflags_bits_uop_ppred, width: 4
  output :io_resp_bits_fflags_bits_uop_prs1_busy
  output :io_resp_bits_fflags_bits_uop_prs2_busy
  output :io_resp_bits_fflags_bits_uop_prs3_busy
  output :io_resp_bits_fflags_bits_uop_ppred_busy
  output :io_resp_bits_fflags_bits_uop_stale_pdst, width: 6
  output :io_resp_bits_fflags_bits_uop_exception
  output :io_resp_bits_fflags_bits_uop_exc_cause, width: 64
  output :io_resp_bits_fflags_bits_uop_bypassable
  output :io_resp_bits_fflags_bits_uop_mem_cmd, width: 5
  output :io_resp_bits_fflags_bits_uop_mem_size, width: 2
  output :io_resp_bits_fflags_bits_uop_mem_signed
  output :io_resp_bits_fflags_bits_uop_is_fence
  output :io_resp_bits_fflags_bits_uop_is_fencei
  output :io_resp_bits_fflags_bits_uop_is_amo
  output :io_resp_bits_fflags_bits_uop_uses_ldq
  output :io_resp_bits_fflags_bits_uop_uses_stq
  output :io_resp_bits_fflags_bits_uop_is_sys_pc2epc
  output :io_resp_bits_fflags_bits_uop_is_unique
  output :io_resp_bits_fflags_bits_uop_flush_on_commit
  output :io_resp_bits_fflags_bits_uop_ldst_is_rs1
  output :io_resp_bits_fflags_bits_uop_ldst, width: 6
  output :io_resp_bits_fflags_bits_uop_lrs1, width: 6
  output :io_resp_bits_fflags_bits_uop_lrs2, width: 6
  output :io_resp_bits_fflags_bits_uop_lrs3, width: 6
  output :io_resp_bits_fflags_bits_uop_ldst_val
  output :io_resp_bits_fflags_bits_uop_dst_rtype, width: 2
  output :io_resp_bits_fflags_bits_uop_lrs1_rtype, width: 2
  output :io_resp_bits_fflags_bits_uop_lrs2_rtype, width: 2
  output :io_resp_bits_fflags_bits_uop_frs3_en
  output :io_resp_bits_fflags_bits_uop_fp_val
  output :io_resp_bits_fflags_bits_uop_fp_single
  output :io_resp_bits_fflags_bits_uop_xcpt_pf_if
  output :io_resp_bits_fflags_bits_uop_xcpt_ae_if
  output :io_resp_bits_fflags_bits_uop_xcpt_ma_if
  output :io_resp_bits_fflags_bits_uop_bp_debug_if
  output :io_resp_bits_fflags_bits_uop_bp_xcpt_if
  output :io_resp_bits_fflags_bits_uop_debug_fsrc, width: 2
  output :io_resp_bits_fflags_bits_uop_debug_tsrc, width: 2
  output :io_resp_bits_fflags_bits_flags, width: 5
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_fcsr_rm, width: 3

  wire :r_valids_0
  wire :r_valids_1
  wire :r_valids_2
  wire :r_valids_3
  wire :r_uops_0_uopc, width: 7
  wire :r_uops_0_inst, width: 32
  wire :r_uops_0_debug_inst, width: 32
  wire :r_uops_0_is_rvc
  wire :r_uops_0_debug_pc, width: 40
  wire :r_uops_0_iq_type, width: 3
  wire :r_uops_0_fu_code, width: 10
  wire :r_uops_0_ctrl_br_type, width: 4
  wire :r_uops_0_ctrl_op1_sel, width: 2
  wire :r_uops_0_ctrl_op2_sel, width: 3
  wire :r_uops_0_ctrl_imm_sel, width: 3
  wire :r_uops_0_ctrl_op_fcn, width: 5
  wire :r_uops_0_ctrl_fcn_dw
  wire :r_uops_0_ctrl_csr_cmd, width: 3
  wire :r_uops_0_ctrl_is_load
  wire :r_uops_0_ctrl_is_sta
  wire :r_uops_0_ctrl_is_std
  wire :r_uops_0_iw_state, width: 2
  wire :r_uops_0_iw_p1_poisoned
  wire :r_uops_0_iw_p2_poisoned
  wire :r_uops_0_is_br
  wire :r_uops_0_is_jalr
  wire :r_uops_0_is_jal
  wire :r_uops_0_is_sfb
  wire :r_uops_0_br_mask, width: 8
  wire :r_uops_0_br_tag, width: 3
  wire :r_uops_0_ftq_idx, width: 4
  wire :r_uops_0_edge_inst
  wire :r_uops_0_pc_lob, width: 6
  wire :r_uops_0_taken
  wire :r_uops_0_imm_packed, width: 20
  wire :r_uops_0_csr_addr, width: 12
  wire :r_uops_0_rob_idx, width: 5
  wire :r_uops_0_ldq_idx, width: 3
  wire :r_uops_0_stq_idx, width: 3
  wire :r_uops_0_rxq_idx, width: 2
  wire :r_uops_0_pdst, width: 6
  wire :r_uops_0_prs1, width: 6
  wire :r_uops_0_prs2, width: 6
  wire :r_uops_0_prs3, width: 6
  wire :r_uops_0_ppred, width: 4
  wire :r_uops_0_prs1_busy
  wire :r_uops_0_prs2_busy
  wire :r_uops_0_prs3_busy
  wire :r_uops_0_ppred_busy
  wire :r_uops_0_stale_pdst, width: 6
  wire :r_uops_0_exception
  wire :r_uops_0_exc_cause, width: 64
  wire :r_uops_0_bypassable
  wire :r_uops_0_mem_cmd, width: 5
  wire :r_uops_0_mem_size, width: 2
  wire :r_uops_0_mem_signed
  wire :r_uops_0_is_fence
  wire :r_uops_0_is_fencei
  wire :r_uops_0_is_amo
  wire :r_uops_0_uses_ldq
  wire :r_uops_0_uses_stq
  wire :r_uops_0_is_sys_pc2epc
  wire :r_uops_0_is_unique
  wire :r_uops_0_flush_on_commit
  wire :r_uops_0_ldst_is_rs1
  wire :r_uops_0_ldst, width: 6
  wire :r_uops_0_lrs1, width: 6
  wire :r_uops_0_lrs2, width: 6
  wire :r_uops_0_lrs3, width: 6
  wire :r_uops_0_ldst_val
  wire :r_uops_0_dst_rtype, width: 2
  wire :r_uops_0_lrs1_rtype, width: 2
  wire :r_uops_0_lrs2_rtype, width: 2
  wire :r_uops_0_frs3_en
  wire :r_uops_0_fp_val
  wire :r_uops_0_fp_single
  wire :r_uops_0_xcpt_pf_if
  wire :r_uops_0_xcpt_ae_if
  wire :r_uops_0_xcpt_ma_if
  wire :r_uops_0_bp_debug_if
  wire :r_uops_0_bp_xcpt_if
  wire :r_uops_0_debug_fsrc, width: 2
  wire :r_uops_0_debug_tsrc, width: 2
  wire :r_uops_1_uopc, width: 7
  wire :r_uops_1_inst, width: 32
  wire :r_uops_1_debug_inst, width: 32
  wire :r_uops_1_is_rvc
  wire :r_uops_1_debug_pc, width: 40
  wire :r_uops_1_iq_type, width: 3
  wire :r_uops_1_fu_code, width: 10
  wire :r_uops_1_ctrl_br_type, width: 4
  wire :r_uops_1_ctrl_op1_sel, width: 2
  wire :r_uops_1_ctrl_op2_sel, width: 3
  wire :r_uops_1_ctrl_imm_sel, width: 3
  wire :r_uops_1_ctrl_op_fcn, width: 5
  wire :r_uops_1_ctrl_fcn_dw
  wire :r_uops_1_ctrl_csr_cmd, width: 3
  wire :r_uops_1_ctrl_is_load
  wire :r_uops_1_ctrl_is_sta
  wire :r_uops_1_ctrl_is_std
  wire :r_uops_1_iw_state, width: 2
  wire :r_uops_1_iw_p1_poisoned
  wire :r_uops_1_iw_p2_poisoned
  wire :r_uops_1_is_br
  wire :r_uops_1_is_jalr
  wire :r_uops_1_is_jal
  wire :r_uops_1_is_sfb
  wire :r_uops_1_br_mask, width: 8
  wire :r_uops_1_br_tag, width: 3
  wire :r_uops_1_ftq_idx, width: 4
  wire :r_uops_1_edge_inst
  wire :r_uops_1_pc_lob, width: 6
  wire :r_uops_1_taken
  wire :r_uops_1_imm_packed, width: 20
  wire :r_uops_1_csr_addr, width: 12
  wire :r_uops_1_rob_idx, width: 5
  wire :r_uops_1_ldq_idx, width: 3
  wire :r_uops_1_stq_idx, width: 3
  wire :r_uops_1_rxq_idx, width: 2
  wire :r_uops_1_pdst, width: 6
  wire :r_uops_1_prs1, width: 6
  wire :r_uops_1_prs2, width: 6
  wire :r_uops_1_prs3, width: 6
  wire :r_uops_1_ppred, width: 4
  wire :r_uops_1_prs1_busy
  wire :r_uops_1_prs2_busy
  wire :r_uops_1_prs3_busy
  wire :r_uops_1_ppred_busy
  wire :r_uops_1_stale_pdst, width: 6
  wire :r_uops_1_exception
  wire :r_uops_1_exc_cause, width: 64
  wire :r_uops_1_bypassable
  wire :r_uops_1_mem_cmd, width: 5
  wire :r_uops_1_mem_size, width: 2
  wire :r_uops_1_mem_signed
  wire :r_uops_1_is_fence
  wire :r_uops_1_is_fencei
  wire :r_uops_1_is_amo
  wire :r_uops_1_uses_ldq
  wire :r_uops_1_uses_stq
  wire :r_uops_1_is_sys_pc2epc
  wire :r_uops_1_is_unique
  wire :r_uops_1_flush_on_commit
  wire :r_uops_1_ldst_is_rs1
  wire :r_uops_1_ldst, width: 6
  wire :r_uops_1_lrs1, width: 6
  wire :r_uops_1_lrs2, width: 6
  wire :r_uops_1_lrs3, width: 6
  wire :r_uops_1_ldst_val
  wire :r_uops_1_dst_rtype, width: 2
  wire :r_uops_1_lrs1_rtype, width: 2
  wire :r_uops_1_lrs2_rtype, width: 2
  wire :r_uops_1_frs3_en
  wire :r_uops_1_fp_val
  wire :r_uops_1_fp_single
  wire :r_uops_1_xcpt_pf_if
  wire :r_uops_1_xcpt_ae_if
  wire :r_uops_1_xcpt_ma_if
  wire :r_uops_1_bp_debug_if
  wire :r_uops_1_bp_xcpt_if
  wire :r_uops_1_debug_fsrc, width: 2
  wire :r_uops_1_debug_tsrc, width: 2
  wire :r_uops_2_uopc, width: 7
  wire :r_uops_2_inst, width: 32
  wire :r_uops_2_debug_inst, width: 32
  wire :r_uops_2_is_rvc
  wire :r_uops_2_debug_pc, width: 40
  wire :r_uops_2_iq_type, width: 3
  wire :r_uops_2_fu_code, width: 10
  wire :r_uops_2_ctrl_br_type, width: 4
  wire :r_uops_2_ctrl_op1_sel, width: 2
  wire :r_uops_2_ctrl_op2_sel, width: 3
  wire :r_uops_2_ctrl_imm_sel, width: 3
  wire :r_uops_2_ctrl_op_fcn, width: 5
  wire :r_uops_2_ctrl_fcn_dw
  wire :r_uops_2_ctrl_csr_cmd, width: 3
  wire :r_uops_2_ctrl_is_load
  wire :r_uops_2_ctrl_is_sta
  wire :r_uops_2_ctrl_is_std
  wire :r_uops_2_iw_state, width: 2
  wire :r_uops_2_iw_p1_poisoned
  wire :r_uops_2_iw_p2_poisoned
  wire :r_uops_2_is_br
  wire :r_uops_2_is_jalr
  wire :r_uops_2_is_jal
  wire :r_uops_2_is_sfb
  wire :r_uops_2_br_mask, width: 8
  wire :r_uops_2_br_tag, width: 3
  wire :r_uops_2_ftq_idx, width: 4
  wire :r_uops_2_edge_inst
  wire :r_uops_2_pc_lob, width: 6
  wire :r_uops_2_taken
  wire :r_uops_2_imm_packed, width: 20
  wire :r_uops_2_csr_addr, width: 12
  wire :r_uops_2_rob_idx, width: 5
  wire :r_uops_2_ldq_idx, width: 3
  wire :r_uops_2_stq_idx, width: 3
  wire :r_uops_2_rxq_idx, width: 2
  wire :r_uops_2_pdst, width: 6
  wire :r_uops_2_prs1, width: 6
  wire :r_uops_2_prs2, width: 6
  wire :r_uops_2_prs3, width: 6
  wire :r_uops_2_ppred, width: 4
  wire :r_uops_2_prs1_busy
  wire :r_uops_2_prs2_busy
  wire :r_uops_2_prs3_busy
  wire :r_uops_2_ppred_busy
  wire :r_uops_2_stale_pdst, width: 6
  wire :r_uops_2_exception
  wire :r_uops_2_exc_cause, width: 64
  wire :r_uops_2_bypassable
  wire :r_uops_2_mem_cmd, width: 5
  wire :r_uops_2_mem_size, width: 2
  wire :r_uops_2_mem_signed
  wire :r_uops_2_is_fence
  wire :r_uops_2_is_fencei
  wire :r_uops_2_is_amo
  wire :r_uops_2_uses_ldq
  wire :r_uops_2_uses_stq
  wire :r_uops_2_is_sys_pc2epc
  wire :r_uops_2_is_unique
  wire :r_uops_2_flush_on_commit
  wire :r_uops_2_ldst_is_rs1
  wire :r_uops_2_ldst, width: 6
  wire :r_uops_2_lrs1, width: 6
  wire :r_uops_2_lrs2, width: 6
  wire :r_uops_2_lrs3, width: 6
  wire :r_uops_2_ldst_val
  wire :r_uops_2_dst_rtype, width: 2
  wire :r_uops_2_lrs1_rtype, width: 2
  wire :r_uops_2_lrs2_rtype, width: 2
  wire :r_uops_2_frs3_en
  wire :r_uops_2_fp_val
  wire :r_uops_2_fp_single
  wire :r_uops_2_xcpt_pf_if
  wire :r_uops_2_xcpt_ae_if
  wire :r_uops_2_xcpt_ma_if
  wire :r_uops_2_bp_debug_if
  wire :r_uops_2_bp_xcpt_if
  wire :r_uops_2_debug_fsrc, width: 2
  wire :r_uops_2_debug_tsrc, width: 2
  wire :r_uops_3_uopc, width: 7
  wire :r_uops_3_inst, width: 32
  wire :r_uops_3_debug_inst, width: 32
  wire :r_uops_3_is_rvc
  wire :r_uops_3_debug_pc, width: 40
  wire :r_uops_3_iq_type, width: 3
  wire :r_uops_3_fu_code, width: 10
  wire :r_uops_3_ctrl_br_type, width: 4
  wire :r_uops_3_ctrl_op1_sel, width: 2
  wire :r_uops_3_ctrl_op2_sel, width: 3
  wire :r_uops_3_ctrl_imm_sel, width: 3
  wire :r_uops_3_ctrl_op_fcn, width: 5
  wire :r_uops_3_ctrl_fcn_dw
  wire :r_uops_3_ctrl_csr_cmd, width: 3
  wire :r_uops_3_ctrl_is_load
  wire :r_uops_3_ctrl_is_sta
  wire :r_uops_3_ctrl_is_std
  wire :r_uops_3_iw_state, width: 2
  wire :r_uops_3_iw_p1_poisoned
  wire :r_uops_3_iw_p2_poisoned
  wire :r_uops_3_is_br
  wire :r_uops_3_is_jalr
  wire :r_uops_3_is_jal
  wire :r_uops_3_is_sfb
  wire :r_uops_3_br_mask, width: 8
  wire :r_uops_3_br_tag, width: 3
  wire :r_uops_3_ftq_idx, width: 4
  wire :r_uops_3_edge_inst
  wire :r_uops_3_pc_lob, width: 6
  wire :r_uops_3_taken
  wire :r_uops_3_imm_packed, width: 20
  wire :r_uops_3_csr_addr, width: 12
  wire :r_uops_3_rob_idx, width: 5
  wire :r_uops_3_ldq_idx, width: 3
  wire :r_uops_3_stq_idx, width: 3
  wire :r_uops_3_rxq_idx, width: 2
  wire :r_uops_3_pdst, width: 6
  wire :r_uops_3_prs1, width: 6
  wire :r_uops_3_prs2, width: 6
  wire :r_uops_3_prs3, width: 6
  wire :r_uops_3_ppred, width: 4
  wire :r_uops_3_prs1_busy
  wire :r_uops_3_prs2_busy
  wire :r_uops_3_prs3_busy
  wire :r_uops_3_ppred_busy
  wire :r_uops_3_stale_pdst, width: 6
  wire :r_uops_3_exception
  wire :r_uops_3_exc_cause, width: 64
  wire :r_uops_3_bypassable
  wire :r_uops_3_mem_cmd, width: 5
  wire :r_uops_3_mem_size, width: 2
  wire :r_uops_3_mem_signed
  wire :r_uops_3_is_fence
  wire :r_uops_3_is_fencei
  wire :r_uops_3_is_amo
  wire :r_uops_3_uses_ldq
  wire :r_uops_3_uses_stq
  wire :r_uops_3_is_sys_pc2epc
  wire :r_uops_3_is_unique
  wire :r_uops_3_flush_on_commit
  wire :r_uops_3_ldst_is_rs1
  wire :r_uops_3_ldst, width: 6
  wire :r_uops_3_lrs1, width: 6
  wire :r_uops_3_lrs2, width: 6
  wire :r_uops_3_lrs3, width: 6
  wire :r_uops_3_ldst_val
  wire :r_uops_3_dst_rtype, width: 2
  wire :r_uops_3_lrs1_rtype, width: 2
  wire :r_uops_3_lrs2_rtype, width: 2
  wire :r_uops_3_frs3_en
  wire :r_uops_3_fp_val
  wire :r_uops_3_fp_single
  wire :r_uops_3_xcpt_pf_if
  wire :r_uops_3_xcpt_ae_if
  wire :r_uops_3_xcpt_ma_if
  wire :r_uops_3_bp_debug_if
  wire :r_uops_3_bp_xcpt_if
  wire :r_uops_3_debug_fsrc, width: 2
  wire :r_uops_3_debug_tsrc, width: 2
  wire :io_resp_bits_uop_br_mask_0, width: 8

  instance :fpu, Fpu
  port :clock => [:fpu, :clock]
  port :reset => [:fpu, :reset]
  port :io_req_valid => [:fpu, :io_req_valid]
  port :io_req_bits_uop_uopc => [:fpu, :io_req_bits_uop_uopc]
  port :io_req_bits_uop_imm_packed => [:fpu, :io_req_bits_uop_imm_packed]
  port :io_req_bits_rs1_data => [:fpu, :io_req_bits_rs1_data]
  port :io_req_bits_rs2_data => [:fpu, :io_req_bits_rs2_data]
  port :io_req_bits_rs3_data => [:fpu, :io_req_bits_rs3_data]
  port :io_fcsr_rm => [:fpu, :io_req_bits_fcsr_rm]
  port [:fpu, :io_resp_bits_data] => :io_resp_bits_data
  port [:fpu, :io_resp_bits_fflags_valid] => :io_resp_bits_fflags_valid
  port [:fpu, :io_resp_bits_fflags_bits_flags] => :io_resp_bits_fflags_bits_flags

  sequential clock: :clock do
    _r_valids_0_1 = (io_req_valid & ((io_brupdate_b1_mispredict_mask & io_req_bits_uop_br_mask) == lit(0, width: 8)))
    r_valids_0 <= mux(reset, lit(0, width: 1), (_r_valids_0_1 & (~io_req_bits_kill)))
    _r_valids_1_2 = ((r_valids_0 & ((io_brupdate_b1_mispredict_mask & r_uops_0_br_mask) == lit(0, width: 8))) & (~io_req_bits_kill))
    r_valids_1 <= mux(reset, lit(0, width: 1), _r_valids_1_2)
    _r_valids_2_3 = ((r_valids_1 & ((io_brupdate_b1_mispredict_mask & r_uops_1_br_mask) == lit(0, width: 8))) & (~io_req_bits_kill))
    r_valids_2 <= mux(reset, lit(0, width: 1), _r_valids_2_3)
    _r_valids_3_4 = ((r_valids_2 & ((io_brupdate_b1_mispredict_mask & r_uops_2_br_mask) == lit(0, width: 8))) & (~io_req_bits_kill))
    r_valids_3 <= mux(reset, lit(0, width: 1), _r_valids_3_4)
    r_uops_0_uopc <= io_req_bits_uop_uopc
    r_uops_0_inst <= io_req_bits_uop_inst
    r_uops_0_debug_inst <= io_req_bits_uop_debug_inst
    r_uops_0_is_rvc <= io_req_bits_uop_is_rvc
    r_uops_0_debug_pc <= io_req_bits_uop_debug_pc
    r_uops_0_iq_type <= io_req_bits_uop_iq_type
    r_uops_0_fu_code <= io_req_bits_uop_fu_code
    r_uops_0_ctrl_br_type <= io_req_bits_uop_ctrl_br_type
    r_uops_0_ctrl_op1_sel <= io_req_bits_uop_ctrl_op1_sel
    r_uops_0_ctrl_op2_sel <= io_req_bits_uop_ctrl_op2_sel
    r_uops_0_ctrl_imm_sel <= io_req_bits_uop_ctrl_imm_sel
    r_uops_0_ctrl_op_fcn <= io_req_bits_uop_ctrl_op_fcn
    r_uops_0_ctrl_fcn_dw <= io_req_bits_uop_ctrl_fcn_dw
    r_uops_0_ctrl_csr_cmd <= io_req_bits_uop_ctrl_csr_cmd
    r_uops_0_ctrl_is_load <= io_req_bits_uop_ctrl_is_load
    r_uops_0_ctrl_is_sta <= io_req_bits_uop_ctrl_is_sta
    r_uops_0_ctrl_is_std <= io_req_bits_uop_ctrl_is_std
    r_uops_0_iw_state <= io_req_bits_uop_iw_state
    r_uops_0_iw_p1_poisoned <= io_req_bits_uop_iw_p1_poisoned
    r_uops_0_iw_p2_poisoned <= io_req_bits_uop_iw_p2_poisoned
    r_uops_0_is_br <= io_req_bits_uop_is_br
    r_uops_0_is_jalr <= io_req_bits_uop_is_jalr
    r_uops_0_is_jal <= io_req_bits_uop_is_jal
    r_uops_0_is_sfb <= io_req_bits_uop_is_sfb
    r_uops_0_br_mask <= (io_req_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_0_br_tag <= io_req_bits_uop_br_tag
    r_uops_0_ftq_idx <= io_req_bits_uop_ftq_idx
    r_uops_0_edge_inst <= io_req_bits_uop_edge_inst
    r_uops_0_pc_lob <= io_req_bits_uop_pc_lob
    r_uops_0_taken <= io_req_bits_uop_taken
    r_uops_0_imm_packed <= io_req_bits_uop_imm_packed
    r_uops_0_csr_addr <= io_req_bits_uop_csr_addr
    r_uops_0_rob_idx <= io_req_bits_uop_rob_idx
    r_uops_0_ldq_idx <= io_req_bits_uop_ldq_idx
    r_uops_0_stq_idx <= io_req_bits_uop_stq_idx
    r_uops_0_rxq_idx <= io_req_bits_uop_rxq_idx
    r_uops_0_pdst <= io_req_bits_uop_pdst
    r_uops_0_prs1 <= io_req_bits_uop_prs1
    r_uops_0_prs2 <= io_req_bits_uop_prs2
    r_uops_0_prs3 <= io_req_bits_uop_prs3
    r_uops_0_ppred <= io_req_bits_uop_ppred
    r_uops_0_prs1_busy <= io_req_bits_uop_prs1_busy
    r_uops_0_prs2_busy <= io_req_bits_uop_prs2_busy
    r_uops_0_prs3_busy <= io_req_bits_uop_prs3_busy
    r_uops_0_ppred_busy <= io_req_bits_uop_ppred_busy
    r_uops_0_stale_pdst <= io_req_bits_uop_stale_pdst
    r_uops_0_exception <= io_req_bits_uop_exception
    r_uops_0_exc_cause <= io_req_bits_uop_exc_cause
    r_uops_0_bypassable <= io_req_bits_uop_bypassable
    r_uops_0_mem_cmd <= io_req_bits_uop_mem_cmd
    r_uops_0_mem_size <= io_req_bits_uop_mem_size
    r_uops_0_mem_signed <= io_req_bits_uop_mem_signed
    r_uops_0_is_fence <= io_req_bits_uop_is_fence
    r_uops_0_is_fencei <= io_req_bits_uop_is_fencei
    r_uops_0_is_amo <= io_req_bits_uop_is_amo
    r_uops_0_uses_ldq <= io_req_bits_uop_uses_ldq
    r_uops_0_uses_stq <= io_req_bits_uop_uses_stq
    r_uops_0_is_sys_pc2epc <= io_req_bits_uop_is_sys_pc2epc
    r_uops_0_is_unique <= io_req_bits_uop_is_unique
    r_uops_0_flush_on_commit <= io_req_bits_uop_flush_on_commit
    r_uops_0_ldst_is_rs1 <= io_req_bits_uop_ldst_is_rs1
    r_uops_0_ldst <= io_req_bits_uop_ldst
    r_uops_0_lrs1 <= io_req_bits_uop_lrs1
    r_uops_0_lrs2 <= io_req_bits_uop_lrs2
    r_uops_0_lrs3 <= io_req_bits_uop_lrs3
    r_uops_0_ldst_val <= io_req_bits_uop_ldst_val
    r_uops_0_dst_rtype <= io_req_bits_uop_dst_rtype
    r_uops_0_lrs1_rtype <= io_req_bits_uop_lrs1_rtype
    r_uops_0_lrs2_rtype <= io_req_bits_uop_lrs2_rtype
    r_uops_0_frs3_en <= io_req_bits_uop_frs3_en
    r_uops_0_fp_val <= io_req_bits_uop_fp_val
    r_uops_0_fp_single <= io_req_bits_uop_fp_single
    r_uops_0_xcpt_pf_if <= io_req_bits_uop_xcpt_pf_if
    r_uops_0_xcpt_ae_if <= io_req_bits_uop_xcpt_ae_if
    r_uops_0_xcpt_ma_if <= io_req_bits_uop_xcpt_ma_if
    r_uops_0_bp_debug_if <= io_req_bits_uop_bp_debug_if
    r_uops_0_bp_xcpt_if <= io_req_bits_uop_bp_xcpt_if
    r_uops_0_debug_fsrc <= io_req_bits_uop_debug_fsrc
    r_uops_0_debug_tsrc <= io_req_bits_uop_debug_tsrc
    r_uops_1_uopc <= r_uops_0_uopc
    r_uops_1_inst <= r_uops_0_inst
    r_uops_1_debug_inst <= r_uops_0_debug_inst
    r_uops_1_is_rvc <= r_uops_0_is_rvc
    r_uops_1_debug_pc <= r_uops_0_debug_pc
    r_uops_1_iq_type <= r_uops_0_iq_type
    r_uops_1_fu_code <= r_uops_0_fu_code
    r_uops_1_ctrl_br_type <= r_uops_0_ctrl_br_type
    r_uops_1_ctrl_op1_sel <= r_uops_0_ctrl_op1_sel
    r_uops_1_ctrl_op2_sel <= r_uops_0_ctrl_op2_sel
    r_uops_1_ctrl_imm_sel <= r_uops_0_ctrl_imm_sel
    r_uops_1_ctrl_op_fcn <= r_uops_0_ctrl_op_fcn
    r_uops_1_ctrl_fcn_dw <= r_uops_0_ctrl_fcn_dw
    r_uops_1_ctrl_csr_cmd <= r_uops_0_ctrl_csr_cmd
    r_uops_1_ctrl_is_load <= r_uops_0_ctrl_is_load
    r_uops_1_ctrl_is_sta <= r_uops_0_ctrl_is_sta
    r_uops_1_ctrl_is_std <= r_uops_0_ctrl_is_std
    r_uops_1_iw_state <= r_uops_0_iw_state
    r_uops_1_iw_p1_poisoned <= r_uops_0_iw_p1_poisoned
    r_uops_1_iw_p2_poisoned <= r_uops_0_iw_p2_poisoned
    r_uops_1_is_br <= r_uops_0_is_br
    r_uops_1_is_jalr <= r_uops_0_is_jalr
    r_uops_1_is_jal <= r_uops_0_is_jal
    r_uops_1_is_sfb <= r_uops_0_is_sfb
    r_uops_1_br_mask <= (r_uops_0_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_1_br_tag <= r_uops_0_br_tag
    r_uops_1_ftq_idx <= r_uops_0_ftq_idx
    r_uops_1_edge_inst <= r_uops_0_edge_inst
    r_uops_1_pc_lob <= r_uops_0_pc_lob
    r_uops_1_taken <= r_uops_0_taken
    r_uops_1_imm_packed <= r_uops_0_imm_packed
    r_uops_1_csr_addr <= r_uops_0_csr_addr
    r_uops_1_rob_idx <= r_uops_0_rob_idx
    r_uops_1_ldq_idx <= r_uops_0_ldq_idx
    r_uops_1_stq_idx <= r_uops_0_stq_idx
    r_uops_1_rxq_idx <= r_uops_0_rxq_idx
    r_uops_1_pdst <= r_uops_0_pdst
    r_uops_1_prs1 <= r_uops_0_prs1
    r_uops_1_prs2 <= r_uops_0_prs2
    r_uops_1_prs3 <= r_uops_0_prs3
    r_uops_1_ppred <= r_uops_0_ppred
    r_uops_1_prs1_busy <= r_uops_0_prs1_busy
    r_uops_1_prs2_busy <= r_uops_0_prs2_busy
    r_uops_1_prs3_busy <= r_uops_0_prs3_busy
    r_uops_1_ppred_busy <= r_uops_0_ppred_busy
    r_uops_1_stale_pdst <= r_uops_0_stale_pdst
    r_uops_1_exception <= r_uops_0_exception
    r_uops_1_exc_cause <= r_uops_0_exc_cause
    r_uops_1_bypassable <= r_uops_0_bypassable
    r_uops_1_mem_cmd <= r_uops_0_mem_cmd
    r_uops_1_mem_size <= r_uops_0_mem_size
    r_uops_1_mem_signed <= r_uops_0_mem_signed
    r_uops_1_is_fence <= r_uops_0_is_fence
    r_uops_1_is_fencei <= r_uops_0_is_fencei
    r_uops_1_is_amo <= r_uops_0_is_amo
    r_uops_1_uses_ldq <= r_uops_0_uses_ldq
    r_uops_1_uses_stq <= r_uops_0_uses_stq
    r_uops_1_is_sys_pc2epc <= r_uops_0_is_sys_pc2epc
    r_uops_1_is_unique <= r_uops_0_is_unique
    r_uops_1_flush_on_commit <= r_uops_0_flush_on_commit
    r_uops_1_ldst_is_rs1 <= r_uops_0_ldst_is_rs1
    r_uops_1_ldst <= r_uops_0_ldst
    r_uops_1_lrs1 <= r_uops_0_lrs1
    r_uops_1_lrs2 <= r_uops_0_lrs2
    r_uops_1_lrs3 <= r_uops_0_lrs3
    r_uops_1_ldst_val <= r_uops_0_ldst_val
    r_uops_1_dst_rtype <= r_uops_0_dst_rtype
    r_uops_1_lrs1_rtype <= r_uops_0_lrs1_rtype
    r_uops_1_lrs2_rtype <= r_uops_0_lrs2_rtype
    r_uops_1_frs3_en <= r_uops_0_frs3_en
    r_uops_1_fp_val <= r_uops_0_fp_val
    r_uops_1_fp_single <= r_uops_0_fp_single
    r_uops_1_xcpt_pf_if <= r_uops_0_xcpt_pf_if
    r_uops_1_xcpt_ae_if <= r_uops_0_xcpt_ae_if
    r_uops_1_xcpt_ma_if <= r_uops_0_xcpt_ma_if
    r_uops_1_bp_debug_if <= r_uops_0_bp_debug_if
    r_uops_1_bp_xcpt_if <= r_uops_0_bp_xcpt_if
    r_uops_1_debug_fsrc <= r_uops_0_debug_fsrc
    r_uops_1_debug_tsrc <= r_uops_0_debug_tsrc
    r_uops_2_uopc <= r_uops_1_uopc
    r_uops_2_inst <= r_uops_1_inst
    r_uops_2_debug_inst <= r_uops_1_debug_inst
    r_uops_2_is_rvc <= r_uops_1_is_rvc
    r_uops_2_debug_pc <= r_uops_1_debug_pc
    r_uops_2_iq_type <= r_uops_1_iq_type
    r_uops_2_fu_code <= r_uops_1_fu_code
    r_uops_2_ctrl_br_type <= r_uops_1_ctrl_br_type
    r_uops_2_ctrl_op1_sel <= r_uops_1_ctrl_op1_sel
    r_uops_2_ctrl_op2_sel <= r_uops_1_ctrl_op2_sel
    r_uops_2_ctrl_imm_sel <= r_uops_1_ctrl_imm_sel
    r_uops_2_ctrl_op_fcn <= r_uops_1_ctrl_op_fcn
    r_uops_2_ctrl_fcn_dw <= r_uops_1_ctrl_fcn_dw
    r_uops_2_ctrl_csr_cmd <= r_uops_1_ctrl_csr_cmd
    r_uops_2_ctrl_is_load <= r_uops_1_ctrl_is_load
    r_uops_2_ctrl_is_sta <= r_uops_1_ctrl_is_sta
    r_uops_2_ctrl_is_std <= r_uops_1_ctrl_is_std
    r_uops_2_iw_state <= r_uops_1_iw_state
    r_uops_2_iw_p1_poisoned <= r_uops_1_iw_p1_poisoned
    r_uops_2_iw_p2_poisoned <= r_uops_1_iw_p2_poisoned
    r_uops_2_is_br <= r_uops_1_is_br
    r_uops_2_is_jalr <= r_uops_1_is_jalr
    r_uops_2_is_jal <= r_uops_1_is_jal
    r_uops_2_is_sfb <= r_uops_1_is_sfb
    r_uops_2_br_mask <= (r_uops_1_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_2_br_tag <= r_uops_1_br_tag
    r_uops_2_ftq_idx <= r_uops_1_ftq_idx
    r_uops_2_edge_inst <= r_uops_1_edge_inst
    r_uops_2_pc_lob <= r_uops_1_pc_lob
    r_uops_2_taken <= r_uops_1_taken
    r_uops_2_imm_packed <= r_uops_1_imm_packed
    r_uops_2_csr_addr <= r_uops_1_csr_addr
    r_uops_2_rob_idx <= r_uops_1_rob_idx
    r_uops_2_ldq_idx <= r_uops_1_ldq_idx
    r_uops_2_stq_idx <= r_uops_1_stq_idx
    r_uops_2_rxq_idx <= r_uops_1_rxq_idx
    r_uops_2_pdst <= r_uops_1_pdst
    r_uops_2_prs1 <= r_uops_1_prs1
    r_uops_2_prs2 <= r_uops_1_prs2
    r_uops_2_prs3 <= r_uops_1_prs3
    r_uops_2_ppred <= r_uops_1_ppred
    r_uops_2_prs1_busy <= r_uops_1_prs1_busy
    r_uops_2_prs2_busy <= r_uops_1_prs2_busy
    r_uops_2_prs3_busy <= r_uops_1_prs3_busy
    r_uops_2_ppred_busy <= r_uops_1_ppred_busy
    r_uops_2_stale_pdst <= r_uops_1_stale_pdst
    r_uops_2_exception <= r_uops_1_exception
    r_uops_2_exc_cause <= r_uops_1_exc_cause
    r_uops_2_bypassable <= r_uops_1_bypassable
    r_uops_2_mem_cmd <= r_uops_1_mem_cmd
    r_uops_2_mem_size <= r_uops_1_mem_size
    r_uops_2_mem_signed <= r_uops_1_mem_signed
    r_uops_2_is_fence <= r_uops_1_is_fence
    r_uops_2_is_fencei <= r_uops_1_is_fencei
    r_uops_2_is_amo <= r_uops_1_is_amo
    r_uops_2_uses_ldq <= r_uops_1_uses_ldq
    r_uops_2_uses_stq <= r_uops_1_uses_stq
    r_uops_2_is_sys_pc2epc <= r_uops_1_is_sys_pc2epc
    r_uops_2_is_unique <= r_uops_1_is_unique
    r_uops_2_flush_on_commit <= r_uops_1_flush_on_commit
    r_uops_2_ldst_is_rs1 <= r_uops_1_ldst_is_rs1
    r_uops_2_ldst <= r_uops_1_ldst
    r_uops_2_lrs1 <= r_uops_1_lrs1
    r_uops_2_lrs2 <= r_uops_1_lrs2
    r_uops_2_lrs3 <= r_uops_1_lrs3
    r_uops_2_ldst_val <= r_uops_1_ldst_val
    r_uops_2_dst_rtype <= r_uops_1_dst_rtype
    r_uops_2_lrs1_rtype <= r_uops_1_lrs1_rtype
    r_uops_2_lrs2_rtype <= r_uops_1_lrs2_rtype
    r_uops_2_frs3_en <= r_uops_1_frs3_en
    r_uops_2_fp_val <= r_uops_1_fp_val
    r_uops_2_fp_single <= r_uops_1_fp_single
    r_uops_2_xcpt_pf_if <= r_uops_1_xcpt_pf_if
    r_uops_2_xcpt_ae_if <= r_uops_1_xcpt_ae_if
    r_uops_2_xcpt_ma_if <= r_uops_1_xcpt_ma_if
    r_uops_2_bp_debug_if <= r_uops_1_bp_debug_if
    r_uops_2_bp_xcpt_if <= r_uops_1_bp_xcpt_if
    r_uops_2_debug_fsrc <= r_uops_1_debug_fsrc
    r_uops_2_debug_tsrc <= r_uops_1_debug_tsrc
    r_uops_3_uopc <= r_uops_2_uopc
    r_uops_3_inst <= r_uops_2_inst
    r_uops_3_debug_inst <= r_uops_2_debug_inst
    r_uops_3_is_rvc <= r_uops_2_is_rvc
    r_uops_3_debug_pc <= r_uops_2_debug_pc
    r_uops_3_iq_type <= r_uops_2_iq_type
    r_uops_3_fu_code <= r_uops_2_fu_code
    r_uops_3_ctrl_br_type <= r_uops_2_ctrl_br_type
    r_uops_3_ctrl_op1_sel <= r_uops_2_ctrl_op1_sel
    r_uops_3_ctrl_op2_sel <= r_uops_2_ctrl_op2_sel
    r_uops_3_ctrl_imm_sel <= r_uops_2_ctrl_imm_sel
    r_uops_3_ctrl_op_fcn <= r_uops_2_ctrl_op_fcn
    r_uops_3_ctrl_fcn_dw <= r_uops_2_ctrl_fcn_dw
    r_uops_3_ctrl_csr_cmd <= r_uops_2_ctrl_csr_cmd
    r_uops_3_ctrl_is_load <= r_uops_2_ctrl_is_load
    r_uops_3_ctrl_is_sta <= r_uops_2_ctrl_is_sta
    r_uops_3_ctrl_is_std <= r_uops_2_ctrl_is_std
    r_uops_3_iw_state <= r_uops_2_iw_state
    r_uops_3_iw_p1_poisoned <= r_uops_2_iw_p1_poisoned
    r_uops_3_iw_p2_poisoned <= r_uops_2_iw_p2_poisoned
    r_uops_3_is_br <= r_uops_2_is_br
    r_uops_3_is_jalr <= r_uops_2_is_jalr
    r_uops_3_is_jal <= r_uops_2_is_jal
    r_uops_3_is_sfb <= r_uops_2_is_sfb
    r_uops_3_br_mask <= (r_uops_2_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_3_br_tag <= r_uops_2_br_tag
    r_uops_3_ftq_idx <= r_uops_2_ftq_idx
    r_uops_3_edge_inst <= r_uops_2_edge_inst
    r_uops_3_pc_lob <= r_uops_2_pc_lob
    r_uops_3_taken <= r_uops_2_taken
    r_uops_3_imm_packed <= r_uops_2_imm_packed
    r_uops_3_csr_addr <= r_uops_2_csr_addr
    r_uops_3_rob_idx <= r_uops_2_rob_idx
    r_uops_3_ldq_idx <= r_uops_2_ldq_idx
    r_uops_3_stq_idx <= r_uops_2_stq_idx
    r_uops_3_rxq_idx <= r_uops_2_rxq_idx
    r_uops_3_pdst <= r_uops_2_pdst
    r_uops_3_prs1 <= r_uops_2_prs1
    r_uops_3_prs2 <= r_uops_2_prs2
    r_uops_3_prs3 <= r_uops_2_prs3
    r_uops_3_ppred <= r_uops_2_ppred
    r_uops_3_prs1_busy <= r_uops_2_prs1_busy
    r_uops_3_prs2_busy <= r_uops_2_prs2_busy
    r_uops_3_prs3_busy <= r_uops_2_prs3_busy
    r_uops_3_ppred_busy <= r_uops_2_ppred_busy
    r_uops_3_stale_pdst <= r_uops_2_stale_pdst
    r_uops_3_exception <= r_uops_2_exception
    r_uops_3_exc_cause <= r_uops_2_exc_cause
    r_uops_3_bypassable <= r_uops_2_bypassable
    r_uops_3_mem_cmd <= r_uops_2_mem_cmd
    r_uops_3_mem_size <= r_uops_2_mem_size
    r_uops_3_mem_signed <= r_uops_2_mem_signed
    r_uops_3_is_fence <= r_uops_2_is_fence
    r_uops_3_is_fencei <= r_uops_2_is_fencei
    r_uops_3_is_amo <= r_uops_2_is_amo
    r_uops_3_uses_ldq <= r_uops_2_uses_ldq
    r_uops_3_uses_stq <= r_uops_2_uses_stq
    r_uops_3_is_sys_pc2epc <= r_uops_2_is_sys_pc2epc
    r_uops_3_is_unique <= r_uops_2_is_unique
    r_uops_3_flush_on_commit <= r_uops_2_flush_on_commit
    r_uops_3_ldst_is_rs1 <= r_uops_2_ldst_is_rs1
    r_uops_3_ldst <= r_uops_2_ldst
    r_uops_3_lrs1 <= r_uops_2_lrs1
    r_uops_3_lrs2 <= r_uops_2_lrs2
    r_uops_3_lrs3 <= r_uops_2_lrs3
    r_uops_3_ldst_val <= r_uops_2_ldst_val
    r_uops_3_dst_rtype <= r_uops_2_dst_rtype
    r_uops_3_lrs1_rtype <= r_uops_2_lrs1_rtype
    r_uops_3_lrs2_rtype <= r_uops_2_lrs2_rtype
    r_uops_3_frs3_en <= r_uops_2_frs3_en
    r_uops_3_fp_val <= r_uops_2_fp_val
    r_uops_3_fp_single <= r_uops_2_fp_single
    r_uops_3_xcpt_pf_if <= r_uops_2_xcpt_pf_if
    r_uops_3_xcpt_ae_if <= r_uops_2_xcpt_ae_if
    r_uops_3_xcpt_ma_if <= r_uops_2_xcpt_ma_if
    r_uops_3_bp_debug_if <= r_uops_2_bp_debug_if
    r_uops_3_bp_xcpt_if <= r_uops_2_bp_xcpt_if
    r_uops_3_debug_fsrc <= r_uops_2_debug_fsrc
    r_uops_3_debug_tsrc <= r_uops_2_debug_tsrc
  end

  behavior do
    io_resp_bits_uop_br_mask_0 <= (r_uops_3_br_mask & (~io_brupdate_b1_resolve_mask))
    io_resp_valid <= (r_valids_3 & ((io_brupdate_b1_mispredict_mask & r_uops_3_br_mask) == lit(0, width: 8)))
    io_resp_bits_uop_uopc <= r_uops_3_uopc
    io_resp_bits_uop_inst <= r_uops_3_inst
    io_resp_bits_uop_debug_inst <= r_uops_3_debug_inst
    io_resp_bits_uop_is_rvc <= r_uops_3_is_rvc
    io_resp_bits_uop_debug_pc <= r_uops_3_debug_pc
    io_resp_bits_uop_iq_type <= r_uops_3_iq_type
    io_resp_bits_uop_fu_code <= r_uops_3_fu_code
    io_resp_bits_uop_ctrl_br_type <= r_uops_3_ctrl_br_type
    io_resp_bits_uop_ctrl_op1_sel <= r_uops_3_ctrl_op1_sel
    io_resp_bits_uop_ctrl_op2_sel <= r_uops_3_ctrl_op2_sel
    io_resp_bits_uop_ctrl_imm_sel <= r_uops_3_ctrl_imm_sel
    io_resp_bits_uop_ctrl_op_fcn <= r_uops_3_ctrl_op_fcn
    io_resp_bits_uop_ctrl_fcn_dw <= r_uops_3_ctrl_fcn_dw
    io_resp_bits_uop_ctrl_csr_cmd <= r_uops_3_ctrl_csr_cmd
    io_resp_bits_uop_ctrl_is_load <= r_uops_3_ctrl_is_load
    io_resp_bits_uop_ctrl_is_sta <= r_uops_3_ctrl_is_sta
    io_resp_bits_uop_ctrl_is_std <= r_uops_3_ctrl_is_std
    io_resp_bits_uop_iw_state <= r_uops_3_iw_state
    io_resp_bits_uop_iw_p1_poisoned <= r_uops_3_iw_p1_poisoned
    io_resp_bits_uop_iw_p2_poisoned <= r_uops_3_iw_p2_poisoned
    io_resp_bits_uop_is_br <= r_uops_3_is_br
    io_resp_bits_uop_is_jalr <= r_uops_3_is_jalr
    io_resp_bits_uop_is_jal <= r_uops_3_is_jal
    io_resp_bits_uop_is_sfb <= r_uops_3_is_sfb
    io_resp_bits_uop_br_mask <= io_resp_bits_uop_br_mask_0
    io_resp_bits_uop_br_tag <= r_uops_3_br_tag
    io_resp_bits_uop_ftq_idx <= r_uops_3_ftq_idx
    io_resp_bits_uop_edge_inst <= r_uops_3_edge_inst
    io_resp_bits_uop_pc_lob <= r_uops_3_pc_lob
    io_resp_bits_uop_taken <= r_uops_3_taken
    io_resp_bits_uop_imm_packed <= r_uops_3_imm_packed
    io_resp_bits_uop_csr_addr <= r_uops_3_csr_addr
    io_resp_bits_uop_rob_idx <= r_uops_3_rob_idx
    io_resp_bits_uop_ldq_idx <= r_uops_3_ldq_idx
    io_resp_bits_uop_stq_idx <= r_uops_3_stq_idx
    io_resp_bits_uop_rxq_idx <= r_uops_3_rxq_idx
    io_resp_bits_uop_pdst <= r_uops_3_pdst
    io_resp_bits_uop_prs1 <= r_uops_3_prs1
    io_resp_bits_uop_prs2 <= r_uops_3_prs2
    io_resp_bits_uop_prs3 <= r_uops_3_prs3
    io_resp_bits_uop_ppred <= r_uops_3_ppred
    io_resp_bits_uop_prs1_busy <= r_uops_3_prs1_busy
    io_resp_bits_uop_prs2_busy <= r_uops_3_prs2_busy
    io_resp_bits_uop_prs3_busy <= r_uops_3_prs3_busy
    io_resp_bits_uop_ppred_busy <= r_uops_3_ppred_busy
    io_resp_bits_uop_stale_pdst <= r_uops_3_stale_pdst
    io_resp_bits_uop_exception <= r_uops_3_exception
    io_resp_bits_uop_exc_cause <= r_uops_3_exc_cause
    io_resp_bits_uop_bypassable <= r_uops_3_bypassable
    io_resp_bits_uop_mem_cmd <= r_uops_3_mem_cmd
    io_resp_bits_uop_mem_size <= r_uops_3_mem_size
    io_resp_bits_uop_mem_signed <= r_uops_3_mem_signed
    io_resp_bits_uop_is_fence <= r_uops_3_is_fence
    io_resp_bits_uop_is_fencei <= r_uops_3_is_fencei
    io_resp_bits_uop_is_amo <= r_uops_3_is_amo
    io_resp_bits_uop_uses_ldq <= r_uops_3_uses_ldq
    io_resp_bits_uop_uses_stq <= r_uops_3_uses_stq
    io_resp_bits_uop_is_sys_pc2epc <= r_uops_3_is_sys_pc2epc
    io_resp_bits_uop_is_unique <= r_uops_3_is_unique
    io_resp_bits_uop_flush_on_commit <= r_uops_3_flush_on_commit
    io_resp_bits_uop_ldst_is_rs1 <= r_uops_3_ldst_is_rs1
    io_resp_bits_uop_ldst <= r_uops_3_ldst
    io_resp_bits_uop_lrs1 <= r_uops_3_lrs1
    io_resp_bits_uop_lrs2 <= r_uops_3_lrs2
    io_resp_bits_uop_lrs3 <= r_uops_3_lrs3
    io_resp_bits_uop_ldst_val <= r_uops_3_ldst_val
    io_resp_bits_uop_dst_rtype <= r_uops_3_dst_rtype
    io_resp_bits_uop_lrs1_rtype <= r_uops_3_lrs1_rtype
    io_resp_bits_uop_lrs2_rtype <= r_uops_3_lrs2_rtype
    io_resp_bits_uop_frs3_en <= r_uops_3_frs3_en
    io_resp_bits_uop_fp_val <= r_uops_3_fp_val
    io_resp_bits_uop_fp_single <= r_uops_3_fp_single
    io_resp_bits_uop_xcpt_pf_if <= r_uops_3_xcpt_pf_if
    io_resp_bits_uop_xcpt_ae_if <= r_uops_3_xcpt_ae_if
    io_resp_bits_uop_xcpt_ma_if <= r_uops_3_xcpt_ma_if
    io_resp_bits_uop_bp_debug_if <= r_uops_3_bp_debug_if
    io_resp_bits_uop_bp_xcpt_if <= r_uops_3_bp_xcpt_if
    io_resp_bits_uop_debug_fsrc <= r_uops_3_debug_fsrc
    io_resp_bits_uop_debug_tsrc <= r_uops_3_debug_tsrc
    io_resp_bits_fflags_bits_uop_uopc <= r_uops_3_uopc
    io_resp_bits_fflags_bits_uop_inst <= r_uops_3_inst
    io_resp_bits_fflags_bits_uop_debug_inst <= r_uops_3_debug_inst
    io_resp_bits_fflags_bits_uop_is_rvc <= r_uops_3_is_rvc
    io_resp_bits_fflags_bits_uop_debug_pc <= r_uops_3_debug_pc
    io_resp_bits_fflags_bits_uop_iq_type <= r_uops_3_iq_type
    io_resp_bits_fflags_bits_uop_fu_code <= r_uops_3_fu_code
    io_resp_bits_fflags_bits_uop_ctrl_br_type <= r_uops_3_ctrl_br_type
    io_resp_bits_fflags_bits_uop_ctrl_op1_sel <= r_uops_3_ctrl_op1_sel
    io_resp_bits_fflags_bits_uop_ctrl_op2_sel <= r_uops_3_ctrl_op2_sel
    io_resp_bits_fflags_bits_uop_ctrl_imm_sel <= r_uops_3_ctrl_imm_sel
    io_resp_bits_fflags_bits_uop_ctrl_op_fcn <= r_uops_3_ctrl_op_fcn
    io_resp_bits_fflags_bits_uop_ctrl_fcn_dw <= r_uops_3_ctrl_fcn_dw
    io_resp_bits_fflags_bits_uop_ctrl_csr_cmd <= r_uops_3_ctrl_csr_cmd
    io_resp_bits_fflags_bits_uop_ctrl_is_load <= r_uops_3_ctrl_is_load
    io_resp_bits_fflags_bits_uop_ctrl_is_sta <= r_uops_3_ctrl_is_sta
    io_resp_bits_fflags_bits_uop_ctrl_is_std <= r_uops_3_ctrl_is_std
    io_resp_bits_fflags_bits_uop_iw_state <= r_uops_3_iw_state
    io_resp_bits_fflags_bits_uop_iw_p1_poisoned <= r_uops_3_iw_p1_poisoned
    io_resp_bits_fflags_bits_uop_iw_p2_poisoned <= r_uops_3_iw_p2_poisoned
    io_resp_bits_fflags_bits_uop_is_br <= r_uops_3_is_br
    io_resp_bits_fflags_bits_uop_is_jalr <= r_uops_3_is_jalr
    io_resp_bits_fflags_bits_uop_is_jal <= r_uops_3_is_jal
    io_resp_bits_fflags_bits_uop_is_sfb <= r_uops_3_is_sfb
    io_resp_bits_fflags_bits_uop_br_mask <= io_resp_bits_uop_br_mask_0
    io_resp_bits_fflags_bits_uop_br_tag <= r_uops_3_br_tag
    io_resp_bits_fflags_bits_uop_ftq_idx <= r_uops_3_ftq_idx
    io_resp_bits_fflags_bits_uop_edge_inst <= r_uops_3_edge_inst
    io_resp_bits_fflags_bits_uop_pc_lob <= r_uops_3_pc_lob
    io_resp_bits_fflags_bits_uop_taken <= r_uops_3_taken
    io_resp_bits_fflags_bits_uop_imm_packed <= r_uops_3_imm_packed
    io_resp_bits_fflags_bits_uop_csr_addr <= r_uops_3_csr_addr
    io_resp_bits_fflags_bits_uop_rob_idx <= r_uops_3_rob_idx
    io_resp_bits_fflags_bits_uop_ldq_idx <= r_uops_3_ldq_idx
    io_resp_bits_fflags_bits_uop_stq_idx <= r_uops_3_stq_idx
    io_resp_bits_fflags_bits_uop_rxq_idx <= r_uops_3_rxq_idx
    io_resp_bits_fflags_bits_uop_pdst <= r_uops_3_pdst
    io_resp_bits_fflags_bits_uop_prs1 <= r_uops_3_prs1
    io_resp_bits_fflags_bits_uop_prs2 <= r_uops_3_prs2
    io_resp_bits_fflags_bits_uop_prs3 <= r_uops_3_prs3
    io_resp_bits_fflags_bits_uop_ppred <= r_uops_3_ppred
    io_resp_bits_fflags_bits_uop_prs1_busy <= r_uops_3_prs1_busy
    io_resp_bits_fflags_bits_uop_prs2_busy <= r_uops_3_prs2_busy
    io_resp_bits_fflags_bits_uop_prs3_busy <= r_uops_3_prs3_busy
    io_resp_bits_fflags_bits_uop_ppred_busy <= r_uops_3_ppred_busy
    io_resp_bits_fflags_bits_uop_stale_pdst <= r_uops_3_stale_pdst
    io_resp_bits_fflags_bits_uop_exception <= r_uops_3_exception
    io_resp_bits_fflags_bits_uop_exc_cause <= r_uops_3_exc_cause
    io_resp_bits_fflags_bits_uop_bypassable <= r_uops_3_bypassable
    io_resp_bits_fflags_bits_uop_mem_cmd <= r_uops_3_mem_cmd
    io_resp_bits_fflags_bits_uop_mem_size <= r_uops_3_mem_size
    io_resp_bits_fflags_bits_uop_mem_signed <= r_uops_3_mem_signed
    io_resp_bits_fflags_bits_uop_is_fence <= r_uops_3_is_fence
    io_resp_bits_fflags_bits_uop_is_fencei <= r_uops_3_is_fencei
    io_resp_bits_fflags_bits_uop_is_amo <= r_uops_3_is_amo
    io_resp_bits_fflags_bits_uop_uses_ldq <= r_uops_3_uses_ldq
    io_resp_bits_fflags_bits_uop_uses_stq <= r_uops_3_uses_stq
    io_resp_bits_fflags_bits_uop_is_sys_pc2epc <= r_uops_3_is_sys_pc2epc
    io_resp_bits_fflags_bits_uop_is_unique <= r_uops_3_is_unique
    io_resp_bits_fflags_bits_uop_flush_on_commit <= r_uops_3_flush_on_commit
    io_resp_bits_fflags_bits_uop_ldst_is_rs1 <= r_uops_3_ldst_is_rs1
    io_resp_bits_fflags_bits_uop_ldst <= r_uops_3_ldst
    io_resp_bits_fflags_bits_uop_lrs1 <= r_uops_3_lrs1
    io_resp_bits_fflags_bits_uop_lrs2 <= r_uops_3_lrs2
    io_resp_bits_fflags_bits_uop_lrs3 <= r_uops_3_lrs3
    io_resp_bits_fflags_bits_uop_ldst_val <= r_uops_3_ldst_val
    io_resp_bits_fflags_bits_uop_dst_rtype <= r_uops_3_dst_rtype
    io_resp_bits_fflags_bits_uop_lrs1_rtype <= r_uops_3_lrs1_rtype
    io_resp_bits_fflags_bits_uop_lrs2_rtype <= r_uops_3_lrs2_rtype
    io_resp_bits_fflags_bits_uop_frs3_en <= r_uops_3_frs3_en
    io_resp_bits_fflags_bits_uop_fp_val <= r_uops_3_fp_val
    io_resp_bits_fflags_bits_uop_fp_single <= r_uops_3_fp_single
    io_resp_bits_fflags_bits_uop_xcpt_pf_if <= r_uops_3_xcpt_pf_if
    io_resp_bits_fflags_bits_uop_xcpt_ae_if <= r_uops_3_xcpt_ae_if
    io_resp_bits_fflags_bits_uop_xcpt_ma_if <= r_uops_3_xcpt_ma_if
    io_resp_bits_fflags_bits_uop_bp_debug_if <= r_uops_3_bp_debug_if
    io_resp_bits_fflags_bits_uop_bp_xcpt_if <= r_uops_3_bp_xcpt_if
    io_resp_bits_fflags_bits_uop_debug_fsrc <= r_uops_3_debug_fsrc
    io_resp_bits_fflags_bits_uop_debug_tsrc <= r_uops_3_debug_tsrc
  end
end
