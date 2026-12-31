# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/IssueUnitCollapsing.sv:64 (fixed configuration)
class IssueUnitCollapsing < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "IssueUnitCollapsing"
  end

  input :clock
  input :reset
  output :io_dis_uops_0_ready
  input :io_dis_uops_0_valid
  input :io_dis_uops_0_bits_uopc, width: 7
  input :io_dis_uops_0_bits_inst, width: 32
  input :io_dis_uops_0_bits_debug_inst, width: 32
  input :io_dis_uops_0_bits_is_rvc
  input :io_dis_uops_0_bits_debug_pc, width: 40
  input :io_dis_uops_0_bits_iq_type, width: 3
  input :io_dis_uops_0_bits_fu_code, width: 10
  input :io_dis_uops_0_bits_is_br
  input :io_dis_uops_0_bits_is_jalr
  input :io_dis_uops_0_bits_is_jal
  input :io_dis_uops_0_bits_is_sfb
  input :io_dis_uops_0_bits_br_mask, width: 8
  input :io_dis_uops_0_bits_br_tag, width: 3
  input :io_dis_uops_0_bits_ftq_idx, width: 4
  input :io_dis_uops_0_bits_edge_inst
  input :io_dis_uops_0_bits_pc_lob, width: 6
  input :io_dis_uops_0_bits_taken
  input :io_dis_uops_0_bits_imm_packed, width: 20
  input :io_dis_uops_0_bits_csr_addr, width: 12
  input :io_dis_uops_0_bits_rob_idx, width: 5
  input :io_dis_uops_0_bits_ldq_idx, width: 3
  input :io_dis_uops_0_bits_stq_idx, width: 3
  input :io_dis_uops_0_bits_rxq_idx, width: 2
  input :io_dis_uops_0_bits_pdst, width: 6
  input :io_dis_uops_0_bits_prs1, width: 6
  input :io_dis_uops_0_bits_prs2, width: 6
  input :io_dis_uops_0_bits_prs3, width: 6
  input :io_dis_uops_0_bits_prs1_busy
  input :io_dis_uops_0_bits_prs2_busy
  input :io_dis_uops_0_bits_prs3_busy
  input :io_dis_uops_0_bits_stale_pdst, width: 6
  input :io_dis_uops_0_bits_exception
  input :io_dis_uops_0_bits_exc_cause, width: 64
  input :io_dis_uops_0_bits_bypassable
  input :io_dis_uops_0_bits_mem_cmd, width: 5
  input :io_dis_uops_0_bits_mem_size, width: 2
  input :io_dis_uops_0_bits_mem_signed
  input :io_dis_uops_0_bits_is_fence
  input :io_dis_uops_0_bits_is_fencei
  input :io_dis_uops_0_bits_is_amo
  input :io_dis_uops_0_bits_uses_ldq
  input :io_dis_uops_0_bits_uses_stq
  input :io_dis_uops_0_bits_is_sys_pc2epc
  input :io_dis_uops_0_bits_is_unique
  input :io_dis_uops_0_bits_flush_on_commit
  input :io_dis_uops_0_bits_ldst_is_rs1
  input :io_dis_uops_0_bits_ldst, width: 6
  input :io_dis_uops_0_bits_lrs1, width: 6
  input :io_dis_uops_0_bits_lrs2, width: 6
  input :io_dis_uops_0_bits_lrs3, width: 6
  input :io_dis_uops_0_bits_ldst_val
  input :io_dis_uops_0_bits_dst_rtype, width: 2
  input :io_dis_uops_0_bits_lrs1_rtype, width: 2
  input :io_dis_uops_0_bits_lrs2_rtype, width: 2
  input :io_dis_uops_0_bits_frs3_en
  input :io_dis_uops_0_bits_fp_val
  input :io_dis_uops_0_bits_fp_single
  input :io_dis_uops_0_bits_xcpt_pf_if
  input :io_dis_uops_0_bits_xcpt_ae_if
  input :io_dis_uops_0_bits_xcpt_ma_if
  input :io_dis_uops_0_bits_bp_debug_if
  input :io_dis_uops_0_bits_bp_xcpt_if
  input :io_dis_uops_0_bits_debug_fsrc, width: 2
  input :io_dis_uops_0_bits_debug_tsrc, width: 2
  output :io_iss_valids_0
  output :io_iss_uops_0_uopc, width: 7
  output :io_iss_uops_0_inst, width: 32
  output :io_iss_uops_0_debug_inst, width: 32
  output :io_iss_uops_0_is_rvc
  output :io_iss_uops_0_debug_pc, width: 40
  output :io_iss_uops_0_iq_type, width: 3
  output :io_iss_uops_0_fu_code, width: 10
  output :io_iss_uops_0_iw_state, width: 2
  output :io_iss_uops_0_is_br
  output :io_iss_uops_0_is_jalr
  output :io_iss_uops_0_is_jal
  output :io_iss_uops_0_is_sfb
  output :io_iss_uops_0_br_mask, width: 8
  output :io_iss_uops_0_br_tag, width: 3
  output :io_iss_uops_0_ftq_idx, width: 4
  output :io_iss_uops_0_edge_inst
  output :io_iss_uops_0_pc_lob, width: 6
  output :io_iss_uops_0_taken
  output :io_iss_uops_0_imm_packed, width: 20
  output :io_iss_uops_0_csr_addr, width: 12
  output :io_iss_uops_0_rob_idx, width: 5
  output :io_iss_uops_0_ldq_idx, width: 3
  output :io_iss_uops_0_stq_idx, width: 3
  output :io_iss_uops_0_rxq_idx, width: 2
  output :io_iss_uops_0_pdst, width: 6
  output :io_iss_uops_0_prs1, width: 6
  output :io_iss_uops_0_prs2, width: 6
  output :io_iss_uops_0_prs3, width: 6
  output :io_iss_uops_0_ppred, width: 4
  output :io_iss_uops_0_prs1_busy
  output :io_iss_uops_0_prs2_busy
  output :io_iss_uops_0_prs3_busy
  output :io_iss_uops_0_ppred_busy
  output :io_iss_uops_0_stale_pdst, width: 6
  output :io_iss_uops_0_exception
  output :io_iss_uops_0_exc_cause, width: 64
  output :io_iss_uops_0_bypassable
  output :io_iss_uops_0_mem_cmd, width: 5
  output :io_iss_uops_0_mem_size, width: 2
  output :io_iss_uops_0_mem_signed
  output :io_iss_uops_0_is_fence
  output :io_iss_uops_0_is_fencei
  output :io_iss_uops_0_is_amo
  output :io_iss_uops_0_uses_ldq
  output :io_iss_uops_0_uses_stq
  output :io_iss_uops_0_is_sys_pc2epc
  output :io_iss_uops_0_is_unique
  output :io_iss_uops_0_flush_on_commit
  output :io_iss_uops_0_ldst_is_rs1
  output :io_iss_uops_0_ldst, width: 6
  output :io_iss_uops_0_lrs1, width: 6
  output :io_iss_uops_0_lrs2, width: 6
  output :io_iss_uops_0_lrs3, width: 6
  output :io_iss_uops_0_ldst_val
  output :io_iss_uops_0_dst_rtype, width: 2
  output :io_iss_uops_0_lrs1_rtype, width: 2
  output :io_iss_uops_0_lrs2_rtype, width: 2
  output :io_iss_uops_0_frs3_en
  output :io_iss_uops_0_fp_val
  output :io_iss_uops_0_fp_single
  output :io_iss_uops_0_xcpt_pf_if
  output :io_iss_uops_0_xcpt_ae_if
  output :io_iss_uops_0_xcpt_ma_if
  output :io_iss_uops_0_bp_debug_if
  output :io_iss_uops_0_bp_xcpt_if
  output :io_iss_uops_0_debug_fsrc, width: 2
  output :io_iss_uops_0_debug_tsrc, width: 2
  input :io_wakeup_ports_0_valid
  input :io_wakeup_ports_0_bits_pdst, width: 6
  input :io_wakeup_ports_1_valid
  input :io_wakeup_ports_1_bits_pdst, width: 6
  input :io_fu_types_0, width: 10
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_flush_pipeline

  wire :issue_slots_7_grant
  wire :issue_slots_6_grant
  wire :issue_slots_5_grant
  wire :issue_slots_4_grant
  wire :issue_slots_3_grant
  wire :issue_slots_2_grant
  wire :issue_slots_1_grant
  wire :issue_slots_0_grant
  wire :_slots_7_io_valid
  wire :_slots_7_io_will_be_valid
  wire :_slots_7_io_request
  wire :_slots_7_io_out_uop_uopc, width: 7
  wire :_slots_7_io_out_uop_inst, width: 32
  wire :_slots_7_io_out_uop_debug_inst, width: 32
  wire :_slots_7_io_out_uop_is_rvc
  wire :_slots_7_io_out_uop_debug_pc, width: 40
  wire :_slots_7_io_out_uop_iq_type, width: 3
  wire :_slots_7_io_out_uop_fu_code, width: 10
  wire :_slots_7_io_out_uop_iw_state, width: 2
  wire :_slots_7_io_out_uop_is_br
  wire :_slots_7_io_out_uop_is_jalr
  wire :_slots_7_io_out_uop_is_jal
  wire :_slots_7_io_out_uop_is_sfb
  wire :_slots_7_io_out_uop_br_mask, width: 8
  wire :_slots_7_io_out_uop_br_tag, width: 3
  wire :_slots_7_io_out_uop_ftq_idx, width: 4
  wire :_slots_7_io_out_uop_edge_inst
  wire :_slots_7_io_out_uop_pc_lob, width: 6
  wire :_slots_7_io_out_uop_taken
  wire :_slots_7_io_out_uop_imm_packed, width: 20
  wire :_slots_7_io_out_uop_csr_addr, width: 12
  wire :_slots_7_io_out_uop_rob_idx, width: 5
  wire :_slots_7_io_out_uop_ldq_idx, width: 3
  wire :_slots_7_io_out_uop_stq_idx, width: 3
  wire :_slots_7_io_out_uop_rxq_idx, width: 2
  wire :_slots_7_io_out_uop_pdst, width: 6
  wire :_slots_7_io_out_uop_prs1, width: 6
  wire :_slots_7_io_out_uop_prs2, width: 6
  wire :_slots_7_io_out_uop_prs3, width: 6
  wire :_slots_7_io_out_uop_ppred, width: 4
  wire :_slots_7_io_out_uop_prs1_busy
  wire :_slots_7_io_out_uop_prs2_busy
  wire :_slots_7_io_out_uop_prs3_busy
  wire :_slots_7_io_out_uop_ppred_busy
  wire :_slots_7_io_out_uop_stale_pdst, width: 6
  wire :_slots_7_io_out_uop_exception
  wire :_slots_7_io_out_uop_exc_cause, width: 64
  wire :_slots_7_io_out_uop_bypassable
  wire :_slots_7_io_out_uop_mem_cmd, width: 5
  wire :_slots_7_io_out_uop_mem_size, width: 2
  wire :_slots_7_io_out_uop_mem_signed
  wire :_slots_7_io_out_uop_is_fence
  wire :_slots_7_io_out_uop_is_fencei
  wire :_slots_7_io_out_uop_is_amo
  wire :_slots_7_io_out_uop_uses_ldq
  wire :_slots_7_io_out_uop_uses_stq
  wire :_slots_7_io_out_uop_is_sys_pc2epc
  wire :_slots_7_io_out_uop_is_unique
  wire :_slots_7_io_out_uop_flush_on_commit
  wire :_slots_7_io_out_uop_ldst_is_rs1
  wire :_slots_7_io_out_uop_ldst, width: 6
  wire :_slots_7_io_out_uop_lrs1, width: 6
  wire :_slots_7_io_out_uop_lrs2, width: 6
  wire :_slots_7_io_out_uop_lrs3, width: 6
  wire :_slots_7_io_out_uop_ldst_val
  wire :_slots_7_io_out_uop_dst_rtype, width: 2
  wire :_slots_7_io_out_uop_lrs1_rtype, width: 2
  wire :_slots_7_io_out_uop_lrs2_rtype, width: 2
  wire :_slots_7_io_out_uop_frs3_en
  wire :_slots_7_io_out_uop_fp_val
  wire :_slots_7_io_out_uop_fp_single
  wire :_slots_7_io_out_uop_xcpt_pf_if
  wire :_slots_7_io_out_uop_xcpt_ae_if
  wire :_slots_7_io_out_uop_xcpt_ma_if
  wire :_slots_7_io_out_uop_bp_debug_if
  wire :_slots_7_io_out_uop_bp_xcpt_if
  wire :_slots_7_io_out_uop_debug_fsrc, width: 2
  wire :_slots_7_io_out_uop_debug_tsrc, width: 2
  wire :_slots_7_io_uop_uopc, width: 7
  wire :_slots_7_io_uop_inst, width: 32
  wire :_slots_7_io_uop_debug_inst, width: 32
  wire :_slots_7_io_uop_is_rvc
  wire :_slots_7_io_uop_debug_pc, width: 40
  wire :_slots_7_io_uop_iq_type, width: 3
  wire :_slots_7_io_uop_fu_code, width: 10
  wire :_slots_7_io_uop_iw_state, width: 2
  wire :_slots_7_io_uop_is_br
  wire :_slots_7_io_uop_is_jalr
  wire :_slots_7_io_uop_is_jal
  wire :_slots_7_io_uop_is_sfb
  wire :_slots_7_io_uop_br_mask, width: 8
  wire :_slots_7_io_uop_br_tag, width: 3
  wire :_slots_7_io_uop_ftq_idx, width: 4
  wire :_slots_7_io_uop_edge_inst
  wire :_slots_7_io_uop_pc_lob, width: 6
  wire :_slots_7_io_uop_taken
  wire :_slots_7_io_uop_imm_packed, width: 20
  wire :_slots_7_io_uop_csr_addr, width: 12
  wire :_slots_7_io_uop_rob_idx, width: 5
  wire :_slots_7_io_uop_ldq_idx, width: 3
  wire :_slots_7_io_uop_stq_idx, width: 3
  wire :_slots_7_io_uop_rxq_idx, width: 2
  wire :_slots_7_io_uop_pdst, width: 6
  wire :_slots_7_io_uop_prs1, width: 6
  wire :_slots_7_io_uop_prs2, width: 6
  wire :_slots_7_io_uop_prs3, width: 6
  wire :_slots_7_io_uop_ppred, width: 4
  wire :_slots_7_io_uop_prs1_busy
  wire :_slots_7_io_uop_prs2_busy
  wire :_slots_7_io_uop_prs3_busy
  wire :_slots_7_io_uop_ppred_busy
  wire :_slots_7_io_uop_stale_pdst, width: 6
  wire :_slots_7_io_uop_exception
  wire :_slots_7_io_uop_exc_cause, width: 64
  wire :_slots_7_io_uop_bypassable
  wire :_slots_7_io_uop_mem_cmd, width: 5
  wire :_slots_7_io_uop_mem_size, width: 2
  wire :_slots_7_io_uop_mem_signed
  wire :_slots_7_io_uop_is_fence
  wire :_slots_7_io_uop_is_fencei
  wire :_slots_7_io_uop_is_amo
  wire :_slots_7_io_uop_uses_ldq
  wire :_slots_7_io_uop_uses_stq
  wire :_slots_7_io_uop_is_sys_pc2epc
  wire :_slots_7_io_uop_is_unique
  wire :_slots_7_io_uop_flush_on_commit
  wire :_slots_7_io_uop_ldst_is_rs1
  wire :_slots_7_io_uop_ldst, width: 6
  wire :_slots_7_io_uop_lrs1, width: 6
  wire :_slots_7_io_uop_lrs2, width: 6
  wire :_slots_7_io_uop_lrs3, width: 6
  wire :_slots_7_io_uop_ldst_val
  wire :_slots_7_io_uop_dst_rtype, width: 2
  wire :_slots_7_io_uop_lrs1_rtype, width: 2
  wire :_slots_7_io_uop_lrs2_rtype, width: 2
  wire :_slots_7_io_uop_frs3_en
  wire :_slots_7_io_uop_fp_val
  wire :_slots_7_io_uop_fp_single
  wire :_slots_7_io_uop_xcpt_pf_if
  wire :_slots_7_io_uop_xcpt_ae_if
  wire :_slots_7_io_uop_xcpt_ma_if
  wire :_slots_7_io_uop_bp_debug_if
  wire :_slots_7_io_uop_bp_xcpt_if
  wire :_slots_7_io_uop_debug_fsrc, width: 2
  wire :_slots_7_io_uop_debug_tsrc, width: 2
  wire :_slots_6_io_valid
  wire :_slots_6_io_will_be_valid
  wire :_slots_6_io_request
  wire :_slots_6_io_out_uop_uopc, width: 7
  wire :_slots_6_io_out_uop_inst, width: 32
  wire :_slots_6_io_out_uop_debug_inst, width: 32
  wire :_slots_6_io_out_uop_is_rvc
  wire :_slots_6_io_out_uop_debug_pc, width: 40
  wire :_slots_6_io_out_uop_iq_type, width: 3
  wire :_slots_6_io_out_uop_fu_code, width: 10
  wire :_slots_6_io_out_uop_iw_state, width: 2
  wire :_slots_6_io_out_uop_is_br
  wire :_slots_6_io_out_uop_is_jalr
  wire :_slots_6_io_out_uop_is_jal
  wire :_slots_6_io_out_uop_is_sfb
  wire :_slots_6_io_out_uop_br_mask, width: 8
  wire :_slots_6_io_out_uop_br_tag, width: 3
  wire :_slots_6_io_out_uop_ftq_idx, width: 4
  wire :_slots_6_io_out_uop_edge_inst
  wire :_slots_6_io_out_uop_pc_lob, width: 6
  wire :_slots_6_io_out_uop_taken
  wire :_slots_6_io_out_uop_imm_packed, width: 20
  wire :_slots_6_io_out_uop_csr_addr, width: 12
  wire :_slots_6_io_out_uop_rob_idx, width: 5
  wire :_slots_6_io_out_uop_ldq_idx, width: 3
  wire :_slots_6_io_out_uop_stq_idx, width: 3
  wire :_slots_6_io_out_uop_rxq_idx, width: 2
  wire :_slots_6_io_out_uop_pdst, width: 6
  wire :_slots_6_io_out_uop_prs1, width: 6
  wire :_slots_6_io_out_uop_prs2, width: 6
  wire :_slots_6_io_out_uop_prs3, width: 6
  wire :_slots_6_io_out_uop_ppred, width: 4
  wire :_slots_6_io_out_uop_prs1_busy
  wire :_slots_6_io_out_uop_prs2_busy
  wire :_slots_6_io_out_uop_prs3_busy
  wire :_slots_6_io_out_uop_ppred_busy
  wire :_slots_6_io_out_uop_stale_pdst, width: 6
  wire :_slots_6_io_out_uop_exception
  wire :_slots_6_io_out_uop_exc_cause, width: 64
  wire :_slots_6_io_out_uop_bypassable
  wire :_slots_6_io_out_uop_mem_cmd, width: 5
  wire :_slots_6_io_out_uop_mem_size, width: 2
  wire :_slots_6_io_out_uop_mem_signed
  wire :_slots_6_io_out_uop_is_fence
  wire :_slots_6_io_out_uop_is_fencei
  wire :_slots_6_io_out_uop_is_amo
  wire :_slots_6_io_out_uop_uses_ldq
  wire :_slots_6_io_out_uop_uses_stq
  wire :_slots_6_io_out_uop_is_sys_pc2epc
  wire :_slots_6_io_out_uop_is_unique
  wire :_slots_6_io_out_uop_flush_on_commit
  wire :_slots_6_io_out_uop_ldst_is_rs1
  wire :_slots_6_io_out_uop_ldst, width: 6
  wire :_slots_6_io_out_uop_lrs1, width: 6
  wire :_slots_6_io_out_uop_lrs2, width: 6
  wire :_slots_6_io_out_uop_lrs3, width: 6
  wire :_slots_6_io_out_uop_ldst_val
  wire :_slots_6_io_out_uop_dst_rtype, width: 2
  wire :_slots_6_io_out_uop_lrs1_rtype, width: 2
  wire :_slots_6_io_out_uop_lrs2_rtype, width: 2
  wire :_slots_6_io_out_uop_frs3_en
  wire :_slots_6_io_out_uop_fp_val
  wire :_slots_6_io_out_uop_fp_single
  wire :_slots_6_io_out_uop_xcpt_pf_if
  wire :_slots_6_io_out_uop_xcpt_ae_if
  wire :_slots_6_io_out_uop_xcpt_ma_if
  wire :_slots_6_io_out_uop_bp_debug_if
  wire :_slots_6_io_out_uop_bp_xcpt_if
  wire :_slots_6_io_out_uop_debug_fsrc, width: 2
  wire :_slots_6_io_out_uop_debug_tsrc, width: 2
  wire :_slots_6_io_uop_uopc, width: 7
  wire :_slots_6_io_uop_inst, width: 32
  wire :_slots_6_io_uop_debug_inst, width: 32
  wire :_slots_6_io_uop_is_rvc
  wire :_slots_6_io_uop_debug_pc, width: 40
  wire :_slots_6_io_uop_iq_type, width: 3
  wire :_slots_6_io_uop_fu_code, width: 10
  wire :_slots_6_io_uop_iw_state, width: 2
  wire :_slots_6_io_uop_is_br
  wire :_slots_6_io_uop_is_jalr
  wire :_slots_6_io_uop_is_jal
  wire :_slots_6_io_uop_is_sfb
  wire :_slots_6_io_uop_br_mask, width: 8
  wire :_slots_6_io_uop_br_tag, width: 3
  wire :_slots_6_io_uop_ftq_idx, width: 4
  wire :_slots_6_io_uop_edge_inst
  wire :_slots_6_io_uop_pc_lob, width: 6
  wire :_slots_6_io_uop_taken
  wire :_slots_6_io_uop_imm_packed, width: 20
  wire :_slots_6_io_uop_csr_addr, width: 12
  wire :_slots_6_io_uop_rob_idx, width: 5
  wire :_slots_6_io_uop_ldq_idx, width: 3
  wire :_slots_6_io_uop_stq_idx, width: 3
  wire :_slots_6_io_uop_rxq_idx, width: 2
  wire :_slots_6_io_uop_pdst, width: 6
  wire :_slots_6_io_uop_prs1, width: 6
  wire :_slots_6_io_uop_prs2, width: 6
  wire :_slots_6_io_uop_prs3, width: 6
  wire :_slots_6_io_uop_ppred, width: 4
  wire :_slots_6_io_uop_prs1_busy
  wire :_slots_6_io_uop_prs2_busy
  wire :_slots_6_io_uop_prs3_busy
  wire :_slots_6_io_uop_ppred_busy
  wire :_slots_6_io_uop_stale_pdst, width: 6
  wire :_slots_6_io_uop_exception
  wire :_slots_6_io_uop_exc_cause, width: 64
  wire :_slots_6_io_uop_bypassable
  wire :_slots_6_io_uop_mem_cmd, width: 5
  wire :_slots_6_io_uop_mem_size, width: 2
  wire :_slots_6_io_uop_mem_signed
  wire :_slots_6_io_uop_is_fence
  wire :_slots_6_io_uop_is_fencei
  wire :_slots_6_io_uop_is_amo
  wire :_slots_6_io_uop_uses_ldq
  wire :_slots_6_io_uop_uses_stq
  wire :_slots_6_io_uop_is_sys_pc2epc
  wire :_slots_6_io_uop_is_unique
  wire :_slots_6_io_uop_flush_on_commit
  wire :_slots_6_io_uop_ldst_is_rs1
  wire :_slots_6_io_uop_ldst, width: 6
  wire :_slots_6_io_uop_lrs1, width: 6
  wire :_slots_6_io_uop_lrs2, width: 6
  wire :_slots_6_io_uop_lrs3, width: 6
  wire :_slots_6_io_uop_ldst_val
  wire :_slots_6_io_uop_dst_rtype, width: 2
  wire :_slots_6_io_uop_lrs1_rtype, width: 2
  wire :_slots_6_io_uop_lrs2_rtype, width: 2
  wire :_slots_6_io_uop_frs3_en
  wire :_slots_6_io_uop_fp_val
  wire :_slots_6_io_uop_fp_single
  wire :_slots_6_io_uop_xcpt_pf_if
  wire :_slots_6_io_uop_xcpt_ae_if
  wire :_slots_6_io_uop_xcpt_ma_if
  wire :_slots_6_io_uop_bp_debug_if
  wire :_slots_6_io_uop_bp_xcpt_if
  wire :_slots_6_io_uop_debug_fsrc, width: 2
  wire :_slots_6_io_uop_debug_tsrc, width: 2
  wire :_slots_5_io_valid
  wire :_slots_5_io_will_be_valid
  wire :_slots_5_io_request
  wire :_slots_5_io_out_uop_uopc, width: 7
  wire :_slots_5_io_out_uop_inst, width: 32
  wire :_slots_5_io_out_uop_debug_inst, width: 32
  wire :_slots_5_io_out_uop_is_rvc
  wire :_slots_5_io_out_uop_debug_pc, width: 40
  wire :_slots_5_io_out_uop_iq_type, width: 3
  wire :_slots_5_io_out_uop_fu_code, width: 10
  wire :_slots_5_io_out_uop_iw_state, width: 2
  wire :_slots_5_io_out_uop_is_br
  wire :_slots_5_io_out_uop_is_jalr
  wire :_slots_5_io_out_uop_is_jal
  wire :_slots_5_io_out_uop_is_sfb
  wire :_slots_5_io_out_uop_br_mask, width: 8
  wire :_slots_5_io_out_uop_br_tag, width: 3
  wire :_slots_5_io_out_uop_ftq_idx, width: 4
  wire :_slots_5_io_out_uop_edge_inst
  wire :_slots_5_io_out_uop_pc_lob, width: 6
  wire :_slots_5_io_out_uop_taken
  wire :_slots_5_io_out_uop_imm_packed, width: 20
  wire :_slots_5_io_out_uop_csr_addr, width: 12
  wire :_slots_5_io_out_uop_rob_idx, width: 5
  wire :_slots_5_io_out_uop_ldq_idx, width: 3
  wire :_slots_5_io_out_uop_stq_idx, width: 3
  wire :_slots_5_io_out_uop_rxq_idx, width: 2
  wire :_slots_5_io_out_uop_pdst, width: 6
  wire :_slots_5_io_out_uop_prs1, width: 6
  wire :_slots_5_io_out_uop_prs2, width: 6
  wire :_slots_5_io_out_uop_prs3, width: 6
  wire :_slots_5_io_out_uop_ppred, width: 4
  wire :_slots_5_io_out_uop_prs1_busy
  wire :_slots_5_io_out_uop_prs2_busy
  wire :_slots_5_io_out_uop_prs3_busy
  wire :_slots_5_io_out_uop_ppred_busy
  wire :_slots_5_io_out_uop_stale_pdst, width: 6
  wire :_slots_5_io_out_uop_exception
  wire :_slots_5_io_out_uop_exc_cause, width: 64
  wire :_slots_5_io_out_uop_bypassable
  wire :_slots_5_io_out_uop_mem_cmd, width: 5
  wire :_slots_5_io_out_uop_mem_size, width: 2
  wire :_slots_5_io_out_uop_mem_signed
  wire :_slots_5_io_out_uop_is_fence
  wire :_slots_5_io_out_uop_is_fencei
  wire :_slots_5_io_out_uop_is_amo
  wire :_slots_5_io_out_uop_uses_ldq
  wire :_slots_5_io_out_uop_uses_stq
  wire :_slots_5_io_out_uop_is_sys_pc2epc
  wire :_slots_5_io_out_uop_is_unique
  wire :_slots_5_io_out_uop_flush_on_commit
  wire :_slots_5_io_out_uop_ldst_is_rs1
  wire :_slots_5_io_out_uop_ldst, width: 6
  wire :_slots_5_io_out_uop_lrs1, width: 6
  wire :_slots_5_io_out_uop_lrs2, width: 6
  wire :_slots_5_io_out_uop_lrs3, width: 6
  wire :_slots_5_io_out_uop_ldst_val
  wire :_slots_5_io_out_uop_dst_rtype, width: 2
  wire :_slots_5_io_out_uop_lrs1_rtype, width: 2
  wire :_slots_5_io_out_uop_lrs2_rtype, width: 2
  wire :_slots_5_io_out_uop_frs3_en
  wire :_slots_5_io_out_uop_fp_val
  wire :_slots_5_io_out_uop_fp_single
  wire :_slots_5_io_out_uop_xcpt_pf_if
  wire :_slots_5_io_out_uop_xcpt_ae_if
  wire :_slots_5_io_out_uop_xcpt_ma_if
  wire :_slots_5_io_out_uop_bp_debug_if
  wire :_slots_5_io_out_uop_bp_xcpt_if
  wire :_slots_5_io_out_uop_debug_fsrc, width: 2
  wire :_slots_5_io_out_uop_debug_tsrc, width: 2
  wire :_slots_5_io_uop_uopc, width: 7
  wire :_slots_5_io_uop_inst, width: 32
  wire :_slots_5_io_uop_debug_inst, width: 32
  wire :_slots_5_io_uop_is_rvc
  wire :_slots_5_io_uop_debug_pc, width: 40
  wire :_slots_5_io_uop_iq_type, width: 3
  wire :_slots_5_io_uop_fu_code, width: 10
  wire :_slots_5_io_uop_iw_state, width: 2
  wire :_slots_5_io_uop_is_br
  wire :_slots_5_io_uop_is_jalr
  wire :_slots_5_io_uop_is_jal
  wire :_slots_5_io_uop_is_sfb
  wire :_slots_5_io_uop_br_mask, width: 8
  wire :_slots_5_io_uop_br_tag, width: 3
  wire :_slots_5_io_uop_ftq_idx, width: 4
  wire :_slots_5_io_uop_edge_inst
  wire :_slots_5_io_uop_pc_lob, width: 6
  wire :_slots_5_io_uop_taken
  wire :_slots_5_io_uop_imm_packed, width: 20
  wire :_slots_5_io_uop_csr_addr, width: 12
  wire :_slots_5_io_uop_rob_idx, width: 5
  wire :_slots_5_io_uop_ldq_idx, width: 3
  wire :_slots_5_io_uop_stq_idx, width: 3
  wire :_slots_5_io_uop_rxq_idx, width: 2
  wire :_slots_5_io_uop_pdst, width: 6
  wire :_slots_5_io_uop_prs1, width: 6
  wire :_slots_5_io_uop_prs2, width: 6
  wire :_slots_5_io_uop_prs3, width: 6
  wire :_slots_5_io_uop_ppred, width: 4
  wire :_slots_5_io_uop_prs1_busy
  wire :_slots_5_io_uop_prs2_busy
  wire :_slots_5_io_uop_prs3_busy
  wire :_slots_5_io_uop_ppred_busy
  wire :_slots_5_io_uop_stale_pdst, width: 6
  wire :_slots_5_io_uop_exception
  wire :_slots_5_io_uop_exc_cause, width: 64
  wire :_slots_5_io_uop_bypassable
  wire :_slots_5_io_uop_mem_cmd, width: 5
  wire :_slots_5_io_uop_mem_size, width: 2
  wire :_slots_5_io_uop_mem_signed
  wire :_slots_5_io_uop_is_fence
  wire :_slots_5_io_uop_is_fencei
  wire :_slots_5_io_uop_is_amo
  wire :_slots_5_io_uop_uses_ldq
  wire :_slots_5_io_uop_uses_stq
  wire :_slots_5_io_uop_is_sys_pc2epc
  wire :_slots_5_io_uop_is_unique
  wire :_slots_5_io_uop_flush_on_commit
  wire :_slots_5_io_uop_ldst_is_rs1
  wire :_slots_5_io_uop_ldst, width: 6
  wire :_slots_5_io_uop_lrs1, width: 6
  wire :_slots_5_io_uop_lrs2, width: 6
  wire :_slots_5_io_uop_lrs3, width: 6
  wire :_slots_5_io_uop_ldst_val
  wire :_slots_5_io_uop_dst_rtype, width: 2
  wire :_slots_5_io_uop_lrs1_rtype, width: 2
  wire :_slots_5_io_uop_lrs2_rtype, width: 2
  wire :_slots_5_io_uop_frs3_en
  wire :_slots_5_io_uop_fp_val
  wire :_slots_5_io_uop_fp_single
  wire :_slots_5_io_uop_xcpt_pf_if
  wire :_slots_5_io_uop_xcpt_ae_if
  wire :_slots_5_io_uop_xcpt_ma_if
  wire :_slots_5_io_uop_bp_debug_if
  wire :_slots_5_io_uop_bp_xcpt_if
  wire :_slots_5_io_uop_debug_fsrc, width: 2
  wire :_slots_5_io_uop_debug_tsrc, width: 2
  wire :_slots_4_io_valid
  wire :_slots_4_io_will_be_valid
  wire :_slots_4_io_request
  wire :_slots_4_io_out_uop_uopc, width: 7
  wire :_slots_4_io_out_uop_inst, width: 32
  wire :_slots_4_io_out_uop_debug_inst, width: 32
  wire :_slots_4_io_out_uop_is_rvc
  wire :_slots_4_io_out_uop_debug_pc, width: 40
  wire :_slots_4_io_out_uop_iq_type, width: 3
  wire :_slots_4_io_out_uop_fu_code, width: 10
  wire :_slots_4_io_out_uop_iw_state, width: 2
  wire :_slots_4_io_out_uop_is_br
  wire :_slots_4_io_out_uop_is_jalr
  wire :_slots_4_io_out_uop_is_jal
  wire :_slots_4_io_out_uop_is_sfb
  wire :_slots_4_io_out_uop_br_mask, width: 8
  wire :_slots_4_io_out_uop_br_tag, width: 3
  wire :_slots_4_io_out_uop_ftq_idx, width: 4
  wire :_slots_4_io_out_uop_edge_inst
  wire :_slots_4_io_out_uop_pc_lob, width: 6
  wire :_slots_4_io_out_uop_taken
  wire :_slots_4_io_out_uop_imm_packed, width: 20
  wire :_slots_4_io_out_uop_csr_addr, width: 12
  wire :_slots_4_io_out_uop_rob_idx, width: 5
  wire :_slots_4_io_out_uop_ldq_idx, width: 3
  wire :_slots_4_io_out_uop_stq_idx, width: 3
  wire :_slots_4_io_out_uop_rxq_idx, width: 2
  wire :_slots_4_io_out_uop_pdst, width: 6
  wire :_slots_4_io_out_uop_prs1, width: 6
  wire :_slots_4_io_out_uop_prs2, width: 6
  wire :_slots_4_io_out_uop_prs3, width: 6
  wire :_slots_4_io_out_uop_ppred, width: 4
  wire :_slots_4_io_out_uop_prs1_busy
  wire :_slots_4_io_out_uop_prs2_busy
  wire :_slots_4_io_out_uop_prs3_busy
  wire :_slots_4_io_out_uop_ppred_busy
  wire :_slots_4_io_out_uop_stale_pdst, width: 6
  wire :_slots_4_io_out_uop_exception
  wire :_slots_4_io_out_uop_exc_cause, width: 64
  wire :_slots_4_io_out_uop_bypassable
  wire :_slots_4_io_out_uop_mem_cmd, width: 5
  wire :_slots_4_io_out_uop_mem_size, width: 2
  wire :_slots_4_io_out_uop_mem_signed
  wire :_slots_4_io_out_uop_is_fence
  wire :_slots_4_io_out_uop_is_fencei
  wire :_slots_4_io_out_uop_is_amo
  wire :_slots_4_io_out_uop_uses_ldq
  wire :_slots_4_io_out_uop_uses_stq
  wire :_slots_4_io_out_uop_is_sys_pc2epc
  wire :_slots_4_io_out_uop_is_unique
  wire :_slots_4_io_out_uop_flush_on_commit
  wire :_slots_4_io_out_uop_ldst_is_rs1
  wire :_slots_4_io_out_uop_ldst, width: 6
  wire :_slots_4_io_out_uop_lrs1, width: 6
  wire :_slots_4_io_out_uop_lrs2, width: 6
  wire :_slots_4_io_out_uop_lrs3, width: 6
  wire :_slots_4_io_out_uop_ldst_val
  wire :_slots_4_io_out_uop_dst_rtype, width: 2
  wire :_slots_4_io_out_uop_lrs1_rtype, width: 2
  wire :_slots_4_io_out_uop_lrs2_rtype, width: 2
  wire :_slots_4_io_out_uop_frs3_en
  wire :_slots_4_io_out_uop_fp_val
  wire :_slots_4_io_out_uop_fp_single
  wire :_slots_4_io_out_uop_xcpt_pf_if
  wire :_slots_4_io_out_uop_xcpt_ae_if
  wire :_slots_4_io_out_uop_xcpt_ma_if
  wire :_slots_4_io_out_uop_bp_debug_if
  wire :_slots_4_io_out_uop_bp_xcpt_if
  wire :_slots_4_io_out_uop_debug_fsrc, width: 2
  wire :_slots_4_io_out_uop_debug_tsrc, width: 2
  wire :_slots_4_io_uop_uopc, width: 7
  wire :_slots_4_io_uop_inst, width: 32
  wire :_slots_4_io_uop_debug_inst, width: 32
  wire :_slots_4_io_uop_is_rvc
  wire :_slots_4_io_uop_debug_pc, width: 40
  wire :_slots_4_io_uop_iq_type, width: 3
  wire :_slots_4_io_uop_fu_code, width: 10
  wire :_slots_4_io_uop_iw_state, width: 2
  wire :_slots_4_io_uop_is_br
  wire :_slots_4_io_uop_is_jalr
  wire :_slots_4_io_uop_is_jal
  wire :_slots_4_io_uop_is_sfb
  wire :_slots_4_io_uop_br_mask, width: 8
  wire :_slots_4_io_uop_br_tag, width: 3
  wire :_slots_4_io_uop_ftq_idx, width: 4
  wire :_slots_4_io_uop_edge_inst
  wire :_slots_4_io_uop_pc_lob, width: 6
  wire :_slots_4_io_uop_taken
  wire :_slots_4_io_uop_imm_packed, width: 20
  wire :_slots_4_io_uop_csr_addr, width: 12
  wire :_slots_4_io_uop_rob_idx, width: 5
  wire :_slots_4_io_uop_ldq_idx, width: 3
  wire :_slots_4_io_uop_stq_idx, width: 3
  wire :_slots_4_io_uop_rxq_idx, width: 2
  wire :_slots_4_io_uop_pdst, width: 6
  wire :_slots_4_io_uop_prs1, width: 6
  wire :_slots_4_io_uop_prs2, width: 6
  wire :_slots_4_io_uop_prs3, width: 6
  wire :_slots_4_io_uop_ppred, width: 4
  wire :_slots_4_io_uop_prs1_busy
  wire :_slots_4_io_uop_prs2_busy
  wire :_slots_4_io_uop_prs3_busy
  wire :_slots_4_io_uop_ppred_busy
  wire :_slots_4_io_uop_stale_pdst, width: 6
  wire :_slots_4_io_uop_exception
  wire :_slots_4_io_uop_exc_cause, width: 64
  wire :_slots_4_io_uop_bypassable
  wire :_slots_4_io_uop_mem_cmd, width: 5
  wire :_slots_4_io_uop_mem_size, width: 2
  wire :_slots_4_io_uop_mem_signed
  wire :_slots_4_io_uop_is_fence
  wire :_slots_4_io_uop_is_fencei
  wire :_slots_4_io_uop_is_amo
  wire :_slots_4_io_uop_uses_ldq
  wire :_slots_4_io_uop_uses_stq
  wire :_slots_4_io_uop_is_sys_pc2epc
  wire :_slots_4_io_uop_is_unique
  wire :_slots_4_io_uop_flush_on_commit
  wire :_slots_4_io_uop_ldst_is_rs1
  wire :_slots_4_io_uop_ldst, width: 6
  wire :_slots_4_io_uop_lrs1, width: 6
  wire :_slots_4_io_uop_lrs2, width: 6
  wire :_slots_4_io_uop_lrs3, width: 6
  wire :_slots_4_io_uop_ldst_val
  wire :_slots_4_io_uop_dst_rtype, width: 2
  wire :_slots_4_io_uop_lrs1_rtype, width: 2
  wire :_slots_4_io_uop_lrs2_rtype, width: 2
  wire :_slots_4_io_uop_frs3_en
  wire :_slots_4_io_uop_fp_val
  wire :_slots_4_io_uop_fp_single
  wire :_slots_4_io_uop_xcpt_pf_if
  wire :_slots_4_io_uop_xcpt_ae_if
  wire :_slots_4_io_uop_xcpt_ma_if
  wire :_slots_4_io_uop_bp_debug_if
  wire :_slots_4_io_uop_bp_xcpt_if
  wire :_slots_4_io_uop_debug_fsrc, width: 2
  wire :_slots_4_io_uop_debug_tsrc, width: 2
  wire :_slots_3_io_valid
  wire :_slots_3_io_will_be_valid
  wire :_slots_3_io_request
  wire :_slots_3_io_out_uop_uopc, width: 7
  wire :_slots_3_io_out_uop_inst, width: 32
  wire :_slots_3_io_out_uop_debug_inst, width: 32
  wire :_slots_3_io_out_uop_is_rvc
  wire :_slots_3_io_out_uop_debug_pc, width: 40
  wire :_slots_3_io_out_uop_iq_type, width: 3
  wire :_slots_3_io_out_uop_fu_code, width: 10
  wire :_slots_3_io_out_uop_iw_state, width: 2
  wire :_slots_3_io_out_uop_is_br
  wire :_slots_3_io_out_uop_is_jalr
  wire :_slots_3_io_out_uop_is_jal
  wire :_slots_3_io_out_uop_is_sfb
  wire :_slots_3_io_out_uop_br_mask, width: 8
  wire :_slots_3_io_out_uop_br_tag, width: 3
  wire :_slots_3_io_out_uop_ftq_idx, width: 4
  wire :_slots_3_io_out_uop_edge_inst
  wire :_slots_3_io_out_uop_pc_lob, width: 6
  wire :_slots_3_io_out_uop_taken
  wire :_slots_3_io_out_uop_imm_packed, width: 20
  wire :_slots_3_io_out_uop_csr_addr, width: 12
  wire :_slots_3_io_out_uop_rob_idx, width: 5
  wire :_slots_3_io_out_uop_ldq_idx, width: 3
  wire :_slots_3_io_out_uop_stq_idx, width: 3
  wire :_slots_3_io_out_uop_rxq_idx, width: 2
  wire :_slots_3_io_out_uop_pdst, width: 6
  wire :_slots_3_io_out_uop_prs1, width: 6
  wire :_slots_3_io_out_uop_prs2, width: 6
  wire :_slots_3_io_out_uop_prs3, width: 6
  wire :_slots_3_io_out_uop_ppred, width: 4
  wire :_slots_3_io_out_uop_prs1_busy
  wire :_slots_3_io_out_uop_prs2_busy
  wire :_slots_3_io_out_uop_prs3_busy
  wire :_slots_3_io_out_uop_ppred_busy
  wire :_slots_3_io_out_uop_stale_pdst, width: 6
  wire :_slots_3_io_out_uop_exception
  wire :_slots_3_io_out_uop_exc_cause, width: 64
  wire :_slots_3_io_out_uop_bypassable
  wire :_slots_3_io_out_uop_mem_cmd, width: 5
  wire :_slots_3_io_out_uop_mem_size, width: 2
  wire :_slots_3_io_out_uop_mem_signed
  wire :_slots_3_io_out_uop_is_fence
  wire :_slots_3_io_out_uop_is_fencei
  wire :_slots_3_io_out_uop_is_amo
  wire :_slots_3_io_out_uop_uses_ldq
  wire :_slots_3_io_out_uop_uses_stq
  wire :_slots_3_io_out_uop_is_sys_pc2epc
  wire :_slots_3_io_out_uop_is_unique
  wire :_slots_3_io_out_uop_flush_on_commit
  wire :_slots_3_io_out_uop_ldst_is_rs1
  wire :_slots_3_io_out_uop_ldst, width: 6
  wire :_slots_3_io_out_uop_lrs1, width: 6
  wire :_slots_3_io_out_uop_lrs2, width: 6
  wire :_slots_3_io_out_uop_lrs3, width: 6
  wire :_slots_3_io_out_uop_ldst_val
  wire :_slots_3_io_out_uop_dst_rtype, width: 2
  wire :_slots_3_io_out_uop_lrs1_rtype, width: 2
  wire :_slots_3_io_out_uop_lrs2_rtype, width: 2
  wire :_slots_3_io_out_uop_frs3_en
  wire :_slots_3_io_out_uop_fp_val
  wire :_slots_3_io_out_uop_fp_single
  wire :_slots_3_io_out_uop_xcpt_pf_if
  wire :_slots_3_io_out_uop_xcpt_ae_if
  wire :_slots_3_io_out_uop_xcpt_ma_if
  wire :_slots_3_io_out_uop_bp_debug_if
  wire :_slots_3_io_out_uop_bp_xcpt_if
  wire :_slots_3_io_out_uop_debug_fsrc, width: 2
  wire :_slots_3_io_out_uop_debug_tsrc, width: 2
  wire :_slots_3_io_uop_uopc, width: 7
  wire :_slots_3_io_uop_inst, width: 32
  wire :_slots_3_io_uop_debug_inst, width: 32
  wire :_slots_3_io_uop_is_rvc
  wire :_slots_3_io_uop_debug_pc, width: 40
  wire :_slots_3_io_uop_iq_type, width: 3
  wire :_slots_3_io_uop_fu_code, width: 10
  wire :_slots_3_io_uop_iw_state, width: 2
  wire :_slots_3_io_uop_is_br
  wire :_slots_3_io_uop_is_jalr
  wire :_slots_3_io_uop_is_jal
  wire :_slots_3_io_uop_is_sfb
  wire :_slots_3_io_uop_br_mask, width: 8
  wire :_slots_3_io_uop_br_tag, width: 3
  wire :_slots_3_io_uop_ftq_idx, width: 4
  wire :_slots_3_io_uop_edge_inst
  wire :_slots_3_io_uop_pc_lob, width: 6
  wire :_slots_3_io_uop_taken
  wire :_slots_3_io_uop_imm_packed, width: 20
  wire :_slots_3_io_uop_csr_addr, width: 12
  wire :_slots_3_io_uop_rob_idx, width: 5
  wire :_slots_3_io_uop_ldq_idx, width: 3
  wire :_slots_3_io_uop_stq_idx, width: 3
  wire :_slots_3_io_uop_rxq_idx, width: 2
  wire :_slots_3_io_uop_pdst, width: 6
  wire :_slots_3_io_uop_prs1, width: 6
  wire :_slots_3_io_uop_prs2, width: 6
  wire :_slots_3_io_uop_prs3, width: 6
  wire :_slots_3_io_uop_ppred, width: 4
  wire :_slots_3_io_uop_prs1_busy
  wire :_slots_3_io_uop_prs2_busy
  wire :_slots_3_io_uop_prs3_busy
  wire :_slots_3_io_uop_ppred_busy
  wire :_slots_3_io_uop_stale_pdst, width: 6
  wire :_slots_3_io_uop_exception
  wire :_slots_3_io_uop_exc_cause, width: 64
  wire :_slots_3_io_uop_bypassable
  wire :_slots_3_io_uop_mem_cmd, width: 5
  wire :_slots_3_io_uop_mem_size, width: 2
  wire :_slots_3_io_uop_mem_signed
  wire :_slots_3_io_uop_is_fence
  wire :_slots_3_io_uop_is_fencei
  wire :_slots_3_io_uop_is_amo
  wire :_slots_3_io_uop_uses_ldq
  wire :_slots_3_io_uop_uses_stq
  wire :_slots_3_io_uop_is_sys_pc2epc
  wire :_slots_3_io_uop_is_unique
  wire :_slots_3_io_uop_flush_on_commit
  wire :_slots_3_io_uop_ldst_is_rs1
  wire :_slots_3_io_uop_ldst, width: 6
  wire :_slots_3_io_uop_lrs1, width: 6
  wire :_slots_3_io_uop_lrs2, width: 6
  wire :_slots_3_io_uop_lrs3, width: 6
  wire :_slots_3_io_uop_ldst_val
  wire :_slots_3_io_uop_dst_rtype, width: 2
  wire :_slots_3_io_uop_lrs1_rtype, width: 2
  wire :_slots_3_io_uop_lrs2_rtype, width: 2
  wire :_slots_3_io_uop_frs3_en
  wire :_slots_3_io_uop_fp_val
  wire :_slots_3_io_uop_fp_single
  wire :_slots_3_io_uop_xcpt_pf_if
  wire :_slots_3_io_uop_xcpt_ae_if
  wire :_slots_3_io_uop_xcpt_ma_if
  wire :_slots_3_io_uop_bp_debug_if
  wire :_slots_3_io_uop_bp_xcpt_if
  wire :_slots_3_io_uop_debug_fsrc, width: 2
  wire :_slots_3_io_uop_debug_tsrc, width: 2
  wire :_slots_2_io_valid
  wire :_slots_2_io_will_be_valid
  wire :_slots_2_io_request
  wire :_slots_2_io_out_uop_uopc, width: 7
  wire :_slots_2_io_out_uop_inst, width: 32
  wire :_slots_2_io_out_uop_debug_inst, width: 32
  wire :_slots_2_io_out_uop_is_rvc
  wire :_slots_2_io_out_uop_debug_pc, width: 40
  wire :_slots_2_io_out_uop_iq_type, width: 3
  wire :_slots_2_io_out_uop_fu_code, width: 10
  wire :_slots_2_io_out_uop_iw_state, width: 2
  wire :_slots_2_io_out_uop_is_br
  wire :_slots_2_io_out_uop_is_jalr
  wire :_slots_2_io_out_uop_is_jal
  wire :_slots_2_io_out_uop_is_sfb
  wire :_slots_2_io_out_uop_br_mask, width: 8
  wire :_slots_2_io_out_uop_br_tag, width: 3
  wire :_slots_2_io_out_uop_ftq_idx, width: 4
  wire :_slots_2_io_out_uop_edge_inst
  wire :_slots_2_io_out_uop_pc_lob, width: 6
  wire :_slots_2_io_out_uop_taken
  wire :_slots_2_io_out_uop_imm_packed, width: 20
  wire :_slots_2_io_out_uop_csr_addr, width: 12
  wire :_slots_2_io_out_uop_rob_idx, width: 5
  wire :_slots_2_io_out_uop_ldq_idx, width: 3
  wire :_slots_2_io_out_uop_stq_idx, width: 3
  wire :_slots_2_io_out_uop_rxq_idx, width: 2
  wire :_slots_2_io_out_uop_pdst, width: 6
  wire :_slots_2_io_out_uop_prs1, width: 6
  wire :_slots_2_io_out_uop_prs2, width: 6
  wire :_slots_2_io_out_uop_prs3, width: 6
  wire :_slots_2_io_out_uop_ppred, width: 4
  wire :_slots_2_io_out_uop_prs1_busy
  wire :_slots_2_io_out_uop_prs2_busy
  wire :_slots_2_io_out_uop_prs3_busy
  wire :_slots_2_io_out_uop_ppred_busy
  wire :_slots_2_io_out_uop_stale_pdst, width: 6
  wire :_slots_2_io_out_uop_exception
  wire :_slots_2_io_out_uop_exc_cause, width: 64
  wire :_slots_2_io_out_uop_bypassable
  wire :_slots_2_io_out_uop_mem_cmd, width: 5
  wire :_slots_2_io_out_uop_mem_size, width: 2
  wire :_slots_2_io_out_uop_mem_signed
  wire :_slots_2_io_out_uop_is_fence
  wire :_slots_2_io_out_uop_is_fencei
  wire :_slots_2_io_out_uop_is_amo
  wire :_slots_2_io_out_uop_uses_ldq
  wire :_slots_2_io_out_uop_uses_stq
  wire :_slots_2_io_out_uop_is_sys_pc2epc
  wire :_slots_2_io_out_uop_is_unique
  wire :_slots_2_io_out_uop_flush_on_commit
  wire :_slots_2_io_out_uop_ldst_is_rs1
  wire :_slots_2_io_out_uop_ldst, width: 6
  wire :_slots_2_io_out_uop_lrs1, width: 6
  wire :_slots_2_io_out_uop_lrs2, width: 6
  wire :_slots_2_io_out_uop_lrs3, width: 6
  wire :_slots_2_io_out_uop_ldst_val
  wire :_slots_2_io_out_uop_dst_rtype, width: 2
  wire :_slots_2_io_out_uop_lrs1_rtype, width: 2
  wire :_slots_2_io_out_uop_lrs2_rtype, width: 2
  wire :_slots_2_io_out_uop_frs3_en
  wire :_slots_2_io_out_uop_fp_val
  wire :_slots_2_io_out_uop_fp_single
  wire :_slots_2_io_out_uop_xcpt_pf_if
  wire :_slots_2_io_out_uop_xcpt_ae_if
  wire :_slots_2_io_out_uop_xcpt_ma_if
  wire :_slots_2_io_out_uop_bp_debug_if
  wire :_slots_2_io_out_uop_bp_xcpt_if
  wire :_slots_2_io_out_uop_debug_fsrc, width: 2
  wire :_slots_2_io_out_uop_debug_tsrc, width: 2
  wire :_slots_2_io_uop_uopc, width: 7
  wire :_slots_2_io_uop_inst, width: 32
  wire :_slots_2_io_uop_debug_inst, width: 32
  wire :_slots_2_io_uop_is_rvc
  wire :_slots_2_io_uop_debug_pc, width: 40
  wire :_slots_2_io_uop_iq_type, width: 3
  wire :_slots_2_io_uop_fu_code, width: 10
  wire :_slots_2_io_uop_iw_state, width: 2
  wire :_slots_2_io_uop_is_br
  wire :_slots_2_io_uop_is_jalr
  wire :_slots_2_io_uop_is_jal
  wire :_slots_2_io_uop_is_sfb
  wire :_slots_2_io_uop_br_mask, width: 8
  wire :_slots_2_io_uop_br_tag, width: 3
  wire :_slots_2_io_uop_ftq_idx, width: 4
  wire :_slots_2_io_uop_edge_inst
  wire :_slots_2_io_uop_pc_lob, width: 6
  wire :_slots_2_io_uop_taken
  wire :_slots_2_io_uop_imm_packed, width: 20
  wire :_slots_2_io_uop_csr_addr, width: 12
  wire :_slots_2_io_uop_rob_idx, width: 5
  wire :_slots_2_io_uop_ldq_idx, width: 3
  wire :_slots_2_io_uop_stq_idx, width: 3
  wire :_slots_2_io_uop_rxq_idx, width: 2
  wire :_slots_2_io_uop_pdst, width: 6
  wire :_slots_2_io_uop_prs1, width: 6
  wire :_slots_2_io_uop_prs2, width: 6
  wire :_slots_2_io_uop_prs3, width: 6
  wire :_slots_2_io_uop_ppred, width: 4
  wire :_slots_2_io_uop_prs1_busy
  wire :_slots_2_io_uop_prs2_busy
  wire :_slots_2_io_uop_prs3_busy
  wire :_slots_2_io_uop_ppred_busy
  wire :_slots_2_io_uop_stale_pdst, width: 6
  wire :_slots_2_io_uop_exception
  wire :_slots_2_io_uop_exc_cause, width: 64
  wire :_slots_2_io_uop_bypassable
  wire :_slots_2_io_uop_mem_cmd, width: 5
  wire :_slots_2_io_uop_mem_size, width: 2
  wire :_slots_2_io_uop_mem_signed
  wire :_slots_2_io_uop_is_fence
  wire :_slots_2_io_uop_is_fencei
  wire :_slots_2_io_uop_is_amo
  wire :_slots_2_io_uop_uses_ldq
  wire :_slots_2_io_uop_uses_stq
  wire :_slots_2_io_uop_is_sys_pc2epc
  wire :_slots_2_io_uop_is_unique
  wire :_slots_2_io_uop_flush_on_commit
  wire :_slots_2_io_uop_ldst_is_rs1
  wire :_slots_2_io_uop_ldst, width: 6
  wire :_slots_2_io_uop_lrs1, width: 6
  wire :_slots_2_io_uop_lrs2, width: 6
  wire :_slots_2_io_uop_lrs3, width: 6
  wire :_slots_2_io_uop_ldst_val
  wire :_slots_2_io_uop_dst_rtype, width: 2
  wire :_slots_2_io_uop_lrs1_rtype, width: 2
  wire :_slots_2_io_uop_lrs2_rtype, width: 2
  wire :_slots_2_io_uop_frs3_en
  wire :_slots_2_io_uop_fp_val
  wire :_slots_2_io_uop_fp_single
  wire :_slots_2_io_uop_xcpt_pf_if
  wire :_slots_2_io_uop_xcpt_ae_if
  wire :_slots_2_io_uop_xcpt_ma_if
  wire :_slots_2_io_uop_bp_debug_if
  wire :_slots_2_io_uop_bp_xcpt_if
  wire :_slots_2_io_uop_debug_fsrc, width: 2
  wire :_slots_2_io_uop_debug_tsrc, width: 2
  wire :_slots_1_io_valid
  wire :_slots_1_io_will_be_valid
  wire :_slots_1_io_request
  wire :_slots_1_io_out_uop_uopc, width: 7
  wire :_slots_1_io_out_uop_inst, width: 32
  wire :_slots_1_io_out_uop_debug_inst, width: 32
  wire :_slots_1_io_out_uop_is_rvc
  wire :_slots_1_io_out_uop_debug_pc, width: 40
  wire :_slots_1_io_out_uop_iq_type, width: 3
  wire :_slots_1_io_out_uop_fu_code, width: 10
  wire :_slots_1_io_out_uop_iw_state, width: 2
  wire :_slots_1_io_out_uop_is_br
  wire :_slots_1_io_out_uop_is_jalr
  wire :_slots_1_io_out_uop_is_jal
  wire :_slots_1_io_out_uop_is_sfb
  wire :_slots_1_io_out_uop_br_mask, width: 8
  wire :_slots_1_io_out_uop_br_tag, width: 3
  wire :_slots_1_io_out_uop_ftq_idx, width: 4
  wire :_slots_1_io_out_uop_edge_inst
  wire :_slots_1_io_out_uop_pc_lob, width: 6
  wire :_slots_1_io_out_uop_taken
  wire :_slots_1_io_out_uop_imm_packed, width: 20
  wire :_slots_1_io_out_uop_csr_addr, width: 12
  wire :_slots_1_io_out_uop_rob_idx, width: 5
  wire :_slots_1_io_out_uop_ldq_idx, width: 3
  wire :_slots_1_io_out_uop_stq_idx, width: 3
  wire :_slots_1_io_out_uop_rxq_idx, width: 2
  wire :_slots_1_io_out_uop_pdst, width: 6
  wire :_slots_1_io_out_uop_prs1, width: 6
  wire :_slots_1_io_out_uop_prs2, width: 6
  wire :_slots_1_io_out_uop_prs3, width: 6
  wire :_slots_1_io_out_uop_ppred, width: 4
  wire :_slots_1_io_out_uop_prs1_busy
  wire :_slots_1_io_out_uop_prs2_busy
  wire :_slots_1_io_out_uop_prs3_busy
  wire :_slots_1_io_out_uop_ppred_busy
  wire :_slots_1_io_out_uop_stale_pdst, width: 6
  wire :_slots_1_io_out_uop_exception
  wire :_slots_1_io_out_uop_exc_cause, width: 64
  wire :_slots_1_io_out_uop_bypassable
  wire :_slots_1_io_out_uop_mem_cmd, width: 5
  wire :_slots_1_io_out_uop_mem_size, width: 2
  wire :_slots_1_io_out_uop_mem_signed
  wire :_slots_1_io_out_uop_is_fence
  wire :_slots_1_io_out_uop_is_fencei
  wire :_slots_1_io_out_uop_is_amo
  wire :_slots_1_io_out_uop_uses_ldq
  wire :_slots_1_io_out_uop_uses_stq
  wire :_slots_1_io_out_uop_is_sys_pc2epc
  wire :_slots_1_io_out_uop_is_unique
  wire :_slots_1_io_out_uop_flush_on_commit
  wire :_slots_1_io_out_uop_ldst_is_rs1
  wire :_slots_1_io_out_uop_ldst, width: 6
  wire :_slots_1_io_out_uop_lrs1, width: 6
  wire :_slots_1_io_out_uop_lrs2, width: 6
  wire :_slots_1_io_out_uop_lrs3, width: 6
  wire :_slots_1_io_out_uop_ldst_val
  wire :_slots_1_io_out_uop_dst_rtype, width: 2
  wire :_slots_1_io_out_uop_lrs1_rtype, width: 2
  wire :_slots_1_io_out_uop_lrs2_rtype, width: 2
  wire :_slots_1_io_out_uop_frs3_en
  wire :_slots_1_io_out_uop_fp_val
  wire :_slots_1_io_out_uop_fp_single
  wire :_slots_1_io_out_uop_xcpt_pf_if
  wire :_slots_1_io_out_uop_xcpt_ae_if
  wire :_slots_1_io_out_uop_xcpt_ma_if
  wire :_slots_1_io_out_uop_bp_debug_if
  wire :_slots_1_io_out_uop_bp_xcpt_if
  wire :_slots_1_io_out_uop_debug_fsrc, width: 2
  wire :_slots_1_io_out_uop_debug_tsrc, width: 2
  wire :_slots_1_io_uop_uopc, width: 7
  wire :_slots_1_io_uop_inst, width: 32
  wire :_slots_1_io_uop_debug_inst, width: 32
  wire :_slots_1_io_uop_is_rvc
  wire :_slots_1_io_uop_debug_pc, width: 40
  wire :_slots_1_io_uop_iq_type, width: 3
  wire :_slots_1_io_uop_fu_code, width: 10
  wire :_slots_1_io_uop_iw_state, width: 2
  wire :_slots_1_io_uop_is_br
  wire :_slots_1_io_uop_is_jalr
  wire :_slots_1_io_uop_is_jal
  wire :_slots_1_io_uop_is_sfb
  wire :_slots_1_io_uop_br_mask, width: 8
  wire :_slots_1_io_uop_br_tag, width: 3
  wire :_slots_1_io_uop_ftq_idx, width: 4
  wire :_slots_1_io_uop_edge_inst
  wire :_slots_1_io_uop_pc_lob, width: 6
  wire :_slots_1_io_uop_taken
  wire :_slots_1_io_uop_imm_packed, width: 20
  wire :_slots_1_io_uop_csr_addr, width: 12
  wire :_slots_1_io_uop_rob_idx, width: 5
  wire :_slots_1_io_uop_ldq_idx, width: 3
  wire :_slots_1_io_uop_stq_idx, width: 3
  wire :_slots_1_io_uop_rxq_idx, width: 2
  wire :_slots_1_io_uop_pdst, width: 6
  wire :_slots_1_io_uop_prs1, width: 6
  wire :_slots_1_io_uop_prs2, width: 6
  wire :_slots_1_io_uop_prs3, width: 6
  wire :_slots_1_io_uop_ppred, width: 4
  wire :_slots_1_io_uop_prs1_busy
  wire :_slots_1_io_uop_prs2_busy
  wire :_slots_1_io_uop_prs3_busy
  wire :_slots_1_io_uop_ppred_busy
  wire :_slots_1_io_uop_stale_pdst, width: 6
  wire :_slots_1_io_uop_exception
  wire :_slots_1_io_uop_exc_cause, width: 64
  wire :_slots_1_io_uop_bypassable
  wire :_slots_1_io_uop_mem_cmd, width: 5
  wire :_slots_1_io_uop_mem_size, width: 2
  wire :_slots_1_io_uop_mem_signed
  wire :_slots_1_io_uop_is_fence
  wire :_slots_1_io_uop_is_fencei
  wire :_slots_1_io_uop_is_amo
  wire :_slots_1_io_uop_uses_ldq
  wire :_slots_1_io_uop_uses_stq
  wire :_slots_1_io_uop_is_sys_pc2epc
  wire :_slots_1_io_uop_is_unique
  wire :_slots_1_io_uop_flush_on_commit
  wire :_slots_1_io_uop_ldst_is_rs1
  wire :_slots_1_io_uop_ldst, width: 6
  wire :_slots_1_io_uop_lrs1, width: 6
  wire :_slots_1_io_uop_lrs2, width: 6
  wire :_slots_1_io_uop_lrs3, width: 6
  wire :_slots_1_io_uop_ldst_val
  wire :_slots_1_io_uop_dst_rtype, width: 2
  wire :_slots_1_io_uop_lrs1_rtype, width: 2
  wire :_slots_1_io_uop_lrs2_rtype, width: 2
  wire :_slots_1_io_uop_frs3_en
  wire :_slots_1_io_uop_fp_val
  wire :_slots_1_io_uop_fp_single
  wire :_slots_1_io_uop_xcpt_pf_if
  wire :_slots_1_io_uop_xcpt_ae_if
  wire :_slots_1_io_uop_xcpt_ma_if
  wire :_slots_1_io_uop_bp_debug_if
  wire :_slots_1_io_uop_bp_xcpt_if
  wire :_slots_1_io_uop_debug_fsrc, width: 2
  wire :_slots_1_io_uop_debug_tsrc, width: 2
  wire :_slots_0_io_valid
  wire :_slots_0_io_will_be_valid
  wire :_slots_0_io_request
  wire :_slots_0_io_uop_uopc, width: 7
  wire :_slots_0_io_uop_inst, width: 32
  wire :_slots_0_io_uop_debug_inst, width: 32
  wire :_slots_0_io_uop_is_rvc
  wire :_slots_0_io_uop_debug_pc, width: 40
  wire :_slots_0_io_uop_iq_type, width: 3
  wire :_slots_0_io_uop_fu_code, width: 10
  wire :_slots_0_io_uop_iw_state, width: 2
  wire :_slots_0_io_uop_is_br
  wire :_slots_0_io_uop_is_jalr
  wire :_slots_0_io_uop_is_jal
  wire :_slots_0_io_uop_is_sfb
  wire :_slots_0_io_uop_br_mask, width: 8
  wire :_slots_0_io_uop_br_tag, width: 3
  wire :_slots_0_io_uop_ftq_idx, width: 4
  wire :_slots_0_io_uop_edge_inst
  wire :_slots_0_io_uop_pc_lob, width: 6
  wire :_slots_0_io_uop_taken
  wire :_slots_0_io_uop_imm_packed, width: 20
  wire :_slots_0_io_uop_csr_addr, width: 12
  wire :_slots_0_io_uop_rob_idx, width: 5
  wire :_slots_0_io_uop_ldq_idx, width: 3
  wire :_slots_0_io_uop_stq_idx, width: 3
  wire :_slots_0_io_uop_rxq_idx, width: 2
  wire :_slots_0_io_uop_pdst, width: 6
  wire :_slots_0_io_uop_prs1, width: 6
  wire :_slots_0_io_uop_prs2, width: 6
  wire :_slots_0_io_uop_prs3, width: 6
  wire :_slots_0_io_uop_ppred, width: 4
  wire :_slots_0_io_uop_prs1_busy
  wire :_slots_0_io_uop_prs2_busy
  wire :_slots_0_io_uop_prs3_busy
  wire :_slots_0_io_uop_ppred_busy
  wire :_slots_0_io_uop_stale_pdst, width: 6
  wire :_slots_0_io_uop_exception
  wire :_slots_0_io_uop_exc_cause, width: 64
  wire :_slots_0_io_uop_bypassable
  wire :_slots_0_io_uop_mem_cmd, width: 5
  wire :_slots_0_io_uop_mem_size, width: 2
  wire :_slots_0_io_uop_mem_signed
  wire :_slots_0_io_uop_is_fence
  wire :_slots_0_io_uop_is_fencei
  wire :_slots_0_io_uop_is_amo
  wire :_slots_0_io_uop_uses_ldq
  wire :_slots_0_io_uop_uses_stq
  wire :_slots_0_io_uop_is_sys_pc2epc
  wire :_slots_0_io_uop_is_unique
  wire :_slots_0_io_uop_flush_on_commit
  wire :_slots_0_io_uop_ldst_is_rs1
  wire :_slots_0_io_uop_ldst, width: 6
  wire :_slots_0_io_uop_lrs1, width: 6
  wire :_slots_0_io_uop_lrs2, width: 6
  wire :_slots_0_io_uop_lrs3, width: 6
  wire :_slots_0_io_uop_ldst_val
  wire :_slots_0_io_uop_dst_rtype, width: 2
  wire :_slots_0_io_uop_lrs1_rtype, width: 2
  wire :_slots_0_io_uop_lrs2_rtype, width: 2
  wire :_slots_0_io_uop_frs3_en
  wire :_slots_0_io_uop_fp_val
  wire :_slots_0_io_uop_fp_single
  wire :_slots_0_io_uop_xcpt_pf_if
  wire :_slots_0_io_uop_xcpt_ae_if
  wire :_slots_0_io_uop_xcpt_ma_if
  wire :_slots_0_io_uop_bp_debug_if
  wire :_slots_0_io_uop_bp_xcpt_if
  wire :_slots_0_io_uop_debug_fsrc, width: 2
  wire :_slots_0_io_uop_debug_tsrc, width: 2
  wire :_GEN
  wire :count, width: 4
  wire :_GEN_1
  wire :next_1
  wire :_GEN_2
  wire :next_2
  wire :_GEN_3
  wire :next_3
  wire :_GEN_4
  wire :next_4
  wire :_GEN_5
  wire :next_5
  wire :_GEN_6
  wire :next_6
  wire :_GEN_7
  wire :issue_slots_0_in_uop_valid
  wire :issue_slots_1_in_uop_valid
  wire :issue_slots_2_in_uop_valid
  wire :issue_slots_3_in_uop_valid
  wire :issue_slots_4_in_uop_valid
  wire :issue_slots_5_in_uop_valid
  wire :issue_slots_6_in_uop_valid
  wire :issue_slots_7_in_uop_valid
  wire :io_dis_uops_0_ready_REG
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
  wire :slots_0_io_clear
  wire :slots_1_io_clear
  wire :slots_7_io_in_uop_bits_iw_state, width: 2
  wire :slots_7_io_in_uop_bits_ppred, width: 4
  wire :slots_7_io_in_uop_bits_prs1_busy
  wire :slots_7_io_in_uop_bits_ppred_busy
  wire :slots_7_io_in_uop_bits_lrs1_rtype, width: 2

  instance :slots_0, IssueSlot
  port :clock => [:slots_0, :clock]
  port :reset => [:slots_0, :reset]
  port [:slots_0, :io_valid] => :_slots_0_io_valid
  port [:slots_0, :io_will_be_valid] => :_slots_0_io_will_be_valid
  port [:slots_0, :io_request] => :_slots_0_io_request
  port :issue_slots_0_grant => [:slots_0, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_0, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_0, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_0, :io_kill]
  port :slots_0_io_clear => [:slots_0, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_0, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_0, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_0, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_0, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_0_in_uop_valid => [:slots_0, :io_in_uop_valid]
  port :_slots_1_io_out_uop_uopc => [:slots_0, :io_in_uop_bits_uopc]
  port :_slots_1_io_out_uop_inst => [:slots_0, :io_in_uop_bits_inst]
  port :_slots_1_io_out_uop_debug_inst => [:slots_0, :io_in_uop_bits_debug_inst]
  port :_slots_1_io_out_uop_is_rvc => [:slots_0, :io_in_uop_bits_is_rvc]
  port :_slots_1_io_out_uop_debug_pc => [:slots_0, :io_in_uop_bits_debug_pc]
  port :_slots_1_io_out_uop_iq_type => [:slots_0, :io_in_uop_bits_iq_type]
  port :_slots_1_io_out_uop_fu_code => [:slots_0, :io_in_uop_bits_fu_code]
  port :_slots_1_io_out_uop_iw_state => [:slots_0, :io_in_uop_bits_iw_state]
  port :_slots_1_io_out_uop_is_br => [:slots_0, :io_in_uop_bits_is_br]
  port :_slots_1_io_out_uop_is_jalr => [:slots_0, :io_in_uop_bits_is_jalr]
  port :_slots_1_io_out_uop_is_jal => [:slots_0, :io_in_uop_bits_is_jal]
  port :_slots_1_io_out_uop_is_sfb => [:slots_0, :io_in_uop_bits_is_sfb]
  port :_slots_1_io_out_uop_br_mask => [:slots_0, :io_in_uop_bits_br_mask]
  port :_slots_1_io_out_uop_br_tag => [:slots_0, :io_in_uop_bits_br_tag]
  port :_slots_1_io_out_uop_ftq_idx => [:slots_0, :io_in_uop_bits_ftq_idx]
  port :_slots_1_io_out_uop_edge_inst => [:slots_0, :io_in_uop_bits_edge_inst]
  port :_slots_1_io_out_uop_pc_lob => [:slots_0, :io_in_uop_bits_pc_lob]
  port :_slots_1_io_out_uop_taken => [:slots_0, :io_in_uop_bits_taken]
  port :_slots_1_io_out_uop_imm_packed => [:slots_0, :io_in_uop_bits_imm_packed]
  port :_slots_1_io_out_uop_csr_addr => [:slots_0, :io_in_uop_bits_csr_addr]
  port :_slots_1_io_out_uop_rob_idx => [:slots_0, :io_in_uop_bits_rob_idx]
  port :_slots_1_io_out_uop_ldq_idx => [:slots_0, :io_in_uop_bits_ldq_idx]
  port :_slots_1_io_out_uop_stq_idx => [:slots_0, :io_in_uop_bits_stq_idx]
  port :_slots_1_io_out_uop_rxq_idx => [:slots_0, :io_in_uop_bits_rxq_idx]
  port :_slots_1_io_out_uop_pdst => [:slots_0, :io_in_uop_bits_pdst]
  port :_slots_1_io_out_uop_prs1 => [:slots_0, :io_in_uop_bits_prs1]
  port :_slots_1_io_out_uop_prs2 => [:slots_0, :io_in_uop_bits_prs2]
  port :_slots_1_io_out_uop_prs3 => [:slots_0, :io_in_uop_bits_prs3]
  port :_slots_1_io_out_uop_ppred => [:slots_0, :io_in_uop_bits_ppred]
  port :_slots_1_io_out_uop_prs1_busy => [:slots_0, :io_in_uop_bits_prs1_busy]
  port :_slots_1_io_out_uop_prs2_busy => [:slots_0, :io_in_uop_bits_prs2_busy]
  port :_slots_1_io_out_uop_prs3_busy => [:slots_0, :io_in_uop_bits_prs3_busy]
  port :_slots_1_io_out_uop_ppred_busy => [:slots_0, :io_in_uop_bits_ppred_busy]
  port :_slots_1_io_out_uop_stale_pdst => [:slots_0, :io_in_uop_bits_stale_pdst]
  port :_slots_1_io_out_uop_exception => [:slots_0, :io_in_uop_bits_exception]
  port :_slots_1_io_out_uop_exc_cause => [:slots_0, :io_in_uop_bits_exc_cause]
  port :_slots_1_io_out_uop_bypassable => [:slots_0, :io_in_uop_bits_bypassable]
  port :_slots_1_io_out_uop_mem_cmd => [:slots_0, :io_in_uop_bits_mem_cmd]
  port :_slots_1_io_out_uop_mem_size => [:slots_0, :io_in_uop_bits_mem_size]
  port :_slots_1_io_out_uop_mem_signed => [:slots_0, :io_in_uop_bits_mem_signed]
  port :_slots_1_io_out_uop_is_fence => [:slots_0, :io_in_uop_bits_is_fence]
  port :_slots_1_io_out_uop_is_fencei => [:slots_0, :io_in_uop_bits_is_fencei]
  port :_slots_1_io_out_uop_is_amo => [:slots_0, :io_in_uop_bits_is_amo]
  port :_slots_1_io_out_uop_uses_ldq => [:slots_0, :io_in_uop_bits_uses_ldq]
  port :_slots_1_io_out_uop_uses_stq => [:slots_0, :io_in_uop_bits_uses_stq]
  port :_slots_1_io_out_uop_is_sys_pc2epc => [:slots_0, :io_in_uop_bits_is_sys_pc2epc]
  port :_slots_1_io_out_uop_is_unique => [:slots_0, :io_in_uop_bits_is_unique]
  port :_slots_1_io_out_uop_flush_on_commit => [:slots_0, :io_in_uop_bits_flush_on_commit]
  port :_slots_1_io_out_uop_ldst_is_rs1 => [:slots_0, :io_in_uop_bits_ldst_is_rs1]
  port :_slots_1_io_out_uop_ldst => [:slots_0, :io_in_uop_bits_ldst]
  port :_slots_1_io_out_uop_lrs1 => [:slots_0, :io_in_uop_bits_lrs1]
  port :_slots_1_io_out_uop_lrs2 => [:slots_0, :io_in_uop_bits_lrs2]
  port :_slots_1_io_out_uop_lrs3 => [:slots_0, :io_in_uop_bits_lrs3]
  port :_slots_1_io_out_uop_ldst_val => [:slots_0, :io_in_uop_bits_ldst_val]
  port :_slots_1_io_out_uop_dst_rtype => [:slots_0, :io_in_uop_bits_dst_rtype]
  port :_slots_1_io_out_uop_lrs1_rtype => [:slots_0, :io_in_uop_bits_lrs1_rtype]
  port :_slots_1_io_out_uop_lrs2_rtype => [:slots_0, :io_in_uop_bits_lrs2_rtype]
  port :_slots_1_io_out_uop_frs3_en => [:slots_0, :io_in_uop_bits_frs3_en]
  port :_slots_1_io_out_uop_fp_val => [:slots_0, :io_in_uop_bits_fp_val]
  port :_slots_1_io_out_uop_fp_single => [:slots_0, :io_in_uop_bits_fp_single]
  port :_slots_1_io_out_uop_xcpt_pf_if => [:slots_0, :io_in_uop_bits_xcpt_pf_if]
  port :_slots_1_io_out_uop_xcpt_ae_if => [:slots_0, :io_in_uop_bits_xcpt_ae_if]
  port :_slots_1_io_out_uop_xcpt_ma_if => [:slots_0, :io_in_uop_bits_xcpt_ma_if]
  port :_slots_1_io_out_uop_bp_debug_if => [:slots_0, :io_in_uop_bits_bp_debug_if]
  port :_slots_1_io_out_uop_bp_xcpt_if => [:slots_0, :io_in_uop_bits_bp_xcpt_if]
  port :_slots_1_io_out_uop_debug_fsrc => [:slots_0, :io_in_uop_bits_debug_fsrc]
  port :_slots_1_io_out_uop_debug_tsrc => [:slots_0, :io_in_uop_bits_debug_tsrc]
  port [:slots_0, :io_uop_uopc] => :_slots_0_io_uop_uopc
  port [:slots_0, :io_uop_inst] => :_slots_0_io_uop_inst
  port [:slots_0, :io_uop_debug_inst] => :_slots_0_io_uop_debug_inst
  port [:slots_0, :io_uop_is_rvc] => :_slots_0_io_uop_is_rvc
  port [:slots_0, :io_uop_debug_pc] => :_slots_0_io_uop_debug_pc
  port [:slots_0, :io_uop_iq_type] => :_slots_0_io_uop_iq_type
  port [:slots_0, :io_uop_fu_code] => :_slots_0_io_uop_fu_code
  port [:slots_0, :io_uop_iw_state] => :_slots_0_io_uop_iw_state
  port [:slots_0, :io_uop_is_br] => :_slots_0_io_uop_is_br
  port [:slots_0, :io_uop_is_jalr] => :_slots_0_io_uop_is_jalr
  port [:slots_0, :io_uop_is_jal] => :_slots_0_io_uop_is_jal
  port [:slots_0, :io_uop_is_sfb] => :_slots_0_io_uop_is_sfb
  port [:slots_0, :io_uop_br_mask] => :_slots_0_io_uop_br_mask
  port [:slots_0, :io_uop_br_tag] => :_slots_0_io_uop_br_tag
  port [:slots_0, :io_uop_ftq_idx] => :_slots_0_io_uop_ftq_idx
  port [:slots_0, :io_uop_edge_inst] => :_slots_0_io_uop_edge_inst
  port [:slots_0, :io_uop_pc_lob] => :_slots_0_io_uop_pc_lob
  port [:slots_0, :io_uop_taken] => :_slots_0_io_uop_taken
  port [:slots_0, :io_uop_imm_packed] => :_slots_0_io_uop_imm_packed
  port [:slots_0, :io_uop_csr_addr] => :_slots_0_io_uop_csr_addr
  port [:slots_0, :io_uop_rob_idx] => :_slots_0_io_uop_rob_idx
  port [:slots_0, :io_uop_ldq_idx] => :_slots_0_io_uop_ldq_idx
  port [:slots_0, :io_uop_stq_idx] => :_slots_0_io_uop_stq_idx
  port [:slots_0, :io_uop_rxq_idx] => :_slots_0_io_uop_rxq_idx
  port [:slots_0, :io_uop_pdst] => :_slots_0_io_uop_pdst
  port [:slots_0, :io_uop_prs1] => :_slots_0_io_uop_prs1
  port [:slots_0, :io_uop_prs2] => :_slots_0_io_uop_prs2
  port [:slots_0, :io_uop_prs3] => :_slots_0_io_uop_prs3
  port [:slots_0, :io_uop_ppred] => :_slots_0_io_uop_ppred
  port [:slots_0, :io_uop_prs1_busy] => :_slots_0_io_uop_prs1_busy
  port [:slots_0, :io_uop_prs2_busy] => :_slots_0_io_uop_prs2_busy
  port [:slots_0, :io_uop_prs3_busy] => :_slots_0_io_uop_prs3_busy
  port [:slots_0, :io_uop_ppred_busy] => :_slots_0_io_uop_ppred_busy
  port [:slots_0, :io_uop_stale_pdst] => :_slots_0_io_uop_stale_pdst
  port [:slots_0, :io_uop_exception] => :_slots_0_io_uop_exception
  port [:slots_0, :io_uop_exc_cause] => :_slots_0_io_uop_exc_cause
  port [:slots_0, :io_uop_bypassable] => :_slots_0_io_uop_bypassable
  port [:slots_0, :io_uop_mem_cmd] => :_slots_0_io_uop_mem_cmd
  port [:slots_0, :io_uop_mem_size] => :_slots_0_io_uop_mem_size
  port [:slots_0, :io_uop_mem_signed] => :_slots_0_io_uop_mem_signed
  port [:slots_0, :io_uop_is_fence] => :_slots_0_io_uop_is_fence
  port [:slots_0, :io_uop_is_fencei] => :_slots_0_io_uop_is_fencei
  port [:slots_0, :io_uop_is_amo] => :_slots_0_io_uop_is_amo
  port [:slots_0, :io_uop_uses_ldq] => :_slots_0_io_uop_uses_ldq
  port [:slots_0, :io_uop_uses_stq] => :_slots_0_io_uop_uses_stq
  port [:slots_0, :io_uop_is_sys_pc2epc] => :_slots_0_io_uop_is_sys_pc2epc
  port [:slots_0, :io_uop_is_unique] => :_slots_0_io_uop_is_unique
  port [:slots_0, :io_uop_flush_on_commit] => :_slots_0_io_uop_flush_on_commit
  port [:slots_0, :io_uop_ldst_is_rs1] => :_slots_0_io_uop_ldst_is_rs1
  port [:slots_0, :io_uop_ldst] => :_slots_0_io_uop_ldst
  port [:slots_0, :io_uop_lrs1] => :_slots_0_io_uop_lrs1
  port [:slots_0, :io_uop_lrs2] => :_slots_0_io_uop_lrs2
  port [:slots_0, :io_uop_lrs3] => :_slots_0_io_uop_lrs3
  port [:slots_0, :io_uop_ldst_val] => :_slots_0_io_uop_ldst_val
  port [:slots_0, :io_uop_dst_rtype] => :_slots_0_io_uop_dst_rtype
  port [:slots_0, :io_uop_lrs1_rtype] => :_slots_0_io_uop_lrs1_rtype
  port [:slots_0, :io_uop_lrs2_rtype] => :_slots_0_io_uop_lrs2_rtype
  port [:slots_0, :io_uop_frs3_en] => :_slots_0_io_uop_frs3_en
  port [:slots_0, :io_uop_fp_val] => :_slots_0_io_uop_fp_val
  port [:slots_0, :io_uop_fp_single] => :_slots_0_io_uop_fp_single
  port [:slots_0, :io_uop_xcpt_pf_if] => :_slots_0_io_uop_xcpt_pf_if
  port [:slots_0, :io_uop_xcpt_ae_if] => :_slots_0_io_uop_xcpt_ae_if
  port [:slots_0, :io_uop_xcpt_ma_if] => :_slots_0_io_uop_xcpt_ma_if
  port [:slots_0, :io_uop_bp_debug_if] => :_slots_0_io_uop_bp_debug_if
  port [:slots_0, :io_uop_bp_xcpt_if] => :_slots_0_io_uop_bp_xcpt_if
  port [:slots_0, :io_uop_debug_fsrc] => :_slots_0_io_uop_debug_fsrc
  port [:slots_0, :io_uop_debug_tsrc] => :_slots_0_io_uop_debug_tsrc

  instance :slots_1, IssueSlot
  port :clock => [:slots_1, :clock]
  port :reset => [:slots_1, :reset]
  port [:slots_1, :io_valid] => :_slots_1_io_valid
  port [:slots_1, :io_will_be_valid] => :_slots_1_io_will_be_valid
  port [:slots_1, :io_request] => :_slots_1_io_request
  port :issue_slots_1_grant => [:slots_1, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_1, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_1, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_1, :io_kill]
  port :slots_1_io_clear => [:slots_1, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_1, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_1, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_1, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_1, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_1_in_uop_valid => [:slots_1, :io_in_uop_valid]
  port :_slots_2_io_out_uop_uopc => [:slots_1, :io_in_uop_bits_uopc]
  port :_slots_2_io_out_uop_inst => [:slots_1, :io_in_uop_bits_inst]
  port :_slots_2_io_out_uop_debug_inst => [:slots_1, :io_in_uop_bits_debug_inst]
  port :_slots_2_io_out_uop_is_rvc => [:slots_1, :io_in_uop_bits_is_rvc]
  port :_slots_2_io_out_uop_debug_pc => [:slots_1, :io_in_uop_bits_debug_pc]
  port :_slots_2_io_out_uop_iq_type => [:slots_1, :io_in_uop_bits_iq_type]
  port :_slots_2_io_out_uop_fu_code => [:slots_1, :io_in_uop_bits_fu_code]
  port :_slots_2_io_out_uop_iw_state => [:slots_1, :io_in_uop_bits_iw_state]
  port :_slots_2_io_out_uop_is_br => [:slots_1, :io_in_uop_bits_is_br]
  port :_slots_2_io_out_uop_is_jalr => [:slots_1, :io_in_uop_bits_is_jalr]
  port :_slots_2_io_out_uop_is_jal => [:slots_1, :io_in_uop_bits_is_jal]
  port :_slots_2_io_out_uop_is_sfb => [:slots_1, :io_in_uop_bits_is_sfb]
  port :_slots_2_io_out_uop_br_mask => [:slots_1, :io_in_uop_bits_br_mask]
  port :_slots_2_io_out_uop_br_tag => [:slots_1, :io_in_uop_bits_br_tag]
  port :_slots_2_io_out_uop_ftq_idx => [:slots_1, :io_in_uop_bits_ftq_idx]
  port :_slots_2_io_out_uop_edge_inst => [:slots_1, :io_in_uop_bits_edge_inst]
  port :_slots_2_io_out_uop_pc_lob => [:slots_1, :io_in_uop_bits_pc_lob]
  port :_slots_2_io_out_uop_taken => [:slots_1, :io_in_uop_bits_taken]
  port :_slots_2_io_out_uop_imm_packed => [:slots_1, :io_in_uop_bits_imm_packed]
  port :_slots_2_io_out_uop_csr_addr => [:slots_1, :io_in_uop_bits_csr_addr]
  port :_slots_2_io_out_uop_rob_idx => [:slots_1, :io_in_uop_bits_rob_idx]
  port :_slots_2_io_out_uop_ldq_idx => [:slots_1, :io_in_uop_bits_ldq_idx]
  port :_slots_2_io_out_uop_stq_idx => [:slots_1, :io_in_uop_bits_stq_idx]
  port :_slots_2_io_out_uop_rxq_idx => [:slots_1, :io_in_uop_bits_rxq_idx]
  port :_slots_2_io_out_uop_pdst => [:slots_1, :io_in_uop_bits_pdst]
  port :_slots_2_io_out_uop_prs1 => [:slots_1, :io_in_uop_bits_prs1]
  port :_slots_2_io_out_uop_prs2 => [:slots_1, :io_in_uop_bits_prs2]
  port :_slots_2_io_out_uop_prs3 => [:slots_1, :io_in_uop_bits_prs3]
  port :_slots_2_io_out_uop_ppred => [:slots_1, :io_in_uop_bits_ppred]
  port :_slots_2_io_out_uop_prs1_busy => [:slots_1, :io_in_uop_bits_prs1_busy]
  port :_slots_2_io_out_uop_prs2_busy => [:slots_1, :io_in_uop_bits_prs2_busy]
  port :_slots_2_io_out_uop_prs3_busy => [:slots_1, :io_in_uop_bits_prs3_busy]
  port :_slots_2_io_out_uop_ppred_busy => [:slots_1, :io_in_uop_bits_ppred_busy]
  port :_slots_2_io_out_uop_stale_pdst => [:slots_1, :io_in_uop_bits_stale_pdst]
  port :_slots_2_io_out_uop_exception => [:slots_1, :io_in_uop_bits_exception]
  port :_slots_2_io_out_uop_exc_cause => [:slots_1, :io_in_uop_bits_exc_cause]
  port :_slots_2_io_out_uop_bypassable => [:slots_1, :io_in_uop_bits_bypassable]
  port :_slots_2_io_out_uop_mem_cmd => [:slots_1, :io_in_uop_bits_mem_cmd]
  port :_slots_2_io_out_uop_mem_size => [:slots_1, :io_in_uop_bits_mem_size]
  port :_slots_2_io_out_uop_mem_signed => [:slots_1, :io_in_uop_bits_mem_signed]
  port :_slots_2_io_out_uop_is_fence => [:slots_1, :io_in_uop_bits_is_fence]
  port :_slots_2_io_out_uop_is_fencei => [:slots_1, :io_in_uop_bits_is_fencei]
  port :_slots_2_io_out_uop_is_amo => [:slots_1, :io_in_uop_bits_is_amo]
  port :_slots_2_io_out_uop_uses_ldq => [:slots_1, :io_in_uop_bits_uses_ldq]
  port :_slots_2_io_out_uop_uses_stq => [:slots_1, :io_in_uop_bits_uses_stq]
  port :_slots_2_io_out_uop_is_sys_pc2epc => [:slots_1, :io_in_uop_bits_is_sys_pc2epc]
  port :_slots_2_io_out_uop_is_unique => [:slots_1, :io_in_uop_bits_is_unique]
  port :_slots_2_io_out_uop_flush_on_commit => [:slots_1, :io_in_uop_bits_flush_on_commit]
  port :_slots_2_io_out_uop_ldst_is_rs1 => [:slots_1, :io_in_uop_bits_ldst_is_rs1]
  port :_slots_2_io_out_uop_ldst => [:slots_1, :io_in_uop_bits_ldst]
  port :_slots_2_io_out_uop_lrs1 => [:slots_1, :io_in_uop_bits_lrs1]
  port :_slots_2_io_out_uop_lrs2 => [:slots_1, :io_in_uop_bits_lrs2]
  port :_slots_2_io_out_uop_lrs3 => [:slots_1, :io_in_uop_bits_lrs3]
  port :_slots_2_io_out_uop_ldst_val => [:slots_1, :io_in_uop_bits_ldst_val]
  port :_slots_2_io_out_uop_dst_rtype => [:slots_1, :io_in_uop_bits_dst_rtype]
  port :_slots_2_io_out_uop_lrs1_rtype => [:slots_1, :io_in_uop_bits_lrs1_rtype]
  port :_slots_2_io_out_uop_lrs2_rtype => [:slots_1, :io_in_uop_bits_lrs2_rtype]
  port :_slots_2_io_out_uop_frs3_en => [:slots_1, :io_in_uop_bits_frs3_en]
  port :_slots_2_io_out_uop_fp_val => [:slots_1, :io_in_uop_bits_fp_val]
  port :_slots_2_io_out_uop_fp_single => [:slots_1, :io_in_uop_bits_fp_single]
  port :_slots_2_io_out_uop_xcpt_pf_if => [:slots_1, :io_in_uop_bits_xcpt_pf_if]
  port :_slots_2_io_out_uop_xcpt_ae_if => [:slots_1, :io_in_uop_bits_xcpt_ae_if]
  port :_slots_2_io_out_uop_xcpt_ma_if => [:slots_1, :io_in_uop_bits_xcpt_ma_if]
  port :_slots_2_io_out_uop_bp_debug_if => [:slots_1, :io_in_uop_bits_bp_debug_if]
  port :_slots_2_io_out_uop_bp_xcpt_if => [:slots_1, :io_in_uop_bits_bp_xcpt_if]
  port :_slots_2_io_out_uop_debug_fsrc => [:slots_1, :io_in_uop_bits_debug_fsrc]
  port :_slots_2_io_out_uop_debug_tsrc => [:slots_1, :io_in_uop_bits_debug_tsrc]
  port [:slots_1, :io_out_uop_uopc] => :_slots_1_io_out_uop_uopc
  port [:slots_1, :io_out_uop_inst] => :_slots_1_io_out_uop_inst
  port [:slots_1, :io_out_uop_debug_inst] => :_slots_1_io_out_uop_debug_inst
  port [:slots_1, :io_out_uop_is_rvc] => :_slots_1_io_out_uop_is_rvc
  port [:slots_1, :io_out_uop_debug_pc] => :_slots_1_io_out_uop_debug_pc
  port [:slots_1, :io_out_uop_iq_type] => :_slots_1_io_out_uop_iq_type
  port [:slots_1, :io_out_uop_fu_code] => :_slots_1_io_out_uop_fu_code
  port [:slots_1, :io_out_uop_iw_state] => :_slots_1_io_out_uop_iw_state
  port [:slots_1, :io_out_uop_is_br] => :_slots_1_io_out_uop_is_br
  port [:slots_1, :io_out_uop_is_jalr] => :_slots_1_io_out_uop_is_jalr
  port [:slots_1, :io_out_uop_is_jal] => :_slots_1_io_out_uop_is_jal
  port [:slots_1, :io_out_uop_is_sfb] => :_slots_1_io_out_uop_is_sfb
  port [:slots_1, :io_out_uop_br_mask] => :_slots_1_io_out_uop_br_mask
  port [:slots_1, :io_out_uop_br_tag] => :_slots_1_io_out_uop_br_tag
  port [:slots_1, :io_out_uop_ftq_idx] => :_slots_1_io_out_uop_ftq_idx
  port [:slots_1, :io_out_uop_edge_inst] => :_slots_1_io_out_uop_edge_inst
  port [:slots_1, :io_out_uop_pc_lob] => :_slots_1_io_out_uop_pc_lob
  port [:slots_1, :io_out_uop_taken] => :_slots_1_io_out_uop_taken
  port [:slots_1, :io_out_uop_imm_packed] => :_slots_1_io_out_uop_imm_packed
  port [:slots_1, :io_out_uop_csr_addr] => :_slots_1_io_out_uop_csr_addr
  port [:slots_1, :io_out_uop_rob_idx] => :_slots_1_io_out_uop_rob_idx
  port [:slots_1, :io_out_uop_ldq_idx] => :_slots_1_io_out_uop_ldq_idx
  port [:slots_1, :io_out_uop_stq_idx] => :_slots_1_io_out_uop_stq_idx
  port [:slots_1, :io_out_uop_rxq_idx] => :_slots_1_io_out_uop_rxq_idx
  port [:slots_1, :io_out_uop_pdst] => :_slots_1_io_out_uop_pdst
  port [:slots_1, :io_out_uop_prs1] => :_slots_1_io_out_uop_prs1
  port [:slots_1, :io_out_uop_prs2] => :_slots_1_io_out_uop_prs2
  port [:slots_1, :io_out_uop_prs3] => :_slots_1_io_out_uop_prs3
  port [:slots_1, :io_out_uop_ppred] => :_slots_1_io_out_uop_ppred
  port [:slots_1, :io_out_uop_prs1_busy] => :_slots_1_io_out_uop_prs1_busy
  port [:slots_1, :io_out_uop_prs2_busy] => :_slots_1_io_out_uop_prs2_busy
  port [:slots_1, :io_out_uop_prs3_busy] => :_slots_1_io_out_uop_prs3_busy
  port [:slots_1, :io_out_uop_ppred_busy] => :_slots_1_io_out_uop_ppred_busy
  port [:slots_1, :io_out_uop_stale_pdst] => :_slots_1_io_out_uop_stale_pdst
  port [:slots_1, :io_out_uop_exception] => :_slots_1_io_out_uop_exception
  port [:slots_1, :io_out_uop_exc_cause] => :_slots_1_io_out_uop_exc_cause
  port [:slots_1, :io_out_uop_bypassable] => :_slots_1_io_out_uop_bypassable
  port [:slots_1, :io_out_uop_mem_cmd] => :_slots_1_io_out_uop_mem_cmd
  port [:slots_1, :io_out_uop_mem_size] => :_slots_1_io_out_uop_mem_size
  port [:slots_1, :io_out_uop_mem_signed] => :_slots_1_io_out_uop_mem_signed
  port [:slots_1, :io_out_uop_is_fence] => :_slots_1_io_out_uop_is_fence
  port [:slots_1, :io_out_uop_is_fencei] => :_slots_1_io_out_uop_is_fencei
  port [:slots_1, :io_out_uop_is_amo] => :_slots_1_io_out_uop_is_amo
  port [:slots_1, :io_out_uop_uses_ldq] => :_slots_1_io_out_uop_uses_ldq
  port [:slots_1, :io_out_uop_uses_stq] => :_slots_1_io_out_uop_uses_stq
  port [:slots_1, :io_out_uop_is_sys_pc2epc] => :_slots_1_io_out_uop_is_sys_pc2epc
  port [:slots_1, :io_out_uop_is_unique] => :_slots_1_io_out_uop_is_unique
  port [:slots_1, :io_out_uop_flush_on_commit] => :_slots_1_io_out_uop_flush_on_commit
  port [:slots_1, :io_out_uop_ldst_is_rs1] => :_slots_1_io_out_uop_ldst_is_rs1
  port [:slots_1, :io_out_uop_ldst] => :_slots_1_io_out_uop_ldst
  port [:slots_1, :io_out_uop_lrs1] => :_slots_1_io_out_uop_lrs1
  port [:slots_1, :io_out_uop_lrs2] => :_slots_1_io_out_uop_lrs2
  port [:slots_1, :io_out_uop_lrs3] => :_slots_1_io_out_uop_lrs3
  port [:slots_1, :io_out_uop_ldst_val] => :_slots_1_io_out_uop_ldst_val
  port [:slots_1, :io_out_uop_dst_rtype] => :_slots_1_io_out_uop_dst_rtype
  port [:slots_1, :io_out_uop_lrs1_rtype] => :_slots_1_io_out_uop_lrs1_rtype
  port [:slots_1, :io_out_uop_lrs2_rtype] => :_slots_1_io_out_uop_lrs2_rtype
  port [:slots_1, :io_out_uop_frs3_en] => :_slots_1_io_out_uop_frs3_en
  port [:slots_1, :io_out_uop_fp_val] => :_slots_1_io_out_uop_fp_val
  port [:slots_1, :io_out_uop_fp_single] => :_slots_1_io_out_uop_fp_single
  port [:slots_1, :io_out_uop_xcpt_pf_if] => :_slots_1_io_out_uop_xcpt_pf_if
  port [:slots_1, :io_out_uop_xcpt_ae_if] => :_slots_1_io_out_uop_xcpt_ae_if
  port [:slots_1, :io_out_uop_xcpt_ma_if] => :_slots_1_io_out_uop_xcpt_ma_if
  port [:slots_1, :io_out_uop_bp_debug_if] => :_slots_1_io_out_uop_bp_debug_if
  port [:slots_1, :io_out_uop_bp_xcpt_if] => :_slots_1_io_out_uop_bp_xcpt_if
  port [:slots_1, :io_out_uop_debug_fsrc] => :_slots_1_io_out_uop_debug_fsrc
  port [:slots_1, :io_out_uop_debug_tsrc] => :_slots_1_io_out_uop_debug_tsrc
  port [:slots_1, :io_uop_uopc] => :_slots_1_io_uop_uopc
  port [:slots_1, :io_uop_inst] => :_slots_1_io_uop_inst
  port [:slots_1, :io_uop_debug_inst] => :_slots_1_io_uop_debug_inst
  port [:slots_1, :io_uop_is_rvc] => :_slots_1_io_uop_is_rvc
  port [:slots_1, :io_uop_debug_pc] => :_slots_1_io_uop_debug_pc
  port [:slots_1, :io_uop_iq_type] => :_slots_1_io_uop_iq_type
  port [:slots_1, :io_uop_fu_code] => :_slots_1_io_uop_fu_code
  port [:slots_1, :io_uop_iw_state] => :_slots_1_io_uop_iw_state
  port [:slots_1, :io_uop_is_br] => :_slots_1_io_uop_is_br
  port [:slots_1, :io_uop_is_jalr] => :_slots_1_io_uop_is_jalr
  port [:slots_1, :io_uop_is_jal] => :_slots_1_io_uop_is_jal
  port [:slots_1, :io_uop_is_sfb] => :_slots_1_io_uop_is_sfb
  port [:slots_1, :io_uop_br_mask] => :_slots_1_io_uop_br_mask
  port [:slots_1, :io_uop_br_tag] => :_slots_1_io_uop_br_tag
  port [:slots_1, :io_uop_ftq_idx] => :_slots_1_io_uop_ftq_idx
  port [:slots_1, :io_uop_edge_inst] => :_slots_1_io_uop_edge_inst
  port [:slots_1, :io_uop_pc_lob] => :_slots_1_io_uop_pc_lob
  port [:slots_1, :io_uop_taken] => :_slots_1_io_uop_taken
  port [:slots_1, :io_uop_imm_packed] => :_slots_1_io_uop_imm_packed
  port [:slots_1, :io_uop_csr_addr] => :_slots_1_io_uop_csr_addr
  port [:slots_1, :io_uop_rob_idx] => :_slots_1_io_uop_rob_idx
  port [:slots_1, :io_uop_ldq_idx] => :_slots_1_io_uop_ldq_idx
  port [:slots_1, :io_uop_stq_idx] => :_slots_1_io_uop_stq_idx
  port [:slots_1, :io_uop_rxq_idx] => :_slots_1_io_uop_rxq_idx
  port [:slots_1, :io_uop_pdst] => :_slots_1_io_uop_pdst
  port [:slots_1, :io_uop_prs1] => :_slots_1_io_uop_prs1
  port [:slots_1, :io_uop_prs2] => :_slots_1_io_uop_prs2
  port [:slots_1, :io_uop_prs3] => :_slots_1_io_uop_prs3
  port [:slots_1, :io_uop_ppred] => :_slots_1_io_uop_ppred
  port [:slots_1, :io_uop_prs1_busy] => :_slots_1_io_uop_prs1_busy
  port [:slots_1, :io_uop_prs2_busy] => :_slots_1_io_uop_prs2_busy
  port [:slots_1, :io_uop_prs3_busy] => :_slots_1_io_uop_prs3_busy
  port [:slots_1, :io_uop_ppred_busy] => :_slots_1_io_uop_ppred_busy
  port [:slots_1, :io_uop_stale_pdst] => :_slots_1_io_uop_stale_pdst
  port [:slots_1, :io_uop_exception] => :_slots_1_io_uop_exception
  port [:slots_1, :io_uop_exc_cause] => :_slots_1_io_uop_exc_cause
  port [:slots_1, :io_uop_bypassable] => :_slots_1_io_uop_bypassable
  port [:slots_1, :io_uop_mem_cmd] => :_slots_1_io_uop_mem_cmd
  port [:slots_1, :io_uop_mem_size] => :_slots_1_io_uop_mem_size
  port [:slots_1, :io_uop_mem_signed] => :_slots_1_io_uop_mem_signed
  port [:slots_1, :io_uop_is_fence] => :_slots_1_io_uop_is_fence
  port [:slots_1, :io_uop_is_fencei] => :_slots_1_io_uop_is_fencei
  port [:slots_1, :io_uop_is_amo] => :_slots_1_io_uop_is_amo
  port [:slots_1, :io_uop_uses_ldq] => :_slots_1_io_uop_uses_ldq
  port [:slots_1, :io_uop_uses_stq] => :_slots_1_io_uop_uses_stq
  port [:slots_1, :io_uop_is_sys_pc2epc] => :_slots_1_io_uop_is_sys_pc2epc
  port [:slots_1, :io_uop_is_unique] => :_slots_1_io_uop_is_unique
  port [:slots_1, :io_uop_flush_on_commit] => :_slots_1_io_uop_flush_on_commit
  port [:slots_1, :io_uop_ldst_is_rs1] => :_slots_1_io_uop_ldst_is_rs1
  port [:slots_1, :io_uop_ldst] => :_slots_1_io_uop_ldst
  port [:slots_1, :io_uop_lrs1] => :_slots_1_io_uop_lrs1
  port [:slots_1, :io_uop_lrs2] => :_slots_1_io_uop_lrs2
  port [:slots_1, :io_uop_lrs3] => :_slots_1_io_uop_lrs3
  port [:slots_1, :io_uop_ldst_val] => :_slots_1_io_uop_ldst_val
  port [:slots_1, :io_uop_dst_rtype] => :_slots_1_io_uop_dst_rtype
  port [:slots_1, :io_uop_lrs1_rtype] => :_slots_1_io_uop_lrs1_rtype
  port [:slots_1, :io_uop_lrs2_rtype] => :_slots_1_io_uop_lrs2_rtype
  port [:slots_1, :io_uop_frs3_en] => :_slots_1_io_uop_frs3_en
  port [:slots_1, :io_uop_fp_val] => :_slots_1_io_uop_fp_val
  port [:slots_1, :io_uop_fp_single] => :_slots_1_io_uop_fp_single
  port [:slots_1, :io_uop_xcpt_pf_if] => :_slots_1_io_uop_xcpt_pf_if
  port [:slots_1, :io_uop_xcpt_ae_if] => :_slots_1_io_uop_xcpt_ae_if
  port [:slots_1, :io_uop_xcpt_ma_if] => :_slots_1_io_uop_xcpt_ma_if
  port [:slots_1, :io_uop_bp_debug_if] => :_slots_1_io_uop_bp_debug_if
  port [:slots_1, :io_uop_bp_xcpt_if] => :_slots_1_io_uop_bp_xcpt_if
  port [:slots_1, :io_uop_debug_fsrc] => :_slots_1_io_uop_debug_fsrc
  port [:slots_1, :io_uop_debug_tsrc] => :_slots_1_io_uop_debug_tsrc

  instance :slots_2, IssueSlot
  port :clock => [:slots_2, :clock]
  port :reset => [:slots_2, :reset]
  port [:slots_2, :io_valid] => :_slots_2_io_valid
  port [:slots_2, :io_will_be_valid] => :_slots_2_io_will_be_valid
  port [:slots_2, :io_request] => :_slots_2_io_request
  port :issue_slots_2_grant => [:slots_2, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_2, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_2, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_2, :io_kill]
  port :next_1 => [:slots_2, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_2, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_2, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_2, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_2, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_2_in_uop_valid => [:slots_2, :io_in_uop_valid]
  port :_slots_3_io_out_uop_uopc => [:slots_2, :io_in_uop_bits_uopc]
  port :_slots_3_io_out_uop_inst => [:slots_2, :io_in_uop_bits_inst]
  port :_slots_3_io_out_uop_debug_inst => [:slots_2, :io_in_uop_bits_debug_inst]
  port :_slots_3_io_out_uop_is_rvc => [:slots_2, :io_in_uop_bits_is_rvc]
  port :_slots_3_io_out_uop_debug_pc => [:slots_2, :io_in_uop_bits_debug_pc]
  port :_slots_3_io_out_uop_iq_type => [:slots_2, :io_in_uop_bits_iq_type]
  port :_slots_3_io_out_uop_fu_code => [:slots_2, :io_in_uop_bits_fu_code]
  port :_slots_3_io_out_uop_iw_state => [:slots_2, :io_in_uop_bits_iw_state]
  port :_slots_3_io_out_uop_is_br => [:slots_2, :io_in_uop_bits_is_br]
  port :_slots_3_io_out_uop_is_jalr => [:slots_2, :io_in_uop_bits_is_jalr]
  port :_slots_3_io_out_uop_is_jal => [:slots_2, :io_in_uop_bits_is_jal]
  port :_slots_3_io_out_uop_is_sfb => [:slots_2, :io_in_uop_bits_is_sfb]
  port :_slots_3_io_out_uop_br_mask => [:slots_2, :io_in_uop_bits_br_mask]
  port :_slots_3_io_out_uop_br_tag => [:slots_2, :io_in_uop_bits_br_tag]
  port :_slots_3_io_out_uop_ftq_idx => [:slots_2, :io_in_uop_bits_ftq_idx]
  port :_slots_3_io_out_uop_edge_inst => [:slots_2, :io_in_uop_bits_edge_inst]
  port :_slots_3_io_out_uop_pc_lob => [:slots_2, :io_in_uop_bits_pc_lob]
  port :_slots_3_io_out_uop_taken => [:slots_2, :io_in_uop_bits_taken]
  port :_slots_3_io_out_uop_imm_packed => [:slots_2, :io_in_uop_bits_imm_packed]
  port :_slots_3_io_out_uop_csr_addr => [:slots_2, :io_in_uop_bits_csr_addr]
  port :_slots_3_io_out_uop_rob_idx => [:slots_2, :io_in_uop_bits_rob_idx]
  port :_slots_3_io_out_uop_ldq_idx => [:slots_2, :io_in_uop_bits_ldq_idx]
  port :_slots_3_io_out_uop_stq_idx => [:slots_2, :io_in_uop_bits_stq_idx]
  port :_slots_3_io_out_uop_rxq_idx => [:slots_2, :io_in_uop_bits_rxq_idx]
  port :_slots_3_io_out_uop_pdst => [:slots_2, :io_in_uop_bits_pdst]
  port :_slots_3_io_out_uop_prs1 => [:slots_2, :io_in_uop_bits_prs1]
  port :_slots_3_io_out_uop_prs2 => [:slots_2, :io_in_uop_bits_prs2]
  port :_slots_3_io_out_uop_prs3 => [:slots_2, :io_in_uop_bits_prs3]
  port :_slots_3_io_out_uop_ppred => [:slots_2, :io_in_uop_bits_ppred]
  port :_slots_3_io_out_uop_prs1_busy => [:slots_2, :io_in_uop_bits_prs1_busy]
  port :_slots_3_io_out_uop_prs2_busy => [:slots_2, :io_in_uop_bits_prs2_busy]
  port :_slots_3_io_out_uop_prs3_busy => [:slots_2, :io_in_uop_bits_prs3_busy]
  port :_slots_3_io_out_uop_ppred_busy => [:slots_2, :io_in_uop_bits_ppred_busy]
  port :_slots_3_io_out_uop_stale_pdst => [:slots_2, :io_in_uop_bits_stale_pdst]
  port :_slots_3_io_out_uop_exception => [:slots_2, :io_in_uop_bits_exception]
  port :_slots_3_io_out_uop_exc_cause => [:slots_2, :io_in_uop_bits_exc_cause]
  port :_slots_3_io_out_uop_bypassable => [:slots_2, :io_in_uop_bits_bypassable]
  port :_slots_3_io_out_uop_mem_cmd => [:slots_2, :io_in_uop_bits_mem_cmd]
  port :_slots_3_io_out_uop_mem_size => [:slots_2, :io_in_uop_bits_mem_size]
  port :_slots_3_io_out_uop_mem_signed => [:slots_2, :io_in_uop_bits_mem_signed]
  port :_slots_3_io_out_uop_is_fence => [:slots_2, :io_in_uop_bits_is_fence]
  port :_slots_3_io_out_uop_is_fencei => [:slots_2, :io_in_uop_bits_is_fencei]
  port :_slots_3_io_out_uop_is_amo => [:slots_2, :io_in_uop_bits_is_amo]
  port :_slots_3_io_out_uop_uses_ldq => [:slots_2, :io_in_uop_bits_uses_ldq]
  port :_slots_3_io_out_uop_uses_stq => [:slots_2, :io_in_uop_bits_uses_stq]
  port :_slots_3_io_out_uop_is_sys_pc2epc => [:slots_2, :io_in_uop_bits_is_sys_pc2epc]
  port :_slots_3_io_out_uop_is_unique => [:slots_2, :io_in_uop_bits_is_unique]
  port :_slots_3_io_out_uop_flush_on_commit => [:slots_2, :io_in_uop_bits_flush_on_commit]
  port :_slots_3_io_out_uop_ldst_is_rs1 => [:slots_2, :io_in_uop_bits_ldst_is_rs1]
  port :_slots_3_io_out_uop_ldst => [:slots_2, :io_in_uop_bits_ldst]
  port :_slots_3_io_out_uop_lrs1 => [:slots_2, :io_in_uop_bits_lrs1]
  port :_slots_3_io_out_uop_lrs2 => [:slots_2, :io_in_uop_bits_lrs2]
  port :_slots_3_io_out_uop_lrs3 => [:slots_2, :io_in_uop_bits_lrs3]
  port :_slots_3_io_out_uop_ldst_val => [:slots_2, :io_in_uop_bits_ldst_val]
  port :_slots_3_io_out_uop_dst_rtype => [:slots_2, :io_in_uop_bits_dst_rtype]
  port :_slots_3_io_out_uop_lrs1_rtype => [:slots_2, :io_in_uop_bits_lrs1_rtype]
  port :_slots_3_io_out_uop_lrs2_rtype => [:slots_2, :io_in_uop_bits_lrs2_rtype]
  port :_slots_3_io_out_uop_frs3_en => [:slots_2, :io_in_uop_bits_frs3_en]
  port :_slots_3_io_out_uop_fp_val => [:slots_2, :io_in_uop_bits_fp_val]
  port :_slots_3_io_out_uop_fp_single => [:slots_2, :io_in_uop_bits_fp_single]
  port :_slots_3_io_out_uop_xcpt_pf_if => [:slots_2, :io_in_uop_bits_xcpt_pf_if]
  port :_slots_3_io_out_uop_xcpt_ae_if => [:slots_2, :io_in_uop_bits_xcpt_ae_if]
  port :_slots_3_io_out_uop_xcpt_ma_if => [:slots_2, :io_in_uop_bits_xcpt_ma_if]
  port :_slots_3_io_out_uop_bp_debug_if => [:slots_2, :io_in_uop_bits_bp_debug_if]
  port :_slots_3_io_out_uop_bp_xcpt_if => [:slots_2, :io_in_uop_bits_bp_xcpt_if]
  port :_slots_3_io_out_uop_debug_fsrc => [:slots_2, :io_in_uop_bits_debug_fsrc]
  port :_slots_3_io_out_uop_debug_tsrc => [:slots_2, :io_in_uop_bits_debug_tsrc]
  port [:slots_2, :io_out_uop_uopc] => :_slots_2_io_out_uop_uopc
  port [:slots_2, :io_out_uop_inst] => :_slots_2_io_out_uop_inst
  port [:slots_2, :io_out_uop_debug_inst] => :_slots_2_io_out_uop_debug_inst
  port [:slots_2, :io_out_uop_is_rvc] => :_slots_2_io_out_uop_is_rvc
  port [:slots_2, :io_out_uop_debug_pc] => :_slots_2_io_out_uop_debug_pc
  port [:slots_2, :io_out_uop_iq_type] => :_slots_2_io_out_uop_iq_type
  port [:slots_2, :io_out_uop_fu_code] => :_slots_2_io_out_uop_fu_code
  port [:slots_2, :io_out_uop_iw_state] => :_slots_2_io_out_uop_iw_state
  port [:slots_2, :io_out_uop_is_br] => :_slots_2_io_out_uop_is_br
  port [:slots_2, :io_out_uop_is_jalr] => :_slots_2_io_out_uop_is_jalr
  port [:slots_2, :io_out_uop_is_jal] => :_slots_2_io_out_uop_is_jal
  port [:slots_2, :io_out_uop_is_sfb] => :_slots_2_io_out_uop_is_sfb
  port [:slots_2, :io_out_uop_br_mask] => :_slots_2_io_out_uop_br_mask
  port [:slots_2, :io_out_uop_br_tag] => :_slots_2_io_out_uop_br_tag
  port [:slots_2, :io_out_uop_ftq_idx] => :_slots_2_io_out_uop_ftq_idx
  port [:slots_2, :io_out_uop_edge_inst] => :_slots_2_io_out_uop_edge_inst
  port [:slots_2, :io_out_uop_pc_lob] => :_slots_2_io_out_uop_pc_lob
  port [:slots_2, :io_out_uop_taken] => :_slots_2_io_out_uop_taken
  port [:slots_2, :io_out_uop_imm_packed] => :_slots_2_io_out_uop_imm_packed
  port [:slots_2, :io_out_uop_csr_addr] => :_slots_2_io_out_uop_csr_addr
  port [:slots_2, :io_out_uop_rob_idx] => :_slots_2_io_out_uop_rob_idx
  port [:slots_2, :io_out_uop_ldq_idx] => :_slots_2_io_out_uop_ldq_idx
  port [:slots_2, :io_out_uop_stq_idx] => :_slots_2_io_out_uop_stq_idx
  port [:slots_2, :io_out_uop_rxq_idx] => :_slots_2_io_out_uop_rxq_idx
  port [:slots_2, :io_out_uop_pdst] => :_slots_2_io_out_uop_pdst
  port [:slots_2, :io_out_uop_prs1] => :_slots_2_io_out_uop_prs1
  port [:slots_2, :io_out_uop_prs2] => :_slots_2_io_out_uop_prs2
  port [:slots_2, :io_out_uop_prs3] => :_slots_2_io_out_uop_prs3
  port [:slots_2, :io_out_uop_ppred] => :_slots_2_io_out_uop_ppred
  port [:slots_2, :io_out_uop_prs1_busy] => :_slots_2_io_out_uop_prs1_busy
  port [:slots_2, :io_out_uop_prs2_busy] => :_slots_2_io_out_uop_prs2_busy
  port [:slots_2, :io_out_uop_prs3_busy] => :_slots_2_io_out_uop_prs3_busy
  port [:slots_2, :io_out_uop_ppred_busy] => :_slots_2_io_out_uop_ppred_busy
  port [:slots_2, :io_out_uop_stale_pdst] => :_slots_2_io_out_uop_stale_pdst
  port [:slots_2, :io_out_uop_exception] => :_slots_2_io_out_uop_exception
  port [:slots_2, :io_out_uop_exc_cause] => :_slots_2_io_out_uop_exc_cause
  port [:slots_2, :io_out_uop_bypassable] => :_slots_2_io_out_uop_bypassable
  port [:slots_2, :io_out_uop_mem_cmd] => :_slots_2_io_out_uop_mem_cmd
  port [:slots_2, :io_out_uop_mem_size] => :_slots_2_io_out_uop_mem_size
  port [:slots_2, :io_out_uop_mem_signed] => :_slots_2_io_out_uop_mem_signed
  port [:slots_2, :io_out_uop_is_fence] => :_slots_2_io_out_uop_is_fence
  port [:slots_2, :io_out_uop_is_fencei] => :_slots_2_io_out_uop_is_fencei
  port [:slots_2, :io_out_uop_is_amo] => :_slots_2_io_out_uop_is_amo
  port [:slots_2, :io_out_uop_uses_ldq] => :_slots_2_io_out_uop_uses_ldq
  port [:slots_2, :io_out_uop_uses_stq] => :_slots_2_io_out_uop_uses_stq
  port [:slots_2, :io_out_uop_is_sys_pc2epc] => :_slots_2_io_out_uop_is_sys_pc2epc
  port [:slots_2, :io_out_uop_is_unique] => :_slots_2_io_out_uop_is_unique
  port [:slots_2, :io_out_uop_flush_on_commit] => :_slots_2_io_out_uop_flush_on_commit
  port [:slots_2, :io_out_uop_ldst_is_rs1] => :_slots_2_io_out_uop_ldst_is_rs1
  port [:slots_2, :io_out_uop_ldst] => :_slots_2_io_out_uop_ldst
  port [:slots_2, :io_out_uop_lrs1] => :_slots_2_io_out_uop_lrs1
  port [:slots_2, :io_out_uop_lrs2] => :_slots_2_io_out_uop_lrs2
  port [:slots_2, :io_out_uop_lrs3] => :_slots_2_io_out_uop_lrs3
  port [:slots_2, :io_out_uop_ldst_val] => :_slots_2_io_out_uop_ldst_val
  port [:slots_2, :io_out_uop_dst_rtype] => :_slots_2_io_out_uop_dst_rtype
  port [:slots_2, :io_out_uop_lrs1_rtype] => :_slots_2_io_out_uop_lrs1_rtype
  port [:slots_2, :io_out_uop_lrs2_rtype] => :_slots_2_io_out_uop_lrs2_rtype
  port [:slots_2, :io_out_uop_frs3_en] => :_slots_2_io_out_uop_frs3_en
  port [:slots_2, :io_out_uop_fp_val] => :_slots_2_io_out_uop_fp_val
  port [:slots_2, :io_out_uop_fp_single] => :_slots_2_io_out_uop_fp_single
  port [:slots_2, :io_out_uop_xcpt_pf_if] => :_slots_2_io_out_uop_xcpt_pf_if
  port [:slots_2, :io_out_uop_xcpt_ae_if] => :_slots_2_io_out_uop_xcpt_ae_if
  port [:slots_2, :io_out_uop_xcpt_ma_if] => :_slots_2_io_out_uop_xcpt_ma_if
  port [:slots_2, :io_out_uop_bp_debug_if] => :_slots_2_io_out_uop_bp_debug_if
  port [:slots_2, :io_out_uop_bp_xcpt_if] => :_slots_2_io_out_uop_bp_xcpt_if
  port [:slots_2, :io_out_uop_debug_fsrc] => :_slots_2_io_out_uop_debug_fsrc
  port [:slots_2, :io_out_uop_debug_tsrc] => :_slots_2_io_out_uop_debug_tsrc
  port [:slots_2, :io_uop_uopc] => :_slots_2_io_uop_uopc
  port [:slots_2, :io_uop_inst] => :_slots_2_io_uop_inst
  port [:slots_2, :io_uop_debug_inst] => :_slots_2_io_uop_debug_inst
  port [:slots_2, :io_uop_is_rvc] => :_slots_2_io_uop_is_rvc
  port [:slots_2, :io_uop_debug_pc] => :_slots_2_io_uop_debug_pc
  port [:slots_2, :io_uop_iq_type] => :_slots_2_io_uop_iq_type
  port [:slots_2, :io_uop_fu_code] => :_slots_2_io_uop_fu_code
  port [:slots_2, :io_uop_iw_state] => :_slots_2_io_uop_iw_state
  port [:slots_2, :io_uop_is_br] => :_slots_2_io_uop_is_br
  port [:slots_2, :io_uop_is_jalr] => :_slots_2_io_uop_is_jalr
  port [:slots_2, :io_uop_is_jal] => :_slots_2_io_uop_is_jal
  port [:slots_2, :io_uop_is_sfb] => :_slots_2_io_uop_is_sfb
  port [:slots_2, :io_uop_br_mask] => :_slots_2_io_uop_br_mask
  port [:slots_2, :io_uop_br_tag] => :_slots_2_io_uop_br_tag
  port [:slots_2, :io_uop_ftq_idx] => :_slots_2_io_uop_ftq_idx
  port [:slots_2, :io_uop_edge_inst] => :_slots_2_io_uop_edge_inst
  port [:slots_2, :io_uop_pc_lob] => :_slots_2_io_uop_pc_lob
  port [:slots_2, :io_uop_taken] => :_slots_2_io_uop_taken
  port [:slots_2, :io_uop_imm_packed] => :_slots_2_io_uop_imm_packed
  port [:slots_2, :io_uop_csr_addr] => :_slots_2_io_uop_csr_addr
  port [:slots_2, :io_uop_rob_idx] => :_slots_2_io_uop_rob_idx
  port [:slots_2, :io_uop_ldq_idx] => :_slots_2_io_uop_ldq_idx
  port [:slots_2, :io_uop_stq_idx] => :_slots_2_io_uop_stq_idx
  port [:slots_2, :io_uop_rxq_idx] => :_slots_2_io_uop_rxq_idx
  port [:slots_2, :io_uop_pdst] => :_slots_2_io_uop_pdst
  port [:slots_2, :io_uop_prs1] => :_slots_2_io_uop_prs1
  port [:slots_2, :io_uop_prs2] => :_slots_2_io_uop_prs2
  port [:slots_2, :io_uop_prs3] => :_slots_2_io_uop_prs3
  port [:slots_2, :io_uop_ppred] => :_slots_2_io_uop_ppred
  port [:slots_2, :io_uop_prs1_busy] => :_slots_2_io_uop_prs1_busy
  port [:slots_2, :io_uop_prs2_busy] => :_slots_2_io_uop_prs2_busy
  port [:slots_2, :io_uop_prs3_busy] => :_slots_2_io_uop_prs3_busy
  port [:slots_2, :io_uop_ppred_busy] => :_slots_2_io_uop_ppred_busy
  port [:slots_2, :io_uop_stale_pdst] => :_slots_2_io_uop_stale_pdst
  port [:slots_2, :io_uop_exception] => :_slots_2_io_uop_exception
  port [:slots_2, :io_uop_exc_cause] => :_slots_2_io_uop_exc_cause
  port [:slots_2, :io_uop_bypassable] => :_slots_2_io_uop_bypassable
  port [:slots_2, :io_uop_mem_cmd] => :_slots_2_io_uop_mem_cmd
  port [:slots_2, :io_uop_mem_size] => :_slots_2_io_uop_mem_size
  port [:slots_2, :io_uop_mem_signed] => :_slots_2_io_uop_mem_signed
  port [:slots_2, :io_uop_is_fence] => :_slots_2_io_uop_is_fence
  port [:slots_2, :io_uop_is_fencei] => :_slots_2_io_uop_is_fencei
  port [:slots_2, :io_uop_is_amo] => :_slots_2_io_uop_is_amo
  port [:slots_2, :io_uop_uses_ldq] => :_slots_2_io_uop_uses_ldq
  port [:slots_2, :io_uop_uses_stq] => :_slots_2_io_uop_uses_stq
  port [:slots_2, :io_uop_is_sys_pc2epc] => :_slots_2_io_uop_is_sys_pc2epc
  port [:slots_2, :io_uop_is_unique] => :_slots_2_io_uop_is_unique
  port [:slots_2, :io_uop_flush_on_commit] => :_slots_2_io_uop_flush_on_commit
  port [:slots_2, :io_uop_ldst_is_rs1] => :_slots_2_io_uop_ldst_is_rs1
  port [:slots_2, :io_uop_ldst] => :_slots_2_io_uop_ldst
  port [:slots_2, :io_uop_lrs1] => :_slots_2_io_uop_lrs1
  port [:slots_2, :io_uop_lrs2] => :_slots_2_io_uop_lrs2
  port [:slots_2, :io_uop_lrs3] => :_slots_2_io_uop_lrs3
  port [:slots_2, :io_uop_ldst_val] => :_slots_2_io_uop_ldst_val
  port [:slots_2, :io_uop_dst_rtype] => :_slots_2_io_uop_dst_rtype
  port [:slots_2, :io_uop_lrs1_rtype] => :_slots_2_io_uop_lrs1_rtype
  port [:slots_2, :io_uop_lrs2_rtype] => :_slots_2_io_uop_lrs2_rtype
  port [:slots_2, :io_uop_frs3_en] => :_slots_2_io_uop_frs3_en
  port [:slots_2, :io_uop_fp_val] => :_slots_2_io_uop_fp_val
  port [:slots_2, :io_uop_fp_single] => :_slots_2_io_uop_fp_single
  port [:slots_2, :io_uop_xcpt_pf_if] => :_slots_2_io_uop_xcpt_pf_if
  port [:slots_2, :io_uop_xcpt_ae_if] => :_slots_2_io_uop_xcpt_ae_if
  port [:slots_2, :io_uop_xcpt_ma_if] => :_slots_2_io_uop_xcpt_ma_if
  port [:slots_2, :io_uop_bp_debug_if] => :_slots_2_io_uop_bp_debug_if
  port [:slots_2, :io_uop_bp_xcpt_if] => :_slots_2_io_uop_bp_xcpt_if
  port [:slots_2, :io_uop_debug_fsrc] => :_slots_2_io_uop_debug_fsrc
  port [:slots_2, :io_uop_debug_tsrc] => :_slots_2_io_uop_debug_tsrc

  instance :slots_3, IssueSlot
  port :clock => [:slots_3, :clock]
  port :reset => [:slots_3, :reset]
  port [:slots_3, :io_valid] => :_slots_3_io_valid
  port [:slots_3, :io_will_be_valid] => :_slots_3_io_will_be_valid
  port [:slots_3, :io_request] => :_slots_3_io_request
  port :issue_slots_3_grant => [:slots_3, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_3, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_3, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_3, :io_kill]
  port :next_2 => [:slots_3, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_3, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_3, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_3, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_3, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_3_in_uop_valid => [:slots_3, :io_in_uop_valid]
  port :_slots_4_io_out_uop_uopc => [:slots_3, :io_in_uop_bits_uopc]
  port :_slots_4_io_out_uop_inst => [:slots_3, :io_in_uop_bits_inst]
  port :_slots_4_io_out_uop_debug_inst => [:slots_3, :io_in_uop_bits_debug_inst]
  port :_slots_4_io_out_uop_is_rvc => [:slots_3, :io_in_uop_bits_is_rvc]
  port :_slots_4_io_out_uop_debug_pc => [:slots_3, :io_in_uop_bits_debug_pc]
  port :_slots_4_io_out_uop_iq_type => [:slots_3, :io_in_uop_bits_iq_type]
  port :_slots_4_io_out_uop_fu_code => [:slots_3, :io_in_uop_bits_fu_code]
  port :_slots_4_io_out_uop_iw_state => [:slots_3, :io_in_uop_bits_iw_state]
  port :_slots_4_io_out_uop_is_br => [:slots_3, :io_in_uop_bits_is_br]
  port :_slots_4_io_out_uop_is_jalr => [:slots_3, :io_in_uop_bits_is_jalr]
  port :_slots_4_io_out_uop_is_jal => [:slots_3, :io_in_uop_bits_is_jal]
  port :_slots_4_io_out_uop_is_sfb => [:slots_3, :io_in_uop_bits_is_sfb]
  port :_slots_4_io_out_uop_br_mask => [:slots_3, :io_in_uop_bits_br_mask]
  port :_slots_4_io_out_uop_br_tag => [:slots_3, :io_in_uop_bits_br_tag]
  port :_slots_4_io_out_uop_ftq_idx => [:slots_3, :io_in_uop_bits_ftq_idx]
  port :_slots_4_io_out_uop_edge_inst => [:slots_3, :io_in_uop_bits_edge_inst]
  port :_slots_4_io_out_uop_pc_lob => [:slots_3, :io_in_uop_bits_pc_lob]
  port :_slots_4_io_out_uop_taken => [:slots_3, :io_in_uop_bits_taken]
  port :_slots_4_io_out_uop_imm_packed => [:slots_3, :io_in_uop_bits_imm_packed]
  port :_slots_4_io_out_uop_csr_addr => [:slots_3, :io_in_uop_bits_csr_addr]
  port :_slots_4_io_out_uop_rob_idx => [:slots_3, :io_in_uop_bits_rob_idx]
  port :_slots_4_io_out_uop_ldq_idx => [:slots_3, :io_in_uop_bits_ldq_idx]
  port :_slots_4_io_out_uop_stq_idx => [:slots_3, :io_in_uop_bits_stq_idx]
  port :_slots_4_io_out_uop_rxq_idx => [:slots_3, :io_in_uop_bits_rxq_idx]
  port :_slots_4_io_out_uop_pdst => [:slots_3, :io_in_uop_bits_pdst]
  port :_slots_4_io_out_uop_prs1 => [:slots_3, :io_in_uop_bits_prs1]
  port :_slots_4_io_out_uop_prs2 => [:slots_3, :io_in_uop_bits_prs2]
  port :_slots_4_io_out_uop_prs3 => [:slots_3, :io_in_uop_bits_prs3]
  port :_slots_4_io_out_uop_ppred => [:slots_3, :io_in_uop_bits_ppred]
  port :_slots_4_io_out_uop_prs1_busy => [:slots_3, :io_in_uop_bits_prs1_busy]
  port :_slots_4_io_out_uop_prs2_busy => [:slots_3, :io_in_uop_bits_prs2_busy]
  port :_slots_4_io_out_uop_prs3_busy => [:slots_3, :io_in_uop_bits_prs3_busy]
  port :_slots_4_io_out_uop_ppred_busy => [:slots_3, :io_in_uop_bits_ppred_busy]
  port :_slots_4_io_out_uop_stale_pdst => [:slots_3, :io_in_uop_bits_stale_pdst]
  port :_slots_4_io_out_uop_exception => [:slots_3, :io_in_uop_bits_exception]
  port :_slots_4_io_out_uop_exc_cause => [:slots_3, :io_in_uop_bits_exc_cause]
  port :_slots_4_io_out_uop_bypassable => [:slots_3, :io_in_uop_bits_bypassable]
  port :_slots_4_io_out_uop_mem_cmd => [:slots_3, :io_in_uop_bits_mem_cmd]
  port :_slots_4_io_out_uop_mem_size => [:slots_3, :io_in_uop_bits_mem_size]
  port :_slots_4_io_out_uop_mem_signed => [:slots_3, :io_in_uop_bits_mem_signed]
  port :_slots_4_io_out_uop_is_fence => [:slots_3, :io_in_uop_bits_is_fence]
  port :_slots_4_io_out_uop_is_fencei => [:slots_3, :io_in_uop_bits_is_fencei]
  port :_slots_4_io_out_uop_is_amo => [:slots_3, :io_in_uop_bits_is_amo]
  port :_slots_4_io_out_uop_uses_ldq => [:slots_3, :io_in_uop_bits_uses_ldq]
  port :_slots_4_io_out_uop_uses_stq => [:slots_3, :io_in_uop_bits_uses_stq]
  port :_slots_4_io_out_uop_is_sys_pc2epc => [:slots_3, :io_in_uop_bits_is_sys_pc2epc]
  port :_slots_4_io_out_uop_is_unique => [:slots_3, :io_in_uop_bits_is_unique]
  port :_slots_4_io_out_uop_flush_on_commit => [:slots_3, :io_in_uop_bits_flush_on_commit]
  port :_slots_4_io_out_uop_ldst_is_rs1 => [:slots_3, :io_in_uop_bits_ldst_is_rs1]
  port :_slots_4_io_out_uop_ldst => [:slots_3, :io_in_uop_bits_ldst]
  port :_slots_4_io_out_uop_lrs1 => [:slots_3, :io_in_uop_bits_lrs1]
  port :_slots_4_io_out_uop_lrs2 => [:slots_3, :io_in_uop_bits_lrs2]
  port :_slots_4_io_out_uop_lrs3 => [:slots_3, :io_in_uop_bits_lrs3]
  port :_slots_4_io_out_uop_ldst_val => [:slots_3, :io_in_uop_bits_ldst_val]
  port :_slots_4_io_out_uop_dst_rtype => [:slots_3, :io_in_uop_bits_dst_rtype]
  port :_slots_4_io_out_uop_lrs1_rtype => [:slots_3, :io_in_uop_bits_lrs1_rtype]
  port :_slots_4_io_out_uop_lrs2_rtype => [:slots_3, :io_in_uop_bits_lrs2_rtype]
  port :_slots_4_io_out_uop_frs3_en => [:slots_3, :io_in_uop_bits_frs3_en]
  port :_slots_4_io_out_uop_fp_val => [:slots_3, :io_in_uop_bits_fp_val]
  port :_slots_4_io_out_uop_fp_single => [:slots_3, :io_in_uop_bits_fp_single]
  port :_slots_4_io_out_uop_xcpt_pf_if => [:slots_3, :io_in_uop_bits_xcpt_pf_if]
  port :_slots_4_io_out_uop_xcpt_ae_if => [:slots_3, :io_in_uop_bits_xcpt_ae_if]
  port :_slots_4_io_out_uop_xcpt_ma_if => [:slots_3, :io_in_uop_bits_xcpt_ma_if]
  port :_slots_4_io_out_uop_bp_debug_if => [:slots_3, :io_in_uop_bits_bp_debug_if]
  port :_slots_4_io_out_uop_bp_xcpt_if => [:slots_3, :io_in_uop_bits_bp_xcpt_if]
  port :_slots_4_io_out_uop_debug_fsrc => [:slots_3, :io_in_uop_bits_debug_fsrc]
  port :_slots_4_io_out_uop_debug_tsrc => [:slots_3, :io_in_uop_bits_debug_tsrc]
  port [:slots_3, :io_out_uop_uopc] => :_slots_3_io_out_uop_uopc
  port [:slots_3, :io_out_uop_inst] => :_slots_3_io_out_uop_inst
  port [:slots_3, :io_out_uop_debug_inst] => :_slots_3_io_out_uop_debug_inst
  port [:slots_3, :io_out_uop_is_rvc] => :_slots_3_io_out_uop_is_rvc
  port [:slots_3, :io_out_uop_debug_pc] => :_slots_3_io_out_uop_debug_pc
  port [:slots_3, :io_out_uop_iq_type] => :_slots_3_io_out_uop_iq_type
  port [:slots_3, :io_out_uop_fu_code] => :_slots_3_io_out_uop_fu_code
  port [:slots_3, :io_out_uop_iw_state] => :_slots_3_io_out_uop_iw_state
  port [:slots_3, :io_out_uop_is_br] => :_slots_3_io_out_uop_is_br
  port [:slots_3, :io_out_uop_is_jalr] => :_slots_3_io_out_uop_is_jalr
  port [:slots_3, :io_out_uop_is_jal] => :_slots_3_io_out_uop_is_jal
  port [:slots_3, :io_out_uop_is_sfb] => :_slots_3_io_out_uop_is_sfb
  port [:slots_3, :io_out_uop_br_mask] => :_slots_3_io_out_uop_br_mask
  port [:slots_3, :io_out_uop_br_tag] => :_slots_3_io_out_uop_br_tag
  port [:slots_3, :io_out_uop_ftq_idx] => :_slots_3_io_out_uop_ftq_idx
  port [:slots_3, :io_out_uop_edge_inst] => :_slots_3_io_out_uop_edge_inst
  port [:slots_3, :io_out_uop_pc_lob] => :_slots_3_io_out_uop_pc_lob
  port [:slots_3, :io_out_uop_taken] => :_slots_3_io_out_uop_taken
  port [:slots_3, :io_out_uop_imm_packed] => :_slots_3_io_out_uop_imm_packed
  port [:slots_3, :io_out_uop_csr_addr] => :_slots_3_io_out_uop_csr_addr
  port [:slots_3, :io_out_uop_rob_idx] => :_slots_3_io_out_uop_rob_idx
  port [:slots_3, :io_out_uop_ldq_idx] => :_slots_3_io_out_uop_ldq_idx
  port [:slots_3, :io_out_uop_stq_idx] => :_slots_3_io_out_uop_stq_idx
  port [:slots_3, :io_out_uop_rxq_idx] => :_slots_3_io_out_uop_rxq_idx
  port [:slots_3, :io_out_uop_pdst] => :_slots_3_io_out_uop_pdst
  port [:slots_3, :io_out_uop_prs1] => :_slots_3_io_out_uop_prs1
  port [:slots_3, :io_out_uop_prs2] => :_slots_3_io_out_uop_prs2
  port [:slots_3, :io_out_uop_prs3] => :_slots_3_io_out_uop_prs3
  port [:slots_3, :io_out_uop_ppred] => :_slots_3_io_out_uop_ppred
  port [:slots_3, :io_out_uop_prs1_busy] => :_slots_3_io_out_uop_prs1_busy
  port [:slots_3, :io_out_uop_prs2_busy] => :_slots_3_io_out_uop_prs2_busy
  port [:slots_3, :io_out_uop_prs3_busy] => :_slots_3_io_out_uop_prs3_busy
  port [:slots_3, :io_out_uop_ppred_busy] => :_slots_3_io_out_uop_ppred_busy
  port [:slots_3, :io_out_uop_stale_pdst] => :_slots_3_io_out_uop_stale_pdst
  port [:slots_3, :io_out_uop_exception] => :_slots_3_io_out_uop_exception
  port [:slots_3, :io_out_uop_exc_cause] => :_slots_3_io_out_uop_exc_cause
  port [:slots_3, :io_out_uop_bypassable] => :_slots_3_io_out_uop_bypassable
  port [:slots_3, :io_out_uop_mem_cmd] => :_slots_3_io_out_uop_mem_cmd
  port [:slots_3, :io_out_uop_mem_size] => :_slots_3_io_out_uop_mem_size
  port [:slots_3, :io_out_uop_mem_signed] => :_slots_3_io_out_uop_mem_signed
  port [:slots_3, :io_out_uop_is_fence] => :_slots_3_io_out_uop_is_fence
  port [:slots_3, :io_out_uop_is_fencei] => :_slots_3_io_out_uop_is_fencei
  port [:slots_3, :io_out_uop_is_amo] => :_slots_3_io_out_uop_is_amo
  port [:slots_3, :io_out_uop_uses_ldq] => :_slots_3_io_out_uop_uses_ldq
  port [:slots_3, :io_out_uop_uses_stq] => :_slots_3_io_out_uop_uses_stq
  port [:slots_3, :io_out_uop_is_sys_pc2epc] => :_slots_3_io_out_uop_is_sys_pc2epc
  port [:slots_3, :io_out_uop_is_unique] => :_slots_3_io_out_uop_is_unique
  port [:slots_3, :io_out_uop_flush_on_commit] => :_slots_3_io_out_uop_flush_on_commit
  port [:slots_3, :io_out_uop_ldst_is_rs1] => :_slots_3_io_out_uop_ldst_is_rs1
  port [:slots_3, :io_out_uop_ldst] => :_slots_3_io_out_uop_ldst
  port [:slots_3, :io_out_uop_lrs1] => :_slots_3_io_out_uop_lrs1
  port [:slots_3, :io_out_uop_lrs2] => :_slots_3_io_out_uop_lrs2
  port [:slots_3, :io_out_uop_lrs3] => :_slots_3_io_out_uop_lrs3
  port [:slots_3, :io_out_uop_ldst_val] => :_slots_3_io_out_uop_ldst_val
  port [:slots_3, :io_out_uop_dst_rtype] => :_slots_3_io_out_uop_dst_rtype
  port [:slots_3, :io_out_uop_lrs1_rtype] => :_slots_3_io_out_uop_lrs1_rtype
  port [:slots_3, :io_out_uop_lrs2_rtype] => :_slots_3_io_out_uop_lrs2_rtype
  port [:slots_3, :io_out_uop_frs3_en] => :_slots_3_io_out_uop_frs3_en
  port [:slots_3, :io_out_uop_fp_val] => :_slots_3_io_out_uop_fp_val
  port [:slots_3, :io_out_uop_fp_single] => :_slots_3_io_out_uop_fp_single
  port [:slots_3, :io_out_uop_xcpt_pf_if] => :_slots_3_io_out_uop_xcpt_pf_if
  port [:slots_3, :io_out_uop_xcpt_ae_if] => :_slots_3_io_out_uop_xcpt_ae_if
  port [:slots_3, :io_out_uop_xcpt_ma_if] => :_slots_3_io_out_uop_xcpt_ma_if
  port [:slots_3, :io_out_uop_bp_debug_if] => :_slots_3_io_out_uop_bp_debug_if
  port [:slots_3, :io_out_uop_bp_xcpt_if] => :_slots_3_io_out_uop_bp_xcpt_if
  port [:slots_3, :io_out_uop_debug_fsrc] => :_slots_3_io_out_uop_debug_fsrc
  port [:slots_3, :io_out_uop_debug_tsrc] => :_slots_3_io_out_uop_debug_tsrc
  port [:slots_3, :io_uop_uopc] => :_slots_3_io_uop_uopc
  port [:slots_3, :io_uop_inst] => :_slots_3_io_uop_inst
  port [:slots_3, :io_uop_debug_inst] => :_slots_3_io_uop_debug_inst
  port [:slots_3, :io_uop_is_rvc] => :_slots_3_io_uop_is_rvc
  port [:slots_3, :io_uop_debug_pc] => :_slots_3_io_uop_debug_pc
  port [:slots_3, :io_uop_iq_type] => :_slots_3_io_uop_iq_type
  port [:slots_3, :io_uop_fu_code] => :_slots_3_io_uop_fu_code
  port [:slots_3, :io_uop_iw_state] => :_slots_3_io_uop_iw_state
  port [:slots_3, :io_uop_is_br] => :_slots_3_io_uop_is_br
  port [:slots_3, :io_uop_is_jalr] => :_slots_3_io_uop_is_jalr
  port [:slots_3, :io_uop_is_jal] => :_slots_3_io_uop_is_jal
  port [:slots_3, :io_uop_is_sfb] => :_slots_3_io_uop_is_sfb
  port [:slots_3, :io_uop_br_mask] => :_slots_3_io_uop_br_mask
  port [:slots_3, :io_uop_br_tag] => :_slots_3_io_uop_br_tag
  port [:slots_3, :io_uop_ftq_idx] => :_slots_3_io_uop_ftq_idx
  port [:slots_3, :io_uop_edge_inst] => :_slots_3_io_uop_edge_inst
  port [:slots_3, :io_uop_pc_lob] => :_slots_3_io_uop_pc_lob
  port [:slots_3, :io_uop_taken] => :_slots_3_io_uop_taken
  port [:slots_3, :io_uop_imm_packed] => :_slots_3_io_uop_imm_packed
  port [:slots_3, :io_uop_csr_addr] => :_slots_3_io_uop_csr_addr
  port [:slots_3, :io_uop_rob_idx] => :_slots_3_io_uop_rob_idx
  port [:slots_3, :io_uop_ldq_idx] => :_slots_3_io_uop_ldq_idx
  port [:slots_3, :io_uop_stq_idx] => :_slots_3_io_uop_stq_idx
  port [:slots_3, :io_uop_rxq_idx] => :_slots_3_io_uop_rxq_idx
  port [:slots_3, :io_uop_pdst] => :_slots_3_io_uop_pdst
  port [:slots_3, :io_uop_prs1] => :_slots_3_io_uop_prs1
  port [:slots_3, :io_uop_prs2] => :_slots_3_io_uop_prs2
  port [:slots_3, :io_uop_prs3] => :_slots_3_io_uop_prs3
  port [:slots_3, :io_uop_ppred] => :_slots_3_io_uop_ppred
  port [:slots_3, :io_uop_prs1_busy] => :_slots_3_io_uop_prs1_busy
  port [:slots_3, :io_uop_prs2_busy] => :_slots_3_io_uop_prs2_busy
  port [:slots_3, :io_uop_prs3_busy] => :_slots_3_io_uop_prs3_busy
  port [:slots_3, :io_uop_ppred_busy] => :_slots_3_io_uop_ppred_busy
  port [:slots_3, :io_uop_stale_pdst] => :_slots_3_io_uop_stale_pdst
  port [:slots_3, :io_uop_exception] => :_slots_3_io_uop_exception
  port [:slots_3, :io_uop_exc_cause] => :_slots_3_io_uop_exc_cause
  port [:slots_3, :io_uop_bypassable] => :_slots_3_io_uop_bypassable
  port [:slots_3, :io_uop_mem_cmd] => :_slots_3_io_uop_mem_cmd
  port [:slots_3, :io_uop_mem_size] => :_slots_3_io_uop_mem_size
  port [:slots_3, :io_uop_mem_signed] => :_slots_3_io_uop_mem_signed
  port [:slots_3, :io_uop_is_fence] => :_slots_3_io_uop_is_fence
  port [:slots_3, :io_uop_is_fencei] => :_slots_3_io_uop_is_fencei
  port [:slots_3, :io_uop_is_amo] => :_slots_3_io_uop_is_amo
  port [:slots_3, :io_uop_uses_ldq] => :_slots_3_io_uop_uses_ldq
  port [:slots_3, :io_uop_uses_stq] => :_slots_3_io_uop_uses_stq
  port [:slots_3, :io_uop_is_sys_pc2epc] => :_slots_3_io_uop_is_sys_pc2epc
  port [:slots_3, :io_uop_is_unique] => :_slots_3_io_uop_is_unique
  port [:slots_3, :io_uop_flush_on_commit] => :_slots_3_io_uop_flush_on_commit
  port [:slots_3, :io_uop_ldst_is_rs1] => :_slots_3_io_uop_ldst_is_rs1
  port [:slots_3, :io_uop_ldst] => :_slots_3_io_uop_ldst
  port [:slots_3, :io_uop_lrs1] => :_slots_3_io_uop_lrs1
  port [:slots_3, :io_uop_lrs2] => :_slots_3_io_uop_lrs2
  port [:slots_3, :io_uop_lrs3] => :_slots_3_io_uop_lrs3
  port [:slots_3, :io_uop_ldst_val] => :_slots_3_io_uop_ldst_val
  port [:slots_3, :io_uop_dst_rtype] => :_slots_3_io_uop_dst_rtype
  port [:slots_3, :io_uop_lrs1_rtype] => :_slots_3_io_uop_lrs1_rtype
  port [:slots_3, :io_uop_lrs2_rtype] => :_slots_3_io_uop_lrs2_rtype
  port [:slots_3, :io_uop_frs3_en] => :_slots_3_io_uop_frs3_en
  port [:slots_3, :io_uop_fp_val] => :_slots_3_io_uop_fp_val
  port [:slots_3, :io_uop_fp_single] => :_slots_3_io_uop_fp_single
  port [:slots_3, :io_uop_xcpt_pf_if] => :_slots_3_io_uop_xcpt_pf_if
  port [:slots_3, :io_uop_xcpt_ae_if] => :_slots_3_io_uop_xcpt_ae_if
  port [:slots_3, :io_uop_xcpt_ma_if] => :_slots_3_io_uop_xcpt_ma_if
  port [:slots_3, :io_uop_bp_debug_if] => :_slots_3_io_uop_bp_debug_if
  port [:slots_3, :io_uop_bp_xcpt_if] => :_slots_3_io_uop_bp_xcpt_if
  port [:slots_3, :io_uop_debug_fsrc] => :_slots_3_io_uop_debug_fsrc
  port [:slots_3, :io_uop_debug_tsrc] => :_slots_3_io_uop_debug_tsrc

  instance :slots_4, IssueSlot
  port :clock => [:slots_4, :clock]
  port :reset => [:slots_4, :reset]
  port [:slots_4, :io_valid] => :_slots_4_io_valid
  port [:slots_4, :io_will_be_valid] => :_slots_4_io_will_be_valid
  port [:slots_4, :io_request] => :_slots_4_io_request
  port :issue_slots_4_grant => [:slots_4, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_4, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_4, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_4, :io_kill]
  port :next_3 => [:slots_4, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_4, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_4, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_4, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_4, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_4_in_uop_valid => [:slots_4, :io_in_uop_valid]
  port :_slots_5_io_out_uop_uopc => [:slots_4, :io_in_uop_bits_uopc]
  port :_slots_5_io_out_uop_inst => [:slots_4, :io_in_uop_bits_inst]
  port :_slots_5_io_out_uop_debug_inst => [:slots_4, :io_in_uop_bits_debug_inst]
  port :_slots_5_io_out_uop_is_rvc => [:slots_4, :io_in_uop_bits_is_rvc]
  port :_slots_5_io_out_uop_debug_pc => [:slots_4, :io_in_uop_bits_debug_pc]
  port :_slots_5_io_out_uop_iq_type => [:slots_4, :io_in_uop_bits_iq_type]
  port :_slots_5_io_out_uop_fu_code => [:slots_4, :io_in_uop_bits_fu_code]
  port :_slots_5_io_out_uop_iw_state => [:slots_4, :io_in_uop_bits_iw_state]
  port :_slots_5_io_out_uop_is_br => [:slots_4, :io_in_uop_bits_is_br]
  port :_slots_5_io_out_uop_is_jalr => [:slots_4, :io_in_uop_bits_is_jalr]
  port :_slots_5_io_out_uop_is_jal => [:slots_4, :io_in_uop_bits_is_jal]
  port :_slots_5_io_out_uop_is_sfb => [:slots_4, :io_in_uop_bits_is_sfb]
  port :_slots_5_io_out_uop_br_mask => [:slots_4, :io_in_uop_bits_br_mask]
  port :_slots_5_io_out_uop_br_tag => [:slots_4, :io_in_uop_bits_br_tag]
  port :_slots_5_io_out_uop_ftq_idx => [:slots_4, :io_in_uop_bits_ftq_idx]
  port :_slots_5_io_out_uop_edge_inst => [:slots_4, :io_in_uop_bits_edge_inst]
  port :_slots_5_io_out_uop_pc_lob => [:slots_4, :io_in_uop_bits_pc_lob]
  port :_slots_5_io_out_uop_taken => [:slots_4, :io_in_uop_bits_taken]
  port :_slots_5_io_out_uop_imm_packed => [:slots_4, :io_in_uop_bits_imm_packed]
  port :_slots_5_io_out_uop_csr_addr => [:slots_4, :io_in_uop_bits_csr_addr]
  port :_slots_5_io_out_uop_rob_idx => [:slots_4, :io_in_uop_bits_rob_idx]
  port :_slots_5_io_out_uop_ldq_idx => [:slots_4, :io_in_uop_bits_ldq_idx]
  port :_slots_5_io_out_uop_stq_idx => [:slots_4, :io_in_uop_bits_stq_idx]
  port :_slots_5_io_out_uop_rxq_idx => [:slots_4, :io_in_uop_bits_rxq_idx]
  port :_slots_5_io_out_uop_pdst => [:slots_4, :io_in_uop_bits_pdst]
  port :_slots_5_io_out_uop_prs1 => [:slots_4, :io_in_uop_bits_prs1]
  port :_slots_5_io_out_uop_prs2 => [:slots_4, :io_in_uop_bits_prs2]
  port :_slots_5_io_out_uop_prs3 => [:slots_4, :io_in_uop_bits_prs3]
  port :_slots_5_io_out_uop_ppred => [:slots_4, :io_in_uop_bits_ppred]
  port :_slots_5_io_out_uop_prs1_busy => [:slots_4, :io_in_uop_bits_prs1_busy]
  port :_slots_5_io_out_uop_prs2_busy => [:slots_4, :io_in_uop_bits_prs2_busy]
  port :_slots_5_io_out_uop_prs3_busy => [:slots_4, :io_in_uop_bits_prs3_busy]
  port :_slots_5_io_out_uop_ppred_busy => [:slots_4, :io_in_uop_bits_ppred_busy]
  port :_slots_5_io_out_uop_stale_pdst => [:slots_4, :io_in_uop_bits_stale_pdst]
  port :_slots_5_io_out_uop_exception => [:slots_4, :io_in_uop_bits_exception]
  port :_slots_5_io_out_uop_exc_cause => [:slots_4, :io_in_uop_bits_exc_cause]
  port :_slots_5_io_out_uop_bypassable => [:slots_4, :io_in_uop_bits_bypassable]
  port :_slots_5_io_out_uop_mem_cmd => [:slots_4, :io_in_uop_bits_mem_cmd]
  port :_slots_5_io_out_uop_mem_size => [:slots_4, :io_in_uop_bits_mem_size]
  port :_slots_5_io_out_uop_mem_signed => [:slots_4, :io_in_uop_bits_mem_signed]
  port :_slots_5_io_out_uop_is_fence => [:slots_4, :io_in_uop_bits_is_fence]
  port :_slots_5_io_out_uop_is_fencei => [:slots_4, :io_in_uop_bits_is_fencei]
  port :_slots_5_io_out_uop_is_amo => [:slots_4, :io_in_uop_bits_is_amo]
  port :_slots_5_io_out_uop_uses_ldq => [:slots_4, :io_in_uop_bits_uses_ldq]
  port :_slots_5_io_out_uop_uses_stq => [:slots_4, :io_in_uop_bits_uses_stq]
  port :_slots_5_io_out_uop_is_sys_pc2epc => [:slots_4, :io_in_uop_bits_is_sys_pc2epc]
  port :_slots_5_io_out_uop_is_unique => [:slots_4, :io_in_uop_bits_is_unique]
  port :_slots_5_io_out_uop_flush_on_commit => [:slots_4, :io_in_uop_bits_flush_on_commit]
  port :_slots_5_io_out_uop_ldst_is_rs1 => [:slots_4, :io_in_uop_bits_ldst_is_rs1]
  port :_slots_5_io_out_uop_ldst => [:slots_4, :io_in_uop_bits_ldst]
  port :_slots_5_io_out_uop_lrs1 => [:slots_4, :io_in_uop_bits_lrs1]
  port :_slots_5_io_out_uop_lrs2 => [:slots_4, :io_in_uop_bits_lrs2]
  port :_slots_5_io_out_uop_lrs3 => [:slots_4, :io_in_uop_bits_lrs3]
  port :_slots_5_io_out_uop_ldst_val => [:slots_4, :io_in_uop_bits_ldst_val]
  port :_slots_5_io_out_uop_dst_rtype => [:slots_4, :io_in_uop_bits_dst_rtype]
  port :_slots_5_io_out_uop_lrs1_rtype => [:slots_4, :io_in_uop_bits_lrs1_rtype]
  port :_slots_5_io_out_uop_lrs2_rtype => [:slots_4, :io_in_uop_bits_lrs2_rtype]
  port :_slots_5_io_out_uop_frs3_en => [:slots_4, :io_in_uop_bits_frs3_en]
  port :_slots_5_io_out_uop_fp_val => [:slots_4, :io_in_uop_bits_fp_val]
  port :_slots_5_io_out_uop_fp_single => [:slots_4, :io_in_uop_bits_fp_single]
  port :_slots_5_io_out_uop_xcpt_pf_if => [:slots_4, :io_in_uop_bits_xcpt_pf_if]
  port :_slots_5_io_out_uop_xcpt_ae_if => [:slots_4, :io_in_uop_bits_xcpt_ae_if]
  port :_slots_5_io_out_uop_xcpt_ma_if => [:slots_4, :io_in_uop_bits_xcpt_ma_if]
  port :_slots_5_io_out_uop_bp_debug_if => [:slots_4, :io_in_uop_bits_bp_debug_if]
  port :_slots_5_io_out_uop_bp_xcpt_if => [:slots_4, :io_in_uop_bits_bp_xcpt_if]
  port :_slots_5_io_out_uop_debug_fsrc => [:slots_4, :io_in_uop_bits_debug_fsrc]
  port :_slots_5_io_out_uop_debug_tsrc => [:slots_4, :io_in_uop_bits_debug_tsrc]
  port [:slots_4, :io_out_uop_uopc] => :_slots_4_io_out_uop_uopc
  port [:slots_4, :io_out_uop_inst] => :_slots_4_io_out_uop_inst
  port [:slots_4, :io_out_uop_debug_inst] => :_slots_4_io_out_uop_debug_inst
  port [:slots_4, :io_out_uop_is_rvc] => :_slots_4_io_out_uop_is_rvc
  port [:slots_4, :io_out_uop_debug_pc] => :_slots_4_io_out_uop_debug_pc
  port [:slots_4, :io_out_uop_iq_type] => :_slots_4_io_out_uop_iq_type
  port [:slots_4, :io_out_uop_fu_code] => :_slots_4_io_out_uop_fu_code
  port [:slots_4, :io_out_uop_iw_state] => :_slots_4_io_out_uop_iw_state
  port [:slots_4, :io_out_uop_is_br] => :_slots_4_io_out_uop_is_br
  port [:slots_4, :io_out_uop_is_jalr] => :_slots_4_io_out_uop_is_jalr
  port [:slots_4, :io_out_uop_is_jal] => :_slots_4_io_out_uop_is_jal
  port [:slots_4, :io_out_uop_is_sfb] => :_slots_4_io_out_uop_is_sfb
  port [:slots_4, :io_out_uop_br_mask] => :_slots_4_io_out_uop_br_mask
  port [:slots_4, :io_out_uop_br_tag] => :_slots_4_io_out_uop_br_tag
  port [:slots_4, :io_out_uop_ftq_idx] => :_slots_4_io_out_uop_ftq_idx
  port [:slots_4, :io_out_uop_edge_inst] => :_slots_4_io_out_uop_edge_inst
  port [:slots_4, :io_out_uop_pc_lob] => :_slots_4_io_out_uop_pc_lob
  port [:slots_4, :io_out_uop_taken] => :_slots_4_io_out_uop_taken
  port [:slots_4, :io_out_uop_imm_packed] => :_slots_4_io_out_uop_imm_packed
  port [:slots_4, :io_out_uop_csr_addr] => :_slots_4_io_out_uop_csr_addr
  port [:slots_4, :io_out_uop_rob_idx] => :_slots_4_io_out_uop_rob_idx
  port [:slots_4, :io_out_uop_ldq_idx] => :_slots_4_io_out_uop_ldq_idx
  port [:slots_4, :io_out_uop_stq_idx] => :_slots_4_io_out_uop_stq_idx
  port [:slots_4, :io_out_uop_rxq_idx] => :_slots_4_io_out_uop_rxq_idx
  port [:slots_4, :io_out_uop_pdst] => :_slots_4_io_out_uop_pdst
  port [:slots_4, :io_out_uop_prs1] => :_slots_4_io_out_uop_prs1
  port [:slots_4, :io_out_uop_prs2] => :_slots_4_io_out_uop_prs2
  port [:slots_4, :io_out_uop_prs3] => :_slots_4_io_out_uop_prs3
  port [:slots_4, :io_out_uop_ppred] => :_slots_4_io_out_uop_ppred
  port [:slots_4, :io_out_uop_prs1_busy] => :_slots_4_io_out_uop_prs1_busy
  port [:slots_4, :io_out_uop_prs2_busy] => :_slots_4_io_out_uop_prs2_busy
  port [:slots_4, :io_out_uop_prs3_busy] => :_slots_4_io_out_uop_prs3_busy
  port [:slots_4, :io_out_uop_ppred_busy] => :_slots_4_io_out_uop_ppred_busy
  port [:slots_4, :io_out_uop_stale_pdst] => :_slots_4_io_out_uop_stale_pdst
  port [:slots_4, :io_out_uop_exception] => :_slots_4_io_out_uop_exception
  port [:slots_4, :io_out_uop_exc_cause] => :_slots_4_io_out_uop_exc_cause
  port [:slots_4, :io_out_uop_bypassable] => :_slots_4_io_out_uop_bypassable
  port [:slots_4, :io_out_uop_mem_cmd] => :_slots_4_io_out_uop_mem_cmd
  port [:slots_4, :io_out_uop_mem_size] => :_slots_4_io_out_uop_mem_size
  port [:slots_4, :io_out_uop_mem_signed] => :_slots_4_io_out_uop_mem_signed
  port [:slots_4, :io_out_uop_is_fence] => :_slots_4_io_out_uop_is_fence
  port [:slots_4, :io_out_uop_is_fencei] => :_slots_4_io_out_uop_is_fencei
  port [:slots_4, :io_out_uop_is_amo] => :_slots_4_io_out_uop_is_amo
  port [:slots_4, :io_out_uop_uses_ldq] => :_slots_4_io_out_uop_uses_ldq
  port [:slots_4, :io_out_uop_uses_stq] => :_slots_4_io_out_uop_uses_stq
  port [:slots_4, :io_out_uop_is_sys_pc2epc] => :_slots_4_io_out_uop_is_sys_pc2epc
  port [:slots_4, :io_out_uop_is_unique] => :_slots_4_io_out_uop_is_unique
  port [:slots_4, :io_out_uop_flush_on_commit] => :_slots_4_io_out_uop_flush_on_commit
  port [:slots_4, :io_out_uop_ldst_is_rs1] => :_slots_4_io_out_uop_ldst_is_rs1
  port [:slots_4, :io_out_uop_ldst] => :_slots_4_io_out_uop_ldst
  port [:slots_4, :io_out_uop_lrs1] => :_slots_4_io_out_uop_lrs1
  port [:slots_4, :io_out_uop_lrs2] => :_slots_4_io_out_uop_lrs2
  port [:slots_4, :io_out_uop_lrs3] => :_slots_4_io_out_uop_lrs3
  port [:slots_4, :io_out_uop_ldst_val] => :_slots_4_io_out_uop_ldst_val
  port [:slots_4, :io_out_uop_dst_rtype] => :_slots_4_io_out_uop_dst_rtype
  port [:slots_4, :io_out_uop_lrs1_rtype] => :_slots_4_io_out_uop_lrs1_rtype
  port [:slots_4, :io_out_uop_lrs2_rtype] => :_slots_4_io_out_uop_lrs2_rtype
  port [:slots_4, :io_out_uop_frs3_en] => :_slots_4_io_out_uop_frs3_en
  port [:slots_4, :io_out_uop_fp_val] => :_slots_4_io_out_uop_fp_val
  port [:slots_4, :io_out_uop_fp_single] => :_slots_4_io_out_uop_fp_single
  port [:slots_4, :io_out_uop_xcpt_pf_if] => :_slots_4_io_out_uop_xcpt_pf_if
  port [:slots_4, :io_out_uop_xcpt_ae_if] => :_slots_4_io_out_uop_xcpt_ae_if
  port [:slots_4, :io_out_uop_xcpt_ma_if] => :_slots_4_io_out_uop_xcpt_ma_if
  port [:slots_4, :io_out_uop_bp_debug_if] => :_slots_4_io_out_uop_bp_debug_if
  port [:slots_4, :io_out_uop_bp_xcpt_if] => :_slots_4_io_out_uop_bp_xcpt_if
  port [:slots_4, :io_out_uop_debug_fsrc] => :_slots_4_io_out_uop_debug_fsrc
  port [:slots_4, :io_out_uop_debug_tsrc] => :_slots_4_io_out_uop_debug_tsrc
  port [:slots_4, :io_uop_uopc] => :_slots_4_io_uop_uopc
  port [:slots_4, :io_uop_inst] => :_slots_4_io_uop_inst
  port [:slots_4, :io_uop_debug_inst] => :_slots_4_io_uop_debug_inst
  port [:slots_4, :io_uop_is_rvc] => :_slots_4_io_uop_is_rvc
  port [:slots_4, :io_uop_debug_pc] => :_slots_4_io_uop_debug_pc
  port [:slots_4, :io_uop_iq_type] => :_slots_4_io_uop_iq_type
  port [:slots_4, :io_uop_fu_code] => :_slots_4_io_uop_fu_code
  port [:slots_4, :io_uop_iw_state] => :_slots_4_io_uop_iw_state
  port [:slots_4, :io_uop_is_br] => :_slots_4_io_uop_is_br
  port [:slots_4, :io_uop_is_jalr] => :_slots_4_io_uop_is_jalr
  port [:slots_4, :io_uop_is_jal] => :_slots_4_io_uop_is_jal
  port [:slots_4, :io_uop_is_sfb] => :_slots_4_io_uop_is_sfb
  port [:slots_4, :io_uop_br_mask] => :_slots_4_io_uop_br_mask
  port [:slots_4, :io_uop_br_tag] => :_slots_4_io_uop_br_tag
  port [:slots_4, :io_uop_ftq_idx] => :_slots_4_io_uop_ftq_idx
  port [:slots_4, :io_uop_edge_inst] => :_slots_4_io_uop_edge_inst
  port [:slots_4, :io_uop_pc_lob] => :_slots_4_io_uop_pc_lob
  port [:slots_4, :io_uop_taken] => :_slots_4_io_uop_taken
  port [:slots_4, :io_uop_imm_packed] => :_slots_4_io_uop_imm_packed
  port [:slots_4, :io_uop_csr_addr] => :_slots_4_io_uop_csr_addr
  port [:slots_4, :io_uop_rob_idx] => :_slots_4_io_uop_rob_idx
  port [:slots_4, :io_uop_ldq_idx] => :_slots_4_io_uop_ldq_idx
  port [:slots_4, :io_uop_stq_idx] => :_slots_4_io_uop_stq_idx
  port [:slots_4, :io_uop_rxq_idx] => :_slots_4_io_uop_rxq_idx
  port [:slots_4, :io_uop_pdst] => :_slots_4_io_uop_pdst
  port [:slots_4, :io_uop_prs1] => :_slots_4_io_uop_prs1
  port [:slots_4, :io_uop_prs2] => :_slots_4_io_uop_prs2
  port [:slots_4, :io_uop_prs3] => :_slots_4_io_uop_prs3
  port [:slots_4, :io_uop_ppred] => :_slots_4_io_uop_ppred
  port [:slots_4, :io_uop_prs1_busy] => :_slots_4_io_uop_prs1_busy
  port [:slots_4, :io_uop_prs2_busy] => :_slots_4_io_uop_prs2_busy
  port [:slots_4, :io_uop_prs3_busy] => :_slots_4_io_uop_prs3_busy
  port [:slots_4, :io_uop_ppred_busy] => :_slots_4_io_uop_ppred_busy
  port [:slots_4, :io_uop_stale_pdst] => :_slots_4_io_uop_stale_pdst
  port [:slots_4, :io_uop_exception] => :_slots_4_io_uop_exception
  port [:slots_4, :io_uop_exc_cause] => :_slots_4_io_uop_exc_cause
  port [:slots_4, :io_uop_bypassable] => :_slots_4_io_uop_bypassable
  port [:slots_4, :io_uop_mem_cmd] => :_slots_4_io_uop_mem_cmd
  port [:slots_4, :io_uop_mem_size] => :_slots_4_io_uop_mem_size
  port [:slots_4, :io_uop_mem_signed] => :_slots_4_io_uop_mem_signed
  port [:slots_4, :io_uop_is_fence] => :_slots_4_io_uop_is_fence
  port [:slots_4, :io_uop_is_fencei] => :_slots_4_io_uop_is_fencei
  port [:slots_4, :io_uop_is_amo] => :_slots_4_io_uop_is_amo
  port [:slots_4, :io_uop_uses_ldq] => :_slots_4_io_uop_uses_ldq
  port [:slots_4, :io_uop_uses_stq] => :_slots_4_io_uop_uses_stq
  port [:slots_4, :io_uop_is_sys_pc2epc] => :_slots_4_io_uop_is_sys_pc2epc
  port [:slots_4, :io_uop_is_unique] => :_slots_4_io_uop_is_unique
  port [:slots_4, :io_uop_flush_on_commit] => :_slots_4_io_uop_flush_on_commit
  port [:slots_4, :io_uop_ldst_is_rs1] => :_slots_4_io_uop_ldst_is_rs1
  port [:slots_4, :io_uop_ldst] => :_slots_4_io_uop_ldst
  port [:slots_4, :io_uop_lrs1] => :_slots_4_io_uop_lrs1
  port [:slots_4, :io_uop_lrs2] => :_slots_4_io_uop_lrs2
  port [:slots_4, :io_uop_lrs3] => :_slots_4_io_uop_lrs3
  port [:slots_4, :io_uop_ldst_val] => :_slots_4_io_uop_ldst_val
  port [:slots_4, :io_uop_dst_rtype] => :_slots_4_io_uop_dst_rtype
  port [:slots_4, :io_uop_lrs1_rtype] => :_slots_4_io_uop_lrs1_rtype
  port [:slots_4, :io_uop_lrs2_rtype] => :_slots_4_io_uop_lrs2_rtype
  port [:slots_4, :io_uop_frs3_en] => :_slots_4_io_uop_frs3_en
  port [:slots_4, :io_uop_fp_val] => :_slots_4_io_uop_fp_val
  port [:slots_4, :io_uop_fp_single] => :_slots_4_io_uop_fp_single
  port [:slots_4, :io_uop_xcpt_pf_if] => :_slots_4_io_uop_xcpt_pf_if
  port [:slots_4, :io_uop_xcpt_ae_if] => :_slots_4_io_uop_xcpt_ae_if
  port [:slots_4, :io_uop_xcpt_ma_if] => :_slots_4_io_uop_xcpt_ma_if
  port [:slots_4, :io_uop_bp_debug_if] => :_slots_4_io_uop_bp_debug_if
  port [:slots_4, :io_uop_bp_xcpt_if] => :_slots_4_io_uop_bp_xcpt_if
  port [:slots_4, :io_uop_debug_fsrc] => :_slots_4_io_uop_debug_fsrc
  port [:slots_4, :io_uop_debug_tsrc] => :_slots_4_io_uop_debug_tsrc

  instance :slots_5, IssueSlot
  port :clock => [:slots_5, :clock]
  port :reset => [:slots_5, :reset]
  port [:slots_5, :io_valid] => :_slots_5_io_valid
  port [:slots_5, :io_will_be_valid] => :_slots_5_io_will_be_valid
  port [:slots_5, :io_request] => :_slots_5_io_request
  port :issue_slots_5_grant => [:slots_5, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_5, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_5, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_5, :io_kill]
  port :next_4 => [:slots_5, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_5, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_5, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_5, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_5, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_5_in_uop_valid => [:slots_5, :io_in_uop_valid]
  port :_slots_6_io_out_uop_uopc => [:slots_5, :io_in_uop_bits_uopc]
  port :_slots_6_io_out_uop_inst => [:slots_5, :io_in_uop_bits_inst]
  port :_slots_6_io_out_uop_debug_inst => [:slots_5, :io_in_uop_bits_debug_inst]
  port :_slots_6_io_out_uop_is_rvc => [:slots_5, :io_in_uop_bits_is_rvc]
  port :_slots_6_io_out_uop_debug_pc => [:slots_5, :io_in_uop_bits_debug_pc]
  port :_slots_6_io_out_uop_iq_type => [:slots_5, :io_in_uop_bits_iq_type]
  port :_slots_6_io_out_uop_fu_code => [:slots_5, :io_in_uop_bits_fu_code]
  port :_slots_6_io_out_uop_iw_state => [:slots_5, :io_in_uop_bits_iw_state]
  port :_slots_6_io_out_uop_is_br => [:slots_5, :io_in_uop_bits_is_br]
  port :_slots_6_io_out_uop_is_jalr => [:slots_5, :io_in_uop_bits_is_jalr]
  port :_slots_6_io_out_uop_is_jal => [:slots_5, :io_in_uop_bits_is_jal]
  port :_slots_6_io_out_uop_is_sfb => [:slots_5, :io_in_uop_bits_is_sfb]
  port :_slots_6_io_out_uop_br_mask => [:slots_5, :io_in_uop_bits_br_mask]
  port :_slots_6_io_out_uop_br_tag => [:slots_5, :io_in_uop_bits_br_tag]
  port :_slots_6_io_out_uop_ftq_idx => [:slots_5, :io_in_uop_bits_ftq_idx]
  port :_slots_6_io_out_uop_edge_inst => [:slots_5, :io_in_uop_bits_edge_inst]
  port :_slots_6_io_out_uop_pc_lob => [:slots_5, :io_in_uop_bits_pc_lob]
  port :_slots_6_io_out_uop_taken => [:slots_5, :io_in_uop_bits_taken]
  port :_slots_6_io_out_uop_imm_packed => [:slots_5, :io_in_uop_bits_imm_packed]
  port :_slots_6_io_out_uop_csr_addr => [:slots_5, :io_in_uop_bits_csr_addr]
  port :_slots_6_io_out_uop_rob_idx => [:slots_5, :io_in_uop_bits_rob_idx]
  port :_slots_6_io_out_uop_ldq_idx => [:slots_5, :io_in_uop_bits_ldq_idx]
  port :_slots_6_io_out_uop_stq_idx => [:slots_5, :io_in_uop_bits_stq_idx]
  port :_slots_6_io_out_uop_rxq_idx => [:slots_5, :io_in_uop_bits_rxq_idx]
  port :_slots_6_io_out_uop_pdst => [:slots_5, :io_in_uop_bits_pdst]
  port :_slots_6_io_out_uop_prs1 => [:slots_5, :io_in_uop_bits_prs1]
  port :_slots_6_io_out_uop_prs2 => [:slots_5, :io_in_uop_bits_prs2]
  port :_slots_6_io_out_uop_prs3 => [:slots_5, :io_in_uop_bits_prs3]
  port :_slots_6_io_out_uop_ppred => [:slots_5, :io_in_uop_bits_ppred]
  port :_slots_6_io_out_uop_prs1_busy => [:slots_5, :io_in_uop_bits_prs1_busy]
  port :_slots_6_io_out_uop_prs2_busy => [:slots_5, :io_in_uop_bits_prs2_busy]
  port :_slots_6_io_out_uop_prs3_busy => [:slots_5, :io_in_uop_bits_prs3_busy]
  port :_slots_6_io_out_uop_ppred_busy => [:slots_5, :io_in_uop_bits_ppred_busy]
  port :_slots_6_io_out_uop_stale_pdst => [:slots_5, :io_in_uop_bits_stale_pdst]
  port :_slots_6_io_out_uop_exception => [:slots_5, :io_in_uop_bits_exception]
  port :_slots_6_io_out_uop_exc_cause => [:slots_5, :io_in_uop_bits_exc_cause]
  port :_slots_6_io_out_uop_bypassable => [:slots_5, :io_in_uop_bits_bypassable]
  port :_slots_6_io_out_uop_mem_cmd => [:slots_5, :io_in_uop_bits_mem_cmd]
  port :_slots_6_io_out_uop_mem_size => [:slots_5, :io_in_uop_bits_mem_size]
  port :_slots_6_io_out_uop_mem_signed => [:slots_5, :io_in_uop_bits_mem_signed]
  port :_slots_6_io_out_uop_is_fence => [:slots_5, :io_in_uop_bits_is_fence]
  port :_slots_6_io_out_uop_is_fencei => [:slots_5, :io_in_uop_bits_is_fencei]
  port :_slots_6_io_out_uop_is_amo => [:slots_5, :io_in_uop_bits_is_amo]
  port :_slots_6_io_out_uop_uses_ldq => [:slots_5, :io_in_uop_bits_uses_ldq]
  port :_slots_6_io_out_uop_uses_stq => [:slots_5, :io_in_uop_bits_uses_stq]
  port :_slots_6_io_out_uop_is_sys_pc2epc => [:slots_5, :io_in_uop_bits_is_sys_pc2epc]
  port :_slots_6_io_out_uop_is_unique => [:slots_5, :io_in_uop_bits_is_unique]
  port :_slots_6_io_out_uop_flush_on_commit => [:slots_5, :io_in_uop_bits_flush_on_commit]
  port :_slots_6_io_out_uop_ldst_is_rs1 => [:slots_5, :io_in_uop_bits_ldst_is_rs1]
  port :_slots_6_io_out_uop_ldst => [:slots_5, :io_in_uop_bits_ldst]
  port :_slots_6_io_out_uop_lrs1 => [:slots_5, :io_in_uop_bits_lrs1]
  port :_slots_6_io_out_uop_lrs2 => [:slots_5, :io_in_uop_bits_lrs2]
  port :_slots_6_io_out_uop_lrs3 => [:slots_5, :io_in_uop_bits_lrs3]
  port :_slots_6_io_out_uop_ldst_val => [:slots_5, :io_in_uop_bits_ldst_val]
  port :_slots_6_io_out_uop_dst_rtype => [:slots_5, :io_in_uop_bits_dst_rtype]
  port :_slots_6_io_out_uop_lrs1_rtype => [:slots_5, :io_in_uop_bits_lrs1_rtype]
  port :_slots_6_io_out_uop_lrs2_rtype => [:slots_5, :io_in_uop_bits_lrs2_rtype]
  port :_slots_6_io_out_uop_frs3_en => [:slots_5, :io_in_uop_bits_frs3_en]
  port :_slots_6_io_out_uop_fp_val => [:slots_5, :io_in_uop_bits_fp_val]
  port :_slots_6_io_out_uop_fp_single => [:slots_5, :io_in_uop_bits_fp_single]
  port :_slots_6_io_out_uop_xcpt_pf_if => [:slots_5, :io_in_uop_bits_xcpt_pf_if]
  port :_slots_6_io_out_uop_xcpt_ae_if => [:slots_5, :io_in_uop_bits_xcpt_ae_if]
  port :_slots_6_io_out_uop_xcpt_ma_if => [:slots_5, :io_in_uop_bits_xcpt_ma_if]
  port :_slots_6_io_out_uop_bp_debug_if => [:slots_5, :io_in_uop_bits_bp_debug_if]
  port :_slots_6_io_out_uop_bp_xcpt_if => [:slots_5, :io_in_uop_bits_bp_xcpt_if]
  port :_slots_6_io_out_uop_debug_fsrc => [:slots_5, :io_in_uop_bits_debug_fsrc]
  port :_slots_6_io_out_uop_debug_tsrc => [:slots_5, :io_in_uop_bits_debug_tsrc]
  port [:slots_5, :io_out_uop_uopc] => :_slots_5_io_out_uop_uopc
  port [:slots_5, :io_out_uop_inst] => :_slots_5_io_out_uop_inst
  port [:slots_5, :io_out_uop_debug_inst] => :_slots_5_io_out_uop_debug_inst
  port [:slots_5, :io_out_uop_is_rvc] => :_slots_5_io_out_uop_is_rvc
  port [:slots_5, :io_out_uop_debug_pc] => :_slots_5_io_out_uop_debug_pc
  port [:slots_5, :io_out_uop_iq_type] => :_slots_5_io_out_uop_iq_type
  port [:slots_5, :io_out_uop_fu_code] => :_slots_5_io_out_uop_fu_code
  port [:slots_5, :io_out_uop_iw_state] => :_slots_5_io_out_uop_iw_state
  port [:slots_5, :io_out_uop_is_br] => :_slots_5_io_out_uop_is_br
  port [:slots_5, :io_out_uop_is_jalr] => :_slots_5_io_out_uop_is_jalr
  port [:slots_5, :io_out_uop_is_jal] => :_slots_5_io_out_uop_is_jal
  port [:slots_5, :io_out_uop_is_sfb] => :_slots_5_io_out_uop_is_sfb
  port [:slots_5, :io_out_uop_br_mask] => :_slots_5_io_out_uop_br_mask
  port [:slots_5, :io_out_uop_br_tag] => :_slots_5_io_out_uop_br_tag
  port [:slots_5, :io_out_uop_ftq_idx] => :_slots_5_io_out_uop_ftq_idx
  port [:slots_5, :io_out_uop_edge_inst] => :_slots_5_io_out_uop_edge_inst
  port [:slots_5, :io_out_uop_pc_lob] => :_slots_5_io_out_uop_pc_lob
  port [:slots_5, :io_out_uop_taken] => :_slots_5_io_out_uop_taken
  port [:slots_5, :io_out_uop_imm_packed] => :_slots_5_io_out_uop_imm_packed
  port [:slots_5, :io_out_uop_csr_addr] => :_slots_5_io_out_uop_csr_addr
  port [:slots_5, :io_out_uop_rob_idx] => :_slots_5_io_out_uop_rob_idx
  port [:slots_5, :io_out_uop_ldq_idx] => :_slots_5_io_out_uop_ldq_idx
  port [:slots_5, :io_out_uop_stq_idx] => :_slots_5_io_out_uop_stq_idx
  port [:slots_5, :io_out_uop_rxq_idx] => :_slots_5_io_out_uop_rxq_idx
  port [:slots_5, :io_out_uop_pdst] => :_slots_5_io_out_uop_pdst
  port [:slots_5, :io_out_uop_prs1] => :_slots_5_io_out_uop_prs1
  port [:slots_5, :io_out_uop_prs2] => :_slots_5_io_out_uop_prs2
  port [:slots_5, :io_out_uop_prs3] => :_slots_5_io_out_uop_prs3
  port [:slots_5, :io_out_uop_ppred] => :_slots_5_io_out_uop_ppred
  port [:slots_5, :io_out_uop_prs1_busy] => :_slots_5_io_out_uop_prs1_busy
  port [:slots_5, :io_out_uop_prs2_busy] => :_slots_5_io_out_uop_prs2_busy
  port [:slots_5, :io_out_uop_prs3_busy] => :_slots_5_io_out_uop_prs3_busy
  port [:slots_5, :io_out_uop_ppred_busy] => :_slots_5_io_out_uop_ppred_busy
  port [:slots_5, :io_out_uop_stale_pdst] => :_slots_5_io_out_uop_stale_pdst
  port [:slots_5, :io_out_uop_exception] => :_slots_5_io_out_uop_exception
  port [:slots_5, :io_out_uop_exc_cause] => :_slots_5_io_out_uop_exc_cause
  port [:slots_5, :io_out_uop_bypassable] => :_slots_5_io_out_uop_bypassable
  port [:slots_5, :io_out_uop_mem_cmd] => :_slots_5_io_out_uop_mem_cmd
  port [:slots_5, :io_out_uop_mem_size] => :_slots_5_io_out_uop_mem_size
  port [:slots_5, :io_out_uop_mem_signed] => :_slots_5_io_out_uop_mem_signed
  port [:slots_5, :io_out_uop_is_fence] => :_slots_5_io_out_uop_is_fence
  port [:slots_5, :io_out_uop_is_fencei] => :_slots_5_io_out_uop_is_fencei
  port [:slots_5, :io_out_uop_is_amo] => :_slots_5_io_out_uop_is_amo
  port [:slots_5, :io_out_uop_uses_ldq] => :_slots_5_io_out_uop_uses_ldq
  port [:slots_5, :io_out_uop_uses_stq] => :_slots_5_io_out_uop_uses_stq
  port [:slots_5, :io_out_uop_is_sys_pc2epc] => :_slots_5_io_out_uop_is_sys_pc2epc
  port [:slots_5, :io_out_uop_is_unique] => :_slots_5_io_out_uop_is_unique
  port [:slots_5, :io_out_uop_flush_on_commit] => :_slots_5_io_out_uop_flush_on_commit
  port [:slots_5, :io_out_uop_ldst_is_rs1] => :_slots_5_io_out_uop_ldst_is_rs1
  port [:slots_5, :io_out_uop_ldst] => :_slots_5_io_out_uop_ldst
  port [:slots_5, :io_out_uop_lrs1] => :_slots_5_io_out_uop_lrs1
  port [:slots_5, :io_out_uop_lrs2] => :_slots_5_io_out_uop_lrs2
  port [:slots_5, :io_out_uop_lrs3] => :_slots_5_io_out_uop_lrs3
  port [:slots_5, :io_out_uop_ldst_val] => :_slots_5_io_out_uop_ldst_val
  port [:slots_5, :io_out_uop_dst_rtype] => :_slots_5_io_out_uop_dst_rtype
  port [:slots_5, :io_out_uop_lrs1_rtype] => :_slots_5_io_out_uop_lrs1_rtype
  port [:slots_5, :io_out_uop_lrs2_rtype] => :_slots_5_io_out_uop_lrs2_rtype
  port [:slots_5, :io_out_uop_frs3_en] => :_slots_5_io_out_uop_frs3_en
  port [:slots_5, :io_out_uop_fp_val] => :_slots_5_io_out_uop_fp_val
  port [:slots_5, :io_out_uop_fp_single] => :_slots_5_io_out_uop_fp_single
  port [:slots_5, :io_out_uop_xcpt_pf_if] => :_slots_5_io_out_uop_xcpt_pf_if
  port [:slots_5, :io_out_uop_xcpt_ae_if] => :_slots_5_io_out_uop_xcpt_ae_if
  port [:slots_5, :io_out_uop_xcpt_ma_if] => :_slots_5_io_out_uop_xcpt_ma_if
  port [:slots_5, :io_out_uop_bp_debug_if] => :_slots_5_io_out_uop_bp_debug_if
  port [:slots_5, :io_out_uop_bp_xcpt_if] => :_slots_5_io_out_uop_bp_xcpt_if
  port [:slots_5, :io_out_uop_debug_fsrc] => :_slots_5_io_out_uop_debug_fsrc
  port [:slots_5, :io_out_uop_debug_tsrc] => :_slots_5_io_out_uop_debug_tsrc
  port [:slots_5, :io_uop_uopc] => :_slots_5_io_uop_uopc
  port [:slots_5, :io_uop_inst] => :_slots_5_io_uop_inst
  port [:slots_5, :io_uop_debug_inst] => :_slots_5_io_uop_debug_inst
  port [:slots_5, :io_uop_is_rvc] => :_slots_5_io_uop_is_rvc
  port [:slots_5, :io_uop_debug_pc] => :_slots_5_io_uop_debug_pc
  port [:slots_5, :io_uop_iq_type] => :_slots_5_io_uop_iq_type
  port [:slots_5, :io_uop_fu_code] => :_slots_5_io_uop_fu_code
  port [:slots_5, :io_uop_iw_state] => :_slots_5_io_uop_iw_state
  port [:slots_5, :io_uop_is_br] => :_slots_5_io_uop_is_br
  port [:slots_5, :io_uop_is_jalr] => :_slots_5_io_uop_is_jalr
  port [:slots_5, :io_uop_is_jal] => :_slots_5_io_uop_is_jal
  port [:slots_5, :io_uop_is_sfb] => :_slots_5_io_uop_is_sfb
  port [:slots_5, :io_uop_br_mask] => :_slots_5_io_uop_br_mask
  port [:slots_5, :io_uop_br_tag] => :_slots_5_io_uop_br_tag
  port [:slots_5, :io_uop_ftq_idx] => :_slots_5_io_uop_ftq_idx
  port [:slots_5, :io_uop_edge_inst] => :_slots_5_io_uop_edge_inst
  port [:slots_5, :io_uop_pc_lob] => :_slots_5_io_uop_pc_lob
  port [:slots_5, :io_uop_taken] => :_slots_5_io_uop_taken
  port [:slots_5, :io_uop_imm_packed] => :_slots_5_io_uop_imm_packed
  port [:slots_5, :io_uop_csr_addr] => :_slots_5_io_uop_csr_addr
  port [:slots_5, :io_uop_rob_idx] => :_slots_5_io_uop_rob_idx
  port [:slots_5, :io_uop_ldq_idx] => :_slots_5_io_uop_ldq_idx
  port [:slots_5, :io_uop_stq_idx] => :_slots_5_io_uop_stq_idx
  port [:slots_5, :io_uop_rxq_idx] => :_slots_5_io_uop_rxq_idx
  port [:slots_5, :io_uop_pdst] => :_slots_5_io_uop_pdst
  port [:slots_5, :io_uop_prs1] => :_slots_5_io_uop_prs1
  port [:slots_5, :io_uop_prs2] => :_slots_5_io_uop_prs2
  port [:slots_5, :io_uop_prs3] => :_slots_5_io_uop_prs3
  port [:slots_5, :io_uop_ppred] => :_slots_5_io_uop_ppred
  port [:slots_5, :io_uop_prs1_busy] => :_slots_5_io_uop_prs1_busy
  port [:slots_5, :io_uop_prs2_busy] => :_slots_5_io_uop_prs2_busy
  port [:slots_5, :io_uop_prs3_busy] => :_slots_5_io_uop_prs3_busy
  port [:slots_5, :io_uop_ppred_busy] => :_slots_5_io_uop_ppred_busy
  port [:slots_5, :io_uop_stale_pdst] => :_slots_5_io_uop_stale_pdst
  port [:slots_5, :io_uop_exception] => :_slots_5_io_uop_exception
  port [:slots_5, :io_uop_exc_cause] => :_slots_5_io_uop_exc_cause
  port [:slots_5, :io_uop_bypassable] => :_slots_5_io_uop_bypassable
  port [:slots_5, :io_uop_mem_cmd] => :_slots_5_io_uop_mem_cmd
  port [:slots_5, :io_uop_mem_size] => :_slots_5_io_uop_mem_size
  port [:slots_5, :io_uop_mem_signed] => :_slots_5_io_uop_mem_signed
  port [:slots_5, :io_uop_is_fence] => :_slots_5_io_uop_is_fence
  port [:slots_5, :io_uop_is_fencei] => :_slots_5_io_uop_is_fencei
  port [:slots_5, :io_uop_is_amo] => :_slots_5_io_uop_is_amo
  port [:slots_5, :io_uop_uses_ldq] => :_slots_5_io_uop_uses_ldq
  port [:slots_5, :io_uop_uses_stq] => :_slots_5_io_uop_uses_stq
  port [:slots_5, :io_uop_is_sys_pc2epc] => :_slots_5_io_uop_is_sys_pc2epc
  port [:slots_5, :io_uop_is_unique] => :_slots_5_io_uop_is_unique
  port [:slots_5, :io_uop_flush_on_commit] => :_slots_5_io_uop_flush_on_commit
  port [:slots_5, :io_uop_ldst_is_rs1] => :_slots_5_io_uop_ldst_is_rs1
  port [:slots_5, :io_uop_ldst] => :_slots_5_io_uop_ldst
  port [:slots_5, :io_uop_lrs1] => :_slots_5_io_uop_lrs1
  port [:slots_5, :io_uop_lrs2] => :_slots_5_io_uop_lrs2
  port [:slots_5, :io_uop_lrs3] => :_slots_5_io_uop_lrs3
  port [:slots_5, :io_uop_ldst_val] => :_slots_5_io_uop_ldst_val
  port [:slots_5, :io_uop_dst_rtype] => :_slots_5_io_uop_dst_rtype
  port [:slots_5, :io_uop_lrs1_rtype] => :_slots_5_io_uop_lrs1_rtype
  port [:slots_5, :io_uop_lrs2_rtype] => :_slots_5_io_uop_lrs2_rtype
  port [:slots_5, :io_uop_frs3_en] => :_slots_5_io_uop_frs3_en
  port [:slots_5, :io_uop_fp_val] => :_slots_5_io_uop_fp_val
  port [:slots_5, :io_uop_fp_single] => :_slots_5_io_uop_fp_single
  port [:slots_5, :io_uop_xcpt_pf_if] => :_slots_5_io_uop_xcpt_pf_if
  port [:slots_5, :io_uop_xcpt_ae_if] => :_slots_5_io_uop_xcpt_ae_if
  port [:slots_5, :io_uop_xcpt_ma_if] => :_slots_5_io_uop_xcpt_ma_if
  port [:slots_5, :io_uop_bp_debug_if] => :_slots_5_io_uop_bp_debug_if
  port [:slots_5, :io_uop_bp_xcpt_if] => :_slots_5_io_uop_bp_xcpt_if
  port [:slots_5, :io_uop_debug_fsrc] => :_slots_5_io_uop_debug_fsrc
  port [:slots_5, :io_uop_debug_tsrc] => :_slots_5_io_uop_debug_tsrc

  instance :slots_6, IssueSlot
  port :clock => [:slots_6, :clock]
  port :reset => [:slots_6, :reset]
  port [:slots_6, :io_valid] => :_slots_6_io_valid
  port [:slots_6, :io_will_be_valid] => :_slots_6_io_will_be_valid
  port [:slots_6, :io_request] => :_slots_6_io_request
  port :issue_slots_6_grant => [:slots_6, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_6, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_6, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_6, :io_kill]
  port :next_5 => [:slots_6, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_6, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_6, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_6, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_6, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_6_in_uop_valid => [:slots_6, :io_in_uop_valid]
  port :_slots_7_io_out_uop_uopc => [:slots_6, :io_in_uop_bits_uopc]
  port :_slots_7_io_out_uop_inst => [:slots_6, :io_in_uop_bits_inst]
  port :_slots_7_io_out_uop_debug_inst => [:slots_6, :io_in_uop_bits_debug_inst]
  port :_slots_7_io_out_uop_is_rvc => [:slots_6, :io_in_uop_bits_is_rvc]
  port :_slots_7_io_out_uop_debug_pc => [:slots_6, :io_in_uop_bits_debug_pc]
  port :_slots_7_io_out_uop_iq_type => [:slots_6, :io_in_uop_bits_iq_type]
  port :_slots_7_io_out_uop_fu_code => [:slots_6, :io_in_uop_bits_fu_code]
  port :_slots_7_io_out_uop_iw_state => [:slots_6, :io_in_uop_bits_iw_state]
  port :_slots_7_io_out_uop_is_br => [:slots_6, :io_in_uop_bits_is_br]
  port :_slots_7_io_out_uop_is_jalr => [:slots_6, :io_in_uop_bits_is_jalr]
  port :_slots_7_io_out_uop_is_jal => [:slots_6, :io_in_uop_bits_is_jal]
  port :_slots_7_io_out_uop_is_sfb => [:slots_6, :io_in_uop_bits_is_sfb]
  port :_slots_7_io_out_uop_br_mask => [:slots_6, :io_in_uop_bits_br_mask]
  port :_slots_7_io_out_uop_br_tag => [:slots_6, :io_in_uop_bits_br_tag]
  port :_slots_7_io_out_uop_ftq_idx => [:slots_6, :io_in_uop_bits_ftq_idx]
  port :_slots_7_io_out_uop_edge_inst => [:slots_6, :io_in_uop_bits_edge_inst]
  port :_slots_7_io_out_uop_pc_lob => [:slots_6, :io_in_uop_bits_pc_lob]
  port :_slots_7_io_out_uop_taken => [:slots_6, :io_in_uop_bits_taken]
  port :_slots_7_io_out_uop_imm_packed => [:slots_6, :io_in_uop_bits_imm_packed]
  port :_slots_7_io_out_uop_csr_addr => [:slots_6, :io_in_uop_bits_csr_addr]
  port :_slots_7_io_out_uop_rob_idx => [:slots_6, :io_in_uop_bits_rob_idx]
  port :_slots_7_io_out_uop_ldq_idx => [:slots_6, :io_in_uop_bits_ldq_idx]
  port :_slots_7_io_out_uop_stq_idx => [:slots_6, :io_in_uop_bits_stq_idx]
  port :_slots_7_io_out_uop_rxq_idx => [:slots_6, :io_in_uop_bits_rxq_idx]
  port :_slots_7_io_out_uop_pdst => [:slots_6, :io_in_uop_bits_pdst]
  port :_slots_7_io_out_uop_prs1 => [:slots_6, :io_in_uop_bits_prs1]
  port :_slots_7_io_out_uop_prs2 => [:slots_6, :io_in_uop_bits_prs2]
  port :_slots_7_io_out_uop_prs3 => [:slots_6, :io_in_uop_bits_prs3]
  port :_slots_7_io_out_uop_ppred => [:slots_6, :io_in_uop_bits_ppred]
  port :_slots_7_io_out_uop_prs1_busy => [:slots_6, :io_in_uop_bits_prs1_busy]
  port :_slots_7_io_out_uop_prs2_busy => [:slots_6, :io_in_uop_bits_prs2_busy]
  port :_slots_7_io_out_uop_prs3_busy => [:slots_6, :io_in_uop_bits_prs3_busy]
  port :_slots_7_io_out_uop_ppred_busy => [:slots_6, :io_in_uop_bits_ppred_busy]
  port :_slots_7_io_out_uop_stale_pdst => [:slots_6, :io_in_uop_bits_stale_pdst]
  port :_slots_7_io_out_uop_exception => [:slots_6, :io_in_uop_bits_exception]
  port :_slots_7_io_out_uop_exc_cause => [:slots_6, :io_in_uop_bits_exc_cause]
  port :_slots_7_io_out_uop_bypassable => [:slots_6, :io_in_uop_bits_bypassable]
  port :_slots_7_io_out_uop_mem_cmd => [:slots_6, :io_in_uop_bits_mem_cmd]
  port :_slots_7_io_out_uop_mem_size => [:slots_6, :io_in_uop_bits_mem_size]
  port :_slots_7_io_out_uop_mem_signed => [:slots_6, :io_in_uop_bits_mem_signed]
  port :_slots_7_io_out_uop_is_fence => [:slots_6, :io_in_uop_bits_is_fence]
  port :_slots_7_io_out_uop_is_fencei => [:slots_6, :io_in_uop_bits_is_fencei]
  port :_slots_7_io_out_uop_is_amo => [:slots_6, :io_in_uop_bits_is_amo]
  port :_slots_7_io_out_uop_uses_ldq => [:slots_6, :io_in_uop_bits_uses_ldq]
  port :_slots_7_io_out_uop_uses_stq => [:slots_6, :io_in_uop_bits_uses_stq]
  port :_slots_7_io_out_uop_is_sys_pc2epc => [:slots_6, :io_in_uop_bits_is_sys_pc2epc]
  port :_slots_7_io_out_uop_is_unique => [:slots_6, :io_in_uop_bits_is_unique]
  port :_slots_7_io_out_uop_flush_on_commit => [:slots_6, :io_in_uop_bits_flush_on_commit]
  port :_slots_7_io_out_uop_ldst_is_rs1 => [:slots_6, :io_in_uop_bits_ldst_is_rs1]
  port :_slots_7_io_out_uop_ldst => [:slots_6, :io_in_uop_bits_ldst]
  port :_slots_7_io_out_uop_lrs1 => [:slots_6, :io_in_uop_bits_lrs1]
  port :_slots_7_io_out_uop_lrs2 => [:slots_6, :io_in_uop_bits_lrs2]
  port :_slots_7_io_out_uop_lrs3 => [:slots_6, :io_in_uop_bits_lrs3]
  port :_slots_7_io_out_uop_ldst_val => [:slots_6, :io_in_uop_bits_ldst_val]
  port :_slots_7_io_out_uop_dst_rtype => [:slots_6, :io_in_uop_bits_dst_rtype]
  port :_slots_7_io_out_uop_lrs1_rtype => [:slots_6, :io_in_uop_bits_lrs1_rtype]
  port :_slots_7_io_out_uop_lrs2_rtype => [:slots_6, :io_in_uop_bits_lrs2_rtype]
  port :_slots_7_io_out_uop_frs3_en => [:slots_6, :io_in_uop_bits_frs3_en]
  port :_slots_7_io_out_uop_fp_val => [:slots_6, :io_in_uop_bits_fp_val]
  port :_slots_7_io_out_uop_fp_single => [:slots_6, :io_in_uop_bits_fp_single]
  port :_slots_7_io_out_uop_xcpt_pf_if => [:slots_6, :io_in_uop_bits_xcpt_pf_if]
  port :_slots_7_io_out_uop_xcpt_ae_if => [:slots_6, :io_in_uop_bits_xcpt_ae_if]
  port :_slots_7_io_out_uop_xcpt_ma_if => [:slots_6, :io_in_uop_bits_xcpt_ma_if]
  port :_slots_7_io_out_uop_bp_debug_if => [:slots_6, :io_in_uop_bits_bp_debug_if]
  port :_slots_7_io_out_uop_bp_xcpt_if => [:slots_6, :io_in_uop_bits_bp_xcpt_if]
  port :_slots_7_io_out_uop_debug_fsrc => [:slots_6, :io_in_uop_bits_debug_fsrc]
  port :_slots_7_io_out_uop_debug_tsrc => [:slots_6, :io_in_uop_bits_debug_tsrc]
  port [:slots_6, :io_out_uop_uopc] => :_slots_6_io_out_uop_uopc
  port [:slots_6, :io_out_uop_inst] => :_slots_6_io_out_uop_inst
  port [:slots_6, :io_out_uop_debug_inst] => :_slots_6_io_out_uop_debug_inst
  port [:slots_6, :io_out_uop_is_rvc] => :_slots_6_io_out_uop_is_rvc
  port [:slots_6, :io_out_uop_debug_pc] => :_slots_6_io_out_uop_debug_pc
  port [:slots_6, :io_out_uop_iq_type] => :_slots_6_io_out_uop_iq_type
  port [:slots_6, :io_out_uop_fu_code] => :_slots_6_io_out_uop_fu_code
  port [:slots_6, :io_out_uop_iw_state] => :_slots_6_io_out_uop_iw_state
  port [:slots_6, :io_out_uop_is_br] => :_slots_6_io_out_uop_is_br
  port [:slots_6, :io_out_uop_is_jalr] => :_slots_6_io_out_uop_is_jalr
  port [:slots_6, :io_out_uop_is_jal] => :_slots_6_io_out_uop_is_jal
  port [:slots_6, :io_out_uop_is_sfb] => :_slots_6_io_out_uop_is_sfb
  port [:slots_6, :io_out_uop_br_mask] => :_slots_6_io_out_uop_br_mask
  port [:slots_6, :io_out_uop_br_tag] => :_slots_6_io_out_uop_br_tag
  port [:slots_6, :io_out_uop_ftq_idx] => :_slots_6_io_out_uop_ftq_idx
  port [:slots_6, :io_out_uop_edge_inst] => :_slots_6_io_out_uop_edge_inst
  port [:slots_6, :io_out_uop_pc_lob] => :_slots_6_io_out_uop_pc_lob
  port [:slots_6, :io_out_uop_taken] => :_slots_6_io_out_uop_taken
  port [:slots_6, :io_out_uop_imm_packed] => :_slots_6_io_out_uop_imm_packed
  port [:slots_6, :io_out_uop_csr_addr] => :_slots_6_io_out_uop_csr_addr
  port [:slots_6, :io_out_uop_rob_idx] => :_slots_6_io_out_uop_rob_idx
  port [:slots_6, :io_out_uop_ldq_idx] => :_slots_6_io_out_uop_ldq_idx
  port [:slots_6, :io_out_uop_stq_idx] => :_slots_6_io_out_uop_stq_idx
  port [:slots_6, :io_out_uop_rxq_idx] => :_slots_6_io_out_uop_rxq_idx
  port [:slots_6, :io_out_uop_pdst] => :_slots_6_io_out_uop_pdst
  port [:slots_6, :io_out_uop_prs1] => :_slots_6_io_out_uop_prs1
  port [:slots_6, :io_out_uop_prs2] => :_slots_6_io_out_uop_prs2
  port [:slots_6, :io_out_uop_prs3] => :_slots_6_io_out_uop_prs3
  port [:slots_6, :io_out_uop_ppred] => :_slots_6_io_out_uop_ppred
  port [:slots_6, :io_out_uop_prs1_busy] => :_slots_6_io_out_uop_prs1_busy
  port [:slots_6, :io_out_uop_prs2_busy] => :_slots_6_io_out_uop_prs2_busy
  port [:slots_6, :io_out_uop_prs3_busy] => :_slots_6_io_out_uop_prs3_busy
  port [:slots_6, :io_out_uop_ppred_busy] => :_slots_6_io_out_uop_ppred_busy
  port [:slots_6, :io_out_uop_stale_pdst] => :_slots_6_io_out_uop_stale_pdst
  port [:slots_6, :io_out_uop_exception] => :_slots_6_io_out_uop_exception
  port [:slots_6, :io_out_uop_exc_cause] => :_slots_6_io_out_uop_exc_cause
  port [:slots_6, :io_out_uop_bypassable] => :_slots_6_io_out_uop_bypassable
  port [:slots_6, :io_out_uop_mem_cmd] => :_slots_6_io_out_uop_mem_cmd
  port [:slots_6, :io_out_uop_mem_size] => :_slots_6_io_out_uop_mem_size
  port [:slots_6, :io_out_uop_mem_signed] => :_slots_6_io_out_uop_mem_signed
  port [:slots_6, :io_out_uop_is_fence] => :_slots_6_io_out_uop_is_fence
  port [:slots_6, :io_out_uop_is_fencei] => :_slots_6_io_out_uop_is_fencei
  port [:slots_6, :io_out_uop_is_amo] => :_slots_6_io_out_uop_is_amo
  port [:slots_6, :io_out_uop_uses_ldq] => :_slots_6_io_out_uop_uses_ldq
  port [:slots_6, :io_out_uop_uses_stq] => :_slots_6_io_out_uop_uses_stq
  port [:slots_6, :io_out_uop_is_sys_pc2epc] => :_slots_6_io_out_uop_is_sys_pc2epc
  port [:slots_6, :io_out_uop_is_unique] => :_slots_6_io_out_uop_is_unique
  port [:slots_6, :io_out_uop_flush_on_commit] => :_slots_6_io_out_uop_flush_on_commit
  port [:slots_6, :io_out_uop_ldst_is_rs1] => :_slots_6_io_out_uop_ldst_is_rs1
  port [:slots_6, :io_out_uop_ldst] => :_slots_6_io_out_uop_ldst
  port [:slots_6, :io_out_uop_lrs1] => :_slots_6_io_out_uop_lrs1
  port [:slots_6, :io_out_uop_lrs2] => :_slots_6_io_out_uop_lrs2
  port [:slots_6, :io_out_uop_lrs3] => :_slots_6_io_out_uop_lrs3
  port [:slots_6, :io_out_uop_ldst_val] => :_slots_6_io_out_uop_ldst_val
  port [:slots_6, :io_out_uop_dst_rtype] => :_slots_6_io_out_uop_dst_rtype
  port [:slots_6, :io_out_uop_lrs1_rtype] => :_slots_6_io_out_uop_lrs1_rtype
  port [:slots_6, :io_out_uop_lrs2_rtype] => :_slots_6_io_out_uop_lrs2_rtype
  port [:slots_6, :io_out_uop_frs3_en] => :_slots_6_io_out_uop_frs3_en
  port [:slots_6, :io_out_uop_fp_val] => :_slots_6_io_out_uop_fp_val
  port [:slots_6, :io_out_uop_fp_single] => :_slots_6_io_out_uop_fp_single
  port [:slots_6, :io_out_uop_xcpt_pf_if] => :_slots_6_io_out_uop_xcpt_pf_if
  port [:slots_6, :io_out_uop_xcpt_ae_if] => :_slots_6_io_out_uop_xcpt_ae_if
  port [:slots_6, :io_out_uop_xcpt_ma_if] => :_slots_6_io_out_uop_xcpt_ma_if
  port [:slots_6, :io_out_uop_bp_debug_if] => :_slots_6_io_out_uop_bp_debug_if
  port [:slots_6, :io_out_uop_bp_xcpt_if] => :_slots_6_io_out_uop_bp_xcpt_if
  port [:slots_6, :io_out_uop_debug_fsrc] => :_slots_6_io_out_uop_debug_fsrc
  port [:slots_6, :io_out_uop_debug_tsrc] => :_slots_6_io_out_uop_debug_tsrc
  port [:slots_6, :io_uop_uopc] => :_slots_6_io_uop_uopc
  port [:slots_6, :io_uop_inst] => :_slots_6_io_uop_inst
  port [:slots_6, :io_uop_debug_inst] => :_slots_6_io_uop_debug_inst
  port [:slots_6, :io_uop_is_rvc] => :_slots_6_io_uop_is_rvc
  port [:slots_6, :io_uop_debug_pc] => :_slots_6_io_uop_debug_pc
  port [:slots_6, :io_uop_iq_type] => :_slots_6_io_uop_iq_type
  port [:slots_6, :io_uop_fu_code] => :_slots_6_io_uop_fu_code
  port [:slots_6, :io_uop_iw_state] => :_slots_6_io_uop_iw_state
  port [:slots_6, :io_uop_is_br] => :_slots_6_io_uop_is_br
  port [:slots_6, :io_uop_is_jalr] => :_slots_6_io_uop_is_jalr
  port [:slots_6, :io_uop_is_jal] => :_slots_6_io_uop_is_jal
  port [:slots_6, :io_uop_is_sfb] => :_slots_6_io_uop_is_sfb
  port [:slots_6, :io_uop_br_mask] => :_slots_6_io_uop_br_mask
  port [:slots_6, :io_uop_br_tag] => :_slots_6_io_uop_br_tag
  port [:slots_6, :io_uop_ftq_idx] => :_slots_6_io_uop_ftq_idx
  port [:slots_6, :io_uop_edge_inst] => :_slots_6_io_uop_edge_inst
  port [:slots_6, :io_uop_pc_lob] => :_slots_6_io_uop_pc_lob
  port [:slots_6, :io_uop_taken] => :_slots_6_io_uop_taken
  port [:slots_6, :io_uop_imm_packed] => :_slots_6_io_uop_imm_packed
  port [:slots_6, :io_uop_csr_addr] => :_slots_6_io_uop_csr_addr
  port [:slots_6, :io_uop_rob_idx] => :_slots_6_io_uop_rob_idx
  port [:slots_6, :io_uop_ldq_idx] => :_slots_6_io_uop_ldq_idx
  port [:slots_6, :io_uop_stq_idx] => :_slots_6_io_uop_stq_idx
  port [:slots_6, :io_uop_rxq_idx] => :_slots_6_io_uop_rxq_idx
  port [:slots_6, :io_uop_pdst] => :_slots_6_io_uop_pdst
  port [:slots_6, :io_uop_prs1] => :_slots_6_io_uop_prs1
  port [:slots_6, :io_uop_prs2] => :_slots_6_io_uop_prs2
  port [:slots_6, :io_uop_prs3] => :_slots_6_io_uop_prs3
  port [:slots_6, :io_uop_ppred] => :_slots_6_io_uop_ppred
  port [:slots_6, :io_uop_prs1_busy] => :_slots_6_io_uop_prs1_busy
  port [:slots_6, :io_uop_prs2_busy] => :_slots_6_io_uop_prs2_busy
  port [:slots_6, :io_uop_prs3_busy] => :_slots_6_io_uop_prs3_busy
  port [:slots_6, :io_uop_ppred_busy] => :_slots_6_io_uop_ppred_busy
  port [:slots_6, :io_uop_stale_pdst] => :_slots_6_io_uop_stale_pdst
  port [:slots_6, :io_uop_exception] => :_slots_6_io_uop_exception
  port [:slots_6, :io_uop_exc_cause] => :_slots_6_io_uop_exc_cause
  port [:slots_6, :io_uop_bypassable] => :_slots_6_io_uop_bypassable
  port [:slots_6, :io_uop_mem_cmd] => :_slots_6_io_uop_mem_cmd
  port [:slots_6, :io_uop_mem_size] => :_slots_6_io_uop_mem_size
  port [:slots_6, :io_uop_mem_signed] => :_slots_6_io_uop_mem_signed
  port [:slots_6, :io_uop_is_fence] => :_slots_6_io_uop_is_fence
  port [:slots_6, :io_uop_is_fencei] => :_slots_6_io_uop_is_fencei
  port [:slots_6, :io_uop_is_amo] => :_slots_6_io_uop_is_amo
  port [:slots_6, :io_uop_uses_ldq] => :_slots_6_io_uop_uses_ldq
  port [:slots_6, :io_uop_uses_stq] => :_slots_6_io_uop_uses_stq
  port [:slots_6, :io_uop_is_sys_pc2epc] => :_slots_6_io_uop_is_sys_pc2epc
  port [:slots_6, :io_uop_is_unique] => :_slots_6_io_uop_is_unique
  port [:slots_6, :io_uop_flush_on_commit] => :_slots_6_io_uop_flush_on_commit
  port [:slots_6, :io_uop_ldst_is_rs1] => :_slots_6_io_uop_ldst_is_rs1
  port [:slots_6, :io_uop_ldst] => :_slots_6_io_uop_ldst
  port [:slots_6, :io_uop_lrs1] => :_slots_6_io_uop_lrs1
  port [:slots_6, :io_uop_lrs2] => :_slots_6_io_uop_lrs2
  port [:slots_6, :io_uop_lrs3] => :_slots_6_io_uop_lrs3
  port [:slots_6, :io_uop_ldst_val] => :_slots_6_io_uop_ldst_val
  port [:slots_6, :io_uop_dst_rtype] => :_slots_6_io_uop_dst_rtype
  port [:slots_6, :io_uop_lrs1_rtype] => :_slots_6_io_uop_lrs1_rtype
  port [:slots_6, :io_uop_lrs2_rtype] => :_slots_6_io_uop_lrs2_rtype
  port [:slots_6, :io_uop_frs3_en] => :_slots_6_io_uop_frs3_en
  port [:slots_6, :io_uop_fp_val] => :_slots_6_io_uop_fp_val
  port [:slots_6, :io_uop_fp_single] => :_slots_6_io_uop_fp_single
  port [:slots_6, :io_uop_xcpt_pf_if] => :_slots_6_io_uop_xcpt_pf_if
  port [:slots_6, :io_uop_xcpt_ae_if] => :_slots_6_io_uop_xcpt_ae_if
  port [:slots_6, :io_uop_xcpt_ma_if] => :_slots_6_io_uop_xcpt_ma_if
  port [:slots_6, :io_uop_bp_debug_if] => :_slots_6_io_uop_bp_debug_if
  port [:slots_6, :io_uop_bp_xcpt_if] => :_slots_6_io_uop_bp_xcpt_if
  port [:slots_6, :io_uop_debug_fsrc] => :_slots_6_io_uop_debug_fsrc
  port [:slots_6, :io_uop_debug_tsrc] => :_slots_6_io_uop_debug_tsrc

  instance :slots_7, IssueSlot
  port :clock => [:slots_7, :clock]
  port :reset => [:slots_7, :reset]
  port [:slots_7, :io_valid] => :_slots_7_io_valid
  port [:slots_7, :io_will_be_valid] => :_slots_7_io_will_be_valid
  port [:slots_7, :io_request] => :_slots_7_io_request
  port :issue_slots_7_grant => [:slots_7, :io_grant]
  port :io_brupdate_b1_resolve_mask => [:slots_7, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:slots_7, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:slots_7, :io_kill]
  port :next_6 => [:slots_7, :io_clear]
  port :io_wakeup_ports_0_valid => [:slots_7, :io_wakeup_ports_0_valid]
  port :io_wakeup_ports_0_bits_pdst => [:slots_7, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeup_ports_1_valid => [:slots_7, :io_wakeup_ports_1_valid]
  port :io_wakeup_ports_1_bits_pdst => [:slots_7, :io_wakeup_ports_1_bits_pdst]
  port :issue_slots_7_in_uop_valid => [:slots_7, :io_in_uop_valid]
  port :io_dis_uops_0_bits_uopc => [:slots_7, :io_in_uop_bits_uopc]
  port :io_dis_uops_0_bits_inst => [:slots_7, :io_in_uop_bits_inst]
  port :io_dis_uops_0_bits_debug_inst => [:slots_7, :io_in_uop_bits_debug_inst]
  port :io_dis_uops_0_bits_is_rvc => [:slots_7, :io_in_uop_bits_is_rvc]
  port :io_dis_uops_0_bits_debug_pc => [:slots_7, :io_in_uop_bits_debug_pc]
  port :io_dis_uops_0_bits_iq_type => [:slots_7, :io_in_uop_bits_iq_type]
  port :io_dis_uops_0_bits_fu_code => [:slots_7, :io_in_uop_bits_fu_code]
  port :slots_7_io_in_uop_bits_iw_state => [:slots_7, :io_in_uop_bits_iw_state]
  port :io_dis_uops_0_bits_is_br => [:slots_7, :io_in_uop_bits_is_br]
  port :io_dis_uops_0_bits_is_jalr => [:slots_7, :io_in_uop_bits_is_jalr]
  port :io_dis_uops_0_bits_is_jal => [:slots_7, :io_in_uop_bits_is_jal]
  port :io_dis_uops_0_bits_is_sfb => [:slots_7, :io_in_uop_bits_is_sfb]
  port :io_dis_uops_0_bits_br_mask => [:slots_7, :io_in_uop_bits_br_mask]
  port :io_dis_uops_0_bits_br_tag => [:slots_7, :io_in_uop_bits_br_tag]
  port :io_dis_uops_0_bits_ftq_idx => [:slots_7, :io_in_uop_bits_ftq_idx]
  port :io_dis_uops_0_bits_edge_inst => [:slots_7, :io_in_uop_bits_edge_inst]
  port :io_dis_uops_0_bits_pc_lob => [:slots_7, :io_in_uop_bits_pc_lob]
  port :io_dis_uops_0_bits_taken => [:slots_7, :io_in_uop_bits_taken]
  port :io_dis_uops_0_bits_imm_packed => [:slots_7, :io_in_uop_bits_imm_packed]
  port :io_dis_uops_0_bits_csr_addr => [:slots_7, :io_in_uop_bits_csr_addr]
  port :io_dis_uops_0_bits_rob_idx => [:slots_7, :io_in_uop_bits_rob_idx]
  port :io_dis_uops_0_bits_ldq_idx => [:slots_7, :io_in_uop_bits_ldq_idx]
  port :io_dis_uops_0_bits_stq_idx => [:slots_7, :io_in_uop_bits_stq_idx]
  port :io_dis_uops_0_bits_rxq_idx => [:slots_7, :io_in_uop_bits_rxq_idx]
  port :io_dis_uops_0_bits_pdst => [:slots_7, :io_in_uop_bits_pdst]
  port :io_dis_uops_0_bits_prs1 => [:slots_7, :io_in_uop_bits_prs1]
  port :io_dis_uops_0_bits_prs2 => [:slots_7, :io_in_uop_bits_prs2]
  port :io_dis_uops_0_bits_prs3 => [:slots_7, :io_in_uop_bits_prs3]
  port :slots_7_io_in_uop_bits_ppred => [:slots_7, :io_in_uop_bits_ppred]
  port :slots_7_io_in_uop_bits_prs1_busy => [:slots_7, :io_in_uop_bits_prs1_busy]
  port :io_dis_uops_0_bits_prs2_busy => [:slots_7, :io_in_uop_bits_prs2_busy]
  port :io_dis_uops_0_bits_prs3_busy => [:slots_7, :io_in_uop_bits_prs3_busy]
  port :slots_7_io_in_uop_bits_ppred_busy => [:slots_7, :io_in_uop_bits_ppred_busy]
  port :io_dis_uops_0_bits_stale_pdst => [:slots_7, :io_in_uop_bits_stale_pdst]
  port :io_dis_uops_0_bits_exception => [:slots_7, :io_in_uop_bits_exception]
  port :io_dis_uops_0_bits_exc_cause => [:slots_7, :io_in_uop_bits_exc_cause]
  port :io_dis_uops_0_bits_bypassable => [:slots_7, :io_in_uop_bits_bypassable]
  port :io_dis_uops_0_bits_mem_cmd => [:slots_7, :io_in_uop_bits_mem_cmd]
  port :io_dis_uops_0_bits_mem_size => [:slots_7, :io_in_uop_bits_mem_size]
  port :io_dis_uops_0_bits_mem_signed => [:slots_7, :io_in_uop_bits_mem_signed]
  port :io_dis_uops_0_bits_is_fence => [:slots_7, :io_in_uop_bits_is_fence]
  port :io_dis_uops_0_bits_is_fencei => [:slots_7, :io_in_uop_bits_is_fencei]
  port :io_dis_uops_0_bits_is_amo => [:slots_7, :io_in_uop_bits_is_amo]
  port :io_dis_uops_0_bits_uses_ldq => [:slots_7, :io_in_uop_bits_uses_ldq]
  port :io_dis_uops_0_bits_uses_stq => [:slots_7, :io_in_uop_bits_uses_stq]
  port :io_dis_uops_0_bits_is_sys_pc2epc => [:slots_7, :io_in_uop_bits_is_sys_pc2epc]
  port :io_dis_uops_0_bits_is_unique => [:slots_7, :io_in_uop_bits_is_unique]
  port :io_dis_uops_0_bits_flush_on_commit => [:slots_7, :io_in_uop_bits_flush_on_commit]
  port :io_dis_uops_0_bits_ldst_is_rs1 => [:slots_7, :io_in_uop_bits_ldst_is_rs1]
  port :io_dis_uops_0_bits_ldst => [:slots_7, :io_in_uop_bits_ldst]
  port :io_dis_uops_0_bits_lrs1 => [:slots_7, :io_in_uop_bits_lrs1]
  port :io_dis_uops_0_bits_lrs2 => [:slots_7, :io_in_uop_bits_lrs2]
  port :io_dis_uops_0_bits_lrs3 => [:slots_7, :io_in_uop_bits_lrs3]
  port :io_dis_uops_0_bits_ldst_val => [:slots_7, :io_in_uop_bits_ldst_val]
  port :io_dis_uops_0_bits_dst_rtype => [:slots_7, :io_in_uop_bits_dst_rtype]
  port :slots_7_io_in_uop_bits_lrs1_rtype => [:slots_7, :io_in_uop_bits_lrs1_rtype]
  port :io_dis_uops_0_bits_lrs2_rtype => [:slots_7, :io_in_uop_bits_lrs2_rtype]
  port :io_dis_uops_0_bits_frs3_en => [:slots_7, :io_in_uop_bits_frs3_en]
  port :io_dis_uops_0_bits_fp_val => [:slots_7, :io_in_uop_bits_fp_val]
  port :io_dis_uops_0_bits_fp_single => [:slots_7, :io_in_uop_bits_fp_single]
  port :io_dis_uops_0_bits_xcpt_pf_if => [:slots_7, :io_in_uop_bits_xcpt_pf_if]
  port :io_dis_uops_0_bits_xcpt_ae_if => [:slots_7, :io_in_uop_bits_xcpt_ae_if]
  port :io_dis_uops_0_bits_xcpt_ma_if => [:slots_7, :io_in_uop_bits_xcpt_ma_if]
  port :io_dis_uops_0_bits_bp_debug_if => [:slots_7, :io_in_uop_bits_bp_debug_if]
  port :io_dis_uops_0_bits_bp_xcpt_if => [:slots_7, :io_in_uop_bits_bp_xcpt_if]
  port :io_dis_uops_0_bits_debug_fsrc => [:slots_7, :io_in_uop_bits_debug_fsrc]
  port :io_dis_uops_0_bits_debug_tsrc => [:slots_7, :io_in_uop_bits_debug_tsrc]
  port [:slots_7, :io_out_uop_uopc] => :_slots_7_io_out_uop_uopc
  port [:slots_7, :io_out_uop_inst] => :_slots_7_io_out_uop_inst
  port [:slots_7, :io_out_uop_debug_inst] => :_slots_7_io_out_uop_debug_inst
  port [:slots_7, :io_out_uop_is_rvc] => :_slots_7_io_out_uop_is_rvc
  port [:slots_7, :io_out_uop_debug_pc] => :_slots_7_io_out_uop_debug_pc
  port [:slots_7, :io_out_uop_iq_type] => :_slots_7_io_out_uop_iq_type
  port [:slots_7, :io_out_uop_fu_code] => :_slots_7_io_out_uop_fu_code
  port [:slots_7, :io_out_uop_iw_state] => :_slots_7_io_out_uop_iw_state
  port [:slots_7, :io_out_uop_is_br] => :_slots_7_io_out_uop_is_br
  port [:slots_7, :io_out_uop_is_jalr] => :_slots_7_io_out_uop_is_jalr
  port [:slots_7, :io_out_uop_is_jal] => :_slots_7_io_out_uop_is_jal
  port [:slots_7, :io_out_uop_is_sfb] => :_slots_7_io_out_uop_is_sfb
  port [:slots_7, :io_out_uop_br_mask] => :_slots_7_io_out_uop_br_mask
  port [:slots_7, :io_out_uop_br_tag] => :_slots_7_io_out_uop_br_tag
  port [:slots_7, :io_out_uop_ftq_idx] => :_slots_7_io_out_uop_ftq_idx
  port [:slots_7, :io_out_uop_edge_inst] => :_slots_7_io_out_uop_edge_inst
  port [:slots_7, :io_out_uop_pc_lob] => :_slots_7_io_out_uop_pc_lob
  port [:slots_7, :io_out_uop_taken] => :_slots_7_io_out_uop_taken
  port [:slots_7, :io_out_uop_imm_packed] => :_slots_7_io_out_uop_imm_packed
  port [:slots_7, :io_out_uop_csr_addr] => :_slots_7_io_out_uop_csr_addr
  port [:slots_7, :io_out_uop_rob_idx] => :_slots_7_io_out_uop_rob_idx
  port [:slots_7, :io_out_uop_ldq_idx] => :_slots_7_io_out_uop_ldq_idx
  port [:slots_7, :io_out_uop_stq_idx] => :_slots_7_io_out_uop_stq_idx
  port [:slots_7, :io_out_uop_rxq_idx] => :_slots_7_io_out_uop_rxq_idx
  port [:slots_7, :io_out_uop_pdst] => :_slots_7_io_out_uop_pdst
  port [:slots_7, :io_out_uop_prs1] => :_slots_7_io_out_uop_prs1
  port [:slots_7, :io_out_uop_prs2] => :_slots_7_io_out_uop_prs2
  port [:slots_7, :io_out_uop_prs3] => :_slots_7_io_out_uop_prs3
  port [:slots_7, :io_out_uop_ppred] => :_slots_7_io_out_uop_ppred
  port [:slots_7, :io_out_uop_prs1_busy] => :_slots_7_io_out_uop_prs1_busy
  port [:slots_7, :io_out_uop_prs2_busy] => :_slots_7_io_out_uop_prs2_busy
  port [:slots_7, :io_out_uop_prs3_busy] => :_slots_7_io_out_uop_prs3_busy
  port [:slots_7, :io_out_uop_ppred_busy] => :_slots_7_io_out_uop_ppred_busy
  port [:slots_7, :io_out_uop_stale_pdst] => :_slots_7_io_out_uop_stale_pdst
  port [:slots_7, :io_out_uop_exception] => :_slots_7_io_out_uop_exception
  port [:slots_7, :io_out_uop_exc_cause] => :_slots_7_io_out_uop_exc_cause
  port [:slots_7, :io_out_uop_bypassable] => :_slots_7_io_out_uop_bypassable
  port [:slots_7, :io_out_uop_mem_cmd] => :_slots_7_io_out_uop_mem_cmd
  port [:slots_7, :io_out_uop_mem_size] => :_slots_7_io_out_uop_mem_size
  port [:slots_7, :io_out_uop_mem_signed] => :_slots_7_io_out_uop_mem_signed
  port [:slots_7, :io_out_uop_is_fence] => :_slots_7_io_out_uop_is_fence
  port [:slots_7, :io_out_uop_is_fencei] => :_slots_7_io_out_uop_is_fencei
  port [:slots_7, :io_out_uop_is_amo] => :_slots_7_io_out_uop_is_amo
  port [:slots_7, :io_out_uop_uses_ldq] => :_slots_7_io_out_uop_uses_ldq
  port [:slots_7, :io_out_uop_uses_stq] => :_slots_7_io_out_uop_uses_stq
  port [:slots_7, :io_out_uop_is_sys_pc2epc] => :_slots_7_io_out_uop_is_sys_pc2epc
  port [:slots_7, :io_out_uop_is_unique] => :_slots_7_io_out_uop_is_unique
  port [:slots_7, :io_out_uop_flush_on_commit] => :_slots_7_io_out_uop_flush_on_commit
  port [:slots_7, :io_out_uop_ldst_is_rs1] => :_slots_7_io_out_uop_ldst_is_rs1
  port [:slots_7, :io_out_uop_ldst] => :_slots_7_io_out_uop_ldst
  port [:slots_7, :io_out_uop_lrs1] => :_slots_7_io_out_uop_lrs1
  port [:slots_7, :io_out_uop_lrs2] => :_slots_7_io_out_uop_lrs2
  port [:slots_7, :io_out_uop_lrs3] => :_slots_7_io_out_uop_lrs3
  port [:slots_7, :io_out_uop_ldst_val] => :_slots_7_io_out_uop_ldst_val
  port [:slots_7, :io_out_uop_dst_rtype] => :_slots_7_io_out_uop_dst_rtype
  port [:slots_7, :io_out_uop_lrs1_rtype] => :_slots_7_io_out_uop_lrs1_rtype
  port [:slots_7, :io_out_uop_lrs2_rtype] => :_slots_7_io_out_uop_lrs2_rtype
  port [:slots_7, :io_out_uop_frs3_en] => :_slots_7_io_out_uop_frs3_en
  port [:slots_7, :io_out_uop_fp_val] => :_slots_7_io_out_uop_fp_val
  port [:slots_7, :io_out_uop_fp_single] => :_slots_7_io_out_uop_fp_single
  port [:slots_7, :io_out_uop_xcpt_pf_if] => :_slots_7_io_out_uop_xcpt_pf_if
  port [:slots_7, :io_out_uop_xcpt_ae_if] => :_slots_7_io_out_uop_xcpt_ae_if
  port [:slots_7, :io_out_uop_xcpt_ma_if] => :_slots_7_io_out_uop_xcpt_ma_if
  port [:slots_7, :io_out_uop_bp_debug_if] => :_slots_7_io_out_uop_bp_debug_if
  port [:slots_7, :io_out_uop_bp_xcpt_if] => :_slots_7_io_out_uop_bp_xcpt_if
  port [:slots_7, :io_out_uop_debug_fsrc] => :_slots_7_io_out_uop_debug_fsrc
  port [:slots_7, :io_out_uop_debug_tsrc] => :_slots_7_io_out_uop_debug_tsrc
  port [:slots_7, :io_uop_uopc] => :_slots_7_io_uop_uopc
  port [:slots_7, :io_uop_inst] => :_slots_7_io_uop_inst
  port [:slots_7, :io_uop_debug_inst] => :_slots_7_io_uop_debug_inst
  port [:slots_7, :io_uop_is_rvc] => :_slots_7_io_uop_is_rvc
  port [:slots_7, :io_uop_debug_pc] => :_slots_7_io_uop_debug_pc
  port [:slots_7, :io_uop_iq_type] => :_slots_7_io_uop_iq_type
  port [:slots_7, :io_uop_fu_code] => :_slots_7_io_uop_fu_code
  port [:slots_7, :io_uop_iw_state] => :_slots_7_io_uop_iw_state
  port [:slots_7, :io_uop_is_br] => :_slots_7_io_uop_is_br
  port [:slots_7, :io_uop_is_jalr] => :_slots_7_io_uop_is_jalr
  port [:slots_7, :io_uop_is_jal] => :_slots_7_io_uop_is_jal
  port [:slots_7, :io_uop_is_sfb] => :_slots_7_io_uop_is_sfb
  port [:slots_7, :io_uop_br_mask] => :_slots_7_io_uop_br_mask
  port [:slots_7, :io_uop_br_tag] => :_slots_7_io_uop_br_tag
  port [:slots_7, :io_uop_ftq_idx] => :_slots_7_io_uop_ftq_idx
  port [:slots_7, :io_uop_edge_inst] => :_slots_7_io_uop_edge_inst
  port [:slots_7, :io_uop_pc_lob] => :_slots_7_io_uop_pc_lob
  port [:slots_7, :io_uop_taken] => :_slots_7_io_uop_taken
  port [:slots_7, :io_uop_imm_packed] => :_slots_7_io_uop_imm_packed
  port [:slots_7, :io_uop_csr_addr] => :_slots_7_io_uop_csr_addr
  port [:slots_7, :io_uop_rob_idx] => :_slots_7_io_uop_rob_idx
  port [:slots_7, :io_uop_ldq_idx] => :_slots_7_io_uop_ldq_idx
  port [:slots_7, :io_uop_stq_idx] => :_slots_7_io_uop_stq_idx
  port [:slots_7, :io_uop_rxq_idx] => :_slots_7_io_uop_rxq_idx
  port [:slots_7, :io_uop_pdst] => :_slots_7_io_uop_pdst
  port [:slots_7, :io_uop_prs1] => :_slots_7_io_uop_prs1
  port [:slots_7, :io_uop_prs2] => :_slots_7_io_uop_prs2
  port [:slots_7, :io_uop_prs3] => :_slots_7_io_uop_prs3
  port [:slots_7, :io_uop_ppred] => :_slots_7_io_uop_ppred
  port [:slots_7, :io_uop_prs1_busy] => :_slots_7_io_uop_prs1_busy
  port [:slots_7, :io_uop_prs2_busy] => :_slots_7_io_uop_prs2_busy
  port [:slots_7, :io_uop_prs3_busy] => :_slots_7_io_uop_prs3_busy
  port [:slots_7, :io_uop_ppred_busy] => :_slots_7_io_uop_ppred_busy
  port [:slots_7, :io_uop_stale_pdst] => :_slots_7_io_uop_stale_pdst
  port [:slots_7, :io_uop_exception] => :_slots_7_io_uop_exception
  port [:slots_7, :io_uop_exc_cause] => :_slots_7_io_uop_exc_cause
  port [:slots_7, :io_uop_bypassable] => :_slots_7_io_uop_bypassable
  port [:slots_7, :io_uop_mem_cmd] => :_slots_7_io_uop_mem_cmd
  port [:slots_7, :io_uop_mem_size] => :_slots_7_io_uop_mem_size
  port [:slots_7, :io_uop_mem_signed] => :_slots_7_io_uop_mem_signed
  port [:slots_7, :io_uop_is_fence] => :_slots_7_io_uop_is_fence
  port [:slots_7, :io_uop_is_fencei] => :_slots_7_io_uop_is_fencei
  port [:slots_7, :io_uop_is_amo] => :_slots_7_io_uop_is_amo
  port [:slots_7, :io_uop_uses_ldq] => :_slots_7_io_uop_uses_ldq
  port [:slots_7, :io_uop_uses_stq] => :_slots_7_io_uop_uses_stq
  port [:slots_7, :io_uop_is_sys_pc2epc] => :_slots_7_io_uop_is_sys_pc2epc
  port [:slots_7, :io_uop_is_unique] => :_slots_7_io_uop_is_unique
  port [:slots_7, :io_uop_flush_on_commit] => :_slots_7_io_uop_flush_on_commit
  port [:slots_7, :io_uop_ldst_is_rs1] => :_slots_7_io_uop_ldst_is_rs1
  port [:slots_7, :io_uop_ldst] => :_slots_7_io_uop_ldst
  port [:slots_7, :io_uop_lrs1] => :_slots_7_io_uop_lrs1
  port [:slots_7, :io_uop_lrs2] => :_slots_7_io_uop_lrs2
  port [:slots_7, :io_uop_lrs3] => :_slots_7_io_uop_lrs3
  port [:slots_7, :io_uop_ldst_val] => :_slots_7_io_uop_ldst_val
  port [:slots_7, :io_uop_dst_rtype] => :_slots_7_io_uop_dst_rtype
  port [:slots_7, :io_uop_lrs1_rtype] => :_slots_7_io_uop_lrs1_rtype
  port [:slots_7, :io_uop_lrs2_rtype] => :_slots_7_io_uop_lrs2_rtype
  port [:slots_7, :io_uop_frs3_en] => :_slots_7_io_uop_frs3_en
  port [:slots_7, :io_uop_fp_val] => :_slots_7_io_uop_fp_val
  port [:slots_7, :io_uop_fp_single] => :_slots_7_io_uop_fp_single
  port [:slots_7, :io_uop_xcpt_pf_if] => :_slots_7_io_uop_xcpt_pf_if
  port [:slots_7, :io_uop_xcpt_ae_if] => :_slots_7_io_uop_xcpt_ae_if
  port [:slots_7, :io_uop_xcpt_ma_if] => :_slots_7_io_uop_xcpt_ma_if
  port [:slots_7, :io_uop_bp_debug_if] => :_slots_7_io_uop_bp_debug_if
  port [:slots_7, :io_uop_bp_xcpt_if] => :_slots_7_io_uop_bp_xcpt_if
  port [:slots_7, :io_uop_debug_fsrc] => :_slots_7_io_uop_debug_fsrc
  port [:slots_7, :io_uop_debug_tsrc] => :_slots_7_io_uop_debug_tsrc

  sequential clock: :clock do
    _io_dis_uops_0_ready_reg_1 = cat(
      lit(0, width: 1),
      (((~_slots_1_io_will_be_valid) | (~_slots_0_io_valid)) & (~issue_slots_1_in_uop_valid))
    )
    _io_dis_uops_0_ready_reg_2 = (cat(lit(0, width: 1), ((~_slots_0_io_will_be_valid) & (~issue_slots_0_in_uop_valid))) + _io_dis_uops_0_ready_reg_1).resize(2)
    _io_dis_uops_0_ready_reg_3 = cat(
      lit(0, width: 1), (((~_slots_2_io_will_be_valid) | next_1) & (~issue_slots_2_in_uop_valid))
    )
    _io_dis_uops_0_ready_reg_4 = cat(
      lit(0, width: 1), (((~_slots_3_io_will_be_valid) | next_2) & (~issue_slots_3_in_uop_valid))
    )
    _io_dis_uops_0_ready_reg_5 = (cat(lit(0, width: 1), _io_dis_uops_0_ready_reg_2) + cat(lit(0, width: 1), (_io_dis_uops_0_ready_reg_3 + _io_dis_uops_0_ready_reg_4).resize(2))).resize(3)
    _io_dis_uops_0_ready_reg_6 = cat(
      lit(0, width: 1), (((~_slots_4_io_will_be_valid) | next_3) & (~issue_slots_4_in_uop_valid))
    )
    _io_dis_uops_0_ready_reg_7 = cat(
      lit(0, width: 1), (((~_slots_5_io_will_be_valid) | next_4) & (~issue_slots_5_in_uop_valid))
    )
    _io_dis_uops_0_ready_reg_8 = cat(
      lit(0, width: 1), (((~_slots_6_io_will_be_valid) | next_5) & (~issue_slots_6_in_uop_valid))
    )
    _io_dis_uops_0_ready_reg_9 = cat(
      lit(0, width: 1), (((~_slots_7_io_will_be_valid) | next_6) & (~issue_slots_7_in_uop_valid))
    )
    _io_dis_uops_0_ready_reg_10 = (cat(lit(0, width: 1), (_io_dis_uops_0_ready_reg_6 + _io_dis_uops_0_ready_reg_7).resize(2)) + cat(lit(0, width: 1), (_io_dis_uops_0_ready_reg_8 + _io_dis_uops_0_ready_reg_9).resize(2))).resize(3)
    _io_dis_uops_0_ready_reg_11 = (cat(lit(0, width: 1), _io_dis_uops_0_ready_reg_5) + cat(lit(0, width: 1), _io_dis_uops_0_ready_reg_10)).resize(4)
    io_dis_uops_0_ready_REG <= reduce_or(_io_dis_uops_0_ready_reg_11)
  end

  behavior do
    _GEN <= (io_dis_uops_0_bits_uopc == lit(2, width: 7))
    _count_12 = cat(
      lit(0, width: 1),
      (cat(lit(0, width: 1), _slots_0_io_valid) + cat(lit(0, width: 1), _slots_1_io_valid)).resize(2)
    )
    _count_13 = cat(
      lit(0, width: 1),
      (cat(lit(0, width: 1), _slots_2_io_valid) + cat(lit(0, width: 1), _slots_3_io_valid)).resize(2)
    )
    _count_14 = cat(
      lit(0, width: 1),
      (cat(lit(0, width: 1), _slots_4_io_valid) + cat(lit(0, width: 1), _slots_5_io_valid)).resize(2)
    )
    _count_15 = cat(
      lit(0, width: 1),
      (cat(lit(0, width: 1), _slots_6_io_valid) + cat(lit(0, width: 1), _slots_7_io_valid)).resize(2)
    )
    count <= (cat(lit(0, width: 1), (_count_12 + _count_13).resize(3)) + cat(lit(0, width: 1), (_count_14 + _count_15).resize(3))).resize(4)
    _GEN_1 <= (_slots_0_io_valid & (~_slots_1_io_valid))
    next_1 <= (_GEN_1 | ((~_GEN_1) & (~_slots_0_io_valid)))
    _GEN_2 <= ((~next_1) & (~_slots_2_io_valid))
    next_2 <= (_GEN_2 | ((~_GEN_2) & next_1))
    _GEN_3 <= ((~next_2) & (~_slots_3_io_valid))
    next_3 <= (_GEN_3 | ((~_GEN_3) & next_2))
    _GEN_4 <= ((~next_3) & (~_slots_4_io_valid))
    next_4 <= (_GEN_4 | ((~_GEN_4) & next_3))
    _GEN_5 <= ((~next_4) & (~_slots_5_io_valid))
    next_5 <= (_GEN_5 | ((~_GEN_5) & next_4))
    _GEN_6 <= ((~next_5) & (~_slots_6_io_valid))
    next_6 <= (_GEN_6 | ((~_GEN_6) & next_5))
    _GEN_7 <= ((~next_6) & (~_slots_7_io_valid))
    issue_slots_0_in_uop_valid <= ((~_slots_0_io_valid) & _slots_1_io_will_be_valid)
    issue_slots_1_in_uop_valid <= (next_1 & _slots_2_io_will_be_valid)
    issue_slots_2_in_uop_valid <= (next_2 & _slots_3_io_will_be_valid)
    issue_slots_3_in_uop_valid <= (next_3 & _slots_4_io_will_be_valid)
    issue_slots_4_in_uop_valid <= (next_4 & _slots_5_io_will_be_valid)
    issue_slots_5_in_uop_valid <= (next_5 & _slots_6_io_will_be_valid)
    issue_slots_6_in_uop_valid <= (next_6 & _slots_7_io_will_be_valid)
    _issue_slots_7_in_uop_valid_16 = ((((_GEN_7 | ((~_GEN_7) & next_6)) & io_dis_uops_0_valid) & (~io_dis_uops_0_bits_exception)) & (~io_dis_uops_0_bits_is_fence))
    issue_slots_7_in_uop_valid <= (_issue_slots_7_in_uop_valid_16 & (~io_dis_uops_0_bits_is_fencei))
    issue_slots_0_grant <= (_slots_0_io_request & reduce_or((_slots_0_io_uop_fu_code & io_fu_types_0)))
    _GEN_8 <= (_slots_1_io_request & reduce_or((_slots_1_io_uop_fu_code & io_fu_types_0)))
    issue_slots_1_grant <= (_GEN_8 & (~issue_slots_0_grant))
    _GEN_9 <= (_GEN_8 | issue_slots_0_grant)
    _GEN_10 <= (_slots_2_io_request & reduce_or((_slots_2_io_uop_fu_code & io_fu_types_0)))
    issue_slots_2_grant <= (_GEN_10 & (~_GEN_9))
    _GEN_11 <= (_GEN_10 | _GEN_9)
    _GEN_12 <= (_slots_3_io_request & reduce_or((_slots_3_io_uop_fu_code & io_fu_types_0)))
    issue_slots_3_grant <= (_GEN_12 & (~_GEN_11))
    _GEN_13 <= (_GEN_12 | _GEN_11)
    _GEN_14 <= (_slots_4_io_request & reduce_or((_slots_4_io_uop_fu_code & io_fu_types_0)))
    issue_slots_4_grant <= (_GEN_14 & (~_GEN_13))
    _GEN_15 <= (_GEN_14 | _GEN_13)
    _GEN_16 <= (_slots_5_io_request & reduce_or((_slots_5_io_uop_fu_code & io_fu_types_0)))
    issue_slots_5_grant <= (_GEN_16 & (~_GEN_15))
    _GEN_17 <= (_GEN_16 | _GEN_15)
    _GEN_18 <= (_slots_6_io_request & reduce_or((_slots_6_io_uop_fu_code & io_fu_types_0)))
    issue_slots_6_grant <= (_GEN_18 & (~_GEN_17))
    issue_slots_7_grant <= ((_slots_7_io_request & reduce_or((_slots_7_io_uop_fu_code & io_fu_types_0))) & (~(_GEN_18 | _GEN_17)))
    io_dis_uops_0_ready <= io_dis_uops_0_ready_REG
    _io_iss_valids_0_17 = ((((issue_slots_7_grant | issue_slots_6_grant) | issue_slots_5_grant) | issue_slots_4_grant) | issue_slots_3_grant)
    io_iss_valids_0 <= (((_io_iss_valids_0_17 | issue_slots_2_grant) | issue_slots_1_grant) | issue_slots_0_grant)
    _io_iss_uops_0_uopc_18 = mux(issue_slots_1_grant, _slots_1_io_uop_uopc, mux(issue_slots_0_grant, _slots_0_io_uop_uopc, lit(0, width: 7)))
    _io_iss_uops_0_uopc_19 = mux(issue_slots_3_grant, _slots_3_io_uop_uopc, mux(issue_slots_2_grant, _slots_2_io_uop_uopc, _io_iss_uops_0_uopc_18))
    _io_iss_uops_0_uopc_20 = mux(issue_slots_5_grant, _slots_5_io_uop_uopc, mux(issue_slots_4_grant, _slots_4_io_uop_uopc, _io_iss_uops_0_uopc_19))
    io_iss_uops_0_uopc <= mux(issue_slots_7_grant, _slots_7_io_uop_uopc, mux(issue_slots_6_grant, _slots_6_io_uop_uopc, _io_iss_uops_0_uopc_20))
    _io_iss_uops_0_inst_21 = mux(issue_slots_1_grant, _slots_1_io_uop_inst, mux(issue_slots_0_grant, _slots_0_io_uop_inst, lit(0, width: 32)))
    _io_iss_uops_0_inst_22 = mux(issue_slots_3_grant, _slots_3_io_uop_inst, mux(issue_slots_2_grant, _slots_2_io_uop_inst, _io_iss_uops_0_inst_21))
    _io_iss_uops_0_inst_23 = mux(issue_slots_5_grant, _slots_5_io_uop_inst, mux(issue_slots_4_grant, _slots_4_io_uop_inst, _io_iss_uops_0_inst_22))
    io_iss_uops_0_inst <= mux(issue_slots_7_grant, _slots_7_io_uop_inst, mux(issue_slots_6_grant, _slots_6_io_uop_inst, _io_iss_uops_0_inst_23))
    _io_iss_uops_0_debug_inst_24 = mux(issue_slots_1_grant, _slots_1_io_uop_debug_inst, mux(issue_slots_0_grant, _slots_0_io_uop_debug_inst, lit(0, width: 32)))
    _io_iss_uops_0_debug_inst_25 = mux(issue_slots_3_grant, _slots_3_io_uop_debug_inst, mux(issue_slots_2_grant, _slots_2_io_uop_debug_inst, _io_iss_uops_0_debug_inst_24))
    _io_iss_uops_0_debug_inst_26 = mux(issue_slots_5_grant, _slots_5_io_uop_debug_inst, mux(issue_slots_4_grant, _slots_4_io_uop_debug_inst, _io_iss_uops_0_debug_inst_25))
    io_iss_uops_0_debug_inst <= mux(issue_slots_7_grant, _slots_7_io_uop_debug_inst, mux(issue_slots_6_grant, _slots_6_io_uop_debug_inst, _io_iss_uops_0_debug_inst_26))
    _io_iss_uops_0_is_rvc_27 = mux(issue_slots_1_grant, _slots_1_io_uop_is_rvc, (issue_slots_0_grant & _slots_0_io_uop_is_rvc))
    _io_iss_uops_0_is_rvc_28 = mux(issue_slots_3_grant, _slots_3_io_uop_is_rvc, mux(issue_slots_2_grant, _slots_2_io_uop_is_rvc, _io_iss_uops_0_is_rvc_27))
    _io_iss_uops_0_is_rvc_29 = mux(issue_slots_5_grant, _slots_5_io_uop_is_rvc, mux(issue_slots_4_grant, _slots_4_io_uop_is_rvc, _io_iss_uops_0_is_rvc_28))
    io_iss_uops_0_is_rvc <= mux(issue_slots_7_grant, _slots_7_io_uop_is_rvc, mux(issue_slots_6_grant, _slots_6_io_uop_is_rvc, _io_iss_uops_0_is_rvc_29))
    _io_iss_uops_0_debug_pc_30 = mux(issue_slots_1_grant, _slots_1_io_uop_debug_pc, mux(issue_slots_0_grant, _slots_0_io_uop_debug_pc, lit(0, width: 40)))
    _io_iss_uops_0_debug_pc_31 = mux(issue_slots_3_grant, _slots_3_io_uop_debug_pc, mux(issue_slots_2_grant, _slots_2_io_uop_debug_pc, _io_iss_uops_0_debug_pc_30))
    _io_iss_uops_0_debug_pc_32 = mux(issue_slots_5_grant, _slots_5_io_uop_debug_pc, mux(issue_slots_4_grant, _slots_4_io_uop_debug_pc, _io_iss_uops_0_debug_pc_31))
    io_iss_uops_0_debug_pc <= mux(issue_slots_7_grant, _slots_7_io_uop_debug_pc, mux(issue_slots_6_grant, _slots_6_io_uop_debug_pc, _io_iss_uops_0_debug_pc_32))
    _io_iss_uops_0_iq_type_33 = mux(issue_slots_1_grant, _slots_1_io_uop_iq_type, mux(issue_slots_0_grant, _slots_0_io_uop_iq_type, lit(0, width: 3)))
    _io_iss_uops_0_iq_type_34 = mux(issue_slots_3_grant, _slots_3_io_uop_iq_type, mux(issue_slots_2_grant, _slots_2_io_uop_iq_type, _io_iss_uops_0_iq_type_33))
    _io_iss_uops_0_iq_type_35 = mux(issue_slots_5_grant, _slots_5_io_uop_iq_type, mux(issue_slots_4_grant, _slots_4_io_uop_iq_type, _io_iss_uops_0_iq_type_34))
    io_iss_uops_0_iq_type <= mux(issue_slots_7_grant, _slots_7_io_uop_iq_type, mux(issue_slots_6_grant, _slots_6_io_uop_iq_type, _io_iss_uops_0_iq_type_35))
    _io_iss_uops_0_fu_code_36 = mux(issue_slots_1_grant, _slots_1_io_uop_fu_code, mux(issue_slots_0_grant, _slots_0_io_uop_fu_code, lit(0, width: 10)))
    _io_iss_uops_0_fu_code_37 = mux(issue_slots_3_grant, _slots_3_io_uop_fu_code, mux(issue_slots_2_grant, _slots_2_io_uop_fu_code, _io_iss_uops_0_fu_code_36))
    _io_iss_uops_0_fu_code_38 = mux(issue_slots_5_grant, _slots_5_io_uop_fu_code, mux(issue_slots_4_grant, _slots_4_io_uop_fu_code, _io_iss_uops_0_fu_code_37))
    io_iss_uops_0_fu_code <= mux(issue_slots_7_grant, _slots_7_io_uop_fu_code, mux(issue_slots_6_grant, _slots_6_io_uop_fu_code, _io_iss_uops_0_fu_code_38))
    _io_iss_uops_0_iw_state_39 = mux(issue_slots_1_grant, _slots_1_io_uop_iw_state, mux(issue_slots_0_grant, _slots_0_io_uop_iw_state, lit(0, width: 2)))
    _io_iss_uops_0_iw_state_40 = mux(issue_slots_3_grant, _slots_3_io_uop_iw_state, mux(issue_slots_2_grant, _slots_2_io_uop_iw_state, _io_iss_uops_0_iw_state_39))
    _io_iss_uops_0_iw_state_41 = mux(issue_slots_5_grant, _slots_5_io_uop_iw_state, mux(issue_slots_4_grant, _slots_4_io_uop_iw_state, _io_iss_uops_0_iw_state_40))
    io_iss_uops_0_iw_state <= mux(issue_slots_7_grant, _slots_7_io_uop_iw_state, mux(issue_slots_6_grant, _slots_6_io_uop_iw_state, _io_iss_uops_0_iw_state_41))
    _io_iss_uops_0_is_br_42 = mux(issue_slots_2_grant, _slots_2_io_uop_is_br, mux(issue_slots_1_grant, _slots_1_io_uop_is_br, (issue_slots_0_grant & _slots_0_io_uop_is_br)))
    _io_iss_uops_0_is_br_43 = mux(issue_slots_4_grant, _slots_4_io_uop_is_br, mux(issue_slots_3_grant, _slots_3_io_uop_is_br, _io_iss_uops_0_is_br_42))
    _io_iss_uops_0_is_br_44 = mux(issue_slots_6_grant, _slots_6_io_uop_is_br, mux(issue_slots_5_grant, _slots_5_io_uop_is_br, _io_iss_uops_0_is_br_43))
    io_iss_uops_0_is_br <= mux(issue_slots_7_grant, _slots_7_io_uop_is_br, _io_iss_uops_0_is_br_44)
    _io_iss_uops_0_is_jalr_45 = mux(issue_slots_1_grant, _slots_1_io_uop_is_jalr, (issue_slots_0_grant & _slots_0_io_uop_is_jalr))
    _io_iss_uops_0_is_jalr_46 = mux(issue_slots_3_grant, _slots_3_io_uop_is_jalr, mux(issue_slots_2_grant, _slots_2_io_uop_is_jalr, _io_iss_uops_0_is_jalr_45))
    _io_iss_uops_0_is_jalr_47 = mux(issue_slots_5_grant, _slots_5_io_uop_is_jalr, mux(issue_slots_4_grant, _slots_4_io_uop_is_jalr, _io_iss_uops_0_is_jalr_46))
    io_iss_uops_0_is_jalr <= mux(issue_slots_7_grant, _slots_7_io_uop_is_jalr, mux(issue_slots_6_grant, _slots_6_io_uop_is_jalr, _io_iss_uops_0_is_jalr_47))
    _io_iss_uops_0_is_jal_48 = mux(issue_slots_1_grant, _slots_1_io_uop_is_jal, (issue_slots_0_grant & _slots_0_io_uop_is_jal))
    _io_iss_uops_0_is_jal_49 = mux(issue_slots_3_grant, _slots_3_io_uop_is_jal, mux(issue_slots_2_grant, _slots_2_io_uop_is_jal, _io_iss_uops_0_is_jal_48))
    _io_iss_uops_0_is_jal_50 = mux(issue_slots_5_grant, _slots_5_io_uop_is_jal, mux(issue_slots_4_grant, _slots_4_io_uop_is_jal, _io_iss_uops_0_is_jal_49))
    io_iss_uops_0_is_jal <= mux(issue_slots_7_grant, _slots_7_io_uop_is_jal, mux(issue_slots_6_grant, _slots_6_io_uop_is_jal, _io_iss_uops_0_is_jal_50))
    _io_iss_uops_0_is_sfb_51 = mux(issue_slots_1_grant, _slots_1_io_uop_is_sfb, (issue_slots_0_grant & _slots_0_io_uop_is_sfb))
    _io_iss_uops_0_is_sfb_52 = mux(issue_slots_3_grant, _slots_3_io_uop_is_sfb, mux(issue_slots_2_grant, _slots_2_io_uop_is_sfb, _io_iss_uops_0_is_sfb_51))
    _io_iss_uops_0_is_sfb_53 = mux(issue_slots_5_grant, _slots_5_io_uop_is_sfb, mux(issue_slots_4_grant, _slots_4_io_uop_is_sfb, _io_iss_uops_0_is_sfb_52))
    io_iss_uops_0_is_sfb <= mux(issue_slots_7_grant, _slots_7_io_uop_is_sfb, mux(issue_slots_6_grant, _slots_6_io_uop_is_sfb, _io_iss_uops_0_is_sfb_53))
    _io_iss_uops_0_br_mask_54 = mux(issue_slots_1_grant, _slots_1_io_uop_br_mask, mux(issue_slots_0_grant, _slots_0_io_uop_br_mask, lit(0, width: 8)))
    _io_iss_uops_0_br_mask_55 = mux(issue_slots_3_grant, _slots_3_io_uop_br_mask, mux(issue_slots_2_grant, _slots_2_io_uop_br_mask, _io_iss_uops_0_br_mask_54))
    _io_iss_uops_0_br_mask_56 = mux(issue_slots_5_grant, _slots_5_io_uop_br_mask, mux(issue_slots_4_grant, _slots_4_io_uop_br_mask, _io_iss_uops_0_br_mask_55))
    io_iss_uops_0_br_mask <= mux(issue_slots_7_grant, _slots_7_io_uop_br_mask, mux(issue_slots_6_grant, _slots_6_io_uop_br_mask, _io_iss_uops_0_br_mask_56))
    _io_iss_uops_0_br_tag_57 = mux(issue_slots_1_grant, _slots_1_io_uop_br_tag, mux(issue_slots_0_grant, _slots_0_io_uop_br_tag, lit(0, width: 3)))
    _io_iss_uops_0_br_tag_58 = mux(issue_slots_3_grant, _slots_3_io_uop_br_tag, mux(issue_slots_2_grant, _slots_2_io_uop_br_tag, _io_iss_uops_0_br_tag_57))
    _io_iss_uops_0_br_tag_59 = mux(issue_slots_5_grant, _slots_5_io_uop_br_tag, mux(issue_slots_4_grant, _slots_4_io_uop_br_tag, _io_iss_uops_0_br_tag_58))
    io_iss_uops_0_br_tag <= mux(issue_slots_7_grant, _slots_7_io_uop_br_tag, mux(issue_slots_6_grant, _slots_6_io_uop_br_tag, _io_iss_uops_0_br_tag_59))
    _io_iss_uops_0_ftq_idx_60 = mux(issue_slots_1_grant, _slots_1_io_uop_ftq_idx, mux(issue_slots_0_grant, _slots_0_io_uop_ftq_idx, lit(0, width: 4)))
    _io_iss_uops_0_ftq_idx_61 = mux(issue_slots_3_grant, _slots_3_io_uop_ftq_idx, mux(issue_slots_2_grant, _slots_2_io_uop_ftq_idx, _io_iss_uops_0_ftq_idx_60))
    _io_iss_uops_0_ftq_idx_62 = mux(issue_slots_5_grant, _slots_5_io_uop_ftq_idx, mux(issue_slots_4_grant, _slots_4_io_uop_ftq_idx, _io_iss_uops_0_ftq_idx_61))
    io_iss_uops_0_ftq_idx <= mux(issue_slots_7_grant, _slots_7_io_uop_ftq_idx, mux(issue_slots_6_grant, _slots_6_io_uop_ftq_idx, _io_iss_uops_0_ftq_idx_62))
    _io_iss_uops_0_edge_inst_63 = mux(issue_slots_1_grant, _slots_1_io_uop_edge_inst, (issue_slots_0_grant & _slots_0_io_uop_edge_inst))
    _io_iss_uops_0_edge_inst_64 = mux(issue_slots_3_grant, _slots_3_io_uop_edge_inst, mux(issue_slots_2_grant, _slots_2_io_uop_edge_inst, _io_iss_uops_0_edge_inst_63))
    _io_iss_uops_0_edge_inst_65 = mux(issue_slots_5_grant, _slots_5_io_uop_edge_inst, mux(issue_slots_4_grant, _slots_4_io_uop_edge_inst, _io_iss_uops_0_edge_inst_64))
    io_iss_uops_0_edge_inst <= mux(issue_slots_7_grant, _slots_7_io_uop_edge_inst, mux(issue_slots_6_grant, _slots_6_io_uop_edge_inst, _io_iss_uops_0_edge_inst_65))
    _io_iss_uops_0_pc_lob_66 = mux(issue_slots_1_grant, _slots_1_io_uop_pc_lob, mux(issue_slots_0_grant, _slots_0_io_uop_pc_lob, lit(0, width: 6)))
    _io_iss_uops_0_pc_lob_67 = mux(issue_slots_3_grant, _slots_3_io_uop_pc_lob, mux(issue_slots_2_grant, _slots_2_io_uop_pc_lob, _io_iss_uops_0_pc_lob_66))
    _io_iss_uops_0_pc_lob_68 = mux(issue_slots_5_grant, _slots_5_io_uop_pc_lob, mux(issue_slots_4_grant, _slots_4_io_uop_pc_lob, _io_iss_uops_0_pc_lob_67))
    io_iss_uops_0_pc_lob <= mux(issue_slots_7_grant, _slots_7_io_uop_pc_lob, mux(issue_slots_6_grant, _slots_6_io_uop_pc_lob, _io_iss_uops_0_pc_lob_68))
    _io_iss_uops_0_taken_69 = mux(issue_slots_2_grant, _slots_2_io_uop_taken, mux(issue_slots_1_grant, _slots_1_io_uop_taken, (issue_slots_0_grant & _slots_0_io_uop_taken)))
    _io_iss_uops_0_taken_70 = mux(issue_slots_4_grant, _slots_4_io_uop_taken, mux(issue_slots_3_grant, _slots_3_io_uop_taken, _io_iss_uops_0_taken_69))
    _io_iss_uops_0_taken_71 = mux(issue_slots_6_grant, _slots_6_io_uop_taken, mux(issue_slots_5_grant, _slots_5_io_uop_taken, _io_iss_uops_0_taken_70))
    io_iss_uops_0_taken <= mux(issue_slots_7_grant, _slots_7_io_uop_taken, _io_iss_uops_0_taken_71)
    _io_iss_uops_0_imm_packed_72 = mux(issue_slots_1_grant, _slots_1_io_uop_imm_packed, mux(issue_slots_0_grant, _slots_0_io_uop_imm_packed, lit(0, width: 20)))
    _io_iss_uops_0_imm_packed_73 = mux(issue_slots_3_grant, _slots_3_io_uop_imm_packed, mux(issue_slots_2_grant, _slots_2_io_uop_imm_packed, _io_iss_uops_0_imm_packed_72))
    _io_iss_uops_0_imm_packed_74 = mux(issue_slots_5_grant, _slots_5_io_uop_imm_packed, mux(issue_slots_4_grant, _slots_4_io_uop_imm_packed, _io_iss_uops_0_imm_packed_73))
    io_iss_uops_0_imm_packed <= mux(issue_slots_7_grant, _slots_7_io_uop_imm_packed, mux(issue_slots_6_grant, _slots_6_io_uop_imm_packed, _io_iss_uops_0_imm_packed_74))
    _io_iss_uops_0_csr_addr_75 = mux(issue_slots_1_grant, _slots_1_io_uop_csr_addr, mux(issue_slots_0_grant, _slots_0_io_uop_csr_addr, lit(0, width: 12)))
    _io_iss_uops_0_csr_addr_76 = mux(issue_slots_3_grant, _slots_3_io_uop_csr_addr, mux(issue_slots_2_grant, _slots_2_io_uop_csr_addr, _io_iss_uops_0_csr_addr_75))
    _io_iss_uops_0_csr_addr_77 = mux(issue_slots_5_grant, _slots_5_io_uop_csr_addr, mux(issue_slots_4_grant, _slots_4_io_uop_csr_addr, _io_iss_uops_0_csr_addr_76))
    io_iss_uops_0_csr_addr <= mux(issue_slots_7_grant, _slots_7_io_uop_csr_addr, mux(issue_slots_6_grant, _slots_6_io_uop_csr_addr, _io_iss_uops_0_csr_addr_77))
    _io_iss_uops_0_rob_idx_78 = mux(issue_slots_1_grant, _slots_1_io_uop_rob_idx, mux(issue_slots_0_grant, _slots_0_io_uop_rob_idx, lit(0, width: 5)))
    _io_iss_uops_0_rob_idx_79 = mux(issue_slots_3_grant, _slots_3_io_uop_rob_idx, mux(issue_slots_2_grant, _slots_2_io_uop_rob_idx, _io_iss_uops_0_rob_idx_78))
    _io_iss_uops_0_rob_idx_80 = mux(issue_slots_5_grant, _slots_5_io_uop_rob_idx, mux(issue_slots_4_grant, _slots_4_io_uop_rob_idx, _io_iss_uops_0_rob_idx_79))
    io_iss_uops_0_rob_idx <= mux(issue_slots_7_grant, _slots_7_io_uop_rob_idx, mux(issue_slots_6_grant, _slots_6_io_uop_rob_idx, _io_iss_uops_0_rob_idx_80))
    _io_iss_uops_0_ldq_idx_81 = mux(issue_slots_1_grant, _slots_1_io_uop_ldq_idx, mux(issue_slots_0_grant, _slots_0_io_uop_ldq_idx, lit(0, width: 3)))
    _io_iss_uops_0_ldq_idx_82 = mux(issue_slots_3_grant, _slots_3_io_uop_ldq_idx, mux(issue_slots_2_grant, _slots_2_io_uop_ldq_idx, _io_iss_uops_0_ldq_idx_81))
    _io_iss_uops_0_ldq_idx_83 = mux(issue_slots_5_grant, _slots_5_io_uop_ldq_idx, mux(issue_slots_4_grant, _slots_4_io_uop_ldq_idx, _io_iss_uops_0_ldq_idx_82))
    io_iss_uops_0_ldq_idx <= mux(issue_slots_7_grant, _slots_7_io_uop_ldq_idx, mux(issue_slots_6_grant, _slots_6_io_uop_ldq_idx, _io_iss_uops_0_ldq_idx_83))
    _io_iss_uops_0_stq_idx_84 = mux(issue_slots_1_grant, _slots_1_io_uop_stq_idx, mux(issue_slots_0_grant, _slots_0_io_uop_stq_idx, lit(0, width: 3)))
    _io_iss_uops_0_stq_idx_85 = mux(issue_slots_3_grant, _slots_3_io_uop_stq_idx, mux(issue_slots_2_grant, _slots_2_io_uop_stq_idx, _io_iss_uops_0_stq_idx_84))
    _io_iss_uops_0_stq_idx_86 = mux(issue_slots_5_grant, _slots_5_io_uop_stq_idx, mux(issue_slots_4_grant, _slots_4_io_uop_stq_idx, _io_iss_uops_0_stq_idx_85))
    io_iss_uops_0_stq_idx <= mux(issue_slots_7_grant, _slots_7_io_uop_stq_idx, mux(issue_slots_6_grant, _slots_6_io_uop_stq_idx, _io_iss_uops_0_stq_idx_86))
    _io_iss_uops_0_rxq_idx_87 = mux(issue_slots_1_grant, _slots_1_io_uop_rxq_idx, mux(issue_slots_0_grant, _slots_0_io_uop_rxq_idx, lit(0, width: 2)))
    _io_iss_uops_0_rxq_idx_88 = mux(issue_slots_3_grant, _slots_3_io_uop_rxq_idx, mux(issue_slots_2_grant, _slots_2_io_uop_rxq_idx, _io_iss_uops_0_rxq_idx_87))
    _io_iss_uops_0_rxq_idx_89 = mux(issue_slots_5_grant, _slots_5_io_uop_rxq_idx, mux(issue_slots_4_grant, _slots_4_io_uop_rxq_idx, _io_iss_uops_0_rxq_idx_88))
    io_iss_uops_0_rxq_idx <= mux(issue_slots_7_grant, _slots_7_io_uop_rxq_idx, mux(issue_slots_6_grant, _slots_6_io_uop_rxq_idx, _io_iss_uops_0_rxq_idx_89))
    _io_iss_uops_0_pdst_90 = mux(issue_slots_1_grant, _slots_1_io_uop_pdst, mux(issue_slots_0_grant, _slots_0_io_uop_pdst, lit(0, width: 6)))
    _io_iss_uops_0_pdst_91 = mux(issue_slots_3_grant, _slots_3_io_uop_pdst, mux(issue_slots_2_grant, _slots_2_io_uop_pdst, _io_iss_uops_0_pdst_90))
    _io_iss_uops_0_pdst_92 = mux(issue_slots_5_grant, _slots_5_io_uop_pdst, mux(issue_slots_4_grant, _slots_4_io_uop_pdst, _io_iss_uops_0_pdst_91))
    io_iss_uops_0_pdst <= mux(issue_slots_7_grant, _slots_7_io_uop_pdst, mux(issue_slots_6_grant, _slots_6_io_uop_pdst, _io_iss_uops_0_pdst_92))
    _io_iss_uops_0_prs1_93 = mux(issue_slots_1_grant, _slots_1_io_uop_prs1, mux(issue_slots_0_grant, _slots_0_io_uop_prs1, lit(0, width: 6)))
    _io_iss_uops_0_prs1_94 = mux(issue_slots_3_grant, _slots_3_io_uop_prs1, mux(issue_slots_2_grant, _slots_2_io_uop_prs1, _io_iss_uops_0_prs1_93))
    _io_iss_uops_0_prs1_95 = mux(issue_slots_5_grant, _slots_5_io_uop_prs1, mux(issue_slots_4_grant, _slots_4_io_uop_prs1, _io_iss_uops_0_prs1_94))
    io_iss_uops_0_prs1 <= mux(issue_slots_7_grant, _slots_7_io_uop_prs1, mux(issue_slots_6_grant, _slots_6_io_uop_prs1, _io_iss_uops_0_prs1_95))
    _io_iss_uops_0_prs2_96 = mux(issue_slots_1_grant, _slots_1_io_uop_prs2, mux(issue_slots_0_grant, _slots_0_io_uop_prs2, lit(0, width: 6)))
    _io_iss_uops_0_prs2_97 = mux(issue_slots_3_grant, _slots_3_io_uop_prs2, mux(issue_slots_2_grant, _slots_2_io_uop_prs2, _io_iss_uops_0_prs2_96))
    _io_iss_uops_0_prs2_98 = mux(issue_slots_5_grant, _slots_5_io_uop_prs2, mux(issue_slots_4_grant, _slots_4_io_uop_prs2, _io_iss_uops_0_prs2_97))
    io_iss_uops_0_prs2 <= mux(issue_slots_7_grant, _slots_7_io_uop_prs2, mux(issue_slots_6_grant, _slots_6_io_uop_prs2, _io_iss_uops_0_prs2_98))
    _io_iss_uops_0_prs3_99 = mux(issue_slots_1_grant, _slots_1_io_uop_prs3, mux(issue_slots_0_grant, _slots_0_io_uop_prs3, lit(0, width: 6)))
    _io_iss_uops_0_prs3_100 = mux(issue_slots_3_grant, _slots_3_io_uop_prs3, mux(issue_slots_2_grant, _slots_2_io_uop_prs3, _io_iss_uops_0_prs3_99))
    _io_iss_uops_0_prs3_101 = mux(issue_slots_5_grant, _slots_5_io_uop_prs3, mux(issue_slots_4_grant, _slots_4_io_uop_prs3, _io_iss_uops_0_prs3_100))
    io_iss_uops_0_prs3 <= mux(issue_slots_7_grant, _slots_7_io_uop_prs3, mux(issue_slots_6_grant, _slots_6_io_uop_prs3, _io_iss_uops_0_prs3_101))
    _io_iss_uops_0_ppred_102 = mux(issue_slots_1_grant, _slots_1_io_uop_ppred, mux(issue_slots_0_grant, _slots_0_io_uop_ppred, lit(0, width: 4)))
    _io_iss_uops_0_ppred_103 = mux(issue_slots_3_grant, _slots_3_io_uop_ppred, mux(issue_slots_2_grant, _slots_2_io_uop_ppred, _io_iss_uops_0_ppred_102))
    _io_iss_uops_0_ppred_104 = mux(issue_slots_5_grant, _slots_5_io_uop_ppred, mux(issue_slots_4_grant, _slots_4_io_uop_ppred, _io_iss_uops_0_ppred_103))
    io_iss_uops_0_ppred <= mux(issue_slots_7_grant, _slots_7_io_uop_ppred, mux(issue_slots_6_grant, _slots_6_io_uop_ppred, _io_iss_uops_0_ppred_104))
    _io_iss_uops_0_prs1_busy_105 = mux(issue_slots_1_grant, _slots_1_io_uop_prs1_busy, (issue_slots_0_grant & _slots_0_io_uop_prs1_busy))
    _io_iss_uops_0_prs1_busy_106 = mux(issue_slots_3_grant, _slots_3_io_uop_prs1_busy, mux(issue_slots_2_grant, _slots_2_io_uop_prs1_busy, _io_iss_uops_0_prs1_busy_105))
    _io_iss_uops_0_prs1_busy_107 = mux(issue_slots_5_grant, _slots_5_io_uop_prs1_busy, mux(issue_slots_4_grant, _slots_4_io_uop_prs1_busy, _io_iss_uops_0_prs1_busy_106))
    io_iss_uops_0_prs1_busy <= mux(issue_slots_7_grant, _slots_7_io_uop_prs1_busy, mux(issue_slots_6_grant, _slots_6_io_uop_prs1_busy, _io_iss_uops_0_prs1_busy_107))
    _io_iss_uops_0_prs2_busy_108 = mux(issue_slots_1_grant, _slots_1_io_uop_prs2_busy, (issue_slots_0_grant & _slots_0_io_uop_prs2_busy))
    _io_iss_uops_0_prs2_busy_109 = mux(issue_slots_3_grant, _slots_3_io_uop_prs2_busy, mux(issue_slots_2_grant, _slots_2_io_uop_prs2_busy, _io_iss_uops_0_prs2_busy_108))
    _io_iss_uops_0_prs2_busy_110 = mux(issue_slots_5_grant, _slots_5_io_uop_prs2_busy, mux(issue_slots_4_grant, _slots_4_io_uop_prs2_busy, _io_iss_uops_0_prs2_busy_109))
    io_iss_uops_0_prs2_busy <= mux(issue_slots_7_grant, _slots_7_io_uop_prs2_busy, mux(issue_slots_6_grant, _slots_6_io_uop_prs2_busy, _io_iss_uops_0_prs2_busy_110))
    _io_iss_uops_0_prs3_busy_111 = mux(issue_slots_1_grant, _slots_1_io_uop_prs3_busy, (issue_slots_0_grant & _slots_0_io_uop_prs3_busy))
    _io_iss_uops_0_prs3_busy_112 = mux(issue_slots_3_grant, _slots_3_io_uop_prs3_busy, mux(issue_slots_2_grant, _slots_2_io_uop_prs3_busy, _io_iss_uops_0_prs3_busy_111))
    _io_iss_uops_0_prs3_busy_113 = mux(issue_slots_5_grant, _slots_5_io_uop_prs3_busy, mux(issue_slots_4_grant, _slots_4_io_uop_prs3_busy, _io_iss_uops_0_prs3_busy_112))
    io_iss_uops_0_prs3_busy <= mux(issue_slots_7_grant, _slots_7_io_uop_prs3_busy, mux(issue_slots_6_grant, _slots_6_io_uop_prs3_busy, _io_iss_uops_0_prs3_busy_113))
    _io_iss_uops_0_ppred_busy_114 = mux(issue_slots_1_grant, _slots_1_io_uop_ppred_busy, (issue_slots_0_grant & _slots_0_io_uop_ppred_busy))
    _io_iss_uops_0_ppred_busy_115 = mux(issue_slots_3_grant, _slots_3_io_uop_ppred_busy, mux(issue_slots_2_grant, _slots_2_io_uop_ppred_busy, _io_iss_uops_0_ppred_busy_114))
    _io_iss_uops_0_ppred_busy_116 = mux(issue_slots_5_grant, _slots_5_io_uop_ppred_busy, mux(issue_slots_4_grant, _slots_4_io_uop_ppred_busy, _io_iss_uops_0_ppred_busy_115))
    io_iss_uops_0_ppred_busy <= mux(issue_slots_7_grant, _slots_7_io_uop_ppred_busy, mux(issue_slots_6_grant, _slots_6_io_uop_ppred_busy, _io_iss_uops_0_ppred_busy_116))
    _io_iss_uops_0_stale_pdst_117 = mux(issue_slots_1_grant, _slots_1_io_uop_stale_pdst, mux(issue_slots_0_grant, _slots_0_io_uop_stale_pdst, lit(0, width: 6)))
    _io_iss_uops_0_stale_pdst_118 = mux(issue_slots_3_grant, _slots_3_io_uop_stale_pdst, mux(issue_slots_2_grant, _slots_2_io_uop_stale_pdst, _io_iss_uops_0_stale_pdst_117))
    _io_iss_uops_0_stale_pdst_119 = mux(issue_slots_5_grant, _slots_5_io_uop_stale_pdst, mux(issue_slots_4_grant, _slots_4_io_uop_stale_pdst, _io_iss_uops_0_stale_pdst_118))
    io_iss_uops_0_stale_pdst <= mux(issue_slots_7_grant, _slots_7_io_uop_stale_pdst, mux(issue_slots_6_grant, _slots_6_io_uop_stale_pdst, _io_iss_uops_0_stale_pdst_119))
    _io_iss_uops_0_exception_120 = mux(issue_slots_1_grant, _slots_1_io_uop_exception, (issue_slots_0_grant & _slots_0_io_uop_exception))
    _io_iss_uops_0_exception_121 = mux(issue_slots_3_grant, _slots_3_io_uop_exception, mux(issue_slots_2_grant, _slots_2_io_uop_exception, _io_iss_uops_0_exception_120))
    _io_iss_uops_0_exception_122 = mux(issue_slots_5_grant, _slots_5_io_uop_exception, mux(issue_slots_4_grant, _slots_4_io_uop_exception, _io_iss_uops_0_exception_121))
    io_iss_uops_0_exception <= mux(issue_slots_7_grant, _slots_7_io_uop_exception, mux(issue_slots_6_grant, _slots_6_io_uop_exception, _io_iss_uops_0_exception_122))
    _io_iss_uops_0_exc_cause_123 = mux(issue_slots_1_grant, _slots_1_io_uop_exc_cause, mux(issue_slots_0_grant, _slots_0_io_uop_exc_cause, lit(0, width: 64)))
    _io_iss_uops_0_exc_cause_124 = mux(issue_slots_3_grant, _slots_3_io_uop_exc_cause, mux(issue_slots_2_grant, _slots_2_io_uop_exc_cause, _io_iss_uops_0_exc_cause_123))
    _io_iss_uops_0_exc_cause_125 = mux(issue_slots_5_grant, _slots_5_io_uop_exc_cause, mux(issue_slots_4_grant, _slots_4_io_uop_exc_cause, _io_iss_uops_0_exc_cause_124))
    io_iss_uops_0_exc_cause <= mux(issue_slots_7_grant, _slots_7_io_uop_exc_cause, mux(issue_slots_6_grant, _slots_6_io_uop_exc_cause, _io_iss_uops_0_exc_cause_125))
    _io_iss_uops_0_bypassable_126 = mux(issue_slots_1_grant, _slots_1_io_uop_bypassable, (issue_slots_0_grant & _slots_0_io_uop_bypassable))
    _io_iss_uops_0_bypassable_127 = mux(issue_slots_3_grant, _slots_3_io_uop_bypassable, mux(issue_slots_2_grant, _slots_2_io_uop_bypassable, _io_iss_uops_0_bypassable_126))
    _io_iss_uops_0_bypassable_128 = mux(issue_slots_5_grant, _slots_5_io_uop_bypassable, mux(issue_slots_4_grant, _slots_4_io_uop_bypassable, _io_iss_uops_0_bypassable_127))
    io_iss_uops_0_bypassable <= mux(issue_slots_7_grant, _slots_7_io_uop_bypassable, mux(issue_slots_6_grant, _slots_6_io_uop_bypassable, _io_iss_uops_0_bypassable_128))
    _io_iss_uops_0_mem_cmd_129 = mux(issue_slots_1_grant, _slots_1_io_uop_mem_cmd, mux(issue_slots_0_grant, _slots_0_io_uop_mem_cmd, lit(0, width: 5)))
    _io_iss_uops_0_mem_cmd_130 = mux(issue_slots_3_grant, _slots_3_io_uop_mem_cmd, mux(issue_slots_2_grant, _slots_2_io_uop_mem_cmd, _io_iss_uops_0_mem_cmd_129))
    _io_iss_uops_0_mem_cmd_131 = mux(issue_slots_5_grant, _slots_5_io_uop_mem_cmd, mux(issue_slots_4_grant, _slots_4_io_uop_mem_cmd, _io_iss_uops_0_mem_cmd_130))
    io_iss_uops_0_mem_cmd <= mux(issue_slots_7_grant, _slots_7_io_uop_mem_cmd, mux(issue_slots_6_grant, _slots_6_io_uop_mem_cmd, _io_iss_uops_0_mem_cmd_131))
    _io_iss_uops_0_mem_size_132 = mux(issue_slots_1_grant, _slots_1_io_uop_mem_size, mux(issue_slots_0_grant, _slots_0_io_uop_mem_size, lit(0, width: 2)))
    _io_iss_uops_0_mem_size_133 = mux(issue_slots_3_grant, _slots_3_io_uop_mem_size, mux(issue_slots_2_grant, _slots_2_io_uop_mem_size, _io_iss_uops_0_mem_size_132))
    _io_iss_uops_0_mem_size_134 = mux(issue_slots_5_grant, _slots_5_io_uop_mem_size, mux(issue_slots_4_grant, _slots_4_io_uop_mem_size, _io_iss_uops_0_mem_size_133))
    io_iss_uops_0_mem_size <= mux(issue_slots_7_grant, _slots_7_io_uop_mem_size, mux(issue_slots_6_grant, _slots_6_io_uop_mem_size, _io_iss_uops_0_mem_size_134))
    _io_iss_uops_0_mem_signed_135 = mux(issue_slots_1_grant, _slots_1_io_uop_mem_signed, (issue_slots_0_grant & _slots_0_io_uop_mem_signed))
    _io_iss_uops_0_mem_signed_136 = mux(issue_slots_3_grant, _slots_3_io_uop_mem_signed, mux(issue_slots_2_grant, _slots_2_io_uop_mem_signed, _io_iss_uops_0_mem_signed_135))
    _io_iss_uops_0_mem_signed_137 = mux(issue_slots_5_grant, _slots_5_io_uop_mem_signed, mux(issue_slots_4_grant, _slots_4_io_uop_mem_signed, _io_iss_uops_0_mem_signed_136))
    io_iss_uops_0_mem_signed <= mux(issue_slots_7_grant, _slots_7_io_uop_mem_signed, mux(issue_slots_6_grant, _slots_6_io_uop_mem_signed, _io_iss_uops_0_mem_signed_137))
    _io_iss_uops_0_is_fence_138 = mux(issue_slots_1_grant, _slots_1_io_uop_is_fence, (issue_slots_0_grant & _slots_0_io_uop_is_fence))
    _io_iss_uops_0_is_fence_139 = mux(issue_slots_3_grant, _slots_3_io_uop_is_fence, mux(issue_slots_2_grant, _slots_2_io_uop_is_fence, _io_iss_uops_0_is_fence_138))
    _io_iss_uops_0_is_fence_140 = mux(issue_slots_5_grant, _slots_5_io_uop_is_fence, mux(issue_slots_4_grant, _slots_4_io_uop_is_fence, _io_iss_uops_0_is_fence_139))
    io_iss_uops_0_is_fence <= mux(issue_slots_7_grant, _slots_7_io_uop_is_fence, mux(issue_slots_6_grant, _slots_6_io_uop_is_fence, _io_iss_uops_0_is_fence_140))
    _io_iss_uops_0_is_fencei_141 = mux(issue_slots_1_grant, _slots_1_io_uop_is_fencei, (issue_slots_0_grant & _slots_0_io_uop_is_fencei))
    _io_iss_uops_0_is_fencei_142 = mux(issue_slots_3_grant, _slots_3_io_uop_is_fencei, mux(issue_slots_2_grant, _slots_2_io_uop_is_fencei, _io_iss_uops_0_is_fencei_141))
    _io_iss_uops_0_is_fencei_143 = mux(issue_slots_5_grant, _slots_5_io_uop_is_fencei, mux(issue_slots_4_grant, _slots_4_io_uop_is_fencei, _io_iss_uops_0_is_fencei_142))
    io_iss_uops_0_is_fencei <= mux(issue_slots_7_grant, _slots_7_io_uop_is_fencei, mux(issue_slots_6_grant, _slots_6_io_uop_is_fencei, _io_iss_uops_0_is_fencei_143))
    _io_iss_uops_0_is_amo_144 = mux(issue_slots_1_grant, _slots_1_io_uop_is_amo, (issue_slots_0_grant & _slots_0_io_uop_is_amo))
    _io_iss_uops_0_is_amo_145 = mux(issue_slots_3_grant, _slots_3_io_uop_is_amo, mux(issue_slots_2_grant, _slots_2_io_uop_is_amo, _io_iss_uops_0_is_amo_144))
    _io_iss_uops_0_is_amo_146 = mux(issue_slots_5_grant, _slots_5_io_uop_is_amo, mux(issue_slots_4_grant, _slots_4_io_uop_is_amo, _io_iss_uops_0_is_amo_145))
    io_iss_uops_0_is_amo <= mux(issue_slots_7_grant, _slots_7_io_uop_is_amo, mux(issue_slots_6_grant, _slots_6_io_uop_is_amo, _io_iss_uops_0_is_amo_146))
    _io_iss_uops_0_uses_ldq_147 = mux(issue_slots_1_grant, _slots_1_io_uop_uses_ldq, (issue_slots_0_grant & _slots_0_io_uop_uses_ldq))
    _io_iss_uops_0_uses_ldq_148 = mux(issue_slots_3_grant, _slots_3_io_uop_uses_ldq, mux(issue_slots_2_grant, _slots_2_io_uop_uses_ldq, _io_iss_uops_0_uses_ldq_147))
    _io_iss_uops_0_uses_ldq_149 = mux(issue_slots_5_grant, _slots_5_io_uop_uses_ldq, mux(issue_slots_4_grant, _slots_4_io_uop_uses_ldq, _io_iss_uops_0_uses_ldq_148))
    io_iss_uops_0_uses_ldq <= mux(issue_slots_7_grant, _slots_7_io_uop_uses_ldq, mux(issue_slots_6_grant, _slots_6_io_uop_uses_ldq, _io_iss_uops_0_uses_ldq_149))
    _io_iss_uops_0_uses_stq_150 = mux(issue_slots_1_grant, _slots_1_io_uop_uses_stq, (issue_slots_0_grant & _slots_0_io_uop_uses_stq))
    _io_iss_uops_0_uses_stq_151 = mux(issue_slots_3_grant, _slots_3_io_uop_uses_stq, mux(issue_slots_2_grant, _slots_2_io_uop_uses_stq, _io_iss_uops_0_uses_stq_150))
    _io_iss_uops_0_uses_stq_152 = mux(issue_slots_5_grant, _slots_5_io_uop_uses_stq, mux(issue_slots_4_grant, _slots_4_io_uop_uses_stq, _io_iss_uops_0_uses_stq_151))
    io_iss_uops_0_uses_stq <= mux(issue_slots_7_grant, _slots_7_io_uop_uses_stq, mux(issue_slots_6_grant, _slots_6_io_uop_uses_stq, _io_iss_uops_0_uses_stq_152))
    _io_iss_uops_0_is_sys_pc2epc_153 = mux(issue_slots_1_grant, _slots_1_io_uop_is_sys_pc2epc, (issue_slots_0_grant & _slots_0_io_uop_is_sys_pc2epc))
    _io_iss_uops_0_is_sys_pc2epc_154 = mux(issue_slots_3_grant, _slots_3_io_uop_is_sys_pc2epc, mux(issue_slots_2_grant, _slots_2_io_uop_is_sys_pc2epc, _io_iss_uops_0_is_sys_pc2epc_153))
    _io_iss_uops_0_is_sys_pc2epc_155 = mux(issue_slots_5_grant, _slots_5_io_uop_is_sys_pc2epc, mux(issue_slots_4_grant, _slots_4_io_uop_is_sys_pc2epc, _io_iss_uops_0_is_sys_pc2epc_154))
    io_iss_uops_0_is_sys_pc2epc <= mux(issue_slots_7_grant, _slots_7_io_uop_is_sys_pc2epc, mux(issue_slots_6_grant, _slots_6_io_uop_is_sys_pc2epc, _io_iss_uops_0_is_sys_pc2epc_155))
    _io_iss_uops_0_is_unique_156 = mux(issue_slots_1_grant, _slots_1_io_uop_is_unique, (issue_slots_0_grant & _slots_0_io_uop_is_unique))
    _io_iss_uops_0_is_unique_157 = mux(issue_slots_3_grant, _slots_3_io_uop_is_unique, mux(issue_slots_2_grant, _slots_2_io_uop_is_unique, _io_iss_uops_0_is_unique_156))
    _io_iss_uops_0_is_unique_158 = mux(issue_slots_5_grant, _slots_5_io_uop_is_unique, mux(issue_slots_4_grant, _slots_4_io_uop_is_unique, _io_iss_uops_0_is_unique_157))
    io_iss_uops_0_is_unique <= mux(issue_slots_7_grant, _slots_7_io_uop_is_unique, mux(issue_slots_6_grant, _slots_6_io_uop_is_unique, _io_iss_uops_0_is_unique_158))
    _io_iss_uops_0_flush_on_commit_159 = mux(issue_slots_1_grant, _slots_1_io_uop_flush_on_commit, (issue_slots_0_grant & _slots_0_io_uop_flush_on_commit))
    _io_iss_uops_0_flush_on_commit_160 = mux(issue_slots_3_grant, _slots_3_io_uop_flush_on_commit, mux(issue_slots_2_grant, _slots_2_io_uop_flush_on_commit, _io_iss_uops_0_flush_on_commit_159))
    _io_iss_uops_0_flush_on_commit_161 = mux(issue_slots_5_grant, _slots_5_io_uop_flush_on_commit, mux(issue_slots_4_grant, _slots_4_io_uop_flush_on_commit, _io_iss_uops_0_flush_on_commit_160))
    io_iss_uops_0_flush_on_commit <= mux(issue_slots_7_grant, _slots_7_io_uop_flush_on_commit, mux(issue_slots_6_grant, _slots_6_io_uop_flush_on_commit, _io_iss_uops_0_flush_on_commit_161))
    _io_iss_uops_0_ldst_is_rs1_162 = mux(issue_slots_1_grant, _slots_1_io_uop_ldst_is_rs1, (issue_slots_0_grant & _slots_0_io_uop_ldst_is_rs1))
    _io_iss_uops_0_ldst_is_rs1_163 = mux(issue_slots_3_grant, _slots_3_io_uop_ldst_is_rs1, mux(issue_slots_2_grant, _slots_2_io_uop_ldst_is_rs1, _io_iss_uops_0_ldst_is_rs1_162))
    _io_iss_uops_0_ldst_is_rs1_164 = mux(issue_slots_5_grant, _slots_5_io_uop_ldst_is_rs1, mux(issue_slots_4_grant, _slots_4_io_uop_ldst_is_rs1, _io_iss_uops_0_ldst_is_rs1_163))
    io_iss_uops_0_ldst_is_rs1 <= mux(issue_slots_7_grant, _slots_7_io_uop_ldst_is_rs1, mux(issue_slots_6_grant, _slots_6_io_uop_ldst_is_rs1, _io_iss_uops_0_ldst_is_rs1_164))
    _io_iss_uops_0_ldst_165 = mux(issue_slots_1_grant, _slots_1_io_uop_ldst, mux(issue_slots_0_grant, _slots_0_io_uop_ldst, lit(0, width: 6)))
    _io_iss_uops_0_ldst_166 = mux(issue_slots_3_grant, _slots_3_io_uop_ldst, mux(issue_slots_2_grant, _slots_2_io_uop_ldst, _io_iss_uops_0_ldst_165))
    _io_iss_uops_0_ldst_167 = mux(issue_slots_5_grant, _slots_5_io_uop_ldst, mux(issue_slots_4_grant, _slots_4_io_uop_ldst, _io_iss_uops_0_ldst_166))
    io_iss_uops_0_ldst <= mux(issue_slots_7_grant, _slots_7_io_uop_ldst, mux(issue_slots_6_grant, _slots_6_io_uop_ldst, _io_iss_uops_0_ldst_167))
    _io_iss_uops_0_lrs1_168 = mux(issue_slots_1_grant, _slots_1_io_uop_lrs1, mux(issue_slots_0_grant, _slots_0_io_uop_lrs1, lit(0, width: 6)))
    _io_iss_uops_0_lrs1_169 = mux(issue_slots_3_grant, _slots_3_io_uop_lrs1, mux(issue_slots_2_grant, _slots_2_io_uop_lrs1, _io_iss_uops_0_lrs1_168))
    _io_iss_uops_0_lrs1_170 = mux(issue_slots_5_grant, _slots_5_io_uop_lrs1, mux(issue_slots_4_grant, _slots_4_io_uop_lrs1, _io_iss_uops_0_lrs1_169))
    io_iss_uops_0_lrs1 <= mux(issue_slots_7_grant, _slots_7_io_uop_lrs1, mux(issue_slots_6_grant, _slots_6_io_uop_lrs1, _io_iss_uops_0_lrs1_170))
    _io_iss_uops_0_lrs2_171 = mux(issue_slots_1_grant, _slots_1_io_uop_lrs2, mux(issue_slots_0_grant, _slots_0_io_uop_lrs2, lit(0, width: 6)))
    _io_iss_uops_0_lrs2_172 = mux(issue_slots_3_grant, _slots_3_io_uop_lrs2, mux(issue_slots_2_grant, _slots_2_io_uop_lrs2, _io_iss_uops_0_lrs2_171))
    _io_iss_uops_0_lrs2_173 = mux(issue_slots_5_grant, _slots_5_io_uop_lrs2, mux(issue_slots_4_grant, _slots_4_io_uop_lrs2, _io_iss_uops_0_lrs2_172))
    io_iss_uops_0_lrs2 <= mux(issue_slots_7_grant, _slots_7_io_uop_lrs2, mux(issue_slots_6_grant, _slots_6_io_uop_lrs2, _io_iss_uops_0_lrs2_173))
    _io_iss_uops_0_lrs3_174 = mux(issue_slots_1_grant, _slots_1_io_uop_lrs3, mux(issue_slots_0_grant, _slots_0_io_uop_lrs3, lit(0, width: 6)))
    _io_iss_uops_0_lrs3_175 = mux(issue_slots_3_grant, _slots_3_io_uop_lrs3, mux(issue_slots_2_grant, _slots_2_io_uop_lrs3, _io_iss_uops_0_lrs3_174))
    _io_iss_uops_0_lrs3_176 = mux(issue_slots_5_grant, _slots_5_io_uop_lrs3, mux(issue_slots_4_grant, _slots_4_io_uop_lrs3, _io_iss_uops_0_lrs3_175))
    io_iss_uops_0_lrs3 <= mux(issue_slots_7_grant, _slots_7_io_uop_lrs3, mux(issue_slots_6_grant, _slots_6_io_uop_lrs3, _io_iss_uops_0_lrs3_176))
    _io_iss_uops_0_ldst_val_177 = mux(issue_slots_1_grant, _slots_1_io_uop_ldst_val, (issue_slots_0_grant & _slots_0_io_uop_ldst_val))
    _io_iss_uops_0_ldst_val_178 = mux(issue_slots_3_grant, _slots_3_io_uop_ldst_val, mux(issue_slots_2_grant, _slots_2_io_uop_ldst_val, _io_iss_uops_0_ldst_val_177))
    _io_iss_uops_0_ldst_val_179 = mux(issue_slots_5_grant, _slots_5_io_uop_ldst_val, mux(issue_slots_4_grant, _slots_4_io_uop_ldst_val, _io_iss_uops_0_ldst_val_178))
    io_iss_uops_0_ldst_val <= mux(issue_slots_7_grant, _slots_7_io_uop_ldst_val, mux(issue_slots_6_grant, _slots_6_io_uop_ldst_val, _io_iss_uops_0_ldst_val_179))
    _io_iss_uops_0_dst_rtype_180 = mux(issue_slots_1_grant, _slots_1_io_uop_dst_rtype, mux(issue_slots_0_grant, _slots_0_io_uop_dst_rtype, lit(2, width: 2)))
    _io_iss_uops_0_dst_rtype_181 = mux(issue_slots_3_grant, _slots_3_io_uop_dst_rtype, mux(issue_slots_2_grant, _slots_2_io_uop_dst_rtype, _io_iss_uops_0_dst_rtype_180))
    _io_iss_uops_0_dst_rtype_182 = mux(issue_slots_5_grant, _slots_5_io_uop_dst_rtype, mux(issue_slots_4_grant, _slots_4_io_uop_dst_rtype, _io_iss_uops_0_dst_rtype_181))
    io_iss_uops_0_dst_rtype <= mux(issue_slots_7_grant, _slots_7_io_uop_dst_rtype, mux(issue_slots_6_grant, _slots_6_io_uop_dst_rtype, _io_iss_uops_0_dst_rtype_182))
    _io_iss_uops_0_lrs1_rtype_183 = mux(issue_slots_1_grant, _slots_1_io_uop_lrs1_rtype, mux(issue_slots_0_grant, _slots_0_io_uop_lrs1_rtype, lit(2, width: 2)))
    _io_iss_uops_0_lrs1_rtype_184 = mux(issue_slots_3_grant, _slots_3_io_uop_lrs1_rtype, mux(issue_slots_2_grant, _slots_2_io_uop_lrs1_rtype, _io_iss_uops_0_lrs1_rtype_183))
    _io_iss_uops_0_lrs1_rtype_185 = mux(issue_slots_5_grant, _slots_5_io_uop_lrs1_rtype, mux(issue_slots_4_grant, _slots_4_io_uop_lrs1_rtype, _io_iss_uops_0_lrs1_rtype_184))
    io_iss_uops_0_lrs1_rtype <= mux(issue_slots_7_grant, _slots_7_io_uop_lrs1_rtype, mux(issue_slots_6_grant, _slots_6_io_uop_lrs1_rtype, _io_iss_uops_0_lrs1_rtype_185))
    _io_iss_uops_0_lrs2_rtype_186 = mux(issue_slots_1_grant, _slots_1_io_uop_lrs2_rtype, mux(issue_slots_0_grant, _slots_0_io_uop_lrs2_rtype, lit(2, width: 2)))
    _io_iss_uops_0_lrs2_rtype_187 = mux(issue_slots_3_grant, _slots_3_io_uop_lrs2_rtype, mux(issue_slots_2_grant, _slots_2_io_uop_lrs2_rtype, _io_iss_uops_0_lrs2_rtype_186))
    _io_iss_uops_0_lrs2_rtype_188 = mux(issue_slots_5_grant, _slots_5_io_uop_lrs2_rtype, mux(issue_slots_4_grant, _slots_4_io_uop_lrs2_rtype, _io_iss_uops_0_lrs2_rtype_187))
    io_iss_uops_0_lrs2_rtype <= mux(issue_slots_7_grant, _slots_7_io_uop_lrs2_rtype, mux(issue_slots_6_grant, _slots_6_io_uop_lrs2_rtype, _io_iss_uops_0_lrs2_rtype_188))
    _io_iss_uops_0_frs3_en_189 = mux(issue_slots_1_grant, _slots_1_io_uop_frs3_en, (issue_slots_0_grant & _slots_0_io_uop_frs3_en))
    _io_iss_uops_0_frs3_en_190 = mux(issue_slots_3_grant, _slots_3_io_uop_frs3_en, mux(issue_slots_2_grant, _slots_2_io_uop_frs3_en, _io_iss_uops_0_frs3_en_189))
    _io_iss_uops_0_frs3_en_191 = mux(issue_slots_5_grant, _slots_5_io_uop_frs3_en, mux(issue_slots_4_grant, _slots_4_io_uop_frs3_en, _io_iss_uops_0_frs3_en_190))
    io_iss_uops_0_frs3_en <= mux(issue_slots_7_grant, _slots_7_io_uop_frs3_en, mux(issue_slots_6_grant, _slots_6_io_uop_frs3_en, _io_iss_uops_0_frs3_en_191))
    _io_iss_uops_0_fp_val_192 = mux(issue_slots_1_grant, _slots_1_io_uop_fp_val, (issue_slots_0_grant & _slots_0_io_uop_fp_val))
    _io_iss_uops_0_fp_val_193 = mux(issue_slots_3_grant, _slots_3_io_uop_fp_val, mux(issue_slots_2_grant, _slots_2_io_uop_fp_val, _io_iss_uops_0_fp_val_192))
    _io_iss_uops_0_fp_val_194 = mux(issue_slots_5_grant, _slots_5_io_uop_fp_val, mux(issue_slots_4_grant, _slots_4_io_uop_fp_val, _io_iss_uops_0_fp_val_193))
    io_iss_uops_0_fp_val <= mux(issue_slots_7_grant, _slots_7_io_uop_fp_val, mux(issue_slots_6_grant, _slots_6_io_uop_fp_val, _io_iss_uops_0_fp_val_194))
    _io_iss_uops_0_fp_single_195 = mux(issue_slots_1_grant, _slots_1_io_uop_fp_single, (issue_slots_0_grant & _slots_0_io_uop_fp_single))
    _io_iss_uops_0_fp_single_196 = mux(issue_slots_3_grant, _slots_3_io_uop_fp_single, mux(issue_slots_2_grant, _slots_2_io_uop_fp_single, _io_iss_uops_0_fp_single_195))
    _io_iss_uops_0_fp_single_197 = mux(issue_slots_5_grant, _slots_5_io_uop_fp_single, mux(issue_slots_4_grant, _slots_4_io_uop_fp_single, _io_iss_uops_0_fp_single_196))
    io_iss_uops_0_fp_single <= mux(issue_slots_7_grant, _slots_7_io_uop_fp_single, mux(issue_slots_6_grant, _slots_6_io_uop_fp_single, _io_iss_uops_0_fp_single_197))
    _io_iss_uops_0_xcpt_pf_if_198 = mux(issue_slots_1_grant, _slots_1_io_uop_xcpt_pf_if, (issue_slots_0_grant & _slots_0_io_uop_xcpt_pf_if))
    _io_iss_uops_0_xcpt_pf_if_199 = mux(issue_slots_3_grant, _slots_3_io_uop_xcpt_pf_if, mux(issue_slots_2_grant, _slots_2_io_uop_xcpt_pf_if, _io_iss_uops_0_xcpt_pf_if_198))
    _io_iss_uops_0_xcpt_pf_if_200 = mux(issue_slots_5_grant, _slots_5_io_uop_xcpt_pf_if, mux(issue_slots_4_grant, _slots_4_io_uop_xcpt_pf_if, _io_iss_uops_0_xcpt_pf_if_199))
    io_iss_uops_0_xcpt_pf_if <= mux(issue_slots_7_grant, _slots_7_io_uop_xcpt_pf_if, mux(issue_slots_6_grant, _slots_6_io_uop_xcpt_pf_if, _io_iss_uops_0_xcpt_pf_if_200))
    _io_iss_uops_0_xcpt_ae_if_201 = mux(issue_slots_1_grant, _slots_1_io_uop_xcpt_ae_if, (issue_slots_0_grant & _slots_0_io_uop_xcpt_ae_if))
    _io_iss_uops_0_xcpt_ae_if_202 = mux(issue_slots_3_grant, _slots_3_io_uop_xcpt_ae_if, mux(issue_slots_2_grant, _slots_2_io_uop_xcpt_ae_if, _io_iss_uops_0_xcpt_ae_if_201))
    _io_iss_uops_0_xcpt_ae_if_203 = mux(issue_slots_5_grant, _slots_5_io_uop_xcpt_ae_if, mux(issue_slots_4_grant, _slots_4_io_uop_xcpt_ae_if, _io_iss_uops_0_xcpt_ae_if_202))
    io_iss_uops_0_xcpt_ae_if <= mux(issue_slots_7_grant, _slots_7_io_uop_xcpt_ae_if, mux(issue_slots_6_grant, _slots_6_io_uop_xcpt_ae_if, _io_iss_uops_0_xcpt_ae_if_203))
    _io_iss_uops_0_xcpt_ma_if_204 = mux(issue_slots_1_grant, _slots_1_io_uop_xcpt_ma_if, (issue_slots_0_grant & _slots_0_io_uop_xcpt_ma_if))
    _io_iss_uops_0_xcpt_ma_if_205 = mux(issue_slots_3_grant, _slots_3_io_uop_xcpt_ma_if, mux(issue_slots_2_grant, _slots_2_io_uop_xcpt_ma_if, _io_iss_uops_0_xcpt_ma_if_204))
    _io_iss_uops_0_xcpt_ma_if_206 = mux(issue_slots_5_grant, _slots_5_io_uop_xcpt_ma_if, mux(issue_slots_4_grant, _slots_4_io_uop_xcpt_ma_if, _io_iss_uops_0_xcpt_ma_if_205))
    io_iss_uops_0_xcpt_ma_if <= mux(issue_slots_7_grant, _slots_7_io_uop_xcpt_ma_if, mux(issue_slots_6_grant, _slots_6_io_uop_xcpt_ma_if, _io_iss_uops_0_xcpt_ma_if_206))
    _io_iss_uops_0_bp_debug_if_207 = mux(issue_slots_1_grant, _slots_1_io_uop_bp_debug_if, (issue_slots_0_grant & _slots_0_io_uop_bp_debug_if))
    _io_iss_uops_0_bp_debug_if_208 = mux(issue_slots_3_grant, _slots_3_io_uop_bp_debug_if, mux(issue_slots_2_grant, _slots_2_io_uop_bp_debug_if, _io_iss_uops_0_bp_debug_if_207))
    _io_iss_uops_0_bp_debug_if_209 = mux(issue_slots_5_grant, _slots_5_io_uop_bp_debug_if, mux(issue_slots_4_grant, _slots_4_io_uop_bp_debug_if, _io_iss_uops_0_bp_debug_if_208))
    io_iss_uops_0_bp_debug_if <= mux(issue_slots_7_grant, _slots_7_io_uop_bp_debug_if, mux(issue_slots_6_grant, _slots_6_io_uop_bp_debug_if, _io_iss_uops_0_bp_debug_if_209))
    _io_iss_uops_0_bp_xcpt_if_210 = mux(issue_slots_1_grant, _slots_1_io_uop_bp_xcpt_if, (issue_slots_0_grant & _slots_0_io_uop_bp_xcpt_if))
    _io_iss_uops_0_bp_xcpt_if_211 = mux(issue_slots_3_grant, _slots_3_io_uop_bp_xcpt_if, mux(issue_slots_2_grant, _slots_2_io_uop_bp_xcpt_if, _io_iss_uops_0_bp_xcpt_if_210))
    _io_iss_uops_0_bp_xcpt_if_212 = mux(issue_slots_5_grant, _slots_5_io_uop_bp_xcpt_if, mux(issue_slots_4_grant, _slots_4_io_uop_bp_xcpt_if, _io_iss_uops_0_bp_xcpt_if_211))
    io_iss_uops_0_bp_xcpt_if <= mux(issue_slots_7_grant, _slots_7_io_uop_bp_xcpt_if, mux(issue_slots_6_grant, _slots_6_io_uop_bp_xcpt_if, _io_iss_uops_0_bp_xcpt_if_212))
    _io_iss_uops_0_debug_fsrc_213 = mux(issue_slots_1_grant, _slots_1_io_uop_debug_fsrc, mux(issue_slots_0_grant, _slots_0_io_uop_debug_fsrc, lit(0, width: 2)))
    _io_iss_uops_0_debug_fsrc_214 = mux(issue_slots_3_grant, _slots_3_io_uop_debug_fsrc, mux(issue_slots_2_grant, _slots_2_io_uop_debug_fsrc, _io_iss_uops_0_debug_fsrc_213))
    _io_iss_uops_0_debug_fsrc_215 = mux(issue_slots_5_grant, _slots_5_io_uop_debug_fsrc, mux(issue_slots_4_grant, _slots_4_io_uop_debug_fsrc, _io_iss_uops_0_debug_fsrc_214))
    io_iss_uops_0_debug_fsrc <= mux(issue_slots_7_grant, _slots_7_io_uop_debug_fsrc, mux(issue_slots_6_grant, _slots_6_io_uop_debug_fsrc, _io_iss_uops_0_debug_fsrc_215))
    _io_iss_uops_0_debug_tsrc_216 = mux(issue_slots_1_grant, _slots_1_io_uop_debug_tsrc, mux(issue_slots_0_grant, _slots_0_io_uop_debug_tsrc, lit(0, width: 2)))
    _io_iss_uops_0_debug_tsrc_217 = mux(issue_slots_3_grant, _slots_3_io_uop_debug_tsrc, mux(issue_slots_2_grant, _slots_2_io_uop_debug_tsrc, _io_iss_uops_0_debug_tsrc_216))
    _io_iss_uops_0_debug_tsrc_218 = mux(issue_slots_5_grant, _slots_5_io_uop_debug_tsrc, mux(issue_slots_4_grant, _slots_4_io_uop_debug_tsrc, _io_iss_uops_0_debug_tsrc_217))
    io_iss_uops_0_debug_tsrc <= mux(issue_slots_7_grant, _slots_7_io_uop_debug_tsrc, mux(issue_slots_6_grant, _slots_6_io_uop_debug_tsrc, _io_iss_uops_0_debug_tsrc_218))
    slots_0_io_clear <= lit(0, width: 1)
    slots_1_io_clear <= (~_slots_0_io_valid)
    slots_7_io_in_uop_bits_iw_state <= lit(1, width: 2)
    slots_7_io_in_uop_bits_ppred <= lit(0, width: 4)
    slots_7_io_in_uop_bits_prs1_busy <= ((~_GEN) & io_dis_uops_0_bits_prs1_busy)
    slots_7_io_in_uop_bits_ppred_busy <= lit(0, width: 1)
    slots_7_io_in_uop_bits_lrs1_rtype <= mux(_GEN, lit(2, width: 2), io_dis_uops_0_bits_lrs1_rtype)
  end
end
