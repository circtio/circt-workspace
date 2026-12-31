# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomMSHR.sv:64 (fixed configuration)
class BoomMshr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomMSHR"
  end

  input :clock
  input :reset
  input :io_id
  input :io_req_pri_val
  output :io_req_pri_rdy
  input :io_req_sec_val
  output :io_req_sec_rdy
  input :io_clear_prefetch
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_exception
  input :io_req_uop_uopc, width: 7
  input :io_req_uop_inst, width: 32
  input :io_req_uop_debug_inst, width: 32
  input :io_req_uop_is_rvc
  input :io_req_uop_debug_pc, width: 40
  input :io_req_uop_iq_type, width: 3
  input :io_req_uop_fu_code, width: 10
  input :io_req_uop_ctrl_br_type, width: 4
  input :io_req_uop_ctrl_op1_sel, width: 2
  input :io_req_uop_ctrl_op2_sel, width: 3
  input :io_req_uop_ctrl_imm_sel, width: 3
  input :io_req_uop_ctrl_op_fcn, width: 5
  input :io_req_uop_ctrl_fcn_dw
  input :io_req_uop_ctrl_csr_cmd, width: 3
  input :io_req_uop_ctrl_is_load
  input :io_req_uop_ctrl_is_sta
  input :io_req_uop_ctrl_is_std
  input :io_req_uop_iw_state, width: 2
  input :io_req_uop_iw_p1_poisoned
  input :io_req_uop_iw_p2_poisoned
  input :io_req_uop_is_br
  input :io_req_uop_is_jalr
  input :io_req_uop_is_jal
  input :io_req_uop_is_sfb
  input :io_req_uop_br_mask, width: 8
  input :io_req_uop_br_tag, width: 3
  input :io_req_uop_ftq_idx, width: 4
  input :io_req_uop_edge_inst
  input :io_req_uop_pc_lob, width: 6
  input :io_req_uop_taken
  input :io_req_uop_imm_packed, width: 20
  input :io_req_uop_csr_addr, width: 12
  input :io_req_uop_rob_idx, width: 5
  input :io_req_uop_ldq_idx, width: 3
  input :io_req_uop_stq_idx, width: 3
  input :io_req_uop_rxq_idx, width: 2
  input :io_req_uop_pdst, width: 6
  input :io_req_uop_prs1, width: 6
  input :io_req_uop_prs2, width: 6
  input :io_req_uop_prs3, width: 6
  input :io_req_uop_ppred, width: 4
  input :io_req_uop_prs1_busy
  input :io_req_uop_prs2_busy
  input :io_req_uop_prs3_busy
  input :io_req_uop_ppred_busy
  input :io_req_uop_stale_pdst, width: 6
  input :io_req_uop_exception
  input :io_req_uop_exc_cause, width: 64
  input :io_req_uop_bypassable
  input :io_req_uop_mem_cmd, width: 5
  input :io_req_uop_mem_size, width: 2
  input :io_req_uop_mem_signed
  input :io_req_uop_is_fence
  input :io_req_uop_is_fencei
  input :io_req_uop_is_amo
  input :io_req_uop_uses_ldq
  input :io_req_uop_uses_stq
  input :io_req_uop_is_sys_pc2epc
  input :io_req_uop_is_unique
  input :io_req_uop_flush_on_commit
  input :io_req_uop_ldst_is_rs1
  input :io_req_uop_ldst, width: 6
  input :io_req_uop_lrs1, width: 6
  input :io_req_uop_lrs2, width: 6
  input :io_req_uop_lrs3, width: 6
  input :io_req_uop_ldst_val
  input :io_req_uop_dst_rtype, width: 2
  input :io_req_uop_lrs1_rtype, width: 2
  input :io_req_uop_lrs2_rtype, width: 2
  input :io_req_uop_frs3_en
  input :io_req_uop_fp_val
  input :io_req_uop_fp_single
  input :io_req_uop_xcpt_pf_if
  input :io_req_uop_xcpt_ae_if
  input :io_req_uop_xcpt_ma_if
  input :io_req_uop_bp_debug_if
  input :io_req_uop_bp_xcpt_if
  input :io_req_uop_debug_fsrc, width: 2
  input :io_req_uop_debug_tsrc, width: 2
  input :io_req_addr, width: 40
  input :io_req_data, width: 64
  input :io_req_is_hella
  input :io_req_tag_match
  input :io_req_old_meta_coh_state, width: 2
  input :io_req_old_meta_tag, width: 20
  input :io_req_way_en, width: 4
  input :io_req_sdq_id, width: 5
  input :io_req_is_probe
  output :io_idx_valid
  output :io_idx_bits, width: 6
  output :io_way_valid
  output :io_way_bits, width: 4
  output :io_tag_valid
  output :io_tag_bits, width: 28
  input :io_mem_acquire_ready
  output :io_mem_acquire_valid
  output :io_mem_acquire_bits_param, width: 3
  output :io_mem_acquire_bits_source, width: 2
  output :io_mem_acquire_bits_address, width: 32
  output :io_mem_grant_ready
  input :io_mem_grant_valid
  input :io_mem_grant_bits_opcode, width: 3
  input :io_mem_grant_bits_param, width: 2
  input :io_mem_grant_bits_size, width: 4
  input :io_mem_grant_bits_sink, width: 3
  input :io_mem_grant_bits_data, width: 64
  input :io_mem_finish_ready
  output :io_mem_finish_valid
  output :io_mem_finish_bits_sink, width: 3
  input :io_prober_state_valid
  input :io_prober_state_bits, width: 40
  input :io_refill_ready
  output :io_refill_valid
  output :io_refill_bits_way_en, width: 4
  output :io_refill_bits_addr, width: 12
  output :io_refill_bits_data, width: 64
  input :io_meta_write_ready
  output :io_meta_write_valid
  output :io_meta_write_bits_idx, width: 6
  output :io_meta_write_bits_way_en, width: 4
  output :io_meta_write_bits_data_coh_state, width: 2
  output :io_meta_write_bits_data_tag, width: 20
  input :io_meta_read_ready
  output :io_meta_read_valid
  output :io_meta_read_bits_idx, width: 6
  output :io_meta_read_bits_way_en, width: 4
  output :io_meta_read_bits_tag, width: 20
  input :io_meta_resp_valid
  input :io_meta_resp_bits_coh_state, width: 2
  input :io_wb_req_ready
  output :io_wb_req_valid
  output :io_wb_req_bits_tag, width: 20
  output :io_wb_req_bits_idx, width: 6
  output :io_wb_req_bits_param, width: 3
  output :io_wb_req_bits_way_en, width: 4
  input :io_lb_read_ready
  output :io_lb_read_valid
  output :io_lb_read_bits_id
  output :io_lb_read_bits_offset, width: 3
  input :io_lb_resp, width: 64
  input :io_lb_write_ready
  output :io_lb_write_valid
  output :io_lb_write_bits_id
  output :io_lb_write_bits_offset, width: 3
  output :io_lb_write_bits_data, width: 64
  input :io_replay_ready
  output :io_replay_valid
  output :io_replay_bits_uop_uopc, width: 7
  output :io_replay_bits_uop_inst, width: 32
  output :io_replay_bits_uop_debug_inst, width: 32
  output :io_replay_bits_uop_is_rvc
  output :io_replay_bits_uop_debug_pc, width: 40
  output :io_replay_bits_uop_iq_type, width: 3
  output :io_replay_bits_uop_fu_code, width: 10
  output :io_replay_bits_uop_ctrl_br_type, width: 4
  output :io_replay_bits_uop_ctrl_op1_sel, width: 2
  output :io_replay_bits_uop_ctrl_op2_sel, width: 3
  output :io_replay_bits_uop_ctrl_imm_sel, width: 3
  output :io_replay_bits_uop_ctrl_op_fcn, width: 5
  output :io_replay_bits_uop_ctrl_fcn_dw
  output :io_replay_bits_uop_ctrl_csr_cmd, width: 3
  output :io_replay_bits_uop_ctrl_is_load
  output :io_replay_bits_uop_ctrl_is_sta
  output :io_replay_bits_uop_ctrl_is_std
  output :io_replay_bits_uop_iw_state, width: 2
  output :io_replay_bits_uop_iw_p1_poisoned
  output :io_replay_bits_uop_iw_p2_poisoned
  output :io_replay_bits_uop_is_br
  output :io_replay_bits_uop_is_jalr
  output :io_replay_bits_uop_is_jal
  output :io_replay_bits_uop_is_sfb
  output :io_replay_bits_uop_br_mask, width: 8
  output :io_replay_bits_uop_br_tag, width: 3
  output :io_replay_bits_uop_ftq_idx, width: 4
  output :io_replay_bits_uop_edge_inst
  output :io_replay_bits_uop_pc_lob, width: 6
  output :io_replay_bits_uop_taken
  output :io_replay_bits_uop_imm_packed, width: 20
  output :io_replay_bits_uop_csr_addr, width: 12
  output :io_replay_bits_uop_rob_idx, width: 5
  output :io_replay_bits_uop_ldq_idx, width: 3
  output :io_replay_bits_uop_stq_idx, width: 3
  output :io_replay_bits_uop_rxq_idx, width: 2
  output :io_replay_bits_uop_pdst, width: 6
  output :io_replay_bits_uop_prs1, width: 6
  output :io_replay_bits_uop_prs2, width: 6
  output :io_replay_bits_uop_prs3, width: 6
  output :io_replay_bits_uop_ppred, width: 4
  output :io_replay_bits_uop_prs1_busy
  output :io_replay_bits_uop_prs2_busy
  output :io_replay_bits_uop_prs3_busy
  output :io_replay_bits_uop_ppred_busy
  output :io_replay_bits_uop_stale_pdst, width: 6
  output :io_replay_bits_uop_exception
  output :io_replay_bits_uop_exc_cause, width: 64
  output :io_replay_bits_uop_bypassable
  output :io_replay_bits_uop_mem_cmd, width: 5
  output :io_replay_bits_uop_mem_size, width: 2
  output :io_replay_bits_uop_mem_signed
  output :io_replay_bits_uop_is_fence
  output :io_replay_bits_uop_is_fencei
  output :io_replay_bits_uop_is_amo
  output :io_replay_bits_uop_uses_ldq
  output :io_replay_bits_uop_uses_stq
  output :io_replay_bits_uop_is_sys_pc2epc
  output :io_replay_bits_uop_is_unique
  output :io_replay_bits_uop_flush_on_commit
  output :io_replay_bits_uop_ldst_is_rs1
  output :io_replay_bits_uop_ldst, width: 6
  output :io_replay_bits_uop_lrs1, width: 6
  output :io_replay_bits_uop_lrs2, width: 6
  output :io_replay_bits_uop_lrs3, width: 6
  output :io_replay_bits_uop_ldst_val
  output :io_replay_bits_uop_dst_rtype, width: 2
  output :io_replay_bits_uop_lrs1_rtype, width: 2
  output :io_replay_bits_uop_lrs2_rtype, width: 2
  output :io_replay_bits_uop_frs3_en
  output :io_replay_bits_uop_fp_val
  output :io_replay_bits_uop_fp_single
  output :io_replay_bits_uop_xcpt_pf_if
  output :io_replay_bits_uop_xcpt_ae_if
  output :io_replay_bits_uop_xcpt_ma_if
  output :io_replay_bits_uop_bp_debug_if
  output :io_replay_bits_uop_bp_xcpt_if
  output :io_replay_bits_uop_debug_fsrc, width: 2
  output :io_replay_bits_uop_debug_tsrc, width: 2
  output :io_replay_bits_addr, width: 40
  output :io_replay_bits_is_hella
  output :io_replay_bits_way_en, width: 4
  output :io_replay_bits_sdq_id, width: 5
  input :io_resp_ready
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
  output :io_resp_bits_data, width: 64
  output :io_resp_bits_is_hella
  input :io_wb_resp
  output :io_probe_rdy

  wire :io_req_pri_rdy_0
  wire :io_lb_read_valid_0
  wire :io_mem_grant_ready_0
  wire :io_req_sec_rdy_0
  wire :_rpq_io_enq_ready
  wire :_rpq_io_deq_valid
  wire :_rpq_io_deq_bits_uop_uopc, width: 7
  wire :_rpq_io_deq_bits_uop_inst, width: 32
  wire :_rpq_io_deq_bits_uop_debug_inst, width: 32
  wire :_rpq_io_deq_bits_uop_is_rvc
  wire :_rpq_io_deq_bits_uop_debug_pc, width: 40
  wire :_rpq_io_deq_bits_uop_iq_type, width: 3
  wire :_rpq_io_deq_bits_uop_fu_code, width: 10
  wire :_rpq_io_deq_bits_uop_ctrl_br_type, width: 4
  wire :_rpq_io_deq_bits_uop_ctrl_op1_sel, width: 2
  wire :_rpq_io_deq_bits_uop_ctrl_op2_sel, width: 3
  wire :_rpq_io_deq_bits_uop_ctrl_imm_sel, width: 3
  wire :_rpq_io_deq_bits_uop_ctrl_op_fcn, width: 5
  wire :_rpq_io_deq_bits_uop_ctrl_fcn_dw
  wire :_rpq_io_deq_bits_uop_ctrl_csr_cmd, width: 3
  wire :_rpq_io_deq_bits_uop_ctrl_is_load
  wire :_rpq_io_deq_bits_uop_ctrl_is_sta
  wire :_rpq_io_deq_bits_uop_ctrl_is_std
  wire :_rpq_io_deq_bits_uop_iw_state, width: 2
  wire :_rpq_io_deq_bits_uop_iw_p1_poisoned
  wire :_rpq_io_deq_bits_uop_iw_p2_poisoned
  wire :_rpq_io_deq_bits_uop_is_br
  wire :_rpq_io_deq_bits_uop_is_jalr
  wire :_rpq_io_deq_bits_uop_is_jal
  wire :_rpq_io_deq_bits_uop_is_sfb
  wire :_rpq_io_deq_bits_uop_br_mask, width: 8
  wire :_rpq_io_deq_bits_uop_br_tag, width: 3
  wire :_rpq_io_deq_bits_uop_ftq_idx, width: 4
  wire :_rpq_io_deq_bits_uop_edge_inst
  wire :_rpq_io_deq_bits_uop_pc_lob, width: 6
  wire :_rpq_io_deq_bits_uop_taken
  wire :_rpq_io_deq_bits_uop_imm_packed, width: 20
  wire :_rpq_io_deq_bits_uop_csr_addr, width: 12
  wire :_rpq_io_deq_bits_uop_rob_idx, width: 5
  wire :_rpq_io_deq_bits_uop_ldq_idx, width: 3
  wire :_rpq_io_deq_bits_uop_stq_idx, width: 3
  wire :_rpq_io_deq_bits_uop_rxq_idx, width: 2
  wire :_rpq_io_deq_bits_uop_pdst, width: 6
  wire :_rpq_io_deq_bits_uop_prs1, width: 6
  wire :_rpq_io_deq_bits_uop_prs2, width: 6
  wire :_rpq_io_deq_bits_uop_prs3, width: 6
  wire :_rpq_io_deq_bits_uop_ppred, width: 4
  wire :_rpq_io_deq_bits_uop_prs1_busy
  wire :_rpq_io_deq_bits_uop_prs2_busy
  wire :_rpq_io_deq_bits_uop_prs3_busy
  wire :_rpq_io_deq_bits_uop_ppred_busy
  wire :_rpq_io_deq_bits_uop_stale_pdst, width: 6
  wire :_rpq_io_deq_bits_uop_exception
  wire :_rpq_io_deq_bits_uop_exc_cause, width: 64
  wire :_rpq_io_deq_bits_uop_bypassable
  wire :_rpq_io_deq_bits_uop_mem_cmd, width: 5
  wire :_rpq_io_deq_bits_uop_mem_size, width: 2
  wire :_rpq_io_deq_bits_uop_mem_signed
  wire :_rpq_io_deq_bits_uop_is_fence
  wire :_rpq_io_deq_bits_uop_is_fencei
  wire :_rpq_io_deq_bits_uop_is_amo
  wire :_rpq_io_deq_bits_uop_uses_ldq
  wire :_rpq_io_deq_bits_uop_uses_stq
  wire :_rpq_io_deq_bits_uop_is_sys_pc2epc
  wire :_rpq_io_deq_bits_uop_is_unique
  wire :_rpq_io_deq_bits_uop_flush_on_commit
  wire :_rpq_io_deq_bits_uop_ldst_is_rs1
  wire :_rpq_io_deq_bits_uop_ldst, width: 6
  wire :_rpq_io_deq_bits_uop_lrs1, width: 6
  wire :_rpq_io_deq_bits_uop_lrs2, width: 6
  wire :_rpq_io_deq_bits_uop_lrs3, width: 6
  wire :_rpq_io_deq_bits_uop_ldst_val
  wire :_rpq_io_deq_bits_uop_dst_rtype, width: 2
  wire :_rpq_io_deq_bits_uop_lrs1_rtype, width: 2
  wire :_rpq_io_deq_bits_uop_lrs2_rtype, width: 2
  wire :_rpq_io_deq_bits_uop_frs3_en
  wire :_rpq_io_deq_bits_uop_fp_val
  wire :_rpq_io_deq_bits_uop_fp_single
  wire :_rpq_io_deq_bits_uop_xcpt_pf_if
  wire :_rpq_io_deq_bits_uop_xcpt_ae_if
  wire :_rpq_io_deq_bits_uop_xcpt_ma_if
  wire :_rpq_io_deq_bits_uop_bp_debug_if
  wire :_rpq_io_deq_bits_uop_bp_xcpt_if
  wire :_rpq_io_deq_bits_uop_debug_fsrc, width: 2
  wire :_rpq_io_deq_bits_uop_debug_tsrc, width: 2
  wire :_rpq_io_deq_bits_addr, width: 40
  wire :_rpq_io_deq_bits_is_hella
  wire :_rpq_io_empty
  wire :state, width: 5
  wire :req_uop_mem_cmd, width: 5
  wire :req_addr, width: 40
  wire :req_old_meta_coh_state, width: 2
  wire :req_old_meta_tag, width: 20
  wire :req_way_en, width: 4
  wire :req_needs_wb
  wire :new_coh_state, width: 2
  wire :_needs_second_acq_T_27
  wire :_needs_second_acq_T_28
  wire :_needs_second_acq_T_30
  wire :_needs_second_acq_T_32
  wire :_needs_second_acq_T_33
  wire :_needs_second_acq_T_34
  wire :_needs_second_acq_T_35
  wire :_needs_second_acq_T_39
  wire :_needs_second_acq_T_40
  wire :_needs_second_acq_T_41
  wire :_needs_second_acq_T_42
  wire :_needs_second_acq_T_43
  wire :_needs_second_acq_T_50
  wire :_needs_second_acq_T_52
  wire :_grow_param_r_T, width: 4
  wire :_grow_param_r_T_27, width: 2
  wire :_GEN, width: 32
  wire :_state_T_37
  wire :_state_T_38
  wire :_state_T_40
  wire :_state_T_42
  wire :_state_T_43
  wire :_state_T_44
  wire :_state_T_45
  wire :_state_T_49
  wire :_state_T_50
  wire :_state_T_51
  wire :_state_T_52
  wire :_state_T_53
  wire :_state_r_c_cat_T_96
  wire :_state_r_c_cat_T_98
  wire :_GEN_0
  wire :_r_beats1_decode_T, width: 27
  wire :r_beats1, width: 9
  wire :r_counter, width: 9
  wire :_r_counter1_T, width: 9
  wire :refill_done
  wire :_sec_rdy_T_4
  wire :_sec_rdy_T_5
  wire :_sec_rdy_T_6
  wire :_rpq_io_enq_valid_T
  wire :_rpq_io_enq_valid_T_1
  wire :rpq_io_enq_valid
  wire :grantack_valid
  wire :grantack_bits_sink, width: 3
  wire :refill_ctr, width: 3
  wire :commit_line
  wire :grant_had_data
  wire :finish_to_prefetch
  wire :meta_hazard, width: 2
  wire :_io_probe_rdy_T_2
  wire :_io_probe_rdy_T_3
  wire :_io_probe_rdy_T_4
  wire :_io_probe_rdy_T_8
  wire :_io_way_valid_T_1
  wire :_state_r_T, width: 4
  wire :state_is_hit
  wire :io_mem_acquire_valid_0
  wire :_GEN_1
  wire :_drain_load_T_28
  wire :_drain_load_T_30
  wire :_drain_load_T_31
  wire :_drain_load_T_32
  wire :_drain_load_T_33
  wire :_drain_load_T_37
  wire :_drain_load_T_38
  wire :_drain_load_T_39
  wire :_drain_load_T_40
  wire :_drain_load_T_41
  wire :drain_load
  wire :_GEN_2
  wire :io_resp_bits_data_zeroed, width: 32
  wire :io_resp_bits_data_zeroed_1, width: 16
  wire :io_resp_bits_data_zeroed_2, width: 8
  wire :io_meta_read_valid_0
  wire :_GEN_3
  wire :_GEN_4
  wire :_GEN_5
  wire :_GEN_6
  wire :io_wb_req_valid_0
  wire :_GEN_7
  wire :_GEN_8
  wire :_GEN_9
  wire :_GEN_10
  wire :io_refill_valid_0
  wire :_GEN_11
  wire :_GEN_12
  wire :_GEN_13
  wire :io_replay_valid_0
  wire :rpq_io_deq_ready
  wire :_r_c_cat_T_23
  wire :_r_c_cat_T_24
  wire :_r_c_cat_T_26
  wire :_r_c_cat_T_28
  wire :_r_c_cat_T_29
  wire :_r_c_cat_T_30
  wire :_r_c_cat_T_31
  wire :_r_c_cat_T_35
  wire :_r_c_cat_T_36
  wire :_r_c_cat_T_37
  wire :_r_c_cat_T_38
  wire :_r_c_cat_T_39
  wire :_GEN_14
  wire :_r_T_64, width: 4
  wire :_GEN_15
  wire :io_meta_write_valid_0
  wire :_GEN_16
  wire :io_mem_finish_valid_0
  wire :_GEN_17
  wire :_GEN_18
  wire :_GEN_19
  wire :_GEN_20
  wire :_GEN_21
  wire :_state_r_T_59, width: 4
  wire :state_is_hit_1
  wire :_coh_on_grant_T, width: 4
  wire :_r_T_91, width: 2
  wire :_GEN_26, width: 32
  wire :_state_r_T_86, width: 2
  wire :_GEN_27, width: 32
  wire :_r_T_123, width: 4
  wire :is_hit_1
  wire :_r_T_150, width: 2
  wire :_GEN_28, width: 32
  wire :_state_r_T_27, width: 2
  wire :_GEN_29, width: 32
  wire :_r1_T, width: 4
  wire :_r1_T_27, width: 2
  wire :_r2_T, width: 4
  wire :_r2_T_27, width: 2
  wire :_GEN_30, width: 32
  wire :_GEN_31, width: 32
  wire :_GEN_32
  wire :dirties_cat, width: 2
  wire :_GEN_33
  wire :_GEN_34
  wire :_GEN_35
  wire :_GEN_36
  wire :_GEN_37
  wire :_GEN_38
  wire :_GEN_39
  wire :_GEN_40
  wire :_GEN_41
  wire :dirtier_coh_state, width: 2

  instance :rpq, BranchKillableQueue
  port :clock => [:rpq, :clock]
  port :reset => [:rpq, :reset]
  port [:rpq, :io_enq_ready] => :_rpq_io_enq_ready
  port :rpq_io_enq_valid => [:rpq, :io_enq_valid]
  port :io_req_uop_uopc => [:rpq, :io_enq_bits_uop_uopc]
  port :io_req_uop_inst => [:rpq, :io_enq_bits_uop_inst]
  port :io_req_uop_debug_inst => [:rpq, :io_enq_bits_uop_debug_inst]
  port :io_req_uop_is_rvc => [:rpq, :io_enq_bits_uop_is_rvc]
  port :io_req_uop_debug_pc => [:rpq, :io_enq_bits_uop_debug_pc]
  port :io_req_uop_iq_type => [:rpq, :io_enq_bits_uop_iq_type]
  port :io_req_uop_fu_code => [:rpq, :io_enq_bits_uop_fu_code]
  port :io_req_uop_ctrl_br_type => [:rpq, :io_enq_bits_uop_ctrl_br_type]
  port :io_req_uop_ctrl_op1_sel => [:rpq, :io_enq_bits_uop_ctrl_op1_sel]
  port :io_req_uop_ctrl_op2_sel => [:rpq, :io_enq_bits_uop_ctrl_op2_sel]
  port :io_req_uop_ctrl_imm_sel => [:rpq, :io_enq_bits_uop_ctrl_imm_sel]
  port :io_req_uop_ctrl_op_fcn => [:rpq, :io_enq_bits_uop_ctrl_op_fcn]
  port :io_req_uop_ctrl_fcn_dw => [:rpq, :io_enq_bits_uop_ctrl_fcn_dw]
  port :io_req_uop_ctrl_csr_cmd => [:rpq, :io_enq_bits_uop_ctrl_csr_cmd]
  port :io_req_uop_ctrl_is_load => [:rpq, :io_enq_bits_uop_ctrl_is_load]
  port :io_req_uop_ctrl_is_sta => [:rpq, :io_enq_bits_uop_ctrl_is_sta]
  port :io_req_uop_ctrl_is_std => [:rpq, :io_enq_bits_uop_ctrl_is_std]
  port :io_req_uop_iw_state => [:rpq, :io_enq_bits_uop_iw_state]
  port :io_req_uop_iw_p1_poisoned => [:rpq, :io_enq_bits_uop_iw_p1_poisoned]
  port :io_req_uop_iw_p2_poisoned => [:rpq, :io_enq_bits_uop_iw_p2_poisoned]
  port :io_req_uop_is_br => [:rpq, :io_enq_bits_uop_is_br]
  port :io_req_uop_is_jalr => [:rpq, :io_enq_bits_uop_is_jalr]
  port :io_req_uop_is_jal => [:rpq, :io_enq_bits_uop_is_jal]
  port :io_req_uop_is_sfb => [:rpq, :io_enq_bits_uop_is_sfb]
  port :io_req_uop_br_mask => [:rpq, :io_enq_bits_uop_br_mask]
  port :io_req_uop_br_tag => [:rpq, :io_enq_bits_uop_br_tag]
  port :io_req_uop_ftq_idx => [:rpq, :io_enq_bits_uop_ftq_idx]
  port :io_req_uop_edge_inst => [:rpq, :io_enq_bits_uop_edge_inst]
  port :io_req_uop_pc_lob => [:rpq, :io_enq_bits_uop_pc_lob]
  port :io_req_uop_taken => [:rpq, :io_enq_bits_uop_taken]
  port :io_req_uop_imm_packed => [:rpq, :io_enq_bits_uop_imm_packed]
  port :io_req_uop_csr_addr => [:rpq, :io_enq_bits_uop_csr_addr]
  port :io_req_uop_rob_idx => [:rpq, :io_enq_bits_uop_rob_idx]
  port :io_req_uop_ldq_idx => [:rpq, :io_enq_bits_uop_ldq_idx]
  port :io_req_uop_stq_idx => [:rpq, :io_enq_bits_uop_stq_idx]
  port :io_req_uop_rxq_idx => [:rpq, :io_enq_bits_uop_rxq_idx]
  port :io_req_uop_pdst => [:rpq, :io_enq_bits_uop_pdst]
  port :io_req_uop_prs1 => [:rpq, :io_enq_bits_uop_prs1]
  port :io_req_uop_prs2 => [:rpq, :io_enq_bits_uop_prs2]
  port :io_req_uop_prs3 => [:rpq, :io_enq_bits_uop_prs3]
  port :io_req_uop_ppred => [:rpq, :io_enq_bits_uop_ppred]
  port :io_req_uop_prs1_busy => [:rpq, :io_enq_bits_uop_prs1_busy]
  port :io_req_uop_prs2_busy => [:rpq, :io_enq_bits_uop_prs2_busy]
  port :io_req_uop_prs3_busy => [:rpq, :io_enq_bits_uop_prs3_busy]
  port :io_req_uop_ppred_busy => [:rpq, :io_enq_bits_uop_ppred_busy]
  port :io_req_uop_stale_pdst => [:rpq, :io_enq_bits_uop_stale_pdst]
  port :io_req_uop_exception => [:rpq, :io_enq_bits_uop_exception]
  port :io_req_uop_exc_cause => [:rpq, :io_enq_bits_uop_exc_cause]
  port :io_req_uop_bypassable => [:rpq, :io_enq_bits_uop_bypassable]
  port :io_req_uop_mem_cmd => [:rpq, :io_enq_bits_uop_mem_cmd]
  port :io_req_uop_mem_size => [:rpq, :io_enq_bits_uop_mem_size]
  port :io_req_uop_mem_signed => [:rpq, :io_enq_bits_uop_mem_signed]
  port :io_req_uop_is_fence => [:rpq, :io_enq_bits_uop_is_fence]
  port :io_req_uop_is_fencei => [:rpq, :io_enq_bits_uop_is_fencei]
  port :io_req_uop_is_amo => [:rpq, :io_enq_bits_uop_is_amo]
  port :io_req_uop_uses_ldq => [:rpq, :io_enq_bits_uop_uses_ldq]
  port :io_req_uop_uses_stq => [:rpq, :io_enq_bits_uop_uses_stq]
  port :io_req_uop_is_sys_pc2epc => [:rpq, :io_enq_bits_uop_is_sys_pc2epc]
  port :io_req_uop_is_unique => [:rpq, :io_enq_bits_uop_is_unique]
  port :io_req_uop_flush_on_commit => [:rpq, :io_enq_bits_uop_flush_on_commit]
  port :io_req_uop_ldst_is_rs1 => [:rpq, :io_enq_bits_uop_ldst_is_rs1]
  port :io_req_uop_ldst => [:rpq, :io_enq_bits_uop_ldst]
  port :io_req_uop_lrs1 => [:rpq, :io_enq_bits_uop_lrs1]
  port :io_req_uop_lrs2 => [:rpq, :io_enq_bits_uop_lrs2]
  port :io_req_uop_lrs3 => [:rpq, :io_enq_bits_uop_lrs3]
  port :io_req_uop_ldst_val => [:rpq, :io_enq_bits_uop_ldst_val]
  port :io_req_uop_dst_rtype => [:rpq, :io_enq_bits_uop_dst_rtype]
  port :io_req_uop_lrs1_rtype => [:rpq, :io_enq_bits_uop_lrs1_rtype]
  port :io_req_uop_lrs2_rtype => [:rpq, :io_enq_bits_uop_lrs2_rtype]
  port :io_req_uop_frs3_en => [:rpq, :io_enq_bits_uop_frs3_en]
  port :io_req_uop_fp_val => [:rpq, :io_enq_bits_uop_fp_val]
  port :io_req_uop_fp_single => [:rpq, :io_enq_bits_uop_fp_single]
  port :io_req_uop_xcpt_pf_if => [:rpq, :io_enq_bits_uop_xcpt_pf_if]
  port :io_req_uop_xcpt_ae_if => [:rpq, :io_enq_bits_uop_xcpt_ae_if]
  port :io_req_uop_xcpt_ma_if => [:rpq, :io_enq_bits_uop_xcpt_ma_if]
  port :io_req_uop_bp_debug_if => [:rpq, :io_enq_bits_uop_bp_debug_if]
  port :io_req_uop_bp_xcpt_if => [:rpq, :io_enq_bits_uop_bp_xcpt_if]
  port :io_req_uop_debug_fsrc => [:rpq, :io_enq_bits_uop_debug_fsrc]
  port :io_req_uop_debug_tsrc => [:rpq, :io_enq_bits_uop_debug_tsrc]
  port :io_req_addr => [:rpq, :io_enq_bits_addr]
  port :io_req_data => [:rpq, :io_enq_bits_data]
  port :io_req_is_hella => [:rpq, :io_enq_bits_is_hella]
  port :io_req_tag_match => [:rpq, :io_enq_bits_tag_match]
  port :io_req_old_meta_coh_state => [:rpq, :io_enq_bits_old_meta_coh_state]
  port :io_req_old_meta_tag => [:rpq, :io_enq_bits_old_meta_tag]
  port :io_req_way_en => [:rpq, :io_enq_bits_way_en]
  port :io_req_sdq_id => [:rpq, :io_enq_bits_sdq_id]
  port :rpq_io_deq_ready => [:rpq, :io_deq_ready]
  port [:rpq, :io_deq_valid] => :_rpq_io_deq_valid
  port [:rpq, :io_deq_bits_uop_uopc] => :_rpq_io_deq_bits_uop_uopc
  port [:rpq, :io_deq_bits_uop_inst] => :_rpq_io_deq_bits_uop_inst
  port [:rpq, :io_deq_bits_uop_debug_inst] => :_rpq_io_deq_bits_uop_debug_inst
  port [:rpq, :io_deq_bits_uop_is_rvc] => :_rpq_io_deq_bits_uop_is_rvc
  port [:rpq, :io_deq_bits_uop_debug_pc] => :_rpq_io_deq_bits_uop_debug_pc
  port [:rpq, :io_deq_bits_uop_iq_type] => :_rpq_io_deq_bits_uop_iq_type
  port [:rpq, :io_deq_bits_uop_fu_code] => :_rpq_io_deq_bits_uop_fu_code
  port [:rpq, :io_deq_bits_uop_ctrl_br_type] => :_rpq_io_deq_bits_uop_ctrl_br_type
  port [:rpq, :io_deq_bits_uop_ctrl_op1_sel] => :_rpq_io_deq_bits_uop_ctrl_op1_sel
  port [:rpq, :io_deq_bits_uop_ctrl_op2_sel] => :_rpq_io_deq_bits_uop_ctrl_op2_sel
  port [:rpq, :io_deq_bits_uop_ctrl_imm_sel] => :_rpq_io_deq_bits_uop_ctrl_imm_sel
  port [:rpq, :io_deq_bits_uop_ctrl_op_fcn] => :_rpq_io_deq_bits_uop_ctrl_op_fcn
  port [:rpq, :io_deq_bits_uop_ctrl_fcn_dw] => :_rpq_io_deq_bits_uop_ctrl_fcn_dw
  port [:rpq, :io_deq_bits_uop_ctrl_csr_cmd] => :_rpq_io_deq_bits_uop_ctrl_csr_cmd
  port [:rpq, :io_deq_bits_uop_ctrl_is_load] => :_rpq_io_deq_bits_uop_ctrl_is_load
  port [:rpq, :io_deq_bits_uop_ctrl_is_sta] => :_rpq_io_deq_bits_uop_ctrl_is_sta
  port [:rpq, :io_deq_bits_uop_ctrl_is_std] => :_rpq_io_deq_bits_uop_ctrl_is_std
  port [:rpq, :io_deq_bits_uop_iw_state] => :_rpq_io_deq_bits_uop_iw_state
  port [:rpq, :io_deq_bits_uop_iw_p1_poisoned] => :_rpq_io_deq_bits_uop_iw_p1_poisoned
  port [:rpq, :io_deq_bits_uop_iw_p2_poisoned] => :_rpq_io_deq_bits_uop_iw_p2_poisoned
  port [:rpq, :io_deq_bits_uop_is_br] => :_rpq_io_deq_bits_uop_is_br
  port [:rpq, :io_deq_bits_uop_is_jalr] => :_rpq_io_deq_bits_uop_is_jalr
  port [:rpq, :io_deq_bits_uop_is_jal] => :_rpq_io_deq_bits_uop_is_jal
  port [:rpq, :io_deq_bits_uop_is_sfb] => :_rpq_io_deq_bits_uop_is_sfb
  port [:rpq, :io_deq_bits_uop_br_mask] => :_rpq_io_deq_bits_uop_br_mask
  port [:rpq, :io_deq_bits_uop_br_tag] => :_rpq_io_deq_bits_uop_br_tag
  port [:rpq, :io_deq_bits_uop_ftq_idx] => :_rpq_io_deq_bits_uop_ftq_idx
  port [:rpq, :io_deq_bits_uop_edge_inst] => :_rpq_io_deq_bits_uop_edge_inst
  port [:rpq, :io_deq_bits_uop_pc_lob] => :_rpq_io_deq_bits_uop_pc_lob
  port [:rpq, :io_deq_bits_uop_taken] => :_rpq_io_deq_bits_uop_taken
  port [:rpq, :io_deq_bits_uop_imm_packed] => :_rpq_io_deq_bits_uop_imm_packed
  port [:rpq, :io_deq_bits_uop_csr_addr] => :_rpq_io_deq_bits_uop_csr_addr
  port [:rpq, :io_deq_bits_uop_rob_idx] => :_rpq_io_deq_bits_uop_rob_idx
  port [:rpq, :io_deq_bits_uop_ldq_idx] => :_rpq_io_deq_bits_uop_ldq_idx
  port [:rpq, :io_deq_bits_uop_stq_idx] => :_rpq_io_deq_bits_uop_stq_idx
  port [:rpq, :io_deq_bits_uop_rxq_idx] => :_rpq_io_deq_bits_uop_rxq_idx
  port [:rpq, :io_deq_bits_uop_pdst] => :_rpq_io_deq_bits_uop_pdst
  port [:rpq, :io_deq_bits_uop_prs1] => :_rpq_io_deq_bits_uop_prs1
  port [:rpq, :io_deq_bits_uop_prs2] => :_rpq_io_deq_bits_uop_prs2
  port [:rpq, :io_deq_bits_uop_prs3] => :_rpq_io_deq_bits_uop_prs3
  port [:rpq, :io_deq_bits_uop_ppred] => :_rpq_io_deq_bits_uop_ppred
  port [:rpq, :io_deq_bits_uop_prs1_busy] => :_rpq_io_deq_bits_uop_prs1_busy
  port [:rpq, :io_deq_bits_uop_prs2_busy] => :_rpq_io_deq_bits_uop_prs2_busy
  port [:rpq, :io_deq_bits_uop_prs3_busy] => :_rpq_io_deq_bits_uop_prs3_busy
  port [:rpq, :io_deq_bits_uop_ppred_busy] => :_rpq_io_deq_bits_uop_ppred_busy
  port [:rpq, :io_deq_bits_uop_stale_pdst] => :_rpq_io_deq_bits_uop_stale_pdst
  port [:rpq, :io_deq_bits_uop_exception] => :_rpq_io_deq_bits_uop_exception
  port [:rpq, :io_deq_bits_uop_exc_cause] => :_rpq_io_deq_bits_uop_exc_cause
  port [:rpq, :io_deq_bits_uop_bypassable] => :_rpq_io_deq_bits_uop_bypassable
  port [:rpq, :io_deq_bits_uop_mem_cmd] => :_rpq_io_deq_bits_uop_mem_cmd
  port [:rpq, :io_deq_bits_uop_mem_size] => :_rpq_io_deq_bits_uop_mem_size
  port [:rpq, :io_deq_bits_uop_mem_signed] => :_rpq_io_deq_bits_uop_mem_signed
  port [:rpq, :io_deq_bits_uop_is_fence] => :_rpq_io_deq_bits_uop_is_fence
  port [:rpq, :io_deq_bits_uop_is_fencei] => :_rpq_io_deq_bits_uop_is_fencei
  port [:rpq, :io_deq_bits_uop_is_amo] => :_rpq_io_deq_bits_uop_is_amo
  port [:rpq, :io_deq_bits_uop_uses_ldq] => :_rpq_io_deq_bits_uop_uses_ldq
  port [:rpq, :io_deq_bits_uop_uses_stq] => :_rpq_io_deq_bits_uop_uses_stq
  port [:rpq, :io_deq_bits_uop_is_sys_pc2epc] => :_rpq_io_deq_bits_uop_is_sys_pc2epc
  port [:rpq, :io_deq_bits_uop_is_unique] => :_rpq_io_deq_bits_uop_is_unique
  port [:rpq, :io_deq_bits_uop_flush_on_commit] => :_rpq_io_deq_bits_uop_flush_on_commit
  port [:rpq, :io_deq_bits_uop_ldst_is_rs1] => :_rpq_io_deq_bits_uop_ldst_is_rs1
  port [:rpq, :io_deq_bits_uop_ldst] => :_rpq_io_deq_bits_uop_ldst
  port [:rpq, :io_deq_bits_uop_lrs1] => :_rpq_io_deq_bits_uop_lrs1
  port [:rpq, :io_deq_bits_uop_lrs2] => :_rpq_io_deq_bits_uop_lrs2
  port [:rpq, :io_deq_bits_uop_lrs3] => :_rpq_io_deq_bits_uop_lrs3
  port [:rpq, :io_deq_bits_uop_ldst_val] => :_rpq_io_deq_bits_uop_ldst_val
  port [:rpq, :io_deq_bits_uop_dst_rtype] => :_rpq_io_deq_bits_uop_dst_rtype
  port [:rpq, :io_deq_bits_uop_lrs1_rtype] => :_rpq_io_deq_bits_uop_lrs1_rtype
  port [:rpq, :io_deq_bits_uop_lrs2_rtype] => :_rpq_io_deq_bits_uop_lrs2_rtype
  port [:rpq, :io_deq_bits_uop_frs3_en] => :_rpq_io_deq_bits_uop_frs3_en
  port [:rpq, :io_deq_bits_uop_fp_val] => :_rpq_io_deq_bits_uop_fp_val
  port [:rpq, :io_deq_bits_uop_fp_single] => :_rpq_io_deq_bits_uop_fp_single
  port [:rpq, :io_deq_bits_uop_xcpt_pf_if] => :_rpq_io_deq_bits_uop_xcpt_pf_if
  port [:rpq, :io_deq_bits_uop_xcpt_ae_if] => :_rpq_io_deq_bits_uop_xcpt_ae_if
  port [:rpq, :io_deq_bits_uop_xcpt_ma_if] => :_rpq_io_deq_bits_uop_xcpt_ma_if
  port [:rpq, :io_deq_bits_uop_bp_debug_if] => :_rpq_io_deq_bits_uop_bp_debug_if
  port [:rpq, :io_deq_bits_uop_bp_xcpt_if] => :_rpq_io_deq_bits_uop_bp_xcpt_if
  port [:rpq, :io_deq_bits_uop_debug_fsrc] => :_rpq_io_deq_bits_uop_debug_fsrc
  port [:rpq, :io_deq_bits_uop_debug_tsrc] => :_rpq_io_deq_bits_uop_debug_tsrc
  port [:rpq, :io_deq_bits_addr] => :_rpq_io_deq_bits_addr
  port [:rpq, :io_deq_bits_is_hella] => :_rpq_io_deq_bits_is_hella
  port [:rpq, :io_deq_bits_sdq_id] => :io_replay_bits_sdq_id
  port :io_brupdate_b1_resolve_mask => [:rpq, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:rpq, :io_brupdate_b1_mispredict_mask]
  port :io_exception => [:rpq, :io_flush]
  port [:rpq, :io_empty] => :_rpq_io_empty

  sequential clock: :clock do
    _state_1 = mux(_GEN_36, mux((~_GEN_37), lit(14, width: 5), state), mux((_rpq_io_empty | (_rpq_io_deq_valid & (~drain_load))), lit(4, width: 5), state))
    _state_2 = mux(io_meta_resp_valid, mux(reduce_and(io_meta_resp_bits_coh_state), lit(7, width: 5), lit(11, width: 5)), lit(4, width: 5))
    _state_3 = mux(_rpq_io_enq_valid_T, mux((io_req_tag_match & state_is_hit_1), lit(12, width: 5), lit(1, width: 5)), state)
    _state_4 = mux(_GEN_21, lit(0, width: 5), mux(_rpq_io_enq_valid_T_1, mux(is_hit_1, lit(4, width: 5), lit(1, width: 5)), _state_3))
    _state_5 = mux(_sec_rdy_T_6, mux(finish_to_prefetch, lit(17, width: 5), lit(0, width: 5)), mux(_io_way_valid_T_1, _state_4, state))
    _state_6 = mux(_sec_rdy_T_4, mux(_GEN_33, lit(14, width: 5), state), mux(_sec_rdy_T_5, mux(_GEN_39, lit(15, width: 5), state), _state_5))
    _state_7 = mux(_GEN_8, mux((_GEN_38 & reduce_and(refill_ctr)), lit(12, width: 5), state), mux(_GEN_11, mux((_rpq_io_empty & (~rpq_io_enq_valid)), lit(13, width: 5), state), _state_6))
    _state_8 = mux(_GEN_6, mux((io_wb_req_ready & io_wb_req_valid_0), lit(10, width: 5), state), mux(_GEN_7, mux(io_wb_resp, lit(11, width: 5), state), _state_7))
    _state_9 = mux(_GEN_3, lit(6, width: 5), mux(_GEN_4, _state_2, mux(_GEN_5, mux(_GEN_33, lit(9, width: 5), state), _state_8)))
    _state_10 = mux(_io_probe_rdy_T_8, mux((io_meta_read_ready & io_meta_read_valid_0), lit(5, width: 5), state), _state_9)
    _state_11 = mux(_io_probe_rdy_T_3, mux(refill_done, mux(grant_had_data, lit(3, width: 5), lit(12, width: 5)), state), mux(_io_probe_rdy_T_4, mux((~_GEN_35), _state_1, state), _state_10))
    _state_12 = mux(_io_probe_rdy_T_2, mux((io_mem_acquire_ready & io_mem_acquire_valid_0), lit(2, width: 5), state), _state_11)
    _state_13 = mux(_rpq_io_enq_valid_T, mux((io_req_tag_match & state_is_hit), lit(12, width: 5), lit(1, width: 5)), state)
    state <= mux(reset, lit(0, width: 5), mux(reduce_or(state), _state_12, _state_13))
    _req_needs_wb_14 = mux(reduce_or(state), mux(_GEN_41, req_needs_wb, reduce_and(io_req_old_meta_coh_state)), mux(_rpq_io_enq_valid_T, reduce_and(io_req_old_meta_coh_state), req_needs_wb))
    req_needs_wb <= mux(reset, lit(0, width: 1), _req_needs_wb_14)
    _new_coh_state_15 = mux(((_coh_on_grant_T == lit(4, width: 4)) | (_coh_on_grant_T == lit(0, width: 4))), lit(2, width: 2), cat(lit(0, width: 1), (_coh_on_grant_T == lit(1, width: 4))))
    _new_coh_state_16 = mux(refill_done, mux((_coh_on_grant_T == lit(12, width: 4)), lit(3, width: 2), _new_coh_state_15), mux(_GEN_32, dirtier_coh_state, new_coh_state))
    _new_coh_state_17 = mux(_GEN_14, (_GEN_26 >> (_r_T_64.resize(6) * lit(2, width: 6)).resize(6))[1..0], mux(_GEN_32, dirtier_coh_state, new_coh_state))
    _new_coh_state_18 = mux(is_hit_1, (_GEN_28 >> (_r_T_123.resize(6) * lit(2, width: 6)).resize(6))[1..0], lit(0, width: 2))
    _new_coh_state_19 = mux(state_is_hit_1, (_GEN_27 >> (_state_r_T_59.resize(6) * lit(2, width: 6)).resize(6))[1..0], io_req_old_meta_coh_state)
    _new_coh_state_20 = mux(_rpq_io_enq_valid_T, mux(io_req_tag_match, _new_coh_state_19, lit(0, width: 2)), mux(_GEN_32, dirtier_coh_state, new_coh_state))
    _new_coh_state_21 = mux(((_GEN_17 | (~_io_way_valid_T_1)) | _GEN_21), mux(_GEN_32, dirtier_coh_state, new_coh_state), mux(_rpq_io_enq_valid_T_1, _new_coh_state_18, _new_coh_state_20))
    _new_coh_state_22 = mux(_GEN_13, mux(_GEN_32, dirtier_coh_state, new_coh_state), mux(_GEN_11, _new_coh_state_17, _new_coh_state_21))
    _new_coh_state_23 = mux(_io_probe_rdy_T_2, mux(_GEN_32, dirtier_coh_state, new_coh_state), mux(_io_probe_rdy_T_3, _new_coh_state_16, _new_coh_state_22))
    _new_coh_state_24 = mux(state_is_hit, (_GEN_29 >> (_state_r_T.resize(6) * lit(2, width: 6)).resize(6))[1..0], io_req_old_meta_coh_state)
    _new_coh_state_25 = mux(_rpq_io_enq_valid_T, mux(io_req_tag_match, _new_coh_state_24, lit(0, width: 2)), mux(_GEN_32, dirtier_coh_state, new_coh_state))
    new_coh_state <= mux(reset, lit(0, width: 2), mux(reduce_or(state), _new_coh_state_23, _new_coh_state_25))
    r_counter <= mux(reset, lit(0, width: 9), mux(_GEN_0, mux((r_counter == lit(0, width: 9)), r_beats1, _r_counter1_T), r_counter))
    _meta_hazard_26 = mux(_GEN_33, lit(1, width: 2), mux(reduce_or(meta_hazard), (meta_hazard + lit(1, width: 2)).resize(2), meta_hazard))
    meta_hazard <= mux(reset, lit(0, width: 2), _meta_hazard_26)
    _req_uop_mem_cmd_27 = mux(reduce_or(state), (((((~_GEN_20) & _io_way_valid_T_1) & (~_GEN_40)) & _rpq_io_enq_valid_T) | _GEN_34), (_rpq_io_enq_valid_T | _GEN_34))
    req_uop_mem_cmd <= mux(_req_uop_mem_cmd_27, io_req_uop_mem_cmd, req_uop_mem_cmd)
    req_addr <= mux(reduce_or(state), mux(_GEN_41, req_addr, io_req_addr), mux(_rpq_io_enq_valid_T, io_req_addr, req_addr))
    req_old_meta_coh_state <= mux(reduce_or(state), mux(_GEN_41, req_old_meta_coh_state, io_req_old_meta_coh_state), mux(_rpq_io_enq_valid_T, io_req_old_meta_coh_state, req_old_meta_coh_state))
    req_old_meta_tag <= mux(reduce_or(state), mux(_GEN_41, req_old_meta_tag, io_req_old_meta_tag), mux(_rpq_io_enq_valid_T, io_req_old_meta_tag, req_old_meta_tag))
    req_way_en <= mux(reduce_or(state), mux(_GEN_41, req_way_en, io_req_way_en), mux(_rpq_io_enq_valid_T, io_req_way_en, req_way_en))
    _grantack_valid_28 = mux(refill_done, (io_mem_grant_bits_opcode[2] & (~io_mem_grant_bits_opcode[1])), grantack_valid)
    _grantack_valid_29 = mux(_sec_rdy_T_5, ((~_GEN_39) & grantack_valid), ((((_sec_rdy_T_6 | (~_io_way_valid_T_1)) | _GEN_40) | (~_rpq_io_enq_valid_T)) & grantack_valid))
    _grantack_valid_30 = mux((~_io_probe_rdy_T_2), mux(_io_probe_rdy_T_3, _grantack_valid_28, mux((~_GEN_16), _grantack_valid_29, grantack_valid)), grantack_valid)
    grantack_valid <= mux(reduce_or(state), _grantack_valid_30, ((~_rpq_io_enq_valid_T) & grantack_valid))
    _refill_ctr_31 = mux((((_GEN_18 | (~_io_way_valid_T_1)) | _GEN_40) | (~_rpq_io_enq_valid_T)), refill_ctr, lit(0, width: 3))
    _refill_ctr_32 = mux(_GEN_8, mux(_GEN_38, (refill_ctr + lit(1, width: 3)).resize(3), refill_ctr), _refill_ctr_31)
    refill_ctr <= mux(reduce_or(state), mux((~_GEN_10), _refill_ctr_32, refill_ctr), mux(_rpq_io_enq_valid_T, lit(0, width: 3), refill_ctr))
    grantack_bits_sink <= mux((_GEN_1 | (~refill_done)), grantack_bits_sink, io_mem_grant_bits_sink)
    _commit_line_33 = mux(_io_probe_rdy_T_3, ((~refill_done) & commit_line), ((_io_probe_rdy_T_4 & _GEN_35) | commit_line))
    commit_line <= mux((~_GEN_1), _commit_line_33, commit_line)
    _grant_had_data_34 = mux(_io_probe_rdy_T_3, mux(_GEN_0, io_mem_grant_bits_opcode[0], grant_had_data), ((((_GEN_19 | (~_io_way_valid_T_1)) | _GEN_40) | (~_rpq_io_enq_valid_T)) & grant_had_data))
    grant_had_data <= (reduce_or(state) & mux(_io_probe_rdy_T_2, grant_had_data, _grant_had_data_34))
    _finish_to_prefetch_35 = ((((((_io_probe_rdy_T_8 | _GEN_3) | _GEN_4) | _GEN_5) | _GEN_15) | (~(_sec_rdy_T_4 & _GEN_33))) & finish_to_prefetch)
    _finish_to_prefetch_36 = mux(_io_probe_rdy_T_4, ((_GEN_35 | (~(_GEN_36 & (~_GEN_37)))) & finish_to_prefetch), _finish_to_prefetch_35)
    finish_to_prefetch <= mux((~_GEN_2), _finish_to_prefetch_36, finish_to_prefetch)
  end

  behavior do
    _needs_second_acq_T_27 <= (req_uop_mem_cmd == lit(1, width: 5))
    _needs_second_acq_T_28 <= (req_uop_mem_cmd == lit(17, width: 5))
    _needs_second_acq_T_30 <= (req_uop_mem_cmd == lit(7, width: 5))
    _needs_second_acq_T_32 <= (req_uop_mem_cmd == lit(4, width: 5))
    _needs_second_acq_T_33 <= (req_uop_mem_cmd == lit(9, width: 5))
    _needs_second_acq_T_34 <= (req_uop_mem_cmd == lit(10, width: 5))
    _needs_second_acq_T_35 <= (req_uop_mem_cmd == lit(11, width: 5))
    _needs_second_acq_T_39 <= (req_uop_mem_cmd == lit(8, width: 5))
    _needs_second_acq_T_40 <= (req_uop_mem_cmd == lit(12, width: 5))
    _needs_second_acq_T_41 <= (req_uop_mem_cmd == lit(13, width: 5))
    _needs_second_acq_T_42 <= (req_uop_mem_cmd == lit(14, width: 5))
    _needs_second_acq_T_43 <= (req_uop_mem_cmd == lit(15, width: 5))
    _needs_second_acq_T_50 <= (req_uop_mem_cmd == lit(3, width: 5))
    _needs_second_acq_T_52 <= (req_uop_mem_cmd == lit(6, width: 5))
    __grow_param_r_t_37 = (((_needs_second_acq_T_27 | _needs_second_acq_T_28) | _needs_second_acq_T_30) | _needs_second_acq_T_32)
    __grow_param_r_t_38 = (((__grow_param_r_t_37 | _needs_second_acq_T_33) | _needs_second_acq_T_34) | _needs_second_acq_T_35)
    __grow_param_r_t_39 = (((__grow_param_r_t_38 | _needs_second_acq_T_39) | _needs_second_acq_T_40) | _needs_second_acq_T_41)
    __grow_param_r_t_40 = (((__grow_param_r_t_39 | _needs_second_acq_T_42) | _needs_second_acq_T_43) | _needs_second_acq_T_50)
    _grow_param_r_T <= cat(
      ((__grow_param_r_t_39 | _needs_second_acq_T_42) | _needs_second_acq_T_43),
      (__grow_param_r_t_40 | _needs_second_acq_T_52), new_coh_state
    )
    _grow_param_r_T_27 <= cat(lit(0, width: 1), (_grow_param_r_T == lit(12, width: 4)))
    _GEN <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _grow_param_r_T_27, _grow_param_r_T_27,
      _grow_param_r_T_27, _grow_param_r_T_27, _grow_param_r_T_27, lit(3, width: 2), lit(2, width: 2),
      lit(2, width: 2), lit(1, width: 2), lit(3, width: 2), lit(2, width: 2), lit(1, width: 2),
      lit(0, width: 2)
    )
    _state_T_37 <= (io_req_uop_mem_cmd == lit(1, width: 5))
    _state_T_38 <= (io_req_uop_mem_cmd == lit(17, width: 5))
    _state_T_40 <= (io_req_uop_mem_cmd == lit(7, width: 5))
    _state_T_42 <= (io_req_uop_mem_cmd == lit(4, width: 5))
    _state_T_43 <= (io_req_uop_mem_cmd == lit(9, width: 5))
    _state_T_44 <= (io_req_uop_mem_cmd == lit(10, width: 5))
    _state_T_45 <= (io_req_uop_mem_cmd == lit(11, width: 5))
    _state_T_49 <= (io_req_uop_mem_cmd == lit(8, width: 5))
    _state_T_50 <= (io_req_uop_mem_cmd == lit(12, width: 5))
    _state_T_51 <= (io_req_uop_mem_cmd == lit(13, width: 5))
    _state_T_52 <= (io_req_uop_mem_cmd == lit(14, width: 5))
    _state_T_53 <= (io_req_uop_mem_cmd == lit(15, width: 5))
    _state_r_c_cat_T_96 <= (io_req_uop_mem_cmd == lit(3, width: 5))
    _state_r_c_cat_T_98 <= (io_req_uop_mem_cmd == lit(6, width: 5))
    _GEN_0 <= (io_mem_grant_ready_0 & io_mem_grant_valid)
    _r_beats1_decode_T <= (lit(0xfff, width: 27) << io_mem_grant_bits_size)
    r_beats1 <= mux(io_mem_grant_bits_opcode[0], (~_r_beats1_decode_T[11..3]), lit(0, width: 9))
    _r_counter1_T <= (r_counter - lit(1, width: 9))
    refill_done <= (((r_counter == lit(1, width: 9)) | (r_beats1 == lit(0, width: 9))) & _GEN_0)
    _sec_rdy_T_4 <= (state == lit(13, width: 5))
    _sec_rdy_T_5 <= (state == lit(14, width: 5))
    _sec_rdy_T_6 <= (state == lit(15, width: 5))
    _rpq_io_enq_valid_T <= (io_req_pri_val & io_req_pri_rdy_0)
    _rpq_io_enq_valid_T_1 <= (io_req_sec_val & io_req_sec_rdy_0)
    rpq_io_enq_valid <= ((_rpq_io_enq_valid_T | _rpq_io_enq_valid_T_1) & (~((io_req_uop_mem_cmd == lit(2, width: 5)) | _state_r_c_cat_T_96)))
    _io_probe_rdy_T_2 <= (state == lit(1, width: 5))
    _io_probe_rdy_T_3 <= (state == lit(2, width: 5))
    _io_probe_rdy_T_4 <= (state == lit(3, width: 5))
    _io_probe_rdy_T_8 <= (state == lit(4, width: 5))
    _io_way_valid_T_1 <= (state == lit(17, width: 5))
    _io_req_sec_rdy_0_41 = ((((((_state_T_37 | _state_T_38) | _state_T_40) | _state_T_42) | _state_T_43) | _state_T_44) | _state_T_45)
    _io_req_sec_rdy_0_42 = (((((_io_req_sec_rdy_0_41 | _state_T_49) | _state_T_50) | _state_T_51) | _state_T_52) | _state_T_53)
    _io_req_sec_rdy_0_43 = (((_io_req_sec_rdy_0_42 | _state_r_c_cat_T_96) | _state_r_c_cat_T_98) & (~(__grow_param_r_t_40 | _needs_second_acq_T_52)))
    _io_req_sec_rdy_0_44 = (((~_io_req_sec_rdy_0_43) & (~io_req_is_probe)) & (~((((~reduce_or(state)) | _sec_rdy_T_4) | _sec_rdy_T_5) | _sec_rdy_T_6)))
    io_req_sec_rdy_0 <= (_io_req_sec_rdy_0_44 & _rpq_io_enq_ready)
    _state_r_T <= cat(
      _io_req_sec_rdy_0_42, ((_io_req_sec_rdy_0_42 | _state_r_c_cat_T_96) | _state_r_c_cat_T_98),
      io_req_old_meta_coh_state
    )
    _state_is_hit_45 = (((_state_r_T == lit(3, width: 4)) | (_state_r_T == lit(2, width: 4))) | (_state_r_T == lit(1, width: 4)))
    _state_is_hit_46 = (((_state_is_hit_45 | (_state_r_T == lit(7, width: 4))) | (_state_r_T == lit(6, width: 4))) | reduce_and(_state_r_T))
    state_is_hit <= (_state_is_hit_46 | (_state_r_T == lit(14, width: 4)))
    io_mem_acquire_valid_0 <= (reduce_or(state) & _io_probe_rdy_T_2)
    _GEN_1 <= ((~reduce_or(state)) | _io_probe_rdy_T_2)
    io_mem_grant_ready_0 <= (((~_GEN_1) & _io_probe_rdy_T_3) & ((~io_mem_grant_bits_opcode[0]) | io_lb_write_ready))
    _drain_load_T_28 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(7, width: 5))
    _drain_load_T_30 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(4, width: 5))
    _drain_load_T_31 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(9, width: 5))
    _drain_load_T_32 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(10, width: 5))
    _drain_load_T_33 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(11, width: 5))
    _drain_load_T_37 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(8, width: 5))
    _drain_load_T_38 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(12, width: 5))
    _drain_load_T_39 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(13, width: 5))
    _drain_load_T_40 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(14, width: 5))
    _drain_load_T_41 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(15, width: 5))
    _drain_load_47 = ((_rpq_io_deq_bits_uop_mem_cmd == lit(0, width: 5)) | (_rpq_io_deq_bits_uop_mem_cmd == lit(16, width: 5)))
    _drain_load_48 = (((_drain_load_47 | (_rpq_io_deq_bits_uop_mem_cmd == lit(6, width: 5))) | _drain_load_T_28) | _drain_load_T_30)
    _drain_load_49 = ((((_drain_load_48 | _drain_load_T_31) | _drain_load_T_32) | _drain_load_T_33) | _drain_load_T_37)
    _drain_load_50 = ((((_drain_load_49 | _drain_load_T_38) | _drain_load_T_39) | _drain_load_T_40) | _drain_load_T_41)
    _drain_load_51 = ((_rpq_io_deq_bits_uop_mem_cmd == lit(1, width: 5)) | (_rpq_io_deq_bits_uop_mem_cmd == lit(17, width: 5)))
    _drain_load_52 = ((((_drain_load_51 | _drain_load_T_28) | _drain_load_T_30) | _drain_load_T_31) | _drain_load_T_32)
    _drain_load_53 = ((((_drain_load_52 | _drain_load_T_33) | _drain_load_T_37) | _drain_load_T_38) | _drain_load_T_39)
    drain_load <= ((_drain_load_50 & (~((_drain_load_53 | _drain_load_T_40) | _drain_load_T_41))) & (_rpq_io_deq_bits_uop_mem_cmd != lit(6, width: 5)))
    _GEN_2 <= (((~reduce_or(state)) | _io_probe_rdy_T_2) | _io_probe_rdy_T_3)
    io_resp_bits_data_zeroed <= mux(_rpq_io_deq_bits_addr[2], io_lb_resp[63..32], io_lb_resp[31..0])
    io_resp_bits_data_zeroed_1 <= mux(_rpq_io_deq_bits_addr[1], io_resp_bits_data_zeroed[31..16], io_resp_bits_data_zeroed[15..0])
    io_resp_bits_data_zeroed_2 <= mux(_rpq_io_deq_bits_addr[0], io_resp_bits_data_zeroed_1[15..8], io_resp_bits_data_zeroed_1[7..0])
    _io_meta_read_valid_0_54 = ((~((((~reduce_or(state)) | _io_probe_rdy_T_2) | _io_probe_rdy_T_3) | _io_probe_rdy_T_4)) & _io_probe_rdy_T_8)
    _io_meta_read_valid_0_55 = (((~io_prober_state_valid) | (~grantack_valid)) | (io_prober_state_bits[11..6] != req_addr[11..6]))
    io_meta_read_valid_0 <= (_io_meta_read_valid_0_54 & _io_meta_read_valid_0_55)
    _GEN_3 <= (state == lit(5, width: 5))
    _GEN_4 <= (state == lit(6, width: 5))
    _GEN_5 <= (state == lit(7, width: 5))
    _GEN_6 <= (state == lit(9, width: 5))
    _io_wb_req_valid_0_56 = (((((~reduce_or(state)) | _io_probe_rdy_T_2) | _io_probe_rdy_T_3) | _io_probe_rdy_T_4) | _io_probe_rdy_T_8)
    io_wb_req_valid_0 <= ((~(((_io_wb_req_valid_0_56 | _GEN_3) | _GEN_4) | _GEN_5)) & _GEN_6)
    _GEN_7 <= (state == lit(10, width: 5))
    _GEN_8 <= (state == lit(11, width: 5))
    _GEN_9 <= (((((_io_probe_rdy_T_8 | _GEN_3) | _GEN_4) | _GEN_5) | _GEN_6) | _GEN_7)
    io_lb_read_valid_0 <= ((~_GEN_2) & mux(_io_probe_rdy_T_4, (_rpq_io_deq_valid & drain_load), ((~_GEN_9) & _GEN_8)))
    _GEN_10 <= (((_io_probe_rdy_T_2 | _io_probe_rdy_T_3) | _io_probe_rdy_T_4) | _GEN_9)
    io_refill_valid_0 <= ((((~((~reduce_or(state)) | _GEN_10)) & _GEN_8) & io_lb_read_ready) & io_lb_read_valid_0)
    _GEN_11 <= (state == lit(12, width: 5))
    _GEN_12 <= ((((((_io_probe_rdy_T_8 | _GEN_3) | _GEN_4) | _GEN_5) | _GEN_6) | _GEN_7) | _GEN_8)
    _GEN_13 <= (_io_probe_rdy_T_4 | _GEN_12)
    io_replay_valid_0 <= (((~((((~reduce_or(state)) | _io_probe_rdy_T_2) | _io_probe_rdy_T_3) | _GEN_13)) & _GEN_11) & _rpq_io_deq_valid)
    _rpq_io_deq_ready_57 = mux(_io_probe_rdy_T_4, ((io_resp_ready & io_lb_read_ready) & drain_load), (((~_GEN_12) & _GEN_11) & io_replay_ready))
    rpq_io_deq_ready <= ((~_GEN_2) & _rpq_io_deq_ready_57)
    _r_c_cat_T_23 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(1, width: 5))
    _r_c_cat_T_24 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(17, width: 5))
    _r_c_cat_T_26 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(7, width: 5))
    _r_c_cat_T_28 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(4, width: 5))
    _r_c_cat_T_29 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(9, width: 5))
    _r_c_cat_T_30 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(10, width: 5))
    _r_c_cat_T_31 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(11, width: 5))
    _r_c_cat_T_35 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(8, width: 5))
    _r_c_cat_T_36 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(12, width: 5))
    _r_c_cat_T_37 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(13, width: 5))
    _r_c_cat_T_38 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(14, width: 5))
    _r_c_cat_T_39 <= (_rpq_io_deq_bits_uop_mem_cmd == lit(15, width: 5))
    __gen_14_58 = (((((_r_c_cat_T_23 | _r_c_cat_T_24) | _r_c_cat_T_26) | _r_c_cat_T_28) | _r_c_cat_T_29) | _r_c_cat_T_30)
    __gen_14_59 = (((((__gen_14_58 | _r_c_cat_T_31) | _r_c_cat_T_35) | _r_c_cat_T_36) | _r_c_cat_T_37) | _r_c_cat_T_38)
    _GEN_14 <= ((io_replay_ready & io_replay_valid_0) & (__gen_14_59 | _r_c_cat_T_39))
    __r_t_64_60 = (((__gen_14_59 | _r_c_cat_T_39) | (_rpq_io_deq_bits_uop_mem_cmd == lit(3, width: 5))) | (_rpq_io_deq_bits_uop_mem_cmd == lit(6, width: 5)))
    _r_T_64 <= cat((__gen_14_59 | _r_c_cat_T_39), __r_t_64_60, new_coh_state)
    _GEN_15 <= (((_GEN_6 | _GEN_7) | _GEN_8) | _GEN_11)
    io_meta_write_valid_0 <= ((~((_io_wb_req_valid_0_56 | _GEN_3) | _GEN_4)) & (_GEN_5 | ((~_GEN_15) & _sec_rdy_T_4)))
    __gen_16_61 = (((((((_io_probe_rdy_T_4 | _io_probe_rdy_T_8) | _GEN_3) | _GEN_4) | _GEN_5) | _GEN_6) | _GEN_7) | _GEN_8)
    _GEN_16 <= ((__gen_16_61 | _GEN_11) | _sec_rdy_T_4)
    io_mem_finish_valid_0 <= (((~((((~reduce_or(state)) | _io_probe_rdy_T_2) | _io_probe_rdy_T_3) | _GEN_16)) & _sec_rdy_T_5) & grantack_valid)
    _GEN_17 <= ((_sec_rdy_T_4 | _sec_rdy_T_5) | _sec_rdy_T_6)
    _GEN_18 <= (_GEN_11 | _GEN_17)
    _GEN_19 <= (__gen_16_61 | _GEN_18)
    _GEN_20 <= ((_io_probe_rdy_T_2 | _io_probe_rdy_T_3) | _GEN_19)
    io_req_pri_rdy_0 <= ((~reduce_or(state)) | ((~_GEN_20) & _io_way_valid_T_1))
    _GEN_21 <= ((io_req_sec_val & (~io_req_sec_rdy_0)) | io_clear_prefetch)
    _state_r_T_59 <= cat(
      _io_req_sec_rdy_0_42, ((_io_req_sec_rdy_0_42 | _state_r_c_cat_T_96) | _state_r_c_cat_T_98),
      io_req_old_meta_coh_state
    )
    _state_is_hit_1_62 = (((_state_r_T_59 == lit(3, width: 4)) | (_state_r_T_59 == lit(2, width: 4))) | (_state_r_T_59 == lit(1, width: 4)))
    _state_is_hit_1_63 = ((_state_is_hit_1_62 | (_state_r_T_59 == lit(7, width: 4))) | (_state_r_T_59 == lit(6, width: 4)))
    state_is_hit_1 <= ((_state_is_hit_1_63 | reduce_and(_state_r_T_59)) | (_state_r_T_59 == lit(14, width: 4)))
    _coh_on_grant_T <= cat(
      ((__grow_param_r_t_39 | _needs_second_acq_T_42) | _needs_second_acq_T_43),
      (__grow_param_r_t_40 | _needs_second_acq_T_52), io_mem_grant_bits_param
    )
    _r_T_91 <= cat(lit(0, width: 1), (_r_T_64 == lit(12, width: 4)))
    _GEN_26 <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _r_T_91, _r_T_91, _r_T_91, _r_T_91,
      _r_T_91, lit(3, width: 2), lit(2, width: 2), lit(2, width: 2), lit(1, width: 2),
      lit(3, width: 2), lit(2, width: 2), lit(1, width: 2), lit(0, width: 2)
    )
    _state_r_T_86 <= cat(lit(0, width: 1), (_state_r_T_59 == lit(12, width: 4)))
    _GEN_27 <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _state_r_T_86, _state_r_T_86,
      _state_r_T_86, _state_r_T_86, _state_r_T_86, lit(3, width: 2), lit(2, width: 2),
      lit(2, width: 2), lit(1, width: 2), lit(3, width: 2), lit(2, width: 2), lit(1, width: 2),
      lit(0, width: 2)
    )
    _r_T_123 <= cat(
      _io_req_sec_rdy_0_42, ((_io_req_sec_rdy_0_42 | _state_r_c_cat_T_96) | _state_r_c_cat_T_98),
      new_coh_state
    )
    _is_hit_1_64 = (((_r_T_123 == lit(3, width: 4)) | (_r_T_123 == lit(2, width: 4))) | (_r_T_123 == lit(1, width: 4)))
    _is_hit_1_65 = (((_is_hit_1_64 | (_r_T_123 == lit(7, width: 4))) | (_r_T_123 == lit(6, width: 4))) | reduce_and(_r_T_123))
    is_hit_1 <= (_is_hit_1_65 | (_r_T_123 == lit(14, width: 4)))
    _r_T_150 <= cat(lit(0, width: 1), (_r_T_123 == lit(12, width: 4)))
    _GEN_28 <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _r_T_150, _r_T_150, _r_T_150, _r_T_150,
      _r_T_150, lit(3, width: 2), lit(2, width: 2), lit(2, width: 2), lit(1, width: 2),
      lit(3, width: 2), lit(2, width: 2), lit(1, width: 2), lit(0, width: 2)
    )
    _state_r_T_27 <= cat(lit(0, width: 1), (_state_r_T == lit(12, width: 4)))
    _GEN_29 <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _state_r_T_27, _state_r_T_27,
      _state_r_T_27, _state_r_T_27, _state_r_T_27, lit(3, width: 2), lit(2, width: 2),
      lit(2, width: 2), lit(1, width: 2), lit(3, width: 2), lit(2, width: 2), lit(1, width: 2),
      lit(0, width: 2)
    )
    _r1_T <= cat(
      ((__grow_param_r_t_39 | _needs_second_acq_T_42) | _needs_second_acq_T_43),
      (__grow_param_r_t_40 | _needs_second_acq_T_52), new_coh_state
    )
    _r1_T_27 <= cat(lit(0, width: 1), (_r1_T == lit(12, width: 4)))
    _r2_T <= cat(
      _io_req_sec_rdy_0_42, ((_io_req_sec_rdy_0_42 | _state_r_c_cat_T_96) | _state_r_c_cat_T_98),
      new_coh_state
    )
    _r2_T_27 <= cat(lit(0, width: 1), (_r2_T == lit(12, width: 4)))
    _GEN_30 <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _r2_T_27, _r2_T_27, _r2_T_27, _r2_T_27,
      _r2_T_27, lit(3, width: 2), lit(2, width: 2), lit(2, width: 2), lit(1, width: 2),
      lit(3, width: 2), lit(2, width: 2), lit(1, width: 2), lit(0, width: 2)
    )
    _GEN_31 <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _r1_T_27, _r1_T_27, _r1_T_27, _r1_T_27,
      _r1_T_27, lit(3, width: 2), lit(2, width: 2), lit(2, width: 2), lit(1, width: 2),
      lit(3, width: 2), lit(2, width: 2), lit(1, width: 2), lit(0, width: 2)
    )
    __gen_32_66 = ((((_r1_T == lit(3, width: 4)) | (_r1_T == lit(2, width: 4))) | (_r1_T == lit(1, width: 4))) | (_r1_T == lit(7, width: 4)))
    __gen_32_67 = (((__gen_32_66 | (_r1_T == lit(6, width: 4))) | reduce_and(_r1_T)) | (_r1_T == lit(14, width: 4)))
    __gen_32_68 = ((((_r2_T == lit(3, width: 4)) | (_r2_T == lit(2, width: 4))) | (_r2_T == lit(1, width: 4))) | (_r2_T == lit(7, width: 4)))
    __gen_32_69 = (((__gen_32_68 | (_r2_T == lit(6, width: 4))) | reduce_and(_r2_T)) | (_r2_T == lit(14, width: 4)))
    _GEN_32 <= ((_rpq_io_enq_valid_T_1 & __gen_32_67) & __gen_32_69)
    dirties_cat <= cat(_io_req_sec_rdy_0_42, ((_io_req_sec_rdy_0_42 | _state_r_c_cat_T_96) | _state_r_c_cat_T_98))
    _GEN_33 <= (io_meta_write_ready & io_meta_write_valid_0)
    _GEN_34 <= (_rpq_io_enq_valid_T_1 & reduce_and(dirties_cat))
    _GEN_35 <= (rpq_io_deq_ready & _rpq_io_deq_valid)
    _GEN_36 <= (_rpq_io_empty & (~commit_line))
    _GEN_37 <= (_rpq_io_enq_ready & rpq_io_enq_valid)
    _GEN_38 <= (io_refill_ready & io_refill_valid_0)
    _GEN_39 <= ((io_mem_finish_ready & io_mem_finish_valid_0) | (~grantack_valid))
    _GEN_40 <= (_GEN_21 | _rpq_io_enq_valid_T_1)
    _GEN_41 <= (((_GEN_20 | (~_io_way_valid_T_1)) | _GEN_40) | (~_rpq_io_enq_valid_T))
    dirtier_coh_state <= mux(reduce_and(dirties_cat), (_GEN_30 >> (_r2_T.resize(6) * lit(2, width: 6)).resize(6))[1..0], (_GEN_31 >> (_r1_T.resize(6) * lit(2, width: 6)).resize(6))[1..0])
    io_req_pri_rdy <= io_req_pri_rdy_0
    io_req_sec_rdy <= io_req_sec_rdy_0
    io_idx_valid <= reduce_or(state)
    io_idx_bits <= req_addr[11..6]
    io_way_valid <= (~((~reduce_or(state)) | _io_way_valid_T_1))
    io_way_bits <= req_way_en
    io_tag_valid <= reduce_or(state)
    io_tag_bits <= req_addr[39..12]
    io_mem_acquire_valid <= io_mem_acquire_valid_0
    io_mem_acquire_bits_param <= cat(lit(0, width: 1), (_GEN >> (_grow_param_r_T.resize(6) * lit(2, width: 6)).resize(6))[1..0])
    io_mem_acquire_bits_source <= cat(lit(0, width: 1), io_id)
    io_mem_acquire_bits_address <= cat(req_addr[31..6], lit(0, width: 6))
    io_mem_grant_ready <= io_mem_grant_ready_0
    io_mem_finish_valid <= io_mem_finish_valid_0
    io_mem_finish_bits_sink <= grantack_bits_sink
    io_refill_valid <= io_refill_valid_0
    io_refill_bits_way_en <= req_way_en
    io_refill_bits_addr <= cat(req_addr[11..6], refill_ctr, lit(0, width: 3))
    io_refill_bits_data <= io_lb_resp
    io_meta_write_valid <= io_meta_write_valid_0
    io_meta_write_bits_idx <= req_addr[11..6]
    io_meta_write_bits_way_en <= req_way_en
    io_meta_write_bits_data_coh_state <= mux(_GEN_5, lit(0, width: 2), new_coh_state)
    io_meta_write_bits_data_tag <= req_addr[31..12]
    io_meta_read_valid <= io_meta_read_valid_0
    io_meta_read_bits_idx <= req_addr[11..6]
    io_meta_read_bits_way_en <= req_way_en
    io_meta_read_bits_tag <= req_addr[31..12]
    io_wb_req_valid <= io_wb_req_valid_0
    io_wb_req_bits_tag <= req_old_meta_tag
    io_wb_req_bits_idx <= req_addr[11..6]
    _io_wb_req_bits_param_70 = case_expr(req_old_meta_coh_state, {
      1 => lit(2, width: 3),
      0 => lit(5, width: 3)
    }, default: lit(0, width: 3), width: 3)
    io_wb_req_bits_param <= mux((reduce_and(req_old_meta_coh_state) | (req_old_meta_coh_state == lit(2, width: 2))), lit(1, width: 3), _io_wb_req_bits_param_70)
    io_wb_req_bits_way_en <= req_way_en
    io_lb_read_valid <= io_lb_read_valid_0
    io_lb_read_bits_id <= io_id
    io_lb_read_bits_offset <= mux(_io_probe_rdy_T_4, _rpq_io_deq_bits_addr[5..3], refill_ctr)
    io_lb_write_valid <= ((((~_GEN_1) & _io_probe_rdy_T_3) & io_mem_grant_bits_opcode[0]) & io_mem_grant_valid)
    io_lb_write_bits_id <= io_id
    io_lb_write_bits_offset <= (r_beats1[2..0] & (~_r_counter1_T[2..0]))
    io_lb_write_bits_data <= io_mem_grant_bits_data
    io_replay_valid <= io_replay_valid_0
    io_replay_bits_uop_uopc <= _rpq_io_deq_bits_uop_uopc
    io_replay_bits_uop_inst <= _rpq_io_deq_bits_uop_inst
    io_replay_bits_uop_debug_inst <= _rpq_io_deq_bits_uop_debug_inst
    io_replay_bits_uop_is_rvc <= _rpq_io_deq_bits_uop_is_rvc
    io_replay_bits_uop_debug_pc <= _rpq_io_deq_bits_uop_debug_pc
    io_replay_bits_uop_iq_type <= _rpq_io_deq_bits_uop_iq_type
    io_replay_bits_uop_fu_code <= _rpq_io_deq_bits_uop_fu_code
    io_replay_bits_uop_ctrl_br_type <= _rpq_io_deq_bits_uop_ctrl_br_type
    io_replay_bits_uop_ctrl_op1_sel <= _rpq_io_deq_bits_uop_ctrl_op1_sel
    io_replay_bits_uop_ctrl_op2_sel <= _rpq_io_deq_bits_uop_ctrl_op2_sel
    io_replay_bits_uop_ctrl_imm_sel <= _rpq_io_deq_bits_uop_ctrl_imm_sel
    io_replay_bits_uop_ctrl_op_fcn <= _rpq_io_deq_bits_uop_ctrl_op_fcn
    io_replay_bits_uop_ctrl_fcn_dw <= _rpq_io_deq_bits_uop_ctrl_fcn_dw
    io_replay_bits_uop_ctrl_csr_cmd <= _rpq_io_deq_bits_uop_ctrl_csr_cmd
    io_replay_bits_uop_ctrl_is_load <= _rpq_io_deq_bits_uop_ctrl_is_load
    io_replay_bits_uop_ctrl_is_sta <= _rpq_io_deq_bits_uop_ctrl_is_sta
    io_replay_bits_uop_ctrl_is_std <= _rpq_io_deq_bits_uop_ctrl_is_std
    io_replay_bits_uop_iw_state <= _rpq_io_deq_bits_uop_iw_state
    io_replay_bits_uop_iw_p1_poisoned <= _rpq_io_deq_bits_uop_iw_p1_poisoned
    io_replay_bits_uop_iw_p2_poisoned <= _rpq_io_deq_bits_uop_iw_p2_poisoned
    io_replay_bits_uop_is_br <= _rpq_io_deq_bits_uop_is_br
    io_replay_bits_uop_is_jalr <= _rpq_io_deq_bits_uop_is_jalr
    io_replay_bits_uop_is_jal <= _rpq_io_deq_bits_uop_is_jal
    io_replay_bits_uop_is_sfb <= _rpq_io_deq_bits_uop_is_sfb
    io_replay_bits_uop_br_mask <= _rpq_io_deq_bits_uop_br_mask
    io_replay_bits_uop_br_tag <= _rpq_io_deq_bits_uop_br_tag
    io_replay_bits_uop_ftq_idx <= _rpq_io_deq_bits_uop_ftq_idx
    io_replay_bits_uop_edge_inst <= _rpq_io_deq_bits_uop_edge_inst
    io_replay_bits_uop_pc_lob <= _rpq_io_deq_bits_uop_pc_lob
    io_replay_bits_uop_taken <= _rpq_io_deq_bits_uop_taken
    io_replay_bits_uop_imm_packed <= _rpq_io_deq_bits_uop_imm_packed
    io_replay_bits_uop_csr_addr <= _rpq_io_deq_bits_uop_csr_addr
    io_replay_bits_uop_rob_idx <= _rpq_io_deq_bits_uop_rob_idx
    io_replay_bits_uop_ldq_idx <= _rpq_io_deq_bits_uop_ldq_idx
    io_replay_bits_uop_stq_idx <= _rpq_io_deq_bits_uop_stq_idx
    io_replay_bits_uop_rxq_idx <= _rpq_io_deq_bits_uop_rxq_idx
    io_replay_bits_uop_pdst <= _rpq_io_deq_bits_uop_pdst
    io_replay_bits_uop_prs1 <= _rpq_io_deq_bits_uop_prs1
    io_replay_bits_uop_prs2 <= _rpq_io_deq_bits_uop_prs2
    io_replay_bits_uop_prs3 <= _rpq_io_deq_bits_uop_prs3
    io_replay_bits_uop_ppred <= _rpq_io_deq_bits_uop_ppred
    io_replay_bits_uop_prs1_busy <= _rpq_io_deq_bits_uop_prs1_busy
    io_replay_bits_uop_prs2_busy <= _rpq_io_deq_bits_uop_prs2_busy
    io_replay_bits_uop_prs3_busy <= _rpq_io_deq_bits_uop_prs3_busy
    io_replay_bits_uop_ppred_busy <= _rpq_io_deq_bits_uop_ppred_busy
    io_replay_bits_uop_stale_pdst <= _rpq_io_deq_bits_uop_stale_pdst
    io_replay_bits_uop_exception <= _rpq_io_deq_bits_uop_exception
    io_replay_bits_uop_exc_cause <= _rpq_io_deq_bits_uop_exc_cause
    io_replay_bits_uop_bypassable <= _rpq_io_deq_bits_uop_bypassable
    io_replay_bits_uop_mem_cmd <= _rpq_io_deq_bits_uop_mem_cmd
    io_replay_bits_uop_mem_size <= _rpq_io_deq_bits_uop_mem_size
    io_replay_bits_uop_mem_signed <= _rpq_io_deq_bits_uop_mem_signed
    io_replay_bits_uop_is_fence <= _rpq_io_deq_bits_uop_is_fence
    io_replay_bits_uop_is_fencei <= _rpq_io_deq_bits_uop_is_fencei
    io_replay_bits_uop_is_amo <= _rpq_io_deq_bits_uop_is_amo
    io_replay_bits_uop_uses_ldq <= _rpq_io_deq_bits_uop_uses_ldq
    io_replay_bits_uop_uses_stq <= _rpq_io_deq_bits_uop_uses_stq
    io_replay_bits_uop_is_sys_pc2epc <= _rpq_io_deq_bits_uop_is_sys_pc2epc
    io_replay_bits_uop_is_unique <= _rpq_io_deq_bits_uop_is_unique
    io_replay_bits_uop_flush_on_commit <= _rpq_io_deq_bits_uop_flush_on_commit
    io_replay_bits_uop_ldst_is_rs1 <= _rpq_io_deq_bits_uop_ldst_is_rs1
    io_replay_bits_uop_ldst <= _rpq_io_deq_bits_uop_ldst
    io_replay_bits_uop_lrs1 <= _rpq_io_deq_bits_uop_lrs1
    io_replay_bits_uop_lrs2 <= _rpq_io_deq_bits_uop_lrs2
    io_replay_bits_uop_lrs3 <= _rpq_io_deq_bits_uop_lrs3
    io_replay_bits_uop_ldst_val <= _rpq_io_deq_bits_uop_ldst_val
    io_replay_bits_uop_dst_rtype <= _rpq_io_deq_bits_uop_dst_rtype
    io_replay_bits_uop_lrs1_rtype <= _rpq_io_deq_bits_uop_lrs1_rtype
    io_replay_bits_uop_lrs2_rtype <= _rpq_io_deq_bits_uop_lrs2_rtype
    io_replay_bits_uop_frs3_en <= _rpq_io_deq_bits_uop_frs3_en
    io_replay_bits_uop_fp_val <= _rpq_io_deq_bits_uop_fp_val
    io_replay_bits_uop_fp_single <= _rpq_io_deq_bits_uop_fp_single
    io_replay_bits_uop_xcpt_pf_if <= _rpq_io_deq_bits_uop_xcpt_pf_if
    io_replay_bits_uop_xcpt_ae_if <= _rpq_io_deq_bits_uop_xcpt_ae_if
    io_replay_bits_uop_xcpt_ma_if <= _rpq_io_deq_bits_uop_xcpt_ma_if
    io_replay_bits_uop_bp_debug_if <= _rpq_io_deq_bits_uop_bp_debug_if
    io_replay_bits_uop_bp_xcpt_if <= _rpq_io_deq_bits_uop_bp_xcpt_if
    io_replay_bits_uop_debug_fsrc <= _rpq_io_deq_bits_uop_debug_fsrc
    io_replay_bits_uop_debug_tsrc <= _rpq_io_deq_bits_uop_debug_tsrc
    io_replay_bits_addr <= cat(req_addr[39..6], _rpq_io_deq_bits_addr[5..0])
    io_replay_bits_is_hella <= _rpq_io_deq_bits_is_hella
    io_replay_bits_way_en <= req_way_en
    io_resp_valid <= ((((_io_probe_rdy_T_4 & _rpq_io_deq_valid) & io_lb_read_ready) & io_lb_read_valid_0) & drain_load)
    io_resp_bits_uop_uopc <= _rpq_io_deq_bits_uop_uopc
    io_resp_bits_uop_inst <= _rpq_io_deq_bits_uop_inst
    io_resp_bits_uop_debug_inst <= _rpq_io_deq_bits_uop_debug_inst
    io_resp_bits_uop_is_rvc <= _rpq_io_deq_bits_uop_is_rvc
    io_resp_bits_uop_debug_pc <= _rpq_io_deq_bits_uop_debug_pc
    io_resp_bits_uop_iq_type <= _rpq_io_deq_bits_uop_iq_type
    io_resp_bits_uop_fu_code <= _rpq_io_deq_bits_uop_fu_code
    io_resp_bits_uop_ctrl_br_type <= _rpq_io_deq_bits_uop_ctrl_br_type
    io_resp_bits_uop_ctrl_op1_sel <= _rpq_io_deq_bits_uop_ctrl_op1_sel
    io_resp_bits_uop_ctrl_op2_sel <= _rpq_io_deq_bits_uop_ctrl_op2_sel
    io_resp_bits_uop_ctrl_imm_sel <= _rpq_io_deq_bits_uop_ctrl_imm_sel
    io_resp_bits_uop_ctrl_op_fcn <= _rpq_io_deq_bits_uop_ctrl_op_fcn
    io_resp_bits_uop_ctrl_fcn_dw <= _rpq_io_deq_bits_uop_ctrl_fcn_dw
    io_resp_bits_uop_ctrl_csr_cmd <= _rpq_io_deq_bits_uop_ctrl_csr_cmd
    io_resp_bits_uop_ctrl_is_load <= _rpq_io_deq_bits_uop_ctrl_is_load
    io_resp_bits_uop_ctrl_is_sta <= _rpq_io_deq_bits_uop_ctrl_is_sta
    io_resp_bits_uop_ctrl_is_std <= _rpq_io_deq_bits_uop_ctrl_is_std
    io_resp_bits_uop_iw_state <= _rpq_io_deq_bits_uop_iw_state
    io_resp_bits_uop_iw_p1_poisoned <= _rpq_io_deq_bits_uop_iw_p1_poisoned
    io_resp_bits_uop_iw_p2_poisoned <= _rpq_io_deq_bits_uop_iw_p2_poisoned
    io_resp_bits_uop_is_br <= _rpq_io_deq_bits_uop_is_br
    io_resp_bits_uop_is_jalr <= _rpq_io_deq_bits_uop_is_jalr
    io_resp_bits_uop_is_jal <= _rpq_io_deq_bits_uop_is_jal
    io_resp_bits_uop_is_sfb <= _rpq_io_deq_bits_uop_is_sfb
    io_resp_bits_uop_br_mask <= _rpq_io_deq_bits_uop_br_mask
    io_resp_bits_uop_br_tag <= _rpq_io_deq_bits_uop_br_tag
    io_resp_bits_uop_ftq_idx <= _rpq_io_deq_bits_uop_ftq_idx
    io_resp_bits_uop_edge_inst <= _rpq_io_deq_bits_uop_edge_inst
    io_resp_bits_uop_pc_lob <= _rpq_io_deq_bits_uop_pc_lob
    io_resp_bits_uop_taken <= _rpq_io_deq_bits_uop_taken
    io_resp_bits_uop_imm_packed <= _rpq_io_deq_bits_uop_imm_packed
    io_resp_bits_uop_csr_addr <= _rpq_io_deq_bits_uop_csr_addr
    io_resp_bits_uop_rob_idx <= _rpq_io_deq_bits_uop_rob_idx
    io_resp_bits_uop_ldq_idx <= _rpq_io_deq_bits_uop_ldq_idx
    io_resp_bits_uop_stq_idx <= _rpq_io_deq_bits_uop_stq_idx
    io_resp_bits_uop_rxq_idx <= _rpq_io_deq_bits_uop_rxq_idx
    io_resp_bits_uop_pdst <= _rpq_io_deq_bits_uop_pdst
    io_resp_bits_uop_prs1 <= _rpq_io_deq_bits_uop_prs1
    io_resp_bits_uop_prs2 <= _rpq_io_deq_bits_uop_prs2
    io_resp_bits_uop_prs3 <= _rpq_io_deq_bits_uop_prs3
    io_resp_bits_uop_ppred <= _rpq_io_deq_bits_uop_ppred
    io_resp_bits_uop_prs1_busy <= _rpq_io_deq_bits_uop_prs1_busy
    io_resp_bits_uop_prs2_busy <= _rpq_io_deq_bits_uop_prs2_busy
    io_resp_bits_uop_prs3_busy <= _rpq_io_deq_bits_uop_prs3_busy
    io_resp_bits_uop_ppred_busy <= _rpq_io_deq_bits_uop_ppred_busy
    io_resp_bits_uop_stale_pdst <= _rpq_io_deq_bits_uop_stale_pdst
    io_resp_bits_uop_exception <= _rpq_io_deq_bits_uop_exception
    io_resp_bits_uop_exc_cause <= _rpq_io_deq_bits_uop_exc_cause
    io_resp_bits_uop_bypassable <= _rpq_io_deq_bits_uop_bypassable
    io_resp_bits_uop_mem_cmd <= _rpq_io_deq_bits_uop_mem_cmd
    io_resp_bits_uop_mem_size <= _rpq_io_deq_bits_uop_mem_size
    io_resp_bits_uop_mem_signed <= _rpq_io_deq_bits_uop_mem_signed
    io_resp_bits_uop_is_fence <= _rpq_io_deq_bits_uop_is_fence
    io_resp_bits_uop_is_fencei <= _rpq_io_deq_bits_uop_is_fencei
    io_resp_bits_uop_is_amo <= _rpq_io_deq_bits_uop_is_amo
    io_resp_bits_uop_uses_ldq <= _rpq_io_deq_bits_uop_uses_ldq
    io_resp_bits_uop_uses_stq <= _rpq_io_deq_bits_uop_uses_stq
    io_resp_bits_uop_is_sys_pc2epc <= _rpq_io_deq_bits_uop_is_sys_pc2epc
    io_resp_bits_uop_is_unique <= _rpq_io_deq_bits_uop_is_unique
    io_resp_bits_uop_flush_on_commit <= _rpq_io_deq_bits_uop_flush_on_commit
    io_resp_bits_uop_ldst_is_rs1 <= _rpq_io_deq_bits_uop_ldst_is_rs1
    io_resp_bits_uop_ldst <= _rpq_io_deq_bits_uop_ldst
    io_resp_bits_uop_lrs1 <= _rpq_io_deq_bits_uop_lrs1
    io_resp_bits_uop_lrs2 <= _rpq_io_deq_bits_uop_lrs2
    io_resp_bits_uop_lrs3 <= _rpq_io_deq_bits_uop_lrs3
    io_resp_bits_uop_ldst_val <= _rpq_io_deq_bits_uop_ldst_val
    io_resp_bits_uop_dst_rtype <= _rpq_io_deq_bits_uop_dst_rtype
    io_resp_bits_uop_lrs1_rtype <= _rpq_io_deq_bits_uop_lrs1_rtype
    io_resp_bits_uop_lrs2_rtype <= _rpq_io_deq_bits_uop_lrs2_rtype
    io_resp_bits_uop_frs3_en <= _rpq_io_deq_bits_uop_frs3_en
    io_resp_bits_uop_fp_val <= _rpq_io_deq_bits_uop_fp_val
    io_resp_bits_uop_fp_single <= _rpq_io_deq_bits_uop_fp_single
    io_resp_bits_uop_xcpt_pf_if <= _rpq_io_deq_bits_uop_xcpt_pf_if
    io_resp_bits_uop_xcpt_ae_if <= _rpq_io_deq_bits_uop_xcpt_ae_if
    io_resp_bits_uop_xcpt_ma_if <= _rpq_io_deq_bits_uop_xcpt_ma_if
    io_resp_bits_uop_bp_debug_if <= _rpq_io_deq_bits_uop_bp_debug_if
    io_resp_bits_uop_bp_xcpt_if <= _rpq_io_deq_bits_uop_bp_xcpt_if
    io_resp_bits_uop_debug_fsrc <= _rpq_io_deq_bits_uop_debug_fsrc
    io_resp_bits_uop_debug_tsrc <= _rpq_io_deq_bits_uop_debug_tsrc
    _io_resp_bits_data_71 = mux((_rpq_io_deq_bits_uop_mem_size == lit(2, width: 2)), (_rpq_io_deq_bits_uop_mem_signed & io_resp_bits_data_zeroed[31]).replicate(32), io_lb_resp[63..32])
    _io_resp_bits_data_72 = mux((_rpq_io_deq_bits_uop_mem_size == lit(1, width: 2)), (_rpq_io_deq_bits_uop_mem_signed & io_resp_bits_data_zeroed_1[15]).replicate(48), cat(_io_resp_bits_data_71, io_resp_bits_data_zeroed[31..16]))
    _io_resp_bits_data_73 = mux((_rpq_io_deq_bits_uop_mem_size == lit(0, width: 2)), (_rpq_io_deq_bits_uop_mem_signed & io_resp_bits_data_zeroed_2[7]).replicate(56), cat(_io_resp_bits_data_72, io_resp_bits_data_zeroed_1[15..8]))
    io_resp_bits_data <= cat(_io_resp_bits_data_73, io_resp_bits_data_zeroed_2)
    io_resp_bits_is_hella <= _rpq_io_deq_bits_is_hella
    _io_probe_rdy_74 = (((((~reduce_or(state)) | _io_probe_rdy_T_2) | _io_probe_rdy_T_3) | _io_probe_rdy_T_4) | (_io_probe_rdy_T_8 & grantack_valid))
    io_probe_rdy <= ((~reduce_or(meta_hazard)) & _io_probe_rdy_74)
  end
end
