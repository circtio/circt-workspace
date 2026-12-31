# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter3_BoomDCacheResp.sv:2 (fixed configuration)
class Arbiter3BoomDCacheResp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter3_BoomDCacheResp"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_uop_uopc, width: 7
  input :io_in_0_bits_uop_inst, width: 32
  input :io_in_0_bits_uop_debug_inst, width: 32
  input :io_in_0_bits_uop_is_rvc
  input :io_in_0_bits_uop_debug_pc, width: 40
  input :io_in_0_bits_uop_iq_type, width: 3
  input :io_in_0_bits_uop_fu_code, width: 10
  input :io_in_0_bits_uop_ctrl_br_type, width: 4
  input :io_in_0_bits_uop_ctrl_op1_sel, width: 2
  input :io_in_0_bits_uop_ctrl_op2_sel, width: 3
  input :io_in_0_bits_uop_ctrl_imm_sel, width: 3
  input :io_in_0_bits_uop_ctrl_op_fcn, width: 5
  input :io_in_0_bits_uop_ctrl_fcn_dw
  input :io_in_0_bits_uop_ctrl_csr_cmd, width: 3
  input :io_in_0_bits_uop_ctrl_is_load
  input :io_in_0_bits_uop_ctrl_is_sta
  input :io_in_0_bits_uop_ctrl_is_std
  input :io_in_0_bits_uop_iw_state, width: 2
  input :io_in_0_bits_uop_iw_p1_poisoned
  input :io_in_0_bits_uop_iw_p2_poisoned
  input :io_in_0_bits_uop_is_br
  input :io_in_0_bits_uop_is_jalr
  input :io_in_0_bits_uop_is_jal
  input :io_in_0_bits_uop_is_sfb
  input :io_in_0_bits_uop_br_mask, width: 8
  input :io_in_0_bits_uop_br_tag, width: 3
  input :io_in_0_bits_uop_ftq_idx, width: 4
  input :io_in_0_bits_uop_edge_inst
  input :io_in_0_bits_uop_pc_lob, width: 6
  input :io_in_0_bits_uop_taken
  input :io_in_0_bits_uop_imm_packed, width: 20
  input :io_in_0_bits_uop_csr_addr, width: 12
  input :io_in_0_bits_uop_rob_idx, width: 5
  input :io_in_0_bits_uop_ldq_idx, width: 3
  input :io_in_0_bits_uop_stq_idx, width: 3
  input :io_in_0_bits_uop_rxq_idx, width: 2
  input :io_in_0_bits_uop_pdst, width: 6
  input :io_in_0_bits_uop_prs1, width: 6
  input :io_in_0_bits_uop_prs2, width: 6
  input :io_in_0_bits_uop_prs3, width: 6
  input :io_in_0_bits_uop_ppred, width: 4
  input :io_in_0_bits_uop_prs1_busy
  input :io_in_0_bits_uop_prs2_busy
  input :io_in_0_bits_uop_prs3_busy
  input :io_in_0_bits_uop_ppred_busy
  input :io_in_0_bits_uop_stale_pdst, width: 6
  input :io_in_0_bits_uop_exception
  input :io_in_0_bits_uop_exc_cause, width: 64
  input :io_in_0_bits_uop_bypassable
  input :io_in_0_bits_uop_mem_cmd, width: 5
  input :io_in_0_bits_uop_mem_size, width: 2
  input :io_in_0_bits_uop_mem_signed
  input :io_in_0_bits_uop_is_fence
  input :io_in_0_bits_uop_is_fencei
  input :io_in_0_bits_uop_is_amo
  input :io_in_0_bits_uop_uses_ldq
  input :io_in_0_bits_uop_uses_stq
  input :io_in_0_bits_uop_is_sys_pc2epc
  input :io_in_0_bits_uop_is_unique
  input :io_in_0_bits_uop_flush_on_commit
  input :io_in_0_bits_uop_ldst_is_rs1
  input :io_in_0_bits_uop_ldst, width: 6
  input :io_in_0_bits_uop_lrs1, width: 6
  input :io_in_0_bits_uop_lrs2, width: 6
  input :io_in_0_bits_uop_lrs3, width: 6
  input :io_in_0_bits_uop_ldst_val
  input :io_in_0_bits_uop_dst_rtype, width: 2
  input :io_in_0_bits_uop_lrs1_rtype, width: 2
  input :io_in_0_bits_uop_lrs2_rtype, width: 2
  input :io_in_0_bits_uop_frs3_en
  input :io_in_0_bits_uop_fp_val
  input :io_in_0_bits_uop_fp_single
  input :io_in_0_bits_uop_xcpt_pf_if
  input :io_in_0_bits_uop_xcpt_ae_if
  input :io_in_0_bits_uop_xcpt_ma_if
  input :io_in_0_bits_uop_bp_debug_if
  input :io_in_0_bits_uop_bp_xcpt_if
  input :io_in_0_bits_uop_debug_fsrc, width: 2
  input :io_in_0_bits_uop_debug_tsrc, width: 2
  input :io_in_0_bits_data, width: 64
  input :io_in_0_bits_is_hella
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_uop_uopc, width: 7
  input :io_in_1_bits_uop_inst, width: 32
  input :io_in_1_bits_uop_debug_inst, width: 32
  input :io_in_1_bits_uop_is_rvc
  input :io_in_1_bits_uop_debug_pc, width: 40
  input :io_in_1_bits_uop_iq_type, width: 3
  input :io_in_1_bits_uop_fu_code, width: 10
  input :io_in_1_bits_uop_ctrl_br_type, width: 4
  input :io_in_1_bits_uop_ctrl_op1_sel, width: 2
  input :io_in_1_bits_uop_ctrl_op2_sel, width: 3
  input :io_in_1_bits_uop_ctrl_imm_sel, width: 3
  input :io_in_1_bits_uop_ctrl_op_fcn, width: 5
  input :io_in_1_bits_uop_ctrl_fcn_dw
  input :io_in_1_bits_uop_ctrl_csr_cmd, width: 3
  input :io_in_1_bits_uop_ctrl_is_load
  input :io_in_1_bits_uop_ctrl_is_sta
  input :io_in_1_bits_uop_ctrl_is_std
  input :io_in_1_bits_uop_iw_state, width: 2
  input :io_in_1_bits_uop_iw_p1_poisoned
  input :io_in_1_bits_uop_iw_p2_poisoned
  input :io_in_1_bits_uop_is_br
  input :io_in_1_bits_uop_is_jalr
  input :io_in_1_bits_uop_is_jal
  input :io_in_1_bits_uop_is_sfb
  input :io_in_1_bits_uop_br_mask, width: 8
  input :io_in_1_bits_uop_br_tag, width: 3
  input :io_in_1_bits_uop_ftq_idx, width: 4
  input :io_in_1_bits_uop_edge_inst
  input :io_in_1_bits_uop_pc_lob, width: 6
  input :io_in_1_bits_uop_taken
  input :io_in_1_bits_uop_imm_packed, width: 20
  input :io_in_1_bits_uop_csr_addr, width: 12
  input :io_in_1_bits_uop_rob_idx, width: 5
  input :io_in_1_bits_uop_ldq_idx, width: 3
  input :io_in_1_bits_uop_stq_idx, width: 3
  input :io_in_1_bits_uop_rxq_idx, width: 2
  input :io_in_1_bits_uop_pdst, width: 6
  input :io_in_1_bits_uop_prs1, width: 6
  input :io_in_1_bits_uop_prs2, width: 6
  input :io_in_1_bits_uop_prs3, width: 6
  input :io_in_1_bits_uop_ppred, width: 4
  input :io_in_1_bits_uop_prs1_busy
  input :io_in_1_bits_uop_prs2_busy
  input :io_in_1_bits_uop_prs3_busy
  input :io_in_1_bits_uop_ppred_busy
  input :io_in_1_bits_uop_stale_pdst, width: 6
  input :io_in_1_bits_uop_exception
  input :io_in_1_bits_uop_exc_cause, width: 64
  input :io_in_1_bits_uop_bypassable
  input :io_in_1_bits_uop_mem_cmd, width: 5
  input :io_in_1_bits_uop_mem_size, width: 2
  input :io_in_1_bits_uop_mem_signed
  input :io_in_1_bits_uop_is_fence
  input :io_in_1_bits_uop_is_fencei
  input :io_in_1_bits_uop_is_amo
  input :io_in_1_bits_uop_uses_ldq
  input :io_in_1_bits_uop_uses_stq
  input :io_in_1_bits_uop_is_sys_pc2epc
  input :io_in_1_bits_uop_is_unique
  input :io_in_1_bits_uop_flush_on_commit
  input :io_in_1_bits_uop_ldst_is_rs1
  input :io_in_1_bits_uop_ldst, width: 6
  input :io_in_1_bits_uop_lrs1, width: 6
  input :io_in_1_bits_uop_lrs2, width: 6
  input :io_in_1_bits_uop_lrs3, width: 6
  input :io_in_1_bits_uop_ldst_val
  input :io_in_1_bits_uop_dst_rtype, width: 2
  input :io_in_1_bits_uop_lrs1_rtype, width: 2
  input :io_in_1_bits_uop_lrs2_rtype, width: 2
  input :io_in_1_bits_uop_frs3_en
  input :io_in_1_bits_uop_fp_val
  input :io_in_1_bits_uop_fp_single
  input :io_in_1_bits_uop_xcpt_pf_if
  input :io_in_1_bits_uop_xcpt_ae_if
  input :io_in_1_bits_uop_xcpt_ma_if
  input :io_in_1_bits_uop_bp_debug_if
  input :io_in_1_bits_uop_bp_xcpt_if
  input :io_in_1_bits_uop_debug_fsrc, width: 2
  input :io_in_1_bits_uop_debug_tsrc, width: 2
  input :io_in_1_bits_data, width: 64
  input :io_in_1_bits_is_hella
  output :io_in_2_ready
  input :io_in_2_valid
  input :io_in_2_bits_uop_uopc, width: 7
  input :io_in_2_bits_uop_inst, width: 32
  input :io_in_2_bits_uop_debug_inst, width: 32
  input :io_in_2_bits_uop_is_rvc
  input :io_in_2_bits_uop_debug_pc, width: 40
  input :io_in_2_bits_uop_iq_type, width: 3
  input :io_in_2_bits_uop_fu_code, width: 10
  input :io_in_2_bits_uop_ctrl_br_type, width: 4
  input :io_in_2_bits_uop_ctrl_op1_sel, width: 2
  input :io_in_2_bits_uop_ctrl_op2_sel, width: 3
  input :io_in_2_bits_uop_ctrl_imm_sel, width: 3
  input :io_in_2_bits_uop_ctrl_op_fcn, width: 5
  input :io_in_2_bits_uop_ctrl_fcn_dw
  input :io_in_2_bits_uop_ctrl_csr_cmd, width: 3
  input :io_in_2_bits_uop_ctrl_is_load
  input :io_in_2_bits_uop_ctrl_is_sta
  input :io_in_2_bits_uop_ctrl_is_std
  input :io_in_2_bits_uop_iw_state, width: 2
  input :io_in_2_bits_uop_iw_p1_poisoned
  input :io_in_2_bits_uop_iw_p2_poisoned
  input :io_in_2_bits_uop_is_br
  input :io_in_2_bits_uop_is_jalr
  input :io_in_2_bits_uop_is_jal
  input :io_in_2_bits_uop_is_sfb
  input :io_in_2_bits_uop_br_mask, width: 8
  input :io_in_2_bits_uop_br_tag, width: 3
  input :io_in_2_bits_uop_ftq_idx, width: 4
  input :io_in_2_bits_uop_edge_inst
  input :io_in_2_bits_uop_pc_lob, width: 6
  input :io_in_2_bits_uop_taken
  input :io_in_2_bits_uop_imm_packed, width: 20
  input :io_in_2_bits_uop_csr_addr, width: 12
  input :io_in_2_bits_uop_rob_idx, width: 5
  input :io_in_2_bits_uop_ldq_idx, width: 3
  input :io_in_2_bits_uop_stq_idx, width: 3
  input :io_in_2_bits_uop_rxq_idx, width: 2
  input :io_in_2_bits_uop_pdst, width: 6
  input :io_in_2_bits_uop_prs1, width: 6
  input :io_in_2_bits_uop_prs2, width: 6
  input :io_in_2_bits_uop_prs3, width: 6
  input :io_in_2_bits_uop_ppred, width: 4
  input :io_in_2_bits_uop_prs1_busy
  input :io_in_2_bits_uop_prs2_busy
  input :io_in_2_bits_uop_prs3_busy
  input :io_in_2_bits_uop_ppred_busy
  input :io_in_2_bits_uop_stale_pdst, width: 6
  input :io_in_2_bits_uop_exception
  input :io_in_2_bits_uop_exc_cause, width: 64
  input :io_in_2_bits_uop_bypassable
  input :io_in_2_bits_uop_mem_cmd, width: 5
  input :io_in_2_bits_uop_mem_size, width: 2
  input :io_in_2_bits_uop_mem_signed
  input :io_in_2_bits_uop_is_fence
  input :io_in_2_bits_uop_is_fencei
  input :io_in_2_bits_uop_is_amo
  input :io_in_2_bits_uop_uses_ldq
  input :io_in_2_bits_uop_uses_stq
  input :io_in_2_bits_uop_is_sys_pc2epc
  input :io_in_2_bits_uop_is_unique
  input :io_in_2_bits_uop_flush_on_commit
  input :io_in_2_bits_uop_ldst_is_rs1
  input :io_in_2_bits_uop_ldst, width: 6
  input :io_in_2_bits_uop_lrs1, width: 6
  input :io_in_2_bits_uop_lrs2, width: 6
  input :io_in_2_bits_uop_lrs3, width: 6
  input :io_in_2_bits_uop_ldst_val
  input :io_in_2_bits_uop_dst_rtype, width: 2
  input :io_in_2_bits_uop_lrs1_rtype, width: 2
  input :io_in_2_bits_uop_lrs2_rtype, width: 2
  input :io_in_2_bits_uop_frs3_en
  input :io_in_2_bits_uop_fp_val
  input :io_in_2_bits_uop_fp_single
  input :io_in_2_bits_uop_xcpt_pf_if
  input :io_in_2_bits_uop_xcpt_ae_if
  input :io_in_2_bits_uop_xcpt_ma_if
  input :io_in_2_bits_uop_bp_debug_if
  input :io_in_2_bits_uop_bp_xcpt_if
  input :io_in_2_bits_uop_debug_fsrc, width: 2
  input :io_in_2_bits_uop_debug_tsrc, width: 2
  input :io_in_2_bits_data, width: 64
  input :io_in_2_bits_is_hella
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_uop_uopc, width: 7
  output :io_out_bits_uop_inst, width: 32
  output :io_out_bits_uop_debug_inst, width: 32
  output :io_out_bits_uop_is_rvc
  output :io_out_bits_uop_debug_pc, width: 40
  output :io_out_bits_uop_iq_type, width: 3
  output :io_out_bits_uop_fu_code, width: 10
  output :io_out_bits_uop_ctrl_br_type, width: 4
  output :io_out_bits_uop_ctrl_op1_sel, width: 2
  output :io_out_bits_uop_ctrl_op2_sel, width: 3
  output :io_out_bits_uop_ctrl_imm_sel, width: 3
  output :io_out_bits_uop_ctrl_op_fcn, width: 5
  output :io_out_bits_uop_ctrl_fcn_dw
  output :io_out_bits_uop_ctrl_csr_cmd, width: 3
  output :io_out_bits_uop_ctrl_is_load
  output :io_out_bits_uop_ctrl_is_sta
  output :io_out_bits_uop_ctrl_is_std
  output :io_out_bits_uop_iw_state, width: 2
  output :io_out_bits_uop_iw_p1_poisoned
  output :io_out_bits_uop_iw_p2_poisoned
  output :io_out_bits_uop_is_br
  output :io_out_bits_uop_is_jalr
  output :io_out_bits_uop_is_jal
  output :io_out_bits_uop_is_sfb
  output :io_out_bits_uop_br_mask, width: 8
  output :io_out_bits_uop_br_tag, width: 3
  output :io_out_bits_uop_ftq_idx, width: 4
  output :io_out_bits_uop_edge_inst
  output :io_out_bits_uop_pc_lob, width: 6
  output :io_out_bits_uop_taken
  output :io_out_bits_uop_imm_packed, width: 20
  output :io_out_bits_uop_csr_addr, width: 12
  output :io_out_bits_uop_rob_idx, width: 5
  output :io_out_bits_uop_ldq_idx, width: 3
  output :io_out_bits_uop_stq_idx, width: 3
  output :io_out_bits_uop_rxq_idx, width: 2
  output :io_out_bits_uop_pdst, width: 6
  output :io_out_bits_uop_prs1, width: 6
  output :io_out_bits_uop_prs2, width: 6
  output :io_out_bits_uop_prs3, width: 6
  output :io_out_bits_uop_ppred, width: 4
  output :io_out_bits_uop_prs1_busy
  output :io_out_bits_uop_prs2_busy
  output :io_out_bits_uop_prs3_busy
  output :io_out_bits_uop_ppred_busy
  output :io_out_bits_uop_stale_pdst, width: 6
  output :io_out_bits_uop_exception
  output :io_out_bits_uop_exc_cause, width: 64
  output :io_out_bits_uop_bypassable
  output :io_out_bits_uop_mem_cmd, width: 5
  output :io_out_bits_uop_mem_size, width: 2
  output :io_out_bits_uop_mem_signed
  output :io_out_bits_uop_is_fence
  output :io_out_bits_uop_is_fencei
  output :io_out_bits_uop_is_amo
  output :io_out_bits_uop_uses_ldq
  output :io_out_bits_uop_uses_stq
  output :io_out_bits_uop_is_sys_pc2epc
  output :io_out_bits_uop_is_unique
  output :io_out_bits_uop_flush_on_commit
  output :io_out_bits_uop_ldst_is_rs1
  output :io_out_bits_uop_ldst, width: 6
  output :io_out_bits_uop_lrs1, width: 6
  output :io_out_bits_uop_lrs2, width: 6
  output :io_out_bits_uop_lrs3, width: 6
  output :io_out_bits_uop_ldst_val
  output :io_out_bits_uop_dst_rtype, width: 2
  output :io_out_bits_uop_lrs1_rtype, width: 2
  output :io_out_bits_uop_lrs2_rtype, width: 2
  output :io_out_bits_uop_frs3_en
  output :io_out_bits_uop_fp_val
  output :io_out_bits_uop_fp_single
  output :io_out_bits_uop_xcpt_pf_if
  output :io_out_bits_uop_xcpt_ae_if
  output :io_out_bits_uop_xcpt_ma_if
  output :io_out_bits_uop_bp_debug_if
  output :io_out_bits_uop_bp_xcpt_if
  output :io_out_bits_uop_debug_fsrc, width: 2
  output :io_out_bits_uop_debug_tsrc, width: 2
  output :io_out_bits_data, width: 64
  output :io_out_bits_is_hella

  wire :_io_out_valid_T

  behavior do
    _io_out_valid_T <= (io_in_0_valid | io_in_1_valid)
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_in_2_ready <= ((~_io_out_valid_T) & io_out_ready)
    io_out_valid <= (_io_out_valid_T | io_in_2_valid)
    io_out_bits_uop_uopc <= mux(io_in_0_valid, io_in_0_bits_uop_uopc, mux(io_in_1_valid, io_in_1_bits_uop_uopc, io_in_2_bits_uop_uopc))
    io_out_bits_uop_inst <= mux(io_in_0_valid, io_in_0_bits_uop_inst, mux(io_in_1_valid, io_in_1_bits_uop_inst, io_in_2_bits_uop_inst))
    io_out_bits_uop_debug_inst <= mux(io_in_0_valid, io_in_0_bits_uop_debug_inst, mux(io_in_1_valid, io_in_1_bits_uop_debug_inst, io_in_2_bits_uop_debug_inst))
    io_out_bits_uop_is_rvc <= mux(io_in_0_valid, io_in_0_bits_uop_is_rvc, mux(io_in_1_valid, io_in_1_bits_uop_is_rvc, io_in_2_bits_uop_is_rvc))
    io_out_bits_uop_debug_pc <= mux(io_in_0_valid, io_in_0_bits_uop_debug_pc, mux(io_in_1_valid, io_in_1_bits_uop_debug_pc, io_in_2_bits_uop_debug_pc))
    io_out_bits_uop_iq_type <= mux(io_in_0_valid, io_in_0_bits_uop_iq_type, mux(io_in_1_valid, io_in_1_bits_uop_iq_type, io_in_2_bits_uop_iq_type))
    io_out_bits_uop_fu_code <= mux(io_in_0_valid, io_in_0_bits_uop_fu_code, mux(io_in_1_valid, io_in_1_bits_uop_fu_code, io_in_2_bits_uop_fu_code))
    io_out_bits_uop_ctrl_br_type <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_br_type, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_br_type, io_in_2_bits_uop_ctrl_br_type))
    io_out_bits_uop_ctrl_op1_sel <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_op1_sel, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_op1_sel, io_in_2_bits_uop_ctrl_op1_sel))
    io_out_bits_uop_ctrl_op2_sel <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_op2_sel, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_op2_sel, io_in_2_bits_uop_ctrl_op2_sel))
    io_out_bits_uop_ctrl_imm_sel <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_imm_sel, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_imm_sel, io_in_2_bits_uop_ctrl_imm_sel))
    io_out_bits_uop_ctrl_op_fcn <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_op_fcn, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_op_fcn, io_in_2_bits_uop_ctrl_op_fcn))
    io_out_bits_uop_ctrl_fcn_dw <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_fcn_dw, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_fcn_dw, io_in_2_bits_uop_ctrl_fcn_dw))
    io_out_bits_uop_ctrl_csr_cmd <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_csr_cmd, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_csr_cmd, io_in_2_bits_uop_ctrl_csr_cmd))
    io_out_bits_uop_ctrl_is_load <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_is_load, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_is_load, io_in_2_bits_uop_ctrl_is_load))
    io_out_bits_uop_ctrl_is_sta <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_is_sta, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_is_sta, io_in_2_bits_uop_ctrl_is_sta))
    io_out_bits_uop_ctrl_is_std <= mux(io_in_0_valid, io_in_0_bits_uop_ctrl_is_std, mux(io_in_1_valid, io_in_1_bits_uop_ctrl_is_std, io_in_2_bits_uop_ctrl_is_std))
    io_out_bits_uop_iw_state <= mux(io_in_0_valid, io_in_0_bits_uop_iw_state, mux(io_in_1_valid, io_in_1_bits_uop_iw_state, io_in_2_bits_uop_iw_state))
    io_out_bits_uop_iw_p1_poisoned <= mux(io_in_0_valid, io_in_0_bits_uop_iw_p1_poisoned, mux(io_in_1_valid, io_in_1_bits_uop_iw_p1_poisoned, io_in_2_bits_uop_iw_p1_poisoned))
    io_out_bits_uop_iw_p2_poisoned <= mux(io_in_0_valid, io_in_0_bits_uop_iw_p2_poisoned, mux(io_in_1_valid, io_in_1_bits_uop_iw_p2_poisoned, io_in_2_bits_uop_iw_p2_poisoned))
    io_out_bits_uop_is_br <= mux(io_in_0_valid, io_in_0_bits_uop_is_br, mux(io_in_1_valid, io_in_1_bits_uop_is_br, io_in_2_bits_uop_is_br))
    io_out_bits_uop_is_jalr <= mux(io_in_0_valid, io_in_0_bits_uop_is_jalr, mux(io_in_1_valid, io_in_1_bits_uop_is_jalr, io_in_2_bits_uop_is_jalr))
    io_out_bits_uop_is_jal <= mux(io_in_0_valid, io_in_0_bits_uop_is_jal, mux(io_in_1_valid, io_in_1_bits_uop_is_jal, io_in_2_bits_uop_is_jal))
    io_out_bits_uop_is_sfb <= mux(io_in_0_valid, io_in_0_bits_uop_is_sfb, mux(io_in_1_valid, io_in_1_bits_uop_is_sfb, io_in_2_bits_uop_is_sfb))
    io_out_bits_uop_br_mask <= mux(io_in_0_valid, io_in_0_bits_uop_br_mask, mux(io_in_1_valid, io_in_1_bits_uop_br_mask, io_in_2_bits_uop_br_mask))
    io_out_bits_uop_br_tag <= mux(io_in_0_valid, io_in_0_bits_uop_br_tag, mux(io_in_1_valid, io_in_1_bits_uop_br_tag, io_in_2_bits_uop_br_tag))
    io_out_bits_uop_ftq_idx <= mux(io_in_0_valid, io_in_0_bits_uop_ftq_idx, mux(io_in_1_valid, io_in_1_bits_uop_ftq_idx, io_in_2_bits_uop_ftq_idx))
    io_out_bits_uop_edge_inst <= mux(io_in_0_valid, io_in_0_bits_uop_edge_inst, mux(io_in_1_valid, io_in_1_bits_uop_edge_inst, io_in_2_bits_uop_edge_inst))
    io_out_bits_uop_pc_lob <= mux(io_in_0_valid, io_in_0_bits_uop_pc_lob, mux(io_in_1_valid, io_in_1_bits_uop_pc_lob, io_in_2_bits_uop_pc_lob))
    io_out_bits_uop_taken <= mux(io_in_0_valid, io_in_0_bits_uop_taken, mux(io_in_1_valid, io_in_1_bits_uop_taken, io_in_2_bits_uop_taken))
    io_out_bits_uop_imm_packed <= mux(io_in_0_valid, io_in_0_bits_uop_imm_packed, mux(io_in_1_valid, io_in_1_bits_uop_imm_packed, io_in_2_bits_uop_imm_packed))
    io_out_bits_uop_csr_addr <= mux(io_in_0_valid, io_in_0_bits_uop_csr_addr, mux(io_in_1_valid, io_in_1_bits_uop_csr_addr, io_in_2_bits_uop_csr_addr))
    io_out_bits_uop_rob_idx <= mux(io_in_0_valid, io_in_0_bits_uop_rob_idx, mux(io_in_1_valid, io_in_1_bits_uop_rob_idx, io_in_2_bits_uop_rob_idx))
    io_out_bits_uop_ldq_idx <= mux(io_in_0_valid, io_in_0_bits_uop_ldq_idx, mux(io_in_1_valid, io_in_1_bits_uop_ldq_idx, io_in_2_bits_uop_ldq_idx))
    io_out_bits_uop_stq_idx <= mux(io_in_0_valid, io_in_0_bits_uop_stq_idx, mux(io_in_1_valid, io_in_1_bits_uop_stq_idx, io_in_2_bits_uop_stq_idx))
    io_out_bits_uop_rxq_idx <= mux(io_in_0_valid, io_in_0_bits_uop_rxq_idx, mux(io_in_1_valid, io_in_1_bits_uop_rxq_idx, io_in_2_bits_uop_rxq_idx))
    io_out_bits_uop_pdst <= mux(io_in_0_valid, io_in_0_bits_uop_pdst, mux(io_in_1_valid, io_in_1_bits_uop_pdst, io_in_2_bits_uop_pdst))
    io_out_bits_uop_prs1 <= mux(io_in_0_valid, io_in_0_bits_uop_prs1, mux(io_in_1_valid, io_in_1_bits_uop_prs1, io_in_2_bits_uop_prs1))
    io_out_bits_uop_prs2 <= mux(io_in_0_valid, io_in_0_bits_uop_prs2, mux(io_in_1_valid, io_in_1_bits_uop_prs2, io_in_2_bits_uop_prs2))
    io_out_bits_uop_prs3 <= mux(io_in_0_valid, io_in_0_bits_uop_prs3, mux(io_in_1_valid, io_in_1_bits_uop_prs3, io_in_2_bits_uop_prs3))
    io_out_bits_uop_ppred <= mux(io_in_0_valid, io_in_0_bits_uop_ppred, mux(io_in_1_valid, io_in_1_bits_uop_ppred, io_in_2_bits_uop_ppred))
    io_out_bits_uop_prs1_busy <= mux(io_in_0_valid, io_in_0_bits_uop_prs1_busy, mux(io_in_1_valid, io_in_1_bits_uop_prs1_busy, io_in_2_bits_uop_prs1_busy))
    io_out_bits_uop_prs2_busy <= mux(io_in_0_valid, io_in_0_bits_uop_prs2_busy, mux(io_in_1_valid, io_in_1_bits_uop_prs2_busy, io_in_2_bits_uop_prs2_busy))
    io_out_bits_uop_prs3_busy <= mux(io_in_0_valid, io_in_0_bits_uop_prs3_busy, mux(io_in_1_valid, io_in_1_bits_uop_prs3_busy, io_in_2_bits_uop_prs3_busy))
    io_out_bits_uop_ppred_busy <= mux(io_in_0_valid, io_in_0_bits_uop_ppred_busy, mux(io_in_1_valid, io_in_1_bits_uop_ppred_busy, io_in_2_bits_uop_ppred_busy))
    io_out_bits_uop_stale_pdst <= mux(io_in_0_valid, io_in_0_bits_uop_stale_pdst, mux(io_in_1_valid, io_in_1_bits_uop_stale_pdst, io_in_2_bits_uop_stale_pdst))
    io_out_bits_uop_exception <= mux(io_in_0_valid, io_in_0_bits_uop_exception, mux(io_in_1_valid, io_in_1_bits_uop_exception, io_in_2_bits_uop_exception))
    io_out_bits_uop_exc_cause <= mux(io_in_0_valid, io_in_0_bits_uop_exc_cause, mux(io_in_1_valid, io_in_1_bits_uop_exc_cause, io_in_2_bits_uop_exc_cause))
    io_out_bits_uop_bypassable <= mux(io_in_0_valid, io_in_0_bits_uop_bypassable, mux(io_in_1_valid, io_in_1_bits_uop_bypassable, io_in_2_bits_uop_bypassable))
    io_out_bits_uop_mem_cmd <= mux(io_in_0_valid, io_in_0_bits_uop_mem_cmd, mux(io_in_1_valid, io_in_1_bits_uop_mem_cmd, io_in_2_bits_uop_mem_cmd))
    io_out_bits_uop_mem_size <= mux(io_in_0_valid, io_in_0_bits_uop_mem_size, mux(io_in_1_valid, io_in_1_bits_uop_mem_size, io_in_2_bits_uop_mem_size))
    io_out_bits_uop_mem_signed <= mux(io_in_0_valid, io_in_0_bits_uop_mem_signed, mux(io_in_1_valid, io_in_1_bits_uop_mem_signed, io_in_2_bits_uop_mem_signed))
    io_out_bits_uop_is_fence <= mux(io_in_0_valid, io_in_0_bits_uop_is_fence, mux(io_in_1_valid, io_in_1_bits_uop_is_fence, io_in_2_bits_uop_is_fence))
    io_out_bits_uop_is_fencei <= mux(io_in_0_valid, io_in_0_bits_uop_is_fencei, mux(io_in_1_valid, io_in_1_bits_uop_is_fencei, io_in_2_bits_uop_is_fencei))
    io_out_bits_uop_is_amo <= mux(io_in_0_valid, io_in_0_bits_uop_is_amo, mux(io_in_1_valid, io_in_1_bits_uop_is_amo, io_in_2_bits_uop_is_amo))
    io_out_bits_uop_uses_ldq <= mux(io_in_0_valid, io_in_0_bits_uop_uses_ldq, mux(io_in_1_valid, io_in_1_bits_uop_uses_ldq, io_in_2_bits_uop_uses_ldq))
    io_out_bits_uop_uses_stq <= mux(io_in_0_valid, io_in_0_bits_uop_uses_stq, mux(io_in_1_valid, io_in_1_bits_uop_uses_stq, io_in_2_bits_uop_uses_stq))
    io_out_bits_uop_is_sys_pc2epc <= mux(io_in_0_valid, io_in_0_bits_uop_is_sys_pc2epc, mux(io_in_1_valid, io_in_1_bits_uop_is_sys_pc2epc, io_in_2_bits_uop_is_sys_pc2epc))
    io_out_bits_uop_is_unique <= mux(io_in_0_valid, io_in_0_bits_uop_is_unique, mux(io_in_1_valid, io_in_1_bits_uop_is_unique, io_in_2_bits_uop_is_unique))
    io_out_bits_uop_flush_on_commit <= mux(io_in_0_valid, io_in_0_bits_uop_flush_on_commit, mux(io_in_1_valid, io_in_1_bits_uop_flush_on_commit, io_in_2_bits_uop_flush_on_commit))
    io_out_bits_uop_ldst_is_rs1 <= mux(io_in_0_valid, io_in_0_bits_uop_ldst_is_rs1, mux(io_in_1_valid, io_in_1_bits_uop_ldst_is_rs1, io_in_2_bits_uop_ldst_is_rs1))
    io_out_bits_uop_ldst <= mux(io_in_0_valid, io_in_0_bits_uop_ldst, mux(io_in_1_valid, io_in_1_bits_uop_ldst, io_in_2_bits_uop_ldst))
    io_out_bits_uop_lrs1 <= mux(io_in_0_valid, io_in_0_bits_uop_lrs1, mux(io_in_1_valid, io_in_1_bits_uop_lrs1, io_in_2_bits_uop_lrs1))
    io_out_bits_uop_lrs2 <= mux(io_in_0_valid, io_in_0_bits_uop_lrs2, mux(io_in_1_valid, io_in_1_bits_uop_lrs2, io_in_2_bits_uop_lrs2))
    io_out_bits_uop_lrs3 <= mux(io_in_0_valid, io_in_0_bits_uop_lrs3, mux(io_in_1_valid, io_in_1_bits_uop_lrs3, io_in_2_bits_uop_lrs3))
    io_out_bits_uop_ldst_val <= mux(io_in_0_valid, io_in_0_bits_uop_ldst_val, mux(io_in_1_valid, io_in_1_bits_uop_ldst_val, io_in_2_bits_uop_ldst_val))
    io_out_bits_uop_dst_rtype <= mux(io_in_0_valid, io_in_0_bits_uop_dst_rtype, mux(io_in_1_valid, io_in_1_bits_uop_dst_rtype, io_in_2_bits_uop_dst_rtype))
    io_out_bits_uop_lrs1_rtype <= mux(io_in_0_valid, io_in_0_bits_uop_lrs1_rtype, mux(io_in_1_valid, io_in_1_bits_uop_lrs1_rtype, io_in_2_bits_uop_lrs1_rtype))
    io_out_bits_uop_lrs2_rtype <= mux(io_in_0_valid, io_in_0_bits_uop_lrs2_rtype, mux(io_in_1_valid, io_in_1_bits_uop_lrs2_rtype, io_in_2_bits_uop_lrs2_rtype))
    io_out_bits_uop_frs3_en <= mux(io_in_0_valid, io_in_0_bits_uop_frs3_en, mux(io_in_1_valid, io_in_1_bits_uop_frs3_en, io_in_2_bits_uop_frs3_en))
    io_out_bits_uop_fp_val <= mux(io_in_0_valid, io_in_0_bits_uop_fp_val, mux(io_in_1_valid, io_in_1_bits_uop_fp_val, io_in_2_bits_uop_fp_val))
    io_out_bits_uop_fp_single <= mux(io_in_0_valid, io_in_0_bits_uop_fp_single, mux(io_in_1_valid, io_in_1_bits_uop_fp_single, io_in_2_bits_uop_fp_single))
    io_out_bits_uop_xcpt_pf_if <= mux(io_in_0_valid, io_in_0_bits_uop_xcpt_pf_if, mux(io_in_1_valid, io_in_1_bits_uop_xcpt_pf_if, io_in_2_bits_uop_xcpt_pf_if))
    io_out_bits_uop_xcpt_ae_if <= mux(io_in_0_valid, io_in_0_bits_uop_xcpt_ae_if, mux(io_in_1_valid, io_in_1_bits_uop_xcpt_ae_if, io_in_2_bits_uop_xcpt_ae_if))
    io_out_bits_uop_xcpt_ma_if <= mux(io_in_0_valid, io_in_0_bits_uop_xcpt_ma_if, mux(io_in_1_valid, io_in_1_bits_uop_xcpt_ma_if, io_in_2_bits_uop_xcpt_ma_if))
    io_out_bits_uop_bp_debug_if <= mux(io_in_0_valid, io_in_0_bits_uop_bp_debug_if, mux(io_in_1_valid, io_in_1_bits_uop_bp_debug_if, io_in_2_bits_uop_bp_debug_if))
    io_out_bits_uop_bp_xcpt_if <= mux(io_in_0_valid, io_in_0_bits_uop_bp_xcpt_if, mux(io_in_1_valid, io_in_1_bits_uop_bp_xcpt_if, io_in_2_bits_uop_bp_xcpt_if))
    io_out_bits_uop_debug_fsrc <= mux(io_in_0_valid, io_in_0_bits_uop_debug_fsrc, mux(io_in_1_valid, io_in_1_bits_uop_debug_fsrc, io_in_2_bits_uop_debug_fsrc))
    io_out_bits_uop_debug_tsrc <= mux(io_in_0_valid, io_in_0_bits_uop_debug_tsrc, mux(io_in_1_valid, io_in_1_bits_uop_debug_tsrc, io_in_2_bits_uop_debug_tsrc))
    io_out_bits_data <= mux(io_in_0_valid, io_in_0_bits_data, mux(io_in_1_valid, io_in_1_bits_data, io_in_2_bits_data))
    io_out_bits_is_hella <= mux(io_in_0_valid, io_in_0_bits_is_hella, mux(io_in_1_valid, io_in_1_bits_is_hella, io_in_2_bits_is_hella))
  end
end
