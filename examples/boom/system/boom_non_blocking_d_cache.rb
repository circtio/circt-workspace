# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomNonBlockingDCache.sv:64 (fixed configuration)
class BoomNonBlockingDCache < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomNonBlockingDCache"
  end

  input :clock
  input :reset
  input :auto_out_a_ready
  output :auto_out_a_valid
  output :auto_out_a_bits_opcode, width: 3
  output :auto_out_a_bits_param, width: 3
  output :auto_out_a_bits_size, width: 4
  output :auto_out_a_bits_source, width: 2
  output :auto_out_a_bits_address, width: 32
  output :auto_out_a_bits_mask, width: 8
  output :auto_out_a_bits_data, width: 64
  output :auto_out_b_ready
  input :auto_out_b_valid
  input :auto_out_b_bits_param, width: 2
  input :auto_out_b_bits_size, width: 4
  input :auto_out_b_bits_source, width: 2
  input :auto_out_b_bits_address, width: 32
  input :auto_out_c_ready
  output :auto_out_c_valid
  output :auto_out_c_bits_opcode, width: 3
  output :auto_out_c_bits_param, width: 3
  output :auto_out_c_bits_size, width: 4
  output :auto_out_c_bits_source, width: 2
  output :auto_out_c_bits_address, width: 32
  output :auto_out_c_bits_data, width: 64
  output :auto_out_d_ready
  input :auto_out_d_valid
  input :auto_out_d_bits_opcode, width: 3
  input :auto_out_d_bits_param, width: 2
  input :auto_out_d_bits_size, width: 4
  input :auto_out_d_bits_source, width: 2
  input :auto_out_d_bits_sink, width: 3
  input :auto_out_d_bits_data, width: 64
  input :auto_out_e_ready
  output :auto_out_e_valid
  output :auto_out_e_bits_sink, width: 3
  output :io_lsu_req_ready
  input :io_lsu_req_valid
  input :io_lsu_req_bits_0_valid
  input :io_lsu_req_bits_0_bits_uop_uopc, width: 7
  input :io_lsu_req_bits_0_bits_uop_inst, width: 32
  input :io_lsu_req_bits_0_bits_uop_debug_inst, width: 32
  input :io_lsu_req_bits_0_bits_uop_is_rvc
  input :io_lsu_req_bits_0_bits_uop_debug_pc, width: 40
  input :io_lsu_req_bits_0_bits_uop_iq_type, width: 3
  input :io_lsu_req_bits_0_bits_uop_fu_code, width: 10
  input :io_lsu_req_bits_0_bits_uop_ctrl_br_type, width: 4
  input :io_lsu_req_bits_0_bits_uop_ctrl_op1_sel, width: 2
  input :io_lsu_req_bits_0_bits_uop_ctrl_op2_sel, width: 3
  input :io_lsu_req_bits_0_bits_uop_ctrl_imm_sel, width: 3
  input :io_lsu_req_bits_0_bits_uop_ctrl_op_fcn, width: 5
  input :io_lsu_req_bits_0_bits_uop_ctrl_fcn_dw
  input :io_lsu_req_bits_0_bits_uop_ctrl_csr_cmd, width: 3
  input :io_lsu_req_bits_0_bits_uop_ctrl_is_load
  input :io_lsu_req_bits_0_bits_uop_ctrl_is_sta
  input :io_lsu_req_bits_0_bits_uop_ctrl_is_std
  input :io_lsu_req_bits_0_bits_uop_iw_state, width: 2
  input :io_lsu_req_bits_0_bits_uop_iw_p1_poisoned
  input :io_lsu_req_bits_0_bits_uop_iw_p2_poisoned
  input :io_lsu_req_bits_0_bits_uop_is_br
  input :io_lsu_req_bits_0_bits_uop_is_jalr
  input :io_lsu_req_bits_0_bits_uop_is_jal
  input :io_lsu_req_bits_0_bits_uop_is_sfb
  input :io_lsu_req_bits_0_bits_uop_br_mask, width: 8
  input :io_lsu_req_bits_0_bits_uop_br_tag, width: 3
  input :io_lsu_req_bits_0_bits_uop_ftq_idx, width: 4
  input :io_lsu_req_bits_0_bits_uop_edge_inst
  input :io_lsu_req_bits_0_bits_uop_pc_lob, width: 6
  input :io_lsu_req_bits_0_bits_uop_taken
  input :io_lsu_req_bits_0_bits_uop_imm_packed, width: 20
  input :io_lsu_req_bits_0_bits_uop_csr_addr, width: 12
  input :io_lsu_req_bits_0_bits_uop_rob_idx, width: 5
  input :io_lsu_req_bits_0_bits_uop_ldq_idx, width: 3
  input :io_lsu_req_bits_0_bits_uop_stq_idx, width: 3
  input :io_lsu_req_bits_0_bits_uop_rxq_idx, width: 2
  input :io_lsu_req_bits_0_bits_uop_pdst, width: 6
  input :io_lsu_req_bits_0_bits_uop_prs1, width: 6
  input :io_lsu_req_bits_0_bits_uop_prs2, width: 6
  input :io_lsu_req_bits_0_bits_uop_prs3, width: 6
  input :io_lsu_req_bits_0_bits_uop_ppred, width: 4
  input :io_lsu_req_bits_0_bits_uop_prs1_busy
  input :io_lsu_req_bits_0_bits_uop_prs2_busy
  input :io_lsu_req_bits_0_bits_uop_prs3_busy
  input :io_lsu_req_bits_0_bits_uop_ppred_busy
  input :io_lsu_req_bits_0_bits_uop_stale_pdst, width: 6
  input :io_lsu_req_bits_0_bits_uop_exception
  input :io_lsu_req_bits_0_bits_uop_exc_cause, width: 64
  input :io_lsu_req_bits_0_bits_uop_bypassable
  input :io_lsu_req_bits_0_bits_uop_mem_cmd, width: 5
  input :io_lsu_req_bits_0_bits_uop_mem_size, width: 2
  input :io_lsu_req_bits_0_bits_uop_mem_signed
  input :io_lsu_req_bits_0_bits_uop_is_fence
  input :io_lsu_req_bits_0_bits_uop_is_fencei
  input :io_lsu_req_bits_0_bits_uop_is_amo
  input :io_lsu_req_bits_0_bits_uop_uses_ldq
  input :io_lsu_req_bits_0_bits_uop_uses_stq
  input :io_lsu_req_bits_0_bits_uop_is_sys_pc2epc
  input :io_lsu_req_bits_0_bits_uop_is_unique
  input :io_lsu_req_bits_0_bits_uop_flush_on_commit
  input :io_lsu_req_bits_0_bits_uop_ldst_is_rs1
  input :io_lsu_req_bits_0_bits_uop_ldst, width: 6
  input :io_lsu_req_bits_0_bits_uop_lrs1, width: 6
  input :io_lsu_req_bits_0_bits_uop_lrs2, width: 6
  input :io_lsu_req_bits_0_bits_uop_lrs3, width: 6
  input :io_lsu_req_bits_0_bits_uop_ldst_val
  input :io_lsu_req_bits_0_bits_uop_dst_rtype, width: 2
  input :io_lsu_req_bits_0_bits_uop_lrs1_rtype, width: 2
  input :io_lsu_req_bits_0_bits_uop_lrs2_rtype, width: 2
  input :io_lsu_req_bits_0_bits_uop_frs3_en
  input :io_lsu_req_bits_0_bits_uop_fp_val
  input :io_lsu_req_bits_0_bits_uop_fp_single
  input :io_lsu_req_bits_0_bits_uop_xcpt_pf_if
  input :io_lsu_req_bits_0_bits_uop_xcpt_ae_if
  input :io_lsu_req_bits_0_bits_uop_xcpt_ma_if
  input :io_lsu_req_bits_0_bits_uop_bp_debug_if
  input :io_lsu_req_bits_0_bits_uop_bp_xcpt_if
  input :io_lsu_req_bits_0_bits_uop_debug_fsrc, width: 2
  input :io_lsu_req_bits_0_bits_uop_debug_tsrc, width: 2
  input :io_lsu_req_bits_0_bits_addr, width: 40
  input :io_lsu_req_bits_0_bits_data, width: 64
  input :io_lsu_req_bits_0_bits_is_hella
  input :io_lsu_s1_kill_0
  output :io_lsu_resp_0_valid
  output :io_lsu_resp_0_bits_uop_ldq_idx, width: 3
  output :io_lsu_resp_0_bits_uop_stq_idx, width: 3
  output :io_lsu_resp_0_bits_uop_is_amo
  output :io_lsu_resp_0_bits_uop_uses_ldq
  output :io_lsu_resp_0_bits_uop_uses_stq
  output :io_lsu_resp_0_bits_data, width: 64
  output :io_lsu_resp_0_bits_is_hella
  output :io_lsu_nack_0_valid
  output :io_lsu_nack_0_bits_uop_ldq_idx, width: 3
  output :io_lsu_nack_0_bits_uop_stq_idx, width: 3
  output :io_lsu_nack_0_bits_uop_uses_ldq
  output :io_lsu_nack_0_bits_uop_uses_stq
  output :io_lsu_nack_0_bits_is_hella
  input :io_lsu_brupdate_b1_resolve_mask, width: 8
  input :io_lsu_brupdate_b1_mispredict_mask, width: 8
  input :io_lsu_exception
  input :io_lsu_release_ready
  output :io_lsu_release_valid
  output :io_lsu_release_bits_address, width: 32
  input :io_lsu_force_order
  output :io_lsu_ordered
  output :io_lsu_perf_acquire
  output :io_lsu_perf_release

  wire :amoalu_io_lhs, width: 64
  wire :nodeOut_c_valid
  wire :mshrs_io_req_0_valid
  wire :s2_tag_match_way_0, width: 4
  wire :wb_io_data_req_ready
  wire :_amoalu_io_out, width: 64
  wire :_lsu_release_arb_io_in_0_ready
  wire :_lsu_release_arb_io_in_1_ready
  wire :_wbArb_io_in_0_ready
  wire :_wbArb_io_in_1_ready
  wire :_wbArb_io_out_valid
  wire :_wbArb_io_out_bits_tag, width: 20
  wire :_wbArb_io_out_bits_idx, width: 6
  wire :_wbArb_io_out_bits_param, width: 3
  wire :_wbArb_io_out_bits_way_en, width: 4
  wire :_wbArb_io_out_bits_voluntary
  wire :_lfsr_prng_io_out_0
  wire :_lfsr_prng_io_out_1
  wire :_dataReadArb_io_in_1_ready
  wire :_dataReadArb_io_in_2_ready
  wire :_dataReadArb_io_out_valid
  wire :_dataReadArb_io_out_bits_req_0_way_en, width: 4
  wire :_dataReadArb_io_out_bits_req_0_addr, width: 12
  wire :_dataReadArb_io_out_bits_valid_0
  wire :_dataWriteArb_io_in_1_ready
  wire :_dataWriteArb_io_out_valid
  wire :_dataWriteArb_io_out_bits_way_en, width: 4
  wire :_dataWriteArb_io_out_bits_addr, width: 12
  wire :_dataWriteArb_io_out_bits_data, width: 64
  wire :_data_io_resp_0_0, width: 64
  wire :_data_io_resp_0_1, width: 64
  wire :_data_io_resp_0_2, width: 64
  wire :_data_io_resp_0_3, width: 64
  wire :_metaReadArb_io_in_0_ready
  wire :_metaReadArb_io_in_1_ready
  wire :_metaReadArb_io_in_2_ready
  wire :_metaReadArb_io_in_3_ready
  wire :_metaReadArb_io_in_4_ready
  wire :_metaReadArb_io_out_valid
  wire :_metaReadArb_io_out_bits_req_0_idx, width: 6
  wire :_metaWriteArb_io_in_0_ready
  wire :_metaWriteArb_io_in_1_ready
  wire :_metaWriteArb_io_out_valid
  wire :_metaWriteArb_io_out_bits_idx, width: 6
  wire :_metaWriteArb_io_out_bits_way_en, width: 4
  wire :_metaWriteArb_io_out_bits_data_coh_state, width: 2
  wire :_metaWriteArb_io_out_bits_data_tag, width: 20
  wire :_meta_0_io_read_ready
  wire :_meta_0_io_write_ready
  wire :_meta_0_io_resp_0_coh_state, width: 2
  wire :_meta_0_io_resp_0_tag, width: 20
  wire :_meta_0_io_resp_1_coh_state, width: 2
  wire :_meta_0_io_resp_1_tag, width: 20
  wire :_meta_0_io_resp_2_coh_state, width: 2
  wire :_meta_0_io_resp_2_tag, width: 20
  wire :_meta_0_io_resp_3_coh_state, width: 2
  wire :_meta_0_io_resp_3_tag, width: 20
  wire :_mshrs_io_req_0_ready
  wire :_mshrs_io_resp_valid
  wire :_mshrs_io_resp_bits_uop_br_mask, width: 8
  wire :_mshrs_io_resp_bits_uop_ldq_idx, width: 3
  wire :_mshrs_io_resp_bits_uop_stq_idx, width: 3
  wire :_mshrs_io_resp_bits_uop_is_amo
  wire :_mshrs_io_resp_bits_uop_uses_ldq
  wire :_mshrs_io_resp_bits_uop_uses_stq
  wire :_mshrs_io_resp_bits_data, width: 64
  wire :_mshrs_io_resp_bits_is_hella
  wire :_mshrs_io_secondary_miss_0
  wire :_mshrs_io_block_hit_0
  wire :_mshrs_io_mem_acquire_valid
  wire :_mshrs_io_mem_acquire_bits_opcode, width: 3
  wire :_mshrs_io_mem_acquire_bits_size, width: 4
  wire :_mshrs_io_mem_grant_ready
  wire :_mshrs_io_refill_valid
  wire :_mshrs_io_refill_bits_way_en, width: 4
  wire :_mshrs_io_refill_bits_addr, width: 12
  wire :_mshrs_io_refill_bits_data, width: 64
  wire :_mshrs_io_meta_write_valid
  wire :_mshrs_io_meta_write_bits_idx, width: 6
  wire :_mshrs_io_meta_write_bits_way_en, width: 4
  wire :_mshrs_io_meta_write_bits_data_coh_state, width: 2
  wire :_mshrs_io_meta_write_bits_data_tag, width: 20
  wire :_mshrs_io_meta_read_valid
  wire :_mshrs_io_meta_read_bits_idx, width: 6
  wire :_mshrs_io_meta_read_bits_way_en, width: 4
  wire :_mshrs_io_meta_read_bits_tag, width: 20
  wire :_mshrs_io_replay_valid
  wire :_mshrs_io_replay_bits_uop_uopc, width: 7
  wire :_mshrs_io_replay_bits_uop_inst, width: 32
  wire :_mshrs_io_replay_bits_uop_debug_inst, width: 32
  wire :_mshrs_io_replay_bits_uop_is_rvc
  wire :_mshrs_io_replay_bits_uop_debug_pc, width: 40
  wire :_mshrs_io_replay_bits_uop_iq_type, width: 3
  wire :_mshrs_io_replay_bits_uop_fu_code, width: 10
  wire :_mshrs_io_replay_bits_uop_ctrl_br_type, width: 4
  wire :_mshrs_io_replay_bits_uop_ctrl_op1_sel, width: 2
  wire :_mshrs_io_replay_bits_uop_ctrl_op2_sel, width: 3
  wire :_mshrs_io_replay_bits_uop_ctrl_imm_sel, width: 3
  wire :_mshrs_io_replay_bits_uop_ctrl_op_fcn, width: 5
  wire :_mshrs_io_replay_bits_uop_ctrl_fcn_dw
  wire :_mshrs_io_replay_bits_uop_ctrl_csr_cmd, width: 3
  wire :_mshrs_io_replay_bits_uop_ctrl_is_load
  wire :_mshrs_io_replay_bits_uop_ctrl_is_sta
  wire :_mshrs_io_replay_bits_uop_ctrl_is_std
  wire :_mshrs_io_replay_bits_uop_iw_state, width: 2
  wire :_mshrs_io_replay_bits_uop_iw_p1_poisoned
  wire :_mshrs_io_replay_bits_uop_iw_p2_poisoned
  wire :_mshrs_io_replay_bits_uop_is_br
  wire :_mshrs_io_replay_bits_uop_is_jalr
  wire :_mshrs_io_replay_bits_uop_is_jal
  wire :_mshrs_io_replay_bits_uop_is_sfb
  wire :_mshrs_io_replay_bits_uop_br_mask, width: 8
  wire :_mshrs_io_replay_bits_uop_br_tag, width: 3
  wire :_mshrs_io_replay_bits_uop_ftq_idx, width: 4
  wire :_mshrs_io_replay_bits_uop_edge_inst
  wire :_mshrs_io_replay_bits_uop_pc_lob, width: 6
  wire :_mshrs_io_replay_bits_uop_taken
  wire :_mshrs_io_replay_bits_uop_imm_packed, width: 20
  wire :_mshrs_io_replay_bits_uop_csr_addr, width: 12
  wire :_mshrs_io_replay_bits_uop_rob_idx, width: 5
  wire :_mshrs_io_replay_bits_uop_ldq_idx, width: 3
  wire :_mshrs_io_replay_bits_uop_stq_idx, width: 3
  wire :_mshrs_io_replay_bits_uop_rxq_idx, width: 2
  wire :_mshrs_io_replay_bits_uop_pdst, width: 6
  wire :_mshrs_io_replay_bits_uop_prs1, width: 6
  wire :_mshrs_io_replay_bits_uop_prs2, width: 6
  wire :_mshrs_io_replay_bits_uop_prs3, width: 6
  wire :_mshrs_io_replay_bits_uop_ppred, width: 4
  wire :_mshrs_io_replay_bits_uop_prs1_busy
  wire :_mshrs_io_replay_bits_uop_prs2_busy
  wire :_mshrs_io_replay_bits_uop_prs3_busy
  wire :_mshrs_io_replay_bits_uop_ppred_busy
  wire :_mshrs_io_replay_bits_uop_stale_pdst, width: 6
  wire :_mshrs_io_replay_bits_uop_exception
  wire :_mshrs_io_replay_bits_uop_exc_cause, width: 64
  wire :_mshrs_io_replay_bits_uop_bypassable
  wire :_mshrs_io_replay_bits_uop_mem_cmd, width: 5
  wire :_mshrs_io_replay_bits_uop_mem_size, width: 2
  wire :_mshrs_io_replay_bits_uop_mem_signed
  wire :_mshrs_io_replay_bits_uop_is_fence
  wire :_mshrs_io_replay_bits_uop_is_fencei
  wire :_mshrs_io_replay_bits_uop_is_amo
  wire :_mshrs_io_replay_bits_uop_uses_ldq
  wire :_mshrs_io_replay_bits_uop_uses_stq
  wire :_mshrs_io_replay_bits_uop_is_sys_pc2epc
  wire :_mshrs_io_replay_bits_uop_is_unique
  wire :_mshrs_io_replay_bits_uop_flush_on_commit
  wire :_mshrs_io_replay_bits_uop_ldst_is_rs1
  wire :_mshrs_io_replay_bits_uop_ldst, width: 6
  wire :_mshrs_io_replay_bits_uop_lrs1, width: 6
  wire :_mshrs_io_replay_bits_uop_lrs2, width: 6
  wire :_mshrs_io_replay_bits_uop_lrs3, width: 6
  wire :_mshrs_io_replay_bits_uop_ldst_val
  wire :_mshrs_io_replay_bits_uop_dst_rtype, width: 2
  wire :_mshrs_io_replay_bits_uop_lrs1_rtype, width: 2
  wire :_mshrs_io_replay_bits_uop_lrs2_rtype, width: 2
  wire :_mshrs_io_replay_bits_uop_frs3_en
  wire :_mshrs_io_replay_bits_uop_fp_val
  wire :_mshrs_io_replay_bits_uop_fp_single
  wire :_mshrs_io_replay_bits_uop_xcpt_pf_if
  wire :_mshrs_io_replay_bits_uop_xcpt_ae_if
  wire :_mshrs_io_replay_bits_uop_xcpt_ma_if
  wire :_mshrs_io_replay_bits_uop_bp_debug_if
  wire :_mshrs_io_replay_bits_uop_bp_xcpt_if
  wire :_mshrs_io_replay_bits_uop_debug_fsrc, width: 2
  wire :_mshrs_io_replay_bits_uop_debug_tsrc, width: 2
  wire :_mshrs_io_replay_bits_addr, width: 40
  wire :_mshrs_io_replay_bits_data, width: 64
  wire :_mshrs_io_replay_bits_is_hella
  wire :_mshrs_io_replay_bits_way_en, width: 4
  wire :_mshrs_io_wb_req_valid
  wire :_mshrs_io_wb_req_bits_tag, width: 20
  wire :_mshrs_io_wb_req_bits_idx, width: 6
  wire :_mshrs_io_wb_req_bits_param, width: 3
  wire :_mshrs_io_wb_req_bits_way_en, width: 4
  wire :_mshrs_io_wb_req_bits_voluntary
  wire :_mshrs_io_fence_rdy
  wire :_mshrs_io_probe_rdy
  wire :_prober_io_req_ready
  wire :_prober_io_rep_valid
  wire :_prober_io_rep_bits_param, width: 3
  wire :_prober_io_rep_bits_size, width: 4
  wire :_prober_io_rep_bits_source, width: 2
  wire :_prober_io_rep_bits_address, width: 32
  wire :_prober_io_meta_read_valid
  wire :_prober_io_meta_read_bits_idx, width: 6
  wire :_prober_io_meta_read_bits_tag, width: 20
  wire :_prober_io_meta_write_valid
  wire :_prober_io_meta_write_bits_idx, width: 6
  wire :_prober_io_meta_write_bits_way_en, width: 4
  wire :_prober_io_meta_write_bits_data_coh_state, width: 2
  wire :_prober_io_meta_write_bits_data_tag, width: 20
  wire :_prober_io_wb_req_valid
  wire :_prober_io_wb_req_bits_tag, width: 20
  wire :_prober_io_wb_req_bits_idx, width: 6
  wire :_prober_io_wb_req_bits_param, width: 3
  wire :_prober_io_wb_req_bits_way_en, width: 4
  wire :_prober_io_mshr_wb_rdy
  wire :_prober_io_lsu_release_valid
  wire :_prober_io_lsu_release_bits_address, width: 32
  wire :_prober_io_state_valid
  wire :_prober_io_state_bits, width: 40
  wire :_wb_io_req_ready
  wire :_wb_io_meta_read_valid
  wire :_wb_io_meta_read_bits_idx, width: 6
  wire :_wb_io_meta_read_bits_tag, width: 20
  wire :_wb_io_resp
  wire :_wb_io_idx_valid
  wire :_wb_io_idx_bits, width: 6
  wire :_wb_io_data_req_valid
  wire :_wb_io_data_req_bits_way_en, width: 4
  wire :_wb_io_data_req_bits_addr, width: 12
  wire :_wb_io_release_valid
  wire :_wb_io_release_bits_opcode, width: 3
  wire :_wb_io_release_bits_param, width: 3
  wire :_wb_io_release_bits_address, width: 32
  wire :_wb_io_release_bits_data, width: 64
  wire :_wb_io_lsu_release_valid
  wire :_wb_io_lsu_release_bits_address, width: 32
  wire :io_lsu_req_ready_0
  wire :_wb_fire_T
  wire :_wb_fire_T_1
  wire :s1_req_0_uop_uopc, width: 7
  wire :s1_req_0_uop_inst, width: 32
  wire :s1_req_0_uop_debug_inst, width: 32
  wire :s1_req_0_uop_is_rvc
  wire :s1_req_0_uop_debug_pc, width: 40
  wire :s1_req_0_uop_iq_type, width: 3
  wire :s1_req_0_uop_fu_code, width: 10
  wire :s1_req_0_uop_ctrl_br_type, width: 4
  wire :s1_req_0_uop_ctrl_op1_sel, width: 2
  wire :s1_req_0_uop_ctrl_op2_sel, width: 3
  wire :s1_req_0_uop_ctrl_imm_sel, width: 3
  wire :s1_req_0_uop_ctrl_op_fcn, width: 5
  wire :s1_req_0_uop_ctrl_fcn_dw
  wire :s1_req_0_uop_ctrl_csr_cmd, width: 3
  wire :s1_req_0_uop_ctrl_is_load
  wire :s1_req_0_uop_ctrl_is_sta
  wire :s1_req_0_uop_ctrl_is_std
  wire :s1_req_0_uop_iw_state, width: 2
  wire :s1_req_0_uop_iw_p1_poisoned
  wire :s1_req_0_uop_iw_p2_poisoned
  wire :s1_req_0_uop_is_br
  wire :s1_req_0_uop_is_jalr
  wire :s1_req_0_uop_is_jal
  wire :s1_req_0_uop_is_sfb
  wire :s1_req_0_uop_br_mask, width: 8
  wire :s1_req_0_uop_br_tag, width: 3
  wire :s1_req_0_uop_ftq_idx, width: 4
  wire :s1_req_0_uop_edge_inst
  wire :s1_req_0_uop_pc_lob, width: 6
  wire :s1_req_0_uop_taken
  wire :s1_req_0_uop_imm_packed, width: 20
  wire :s1_req_0_uop_csr_addr, width: 12
  wire :s1_req_0_uop_rob_idx, width: 5
  wire :s1_req_0_uop_ldq_idx, width: 3
  wire :s1_req_0_uop_stq_idx, width: 3
  wire :s1_req_0_uop_rxq_idx, width: 2
  wire :s1_req_0_uop_pdst, width: 6
  wire :s1_req_0_uop_prs1, width: 6
  wire :s1_req_0_uop_prs2, width: 6
  wire :s1_req_0_uop_prs3, width: 6
  wire :s1_req_0_uop_ppred, width: 4
  wire :s1_req_0_uop_prs1_busy
  wire :s1_req_0_uop_prs2_busy
  wire :s1_req_0_uop_prs3_busy
  wire :s1_req_0_uop_ppred_busy
  wire :s1_req_0_uop_stale_pdst, width: 6
  wire :s1_req_0_uop_exception
  wire :s1_req_0_uop_exc_cause, width: 64
  wire :s1_req_0_uop_bypassable
  wire :s1_req_0_uop_mem_cmd, width: 5
  wire :s1_req_0_uop_mem_size, width: 2
  wire :s1_req_0_uop_mem_signed
  wire :s1_req_0_uop_is_fence
  wire :s1_req_0_uop_is_fencei
  wire :s1_req_0_uop_is_amo
  wire :s1_req_0_uop_uses_ldq
  wire :s1_req_0_uop_uses_stq
  wire :s1_req_0_uop_is_sys_pc2epc
  wire :s1_req_0_uop_is_unique
  wire :s1_req_0_uop_flush_on_commit
  wire :s1_req_0_uop_ldst_is_rs1
  wire :s1_req_0_uop_ldst, width: 6
  wire :s1_req_0_uop_lrs1, width: 6
  wire :s1_req_0_uop_lrs2, width: 6
  wire :s1_req_0_uop_lrs3, width: 6
  wire :s1_req_0_uop_ldst_val
  wire :s1_req_0_uop_dst_rtype, width: 2
  wire :s1_req_0_uop_lrs1_rtype, width: 2
  wire :s1_req_0_uop_lrs2_rtype, width: 2
  wire :s1_req_0_uop_frs3_en
  wire :s1_req_0_uop_fp_val
  wire :s1_req_0_uop_fp_single
  wire :s1_req_0_uop_xcpt_pf_if
  wire :s1_req_0_uop_xcpt_ae_if
  wire :s1_req_0_uop_xcpt_ma_if
  wire :s1_req_0_uop_bp_debug_if
  wire :s1_req_0_uop_bp_xcpt_if
  wire :s1_req_0_uop_debug_fsrc, width: 2
  wire :s1_req_0_uop_debug_tsrc, width: 2
  wire :s1_req_0_addr, width: 40
  wire :s1_req_0_data, width: 64
  wire :s1_req_0_is_hella
  wire :s1_valid_REG
  wire :REG
  wire :REG_1
  wire :s1_send_resp_or_nack_0
  wire :s1_type, width: 3
  wire :s1_mshr_meta_read_way_en, width: 4
  wire :s1_replay_way_en, width: 4
  wire :s1_wb_way_en, width: 4
  wire :s2_req_0_uop_uopc, width: 7
  wire :s2_req_0_uop_inst, width: 32
  wire :s2_req_0_uop_debug_inst, width: 32
  wire :s2_req_0_uop_is_rvc
  wire :s2_req_0_uop_debug_pc, width: 40
  wire :s2_req_0_uop_iq_type, width: 3
  wire :s2_req_0_uop_fu_code, width: 10
  wire :s2_req_0_uop_ctrl_br_type, width: 4
  wire :s2_req_0_uop_ctrl_op1_sel, width: 2
  wire :s2_req_0_uop_ctrl_op2_sel, width: 3
  wire :s2_req_0_uop_ctrl_imm_sel, width: 3
  wire :s2_req_0_uop_ctrl_op_fcn, width: 5
  wire :s2_req_0_uop_ctrl_fcn_dw
  wire :s2_req_0_uop_ctrl_csr_cmd, width: 3
  wire :s2_req_0_uop_ctrl_is_load
  wire :s2_req_0_uop_ctrl_is_sta
  wire :s2_req_0_uop_ctrl_is_std
  wire :s2_req_0_uop_iw_state, width: 2
  wire :s2_req_0_uop_iw_p1_poisoned
  wire :s2_req_0_uop_iw_p2_poisoned
  wire :s2_req_0_uop_is_br
  wire :s2_req_0_uop_is_jalr
  wire :s2_req_0_uop_is_jal
  wire :s2_req_0_uop_is_sfb
  wire :s2_req_0_uop_br_mask, width: 8
  wire :s2_req_0_uop_br_tag, width: 3
  wire :s2_req_0_uop_ftq_idx, width: 4
  wire :s2_req_0_uop_edge_inst
  wire :s2_req_0_uop_pc_lob, width: 6
  wire :s2_req_0_uop_taken
  wire :s2_req_0_uop_imm_packed, width: 20
  wire :s2_req_0_uop_csr_addr, width: 12
  wire :s2_req_0_uop_rob_idx, width: 5
  wire :s2_req_0_uop_ldq_idx, width: 3
  wire :s2_req_0_uop_stq_idx, width: 3
  wire :s2_req_0_uop_rxq_idx, width: 2
  wire :s2_req_0_uop_pdst, width: 6
  wire :s2_req_0_uop_prs1, width: 6
  wire :s2_req_0_uop_prs2, width: 6
  wire :s2_req_0_uop_prs3, width: 6
  wire :s2_req_0_uop_ppred, width: 4
  wire :s2_req_0_uop_prs1_busy
  wire :s2_req_0_uop_prs2_busy
  wire :s2_req_0_uop_prs3_busy
  wire :s2_req_0_uop_ppred_busy
  wire :s2_req_0_uop_stale_pdst, width: 6
  wire :s2_req_0_uop_exception
  wire :s2_req_0_uop_exc_cause, width: 64
  wire :s2_req_0_uop_bypassable
  wire :s2_req_0_uop_mem_cmd, width: 5
  wire :s2_req_0_uop_mem_size, width: 2
  wire :s2_req_0_uop_mem_signed
  wire :s2_req_0_uop_is_fence
  wire :s2_req_0_uop_is_fencei
  wire :s2_req_0_uop_is_amo
  wire :s2_req_0_uop_uses_ldq
  wire :s2_req_0_uop_uses_stq
  wire :s2_req_0_uop_is_sys_pc2epc
  wire :s2_req_0_uop_is_unique
  wire :s2_req_0_uop_flush_on_commit
  wire :s2_req_0_uop_ldst_is_rs1
  wire :s2_req_0_uop_ldst, width: 6
  wire :s2_req_0_uop_lrs1, width: 6
  wire :s2_req_0_uop_lrs2, width: 6
  wire :s2_req_0_uop_lrs3, width: 6
  wire :s2_req_0_uop_ldst_val
  wire :s2_req_0_uop_dst_rtype, width: 2
  wire :s2_req_0_uop_lrs1_rtype, width: 2
  wire :s2_req_0_uop_lrs2_rtype, width: 2
  wire :s2_req_0_uop_frs3_en
  wire :s2_req_0_uop_fp_val
  wire :s2_req_0_uop_fp_single
  wire :s2_req_0_uop_xcpt_pf_if
  wire :s2_req_0_uop_xcpt_ae_if
  wire :s2_req_0_uop_xcpt_ma_if
  wire :s2_req_0_uop_bp_debug_if
  wire :s2_req_0_uop_bp_xcpt_if
  wire :s2_req_0_uop_debug_fsrc, width: 2
  wire :s2_req_0_uop_debug_tsrc, width: 2
  wire :s2_req_0_addr, width: 40
  wire :s2_req_0_data, width: 64
  wire :s2_req_0_is_hella
  wire :s2_type, width: 3
  wire :s2_valid_REG
  wire :s2_hit_state_REG_state, width: 2
  wire :s2_hit_state_REG_1_state, width: 2
  wire :s2_hit_state_REG_2_state, width: 2
  wire :s2_hit_state_REG_3_state, width: 2
  wire :s2_hit_state_0_state, width: 2
  wire :_s3_valid_T_1
  wire :_s3_valid_T_2
  wire :_s3_valid_T_4
  wire :_s3_valid_T_6
  wire :_s3_valid_T_7
  wire :_s3_valid_T_8
  wire :_s3_valid_T_9
  wire :_s3_valid_T_13
  wire :_s3_valid_T_14
  wire :_s3_valid_T_15
  wire :_s3_valid_T_16
  wire :_s3_valid_T_17
  wire :_mshrs_io_req_0_valid_T_22
  wire :_mshrs_io_req_0_valid_T_26
  wire :_s2_has_permission_r_T, width: 4
  wire :_s2_new_hit_state_r_T, width: 4
  wire :_s2_new_hit_state_r_T_27, width: 2
  wire :_GEN, width: 32
  wire :_s2_hit_T
  wire :_s2_hit_T_6
  wire :s2_hit_0
  wire :s2_wb_idx_matches_0
  wire :debug_sc_fail_addr, width: 40
  wire :debug_sc_fail_cnt, width: 32
  wire :lrsc_count, width: 7
  wire :lrsc_addr, width: 34
  wire :s2_lr_REG
  wire :s2_sc_REG
  wire :s2_sc
  wire :s2_lrsc_addr_match_0
  wire :s2_sc_fail
  wire :_mshrs_io_req_0_valid_T_10
  wire :s2_data_muxed_0, width: 64
  wire :s2_replaced_way_en_REG, width: 2
  wire :s2_repl_meta_REG_coh_state, width: 2
  wire :s2_repl_meta_REG_tag, width: 20
  wire :s2_repl_meta_REG_1_coh_state, width: 2
  wire :s2_repl_meta_REG_1_tag, width: 20
  wire :s2_repl_meta_REG_2_coh_state, width: 2
  wire :s2_repl_meta_REG_2_tag, width: 20
  wire :s2_repl_meta_REG_3_coh_state, width: 2
  wire :s2_repl_meta_REG_3_tag, width: 20
  wire :_s2_repl_meta_T
  wire :_s2_repl_meta_T_1
  wire :_s2_repl_meta_T_2
  wire :s2_nack_hit_0
  wire :_s3_valid_T
  wire :s2_nack_victim_0
  wire :s2_nack_wb_0
  wire :s2_nack_0
  wire :s2_send_resp_REG
  wire :replace
  wire :_mshrs_io_req_0_valid_T_24
  wire :_mshrs_io_req_0_valid_T_25
  wire :s2_send_resp_0
  wire :s2_send_nack_REG
  wire :s2_send_nack_0
  wire :s2_store_failed
  wire :_io_lsu_nack_0_valid_T_4, width: 8
  wire :_io_lsu_nack_0_valid_T_1
  wire :mshrs_io_meta_resp_bits_REG_0_coh_state, width: 2
  wire :mshrs_io_meta_resp_bits_REG_1_coh_state, width: 2
  wire :mshrs_io_meta_resp_bits_REG_2_coh_state, width: 2
  wire :mshrs_io_meta_resp_bits_REG_3_coh_state, width: 2
  wire :_nodeOut_b_ready_T
  wire :_wb_io_mem_grant_T_1
  wire :nodeOut_d_ready
  wire :beatsLeft, width: 9
  wire :idle
  wire :winner_1
  wire :_nodeOut_c_valid_T
  wire :_io_lsu_perf_release_T
  wire :state_0
  wire :state_1
  wire :muxState_0
  wire :muxState_1
  wire :_nodeOut_c_bits_T_14, width: 4
  wire :_nodeOut_c_bits_T_20, width: 3
  wire :_io_lsu_perf_release_beats1_decode_T, width: 27
  wire :io_lsu_perf_release_beats1, width: 9
  wire :io_lsu_perf_release_counter, width: 9
  wire :_io_lsu_perf_acquire_T
  wire :_io_lsu_perf_acquire_beats1_decode_T, width: 27
  wire :io_lsu_perf_acquire_beats1, width: 9
  wire :io_lsu_perf_acquire_counter, width: 9
  wire :cache_resp_0_valid
  wire :cache_resp_0_bits_data_zeroed, width: 32
  wire :cache_resp_0_bits_data_zeroed_1, width: 16
  wire :cache_resp_0_bits_data_zeroed_2, width: 8
  wire :resp_0_bits_uop_uses_ldq
  wire :io_lsu_nack_0_valid_0
  wire :s3_req_addr, width: 40
  wire :s3_req_data, width: 64
  wire :s3_valid
  wire :s4_req_addr, width: 40
  wire :s4_req_data, width: 64
  wire :s4_valid
  wire :s5_req_addr, width: 40
  wire :s5_req_data, width: 64
  wire :s5_valid
  wire :_amoalu_io_mask_T, width: 2
  wire :_amoalu_io_mask_T_1, width: 4
  wire :s3_way, width: 4
  wire :_GEN_0
  wire :wb_fire
  wire :prober_fire
  wire :_s1_valid_T_7
  wire :_s0_send_resp_or_nack_T_1
  wire :_s0_type_T_1
  wire :_GEN_1
  wire :s0_req_0_uop_br_mask, width: 8
  wire :s0_req_0_uop_uses_ldq
  wire :s0_req_0_uop_uses_stq
  wire :s1_nack_0
  wire :s2_lr
  wire :_GEN_2
  wire :wb_io_mem_grant
  wire :wb_io_release_ready
  wire :prober_io_req_valid
  wire :prober_io_rep_ready
  wire :prober_io_wb_rdy
  wire :mshrs_io_req_0_bits_uop_br_mask, width: 8
  wire :mshrs_io_req_0_bits_tag_match
  wire :mshrs_io_req_0_bits_old_meta_coh_state, width: 2
  wire :mshrs_io_req_0_bits_old_meta_tag, width: 20
  wire :mshrs_io_req_0_bits_way_en, width: 4
  wire :mshrs_io_req_is_probe_0
  wire :mshrs_io_resp_ready
  wire :mshrs_io_mem_grant_valid
  wire :mshrs_io_meta_resp_valid
  wire :mshrs_io_meta_resp_bits_coh_state, width: 2
  wire :meta_0_io_write_valid
  wire :metaReadArb_io_in_0_bits_req_0_idx, width: 6
  wire :metaReadArb_io_in_4_bits_req_0_idx, width: 6
  wire :data_io_read_0_valid
  wire :dataWriteArb_io_in_0_bits_addr, width: 12
  wire :dataWriteArb_io_out_ready
  wire :dataReadArb_io_in_0_bits_req_0_addr, width: 12
  wire :dataReadArb_io_in_2_bits_req_0_addr, width: 12
  wire :wbArb_io_in_0_bits_voluntary
  wire :amoalu_io_mask, width: 8

  instance :wb, BoomWritebackUnit
  port :clock => [:wb, :clock]
  port :reset => [:wb, :reset]
  port [:wb, :io_req_ready] => :_wb_io_req_ready
  port :_wbArb_io_out_valid => [:wb, :io_req_valid]
  port :_wbArb_io_out_bits_tag => [:wb, :io_req_bits_tag]
  port :_wbArb_io_out_bits_idx => [:wb, :io_req_bits_idx]
  port :_wbArb_io_out_bits_param => [:wb, :io_req_bits_param]
  port :_wbArb_io_out_bits_way_en => [:wb, :io_req_bits_way_en]
  port :_wbArb_io_out_bits_voluntary => [:wb, :io_req_bits_voluntary]
  port :wb_io_data_req_ready => [:wb, :io_meta_read_ready]
  port [:wb, :io_meta_read_valid] => :_wb_io_meta_read_valid
  port [:wb, :io_meta_read_bits_idx] => :_wb_io_meta_read_bits_idx
  port [:wb, :io_meta_read_bits_tag] => :_wb_io_meta_read_bits_tag
  port [:wb, :io_resp] => :_wb_io_resp
  port [:wb, :io_idx_valid] => :_wb_io_idx_valid
  port [:wb, :io_idx_bits] => :_wb_io_idx_bits
  port :wb_io_data_req_ready => [:wb, :io_data_req_ready]
  port [:wb, :io_data_req_valid] => :_wb_io_data_req_valid
  port [:wb, :io_data_req_bits_way_en] => :_wb_io_data_req_bits_way_en
  port [:wb, :io_data_req_bits_addr] => :_wb_io_data_req_bits_addr
  port :s2_data_muxed_0 => [:wb, :io_data_resp]
  port :wb_io_mem_grant => [:wb, :io_mem_grant]
  port :wb_io_release_ready => [:wb, :io_release_ready]
  port [:wb, :io_release_valid] => :_wb_io_release_valid
  port [:wb, :io_release_bits_opcode] => :_wb_io_release_bits_opcode
  port [:wb, :io_release_bits_param] => :_wb_io_release_bits_param
  port [:wb, :io_release_bits_address] => :_wb_io_release_bits_address
  port [:wb, :io_release_bits_data] => :_wb_io_release_bits_data
  port :_lsu_release_arb_io_in_0_ready => [:wb, :io_lsu_release_ready]
  port [:wb, :io_lsu_release_valid] => :_wb_io_lsu_release_valid
  port [:wb, :io_lsu_release_bits_address] => :_wb_io_lsu_release_bits_address

  instance :prober, BoomProbeUnit
  port :clock => [:prober, :clock]
  port :reset => [:prober, :reset]
  port [:prober, :io_req_ready] => :_prober_io_req_ready
  port :prober_io_req_valid => [:prober, :io_req_valid]
  port :auto_out_b_bits_param => [:prober, :io_req_bits_param]
  port :auto_out_b_bits_size => [:prober, :io_req_bits_size]
  port :auto_out_b_bits_source => [:prober, :io_req_bits_source]
  port :auto_out_b_bits_address => [:prober, :io_req_bits_address]
  port :prober_io_rep_ready => [:prober, :io_rep_ready]
  port [:prober, :io_rep_valid] => :_prober_io_rep_valid
  port [:prober, :io_rep_bits_param] => :_prober_io_rep_bits_param
  port [:prober, :io_rep_bits_size] => :_prober_io_rep_bits_size
  port [:prober, :io_rep_bits_source] => :_prober_io_rep_bits_source
  port [:prober, :io_rep_bits_address] => :_prober_io_rep_bits_address
  port :_metaReadArb_io_in_1_ready => [:prober, :io_meta_read_ready]
  port [:prober, :io_meta_read_valid] => :_prober_io_meta_read_valid
  port [:prober, :io_meta_read_bits_idx] => :_prober_io_meta_read_bits_idx
  port [:prober, :io_meta_read_bits_tag] => :_prober_io_meta_read_bits_tag
  port :_metaWriteArb_io_in_1_ready => [:prober, :io_meta_write_ready]
  port [:prober, :io_meta_write_valid] => :_prober_io_meta_write_valid
  port [:prober, :io_meta_write_bits_idx] => :_prober_io_meta_write_bits_idx
  port [:prober, :io_meta_write_bits_way_en] => :_prober_io_meta_write_bits_way_en
  port [:prober, :io_meta_write_bits_data_coh_state] => :_prober_io_meta_write_bits_data_coh_state
  port [:prober, :io_meta_write_bits_data_tag] => :_prober_io_meta_write_bits_data_tag
  port :_wbArb_io_in_0_ready => [:prober, :io_wb_req_ready]
  port [:prober, :io_wb_req_valid] => :_prober_io_wb_req_valid
  port [:prober, :io_wb_req_bits_tag] => :_prober_io_wb_req_bits_tag
  port [:prober, :io_wb_req_bits_idx] => :_prober_io_wb_req_bits_idx
  port [:prober, :io_wb_req_bits_param] => :_prober_io_wb_req_bits_param
  port [:prober, :io_wb_req_bits_way_en] => :_prober_io_wb_req_bits_way_en
  port :s2_tag_match_way_0 => [:prober, :io_way_en]
  port :prober_io_wb_rdy => [:prober, :io_wb_rdy]
  port :_mshrs_io_probe_rdy => [:prober, :io_mshr_rdy]
  port [:prober, :io_mshr_wb_rdy] => :_prober_io_mshr_wb_rdy
  port :s2_hit_state_0_state => [:prober, :io_block_state_state]
  port :_lsu_release_arb_io_in_1_ready => [:prober, :io_lsu_release_ready]
  port [:prober, :io_lsu_release_valid] => :_prober_io_lsu_release_valid
  port [:prober, :io_lsu_release_bits_address] => :_prober_io_lsu_release_bits_address
  port [:prober, :io_state_valid] => :_prober_io_state_valid
  port [:prober, :io_state_bits] => :_prober_io_state_bits

  instance :mshrs, BoomMshrFile
  port :clock => [:mshrs, :clock]
  port :reset => [:mshrs, :reset]
  port [:mshrs, :io_req_0_ready] => :_mshrs_io_req_0_ready
  port :mshrs_io_req_0_valid => [:mshrs, :io_req_0_valid]
  port :s2_req_0_uop_uopc => [:mshrs, :io_req_0_bits_uop_uopc]
  port :s2_req_0_uop_inst => [:mshrs, :io_req_0_bits_uop_inst]
  port :s2_req_0_uop_debug_inst => [:mshrs, :io_req_0_bits_uop_debug_inst]
  port :s2_req_0_uop_is_rvc => [:mshrs, :io_req_0_bits_uop_is_rvc]
  port :s2_req_0_uop_debug_pc => [:mshrs, :io_req_0_bits_uop_debug_pc]
  port :s2_req_0_uop_iq_type => [:mshrs, :io_req_0_bits_uop_iq_type]
  port :s2_req_0_uop_fu_code => [:mshrs, :io_req_0_bits_uop_fu_code]
  port :s2_req_0_uop_ctrl_br_type => [:mshrs, :io_req_0_bits_uop_ctrl_br_type]
  port :s2_req_0_uop_ctrl_op1_sel => [:mshrs, :io_req_0_bits_uop_ctrl_op1_sel]
  port :s2_req_0_uop_ctrl_op2_sel => [:mshrs, :io_req_0_bits_uop_ctrl_op2_sel]
  port :s2_req_0_uop_ctrl_imm_sel => [:mshrs, :io_req_0_bits_uop_ctrl_imm_sel]
  port :s2_req_0_uop_ctrl_op_fcn => [:mshrs, :io_req_0_bits_uop_ctrl_op_fcn]
  port :s2_req_0_uop_ctrl_fcn_dw => [:mshrs, :io_req_0_bits_uop_ctrl_fcn_dw]
  port :s2_req_0_uop_ctrl_csr_cmd => [:mshrs, :io_req_0_bits_uop_ctrl_csr_cmd]
  port :s2_req_0_uop_ctrl_is_load => [:mshrs, :io_req_0_bits_uop_ctrl_is_load]
  port :s2_req_0_uop_ctrl_is_sta => [:mshrs, :io_req_0_bits_uop_ctrl_is_sta]
  port :s2_req_0_uop_ctrl_is_std => [:mshrs, :io_req_0_bits_uop_ctrl_is_std]
  port :s2_req_0_uop_iw_state => [:mshrs, :io_req_0_bits_uop_iw_state]
  port :s2_req_0_uop_iw_p1_poisoned => [:mshrs, :io_req_0_bits_uop_iw_p1_poisoned]
  port :s2_req_0_uop_iw_p2_poisoned => [:mshrs, :io_req_0_bits_uop_iw_p2_poisoned]
  port :s2_req_0_uop_is_br => [:mshrs, :io_req_0_bits_uop_is_br]
  port :s2_req_0_uop_is_jalr => [:mshrs, :io_req_0_bits_uop_is_jalr]
  port :s2_req_0_uop_is_jal => [:mshrs, :io_req_0_bits_uop_is_jal]
  port :s2_req_0_uop_is_sfb => [:mshrs, :io_req_0_bits_uop_is_sfb]
  port :mshrs_io_req_0_bits_uop_br_mask => [:mshrs, :io_req_0_bits_uop_br_mask]
  port :s2_req_0_uop_br_tag => [:mshrs, :io_req_0_bits_uop_br_tag]
  port :s2_req_0_uop_ftq_idx => [:mshrs, :io_req_0_bits_uop_ftq_idx]
  port :s2_req_0_uop_edge_inst => [:mshrs, :io_req_0_bits_uop_edge_inst]
  port :s2_req_0_uop_pc_lob => [:mshrs, :io_req_0_bits_uop_pc_lob]
  port :s2_req_0_uop_taken => [:mshrs, :io_req_0_bits_uop_taken]
  port :s2_req_0_uop_imm_packed => [:mshrs, :io_req_0_bits_uop_imm_packed]
  port :s2_req_0_uop_csr_addr => [:mshrs, :io_req_0_bits_uop_csr_addr]
  port :s2_req_0_uop_rob_idx => [:mshrs, :io_req_0_bits_uop_rob_idx]
  port :s2_req_0_uop_ldq_idx => [:mshrs, :io_req_0_bits_uop_ldq_idx]
  port :s2_req_0_uop_stq_idx => [:mshrs, :io_req_0_bits_uop_stq_idx]
  port :s2_req_0_uop_rxq_idx => [:mshrs, :io_req_0_bits_uop_rxq_idx]
  port :s2_req_0_uop_pdst => [:mshrs, :io_req_0_bits_uop_pdst]
  port :s2_req_0_uop_prs1 => [:mshrs, :io_req_0_bits_uop_prs1]
  port :s2_req_0_uop_prs2 => [:mshrs, :io_req_0_bits_uop_prs2]
  port :s2_req_0_uop_prs3 => [:mshrs, :io_req_0_bits_uop_prs3]
  port :s2_req_0_uop_ppred => [:mshrs, :io_req_0_bits_uop_ppred]
  port :s2_req_0_uop_prs1_busy => [:mshrs, :io_req_0_bits_uop_prs1_busy]
  port :s2_req_0_uop_prs2_busy => [:mshrs, :io_req_0_bits_uop_prs2_busy]
  port :s2_req_0_uop_prs3_busy => [:mshrs, :io_req_0_bits_uop_prs3_busy]
  port :s2_req_0_uop_ppred_busy => [:mshrs, :io_req_0_bits_uop_ppred_busy]
  port :s2_req_0_uop_stale_pdst => [:mshrs, :io_req_0_bits_uop_stale_pdst]
  port :s2_req_0_uop_exception => [:mshrs, :io_req_0_bits_uop_exception]
  port :s2_req_0_uop_exc_cause => [:mshrs, :io_req_0_bits_uop_exc_cause]
  port :s2_req_0_uop_bypassable => [:mshrs, :io_req_0_bits_uop_bypassable]
  port :s2_req_0_uop_mem_cmd => [:mshrs, :io_req_0_bits_uop_mem_cmd]
  port :s2_req_0_uop_mem_size => [:mshrs, :io_req_0_bits_uop_mem_size]
  port :s2_req_0_uop_mem_signed => [:mshrs, :io_req_0_bits_uop_mem_signed]
  port :s2_req_0_uop_is_fence => [:mshrs, :io_req_0_bits_uop_is_fence]
  port :s2_req_0_uop_is_fencei => [:mshrs, :io_req_0_bits_uop_is_fencei]
  port :s2_req_0_uop_is_amo => [:mshrs, :io_req_0_bits_uop_is_amo]
  port :s2_req_0_uop_uses_ldq => [:mshrs, :io_req_0_bits_uop_uses_ldq]
  port :s2_req_0_uop_uses_stq => [:mshrs, :io_req_0_bits_uop_uses_stq]
  port :s2_req_0_uop_is_sys_pc2epc => [:mshrs, :io_req_0_bits_uop_is_sys_pc2epc]
  port :s2_req_0_uop_is_unique => [:mshrs, :io_req_0_bits_uop_is_unique]
  port :s2_req_0_uop_flush_on_commit => [:mshrs, :io_req_0_bits_uop_flush_on_commit]
  port :s2_req_0_uop_ldst_is_rs1 => [:mshrs, :io_req_0_bits_uop_ldst_is_rs1]
  port :s2_req_0_uop_ldst => [:mshrs, :io_req_0_bits_uop_ldst]
  port :s2_req_0_uop_lrs1 => [:mshrs, :io_req_0_bits_uop_lrs1]
  port :s2_req_0_uop_lrs2 => [:mshrs, :io_req_0_bits_uop_lrs2]
  port :s2_req_0_uop_lrs3 => [:mshrs, :io_req_0_bits_uop_lrs3]
  port :s2_req_0_uop_ldst_val => [:mshrs, :io_req_0_bits_uop_ldst_val]
  port :s2_req_0_uop_dst_rtype => [:mshrs, :io_req_0_bits_uop_dst_rtype]
  port :s2_req_0_uop_lrs1_rtype => [:mshrs, :io_req_0_bits_uop_lrs1_rtype]
  port :s2_req_0_uop_lrs2_rtype => [:mshrs, :io_req_0_bits_uop_lrs2_rtype]
  port :s2_req_0_uop_frs3_en => [:mshrs, :io_req_0_bits_uop_frs3_en]
  port :s2_req_0_uop_fp_val => [:mshrs, :io_req_0_bits_uop_fp_val]
  port :s2_req_0_uop_fp_single => [:mshrs, :io_req_0_bits_uop_fp_single]
  port :s2_req_0_uop_xcpt_pf_if => [:mshrs, :io_req_0_bits_uop_xcpt_pf_if]
  port :s2_req_0_uop_xcpt_ae_if => [:mshrs, :io_req_0_bits_uop_xcpt_ae_if]
  port :s2_req_0_uop_xcpt_ma_if => [:mshrs, :io_req_0_bits_uop_xcpt_ma_if]
  port :s2_req_0_uop_bp_debug_if => [:mshrs, :io_req_0_bits_uop_bp_debug_if]
  port :s2_req_0_uop_bp_xcpt_if => [:mshrs, :io_req_0_bits_uop_bp_xcpt_if]
  port :s2_req_0_uop_debug_fsrc => [:mshrs, :io_req_0_bits_uop_debug_fsrc]
  port :s2_req_0_uop_debug_tsrc => [:mshrs, :io_req_0_bits_uop_debug_tsrc]
  port :s2_req_0_addr => [:mshrs, :io_req_0_bits_addr]
  port :s2_req_0_data => [:mshrs, :io_req_0_bits_data]
  port :s2_req_0_is_hella => [:mshrs, :io_req_0_bits_is_hella]
  port :mshrs_io_req_0_bits_tag_match => [:mshrs, :io_req_0_bits_tag_match]
  port :mshrs_io_req_0_bits_old_meta_coh_state => [:mshrs, :io_req_0_bits_old_meta_coh_state]
  port :mshrs_io_req_0_bits_old_meta_tag => [:mshrs, :io_req_0_bits_old_meta_tag]
  port :mshrs_io_req_0_bits_way_en => [:mshrs, :io_req_0_bits_way_en]
  port :mshrs_io_req_is_probe_0 => [:mshrs, :io_req_is_probe_0]
  port :mshrs_io_resp_ready => [:mshrs, :io_resp_ready]
  port [:mshrs, :io_resp_valid] => :_mshrs_io_resp_valid
  port [:mshrs, :io_resp_bits_uop_br_mask] => :_mshrs_io_resp_bits_uop_br_mask
  port [:mshrs, :io_resp_bits_uop_ldq_idx] => :_mshrs_io_resp_bits_uop_ldq_idx
  port [:mshrs, :io_resp_bits_uop_stq_idx] => :_mshrs_io_resp_bits_uop_stq_idx
  port [:mshrs, :io_resp_bits_uop_is_amo] => :_mshrs_io_resp_bits_uop_is_amo
  port [:mshrs, :io_resp_bits_uop_uses_ldq] => :_mshrs_io_resp_bits_uop_uses_ldq
  port [:mshrs, :io_resp_bits_uop_uses_stq] => :_mshrs_io_resp_bits_uop_uses_stq
  port [:mshrs, :io_resp_bits_data] => :_mshrs_io_resp_bits_data
  port [:mshrs, :io_resp_bits_is_hella] => :_mshrs_io_resp_bits_is_hella
  port [:mshrs, :io_secondary_miss_0] => :_mshrs_io_secondary_miss_0
  port [:mshrs, :io_block_hit_0] => :_mshrs_io_block_hit_0
  port :io_lsu_brupdate_b1_resolve_mask => [:mshrs, :io_brupdate_b1_resolve_mask]
  port :io_lsu_brupdate_b1_mispredict_mask => [:mshrs, :io_brupdate_b1_mispredict_mask]
  port :io_lsu_exception => [:mshrs, :io_exception]
  port :auto_out_a_ready => [:mshrs, :io_mem_acquire_ready]
  port [:mshrs, :io_mem_acquire_valid] => :_mshrs_io_mem_acquire_valid
  port [:mshrs, :io_mem_acquire_bits_opcode] => :_mshrs_io_mem_acquire_bits_opcode
  port [:mshrs, :io_mem_acquire_bits_param] => :auto_out_a_bits_param
  port [:mshrs, :io_mem_acquire_bits_size] => :_mshrs_io_mem_acquire_bits_size
  port [:mshrs, :io_mem_acquire_bits_source] => :auto_out_a_bits_source
  port [:mshrs, :io_mem_acquire_bits_address] => :auto_out_a_bits_address
  port [:mshrs, :io_mem_acquire_bits_mask] => :auto_out_a_bits_mask
  port [:mshrs, :io_mem_acquire_bits_data] => :auto_out_a_bits_data
  port [:mshrs, :io_mem_grant_ready] => :_mshrs_io_mem_grant_ready
  port :mshrs_io_mem_grant_valid => [:mshrs, :io_mem_grant_valid]
  port :auto_out_d_bits_opcode => [:mshrs, :io_mem_grant_bits_opcode]
  port :auto_out_d_bits_param => [:mshrs, :io_mem_grant_bits_param]
  port :auto_out_d_bits_size => [:mshrs, :io_mem_grant_bits_size]
  port :auto_out_d_bits_source => [:mshrs, :io_mem_grant_bits_source]
  port :auto_out_d_bits_sink => [:mshrs, :io_mem_grant_bits_sink]
  port :auto_out_d_bits_data => [:mshrs, :io_mem_grant_bits_data]
  port :auto_out_e_ready => [:mshrs, :io_mem_finish_ready]
  port [:mshrs, :io_mem_finish_valid] => :auto_out_e_valid
  port [:mshrs, :io_mem_finish_bits_sink] => :auto_out_e_bits_sink
  port :_dataWriteArb_io_in_1_ready => [:mshrs, :io_refill_ready]
  port [:mshrs, :io_refill_valid] => :_mshrs_io_refill_valid
  port [:mshrs, :io_refill_bits_way_en] => :_mshrs_io_refill_bits_way_en
  port [:mshrs, :io_refill_bits_addr] => :_mshrs_io_refill_bits_addr
  port [:mshrs, :io_refill_bits_data] => :_mshrs_io_refill_bits_data
  port :_metaWriteArb_io_in_0_ready => [:mshrs, :io_meta_write_ready]
  port [:mshrs, :io_meta_write_valid] => :_mshrs_io_meta_write_valid
  port [:mshrs, :io_meta_write_bits_idx] => :_mshrs_io_meta_write_bits_idx
  port [:mshrs, :io_meta_write_bits_way_en] => :_mshrs_io_meta_write_bits_way_en
  port [:mshrs, :io_meta_write_bits_data_coh_state] => :_mshrs_io_meta_write_bits_data_coh_state
  port [:mshrs, :io_meta_write_bits_data_tag] => :_mshrs_io_meta_write_bits_data_tag
  port :_metaReadArb_io_in_3_ready => [:mshrs, :io_meta_read_ready]
  port [:mshrs, :io_meta_read_valid] => :_mshrs_io_meta_read_valid
  port [:mshrs, :io_meta_read_bits_idx] => :_mshrs_io_meta_read_bits_idx
  port [:mshrs, :io_meta_read_bits_way_en] => :_mshrs_io_meta_read_bits_way_en
  port [:mshrs, :io_meta_read_bits_tag] => :_mshrs_io_meta_read_bits_tag
  port :mshrs_io_meta_resp_valid => [:mshrs, :io_meta_resp_valid]
  port :mshrs_io_meta_resp_bits_coh_state => [:mshrs, :io_meta_resp_bits_coh_state]
  port :_metaReadArb_io_in_0_ready => [:mshrs, :io_replay_ready]
  port [:mshrs, :io_replay_valid] => :_mshrs_io_replay_valid
  port [:mshrs, :io_replay_bits_uop_uopc] => :_mshrs_io_replay_bits_uop_uopc
  port [:mshrs, :io_replay_bits_uop_inst] => :_mshrs_io_replay_bits_uop_inst
  port [:mshrs, :io_replay_bits_uop_debug_inst] => :_mshrs_io_replay_bits_uop_debug_inst
  port [:mshrs, :io_replay_bits_uop_is_rvc] => :_mshrs_io_replay_bits_uop_is_rvc
  port [:mshrs, :io_replay_bits_uop_debug_pc] => :_mshrs_io_replay_bits_uop_debug_pc
  port [:mshrs, :io_replay_bits_uop_iq_type] => :_mshrs_io_replay_bits_uop_iq_type
  port [:mshrs, :io_replay_bits_uop_fu_code] => :_mshrs_io_replay_bits_uop_fu_code
  port [:mshrs, :io_replay_bits_uop_ctrl_br_type] => :_mshrs_io_replay_bits_uop_ctrl_br_type
  port [:mshrs, :io_replay_bits_uop_ctrl_op1_sel] => :_mshrs_io_replay_bits_uop_ctrl_op1_sel
  port [:mshrs, :io_replay_bits_uop_ctrl_op2_sel] => :_mshrs_io_replay_bits_uop_ctrl_op2_sel
  port [:mshrs, :io_replay_bits_uop_ctrl_imm_sel] => :_mshrs_io_replay_bits_uop_ctrl_imm_sel
  port [:mshrs, :io_replay_bits_uop_ctrl_op_fcn] => :_mshrs_io_replay_bits_uop_ctrl_op_fcn
  port [:mshrs, :io_replay_bits_uop_ctrl_fcn_dw] => :_mshrs_io_replay_bits_uop_ctrl_fcn_dw
  port [:mshrs, :io_replay_bits_uop_ctrl_csr_cmd] => :_mshrs_io_replay_bits_uop_ctrl_csr_cmd
  port [:mshrs, :io_replay_bits_uop_ctrl_is_load] => :_mshrs_io_replay_bits_uop_ctrl_is_load
  port [:mshrs, :io_replay_bits_uop_ctrl_is_sta] => :_mshrs_io_replay_bits_uop_ctrl_is_sta
  port [:mshrs, :io_replay_bits_uop_ctrl_is_std] => :_mshrs_io_replay_bits_uop_ctrl_is_std
  port [:mshrs, :io_replay_bits_uop_iw_state] => :_mshrs_io_replay_bits_uop_iw_state
  port [:mshrs, :io_replay_bits_uop_iw_p1_poisoned] => :_mshrs_io_replay_bits_uop_iw_p1_poisoned
  port [:mshrs, :io_replay_bits_uop_iw_p2_poisoned] => :_mshrs_io_replay_bits_uop_iw_p2_poisoned
  port [:mshrs, :io_replay_bits_uop_is_br] => :_mshrs_io_replay_bits_uop_is_br
  port [:mshrs, :io_replay_bits_uop_is_jalr] => :_mshrs_io_replay_bits_uop_is_jalr
  port [:mshrs, :io_replay_bits_uop_is_jal] => :_mshrs_io_replay_bits_uop_is_jal
  port [:mshrs, :io_replay_bits_uop_is_sfb] => :_mshrs_io_replay_bits_uop_is_sfb
  port [:mshrs, :io_replay_bits_uop_br_mask] => :_mshrs_io_replay_bits_uop_br_mask
  port [:mshrs, :io_replay_bits_uop_br_tag] => :_mshrs_io_replay_bits_uop_br_tag
  port [:mshrs, :io_replay_bits_uop_ftq_idx] => :_mshrs_io_replay_bits_uop_ftq_idx
  port [:mshrs, :io_replay_bits_uop_edge_inst] => :_mshrs_io_replay_bits_uop_edge_inst
  port [:mshrs, :io_replay_bits_uop_pc_lob] => :_mshrs_io_replay_bits_uop_pc_lob
  port [:mshrs, :io_replay_bits_uop_taken] => :_mshrs_io_replay_bits_uop_taken
  port [:mshrs, :io_replay_bits_uop_imm_packed] => :_mshrs_io_replay_bits_uop_imm_packed
  port [:mshrs, :io_replay_bits_uop_csr_addr] => :_mshrs_io_replay_bits_uop_csr_addr
  port [:mshrs, :io_replay_bits_uop_rob_idx] => :_mshrs_io_replay_bits_uop_rob_idx
  port [:mshrs, :io_replay_bits_uop_ldq_idx] => :_mshrs_io_replay_bits_uop_ldq_idx
  port [:mshrs, :io_replay_bits_uop_stq_idx] => :_mshrs_io_replay_bits_uop_stq_idx
  port [:mshrs, :io_replay_bits_uop_rxq_idx] => :_mshrs_io_replay_bits_uop_rxq_idx
  port [:mshrs, :io_replay_bits_uop_pdst] => :_mshrs_io_replay_bits_uop_pdst
  port [:mshrs, :io_replay_bits_uop_prs1] => :_mshrs_io_replay_bits_uop_prs1
  port [:mshrs, :io_replay_bits_uop_prs2] => :_mshrs_io_replay_bits_uop_prs2
  port [:mshrs, :io_replay_bits_uop_prs3] => :_mshrs_io_replay_bits_uop_prs3
  port [:mshrs, :io_replay_bits_uop_ppred] => :_mshrs_io_replay_bits_uop_ppred
  port [:mshrs, :io_replay_bits_uop_prs1_busy] => :_mshrs_io_replay_bits_uop_prs1_busy
  port [:mshrs, :io_replay_bits_uop_prs2_busy] => :_mshrs_io_replay_bits_uop_prs2_busy
  port [:mshrs, :io_replay_bits_uop_prs3_busy] => :_mshrs_io_replay_bits_uop_prs3_busy
  port [:mshrs, :io_replay_bits_uop_ppred_busy] => :_mshrs_io_replay_bits_uop_ppred_busy
  port [:mshrs, :io_replay_bits_uop_stale_pdst] => :_mshrs_io_replay_bits_uop_stale_pdst
  port [:mshrs, :io_replay_bits_uop_exception] => :_mshrs_io_replay_bits_uop_exception
  port [:mshrs, :io_replay_bits_uop_exc_cause] => :_mshrs_io_replay_bits_uop_exc_cause
  port [:mshrs, :io_replay_bits_uop_bypassable] => :_mshrs_io_replay_bits_uop_bypassable
  port [:mshrs, :io_replay_bits_uop_mem_cmd] => :_mshrs_io_replay_bits_uop_mem_cmd
  port [:mshrs, :io_replay_bits_uop_mem_size] => :_mshrs_io_replay_bits_uop_mem_size
  port [:mshrs, :io_replay_bits_uop_mem_signed] => :_mshrs_io_replay_bits_uop_mem_signed
  port [:mshrs, :io_replay_bits_uop_is_fence] => :_mshrs_io_replay_bits_uop_is_fence
  port [:mshrs, :io_replay_bits_uop_is_fencei] => :_mshrs_io_replay_bits_uop_is_fencei
  port [:mshrs, :io_replay_bits_uop_is_amo] => :_mshrs_io_replay_bits_uop_is_amo
  port [:mshrs, :io_replay_bits_uop_uses_ldq] => :_mshrs_io_replay_bits_uop_uses_ldq
  port [:mshrs, :io_replay_bits_uop_uses_stq] => :_mshrs_io_replay_bits_uop_uses_stq
  port [:mshrs, :io_replay_bits_uop_is_sys_pc2epc] => :_mshrs_io_replay_bits_uop_is_sys_pc2epc
  port [:mshrs, :io_replay_bits_uop_is_unique] => :_mshrs_io_replay_bits_uop_is_unique
  port [:mshrs, :io_replay_bits_uop_flush_on_commit] => :_mshrs_io_replay_bits_uop_flush_on_commit
  port [:mshrs, :io_replay_bits_uop_ldst_is_rs1] => :_mshrs_io_replay_bits_uop_ldst_is_rs1
  port [:mshrs, :io_replay_bits_uop_ldst] => :_mshrs_io_replay_bits_uop_ldst
  port [:mshrs, :io_replay_bits_uop_lrs1] => :_mshrs_io_replay_bits_uop_lrs1
  port [:mshrs, :io_replay_bits_uop_lrs2] => :_mshrs_io_replay_bits_uop_lrs2
  port [:mshrs, :io_replay_bits_uop_lrs3] => :_mshrs_io_replay_bits_uop_lrs3
  port [:mshrs, :io_replay_bits_uop_ldst_val] => :_mshrs_io_replay_bits_uop_ldst_val
  port [:mshrs, :io_replay_bits_uop_dst_rtype] => :_mshrs_io_replay_bits_uop_dst_rtype
  port [:mshrs, :io_replay_bits_uop_lrs1_rtype] => :_mshrs_io_replay_bits_uop_lrs1_rtype
  port [:mshrs, :io_replay_bits_uop_lrs2_rtype] => :_mshrs_io_replay_bits_uop_lrs2_rtype
  port [:mshrs, :io_replay_bits_uop_frs3_en] => :_mshrs_io_replay_bits_uop_frs3_en
  port [:mshrs, :io_replay_bits_uop_fp_val] => :_mshrs_io_replay_bits_uop_fp_val
  port [:mshrs, :io_replay_bits_uop_fp_single] => :_mshrs_io_replay_bits_uop_fp_single
  port [:mshrs, :io_replay_bits_uop_xcpt_pf_if] => :_mshrs_io_replay_bits_uop_xcpt_pf_if
  port [:mshrs, :io_replay_bits_uop_xcpt_ae_if] => :_mshrs_io_replay_bits_uop_xcpt_ae_if
  port [:mshrs, :io_replay_bits_uop_xcpt_ma_if] => :_mshrs_io_replay_bits_uop_xcpt_ma_if
  port [:mshrs, :io_replay_bits_uop_bp_debug_if] => :_mshrs_io_replay_bits_uop_bp_debug_if
  port [:mshrs, :io_replay_bits_uop_bp_xcpt_if] => :_mshrs_io_replay_bits_uop_bp_xcpt_if
  port [:mshrs, :io_replay_bits_uop_debug_fsrc] => :_mshrs_io_replay_bits_uop_debug_fsrc
  port [:mshrs, :io_replay_bits_uop_debug_tsrc] => :_mshrs_io_replay_bits_uop_debug_tsrc
  port [:mshrs, :io_replay_bits_addr] => :_mshrs_io_replay_bits_addr
  port [:mshrs, :io_replay_bits_data] => :_mshrs_io_replay_bits_data
  port [:mshrs, :io_replay_bits_is_hella] => :_mshrs_io_replay_bits_is_hella
  port [:mshrs, :io_replay_bits_way_en] => :_mshrs_io_replay_bits_way_en
  port :_wbArb_io_in_1_ready => [:mshrs, :io_wb_req_ready]
  port [:mshrs, :io_wb_req_valid] => :_mshrs_io_wb_req_valid
  port [:mshrs, :io_wb_req_bits_tag] => :_mshrs_io_wb_req_bits_tag
  port [:mshrs, :io_wb_req_bits_idx] => :_mshrs_io_wb_req_bits_idx
  port [:mshrs, :io_wb_req_bits_param] => :_mshrs_io_wb_req_bits_param
  port [:mshrs, :io_wb_req_bits_way_en] => :_mshrs_io_wb_req_bits_way_en
  port [:mshrs, :io_wb_req_bits_voluntary] => :_mshrs_io_wb_req_bits_voluntary
  port :_prober_io_state_valid => [:mshrs, :io_prober_state_valid]
  port :_prober_io_state_bits => [:mshrs, :io_prober_state_bits]
  port :io_lsu_force_order => [:mshrs, :io_clear_all]
  port :_wb_io_resp => [:mshrs, :io_wb_resp]
  port [:mshrs, :io_fence_rdy] => :_mshrs_io_fence_rdy
  port [:mshrs, :io_probe_rdy] => :_mshrs_io_probe_rdy

  instance :meta_0, L1metadataArray
  port :clock => [:meta_0, :clock]
  port :reset => [:meta_0, :reset]
  port [:meta_0, :io_read_ready] => :_meta_0_io_read_ready
  port :_metaReadArb_io_out_valid => [:meta_0, :io_read_valid]
  port :_metaReadArb_io_out_bits_req_0_idx => [:meta_0, :io_read_bits_idx]
  port [:meta_0, :io_write_ready] => :_meta_0_io_write_ready
  port :meta_0_io_write_valid => [:meta_0, :io_write_valid]
  port :_metaWriteArb_io_out_bits_idx => [:meta_0, :io_write_bits_idx]
  port :_metaWriteArb_io_out_bits_way_en => [:meta_0, :io_write_bits_way_en]
  port :_metaWriteArb_io_out_bits_data_coh_state => [:meta_0, :io_write_bits_data_coh_state]
  port :_metaWriteArb_io_out_bits_data_tag => [:meta_0, :io_write_bits_data_tag]
  port [:meta_0, :io_resp_0_coh_state] => :_meta_0_io_resp_0_coh_state
  port [:meta_0, :io_resp_0_tag] => :_meta_0_io_resp_0_tag
  port [:meta_0, :io_resp_1_coh_state] => :_meta_0_io_resp_1_coh_state
  port [:meta_0, :io_resp_1_tag] => :_meta_0_io_resp_1_tag
  port [:meta_0, :io_resp_2_coh_state] => :_meta_0_io_resp_2_coh_state
  port [:meta_0, :io_resp_2_tag] => :_meta_0_io_resp_2_tag
  port [:meta_0, :io_resp_3_coh_state] => :_meta_0_io_resp_3_coh_state
  port [:meta_0, :io_resp_3_tag] => :_meta_0_io_resp_3_tag

  instance :metaWriteArb, Arbiter2L1metaWriteReq
  port [:metaWriteArb, :io_in_0_ready] => :_metaWriteArb_io_in_0_ready
  port :_mshrs_io_meta_write_valid => [:metaWriteArb, :io_in_0_valid]
  port :_mshrs_io_meta_write_bits_idx => [:metaWriteArb, :io_in_0_bits_idx]
  port :_mshrs_io_meta_write_bits_way_en => [:metaWriteArb, :io_in_0_bits_way_en]
  port :_mshrs_io_meta_write_bits_data_coh_state => [:metaWriteArb, :io_in_0_bits_data_coh_state]
  port :_mshrs_io_meta_write_bits_data_tag => [:metaWriteArb, :io_in_0_bits_data_tag]
  port [:metaWriteArb, :io_in_1_ready] => :_metaWriteArb_io_in_1_ready
  port :_prober_io_meta_write_valid => [:metaWriteArb, :io_in_1_valid]
  port :_prober_io_meta_write_bits_idx => [:metaWriteArb, :io_in_1_bits_idx]
  port :_prober_io_meta_write_bits_way_en => [:metaWriteArb, :io_in_1_bits_way_en]
  port :_prober_io_meta_write_bits_data_coh_state => [:metaWriteArb, :io_in_1_bits_data_coh_state]
  port :_prober_io_meta_write_bits_data_tag => [:metaWriteArb, :io_in_1_bits_data_tag]
  port :_meta_0_io_write_ready => [:metaWriteArb, :io_out_ready]
  port [:metaWriteArb, :io_out_valid] => :_metaWriteArb_io_out_valid
  port [:metaWriteArb, :io_out_bits_idx] => :_metaWriteArb_io_out_bits_idx
  port [:metaWriteArb, :io_out_bits_way_en] => :_metaWriteArb_io_out_bits_way_en
  port [:metaWriteArb, :io_out_bits_data_coh_state] => :_metaWriteArb_io_out_bits_data_coh_state
  port [:metaWriteArb, :io_out_bits_data_tag] => :_metaWriteArb_io_out_bits_data_tag

  instance :metaReadArb, Arbiter6BoomL1metaReadReq
  port [:metaReadArb, :io_in_0_ready] => :_metaReadArb_io_in_0_ready
  port :_mshrs_io_replay_valid => [:metaReadArb, :io_in_0_valid]
  port :metaReadArb_io_in_0_bits_req_0_idx => [:metaReadArb, :io_in_0_bits_req_0_idx]
  port [:metaReadArb, :io_in_1_ready] => :_metaReadArb_io_in_1_ready
  port :_prober_io_meta_read_valid => [:metaReadArb, :io_in_1_valid]
  port :_prober_io_meta_read_bits_idx => [:metaReadArb, :io_in_1_bits_req_0_idx]
  port [:metaReadArb, :io_in_2_ready] => :_metaReadArb_io_in_2_ready
  port :_wb_io_meta_read_valid => [:metaReadArb, :io_in_2_valid]
  port :_wb_io_meta_read_bits_idx => [:metaReadArb, :io_in_2_bits_req_0_idx]
  port [:metaReadArb, :io_in_3_ready] => :_metaReadArb_io_in_3_ready
  port :_mshrs_io_meta_read_valid => [:metaReadArb, :io_in_3_valid]
  port :_mshrs_io_meta_read_bits_idx => [:metaReadArb, :io_in_3_bits_req_0_idx]
  port [:metaReadArb, :io_in_4_ready] => :_metaReadArb_io_in_4_ready
  port :io_lsu_req_valid => [:metaReadArb, :io_in_4_valid]
  port :metaReadArb_io_in_4_bits_req_0_idx => [:metaReadArb, :io_in_4_bits_req_0_idx]
  port :_meta_0_io_read_ready => [:metaReadArb, :io_out_ready]
  port [:metaReadArb, :io_out_valid] => :_metaReadArb_io_out_valid
  port [:metaReadArb, :io_out_bits_req_0_idx] => :_metaReadArb_io_out_bits_req_0_idx

  instance :data, BoomDuplicatedDataArray
  port :clock => [:data, :clock]
  port :data_io_read_0_valid => [:data, :io_read_0_valid]
  port :_dataReadArb_io_out_bits_req_0_way_en => [:data, :io_read_0_bits_way_en]
  port :_dataReadArb_io_out_bits_req_0_addr => [:data, :io_read_0_bits_addr]
  port :_dataWriteArb_io_out_valid => [:data, :io_write_valid]
  port :_dataWriteArb_io_out_bits_way_en => [:data, :io_write_bits_way_en]
  port :_dataWriteArb_io_out_bits_addr => [:data, :io_write_bits_addr]
  port :_dataWriteArb_io_out_bits_data => [:data, :io_write_bits_data]
  port [:data, :io_resp_0_0] => :_data_io_resp_0_0
  port [:data, :io_resp_0_1] => :_data_io_resp_0_1
  port [:data, :io_resp_0_2] => :_data_io_resp_0_2
  port [:data, :io_resp_0_3] => :_data_io_resp_0_3

  instance :dataWriteArb, Arbiter2L1dataWriteReq
  port :s3_valid => [:dataWriteArb, :io_in_0_valid]
  port :s3_way => [:dataWriteArb, :io_in_0_bits_way_en]
  port :dataWriteArb_io_in_0_bits_addr => [:dataWriteArb, :io_in_0_bits_addr]
  port :s3_req_data => [:dataWriteArb, :io_in_0_bits_data]
  port [:dataWriteArb, :io_in_1_ready] => :_dataWriteArb_io_in_1_ready
  port :_mshrs_io_refill_valid => [:dataWriteArb, :io_in_1_valid]
  port :_mshrs_io_refill_bits_way_en => [:dataWriteArb, :io_in_1_bits_way_en]
  port :_mshrs_io_refill_bits_addr => [:dataWriteArb, :io_in_1_bits_addr]
  port :_mshrs_io_refill_bits_data => [:dataWriteArb, :io_in_1_bits_data]
  port :dataWriteArb_io_out_ready => [:dataWriteArb, :io_out_ready]
  port [:dataWriteArb, :io_out_valid] => :_dataWriteArb_io_out_valid
  port [:dataWriteArb, :io_out_bits_way_en] => :_dataWriteArb_io_out_bits_way_en
  port [:dataWriteArb, :io_out_bits_addr] => :_dataWriteArb_io_out_bits_addr
  port [:dataWriteArb, :io_out_bits_data] => :_dataWriteArb_io_out_bits_data

  instance :dataReadArb, Arbiter3BoomL1dataReadReq
  port :_mshrs_io_replay_valid => [:dataReadArb, :io_in_0_valid]
  port :_mshrs_io_replay_bits_way_en => [:dataReadArb, :io_in_0_bits_req_0_way_en]
  port :dataReadArb_io_in_0_bits_req_0_addr => [:dataReadArb, :io_in_0_bits_req_0_addr]
  port [:dataReadArb, :io_in_1_ready] => :_dataReadArb_io_in_1_ready
  port :_wb_io_data_req_valid => [:dataReadArb, :io_in_1_valid]
  port :_wb_io_data_req_bits_way_en => [:dataReadArb, :io_in_1_bits_req_0_way_en]
  port :_wb_io_data_req_bits_addr => [:dataReadArb, :io_in_1_bits_req_0_addr]
  port [:dataReadArb, :io_in_2_ready] => :_dataReadArb_io_in_2_ready
  port :io_lsu_req_valid => [:dataReadArb, :io_in_2_valid]
  port :dataReadArb_io_in_2_bits_req_0_addr => [:dataReadArb, :io_in_2_bits_req_0_addr]
  port :io_lsu_req_bits_0_valid => [:dataReadArb, :io_in_2_bits_valid_0]
  port [:dataReadArb, :io_out_valid] => :_dataReadArb_io_out_valid
  port [:dataReadArb, :io_out_bits_req_0_way_en] => :_dataReadArb_io_out_bits_req_0_way_en
  port [:dataReadArb, :io_out_bits_req_0_addr] => :_dataReadArb_io_out_bits_req_0_addr
  port [:dataReadArb, :io_out_bits_valid_0] => :_dataReadArb_io_out_bits_valid_0

  instance :lfsr_prng, MaxPeriodFibonacciLfsr
  port :clock => [:lfsr_prng, :clock]
  port :reset => [:lfsr_prng, :reset]
  port :replace => [:lfsr_prng, :io_increment]
  port [:lfsr_prng, :io_out_0] => :_lfsr_prng_io_out_0
  port [:lfsr_prng, :io_out_1] => :_lfsr_prng_io_out_1

  instance :wbArb, Arbiter2WritebackReq
  port [:wbArb, :io_in_0_ready] => :_wbArb_io_in_0_ready
  port :_prober_io_wb_req_valid => [:wbArb, :io_in_0_valid]
  port :_prober_io_wb_req_bits_tag => [:wbArb, :io_in_0_bits_tag]
  port :_prober_io_wb_req_bits_idx => [:wbArb, :io_in_0_bits_idx]
  port :_prober_io_wb_req_bits_param => [:wbArb, :io_in_0_bits_param]
  port :_prober_io_wb_req_bits_way_en => [:wbArb, :io_in_0_bits_way_en]
  port :wbArb_io_in_0_bits_voluntary => [:wbArb, :io_in_0_bits_voluntary]
  port [:wbArb, :io_in_1_ready] => :_wbArb_io_in_1_ready
  port :_mshrs_io_wb_req_valid => [:wbArb, :io_in_1_valid]
  port :_mshrs_io_wb_req_bits_tag => [:wbArb, :io_in_1_bits_tag]
  port :_mshrs_io_wb_req_bits_idx => [:wbArb, :io_in_1_bits_idx]
  port :_mshrs_io_wb_req_bits_param => [:wbArb, :io_in_1_bits_param]
  port :_mshrs_io_wb_req_bits_way_en => [:wbArb, :io_in_1_bits_way_en]
  port :_mshrs_io_wb_req_bits_voluntary => [:wbArb, :io_in_1_bits_voluntary]
  port :_wb_io_req_ready => [:wbArb, :io_out_ready]
  port [:wbArb, :io_out_valid] => :_wbArb_io_out_valid
  port [:wbArb, :io_out_bits_tag] => :_wbArb_io_out_bits_tag
  port [:wbArb, :io_out_bits_idx] => :_wbArb_io_out_bits_idx
  port [:wbArb, :io_out_bits_param] => :_wbArb_io_out_bits_param
  port [:wbArb, :io_out_bits_way_en] => :_wbArb_io_out_bits_way_en
  port [:wbArb, :io_out_bits_voluntary] => :_wbArb_io_out_bits_voluntary

  instance :lsu_release_arb, Arbiter2TlBundleCA32d64s2k3z4c
  port [:lsu_release_arb, :io_in_0_ready] => :_lsu_release_arb_io_in_0_ready
  port :_wb_io_lsu_release_valid => [:lsu_release_arb, :io_in_0_valid]
  port :_wb_io_lsu_release_bits_address => [:lsu_release_arb, :io_in_0_bits_address]
  port [:lsu_release_arb, :io_in_1_ready] => :_lsu_release_arb_io_in_1_ready
  port :_prober_io_lsu_release_valid => [:lsu_release_arb, :io_in_1_valid]
  port :_prober_io_lsu_release_bits_address => [:lsu_release_arb, :io_in_1_bits_address]
  port :io_lsu_release_ready => [:lsu_release_arb, :io_out_ready]
  port [:lsu_release_arb, :io_out_valid] => :io_lsu_release_valid
  port [:lsu_release_arb, :io_out_bits_address] => :io_lsu_release_bits_address

  instance :amoalu, Amoalu
  port :amoalu_io_mask => [:amoalu, :io_mask]
  port :s2_req_0_uop_mem_cmd => [:amoalu, :io_cmd]
  port :amoalu_io_lhs => [:amoalu, :io_lhs]
  port :s2_req_0_data => [:amoalu, :io_rhs]
  port [:amoalu, :io_out] => :_amoalu_io_out

  sequential clock: :clock do
    s1_req_0_uop_uopc <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_uopc, mux(_GEN_1, lit(0, width: 7), _mshrs_io_replay_bits_uop_uopc))
    s1_req_0_uop_inst <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_inst, mux(_GEN_1, lit(0, width: 32), _mshrs_io_replay_bits_uop_inst))
    s1_req_0_uop_debug_inst <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_debug_inst, mux(_GEN_1, lit(0, width: 32), _mshrs_io_replay_bits_uop_debug_inst))
    s1_req_0_uop_is_rvc <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_rvc, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_rvc))
    s1_req_0_uop_debug_pc <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_debug_pc, mux(_GEN_1, lit(0, width: 40), _mshrs_io_replay_bits_uop_debug_pc))
    s1_req_0_uop_iq_type <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_iq_type, mux(_GEN_1, lit(0, width: 3), _mshrs_io_replay_bits_uop_iq_type))
    s1_req_0_uop_fu_code <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_fu_code, mux(_GEN_1, lit(0, width: 10), _mshrs_io_replay_bits_uop_fu_code))
    s1_req_0_uop_ctrl_br_type <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_br_type, mux(_GEN_1, lit(0, width: 4), _mshrs_io_replay_bits_uop_ctrl_br_type))
    s1_req_0_uop_ctrl_op1_sel <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_op1_sel, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_ctrl_op1_sel))
    s1_req_0_uop_ctrl_op2_sel <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_op2_sel, mux(_GEN_1, lit(0, width: 3), _mshrs_io_replay_bits_uop_ctrl_op2_sel))
    s1_req_0_uop_ctrl_imm_sel <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_imm_sel, mux(_GEN_1, lit(0, width: 3), _mshrs_io_replay_bits_uop_ctrl_imm_sel))
    s1_req_0_uop_ctrl_op_fcn <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_op_fcn, mux(_GEN_1, lit(0, width: 5), _mshrs_io_replay_bits_uop_ctrl_op_fcn))
    s1_req_0_uop_ctrl_fcn_dw <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_fcn_dw, ((~_GEN_1) & _mshrs_io_replay_bits_uop_ctrl_fcn_dw))
    s1_req_0_uop_ctrl_csr_cmd <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_csr_cmd, mux(_GEN_1, lit(0, width: 3), _mshrs_io_replay_bits_uop_ctrl_csr_cmd))
    s1_req_0_uop_ctrl_is_load <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_is_load, ((~_GEN_1) & _mshrs_io_replay_bits_uop_ctrl_is_load))
    s1_req_0_uop_ctrl_is_sta <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_is_sta, ((~_GEN_1) & _mshrs_io_replay_bits_uop_ctrl_is_sta))
    s1_req_0_uop_ctrl_is_std <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ctrl_is_std, ((~_GEN_1) & _mshrs_io_replay_bits_uop_ctrl_is_std))
    s1_req_0_uop_iw_state <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_iw_state, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_iw_state))
    s1_req_0_uop_iw_p1_poisoned <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_iw_p1_poisoned, ((~_GEN_1) & _mshrs_io_replay_bits_uop_iw_p1_poisoned))
    s1_req_0_uop_iw_p2_poisoned <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_iw_p2_poisoned, ((~_GEN_1) & _mshrs_io_replay_bits_uop_iw_p2_poisoned))
    s1_req_0_uop_is_br <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_br, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_br))
    s1_req_0_uop_is_jalr <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_jalr, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_jalr))
    s1_req_0_uop_is_jal <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_jal, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_jal))
    s1_req_0_uop_is_sfb <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_sfb, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_sfb))
    s1_req_0_uop_br_mask <= (s0_req_0_uop_br_mask & (~io_lsu_brupdate_b1_resolve_mask))
    s1_req_0_uop_br_tag <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_br_tag, mux(_GEN_1, lit(0, width: 3), _mshrs_io_replay_bits_uop_br_tag))
    s1_req_0_uop_ftq_idx <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ftq_idx, mux(_GEN_1, lit(0, width: 4), _mshrs_io_replay_bits_uop_ftq_idx))
    s1_req_0_uop_edge_inst <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_edge_inst, ((~_GEN_1) & _mshrs_io_replay_bits_uop_edge_inst))
    s1_req_0_uop_pc_lob <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_pc_lob, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_pc_lob))
    s1_req_0_uop_taken <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_taken, ((~_GEN_1) & _mshrs_io_replay_bits_uop_taken))
    s1_req_0_uop_imm_packed <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_imm_packed, mux(_GEN_1, lit(0, width: 20), _mshrs_io_replay_bits_uop_imm_packed))
    s1_req_0_uop_csr_addr <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_csr_addr, mux(_GEN_1, lit(0, width: 12), _mshrs_io_replay_bits_uop_csr_addr))
    s1_req_0_uop_rob_idx <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_rob_idx, mux(_GEN_1, lit(0, width: 5), _mshrs_io_replay_bits_uop_rob_idx))
    s1_req_0_uop_ldq_idx <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ldq_idx, mux(_GEN_1, lit(0, width: 3), _mshrs_io_replay_bits_uop_ldq_idx))
    s1_req_0_uop_stq_idx <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_stq_idx, mux(_GEN_1, lit(0, width: 3), _mshrs_io_replay_bits_uop_stq_idx))
    s1_req_0_uop_rxq_idx <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_rxq_idx, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_rxq_idx))
    s1_req_0_uop_pdst <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_pdst, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_pdst))
    s1_req_0_uop_prs1 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_prs1, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_prs1))
    s1_req_0_uop_prs2 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_prs2, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_prs2))
    s1_req_0_uop_prs3 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_prs3, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_prs3))
    s1_req_0_uop_ppred <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ppred, mux(_GEN_1, lit(0, width: 4), _mshrs_io_replay_bits_uop_ppred))
    s1_req_0_uop_prs1_busy <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_prs1_busy, ((~_GEN_1) & _mshrs_io_replay_bits_uop_prs1_busy))
    s1_req_0_uop_prs2_busy <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_prs2_busy, ((~_GEN_1) & _mshrs_io_replay_bits_uop_prs2_busy))
    s1_req_0_uop_prs3_busy <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_prs3_busy, ((~_GEN_1) & _mshrs_io_replay_bits_uop_prs3_busy))
    s1_req_0_uop_ppred_busy <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ppred_busy, ((~_GEN_1) & _mshrs_io_replay_bits_uop_ppred_busy))
    s1_req_0_uop_stale_pdst <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_stale_pdst, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_stale_pdst))
    s1_req_0_uop_exception <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_exception, ((~_GEN_1) & _mshrs_io_replay_bits_uop_exception))
    s1_req_0_uop_exc_cause <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_exc_cause, mux(_GEN_1, lit(0, width: 64), _mshrs_io_replay_bits_uop_exc_cause))
    s1_req_0_uop_bypassable <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_bypassable, ((~_GEN_1) & _mshrs_io_replay_bits_uop_bypassable))
    s1_req_0_uop_mem_cmd <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_mem_cmd, mux(_GEN_1, lit(0, width: 5), _mshrs_io_replay_bits_uop_mem_cmd))
    s1_req_0_uop_mem_size <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_mem_size, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_mem_size))
    s1_req_0_uop_mem_signed <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_mem_signed, ((~_GEN_1) & _mshrs_io_replay_bits_uop_mem_signed))
    s1_req_0_uop_is_fence <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_fence, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_fence))
    s1_req_0_uop_is_fencei <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_fencei, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_fencei))
    s1_req_0_uop_is_amo <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_amo, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_amo))
    s1_req_0_uop_uses_ldq <= s0_req_0_uop_uses_ldq
    s1_req_0_uop_uses_stq <= s0_req_0_uop_uses_stq
    s1_req_0_uop_is_sys_pc2epc <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_sys_pc2epc, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_sys_pc2epc))
    s1_req_0_uop_is_unique <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_is_unique, ((~_GEN_1) & _mshrs_io_replay_bits_uop_is_unique))
    s1_req_0_uop_flush_on_commit <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_flush_on_commit, ((~_GEN_1) & _mshrs_io_replay_bits_uop_flush_on_commit))
    s1_req_0_uop_ldst_is_rs1 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ldst_is_rs1, ((~_GEN_1) & _mshrs_io_replay_bits_uop_ldst_is_rs1))
    s1_req_0_uop_ldst <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ldst, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_ldst))
    s1_req_0_uop_lrs1 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_lrs1, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_lrs1))
    s1_req_0_uop_lrs2 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_lrs2, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_lrs2))
    s1_req_0_uop_lrs3 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_lrs3, mux(_GEN_1, lit(0, width: 6), _mshrs_io_replay_bits_uop_lrs3))
    s1_req_0_uop_ldst_val <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_ldst_val, ((~_GEN_1) & _mshrs_io_replay_bits_uop_ldst_val))
    s1_req_0_uop_dst_rtype <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_dst_rtype, mux(_GEN_1, lit(2, width: 2), _mshrs_io_replay_bits_uop_dst_rtype))
    s1_req_0_uop_lrs1_rtype <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_lrs1_rtype, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_lrs1_rtype))
    s1_req_0_uop_lrs2_rtype <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_lrs2_rtype, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_lrs2_rtype))
    s1_req_0_uop_frs3_en <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_frs3_en, ((~_GEN_1) & _mshrs_io_replay_bits_uop_frs3_en))
    s1_req_0_uop_fp_val <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_fp_val, ((~_GEN_1) & _mshrs_io_replay_bits_uop_fp_val))
    s1_req_0_uop_fp_single <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_fp_single, ((~_GEN_1) & _mshrs_io_replay_bits_uop_fp_single))
    s1_req_0_uop_xcpt_pf_if <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_xcpt_pf_if, ((~_GEN_1) & _mshrs_io_replay_bits_uop_xcpt_pf_if))
    s1_req_0_uop_xcpt_ae_if <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_xcpt_ae_if, ((~_GEN_1) & _mshrs_io_replay_bits_uop_xcpt_ae_if))
    s1_req_0_uop_xcpt_ma_if <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_xcpt_ma_if, ((~_GEN_1) & _mshrs_io_replay_bits_uop_xcpt_ma_if))
    s1_req_0_uop_bp_debug_if <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_bp_debug_if, ((~_GEN_1) & _mshrs_io_replay_bits_uop_bp_debug_if))
    s1_req_0_uop_bp_xcpt_if <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_bp_xcpt_if, ((~_GEN_1) & _mshrs_io_replay_bits_uop_bp_xcpt_if))
    s1_req_0_uop_debug_fsrc <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_debug_fsrc, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_debug_fsrc))
    s1_req_0_uop_debug_tsrc <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_debug_tsrc, mux(_GEN_1, lit(0, width: 2), _mshrs_io_replay_bits_uop_debug_tsrc))
    _s1_req_0_addr_1 = cat(
      lit(0, width: 8), _prober_io_meta_read_bits_tag, _prober_io_meta_read_bits_idx,
      lit(0, width: 6)
    )
    _s1_req_0_addr_2 = cat(
      lit(0, width: 8), _mshrs_io_meta_read_bits_tag, _mshrs_io_meta_read_bits_idx, lit(0, width: 6)
    )
    _s1_req_0_addr_3 = mux(prober_fire, _s1_req_0_addr_1, mux(_s0_type_T_1, _s1_req_0_addr_2, _mshrs_io_replay_bits_addr))
    _s1_req_0_addr_4 = mux(wb_fire, cat(lit(0, width: 8), _wb_io_meta_read_bits_tag, _wb_io_data_req_bits_addr), _s1_req_0_addr_3)
    s1_req_0_addr <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_addr, _s1_req_0_addr_4)
    s1_req_0_data <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_data, mux(_GEN_1, lit(0, width: 64), _mshrs_io_replay_bits_data))
    s1_req_0_is_hella <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_is_hella, ((~_GEN_1) & _mshrs_io_replay_bits_is_hella))
    self.REG <= _s1_valid_T_7
    self.REG_1 <= io_lsu_req_bits_0_valid
    _s1_send_resp_or_nack_0_5 = ((_mshrs_io_replay_bits_uop_mem_cmd == lit(0, width: 5)) | (_mshrs_io_replay_bits_uop_mem_cmd == lit(16, width: 5)))
    _s1_send_resp_or_nack_0_6 = ((_s1_send_resp_or_nack_0_5 | (_mshrs_io_replay_bits_uop_mem_cmd == lit(6, width: 5))) | (_mshrs_io_replay_bits_uop_mem_cmd == lit(7, width: 5)))
    _s1_send_resp_or_nack_0_7 = ((_s1_send_resp_or_nack_0_6 | (_mshrs_io_replay_bits_uop_mem_cmd == lit(4, width: 5))) | (_mshrs_io_replay_bits_uop_mem_cmd == lit(9, width: 5)))
    _s1_send_resp_or_nack_0_8 = ((_s1_send_resp_or_nack_0_7 | (_mshrs_io_replay_bits_uop_mem_cmd == lit(10, width: 5))) | (_mshrs_io_replay_bits_uop_mem_cmd == lit(11, width: 5)))
    _s1_send_resp_or_nack_0_9 = ((_s1_send_resp_or_nack_0_8 | (_mshrs_io_replay_bits_uop_mem_cmd == lit(8, width: 5))) | (_mshrs_io_replay_bits_uop_mem_cmd == lit(12, width: 5)))
    _s1_send_resp_or_nack_0_10 = ((_s1_send_resp_or_nack_0_9 | (_mshrs_io_replay_bits_uop_mem_cmd == lit(13, width: 5))) | (_mshrs_io_replay_bits_uop_mem_cmd == lit(14, width: 5)))
    _s1_send_resp_or_nack_0_11 = (_s0_send_resp_or_nack_T_1 & (_s1_send_resp_or_nack_0_10 | (_mshrs_io_replay_bits_uop_mem_cmd == lit(15, width: 5))))
    s1_send_resp_or_nack_0 <= mux(_s1_valid_T_7, io_lsu_req_bits_0_valid, _s1_send_resp_or_nack_0_11)
    _s1_type_12 = mux(wb_fire, lit(2, width: 3), mux(prober_fire, lit(1, width: 3), mux(_s0_type_T_1, lit(3, width: 3), lit(0, width: 3))))
    s1_type <= mux(_s1_valid_T_7, lit(4, width: 3), _s1_type_12)
    s1_mshr_meta_read_way_en <= _mshrs_io_meta_read_bits_way_en
    s1_replay_way_en <= _mshrs_io_replay_bits_way_en
    s1_wb_way_en <= _wb_io_data_req_bits_way_en
    s2_req_0_uop_uopc <= s1_req_0_uop_uopc
    s2_req_0_uop_inst <= s1_req_0_uop_inst
    s2_req_0_uop_debug_inst <= s1_req_0_uop_debug_inst
    s2_req_0_uop_is_rvc <= s1_req_0_uop_is_rvc
    s2_req_0_uop_debug_pc <= s1_req_0_uop_debug_pc
    s2_req_0_uop_iq_type <= s1_req_0_uop_iq_type
    s2_req_0_uop_fu_code <= s1_req_0_uop_fu_code
    s2_req_0_uop_ctrl_br_type <= s1_req_0_uop_ctrl_br_type
    s2_req_0_uop_ctrl_op1_sel <= s1_req_0_uop_ctrl_op1_sel
    s2_req_0_uop_ctrl_op2_sel <= s1_req_0_uop_ctrl_op2_sel
    s2_req_0_uop_ctrl_imm_sel <= s1_req_0_uop_ctrl_imm_sel
    s2_req_0_uop_ctrl_op_fcn <= s1_req_0_uop_ctrl_op_fcn
    s2_req_0_uop_ctrl_fcn_dw <= s1_req_0_uop_ctrl_fcn_dw
    s2_req_0_uop_ctrl_csr_cmd <= s1_req_0_uop_ctrl_csr_cmd
    s2_req_0_uop_ctrl_is_load <= s1_req_0_uop_ctrl_is_load
    s2_req_0_uop_ctrl_is_sta <= s1_req_0_uop_ctrl_is_sta
    s2_req_0_uop_ctrl_is_std <= s1_req_0_uop_ctrl_is_std
    s2_req_0_uop_iw_state <= s1_req_0_uop_iw_state
    s2_req_0_uop_iw_p1_poisoned <= s1_req_0_uop_iw_p1_poisoned
    s2_req_0_uop_iw_p2_poisoned <= s1_req_0_uop_iw_p2_poisoned
    s2_req_0_uop_is_br <= s1_req_0_uop_is_br
    s2_req_0_uop_is_jalr <= s1_req_0_uop_is_jalr
    s2_req_0_uop_is_jal <= s1_req_0_uop_is_jal
    s2_req_0_uop_is_sfb <= s1_req_0_uop_is_sfb
    s2_req_0_uop_br_mask <= (s1_req_0_uop_br_mask & (~io_lsu_brupdate_b1_resolve_mask))
    s2_req_0_uop_br_tag <= s1_req_0_uop_br_tag
    s2_req_0_uop_ftq_idx <= s1_req_0_uop_ftq_idx
    s2_req_0_uop_edge_inst <= s1_req_0_uop_edge_inst
    s2_req_0_uop_pc_lob <= s1_req_0_uop_pc_lob
    s2_req_0_uop_taken <= s1_req_0_uop_taken
    s2_req_0_uop_imm_packed <= s1_req_0_uop_imm_packed
    s2_req_0_uop_csr_addr <= s1_req_0_uop_csr_addr
    s2_req_0_uop_rob_idx <= s1_req_0_uop_rob_idx
    s2_req_0_uop_ldq_idx <= s1_req_0_uop_ldq_idx
    s2_req_0_uop_stq_idx <= s1_req_0_uop_stq_idx
    s2_req_0_uop_rxq_idx <= s1_req_0_uop_rxq_idx
    s2_req_0_uop_pdst <= s1_req_0_uop_pdst
    s2_req_0_uop_prs1 <= s1_req_0_uop_prs1
    s2_req_0_uop_prs2 <= s1_req_0_uop_prs2
    s2_req_0_uop_prs3 <= s1_req_0_uop_prs3
    s2_req_0_uop_ppred <= s1_req_0_uop_ppred
    s2_req_0_uop_prs1_busy <= s1_req_0_uop_prs1_busy
    s2_req_0_uop_prs2_busy <= s1_req_0_uop_prs2_busy
    s2_req_0_uop_prs3_busy <= s1_req_0_uop_prs3_busy
    s2_req_0_uop_ppred_busy <= s1_req_0_uop_ppred_busy
    s2_req_0_uop_stale_pdst <= s1_req_0_uop_stale_pdst
    s2_req_0_uop_exception <= s1_req_0_uop_exception
    s2_req_0_uop_exc_cause <= s1_req_0_uop_exc_cause
    s2_req_0_uop_bypassable <= s1_req_0_uop_bypassable
    s2_req_0_uop_mem_cmd <= s1_req_0_uop_mem_cmd
    s2_req_0_uop_mem_size <= s1_req_0_uop_mem_size
    s2_req_0_uop_mem_signed <= s1_req_0_uop_mem_signed
    s2_req_0_uop_is_fence <= s1_req_0_uop_is_fence
    s2_req_0_uop_is_fencei <= s1_req_0_uop_is_fencei
    s2_req_0_uop_is_amo <= s1_req_0_uop_is_amo
    s2_req_0_uop_uses_ldq <= s1_req_0_uop_uses_ldq
    s2_req_0_uop_uses_stq <= s1_req_0_uop_uses_stq
    s2_req_0_uop_is_sys_pc2epc <= s1_req_0_uop_is_sys_pc2epc
    s2_req_0_uop_is_unique <= s1_req_0_uop_is_unique
    s2_req_0_uop_flush_on_commit <= s1_req_0_uop_flush_on_commit
    s2_req_0_uop_ldst_is_rs1 <= s1_req_0_uop_ldst_is_rs1
    s2_req_0_uop_ldst <= s1_req_0_uop_ldst
    s2_req_0_uop_lrs1 <= s1_req_0_uop_lrs1
    s2_req_0_uop_lrs2 <= s1_req_0_uop_lrs2
    s2_req_0_uop_lrs3 <= s1_req_0_uop_lrs3
    s2_req_0_uop_ldst_val <= s1_req_0_uop_ldst_val
    s2_req_0_uop_dst_rtype <= s1_req_0_uop_dst_rtype
    s2_req_0_uop_lrs1_rtype <= s1_req_0_uop_lrs1_rtype
    s2_req_0_uop_lrs2_rtype <= s1_req_0_uop_lrs2_rtype
    s2_req_0_uop_frs3_en <= s1_req_0_uop_frs3_en
    s2_req_0_uop_fp_val <= s1_req_0_uop_fp_val
    s2_req_0_uop_fp_single <= s1_req_0_uop_fp_single
    s2_req_0_uop_xcpt_pf_if <= s1_req_0_uop_xcpt_pf_if
    s2_req_0_uop_xcpt_ae_if <= s1_req_0_uop_xcpt_ae_if
    s2_req_0_uop_xcpt_ma_if <= s1_req_0_uop_xcpt_ma_if
    s2_req_0_uop_bp_debug_if <= s1_req_0_uop_bp_debug_if
    s2_req_0_uop_bp_xcpt_if <= s1_req_0_uop_bp_xcpt_if
    s2_req_0_uop_debug_fsrc <= s1_req_0_uop_debug_fsrc
    s2_req_0_uop_debug_tsrc <= s1_req_0_uop_debug_tsrc
    s2_req_0_addr <= s1_req_0_addr
    s2_req_0_data <= s1_req_0_data
    s2_req_0_is_hella <= s1_req_0_is_hella
    s2_type <= s1_type
    _s2_valid_reg_13 = ((s1_valid_REG & (~io_lsu_s1_kill_0)) & ((io_lsu_brupdate_b1_mispredict_mask & s1_req_0_uop_br_mask) == lit(0, width: 8)))
    s2_valid_REG <= ((_s2_valid_reg_13 & (~(io_lsu_exception & s1_req_0_uop_uses_ldq))) & (~((s2_store_failed & (s1_type == lit(4, width: 3))) & s1_req_0_uop_uses_stq)))
    _s2_tag_match_way_0_14 = ((cat(lit(0, width: 8), _meta_0_io_resp_3_tag) == s1_req_0_addr[39..12]) & reduce_or(_meta_0_io_resp_3_coh_state))
    _s2_tag_match_way_0_15 = ((cat(lit(0, width: 8), _meta_0_io_resp_2_tag) == s1_req_0_addr[39..12]) & reduce_or(_meta_0_io_resp_2_coh_state))
    _s2_tag_match_way_0_16 = ((cat(lit(0, width: 8), _meta_0_io_resp_1_tag) == s1_req_0_addr[39..12]) & reduce_or(_meta_0_io_resp_1_coh_state))
    _s2_tag_match_way_0_17 = ((cat(lit(0, width: 8), _meta_0_io_resp_0_tag) == s1_req_0_addr[39..12]) & reduce_or(_meta_0_io_resp_0_coh_state))
    _s2_tag_match_way_0_18 = cat(
      _s2_tag_match_way_0_14, _s2_tag_match_way_0_15, _s2_tag_match_way_0_16, _s2_tag_match_way_0_17
    )
    s2_tag_match_way_0 <= case_expr(s1_type, {
      0 => s1_replay_way_en,
      2 => s1_wb_way_en,
      3 => s1_mshr_meta_read_way_en
    }, default: _s2_tag_match_way_0_18, width: 4)
    s2_hit_state_REG_state <= _meta_0_io_resp_0_coh_state
    s2_hit_state_REG_1_state <= _meta_0_io_resp_1_coh_state
    s2_hit_state_REG_2_state <= _meta_0_io_resp_2_coh_state
    s2_hit_state_REG_3_state <= _meta_0_io_resp_3_coh_state
    s2_wb_idx_matches_0 <= ((s1_req_0_addr[11..6] == _wb_io_idx_bits) & _wb_io_idx_valid)
    lrsc_addr <= mux((_GEN_2 & s2_lr), s2_req_0_addr[39..6], lrsc_addr)
    s2_lr_REG <= s1_nack_0
    s2_sc_REG <= s1_nack_0
    s2_replaced_way_en_REG <= cat(_lfsr_prng_io_out_1, _lfsr_prng_io_out_0)
    s2_repl_meta_REG_coh_state <= _meta_0_io_resp_0_coh_state
    s2_repl_meta_REG_tag <= _meta_0_io_resp_0_tag
    s2_repl_meta_REG_1_coh_state <= _meta_0_io_resp_1_coh_state
    s2_repl_meta_REG_1_tag <= _meta_0_io_resp_1_tag
    s2_repl_meta_REG_2_coh_state <= _meta_0_io_resp_2_coh_state
    s2_repl_meta_REG_2_tag <= _meta_0_io_resp_2_tag
    s2_repl_meta_REG_3_coh_state <= _meta_0_io_resp_3_coh_state
    s2_repl_meta_REG_3_tag <= _meta_0_io_resp_3_tag
    s2_nack_hit_0 <= s1_nack_0
    s2_send_resp_REG <= s1_send_resp_or_nack_0
    s2_send_nack_REG <= s1_send_resp_or_nack_0
    mshrs_io_meta_resp_bits_REG_0_coh_state <= _meta_0_io_resp_0_coh_state
    mshrs_io_meta_resp_bits_REG_1_coh_state <= _meta_0_io_resp_1_coh_state
    mshrs_io_meta_resp_bits_REG_2_coh_state <= _meta_0_io_resp_2_coh_state
    mshrs_io_meta_resp_bits_REG_3_coh_state <= _meta_0_io_resp_3_coh_state
    s3_req_addr <= s2_req_0_addr
    s3_req_data <= _amoalu_io_out
    _s3_valid_19 = (((((_s3_valid_T_1 | _s3_valid_T_2) | _s3_valid_T_4) | _s3_valid_T_6) | _s3_valid_T_7) | _s3_valid_T_8)
    _s3_valid_20 = (((((_s3_valid_19 | _s3_valid_T_9) | _s3_valid_T_13) | _s3_valid_T_14) | _s3_valid_T_15) | _s3_valid_T_16)
    s3_valid <= (((_s3_valid_T & (_s3_valid_20 | _s3_valid_T_17)) & (~s2_sc_fail)) & (~s2_send_nack_0))
    s4_req_addr <= s3_req_addr
    s4_req_data <= s3_req_data
    s4_valid <= s3_valid
    s5_req_addr <= s4_req_addr
    s5_req_data <= s4_req_data
    s5_valid <= s4_valid
    s3_way <= s2_tag_match_way_0
    _s1_valid_reg_21 = mux(_s1_valid_T_7, io_lsu_req_bits_0_valid, (((_s0_send_resp_or_nack_T_1 | wb_fire) | prober_fire) | _s0_type_T_1))
    _s1_valid_reg_22 = (_s1_valid_reg_21 & ((io_lsu_brupdate_b1_mispredict_mask & s0_req_0_uop_br_mask) == lit(0, width: 8)))
    _s1_valid_reg_23 = ((_s1_valid_reg_22 & (~(io_lsu_exception & s0_req_0_uop_uses_ldq))) & (~((s2_store_failed & _s1_valid_T_7) & s0_req_0_uop_uses_stq)))
    s1_valid_REG <= mux(reset, lit(0, width: 1), _s1_valid_reg_23)
    debug_sc_fail_addr <= mux(reset, lit(0, width: 40), mux((((~s2_valid_REG) | _GEN_0) | (~s2_sc_fail)), debug_sc_fail_addr, s2_req_0_addr))
    _debug_sc_fail_cnt_24 = mux(s2_sc_fail, (debug_sc_fail_cnt + lit(1, width: 32)).resize(32), mux(s2_sc, lit(0, width: 32), debug_sc_fail_cnt))
    _debug_sc_fail_cnt_25 = mux(s2_valid_REG, mux(_GEN_0, _debug_sc_fail_cnt_24, mux(s2_sc_fail, lit(1, width: 32), debug_sc_fail_cnt)), debug_sc_fail_cnt)
    debug_sc_fail_cnt <= mux(reset, lit(0, width: 32), _debug_sc_fail_cnt_25)
    _lrsc_count_26 = ((((s2_valid_REG & _mshrs_io_req_0_valid_T_10) & (~s2_hit_0)) & (~_s2_hit_T)) & s2_lrsc_addr_match_0)
    _lrsc_count_27 = mux(_GEN_2, mux(reduce_or(lrsc_count), lit(0, width: 7), mux(s2_lr, lit(79, width: 7), lrsc_count)), mux(reduce_or(lrsc_count), (lrsc_count - lit(1, width: 7)), lrsc_count))
    lrsc_count <= mux(reset, lit(0, width: 7), mux((_lrsc_count_26 & (~s2_nack_0)), lit(0, width: 7), _lrsc_count_27))
    _beatsleft_28 = mux((idle & auto_out_c_ready), mux((_wb_io_release_valid & _wb_io_release_bits_opcode[0]), lit(7, width: 9), lit(0, width: 9)), (beatsLeft - cat(lit(0, width: 8), _io_lsu_perf_release_T)))
    beatsLeft <= mux(reset, lit(0, width: 9), _beatsleft_28)
    state_0 <= mux(reset, lit(0, width: 1), mux(idle, _wb_io_release_valid, state_0))
    state_1 <= mux(reset, lit(0, width: 1), mux(idle, winner_1, state_1))
    _io_lsu_perf_release_counter_29 = mux((io_lsu_perf_release_counter == lit(0, width: 9)), io_lsu_perf_release_beats1, (io_lsu_perf_release_counter - lit(1, width: 9)))
    io_lsu_perf_release_counter <= mux(reset, lit(0, width: 9), mux(_io_lsu_perf_release_T, _io_lsu_perf_release_counter_29, io_lsu_perf_release_counter))
    _io_lsu_perf_acquire_counter_30 = mux((io_lsu_perf_acquire_counter == lit(0, width: 9)), io_lsu_perf_acquire_beats1, (io_lsu_perf_acquire_counter - lit(1, width: 9)))
    io_lsu_perf_acquire_counter <= mux(reset, lit(0, width: 9), mux(_io_lsu_perf_acquire_T, _io_lsu_perf_acquire_counter_30, io_lsu_perf_acquire_counter))
  end

  behavior do
    io_lsu_req_ready_0 <= (_metaReadArb_io_in_4_ready & _dataReadArb_io_in_2_ready)
    _wb_fire_T <= (wb_io_data_req_ready & _wb_io_meta_read_valid)
    _wb_fire_T_1 <= (wb_io_data_req_ready & _wb_io_data_req_valid)
    wb_io_data_req_ready <= (_metaReadArb_io_in_2_ready & _dataReadArb_io_in_1_ready)
    _s2_hit_state_0_state_31 = (mux(s2_tag_match_way_0[0], s2_hit_state_REG_state, lit(0, width: 2)) | mux(s2_tag_match_way_0[1], s2_hit_state_REG_1_state, lit(0, width: 2)))
    _s2_hit_state_0_state_32 = (_s2_hit_state_0_state_31 | mux(s2_tag_match_way_0[2], s2_hit_state_REG_2_state, lit(0, width: 2)))
    s2_hit_state_0_state <= (_s2_hit_state_0_state_32 | mux(s2_tag_match_way_0[3], s2_hit_state_REG_3_state, lit(0, width: 2)))
    _s3_valid_T_1 <= (s2_req_0_uop_mem_cmd == lit(1, width: 5))
    _s3_valid_T_2 <= (s2_req_0_uop_mem_cmd == lit(17, width: 5))
    _s3_valid_T_4 <= (s2_req_0_uop_mem_cmd == lit(7, width: 5))
    _s3_valid_T_6 <= (s2_req_0_uop_mem_cmd == lit(4, width: 5))
    _s3_valid_T_7 <= (s2_req_0_uop_mem_cmd == lit(9, width: 5))
    _s3_valid_T_8 <= (s2_req_0_uop_mem_cmd == lit(10, width: 5))
    _s3_valid_T_9 <= (s2_req_0_uop_mem_cmd == lit(11, width: 5))
    _s3_valid_T_13 <= (s2_req_0_uop_mem_cmd == lit(8, width: 5))
    _s3_valid_T_14 <= (s2_req_0_uop_mem_cmd == lit(12, width: 5))
    _s3_valid_T_15 <= (s2_req_0_uop_mem_cmd == lit(13, width: 5))
    _s3_valid_T_16 <= (s2_req_0_uop_mem_cmd == lit(14, width: 5))
    _s3_valid_T_17 <= (s2_req_0_uop_mem_cmd == lit(15, width: 5))
    _mshrs_io_req_0_valid_T_22 <= (s2_req_0_uop_mem_cmd == lit(3, width: 5))
    _mshrs_io_req_0_valid_T_26 <= (s2_req_0_uop_mem_cmd == lit(6, width: 5))
    __s2_has_permission_r_t_33 = (((((_s3_valid_T_1 | _s3_valid_T_2) | _s3_valid_T_4) | _s3_valid_T_6) | _s3_valid_T_7) | _s3_valid_T_8)
    __s2_has_permission_r_t_34 = ((((__s2_has_permission_r_t_33 | _s3_valid_T_9) | _s3_valid_T_13) | _s3_valid_T_14) | _s3_valid_T_15)
    __s2_has_permission_r_t_35 = ((((__s2_has_permission_r_t_34 | _s3_valid_T_16) | _s3_valid_T_17) | _mshrs_io_req_0_valid_T_22) | _mshrs_io_req_0_valid_T_26)
    _s2_has_permission_r_T <= cat(
      ((__s2_has_permission_r_t_34 | _s3_valid_T_16) | _s3_valid_T_17), __s2_has_permission_r_t_35,
      s2_hit_state_0_state
    )
    _s2_new_hit_state_r_T <= cat(
      ((__s2_has_permission_r_t_34 | _s3_valid_T_16) | _s3_valid_T_17), __s2_has_permission_r_t_35,
      s2_hit_state_0_state
    )
    _s2_new_hit_state_r_T_27 <= cat(lit(0, width: 1), (_s2_new_hit_state_r_T == lit(12, width: 4)))
    _GEN <= cat(
      lit(3, width: 2), lit(3, width: 2), lit(2, width: 2), _s2_new_hit_state_r_T_27,
      _s2_new_hit_state_r_T_27, _s2_new_hit_state_r_T_27, _s2_new_hit_state_r_T_27,
      _s2_new_hit_state_r_T_27, lit(3, width: 2), lit(2, width: 2), lit(2, width: 2),
      lit(1, width: 2), lit(3, width: 2), lit(2, width: 2), lit(1, width: 2), lit(0, width: 2)
    )
    __s2_hit_t_36 = (((_s2_has_permission_r_T == lit(3, width: 4)) | (_s2_has_permission_r_T == lit(2, width: 4))) | (_s2_has_permission_r_T == lit(1, width: 4)))
    __s2_hit_t_37 = ((__s2_hit_t_36 | (_s2_has_permission_r_T == lit(7, width: 4))) | (_s2_has_permission_r_T == lit(6, width: 4)))
    __s2_hit_t_38 = ((__s2_hit_t_37 | reduce_and(_s2_has_permission_r_T)) | (_s2_has_permission_r_T == lit(14, width: 4)))
    _s2_hit_T <= (reduce_or(s2_tag_match_way_0) & __s2_hit_t_38)
    _s2_hit_T_6 <= (s2_type == lit(2, width: 3))
    _s2_hit_0_39 = (s2_hit_state_0_state == (_GEN >> (_s2_new_hit_state_r_T.resize(6) * lit(2, width: 6)).resize(6))[1..0])
    s2_hit_0 <= ((((_s2_hit_T & _s2_hit_0_39) & (~_mshrs_io_block_hit_0)) | (~reduce_or(s2_type))) | _s2_hit_T_6)
    s2_sc <= (_s3_valid_T_4 & ((~s2_sc_REG) | (~reduce_or(s2_type))))
    s2_lrsc_addr_match_0 <= (reduce_or(lrsc_count[6..2]) & (lrsc_addr == s2_req_0_addr[39..6]))
    s2_sc_fail <= (s2_sc & (~s2_lrsc_addr_match_0))
    _mshrs_io_req_0_valid_T_10 <= (s2_type == lit(4, width: 3))
    _s2_data_muxed_0_40 = (mux(s2_tag_match_way_0[0], _data_io_resp_0_0, lit(0, width: 64)) | mux(s2_tag_match_way_0[1], _data_io_resp_0_1, lit(0, width: 64)))
    s2_data_muxed_0 <= ((_s2_data_muxed_0_40 | mux(s2_tag_match_way_0[2], _data_io_resp_0_2, lit(0, width: 64))) | mux(s2_tag_match_way_0[3], _data_io_resp_0_3, lit(0, width: 64)))
    _s2_repl_meta_T <= (s2_replaced_way_en_REG == lit(0, width: 2))
    _s2_repl_meta_T_1 <= (s2_replaced_way_en_REG == lit(1, width: 2))
    _s2_repl_meta_T_2 <= (s2_replaced_way_en_REG == lit(2, width: 2))
    _s3_valid_T <= (s2_valid_REG & s2_hit_0)
    s2_nack_victim_0 <= (_s3_valid_T & _mshrs_io_secondary_miss_0)
    s2_nack_wb_0 <= ((s2_valid_REG & (~s2_hit_0)) & s2_wb_idx_matches_0)
    _s2_nack_0_41 = ((((s2_valid_REG & (~s2_hit_0)) & (~_mshrs_io_req_0_ready)) | s2_nack_hit_0) | s2_nack_victim_0)
    s2_nack_0 <= ((_s2_nack_0_41 | s2_nack_wb_0) & reduce_or(s2_type))
    replace <= (_mshrs_io_req_0_ready & mshrs_io_req_0_valid)
    _mshrs_io_req_0_valid_T_24 <= (s2_req_0_uop_mem_cmd == lit(0, width: 5))
    _mshrs_io_req_0_valid_T_25 <= (s2_req_0_uop_mem_cmd == lit(16, width: 5))
    _s2_send_resp_0_42 = (((_mshrs_io_req_0_valid_T_24 | _mshrs_io_req_0_valid_T_25) | _mshrs_io_req_0_valid_T_26) | _s3_valid_T_4)
    _s2_send_resp_0_43 = (((((_s2_send_resp_0_42 | _s3_valid_T_6) | _s3_valid_T_7) | _s3_valid_T_8) | _s3_valid_T_9) | _s3_valid_T_13)
    _s2_send_resp_0_44 = (~((((_s2_send_resp_0_43 | _s3_valid_T_14) | _s3_valid_T_15) | _s3_valid_T_16) | _s3_valid_T_17))
    _s2_send_resp_0_45 = ((replace & ((__s2_has_permission_r_t_34 | _s3_valid_T_16) | _s3_valid_T_17)) & _s2_send_resp_0_44)
    s2_send_resp_0 <= ((s2_send_resp_REG & (~s2_nack_0)) & (s2_hit_0 | _s2_send_resp_0_45))
    s2_send_nack_0 <= (s2_send_nack_REG & s2_nack_0)
    s2_store_failed <= ((s2_valid_REG & s2_send_nack_0) & s2_req_0_uop_uses_stq)
    _io_lsu_nack_0_valid_T_4 <= (io_lsu_brupdate_b1_mispredict_mask & s2_req_0_uop_br_mask)
    _io_lsu_nack_0_valid_T_1 <= (io_lsu_exception & s2_req_0_uop_uses_ldq)
    _mshrs_io_req_0_valid_46 = (((((s2_valid_REG & (~s2_hit_0)) & (~s2_nack_hit_0)) & (~s2_nack_victim_0)) & (~s2_nack_wb_0)) & (_mshrs_io_req_0_valid_T_10 | (s2_type == lit(5, width: 3))))
    _mshrs_io_req_0_valid_47 = ((_mshrs_io_req_0_valid_46 & (_io_lsu_nack_0_valid_T_4 == lit(0, width: 8))) & (~_io_lsu_nack_0_valid_T_1))
    _mshrs_io_req_0_valid_48 = (((s2_req_0_uop_mem_cmd == lit(2, width: 5)) | _mshrs_io_req_0_valid_T_22) | _mshrs_io_req_0_valid_T_24)
    _mshrs_io_req_0_valid_49 = (((_mshrs_io_req_0_valid_48 | _mshrs_io_req_0_valid_T_25) | _mshrs_io_req_0_valid_T_26) | _s3_valid_T_4)
    _mshrs_io_req_0_valid_50 = ((((_mshrs_io_req_0_valid_49 | _s3_valid_T_6) | _s3_valid_T_7) | _s3_valid_T_8) | _s3_valid_T_9)
    _mshrs_io_req_0_valid_51 = ((((_mshrs_io_req_0_valid_50 | _s3_valid_T_13) | _s3_valid_T_14) | _s3_valid_T_15) | _s3_valid_T_16)
    mshrs_io_req_0_valid <= (_mshrs_io_req_0_valid_47 & (((_mshrs_io_req_0_valid_51 | _s3_valid_T_17) | _s3_valid_T_1) | _s3_valid_T_2))
    _nodeOut_b_ready_T <= (lrsc_count < lit(4, width: 7))
    _wb_io_mem_grant_T_1 <= (auto_out_d_bits_source == lit(2, width: 2))
    nodeOut_d_ready <= (_wb_io_mem_grant_T_1 | _mshrs_io_mem_grant_ready)
    idle <= (beatsLeft == lit(0, width: 9))
    winner_1 <= ((~_wb_io_release_valid) & _prober_io_rep_valid)
    _nodeOut_c_valid_T <= (_wb_io_release_valid | _prober_io_rep_valid)
    _io_lsu_perf_release_T <= (auto_out_c_ready & nodeOut_c_valid)
    muxState_0 <= mux(idle, _wb_io_release_valid, state_0)
    muxState_1 <= mux(idle, winner_1, state_1)
    nodeOut_c_valid <= mux(idle, _nodeOut_c_valid_T, ((state_0 & _wb_io_release_valid) | (state_1 & _prober_io_rep_valid)))
    _nodeOut_c_bits_T_14 <= (mux(muxState_0, lit(6, width: 4), lit(0, width: 4)) | mux(muxState_1, _prober_io_rep_bits_size, lit(0, width: 4)))
    _nodeOut_c_bits_T_20 <= (mux(muxState_0, _wb_io_release_bits_opcode, lit(0, width: 3)) | cat(muxState_1, lit(0, width: 2)))
    _io_lsu_perf_release_beats1_decode_T <= (lit(0xfff, width: 27) << _nodeOut_c_bits_T_14)
    io_lsu_perf_release_beats1 <= mux(_nodeOut_c_bits_T_20[0], (~_io_lsu_perf_release_beats1_decode_T[11..3]), lit(0, width: 9))
    _io_lsu_perf_acquire_T <= (auto_out_a_ready & _mshrs_io_mem_acquire_valid)
    _io_lsu_perf_acquire_beats1_decode_T <= (lit(0xfff, width: 27) << _mshrs_io_mem_acquire_bits_size)
    io_lsu_perf_acquire_beats1 <= mux(_mshrs_io_mem_acquire_bits_opcode[2], lit(0, width: 9), (~_io_lsu_perf_acquire_beats1_decode_T[11..3]))
    cache_resp_0_valid <= (s2_valid_REG & s2_send_resp_0)
    cache_resp_0_bits_data_zeroed <= mux(s2_req_0_addr[2], amoalu_io_lhs[63..32], amoalu_io_lhs[31..0])
    cache_resp_0_bits_data_zeroed_1 <= mux(s2_req_0_addr[1], cache_resp_0_bits_data_zeroed[31..16], cache_resp_0_bits_data_zeroed[15..0])
    _cache_resp_0_bits_data_zeroed_2_52 = mux(s2_req_0_addr[0], cache_resp_0_bits_data_zeroed_1[15..8], cache_resp_0_bits_data_zeroed_1[7..0])
    cache_resp_0_bits_data_zeroed_2 <= mux(s2_sc, lit(0, width: 8), _cache_resp_0_bits_data_zeroed_2_52)
    resp_0_bits_uop_uses_ldq <= mux(cache_resp_0_valid, s2_req_0_uop_uses_ldq, _mshrs_io_resp_bits_uop_uses_ldq)
    io_lsu_nack_0_valid_0 <= (((s2_valid_REG & s2_send_nack_0) & (~_io_lsu_nack_0_valid_T_1)) & (_io_lsu_nack_0_valid_T_4 == lit(0, width: 8)))
    _amoalu_io_lhs_53 = mux((s4_valid & (s2_req_0_addr[39..3] == s4_req_addr[39..3])), s4_req_data, mux((s5_valid & (s2_req_0_addr[39..3] == s5_req_addr[39..3])), s5_req_data, s2_data_muxed_0))
    amoalu_io_lhs <= mux((s3_valid & (s2_req_0_addr[39..3] == s3_req_addr[39..3])), s3_req_data, _amoalu_io_lhs_53)
    _amoalu_io_mask_T <= cat((s2_req_0_addr[0] | reduce_or(s2_req_0_uop_mem_size)), (~s2_req_0_addr[0]))
    __amoalu_io_mask_t_1_54 = (mux(s2_req_0_addr[1], _amoalu_io_mask_T, lit(0, width: 2)) | s2_req_0_uop_mem_size[1].replicate(2))
    _amoalu_io_mask_T_1 <= cat(__amoalu_io_mask_t_1_54, mux(s2_req_0_addr[1], lit(0, width: 2), _amoalu_io_mask_T))
    _GEN_0 <= (s2_req_0_addr == debug_sc_fail_addr)
    wb_fire <= (_wb_fire_T & _wb_fire_T_1)
    prober_fire <= (_metaReadArb_io_in_1_ready & _prober_io_meta_read_valid)
    _s1_valid_T_7 <= (io_lsu_req_ready_0 & io_lsu_req_valid)
    _s0_send_resp_or_nack_T_1 <= (_metaReadArb_io_in_0_ready & _mshrs_io_replay_valid)
    _s0_type_T_1 <= (_metaReadArb_io_in_3_ready & _mshrs_io_meta_read_valid)
    _GEN_1 <= ((wb_fire | prober_fire) | _s0_type_T_1)
    s0_req_0_uop_br_mask <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_br_mask, mux(_GEN_1, lit(0, width: 8), _mshrs_io_replay_bits_uop_br_mask))
    s0_req_0_uop_uses_ldq <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_uses_ldq, ((~_GEN_1) & _mshrs_io_replay_bits_uop_uses_ldq))
    s0_req_0_uop_uses_stq <= mux(_s1_valid_T_7, io_lsu_req_bits_0_bits_uop_uses_stq, ((~_GEN_1) & _mshrs_io_replay_bits_uop_uses_stq))
    s1_nack_0 <= ((s1_req_0_addr[11..6] == _prober_io_meta_write_bits_idx) & (~_prober_io_req_ready))
    s2_lr <= (_mshrs_io_req_0_valid_T_26 & ((~s2_lr_REG) | (~reduce_or(s2_type))))
    __gen_2_55 = (((_mshrs_io_req_0_valid_T_10 & s2_hit_0) & (~s2_nack_0)) | ((~reduce_or(s2_type)) & (s2_req_0_uop_mem_cmd != lit(5, width: 5))))
    _GEN_2 <= (s2_valid_REG & __gen_2_55)
    auto_out_a_valid <= _mshrs_io_mem_acquire_valid
    auto_out_a_bits_opcode <= _mshrs_io_mem_acquire_bits_opcode
    auto_out_a_bits_size <= _mshrs_io_mem_acquire_bits_size
    auto_out_b_ready <= (_prober_io_req_ready & _nodeOut_b_ready_T)
    auto_out_c_valid <= nodeOut_c_valid
    auto_out_c_bits_opcode <= _nodeOut_c_bits_T_20
    auto_out_c_bits_param <= (mux(muxState_0, _wb_io_release_bits_param, lit(0, width: 3)) | mux(muxState_1, _prober_io_rep_bits_param, lit(0, width: 3)))
    auto_out_c_bits_size <= _nodeOut_c_bits_T_14
    auto_out_c_bits_source <= (cat(muxState_0, lit(0, width: 1)) | mux(muxState_1, _prober_io_rep_bits_source, lit(0, width: 2)))
    auto_out_c_bits_address <= (mux(muxState_0, _wb_io_release_bits_address, lit(0, width: 32)) | mux(muxState_1, _prober_io_rep_bits_address, lit(0, width: 32)))
    auto_out_c_bits_data <= mux(muxState_0, _wb_io_release_bits_data, lit(0, width: 64))
    auto_out_d_ready <= nodeOut_d_ready
    io_lsu_req_ready <= io_lsu_req_ready_0
    _io_lsu_resp_0_valid_56 = (mux(cache_resp_0_valid, cache_resp_0_valid, _mshrs_io_resp_valid) & (~(io_lsu_exception & resp_0_bits_uop_uses_ldq)))
    _io_lsu_resp_0_valid_57 = (io_lsu_brupdate_b1_mispredict_mask & mux(cache_resp_0_valid, s2_req_0_uop_br_mask, _mshrs_io_resp_bits_uop_br_mask))
    io_lsu_resp_0_valid <= (_io_lsu_resp_0_valid_56 & (_io_lsu_resp_0_valid_57 == lit(0, width: 8)))
    io_lsu_resp_0_bits_uop_ldq_idx <= mux(cache_resp_0_valid, s2_req_0_uop_ldq_idx, _mshrs_io_resp_bits_uop_ldq_idx)
    io_lsu_resp_0_bits_uop_stq_idx <= mux(cache_resp_0_valid, s2_req_0_uop_stq_idx, _mshrs_io_resp_bits_uop_stq_idx)
    io_lsu_resp_0_bits_uop_is_amo <= mux(cache_resp_0_valid, s2_req_0_uop_is_amo, _mshrs_io_resp_bits_uop_is_amo)
    io_lsu_resp_0_bits_uop_uses_ldq <= resp_0_bits_uop_uses_ldq
    io_lsu_resp_0_bits_uop_uses_stq <= mux(cache_resp_0_valid, s2_req_0_uop_uses_stq, _mshrs_io_resp_bits_uop_uses_stq)
    _io_lsu_resp_0_bits_data_58 = mux((s2_req_0_uop_mem_size == lit(2, width: 2)), (s2_req_0_uop_mem_signed & cache_resp_0_bits_data_zeroed[31]).replicate(32), amoalu_io_lhs[63..32])
    _io_lsu_resp_0_bits_data_59 = mux((s2_req_0_uop_mem_size == lit(1, width: 2)), (s2_req_0_uop_mem_signed & cache_resp_0_bits_data_zeroed_1[15]).replicate(48), cat(_io_lsu_resp_0_bits_data_58, cache_resp_0_bits_data_zeroed[31..16]))
    _io_lsu_resp_0_bits_data_60 = mux(((s2_req_0_uop_mem_size == lit(0, width: 2)) | s2_sc), (s2_req_0_uop_mem_signed & cache_resp_0_bits_data_zeroed_2[7]).replicate(56), cat(_io_lsu_resp_0_bits_data_59, cache_resp_0_bits_data_zeroed_1[15..8]))
    _io_lsu_resp_0_bits_data_61 = cat(
      _io_lsu_resp_0_bits_data_60, cache_resp_0_bits_data_zeroed_2[7..1],
      (cache_resp_0_bits_data_zeroed_2[0] | s2_sc_fail)
    )
    io_lsu_resp_0_bits_data <= mux(cache_resp_0_valid, _io_lsu_resp_0_bits_data_61, _mshrs_io_resp_bits_data)
    io_lsu_resp_0_bits_is_hella <= mux(cache_resp_0_valid, s2_req_0_is_hella, _mshrs_io_resp_bits_is_hella)
    io_lsu_nack_0_valid <= io_lsu_nack_0_valid_0
    io_lsu_nack_0_bits_uop_ldq_idx <= s2_req_0_uop_ldq_idx
    io_lsu_nack_0_bits_uop_stq_idx <= s2_req_0_uop_stq_idx
    io_lsu_nack_0_bits_uop_uses_ldq <= s2_req_0_uop_uses_ldq
    io_lsu_nack_0_bits_uop_uses_stq <= s2_req_0_uop_uses_stq
    io_lsu_nack_0_bits_is_hella <= s2_req_0_is_hella
    io_lsu_ordered <= ((_mshrs_io_fence_rdy & (~s1_valid_REG)) & (~s2_valid_REG))
    _io_lsu_perf_acquire_62 = ((io_lsu_perf_acquire_counter == lit(1, width: 9)) | (io_lsu_perf_acquire_beats1 == lit(0, width: 9)))
    io_lsu_perf_acquire <= (_io_lsu_perf_acquire_62 & _io_lsu_perf_acquire_T)
    _io_lsu_perf_release_63 = ((io_lsu_perf_release_counter == lit(1, width: 9)) | (io_lsu_perf_release_beats1 == lit(0, width: 9)))
    io_lsu_perf_release <= (_io_lsu_perf_release_63 & _io_lsu_perf_release_T)
    wb_io_mem_grant <= ((nodeOut_d_ready & auto_out_d_valid) & _wb_io_mem_grant_T_1)
    wb_io_release_ready <= (auto_out_c_ready & (idle | state_0))
    prober_io_req_valid <= (auto_out_b_valid & _nodeOut_b_ready_T)
    prober_io_rep_ready <= (auto_out_c_ready & mux(idle, (~_wb_io_release_valid), state_1))
    prober_io_wb_rdy <= ((_prober_io_meta_write_bits_idx != _wb_io_idx_bits) | (~_wb_io_idx_valid))
    mshrs_io_req_0_bits_uop_br_mask <= (s2_req_0_uop_br_mask & (~io_lsu_brupdate_b1_resolve_mask))
    mshrs_io_req_0_bits_tag_match <= reduce_or(s2_tag_match_way_0)
    _mshrs_io_req_0_bits_old_meta_coh_state_64 = (mux(_s2_repl_meta_T, s2_repl_meta_REG_coh_state, lit(0, width: 2)) | mux(_s2_repl_meta_T_1, s2_repl_meta_REG_1_coh_state, lit(0, width: 2)))
    _mshrs_io_req_0_bits_old_meta_coh_state_65 = (_mshrs_io_req_0_bits_old_meta_coh_state_64 | mux(_s2_repl_meta_T_2, s2_repl_meta_REG_2_coh_state, lit(0, width: 2)))
    _mshrs_io_req_0_bits_old_meta_coh_state_66 = (_mshrs_io_req_0_bits_old_meta_coh_state_65 | mux(reduce_and(s2_replaced_way_en_REG), s2_repl_meta_REG_3_coh_state, lit(0, width: 2)))
    mshrs_io_req_0_bits_old_meta_coh_state <= mux(reduce_or(s2_tag_match_way_0), s2_hit_state_0_state, _mshrs_io_req_0_bits_old_meta_coh_state_66)
    _mshrs_io_req_0_bits_old_meta_tag_67 = (mux(_s2_repl_meta_T, s2_repl_meta_REG_tag, lit(0, width: 20)) | mux(_s2_repl_meta_T_1, s2_repl_meta_REG_1_tag, lit(0, width: 20)))
    _mshrs_io_req_0_bits_old_meta_tag_68 = (_mshrs_io_req_0_bits_old_meta_tag_67 | mux(_s2_repl_meta_T_2, s2_repl_meta_REG_2_tag, lit(0, width: 20)))
    mshrs_io_req_0_bits_old_meta_tag <= (_mshrs_io_req_0_bits_old_meta_tag_68 | mux(reduce_and(s2_replaced_way_en_REG), s2_repl_meta_REG_3_tag, lit(0, width: 20)))
    mshrs_io_req_0_bits_way_en <= mux(reduce_or(s2_tag_match_way_0), s2_tag_match_way_0, (lit(1, width: 4) << s2_replaced_way_en_REG))
    mshrs_io_req_is_probe_0 <= ((s2_type == lit(1, width: 3)) & s2_valid_REG)
    mshrs_io_resp_ready <= (~cache_resp_0_valid)
    mshrs_io_mem_grant_valid <= ((~_wb_io_mem_grant_T_1) & auto_out_d_valid)
    mshrs_io_meta_resp_valid <= ((~s2_nack_hit_0) | _prober_io_mshr_wb_rdy)
    _mshrs_io_meta_resp_bits_coh_state_69 = (mux(s2_tag_match_way_0[0], mshrs_io_meta_resp_bits_REG_0_coh_state, lit(0, width: 2)) | mux(s2_tag_match_way_0[1], mshrs_io_meta_resp_bits_REG_1_coh_state, lit(0, width: 2)))
    _mshrs_io_meta_resp_bits_coh_state_70 = (_mshrs_io_meta_resp_bits_coh_state_69 | mux(s2_tag_match_way_0[2], mshrs_io_meta_resp_bits_REG_2_coh_state, lit(0, width: 2)))
    mshrs_io_meta_resp_bits_coh_state <= (_mshrs_io_meta_resp_bits_coh_state_70 | mux(s2_tag_match_way_0[3], mshrs_io_meta_resp_bits_REG_3_coh_state, lit(0, width: 2)))
    meta_0_io_write_valid <= (_meta_0_io_write_ready & _metaWriteArb_io_out_valid)
    metaReadArb_io_in_0_bits_req_0_idx <= _mshrs_io_replay_bits_addr[11..6]
    metaReadArb_io_in_4_bits_req_0_idx <= io_lsu_req_bits_0_bits_addr[11..6]
    data_io_read_0_valid <= (_dataReadArb_io_out_bits_valid_0 & _dataReadArb_io_out_valid)
    dataWriteArb_io_in_0_bits_addr <= s3_req_addr[11..0]
    dataWriteArb_io_out_ready <= lit(1, width: 1)
    dataReadArb_io_in_0_bits_req_0_addr <= _mshrs_io_replay_bits_addr[11..0]
    dataReadArb_io_in_2_bits_req_0_addr <= io_lsu_req_bits_0_bits_addr[11..0]
    wbArb_io_in_0_bits_voluntary <= lit(0, width: 1)
    _amoalu_io_mask_71 = (mux(s2_req_0_addr[2], _amoalu_io_mask_T_1, lit(0, width: 4)) | reduce_and(s2_req_0_uop_mem_size).replicate(4))
    amoalu_io_mask <= cat(_amoalu_io_mask_71, mux(s2_req_0_addr[2], lit(0, width: 4), _amoalu_io_mask_T_1))
  end
end
