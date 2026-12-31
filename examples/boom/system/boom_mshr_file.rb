# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomMSHRFile.sv:77 (fixed configuration)
class BoomMshrFile < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomMSHRFile"
  end

  input :clock
  input :reset
  output :io_req_0_ready
  input :io_req_0_valid
  input :io_req_0_bits_uop_uopc, width: 7
  input :io_req_0_bits_uop_inst, width: 32
  input :io_req_0_bits_uop_debug_inst, width: 32
  input :io_req_0_bits_uop_is_rvc
  input :io_req_0_bits_uop_debug_pc, width: 40
  input :io_req_0_bits_uop_iq_type, width: 3
  input :io_req_0_bits_uop_fu_code, width: 10
  input :io_req_0_bits_uop_ctrl_br_type, width: 4
  input :io_req_0_bits_uop_ctrl_op1_sel, width: 2
  input :io_req_0_bits_uop_ctrl_op2_sel, width: 3
  input :io_req_0_bits_uop_ctrl_imm_sel, width: 3
  input :io_req_0_bits_uop_ctrl_op_fcn, width: 5
  input :io_req_0_bits_uop_ctrl_fcn_dw
  input :io_req_0_bits_uop_ctrl_csr_cmd, width: 3
  input :io_req_0_bits_uop_ctrl_is_load
  input :io_req_0_bits_uop_ctrl_is_sta
  input :io_req_0_bits_uop_ctrl_is_std
  input :io_req_0_bits_uop_iw_state, width: 2
  input :io_req_0_bits_uop_iw_p1_poisoned
  input :io_req_0_bits_uop_iw_p2_poisoned
  input :io_req_0_bits_uop_is_br
  input :io_req_0_bits_uop_is_jalr
  input :io_req_0_bits_uop_is_jal
  input :io_req_0_bits_uop_is_sfb
  input :io_req_0_bits_uop_br_mask, width: 8
  input :io_req_0_bits_uop_br_tag, width: 3
  input :io_req_0_bits_uop_ftq_idx, width: 4
  input :io_req_0_bits_uop_edge_inst
  input :io_req_0_bits_uop_pc_lob, width: 6
  input :io_req_0_bits_uop_taken
  input :io_req_0_bits_uop_imm_packed, width: 20
  input :io_req_0_bits_uop_csr_addr, width: 12
  input :io_req_0_bits_uop_rob_idx, width: 5
  input :io_req_0_bits_uop_ldq_idx, width: 3
  input :io_req_0_bits_uop_stq_idx, width: 3
  input :io_req_0_bits_uop_rxq_idx, width: 2
  input :io_req_0_bits_uop_pdst, width: 6
  input :io_req_0_bits_uop_prs1, width: 6
  input :io_req_0_bits_uop_prs2, width: 6
  input :io_req_0_bits_uop_prs3, width: 6
  input :io_req_0_bits_uop_ppred, width: 4
  input :io_req_0_bits_uop_prs1_busy
  input :io_req_0_bits_uop_prs2_busy
  input :io_req_0_bits_uop_prs3_busy
  input :io_req_0_bits_uop_ppred_busy
  input :io_req_0_bits_uop_stale_pdst, width: 6
  input :io_req_0_bits_uop_exception
  input :io_req_0_bits_uop_exc_cause, width: 64
  input :io_req_0_bits_uop_bypassable
  input :io_req_0_bits_uop_mem_cmd, width: 5
  input :io_req_0_bits_uop_mem_size, width: 2
  input :io_req_0_bits_uop_mem_signed
  input :io_req_0_bits_uop_is_fence
  input :io_req_0_bits_uop_is_fencei
  input :io_req_0_bits_uop_is_amo
  input :io_req_0_bits_uop_uses_ldq
  input :io_req_0_bits_uop_uses_stq
  input :io_req_0_bits_uop_is_sys_pc2epc
  input :io_req_0_bits_uop_is_unique
  input :io_req_0_bits_uop_flush_on_commit
  input :io_req_0_bits_uop_ldst_is_rs1
  input :io_req_0_bits_uop_ldst, width: 6
  input :io_req_0_bits_uop_lrs1, width: 6
  input :io_req_0_bits_uop_lrs2, width: 6
  input :io_req_0_bits_uop_lrs3, width: 6
  input :io_req_0_bits_uop_ldst_val
  input :io_req_0_bits_uop_dst_rtype, width: 2
  input :io_req_0_bits_uop_lrs1_rtype, width: 2
  input :io_req_0_bits_uop_lrs2_rtype, width: 2
  input :io_req_0_bits_uop_frs3_en
  input :io_req_0_bits_uop_fp_val
  input :io_req_0_bits_uop_fp_single
  input :io_req_0_bits_uop_xcpt_pf_if
  input :io_req_0_bits_uop_xcpt_ae_if
  input :io_req_0_bits_uop_xcpt_ma_if
  input :io_req_0_bits_uop_bp_debug_if
  input :io_req_0_bits_uop_bp_xcpt_if
  input :io_req_0_bits_uop_debug_fsrc, width: 2
  input :io_req_0_bits_uop_debug_tsrc, width: 2
  input :io_req_0_bits_addr, width: 40
  input :io_req_0_bits_data, width: 64
  input :io_req_0_bits_is_hella
  input :io_req_0_bits_tag_match
  input :io_req_0_bits_old_meta_coh_state, width: 2
  input :io_req_0_bits_old_meta_tag, width: 20
  input :io_req_0_bits_way_en, width: 4
  input :io_req_is_probe_0
  input :io_resp_ready
  output :io_resp_valid
  output :io_resp_bits_uop_br_mask, width: 8
  output :io_resp_bits_uop_ldq_idx, width: 3
  output :io_resp_bits_uop_stq_idx, width: 3
  output :io_resp_bits_uop_is_amo
  output :io_resp_bits_uop_uses_ldq
  output :io_resp_bits_uop_uses_stq
  output :io_resp_bits_data, width: 64
  output :io_resp_bits_is_hella
  output :io_secondary_miss_0
  output :io_block_hit_0
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_exception
  input :io_mem_acquire_ready
  output :io_mem_acquire_valid
  output :io_mem_acquire_bits_opcode, width: 3
  output :io_mem_acquire_bits_param, width: 3
  output :io_mem_acquire_bits_size, width: 4
  output :io_mem_acquire_bits_source, width: 2
  output :io_mem_acquire_bits_address, width: 32
  output :io_mem_acquire_bits_mask, width: 8
  output :io_mem_acquire_bits_data, width: 64
  output :io_mem_grant_ready
  input :io_mem_grant_valid
  input :io_mem_grant_bits_opcode, width: 3
  input :io_mem_grant_bits_param, width: 2
  input :io_mem_grant_bits_size, width: 4
  input :io_mem_grant_bits_source, width: 2
  input :io_mem_grant_bits_sink, width: 3
  input :io_mem_grant_bits_data, width: 64
  input :io_mem_finish_ready
  output :io_mem_finish_valid
  output :io_mem_finish_bits_sink, width: 3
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
  output :io_replay_bits_data, width: 64
  output :io_replay_bits_is_hella
  output :io_replay_bits_way_en, width: 4
  input :io_wb_req_ready
  output :io_wb_req_valid
  output :io_wb_req_bits_tag, width: 20
  output :io_wb_req_bits_idx, width: 6
  output :io_wb_req_bits_param, width: 3
  output :io_wb_req_bits_way_en, width: 4
  output :io_wb_req_bits_voluntary
  input :io_prober_state_valid
  input :io_prober_state_bits, width: 40
  input :io_clear_all
  input :io_wb_resp
  output :io_fence_rdy
  output :io_probe_rdy

  wire :io_req_0_ready_0
  wire :mshr_alloc_idx_REG
  wire :_way_matches_0_1_T
  wire :_tag_matches_0_1_T_1
  wire :idx_matches_0_1
  wire :_way_matches_0_0_T
  wire :_tag_matches_0_0_T_1
  wire :idx_matches_0_0
  wire :_respq_io_enq_ready
  wire :_mmios_0_io_req_ready
  wire :_mmios_0_io_resp_valid
  wire :_mmios_0_io_resp_bits_uop_uopc, width: 7
  wire :_mmios_0_io_resp_bits_uop_inst, width: 32
  wire :_mmios_0_io_resp_bits_uop_debug_inst, width: 32
  wire :_mmios_0_io_resp_bits_uop_is_rvc
  wire :_mmios_0_io_resp_bits_uop_debug_pc, width: 40
  wire :_mmios_0_io_resp_bits_uop_iq_type, width: 3
  wire :_mmios_0_io_resp_bits_uop_fu_code, width: 10
  wire :_mmios_0_io_resp_bits_uop_ctrl_br_type, width: 4
  wire :_mmios_0_io_resp_bits_uop_ctrl_op1_sel, width: 2
  wire :_mmios_0_io_resp_bits_uop_ctrl_op2_sel, width: 3
  wire :_mmios_0_io_resp_bits_uop_ctrl_imm_sel, width: 3
  wire :_mmios_0_io_resp_bits_uop_ctrl_op_fcn, width: 5
  wire :_mmios_0_io_resp_bits_uop_ctrl_fcn_dw
  wire :_mmios_0_io_resp_bits_uop_ctrl_csr_cmd, width: 3
  wire :_mmios_0_io_resp_bits_uop_ctrl_is_load
  wire :_mmios_0_io_resp_bits_uop_ctrl_is_sta
  wire :_mmios_0_io_resp_bits_uop_ctrl_is_std
  wire :_mmios_0_io_resp_bits_uop_iw_state, width: 2
  wire :_mmios_0_io_resp_bits_uop_iw_p1_poisoned
  wire :_mmios_0_io_resp_bits_uop_iw_p2_poisoned
  wire :_mmios_0_io_resp_bits_uop_is_br
  wire :_mmios_0_io_resp_bits_uop_is_jalr
  wire :_mmios_0_io_resp_bits_uop_is_jal
  wire :_mmios_0_io_resp_bits_uop_is_sfb
  wire :_mmios_0_io_resp_bits_uop_br_mask, width: 8
  wire :_mmios_0_io_resp_bits_uop_br_tag, width: 3
  wire :_mmios_0_io_resp_bits_uop_ftq_idx, width: 4
  wire :_mmios_0_io_resp_bits_uop_edge_inst
  wire :_mmios_0_io_resp_bits_uop_pc_lob, width: 6
  wire :_mmios_0_io_resp_bits_uop_taken
  wire :_mmios_0_io_resp_bits_uop_imm_packed, width: 20
  wire :_mmios_0_io_resp_bits_uop_csr_addr, width: 12
  wire :_mmios_0_io_resp_bits_uop_rob_idx, width: 5
  wire :_mmios_0_io_resp_bits_uop_ldq_idx, width: 3
  wire :_mmios_0_io_resp_bits_uop_stq_idx, width: 3
  wire :_mmios_0_io_resp_bits_uop_rxq_idx, width: 2
  wire :_mmios_0_io_resp_bits_uop_pdst, width: 6
  wire :_mmios_0_io_resp_bits_uop_prs1, width: 6
  wire :_mmios_0_io_resp_bits_uop_prs2, width: 6
  wire :_mmios_0_io_resp_bits_uop_prs3, width: 6
  wire :_mmios_0_io_resp_bits_uop_ppred, width: 4
  wire :_mmios_0_io_resp_bits_uop_prs1_busy
  wire :_mmios_0_io_resp_bits_uop_prs2_busy
  wire :_mmios_0_io_resp_bits_uop_prs3_busy
  wire :_mmios_0_io_resp_bits_uop_ppred_busy
  wire :_mmios_0_io_resp_bits_uop_stale_pdst, width: 6
  wire :_mmios_0_io_resp_bits_uop_exception
  wire :_mmios_0_io_resp_bits_uop_exc_cause, width: 64
  wire :_mmios_0_io_resp_bits_uop_bypassable
  wire :_mmios_0_io_resp_bits_uop_mem_cmd, width: 5
  wire :_mmios_0_io_resp_bits_uop_mem_size, width: 2
  wire :_mmios_0_io_resp_bits_uop_mem_signed
  wire :_mmios_0_io_resp_bits_uop_is_fence
  wire :_mmios_0_io_resp_bits_uop_is_fencei
  wire :_mmios_0_io_resp_bits_uop_is_amo
  wire :_mmios_0_io_resp_bits_uop_uses_ldq
  wire :_mmios_0_io_resp_bits_uop_uses_stq
  wire :_mmios_0_io_resp_bits_uop_is_sys_pc2epc
  wire :_mmios_0_io_resp_bits_uop_is_unique
  wire :_mmios_0_io_resp_bits_uop_flush_on_commit
  wire :_mmios_0_io_resp_bits_uop_ldst_is_rs1
  wire :_mmios_0_io_resp_bits_uop_ldst, width: 6
  wire :_mmios_0_io_resp_bits_uop_lrs1, width: 6
  wire :_mmios_0_io_resp_bits_uop_lrs2, width: 6
  wire :_mmios_0_io_resp_bits_uop_lrs3, width: 6
  wire :_mmios_0_io_resp_bits_uop_ldst_val
  wire :_mmios_0_io_resp_bits_uop_dst_rtype, width: 2
  wire :_mmios_0_io_resp_bits_uop_lrs1_rtype, width: 2
  wire :_mmios_0_io_resp_bits_uop_lrs2_rtype, width: 2
  wire :_mmios_0_io_resp_bits_uop_frs3_en
  wire :_mmios_0_io_resp_bits_uop_fp_val
  wire :_mmios_0_io_resp_bits_uop_fp_single
  wire :_mmios_0_io_resp_bits_uop_xcpt_pf_if
  wire :_mmios_0_io_resp_bits_uop_xcpt_ae_if
  wire :_mmios_0_io_resp_bits_uop_xcpt_ma_if
  wire :_mmios_0_io_resp_bits_uop_bp_debug_if
  wire :_mmios_0_io_resp_bits_uop_bp_xcpt_if
  wire :_mmios_0_io_resp_bits_uop_debug_fsrc, width: 2
  wire :_mmios_0_io_resp_bits_uop_debug_tsrc, width: 2
  wire :_mmios_0_io_resp_bits_data, width: 64
  wire :_mmios_0_io_resp_bits_is_hella
  wire :_mmios_0_io_mem_access_valid
  wire :_mmios_0_io_mem_access_bits_opcode, width: 3
  wire :_mmios_0_io_mem_access_bits_param, width: 3
  wire :_mmios_0_io_mem_access_bits_size, width: 4
  wire :_mmios_0_io_mem_access_bits_source, width: 2
  wire :_mmios_0_io_mem_access_bits_address, width: 32
  wire :_mmios_0_io_mem_access_bits_mask, width: 8
  wire :_mmios_0_io_mem_access_bits_data, width: 64
  wire :_mmio_alloc_arb_io_in_0_ready
  wire :_mshrs_1_io_req_pri_rdy
  wire :_mshrs_1_io_req_sec_rdy
  wire :_mshrs_1_io_idx_valid
  wire :_mshrs_1_io_idx_bits, width: 6
  wire :_mshrs_1_io_way_valid
  wire :_mshrs_1_io_way_bits, width: 4
  wire :_mshrs_1_io_tag_valid
  wire :_mshrs_1_io_tag_bits, width: 28
  wire :_mshrs_1_io_mem_acquire_valid
  wire :_mshrs_1_io_mem_acquire_bits_param, width: 3
  wire :_mshrs_1_io_mem_acquire_bits_source, width: 2
  wire :_mshrs_1_io_mem_acquire_bits_address, width: 32
  wire :_mshrs_1_io_mem_grant_ready
  wire :_mshrs_1_io_mem_finish_valid
  wire :_mshrs_1_io_mem_finish_bits_sink, width: 3
  wire :_mshrs_1_io_refill_valid
  wire :_mshrs_1_io_refill_bits_way_en, width: 4
  wire :_mshrs_1_io_refill_bits_addr, width: 12
  wire :_mshrs_1_io_refill_bits_data, width: 64
  wire :_mshrs_1_io_meta_write_valid
  wire :_mshrs_1_io_meta_write_bits_idx, width: 6
  wire :_mshrs_1_io_meta_write_bits_way_en, width: 4
  wire :_mshrs_1_io_meta_write_bits_data_coh_state, width: 2
  wire :_mshrs_1_io_meta_write_bits_data_tag, width: 20
  wire :_mshrs_1_io_meta_read_valid
  wire :_mshrs_1_io_meta_read_bits_idx, width: 6
  wire :_mshrs_1_io_meta_read_bits_way_en, width: 4
  wire :_mshrs_1_io_meta_read_bits_tag, width: 20
  wire :_mshrs_1_io_wb_req_valid
  wire :_mshrs_1_io_wb_req_bits_tag, width: 20
  wire :_mshrs_1_io_wb_req_bits_idx, width: 6
  wire :_mshrs_1_io_wb_req_bits_param, width: 3
  wire :_mshrs_1_io_wb_req_bits_way_en, width: 4
  wire :_mshrs_1_io_lb_read_valid
  wire :_mshrs_1_io_lb_read_bits_id
  wire :_mshrs_1_io_lb_read_bits_offset, width: 3
  wire :_mshrs_1_io_lb_write_valid
  wire :_mshrs_1_io_lb_write_bits_id
  wire :_mshrs_1_io_lb_write_bits_offset, width: 3
  wire :_mshrs_1_io_lb_write_bits_data, width: 64
  wire :_mshrs_1_io_replay_valid
  wire :_mshrs_1_io_replay_bits_uop_uopc, width: 7
  wire :_mshrs_1_io_replay_bits_uop_inst, width: 32
  wire :_mshrs_1_io_replay_bits_uop_debug_inst, width: 32
  wire :_mshrs_1_io_replay_bits_uop_is_rvc
  wire :_mshrs_1_io_replay_bits_uop_debug_pc, width: 40
  wire :_mshrs_1_io_replay_bits_uop_iq_type, width: 3
  wire :_mshrs_1_io_replay_bits_uop_fu_code, width: 10
  wire :_mshrs_1_io_replay_bits_uop_ctrl_br_type, width: 4
  wire :_mshrs_1_io_replay_bits_uop_ctrl_op1_sel, width: 2
  wire :_mshrs_1_io_replay_bits_uop_ctrl_op2_sel, width: 3
  wire :_mshrs_1_io_replay_bits_uop_ctrl_imm_sel, width: 3
  wire :_mshrs_1_io_replay_bits_uop_ctrl_op_fcn, width: 5
  wire :_mshrs_1_io_replay_bits_uop_ctrl_fcn_dw
  wire :_mshrs_1_io_replay_bits_uop_ctrl_csr_cmd, width: 3
  wire :_mshrs_1_io_replay_bits_uop_ctrl_is_load
  wire :_mshrs_1_io_replay_bits_uop_ctrl_is_sta
  wire :_mshrs_1_io_replay_bits_uop_ctrl_is_std
  wire :_mshrs_1_io_replay_bits_uop_iw_state, width: 2
  wire :_mshrs_1_io_replay_bits_uop_iw_p1_poisoned
  wire :_mshrs_1_io_replay_bits_uop_iw_p2_poisoned
  wire :_mshrs_1_io_replay_bits_uop_is_br
  wire :_mshrs_1_io_replay_bits_uop_is_jalr
  wire :_mshrs_1_io_replay_bits_uop_is_jal
  wire :_mshrs_1_io_replay_bits_uop_is_sfb
  wire :_mshrs_1_io_replay_bits_uop_br_mask, width: 8
  wire :_mshrs_1_io_replay_bits_uop_br_tag, width: 3
  wire :_mshrs_1_io_replay_bits_uop_ftq_idx, width: 4
  wire :_mshrs_1_io_replay_bits_uop_edge_inst
  wire :_mshrs_1_io_replay_bits_uop_pc_lob, width: 6
  wire :_mshrs_1_io_replay_bits_uop_taken
  wire :_mshrs_1_io_replay_bits_uop_imm_packed, width: 20
  wire :_mshrs_1_io_replay_bits_uop_csr_addr, width: 12
  wire :_mshrs_1_io_replay_bits_uop_rob_idx, width: 5
  wire :_mshrs_1_io_replay_bits_uop_ldq_idx, width: 3
  wire :_mshrs_1_io_replay_bits_uop_stq_idx, width: 3
  wire :_mshrs_1_io_replay_bits_uop_rxq_idx, width: 2
  wire :_mshrs_1_io_replay_bits_uop_pdst, width: 6
  wire :_mshrs_1_io_replay_bits_uop_prs1, width: 6
  wire :_mshrs_1_io_replay_bits_uop_prs2, width: 6
  wire :_mshrs_1_io_replay_bits_uop_prs3, width: 6
  wire :_mshrs_1_io_replay_bits_uop_ppred, width: 4
  wire :_mshrs_1_io_replay_bits_uop_prs1_busy
  wire :_mshrs_1_io_replay_bits_uop_prs2_busy
  wire :_mshrs_1_io_replay_bits_uop_prs3_busy
  wire :_mshrs_1_io_replay_bits_uop_ppred_busy
  wire :_mshrs_1_io_replay_bits_uop_stale_pdst, width: 6
  wire :_mshrs_1_io_replay_bits_uop_exception
  wire :_mshrs_1_io_replay_bits_uop_exc_cause, width: 64
  wire :_mshrs_1_io_replay_bits_uop_bypassable
  wire :_mshrs_1_io_replay_bits_uop_mem_cmd, width: 5
  wire :_mshrs_1_io_replay_bits_uop_mem_size, width: 2
  wire :_mshrs_1_io_replay_bits_uop_mem_signed
  wire :_mshrs_1_io_replay_bits_uop_is_fence
  wire :_mshrs_1_io_replay_bits_uop_is_fencei
  wire :_mshrs_1_io_replay_bits_uop_is_amo
  wire :_mshrs_1_io_replay_bits_uop_uses_ldq
  wire :_mshrs_1_io_replay_bits_uop_uses_stq
  wire :_mshrs_1_io_replay_bits_uop_is_sys_pc2epc
  wire :_mshrs_1_io_replay_bits_uop_is_unique
  wire :_mshrs_1_io_replay_bits_uop_flush_on_commit
  wire :_mshrs_1_io_replay_bits_uop_ldst_is_rs1
  wire :_mshrs_1_io_replay_bits_uop_ldst, width: 6
  wire :_mshrs_1_io_replay_bits_uop_lrs1, width: 6
  wire :_mshrs_1_io_replay_bits_uop_lrs2, width: 6
  wire :_mshrs_1_io_replay_bits_uop_lrs3, width: 6
  wire :_mshrs_1_io_replay_bits_uop_ldst_val
  wire :_mshrs_1_io_replay_bits_uop_dst_rtype, width: 2
  wire :_mshrs_1_io_replay_bits_uop_lrs1_rtype, width: 2
  wire :_mshrs_1_io_replay_bits_uop_lrs2_rtype, width: 2
  wire :_mshrs_1_io_replay_bits_uop_frs3_en
  wire :_mshrs_1_io_replay_bits_uop_fp_val
  wire :_mshrs_1_io_replay_bits_uop_fp_single
  wire :_mshrs_1_io_replay_bits_uop_xcpt_pf_if
  wire :_mshrs_1_io_replay_bits_uop_xcpt_ae_if
  wire :_mshrs_1_io_replay_bits_uop_xcpt_ma_if
  wire :_mshrs_1_io_replay_bits_uop_bp_debug_if
  wire :_mshrs_1_io_replay_bits_uop_bp_xcpt_if
  wire :_mshrs_1_io_replay_bits_uop_debug_fsrc, width: 2
  wire :_mshrs_1_io_replay_bits_uop_debug_tsrc, width: 2
  wire :_mshrs_1_io_replay_bits_addr, width: 40
  wire :_mshrs_1_io_replay_bits_is_hella
  wire :_mshrs_1_io_replay_bits_way_en, width: 4
  wire :_mshrs_1_io_replay_bits_sdq_id, width: 5
  wire :_mshrs_1_io_resp_valid
  wire :_mshrs_1_io_resp_bits_uop_uopc, width: 7
  wire :_mshrs_1_io_resp_bits_uop_inst, width: 32
  wire :_mshrs_1_io_resp_bits_uop_debug_inst, width: 32
  wire :_mshrs_1_io_resp_bits_uop_is_rvc
  wire :_mshrs_1_io_resp_bits_uop_debug_pc, width: 40
  wire :_mshrs_1_io_resp_bits_uop_iq_type, width: 3
  wire :_mshrs_1_io_resp_bits_uop_fu_code, width: 10
  wire :_mshrs_1_io_resp_bits_uop_ctrl_br_type, width: 4
  wire :_mshrs_1_io_resp_bits_uop_ctrl_op1_sel, width: 2
  wire :_mshrs_1_io_resp_bits_uop_ctrl_op2_sel, width: 3
  wire :_mshrs_1_io_resp_bits_uop_ctrl_imm_sel, width: 3
  wire :_mshrs_1_io_resp_bits_uop_ctrl_op_fcn, width: 5
  wire :_mshrs_1_io_resp_bits_uop_ctrl_fcn_dw
  wire :_mshrs_1_io_resp_bits_uop_ctrl_csr_cmd, width: 3
  wire :_mshrs_1_io_resp_bits_uop_ctrl_is_load
  wire :_mshrs_1_io_resp_bits_uop_ctrl_is_sta
  wire :_mshrs_1_io_resp_bits_uop_ctrl_is_std
  wire :_mshrs_1_io_resp_bits_uop_iw_state, width: 2
  wire :_mshrs_1_io_resp_bits_uop_iw_p1_poisoned
  wire :_mshrs_1_io_resp_bits_uop_iw_p2_poisoned
  wire :_mshrs_1_io_resp_bits_uop_is_br
  wire :_mshrs_1_io_resp_bits_uop_is_jalr
  wire :_mshrs_1_io_resp_bits_uop_is_jal
  wire :_mshrs_1_io_resp_bits_uop_is_sfb
  wire :_mshrs_1_io_resp_bits_uop_br_mask, width: 8
  wire :_mshrs_1_io_resp_bits_uop_br_tag, width: 3
  wire :_mshrs_1_io_resp_bits_uop_ftq_idx, width: 4
  wire :_mshrs_1_io_resp_bits_uop_edge_inst
  wire :_mshrs_1_io_resp_bits_uop_pc_lob, width: 6
  wire :_mshrs_1_io_resp_bits_uop_taken
  wire :_mshrs_1_io_resp_bits_uop_imm_packed, width: 20
  wire :_mshrs_1_io_resp_bits_uop_csr_addr, width: 12
  wire :_mshrs_1_io_resp_bits_uop_rob_idx, width: 5
  wire :_mshrs_1_io_resp_bits_uop_ldq_idx, width: 3
  wire :_mshrs_1_io_resp_bits_uop_stq_idx, width: 3
  wire :_mshrs_1_io_resp_bits_uop_rxq_idx, width: 2
  wire :_mshrs_1_io_resp_bits_uop_pdst, width: 6
  wire :_mshrs_1_io_resp_bits_uop_prs1, width: 6
  wire :_mshrs_1_io_resp_bits_uop_prs2, width: 6
  wire :_mshrs_1_io_resp_bits_uop_prs3, width: 6
  wire :_mshrs_1_io_resp_bits_uop_ppred, width: 4
  wire :_mshrs_1_io_resp_bits_uop_prs1_busy
  wire :_mshrs_1_io_resp_bits_uop_prs2_busy
  wire :_mshrs_1_io_resp_bits_uop_prs3_busy
  wire :_mshrs_1_io_resp_bits_uop_ppred_busy
  wire :_mshrs_1_io_resp_bits_uop_stale_pdst, width: 6
  wire :_mshrs_1_io_resp_bits_uop_exception
  wire :_mshrs_1_io_resp_bits_uop_exc_cause, width: 64
  wire :_mshrs_1_io_resp_bits_uop_bypassable
  wire :_mshrs_1_io_resp_bits_uop_mem_cmd, width: 5
  wire :_mshrs_1_io_resp_bits_uop_mem_size, width: 2
  wire :_mshrs_1_io_resp_bits_uop_mem_signed
  wire :_mshrs_1_io_resp_bits_uop_is_fence
  wire :_mshrs_1_io_resp_bits_uop_is_fencei
  wire :_mshrs_1_io_resp_bits_uop_is_amo
  wire :_mshrs_1_io_resp_bits_uop_uses_ldq
  wire :_mshrs_1_io_resp_bits_uop_uses_stq
  wire :_mshrs_1_io_resp_bits_uop_is_sys_pc2epc
  wire :_mshrs_1_io_resp_bits_uop_is_unique
  wire :_mshrs_1_io_resp_bits_uop_flush_on_commit
  wire :_mshrs_1_io_resp_bits_uop_ldst_is_rs1
  wire :_mshrs_1_io_resp_bits_uop_ldst, width: 6
  wire :_mshrs_1_io_resp_bits_uop_lrs1, width: 6
  wire :_mshrs_1_io_resp_bits_uop_lrs2, width: 6
  wire :_mshrs_1_io_resp_bits_uop_lrs3, width: 6
  wire :_mshrs_1_io_resp_bits_uop_ldst_val
  wire :_mshrs_1_io_resp_bits_uop_dst_rtype, width: 2
  wire :_mshrs_1_io_resp_bits_uop_lrs1_rtype, width: 2
  wire :_mshrs_1_io_resp_bits_uop_lrs2_rtype, width: 2
  wire :_mshrs_1_io_resp_bits_uop_frs3_en
  wire :_mshrs_1_io_resp_bits_uop_fp_val
  wire :_mshrs_1_io_resp_bits_uop_fp_single
  wire :_mshrs_1_io_resp_bits_uop_xcpt_pf_if
  wire :_mshrs_1_io_resp_bits_uop_xcpt_ae_if
  wire :_mshrs_1_io_resp_bits_uop_xcpt_ma_if
  wire :_mshrs_1_io_resp_bits_uop_bp_debug_if
  wire :_mshrs_1_io_resp_bits_uop_bp_xcpt_if
  wire :_mshrs_1_io_resp_bits_uop_debug_fsrc, width: 2
  wire :_mshrs_1_io_resp_bits_uop_debug_tsrc, width: 2
  wire :_mshrs_1_io_resp_bits_data, width: 64
  wire :_mshrs_1_io_resp_bits_is_hella
  wire :_mshrs_1_io_probe_rdy
  wire :_mshrs_0_io_req_pri_rdy
  wire :_mshrs_0_io_req_sec_rdy
  wire :_mshrs_0_io_idx_valid
  wire :_mshrs_0_io_idx_bits, width: 6
  wire :_mshrs_0_io_way_valid
  wire :_mshrs_0_io_way_bits, width: 4
  wire :_mshrs_0_io_tag_valid
  wire :_mshrs_0_io_tag_bits, width: 28
  wire :_mshrs_0_io_mem_acquire_valid
  wire :_mshrs_0_io_mem_acquire_bits_param, width: 3
  wire :_mshrs_0_io_mem_acquire_bits_source, width: 2
  wire :_mshrs_0_io_mem_acquire_bits_address, width: 32
  wire :_mshrs_0_io_mem_grant_ready
  wire :_mshrs_0_io_mem_finish_valid
  wire :_mshrs_0_io_mem_finish_bits_sink, width: 3
  wire :_mshrs_0_io_refill_valid
  wire :_mshrs_0_io_refill_bits_way_en, width: 4
  wire :_mshrs_0_io_refill_bits_addr, width: 12
  wire :_mshrs_0_io_refill_bits_data, width: 64
  wire :_mshrs_0_io_meta_write_valid
  wire :_mshrs_0_io_meta_write_bits_idx, width: 6
  wire :_mshrs_0_io_meta_write_bits_way_en, width: 4
  wire :_mshrs_0_io_meta_write_bits_data_coh_state, width: 2
  wire :_mshrs_0_io_meta_write_bits_data_tag, width: 20
  wire :_mshrs_0_io_meta_read_valid
  wire :_mshrs_0_io_meta_read_bits_idx, width: 6
  wire :_mshrs_0_io_meta_read_bits_way_en, width: 4
  wire :_mshrs_0_io_meta_read_bits_tag, width: 20
  wire :_mshrs_0_io_wb_req_valid
  wire :_mshrs_0_io_wb_req_bits_tag, width: 20
  wire :_mshrs_0_io_wb_req_bits_idx, width: 6
  wire :_mshrs_0_io_wb_req_bits_param, width: 3
  wire :_mshrs_0_io_wb_req_bits_way_en, width: 4
  wire :_mshrs_0_io_lb_read_valid
  wire :_mshrs_0_io_lb_read_bits_id
  wire :_mshrs_0_io_lb_read_bits_offset, width: 3
  wire :_mshrs_0_io_lb_write_valid
  wire :_mshrs_0_io_lb_write_bits_id
  wire :_mshrs_0_io_lb_write_bits_offset, width: 3
  wire :_mshrs_0_io_lb_write_bits_data, width: 64
  wire :_mshrs_0_io_replay_valid
  wire :_mshrs_0_io_replay_bits_uop_uopc, width: 7
  wire :_mshrs_0_io_replay_bits_uop_inst, width: 32
  wire :_mshrs_0_io_replay_bits_uop_debug_inst, width: 32
  wire :_mshrs_0_io_replay_bits_uop_is_rvc
  wire :_mshrs_0_io_replay_bits_uop_debug_pc, width: 40
  wire :_mshrs_0_io_replay_bits_uop_iq_type, width: 3
  wire :_mshrs_0_io_replay_bits_uop_fu_code, width: 10
  wire :_mshrs_0_io_replay_bits_uop_ctrl_br_type, width: 4
  wire :_mshrs_0_io_replay_bits_uop_ctrl_op1_sel, width: 2
  wire :_mshrs_0_io_replay_bits_uop_ctrl_op2_sel, width: 3
  wire :_mshrs_0_io_replay_bits_uop_ctrl_imm_sel, width: 3
  wire :_mshrs_0_io_replay_bits_uop_ctrl_op_fcn, width: 5
  wire :_mshrs_0_io_replay_bits_uop_ctrl_fcn_dw
  wire :_mshrs_0_io_replay_bits_uop_ctrl_csr_cmd, width: 3
  wire :_mshrs_0_io_replay_bits_uop_ctrl_is_load
  wire :_mshrs_0_io_replay_bits_uop_ctrl_is_sta
  wire :_mshrs_0_io_replay_bits_uop_ctrl_is_std
  wire :_mshrs_0_io_replay_bits_uop_iw_state, width: 2
  wire :_mshrs_0_io_replay_bits_uop_iw_p1_poisoned
  wire :_mshrs_0_io_replay_bits_uop_iw_p2_poisoned
  wire :_mshrs_0_io_replay_bits_uop_is_br
  wire :_mshrs_0_io_replay_bits_uop_is_jalr
  wire :_mshrs_0_io_replay_bits_uop_is_jal
  wire :_mshrs_0_io_replay_bits_uop_is_sfb
  wire :_mshrs_0_io_replay_bits_uop_br_mask, width: 8
  wire :_mshrs_0_io_replay_bits_uop_br_tag, width: 3
  wire :_mshrs_0_io_replay_bits_uop_ftq_idx, width: 4
  wire :_mshrs_0_io_replay_bits_uop_edge_inst
  wire :_mshrs_0_io_replay_bits_uop_pc_lob, width: 6
  wire :_mshrs_0_io_replay_bits_uop_taken
  wire :_mshrs_0_io_replay_bits_uop_imm_packed, width: 20
  wire :_mshrs_0_io_replay_bits_uop_csr_addr, width: 12
  wire :_mshrs_0_io_replay_bits_uop_rob_idx, width: 5
  wire :_mshrs_0_io_replay_bits_uop_ldq_idx, width: 3
  wire :_mshrs_0_io_replay_bits_uop_stq_idx, width: 3
  wire :_mshrs_0_io_replay_bits_uop_rxq_idx, width: 2
  wire :_mshrs_0_io_replay_bits_uop_pdst, width: 6
  wire :_mshrs_0_io_replay_bits_uop_prs1, width: 6
  wire :_mshrs_0_io_replay_bits_uop_prs2, width: 6
  wire :_mshrs_0_io_replay_bits_uop_prs3, width: 6
  wire :_mshrs_0_io_replay_bits_uop_ppred, width: 4
  wire :_mshrs_0_io_replay_bits_uop_prs1_busy
  wire :_mshrs_0_io_replay_bits_uop_prs2_busy
  wire :_mshrs_0_io_replay_bits_uop_prs3_busy
  wire :_mshrs_0_io_replay_bits_uop_ppred_busy
  wire :_mshrs_0_io_replay_bits_uop_stale_pdst, width: 6
  wire :_mshrs_0_io_replay_bits_uop_exception
  wire :_mshrs_0_io_replay_bits_uop_exc_cause, width: 64
  wire :_mshrs_0_io_replay_bits_uop_bypassable
  wire :_mshrs_0_io_replay_bits_uop_mem_cmd, width: 5
  wire :_mshrs_0_io_replay_bits_uop_mem_size, width: 2
  wire :_mshrs_0_io_replay_bits_uop_mem_signed
  wire :_mshrs_0_io_replay_bits_uop_is_fence
  wire :_mshrs_0_io_replay_bits_uop_is_fencei
  wire :_mshrs_0_io_replay_bits_uop_is_amo
  wire :_mshrs_0_io_replay_bits_uop_uses_ldq
  wire :_mshrs_0_io_replay_bits_uop_uses_stq
  wire :_mshrs_0_io_replay_bits_uop_is_sys_pc2epc
  wire :_mshrs_0_io_replay_bits_uop_is_unique
  wire :_mshrs_0_io_replay_bits_uop_flush_on_commit
  wire :_mshrs_0_io_replay_bits_uop_ldst_is_rs1
  wire :_mshrs_0_io_replay_bits_uop_ldst, width: 6
  wire :_mshrs_0_io_replay_bits_uop_lrs1, width: 6
  wire :_mshrs_0_io_replay_bits_uop_lrs2, width: 6
  wire :_mshrs_0_io_replay_bits_uop_lrs3, width: 6
  wire :_mshrs_0_io_replay_bits_uop_ldst_val
  wire :_mshrs_0_io_replay_bits_uop_dst_rtype, width: 2
  wire :_mshrs_0_io_replay_bits_uop_lrs1_rtype, width: 2
  wire :_mshrs_0_io_replay_bits_uop_lrs2_rtype, width: 2
  wire :_mshrs_0_io_replay_bits_uop_frs3_en
  wire :_mshrs_0_io_replay_bits_uop_fp_val
  wire :_mshrs_0_io_replay_bits_uop_fp_single
  wire :_mshrs_0_io_replay_bits_uop_xcpt_pf_if
  wire :_mshrs_0_io_replay_bits_uop_xcpt_ae_if
  wire :_mshrs_0_io_replay_bits_uop_xcpt_ma_if
  wire :_mshrs_0_io_replay_bits_uop_bp_debug_if
  wire :_mshrs_0_io_replay_bits_uop_bp_xcpt_if
  wire :_mshrs_0_io_replay_bits_uop_debug_fsrc, width: 2
  wire :_mshrs_0_io_replay_bits_uop_debug_tsrc, width: 2
  wire :_mshrs_0_io_replay_bits_addr, width: 40
  wire :_mshrs_0_io_replay_bits_is_hella
  wire :_mshrs_0_io_replay_bits_way_en, width: 4
  wire :_mshrs_0_io_replay_bits_sdq_id, width: 5
  wire :_mshrs_0_io_resp_valid
  wire :_mshrs_0_io_resp_bits_uop_uopc, width: 7
  wire :_mshrs_0_io_resp_bits_uop_inst, width: 32
  wire :_mshrs_0_io_resp_bits_uop_debug_inst, width: 32
  wire :_mshrs_0_io_resp_bits_uop_is_rvc
  wire :_mshrs_0_io_resp_bits_uop_debug_pc, width: 40
  wire :_mshrs_0_io_resp_bits_uop_iq_type, width: 3
  wire :_mshrs_0_io_resp_bits_uop_fu_code, width: 10
  wire :_mshrs_0_io_resp_bits_uop_ctrl_br_type, width: 4
  wire :_mshrs_0_io_resp_bits_uop_ctrl_op1_sel, width: 2
  wire :_mshrs_0_io_resp_bits_uop_ctrl_op2_sel, width: 3
  wire :_mshrs_0_io_resp_bits_uop_ctrl_imm_sel, width: 3
  wire :_mshrs_0_io_resp_bits_uop_ctrl_op_fcn, width: 5
  wire :_mshrs_0_io_resp_bits_uop_ctrl_fcn_dw
  wire :_mshrs_0_io_resp_bits_uop_ctrl_csr_cmd, width: 3
  wire :_mshrs_0_io_resp_bits_uop_ctrl_is_load
  wire :_mshrs_0_io_resp_bits_uop_ctrl_is_sta
  wire :_mshrs_0_io_resp_bits_uop_ctrl_is_std
  wire :_mshrs_0_io_resp_bits_uop_iw_state, width: 2
  wire :_mshrs_0_io_resp_bits_uop_iw_p1_poisoned
  wire :_mshrs_0_io_resp_bits_uop_iw_p2_poisoned
  wire :_mshrs_0_io_resp_bits_uop_is_br
  wire :_mshrs_0_io_resp_bits_uop_is_jalr
  wire :_mshrs_0_io_resp_bits_uop_is_jal
  wire :_mshrs_0_io_resp_bits_uop_is_sfb
  wire :_mshrs_0_io_resp_bits_uop_br_mask, width: 8
  wire :_mshrs_0_io_resp_bits_uop_br_tag, width: 3
  wire :_mshrs_0_io_resp_bits_uop_ftq_idx, width: 4
  wire :_mshrs_0_io_resp_bits_uop_edge_inst
  wire :_mshrs_0_io_resp_bits_uop_pc_lob, width: 6
  wire :_mshrs_0_io_resp_bits_uop_taken
  wire :_mshrs_0_io_resp_bits_uop_imm_packed, width: 20
  wire :_mshrs_0_io_resp_bits_uop_csr_addr, width: 12
  wire :_mshrs_0_io_resp_bits_uop_rob_idx, width: 5
  wire :_mshrs_0_io_resp_bits_uop_ldq_idx, width: 3
  wire :_mshrs_0_io_resp_bits_uop_stq_idx, width: 3
  wire :_mshrs_0_io_resp_bits_uop_rxq_idx, width: 2
  wire :_mshrs_0_io_resp_bits_uop_pdst, width: 6
  wire :_mshrs_0_io_resp_bits_uop_prs1, width: 6
  wire :_mshrs_0_io_resp_bits_uop_prs2, width: 6
  wire :_mshrs_0_io_resp_bits_uop_prs3, width: 6
  wire :_mshrs_0_io_resp_bits_uop_ppred, width: 4
  wire :_mshrs_0_io_resp_bits_uop_prs1_busy
  wire :_mshrs_0_io_resp_bits_uop_prs2_busy
  wire :_mshrs_0_io_resp_bits_uop_prs3_busy
  wire :_mshrs_0_io_resp_bits_uop_ppred_busy
  wire :_mshrs_0_io_resp_bits_uop_stale_pdst, width: 6
  wire :_mshrs_0_io_resp_bits_uop_exception
  wire :_mshrs_0_io_resp_bits_uop_exc_cause, width: 64
  wire :_mshrs_0_io_resp_bits_uop_bypassable
  wire :_mshrs_0_io_resp_bits_uop_mem_cmd, width: 5
  wire :_mshrs_0_io_resp_bits_uop_mem_size, width: 2
  wire :_mshrs_0_io_resp_bits_uop_mem_signed
  wire :_mshrs_0_io_resp_bits_uop_is_fence
  wire :_mshrs_0_io_resp_bits_uop_is_fencei
  wire :_mshrs_0_io_resp_bits_uop_is_amo
  wire :_mshrs_0_io_resp_bits_uop_uses_ldq
  wire :_mshrs_0_io_resp_bits_uop_uses_stq
  wire :_mshrs_0_io_resp_bits_uop_is_sys_pc2epc
  wire :_mshrs_0_io_resp_bits_uop_is_unique
  wire :_mshrs_0_io_resp_bits_uop_flush_on_commit
  wire :_mshrs_0_io_resp_bits_uop_ldst_is_rs1
  wire :_mshrs_0_io_resp_bits_uop_ldst, width: 6
  wire :_mshrs_0_io_resp_bits_uop_lrs1, width: 6
  wire :_mshrs_0_io_resp_bits_uop_lrs2, width: 6
  wire :_mshrs_0_io_resp_bits_uop_lrs3, width: 6
  wire :_mshrs_0_io_resp_bits_uop_ldst_val
  wire :_mshrs_0_io_resp_bits_uop_dst_rtype, width: 2
  wire :_mshrs_0_io_resp_bits_uop_lrs1_rtype, width: 2
  wire :_mshrs_0_io_resp_bits_uop_lrs2_rtype, width: 2
  wire :_mshrs_0_io_resp_bits_uop_frs3_en
  wire :_mshrs_0_io_resp_bits_uop_fp_val
  wire :_mshrs_0_io_resp_bits_uop_fp_single
  wire :_mshrs_0_io_resp_bits_uop_xcpt_pf_if
  wire :_mshrs_0_io_resp_bits_uop_xcpt_ae_if
  wire :_mshrs_0_io_resp_bits_uop_xcpt_ma_if
  wire :_mshrs_0_io_resp_bits_uop_bp_debug_if
  wire :_mshrs_0_io_resp_bits_uop_bp_xcpt_if
  wire :_mshrs_0_io_resp_bits_uop_debug_fsrc, width: 2
  wire :_mshrs_0_io_resp_bits_uop_debug_tsrc, width: 2
  wire :_mshrs_0_io_resp_bits_data, width: 64
  wire :_mshrs_0_io_resp_bits_is_hella
  wire :_mshrs_0_io_probe_rdy
  wire :_refill_arb_io_in_0_ready
  wire :_refill_arb_io_in_1_ready
  wire :_resp_arb_io_in_0_ready
  wire :_resp_arb_io_in_1_ready
  wire :_resp_arb_io_in_2_ready
  wire :_resp_arb_io_out_valid
  wire :_resp_arb_io_out_bits_uop_uopc, width: 7
  wire :_resp_arb_io_out_bits_uop_inst, width: 32
  wire :_resp_arb_io_out_bits_uop_debug_inst, width: 32
  wire :_resp_arb_io_out_bits_uop_is_rvc
  wire :_resp_arb_io_out_bits_uop_debug_pc, width: 40
  wire :_resp_arb_io_out_bits_uop_iq_type, width: 3
  wire :_resp_arb_io_out_bits_uop_fu_code, width: 10
  wire :_resp_arb_io_out_bits_uop_ctrl_br_type, width: 4
  wire :_resp_arb_io_out_bits_uop_ctrl_op1_sel, width: 2
  wire :_resp_arb_io_out_bits_uop_ctrl_op2_sel, width: 3
  wire :_resp_arb_io_out_bits_uop_ctrl_imm_sel, width: 3
  wire :_resp_arb_io_out_bits_uop_ctrl_op_fcn, width: 5
  wire :_resp_arb_io_out_bits_uop_ctrl_fcn_dw
  wire :_resp_arb_io_out_bits_uop_ctrl_csr_cmd, width: 3
  wire :_resp_arb_io_out_bits_uop_ctrl_is_load
  wire :_resp_arb_io_out_bits_uop_ctrl_is_sta
  wire :_resp_arb_io_out_bits_uop_ctrl_is_std
  wire :_resp_arb_io_out_bits_uop_iw_state, width: 2
  wire :_resp_arb_io_out_bits_uop_iw_p1_poisoned
  wire :_resp_arb_io_out_bits_uop_iw_p2_poisoned
  wire :_resp_arb_io_out_bits_uop_is_br
  wire :_resp_arb_io_out_bits_uop_is_jalr
  wire :_resp_arb_io_out_bits_uop_is_jal
  wire :_resp_arb_io_out_bits_uop_is_sfb
  wire :_resp_arb_io_out_bits_uop_br_mask, width: 8
  wire :_resp_arb_io_out_bits_uop_br_tag, width: 3
  wire :_resp_arb_io_out_bits_uop_ftq_idx, width: 4
  wire :_resp_arb_io_out_bits_uop_edge_inst
  wire :_resp_arb_io_out_bits_uop_pc_lob, width: 6
  wire :_resp_arb_io_out_bits_uop_taken
  wire :_resp_arb_io_out_bits_uop_imm_packed, width: 20
  wire :_resp_arb_io_out_bits_uop_csr_addr, width: 12
  wire :_resp_arb_io_out_bits_uop_rob_idx, width: 5
  wire :_resp_arb_io_out_bits_uop_ldq_idx, width: 3
  wire :_resp_arb_io_out_bits_uop_stq_idx, width: 3
  wire :_resp_arb_io_out_bits_uop_rxq_idx, width: 2
  wire :_resp_arb_io_out_bits_uop_pdst, width: 6
  wire :_resp_arb_io_out_bits_uop_prs1, width: 6
  wire :_resp_arb_io_out_bits_uop_prs2, width: 6
  wire :_resp_arb_io_out_bits_uop_prs3, width: 6
  wire :_resp_arb_io_out_bits_uop_ppred, width: 4
  wire :_resp_arb_io_out_bits_uop_prs1_busy
  wire :_resp_arb_io_out_bits_uop_prs2_busy
  wire :_resp_arb_io_out_bits_uop_prs3_busy
  wire :_resp_arb_io_out_bits_uop_ppred_busy
  wire :_resp_arb_io_out_bits_uop_stale_pdst, width: 6
  wire :_resp_arb_io_out_bits_uop_exception
  wire :_resp_arb_io_out_bits_uop_exc_cause, width: 64
  wire :_resp_arb_io_out_bits_uop_bypassable
  wire :_resp_arb_io_out_bits_uop_mem_cmd, width: 5
  wire :_resp_arb_io_out_bits_uop_mem_size, width: 2
  wire :_resp_arb_io_out_bits_uop_mem_signed
  wire :_resp_arb_io_out_bits_uop_is_fence
  wire :_resp_arb_io_out_bits_uop_is_fencei
  wire :_resp_arb_io_out_bits_uop_is_amo
  wire :_resp_arb_io_out_bits_uop_uses_ldq
  wire :_resp_arb_io_out_bits_uop_uses_stq
  wire :_resp_arb_io_out_bits_uop_is_sys_pc2epc
  wire :_resp_arb_io_out_bits_uop_is_unique
  wire :_resp_arb_io_out_bits_uop_flush_on_commit
  wire :_resp_arb_io_out_bits_uop_ldst_is_rs1
  wire :_resp_arb_io_out_bits_uop_ldst, width: 6
  wire :_resp_arb_io_out_bits_uop_lrs1, width: 6
  wire :_resp_arb_io_out_bits_uop_lrs2, width: 6
  wire :_resp_arb_io_out_bits_uop_lrs3, width: 6
  wire :_resp_arb_io_out_bits_uop_ldst_val
  wire :_resp_arb_io_out_bits_uop_dst_rtype, width: 2
  wire :_resp_arb_io_out_bits_uop_lrs1_rtype, width: 2
  wire :_resp_arb_io_out_bits_uop_lrs2_rtype, width: 2
  wire :_resp_arb_io_out_bits_uop_frs3_en
  wire :_resp_arb_io_out_bits_uop_fp_val
  wire :_resp_arb_io_out_bits_uop_fp_single
  wire :_resp_arb_io_out_bits_uop_xcpt_pf_if
  wire :_resp_arb_io_out_bits_uop_xcpt_ae_if
  wire :_resp_arb_io_out_bits_uop_xcpt_ma_if
  wire :_resp_arb_io_out_bits_uop_bp_debug_if
  wire :_resp_arb_io_out_bits_uop_bp_xcpt_if
  wire :_resp_arb_io_out_bits_uop_debug_fsrc, width: 2
  wire :_resp_arb_io_out_bits_uop_debug_tsrc, width: 2
  wire :_resp_arb_io_out_bits_data, width: 64
  wire :_resp_arb_io_out_bits_is_hella
  wire :_replay_arb_io_in_0_ready
  wire :_replay_arb_io_in_1_ready
  wire :_replay_arb_io_out_valid
  wire :_replay_arb_io_out_bits_uop_mem_cmd, width: 5
  wire :_replay_arb_io_out_bits_sdq_id, width: 5
  wire :_wb_req_arb_io_in_0_ready
  wire :_wb_req_arb_io_in_1_ready
  wire :_meta_read_arb_io_in_0_ready
  wire :_meta_read_arb_io_in_1_ready
  wire :_meta_write_arb_io_in_0_ready
  wire :_meta_write_arb_io_in_1_ready
  wire :_lb_write_arb_io_in_1_ready
  wire :_lb_write_arb_io_out_valid
  wire :_lb_write_arb_io_out_bits_id
  wire :_lb_write_arb_io_out_bits_offset, width: 3
  wire :_lb_write_arb_io_out_bits_data, width: 64
  wire :_lb_read_arb_io_in_0_ready
  wire :_lb_read_arb_io_in_1_ready
  wire :_lb_read_arb_io_out_valid
  wire :_lb_read_arb_io_out_bits_id
  wire :_lb_read_arb_io_out_bits_offset, width: 3
  wire :_lb_ext_R0_data, width: 64
  wire :cacheable
  wire :sdq_val, width: 17
  wire :_sdq_alloc_id_T_1, width: 16
  wire :sdq_alloc_id, width: 5
  wire :sdq_rdy
  wire :sdq_enq
  wire :_GEN
  wire :lb_read_data, width: 64
  wire :tag_match_0
  wire :idx_match_0
  wire :_mshr_io_req_sec_val_T_4
  wire :pri_val
  wire :mshrs_0_io_req_sec_val
  wire :_GEN_0
  wire :pri_rdy
  wire :mshrs_1_io_req_sec_val
  wire :_GEN_1
  wire :mshr_head
  wire :beatsLeft, width: 9
  wire :idle
  wire :_GEN_2
  wire :winner_1
  wire :winner_2
  wire :_io_mem_acquire_valid_T
  wire :state_0
  wire :state_1
  wire :state_2
  wire :muxState_0
  wire :muxState_1
  wire :muxState_2
  wire :io_mem_acquire_valid_0
  wire :_GEN_3
  wire :beatsLeft_1
  wire :winner_1_1
  wire :_io_mem_finish_valid_T
  wire :state_1_0
  wire :state_1_1
  wire :io_mem_finish_valid_0
  wire :_sdq_val_T_6, width: 17
  wire :_sdq_val_T, width: 32
  wire :_decode_T_6, width: 27
  wire :sdq_ext_R0_en
  wire :lb_ext_R0_addr, width: 4
  wire :lb_ext_R0_en
  wire :lb_ext_W0_addr, width: 4
  wire :lb_read_arb_io_out_ready
  wire :wb_req_arb_io_in_0_bits_voluntary
  wire :wb_req_arb_io_in_1_bits_voluntary
  wire :mshrs_0_io_id
  wire :mshrs_0_io_req_pri_val
  wire :mshrs_0_io_clear_prefetch
  wire :mshrs_0_io_mem_acquire_ready
  wire :mshrs_0_io_mem_grant_valid
  wire :mshrs_0_io_mem_finish_ready
  wire :mshrs_0_io_lb_write_ready
  wire :mshrs_1_io_id
  wire :mshrs_1_io_req_pri_val
  wire :mshrs_1_io_clear_prefetch
  wire :mshrs_1_io_mem_acquire_ready
  wire :mshrs_1_io_mem_grant_valid
  wire :mshrs_1_io_mem_finish_ready
  wire :mmio_alloc_arb_io_out_ready
  wire :mmios_0_io_mem_access_ready
  wire :mmios_0_io_mem_ack_valid

  instance :sdq_ext, Sdq17x64
  port :_replay_arb_io_out_bits_sdq_id => [:sdq_ext, :R0_addr]
  port :sdq_ext_R0_en => [:sdq_ext, :R0_en]
  port :clock => [:sdq_ext, :R0_clk]
  port [:sdq_ext, :R0_data] => :io_replay_bits_data
  port :sdq_alloc_id => [:sdq_ext, :W0_addr]
  port :sdq_enq => [:sdq_ext, :W0_en]
  port :clock => [:sdq_ext, :W0_clk]
  port :io_req_0_bits_data => [:sdq_ext, :W0_data]

  instance :lb_ext, Lb16x64
  port :lb_ext_R0_addr => [:lb_ext, :R0_addr]
  port :lb_ext_R0_en => [:lb_ext, :R0_en]
  port :clock => [:lb_ext, :R0_clk]
  port [:lb_ext, :R0_data] => :_lb_ext_R0_data
  port :lb_ext_W0_addr => [:lb_ext, :W0_addr]
  port :_lb_write_arb_io_out_valid => [:lb_ext, :W0_en]
  port :clock => [:lb_ext, :W0_clk]
  port :_lb_write_arb_io_out_bits_data => [:lb_ext, :W0_data]

  instance :lb_read_arb, Arbiter2LineBufferReadReq
  port [:lb_read_arb, :io_in_0_ready] => :_lb_read_arb_io_in_0_ready
  port :_mshrs_0_io_lb_read_valid => [:lb_read_arb, :io_in_0_valid]
  port :_mshrs_0_io_lb_read_bits_id => [:lb_read_arb, :io_in_0_bits_id]
  port :_mshrs_0_io_lb_read_bits_offset => [:lb_read_arb, :io_in_0_bits_offset]
  port [:lb_read_arb, :io_in_1_ready] => :_lb_read_arb_io_in_1_ready
  port :_mshrs_1_io_lb_read_valid => [:lb_read_arb, :io_in_1_valid]
  port :_mshrs_1_io_lb_read_bits_id => [:lb_read_arb, :io_in_1_bits_id]
  port :_mshrs_1_io_lb_read_bits_offset => [:lb_read_arb, :io_in_1_bits_offset]
  port :lb_read_arb_io_out_ready => [:lb_read_arb, :io_out_ready]
  port [:lb_read_arb, :io_out_valid] => :_lb_read_arb_io_out_valid
  port [:lb_read_arb, :io_out_bits_id] => :_lb_read_arb_io_out_bits_id
  port [:lb_read_arb, :io_out_bits_offset] => :_lb_read_arb_io_out_bits_offset

  instance :lb_write_arb, Arbiter2LineBufferWriteReq
  port :_mshrs_0_io_lb_write_valid => [:lb_write_arb, :io_in_0_valid]
  port :_mshrs_0_io_lb_write_bits_id => [:lb_write_arb, :io_in_0_bits_id]
  port :_mshrs_0_io_lb_write_bits_offset => [:lb_write_arb, :io_in_0_bits_offset]
  port :_mshrs_0_io_lb_write_bits_data => [:lb_write_arb, :io_in_0_bits_data]
  port [:lb_write_arb, :io_in_1_ready] => :_lb_write_arb_io_in_1_ready
  port :_mshrs_1_io_lb_write_valid => [:lb_write_arb, :io_in_1_valid]
  port :_mshrs_1_io_lb_write_bits_id => [:lb_write_arb, :io_in_1_bits_id]
  port :_mshrs_1_io_lb_write_bits_offset => [:lb_write_arb, :io_in_1_bits_offset]
  port :_mshrs_1_io_lb_write_bits_data => [:lb_write_arb, :io_in_1_bits_data]
  port [:lb_write_arb, :io_out_valid] => :_lb_write_arb_io_out_valid
  port [:lb_write_arb, :io_out_bits_id] => :_lb_write_arb_io_out_bits_id
  port [:lb_write_arb, :io_out_bits_offset] => :_lb_write_arb_io_out_bits_offset
  port [:lb_write_arb, :io_out_bits_data] => :_lb_write_arb_io_out_bits_data

  instance :meta_write_arb, Arbiter2L1metaWriteReq
  port [:meta_write_arb, :io_in_0_ready] => :_meta_write_arb_io_in_0_ready
  port :_mshrs_0_io_meta_write_valid => [:meta_write_arb, :io_in_0_valid]
  port :_mshrs_0_io_meta_write_bits_idx => [:meta_write_arb, :io_in_0_bits_idx]
  port :_mshrs_0_io_meta_write_bits_way_en => [:meta_write_arb, :io_in_0_bits_way_en]
  port :_mshrs_0_io_meta_write_bits_data_coh_state => [:meta_write_arb, :io_in_0_bits_data_coh_state]
  port :_mshrs_0_io_meta_write_bits_data_tag => [:meta_write_arb, :io_in_0_bits_data_tag]
  port [:meta_write_arb, :io_in_1_ready] => :_meta_write_arb_io_in_1_ready
  port :_mshrs_1_io_meta_write_valid => [:meta_write_arb, :io_in_1_valid]
  port :_mshrs_1_io_meta_write_bits_idx => [:meta_write_arb, :io_in_1_bits_idx]
  port :_mshrs_1_io_meta_write_bits_way_en => [:meta_write_arb, :io_in_1_bits_way_en]
  port :_mshrs_1_io_meta_write_bits_data_coh_state => [:meta_write_arb, :io_in_1_bits_data_coh_state]
  port :_mshrs_1_io_meta_write_bits_data_tag => [:meta_write_arb, :io_in_1_bits_data_tag]
  port :io_meta_write_ready => [:meta_write_arb, :io_out_ready]
  port [:meta_write_arb, :io_out_valid] => :io_meta_write_valid
  port [:meta_write_arb, :io_out_bits_idx] => :io_meta_write_bits_idx
  port [:meta_write_arb, :io_out_bits_way_en] => :io_meta_write_bits_way_en
  port [:meta_write_arb, :io_out_bits_data_coh_state] => :io_meta_write_bits_data_coh_state
  port [:meta_write_arb, :io_out_bits_data_tag] => :io_meta_write_bits_data_tag

  instance :meta_read_arb, Arbiter2L1metaReadReq
  port [:meta_read_arb, :io_in_0_ready] => :_meta_read_arb_io_in_0_ready
  port :_mshrs_0_io_meta_read_valid => [:meta_read_arb, :io_in_0_valid]
  port :_mshrs_0_io_meta_read_bits_idx => [:meta_read_arb, :io_in_0_bits_idx]
  port :_mshrs_0_io_meta_read_bits_way_en => [:meta_read_arb, :io_in_0_bits_way_en]
  port :_mshrs_0_io_meta_read_bits_tag => [:meta_read_arb, :io_in_0_bits_tag]
  port [:meta_read_arb, :io_in_1_ready] => :_meta_read_arb_io_in_1_ready
  port :_mshrs_1_io_meta_read_valid => [:meta_read_arb, :io_in_1_valid]
  port :_mshrs_1_io_meta_read_bits_idx => [:meta_read_arb, :io_in_1_bits_idx]
  port :_mshrs_1_io_meta_read_bits_way_en => [:meta_read_arb, :io_in_1_bits_way_en]
  port :_mshrs_1_io_meta_read_bits_tag => [:meta_read_arb, :io_in_1_bits_tag]
  port :io_meta_read_ready => [:meta_read_arb, :io_out_ready]
  port [:meta_read_arb, :io_out_valid] => :io_meta_read_valid
  port [:meta_read_arb, :io_out_bits_idx] => :io_meta_read_bits_idx
  port [:meta_read_arb, :io_out_bits_way_en] => :io_meta_read_bits_way_en
  port [:meta_read_arb, :io_out_bits_tag] => :io_meta_read_bits_tag

  instance :wb_req_arb, Arbiter2WritebackReq
  port [:wb_req_arb, :io_in_0_ready] => :_wb_req_arb_io_in_0_ready
  port :_mshrs_0_io_wb_req_valid => [:wb_req_arb, :io_in_0_valid]
  port :_mshrs_0_io_wb_req_bits_tag => [:wb_req_arb, :io_in_0_bits_tag]
  port :_mshrs_0_io_wb_req_bits_idx => [:wb_req_arb, :io_in_0_bits_idx]
  port :_mshrs_0_io_wb_req_bits_param => [:wb_req_arb, :io_in_0_bits_param]
  port :_mshrs_0_io_wb_req_bits_way_en => [:wb_req_arb, :io_in_0_bits_way_en]
  port :wb_req_arb_io_in_0_bits_voluntary => [:wb_req_arb, :io_in_0_bits_voluntary]
  port [:wb_req_arb, :io_in_1_ready] => :_wb_req_arb_io_in_1_ready
  port :_mshrs_1_io_wb_req_valid => [:wb_req_arb, :io_in_1_valid]
  port :_mshrs_1_io_wb_req_bits_tag => [:wb_req_arb, :io_in_1_bits_tag]
  port :_mshrs_1_io_wb_req_bits_idx => [:wb_req_arb, :io_in_1_bits_idx]
  port :_mshrs_1_io_wb_req_bits_param => [:wb_req_arb, :io_in_1_bits_param]
  port :_mshrs_1_io_wb_req_bits_way_en => [:wb_req_arb, :io_in_1_bits_way_en]
  port :wb_req_arb_io_in_1_bits_voluntary => [:wb_req_arb, :io_in_1_bits_voluntary]
  port :io_wb_req_ready => [:wb_req_arb, :io_out_ready]
  port [:wb_req_arb, :io_out_valid] => :io_wb_req_valid
  port [:wb_req_arb, :io_out_bits_tag] => :io_wb_req_bits_tag
  port [:wb_req_arb, :io_out_bits_idx] => :io_wb_req_bits_idx
  port [:wb_req_arb, :io_out_bits_param] => :io_wb_req_bits_param
  port [:wb_req_arb, :io_out_bits_way_en] => :io_wb_req_bits_way_en
  port [:wb_req_arb, :io_out_bits_voluntary] => :io_wb_req_bits_voluntary

  instance :replay_arb, Arbiter2BoomDCacheReqInternal
  port [:replay_arb, :io_in_0_ready] => :_replay_arb_io_in_0_ready
  port :_mshrs_0_io_replay_valid => [:replay_arb, :io_in_0_valid]
  port :_mshrs_0_io_replay_bits_uop_uopc => [:replay_arb, :io_in_0_bits_uop_uopc]
  port :_mshrs_0_io_replay_bits_uop_inst => [:replay_arb, :io_in_0_bits_uop_inst]
  port :_mshrs_0_io_replay_bits_uop_debug_inst => [:replay_arb, :io_in_0_bits_uop_debug_inst]
  port :_mshrs_0_io_replay_bits_uop_is_rvc => [:replay_arb, :io_in_0_bits_uop_is_rvc]
  port :_mshrs_0_io_replay_bits_uop_debug_pc => [:replay_arb, :io_in_0_bits_uop_debug_pc]
  port :_mshrs_0_io_replay_bits_uop_iq_type => [:replay_arb, :io_in_0_bits_uop_iq_type]
  port :_mshrs_0_io_replay_bits_uop_fu_code => [:replay_arb, :io_in_0_bits_uop_fu_code]
  port :_mshrs_0_io_replay_bits_uop_ctrl_br_type => [:replay_arb, :io_in_0_bits_uop_ctrl_br_type]
  port :_mshrs_0_io_replay_bits_uop_ctrl_op1_sel => [:replay_arb, :io_in_0_bits_uop_ctrl_op1_sel]
  port :_mshrs_0_io_replay_bits_uop_ctrl_op2_sel => [:replay_arb, :io_in_0_bits_uop_ctrl_op2_sel]
  port :_mshrs_0_io_replay_bits_uop_ctrl_imm_sel => [:replay_arb, :io_in_0_bits_uop_ctrl_imm_sel]
  port :_mshrs_0_io_replay_bits_uop_ctrl_op_fcn => [:replay_arb, :io_in_0_bits_uop_ctrl_op_fcn]
  port :_mshrs_0_io_replay_bits_uop_ctrl_fcn_dw => [:replay_arb, :io_in_0_bits_uop_ctrl_fcn_dw]
  port :_mshrs_0_io_replay_bits_uop_ctrl_csr_cmd => [:replay_arb, :io_in_0_bits_uop_ctrl_csr_cmd]
  port :_mshrs_0_io_replay_bits_uop_ctrl_is_load => [:replay_arb, :io_in_0_bits_uop_ctrl_is_load]
  port :_mshrs_0_io_replay_bits_uop_ctrl_is_sta => [:replay_arb, :io_in_0_bits_uop_ctrl_is_sta]
  port :_mshrs_0_io_replay_bits_uop_ctrl_is_std => [:replay_arb, :io_in_0_bits_uop_ctrl_is_std]
  port :_mshrs_0_io_replay_bits_uop_iw_state => [:replay_arb, :io_in_0_bits_uop_iw_state]
  port :_mshrs_0_io_replay_bits_uop_iw_p1_poisoned => [:replay_arb, :io_in_0_bits_uop_iw_p1_poisoned]
  port :_mshrs_0_io_replay_bits_uop_iw_p2_poisoned => [:replay_arb, :io_in_0_bits_uop_iw_p2_poisoned]
  port :_mshrs_0_io_replay_bits_uop_is_br => [:replay_arb, :io_in_0_bits_uop_is_br]
  port :_mshrs_0_io_replay_bits_uop_is_jalr => [:replay_arb, :io_in_0_bits_uop_is_jalr]
  port :_mshrs_0_io_replay_bits_uop_is_jal => [:replay_arb, :io_in_0_bits_uop_is_jal]
  port :_mshrs_0_io_replay_bits_uop_is_sfb => [:replay_arb, :io_in_0_bits_uop_is_sfb]
  port :_mshrs_0_io_replay_bits_uop_br_mask => [:replay_arb, :io_in_0_bits_uop_br_mask]
  port :_mshrs_0_io_replay_bits_uop_br_tag => [:replay_arb, :io_in_0_bits_uop_br_tag]
  port :_mshrs_0_io_replay_bits_uop_ftq_idx => [:replay_arb, :io_in_0_bits_uop_ftq_idx]
  port :_mshrs_0_io_replay_bits_uop_edge_inst => [:replay_arb, :io_in_0_bits_uop_edge_inst]
  port :_mshrs_0_io_replay_bits_uop_pc_lob => [:replay_arb, :io_in_0_bits_uop_pc_lob]
  port :_mshrs_0_io_replay_bits_uop_taken => [:replay_arb, :io_in_0_bits_uop_taken]
  port :_mshrs_0_io_replay_bits_uop_imm_packed => [:replay_arb, :io_in_0_bits_uop_imm_packed]
  port :_mshrs_0_io_replay_bits_uop_csr_addr => [:replay_arb, :io_in_0_bits_uop_csr_addr]
  port :_mshrs_0_io_replay_bits_uop_rob_idx => [:replay_arb, :io_in_0_bits_uop_rob_idx]
  port :_mshrs_0_io_replay_bits_uop_ldq_idx => [:replay_arb, :io_in_0_bits_uop_ldq_idx]
  port :_mshrs_0_io_replay_bits_uop_stq_idx => [:replay_arb, :io_in_0_bits_uop_stq_idx]
  port :_mshrs_0_io_replay_bits_uop_rxq_idx => [:replay_arb, :io_in_0_bits_uop_rxq_idx]
  port :_mshrs_0_io_replay_bits_uop_pdst => [:replay_arb, :io_in_0_bits_uop_pdst]
  port :_mshrs_0_io_replay_bits_uop_prs1 => [:replay_arb, :io_in_0_bits_uop_prs1]
  port :_mshrs_0_io_replay_bits_uop_prs2 => [:replay_arb, :io_in_0_bits_uop_prs2]
  port :_mshrs_0_io_replay_bits_uop_prs3 => [:replay_arb, :io_in_0_bits_uop_prs3]
  port :_mshrs_0_io_replay_bits_uop_ppred => [:replay_arb, :io_in_0_bits_uop_ppred]
  port :_mshrs_0_io_replay_bits_uop_prs1_busy => [:replay_arb, :io_in_0_bits_uop_prs1_busy]
  port :_mshrs_0_io_replay_bits_uop_prs2_busy => [:replay_arb, :io_in_0_bits_uop_prs2_busy]
  port :_mshrs_0_io_replay_bits_uop_prs3_busy => [:replay_arb, :io_in_0_bits_uop_prs3_busy]
  port :_mshrs_0_io_replay_bits_uop_ppred_busy => [:replay_arb, :io_in_0_bits_uop_ppred_busy]
  port :_mshrs_0_io_replay_bits_uop_stale_pdst => [:replay_arb, :io_in_0_bits_uop_stale_pdst]
  port :_mshrs_0_io_replay_bits_uop_exception => [:replay_arb, :io_in_0_bits_uop_exception]
  port :_mshrs_0_io_replay_bits_uop_exc_cause => [:replay_arb, :io_in_0_bits_uop_exc_cause]
  port :_mshrs_0_io_replay_bits_uop_bypassable => [:replay_arb, :io_in_0_bits_uop_bypassable]
  port :_mshrs_0_io_replay_bits_uop_mem_cmd => [:replay_arb, :io_in_0_bits_uop_mem_cmd]
  port :_mshrs_0_io_replay_bits_uop_mem_size => [:replay_arb, :io_in_0_bits_uop_mem_size]
  port :_mshrs_0_io_replay_bits_uop_mem_signed => [:replay_arb, :io_in_0_bits_uop_mem_signed]
  port :_mshrs_0_io_replay_bits_uop_is_fence => [:replay_arb, :io_in_0_bits_uop_is_fence]
  port :_mshrs_0_io_replay_bits_uop_is_fencei => [:replay_arb, :io_in_0_bits_uop_is_fencei]
  port :_mshrs_0_io_replay_bits_uop_is_amo => [:replay_arb, :io_in_0_bits_uop_is_amo]
  port :_mshrs_0_io_replay_bits_uop_uses_ldq => [:replay_arb, :io_in_0_bits_uop_uses_ldq]
  port :_mshrs_0_io_replay_bits_uop_uses_stq => [:replay_arb, :io_in_0_bits_uop_uses_stq]
  port :_mshrs_0_io_replay_bits_uop_is_sys_pc2epc => [:replay_arb, :io_in_0_bits_uop_is_sys_pc2epc]
  port :_mshrs_0_io_replay_bits_uop_is_unique => [:replay_arb, :io_in_0_bits_uop_is_unique]
  port :_mshrs_0_io_replay_bits_uop_flush_on_commit => [:replay_arb, :io_in_0_bits_uop_flush_on_commit]
  port :_mshrs_0_io_replay_bits_uop_ldst_is_rs1 => [:replay_arb, :io_in_0_bits_uop_ldst_is_rs1]
  port :_mshrs_0_io_replay_bits_uop_ldst => [:replay_arb, :io_in_0_bits_uop_ldst]
  port :_mshrs_0_io_replay_bits_uop_lrs1 => [:replay_arb, :io_in_0_bits_uop_lrs1]
  port :_mshrs_0_io_replay_bits_uop_lrs2 => [:replay_arb, :io_in_0_bits_uop_lrs2]
  port :_mshrs_0_io_replay_bits_uop_lrs3 => [:replay_arb, :io_in_0_bits_uop_lrs3]
  port :_mshrs_0_io_replay_bits_uop_ldst_val => [:replay_arb, :io_in_0_bits_uop_ldst_val]
  port :_mshrs_0_io_replay_bits_uop_dst_rtype => [:replay_arb, :io_in_0_bits_uop_dst_rtype]
  port :_mshrs_0_io_replay_bits_uop_lrs1_rtype => [:replay_arb, :io_in_0_bits_uop_lrs1_rtype]
  port :_mshrs_0_io_replay_bits_uop_lrs2_rtype => [:replay_arb, :io_in_0_bits_uop_lrs2_rtype]
  port :_mshrs_0_io_replay_bits_uop_frs3_en => [:replay_arb, :io_in_0_bits_uop_frs3_en]
  port :_mshrs_0_io_replay_bits_uop_fp_val => [:replay_arb, :io_in_0_bits_uop_fp_val]
  port :_mshrs_0_io_replay_bits_uop_fp_single => [:replay_arb, :io_in_0_bits_uop_fp_single]
  port :_mshrs_0_io_replay_bits_uop_xcpt_pf_if => [:replay_arb, :io_in_0_bits_uop_xcpt_pf_if]
  port :_mshrs_0_io_replay_bits_uop_xcpt_ae_if => [:replay_arb, :io_in_0_bits_uop_xcpt_ae_if]
  port :_mshrs_0_io_replay_bits_uop_xcpt_ma_if => [:replay_arb, :io_in_0_bits_uop_xcpt_ma_if]
  port :_mshrs_0_io_replay_bits_uop_bp_debug_if => [:replay_arb, :io_in_0_bits_uop_bp_debug_if]
  port :_mshrs_0_io_replay_bits_uop_bp_xcpt_if => [:replay_arb, :io_in_0_bits_uop_bp_xcpt_if]
  port :_mshrs_0_io_replay_bits_uop_debug_fsrc => [:replay_arb, :io_in_0_bits_uop_debug_fsrc]
  port :_mshrs_0_io_replay_bits_uop_debug_tsrc => [:replay_arb, :io_in_0_bits_uop_debug_tsrc]
  port :_mshrs_0_io_replay_bits_addr => [:replay_arb, :io_in_0_bits_addr]
  port :_mshrs_0_io_replay_bits_is_hella => [:replay_arb, :io_in_0_bits_is_hella]
  port :_mshrs_0_io_replay_bits_way_en => [:replay_arb, :io_in_0_bits_way_en]
  port :_mshrs_0_io_replay_bits_sdq_id => [:replay_arb, :io_in_0_bits_sdq_id]
  port [:replay_arb, :io_in_1_ready] => :_replay_arb_io_in_1_ready
  port :_mshrs_1_io_replay_valid => [:replay_arb, :io_in_1_valid]
  port :_mshrs_1_io_replay_bits_uop_uopc => [:replay_arb, :io_in_1_bits_uop_uopc]
  port :_mshrs_1_io_replay_bits_uop_inst => [:replay_arb, :io_in_1_bits_uop_inst]
  port :_mshrs_1_io_replay_bits_uop_debug_inst => [:replay_arb, :io_in_1_bits_uop_debug_inst]
  port :_mshrs_1_io_replay_bits_uop_is_rvc => [:replay_arb, :io_in_1_bits_uop_is_rvc]
  port :_mshrs_1_io_replay_bits_uop_debug_pc => [:replay_arb, :io_in_1_bits_uop_debug_pc]
  port :_mshrs_1_io_replay_bits_uop_iq_type => [:replay_arb, :io_in_1_bits_uop_iq_type]
  port :_mshrs_1_io_replay_bits_uop_fu_code => [:replay_arb, :io_in_1_bits_uop_fu_code]
  port :_mshrs_1_io_replay_bits_uop_ctrl_br_type => [:replay_arb, :io_in_1_bits_uop_ctrl_br_type]
  port :_mshrs_1_io_replay_bits_uop_ctrl_op1_sel => [:replay_arb, :io_in_1_bits_uop_ctrl_op1_sel]
  port :_mshrs_1_io_replay_bits_uop_ctrl_op2_sel => [:replay_arb, :io_in_1_bits_uop_ctrl_op2_sel]
  port :_mshrs_1_io_replay_bits_uop_ctrl_imm_sel => [:replay_arb, :io_in_1_bits_uop_ctrl_imm_sel]
  port :_mshrs_1_io_replay_bits_uop_ctrl_op_fcn => [:replay_arb, :io_in_1_bits_uop_ctrl_op_fcn]
  port :_mshrs_1_io_replay_bits_uop_ctrl_fcn_dw => [:replay_arb, :io_in_1_bits_uop_ctrl_fcn_dw]
  port :_mshrs_1_io_replay_bits_uop_ctrl_csr_cmd => [:replay_arb, :io_in_1_bits_uop_ctrl_csr_cmd]
  port :_mshrs_1_io_replay_bits_uop_ctrl_is_load => [:replay_arb, :io_in_1_bits_uop_ctrl_is_load]
  port :_mshrs_1_io_replay_bits_uop_ctrl_is_sta => [:replay_arb, :io_in_1_bits_uop_ctrl_is_sta]
  port :_mshrs_1_io_replay_bits_uop_ctrl_is_std => [:replay_arb, :io_in_1_bits_uop_ctrl_is_std]
  port :_mshrs_1_io_replay_bits_uop_iw_state => [:replay_arb, :io_in_1_bits_uop_iw_state]
  port :_mshrs_1_io_replay_bits_uop_iw_p1_poisoned => [:replay_arb, :io_in_1_bits_uop_iw_p1_poisoned]
  port :_mshrs_1_io_replay_bits_uop_iw_p2_poisoned => [:replay_arb, :io_in_1_bits_uop_iw_p2_poisoned]
  port :_mshrs_1_io_replay_bits_uop_is_br => [:replay_arb, :io_in_1_bits_uop_is_br]
  port :_mshrs_1_io_replay_bits_uop_is_jalr => [:replay_arb, :io_in_1_bits_uop_is_jalr]
  port :_mshrs_1_io_replay_bits_uop_is_jal => [:replay_arb, :io_in_1_bits_uop_is_jal]
  port :_mshrs_1_io_replay_bits_uop_is_sfb => [:replay_arb, :io_in_1_bits_uop_is_sfb]
  port :_mshrs_1_io_replay_bits_uop_br_mask => [:replay_arb, :io_in_1_bits_uop_br_mask]
  port :_mshrs_1_io_replay_bits_uop_br_tag => [:replay_arb, :io_in_1_bits_uop_br_tag]
  port :_mshrs_1_io_replay_bits_uop_ftq_idx => [:replay_arb, :io_in_1_bits_uop_ftq_idx]
  port :_mshrs_1_io_replay_bits_uop_edge_inst => [:replay_arb, :io_in_1_bits_uop_edge_inst]
  port :_mshrs_1_io_replay_bits_uop_pc_lob => [:replay_arb, :io_in_1_bits_uop_pc_lob]
  port :_mshrs_1_io_replay_bits_uop_taken => [:replay_arb, :io_in_1_bits_uop_taken]
  port :_mshrs_1_io_replay_bits_uop_imm_packed => [:replay_arb, :io_in_1_bits_uop_imm_packed]
  port :_mshrs_1_io_replay_bits_uop_csr_addr => [:replay_arb, :io_in_1_bits_uop_csr_addr]
  port :_mshrs_1_io_replay_bits_uop_rob_idx => [:replay_arb, :io_in_1_bits_uop_rob_idx]
  port :_mshrs_1_io_replay_bits_uop_ldq_idx => [:replay_arb, :io_in_1_bits_uop_ldq_idx]
  port :_mshrs_1_io_replay_bits_uop_stq_idx => [:replay_arb, :io_in_1_bits_uop_stq_idx]
  port :_mshrs_1_io_replay_bits_uop_rxq_idx => [:replay_arb, :io_in_1_bits_uop_rxq_idx]
  port :_mshrs_1_io_replay_bits_uop_pdst => [:replay_arb, :io_in_1_bits_uop_pdst]
  port :_mshrs_1_io_replay_bits_uop_prs1 => [:replay_arb, :io_in_1_bits_uop_prs1]
  port :_mshrs_1_io_replay_bits_uop_prs2 => [:replay_arb, :io_in_1_bits_uop_prs2]
  port :_mshrs_1_io_replay_bits_uop_prs3 => [:replay_arb, :io_in_1_bits_uop_prs3]
  port :_mshrs_1_io_replay_bits_uop_ppred => [:replay_arb, :io_in_1_bits_uop_ppred]
  port :_mshrs_1_io_replay_bits_uop_prs1_busy => [:replay_arb, :io_in_1_bits_uop_prs1_busy]
  port :_mshrs_1_io_replay_bits_uop_prs2_busy => [:replay_arb, :io_in_1_bits_uop_prs2_busy]
  port :_mshrs_1_io_replay_bits_uop_prs3_busy => [:replay_arb, :io_in_1_bits_uop_prs3_busy]
  port :_mshrs_1_io_replay_bits_uop_ppred_busy => [:replay_arb, :io_in_1_bits_uop_ppred_busy]
  port :_mshrs_1_io_replay_bits_uop_stale_pdst => [:replay_arb, :io_in_1_bits_uop_stale_pdst]
  port :_mshrs_1_io_replay_bits_uop_exception => [:replay_arb, :io_in_1_bits_uop_exception]
  port :_mshrs_1_io_replay_bits_uop_exc_cause => [:replay_arb, :io_in_1_bits_uop_exc_cause]
  port :_mshrs_1_io_replay_bits_uop_bypassable => [:replay_arb, :io_in_1_bits_uop_bypassable]
  port :_mshrs_1_io_replay_bits_uop_mem_cmd => [:replay_arb, :io_in_1_bits_uop_mem_cmd]
  port :_mshrs_1_io_replay_bits_uop_mem_size => [:replay_arb, :io_in_1_bits_uop_mem_size]
  port :_mshrs_1_io_replay_bits_uop_mem_signed => [:replay_arb, :io_in_1_bits_uop_mem_signed]
  port :_mshrs_1_io_replay_bits_uop_is_fence => [:replay_arb, :io_in_1_bits_uop_is_fence]
  port :_mshrs_1_io_replay_bits_uop_is_fencei => [:replay_arb, :io_in_1_bits_uop_is_fencei]
  port :_mshrs_1_io_replay_bits_uop_is_amo => [:replay_arb, :io_in_1_bits_uop_is_amo]
  port :_mshrs_1_io_replay_bits_uop_uses_ldq => [:replay_arb, :io_in_1_bits_uop_uses_ldq]
  port :_mshrs_1_io_replay_bits_uop_uses_stq => [:replay_arb, :io_in_1_bits_uop_uses_stq]
  port :_mshrs_1_io_replay_bits_uop_is_sys_pc2epc => [:replay_arb, :io_in_1_bits_uop_is_sys_pc2epc]
  port :_mshrs_1_io_replay_bits_uop_is_unique => [:replay_arb, :io_in_1_bits_uop_is_unique]
  port :_mshrs_1_io_replay_bits_uop_flush_on_commit => [:replay_arb, :io_in_1_bits_uop_flush_on_commit]
  port :_mshrs_1_io_replay_bits_uop_ldst_is_rs1 => [:replay_arb, :io_in_1_bits_uop_ldst_is_rs1]
  port :_mshrs_1_io_replay_bits_uop_ldst => [:replay_arb, :io_in_1_bits_uop_ldst]
  port :_mshrs_1_io_replay_bits_uop_lrs1 => [:replay_arb, :io_in_1_bits_uop_lrs1]
  port :_mshrs_1_io_replay_bits_uop_lrs2 => [:replay_arb, :io_in_1_bits_uop_lrs2]
  port :_mshrs_1_io_replay_bits_uop_lrs3 => [:replay_arb, :io_in_1_bits_uop_lrs3]
  port :_mshrs_1_io_replay_bits_uop_ldst_val => [:replay_arb, :io_in_1_bits_uop_ldst_val]
  port :_mshrs_1_io_replay_bits_uop_dst_rtype => [:replay_arb, :io_in_1_bits_uop_dst_rtype]
  port :_mshrs_1_io_replay_bits_uop_lrs1_rtype => [:replay_arb, :io_in_1_bits_uop_lrs1_rtype]
  port :_mshrs_1_io_replay_bits_uop_lrs2_rtype => [:replay_arb, :io_in_1_bits_uop_lrs2_rtype]
  port :_mshrs_1_io_replay_bits_uop_frs3_en => [:replay_arb, :io_in_1_bits_uop_frs3_en]
  port :_mshrs_1_io_replay_bits_uop_fp_val => [:replay_arb, :io_in_1_bits_uop_fp_val]
  port :_mshrs_1_io_replay_bits_uop_fp_single => [:replay_arb, :io_in_1_bits_uop_fp_single]
  port :_mshrs_1_io_replay_bits_uop_xcpt_pf_if => [:replay_arb, :io_in_1_bits_uop_xcpt_pf_if]
  port :_mshrs_1_io_replay_bits_uop_xcpt_ae_if => [:replay_arb, :io_in_1_bits_uop_xcpt_ae_if]
  port :_mshrs_1_io_replay_bits_uop_xcpt_ma_if => [:replay_arb, :io_in_1_bits_uop_xcpt_ma_if]
  port :_mshrs_1_io_replay_bits_uop_bp_debug_if => [:replay_arb, :io_in_1_bits_uop_bp_debug_if]
  port :_mshrs_1_io_replay_bits_uop_bp_xcpt_if => [:replay_arb, :io_in_1_bits_uop_bp_xcpt_if]
  port :_mshrs_1_io_replay_bits_uop_debug_fsrc => [:replay_arb, :io_in_1_bits_uop_debug_fsrc]
  port :_mshrs_1_io_replay_bits_uop_debug_tsrc => [:replay_arb, :io_in_1_bits_uop_debug_tsrc]
  port :_mshrs_1_io_replay_bits_addr => [:replay_arb, :io_in_1_bits_addr]
  port :_mshrs_1_io_replay_bits_is_hella => [:replay_arb, :io_in_1_bits_is_hella]
  port :_mshrs_1_io_replay_bits_way_en => [:replay_arb, :io_in_1_bits_way_en]
  port :_mshrs_1_io_replay_bits_sdq_id => [:replay_arb, :io_in_1_bits_sdq_id]
  port :io_replay_ready => [:replay_arb, :io_out_ready]
  port [:replay_arb, :io_out_valid] => :_replay_arb_io_out_valid
  port [:replay_arb, :io_out_bits_uop_uopc] => :io_replay_bits_uop_uopc
  port [:replay_arb, :io_out_bits_uop_inst] => :io_replay_bits_uop_inst
  port [:replay_arb, :io_out_bits_uop_debug_inst] => :io_replay_bits_uop_debug_inst
  port [:replay_arb, :io_out_bits_uop_is_rvc] => :io_replay_bits_uop_is_rvc
  port [:replay_arb, :io_out_bits_uop_debug_pc] => :io_replay_bits_uop_debug_pc
  port [:replay_arb, :io_out_bits_uop_iq_type] => :io_replay_bits_uop_iq_type
  port [:replay_arb, :io_out_bits_uop_fu_code] => :io_replay_bits_uop_fu_code
  port [:replay_arb, :io_out_bits_uop_ctrl_br_type] => :io_replay_bits_uop_ctrl_br_type
  port [:replay_arb, :io_out_bits_uop_ctrl_op1_sel] => :io_replay_bits_uop_ctrl_op1_sel
  port [:replay_arb, :io_out_bits_uop_ctrl_op2_sel] => :io_replay_bits_uop_ctrl_op2_sel
  port [:replay_arb, :io_out_bits_uop_ctrl_imm_sel] => :io_replay_bits_uop_ctrl_imm_sel
  port [:replay_arb, :io_out_bits_uop_ctrl_op_fcn] => :io_replay_bits_uop_ctrl_op_fcn
  port [:replay_arb, :io_out_bits_uop_ctrl_fcn_dw] => :io_replay_bits_uop_ctrl_fcn_dw
  port [:replay_arb, :io_out_bits_uop_ctrl_csr_cmd] => :io_replay_bits_uop_ctrl_csr_cmd
  port [:replay_arb, :io_out_bits_uop_ctrl_is_load] => :io_replay_bits_uop_ctrl_is_load
  port [:replay_arb, :io_out_bits_uop_ctrl_is_sta] => :io_replay_bits_uop_ctrl_is_sta
  port [:replay_arb, :io_out_bits_uop_ctrl_is_std] => :io_replay_bits_uop_ctrl_is_std
  port [:replay_arb, :io_out_bits_uop_iw_state] => :io_replay_bits_uop_iw_state
  port [:replay_arb, :io_out_bits_uop_iw_p1_poisoned] => :io_replay_bits_uop_iw_p1_poisoned
  port [:replay_arb, :io_out_bits_uop_iw_p2_poisoned] => :io_replay_bits_uop_iw_p2_poisoned
  port [:replay_arb, :io_out_bits_uop_is_br] => :io_replay_bits_uop_is_br
  port [:replay_arb, :io_out_bits_uop_is_jalr] => :io_replay_bits_uop_is_jalr
  port [:replay_arb, :io_out_bits_uop_is_jal] => :io_replay_bits_uop_is_jal
  port [:replay_arb, :io_out_bits_uop_is_sfb] => :io_replay_bits_uop_is_sfb
  port [:replay_arb, :io_out_bits_uop_br_mask] => :io_replay_bits_uop_br_mask
  port [:replay_arb, :io_out_bits_uop_br_tag] => :io_replay_bits_uop_br_tag
  port [:replay_arb, :io_out_bits_uop_ftq_idx] => :io_replay_bits_uop_ftq_idx
  port [:replay_arb, :io_out_bits_uop_edge_inst] => :io_replay_bits_uop_edge_inst
  port [:replay_arb, :io_out_bits_uop_pc_lob] => :io_replay_bits_uop_pc_lob
  port [:replay_arb, :io_out_bits_uop_taken] => :io_replay_bits_uop_taken
  port [:replay_arb, :io_out_bits_uop_imm_packed] => :io_replay_bits_uop_imm_packed
  port [:replay_arb, :io_out_bits_uop_csr_addr] => :io_replay_bits_uop_csr_addr
  port [:replay_arb, :io_out_bits_uop_rob_idx] => :io_replay_bits_uop_rob_idx
  port [:replay_arb, :io_out_bits_uop_ldq_idx] => :io_replay_bits_uop_ldq_idx
  port [:replay_arb, :io_out_bits_uop_stq_idx] => :io_replay_bits_uop_stq_idx
  port [:replay_arb, :io_out_bits_uop_rxq_idx] => :io_replay_bits_uop_rxq_idx
  port [:replay_arb, :io_out_bits_uop_pdst] => :io_replay_bits_uop_pdst
  port [:replay_arb, :io_out_bits_uop_prs1] => :io_replay_bits_uop_prs1
  port [:replay_arb, :io_out_bits_uop_prs2] => :io_replay_bits_uop_prs2
  port [:replay_arb, :io_out_bits_uop_prs3] => :io_replay_bits_uop_prs3
  port [:replay_arb, :io_out_bits_uop_ppred] => :io_replay_bits_uop_ppred
  port [:replay_arb, :io_out_bits_uop_prs1_busy] => :io_replay_bits_uop_prs1_busy
  port [:replay_arb, :io_out_bits_uop_prs2_busy] => :io_replay_bits_uop_prs2_busy
  port [:replay_arb, :io_out_bits_uop_prs3_busy] => :io_replay_bits_uop_prs3_busy
  port [:replay_arb, :io_out_bits_uop_ppred_busy] => :io_replay_bits_uop_ppred_busy
  port [:replay_arb, :io_out_bits_uop_stale_pdst] => :io_replay_bits_uop_stale_pdst
  port [:replay_arb, :io_out_bits_uop_exception] => :io_replay_bits_uop_exception
  port [:replay_arb, :io_out_bits_uop_exc_cause] => :io_replay_bits_uop_exc_cause
  port [:replay_arb, :io_out_bits_uop_bypassable] => :io_replay_bits_uop_bypassable
  port [:replay_arb, :io_out_bits_uop_mem_cmd] => :_replay_arb_io_out_bits_uop_mem_cmd
  port [:replay_arb, :io_out_bits_uop_mem_size] => :io_replay_bits_uop_mem_size
  port [:replay_arb, :io_out_bits_uop_mem_signed] => :io_replay_bits_uop_mem_signed
  port [:replay_arb, :io_out_bits_uop_is_fence] => :io_replay_bits_uop_is_fence
  port [:replay_arb, :io_out_bits_uop_is_fencei] => :io_replay_bits_uop_is_fencei
  port [:replay_arb, :io_out_bits_uop_is_amo] => :io_replay_bits_uop_is_amo
  port [:replay_arb, :io_out_bits_uop_uses_ldq] => :io_replay_bits_uop_uses_ldq
  port [:replay_arb, :io_out_bits_uop_uses_stq] => :io_replay_bits_uop_uses_stq
  port [:replay_arb, :io_out_bits_uop_is_sys_pc2epc] => :io_replay_bits_uop_is_sys_pc2epc
  port [:replay_arb, :io_out_bits_uop_is_unique] => :io_replay_bits_uop_is_unique
  port [:replay_arb, :io_out_bits_uop_flush_on_commit] => :io_replay_bits_uop_flush_on_commit
  port [:replay_arb, :io_out_bits_uop_ldst_is_rs1] => :io_replay_bits_uop_ldst_is_rs1
  port [:replay_arb, :io_out_bits_uop_ldst] => :io_replay_bits_uop_ldst
  port [:replay_arb, :io_out_bits_uop_lrs1] => :io_replay_bits_uop_lrs1
  port [:replay_arb, :io_out_bits_uop_lrs2] => :io_replay_bits_uop_lrs2
  port [:replay_arb, :io_out_bits_uop_lrs3] => :io_replay_bits_uop_lrs3
  port [:replay_arb, :io_out_bits_uop_ldst_val] => :io_replay_bits_uop_ldst_val
  port [:replay_arb, :io_out_bits_uop_dst_rtype] => :io_replay_bits_uop_dst_rtype
  port [:replay_arb, :io_out_bits_uop_lrs1_rtype] => :io_replay_bits_uop_lrs1_rtype
  port [:replay_arb, :io_out_bits_uop_lrs2_rtype] => :io_replay_bits_uop_lrs2_rtype
  port [:replay_arb, :io_out_bits_uop_frs3_en] => :io_replay_bits_uop_frs3_en
  port [:replay_arb, :io_out_bits_uop_fp_val] => :io_replay_bits_uop_fp_val
  port [:replay_arb, :io_out_bits_uop_fp_single] => :io_replay_bits_uop_fp_single
  port [:replay_arb, :io_out_bits_uop_xcpt_pf_if] => :io_replay_bits_uop_xcpt_pf_if
  port [:replay_arb, :io_out_bits_uop_xcpt_ae_if] => :io_replay_bits_uop_xcpt_ae_if
  port [:replay_arb, :io_out_bits_uop_xcpt_ma_if] => :io_replay_bits_uop_xcpt_ma_if
  port [:replay_arb, :io_out_bits_uop_bp_debug_if] => :io_replay_bits_uop_bp_debug_if
  port [:replay_arb, :io_out_bits_uop_bp_xcpt_if] => :io_replay_bits_uop_bp_xcpt_if
  port [:replay_arb, :io_out_bits_uop_debug_fsrc] => :io_replay_bits_uop_debug_fsrc
  port [:replay_arb, :io_out_bits_uop_debug_tsrc] => :io_replay_bits_uop_debug_tsrc
  port [:replay_arb, :io_out_bits_addr] => :io_replay_bits_addr
  port [:replay_arb, :io_out_bits_is_hella] => :io_replay_bits_is_hella
  port [:replay_arb, :io_out_bits_way_en] => :io_replay_bits_way_en
  port [:replay_arb, :io_out_bits_sdq_id] => :_replay_arb_io_out_bits_sdq_id

  instance :resp_arb, Arbiter3BoomDCacheResp
  port [:resp_arb, :io_in_0_ready] => :_resp_arb_io_in_0_ready
  port :_mshrs_0_io_resp_valid => [:resp_arb, :io_in_0_valid]
  port :_mshrs_0_io_resp_bits_uop_uopc => [:resp_arb, :io_in_0_bits_uop_uopc]
  port :_mshrs_0_io_resp_bits_uop_inst => [:resp_arb, :io_in_0_bits_uop_inst]
  port :_mshrs_0_io_resp_bits_uop_debug_inst => [:resp_arb, :io_in_0_bits_uop_debug_inst]
  port :_mshrs_0_io_resp_bits_uop_is_rvc => [:resp_arb, :io_in_0_bits_uop_is_rvc]
  port :_mshrs_0_io_resp_bits_uop_debug_pc => [:resp_arb, :io_in_0_bits_uop_debug_pc]
  port :_mshrs_0_io_resp_bits_uop_iq_type => [:resp_arb, :io_in_0_bits_uop_iq_type]
  port :_mshrs_0_io_resp_bits_uop_fu_code => [:resp_arb, :io_in_0_bits_uop_fu_code]
  port :_mshrs_0_io_resp_bits_uop_ctrl_br_type => [:resp_arb, :io_in_0_bits_uop_ctrl_br_type]
  port :_mshrs_0_io_resp_bits_uop_ctrl_op1_sel => [:resp_arb, :io_in_0_bits_uop_ctrl_op1_sel]
  port :_mshrs_0_io_resp_bits_uop_ctrl_op2_sel => [:resp_arb, :io_in_0_bits_uop_ctrl_op2_sel]
  port :_mshrs_0_io_resp_bits_uop_ctrl_imm_sel => [:resp_arb, :io_in_0_bits_uop_ctrl_imm_sel]
  port :_mshrs_0_io_resp_bits_uop_ctrl_op_fcn => [:resp_arb, :io_in_0_bits_uop_ctrl_op_fcn]
  port :_mshrs_0_io_resp_bits_uop_ctrl_fcn_dw => [:resp_arb, :io_in_0_bits_uop_ctrl_fcn_dw]
  port :_mshrs_0_io_resp_bits_uop_ctrl_csr_cmd => [:resp_arb, :io_in_0_bits_uop_ctrl_csr_cmd]
  port :_mshrs_0_io_resp_bits_uop_ctrl_is_load => [:resp_arb, :io_in_0_bits_uop_ctrl_is_load]
  port :_mshrs_0_io_resp_bits_uop_ctrl_is_sta => [:resp_arb, :io_in_0_bits_uop_ctrl_is_sta]
  port :_mshrs_0_io_resp_bits_uop_ctrl_is_std => [:resp_arb, :io_in_0_bits_uop_ctrl_is_std]
  port :_mshrs_0_io_resp_bits_uop_iw_state => [:resp_arb, :io_in_0_bits_uop_iw_state]
  port :_mshrs_0_io_resp_bits_uop_iw_p1_poisoned => [:resp_arb, :io_in_0_bits_uop_iw_p1_poisoned]
  port :_mshrs_0_io_resp_bits_uop_iw_p2_poisoned => [:resp_arb, :io_in_0_bits_uop_iw_p2_poisoned]
  port :_mshrs_0_io_resp_bits_uop_is_br => [:resp_arb, :io_in_0_bits_uop_is_br]
  port :_mshrs_0_io_resp_bits_uop_is_jalr => [:resp_arb, :io_in_0_bits_uop_is_jalr]
  port :_mshrs_0_io_resp_bits_uop_is_jal => [:resp_arb, :io_in_0_bits_uop_is_jal]
  port :_mshrs_0_io_resp_bits_uop_is_sfb => [:resp_arb, :io_in_0_bits_uop_is_sfb]
  port :_mshrs_0_io_resp_bits_uop_br_mask => [:resp_arb, :io_in_0_bits_uop_br_mask]
  port :_mshrs_0_io_resp_bits_uop_br_tag => [:resp_arb, :io_in_0_bits_uop_br_tag]
  port :_mshrs_0_io_resp_bits_uop_ftq_idx => [:resp_arb, :io_in_0_bits_uop_ftq_idx]
  port :_mshrs_0_io_resp_bits_uop_edge_inst => [:resp_arb, :io_in_0_bits_uop_edge_inst]
  port :_mshrs_0_io_resp_bits_uop_pc_lob => [:resp_arb, :io_in_0_bits_uop_pc_lob]
  port :_mshrs_0_io_resp_bits_uop_taken => [:resp_arb, :io_in_0_bits_uop_taken]
  port :_mshrs_0_io_resp_bits_uop_imm_packed => [:resp_arb, :io_in_0_bits_uop_imm_packed]
  port :_mshrs_0_io_resp_bits_uop_csr_addr => [:resp_arb, :io_in_0_bits_uop_csr_addr]
  port :_mshrs_0_io_resp_bits_uop_rob_idx => [:resp_arb, :io_in_0_bits_uop_rob_idx]
  port :_mshrs_0_io_resp_bits_uop_ldq_idx => [:resp_arb, :io_in_0_bits_uop_ldq_idx]
  port :_mshrs_0_io_resp_bits_uop_stq_idx => [:resp_arb, :io_in_0_bits_uop_stq_idx]
  port :_mshrs_0_io_resp_bits_uop_rxq_idx => [:resp_arb, :io_in_0_bits_uop_rxq_idx]
  port :_mshrs_0_io_resp_bits_uop_pdst => [:resp_arb, :io_in_0_bits_uop_pdst]
  port :_mshrs_0_io_resp_bits_uop_prs1 => [:resp_arb, :io_in_0_bits_uop_prs1]
  port :_mshrs_0_io_resp_bits_uop_prs2 => [:resp_arb, :io_in_0_bits_uop_prs2]
  port :_mshrs_0_io_resp_bits_uop_prs3 => [:resp_arb, :io_in_0_bits_uop_prs3]
  port :_mshrs_0_io_resp_bits_uop_ppred => [:resp_arb, :io_in_0_bits_uop_ppred]
  port :_mshrs_0_io_resp_bits_uop_prs1_busy => [:resp_arb, :io_in_0_bits_uop_prs1_busy]
  port :_mshrs_0_io_resp_bits_uop_prs2_busy => [:resp_arb, :io_in_0_bits_uop_prs2_busy]
  port :_mshrs_0_io_resp_bits_uop_prs3_busy => [:resp_arb, :io_in_0_bits_uop_prs3_busy]
  port :_mshrs_0_io_resp_bits_uop_ppred_busy => [:resp_arb, :io_in_0_bits_uop_ppred_busy]
  port :_mshrs_0_io_resp_bits_uop_stale_pdst => [:resp_arb, :io_in_0_bits_uop_stale_pdst]
  port :_mshrs_0_io_resp_bits_uop_exception => [:resp_arb, :io_in_0_bits_uop_exception]
  port :_mshrs_0_io_resp_bits_uop_exc_cause => [:resp_arb, :io_in_0_bits_uop_exc_cause]
  port :_mshrs_0_io_resp_bits_uop_bypassable => [:resp_arb, :io_in_0_bits_uop_bypassable]
  port :_mshrs_0_io_resp_bits_uop_mem_cmd => [:resp_arb, :io_in_0_bits_uop_mem_cmd]
  port :_mshrs_0_io_resp_bits_uop_mem_size => [:resp_arb, :io_in_0_bits_uop_mem_size]
  port :_mshrs_0_io_resp_bits_uop_mem_signed => [:resp_arb, :io_in_0_bits_uop_mem_signed]
  port :_mshrs_0_io_resp_bits_uop_is_fence => [:resp_arb, :io_in_0_bits_uop_is_fence]
  port :_mshrs_0_io_resp_bits_uop_is_fencei => [:resp_arb, :io_in_0_bits_uop_is_fencei]
  port :_mshrs_0_io_resp_bits_uop_is_amo => [:resp_arb, :io_in_0_bits_uop_is_amo]
  port :_mshrs_0_io_resp_bits_uop_uses_ldq => [:resp_arb, :io_in_0_bits_uop_uses_ldq]
  port :_mshrs_0_io_resp_bits_uop_uses_stq => [:resp_arb, :io_in_0_bits_uop_uses_stq]
  port :_mshrs_0_io_resp_bits_uop_is_sys_pc2epc => [:resp_arb, :io_in_0_bits_uop_is_sys_pc2epc]
  port :_mshrs_0_io_resp_bits_uop_is_unique => [:resp_arb, :io_in_0_bits_uop_is_unique]
  port :_mshrs_0_io_resp_bits_uop_flush_on_commit => [:resp_arb, :io_in_0_bits_uop_flush_on_commit]
  port :_mshrs_0_io_resp_bits_uop_ldst_is_rs1 => [:resp_arb, :io_in_0_bits_uop_ldst_is_rs1]
  port :_mshrs_0_io_resp_bits_uop_ldst => [:resp_arb, :io_in_0_bits_uop_ldst]
  port :_mshrs_0_io_resp_bits_uop_lrs1 => [:resp_arb, :io_in_0_bits_uop_lrs1]
  port :_mshrs_0_io_resp_bits_uop_lrs2 => [:resp_arb, :io_in_0_bits_uop_lrs2]
  port :_mshrs_0_io_resp_bits_uop_lrs3 => [:resp_arb, :io_in_0_bits_uop_lrs3]
  port :_mshrs_0_io_resp_bits_uop_ldst_val => [:resp_arb, :io_in_0_bits_uop_ldst_val]
  port :_mshrs_0_io_resp_bits_uop_dst_rtype => [:resp_arb, :io_in_0_bits_uop_dst_rtype]
  port :_mshrs_0_io_resp_bits_uop_lrs1_rtype => [:resp_arb, :io_in_0_bits_uop_lrs1_rtype]
  port :_mshrs_0_io_resp_bits_uop_lrs2_rtype => [:resp_arb, :io_in_0_bits_uop_lrs2_rtype]
  port :_mshrs_0_io_resp_bits_uop_frs3_en => [:resp_arb, :io_in_0_bits_uop_frs3_en]
  port :_mshrs_0_io_resp_bits_uop_fp_val => [:resp_arb, :io_in_0_bits_uop_fp_val]
  port :_mshrs_0_io_resp_bits_uop_fp_single => [:resp_arb, :io_in_0_bits_uop_fp_single]
  port :_mshrs_0_io_resp_bits_uop_xcpt_pf_if => [:resp_arb, :io_in_0_bits_uop_xcpt_pf_if]
  port :_mshrs_0_io_resp_bits_uop_xcpt_ae_if => [:resp_arb, :io_in_0_bits_uop_xcpt_ae_if]
  port :_mshrs_0_io_resp_bits_uop_xcpt_ma_if => [:resp_arb, :io_in_0_bits_uop_xcpt_ma_if]
  port :_mshrs_0_io_resp_bits_uop_bp_debug_if => [:resp_arb, :io_in_0_bits_uop_bp_debug_if]
  port :_mshrs_0_io_resp_bits_uop_bp_xcpt_if => [:resp_arb, :io_in_0_bits_uop_bp_xcpt_if]
  port :_mshrs_0_io_resp_bits_uop_debug_fsrc => [:resp_arb, :io_in_0_bits_uop_debug_fsrc]
  port :_mshrs_0_io_resp_bits_uop_debug_tsrc => [:resp_arb, :io_in_0_bits_uop_debug_tsrc]
  port :_mshrs_0_io_resp_bits_data => [:resp_arb, :io_in_0_bits_data]
  port :_mshrs_0_io_resp_bits_is_hella => [:resp_arb, :io_in_0_bits_is_hella]
  port [:resp_arb, :io_in_1_ready] => :_resp_arb_io_in_1_ready
  port :_mshrs_1_io_resp_valid => [:resp_arb, :io_in_1_valid]
  port :_mshrs_1_io_resp_bits_uop_uopc => [:resp_arb, :io_in_1_bits_uop_uopc]
  port :_mshrs_1_io_resp_bits_uop_inst => [:resp_arb, :io_in_1_bits_uop_inst]
  port :_mshrs_1_io_resp_bits_uop_debug_inst => [:resp_arb, :io_in_1_bits_uop_debug_inst]
  port :_mshrs_1_io_resp_bits_uop_is_rvc => [:resp_arb, :io_in_1_bits_uop_is_rvc]
  port :_mshrs_1_io_resp_bits_uop_debug_pc => [:resp_arb, :io_in_1_bits_uop_debug_pc]
  port :_mshrs_1_io_resp_bits_uop_iq_type => [:resp_arb, :io_in_1_bits_uop_iq_type]
  port :_mshrs_1_io_resp_bits_uop_fu_code => [:resp_arb, :io_in_1_bits_uop_fu_code]
  port :_mshrs_1_io_resp_bits_uop_ctrl_br_type => [:resp_arb, :io_in_1_bits_uop_ctrl_br_type]
  port :_mshrs_1_io_resp_bits_uop_ctrl_op1_sel => [:resp_arb, :io_in_1_bits_uop_ctrl_op1_sel]
  port :_mshrs_1_io_resp_bits_uop_ctrl_op2_sel => [:resp_arb, :io_in_1_bits_uop_ctrl_op2_sel]
  port :_mshrs_1_io_resp_bits_uop_ctrl_imm_sel => [:resp_arb, :io_in_1_bits_uop_ctrl_imm_sel]
  port :_mshrs_1_io_resp_bits_uop_ctrl_op_fcn => [:resp_arb, :io_in_1_bits_uop_ctrl_op_fcn]
  port :_mshrs_1_io_resp_bits_uop_ctrl_fcn_dw => [:resp_arb, :io_in_1_bits_uop_ctrl_fcn_dw]
  port :_mshrs_1_io_resp_bits_uop_ctrl_csr_cmd => [:resp_arb, :io_in_1_bits_uop_ctrl_csr_cmd]
  port :_mshrs_1_io_resp_bits_uop_ctrl_is_load => [:resp_arb, :io_in_1_bits_uop_ctrl_is_load]
  port :_mshrs_1_io_resp_bits_uop_ctrl_is_sta => [:resp_arb, :io_in_1_bits_uop_ctrl_is_sta]
  port :_mshrs_1_io_resp_bits_uop_ctrl_is_std => [:resp_arb, :io_in_1_bits_uop_ctrl_is_std]
  port :_mshrs_1_io_resp_bits_uop_iw_state => [:resp_arb, :io_in_1_bits_uop_iw_state]
  port :_mshrs_1_io_resp_bits_uop_iw_p1_poisoned => [:resp_arb, :io_in_1_bits_uop_iw_p1_poisoned]
  port :_mshrs_1_io_resp_bits_uop_iw_p2_poisoned => [:resp_arb, :io_in_1_bits_uop_iw_p2_poisoned]
  port :_mshrs_1_io_resp_bits_uop_is_br => [:resp_arb, :io_in_1_bits_uop_is_br]
  port :_mshrs_1_io_resp_bits_uop_is_jalr => [:resp_arb, :io_in_1_bits_uop_is_jalr]
  port :_mshrs_1_io_resp_bits_uop_is_jal => [:resp_arb, :io_in_1_bits_uop_is_jal]
  port :_mshrs_1_io_resp_bits_uop_is_sfb => [:resp_arb, :io_in_1_bits_uop_is_sfb]
  port :_mshrs_1_io_resp_bits_uop_br_mask => [:resp_arb, :io_in_1_bits_uop_br_mask]
  port :_mshrs_1_io_resp_bits_uop_br_tag => [:resp_arb, :io_in_1_bits_uop_br_tag]
  port :_mshrs_1_io_resp_bits_uop_ftq_idx => [:resp_arb, :io_in_1_bits_uop_ftq_idx]
  port :_mshrs_1_io_resp_bits_uop_edge_inst => [:resp_arb, :io_in_1_bits_uop_edge_inst]
  port :_mshrs_1_io_resp_bits_uop_pc_lob => [:resp_arb, :io_in_1_bits_uop_pc_lob]
  port :_mshrs_1_io_resp_bits_uop_taken => [:resp_arb, :io_in_1_bits_uop_taken]
  port :_mshrs_1_io_resp_bits_uop_imm_packed => [:resp_arb, :io_in_1_bits_uop_imm_packed]
  port :_mshrs_1_io_resp_bits_uop_csr_addr => [:resp_arb, :io_in_1_bits_uop_csr_addr]
  port :_mshrs_1_io_resp_bits_uop_rob_idx => [:resp_arb, :io_in_1_bits_uop_rob_idx]
  port :_mshrs_1_io_resp_bits_uop_ldq_idx => [:resp_arb, :io_in_1_bits_uop_ldq_idx]
  port :_mshrs_1_io_resp_bits_uop_stq_idx => [:resp_arb, :io_in_1_bits_uop_stq_idx]
  port :_mshrs_1_io_resp_bits_uop_rxq_idx => [:resp_arb, :io_in_1_bits_uop_rxq_idx]
  port :_mshrs_1_io_resp_bits_uop_pdst => [:resp_arb, :io_in_1_bits_uop_pdst]
  port :_mshrs_1_io_resp_bits_uop_prs1 => [:resp_arb, :io_in_1_bits_uop_prs1]
  port :_mshrs_1_io_resp_bits_uop_prs2 => [:resp_arb, :io_in_1_bits_uop_prs2]
  port :_mshrs_1_io_resp_bits_uop_prs3 => [:resp_arb, :io_in_1_bits_uop_prs3]
  port :_mshrs_1_io_resp_bits_uop_ppred => [:resp_arb, :io_in_1_bits_uop_ppred]
  port :_mshrs_1_io_resp_bits_uop_prs1_busy => [:resp_arb, :io_in_1_bits_uop_prs1_busy]
  port :_mshrs_1_io_resp_bits_uop_prs2_busy => [:resp_arb, :io_in_1_bits_uop_prs2_busy]
  port :_mshrs_1_io_resp_bits_uop_prs3_busy => [:resp_arb, :io_in_1_bits_uop_prs3_busy]
  port :_mshrs_1_io_resp_bits_uop_ppred_busy => [:resp_arb, :io_in_1_bits_uop_ppred_busy]
  port :_mshrs_1_io_resp_bits_uop_stale_pdst => [:resp_arb, :io_in_1_bits_uop_stale_pdst]
  port :_mshrs_1_io_resp_bits_uop_exception => [:resp_arb, :io_in_1_bits_uop_exception]
  port :_mshrs_1_io_resp_bits_uop_exc_cause => [:resp_arb, :io_in_1_bits_uop_exc_cause]
  port :_mshrs_1_io_resp_bits_uop_bypassable => [:resp_arb, :io_in_1_bits_uop_bypassable]
  port :_mshrs_1_io_resp_bits_uop_mem_cmd => [:resp_arb, :io_in_1_bits_uop_mem_cmd]
  port :_mshrs_1_io_resp_bits_uop_mem_size => [:resp_arb, :io_in_1_bits_uop_mem_size]
  port :_mshrs_1_io_resp_bits_uop_mem_signed => [:resp_arb, :io_in_1_bits_uop_mem_signed]
  port :_mshrs_1_io_resp_bits_uop_is_fence => [:resp_arb, :io_in_1_bits_uop_is_fence]
  port :_mshrs_1_io_resp_bits_uop_is_fencei => [:resp_arb, :io_in_1_bits_uop_is_fencei]
  port :_mshrs_1_io_resp_bits_uop_is_amo => [:resp_arb, :io_in_1_bits_uop_is_amo]
  port :_mshrs_1_io_resp_bits_uop_uses_ldq => [:resp_arb, :io_in_1_bits_uop_uses_ldq]
  port :_mshrs_1_io_resp_bits_uop_uses_stq => [:resp_arb, :io_in_1_bits_uop_uses_stq]
  port :_mshrs_1_io_resp_bits_uop_is_sys_pc2epc => [:resp_arb, :io_in_1_bits_uop_is_sys_pc2epc]
  port :_mshrs_1_io_resp_bits_uop_is_unique => [:resp_arb, :io_in_1_bits_uop_is_unique]
  port :_mshrs_1_io_resp_bits_uop_flush_on_commit => [:resp_arb, :io_in_1_bits_uop_flush_on_commit]
  port :_mshrs_1_io_resp_bits_uop_ldst_is_rs1 => [:resp_arb, :io_in_1_bits_uop_ldst_is_rs1]
  port :_mshrs_1_io_resp_bits_uop_ldst => [:resp_arb, :io_in_1_bits_uop_ldst]
  port :_mshrs_1_io_resp_bits_uop_lrs1 => [:resp_arb, :io_in_1_bits_uop_lrs1]
  port :_mshrs_1_io_resp_bits_uop_lrs2 => [:resp_arb, :io_in_1_bits_uop_lrs2]
  port :_mshrs_1_io_resp_bits_uop_lrs3 => [:resp_arb, :io_in_1_bits_uop_lrs3]
  port :_mshrs_1_io_resp_bits_uop_ldst_val => [:resp_arb, :io_in_1_bits_uop_ldst_val]
  port :_mshrs_1_io_resp_bits_uop_dst_rtype => [:resp_arb, :io_in_1_bits_uop_dst_rtype]
  port :_mshrs_1_io_resp_bits_uop_lrs1_rtype => [:resp_arb, :io_in_1_bits_uop_lrs1_rtype]
  port :_mshrs_1_io_resp_bits_uop_lrs2_rtype => [:resp_arb, :io_in_1_bits_uop_lrs2_rtype]
  port :_mshrs_1_io_resp_bits_uop_frs3_en => [:resp_arb, :io_in_1_bits_uop_frs3_en]
  port :_mshrs_1_io_resp_bits_uop_fp_val => [:resp_arb, :io_in_1_bits_uop_fp_val]
  port :_mshrs_1_io_resp_bits_uop_fp_single => [:resp_arb, :io_in_1_bits_uop_fp_single]
  port :_mshrs_1_io_resp_bits_uop_xcpt_pf_if => [:resp_arb, :io_in_1_bits_uop_xcpt_pf_if]
  port :_mshrs_1_io_resp_bits_uop_xcpt_ae_if => [:resp_arb, :io_in_1_bits_uop_xcpt_ae_if]
  port :_mshrs_1_io_resp_bits_uop_xcpt_ma_if => [:resp_arb, :io_in_1_bits_uop_xcpt_ma_if]
  port :_mshrs_1_io_resp_bits_uop_bp_debug_if => [:resp_arb, :io_in_1_bits_uop_bp_debug_if]
  port :_mshrs_1_io_resp_bits_uop_bp_xcpt_if => [:resp_arb, :io_in_1_bits_uop_bp_xcpt_if]
  port :_mshrs_1_io_resp_bits_uop_debug_fsrc => [:resp_arb, :io_in_1_bits_uop_debug_fsrc]
  port :_mshrs_1_io_resp_bits_uop_debug_tsrc => [:resp_arb, :io_in_1_bits_uop_debug_tsrc]
  port :_mshrs_1_io_resp_bits_data => [:resp_arb, :io_in_1_bits_data]
  port :_mshrs_1_io_resp_bits_is_hella => [:resp_arb, :io_in_1_bits_is_hella]
  port [:resp_arb, :io_in_2_ready] => :_resp_arb_io_in_2_ready
  port :_mmios_0_io_resp_valid => [:resp_arb, :io_in_2_valid]
  port :_mmios_0_io_resp_bits_uop_uopc => [:resp_arb, :io_in_2_bits_uop_uopc]
  port :_mmios_0_io_resp_bits_uop_inst => [:resp_arb, :io_in_2_bits_uop_inst]
  port :_mmios_0_io_resp_bits_uop_debug_inst => [:resp_arb, :io_in_2_bits_uop_debug_inst]
  port :_mmios_0_io_resp_bits_uop_is_rvc => [:resp_arb, :io_in_2_bits_uop_is_rvc]
  port :_mmios_0_io_resp_bits_uop_debug_pc => [:resp_arb, :io_in_2_bits_uop_debug_pc]
  port :_mmios_0_io_resp_bits_uop_iq_type => [:resp_arb, :io_in_2_bits_uop_iq_type]
  port :_mmios_0_io_resp_bits_uop_fu_code => [:resp_arb, :io_in_2_bits_uop_fu_code]
  port :_mmios_0_io_resp_bits_uop_ctrl_br_type => [:resp_arb, :io_in_2_bits_uop_ctrl_br_type]
  port :_mmios_0_io_resp_bits_uop_ctrl_op1_sel => [:resp_arb, :io_in_2_bits_uop_ctrl_op1_sel]
  port :_mmios_0_io_resp_bits_uop_ctrl_op2_sel => [:resp_arb, :io_in_2_bits_uop_ctrl_op2_sel]
  port :_mmios_0_io_resp_bits_uop_ctrl_imm_sel => [:resp_arb, :io_in_2_bits_uop_ctrl_imm_sel]
  port :_mmios_0_io_resp_bits_uop_ctrl_op_fcn => [:resp_arb, :io_in_2_bits_uop_ctrl_op_fcn]
  port :_mmios_0_io_resp_bits_uop_ctrl_fcn_dw => [:resp_arb, :io_in_2_bits_uop_ctrl_fcn_dw]
  port :_mmios_0_io_resp_bits_uop_ctrl_csr_cmd => [:resp_arb, :io_in_2_bits_uop_ctrl_csr_cmd]
  port :_mmios_0_io_resp_bits_uop_ctrl_is_load => [:resp_arb, :io_in_2_bits_uop_ctrl_is_load]
  port :_mmios_0_io_resp_bits_uop_ctrl_is_sta => [:resp_arb, :io_in_2_bits_uop_ctrl_is_sta]
  port :_mmios_0_io_resp_bits_uop_ctrl_is_std => [:resp_arb, :io_in_2_bits_uop_ctrl_is_std]
  port :_mmios_0_io_resp_bits_uop_iw_state => [:resp_arb, :io_in_2_bits_uop_iw_state]
  port :_mmios_0_io_resp_bits_uop_iw_p1_poisoned => [:resp_arb, :io_in_2_bits_uop_iw_p1_poisoned]
  port :_mmios_0_io_resp_bits_uop_iw_p2_poisoned => [:resp_arb, :io_in_2_bits_uop_iw_p2_poisoned]
  port :_mmios_0_io_resp_bits_uop_is_br => [:resp_arb, :io_in_2_bits_uop_is_br]
  port :_mmios_0_io_resp_bits_uop_is_jalr => [:resp_arb, :io_in_2_bits_uop_is_jalr]
  port :_mmios_0_io_resp_bits_uop_is_jal => [:resp_arb, :io_in_2_bits_uop_is_jal]
  port :_mmios_0_io_resp_bits_uop_is_sfb => [:resp_arb, :io_in_2_bits_uop_is_sfb]
  port :_mmios_0_io_resp_bits_uop_br_mask => [:resp_arb, :io_in_2_bits_uop_br_mask]
  port :_mmios_0_io_resp_bits_uop_br_tag => [:resp_arb, :io_in_2_bits_uop_br_tag]
  port :_mmios_0_io_resp_bits_uop_ftq_idx => [:resp_arb, :io_in_2_bits_uop_ftq_idx]
  port :_mmios_0_io_resp_bits_uop_edge_inst => [:resp_arb, :io_in_2_bits_uop_edge_inst]
  port :_mmios_0_io_resp_bits_uop_pc_lob => [:resp_arb, :io_in_2_bits_uop_pc_lob]
  port :_mmios_0_io_resp_bits_uop_taken => [:resp_arb, :io_in_2_bits_uop_taken]
  port :_mmios_0_io_resp_bits_uop_imm_packed => [:resp_arb, :io_in_2_bits_uop_imm_packed]
  port :_mmios_0_io_resp_bits_uop_csr_addr => [:resp_arb, :io_in_2_bits_uop_csr_addr]
  port :_mmios_0_io_resp_bits_uop_rob_idx => [:resp_arb, :io_in_2_bits_uop_rob_idx]
  port :_mmios_0_io_resp_bits_uop_ldq_idx => [:resp_arb, :io_in_2_bits_uop_ldq_idx]
  port :_mmios_0_io_resp_bits_uop_stq_idx => [:resp_arb, :io_in_2_bits_uop_stq_idx]
  port :_mmios_0_io_resp_bits_uop_rxq_idx => [:resp_arb, :io_in_2_bits_uop_rxq_idx]
  port :_mmios_0_io_resp_bits_uop_pdst => [:resp_arb, :io_in_2_bits_uop_pdst]
  port :_mmios_0_io_resp_bits_uop_prs1 => [:resp_arb, :io_in_2_bits_uop_prs1]
  port :_mmios_0_io_resp_bits_uop_prs2 => [:resp_arb, :io_in_2_bits_uop_prs2]
  port :_mmios_0_io_resp_bits_uop_prs3 => [:resp_arb, :io_in_2_bits_uop_prs3]
  port :_mmios_0_io_resp_bits_uop_ppred => [:resp_arb, :io_in_2_bits_uop_ppred]
  port :_mmios_0_io_resp_bits_uop_prs1_busy => [:resp_arb, :io_in_2_bits_uop_prs1_busy]
  port :_mmios_0_io_resp_bits_uop_prs2_busy => [:resp_arb, :io_in_2_bits_uop_prs2_busy]
  port :_mmios_0_io_resp_bits_uop_prs3_busy => [:resp_arb, :io_in_2_bits_uop_prs3_busy]
  port :_mmios_0_io_resp_bits_uop_ppred_busy => [:resp_arb, :io_in_2_bits_uop_ppred_busy]
  port :_mmios_0_io_resp_bits_uop_stale_pdst => [:resp_arb, :io_in_2_bits_uop_stale_pdst]
  port :_mmios_0_io_resp_bits_uop_exception => [:resp_arb, :io_in_2_bits_uop_exception]
  port :_mmios_0_io_resp_bits_uop_exc_cause => [:resp_arb, :io_in_2_bits_uop_exc_cause]
  port :_mmios_0_io_resp_bits_uop_bypassable => [:resp_arb, :io_in_2_bits_uop_bypassable]
  port :_mmios_0_io_resp_bits_uop_mem_cmd => [:resp_arb, :io_in_2_bits_uop_mem_cmd]
  port :_mmios_0_io_resp_bits_uop_mem_size => [:resp_arb, :io_in_2_bits_uop_mem_size]
  port :_mmios_0_io_resp_bits_uop_mem_signed => [:resp_arb, :io_in_2_bits_uop_mem_signed]
  port :_mmios_0_io_resp_bits_uop_is_fence => [:resp_arb, :io_in_2_bits_uop_is_fence]
  port :_mmios_0_io_resp_bits_uop_is_fencei => [:resp_arb, :io_in_2_bits_uop_is_fencei]
  port :_mmios_0_io_resp_bits_uop_is_amo => [:resp_arb, :io_in_2_bits_uop_is_amo]
  port :_mmios_0_io_resp_bits_uop_uses_ldq => [:resp_arb, :io_in_2_bits_uop_uses_ldq]
  port :_mmios_0_io_resp_bits_uop_uses_stq => [:resp_arb, :io_in_2_bits_uop_uses_stq]
  port :_mmios_0_io_resp_bits_uop_is_sys_pc2epc => [:resp_arb, :io_in_2_bits_uop_is_sys_pc2epc]
  port :_mmios_0_io_resp_bits_uop_is_unique => [:resp_arb, :io_in_2_bits_uop_is_unique]
  port :_mmios_0_io_resp_bits_uop_flush_on_commit => [:resp_arb, :io_in_2_bits_uop_flush_on_commit]
  port :_mmios_0_io_resp_bits_uop_ldst_is_rs1 => [:resp_arb, :io_in_2_bits_uop_ldst_is_rs1]
  port :_mmios_0_io_resp_bits_uop_ldst => [:resp_arb, :io_in_2_bits_uop_ldst]
  port :_mmios_0_io_resp_bits_uop_lrs1 => [:resp_arb, :io_in_2_bits_uop_lrs1]
  port :_mmios_0_io_resp_bits_uop_lrs2 => [:resp_arb, :io_in_2_bits_uop_lrs2]
  port :_mmios_0_io_resp_bits_uop_lrs3 => [:resp_arb, :io_in_2_bits_uop_lrs3]
  port :_mmios_0_io_resp_bits_uop_ldst_val => [:resp_arb, :io_in_2_bits_uop_ldst_val]
  port :_mmios_0_io_resp_bits_uop_dst_rtype => [:resp_arb, :io_in_2_bits_uop_dst_rtype]
  port :_mmios_0_io_resp_bits_uop_lrs1_rtype => [:resp_arb, :io_in_2_bits_uop_lrs1_rtype]
  port :_mmios_0_io_resp_bits_uop_lrs2_rtype => [:resp_arb, :io_in_2_bits_uop_lrs2_rtype]
  port :_mmios_0_io_resp_bits_uop_frs3_en => [:resp_arb, :io_in_2_bits_uop_frs3_en]
  port :_mmios_0_io_resp_bits_uop_fp_val => [:resp_arb, :io_in_2_bits_uop_fp_val]
  port :_mmios_0_io_resp_bits_uop_fp_single => [:resp_arb, :io_in_2_bits_uop_fp_single]
  port :_mmios_0_io_resp_bits_uop_xcpt_pf_if => [:resp_arb, :io_in_2_bits_uop_xcpt_pf_if]
  port :_mmios_0_io_resp_bits_uop_xcpt_ae_if => [:resp_arb, :io_in_2_bits_uop_xcpt_ae_if]
  port :_mmios_0_io_resp_bits_uop_xcpt_ma_if => [:resp_arb, :io_in_2_bits_uop_xcpt_ma_if]
  port :_mmios_0_io_resp_bits_uop_bp_debug_if => [:resp_arb, :io_in_2_bits_uop_bp_debug_if]
  port :_mmios_0_io_resp_bits_uop_bp_xcpt_if => [:resp_arb, :io_in_2_bits_uop_bp_xcpt_if]
  port :_mmios_0_io_resp_bits_uop_debug_fsrc => [:resp_arb, :io_in_2_bits_uop_debug_fsrc]
  port :_mmios_0_io_resp_bits_uop_debug_tsrc => [:resp_arb, :io_in_2_bits_uop_debug_tsrc]
  port :_mmios_0_io_resp_bits_data => [:resp_arb, :io_in_2_bits_data]
  port :_mmios_0_io_resp_bits_is_hella => [:resp_arb, :io_in_2_bits_is_hella]
  port :_respq_io_enq_ready => [:resp_arb, :io_out_ready]
  port [:resp_arb, :io_out_valid] => :_resp_arb_io_out_valid
  port [:resp_arb, :io_out_bits_uop_uopc] => :_resp_arb_io_out_bits_uop_uopc
  port [:resp_arb, :io_out_bits_uop_inst] => :_resp_arb_io_out_bits_uop_inst
  port [:resp_arb, :io_out_bits_uop_debug_inst] => :_resp_arb_io_out_bits_uop_debug_inst
  port [:resp_arb, :io_out_bits_uop_is_rvc] => :_resp_arb_io_out_bits_uop_is_rvc
  port [:resp_arb, :io_out_bits_uop_debug_pc] => :_resp_arb_io_out_bits_uop_debug_pc
  port [:resp_arb, :io_out_bits_uop_iq_type] => :_resp_arb_io_out_bits_uop_iq_type
  port [:resp_arb, :io_out_bits_uop_fu_code] => :_resp_arb_io_out_bits_uop_fu_code
  port [:resp_arb, :io_out_bits_uop_ctrl_br_type] => :_resp_arb_io_out_bits_uop_ctrl_br_type
  port [:resp_arb, :io_out_bits_uop_ctrl_op1_sel] => :_resp_arb_io_out_bits_uop_ctrl_op1_sel
  port [:resp_arb, :io_out_bits_uop_ctrl_op2_sel] => :_resp_arb_io_out_bits_uop_ctrl_op2_sel
  port [:resp_arb, :io_out_bits_uop_ctrl_imm_sel] => :_resp_arb_io_out_bits_uop_ctrl_imm_sel
  port [:resp_arb, :io_out_bits_uop_ctrl_op_fcn] => :_resp_arb_io_out_bits_uop_ctrl_op_fcn
  port [:resp_arb, :io_out_bits_uop_ctrl_fcn_dw] => :_resp_arb_io_out_bits_uop_ctrl_fcn_dw
  port [:resp_arb, :io_out_bits_uop_ctrl_csr_cmd] => :_resp_arb_io_out_bits_uop_ctrl_csr_cmd
  port [:resp_arb, :io_out_bits_uop_ctrl_is_load] => :_resp_arb_io_out_bits_uop_ctrl_is_load
  port [:resp_arb, :io_out_bits_uop_ctrl_is_sta] => :_resp_arb_io_out_bits_uop_ctrl_is_sta
  port [:resp_arb, :io_out_bits_uop_ctrl_is_std] => :_resp_arb_io_out_bits_uop_ctrl_is_std
  port [:resp_arb, :io_out_bits_uop_iw_state] => :_resp_arb_io_out_bits_uop_iw_state
  port [:resp_arb, :io_out_bits_uop_iw_p1_poisoned] => :_resp_arb_io_out_bits_uop_iw_p1_poisoned
  port [:resp_arb, :io_out_bits_uop_iw_p2_poisoned] => :_resp_arb_io_out_bits_uop_iw_p2_poisoned
  port [:resp_arb, :io_out_bits_uop_is_br] => :_resp_arb_io_out_bits_uop_is_br
  port [:resp_arb, :io_out_bits_uop_is_jalr] => :_resp_arb_io_out_bits_uop_is_jalr
  port [:resp_arb, :io_out_bits_uop_is_jal] => :_resp_arb_io_out_bits_uop_is_jal
  port [:resp_arb, :io_out_bits_uop_is_sfb] => :_resp_arb_io_out_bits_uop_is_sfb
  port [:resp_arb, :io_out_bits_uop_br_mask] => :_resp_arb_io_out_bits_uop_br_mask
  port [:resp_arb, :io_out_bits_uop_br_tag] => :_resp_arb_io_out_bits_uop_br_tag
  port [:resp_arb, :io_out_bits_uop_ftq_idx] => :_resp_arb_io_out_bits_uop_ftq_idx
  port [:resp_arb, :io_out_bits_uop_edge_inst] => :_resp_arb_io_out_bits_uop_edge_inst
  port [:resp_arb, :io_out_bits_uop_pc_lob] => :_resp_arb_io_out_bits_uop_pc_lob
  port [:resp_arb, :io_out_bits_uop_taken] => :_resp_arb_io_out_bits_uop_taken
  port [:resp_arb, :io_out_bits_uop_imm_packed] => :_resp_arb_io_out_bits_uop_imm_packed
  port [:resp_arb, :io_out_bits_uop_csr_addr] => :_resp_arb_io_out_bits_uop_csr_addr
  port [:resp_arb, :io_out_bits_uop_rob_idx] => :_resp_arb_io_out_bits_uop_rob_idx
  port [:resp_arb, :io_out_bits_uop_ldq_idx] => :_resp_arb_io_out_bits_uop_ldq_idx
  port [:resp_arb, :io_out_bits_uop_stq_idx] => :_resp_arb_io_out_bits_uop_stq_idx
  port [:resp_arb, :io_out_bits_uop_rxq_idx] => :_resp_arb_io_out_bits_uop_rxq_idx
  port [:resp_arb, :io_out_bits_uop_pdst] => :_resp_arb_io_out_bits_uop_pdst
  port [:resp_arb, :io_out_bits_uop_prs1] => :_resp_arb_io_out_bits_uop_prs1
  port [:resp_arb, :io_out_bits_uop_prs2] => :_resp_arb_io_out_bits_uop_prs2
  port [:resp_arb, :io_out_bits_uop_prs3] => :_resp_arb_io_out_bits_uop_prs3
  port [:resp_arb, :io_out_bits_uop_ppred] => :_resp_arb_io_out_bits_uop_ppred
  port [:resp_arb, :io_out_bits_uop_prs1_busy] => :_resp_arb_io_out_bits_uop_prs1_busy
  port [:resp_arb, :io_out_bits_uop_prs2_busy] => :_resp_arb_io_out_bits_uop_prs2_busy
  port [:resp_arb, :io_out_bits_uop_prs3_busy] => :_resp_arb_io_out_bits_uop_prs3_busy
  port [:resp_arb, :io_out_bits_uop_ppred_busy] => :_resp_arb_io_out_bits_uop_ppred_busy
  port [:resp_arb, :io_out_bits_uop_stale_pdst] => :_resp_arb_io_out_bits_uop_stale_pdst
  port [:resp_arb, :io_out_bits_uop_exception] => :_resp_arb_io_out_bits_uop_exception
  port [:resp_arb, :io_out_bits_uop_exc_cause] => :_resp_arb_io_out_bits_uop_exc_cause
  port [:resp_arb, :io_out_bits_uop_bypassable] => :_resp_arb_io_out_bits_uop_bypassable
  port [:resp_arb, :io_out_bits_uop_mem_cmd] => :_resp_arb_io_out_bits_uop_mem_cmd
  port [:resp_arb, :io_out_bits_uop_mem_size] => :_resp_arb_io_out_bits_uop_mem_size
  port [:resp_arb, :io_out_bits_uop_mem_signed] => :_resp_arb_io_out_bits_uop_mem_signed
  port [:resp_arb, :io_out_bits_uop_is_fence] => :_resp_arb_io_out_bits_uop_is_fence
  port [:resp_arb, :io_out_bits_uop_is_fencei] => :_resp_arb_io_out_bits_uop_is_fencei
  port [:resp_arb, :io_out_bits_uop_is_amo] => :_resp_arb_io_out_bits_uop_is_amo
  port [:resp_arb, :io_out_bits_uop_uses_ldq] => :_resp_arb_io_out_bits_uop_uses_ldq
  port [:resp_arb, :io_out_bits_uop_uses_stq] => :_resp_arb_io_out_bits_uop_uses_stq
  port [:resp_arb, :io_out_bits_uop_is_sys_pc2epc] => :_resp_arb_io_out_bits_uop_is_sys_pc2epc
  port [:resp_arb, :io_out_bits_uop_is_unique] => :_resp_arb_io_out_bits_uop_is_unique
  port [:resp_arb, :io_out_bits_uop_flush_on_commit] => :_resp_arb_io_out_bits_uop_flush_on_commit
  port [:resp_arb, :io_out_bits_uop_ldst_is_rs1] => :_resp_arb_io_out_bits_uop_ldst_is_rs1
  port [:resp_arb, :io_out_bits_uop_ldst] => :_resp_arb_io_out_bits_uop_ldst
  port [:resp_arb, :io_out_bits_uop_lrs1] => :_resp_arb_io_out_bits_uop_lrs1
  port [:resp_arb, :io_out_bits_uop_lrs2] => :_resp_arb_io_out_bits_uop_lrs2
  port [:resp_arb, :io_out_bits_uop_lrs3] => :_resp_arb_io_out_bits_uop_lrs3
  port [:resp_arb, :io_out_bits_uop_ldst_val] => :_resp_arb_io_out_bits_uop_ldst_val
  port [:resp_arb, :io_out_bits_uop_dst_rtype] => :_resp_arb_io_out_bits_uop_dst_rtype
  port [:resp_arb, :io_out_bits_uop_lrs1_rtype] => :_resp_arb_io_out_bits_uop_lrs1_rtype
  port [:resp_arb, :io_out_bits_uop_lrs2_rtype] => :_resp_arb_io_out_bits_uop_lrs2_rtype
  port [:resp_arb, :io_out_bits_uop_frs3_en] => :_resp_arb_io_out_bits_uop_frs3_en
  port [:resp_arb, :io_out_bits_uop_fp_val] => :_resp_arb_io_out_bits_uop_fp_val
  port [:resp_arb, :io_out_bits_uop_fp_single] => :_resp_arb_io_out_bits_uop_fp_single
  port [:resp_arb, :io_out_bits_uop_xcpt_pf_if] => :_resp_arb_io_out_bits_uop_xcpt_pf_if
  port [:resp_arb, :io_out_bits_uop_xcpt_ae_if] => :_resp_arb_io_out_bits_uop_xcpt_ae_if
  port [:resp_arb, :io_out_bits_uop_xcpt_ma_if] => :_resp_arb_io_out_bits_uop_xcpt_ma_if
  port [:resp_arb, :io_out_bits_uop_bp_debug_if] => :_resp_arb_io_out_bits_uop_bp_debug_if
  port [:resp_arb, :io_out_bits_uop_bp_xcpt_if] => :_resp_arb_io_out_bits_uop_bp_xcpt_if
  port [:resp_arb, :io_out_bits_uop_debug_fsrc] => :_resp_arb_io_out_bits_uop_debug_fsrc
  port [:resp_arb, :io_out_bits_uop_debug_tsrc] => :_resp_arb_io_out_bits_uop_debug_tsrc
  port [:resp_arb, :io_out_bits_data] => :_resp_arb_io_out_bits_data
  port [:resp_arb, :io_out_bits_is_hella] => :_resp_arb_io_out_bits_is_hella

  instance :refill_arb, Arbiter2L1dataWriteReq
  port [:refill_arb, :io_in_0_ready] => :_refill_arb_io_in_0_ready
  port :_mshrs_0_io_refill_valid => [:refill_arb, :io_in_0_valid]
  port :_mshrs_0_io_refill_bits_way_en => [:refill_arb, :io_in_0_bits_way_en]
  port :_mshrs_0_io_refill_bits_addr => [:refill_arb, :io_in_0_bits_addr]
  port :_mshrs_0_io_refill_bits_data => [:refill_arb, :io_in_0_bits_data]
  port [:refill_arb, :io_in_1_ready] => :_refill_arb_io_in_1_ready
  port :_mshrs_1_io_refill_valid => [:refill_arb, :io_in_1_valid]
  port :_mshrs_1_io_refill_bits_way_en => [:refill_arb, :io_in_1_bits_way_en]
  port :_mshrs_1_io_refill_bits_addr => [:refill_arb, :io_in_1_bits_addr]
  port :_mshrs_1_io_refill_bits_data => [:refill_arb, :io_in_1_bits_data]
  port :io_refill_ready => [:refill_arb, :io_out_ready]
  port [:refill_arb, :io_out_valid] => :io_refill_valid
  port [:refill_arb, :io_out_bits_way_en] => :io_refill_bits_way_en
  port [:refill_arb, :io_out_bits_addr] => :io_refill_bits_addr
  port [:refill_arb, :io_out_bits_data] => :io_refill_bits_data

  instance :mshrs_0, BoomMshr
  port :clock => [:mshrs_0, :clock]
  port :reset => [:mshrs_0, :reset]
  port :mshrs_0_io_id => [:mshrs_0, :io_id]
  port :mshrs_0_io_req_pri_val => [:mshrs_0, :io_req_pri_val]
  port [:mshrs_0, :io_req_pri_rdy] => :_mshrs_0_io_req_pri_rdy
  port :mshrs_0_io_req_sec_val => [:mshrs_0, :io_req_sec_val]
  port [:mshrs_0, :io_req_sec_rdy] => :_mshrs_0_io_req_sec_rdy
  port :mshrs_0_io_clear_prefetch => [:mshrs_0, :io_clear_prefetch]
  port :io_brupdate_b1_resolve_mask => [:mshrs_0, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:mshrs_0, :io_brupdate_b1_mispredict_mask]
  port :io_exception => [:mshrs_0, :io_exception]
  port :io_req_0_bits_uop_uopc => [:mshrs_0, :io_req_uop_uopc]
  port :io_req_0_bits_uop_inst => [:mshrs_0, :io_req_uop_inst]
  port :io_req_0_bits_uop_debug_inst => [:mshrs_0, :io_req_uop_debug_inst]
  port :io_req_0_bits_uop_is_rvc => [:mshrs_0, :io_req_uop_is_rvc]
  port :io_req_0_bits_uop_debug_pc => [:mshrs_0, :io_req_uop_debug_pc]
  port :io_req_0_bits_uop_iq_type => [:mshrs_0, :io_req_uop_iq_type]
  port :io_req_0_bits_uop_fu_code => [:mshrs_0, :io_req_uop_fu_code]
  port :io_req_0_bits_uop_ctrl_br_type => [:mshrs_0, :io_req_uop_ctrl_br_type]
  port :io_req_0_bits_uop_ctrl_op1_sel => [:mshrs_0, :io_req_uop_ctrl_op1_sel]
  port :io_req_0_bits_uop_ctrl_op2_sel => [:mshrs_0, :io_req_uop_ctrl_op2_sel]
  port :io_req_0_bits_uop_ctrl_imm_sel => [:mshrs_0, :io_req_uop_ctrl_imm_sel]
  port :io_req_0_bits_uop_ctrl_op_fcn => [:mshrs_0, :io_req_uop_ctrl_op_fcn]
  port :io_req_0_bits_uop_ctrl_fcn_dw => [:mshrs_0, :io_req_uop_ctrl_fcn_dw]
  port :io_req_0_bits_uop_ctrl_csr_cmd => [:mshrs_0, :io_req_uop_ctrl_csr_cmd]
  port :io_req_0_bits_uop_ctrl_is_load => [:mshrs_0, :io_req_uop_ctrl_is_load]
  port :io_req_0_bits_uop_ctrl_is_sta => [:mshrs_0, :io_req_uop_ctrl_is_sta]
  port :io_req_0_bits_uop_ctrl_is_std => [:mshrs_0, :io_req_uop_ctrl_is_std]
  port :io_req_0_bits_uop_iw_state => [:mshrs_0, :io_req_uop_iw_state]
  port :io_req_0_bits_uop_iw_p1_poisoned => [:mshrs_0, :io_req_uop_iw_p1_poisoned]
  port :io_req_0_bits_uop_iw_p2_poisoned => [:mshrs_0, :io_req_uop_iw_p2_poisoned]
  port :io_req_0_bits_uop_is_br => [:mshrs_0, :io_req_uop_is_br]
  port :io_req_0_bits_uop_is_jalr => [:mshrs_0, :io_req_uop_is_jalr]
  port :io_req_0_bits_uop_is_jal => [:mshrs_0, :io_req_uop_is_jal]
  port :io_req_0_bits_uop_is_sfb => [:mshrs_0, :io_req_uop_is_sfb]
  port :io_req_0_bits_uop_br_mask => [:mshrs_0, :io_req_uop_br_mask]
  port :io_req_0_bits_uop_br_tag => [:mshrs_0, :io_req_uop_br_tag]
  port :io_req_0_bits_uop_ftq_idx => [:mshrs_0, :io_req_uop_ftq_idx]
  port :io_req_0_bits_uop_edge_inst => [:mshrs_0, :io_req_uop_edge_inst]
  port :io_req_0_bits_uop_pc_lob => [:mshrs_0, :io_req_uop_pc_lob]
  port :io_req_0_bits_uop_taken => [:mshrs_0, :io_req_uop_taken]
  port :io_req_0_bits_uop_imm_packed => [:mshrs_0, :io_req_uop_imm_packed]
  port :io_req_0_bits_uop_csr_addr => [:mshrs_0, :io_req_uop_csr_addr]
  port :io_req_0_bits_uop_rob_idx => [:mshrs_0, :io_req_uop_rob_idx]
  port :io_req_0_bits_uop_ldq_idx => [:mshrs_0, :io_req_uop_ldq_idx]
  port :io_req_0_bits_uop_stq_idx => [:mshrs_0, :io_req_uop_stq_idx]
  port :io_req_0_bits_uop_rxq_idx => [:mshrs_0, :io_req_uop_rxq_idx]
  port :io_req_0_bits_uop_pdst => [:mshrs_0, :io_req_uop_pdst]
  port :io_req_0_bits_uop_prs1 => [:mshrs_0, :io_req_uop_prs1]
  port :io_req_0_bits_uop_prs2 => [:mshrs_0, :io_req_uop_prs2]
  port :io_req_0_bits_uop_prs3 => [:mshrs_0, :io_req_uop_prs3]
  port :io_req_0_bits_uop_ppred => [:mshrs_0, :io_req_uop_ppred]
  port :io_req_0_bits_uop_prs1_busy => [:mshrs_0, :io_req_uop_prs1_busy]
  port :io_req_0_bits_uop_prs2_busy => [:mshrs_0, :io_req_uop_prs2_busy]
  port :io_req_0_bits_uop_prs3_busy => [:mshrs_0, :io_req_uop_prs3_busy]
  port :io_req_0_bits_uop_ppred_busy => [:mshrs_0, :io_req_uop_ppred_busy]
  port :io_req_0_bits_uop_stale_pdst => [:mshrs_0, :io_req_uop_stale_pdst]
  port :io_req_0_bits_uop_exception => [:mshrs_0, :io_req_uop_exception]
  port :io_req_0_bits_uop_exc_cause => [:mshrs_0, :io_req_uop_exc_cause]
  port :io_req_0_bits_uop_bypassable => [:mshrs_0, :io_req_uop_bypassable]
  port :io_req_0_bits_uop_mem_cmd => [:mshrs_0, :io_req_uop_mem_cmd]
  port :io_req_0_bits_uop_mem_size => [:mshrs_0, :io_req_uop_mem_size]
  port :io_req_0_bits_uop_mem_signed => [:mshrs_0, :io_req_uop_mem_signed]
  port :io_req_0_bits_uop_is_fence => [:mshrs_0, :io_req_uop_is_fence]
  port :io_req_0_bits_uop_is_fencei => [:mshrs_0, :io_req_uop_is_fencei]
  port :io_req_0_bits_uop_is_amo => [:mshrs_0, :io_req_uop_is_amo]
  port :io_req_0_bits_uop_uses_ldq => [:mshrs_0, :io_req_uop_uses_ldq]
  port :io_req_0_bits_uop_uses_stq => [:mshrs_0, :io_req_uop_uses_stq]
  port :io_req_0_bits_uop_is_sys_pc2epc => [:mshrs_0, :io_req_uop_is_sys_pc2epc]
  port :io_req_0_bits_uop_is_unique => [:mshrs_0, :io_req_uop_is_unique]
  port :io_req_0_bits_uop_flush_on_commit => [:mshrs_0, :io_req_uop_flush_on_commit]
  port :io_req_0_bits_uop_ldst_is_rs1 => [:mshrs_0, :io_req_uop_ldst_is_rs1]
  port :io_req_0_bits_uop_ldst => [:mshrs_0, :io_req_uop_ldst]
  port :io_req_0_bits_uop_lrs1 => [:mshrs_0, :io_req_uop_lrs1]
  port :io_req_0_bits_uop_lrs2 => [:mshrs_0, :io_req_uop_lrs2]
  port :io_req_0_bits_uop_lrs3 => [:mshrs_0, :io_req_uop_lrs3]
  port :io_req_0_bits_uop_ldst_val => [:mshrs_0, :io_req_uop_ldst_val]
  port :io_req_0_bits_uop_dst_rtype => [:mshrs_0, :io_req_uop_dst_rtype]
  port :io_req_0_bits_uop_lrs1_rtype => [:mshrs_0, :io_req_uop_lrs1_rtype]
  port :io_req_0_bits_uop_lrs2_rtype => [:mshrs_0, :io_req_uop_lrs2_rtype]
  port :io_req_0_bits_uop_frs3_en => [:mshrs_0, :io_req_uop_frs3_en]
  port :io_req_0_bits_uop_fp_val => [:mshrs_0, :io_req_uop_fp_val]
  port :io_req_0_bits_uop_fp_single => [:mshrs_0, :io_req_uop_fp_single]
  port :io_req_0_bits_uop_xcpt_pf_if => [:mshrs_0, :io_req_uop_xcpt_pf_if]
  port :io_req_0_bits_uop_xcpt_ae_if => [:mshrs_0, :io_req_uop_xcpt_ae_if]
  port :io_req_0_bits_uop_xcpt_ma_if => [:mshrs_0, :io_req_uop_xcpt_ma_if]
  port :io_req_0_bits_uop_bp_debug_if => [:mshrs_0, :io_req_uop_bp_debug_if]
  port :io_req_0_bits_uop_bp_xcpt_if => [:mshrs_0, :io_req_uop_bp_xcpt_if]
  port :io_req_0_bits_uop_debug_fsrc => [:mshrs_0, :io_req_uop_debug_fsrc]
  port :io_req_0_bits_uop_debug_tsrc => [:mshrs_0, :io_req_uop_debug_tsrc]
  port :io_req_0_bits_addr => [:mshrs_0, :io_req_addr]
  port :io_req_0_bits_data => [:mshrs_0, :io_req_data]
  port :io_req_0_bits_is_hella => [:mshrs_0, :io_req_is_hella]
  port :io_req_0_bits_tag_match => [:mshrs_0, :io_req_tag_match]
  port :io_req_0_bits_old_meta_coh_state => [:mshrs_0, :io_req_old_meta_coh_state]
  port :io_req_0_bits_old_meta_tag => [:mshrs_0, :io_req_old_meta_tag]
  port :io_req_0_bits_way_en => [:mshrs_0, :io_req_way_en]
  port :sdq_alloc_id => [:mshrs_0, :io_req_sdq_id]
  port :io_req_is_probe_0 => [:mshrs_0, :io_req_is_probe]
  port [:mshrs_0, :io_idx_valid] => :_mshrs_0_io_idx_valid
  port [:mshrs_0, :io_idx_bits] => :_mshrs_0_io_idx_bits
  port [:mshrs_0, :io_way_valid] => :_mshrs_0_io_way_valid
  port [:mshrs_0, :io_way_bits] => :_mshrs_0_io_way_bits
  port [:mshrs_0, :io_tag_valid] => :_mshrs_0_io_tag_valid
  port [:mshrs_0, :io_tag_bits] => :_mshrs_0_io_tag_bits
  port :mshrs_0_io_mem_acquire_ready => [:mshrs_0, :io_mem_acquire_ready]
  port [:mshrs_0, :io_mem_acquire_valid] => :_mshrs_0_io_mem_acquire_valid
  port [:mshrs_0, :io_mem_acquire_bits_param] => :_mshrs_0_io_mem_acquire_bits_param
  port [:mshrs_0, :io_mem_acquire_bits_source] => :_mshrs_0_io_mem_acquire_bits_source
  port [:mshrs_0, :io_mem_acquire_bits_address] => :_mshrs_0_io_mem_acquire_bits_address
  port [:mshrs_0, :io_mem_grant_ready] => :_mshrs_0_io_mem_grant_ready
  port :mshrs_0_io_mem_grant_valid => [:mshrs_0, :io_mem_grant_valid]
  port :io_mem_grant_bits_opcode => [:mshrs_0, :io_mem_grant_bits_opcode]
  port :io_mem_grant_bits_param => [:mshrs_0, :io_mem_grant_bits_param]
  port :io_mem_grant_bits_size => [:mshrs_0, :io_mem_grant_bits_size]
  port :io_mem_grant_bits_sink => [:mshrs_0, :io_mem_grant_bits_sink]
  port :io_mem_grant_bits_data => [:mshrs_0, :io_mem_grant_bits_data]
  port :mshrs_0_io_mem_finish_ready => [:mshrs_0, :io_mem_finish_ready]
  port [:mshrs_0, :io_mem_finish_valid] => :_mshrs_0_io_mem_finish_valid
  port [:mshrs_0, :io_mem_finish_bits_sink] => :_mshrs_0_io_mem_finish_bits_sink
  port :io_prober_state_valid => [:mshrs_0, :io_prober_state_valid]
  port :io_prober_state_bits => [:mshrs_0, :io_prober_state_bits]
  port :_refill_arb_io_in_0_ready => [:mshrs_0, :io_refill_ready]
  port [:mshrs_0, :io_refill_valid] => :_mshrs_0_io_refill_valid
  port [:mshrs_0, :io_refill_bits_way_en] => :_mshrs_0_io_refill_bits_way_en
  port [:mshrs_0, :io_refill_bits_addr] => :_mshrs_0_io_refill_bits_addr
  port [:mshrs_0, :io_refill_bits_data] => :_mshrs_0_io_refill_bits_data
  port :_meta_write_arb_io_in_0_ready => [:mshrs_0, :io_meta_write_ready]
  port [:mshrs_0, :io_meta_write_valid] => :_mshrs_0_io_meta_write_valid
  port [:mshrs_0, :io_meta_write_bits_idx] => :_mshrs_0_io_meta_write_bits_idx
  port [:mshrs_0, :io_meta_write_bits_way_en] => :_mshrs_0_io_meta_write_bits_way_en
  port [:mshrs_0, :io_meta_write_bits_data_coh_state] => :_mshrs_0_io_meta_write_bits_data_coh_state
  port [:mshrs_0, :io_meta_write_bits_data_tag] => :_mshrs_0_io_meta_write_bits_data_tag
  port :_meta_read_arb_io_in_0_ready => [:mshrs_0, :io_meta_read_ready]
  port [:mshrs_0, :io_meta_read_valid] => :_mshrs_0_io_meta_read_valid
  port [:mshrs_0, :io_meta_read_bits_idx] => :_mshrs_0_io_meta_read_bits_idx
  port [:mshrs_0, :io_meta_read_bits_way_en] => :_mshrs_0_io_meta_read_bits_way_en
  port [:mshrs_0, :io_meta_read_bits_tag] => :_mshrs_0_io_meta_read_bits_tag
  port :io_meta_resp_valid => [:mshrs_0, :io_meta_resp_valid]
  port :io_meta_resp_bits_coh_state => [:mshrs_0, :io_meta_resp_bits_coh_state]
  port :_wb_req_arb_io_in_0_ready => [:mshrs_0, :io_wb_req_ready]
  port [:mshrs_0, :io_wb_req_valid] => :_mshrs_0_io_wb_req_valid
  port [:mshrs_0, :io_wb_req_bits_tag] => :_mshrs_0_io_wb_req_bits_tag
  port [:mshrs_0, :io_wb_req_bits_idx] => :_mshrs_0_io_wb_req_bits_idx
  port [:mshrs_0, :io_wb_req_bits_param] => :_mshrs_0_io_wb_req_bits_param
  port [:mshrs_0, :io_wb_req_bits_way_en] => :_mshrs_0_io_wb_req_bits_way_en
  port :_lb_read_arb_io_in_0_ready => [:mshrs_0, :io_lb_read_ready]
  port [:mshrs_0, :io_lb_read_valid] => :_mshrs_0_io_lb_read_valid
  port [:mshrs_0, :io_lb_read_bits_id] => :_mshrs_0_io_lb_read_bits_id
  port [:mshrs_0, :io_lb_read_bits_offset] => :_mshrs_0_io_lb_read_bits_offset
  port :lb_read_data => [:mshrs_0, :io_lb_resp]
  port :mshrs_0_io_lb_write_ready => [:mshrs_0, :io_lb_write_ready]
  port [:mshrs_0, :io_lb_write_valid] => :_mshrs_0_io_lb_write_valid
  port [:mshrs_0, :io_lb_write_bits_id] => :_mshrs_0_io_lb_write_bits_id
  port [:mshrs_0, :io_lb_write_bits_offset] => :_mshrs_0_io_lb_write_bits_offset
  port [:mshrs_0, :io_lb_write_bits_data] => :_mshrs_0_io_lb_write_bits_data
  port :_replay_arb_io_in_0_ready => [:mshrs_0, :io_replay_ready]
  port [:mshrs_0, :io_replay_valid] => :_mshrs_0_io_replay_valid
  port [:mshrs_0, :io_replay_bits_uop_uopc] => :_mshrs_0_io_replay_bits_uop_uopc
  port [:mshrs_0, :io_replay_bits_uop_inst] => :_mshrs_0_io_replay_bits_uop_inst
  port [:mshrs_0, :io_replay_bits_uop_debug_inst] => :_mshrs_0_io_replay_bits_uop_debug_inst
  port [:mshrs_0, :io_replay_bits_uop_is_rvc] => :_mshrs_0_io_replay_bits_uop_is_rvc
  port [:mshrs_0, :io_replay_bits_uop_debug_pc] => :_mshrs_0_io_replay_bits_uop_debug_pc
  port [:mshrs_0, :io_replay_bits_uop_iq_type] => :_mshrs_0_io_replay_bits_uop_iq_type
  port [:mshrs_0, :io_replay_bits_uop_fu_code] => :_mshrs_0_io_replay_bits_uop_fu_code
  port [:mshrs_0, :io_replay_bits_uop_ctrl_br_type] => :_mshrs_0_io_replay_bits_uop_ctrl_br_type
  port [:mshrs_0, :io_replay_bits_uop_ctrl_op1_sel] => :_mshrs_0_io_replay_bits_uop_ctrl_op1_sel
  port [:mshrs_0, :io_replay_bits_uop_ctrl_op2_sel] => :_mshrs_0_io_replay_bits_uop_ctrl_op2_sel
  port [:mshrs_0, :io_replay_bits_uop_ctrl_imm_sel] => :_mshrs_0_io_replay_bits_uop_ctrl_imm_sel
  port [:mshrs_0, :io_replay_bits_uop_ctrl_op_fcn] => :_mshrs_0_io_replay_bits_uop_ctrl_op_fcn
  port [:mshrs_0, :io_replay_bits_uop_ctrl_fcn_dw] => :_mshrs_0_io_replay_bits_uop_ctrl_fcn_dw
  port [:mshrs_0, :io_replay_bits_uop_ctrl_csr_cmd] => :_mshrs_0_io_replay_bits_uop_ctrl_csr_cmd
  port [:mshrs_0, :io_replay_bits_uop_ctrl_is_load] => :_mshrs_0_io_replay_bits_uop_ctrl_is_load
  port [:mshrs_0, :io_replay_bits_uop_ctrl_is_sta] => :_mshrs_0_io_replay_bits_uop_ctrl_is_sta
  port [:mshrs_0, :io_replay_bits_uop_ctrl_is_std] => :_mshrs_0_io_replay_bits_uop_ctrl_is_std
  port [:mshrs_0, :io_replay_bits_uop_iw_state] => :_mshrs_0_io_replay_bits_uop_iw_state
  port [:mshrs_0, :io_replay_bits_uop_iw_p1_poisoned] => :_mshrs_0_io_replay_bits_uop_iw_p1_poisoned
  port [:mshrs_0, :io_replay_bits_uop_iw_p2_poisoned] => :_mshrs_0_io_replay_bits_uop_iw_p2_poisoned
  port [:mshrs_0, :io_replay_bits_uop_is_br] => :_mshrs_0_io_replay_bits_uop_is_br
  port [:mshrs_0, :io_replay_bits_uop_is_jalr] => :_mshrs_0_io_replay_bits_uop_is_jalr
  port [:mshrs_0, :io_replay_bits_uop_is_jal] => :_mshrs_0_io_replay_bits_uop_is_jal
  port [:mshrs_0, :io_replay_bits_uop_is_sfb] => :_mshrs_0_io_replay_bits_uop_is_sfb
  port [:mshrs_0, :io_replay_bits_uop_br_mask] => :_mshrs_0_io_replay_bits_uop_br_mask
  port [:mshrs_0, :io_replay_bits_uop_br_tag] => :_mshrs_0_io_replay_bits_uop_br_tag
  port [:mshrs_0, :io_replay_bits_uop_ftq_idx] => :_mshrs_0_io_replay_bits_uop_ftq_idx
  port [:mshrs_0, :io_replay_bits_uop_edge_inst] => :_mshrs_0_io_replay_bits_uop_edge_inst
  port [:mshrs_0, :io_replay_bits_uop_pc_lob] => :_mshrs_0_io_replay_bits_uop_pc_lob
  port [:mshrs_0, :io_replay_bits_uop_taken] => :_mshrs_0_io_replay_bits_uop_taken
  port [:mshrs_0, :io_replay_bits_uop_imm_packed] => :_mshrs_0_io_replay_bits_uop_imm_packed
  port [:mshrs_0, :io_replay_bits_uop_csr_addr] => :_mshrs_0_io_replay_bits_uop_csr_addr
  port [:mshrs_0, :io_replay_bits_uop_rob_idx] => :_mshrs_0_io_replay_bits_uop_rob_idx
  port [:mshrs_0, :io_replay_bits_uop_ldq_idx] => :_mshrs_0_io_replay_bits_uop_ldq_idx
  port [:mshrs_0, :io_replay_bits_uop_stq_idx] => :_mshrs_0_io_replay_bits_uop_stq_idx
  port [:mshrs_0, :io_replay_bits_uop_rxq_idx] => :_mshrs_0_io_replay_bits_uop_rxq_idx
  port [:mshrs_0, :io_replay_bits_uop_pdst] => :_mshrs_0_io_replay_bits_uop_pdst
  port [:mshrs_0, :io_replay_bits_uop_prs1] => :_mshrs_0_io_replay_bits_uop_prs1
  port [:mshrs_0, :io_replay_bits_uop_prs2] => :_mshrs_0_io_replay_bits_uop_prs2
  port [:mshrs_0, :io_replay_bits_uop_prs3] => :_mshrs_0_io_replay_bits_uop_prs3
  port [:mshrs_0, :io_replay_bits_uop_ppred] => :_mshrs_0_io_replay_bits_uop_ppred
  port [:mshrs_0, :io_replay_bits_uop_prs1_busy] => :_mshrs_0_io_replay_bits_uop_prs1_busy
  port [:mshrs_0, :io_replay_bits_uop_prs2_busy] => :_mshrs_0_io_replay_bits_uop_prs2_busy
  port [:mshrs_0, :io_replay_bits_uop_prs3_busy] => :_mshrs_0_io_replay_bits_uop_prs3_busy
  port [:mshrs_0, :io_replay_bits_uop_ppred_busy] => :_mshrs_0_io_replay_bits_uop_ppred_busy
  port [:mshrs_0, :io_replay_bits_uop_stale_pdst] => :_mshrs_0_io_replay_bits_uop_stale_pdst
  port [:mshrs_0, :io_replay_bits_uop_exception] => :_mshrs_0_io_replay_bits_uop_exception
  port [:mshrs_0, :io_replay_bits_uop_exc_cause] => :_mshrs_0_io_replay_bits_uop_exc_cause
  port [:mshrs_0, :io_replay_bits_uop_bypassable] => :_mshrs_0_io_replay_bits_uop_bypassable
  port [:mshrs_0, :io_replay_bits_uop_mem_cmd] => :_mshrs_0_io_replay_bits_uop_mem_cmd
  port [:mshrs_0, :io_replay_bits_uop_mem_size] => :_mshrs_0_io_replay_bits_uop_mem_size
  port [:mshrs_0, :io_replay_bits_uop_mem_signed] => :_mshrs_0_io_replay_bits_uop_mem_signed
  port [:mshrs_0, :io_replay_bits_uop_is_fence] => :_mshrs_0_io_replay_bits_uop_is_fence
  port [:mshrs_0, :io_replay_bits_uop_is_fencei] => :_mshrs_0_io_replay_bits_uop_is_fencei
  port [:mshrs_0, :io_replay_bits_uop_is_amo] => :_mshrs_0_io_replay_bits_uop_is_amo
  port [:mshrs_0, :io_replay_bits_uop_uses_ldq] => :_mshrs_0_io_replay_bits_uop_uses_ldq
  port [:mshrs_0, :io_replay_bits_uop_uses_stq] => :_mshrs_0_io_replay_bits_uop_uses_stq
  port [:mshrs_0, :io_replay_bits_uop_is_sys_pc2epc] => :_mshrs_0_io_replay_bits_uop_is_sys_pc2epc
  port [:mshrs_0, :io_replay_bits_uop_is_unique] => :_mshrs_0_io_replay_bits_uop_is_unique
  port [:mshrs_0, :io_replay_bits_uop_flush_on_commit] => :_mshrs_0_io_replay_bits_uop_flush_on_commit
  port [:mshrs_0, :io_replay_bits_uop_ldst_is_rs1] => :_mshrs_0_io_replay_bits_uop_ldst_is_rs1
  port [:mshrs_0, :io_replay_bits_uop_ldst] => :_mshrs_0_io_replay_bits_uop_ldst
  port [:mshrs_0, :io_replay_bits_uop_lrs1] => :_mshrs_0_io_replay_bits_uop_lrs1
  port [:mshrs_0, :io_replay_bits_uop_lrs2] => :_mshrs_0_io_replay_bits_uop_lrs2
  port [:mshrs_0, :io_replay_bits_uop_lrs3] => :_mshrs_0_io_replay_bits_uop_lrs3
  port [:mshrs_0, :io_replay_bits_uop_ldst_val] => :_mshrs_0_io_replay_bits_uop_ldst_val
  port [:mshrs_0, :io_replay_bits_uop_dst_rtype] => :_mshrs_0_io_replay_bits_uop_dst_rtype
  port [:mshrs_0, :io_replay_bits_uop_lrs1_rtype] => :_mshrs_0_io_replay_bits_uop_lrs1_rtype
  port [:mshrs_0, :io_replay_bits_uop_lrs2_rtype] => :_mshrs_0_io_replay_bits_uop_lrs2_rtype
  port [:mshrs_0, :io_replay_bits_uop_frs3_en] => :_mshrs_0_io_replay_bits_uop_frs3_en
  port [:mshrs_0, :io_replay_bits_uop_fp_val] => :_mshrs_0_io_replay_bits_uop_fp_val
  port [:mshrs_0, :io_replay_bits_uop_fp_single] => :_mshrs_0_io_replay_bits_uop_fp_single
  port [:mshrs_0, :io_replay_bits_uop_xcpt_pf_if] => :_mshrs_0_io_replay_bits_uop_xcpt_pf_if
  port [:mshrs_0, :io_replay_bits_uop_xcpt_ae_if] => :_mshrs_0_io_replay_bits_uop_xcpt_ae_if
  port [:mshrs_0, :io_replay_bits_uop_xcpt_ma_if] => :_mshrs_0_io_replay_bits_uop_xcpt_ma_if
  port [:mshrs_0, :io_replay_bits_uop_bp_debug_if] => :_mshrs_0_io_replay_bits_uop_bp_debug_if
  port [:mshrs_0, :io_replay_bits_uop_bp_xcpt_if] => :_mshrs_0_io_replay_bits_uop_bp_xcpt_if
  port [:mshrs_0, :io_replay_bits_uop_debug_fsrc] => :_mshrs_0_io_replay_bits_uop_debug_fsrc
  port [:mshrs_0, :io_replay_bits_uop_debug_tsrc] => :_mshrs_0_io_replay_bits_uop_debug_tsrc
  port [:mshrs_0, :io_replay_bits_addr] => :_mshrs_0_io_replay_bits_addr
  port [:mshrs_0, :io_replay_bits_is_hella] => :_mshrs_0_io_replay_bits_is_hella
  port [:mshrs_0, :io_replay_bits_way_en] => :_mshrs_0_io_replay_bits_way_en
  port [:mshrs_0, :io_replay_bits_sdq_id] => :_mshrs_0_io_replay_bits_sdq_id
  port :_resp_arb_io_in_0_ready => [:mshrs_0, :io_resp_ready]
  port [:mshrs_0, :io_resp_valid] => :_mshrs_0_io_resp_valid
  port [:mshrs_0, :io_resp_bits_uop_uopc] => :_mshrs_0_io_resp_bits_uop_uopc
  port [:mshrs_0, :io_resp_bits_uop_inst] => :_mshrs_0_io_resp_bits_uop_inst
  port [:mshrs_0, :io_resp_bits_uop_debug_inst] => :_mshrs_0_io_resp_bits_uop_debug_inst
  port [:mshrs_0, :io_resp_bits_uop_is_rvc] => :_mshrs_0_io_resp_bits_uop_is_rvc
  port [:mshrs_0, :io_resp_bits_uop_debug_pc] => :_mshrs_0_io_resp_bits_uop_debug_pc
  port [:mshrs_0, :io_resp_bits_uop_iq_type] => :_mshrs_0_io_resp_bits_uop_iq_type
  port [:mshrs_0, :io_resp_bits_uop_fu_code] => :_mshrs_0_io_resp_bits_uop_fu_code
  port [:mshrs_0, :io_resp_bits_uop_ctrl_br_type] => :_mshrs_0_io_resp_bits_uop_ctrl_br_type
  port [:mshrs_0, :io_resp_bits_uop_ctrl_op1_sel] => :_mshrs_0_io_resp_bits_uop_ctrl_op1_sel
  port [:mshrs_0, :io_resp_bits_uop_ctrl_op2_sel] => :_mshrs_0_io_resp_bits_uop_ctrl_op2_sel
  port [:mshrs_0, :io_resp_bits_uop_ctrl_imm_sel] => :_mshrs_0_io_resp_bits_uop_ctrl_imm_sel
  port [:mshrs_0, :io_resp_bits_uop_ctrl_op_fcn] => :_mshrs_0_io_resp_bits_uop_ctrl_op_fcn
  port [:mshrs_0, :io_resp_bits_uop_ctrl_fcn_dw] => :_mshrs_0_io_resp_bits_uop_ctrl_fcn_dw
  port [:mshrs_0, :io_resp_bits_uop_ctrl_csr_cmd] => :_mshrs_0_io_resp_bits_uop_ctrl_csr_cmd
  port [:mshrs_0, :io_resp_bits_uop_ctrl_is_load] => :_mshrs_0_io_resp_bits_uop_ctrl_is_load
  port [:mshrs_0, :io_resp_bits_uop_ctrl_is_sta] => :_mshrs_0_io_resp_bits_uop_ctrl_is_sta
  port [:mshrs_0, :io_resp_bits_uop_ctrl_is_std] => :_mshrs_0_io_resp_bits_uop_ctrl_is_std
  port [:mshrs_0, :io_resp_bits_uop_iw_state] => :_mshrs_0_io_resp_bits_uop_iw_state
  port [:mshrs_0, :io_resp_bits_uop_iw_p1_poisoned] => :_mshrs_0_io_resp_bits_uop_iw_p1_poisoned
  port [:mshrs_0, :io_resp_bits_uop_iw_p2_poisoned] => :_mshrs_0_io_resp_bits_uop_iw_p2_poisoned
  port [:mshrs_0, :io_resp_bits_uop_is_br] => :_mshrs_0_io_resp_bits_uop_is_br
  port [:mshrs_0, :io_resp_bits_uop_is_jalr] => :_mshrs_0_io_resp_bits_uop_is_jalr
  port [:mshrs_0, :io_resp_bits_uop_is_jal] => :_mshrs_0_io_resp_bits_uop_is_jal
  port [:mshrs_0, :io_resp_bits_uop_is_sfb] => :_mshrs_0_io_resp_bits_uop_is_sfb
  port [:mshrs_0, :io_resp_bits_uop_br_mask] => :_mshrs_0_io_resp_bits_uop_br_mask
  port [:mshrs_0, :io_resp_bits_uop_br_tag] => :_mshrs_0_io_resp_bits_uop_br_tag
  port [:mshrs_0, :io_resp_bits_uop_ftq_idx] => :_mshrs_0_io_resp_bits_uop_ftq_idx
  port [:mshrs_0, :io_resp_bits_uop_edge_inst] => :_mshrs_0_io_resp_bits_uop_edge_inst
  port [:mshrs_0, :io_resp_bits_uop_pc_lob] => :_mshrs_0_io_resp_bits_uop_pc_lob
  port [:mshrs_0, :io_resp_bits_uop_taken] => :_mshrs_0_io_resp_bits_uop_taken
  port [:mshrs_0, :io_resp_bits_uop_imm_packed] => :_mshrs_0_io_resp_bits_uop_imm_packed
  port [:mshrs_0, :io_resp_bits_uop_csr_addr] => :_mshrs_0_io_resp_bits_uop_csr_addr
  port [:mshrs_0, :io_resp_bits_uop_rob_idx] => :_mshrs_0_io_resp_bits_uop_rob_idx
  port [:mshrs_0, :io_resp_bits_uop_ldq_idx] => :_mshrs_0_io_resp_bits_uop_ldq_idx
  port [:mshrs_0, :io_resp_bits_uop_stq_idx] => :_mshrs_0_io_resp_bits_uop_stq_idx
  port [:mshrs_0, :io_resp_bits_uop_rxq_idx] => :_mshrs_0_io_resp_bits_uop_rxq_idx
  port [:mshrs_0, :io_resp_bits_uop_pdst] => :_mshrs_0_io_resp_bits_uop_pdst
  port [:mshrs_0, :io_resp_bits_uop_prs1] => :_mshrs_0_io_resp_bits_uop_prs1
  port [:mshrs_0, :io_resp_bits_uop_prs2] => :_mshrs_0_io_resp_bits_uop_prs2
  port [:mshrs_0, :io_resp_bits_uop_prs3] => :_mshrs_0_io_resp_bits_uop_prs3
  port [:mshrs_0, :io_resp_bits_uop_ppred] => :_mshrs_0_io_resp_bits_uop_ppred
  port [:mshrs_0, :io_resp_bits_uop_prs1_busy] => :_mshrs_0_io_resp_bits_uop_prs1_busy
  port [:mshrs_0, :io_resp_bits_uop_prs2_busy] => :_mshrs_0_io_resp_bits_uop_prs2_busy
  port [:mshrs_0, :io_resp_bits_uop_prs3_busy] => :_mshrs_0_io_resp_bits_uop_prs3_busy
  port [:mshrs_0, :io_resp_bits_uop_ppred_busy] => :_mshrs_0_io_resp_bits_uop_ppred_busy
  port [:mshrs_0, :io_resp_bits_uop_stale_pdst] => :_mshrs_0_io_resp_bits_uop_stale_pdst
  port [:mshrs_0, :io_resp_bits_uop_exception] => :_mshrs_0_io_resp_bits_uop_exception
  port [:mshrs_0, :io_resp_bits_uop_exc_cause] => :_mshrs_0_io_resp_bits_uop_exc_cause
  port [:mshrs_0, :io_resp_bits_uop_bypassable] => :_mshrs_0_io_resp_bits_uop_bypassable
  port [:mshrs_0, :io_resp_bits_uop_mem_cmd] => :_mshrs_0_io_resp_bits_uop_mem_cmd
  port [:mshrs_0, :io_resp_bits_uop_mem_size] => :_mshrs_0_io_resp_bits_uop_mem_size
  port [:mshrs_0, :io_resp_bits_uop_mem_signed] => :_mshrs_0_io_resp_bits_uop_mem_signed
  port [:mshrs_0, :io_resp_bits_uop_is_fence] => :_mshrs_0_io_resp_bits_uop_is_fence
  port [:mshrs_0, :io_resp_bits_uop_is_fencei] => :_mshrs_0_io_resp_bits_uop_is_fencei
  port [:mshrs_0, :io_resp_bits_uop_is_amo] => :_mshrs_0_io_resp_bits_uop_is_amo
  port [:mshrs_0, :io_resp_bits_uop_uses_ldq] => :_mshrs_0_io_resp_bits_uop_uses_ldq
  port [:mshrs_0, :io_resp_bits_uop_uses_stq] => :_mshrs_0_io_resp_bits_uop_uses_stq
  port [:mshrs_0, :io_resp_bits_uop_is_sys_pc2epc] => :_mshrs_0_io_resp_bits_uop_is_sys_pc2epc
  port [:mshrs_0, :io_resp_bits_uop_is_unique] => :_mshrs_0_io_resp_bits_uop_is_unique
  port [:mshrs_0, :io_resp_bits_uop_flush_on_commit] => :_mshrs_0_io_resp_bits_uop_flush_on_commit
  port [:mshrs_0, :io_resp_bits_uop_ldst_is_rs1] => :_mshrs_0_io_resp_bits_uop_ldst_is_rs1
  port [:mshrs_0, :io_resp_bits_uop_ldst] => :_mshrs_0_io_resp_bits_uop_ldst
  port [:mshrs_0, :io_resp_bits_uop_lrs1] => :_mshrs_0_io_resp_bits_uop_lrs1
  port [:mshrs_0, :io_resp_bits_uop_lrs2] => :_mshrs_0_io_resp_bits_uop_lrs2
  port [:mshrs_0, :io_resp_bits_uop_lrs3] => :_mshrs_0_io_resp_bits_uop_lrs3
  port [:mshrs_0, :io_resp_bits_uop_ldst_val] => :_mshrs_0_io_resp_bits_uop_ldst_val
  port [:mshrs_0, :io_resp_bits_uop_dst_rtype] => :_mshrs_0_io_resp_bits_uop_dst_rtype
  port [:mshrs_0, :io_resp_bits_uop_lrs1_rtype] => :_mshrs_0_io_resp_bits_uop_lrs1_rtype
  port [:mshrs_0, :io_resp_bits_uop_lrs2_rtype] => :_mshrs_0_io_resp_bits_uop_lrs2_rtype
  port [:mshrs_0, :io_resp_bits_uop_frs3_en] => :_mshrs_0_io_resp_bits_uop_frs3_en
  port [:mshrs_0, :io_resp_bits_uop_fp_val] => :_mshrs_0_io_resp_bits_uop_fp_val
  port [:mshrs_0, :io_resp_bits_uop_fp_single] => :_mshrs_0_io_resp_bits_uop_fp_single
  port [:mshrs_0, :io_resp_bits_uop_xcpt_pf_if] => :_mshrs_0_io_resp_bits_uop_xcpt_pf_if
  port [:mshrs_0, :io_resp_bits_uop_xcpt_ae_if] => :_mshrs_0_io_resp_bits_uop_xcpt_ae_if
  port [:mshrs_0, :io_resp_bits_uop_xcpt_ma_if] => :_mshrs_0_io_resp_bits_uop_xcpt_ma_if
  port [:mshrs_0, :io_resp_bits_uop_bp_debug_if] => :_mshrs_0_io_resp_bits_uop_bp_debug_if
  port [:mshrs_0, :io_resp_bits_uop_bp_xcpt_if] => :_mshrs_0_io_resp_bits_uop_bp_xcpt_if
  port [:mshrs_0, :io_resp_bits_uop_debug_fsrc] => :_mshrs_0_io_resp_bits_uop_debug_fsrc
  port [:mshrs_0, :io_resp_bits_uop_debug_tsrc] => :_mshrs_0_io_resp_bits_uop_debug_tsrc
  port [:mshrs_0, :io_resp_bits_data] => :_mshrs_0_io_resp_bits_data
  port [:mshrs_0, :io_resp_bits_is_hella] => :_mshrs_0_io_resp_bits_is_hella
  port :io_wb_resp => [:mshrs_0, :io_wb_resp]
  port [:mshrs_0, :io_probe_rdy] => :_mshrs_0_io_probe_rdy

  instance :mshrs_1, BoomMshr
  port :clock => [:mshrs_1, :clock]
  port :reset => [:mshrs_1, :reset]
  port :mshrs_1_io_id => [:mshrs_1, :io_id]
  port :mshrs_1_io_req_pri_val => [:mshrs_1, :io_req_pri_val]
  port [:mshrs_1, :io_req_pri_rdy] => :_mshrs_1_io_req_pri_rdy
  port :mshrs_1_io_req_sec_val => [:mshrs_1, :io_req_sec_val]
  port [:mshrs_1, :io_req_sec_rdy] => :_mshrs_1_io_req_sec_rdy
  port :mshrs_1_io_clear_prefetch => [:mshrs_1, :io_clear_prefetch]
  port :io_brupdate_b1_resolve_mask => [:mshrs_1, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:mshrs_1, :io_brupdate_b1_mispredict_mask]
  port :io_exception => [:mshrs_1, :io_exception]
  port :io_req_0_bits_uop_uopc => [:mshrs_1, :io_req_uop_uopc]
  port :io_req_0_bits_uop_inst => [:mshrs_1, :io_req_uop_inst]
  port :io_req_0_bits_uop_debug_inst => [:mshrs_1, :io_req_uop_debug_inst]
  port :io_req_0_bits_uop_is_rvc => [:mshrs_1, :io_req_uop_is_rvc]
  port :io_req_0_bits_uop_debug_pc => [:mshrs_1, :io_req_uop_debug_pc]
  port :io_req_0_bits_uop_iq_type => [:mshrs_1, :io_req_uop_iq_type]
  port :io_req_0_bits_uop_fu_code => [:mshrs_1, :io_req_uop_fu_code]
  port :io_req_0_bits_uop_ctrl_br_type => [:mshrs_1, :io_req_uop_ctrl_br_type]
  port :io_req_0_bits_uop_ctrl_op1_sel => [:mshrs_1, :io_req_uop_ctrl_op1_sel]
  port :io_req_0_bits_uop_ctrl_op2_sel => [:mshrs_1, :io_req_uop_ctrl_op2_sel]
  port :io_req_0_bits_uop_ctrl_imm_sel => [:mshrs_1, :io_req_uop_ctrl_imm_sel]
  port :io_req_0_bits_uop_ctrl_op_fcn => [:mshrs_1, :io_req_uop_ctrl_op_fcn]
  port :io_req_0_bits_uop_ctrl_fcn_dw => [:mshrs_1, :io_req_uop_ctrl_fcn_dw]
  port :io_req_0_bits_uop_ctrl_csr_cmd => [:mshrs_1, :io_req_uop_ctrl_csr_cmd]
  port :io_req_0_bits_uop_ctrl_is_load => [:mshrs_1, :io_req_uop_ctrl_is_load]
  port :io_req_0_bits_uop_ctrl_is_sta => [:mshrs_1, :io_req_uop_ctrl_is_sta]
  port :io_req_0_bits_uop_ctrl_is_std => [:mshrs_1, :io_req_uop_ctrl_is_std]
  port :io_req_0_bits_uop_iw_state => [:mshrs_1, :io_req_uop_iw_state]
  port :io_req_0_bits_uop_iw_p1_poisoned => [:mshrs_1, :io_req_uop_iw_p1_poisoned]
  port :io_req_0_bits_uop_iw_p2_poisoned => [:mshrs_1, :io_req_uop_iw_p2_poisoned]
  port :io_req_0_bits_uop_is_br => [:mshrs_1, :io_req_uop_is_br]
  port :io_req_0_bits_uop_is_jalr => [:mshrs_1, :io_req_uop_is_jalr]
  port :io_req_0_bits_uop_is_jal => [:mshrs_1, :io_req_uop_is_jal]
  port :io_req_0_bits_uop_is_sfb => [:mshrs_1, :io_req_uop_is_sfb]
  port :io_req_0_bits_uop_br_mask => [:mshrs_1, :io_req_uop_br_mask]
  port :io_req_0_bits_uop_br_tag => [:mshrs_1, :io_req_uop_br_tag]
  port :io_req_0_bits_uop_ftq_idx => [:mshrs_1, :io_req_uop_ftq_idx]
  port :io_req_0_bits_uop_edge_inst => [:mshrs_1, :io_req_uop_edge_inst]
  port :io_req_0_bits_uop_pc_lob => [:mshrs_1, :io_req_uop_pc_lob]
  port :io_req_0_bits_uop_taken => [:mshrs_1, :io_req_uop_taken]
  port :io_req_0_bits_uop_imm_packed => [:mshrs_1, :io_req_uop_imm_packed]
  port :io_req_0_bits_uop_csr_addr => [:mshrs_1, :io_req_uop_csr_addr]
  port :io_req_0_bits_uop_rob_idx => [:mshrs_1, :io_req_uop_rob_idx]
  port :io_req_0_bits_uop_ldq_idx => [:mshrs_1, :io_req_uop_ldq_idx]
  port :io_req_0_bits_uop_stq_idx => [:mshrs_1, :io_req_uop_stq_idx]
  port :io_req_0_bits_uop_rxq_idx => [:mshrs_1, :io_req_uop_rxq_idx]
  port :io_req_0_bits_uop_pdst => [:mshrs_1, :io_req_uop_pdst]
  port :io_req_0_bits_uop_prs1 => [:mshrs_1, :io_req_uop_prs1]
  port :io_req_0_bits_uop_prs2 => [:mshrs_1, :io_req_uop_prs2]
  port :io_req_0_bits_uop_prs3 => [:mshrs_1, :io_req_uop_prs3]
  port :io_req_0_bits_uop_ppred => [:mshrs_1, :io_req_uop_ppred]
  port :io_req_0_bits_uop_prs1_busy => [:mshrs_1, :io_req_uop_prs1_busy]
  port :io_req_0_bits_uop_prs2_busy => [:mshrs_1, :io_req_uop_prs2_busy]
  port :io_req_0_bits_uop_prs3_busy => [:mshrs_1, :io_req_uop_prs3_busy]
  port :io_req_0_bits_uop_ppred_busy => [:mshrs_1, :io_req_uop_ppred_busy]
  port :io_req_0_bits_uop_stale_pdst => [:mshrs_1, :io_req_uop_stale_pdst]
  port :io_req_0_bits_uop_exception => [:mshrs_1, :io_req_uop_exception]
  port :io_req_0_bits_uop_exc_cause => [:mshrs_1, :io_req_uop_exc_cause]
  port :io_req_0_bits_uop_bypassable => [:mshrs_1, :io_req_uop_bypassable]
  port :io_req_0_bits_uop_mem_cmd => [:mshrs_1, :io_req_uop_mem_cmd]
  port :io_req_0_bits_uop_mem_size => [:mshrs_1, :io_req_uop_mem_size]
  port :io_req_0_bits_uop_mem_signed => [:mshrs_1, :io_req_uop_mem_signed]
  port :io_req_0_bits_uop_is_fence => [:mshrs_1, :io_req_uop_is_fence]
  port :io_req_0_bits_uop_is_fencei => [:mshrs_1, :io_req_uop_is_fencei]
  port :io_req_0_bits_uop_is_amo => [:mshrs_1, :io_req_uop_is_amo]
  port :io_req_0_bits_uop_uses_ldq => [:mshrs_1, :io_req_uop_uses_ldq]
  port :io_req_0_bits_uop_uses_stq => [:mshrs_1, :io_req_uop_uses_stq]
  port :io_req_0_bits_uop_is_sys_pc2epc => [:mshrs_1, :io_req_uop_is_sys_pc2epc]
  port :io_req_0_bits_uop_is_unique => [:mshrs_1, :io_req_uop_is_unique]
  port :io_req_0_bits_uop_flush_on_commit => [:mshrs_1, :io_req_uop_flush_on_commit]
  port :io_req_0_bits_uop_ldst_is_rs1 => [:mshrs_1, :io_req_uop_ldst_is_rs1]
  port :io_req_0_bits_uop_ldst => [:mshrs_1, :io_req_uop_ldst]
  port :io_req_0_bits_uop_lrs1 => [:mshrs_1, :io_req_uop_lrs1]
  port :io_req_0_bits_uop_lrs2 => [:mshrs_1, :io_req_uop_lrs2]
  port :io_req_0_bits_uop_lrs3 => [:mshrs_1, :io_req_uop_lrs3]
  port :io_req_0_bits_uop_ldst_val => [:mshrs_1, :io_req_uop_ldst_val]
  port :io_req_0_bits_uop_dst_rtype => [:mshrs_1, :io_req_uop_dst_rtype]
  port :io_req_0_bits_uop_lrs1_rtype => [:mshrs_1, :io_req_uop_lrs1_rtype]
  port :io_req_0_bits_uop_lrs2_rtype => [:mshrs_1, :io_req_uop_lrs2_rtype]
  port :io_req_0_bits_uop_frs3_en => [:mshrs_1, :io_req_uop_frs3_en]
  port :io_req_0_bits_uop_fp_val => [:mshrs_1, :io_req_uop_fp_val]
  port :io_req_0_bits_uop_fp_single => [:mshrs_1, :io_req_uop_fp_single]
  port :io_req_0_bits_uop_xcpt_pf_if => [:mshrs_1, :io_req_uop_xcpt_pf_if]
  port :io_req_0_bits_uop_xcpt_ae_if => [:mshrs_1, :io_req_uop_xcpt_ae_if]
  port :io_req_0_bits_uop_xcpt_ma_if => [:mshrs_1, :io_req_uop_xcpt_ma_if]
  port :io_req_0_bits_uop_bp_debug_if => [:mshrs_1, :io_req_uop_bp_debug_if]
  port :io_req_0_bits_uop_bp_xcpt_if => [:mshrs_1, :io_req_uop_bp_xcpt_if]
  port :io_req_0_bits_uop_debug_fsrc => [:mshrs_1, :io_req_uop_debug_fsrc]
  port :io_req_0_bits_uop_debug_tsrc => [:mshrs_1, :io_req_uop_debug_tsrc]
  port :io_req_0_bits_addr => [:mshrs_1, :io_req_addr]
  port :io_req_0_bits_data => [:mshrs_1, :io_req_data]
  port :io_req_0_bits_is_hella => [:mshrs_1, :io_req_is_hella]
  port :io_req_0_bits_tag_match => [:mshrs_1, :io_req_tag_match]
  port :io_req_0_bits_old_meta_coh_state => [:mshrs_1, :io_req_old_meta_coh_state]
  port :io_req_0_bits_old_meta_tag => [:mshrs_1, :io_req_old_meta_tag]
  port :io_req_0_bits_way_en => [:mshrs_1, :io_req_way_en]
  port :sdq_alloc_id => [:mshrs_1, :io_req_sdq_id]
  port :io_req_is_probe_0 => [:mshrs_1, :io_req_is_probe]
  port [:mshrs_1, :io_idx_valid] => :_mshrs_1_io_idx_valid
  port [:mshrs_1, :io_idx_bits] => :_mshrs_1_io_idx_bits
  port [:mshrs_1, :io_way_valid] => :_mshrs_1_io_way_valid
  port [:mshrs_1, :io_way_bits] => :_mshrs_1_io_way_bits
  port [:mshrs_1, :io_tag_valid] => :_mshrs_1_io_tag_valid
  port [:mshrs_1, :io_tag_bits] => :_mshrs_1_io_tag_bits
  port :mshrs_1_io_mem_acquire_ready => [:mshrs_1, :io_mem_acquire_ready]
  port [:mshrs_1, :io_mem_acquire_valid] => :_mshrs_1_io_mem_acquire_valid
  port [:mshrs_1, :io_mem_acquire_bits_param] => :_mshrs_1_io_mem_acquire_bits_param
  port [:mshrs_1, :io_mem_acquire_bits_source] => :_mshrs_1_io_mem_acquire_bits_source
  port [:mshrs_1, :io_mem_acquire_bits_address] => :_mshrs_1_io_mem_acquire_bits_address
  port [:mshrs_1, :io_mem_grant_ready] => :_mshrs_1_io_mem_grant_ready
  port :mshrs_1_io_mem_grant_valid => [:mshrs_1, :io_mem_grant_valid]
  port :io_mem_grant_bits_opcode => [:mshrs_1, :io_mem_grant_bits_opcode]
  port :io_mem_grant_bits_param => [:mshrs_1, :io_mem_grant_bits_param]
  port :io_mem_grant_bits_size => [:mshrs_1, :io_mem_grant_bits_size]
  port :io_mem_grant_bits_sink => [:mshrs_1, :io_mem_grant_bits_sink]
  port :io_mem_grant_bits_data => [:mshrs_1, :io_mem_grant_bits_data]
  port :mshrs_1_io_mem_finish_ready => [:mshrs_1, :io_mem_finish_ready]
  port [:mshrs_1, :io_mem_finish_valid] => :_mshrs_1_io_mem_finish_valid
  port [:mshrs_1, :io_mem_finish_bits_sink] => :_mshrs_1_io_mem_finish_bits_sink
  port :io_prober_state_valid => [:mshrs_1, :io_prober_state_valid]
  port :io_prober_state_bits => [:mshrs_1, :io_prober_state_bits]
  port :_refill_arb_io_in_1_ready => [:mshrs_1, :io_refill_ready]
  port [:mshrs_1, :io_refill_valid] => :_mshrs_1_io_refill_valid
  port [:mshrs_1, :io_refill_bits_way_en] => :_mshrs_1_io_refill_bits_way_en
  port [:mshrs_1, :io_refill_bits_addr] => :_mshrs_1_io_refill_bits_addr
  port [:mshrs_1, :io_refill_bits_data] => :_mshrs_1_io_refill_bits_data
  port :_meta_write_arb_io_in_1_ready => [:mshrs_1, :io_meta_write_ready]
  port [:mshrs_1, :io_meta_write_valid] => :_mshrs_1_io_meta_write_valid
  port [:mshrs_1, :io_meta_write_bits_idx] => :_mshrs_1_io_meta_write_bits_idx
  port [:mshrs_1, :io_meta_write_bits_way_en] => :_mshrs_1_io_meta_write_bits_way_en
  port [:mshrs_1, :io_meta_write_bits_data_coh_state] => :_mshrs_1_io_meta_write_bits_data_coh_state
  port [:mshrs_1, :io_meta_write_bits_data_tag] => :_mshrs_1_io_meta_write_bits_data_tag
  port :_meta_read_arb_io_in_1_ready => [:mshrs_1, :io_meta_read_ready]
  port [:mshrs_1, :io_meta_read_valid] => :_mshrs_1_io_meta_read_valid
  port [:mshrs_1, :io_meta_read_bits_idx] => :_mshrs_1_io_meta_read_bits_idx
  port [:mshrs_1, :io_meta_read_bits_way_en] => :_mshrs_1_io_meta_read_bits_way_en
  port [:mshrs_1, :io_meta_read_bits_tag] => :_mshrs_1_io_meta_read_bits_tag
  port :io_meta_resp_valid => [:mshrs_1, :io_meta_resp_valid]
  port :io_meta_resp_bits_coh_state => [:mshrs_1, :io_meta_resp_bits_coh_state]
  port :_wb_req_arb_io_in_1_ready => [:mshrs_1, :io_wb_req_ready]
  port [:mshrs_1, :io_wb_req_valid] => :_mshrs_1_io_wb_req_valid
  port [:mshrs_1, :io_wb_req_bits_tag] => :_mshrs_1_io_wb_req_bits_tag
  port [:mshrs_1, :io_wb_req_bits_idx] => :_mshrs_1_io_wb_req_bits_idx
  port [:mshrs_1, :io_wb_req_bits_param] => :_mshrs_1_io_wb_req_bits_param
  port [:mshrs_1, :io_wb_req_bits_way_en] => :_mshrs_1_io_wb_req_bits_way_en
  port :_lb_read_arb_io_in_1_ready => [:mshrs_1, :io_lb_read_ready]
  port [:mshrs_1, :io_lb_read_valid] => :_mshrs_1_io_lb_read_valid
  port [:mshrs_1, :io_lb_read_bits_id] => :_mshrs_1_io_lb_read_bits_id
  port [:mshrs_1, :io_lb_read_bits_offset] => :_mshrs_1_io_lb_read_bits_offset
  port :lb_read_data => [:mshrs_1, :io_lb_resp]
  port :_lb_write_arb_io_in_1_ready => [:mshrs_1, :io_lb_write_ready]
  port [:mshrs_1, :io_lb_write_valid] => :_mshrs_1_io_lb_write_valid
  port [:mshrs_1, :io_lb_write_bits_id] => :_mshrs_1_io_lb_write_bits_id
  port [:mshrs_1, :io_lb_write_bits_offset] => :_mshrs_1_io_lb_write_bits_offset
  port [:mshrs_1, :io_lb_write_bits_data] => :_mshrs_1_io_lb_write_bits_data
  port :_replay_arb_io_in_1_ready => [:mshrs_1, :io_replay_ready]
  port [:mshrs_1, :io_replay_valid] => :_mshrs_1_io_replay_valid
  port [:mshrs_1, :io_replay_bits_uop_uopc] => :_mshrs_1_io_replay_bits_uop_uopc
  port [:mshrs_1, :io_replay_bits_uop_inst] => :_mshrs_1_io_replay_bits_uop_inst
  port [:mshrs_1, :io_replay_bits_uop_debug_inst] => :_mshrs_1_io_replay_bits_uop_debug_inst
  port [:mshrs_1, :io_replay_bits_uop_is_rvc] => :_mshrs_1_io_replay_bits_uop_is_rvc
  port [:mshrs_1, :io_replay_bits_uop_debug_pc] => :_mshrs_1_io_replay_bits_uop_debug_pc
  port [:mshrs_1, :io_replay_bits_uop_iq_type] => :_mshrs_1_io_replay_bits_uop_iq_type
  port [:mshrs_1, :io_replay_bits_uop_fu_code] => :_mshrs_1_io_replay_bits_uop_fu_code
  port [:mshrs_1, :io_replay_bits_uop_ctrl_br_type] => :_mshrs_1_io_replay_bits_uop_ctrl_br_type
  port [:mshrs_1, :io_replay_bits_uop_ctrl_op1_sel] => :_mshrs_1_io_replay_bits_uop_ctrl_op1_sel
  port [:mshrs_1, :io_replay_bits_uop_ctrl_op2_sel] => :_mshrs_1_io_replay_bits_uop_ctrl_op2_sel
  port [:mshrs_1, :io_replay_bits_uop_ctrl_imm_sel] => :_mshrs_1_io_replay_bits_uop_ctrl_imm_sel
  port [:mshrs_1, :io_replay_bits_uop_ctrl_op_fcn] => :_mshrs_1_io_replay_bits_uop_ctrl_op_fcn
  port [:mshrs_1, :io_replay_bits_uop_ctrl_fcn_dw] => :_mshrs_1_io_replay_bits_uop_ctrl_fcn_dw
  port [:mshrs_1, :io_replay_bits_uop_ctrl_csr_cmd] => :_mshrs_1_io_replay_bits_uop_ctrl_csr_cmd
  port [:mshrs_1, :io_replay_bits_uop_ctrl_is_load] => :_mshrs_1_io_replay_bits_uop_ctrl_is_load
  port [:mshrs_1, :io_replay_bits_uop_ctrl_is_sta] => :_mshrs_1_io_replay_bits_uop_ctrl_is_sta
  port [:mshrs_1, :io_replay_bits_uop_ctrl_is_std] => :_mshrs_1_io_replay_bits_uop_ctrl_is_std
  port [:mshrs_1, :io_replay_bits_uop_iw_state] => :_mshrs_1_io_replay_bits_uop_iw_state
  port [:mshrs_1, :io_replay_bits_uop_iw_p1_poisoned] => :_mshrs_1_io_replay_bits_uop_iw_p1_poisoned
  port [:mshrs_1, :io_replay_bits_uop_iw_p2_poisoned] => :_mshrs_1_io_replay_bits_uop_iw_p2_poisoned
  port [:mshrs_1, :io_replay_bits_uop_is_br] => :_mshrs_1_io_replay_bits_uop_is_br
  port [:mshrs_1, :io_replay_bits_uop_is_jalr] => :_mshrs_1_io_replay_bits_uop_is_jalr
  port [:mshrs_1, :io_replay_bits_uop_is_jal] => :_mshrs_1_io_replay_bits_uop_is_jal
  port [:mshrs_1, :io_replay_bits_uop_is_sfb] => :_mshrs_1_io_replay_bits_uop_is_sfb
  port [:mshrs_1, :io_replay_bits_uop_br_mask] => :_mshrs_1_io_replay_bits_uop_br_mask
  port [:mshrs_1, :io_replay_bits_uop_br_tag] => :_mshrs_1_io_replay_bits_uop_br_tag
  port [:mshrs_1, :io_replay_bits_uop_ftq_idx] => :_mshrs_1_io_replay_bits_uop_ftq_idx
  port [:mshrs_1, :io_replay_bits_uop_edge_inst] => :_mshrs_1_io_replay_bits_uop_edge_inst
  port [:mshrs_1, :io_replay_bits_uop_pc_lob] => :_mshrs_1_io_replay_bits_uop_pc_lob
  port [:mshrs_1, :io_replay_bits_uop_taken] => :_mshrs_1_io_replay_bits_uop_taken
  port [:mshrs_1, :io_replay_bits_uop_imm_packed] => :_mshrs_1_io_replay_bits_uop_imm_packed
  port [:mshrs_1, :io_replay_bits_uop_csr_addr] => :_mshrs_1_io_replay_bits_uop_csr_addr
  port [:mshrs_1, :io_replay_bits_uop_rob_idx] => :_mshrs_1_io_replay_bits_uop_rob_idx
  port [:mshrs_1, :io_replay_bits_uop_ldq_idx] => :_mshrs_1_io_replay_bits_uop_ldq_idx
  port [:mshrs_1, :io_replay_bits_uop_stq_idx] => :_mshrs_1_io_replay_bits_uop_stq_idx
  port [:mshrs_1, :io_replay_bits_uop_rxq_idx] => :_mshrs_1_io_replay_bits_uop_rxq_idx
  port [:mshrs_1, :io_replay_bits_uop_pdst] => :_mshrs_1_io_replay_bits_uop_pdst
  port [:mshrs_1, :io_replay_bits_uop_prs1] => :_mshrs_1_io_replay_bits_uop_prs1
  port [:mshrs_1, :io_replay_bits_uop_prs2] => :_mshrs_1_io_replay_bits_uop_prs2
  port [:mshrs_1, :io_replay_bits_uop_prs3] => :_mshrs_1_io_replay_bits_uop_prs3
  port [:mshrs_1, :io_replay_bits_uop_ppred] => :_mshrs_1_io_replay_bits_uop_ppred
  port [:mshrs_1, :io_replay_bits_uop_prs1_busy] => :_mshrs_1_io_replay_bits_uop_prs1_busy
  port [:mshrs_1, :io_replay_bits_uop_prs2_busy] => :_mshrs_1_io_replay_bits_uop_prs2_busy
  port [:mshrs_1, :io_replay_bits_uop_prs3_busy] => :_mshrs_1_io_replay_bits_uop_prs3_busy
  port [:mshrs_1, :io_replay_bits_uop_ppred_busy] => :_mshrs_1_io_replay_bits_uop_ppred_busy
  port [:mshrs_1, :io_replay_bits_uop_stale_pdst] => :_mshrs_1_io_replay_bits_uop_stale_pdst
  port [:mshrs_1, :io_replay_bits_uop_exception] => :_mshrs_1_io_replay_bits_uop_exception
  port [:mshrs_1, :io_replay_bits_uop_exc_cause] => :_mshrs_1_io_replay_bits_uop_exc_cause
  port [:mshrs_1, :io_replay_bits_uop_bypassable] => :_mshrs_1_io_replay_bits_uop_bypassable
  port [:mshrs_1, :io_replay_bits_uop_mem_cmd] => :_mshrs_1_io_replay_bits_uop_mem_cmd
  port [:mshrs_1, :io_replay_bits_uop_mem_size] => :_mshrs_1_io_replay_bits_uop_mem_size
  port [:mshrs_1, :io_replay_bits_uop_mem_signed] => :_mshrs_1_io_replay_bits_uop_mem_signed
  port [:mshrs_1, :io_replay_bits_uop_is_fence] => :_mshrs_1_io_replay_bits_uop_is_fence
  port [:mshrs_1, :io_replay_bits_uop_is_fencei] => :_mshrs_1_io_replay_bits_uop_is_fencei
  port [:mshrs_1, :io_replay_bits_uop_is_amo] => :_mshrs_1_io_replay_bits_uop_is_amo
  port [:mshrs_1, :io_replay_bits_uop_uses_ldq] => :_mshrs_1_io_replay_bits_uop_uses_ldq
  port [:mshrs_1, :io_replay_bits_uop_uses_stq] => :_mshrs_1_io_replay_bits_uop_uses_stq
  port [:mshrs_1, :io_replay_bits_uop_is_sys_pc2epc] => :_mshrs_1_io_replay_bits_uop_is_sys_pc2epc
  port [:mshrs_1, :io_replay_bits_uop_is_unique] => :_mshrs_1_io_replay_bits_uop_is_unique
  port [:mshrs_1, :io_replay_bits_uop_flush_on_commit] => :_mshrs_1_io_replay_bits_uop_flush_on_commit
  port [:mshrs_1, :io_replay_bits_uop_ldst_is_rs1] => :_mshrs_1_io_replay_bits_uop_ldst_is_rs1
  port [:mshrs_1, :io_replay_bits_uop_ldst] => :_mshrs_1_io_replay_bits_uop_ldst
  port [:mshrs_1, :io_replay_bits_uop_lrs1] => :_mshrs_1_io_replay_bits_uop_lrs1
  port [:mshrs_1, :io_replay_bits_uop_lrs2] => :_mshrs_1_io_replay_bits_uop_lrs2
  port [:mshrs_1, :io_replay_bits_uop_lrs3] => :_mshrs_1_io_replay_bits_uop_lrs3
  port [:mshrs_1, :io_replay_bits_uop_ldst_val] => :_mshrs_1_io_replay_bits_uop_ldst_val
  port [:mshrs_1, :io_replay_bits_uop_dst_rtype] => :_mshrs_1_io_replay_bits_uop_dst_rtype
  port [:mshrs_1, :io_replay_bits_uop_lrs1_rtype] => :_mshrs_1_io_replay_bits_uop_lrs1_rtype
  port [:mshrs_1, :io_replay_bits_uop_lrs2_rtype] => :_mshrs_1_io_replay_bits_uop_lrs2_rtype
  port [:mshrs_1, :io_replay_bits_uop_frs3_en] => :_mshrs_1_io_replay_bits_uop_frs3_en
  port [:mshrs_1, :io_replay_bits_uop_fp_val] => :_mshrs_1_io_replay_bits_uop_fp_val
  port [:mshrs_1, :io_replay_bits_uop_fp_single] => :_mshrs_1_io_replay_bits_uop_fp_single
  port [:mshrs_1, :io_replay_bits_uop_xcpt_pf_if] => :_mshrs_1_io_replay_bits_uop_xcpt_pf_if
  port [:mshrs_1, :io_replay_bits_uop_xcpt_ae_if] => :_mshrs_1_io_replay_bits_uop_xcpt_ae_if
  port [:mshrs_1, :io_replay_bits_uop_xcpt_ma_if] => :_mshrs_1_io_replay_bits_uop_xcpt_ma_if
  port [:mshrs_1, :io_replay_bits_uop_bp_debug_if] => :_mshrs_1_io_replay_bits_uop_bp_debug_if
  port [:mshrs_1, :io_replay_bits_uop_bp_xcpt_if] => :_mshrs_1_io_replay_bits_uop_bp_xcpt_if
  port [:mshrs_1, :io_replay_bits_uop_debug_fsrc] => :_mshrs_1_io_replay_bits_uop_debug_fsrc
  port [:mshrs_1, :io_replay_bits_uop_debug_tsrc] => :_mshrs_1_io_replay_bits_uop_debug_tsrc
  port [:mshrs_1, :io_replay_bits_addr] => :_mshrs_1_io_replay_bits_addr
  port [:mshrs_1, :io_replay_bits_is_hella] => :_mshrs_1_io_replay_bits_is_hella
  port [:mshrs_1, :io_replay_bits_way_en] => :_mshrs_1_io_replay_bits_way_en
  port [:mshrs_1, :io_replay_bits_sdq_id] => :_mshrs_1_io_replay_bits_sdq_id
  port :_resp_arb_io_in_1_ready => [:mshrs_1, :io_resp_ready]
  port [:mshrs_1, :io_resp_valid] => :_mshrs_1_io_resp_valid
  port [:mshrs_1, :io_resp_bits_uop_uopc] => :_mshrs_1_io_resp_bits_uop_uopc
  port [:mshrs_1, :io_resp_bits_uop_inst] => :_mshrs_1_io_resp_bits_uop_inst
  port [:mshrs_1, :io_resp_bits_uop_debug_inst] => :_mshrs_1_io_resp_bits_uop_debug_inst
  port [:mshrs_1, :io_resp_bits_uop_is_rvc] => :_mshrs_1_io_resp_bits_uop_is_rvc
  port [:mshrs_1, :io_resp_bits_uop_debug_pc] => :_mshrs_1_io_resp_bits_uop_debug_pc
  port [:mshrs_1, :io_resp_bits_uop_iq_type] => :_mshrs_1_io_resp_bits_uop_iq_type
  port [:mshrs_1, :io_resp_bits_uop_fu_code] => :_mshrs_1_io_resp_bits_uop_fu_code
  port [:mshrs_1, :io_resp_bits_uop_ctrl_br_type] => :_mshrs_1_io_resp_bits_uop_ctrl_br_type
  port [:mshrs_1, :io_resp_bits_uop_ctrl_op1_sel] => :_mshrs_1_io_resp_bits_uop_ctrl_op1_sel
  port [:mshrs_1, :io_resp_bits_uop_ctrl_op2_sel] => :_mshrs_1_io_resp_bits_uop_ctrl_op2_sel
  port [:mshrs_1, :io_resp_bits_uop_ctrl_imm_sel] => :_mshrs_1_io_resp_bits_uop_ctrl_imm_sel
  port [:mshrs_1, :io_resp_bits_uop_ctrl_op_fcn] => :_mshrs_1_io_resp_bits_uop_ctrl_op_fcn
  port [:mshrs_1, :io_resp_bits_uop_ctrl_fcn_dw] => :_mshrs_1_io_resp_bits_uop_ctrl_fcn_dw
  port [:mshrs_1, :io_resp_bits_uop_ctrl_csr_cmd] => :_mshrs_1_io_resp_bits_uop_ctrl_csr_cmd
  port [:mshrs_1, :io_resp_bits_uop_ctrl_is_load] => :_mshrs_1_io_resp_bits_uop_ctrl_is_load
  port [:mshrs_1, :io_resp_bits_uop_ctrl_is_sta] => :_mshrs_1_io_resp_bits_uop_ctrl_is_sta
  port [:mshrs_1, :io_resp_bits_uop_ctrl_is_std] => :_mshrs_1_io_resp_bits_uop_ctrl_is_std
  port [:mshrs_1, :io_resp_bits_uop_iw_state] => :_mshrs_1_io_resp_bits_uop_iw_state
  port [:mshrs_1, :io_resp_bits_uop_iw_p1_poisoned] => :_mshrs_1_io_resp_bits_uop_iw_p1_poisoned
  port [:mshrs_1, :io_resp_bits_uop_iw_p2_poisoned] => :_mshrs_1_io_resp_bits_uop_iw_p2_poisoned
  port [:mshrs_1, :io_resp_bits_uop_is_br] => :_mshrs_1_io_resp_bits_uop_is_br
  port [:mshrs_1, :io_resp_bits_uop_is_jalr] => :_mshrs_1_io_resp_bits_uop_is_jalr
  port [:mshrs_1, :io_resp_bits_uop_is_jal] => :_mshrs_1_io_resp_bits_uop_is_jal
  port [:mshrs_1, :io_resp_bits_uop_is_sfb] => :_mshrs_1_io_resp_bits_uop_is_sfb
  port [:mshrs_1, :io_resp_bits_uop_br_mask] => :_mshrs_1_io_resp_bits_uop_br_mask
  port [:mshrs_1, :io_resp_bits_uop_br_tag] => :_mshrs_1_io_resp_bits_uop_br_tag
  port [:mshrs_1, :io_resp_bits_uop_ftq_idx] => :_mshrs_1_io_resp_bits_uop_ftq_idx
  port [:mshrs_1, :io_resp_bits_uop_edge_inst] => :_mshrs_1_io_resp_bits_uop_edge_inst
  port [:mshrs_1, :io_resp_bits_uop_pc_lob] => :_mshrs_1_io_resp_bits_uop_pc_lob
  port [:mshrs_1, :io_resp_bits_uop_taken] => :_mshrs_1_io_resp_bits_uop_taken
  port [:mshrs_1, :io_resp_bits_uop_imm_packed] => :_mshrs_1_io_resp_bits_uop_imm_packed
  port [:mshrs_1, :io_resp_bits_uop_csr_addr] => :_mshrs_1_io_resp_bits_uop_csr_addr
  port [:mshrs_1, :io_resp_bits_uop_rob_idx] => :_mshrs_1_io_resp_bits_uop_rob_idx
  port [:mshrs_1, :io_resp_bits_uop_ldq_idx] => :_mshrs_1_io_resp_bits_uop_ldq_idx
  port [:mshrs_1, :io_resp_bits_uop_stq_idx] => :_mshrs_1_io_resp_bits_uop_stq_idx
  port [:mshrs_1, :io_resp_bits_uop_rxq_idx] => :_mshrs_1_io_resp_bits_uop_rxq_idx
  port [:mshrs_1, :io_resp_bits_uop_pdst] => :_mshrs_1_io_resp_bits_uop_pdst
  port [:mshrs_1, :io_resp_bits_uop_prs1] => :_mshrs_1_io_resp_bits_uop_prs1
  port [:mshrs_1, :io_resp_bits_uop_prs2] => :_mshrs_1_io_resp_bits_uop_prs2
  port [:mshrs_1, :io_resp_bits_uop_prs3] => :_mshrs_1_io_resp_bits_uop_prs3
  port [:mshrs_1, :io_resp_bits_uop_ppred] => :_mshrs_1_io_resp_bits_uop_ppred
  port [:mshrs_1, :io_resp_bits_uop_prs1_busy] => :_mshrs_1_io_resp_bits_uop_prs1_busy
  port [:mshrs_1, :io_resp_bits_uop_prs2_busy] => :_mshrs_1_io_resp_bits_uop_prs2_busy
  port [:mshrs_1, :io_resp_bits_uop_prs3_busy] => :_mshrs_1_io_resp_bits_uop_prs3_busy
  port [:mshrs_1, :io_resp_bits_uop_ppred_busy] => :_mshrs_1_io_resp_bits_uop_ppred_busy
  port [:mshrs_1, :io_resp_bits_uop_stale_pdst] => :_mshrs_1_io_resp_bits_uop_stale_pdst
  port [:mshrs_1, :io_resp_bits_uop_exception] => :_mshrs_1_io_resp_bits_uop_exception
  port [:mshrs_1, :io_resp_bits_uop_exc_cause] => :_mshrs_1_io_resp_bits_uop_exc_cause
  port [:mshrs_1, :io_resp_bits_uop_bypassable] => :_mshrs_1_io_resp_bits_uop_bypassable
  port [:mshrs_1, :io_resp_bits_uop_mem_cmd] => :_mshrs_1_io_resp_bits_uop_mem_cmd
  port [:mshrs_1, :io_resp_bits_uop_mem_size] => :_mshrs_1_io_resp_bits_uop_mem_size
  port [:mshrs_1, :io_resp_bits_uop_mem_signed] => :_mshrs_1_io_resp_bits_uop_mem_signed
  port [:mshrs_1, :io_resp_bits_uop_is_fence] => :_mshrs_1_io_resp_bits_uop_is_fence
  port [:mshrs_1, :io_resp_bits_uop_is_fencei] => :_mshrs_1_io_resp_bits_uop_is_fencei
  port [:mshrs_1, :io_resp_bits_uop_is_amo] => :_mshrs_1_io_resp_bits_uop_is_amo
  port [:mshrs_1, :io_resp_bits_uop_uses_ldq] => :_mshrs_1_io_resp_bits_uop_uses_ldq
  port [:mshrs_1, :io_resp_bits_uop_uses_stq] => :_mshrs_1_io_resp_bits_uop_uses_stq
  port [:mshrs_1, :io_resp_bits_uop_is_sys_pc2epc] => :_mshrs_1_io_resp_bits_uop_is_sys_pc2epc
  port [:mshrs_1, :io_resp_bits_uop_is_unique] => :_mshrs_1_io_resp_bits_uop_is_unique
  port [:mshrs_1, :io_resp_bits_uop_flush_on_commit] => :_mshrs_1_io_resp_bits_uop_flush_on_commit
  port [:mshrs_1, :io_resp_bits_uop_ldst_is_rs1] => :_mshrs_1_io_resp_bits_uop_ldst_is_rs1
  port [:mshrs_1, :io_resp_bits_uop_ldst] => :_mshrs_1_io_resp_bits_uop_ldst
  port [:mshrs_1, :io_resp_bits_uop_lrs1] => :_mshrs_1_io_resp_bits_uop_lrs1
  port [:mshrs_1, :io_resp_bits_uop_lrs2] => :_mshrs_1_io_resp_bits_uop_lrs2
  port [:mshrs_1, :io_resp_bits_uop_lrs3] => :_mshrs_1_io_resp_bits_uop_lrs3
  port [:mshrs_1, :io_resp_bits_uop_ldst_val] => :_mshrs_1_io_resp_bits_uop_ldst_val
  port [:mshrs_1, :io_resp_bits_uop_dst_rtype] => :_mshrs_1_io_resp_bits_uop_dst_rtype
  port [:mshrs_1, :io_resp_bits_uop_lrs1_rtype] => :_mshrs_1_io_resp_bits_uop_lrs1_rtype
  port [:mshrs_1, :io_resp_bits_uop_lrs2_rtype] => :_mshrs_1_io_resp_bits_uop_lrs2_rtype
  port [:mshrs_1, :io_resp_bits_uop_frs3_en] => :_mshrs_1_io_resp_bits_uop_frs3_en
  port [:mshrs_1, :io_resp_bits_uop_fp_val] => :_mshrs_1_io_resp_bits_uop_fp_val
  port [:mshrs_1, :io_resp_bits_uop_fp_single] => :_mshrs_1_io_resp_bits_uop_fp_single
  port [:mshrs_1, :io_resp_bits_uop_xcpt_pf_if] => :_mshrs_1_io_resp_bits_uop_xcpt_pf_if
  port [:mshrs_1, :io_resp_bits_uop_xcpt_ae_if] => :_mshrs_1_io_resp_bits_uop_xcpt_ae_if
  port [:mshrs_1, :io_resp_bits_uop_xcpt_ma_if] => :_mshrs_1_io_resp_bits_uop_xcpt_ma_if
  port [:mshrs_1, :io_resp_bits_uop_bp_debug_if] => :_mshrs_1_io_resp_bits_uop_bp_debug_if
  port [:mshrs_1, :io_resp_bits_uop_bp_xcpt_if] => :_mshrs_1_io_resp_bits_uop_bp_xcpt_if
  port [:mshrs_1, :io_resp_bits_uop_debug_fsrc] => :_mshrs_1_io_resp_bits_uop_debug_fsrc
  port [:mshrs_1, :io_resp_bits_uop_debug_tsrc] => :_mshrs_1_io_resp_bits_uop_debug_tsrc
  port [:mshrs_1, :io_resp_bits_data] => :_mshrs_1_io_resp_bits_data
  port [:mshrs_1, :io_resp_bits_is_hella] => :_mshrs_1_io_resp_bits_is_hella
  port :io_wb_resp => [:mshrs_1, :io_wb_resp]
  port [:mshrs_1, :io_probe_rdy] => :_mshrs_1_io_probe_rdy

  instance :mmio_alloc_arb, Arbiter1Bool
  port [:mmio_alloc_arb, :io_in_0_ready] => :_mmio_alloc_arb_io_in_0_ready
  port :mmio_alloc_arb_io_out_ready => [:mmio_alloc_arb, :io_out_ready]

  instance :mmios_0, BoomIomshr
  port :clock => [:mmios_0, :clock]
  port :reset => [:mmios_0, :reset]
  port [:mmios_0, :io_req_ready] => :_mmios_0_io_req_ready
  port :_mmio_alloc_arb_io_in_0_ready => [:mmios_0, :io_req_valid]
  port :io_req_0_bits_uop_uopc => [:mmios_0, :io_req_bits_uop_uopc]
  port :io_req_0_bits_uop_inst => [:mmios_0, :io_req_bits_uop_inst]
  port :io_req_0_bits_uop_debug_inst => [:mmios_0, :io_req_bits_uop_debug_inst]
  port :io_req_0_bits_uop_is_rvc => [:mmios_0, :io_req_bits_uop_is_rvc]
  port :io_req_0_bits_uop_debug_pc => [:mmios_0, :io_req_bits_uop_debug_pc]
  port :io_req_0_bits_uop_iq_type => [:mmios_0, :io_req_bits_uop_iq_type]
  port :io_req_0_bits_uop_fu_code => [:mmios_0, :io_req_bits_uop_fu_code]
  port :io_req_0_bits_uop_ctrl_br_type => [:mmios_0, :io_req_bits_uop_ctrl_br_type]
  port :io_req_0_bits_uop_ctrl_op1_sel => [:mmios_0, :io_req_bits_uop_ctrl_op1_sel]
  port :io_req_0_bits_uop_ctrl_op2_sel => [:mmios_0, :io_req_bits_uop_ctrl_op2_sel]
  port :io_req_0_bits_uop_ctrl_imm_sel => [:mmios_0, :io_req_bits_uop_ctrl_imm_sel]
  port :io_req_0_bits_uop_ctrl_op_fcn => [:mmios_0, :io_req_bits_uop_ctrl_op_fcn]
  port :io_req_0_bits_uop_ctrl_fcn_dw => [:mmios_0, :io_req_bits_uop_ctrl_fcn_dw]
  port :io_req_0_bits_uop_ctrl_csr_cmd => [:mmios_0, :io_req_bits_uop_ctrl_csr_cmd]
  port :io_req_0_bits_uop_ctrl_is_load => [:mmios_0, :io_req_bits_uop_ctrl_is_load]
  port :io_req_0_bits_uop_ctrl_is_sta => [:mmios_0, :io_req_bits_uop_ctrl_is_sta]
  port :io_req_0_bits_uop_ctrl_is_std => [:mmios_0, :io_req_bits_uop_ctrl_is_std]
  port :io_req_0_bits_uop_iw_state => [:mmios_0, :io_req_bits_uop_iw_state]
  port :io_req_0_bits_uop_iw_p1_poisoned => [:mmios_0, :io_req_bits_uop_iw_p1_poisoned]
  port :io_req_0_bits_uop_iw_p2_poisoned => [:mmios_0, :io_req_bits_uop_iw_p2_poisoned]
  port :io_req_0_bits_uop_is_br => [:mmios_0, :io_req_bits_uop_is_br]
  port :io_req_0_bits_uop_is_jalr => [:mmios_0, :io_req_bits_uop_is_jalr]
  port :io_req_0_bits_uop_is_jal => [:mmios_0, :io_req_bits_uop_is_jal]
  port :io_req_0_bits_uop_is_sfb => [:mmios_0, :io_req_bits_uop_is_sfb]
  port :io_req_0_bits_uop_br_mask => [:mmios_0, :io_req_bits_uop_br_mask]
  port :io_req_0_bits_uop_br_tag => [:mmios_0, :io_req_bits_uop_br_tag]
  port :io_req_0_bits_uop_ftq_idx => [:mmios_0, :io_req_bits_uop_ftq_idx]
  port :io_req_0_bits_uop_edge_inst => [:mmios_0, :io_req_bits_uop_edge_inst]
  port :io_req_0_bits_uop_pc_lob => [:mmios_0, :io_req_bits_uop_pc_lob]
  port :io_req_0_bits_uop_taken => [:mmios_0, :io_req_bits_uop_taken]
  port :io_req_0_bits_uop_imm_packed => [:mmios_0, :io_req_bits_uop_imm_packed]
  port :io_req_0_bits_uop_csr_addr => [:mmios_0, :io_req_bits_uop_csr_addr]
  port :io_req_0_bits_uop_rob_idx => [:mmios_0, :io_req_bits_uop_rob_idx]
  port :io_req_0_bits_uop_ldq_idx => [:mmios_0, :io_req_bits_uop_ldq_idx]
  port :io_req_0_bits_uop_stq_idx => [:mmios_0, :io_req_bits_uop_stq_idx]
  port :io_req_0_bits_uop_rxq_idx => [:mmios_0, :io_req_bits_uop_rxq_idx]
  port :io_req_0_bits_uop_pdst => [:mmios_0, :io_req_bits_uop_pdst]
  port :io_req_0_bits_uop_prs1 => [:mmios_0, :io_req_bits_uop_prs1]
  port :io_req_0_bits_uop_prs2 => [:mmios_0, :io_req_bits_uop_prs2]
  port :io_req_0_bits_uop_prs3 => [:mmios_0, :io_req_bits_uop_prs3]
  port :io_req_0_bits_uop_ppred => [:mmios_0, :io_req_bits_uop_ppred]
  port :io_req_0_bits_uop_prs1_busy => [:mmios_0, :io_req_bits_uop_prs1_busy]
  port :io_req_0_bits_uop_prs2_busy => [:mmios_0, :io_req_bits_uop_prs2_busy]
  port :io_req_0_bits_uop_prs3_busy => [:mmios_0, :io_req_bits_uop_prs3_busy]
  port :io_req_0_bits_uop_ppred_busy => [:mmios_0, :io_req_bits_uop_ppred_busy]
  port :io_req_0_bits_uop_stale_pdst => [:mmios_0, :io_req_bits_uop_stale_pdst]
  port :io_req_0_bits_uop_exception => [:mmios_0, :io_req_bits_uop_exception]
  port :io_req_0_bits_uop_exc_cause => [:mmios_0, :io_req_bits_uop_exc_cause]
  port :io_req_0_bits_uop_bypassable => [:mmios_0, :io_req_bits_uop_bypassable]
  port :io_req_0_bits_uop_mem_cmd => [:mmios_0, :io_req_bits_uop_mem_cmd]
  port :io_req_0_bits_uop_mem_size => [:mmios_0, :io_req_bits_uop_mem_size]
  port :io_req_0_bits_uop_mem_signed => [:mmios_0, :io_req_bits_uop_mem_signed]
  port :io_req_0_bits_uop_is_fence => [:mmios_0, :io_req_bits_uop_is_fence]
  port :io_req_0_bits_uop_is_fencei => [:mmios_0, :io_req_bits_uop_is_fencei]
  port :io_req_0_bits_uop_is_amo => [:mmios_0, :io_req_bits_uop_is_amo]
  port :io_req_0_bits_uop_uses_ldq => [:mmios_0, :io_req_bits_uop_uses_ldq]
  port :io_req_0_bits_uop_uses_stq => [:mmios_0, :io_req_bits_uop_uses_stq]
  port :io_req_0_bits_uop_is_sys_pc2epc => [:mmios_0, :io_req_bits_uop_is_sys_pc2epc]
  port :io_req_0_bits_uop_is_unique => [:mmios_0, :io_req_bits_uop_is_unique]
  port :io_req_0_bits_uop_flush_on_commit => [:mmios_0, :io_req_bits_uop_flush_on_commit]
  port :io_req_0_bits_uop_ldst_is_rs1 => [:mmios_0, :io_req_bits_uop_ldst_is_rs1]
  port :io_req_0_bits_uop_ldst => [:mmios_0, :io_req_bits_uop_ldst]
  port :io_req_0_bits_uop_lrs1 => [:mmios_0, :io_req_bits_uop_lrs1]
  port :io_req_0_bits_uop_lrs2 => [:mmios_0, :io_req_bits_uop_lrs2]
  port :io_req_0_bits_uop_lrs3 => [:mmios_0, :io_req_bits_uop_lrs3]
  port :io_req_0_bits_uop_ldst_val => [:mmios_0, :io_req_bits_uop_ldst_val]
  port :io_req_0_bits_uop_dst_rtype => [:mmios_0, :io_req_bits_uop_dst_rtype]
  port :io_req_0_bits_uop_lrs1_rtype => [:mmios_0, :io_req_bits_uop_lrs1_rtype]
  port :io_req_0_bits_uop_lrs2_rtype => [:mmios_0, :io_req_bits_uop_lrs2_rtype]
  port :io_req_0_bits_uop_frs3_en => [:mmios_0, :io_req_bits_uop_frs3_en]
  port :io_req_0_bits_uop_fp_val => [:mmios_0, :io_req_bits_uop_fp_val]
  port :io_req_0_bits_uop_fp_single => [:mmios_0, :io_req_bits_uop_fp_single]
  port :io_req_0_bits_uop_xcpt_pf_if => [:mmios_0, :io_req_bits_uop_xcpt_pf_if]
  port :io_req_0_bits_uop_xcpt_ae_if => [:mmios_0, :io_req_bits_uop_xcpt_ae_if]
  port :io_req_0_bits_uop_xcpt_ma_if => [:mmios_0, :io_req_bits_uop_xcpt_ma_if]
  port :io_req_0_bits_uop_bp_debug_if => [:mmios_0, :io_req_bits_uop_bp_debug_if]
  port :io_req_0_bits_uop_bp_xcpt_if => [:mmios_0, :io_req_bits_uop_bp_xcpt_if]
  port :io_req_0_bits_uop_debug_fsrc => [:mmios_0, :io_req_bits_uop_debug_fsrc]
  port :io_req_0_bits_uop_debug_tsrc => [:mmios_0, :io_req_bits_uop_debug_tsrc]
  port :io_req_0_bits_addr => [:mmios_0, :io_req_bits_addr]
  port :io_req_0_bits_data => [:mmios_0, :io_req_bits_data]
  port :io_req_0_bits_is_hella => [:mmios_0, :io_req_bits_is_hella]
  port :_resp_arb_io_in_2_ready => [:mmios_0, :io_resp_ready]
  port [:mmios_0, :io_resp_valid] => :_mmios_0_io_resp_valid
  port [:mmios_0, :io_resp_bits_uop_uopc] => :_mmios_0_io_resp_bits_uop_uopc
  port [:mmios_0, :io_resp_bits_uop_inst] => :_mmios_0_io_resp_bits_uop_inst
  port [:mmios_0, :io_resp_bits_uop_debug_inst] => :_mmios_0_io_resp_bits_uop_debug_inst
  port [:mmios_0, :io_resp_bits_uop_is_rvc] => :_mmios_0_io_resp_bits_uop_is_rvc
  port [:mmios_0, :io_resp_bits_uop_debug_pc] => :_mmios_0_io_resp_bits_uop_debug_pc
  port [:mmios_0, :io_resp_bits_uop_iq_type] => :_mmios_0_io_resp_bits_uop_iq_type
  port [:mmios_0, :io_resp_bits_uop_fu_code] => :_mmios_0_io_resp_bits_uop_fu_code
  port [:mmios_0, :io_resp_bits_uop_ctrl_br_type] => :_mmios_0_io_resp_bits_uop_ctrl_br_type
  port [:mmios_0, :io_resp_bits_uop_ctrl_op1_sel] => :_mmios_0_io_resp_bits_uop_ctrl_op1_sel
  port [:mmios_0, :io_resp_bits_uop_ctrl_op2_sel] => :_mmios_0_io_resp_bits_uop_ctrl_op2_sel
  port [:mmios_0, :io_resp_bits_uop_ctrl_imm_sel] => :_mmios_0_io_resp_bits_uop_ctrl_imm_sel
  port [:mmios_0, :io_resp_bits_uop_ctrl_op_fcn] => :_mmios_0_io_resp_bits_uop_ctrl_op_fcn
  port [:mmios_0, :io_resp_bits_uop_ctrl_fcn_dw] => :_mmios_0_io_resp_bits_uop_ctrl_fcn_dw
  port [:mmios_0, :io_resp_bits_uop_ctrl_csr_cmd] => :_mmios_0_io_resp_bits_uop_ctrl_csr_cmd
  port [:mmios_0, :io_resp_bits_uop_ctrl_is_load] => :_mmios_0_io_resp_bits_uop_ctrl_is_load
  port [:mmios_0, :io_resp_bits_uop_ctrl_is_sta] => :_mmios_0_io_resp_bits_uop_ctrl_is_sta
  port [:mmios_0, :io_resp_bits_uop_ctrl_is_std] => :_mmios_0_io_resp_bits_uop_ctrl_is_std
  port [:mmios_0, :io_resp_bits_uop_iw_state] => :_mmios_0_io_resp_bits_uop_iw_state
  port [:mmios_0, :io_resp_bits_uop_iw_p1_poisoned] => :_mmios_0_io_resp_bits_uop_iw_p1_poisoned
  port [:mmios_0, :io_resp_bits_uop_iw_p2_poisoned] => :_mmios_0_io_resp_bits_uop_iw_p2_poisoned
  port [:mmios_0, :io_resp_bits_uop_is_br] => :_mmios_0_io_resp_bits_uop_is_br
  port [:mmios_0, :io_resp_bits_uop_is_jalr] => :_mmios_0_io_resp_bits_uop_is_jalr
  port [:mmios_0, :io_resp_bits_uop_is_jal] => :_mmios_0_io_resp_bits_uop_is_jal
  port [:mmios_0, :io_resp_bits_uop_is_sfb] => :_mmios_0_io_resp_bits_uop_is_sfb
  port [:mmios_0, :io_resp_bits_uop_br_mask] => :_mmios_0_io_resp_bits_uop_br_mask
  port [:mmios_0, :io_resp_bits_uop_br_tag] => :_mmios_0_io_resp_bits_uop_br_tag
  port [:mmios_0, :io_resp_bits_uop_ftq_idx] => :_mmios_0_io_resp_bits_uop_ftq_idx
  port [:mmios_0, :io_resp_bits_uop_edge_inst] => :_mmios_0_io_resp_bits_uop_edge_inst
  port [:mmios_0, :io_resp_bits_uop_pc_lob] => :_mmios_0_io_resp_bits_uop_pc_lob
  port [:mmios_0, :io_resp_bits_uop_taken] => :_mmios_0_io_resp_bits_uop_taken
  port [:mmios_0, :io_resp_bits_uop_imm_packed] => :_mmios_0_io_resp_bits_uop_imm_packed
  port [:mmios_0, :io_resp_bits_uop_csr_addr] => :_mmios_0_io_resp_bits_uop_csr_addr
  port [:mmios_0, :io_resp_bits_uop_rob_idx] => :_mmios_0_io_resp_bits_uop_rob_idx
  port [:mmios_0, :io_resp_bits_uop_ldq_idx] => :_mmios_0_io_resp_bits_uop_ldq_idx
  port [:mmios_0, :io_resp_bits_uop_stq_idx] => :_mmios_0_io_resp_bits_uop_stq_idx
  port [:mmios_0, :io_resp_bits_uop_rxq_idx] => :_mmios_0_io_resp_bits_uop_rxq_idx
  port [:mmios_0, :io_resp_bits_uop_pdst] => :_mmios_0_io_resp_bits_uop_pdst
  port [:mmios_0, :io_resp_bits_uop_prs1] => :_mmios_0_io_resp_bits_uop_prs1
  port [:mmios_0, :io_resp_bits_uop_prs2] => :_mmios_0_io_resp_bits_uop_prs2
  port [:mmios_0, :io_resp_bits_uop_prs3] => :_mmios_0_io_resp_bits_uop_prs3
  port [:mmios_0, :io_resp_bits_uop_ppred] => :_mmios_0_io_resp_bits_uop_ppred
  port [:mmios_0, :io_resp_bits_uop_prs1_busy] => :_mmios_0_io_resp_bits_uop_prs1_busy
  port [:mmios_0, :io_resp_bits_uop_prs2_busy] => :_mmios_0_io_resp_bits_uop_prs2_busy
  port [:mmios_0, :io_resp_bits_uop_prs3_busy] => :_mmios_0_io_resp_bits_uop_prs3_busy
  port [:mmios_0, :io_resp_bits_uop_ppred_busy] => :_mmios_0_io_resp_bits_uop_ppred_busy
  port [:mmios_0, :io_resp_bits_uop_stale_pdst] => :_mmios_0_io_resp_bits_uop_stale_pdst
  port [:mmios_0, :io_resp_bits_uop_exception] => :_mmios_0_io_resp_bits_uop_exception
  port [:mmios_0, :io_resp_bits_uop_exc_cause] => :_mmios_0_io_resp_bits_uop_exc_cause
  port [:mmios_0, :io_resp_bits_uop_bypassable] => :_mmios_0_io_resp_bits_uop_bypassable
  port [:mmios_0, :io_resp_bits_uop_mem_cmd] => :_mmios_0_io_resp_bits_uop_mem_cmd
  port [:mmios_0, :io_resp_bits_uop_mem_size] => :_mmios_0_io_resp_bits_uop_mem_size
  port [:mmios_0, :io_resp_bits_uop_mem_signed] => :_mmios_0_io_resp_bits_uop_mem_signed
  port [:mmios_0, :io_resp_bits_uop_is_fence] => :_mmios_0_io_resp_bits_uop_is_fence
  port [:mmios_0, :io_resp_bits_uop_is_fencei] => :_mmios_0_io_resp_bits_uop_is_fencei
  port [:mmios_0, :io_resp_bits_uop_is_amo] => :_mmios_0_io_resp_bits_uop_is_amo
  port [:mmios_0, :io_resp_bits_uop_uses_ldq] => :_mmios_0_io_resp_bits_uop_uses_ldq
  port [:mmios_0, :io_resp_bits_uop_uses_stq] => :_mmios_0_io_resp_bits_uop_uses_stq
  port [:mmios_0, :io_resp_bits_uop_is_sys_pc2epc] => :_mmios_0_io_resp_bits_uop_is_sys_pc2epc
  port [:mmios_0, :io_resp_bits_uop_is_unique] => :_mmios_0_io_resp_bits_uop_is_unique
  port [:mmios_0, :io_resp_bits_uop_flush_on_commit] => :_mmios_0_io_resp_bits_uop_flush_on_commit
  port [:mmios_0, :io_resp_bits_uop_ldst_is_rs1] => :_mmios_0_io_resp_bits_uop_ldst_is_rs1
  port [:mmios_0, :io_resp_bits_uop_ldst] => :_mmios_0_io_resp_bits_uop_ldst
  port [:mmios_0, :io_resp_bits_uop_lrs1] => :_mmios_0_io_resp_bits_uop_lrs1
  port [:mmios_0, :io_resp_bits_uop_lrs2] => :_mmios_0_io_resp_bits_uop_lrs2
  port [:mmios_0, :io_resp_bits_uop_lrs3] => :_mmios_0_io_resp_bits_uop_lrs3
  port [:mmios_0, :io_resp_bits_uop_ldst_val] => :_mmios_0_io_resp_bits_uop_ldst_val
  port [:mmios_0, :io_resp_bits_uop_dst_rtype] => :_mmios_0_io_resp_bits_uop_dst_rtype
  port [:mmios_0, :io_resp_bits_uop_lrs1_rtype] => :_mmios_0_io_resp_bits_uop_lrs1_rtype
  port [:mmios_0, :io_resp_bits_uop_lrs2_rtype] => :_mmios_0_io_resp_bits_uop_lrs2_rtype
  port [:mmios_0, :io_resp_bits_uop_frs3_en] => :_mmios_0_io_resp_bits_uop_frs3_en
  port [:mmios_0, :io_resp_bits_uop_fp_val] => :_mmios_0_io_resp_bits_uop_fp_val
  port [:mmios_0, :io_resp_bits_uop_fp_single] => :_mmios_0_io_resp_bits_uop_fp_single
  port [:mmios_0, :io_resp_bits_uop_xcpt_pf_if] => :_mmios_0_io_resp_bits_uop_xcpt_pf_if
  port [:mmios_0, :io_resp_bits_uop_xcpt_ae_if] => :_mmios_0_io_resp_bits_uop_xcpt_ae_if
  port [:mmios_0, :io_resp_bits_uop_xcpt_ma_if] => :_mmios_0_io_resp_bits_uop_xcpt_ma_if
  port [:mmios_0, :io_resp_bits_uop_bp_debug_if] => :_mmios_0_io_resp_bits_uop_bp_debug_if
  port [:mmios_0, :io_resp_bits_uop_bp_xcpt_if] => :_mmios_0_io_resp_bits_uop_bp_xcpt_if
  port [:mmios_0, :io_resp_bits_uop_debug_fsrc] => :_mmios_0_io_resp_bits_uop_debug_fsrc
  port [:mmios_0, :io_resp_bits_uop_debug_tsrc] => :_mmios_0_io_resp_bits_uop_debug_tsrc
  port [:mmios_0, :io_resp_bits_data] => :_mmios_0_io_resp_bits_data
  port [:mmios_0, :io_resp_bits_is_hella] => :_mmios_0_io_resp_bits_is_hella
  port :mmios_0_io_mem_access_ready => [:mmios_0, :io_mem_access_ready]
  port [:mmios_0, :io_mem_access_valid] => :_mmios_0_io_mem_access_valid
  port [:mmios_0, :io_mem_access_bits_opcode] => :_mmios_0_io_mem_access_bits_opcode
  port [:mmios_0, :io_mem_access_bits_param] => :_mmios_0_io_mem_access_bits_param
  port [:mmios_0, :io_mem_access_bits_size] => :_mmios_0_io_mem_access_bits_size
  port [:mmios_0, :io_mem_access_bits_source] => :_mmios_0_io_mem_access_bits_source
  port [:mmios_0, :io_mem_access_bits_address] => :_mmios_0_io_mem_access_bits_address
  port [:mmios_0, :io_mem_access_bits_mask] => :_mmios_0_io_mem_access_bits_mask
  port [:mmios_0, :io_mem_access_bits_data] => :_mmios_0_io_mem_access_bits_data
  port :mmios_0_io_mem_ack_valid => [:mmios_0, :io_mem_ack_valid]
  port :io_mem_grant_bits_data => [:mmios_0, :io_mem_ack_bits_data]

  instance :respq, BranchKillableQueue2
  port :clock => [:respq, :clock]
  port :reset => [:respq, :reset]
  port [:respq, :io_enq_ready] => :_respq_io_enq_ready
  port :_resp_arb_io_out_valid => [:respq, :io_enq_valid]
  port :_resp_arb_io_out_bits_uop_uopc => [:respq, :io_enq_bits_uop_uopc]
  port :_resp_arb_io_out_bits_uop_inst => [:respq, :io_enq_bits_uop_inst]
  port :_resp_arb_io_out_bits_uop_debug_inst => [:respq, :io_enq_bits_uop_debug_inst]
  port :_resp_arb_io_out_bits_uop_is_rvc => [:respq, :io_enq_bits_uop_is_rvc]
  port :_resp_arb_io_out_bits_uop_debug_pc => [:respq, :io_enq_bits_uop_debug_pc]
  port :_resp_arb_io_out_bits_uop_iq_type => [:respq, :io_enq_bits_uop_iq_type]
  port :_resp_arb_io_out_bits_uop_fu_code => [:respq, :io_enq_bits_uop_fu_code]
  port :_resp_arb_io_out_bits_uop_ctrl_br_type => [:respq, :io_enq_bits_uop_ctrl_br_type]
  port :_resp_arb_io_out_bits_uop_ctrl_op1_sel => [:respq, :io_enq_bits_uop_ctrl_op1_sel]
  port :_resp_arb_io_out_bits_uop_ctrl_op2_sel => [:respq, :io_enq_bits_uop_ctrl_op2_sel]
  port :_resp_arb_io_out_bits_uop_ctrl_imm_sel => [:respq, :io_enq_bits_uop_ctrl_imm_sel]
  port :_resp_arb_io_out_bits_uop_ctrl_op_fcn => [:respq, :io_enq_bits_uop_ctrl_op_fcn]
  port :_resp_arb_io_out_bits_uop_ctrl_fcn_dw => [:respq, :io_enq_bits_uop_ctrl_fcn_dw]
  port :_resp_arb_io_out_bits_uop_ctrl_csr_cmd => [:respq, :io_enq_bits_uop_ctrl_csr_cmd]
  port :_resp_arb_io_out_bits_uop_ctrl_is_load => [:respq, :io_enq_bits_uop_ctrl_is_load]
  port :_resp_arb_io_out_bits_uop_ctrl_is_sta => [:respq, :io_enq_bits_uop_ctrl_is_sta]
  port :_resp_arb_io_out_bits_uop_ctrl_is_std => [:respq, :io_enq_bits_uop_ctrl_is_std]
  port :_resp_arb_io_out_bits_uop_iw_state => [:respq, :io_enq_bits_uop_iw_state]
  port :_resp_arb_io_out_bits_uop_iw_p1_poisoned => [:respq, :io_enq_bits_uop_iw_p1_poisoned]
  port :_resp_arb_io_out_bits_uop_iw_p2_poisoned => [:respq, :io_enq_bits_uop_iw_p2_poisoned]
  port :_resp_arb_io_out_bits_uop_is_br => [:respq, :io_enq_bits_uop_is_br]
  port :_resp_arb_io_out_bits_uop_is_jalr => [:respq, :io_enq_bits_uop_is_jalr]
  port :_resp_arb_io_out_bits_uop_is_jal => [:respq, :io_enq_bits_uop_is_jal]
  port :_resp_arb_io_out_bits_uop_is_sfb => [:respq, :io_enq_bits_uop_is_sfb]
  port :_resp_arb_io_out_bits_uop_br_mask => [:respq, :io_enq_bits_uop_br_mask]
  port :_resp_arb_io_out_bits_uop_br_tag => [:respq, :io_enq_bits_uop_br_tag]
  port :_resp_arb_io_out_bits_uop_ftq_idx => [:respq, :io_enq_bits_uop_ftq_idx]
  port :_resp_arb_io_out_bits_uop_edge_inst => [:respq, :io_enq_bits_uop_edge_inst]
  port :_resp_arb_io_out_bits_uop_pc_lob => [:respq, :io_enq_bits_uop_pc_lob]
  port :_resp_arb_io_out_bits_uop_taken => [:respq, :io_enq_bits_uop_taken]
  port :_resp_arb_io_out_bits_uop_imm_packed => [:respq, :io_enq_bits_uop_imm_packed]
  port :_resp_arb_io_out_bits_uop_csr_addr => [:respq, :io_enq_bits_uop_csr_addr]
  port :_resp_arb_io_out_bits_uop_rob_idx => [:respq, :io_enq_bits_uop_rob_idx]
  port :_resp_arb_io_out_bits_uop_ldq_idx => [:respq, :io_enq_bits_uop_ldq_idx]
  port :_resp_arb_io_out_bits_uop_stq_idx => [:respq, :io_enq_bits_uop_stq_idx]
  port :_resp_arb_io_out_bits_uop_rxq_idx => [:respq, :io_enq_bits_uop_rxq_idx]
  port :_resp_arb_io_out_bits_uop_pdst => [:respq, :io_enq_bits_uop_pdst]
  port :_resp_arb_io_out_bits_uop_prs1 => [:respq, :io_enq_bits_uop_prs1]
  port :_resp_arb_io_out_bits_uop_prs2 => [:respq, :io_enq_bits_uop_prs2]
  port :_resp_arb_io_out_bits_uop_prs3 => [:respq, :io_enq_bits_uop_prs3]
  port :_resp_arb_io_out_bits_uop_ppred => [:respq, :io_enq_bits_uop_ppred]
  port :_resp_arb_io_out_bits_uop_prs1_busy => [:respq, :io_enq_bits_uop_prs1_busy]
  port :_resp_arb_io_out_bits_uop_prs2_busy => [:respq, :io_enq_bits_uop_prs2_busy]
  port :_resp_arb_io_out_bits_uop_prs3_busy => [:respq, :io_enq_bits_uop_prs3_busy]
  port :_resp_arb_io_out_bits_uop_ppred_busy => [:respq, :io_enq_bits_uop_ppred_busy]
  port :_resp_arb_io_out_bits_uop_stale_pdst => [:respq, :io_enq_bits_uop_stale_pdst]
  port :_resp_arb_io_out_bits_uop_exception => [:respq, :io_enq_bits_uop_exception]
  port :_resp_arb_io_out_bits_uop_exc_cause => [:respq, :io_enq_bits_uop_exc_cause]
  port :_resp_arb_io_out_bits_uop_bypassable => [:respq, :io_enq_bits_uop_bypassable]
  port :_resp_arb_io_out_bits_uop_mem_cmd => [:respq, :io_enq_bits_uop_mem_cmd]
  port :_resp_arb_io_out_bits_uop_mem_size => [:respq, :io_enq_bits_uop_mem_size]
  port :_resp_arb_io_out_bits_uop_mem_signed => [:respq, :io_enq_bits_uop_mem_signed]
  port :_resp_arb_io_out_bits_uop_is_fence => [:respq, :io_enq_bits_uop_is_fence]
  port :_resp_arb_io_out_bits_uop_is_fencei => [:respq, :io_enq_bits_uop_is_fencei]
  port :_resp_arb_io_out_bits_uop_is_amo => [:respq, :io_enq_bits_uop_is_amo]
  port :_resp_arb_io_out_bits_uop_uses_ldq => [:respq, :io_enq_bits_uop_uses_ldq]
  port :_resp_arb_io_out_bits_uop_uses_stq => [:respq, :io_enq_bits_uop_uses_stq]
  port :_resp_arb_io_out_bits_uop_is_sys_pc2epc => [:respq, :io_enq_bits_uop_is_sys_pc2epc]
  port :_resp_arb_io_out_bits_uop_is_unique => [:respq, :io_enq_bits_uop_is_unique]
  port :_resp_arb_io_out_bits_uop_flush_on_commit => [:respq, :io_enq_bits_uop_flush_on_commit]
  port :_resp_arb_io_out_bits_uop_ldst_is_rs1 => [:respq, :io_enq_bits_uop_ldst_is_rs1]
  port :_resp_arb_io_out_bits_uop_ldst => [:respq, :io_enq_bits_uop_ldst]
  port :_resp_arb_io_out_bits_uop_lrs1 => [:respq, :io_enq_bits_uop_lrs1]
  port :_resp_arb_io_out_bits_uop_lrs2 => [:respq, :io_enq_bits_uop_lrs2]
  port :_resp_arb_io_out_bits_uop_lrs3 => [:respq, :io_enq_bits_uop_lrs3]
  port :_resp_arb_io_out_bits_uop_ldst_val => [:respq, :io_enq_bits_uop_ldst_val]
  port :_resp_arb_io_out_bits_uop_dst_rtype => [:respq, :io_enq_bits_uop_dst_rtype]
  port :_resp_arb_io_out_bits_uop_lrs1_rtype => [:respq, :io_enq_bits_uop_lrs1_rtype]
  port :_resp_arb_io_out_bits_uop_lrs2_rtype => [:respq, :io_enq_bits_uop_lrs2_rtype]
  port :_resp_arb_io_out_bits_uop_frs3_en => [:respq, :io_enq_bits_uop_frs3_en]
  port :_resp_arb_io_out_bits_uop_fp_val => [:respq, :io_enq_bits_uop_fp_val]
  port :_resp_arb_io_out_bits_uop_fp_single => [:respq, :io_enq_bits_uop_fp_single]
  port :_resp_arb_io_out_bits_uop_xcpt_pf_if => [:respq, :io_enq_bits_uop_xcpt_pf_if]
  port :_resp_arb_io_out_bits_uop_xcpt_ae_if => [:respq, :io_enq_bits_uop_xcpt_ae_if]
  port :_resp_arb_io_out_bits_uop_xcpt_ma_if => [:respq, :io_enq_bits_uop_xcpt_ma_if]
  port :_resp_arb_io_out_bits_uop_bp_debug_if => [:respq, :io_enq_bits_uop_bp_debug_if]
  port :_resp_arb_io_out_bits_uop_bp_xcpt_if => [:respq, :io_enq_bits_uop_bp_xcpt_if]
  port :_resp_arb_io_out_bits_uop_debug_fsrc => [:respq, :io_enq_bits_uop_debug_fsrc]
  port :_resp_arb_io_out_bits_uop_debug_tsrc => [:respq, :io_enq_bits_uop_debug_tsrc]
  port :_resp_arb_io_out_bits_data => [:respq, :io_enq_bits_data]
  port :_resp_arb_io_out_bits_is_hella => [:respq, :io_enq_bits_is_hella]
  port :io_resp_ready => [:respq, :io_deq_ready]
  port [:respq, :io_deq_valid] => :io_resp_valid
  port [:respq, :io_deq_bits_uop_br_mask] => :io_resp_bits_uop_br_mask
  port [:respq, :io_deq_bits_uop_ldq_idx] => :io_resp_bits_uop_ldq_idx
  port [:respq, :io_deq_bits_uop_stq_idx] => :io_resp_bits_uop_stq_idx
  port [:respq, :io_deq_bits_uop_is_amo] => :io_resp_bits_uop_is_amo
  port [:respq, :io_deq_bits_uop_uses_ldq] => :io_resp_bits_uop_uses_ldq
  port [:respq, :io_deq_bits_uop_uses_stq] => :io_resp_bits_uop_uses_stq
  port [:respq, :io_deq_bits_data] => :io_resp_bits_data
  port [:respq, :io_deq_bits_is_hella] => :io_resp_bits_is_hella
  port :io_brupdate_b1_resolve_mask => [:respq, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:respq, :io_brupdate_b1_mispredict_mask]
  port :io_exception => [:respq, :io_flush]

  sequential clock: :clock do
    _sdq_val_1 = ((_replay_arb_io_out_bits_uop_mem_cmd == lit(1, width: 5)) | (_replay_arb_io_out_bits_uop_mem_cmd == lit(17, width: 5)))
    _sdq_val_2 = ((_sdq_val_1 | (_replay_arb_io_out_bits_uop_mem_cmd == lit(7, width: 5))) | (_replay_arb_io_out_bits_uop_mem_cmd == lit(4, width: 5)))
    _sdq_val_3 = ((_sdq_val_2 | (_replay_arb_io_out_bits_uop_mem_cmd == lit(9, width: 5))) | (_replay_arb_io_out_bits_uop_mem_cmd == lit(10, width: 5)))
    _sdq_val_4 = ((_sdq_val_3 | (_replay_arb_io_out_bits_uop_mem_cmd == lit(11, width: 5))) | (_replay_arb_io_out_bits_uop_mem_cmd == lit(8, width: 5)))
    _sdq_val_5 = ((_sdq_val_4 | (_replay_arb_io_out_bits_uop_mem_cmd == lit(12, width: 5))) | (_replay_arb_io_out_bits_uop_mem_cmd == lit(13, width: 5)))
    _sdq_val_6 = ((_sdq_val_5 | (_replay_arb_io_out_bits_uop_mem_cmd == lit(14, width: 5))) | (_replay_arb_io_out_bits_uop_mem_cmd == lit(15, width: 5)))
    _sdq_val_7 = (~(_sdq_val_T[16..0] & ((io_replay_ready & _replay_arb_io_out_valid) & _sdq_val_6).replicate(17)))
    _sdq_val_8 = mux(_sdq_val_T_6[14], lit(0x4000, width: 17), mux(_sdq_val_T_6[15], lit(0x8000, width: 17), cat(_sdq_val_T_6[16], lit(0, width: 16))))
    _sdq_val_9 = mux(_sdq_val_T_6[12], lit(0x1000, width: 17), mux(_sdq_val_T_6[13], lit(0x2000, width: 17), _sdq_val_8))
    _sdq_val_10 = mux(_sdq_val_T_6[10], lit(0x400, width: 17), mux(_sdq_val_T_6[11], lit(0x800, width: 17), _sdq_val_9))
    _sdq_val_11 = mux(_sdq_val_T_6[8], lit(0x100, width: 17), mux(_sdq_val_T_6[9], lit(0x200, width: 17), _sdq_val_10))
    _sdq_val_12 = mux(_sdq_val_T_6[6], lit(64, width: 17), mux(_sdq_val_T_6[7], lit(128, width: 17), _sdq_val_11))
    _sdq_val_13 = mux(_sdq_val_T_6[3], lit(8, width: 17), mux(_sdq_val_T_6[4], lit(16, width: 17), mux(_sdq_val_T_6[5], lit(32, width: 17), _sdq_val_12)))
    _sdq_val_14 = mux(_sdq_val_T_6[0], lit(1, width: 17), mux(_sdq_val_T_6[1], lit(2, width: 17), mux(_sdq_val_T_6[2], lit(4, width: 17), _sdq_val_13)))
    _sdq_val_15 = mux((_replay_arb_io_out_valid | sdq_enq), ((_sdq_val_7 & sdq_val) | (_sdq_val_14 & sdq_enq.replicate(17))), sdq_val)
    sdq_val <= mux(reset, lit(0, width: 17), _sdq_val_15)
    mshr_head <= mux(reset, lit(0, width: 1), mux((pri_rdy & pri_val), (mshr_head - lit(1, width: 1)), mshr_head))
    _beatsleft_16 = mux((winner_2 & (~_mmios_0_io_mem_access_bits_opcode[2])), (~_decode_T_6[11..3]), lit(0, width: 9))
    _beatsleft_17 = mux((idle & io_mem_acquire_ready), _beatsleft_16, (beatsLeft - cat(lit(0, width: 8), (io_mem_acquire_ready & io_mem_acquire_valid_0))))
    beatsLeft <= mux(reset, lit(0, width: 9), _beatsleft_17)
    state_0 <= mux(reset, lit(0, width: 1), mux(idle, _mshrs_0_io_mem_acquire_valid, state_0))
    state_1 <= mux(reset, lit(0, width: 1), mux(idle, winner_1, state_1))
    state_2 <= mux(reset, lit(0, width: 1), mux(idle, winner_2, state_2))
    _beatsleft_1_18 = ((~((~beatsLeft_1) & io_mem_finish_ready)) & (beatsLeft_1 - (io_mem_finish_ready & io_mem_finish_valid_0)))
    beatsLeft_1 <= mux(reset, lit(0, width: 1), _beatsleft_1_18)
    state_1_0 <= mux(reset, lit(0, width: 1), mux(beatsLeft_1, state_1_0, _mshrs_0_io_mem_finish_valid))
    state_1_1 <= mux(reset, lit(0, width: 1), mux(beatsLeft_1, state_1_1, winner_1_1))
    mshr_alloc_idx_REG <= ((~(_mshrs_0_io_req_pri_rdy & (~mshr_head))) & (_mshrs_1_io_req_pri_rdy | (~_mshrs_0_io_req_pri_rdy)))
  end

  behavior do
    _cacheable_19 = cat(
      io_req_0_bits_addr[31], (io_req_0_bits_addr[27..26] ^ lit(2, width: 2)), io_req_0_bits_addr[16]
    )
    cacheable <= ((_cacheable_19 == lit(0, width: 4)) | io_req_0_bits_addr[31])
    _sdq_alloc_id_T_1 <= (~sdq_val[15..0])
    _sdq_alloc_id_20 = mux(_sdq_alloc_id_T_1[14], lit(14, width: 5), mux(_sdq_alloc_id_T_1[15], lit(15, width: 5), lit(16, width: 5)))
    _sdq_alloc_id_21 = mux(_sdq_alloc_id_T_1[12], lit(12, width: 5), mux(_sdq_alloc_id_T_1[13], lit(13, width: 5), _sdq_alloc_id_20))
    _sdq_alloc_id_22 = mux(_sdq_alloc_id_T_1[10], lit(10, width: 5), mux(_sdq_alloc_id_T_1[11], lit(11, width: 5), _sdq_alloc_id_21))
    _sdq_alloc_id_23 = mux(_sdq_alloc_id_T_1[8], lit(8, width: 5), mux(_sdq_alloc_id_T_1[9], lit(9, width: 5), _sdq_alloc_id_22))
    _sdq_alloc_id_24 = mux(_sdq_alloc_id_T_1[6], lit(6, width: 5), mux(_sdq_alloc_id_T_1[7], lit(7, width: 5), _sdq_alloc_id_23))
    _sdq_alloc_id_25 = mux(_sdq_alloc_id_T_1[4], lit(4, width: 5), mux(_sdq_alloc_id_T_1[5], lit(5, width: 5), _sdq_alloc_id_24))
    _sdq_alloc_id_26 = mux(_sdq_alloc_id_T_1[2], lit(2, width: 5), mux(_sdq_alloc_id_T_1[3], lit(3, width: 5), _sdq_alloc_id_25))
    sdq_alloc_id <= mux(_sdq_alloc_id_T_1[0], lit(0, width: 5), mux(_sdq_alloc_id_T_1[1], lit(1, width: 5), _sdq_alloc_id_26))
    sdq_rdy <= (sdq_val != lit(0x1ffff, width: 17))
    _sdq_enq_27 = ((io_req_0_bits_uop_mem_cmd == lit(1, width: 5)) | (io_req_0_bits_uop_mem_cmd == lit(17, width: 5)))
    _sdq_enq_28 = ((_sdq_enq_27 | (io_req_0_bits_uop_mem_cmd == lit(7, width: 5))) | (io_req_0_bits_uop_mem_cmd == lit(4, width: 5)))
    _sdq_enq_29 = ((_sdq_enq_28 | (io_req_0_bits_uop_mem_cmd == lit(9, width: 5))) | (io_req_0_bits_uop_mem_cmd == lit(10, width: 5)))
    _sdq_enq_30 = ((_sdq_enq_29 | (io_req_0_bits_uop_mem_cmd == lit(11, width: 5))) | (io_req_0_bits_uop_mem_cmd == lit(8, width: 5)))
    _sdq_enq_31 = ((_sdq_enq_30 | (io_req_0_bits_uop_mem_cmd == lit(12, width: 5))) | (io_req_0_bits_uop_mem_cmd == lit(13, width: 5)))
    _sdq_enq_32 = ((_sdq_enq_31 | (io_req_0_bits_uop_mem_cmd == lit(14, width: 5))) | (io_req_0_bits_uop_mem_cmd == lit(15, width: 5)))
    sdq_enq <= (((io_req_0_ready_0 & io_req_0_valid) & cacheable) & _sdq_enq_32)
    _GEN <= ((~_lb_write_arb_io_out_valid) & _lb_read_arb_io_out_valid)
    lb_read_data <= mux((_lb_write_arb_io_out_valid | (~_GEN)), lit(0, width: 64), _lb_ext_R0_data)
    tag_match_0 <= (((idx_matches_0_0 & _mshrs_0_io_tag_valid) & _tag_matches_0_0_T_1) | ((idx_matches_0_1 & _mshrs_1_io_tag_valid) & _tag_matches_0_1_T_1))
    idx_match_0 <= (idx_matches_0_0 | idx_matches_0_1)
    _mshr_io_req_sec_val_T_4 <= (io_req_0_valid & sdq_rdy)
    pri_val <= ((_mshr_io_req_sec_val_T_4 & cacheable) & (~idx_match_0))
    idx_matches_0_0 <= (_mshrs_0_io_idx_valid & (_mshrs_0_io_idx_bits == io_req_0_bits_addr[11..6]))
    _tag_matches_0_0_T_1 <= (_mshrs_0_io_tag_bits == io_req_0_bits_addr[39..12])
    _way_matches_0_0_T <= (_mshrs_0_io_way_bits == io_req_0_bits_way_en)
    mshrs_0_io_req_sec_val <= (((_mshr_io_req_sec_val_T_4 & tag_match_0) & idx_matches_0_0) & cacheable)
    _GEN_0 <= (io_mem_grant_bits_source == lit(0, width: 2))
    idx_matches_0_1 <= (_mshrs_1_io_idx_valid & (_mshrs_1_io_idx_bits == io_req_0_bits_addr[11..6]))
    _tag_matches_0_1_T_1 <= (_mshrs_1_io_tag_bits == io_req_0_bits_addr[39..12])
    _way_matches_0_1_T <= (_mshrs_1_io_way_bits == io_req_0_bits_way_en)
    pri_rdy <= mux(mshr_alloc_idx_REG, _mshrs_1_io_req_pri_rdy, ((~mshr_alloc_idx_REG) & _mshrs_0_io_req_pri_rdy))
    mshrs_1_io_req_sec_val <= (((_mshr_io_req_sec_val_T_4 & tag_match_0) & idx_matches_0_1) & cacheable)
    _GEN_1 <= (io_mem_grant_bits_source == lit(1, width: 2))
    idle <= (beatsLeft == lit(0, width: 9))
    _GEN_2 <= (_mshrs_1_io_mem_acquire_valid | _mshrs_0_io_mem_acquire_valid)
    winner_1 <= ((~_mshrs_0_io_mem_acquire_valid) & _mshrs_1_io_mem_acquire_valid)
    winner_2 <= ((~_GEN_2) & _mmios_0_io_mem_access_valid)
    _io_mem_acquire_valid_T <= (_mshrs_0_io_mem_acquire_valid | _mshrs_1_io_mem_acquire_valid)
    muxState_0 <= mux(idle, _mshrs_0_io_mem_acquire_valid, state_0)
    muxState_1 <= mux(idle, winner_1, state_1)
    muxState_2 <= mux(idle, winner_2, state_2)
    _io_mem_acquire_valid_0_33 = (((state_0 & _mshrs_0_io_mem_acquire_valid) | (state_1 & _mshrs_1_io_mem_acquire_valid)) | (state_2 & _mmios_0_io_mem_access_valid))
    io_mem_acquire_valid_0 <= mux(idle, (_io_mem_acquire_valid_T | _mmios_0_io_mem_access_valid), _io_mem_acquire_valid_0_33)
    _GEN_3 <= (muxState_0 | muxState_1)
    winner_1_1 <= ((~_mshrs_0_io_mem_finish_valid) & _mshrs_1_io_mem_finish_valid)
    _io_mem_finish_valid_T <= (_mshrs_0_io_mem_finish_valid | _mshrs_1_io_mem_finish_valid)
    io_mem_finish_valid_0 <= mux(beatsLeft_1, ((state_1_0 & _mshrs_0_io_mem_finish_valid) | (state_1_1 & _mshrs_1_io_mem_finish_valid)), _io_mem_finish_valid_T)
    _io_req_0_ready_0_34 = ((_mshrs_0_io_req_sec_rdy & mshrs_0_io_req_sec_val) | (_mshrs_1_io_req_sec_rdy & mshrs_1_io_req_sec_val))
    io_req_0_ready_0 <= mux(cacheable, (sdq_rdy & mux(idx_match_0, (tag_match_0 & _io_req_0_ready_0_34), pri_rdy)), _mmios_0_io_req_ready)
    _sdq_val_T_6 <= (~sdq_val)
    _sdq_val_T <= (lit(1, width: 32) << _replay_arb_io_out_bits_sdq_id)
    _decode_T_6 <= (lit(0xfff, width: 27) << _mmios_0_io_mem_access_bits_size)
    io_req_0_ready <= io_req_0_ready_0
    _io_secondary_miss_0_35 = (((idx_matches_0_0 & _mshrs_0_io_way_valid) & _way_matches_0_0_T) | ((idx_matches_0_1 & _mshrs_1_io_way_valid) & _way_matches_0_1_T))
    io_secondary_miss_0 <= ((idx_match_0 & _io_secondary_miss_0_35) & (~tag_match_0))
    io_block_hit_0 <= (idx_match_0 & tag_match_0)
    io_mem_acquire_valid <= io_mem_acquire_valid_0
    io_mem_acquire_bits_opcode <= (mux(_GEN_3, lit(6, width: 3), lit(0, width: 3)) | mux(muxState_2, _mmios_0_io_mem_access_bits_opcode, lit(0, width: 3)))
    _io_mem_acquire_bits_param_36 = (mux(muxState_0, _mshrs_0_io_mem_acquire_bits_param, lit(0, width: 3)) | mux(muxState_1, _mshrs_1_io_mem_acquire_bits_param, lit(0, width: 3)))
    io_mem_acquire_bits_param <= (_io_mem_acquire_bits_param_36 | mux(muxState_2, _mmios_0_io_mem_access_bits_param, lit(0, width: 3)))
    io_mem_acquire_bits_size <= (mux(_GEN_3, lit(6, width: 4), lit(0, width: 4)) | mux(muxState_2, _mmios_0_io_mem_access_bits_size, lit(0, width: 4)))
    _io_mem_acquire_bits_source_37 = (mux(muxState_0, _mshrs_0_io_mem_acquire_bits_source, lit(0, width: 2)) | mux(muxState_1, _mshrs_1_io_mem_acquire_bits_source, lit(0, width: 2)))
    io_mem_acquire_bits_source <= (_io_mem_acquire_bits_source_37 | mux(muxState_2, _mmios_0_io_mem_access_bits_source, lit(0, width: 2)))
    _io_mem_acquire_bits_address_38 = (mux(muxState_0, _mshrs_0_io_mem_acquire_bits_address, lit(0, width: 32)) | mux(muxState_1, _mshrs_1_io_mem_acquire_bits_address, lit(0, width: 32)))
    io_mem_acquire_bits_address <= (_io_mem_acquire_bits_address_38 | mux(muxState_2, _mmios_0_io_mem_access_bits_address, lit(0, width: 32)))
    io_mem_acquire_bits_mask <= ((muxState_0.replicate(8) | muxState_1.replicate(8)) | mux(muxState_2, _mmios_0_io_mem_access_bits_mask, lit(0, width: 8)))
    io_mem_acquire_bits_data <= mux(muxState_2, _mmios_0_io_mem_access_bits_data, lit(0, width: 64))
    io_mem_grant_ready <= (reduce_and(io_mem_grant_bits_source) | mux(_GEN_1, _mshrs_1_io_mem_grant_ready, (_GEN_0 & _mshrs_0_io_mem_grant_ready)))
    io_mem_finish_valid <= io_mem_finish_valid_0
    _io_mem_finish_bits_sink_39 = mux(mux(beatsLeft_1, state_1_0, _mshrs_0_io_mem_finish_valid), _mshrs_0_io_mem_finish_bits_sink, lit(0, width: 3))
    _io_mem_finish_bits_sink_40 = mux(mux(beatsLeft_1, state_1_1, winner_1_1), _mshrs_1_io_mem_finish_bits_sink, lit(0, width: 3))
    io_mem_finish_bits_sink <= (_io_mem_finish_bits_sink_39 | _io_mem_finish_bits_sink_40)
    io_replay_valid <= _replay_arb_io_out_valid
    io_replay_bits_uop_mem_cmd <= _replay_arb_io_out_bits_uop_mem_cmd
    io_fence_rdy <= (~(((~_mmios_0_io_req_ready) | (~_mshrs_1_io_req_pri_rdy)) | (~_mshrs_0_io_req_pri_rdy)))
    _io_probe_rdy_41 = ((((~_mshrs_1_io_probe_rdy) & idx_matches_0_1) & io_req_is_probe_0) | (((~_mshrs_0_io_probe_rdy) & idx_matches_0_0) & io_req_is_probe_0))
    io_probe_rdy <= (~_io_probe_rdy_41)
    sdq_ext_R0_en <= lit(1, width: 1)
    lb_ext_R0_addr <= cat(_lb_read_arb_io_out_bits_id, _lb_read_arb_io_out_bits_offset)
    lb_ext_R0_en <= ((~_lb_write_arb_io_out_valid) & _GEN)
    lb_ext_W0_addr <= cat(_lb_write_arb_io_out_bits_id, _lb_write_arb_io_out_bits_offset)
    lb_read_arb_io_out_ready <= (~_lb_write_arb_io_out_valid)
    wb_req_arb_io_in_0_bits_voluntary <= lit(1, width: 1)
    wb_req_arb_io_in_1_bits_voluntary <= lit(1, width: 1)
    mshrs_0_io_id <= lit(0, width: 1)
    mshrs_0_io_req_pri_val <= ((~mshr_alloc_idx_REG) & pri_val)
    _mshrs_0_io_clear_prefetch_42 = ((io_clear_all & (~io_req_0_valid)) | (((io_req_0_valid & idx_matches_0_0) & cacheable) & (~tag_match_0)))
    mshrs_0_io_clear_prefetch <= (_mshrs_0_io_clear_prefetch_42 | (io_req_is_probe_0 & idx_matches_0_0))
    mshrs_0_io_mem_acquire_ready <= (io_mem_acquire_ready & (idle | state_0))
    mshrs_0_io_mem_grant_valid <= (_GEN_0 & io_mem_grant_valid)
    mshrs_0_io_mem_finish_ready <= (io_mem_finish_ready & ((~beatsLeft_1) | state_1_0))
    mshrs_0_io_lb_write_ready <= lit(1, width: 1)
    mshrs_1_io_id <= lit(1, width: 1)
    mshrs_1_io_req_pri_val <= (mshr_alloc_idx_REG & pri_val)
    _mshrs_1_io_clear_prefetch_43 = ((io_clear_all & (~io_req_0_valid)) | (((io_req_0_valid & idx_matches_0_1) & cacheable) & (~tag_match_0)))
    mshrs_1_io_clear_prefetch <= (_mshrs_1_io_clear_prefetch_43 | (io_req_is_probe_0 & idx_matches_0_1))
    mshrs_1_io_mem_acquire_ready <= (io_mem_acquire_ready & mux(idle, (~_mshrs_0_io_mem_acquire_valid), state_1))
    mshrs_1_io_mem_grant_valid <= (_GEN_1 & io_mem_grant_valid)
    mshrs_1_io_mem_finish_ready <= (io_mem_finish_ready & mux(beatsLeft_1, state_1_1, (~_mshrs_0_io_mem_finish_valid)))
    mmio_alloc_arb_io_out_ready <= (io_req_0_valid & (~cacheable))
    mmios_0_io_mem_access_ready <= (io_mem_acquire_ready & mux(idle, (~_GEN_2), state_2))
    mmios_0_io_mem_ack_valid <= (io_mem_grant_valid & reduce_and(io_mem_grant_bits_source))
  end
end
