# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ALUExeUnit.sv:2 (fixed configuration)
class AluExeUnit < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ALUExeUnit"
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
  output :io_ll_iresp_valid
  output :io_ll_iresp_bits_uop_rob_idx, width: 5
  output :io_ll_iresp_bits_uop_pdst, width: 6
  output :io_ll_iresp_bits_uop_is_amo
  output :io_ll_iresp_bits_uop_uses_stq
  output :io_ll_iresp_bits_uop_dst_rtype, width: 2
  output :io_ll_iresp_bits_data, width: 65
  output :io_ll_fresp_valid
  output :io_ll_fresp_bits_uop_uopc, width: 7
  output :io_ll_fresp_bits_uop_br_mask, width: 8
  output :io_ll_fresp_bits_uop_rob_idx, width: 5
  output :io_ll_fresp_bits_uop_stq_idx, width: 3
  output :io_ll_fresp_bits_uop_pdst, width: 6
  output :io_ll_fresp_bits_uop_mem_size, width: 2
  output :io_ll_fresp_bits_uop_is_amo
  output :io_ll_fresp_bits_uop_uses_stq
  output :io_ll_fresp_bits_uop_dst_rtype, width: 2
  output :io_ll_fresp_bits_uop_fp_val
  output :io_ll_fresp_bits_data, width: 65
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  output :io_lsu_io_req_valid
  output :io_lsu_io_req_bits_uop_uopc, width: 7
  output :io_lsu_io_req_bits_uop_inst, width: 32
  output :io_lsu_io_req_bits_uop_debug_inst, width: 32
  output :io_lsu_io_req_bits_uop_is_rvc
  output :io_lsu_io_req_bits_uop_debug_pc, width: 40
  output :io_lsu_io_req_bits_uop_iq_type, width: 3
  output :io_lsu_io_req_bits_uop_fu_code, width: 10
  output :io_lsu_io_req_bits_uop_ctrl_br_type, width: 4
  output :io_lsu_io_req_bits_uop_ctrl_op1_sel, width: 2
  output :io_lsu_io_req_bits_uop_ctrl_op2_sel, width: 3
  output :io_lsu_io_req_bits_uop_ctrl_imm_sel, width: 3
  output :io_lsu_io_req_bits_uop_ctrl_op_fcn, width: 5
  output :io_lsu_io_req_bits_uop_ctrl_fcn_dw
  output :io_lsu_io_req_bits_uop_ctrl_csr_cmd, width: 3
  output :io_lsu_io_req_bits_uop_ctrl_is_load
  output :io_lsu_io_req_bits_uop_ctrl_is_sta
  output :io_lsu_io_req_bits_uop_ctrl_is_std
  output :io_lsu_io_req_bits_uop_iw_state, width: 2
  output :io_lsu_io_req_bits_uop_is_br
  output :io_lsu_io_req_bits_uop_is_jalr
  output :io_lsu_io_req_bits_uop_is_jal
  output :io_lsu_io_req_bits_uop_is_sfb
  output :io_lsu_io_req_bits_uop_br_mask, width: 8
  output :io_lsu_io_req_bits_uop_br_tag, width: 3
  output :io_lsu_io_req_bits_uop_ftq_idx, width: 4
  output :io_lsu_io_req_bits_uop_edge_inst
  output :io_lsu_io_req_bits_uop_pc_lob, width: 6
  output :io_lsu_io_req_bits_uop_taken
  output :io_lsu_io_req_bits_uop_imm_packed, width: 20
  output :io_lsu_io_req_bits_uop_csr_addr, width: 12
  output :io_lsu_io_req_bits_uop_rob_idx, width: 5
  output :io_lsu_io_req_bits_uop_ldq_idx, width: 3
  output :io_lsu_io_req_bits_uop_stq_idx, width: 3
  output :io_lsu_io_req_bits_uop_rxq_idx, width: 2
  output :io_lsu_io_req_bits_uop_pdst, width: 6
  output :io_lsu_io_req_bits_uop_prs1, width: 6
  output :io_lsu_io_req_bits_uop_prs2, width: 6
  output :io_lsu_io_req_bits_uop_prs3, width: 6
  output :io_lsu_io_req_bits_uop_ppred, width: 4
  output :io_lsu_io_req_bits_uop_prs1_busy
  output :io_lsu_io_req_bits_uop_prs2_busy
  output :io_lsu_io_req_bits_uop_prs3_busy
  output :io_lsu_io_req_bits_uop_ppred_busy
  output :io_lsu_io_req_bits_uop_stale_pdst, width: 6
  output :io_lsu_io_req_bits_uop_exception
  output :io_lsu_io_req_bits_uop_exc_cause, width: 64
  output :io_lsu_io_req_bits_uop_bypassable
  output :io_lsu_io_req_bits_uop_mem_cmd, width: 5
  output :io_lsu_io_req_bits_uop_mem_size, width: 2
  output :io_lsu_io_req_bits_uop_mem_signed
  output :io_lsu_io_req_bits_uop_is_fence
  output :io_lsu_io_req_bits_uop_is_fencei
  output :io_lsu_io_req_bits_uop_is_amo
  output :io_lsu_io_req_bits_uop_uses_ldq
  output :io_lsu_io_req_bits_uop_uses_stq
  output :io_lsu_io_req_bits_uop_is_sys_pc2epc
  output :io_lsu_io_req_bits_uop_is_unique
  output :io_lsu_io_req_bits_uop_flush_on_commit
  output :io_lsu_io_req_bits_uop_ldst_is_rs1
  output :io_lsu_io_req_bits_uop_ldst, width: 6
  output :io_lsu_io_req_bits_uop_lrs1, width: 6
  output :io_lsu_io_req_bits_uop_lrs2, width: 6
  output :io_lsu_io_req_bits_uop_lrs3, width: 6
  output :io_lsu_io_req_bits_uop_ldst_val
  output :io_lsu_io_req_bits_uop_dst_rtype, width: 2
  output :io_lsu_io_req_bits_uop_lrs1_rtype, width: 2
  output :io_lsu_io_req_bits_uop_lrs2_rtype, width: 2
  output :io_lsu_io_req_bits_uop_frs3_en
  output :io_lsu_io_req_bits_uop_fp_val
  output :io_lsu_io_req_bits_uop_fp_single
  output :io_lsu_io_req_bits_uop_xcpt_pf_if
  output :io_lsu_io_req_bits_uop_xcpt_ae_if
  output :io_lsu_io_req_bits_uop_xcpt_ma_if
  output :io_lsu_io_req_bits_uop_bp_debug_if
  output :io_lsu_io_req_bits_uop_bp_xcpt_if
  output :io_lsu_io_req_bits_uop_debug_fsrc, width: 2
  output :io_lsu_io_req_bits_uop_debug_tsrc, width: 2
  output :io_lsu_io_req_bits_data, width: 64
  output :io_lsu_io_req_bits_addr, width: 40
  output :io_lsu_io_req_bits_mxcpt_valid
  output :io_lsu_io_req_bits_sfence_valid
  output :io_lsu_io_req_bits_sfence_bits_rs1
  output :io_lsu_io_req_bits_sfence_bits_rs2
  output :io_lsu_io_req_bits_sfence_bits_addr, width: 39
  input :io_lsu_io_iresp_valid
  input :io_lsu_io_iresp_bits_uop_rob_idx, width: 5
  input :io_lsu_io_iresp_bits_uop_pdst, width: 6
  input :io_lsu_io_iresp_bits_uop_is_amo
  input :io_lsu_io_iresp_bits_uop_uses_stq
  input :io_lsu_io_iresp_bits_uop_dst_rtype, width: 2
  input :io_lsu_io_iresp_bits_data, width: 64
  input :io_lsu_io_fresp_valid
  input :io_lsu_io_fresp_bits_uop_uopc, width: 7
  input :io_lsu_io_fresp_bits_uop_br_mask, width: 8
  input :io_lsu_io_fresp_bits_uop_rob_idx, width: 5
  input :io_lsu_io_fresp_bits_uop_stq_idx, width: 3
  input :io_lsu_io_fresp_bits_uop_pdst, width: 6
  input :io_lsu_io_fresp_bits_uop_mem_size, width: 2
  input :io_lsu_io_fresp_bits_uop_is_amo
  input :io_lsu_io_fresp_bits_uop_uses_stq
  input :io_lsu_io_fresp_bits_uop_dst_rtype, width: 2
  input :io_lsu_io_fresp_bits_uop_fp_val
  input :io_lsu_io_fresp_bits_data, width: 65

  wire :_maddrcalc_io_resp_bits_data, width: 65
  wire :maddrcalc_io_req_valid

  instance :maddrcalc, MemAddrCalcUnit
  port :clock => [:maddrcalc, :clock]
  port :reset => [:maddrcalc, :reset]
  port :maddrcalc_io_req_valid => [:maddrcalc, :io_req_valid]
  port :io_req_bits_uop_uopc => [:maddrcalc, :io_req_bits_uop_uopc]
  port :io_req_bits_uop_inst => [:maddrcalc, :io_req_bits_uop_inst]
  port :io_req_bits_uop_debug_inst => [:maddrcalc, :io_req_bits_uop_debug_inst]
  port :io_req_bits_uop_is_rvc => [:maddrcalc, :io_req_bits_uop_is_rvc]
  port :io_req_bits_uop_debug_pc => [:maddrcalc, :io_req_bits_uop_debug_pc]
  port :io_req_bits_uop_iq_type => [:maddrcalc, :io_req_bits_uop_iq_type]
  port :io_req_bits_uop_fu_code => [:maddrcalc, :io_req_bits_uop_fu_code]
  port :io_req_bits_uop_ctrl_br_type => [:maddrcalc, :io_req_bits_uop_ctrl_br_type]
  port :io_req_bits_uop_ctrl_op1_sel => [:maddrcalc, :io_req_bits_uop_ctrl_op1_sel]
  port :io_req_bits_uop_ctrl_op2_sel => [:maddrcalc, :io_req_bits_uop_ctrl_op2_sel]
  port :io_req_bits_uop_ctrl_imm_sel => [:maddrcalc, :io_req_bits_uop_ctrl_imm_sel]
  port :io_req_bits_uop_ctrl_op_fcn => [:maddrcalc, :io_req_bits_uop_ctrl_op_fcn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:maddrcalc, :io_req_bits_uop_ctrl_fcn_dw]
  port :io_req_bits_uop_ctrl_csr_cmd => [:maddrcalc, :io_req_bits_uop_ctrl_csr_cmd]
  port :io_req_bits_uop_ctrl_is_load => [:maddrcalc, :io_req_bits_uop_ctrl_is_load]
  port :io_req_bits_uop_ctrl_is_sta => [:maddrcalc, :io_req_bits_uop_ctrl_is_sta]
  port :io_req_bits_uop_ctrl_is_std => [:maddrcalc, :io_req_bits_uop_ctrl_is_std]
  port :io_req_bits_uop_iw_state => [:maddrcalc, :io_req_bits_uop_iw_state]
  port :io_req_bits_uop_is_br => [:maddrcalc, :io_req_bits_uop_is_br]
  port :io_req_bits_uop_is_jalr => [:maddrcalc, :io_req_bits_uop_is_jalr]
  port :io_req_bits_uop_is_jal => [:maddrcalc, :io_req_bits_uop_is_jal]
  port :io_req_bits_uop_is_sfb => [:maddrcalc, :io_req_bits_uop_is_sfb]
  port :io_req_bits_uop_br_mask => [:maddrcalc, :io_req_bits_uop_br_mask]
  port :io_req_bits_uop_br_tag => [:maddrcalc, :io_req_bits_uop_br_tag]
  port :io_req_bits_uop_ftq_idx => [:maddrcalc, :io_req_bits_uop_ftq_idx]
  port :io_req_bits_uop_edge_inst => [:maddrcalc, :io_req_bits_uop_edge_inst]
  port :io_req_bits_uop_pc_lob => [:maddrcalc, :io_req_bits_uop_pc_lob]
  port :io_req_bits_uop_taken => [:maddrcalc, :io_req_bits_uop_taken]
  port :io_req_bits_uop_imm_packed => [:maddrcalc, :io_req_bits_uop_imm_packed]
  port :io_req_bits_uop_csr_addr => [:maddrcalc, :io_req_bits_uop_csr_addr]
  port :io_req_bits_uop_rob_idx => [:maddrcalc, :io_req_bits_uop_rob_idx]
  port :io_req_bits_uop_ldq_idx => [:maddrcalc, :io_req_bits_uop_ldq_idx]
  port :io_req_bits_uop_stq_idx => [:maddrcalc, :io_req_bits_uop_stq_idx]
  port :io_req_bits_uop_rxq_idx => [:maddrcalc, :io_req_bits_uop_rxq_idx]
  port :io_req_bits_uop_pdst => [:maddrcalc, :io_req_bits_uop_pdst]
  port :io_req_bits_uop_prs1 => [:maddrcalc, :io_req_bits_uop_prs1]
  port :io_req_bits_uop_prs2 => [:maddrcalc, :io_req_bits_uop_prs2]
  port :io_req_bits_uop_prs3 => [:maddrcalc, :io_req_bits_uop_prs3]
  port :io_req_bits_uop_ppred => [:maddrcalc, :io_req_bits_uop_ppred]
  port :io_req_bits_uop_prs1_busy => [:maddrcalc, :io_req_bits_uop_prs1_busy]
  port :io_req_bits_uop_prs2_busy => [:maddrcalc, :io_req_bits_uop_prs2_busy]
  port :io_req_bits_uop_prs3_busy => [:maddrcalc, :io_req_bits_uop_prs3_busy]
  port :io_req_bits_uop_ppred_busy => [:maddrcalc, :io_req_bits_uop_ppred_busy]
  port :io_req_bits_uop_stale_pdst => [:maddrcalc, :io_req_bits_uop_stale_pdst]
  port :io_req_bits_uop_exception => [:maddrcalc, :io_req_bits_uop_exception]
  port :io_req_bits_uop_exc_cause => [:maddrcalc, :io_req_bits_uop_exc_cause]
  port :io_req_bits_uop_bypassable => [:maddrcalc, :io_req_bits_uop_bypassable]
  port :io_req_bits_uop_mem_cmd => [:maddrcalc, :io_req_bits_uop_mem_cmd]
  port :io_req_bits_uop_mem_size => [:maddrcalc, :io_req_bits_uop_mem_size]
  port :io_req_bits_uop_mem_signed => [:maddrcalc, :io_req_bits_uop_mem_signed]
  port :io_req_bits_uop_is_fence => [:maddrcalc, :io_req_bits_uop_is_fence]
  port :io_req_bits_uop_is_fencei => [:maddrcalc, :io_req_bits_uop_is_fencei]
  port :io_req_bits_uop_is_amo => [:maddrcalc, :io_req_bits_uop_is_amo]
  port :io_req_bits_uop_uses_ldq => [:maddrcalc, :io_req_bits_uop_uses_ldq]
  port :io_req_bits_uop_uses_stq => [:maddrcalc, :io_req_bits_uop_uses_stq]
  port :io_req_bits_uop_is_sys_pc2epc => [:maddrcalc, :io_req_bits_uop_is_sys_pc2epc]
  port :io_req_bits_uop_is_unique => [:maddrcalc, :io_req_bits_uop_is_unique]
  port :io_req_bits_uop_flush_on_commit => [:maddrcalc, :io_req_bits_uop_flush_on_commit]
  port :io_req_bits_uop_ldst_is_rs1 => [:maddrcalc, :io_req_bits_uop_ldst_is_rs1]
  port :io_req_bits_uop_ldst => [:maddrcalc, :io_req_bits_uop_ldst]
  port :io_req_bits_uop_lrs1 => [:maddrcalc, :io_req_bits_uop_lrs1]
  port :io_req_bits_uop_lrs2 => [:maddrcalc, :io_req_bits_uop_lrs2]
  port :io_req_bits_uop_lrs3 => [:maddrcalc, :io_req_bits_uop_lrs3]
  port :io_req_bits_uop_ldst_val => [:maddrcalc, :io_req_bits_uop_ldst_val]
  port :io_req_bits_uop_dst_rtype => [:maddrcalc, :io_req_bits_uop_dst_rtype]
  port :io_req_bits_uop_lrs1_rtype => [:maddrcalc, :io_req_bits_uop_lrs1_rtype]
  port :io_req_bits_uop_lrs2_rtype => [:maddrcalc, :io_req_bits_uop_lrs2_rtype]
  port :io_req_bits_uop_frs3_en => [:maddrcalc, :io_req_bits_uop_frs3_en]
  port :io_req_bits_uop_fp_val => [:maddrcalc, :io_req_bits_uop_fp_val]
  port :io_req_bits_uop_fp_single => [:maddrcalc, :io_req_bits_uop_fp_single]
  port :io_req_bits_uop_xcpt_pf_if => [:maddrcalc, :io_req_bits_uop_xcpt_pf_if]
  port :io_req_bits_uop_xcpt_ae_if => [:maddrcalc, :io_req_bits_uop_xcpt_ae_if]
  port :io_req_bits_uop_xcpt_ma_if => [:maddrcalc, :io_req_bits_uop_xcpt_ma_if]
  port :io_req_bits_uop_bp_debug_if => [:maddrcalc, :io_req_bits_uop_bp_debug_if]
  port :io_req_bits_uop_bp_xcpt_if => [:maddrcalc, :io_req_bits_uop_bp_xcpt_if]
  port :io_req_bits_uop_debug_fsrc => [:maddrcalc, :io_req_bits_uop_debug_fsrc]
  port :io_req_bits_uop_debug_tsrc => [:maddrcalc, :io_req_bits_uop_debug_tsrc]
  port :io_req_bits_rs1_data => [:maddrcalc, :io_req_bits_rs1_data]
  port :io_req_bits_rs2_data => [:maddrcalc, :io_req_bits_rs2_data]
  port [:maddrcalc, :io_resp_valid] => :io_lsu_io_req_valid
  port [:maddrcalc, :io_resp_bits_uop_uopc] => :io_lsu_io_req_bits_uop_uopc
  port [:maddrcalc, :io_resp_bits_uop_inst] => :io_lsu_io_req_bits_uop_inst
  port [:maddrcalc, :io_resp_bits_uop_debug_inst] => :io_lsu_io_req_bits_uop_debug_inst
  port [:maddrcalc, :io_resp_bits_uop_is_rvc] => :io_lsu_io_req_bits_uop_is_rvc
  port [:maddrcalc, :io_resp_bits_uop_debug_pc] => :io_lsu_io_req_bits_uop_debug_pc
  port [:maddrcalc, :io_resp_bits_uop_iq_type] => :io_lsu_io_req_bits_uop_iq_type
  port [:maddrcalc, :io_resp_bits_uop_fu_code] => :io_lsu_io_req_bits_uop_fu_code
  port [:maddrcalc, :io_resp_bits_uop_ctrl_br_type] => :io_lsu_io_req_bits_uop_ctrl_br_type
  port [:maddrcalc, :io_resp_bits_uop_ctrl_op1_sel] => :io_lsu_io_req_bits_uop_ctrl_op1_sel
  port [:maddrcalc, :io_resp_bits_uop_ctrl_op2_sel] => :io_lsu_io_req_bits_uop_ctrl_op2_sel
  port [:maddrcalc, :io_resp_bits_uop_ctrl_imm_sel] => :io_lsu_io_req_bits_uop_ctrl_imm_sel
  port [:maddrcalc, :io_resp_bits_uop_ctrl_op_fcn] => :io_lsu_io_req_bits_uop_ctrl_op_fcn
  port [:maddrcalc, :io_resp_bits_uop_ctrl_fcn_dw] => :io_lsu_io_req_bits_uop_ctrl_fcn_dw
  port [:maddrcalc, :io_resp_bits_uop_ctrl_csr_cmd] => :io_lsu_io_req_bits_uop_ctrl_csr_cmd
  port [:maddrcalc, :io_resp_bits_uop_ctrl_is_load] => :io_lsu_io_req_bits_uop_ctrl_is_load
  port [:maddrcalc, :io_resp_bits_uop_ctrl_is_sta] => :io_lsu_io_req_bits_uop_ctrl_is_sta
  port [:maddrcalc, :io_resp_bits_uop_ctrl_is_std] => :io_lsu_io_req_bits_uop_ctrl_is_std
  port [:maddrcalc, :io_resp_bits_uop_iw_state] => :io_lsu_io_req_bits_uop_iw_state
  port [:maddrcalc, :io_resp_bits_uop_is_br] => :io_lsu_io_req_bits_uop_is_br
  port [:maddrcalc, :io_resp_bits_uop_is_jalr] => :io_lsu_io_req_bits_uop_is_jalr
  port [:maddrcalc, :io_resp_bits_uop_is_jal] => :io_lsu_io_req_bits_uop_is_jal
  port [:maddrcalc, :io_resp_bits_uop_is_sfb] => :io_lsu_io_req_bits_uop_is_sfb
  port [:maddrcalc, :io_resp_bits_uop_br_mask] => :io_lsu_io_req_bits_uop_br_mask
  port [:maddrcalc, :io_resp_bits_uop_br_tag] => :io_lsu_io_req_bits_uop_br_tag
  port [:maddrcalc, :io_resp_bits_uop_ftq_idx] => :io_lsu_io_req_bits_uop_ftq_idx
  port [:maddrcalc, :io_resp_bits_uop_edge_inst] => :io_lsu_io_req_bits_uop_edge_inst
  port [:maddrcalc, :io_resp_bits_uop_pc_lob] => :io_lsu_io_req_bits_uop_pc_lob
  port [:maddrcalc, :io_resp_bits_uop_taken] => :io_lsu_io_req_bits_uop_taken
  port [:maddrcalc, :io_resp_bits_uop_imm_packed] => :io_lsu_io_req_bits_uop_imm_packed
  port [:maddrcalc, :io_resp_bits_uop_csr_addr] => :io_lsu_io_req_bits_uop_csr_addr
  port [:maddrcalc, :io_resp_bits_uop_rob_idx] => :io_lsu_io_req_bits_uop_rob_idx
  port [:maddrcalc, :io_resp_bits_uop_ldq_idx] => :io_lsu_io_req_bits_uop_ldq_idx
  port [:maddrcalc, :io_resp_bits_uop_stq_idx] => :io_lsu_io_req_bits_uop_stq_idx
  port [:maddrcalc, :io_resp_bits_uop_rxq_idx] => :io_lsu_io_req_bits_uop_rxq_idx
  port [:maddrcalc, :io_resp_bits_uop_pdst] => :io_lsu_io_req_bits_uop_pdst
  port [:maddrcalc, :io_resp_bits_uop_prs1] => :io_lsu_io_req_bits_uop_prs1
  port [:maddrcalc, :io_resp_bits_uop_prs2] => :io_lsu_io_req_bits_uop_prs2
  port [:maddrcalc, :io_resp_bits_uop_prs3] => :io_lsu_io_req_bits_uop_prs3
  port [:maddrcalc, :io_resp_bits_uop_ppred] => :io_lsu_io_req_bits_uop_ppred
  port [:maddrcalc, :io_resp_bits_uop_prs1_busy] => :io_lsu_io_req_bits_uop_prs1_busy
  port [:maddrcalc, :io_resp_bits_uop_prs2_busy] => :io_lsu_io_req_bits_uop_prs2_busy
  port [:maddrcalc, :io_resp_bits_uop_prs3_busy] => :io_lsu_io_req_bits_uop_prs3_busy
  port [:maddrcalc, :io_resp_bits_uop_ppred_busy] => :io_lsu_io_req_bits_uop_ppred_busy
  port [:maddrcalc, :io_resp_bits_uop_stale_pdst] => :io_lsu_io_req_bits_uop_stale_pdst
  port [:maddrcalc, :io_resp_bits_uop_exception] => :io_lsu_io_req_bits_uop_exception
  port [:maddrcalc, :io_resp_bits_uop_exc_cause] => :io_lsu_io_req_bits_uop_exc_cause
  port [:maddrcalc, :io_resp_bits_uop_bypassable] => :io_lsu_io_req_bits_uop_bypassable
  port [:maddrcalc, :io_resp_bits_uop_mem_cmd] => :io_lsu_io_req_bits_uop_mem_cmd
  port [:maddrcalc, :io_resp_bits_uop_mem_size] => :io_lsu_io_req_bits_uop_mem_size
  port [:maddrcalc, :io_resp_bits_uop_mem_signed] => :io_lsu_io_req_bits_uop_mem_signed
  port [:maddrcalc, :io_resp_bits_uop_is_fence] => :io_lsu_io_req_bits_uop_is_fence
  port [:maddrcalc, :io_resp_bits_uop_is_fencei] => :io_lsu_io_req_bits_uop_is_fencei
  port [:maddrcalc, :io_resp_bits_uop_is_amo] => :io_lsu_io_req_bits_uop_is_amo
  port [:maddrcalc, :io_resp_bits_uop_uses_ldq] => :io_lsu_io_req_bits_uop_uses_ldq
  port [:maddrcalc, :io_resp_bits_uop_uses_stq] => :io_lsu_io_req_bits_uop_uses_stq
  port [:maddrcalc, :io_resp_bits_uop_is_sys_pc2epc] => :io_lsu_io_req_bits_uop_is_sys_pc2epc
  port [:maddrcalc, :io_resp_bits_uop_is_unique] => :io_lsu_io_req_bits_uop_is_unique
  port [:maddrcalc, :io_resp_bits_uop_flush_on_commit] => :io_lsu_io_req_bits_uop_flush_on_commit
  port [:maddrcalc, :io_resp_bits_uop_ldst_is_rs1] => :io_lsu_io_req_bits_uop_ldst_is_rs1
  port [:maddrcalc, :io_resp_bits_uop_ldst] => :io_lsu_io_req_bits_uop_ldst
  port [:maddrcalc, :io_resp_bits_uop_lrs1] => :io_lsu_io_req_bits_uop_lrs1
  port [:maddrcalc, :io_resp_bits_uop_lrs2] => :io_lsu_io_req_bits_uop_lrs2
  port [:maddrcalc, :io_resp_bits_uop_lrs3] => :io_lsu_io_req_bits_uop_lrs3
  port [:maddrcalc, :io_resp_bits_uop_ldst_val] => :io_lsu_io_req_bits_uop_ldst_val
  port [:maddrcalc, :io_resp_bits_uop_dst_rtype] => :io_lsu_io_req_bits_uop_dst_rtype
  port [:maddrcalc, :io_resp_bits_uop_lrs1_rtype] => :io_lsu_io_req_bits_uop_lrs1_rtype
  port [:maddrcalc, :io_resp_bits_uop_lrs2_rtype] => :io_lsu_io_req_bits_uop_lrs2_rtype
  port [:maddrcalc, :io_resp_bits_uop_frs3_en] => :io_lsu_io_req_bits_uop_frs3_en
  port [:maddrcalc, :io_resp_bits_uop_fp_val] => :io_lsu_io_req_bits_uop_fp_val
  port [:maddrcalc, :io_resp_bits_uop_fp_single] => :io_lsu_io_req_bits_uop_fp_single
  port [:maddrcalc, :io_resp_bits_uop_xcpt_pf_if] => :io_lsu_io_req_bits_uop_xcpt_pf_if
  port [:maddrcalc, :io_resp_bits_uop_xcpt_ae_if] => :io_lsu_io_req_bits_uop_xcpt_ae_if
  port [:maddrcalc, :io_resp_bits_uop_xcpt_ma_if] => :io_lsu_io_req_bits_uop_xcpt_ma_if
  port [:maddrcalc, :io_resp_bits_uop_bp_debug_if] => :io_lsu_io_req_bits_uop_bp_debug_if
  port [:maddrcalc, :io_resp_bits_uop_bp_xcpt_if] => :io_lsu_io_req_bits_uop_bp_xcpt_if
  port [:maddrcalc, :io_resp_bits_uop_debug_fsrc] => :io_lsu_io_req_bits_uop_debug_fsrc
  port [:maddrcalc, :io_resp_bits_uop_debug_tsrc] => :io_lsu_io_req_bits_uop_debug_tsrc
  port [:maddrcalc, :io_resp_bits_data] => :_maddrcalc_io_resp_bits_data
  port [:maddrcalc, :io_resp_bits_addr] => :io_lsu_io_req_bits_addr
  port [:maddrcalc, :io_resp_bits_mxcpt_valid] => :io_lsu_io_req_bits_mxcpt_valid
  port [:maddrcalc, :io_resp_bits_sfence_valid] => :io_lsu_io_req_bits_sfence_valid
  port [:maddrcalc, :io_resp_bits_sfence_bits_rs1] => :io_lsu_io_req_bits_sfence_bits_rs1
  port [:maddrcalc, :io_resp_bits_sfence_bits_rs2] => :io_lsu_io_req_bits_sfence_bits_rs2
  port [:maddrcalc, :io_resp_bits_sfence_bits_addr] => :io_lsu_io_req_bits_sfence_bits_addr
  port :io_brupdate_b1_resolve_mask => [:maddrcalc, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:maddrcalc, :io_brupdate_b1_mispredict_mask]

  behavior do
    io_ll_iresp_valid <= io_lsu_io_iresp_valid
    io_ll_iresp_bits_uop_rob_idx <= io_lsu_io_iresp_bits_uop_rob_idx
    io_ll_iresp_bits_uop_pdst <= io_lsu_io_iresp_bits_uop_pdst
    io_ll_iresp_bits_uop_is_amo <= io_lsu_io_iresp_bits_uop_is_amo
    io_ll_iresp_bits_uop_uses_stq <= io_lsu_io_iresp_bits_uop_uses_stq
    io_ll_iresp_bits_uop_dst_rtype <= io_lsu_io_iresp_bits_uop_dst_rtype
    io_ll_iresp_bits_data <= cat(lit(0, width: 1), io_lsu_io_iresp_bits_data)
    io_ll_fresp_valid <= io_lsu_io_fresp_valid
    io_ll_fresp_bits_uop_uopc <= io_lsu_io_fresp_bits_uop_uopc
    io_ll_fresp_bits_uop_br_mask <= io_lsu_io_fresp_bits_uop_br_mask
    io_ll_fresp_bits_uop_rob_idx <= io_lsu_io_fresp_bits_uop_rob_idx
    io_ll_fresp_bits_uop_stq_idx <= io_lsu_io_fresp_bits_uop_stq_idx
    io_ll_fresp_bits_uop_pdst <= io_lsu_io_fresp_bits_uop_pdst
    io_ll_fresp_bits_uop_mem_size <= io_lsu_io_fresp_bits_uop_mem_size
    io_ll_fresp_bits_uop_is_amo <= io_lsu_io_fresp_bits_uop_is_amo
    io_ll_fresp_bits_uop_uses_stq <= io_lsu_io_fresp_bits_uop_uses_stq
    io_ll_fresp_bits_uop_dst_rtype <= io_lsu_io_fresp_bits_uop_dst_rtype
    io_ll_fresp_bits_uop_fp_val <= io_lsu_io_fresp_bits_uop_fp_val
    io_ll_fresp_bits_data <= io_lsu_io_fresp_bits_data
    io_lsu_io_req_bits_data <= _maddrcalc_io_resp_bits_data[63..0]
    maddrcalc_io_req_valid <= (io_req_valid & io_req_bits_uop_fu_code[2])
  end
end
