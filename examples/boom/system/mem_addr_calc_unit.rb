# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MemAddrCalcUnit.sv:20 (fixed configuration)
class MemAddrCalcUnit < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "MemAddrCalcUnit"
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
  output :io_resp_bits_addr, width: 40
  output :io_resp_bits_mxcpt_valid
  output :io_resp_bits_sfence_valid
  output :io_resp_bits_sfence_bits_rs1
  output :io_resp_bits_sfence_bits_rs2
  output :io_resp_bits_sfence_bits_addr, width: 39
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8

  wire :_sum_T_3, width: 64
  wire :misaligned
  wire :ma_ld
  wire :ma_st

  behavior do
    _sum_T_3 <= (io_req_bits_rs1_data[63..0] + cat(io_req_bits_uop_imm_packed[19].replicate(52), io_req_bits_uop_imm_packed[19..8])).resize(64)
    _misaligned_1 = (((io_req_bits_uop_mem_size == lit(1, width: 2)) & _sum_T_3[0]) | ((io_req_bits_uop_mem_size == lit(2, width: 2)) & reduce_or(_sum_T_3[1..0])))
    misaligned <= (_misaligned_1 | (reduce_and(io_req_bits_uop_mem_size) & reduce_or(_sum_T_3[2..0])))
    ma_ld <= ((io_req_valid & (io_req_bits_uop_uopc == lit(1, width: 7))) & misaligned)
    _ma_st_2 = (io_req_valid & ((io_req_bits_uop_uopc == lit(2, width: 7)) | (io_req_bits_uop_uopc == lit(67, width: 7))))
    ma_st <= (_ma_st_2 & misaligned)
    io_resp_valid <= (io_req_valid & ((io_brupdate_b1_mispredict_mask & io_req_bits_uop_br_mask) == lit(0, width: 8)))
    io_resp_bits_uop_uopc <= io_req_bits_uop_uopc
    io_resp_bits_uop_inst <= io_req_bits_uop_inst
    io_resp_bits_uop_debug_inst <= io_req_bits_uop_debug_inst
    io_resp_bits_uop_is_rvc <= io_req_bits_uop_is_rvc
    io_resp_bits_uop_debug_pc <= io_req_bits_uop_debug_pc
    io_resp_bits_uop_iq_type <= io_req_bits_uop_iq_type
    io_resp_bits_uop_fu_code <= io_req_bits_uop_fu_code
    io_resp_bits_uop_ctrl_br_type <= io_req_bits_uop_ctrl_br_type
    io_resp_bits_uop_ctrl_op1_sel <= io_req_bits_uop_ctrl_op1_sel
    io_resp_bits_uop_ctrl_op2_sel <= io_req_bits_uop_ctrl_op2_sel
    io_resp_bits_uop_ctrl_imm_sel <= io_req_bits_uop_ctrl_imm_sel
    io_resp_bits_uop_ctrl_op_fcn <= io_req_bits_uop_ctrl_op_fcn
    io_resp_bits_uop_ctrl_fcn_dw <= io_req_bits_uop_ctrl_fcn_dw
    io_resp_bits_uop_ctrl_csr_cmd <= io_req_bits_uop_ctrl_csr_cmd
    io_resp_bits_uop_ctrl_is_load <= io_req_bits_uop_ctrl_is_load
    io_resp_bits_uop_ctrl_is_sta <= io_req_bits_uop_ctrl_is_sta
    io_resp_bits_uop_ctrl_is_std <= io_req_bits_uop_ctrl_is_std
    io_resp_bits_uop_iw_state <= io_req_bits_uop_iw_state
    io_resp_bits_uop_is_br <= io_req_bits_uop_is_br
    io_resp_bits_uop_is_jalr <= io_req_bits_uop_is_jalr
    io_resp_bits_uop_is_jal <= io_req_bits_uop_is_jal
    io_resp_bits_uop_is_sfb <= io_req_bits_uop_is_sfb
    io_resp_bits_uop_br_mask <= (io_req_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    io_resp_bits_uop_br_tag <= io_req_bits_uop_br_tag
    io_resp_bits_uop_ftq_idx <= io_req_bits_uop_ftq_idx
    io_resp_bits_uop_edge_inst <= io_req_bits_uop_edge_inst
    io_resp_bits_uop_pc_lob <= io_req_bits_uop_pc_lob
    io_resp_bits_uop_taken <= io_req_bits_uop_taken
    io_resp_bits_uop_imm_packed <= io_req_bits_uop_imm_packed
    io_resp_bits_uop_csr_addr <= io_req_bits_uop_csr_addr
    io_resp_bits_uop_rob_idx <= io_req_bits_uop_rob_idx
    io_resp_bits_uop_ldq_idx <= io_req_bits_uop_ldq_idx
    io_resp_bits_uop_stq_idx <= io_req_bits_uop_stq_idx
    io_resp_bits_uop_rxq_idx <= io_req_bits_uop_rxq_idx
    io_resp_bits_uop_pdst <= io_req_bits_uop_pdst
    io_resp_bits_uop_prs1 <= io_req_bits_uop_prs1
    io_resp_bits_uop_prs2 <= io_req_bits_uop_prs2
    io_resp_bits_uop_prs3 <= io_req_bits_uop_prs3
    io_resp_bits_uop_ppred <= io_req_bits_uop_ppred
    io_resp_bits_uop_prs1_busy <= io_req_bits_uop_prs1_busy
    io_resp_bits_uop_prs2_busy <= io_req_bits_uop_prs2_busy
    io_resp_bits_uop_prs3_busy <= io_req_bits_uop_prs3_busy
    io_resp_bits_uop_ppred_busy <= io_req_bits_uop_ppred_busy
    io_resp_bits_uop_stale_pdst <= io_req_bits_uop_stale_pdst
    io_resp_bits_uop_exception <= io_req_bits_uop_exception
    io_resp_bits_uop_exc_cause <= io_req_bits_uop_exc_cause
    io_resp_bits_uop_bypassable <= io_req_bits_uop_bypassable
    io_resp_bits_uop_mem_cmd <= io_req_bits_uop_mem_cmd
    io_resp_bits_uop_mem_size <= io_req_bits_uop_mem_size
    io_resp_bits_uop_mem_signed <= io_req_bits_uop_mem_signed
    io_resp_bits_uop_is_fence <= io_req_bits_uop_is_fence
    io_resp_bits_uop_is_fencei <= io_req_bits_uop_is_fencei
    io_resp_bits_uop_is_amo <= io_req_bits_uop_is_amo
    io_resp_bits_uop_uses_ldq <= io_req_bits_uop_uses_ldq
    io_resp_bits_uop_uses_stq <= io_req_bits_uop_uses_stq
    io_resp_bits_uop_is_sys_pc2epc <= io_req_bits_uop_is_sys_pc2epc
    io_resp_bits_uop_is_unique <= io_req_bits_uop_is_unique
    io_resp_bits_uop_flush_on_commit <= io_req_bits_uop_flush_on_commit
    io_resp_bits_uop_ldst_is_rs1 <= io_req_bits_uop_ldst_is_rs1
    io_resp_bits_uop_ldst <= io_req_bits_uop_ldst
    io_resp_bits_uop_lrs1 <= io_req_bits_uop_lrs1
    io_resp_bits_uop_lrs2 <= io_req_bits_uop_lrs2
    io_resp_bits_uop_lrs3 <= io_req_bits_uop_lrs3
    io_resp_bits_uop_ldst_val <= io_req_bits_uop_ldst_val
    io_resp_bits_uop_dst_rtype <= io_req_bits_uop_dst_rtype
    io_resp_bits_uop_lrs1_rtype <= io_req_bits_uop_lrs1_rtype
    io_resp_bits_uop_lrs2_rtype <= io_req_bits_uop_lrs2_rtype
    io_resp_bits_uop_frs3_en <= io_req_bits_uop_frs3_en
    io_resp_bits_uop_fp_val <= io_req_bits_uop_fp_val
    io_resp_bits_uop_fp_single <= io_req_bits_uop_fp_single
    io_resp_bits_uop_xcpt_pf_if <= io_req_bits_uop_xcpt_pf_if
    io_resp_bits_uop_xcpt_ae_if <= io_req_bits_uop_xcpt_ae_if
    io_resp_bits_uop_xcpt_ma_if <= io_req_bits_uop_xcpt_ma_if
    io_resp_bits_uop_bp_debug_if <= io_req_bits_uop_bp_debug_if
    io_resp_bits_uop_bp_xcpt_if <= io_req_bits_uop_bp_xcpt_if
    io_resp_bits_uop_debug_fsrc <= io_req_bits_uop_debug_fsrc
    io_resp_bits_uop_debug_tsrc <= io_req_bits_uop_debug_tsrc
    io_resp_bits_data <= io_req_bits_rs2_data
    io_resp_bits_addr <= cat(
      mux(_sum_T_3[38], reduce_and(_sum_T_3[63..39]), reduce_or(_sum_T_3[63..39])), _sum_T_3[38..0]
    )
    io_resp_bits_mxcpt_valid <= (ma_ld | ma_st)
    io_resp_bits_sfence_valid <= (io_req_valid & (io_req_bits_uop_mem_cmd == lit(20, width: 5)))
    io_resp_bits_sfence_bits_rs1 <= io_req_bits_uop_mem_size[0]
    io_resp_bits_sfence_bits_rs2 <= io_req_bits_uop_mem_size[1]
    io_resp_bits_sfence_bits_addr <= io_req_bits_rs1_data[38..0]
  end
end
