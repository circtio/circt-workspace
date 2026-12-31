# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomCore.sv:64 (fixed configuration)
class BoomCore < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomCore"
  end

  input :clock
  input :reset
  input :io_hartid
  input :io_interrupts_debug
  input :io_interrupts_mtip
  input :io_interrupts_msip
  input :io_interrupts_meip
  input :io_interrupts_seip
  output :io_ifu_fetchpacket_ready
  input :io_ifu_fetchpacket_valid
  input :io_ifu_fetchpacket_bits_uops_0_valid
  input :io_ifu_fetchpacket_bits_uops_0_bits_inst, width: 32
  input :io_ifu_fetchpacket_bits_uops_0_bits_debug_inst, width: 32
  input :io_ifu_fetchpacket_bits_uops_0_bits_is_rvc
  input :io_ifu_fetchpacket_bits_uops_0_bits_debug_pc, width: 40
  input :io_ifu_fetchpacket_bits_uops_0_bits_is_sfb
  input :io_ifu_fetchpacket_bits_uops_0_bits_ftq_idx, width: 4
  input :io_ifu_fetchpacket_bits_uops_0_bits_edge_inst
  input :io_ifu_fetchpacket_bits_uops_0_bits_pc_lob, width: 6
  input :io_ifu_fetchpacket_bits_uops_0_bits_taken
  input :io_ifu_fetchpacket_bits_uops_0_bits_xcpt_pf_if
  input :io_ifu_fetchpacket_bits_uops_0_bits_xcpt_ae_if
  input :io_ifu_fetchpacket_bits_uops_0_bits_bp_debug_if
  input :io_ifu_fetchpacket_bits_uops_0_bits_bp_xcpt_if
  input :io_ifu_fetchpacket_bits_uops_0_bits_debug_fsrc, width: 2
  output :io_ifu_get_pc_0_ftq_idx, width: 4
  input :io_ifu_get_pc_0_entry_cfi_idx_valid
  input :io_ifu_get_pc_0_entry_cfi_idx_bits, width: 2
  input :io_ifu_get_pc_0_entry_ras_idx, width: 5
  input :io_ifu_get_pc_0_entry_start_bank
  input :io_ifu_get_pc_0_pc, width: 40
  input :io_ifu_get_pc_0_com_pc, width: 40
  input :io_ifu_get_pc_0_next_val
  input :io_ifu_get_pc_0_next_pc, width: 40
  output :io_ifu_get_pc_1_ftq_idx, width: 4
  input :io_ifu_get_pc_1_entry_cfi_idx_bits, width: 2
  input :io_ifu_get_pc_1_entry_br_mask, width: 4
  input :io_ifu_get_pc_1_entry_cfi_is_call
  input :io_ifu_get_pc_1_entry_cfi_is_ret
  input :io_ifu_get_pc_1_entry_start_bank
  input :io_ifu_get_pc_1_ghist_old_history, width: 64
  input :io_ifu_get_pc_1_ghist_current_saw_branch_not_taken
  input :io_ifu_get_pc_1_ghist_new_saw_branch_not_taken
  input :io_ifu_get_pc_1_ghist_new_saw_branch_taken
  input :io_ifu_get_pc_1_ghist_ras_idx, width: 5
  input :io_ifu_get_pc_1_pc, width: 40
  output :io_ifu_sfence_valid
  output :io_ifu_sfence_bits_rs1
  output :io_ifu_sfence_bits_rs2
  output :io_ifu_sfence_bits_addr, width: 39
  output :io_ifu_brupdate_b2_uop_ftq_idx, width: 4
  output :io_ifu_brupdate_b2_uop_pc_lob, width: 6
  output :io_ifu_brupdate_b2_mispredict
  output :io_ifu_brupdate_b2_taken
  output :io_ifu_redirect_flush
  output :io_ifu_redirect_val
  output :io_ifu_redirect_pc, width: 40
  output :io_ifu_redirect_ftq_idx, width: 4
  output :io_ifu_redirect_ghist_old_history, width: 64
  output :io_ifu_redirect_ghist_current_saw_branch_not_taken
  output :io_ifu_redirect_ghist_new_saw_branch_not_taken
  output :io_ifu_redirect_ghist_new_saw_branch_taken
  output :io_ifu_redirect_ghist_ras_idx, width: 5
  output :io_ifu_commit_valid
  output :io_ifu_commit_bits, width: 16
  output :io_ifu_flush_icache
  input :io_ifu_perf_acquire
  input :io_ifu_perf_tlbMiss
  output :io_ptw_ptbr_mode, width: 4
  output :io_ptw_ptbr_ppn, width: 44
  output :io_ptw_sfence_valid
  output :io_ptw_sfence_bits_rs1
  output :io_ptw_sfence_bits_rs2
  output :io_ptw_sfence_bits_addr, width: 39
  output :io_ptw_status_debug
  output :io_ptw_status_dprv, width: 2
  output :io_ptw_status_prv, width: 2
  output :io_ptw_status_mxr
  output :io_ptw_status_sum
  output :io_ptw_pmp_0_cfg_l
  output :io_ptw_pmp_0_cfg_a, width: 2
  output :io_ptw_pmp_0_cfg_x
  output :io_ptw_pmp_0_cfg_w
  output :io_ptw_pmp_0_cfg_r
  output :io_ptw_pmp_0_addr, width: 30
  output :io_ptw_pmp_0_mask, width: 32
  output :io_ptw_pmp_1_cfg_l
  output :io_ptw_pmp_1_cfg_a, width: 2
  output :io_ptw_pmp_1_cfg_x
  output :io_ptw_pmp_1_cfg_w
  output :io_ptw_pmp_1_cfg_r
  output :io_ptw_pmp_1_addr, width: 30
  output :io_ptw_pmp_1_mask, width: 32
  output :io_ptw_pmp_2_cfg_l
  output :io_ptw_pmp_2_cfg_a, width: 2
  output :io_ptw_pmp_2_cfg_x
  output :io_ptw_pmp_2_cfg_w
  output :io_ptw_pmp_2_cfg_r
  output :io_ptw_pmp_2_addr, width: 30
  output :io_ptw_pmp_2_mask, width: 32
  output :io_ptw_pmp_3_cfg_l
  output :io_ptw_pmp_3_cfg_a, width: 2
  output :io_ptw_pmp_3_cfg_x
  output :io_ptw_pmp_3_cfg_w
  output :io_ptw_pmp_3_cfg_r
  output :io_ptw_pmp_3_addr, width: 30
  output :io_ptw_pmp_3_mask, width: 32
  output :io_ptw_pmp_4_cfg_l
  output :io_ptw_pmp_4_cfg_a, width: 2
  output :io_ptw_pmp_4_cfg_x
  output :io_ptw_pmp_4_cfg_w
  output :io_ptw_pmp_4_cfg_r
  output :io_ptw_pmp_4_addr, width: 30
  output :io_ptw_pmp_4_mask, width: 32
  output :io_ptw_pmp_5_cfg_l
  output :io_ptw_pmp_5_cfg_a, width: 2
  output :io_ptw_pmp_5_cfg_x
  output :io_ptw_pmp_5_cfg_w
  output :io_ptw_pmp_5_cfg_r
  output :io_ptw_pmp_5_addr, width: 30
  output :io_ptw_pmp_5_mask, width: 32
  output :io_ptw_pmp_6_cfg_l
  output :io_ptw_pmp_6_cfg_a, width: 2
  output :io_ptw_pmp_6_cfg_x
  output :io_ptw_pmp_6_cfg_w
  output :io_ptw_pmp_6_cfg_r
  output :io_ptw_pmp_6_addr, width: 30
  output :io_ptw_pmp_6_mask, width: 32
  output :io_ptw_pmp_7_cfg_l
  output :io_ptw_pmp_7_cfg_a, width: 2
  output :io_ptw_pmp_7_cfg_x
  output :io_ptw_pmp_7_cfg_w
  output :io_ptw_pmp_7_cfg_r
  output :io_ptw_pmp_7_addr, width: 30
  output :io_ptw_pmp_7_mask, width: 32
  input :io_ptw_perf_l2miss
  output :io_lsu_exe_0_req_valid
  output :io_lsu_exe_0_req_bits_uop_uopc, width: 7
  output :io_lsu_exe_0_req_bits_uop_inst, width: 32
  output :io_lsu_exe_0_req_bits_uop_debug_inst, width: 32
  output :io_lsu_exe_0_req_bits_uop_is_rvc
  output :io_lsu_exe_0_req_bits_uop_debug_pc, width: 40
  output :io_lsu_exe_0_req_bits_uop_iq_type, width: 3
  output :io_lsu_exe_0_req_bits_uop_fu_code, width: 10
  output :io_lsu_exe_0_req_bits_uop_ctrl_br_type, width: 4
  output :io_lsu_exe_0_req_bits_uop_ctrl_op1_sel, width: 2
  output :io_lsu_exe_0_req_bits_uop_ctrl_op2_sel, width: 3
  output :io_lsu_exe_0_req_bits_uop_ctrl_imm_sel, width: 3
  output :io_lsu_exe_0_req_bits_uop_ctrl_op_fcn, width: 5
  output :io_lsu_exe_0_req_bits_uop_ctrl_fcn_dw
  output :io_lsu_exe_0_req_bits_uop_ctrl_csr_cmd, width: 3
  output :io_lsu_exe_0_req_bits_uop_ctrl_is_load
  output :io_lsu_exe_0_req_bits_uop_ctrl_is_sta
  output :io_lsu_exe_0_req_bits_uop_ctrl_is_std
  output :io_lsu_exe_0_req_bits_uop_iw_state, width: 2
  output :io_lsu_exe_0_req_bits_uop_is_br
  output :io_lsu_exe_0_req_bits_uop_is_jalr
  output :io_lsu_exe_0_req_bits_uop_is_jal
  output :io_lsu_exe_0_req_bits_uop_is_sfb
  output :io_lsu_exe_0_req_bits_uop_br_mask, width: 8
  output :io_lsu_exe_0_req_bits_uop_br_tag, width: 3
  output :io_lsu_exe_0_req_bits_uop_ftq_idx, width: 4
  output :io_lsu_exe_0_req_bits_uop_edge_inst
  output :io_lsu_exe_0_req_bits_uop_pc_lob, width: 6
  output :io_lsu_exe_0_req_bits_uop_taken
  output :io_lsu_exe_0_req_bits_uop_imm_packed, width: 20
  output :io_lsu_exe_0_req_bits_uop_csr_addr, width: 12
  output :io_lsu_exe_0_req_bits_uop_rob_idx, width: 5
  output :io_lsu_exe_0_req_bits_uop_ldq_idx, width: 3
  output :io_lsu_exe_0_req_bits_uop_stq_idx, width: 3
  output :io_lsu_exe_0_req_bits_uop_rxq_idx, width: 2
  output :io_lsu_exe_0_req_bits_uop_pdst, width: 6
  output :io_lsu_exe_0_req_bits_uop_prs1, width: 6
  output :io_lsu_exe_0_req_bits_uop_prs2, width: 6
  output :io_lsu_exe_0_req_bits_uop_prs3, width: 6
  output :io_lsu_exe_0_req_bits_uop_ppred, width: 4
  output :io_lsu_exe_0_req_bits_uop_prs1_busy
  output :io_lsu_exe_0_req_bits_uop_prs2_busy
  output :io_lsu_exe_0_req_bits_uop_prs3_busy
  output :io_lsu_exe_0_req_bits_uop_ppred_busy
  output :io_lsu_exe_0_req_bits_uop_stale_pdst, width: 6
  output :io_lsu_exe_0_req_bits_uop_exception
  output :io_lsu_exe_0_req_bits_uop_exc_cause, width: 64
  output :io_lsu_exe_0_req_bits_uop_bypassable
  output :io_lsu_exe_0_req_bits_uop_mem_cmd, width: 5
  output :io_lsu_exe_0_req_bits_uop_mem_size, width: 2
  output :io_lsu_exe_0_req_bits_uop_mem_signed
  output :io_lsu_exe_0_req_bits_uop_is_fence
  output :io_lsu_exe_0_req_bits_uop_is_fencei
  output :io_lsu_exe_0_req_bits_uop_is_amo
  output :io_lsu_exe_0_req_bits_uop_uses_ldq
  output :io_lsu_exe_0_req_bits_uop_uses_stq
  output :io_lsu_exe_0_req_bits_uop_is_sys_pc2epc
  output :io_lsu_exe_0_req_bits_uop_is_unique
  output :io_lsu_exe_0_req_bits_uop_flush_on_commit
  output :io_lsu_exe_0_req_bits_uop_ldst_is_rs1
  output :io_lsu_exe_0_req_bits_uop_ldst, width: 6
  output :io_lsu_exe_0_req_bits_uop_lrs1, width: 6
  output :io_lsu_exe_0_req_bits_uop_lrs2, width: 6
  output :io_lsu_exe_0_req_bits_uop_lrs3, width: 6
  output :io_lsu_exe_0_req_bits_uop_ldst_val
  output :io_lsu_exe_0_req_bits_uop_dst_rtype, width: 2
  output :io_lsu_exe_0_req_bits_uop_lrs1_rtype, width: 2
  output :io_lsu_exe_0_req_bits_uop_lrs2_rtype, width: 2
  output :io_lsu_exe_0_req_bits_uop_frs3_en
  output :io_lsu_exe_0_req_bits_uop_fp_val
  output :io_lsu_exe_0_req_bits_uop_fp_single
  output :io_lsu_exe_0_req_bits_uop_xcpt_pf_if
  output :io_lsu_exe_0_req_bits_uop_xcpt_ae_if
  output :io_lsu_exe_0_req_bits_uop_xcpt_ma_if
  output :io_lsu_exe_0_req_bits_uop_bp_debug_if
  output :io_lsu_exe_0_req_bits_uop_bp_xcpt_if
  output :io_lsu_exe_0_req_bits_uop_debug_fsrc, width: 2
  output :io_lsu_exe_0_req_bits_uop_debug_tsrc, width: 2
  output :io_lsu_exe_0_req_bits_data, width: 64
  output :io_lsu_exe_0_req_bits_addr, width: 40
  output :io_lsu_exe_0_req_bits_mxcpt_valid
  output :io_lsu_exe_0_req_bits_sfence_valid
  output :io_lsu_exe_0_req_bits_sfence_bits_rs1
  output :io_lsu_exe_0_req_bits_sfence_bits_rs2
  output :io_lsu_exe_0_req_bits_sfence_bits_addr, width: 39
  input :io_lsu_exe_0_iresp_valid
  input :io_lsu_exe_0_iresp_bits_uop_rob_idx, width: 5
  input :io_lsu_exe_0_iresp_bits_uop_pdst, width: 6
  input :io_lsu_exe_0_iresp_bits_uop_is_amo
  input :io_lsu_exe_0_iresp_bits_uop_uses_stq
  input :io_lsu_exe_0_iresp_bits_uop_dst_rtype, width: 2
  input :io_lsu_exe_0_iresp_bits_data, width: 64
  input :io_lsu_exe_0_fresp_valid
  input :io_lsu_exe_0_fresp_bits_uop_uopc, width: 7
  input :io_lsu_exe_0_fresp_bits_uop_br_mask, width: 8
  input :io_lsu_exe_0_fresp_bits_uop_rob_idx, width: 5
  input :io_lsu_exe_0_fresp_bits_uop_stq_idx, width: 3
  input :io_lsu_exe_0_fresp_bits_uop_pdst, width: 6
  input :io_lsu_exe_0_fresp_bits_uop_mem_size, width: 2
  input :io_lsu_exe_0_fresp_bits_uop_is_amo
  input :io_lsu_exe_0_fresp_bits_uop_uses_stq
  input :io_lsu_exe_0_fresp_bits_uop_dst_rtype, width: 2
  input :io_lsu_exe_0_fresp_bits_uop_fp_val
  input :io_lsu_exe_0_fresp_bits_data, width: 65
  output :io_lsu_dis_uops_0_valid
  output :io_lsu_dis_uops_0_bits_uopc, width: 7
  output :io_lsu_dis_uops_0_bits_inst, width: 32
  output :io_lsu_dis_uops_0_bits_debug_inst, width: 32
  output :io_lsu_dis_uops_0_bits_is_rvc
  output :io_lsu_dis_uops_0_bits_debug_pc, width: 40
  output :io_lsu_dis_uops_0_bits_iq_type, width: 3
  output :io_lsu_dis_uops_0_bits_fu_code, width: 10
  output :io_lsu_dis_uops_0_bits_ctrl_br_type, width: 4
  output :io_lsu_dis_uops_0_bits_ctrl_op1_sel, width: 2
  output :io_lsu_dis_uops_0_bits_ctrl_op2_sel, width: 3
  output :io_lsu_dis_uops_0_bits_ctrl_imm_sel, width: 3
  output :io_lsu_dis_uops_0_bits_ctrl_op_fcn, width: 5
  output :io_lsu_dis_uops_0_bits_ctrl_fcn_dw
  output :io_lsu_dis_uops_0_bits_ctrl_csr_cmd, width: 3
  output :io_lsu_dis_uops_0_bits_ctrl_is_load
  output :io_lsu_dis_uops_0_bits_ctrl_is_sta
  output :io_lsu_dis_uops_0_bits_ctrl_is_std
  output :io_lsu_dis_uops_0_bits_iw_state, width: 2
  output :io_lsu_dis_uops_0_bits_iw_p1_poisoned
  output :io_lsu_dis_uops_0_bits_iw_p2_poisoned
  output :io_lsu_dis_uops_0_bits_is_br
  output :io_lsu_dis_uops_0_bits_is_jalr
  output :io_lsu_dis_uops_0_bits_is_jal
  output :io_lsu_dis_uops_0_bits_is_sfb
  output :io_lsu_dis_uops_0_bits_br_mask, width: 8
  output :io_lsu_dis_uops_0_bits_br_tag, width: 3
  output :io_lsu_dis_uops_0_bits_ftq_idx, width: 4
  output :io_lsu_dis_uops_0_bits_edge_inst
  output :io_lsu_dis_uops_0_bits_pc_lob, width: 6
  output :io_lsu_dis_uops_0_bits_taken
  output :io_lsu_dis_uops_0_bits_imm_packed, width: 20
  output :io_lsu_dis_uops_0_bits_csr_addr, width: 12
  output :io_lsu_dis_uops_0_bits_rob_idx, width: 5
  output :io_lsu_dis_uops_0_bits_ldq_idx, width: 3
  output :io_lsu_dis_uops_0_bits_stq_idx, width: 3
  output :io_lsu_dis_uops_0_bits_rxq_idx, width: 2
  output :io_lsu_dis_uops_0_bits_pdst, width: 6
  output :io_lsu_dis_uops_0_bits_prs1, width: 6
  output :io_lsu_dis_uops_0_bits_prs2, width: 6
  output :io_lsu_dis_uops_0_bits_prs3, width: 6
  output :io_lsu_dis_uops_0_bits_prs1_busy
  output :io_lsu_dis_uops_0_bits_prs2_busy
  output :io_lsu_dis_uops_0_bits_prs3_busy
  output :io_lsu_dis_uops_0_bits_stale_pdst, width: 6
  output :io_lsu_dis_uops_0_bits_exception
  output :io_lsu_dis_uops_0_bits_exc_cause, width: 64
  output :io_lsu_dis_uops_0_bits_bypassable
  output :io_lsu_dis_uops_0_bits_mem_cmd, width: 5
  output :io_lsu_dis_uops_0_bits_mem_size, width: 2
  output :io_lsu_dis_uops_0_bits_mem_signed
  output :io_lsu_dis_uops_0_bits_is_fence
  output :io_lsu_dis_uops_0_bits_is_fencei
  output :io_lsu_dis_uops_0_bits_is_amo
  output :io_lsu_dis_uops_0_bits_uses_ldq
  output :io_lsu_dis_uops_0_bits_uses_stq
  output :io_lsu_dis_uops_0_bits_is_sys_pc2epc
  output :io_lsu_dis_uops_0_bits_is_unique
  output :io_lsu_dis_uops_0_bits_flush_on_commit
  output :io_lsu_dis_uops_0_bits_ldst_is_rs1
  output :io_lsu_dis_uops_0_bits_ldst, width: 6
  output :io_lsu_dis_uops_0_bits_lrs1, width: 6
  output :io_lsu_dis_uops_0_bits_lrs2, width: 6
  output :io_lsu_dis_uops_0_bits_lrs3, width: 6
  output :io_lsu_dis_uops_0_bits_ldst_val
  output :io_lsu_dis_uops_0_bits_dst_rtype, width: 2
  output :io_lsu_dis_uops_0_bits_lrs1_rtype, width: 2
  output :io_lsu_dis_uops_0_bits_lrs2_rtype, width: 2
  output :io_lsu_dis_uops_0_bits_frs3_en
  output :io_lsu_dis_uops_0_bits_fp_val
  output :io_lsu_dis_uops_0_bits_fp_single
  output :io_lsu_dis_uops_0_bits_xcpt_pf_if
  output :io_lsu_dis_uops_0_bits_xcpt_ae_if
  output :io_lsu_dis_uops_0_bits_xcpt_ma_if
  output :io_lsu_dis_uops_0_bits_bp_debug_if
  output :io_lsu_dis_uops_0_bits_bp_xcpt_if
  output :io_lsu_dis_uops_0_bits_debug_fsrc, width: 2
  output :io_lsu_dis_uops_0_bits_debug_tsrc, width: 2
  input :io_lsu_dis_ldq_idx_0, width: 3
  input :io_lsu_dis_stq_idx_0, width: 3
  input :io_lsu_ldq_full_0
  input :io_lsu_stq_full_0
  input :io_lsu_fp_stdata_ready
  output :io_lsu_fp_stdata_valid
  output :io_lsu_fp_stdata_bits_uop_br_mask, width: 8
  output :io_lsu_fp_stdata_bits_uop_rob_idx, width: 5
  output :io_lsu_fp_stdata_bits_uop_stq_idx, width: 3
  output :io_lsu_fp_stdata_bits_data, width: 64
  output :io_lsu_commit_valids_0
  output :io_lsu_commit_uops_0_uses_ldq
  output :io_lsu_commit_uops_0_uses_stq
  output :io_lsu_commit_load_at_rob_head
  input :io_lsu_clr_bsy_0_valid
  input :io_lsu_clr_bsy_0_bits, width: 5
  input :io_lsu_clr_bsy_1_valid
  input :io_lsu_clr_bsy_1_bits, width: 5
  output :io_lsu_fence_dmem
  input :io_lsu_spec_ld_wakeup_0_valid
  input :io_lsu_spec_ld_wakeup_0_bits, width: 6
  input :io_lsu_ld_miss
  output :io_lsu_brupdate_b1_resolve_mask, width: 8
  output :io_lsu_brupdate_b1_mispredict_mask, width: 8
  output :io_lsu_brupdate_b2_uop_ldq_idx, width: 3
  output :io_lsu_brupdate_b2_uop_stq_idx, width: 3
  output :io_lsu_brupdate_b2_mispredict
  output :io_lsu_rob_head_idx, width: 5
  output :io_lsu_exception
  input :io_lsu_fencei_rdy
  input :io_lsu_lxcpt_valid
  input :io_lsu_lxcpt_bits_uop_br_mask, width: 8
  input :io_lsu_lxcpt_bits_uop_rob_idx, width: 5
  input :io_lsu_lxcpt_bits_cause, width: 5
  input :io_lsu_lxcpt_bits_badvaddr, width: 40
  input :io_lsu_perf_acquire
  input :io_lsu_perf_release
  input :io_lsu_perf_tlbMiss

  wire :dis_stalls_0
  wire :_ftq_arb_io_in_2_ready
  wire :_csr_io_rw_rdata, width: 64
  wire :_csr_io_decode_0_fp_illegal
  wire :_csr_io_decode_0_read_illegal
  wire :_csr_io_decode_0_write_illegal
  wire :_csr_io_decode_0_write_flush
  wire :_csr_io_decode_0_system_illegal
  wire :_csr_io_csr_stall
  wire :_csr_io_singleStep
  wire :_csr_io_status_debug
  wire :_csr_io_evec, width: 40
  wire :_csr_io_fcsr_rm, width: 3
  wire :_csr_io_interrupt
  wire :_csr_io_interrupt_cause, width: 64
  wire :_csr_io_counters_0_eventSel, width: 64
  wire :_csr_io_counters_1_eventSel, width: 64
  wire :_csr_io_customCSRs_0_value, width: 64
  wire :_rob_io_rob_tail_idx, width: 5
  wire :_rob_io_commit_valids_0
  wire :_rob_io_commit_arch_valids_0
  wire :_rob_io_commit_uops_0_is_br
  wire :_rob_io_commit_uops_0_is_jalr
  wire :_rob_io_commit_uops_0_is_jal
  wire :_rob_io_commit_uops_0_ftq_idx, width: 4
  wire :_rob_io_commit_uops_0_pdst, width: 6
  wire :_rob_io_commit_uops_0_stale_pdst, width: 6
  wire :_rob_io_commit_uops_0_is_fencei
  wire :_rob_io_commit_uops_0_ldst, width: 6
  wire :_rob_io_commit_uops_0_ldst_val
  wire :_rob_io_commit_uops_0_dst_rtype, width: 2
  wire :_rob_io_commit_uops_0_debug_fsrc, width: 2
  wire :_rob_io_commit_fflags_valid
  wire :_rob_io_commit_fflags_bits, width: 5
  wire :_rob_io_commit_rbk_valids_0
  wire :_rob_io_commit_rollback
  wire :_rob_io_com_xcpt_valid
  wire :_rob_io_com_xcpt_bits_ftq_idx, width: 4
  wire :_rob_io_com_xcpt_bits_edge_inst
  wire :_rob_io_com_xcpt_bits_pc_lob, width: 6
  wire :_rob_io_com_xcpt_bits_cause, width: 64
  wire :_rob_io_com_xcpt_bits_badvaddr, width: 64
  wire :_rob_io_flush_valid
  wire :_rob_io_flush_bits_ftq_idx, width: 4
  wire :_rob_io_flush_bits_edge_inst
  wire :_rob_io_flush_bits_is_rvc
  wire :_rob_io_flush_bits_pc_lob, width: 6
  wire :_rob_io_flush_bits_flush_typ, width: 3
  wire :_rob_io_empty
  wire :_rob_io_ready
  wire :_rob_io_flush_frontend
  wire :_iregister_read_io_rf_read_ports_0_addr, width: 6
  wire :_iregister_read_io_rf_read_ports_1_addr, width: 6
  wire :_iregister_read_io_rf_read_ports_2_addr, width: 6
  wire :_iregister_read_io_rf_read_ports_3_addr, width: 6
  wire :_iregister_read_io_exe_reqs_0_valid
  wire :_iregister_read_io_exe_reqs_0_bits_uop_uopc, width: 7
  wire :_iregister_read_io_exe_reqs_0_bits_uop_inst, width: 32
  wire :_iregister_read_io_exe_reqs_0_bits_uop_debug_inst, width: 32
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_rvc
  wire :_iregister_read_io_exe_reqs_0_bits_uop_debug_pc, width: 40
  wire :_iregister_read_io_exe_reqs_0_bits_uop_iq_type, width: 3
  wire :_iregister_read_io_exe_reqs_0_bits_uop_fu_code, width: 10
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_br_type, width: 4
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op1_sel, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op2_sel, width: 3
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_imm_sel, width: 3
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op_fcn, width: 5
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_fcn_dw
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_csr_cmd, width: 3
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_load
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_sta
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_std
  wire :_iregister_read_io_exe_reqs_0_bits_uop_iw_state, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_br
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_jalr
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_jal
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_sfb
  wire :_iregister_read_io_exe_reqs_0_bits_uop_br_mask, width: 8
  wire :_iregister_read_io_exe_reqs_0_bits_uop_br_tag, width: 3
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ftq_idx, width: 4
  wire :_iregister_read_io_exe_reqs_0_bits_uop_edge_inst
  wire :_iregister_read_io_exe_reqs_0_bits_uop_pc_lob, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_taken
  wire :_iregister_read_io_exe_reqs_0_bits_uop_imm_packed, width: 20
  wire :_iregister_read_io_exe_reqs_0_bits_uop_csr_addr, width: 12
  wire :_iregister_read_io_exe_reqs_0_bits_uop_rob_idx, width: 5
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ldq_idx, width: 3
  wire :_iregister_read_io_exe_reqs_0_bits_uop_stq_idx, width: 3
  wire :_iregister_read_io_exe_reqs_0_bits_uop_rxq_idx, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_pdst, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_prs1, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_prs2, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_prs3, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ppred, width: 4
  wire :_iregister_read_io_exe_reqs_0_bits_uop_prs1_busy
  wire :_iregister_read_io_exe_reqs_0_bits_uop_prs2_busy
  wire :_iregister_read_io_exe_reqs_0_bits_uop_prs3_busy
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ppred_busy
  wire :_iregister_read_io_exe_reqs_0_bits_uop_stale_pdst, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_exception
  wire :_iregister_read_io_exe_reqs_0_bits_uop_exc_cause, width: 64
  wire :_iregister_read_io_exe_reqs_0_bits_uop_bypassable
  wire :_iregister_read_io_exe_reqs_0_bits_uop_mem_cmd, width: 5
  wire :_iregister_read_io_exe_reqs_0_bits_uop_mem_size, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_mem_signed
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_fence
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_fencei
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_amo
  wire :_iregister_read_io_exe_reqs_0_bits_uop_uses_ldq
  wire :_iregister_read_io_exe_reqs_0_bits_uop_uses_stq
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_sys_pc2epc
  wire :_iregister_read_io_exe_reqs_0_bits_uop_is_unique
  wire :_iregister_read_io_exe_reqs_0_bits_uop_flush_on_commit
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ldst_is_rs1
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ldst, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_lrs1, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_lrs2, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_lrs3, width: 6
  wire :_iregister_read_io_exe_reqs_0_bits_uop_ldst_val
  wire :_iregister_read_io_exe_reqs_0_bits_uop_dst_rtype, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_lrs1_rtype, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_lrs2_rtype, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_frs3_en
  wire :_iregister_read_io_exe_reqs_0_bits_uop_fp_val
  wire :_iregister_read_io_exe_reqs_0_bits_uop_fp_single
  wire :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_pf_if
  wire :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_ae_if
  wire :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_ma_if
  wire :_iregister_read_io_exe_reqs_0_bits_uop_bp_debug_if
  wire :_iregister_read_io_exe_reqs_0_bits_uop_bp_xcpt_if
  wire :_iregister_read_io_exe_reqs_0_bits_uop_debug_fsrc, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_uop_debug_tsrc, width: 2
  wire :_iregister_read_io_exe_reqs_0_bits_rs1_data, width: 64
  wire :_iregister_read_io_exe_reqs_0_bits_rs2_data, width: 64
  wire :_iregister_read_io_exe_reqs_1_valid
  wire :_iregister_read_io_exe_reqs_1_bits_uop_uopc, width: 7
  wire :_iregister_read_io_exe_reqs_1_bits_uop_inst, width: 32
  wire :_iregister_read_io_exe_reqs_1_bits_uop_debug_inst, width: 32
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_rvc
  wire :_iregister_read_io_exe_reqs_1_bits_uop_debug_pc, width: 40
  wire :_iregister_read_io_exe_reqs_1_bits_uop_iq_type, width: 3
  wire :_iregister_read_io_exe_reqs_1_bits_uop_fu_code, width: 10
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_br_type, width: 4
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op1_sel, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op2_sel, width: 3
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_imm_sel, width: 3
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op_fcn, width: 5
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_fcn_dw
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_csr_cmd, width: 3
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_load
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_sta
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_std
  wire :_iregister_read_io_exe_reqs_1_bits_uop_iw_state, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_br
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_jalr
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_jal
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_sfb
  wire :_iregister_read_io_exe_reqs_1_bits_uop_br_mask, width: 8
  wire :_iregister_read_io_exe_reqs_1_bits_uop_br_tag, width: 3
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ftq_idx, width: 4
  wire :_iregister_read_io_exe_reqs_1_bits_uop_edge_inst
  wire :_iregister_read_io_exe_reqs_1_bits_uop_pc_lob, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_taken
  wire :_iregister_read_io_exe_reqs_1_bits_uop_imm_packed, width: 20
  wire :_iregister_read_io_exe_reqs_1_bits_uop_csr_addr, width: 12
  wire :_iregister_read_io_exe_reqs_1_bits_uop_rob_idx, width: 5
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ldq_idx, width: 3
  wire :_iregister_read_io_exe_reqs_1_bits_uop_stq_idx, width: 3
  wire :_iregister_read_io_exe_reqs_1_bits_uop_rxq_idx, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_pdst, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_prs1, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_prs2, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_prs3, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ppred, width: 4
  wire :_iregister_read_io_exe_reqs_1_bits_uop_prs1_busy
  wire :_iregister_read_io_exe_reqs_1_bits_uop_prs2_busy
  wire :_iregister_read_io_exe_reqs_1_bits_uop_prs3_busy
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ppred_busy
  wire :_iregister_read_io_exe_reqs_1_bits_uop_stale_pdst, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_exception
  wire :_iregister_read_io_exe_reqs_1_bits_uop_exc_cause, width: 64
  wire :_iregister_read_io_exe_reqs_1_bits_uop_bypassable
  wire :_iregister_read_io_exe_reqs_1_bits_uop_mem_cmd, width: 5
  wire :_iregister_read_io_exe_reqs_1_bits_uop_mem_size, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_mem_signed
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_fence
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_fencei
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_amo
  wire :_iregister_read_io_exe_reqs_1_bits_uop_uses_ldq
  wire :_iregister_read_io_exe_reqs_1_bits_uop_uses_stq
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_sys_pc2epc
  wire :_iregister_read_io_exe_reqs_1_bits_uop_is_unique
  wire :_iregister_read_io_exe_reqs_1_bits_uop_flush_on_commit
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ldst_is_rs1
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ldst, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_lrs1, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_lrs2, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_lrs3, width: 6
  wire :_iregister_read_io_exe_reqs_1_bits_uop_ldst_val
  wire :_iregister_read_io_exe_reqs_1_bits_uop_dst_rtype, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_lrs1_rtype, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_lrs2_rtype, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_frs3_en
  wire :_iregister_read_io_exe_reqs_1_bits_uop_fp_val
  wire :_iregister_read_io_exe_reqs_1_bits_uop_fp_single
  wire :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_pf_if
  wire :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_ae_if
  wire :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_ma_if
  wire :_iregister_read_io_exe_reqs_1_bits_uop_bp_debug_if
  wire :_iregister_read_io_exe_reqs_1_bits_uop_bp_xcpt_if
  wire :_iregister_read_io_exe_reqs_1_bits_uop_debug_fsrc, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_uop_debug_tsrc, width: 2
  wire :_iregister_read_io_exe_reqs_1_bits_rs1_data, width: 64
  wire :_iregister_read_io_exe_reqs_1_bits_rs2_data, width: 64
  wire :_ll_wbarb_io_in_1_ready
  wire :_ll_wbarb_io_out_valid
  wire :_ll_wbarb_io_out_bits_uop_rob_idx, width: 5
  wire :_ll_wbarb_io_out_bits_uop_pdst, width: 6
  wire :_ll_wbarb_io_out_bits_uop_is_amo
  wire :_ll_wbarb_io_out_bits_uop_uses_stq
  wire :_ll_wbarb_io_out_bits_uop_dst_rtype, width: 2
  wire :_ll_wbarb_io_out_bits_data, width: 64
  wire :_ll_wbarb_io_out_bits_predicated
  wire :_iregfile_io_read_ports_0_data, width: 64
  wire :_iregfile_io_read_ports_1_data, width: 64
  wire :_iregfile_io_read_ports_2_data, width: 64
  wire :_iregfile_io_read_ports_3_data, width: 64
  wire :_dispatcher_io_ren_uops_0_ready
  wire :_dispatcher_io_dis_uops_2_0_valid
  wire :_dispatcher_io_dis_uops_2_0_bits_uopc, width: 7
  wire :_dispatcher_io_dis_uops_2_0_bits_inst, width: 32
  wire :_dispatcher_io_dis_uops_2_0_bits_debug_inst, width: 32
  wire :_dispatcher_io_dis_uops_2_0_bits_is_rvc
  wire :_dispatcher_io_dis_uops_2_0_bits_debug_pc, width: 40
  wire :_dispatcher_io_dis_uops_2_0_bits_iq_type, width: 3
  wire :_dispatcher_io_dis_uops_2_0_bits_fu_code, width: 10
  wire :_dispatcher_io_dis_uops_2_0_bits_is_br
  wire :_dispatcher_io_dis_uops_2_0_bits_is_jalr
  wire :_dispatcher_io_dis_uops_2_0_bits_is_jal
  wire :_dispatcher_io_dis_uops_2_0_bits_is_sfb
  wire :_dispatcher_io_dis_uops_2_0_bits_br_mask, width: 8
  wire :_dispatcher_io_dis_uops_2_0_bits_br_tag, width: 3
  wire :_dispatcher_io_dis_uops_2_0_bits_ftq_idx, width: 4
  wire :_dispatcher_io_dis_uops_2_0_bits_edge_inst
  wire :_dispatcher_io_dis_uops_2_0_bits_pc_lob, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_taken
  wire :_dispatcher_io_dis_uops_2_0_bits_imm_packed, width: 20
  wire :_dispatcher_io_dis_uops_2_0_bits_csr_addr, width: 12
  wire :_dispatcher_io_dis_uops_2_0_bits_rob_idx, width: 5
  wire :_dispatcher_io_dis_uops_2_0_bits_ldq_idx, width: 3
  wire :_dispatcher_io_dis_uops_2_0_bits_stq_idx, width: 3
  wire :_dispatcher_io_dis_uops_2_0_bits_rxq_idx, width: 2
  wire :_dispatcher_io_dis_uops_2_0_bits_pdst, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_prs1, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_prs2, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_prs3, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_prs1_busy
  wire :_dispatcher_io_dis_uops_2_0_bits_prs2_busy
  wire :_dispatcher_io_dis_uops_2_0_bits_prs3_busy
  wire :_dispatcher_io_dis_uops_2_0_bits_stale_pdst, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_exception
  wire :_dispatcher_io_dis_uops_2_0_bits_exc_cause, width: 64
  wire :_dispatcher_io_dis_uops_2_0_bits_bypassable
  wire :_dispatcher_io_dis_uops_2_0_bits_mem_cmd, width: 5
  wire :_dispatcher_io_dis_uops_2_0_bits_mem_size, width: 2
  wire :_dispatcher_io_dis_uops_2_0_bits_mem_signed
  wire :_dispatcher_io_dis_uops_2_0_bits_is_fence
  wire :_dispatcher_io_dis_uops_2_0_bits_is_fencei
  wire :_dispatcher_io_dis_uops_2_0_bits_is_amo
  wire :_dispatcher_io_dis_uops_2_0_bits_uses_ldq
  wire :_dispatcher_io_dis_uops_2_0_bits_uses_stq
  wire :_dispatcher_io_dis_uops_2_0_bits_is_sys_pc2epc
  wire :_dispatcher_io_dis_uops_2_0_bits_is_unique
  wire :_dispatcher_io_dis_uops_2_0_bits_flush_on_commit
  wire :_dispatcher_io_dis_uops_2_0_bits_ldst_is_rs1
  wire :_dispatcher_io_dis_uops_2_0_bits_ldst, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_lrs1, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_lrs2, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_lrs3, width: 6
  wire :_dispatcher_io_dis_uops_2_0_bits_ldst_val
  wire :_dispatcher_io_dis_uops_2_0_bits_dst_rtype, width: 2
  wire :_dispatcher_io_dis_uops_2_0_bits_lrs1_rtype, width: 2
  wire :_dispatcher_io_dis_uops_2_0_bits_lrs2_rtype, width: 2
  wire :_dispatcher_io_dis_uops_2_0_bits_frs3_en
  wire :_dispatcher_io_dis_uops_2_0_bits_fp_val
  wire :_dispatcher_io_dis_uops_2_0_bits_fp_single
  wire :_dispatcher_io_dis_uops_2_0_bits_xcpt_pf_if
  wire :_dispatcher_io_dis_uops_2_0_bits_xcpt_ae_if
  wire :_dispatcher_io_dis_uops_2_0_bits_xcpt_ma_if
  wire :_dispatcher_io_dis_uops_2_0_bits_bp_debug_if
  wire :_dispatcher_io_dis_uops_2_0_bits_bp_xcpt_if
  wire :_dispatcher_io_dis_uops_2_0_bits_debug_fsrc, width: 2
  wire :_dispatcher_io_dis_uops_2_0_bits_debug_tsrc, width: 2
  wire :_dispatcher_io_dis_uops_1_0_valid
  wire :_dispatcher_io_dis_uops_1_0_bits_uopc, width: 7
  wire :_dispatcher_io_dis_uops_1_0_bits_inst, width: 32
  wire :_dispatcher_io_dis_uops_1_0_bits_debug_inst, width: 32
  wire :_dispatcher_io_dis_uops_1_0_bits_is_rvc
  wire :_dispatcher_io_dis_uops_1_0_bits_debug_pc, width: 40
  wire :_dispatcher_io_dis_uops_1_0_bits_iq_type, width: 3
  wire :_dispatcher_io_dis_uops_1_0_bits_fu_code, width: 10
  wire :_dispatcher_io_dis_uops_1_0_bits_is_br
  wire :_dispatcher_io_dis_uops_1_0_bits_is_jalr
  wire :_dispatcher_io_dis_uops_1_0_bits_is_jal
  wire :_dispatcher_io_dis_uops_1_0_bits_is_sfb
  wire :_dispatcher_io_dis_uops_1_0_bits_br_mask, width: 8
  wire :_dispatcher_io_dis_uops_1_0_bits_br_tag, width: 3
  wire :_dispatcher_io_dis_uops_1_0_bits_ftq_idx, width: 4
  wire :_dispatcher_io_dis_uops_1_0_bits_edge_inst
  wire :_dispatcher_io_dis_uops_1_0_bits_pc_lob, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_taken
  wire :_dispatcher_io_dis_uops_1_0_bits_imm_packed, width: 20
  wire :_dispatcher_io_dis_uops_1_0_bits_csr_addr, width: 12
  wire :_dispatcher_io_dis_uops_1_0_bits_rob_idx, width: 5
  wire :_dispatcher_io_dis_uops_1_0_bits_ldq_idx, width: 3
  wire :_dispatcher_io_dis_uops_1_0_bits_stq_idx, width: 3
  wire :_dispatcher_io_dis_uops_1_0_bits_rxq_idx, width: 2
  wire :_dispatcher_io_dis_uops_1_0_bits_pdst, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_prs1, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_prs2, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_prs3, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_prs1_busy
  wire :_dispatcher_io_dis_uops_1_0_bits_prs2_busy
  wire :_dispatcher_io_dis_uops_1_0_bits_stale_pdst, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_exception
  wire :_dispatcher_io_dis_uops_1_0_bits_exc_cause, width: 64
  wire :_dispatcher_io_dis_uops_1_0_bits_bypassable
  wire :_dispatcher_io_dis_uops_1_0_bits_mem_cmd, width: 5
  wire :_dispatcher_io_dis_uops_1_0_bits_mem_size, width: 2
  wire :_dispatcher_io_dis_uops_1_0_bits_mem_signed
  wire :_dispatcher_io_dis_uops_1_0_bits_is_fence
  wire :_dispatcher_io_dis_uops_1_0_bits_is_fencei
  wire :_dispatcher_io_dis_uops_1_0_bits_is_amo
  wire :_dispatcher_io_dis_uops_1_0_bits_uses_ldq
  wire :_dispatcher_io_dis_uops_1_0_bits_uses_stq
  wire :_dispatcher_io_dis_uops_1_0_bits_is_sys_pc2epc
  wire :_dispatcher_io_dis_uops_1_0_bits_is_unique
  wire :_dispatcher_io_dis_uops_1_0_bits_flush_on_commit
  wire :_dispatcher_io_dis_uops_1_0_bits_ldst_is_rs1
  wire :_dispatcher_io_dis_uops_1_0_bits_ldst, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_lrs1, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_lrs2, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_lrs3, width: 6
  wire :_dispatcher_io_dis_uops_1_0_bits_ldst_val
  wire :_dispatcher_io_dis_uops_1_0_bits_dst_rtype, width: 2
  wire :_dispatcher_io_dis_uops_1_0_bits_lrs1_rtype, width: 2
  wire :_dispatcher_io_dis_uops_1_0_bits_lrs2_rtype, width: 2
  wire :_dispatcher_io_dis_uops_1_0_bits_frs3_en
  wire :_dispatcher_io_dis_uops_1_0_bits_fp_val
  wire :_dispatcher_io_dis_uops_1_0_bits_fp_single
  wire :_dispatcher_io_dis_uops_1_0_bits_xcpt_pf_if
  wire :_dispatcher_io_dis_uops_1_0_bits_xcpt_ae_if
  wire :_dispatcher_io_dis_uops_1_0_bits_xcpt_ma_if
  wire :_dispatcher_io_dis_uops_1_0_bits_bp_debug_if
  wire :_dispatcher_io_dis_uops_1_0_bits_bp_xcpt_if
  wire :_dispatcher_io_dis_uops_1_0_bits_debug_fsrc, width: 2
  wire :_dispatcher_io_dis_uops_1_0_bits_debug_tsrc, width: 2
  wire :_dispatcher_io_dis_uops_0_0_valid
  wire :_dispatcher_io_dis_uops_0_0_bits_uopc, width: 7
  wire :_dispatcher_io_dis_uops_0_0_bits_inst, width: 32
  wire :_dispatcher_io_dis_uops_0_0_bits_debug_inst, width: 32
  wire :_dispatcher_io_dis_uops_0_0_bits_is_rvc
  wire :_dispatcher_io_dis_uops_0_0_bits_debug_pc, width: 40
  wire :_dispatcher_io_dis_uops_0_0_bits_iq_type, width: 3
  wire :_dispatcher_io_dis_uops_0_0_bits_fu_code, width: 10
  wire :_dispatcher_io_dis_uops_0_0_bits_is_br
  wire :_dispatcher_io_dis_uops_0_0_bits_is_jalr
  wire :_dispatcher_io_dis_uops_0_0_bits_is_jal
  wire :_dispatcher_io_dis_uops_0_0_bits_is_sfb
  wire :_dispatcher_io_dis_uops_0_0_bits_br_mask, width: 8
  wire :_dispatcher_io_dis_uops_0_0_bits_br_tag, width: 3
  wire :_dispatcher_io_dis_uops_0_0_bits_ftq_idx, width: 4
  wire :_dispatcher_io_dis_uops_0_0_bits_edge_inst
  wire :_dispatcher_io_dis_uops_0_0_bits_pc_lob, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_taken
  wire :_dispatcher_io_dis_uops_0_0_bits_imm_packed, width: 20
  wire :_dispatcher_io_dis_uops_0_0_bits_csr_addr, width: 12
  wire :_dispatcher_io_dis_uops_0_0_bits_rob_idx, width: 5
  wire :_dispatcher_io_dis_uops_0_0_bits_ldq_idx, width: 3
  wire :_dispatcher_io_dis_uops_0_0_bits_stq_idx, width: 3
  wire :_dispatcher_io_dis_uops_0_0_bits_rxq_idx, width: 2
  wire :_dispatcher_io_dis_uops_0_0_bits_pdst, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_prs1, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_prs2, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_prs3, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_prs1_busy
  wire :_dispatcher_io_dis_uops_0_0_bits_prs2_busy
  wire :_dispatcher_io_dis_uops_0_0_bits_stale_pdst, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_exception
  wire :_dispatcher_io_dis_uops_0_0_bits_exc_cause, width: 64
  wire :_dispatcher_io_dis_uops_0_0_bits_bypassable
  wire :_dispatcher_io_dis_uops_0_0_bits_mem_cmd, width: 5
  wire :_dispatcher_io_dis_uops_0_0_bits_mem_size, width: 2
  wire :_dispatcher_io_dis_uops_0_0_bits_mem_signed
  wire :_dispatcher_io_dis_uops_0_0_bits_is_fence
  wire :_dispatcher_io_dis_uops_0_0_bits_is_fencei
  wire :_dispatcher_io_dis_uops_0_0_bits_is_amo
  wire :_dispatcher_io_dis_uops_0_0_bits_uses_ldq
  wire :_dispatcher_io_dis_uops_0_0_bits_uses_stq
  wire :_dispatcher_io_dis_uops_0_0_bits_is_sys_pc2epc
  wire :_dispatcher_io_dis_uops_0_0_bits_is_unique
  wire :_dispatcher_io_dis_uops_0_0_bits_flush_on_commit
  wire :_dispatcher_io_dis_uops_0_0_bits_ldst_is_rs1
  wire :_dispatcher_io_dis_uops_0_0_bits_ldst, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_lrs1, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_lrs2, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_lrs3, width: 6
  wire :_dispatcher_io_dis_uops_0_0_bits_ldst_val
  wire :_dispatcher_io_dis_uops_0_0_bits_dst_rtype, width: 2
  wire :_dispatcher_io_dis_uops_0_0_bits_lrs1_rtype, width: 2
  wire :_dispatcher_io_dis_uops_0_0_bits_lrs2_rtype, width: 2
  wire :_dispatcher_io_dis_uops_0_0_bits_frs3_en
  wire :_dispatcher_io_dis_uops_0_0_bits_fp_val
  wire :_dispatcher_io_dis_uops_0_0_bits_fp_single
  wire :_dispatcher_io_dis_uops_0_0_bits_xcpt_pf_if
  wire :_dispatcher_io_dis_uops_0_0_bits_xcpt_ae_if
  wire :_dispatcher_io_dis_uops_0_0_bits_xcpt_ma_if
  wire :_dispatcher_io_dis_uops_0_0_bits_bp_debug_if
  wire :_dispatcher_io_dis_uops_0_0_bits_bp_xcpt_if
  wire :_dispatcher_io_dis_uops_0_0_bits_debug_fsrc, width: 2
  wire :_dispatcher_io_dis_uops_0_0_bits_debug_tsrc, width: 2
  wire :_int_issue_unit_io_dis_uops_0_ready
  wire :_int_issue_unit_io_iss_valids_0
  wire :_int_issue_unit_io_iss_uops_0_uopc, width: 7
  wire :_int_issue_unit_io_iss_uops_0_inst, width: 32
  wire :_int_issue_unit_io_iss_uops_0_debug_inst, width: 32
  wire :_int_issue_unit_io_iss_uops_0_is_rvc
  wire :_int_issue_unit_io_iss_uops_0_debug_pc, width: 40
  wire :_int_issue_unit_io_iss_uops_0_iq_type, width: 3
  wire :_int_issue_unit_io_iss_uops_0_fu_code, width: 10
  wire :_int_issue_unit_io_iss_uops_0_iw_state, width: 2
  wire :_int_issue_unit_io_iss_uops_0_iw_p1_poisoned
  wire :_int_issue_unit_io_iss_uops_0_iw_p2_poisoned
  wire :_int_issue_unit_io_iss_uops_0_is_br
  wire :_int_issue_unit_io_iss_uops_0_is_jalr
  wire :_int_issue_unit_io_iss_uops_0_is_jal
  wire :_int_issue_unit_io_iss_uops_0_is_sfb
  wire :_int_issue_unit_io_iss_uops_0_br_mask, width: 8
  wire :_int_issue_unit_io_iss_uops_0_br_tag, width: 3
  wire :_int_issue_unit_io_iss_uops_0_ftq_idx, width: 4
  wire :_int_issue_unit_io_iss_uops_0_edge_inst
  wire :_int_issue_unit_io_iss_uops_0_pc_lob, width: 6
  wire :_int_issue_unit_io_iss_uops_0_taken
  wire :_int_issue_unit_io_iss_uops_0_imm_packed, width: 20
  wire :_int_issue_unit_io_iss_uops_0_csr_addr, width: 12
  wire :_int_issue_unit_io_iss_uops_0_rob_idx, width: 5
  wire :_int_issue_unit_io_iss_uops_0_ldq_idx, width: 3
  wire :_int_issue_unit_io_iss_uops_0_stq_idx, width: 3
  wire :_int_issue_unit_io_iss_uops_0_rxq_idx, width: 2
  wire :_int_issue_unit_io_iss_uops_0_pdst, width: 6
  wire :_int_issue_unit_io_iss_uops_0_prs1, width: 6
  wire :_int_issue_unit_io_iss_uops_0_prs2, width: 6
  wire :_int_issue_unit_io_iss_uops_0_prs3, width: 6
  wire :_int_issue_unit_io_iss_uops_0_ppred, width: 4
  wire :_int_issue_unit_io_iss_uops_0_prs1_busy
  wire :_int_issue_unit_io_iss_uops_0_prs2_busy
  wire :_int_issue_unit_io_iss_uops_0_prs3_busy
  wire :_int_issue_unit_io_iss_uops_0_ppred_busy
  wire :_int_issue_unit_io_iss_uops_0_stale_pdst, width: 6
  wire :_int_issue_unit_io_iss_uops_0_exception
  wire :_int_issue_unit_io_iss_uops_0_exc_cause, width: 64
  wire :_int_issue_unit_io_iss_uops_0_bypassable
  wire :_int_issue_unit_io_iss_uops_0_mem_cmd, width: 5
  wire :_int_issue_unit_io_iss_uops_0_mem_size, width: 2
  wire :_int_issue_unit_io_iss_uops_0_mem_signed
  wire :_int_issue_unit_io_iss_uops_0_is_fence
  wire :_int_issue_unit_io_iss_uops_0_is_fencei
  wire :_int_issue_unit_io_iss_uops_0_is_amo
  wire :_int_issue_unit_io_iss_uops_0_uses_ldq
  wire :_int_issue_unit_io_iss_uops_0_uses_stq
  wire :_int_issue_unit_io_iss_uops_0_is_sys_pc2epc
  wire :_int_issue_unit_io_iss_uops_0_is_unique
  wire :_int_issue_unit_io_iss_uops_0_flush_on_commit
  wire :_int_issue_unit_io_iss_uops_0_ldst_is_rs1
  wire :_int_issue_unit_io_iss_uops_0_ldst, width: 6
  wire :_int_issue_unit_io_iss_uops_0_lrs1, width: 6
  wire :_int_issue_unit_io_iss_uops_0_lrs2, width: 6
  wire :_int_issue_unit_io_iss_uops_0_lrs3, width: 6
  wire :_int_issue_unit_io_iss_uops_0_ldst_val
  wire :_int_issue_unit_io_iss_uops_0_dst_rtype, width: 2
  wire :_int_issue_unit_io_iss_uops_0_lrs1_rtype, width: 2
  wire :_int_issue_unit_io_iss_uops_0_lrs2_rtype, width: 2
  wire :_int_issue_unit_io_iss_uops_0_frs3_en
  wire :_int_issue_unit_io_iss_uops_0_fp_val
  wire :_int_issue_unit_io_iss_uops_0_fp_single
  wire :_int_issue_unit_io_iss_uops_0_xcpt_pf_if
  wire :_int_issue_unit_io_iss_uops_0_xcpt_ae_if
  wire :_int_issue_unit_io_iss_uops_0_xcpt_ma_if
  wire :_int_issue_unit_io_iss_uops_0_bp_debug_if
  wire :_int_issue_unit_io_iss_uops_0_bp_xcpt_if
  wire :_int_issue_unit_io_iss_uops_0_debug_fsrc, width: 2
  wire :_int_issue_unit_io_iss_uops_0_debug_tsrc, width: 2
  wire :_mem_issue_unit_io_dis_uops_0_ready
  wire :_mem_issue_unit_io_iss_valids_0
  wire :_mem_issue_unit_io_iss_uops_0_uopc, width: 7
  wire :_mem_issue_unit_io_iss_uops_0_inst, width: 32
  wire :_mem_issue_unit_io_iss_uops_0_debug_inst, width: 32
  wire :_mem_issue_unit_io_iss_uops_0_is_rvc
  wire :_mem_issue_unit_io_iss_uops_0_debug_pc, width: 40
  wire :_mem_issue_unit_io_iss_uops_0_iq_type, width: 3
  wire :_mem_issue_unit_io_iss_uops_0_fu_code, width: 10
  wire :_mem_issue_unit_io_iss_uops_0_iw_state, width: 2
  wire :_mem_issue_unit_io_iss_uops_0_iw_p1_poisoned
  wire :_mem_issue_unit_io_iss_uops_0_iw_p2_poisoned
  wire :_mem_issue_unit_io_iss_uops_0_is_br
  wire :_mem_issue_unit_io_iss_uops_0_is_jalr
  wire :_mem_issue_unit_io_iss_uops_0_is_jal
  wire :_mem_issue_unit_io_iss_uops_0_is_sfb
  wire :_mem_issue_unit_io_iss_uops_0_br_mask, width: 8
  wire :_mem_issue_unit_io_iss_uops_0_br_tag, width: 3
  wire :_mem_issue_unit_io_iss_uops_0_ftq_idx, width: 4
  wire :_mem_issue_unit_io_iss_uops_0_edge_inst
  wire :_mem_issue_unit_io_iss_uops_0_pc_lob, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_taken
  wire :_mem_issue_unit_io_iss_uops_0_imm_packed, width: 20
  wire :_mem_issue_unit_io_iss_uops_0_csr_addr, width: 12
  wire :_mem_issue_unit_io_iss_uops_0_rob_idx, width: 5
  wire :_mem_issue_unit_io_iss_uops_0_ldq_idx, width: 3
  wire :_mem_issue_unit_io_iss_uops_0_stq_idx, width: 3
  wire :_mem_issue_unit_io_iss_uops_0_rxq_idx, width: 2
  wire :_mem_issue_unit_io_iss_uops_0_pdst, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_prs1, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_prs2, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_prs3, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_ppred, width: 4
  wire :_mem_issue_unit_io_iss_uops_0_prs1_busy
  wire :_mem_issue_unit_io_iss_uops_0_prs2_busy
  wire :_mem_issue_unit_io_iss_uops_0_prs3_busy
  wire :_mem_issue_unit_io_iss_uops_0_ppred_busy
  wire :_mem_issue_unit_io_iss_uops_0_stale_pdst, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_exception
  wire :_mem_issue_unit_io_iss_uops_0_exc_cause, width: 64
  wire :_mem_issue_unit_io_iss_uops_0_bypassable
  wire :_mem_issue_unit_io_iss_uops_0_mem_cmd, width: 5
  wire :_mem_issue_unit_io_iss_uops_0_mem_size, width: 2
  wire :_mem_issue_unit_io_iss_uops_0_mem_signed
  wire :_mem_issue_unit_io_iss_uops_0_is_fence
  wire :_mem_issue_unit_io_iss_uops_0_is_fencei
  wire :_mem_issue_unit_io_iss_uops_0_is_amo
  wire :_mem_issue_unit_io_iss_uops_0_uses_ldq
  wire :_mem_issue_unit_io_iss_uops_0_uses_stq
  wire :_mem_issue_unit_io_iss_uops_0_is_sys_pc2epc
  wire :_mem_issue_unit_io_iss_uops_0_is_unique
  wire :_mem_issue_unit_io_iss_uops_0_flush_on_commit
  wire :_mem_issue_unit_io_iss_uops_0_ldst_is_rs1
  wire :_mem_issue_unit_io_iss_uops_0_ldst, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_lrs1, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_lrs2, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_lrs3, width: 6
  wire :_mem_issue_unit_io_iss_uops_0_ldst_val
  wire :_mem_issue_unit_io_iss_uops_0_dst_rtype, width: 2
  wire :_mem_issue_unit_io_iss_uops_0_lrs1_rtype, width: 2
  wire :_mem_issue_unit_io_iss_uops_0_lrs2_rtype, width: 2
  wire :_mem_issue_unit_io_iss_uops_0_frs3_en
  wire :_mem_issue_unit_io_iss_uops_0_fp_val
  wire :_mem_issue_unit_io_iss_uops_0_fp_single
  wire :_mem_issue_unit_io_iss_uops_0_xcpt_pf_if
  wire :_mem_issue_unit_io_iss_uops_0_xcpt_ae_if
  wire :_mem_issue_unit_io_iss_uops_0_xcpt_ma_if
  wire :_mem_issue_unit_io_iss_uops_0_bp_debug_if
  wire :_mem_issue_unit_io_iss_uops_0_bp_xcpt_if
  wire :_mem_issue_unit_io_iss_uops_0_debug_fsrc, width: 2
  wire :_mem_issue_unit_io_iss_uops_0_debug_tsrc, width: 2
  wire :_fp_rename_stage_io_ren_stalls_0
  wire :_fp_rename_stage_io_ren2_uops_0_pdst, width: 6
  wire :_fp_rename_stage_io_ren2_uops_0_prs1, width: 6
  wire :_fp_rename_stage_io_ren2_uops_0_prs2, width: 6
  wire :_fp_rename_stage_io_ren2_uops_0_prs3, width: 6
  wire :_fp_rename_stage_io_ren2_uops_0_prs1_busy
  wire :_fp_rename_stage_io_ren2_uops_0_prs2_busy
  wire :_fp_rename_stage_io_ren2_uops_0_prs3_busy
  wire :_fp_rename_stage_io_ren2_uops_0_stale_pdst, width: 6
  wire :_rename_stage_io_ren_stalls_0
  wire :_rename_stage_io_ren2_mask_0
  wire :_rename_stage_io_ren2_uops_0_uopc, width: 7
  wire :_rename_stage_io_ren2_uops_0_inst, width: 32
  wire :_rename_stage_io_ren2_uops_0_debug_inst, width: 32
  wire :_rename_stage_io_ren2_uops_0_is_rvc
  wire :_rename_stage_io_ren2_uops_0_debug_pc, width: 40
  wire :_rename_stage_io_ren2_uops_0_iq_type, width: 3
  wire :_rename_stage_io_ren2_uops_0_fu_code, width: 10
  wire :_rename_stage_io_ren2_uops_0_is_br
  wire :_rename_stage_io_ren2_uops_0_is_jalr
  wire :_rename_stage_io_ren2_uops_0_is_jal
  wire :_rename_stage_io_ren2_uops_0_is_sfb
  wire :_rename_stage_io_ren2_uops_0_br_mask, width: 8
  wire :_rename_stage_io_ren2_uops_0_br_tag, width: 3
  wire :_rename_stage_io_ren2_uops_0_ftq_idx, width: 4
  wire :_rename_stage_io_ren2_uops_0_edge_inst
  wire :_rename_stage_io_ren2_uops_0_pc_lob, width: 6
  wire :_rename_stage_io_ren2_uops_0_taken
  wire :_rename_stage_io_ren2_uops_0_imm_packed, width: 20
  wire :_rename_stage_io_ren2_uops_0_csr_addr, width: 12
  wire :_rename_stage_io_ren2_uops_0_rxq_idx, width: 2
  wire :_rename_stage_io_ren2_uops_0_pdst, width: 6
  wire :_rename_stage_io_ren2_uops_0_prs1, width: 6
  wire :_rename_stage_io_ren2_uops_0_prs2, width: 6
  wire :_rename_stage_io_ren2_uops_0_prs1_busy
  wire :_rename_stage_io_ren2_uops_0_prs2_busy
  wire :_rename_stage_io_ren2_uops_0_stale_pdst, width: 6
  wire :_rename_stage_io_ren2_uops_0_exception
  wire :_rename_stage_io_ren2_uops_0_exc_cause, width: 64
  wire :_rename_stage_io_ren2_uops_0_bypassable
  wire :_rename_stage_io_ren2_uops_0_mem_cmd, width: 5
  wire :_rename_stage_io_ren2_uops_0_mem_size, width: 2
  wire :_rename_stage_io_ren2_uops_0_mem_signed
  wire :_rename_stage_io_ren2_uops_0_is_fence
  wire :_rename_stage_io_ren2_uops_0_is_fencei
  wire :_rename_stage_io_ren2_uops_0_is_amo
  wire :_rename_stage_io_ren2_uops_0_uses_ldq
  wire :_rename_stage_io_ren2_uops_0_uses_stq
  wire :_rename_stage_io_ren2_uops_0_is_sys_pc2epc
  wire :_rename_stage_io_ren2_uops_0_is_unique
  wire :_rename_stage_io_ren2_uops_0_flush_on_commit
  wire :_rename_stage_io_ren2_uops_0_ldst_is_rs1
  wire :_rename_stage_io_ren2_uops_0_ldst, width: 6
  wire :_rename_stage_io_ren2_uops_0_lrs1, width: 6
  wire :_rename_stage_io_ren2_uops_0_lrs2, width: 6
  wire :_rename_stage_io_ren2_uops_0_lrs3, width: 6
  wire :_rename_stage_io_ren2_uops_0_ldst_val
  wire :_rename_stage_io_ren2_uops_0_dst_rtype, width: 2
  wire :_rename_stage_io_ren2_uops_0_lrs1_rtype, width: 2
  wire :_rename_stage_io_ren2_uops_0_lrs2_rtype, width: 2
  wire :_rename_stage_io_ren2_uops_0_frs3_en
  wire :_rename_stage_io_ren2_uops_0_fp_val
  wire :_rename_stage_io_ren2_uops_0_fp_single
  wire :_rename_stage_io_ren2_uops_0_xcpt_pf_if
  wire :_rename_stage_io_ren2_uops_0_xcpt_ae_if
  wire :_rename_stage_io_ren2_uops_0_xcpt_ma_if
  wire :_rename_stage_io_ren2_uops_0_bp_debug_if
  wire :_rename_stage_io_ren2_uops_0_bp_xcpt_if
  wire :_rename_stage_io_ren2_uops_0_debug_fsrc, width: 2
  wire :_rename_stage_io_ren2_uops_0_debug_tsrc, width: 2
  wire :_dec_brmask_logic_io_br_tag_0, width: 3
  wire :_dec_brmask_logic_io_br_mask_0, width: 8
  wire :_dec_brmask_logic_io_is_full_0
  wire :_decode_units_0_io_deq_uop_uopc, width: 7
  wire :_decode_units_0_io_deq_uop_inst, width: 32
  wire :_decode_units_0_io_deq_uop_debug_inst, width: 32
  wire :_decode_units_0_io_deq_uop_is_rvc
  wire :_decode_units_0_io_deq_uop_debug_pc, width: 40
  wire :_decode_units_0_io_deq_uop_iq_type, width: 3
  wire :_decode_units_0_io_deq_uop_fu_code, width: 10
  wire :_decode_units_0_io_deq_uop_is_br
  wire :_decode_units_0_io_deq_uop_is_jalr
  wire :_decode_units_0_io_deq_uop_is_jal
  wire :_decode_units_0_io_deq_uop_is_sfb
  wire :_decode_units_0_io_deq_uop_ftq_idx, width: 4
  wire :_decode_units_0_io_deq_uop_edge_inst
  wire :_decode_units_0_io_deq_uop_pc_lob, width: 6
  wire :_decode_units_0_io_deq_uop_taken
  wire :_decode_units_0_io_deq_uop_imm_packed, width: 20
  wire :_decode_units_0_io_deq_uop_exception
  wire :_decode_units_0_io_deq_uop_exc_cause, width: 64
  wire :_decode_units_0_io_deq_uop_bypassable
  wire :_decode_units_0_io_deq_uop_mem_cmd, width: 5
  wire :_decode_units_0_io_deq_uop_mem_size, width: 2
  wire :_decode_units_0_io_deq_uop_mem_signed
  wire :_decode_units_0_io_deq_uop_is_fence
  wire :_decode_units_0_io_deq_uop_is_fencei
  wire :_decode_units_0_io_deq_uop_is_amo
  wire :_decode_units_0_io_deq_uop_uses_ldq
  wire :_decode_units_0_io_deq_uop_uses_stq
  wire :_decode_units_0_io_deq_uop_is_sys_pc2epc
  wire :_decode_units_0_io_deq_uop_is_unique
  wire :_decode_units_0_io_deq_uop_flush_on_commit
  wire :_decode_units_0_io_deq_uop_ldst, width: 6
  wire :_decode_units_0_io_deq_uop_lrs1, width: 6
  wire :_decode_units_0_io_deq_uop_lrs2, width: 6
  wire :_decode_units_0_io_deq_uop_lrs3, width: 6
  wire :_decode_units_0_io_deq_uop_ldst_val
  wire :_decode_units_0_io_deq_uop_dst_rtype, width: 2
  wire :_decode_units_0_io_deq_uop_lrs1_rtype, width: 2
  wire :_decode_units_0_io_deq_uop_lrs2_rtype, width: 2
  wire :_decode_units_0_io_deq_uop_frs3_en
  wire :_decode_units_0_io_deq_uop_fp_val
  wire :_decode_units_0_io_deq_uop_fp_single
  wire :_decode_units_0_io_deq_uop_xcpt_pf_if
  wire :_decode_units_0_io_deq_uop_xcpt_ae_if
  wire :_decode_units_0_io_deq_uop_bp_debug_if
  wire :_decode_units_0_io_deq_uop_bp_xcpt_if
  wire :_decode_units_0_io_deq_uop_debug_fsrc, width: 2
  wire :_decode_units_0_io_csr_decode_inst, width: 32
  wire :_FpPipeline_io_dis_uops_0_ready
  wire :_FpPipeline_io_from_int_ready
  wire :_FpPipeline_io_to_int_valid
  wire :_FpPipeline_io_to_int_bits_uop_rob_idx, width: 5
  wire :_FpPipeline_io_to_int_bits_uop_pdst, width: 6
  wire :_FpPipeline_io_to_int_bits_uop_is_amo
  wire :_FpPipeline_io_to_int_bits_uop_uses_stq
  wire :_FpPipeline_io_to_int_bits_uop_dst_rtype, width: 2
  wire :_FpPipeline_io_to_int_bits_data, width: 64
  wire :_FpPipeline_io_to_int_bits_predicated
  wire :_FpPipeline_io_wakeups_0_valid
  wire :_FpPipeline_io_wakeups_0_bits_uop_rob_idx, width: 5
  wire :_FpPipeline_io_wakeups_0_bits_uop_pdst, width: 6
  wire :_FpPipeline_io_wakeups_0_bits_uop_dst_rtype, width: 2
  wire :_FpPipeline_io_wakeups_0_bits_uop_fp_val
  wire :_FpPipeline_io_wakeups_0_bits_predicated
  wire :_FpPipeline_io_wakeups_0_bits_fflags_valid
  wire :_FpPipeline_io_wakeups_0_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_FpPipeline_io_wakeups_0_bits_fflags_bits_flags, width: 5
  wire :_FpPipeline_io_wakeups_1_valid
  wire :_FpPipeline_io_wakeups_1_bits_uop_rob_idx, width: 5
  wire :_FpPipeline_io_wakeups_1_bits_uop_pdst, width: 6
  wire :_FpPipeline_io_wakeups_1_bits_uop_dst_rtype, width: 2
  wire :_FpPipeline_io_wakeups_1_bits_uop_fp_val
  wire :_FpPipeline_io_wakeups_1_bits_fflags_valid
  wire :_FpPipeline_io_wakeups_1_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_FpPipeline_io_wakeups_1_bits_fflags_bits_flags, width: 5
  wire :_alu_exe_unit_io_fu_types, width: 10
  wire :_alu_exe_unit_io_iresp_valid
  wire :_alu_exe_unit_io_iresp_bits_uop_ctrl_csr_cmd, width: 3
  wire :_alu_exe_unit_io_iresp_bits_uop_csr_addr, width: 12
  wire :_alu_exe_unit_io_iresp_bits_uop_rob_idx, width: 5
  wire :_alu_exe_unit_io_iresp_bits_uop_pdst, width: 6
  wire :_alu_exe_unit_io_iresp_bits_uop_bypassable
  wire :_alu_exe_unit_io_iresp_bits_uop_is_amo
  wire :_alu_exe_unit_io_iresp_bits_uop_uses_stq
  wire :_alu_exe_unit_io_iresp_bits_uop_dst_rtype, width: 2
  wire :_alu_exe_unit_io_iresp_bits_data, width: 65
  wire :_alu_exe_unit_io_ll_fresp_valid
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_uopc, width: 7
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_br_mask, width: 8
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_rob_idx, width: 5
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_stq_idx, width: 3
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_pdst, width: 6
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_is_amo
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_uses_stq
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_dst_rtype, width: 2
  wire :_alu_exe_unit_io_ll_fresp_bits_uop_fp_val
  wire :_alu_exe_unit_io_ll_fresp_bits_data, width: 65
  wire :_alu_exe_unit_io_ll_fresp_bits_predicated
  wire :_alu_exe_unit_io_ll_fresp_bits_fflags_valid
  wire :_alu_exe_unit_io_ll_fresp_bits_fflags_bits_uop_rob_idx, width: 5
  wire :_alu_exe_unit_io_ll_fresp_bits_fflags_bits_flags, width: 5
  wire :_alu_exe_unit_io_bypass_0_valid
  wire :_alu_exe_unit_io_bypass_0_bits_uop_pdst, width: 6
  wire :_alu_exe_unit_io_bypass_0_bits_uop_dst_rtype, width: 2
  wire :_alu_exe_unit_io_bypass_0_bits_data, width: 65
  wire :_alu_exe_unit_io_bypass_1_valid
  wire :_alu_exe_unit_io_bypass_1_bits_uop_pdst, width: 6
  wire :_alu_exe_unit_io_bypass_1_bits_uop_dst_rtype, width: 2
  wire :_alu_exe_unit_io_bypass_1_bits_data, width: 65
  wire :_alu_exe_unit_io_bypass_2_valid
  wire :_alu_exe_unit_io_bypass_2_bits_uop_pdst, width: 6
  wire :_alu_exe_unit_io_bypass_2_bits_uop_dst_rtype, width: 2
  wire :_alu_exe_unit_io_bypass_2_bits_data, width: 65
  wire :_alu_exe_unit_io_brinfo_uop_is_rvc
  wire :_alu_exe_unit_io_brinfo_uop_br_mask, width: 8
  wire :_alu_exe_unit_io_brinfo_uop_br_tag, width: 3
  wire :_alu_exe_unit_io_brinfo_uop_ftq_idx, width: 4
  wire :_alu_exe_unit_io_brinfo_uop_edge_inst
  wire :_alu_exe_unit_io_brinfo_uop_pc_lob, width: 6
  wire :_alu_exe_unit_io_brinfo_uop_rob_idx, width: 5
  wire :_alu_exe_unit_io_brinfo_uop_ldq_idx, width: 3
  wire :_alu_exe_unit_io_brinfo_uop_stq_idx, width: 3
  wire :_alu_exe_unit_io_brinfo_valid
  wire :_alu_exe_unit_io_brinfo_mispredict
  wire :_alu_exe_unit_io_brinfo_taken
  wire :_alu_exe_unit_io_brinfo_cfi_type, width: 3
  wire :_alu_exe_unit_io_brinfo_pc_sel, width: 2
  wire :_alu_exe_unit_io_brinfo_jalr_target, width: 40
  wire :_alu_exe_unit_io_brinfo_target_offset, width: 21
  wire :_memExeUnit_io_ll_iresp_valid
  wire :_memExeUnit_io_ll_iresp_bits_uop_rob_idx, width: 5
  wire :_memExeUnit_io_ll_iresp_bits_uop_pdst, width: 6
  wire :_memExeUnit_io_ll_iresp_bits_uop_is_amo
  wire :_memExeUnit_io_ll_iresp_bits_uop_uses_stq
  wire :_memExeUnit_io_ll_iresp_bits_uop_dst_rtype, width: 2
  wire :_memExeUnit_io_ll_iresp_bits_data, width: 65
  wire :_memExeUnit_io_ll_fresp_valid
  wire :_memExeUnit_io_ll_fresp_bits_uop_uopc, width: 7
  wire :_memExeUnit_io_ll_fresp_bits_uop_br_mask, width: 8
  wire :_memExeUnit_io_ll_fresp_bits_uop_rob_idx, width: 5
  wire :_memExeUnit_io_ll_fresp_bits_uop_stq_idx, width: 3
  wire :_memExeUnit_io_ll_fresp_bits_uop_pdst, width: 6
  wire :_memExeUnit_io_ll_fresp_bits_uop_mem_size, width: 2
  wire :_memExeUnit_io_ll_fresp_bits_uop_is_amo
  wire :_memExeUnit_io_ll_fresp_bits_uop_uses_stq
  wire :_memExeUnit_io_ll_fresp_bits_uop_dst_rtype, width: 2
  wire :_memExeUnit_io_ll_fresp_bits_uop_fp_val
  wire :_memExeUnit_io_ll_fresp_bits_data, width: 65
  wire :_memExeUnit_io_lsu_io_req_bits_sfence_valid
  wire :_memExeUnit_io_lsu_io_req_bits_sfence_bits_rs1
  wire :_memExeUnit_io_lsu_io_req_bits_sfence_bits_rs2
  wire :_memExeUnit_io_lsu_io_req_bits_sfence_bits_addr, width: 39
  wire :brinfos_0_uop_is_rvc
  wire :brinfos_0_uop_br_mask, width: 8
  wire :brinfos_0_uop_br_tag, width: 3
  wire :brinfos_0_uop_ftq_idx, width: 4
  wire :brinfos_0_uop_edge_inst
  wire :brinfos_0_uop_pc_lob, width: 6
  wire :brinfos_0_uop_rob_idx, width: 5
  wire :brinfos_0_uop_ldq_idx, width: 3
  wire :brinfos_0_uop_stq_idx, width: 3
  wire :brinfos_0_valid
  wire :brinfos_0_mispredict
  wire :brinfos_0_taken
  wire :brinfos_0_cfi_type, width: 3
  wire :brinfos_0_pc_sel, width: 2
  wire :brinfos_0_target_offset, width: 21
  wire :b2_uop_is_rvc
  wire :b2_uop_br_mask, width: 8
  wire :b2_uop_br_tag, width: 3
  wire :b2_uop_ftq_idx, width: 4
  wire :b2_uop_edge_inst
  wire :b2_uop_pc_lob, width: 6
  wire :b2_uop_rob_idx, width: 5
  wire :b2_uop_ldq_idx, width: 3
  wire :b2_uop_stq_idx, width: 3
  wire :b2_mispredict
  wire :b2_taken
  wire :b2_cfi_type, width: 3
  wire :b2_pc_sel, width: 2
  wire :b2_jalr_target, width: 40
  wire :b2_target_offset, width: 21
  wire :_GEN, width: 8
  wire :b1_resolve_mask, width: 8
  wire :_use_this_mispredict_T_1
  wire :b1_mispredict_mask, width: 8
  wire :b2_jalr_target_REG, width: 40
  wire :csr_io_counters_0_inc_REG
  wire :csr_io_counters_1_inc_REG
  wire :debug_tsc_reg, width: 64
  wire :debug_irt_reg, width: 64
  wire :debug_brs_0, width: 64
  wire :debug_brs_1, width: 64
  wire :debug_brs_2, width: 64
  wire :debug_brs_3, width: 64
  wire :debug_jals_0, width: 64
  wire :debug_jals_1, width: 64
  wire :debug_jals_2, width: 64
  wire :debug_jals_3, width: 64
  wire :debug_jalrs_0, width: 64
  wire :debug_jalrs_1, width: 64
  wire :debug_jalrs_2, width: 64
  wire :debug_jalrs_3, width: 64
  wire :io_ifu_flush_icache_REG
  wire :REG
  wire :flush_typ, width: 3
  wire :io_ifu_redirect_pc_REG, width: 40
  wire :io_ifu_redirect_pc_REG_1, width: 40
  wire :flush_pc_REG, width: 6
  wire :flush_pc_REG_1
  wire :_flush_pc_T_6, width: 40
  wire :flush_pc_next_REG
  wire :io_ifu_redirect_ftq_idx_REG, width: 4
  wire :REG_1
  wire :_GEN_0
  wire :_GEN_1, width: 40
  wire :_npc_T_2, width: 40
  wire :_next_ghist_T
  wire :use_same_ghist
  wire :_next_ghist_T_3
  wire :next_ghist_cfi_idx_oh, width: 4
  wire :_GEN_2, width: 3
  wire :_GEN_3, width: 2
  wire :_next_ghist_new_history_old_history_T_1
  wire :rename_stage_io_kill
  wire :io_ifu_sfence_REG_valid
  wire :io_ifu_sfence_REG_bits_rs1
  wire :io_ifu_sfence_REG_bits_rs2
  wire :io_ifu_sfence_REG_bits_addr, width: 39
  wire :dec_finished_mask
  wire :dec_valids_0
  wire :jmp_pc_req_valid_REG
  wire :jmp_pc_req_bits_REG, width: 4
  wire :dec_ready
  wire :dec_brmask_logic_io_flush_pipeline_REG
  wire :_dis_uops_0_prs1_busy_T_2
  wire :_dis_uops_0_prs1_busy_T
  wire :dis_uops_0_prs1, width: 6
  wire :_dis_uops_0_prs2_busy_T_2
  wire :dis_uops_0_prs2, width: 6
  wire :_dis_uops_0_stale_pdst_T
  wire :dis_uops_0_pdst, width: 6
  wire :dis_uops_0_stale_pdst, width: 6
  wire :dis_uops_0_prs1_busy
  wire :dis_uops_0_prs2_busy
  wire :dis_uops_0_prs3_busy
  wire :wait_for_empty_pipeline_0
  wire :dis_fire_0
  wire :REG_3
  wire :io_ifu_commit_bits_REG, width: 4
  wire :_iregfile_io_write_ports_0_wport_valid_T
  wire :int_iss_wakeups_0_valid
  wire :_rob_io_debug_wb_valids_1_T
  wire :_iregister_read_io_iss_valids_1_T
  wire :fast_wakeup_valid
  wire :slow_wakeup_valid
  wire :saturating_loads_counter, width: 5
  wire :pause_mem_REG
  wire :REG_4, width: 10
  wire :mem_issue_unit_io_flush_pipeline_REG
  wire :int_issue_unit_io_flush_pipeline_REG
  wire :iregister_read_io_kill_REG
  wire :csr_io_retire_REG
  wire :csr_io_exception_REG
  wire :csr_io_pc_REG, width: 6
  wire :csr_io_pc_REG_1
  wire :csr_io_cause_REG, width: 64
  wire :csr_io_tval_REG, width: 40
  wire :io_lsu_exception_REG
  wire :REG_5
  wire :alu_exe_unit_io_req_bits_kill_REG
  wire :small_0, width: 5
  wire :large_0, width: 27
  wire :nextSmall, width: 6
  wire :_GEN_6
  wire :_GEN_7, width: 3
  wire :_debug_jalrs_0_T
  wire :_debug_jalrs_1_T
  wire :_debug_jalrs_2_T
  wire :loads_saturating
  wire :memExeUnit_io_req_bits_rs1_data, width: 65
  wire :memExeUnit_io_req_bits_rs2_data, width: 65
  wire :alu_exe_unit_io_req_bits_rs1_data, width: 65
  wire :alu_exe_unit_io_req_bits_rs2_data, width: 65
  wire :dec_brmask_logic_io_is_branch_0
  wire :dec_brmask_logic_io_will_fire_0
  wire :rename_stage_io_dis_ready
  wire :rename_stage_io_wakeups_0_valid
  wire :fp_rename_stage_io_dis_ready
  wire :mem_issue_unit_io_fu_types_0, width: 10
  wire :int_issue_unit_io_fu_types_0, width: 10
  wire :iregfile_io_write_ports_0_valid
  wire :iregfile_io_write_ports_1_valid
  wire :iregfile_io_write_ports_1_bits_data, width: 64
  wire :ll_wbarb_io_in_0_bits_data, width: 64
  wire :iregister_read_io_iss_valids_0
  wire :iregister_read_io_iss_valids_1
  wire :iregister_read_io_bypass_0_bits_data, width: 64
  wire :iregister_read_io_bypass_1_bits_data, width: 64
  wire :iregister_read_io_bypass_2_bits_data, width: 64
  wire :rob_io_wb_resps_0_valid
  wire :rob_io_wb_resps_1_valid
  wire :csr_io_rw_cmd, width: 3
  wire :csr_io_rw_wdata, width: 64
  wire :csr_io_pc, width: 40
  wire :csr_io_tval, width: 40

  instance :memExeUnit, AluExeUnit
  port :clock => [:memExeUnit, :clock]
  port :reset => [:memExeUnit, :reset]
  port :_iregister_read_io_exe_reqs_0_valid => [:memExeUnit, :io_req_valid]
  port :_iregister_read_io_exe_reqs_0_bits_uop_uopc => [:memExeUnit, :io_req_bits_uop_uopc]
  port :_iregister_read_io_exe_reqs_0_bits_uop_inst => [:memExeUnit, :io_req_bits_uop_inst]
  port :_iregister_read_io_exe_reqs_0_bits_uop_debug_inst => [:memExeUnit, :io_req_bits_uop_debug_inst]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_rvc => [:memExeUnit, :io_req_bits_uop_is_rvc]
  port :_iregister_read_io_exe_reqs_0_bits_uop_debug_pc => [:memExeUnit, :io_req_bits_uop_debug_pc]
  port :_iregister_read_io_exe_reqs_0_bits_uop_iq_type => [:memExeUnit, :io_req_bits_uop_iq_type]
  port :_iregister_read_io_exe_reqs_0_bits_uop_fu_code => [:memExeUnit, :io_req_bits_uop_fu_code]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_br_type => [:memExeUnit, :io_req_bits_uop_ctrl_br_type]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op1_sel => [:memExeUnit, :io_req_bits_uop_ctrl_op1_sel]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op2_sel => [:memExeUnit, :io_req_bits_uop_ctrl_op2_sel]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_imm_sel => [:memExeUnit, :io_req_bits_uop_ctrl_imm_sel]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op_fcn => [:memExeUnit, :io_req_bits_uop_ctrl_op_fcn]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_fcn_dw => [:memExeUnit, :io_req_bits_uop_ctrl_fcn_dw]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_csr_cmd => [:memExeUnit, :io_req_bits_uop_ctrl_csr_cmd]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_load => [:memExeUnit, :io_req_bits_uop_ctrl_is_load]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_sta => [:memExeUnit, :io_req_bits_uop_ctrl_is_sta]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_std => [:memExeUnit, :io_req_bits_uop_ctrl_is_std]
  port :_iregister_read_io_exe_reqs_0_bits_uop_iw_state => [:memExeUnit, :io_req_bits_uop_iw_state]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_br => [:memExeUnit, :io_req_bits_uop_is_br]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_jalr => [:memExeUnit, :io_req_bits_uop_is_jalr]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_jal => [:memExeUnit, :io_req_bits_uop_is_jal]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_sfb => [:memExeUnit, :io_req_bits_uop_is_sfb]
  port :_iregister_read_io_exe_reqs_0_bits_uop_br_mask => [:memExeUnit, :io_req_bits_uop_br_mask]
  port :_iregister_read_io_exe_reqs_0_bits_uop_br_tag => [:memExeUnit, :io_req_bits_uop_br_tag]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ftq_idx => [:memExeUnit, :io_req_bits_uop_ftq_idx]
  port :_iregister_read_io_exe_reqs_0_bits_uop_edge_inst => [:memExeUnit, :io_req_bits_uop_edge_inst]
  port :_iregister_read_io_exe_reqs_0_bits_uop_pc_lob => [:memExeUnit, :io_req_bits_uop_pc_lob]
  port :_iregister_read_io_exe_reqs_0_bits_uop_taken => [:memExeUnit, :io_req_bits_uop_taken]
  port :_iregister_read_io_exe_reqs_0_bits_uop_imm_packed => [:memExeUnit, :io_req_bits_uop_imm_packed]
  port :_iregister_read_io_exe_reqs_0_bits_uop_csr_addr => [:memExeUnit, :io_req_bits_uop_csr_addr]
  port :_iregister_read_io_exe_reqs_0_bits_uop_rob_idx => [:memExeUnit, :io_req_bits_uop_rob_idx]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ldq_idx => [:memExeUnit, :io_req_bits_uop_ldq_idx]
  port :_iregister_read_io_exe_reqs_0_bits_uop_stq_idx => [:memExeUnit, :io_req_bits_uop_stq_idx]
  port :_iregister_read_io_exe_reqs_0_bits_uop_rxq_idx => [:memExeUnit, :io_req_bits_uop_rxq_idx]
  port :_iregister_read_io_exe_reqs_0_bits_uop_pdst => [:memExeUnit, :io_req_bits_uop_pdst]
  port :_iregister_read_io_exe_reqs_0_bits_uop_prs1 => [:memExeUnit, :io_req_bits_uop_prs1]
  port :_iregister_read_io_exe_reqs_0_bits_uop_prs2 => [:memExeUnit, :io_req_bits_uop_prs2]
  port :_iregister_read_io_exe_reqs_0_bits_uop_prs3 => [:memExeUnit, :io_req_bits_uop_prs3]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ppred => [:memExeUnit, :io_req_bits_uop_ppred]
  port :_iregister_read_io_exe_reqs_0_bits_uop_prs1_busy => [:memExeUnit, :io_req_bits_uop_prs1_busy]
  port :_iregister_read_io_exe_reqs_0_bits_uop_prs2_busy => [:memExeUnit, :io_req_bits_uop_prs2_busy]
  port :_iregister_read_io_exe_reqs_0_bits_uop_prs3_busy => [:memExeUnit, :io_req_bits_uop_prs3_busy]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ppred_busy => [:memExeUnit, :io_req_bits_uop_ppred_busy]
  port :_iregister_read_io_exe_reqs_0_bits_uop_stale_pdst => [:memExeUnit, :io_req_bits_uop_stale_pdst]
  port :_iregister_read_io_exe_reqs_0_bits_uop_exception => [:memExeUnit, :io_req_bits_uop_exception]
  port :_iregister_read_io_exe_reqs_0_bits_uop_exc_cause => [:memExeUnit, :io_req_bits_uop_exc_cause]
  port :_iregister_read_io_exe_reqs_0_bits_uop_bypassable => [:memExeUnit, :io_req_bits_uop_bypassable]
  port :_iregister_read_io_exe_reqs_0_bits_uop_mem_cmd => [:memExeUnit, :io_req_bits_uop_mem_cmd]
  port :_iregister_read_io_exe_reqs_0_bits_uop_mem_size => [:memExeUnit, :io_req_bits_uop_mem_size]
  port :_iregister_read_io_exe_reqs_0_bits_uop_mem_signed => [:memExeUnit, :io_req_bits_uop_mem_signed]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_fence => [:memExeUnit, :io_req_bits_uop_is_fence]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_fencei => [:memExeUnit, :io_req_bits_uop_is_fencei]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_amo => [:memExeUnit, :io_req_bits_uop_is_amo]
  port :_iregister_read_io_exe_reqs_0_bits_uop_uses_ldq => [:memExeUnit, :io_req_bits_uop_uses_ldq]
  port :_iregister_read_io_exe_reqs_0_bits_uop_uses_stq => [:memExeUnit, :io_req_bits_uop_uses_stq]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_sys_pc2epc => [:memExeUnit, :io_req_bits_uop_is_sys_pc2epc]
  port :_iregister_read_io_exe_reqs_0_bits_uop_is_unique => [:memExeUnit, :io_req_bits_uop_is_unique]
  port :_iregister_read_io_exe_reqs_0_bits_uop_flush_on_commit => [:memExeUnit, :io_req_bits_uop_flush_on_commit]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ldst_is_rs1 => [:memExeUnit, :io_req_bits_uop_ldst_is_rs1]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ldst => [:memExeUnit, :io_req_bits_uop_ldst]
  port :_iregister_read_io_exe_reqs_0_bits_uop_lrs1 => [:memExeUnit, :io_req_bits_uop_lrs1]
  port :_iregister_read_io_exe_reqs_0_bits_uop_lrs2 => [:memExeUnit, :io_req_bits_uop_lrs2]
  port :_iregister_read_io_exe_reqs_0_bits_uop_lrs3 => [:memExeUnit, :io_req_bits_uop_lrs3]
  port :_iregister_read_io_exe_reqs_0_bits_uop_ldst_val => [:memExeUnit, :io_req_bits_uop_ldst_val]
  port :_iregister_read_io_exe_reqs_0_bits_uop_dst_rtype => [:memExeUnit, :io_req_bits_uop_dst_rtype]
  port :_iregister_read_io_exe_reqs_0_bits_uop_lrs1_rtype => [:memExeUnit, :io_req_bits_uop_lrs1_rtype]
  port :_iregister_read_io_exe_reqs_0_bits_uop_lrs2_rtype => [:memExeUnit, :io_req_bits_uop_lrs2_rtype]
  port :_iregister_read_io_exe_reqs_0_bits_uop_frs3_en => [:memExeUnit, :io_req_bits_uop_frs3_en]
  port :_iregister_read_io_exe_reqs_0_bits_uop_fp_val => [:memExeUnit, :io_req_bits_uop_fp_val]
  port :_iregister_read_io_exe_reqs_0_bits_uop_fp_single => [:memExeUnit, :io_req_bits_uop_fp_single]
  port :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_pf_if => [:memExeUnit, :io_req_bits_uop_xcpt_pf_if]
  port :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_ae_if => [:memExeUnit, :io_req_bits_uop_xcpt_ae_if]
  port :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_ma_if => [:memExeUnit, :io_req_bits_uop_xcpt_ma_if]
  port :_iregister_read_io_exe_reqs_0_bits_uop_bp_debug_if => [:memExeUnit, :io_req_bits_uop_bp_debug_if]
  port :_iregister_read_io_exe_reqs_0_bits_uop_bp_xcpt_if => [:memExeUnit, :io_req_bits_uop_bp_xcpt_if]
  port :_iregister_read_io_exe_reqs_0_bits_uop_debug_fsrc => [:memExeUnit, :io_req_bits_uop_debug_fsrc]
  port :_iregister_read_io_exe_reqs_0_bits_uop_debug_tsrc => [:memExeUnit, :io_req_bits_uop_debug_tsrc]
  port :memExeUnit_io_req_bits_rs1_data => [:memExeUnit, :io_req_bits_rs1_data]
  port :memExeUnit_io_req_bits_rs2_data => [:memExeUnit, :io_req_bits_rs2_data]
  port [:memExeUnit, :io_ll_iresp_valid] => :_memExeUnit_io_ll_iresp_valid
  port [:memExeUnit, :io_ll_iresp_bits_uop_rob_idx] => :_memExeUnit_io_ll_iresp_bits_uop_rob_idx
  port [:memExeUnit, :io_ll_iresp_bits_uop_pdst] => :_memExeUnit_io_ll_iresp_bits_uop_pdst
  port [:memExeUnit, :io_ll_iresp_bits_uop_is_amo] => :_memExeUnit_io_ll_iresp_bits_uop_is_amo
  port [:memExeUnit, :io_ll_iresp_bits_uop_uses_stq] => :_memExeUnit_io_ll_iresp_bits_uop_uses_stq
  port [:memExeUnit, :io_ll_iresp_bits_uop_dst_rtype] => :_memExeUnit_io_ll_iresp_bits_uop_dst_rtype
  port [:memExeUnit, :io_ll_iresp_bits_data] => :_memExeUnit_io_ll_iresp_bits_data
  port [:memExeUnit, :io_ll_fresp_valid] => :_memExeUnit_io_ll_fresp_valid
  port [:memExeUnit, :io_ll_fresp_bits_uop_uopc] => :_memExeUnit_io_ll_fresp_bits_uop_uopc
  port [:memExeUnit, :io_ll_fresp_bits_uop_br_mask] => :_memExeUnit_io_ll_fresp_bits_uop_br_mask
  port [:memExeUnit, :io_ll_fresp_bits_uop_rob_idx] => :_memExeUnit_io_ll_fresp_bits_uop_rob_idx
  port [:memExeUnit, :io_ll_fresp_bits_uop_stq_idx] => :_memExeUnit_io_ll_fresp_bits_uop_stq_idx
  port [:memExeUnit, :io_ll_fresp_bits_uop_pdst] => :_memExeUnit_io_ll_fresp_bits_uop_pdst
  port [:memExeUnit, :io_ll_fresp_bits_uop_mem_size] => :_memExeUnit_io_ll_fresp_bits_uop_mem_size
  port [:memExeUnit, :io_ll_fresp_bits_uop_is_amo] => :_memExeUnit_io_ll_fresp_bits_uop_is_amo
  port [:memExeUnit, :io_ll_fresp_bits_uop_uses_stq] => :_memExeUnit_io_ll_fresp_bits_uop_uses_stq
  port [:memExeUnit, :io_ll_fresp_bits_uop_dst_rtype] => :_memExeUnit_io_ll_fresp_bits_uop_dst_rtype
  port [:memExeUnit, :io_ll_fresp_bits_uop_fp_val] => :_memExeUnit_io_ll_fresp_bits_uop_fp_val
  port [:memExeUnit, :io_ll_fresp_bits_data] => :_memExeUnit_io_ll_fresp_bits_data
  port :b1_resolve_mask => [:memExeUnit, :io_brupdate_b1_resolve_mask]
  port :b1_mispredict_mask => [:memExeUnit, :io_brupdate_b1_mispredict_mask]
  port [:memExeUnit, :io_lsu_io_req_valid] => :io_lsu_exe_0_req_valid
  port [:memExeUnit, :io_lsu_io_req_bits_uop_uopc] => :io_lsu_exe_0_req_bits_uop_uopc
  port [:memExeUnit, :io_lsu_io_req_bits_uop_inst] => :io_lsu_exe_0_req_bits_uop_inst
  port [:memExeUnit, :io_lsu_io_req_bits_uop_debug_inst] => :io_lsu_exe_0_req_bits_uop_debug_inst
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_rvc] => :io_lsu_exe_0_req_bits_uop_is_rvc
  port [:memExeUnit, :io_lsu_io_req_bits_uop_debug_pc] => :io_lsu_exe_0_req_bits_uop_debug_pc
  port [:memExeUnit, :io_lsu_io_req_bits_uop_iq_type] => :io_lsu_exe_0_req_bits_uop_iq_type
  port [:memExeUnit, :io_lsu_io_req_bits_uop_fu_code] => :io_lsu_exe_0_req_bits_uop_fu_code
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_br_type] => :io_lsu_exe_0_req_bits_uop_ctrl_br_type
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_op1_sel] => :io_lsu_exe_0_req_bits_uop_ctrl_op1_sel
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_op2_sel] => :io_lsu_exe_0_req_bits_uop_ctrl_op2_sel
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_imm_sel] => :io_lsu_exe_0_req_bits_uop_ctrl_imm_sel
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_op_fcn] => :io_lsu_exe_0_req_bits_uop_ctrl_op_fcn
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_fcn_dw] => :io_lsu_exe_0_req_bits_uop_ctrl_fcn_dw
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_csr_cmd] => :io_lsu_exe_0_req_bits_uop_ctrl_csr_cmd
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_is_load] => :io_lsu_exe_0_req_bits_uop_ctrl_is_load
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_is_sta] => :io_lsu_exe_0_req_bits_uop_ctrl_is_sta
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ctrl_is_std] => :io_lsu_exe_0_req_bits_uop_ctrl_is_std
  port [:memExeUnit, :io_lsu_io_req_bits_uop_iw_state] => :io_lsu_exe_0_req_bits_uop_iw_state
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_br] => :io_lsu_exe_0_req_bits_uop_is_br
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_jalr] => :io_lsu_exe_0_req_bits_uop_is_jalr
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_jal] => :io_lsu_exe_0_req_bits_uop_is_jal
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_sfb] => :io_lsu_exe_0_req_bits_uop_is_sfb
  port [:memExeUnit, :io_lsu_io_req_bits_uop_br_mask] => :io_lsu_exe_0_req_bits_uop_br_mask
  port [:memExeUnit, :io_lsu_io_req_bits_uop_br_tag] => :io_lsu_exe_0_req_bits_uop_br_tag
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ftq_idx] => :io_lsu_exe_0_req_bits_uop_ftq_idx
  port [:memExeUnit, :io_lsu_io_req_bits_uop_edge_inst] => :io_lsu_exe_0_req_bits_uop_edge_inst
  port [:memExeUnit, :io_lsu_io_req_bits_uop_pc_lob] => :io_lsu_exe_0_req_bits_uop_pc_lob
  port [:memExeUnit, :io_lsu_io_req_bits_uop_taken] => :io_lsu_exe_0_req_bits_uop_taken
  port [:memExeUnit, :io_lsu_io_req_bits_uop_imm_packed] => :io_lsu_exe_0_req_bits_uop_imm_packed
  port [:memExeUnit, :io_lsu_io_req_bits_uop_csr_addr] => :io_lsu_exe_0_req_bits_uop_csr_addr
  port [:memExeUnit, :io_lsu_io_req_bits_uop_rob_idx] => :io_lsu_exe_0_req_bits_uop_rob_idx
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ldq_idx] => :io_lsu_exe_0_req_bits_uop_ldq_idx
  port [:memExeUnit, :io_lsu_io_req_bits_uop_stq_idx] => :io_lsu_exe_0_req_bits_uop_stq_idx
  port [:memExeUnit, :io_lsu_io_req_bits_uop_rxq_idx] => :io_lsu_exe_0_req_bits_uop_rxq_idx
  port [:memExeUnit, :io_lsu_io_req_bits_uop_pdst] => :io_lsu_exe_0_req_bits_uop_pdst
  port [:memExeUnit, :io_lsu_io_req_bits_uop_prs1] => :io_lsu_exe_0_req_bits_uop_prs1
  port [:memExeUnit, :io_lsu_io_req_bits_uop_prs2] => :io_lsu_exe_0_req_bits_uop_prs2
  port [:memExeUnit, :io_lsu_io_req_bits_uop_prs3] => :io_lsu_exe_0_req_bits_uop_prs3
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ppred] => :io_lsu_exe_0_req_bits_uop_ppred
  port [:memExeUnit, :io_lsu_io_req_bits_uop_prs1_busy] => :io_lsu_exe_0_req_bits_uop_prs1_busy
  port [:memExeUnit, :io_lsu_io_req_bits_uop_prs2_busy] => :io_lsu_exe_0_req_bits_uop_prs2_busy
  port [:memExeUnit, :io_lsu_io_req_bits_uop_prs3_busy] => :io_lsu_exe_0_req_bits_uop_prs3_busy
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ppred_busy] => :io_lsu_exe_0_req_bits_uop_ppred_busy
  port [:memExeUnit, :io_lsu_io_req_bits_uop_stale_pdst] => :io_lsu_exe_0_req_bits_uop_stale_pdst
  port [:memExeUnit, :io_lsu_io_req_bits_uop_exception] => :io_lsu_exe_0_req_bits_uop_exception
  port [:memExeUnit, :io_lsu_io_req_bits_uop_exc_cause] => :io_lsu_exe_0_req_bits_uop_exc_cause
  port [:memExeUnit, :io_lsu_io_req_bits_uop_bypassable] => :io_lsu_exe_0_req_bits_uop_bypassable
  port [:memExeUnit, :io_lsu_io_req_bits_uop_mem_cmd] => :io_lsu_exe_0_req_bits_uop_mem_cmd
  port [:memExeUnit, :io_lsu_io_req_bits_uop_mem_size] => :io_lsu_exe_0_req_bits_uop_mem_size
  port [:memExeUnit, :io_lsu_io_req_bits_uop_mem_signed] => :io_lsu_exe_0_req_bits_uop_mem_signed
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_fence] => :io_lsu_exe_0_req_bits_uop_is_fence
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_fencei] => :io_lsu_exe_0_req_bits_uop_is_fencei
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_amo] => :io_lsu_exe_0_req_bits_uop_is_amo
  port [:memExeUnit, :io_lsu_io_req_bits_uop_uses_ldq] => :io_lsu_exe_0_req_bits_uop_uses_ldq
  port [:memExeUnit, :io_lsu_io_req_bits_uop_uses_stq] => :io_lsu_exe_0_req_bits_uop_uses_stq
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_sys_pc2epc] => :io_lsu_exe_0_req_bits_uop_is_sys_pc2epc
  port [:memExeUnit, :io_lsu_io_req_bits_uop_is_unique] => :io_lsu_exe_0_req_bits_uop_is_unique
  port [:memExeUnit, :io_lsu_io_req_bits_uop_flush_on_commit] => :io_lsu_exe_0_req_bits_uop_flush_on_commit
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ldst_is_rs1] => :io_lsu_exe_0_req_bits_uop_ldst_is_rs1
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ldst] => :io_lsu_exe_0_req_bits_uop_ldst
  port [:memExeUnit, :io_lsu_io_req_bits_uop_lrs1] => :io_lsu_exe_0_req_bits_uop_lrs1
  port [:memExeUnit, :io_lsu_io_req_bits_uop_lrs2] => :io_lsu_exe_0_req_bits_uop_lrs2
  port [:memExeUnit, :io_lsu_io_req_bits_uop_lrs3] => :io_lsu_exe_0_req_bits_uop_lrs3
  port [:memExeUnit, :io_lsu_io_req_bits_uop_ldst_val] => :io_lsu_exe_0_req_bits_uop_ldst_val
  port [:memExeUnit, :io_lsu_io_req_bits_uop_dst_rtype] => :io_lsu_exe_0_req_bits_uop_dst_rtype
  port [:memExeUnit, :io_lsu_io_req_bits_uop_lrs1_rtype] => :io_lsu_exe_0_req_bits_uop_lrs1_rtype
  port [:memExeUnit, :io_lsu_io_req_bits_uop_lrs2_rtype] => :io_lsu_exe_0_req_bits_uop_lrs2_rtype
  port [:memExeUnit, :io_lsu_io_req_bits_uop_frs3_en] => :io_lsu_exe_0_req_bits_uop_frs3_en
  port [:memExeUnit, :io_lsu_io_req_bits_uop_fp_val] => :io_lsu_exe_0_req_bits_uop_fp_val
  port [:memExeUnit, :io_lsu_io_req_bits_uop_fp_single] => :io_lsu_exe_0_req_bits_uop_fp_single
  port [:memExeUnit, :io_lsu_io_req_bits_uop_xcpt_pf_if] => :io_lsu_exe_0_req_bits_uop_xcpt_pf_if
  port [:memExeUnit, :io_lsu_io_req_bits_uop_xcpt_ae_if] => :io_lsu_exe_0_req_bits_uop_xcpt_ae_if
  port [:memExeUnit, :io_lsu_io_req_bits_uop_xcpt_ma_if] => :io_lsu_exe_0_req_bits_uop_xcpt_ma_if
  port [:memExeUnit, :io_lsu_io_req_bits_uop_bp_debug_if] => :io_lsu_exe_0_req_bits_uop_bp_debug_if
  port [:memExeUnit, :io_lsu_io_req_bits_uop_bp_xcpt_if] => :io_lsu_exe_0_req_bits_uop_bp_xcpt_if
  port [:memExeUnit, :io_lsu_io_req_bits_uop_debug_fsrc] => :io_lsu_exe_0_req_bits_uop_debug_fsrc
  port [:memExeUnit, :io_lsu_io_req_bits_uop_debug_tsrc] => :io_lsu_exe_0_req_bits_uop_debug_tsrc
  port [:memExeUnit, :io_lsu_io_req_bits_data] => :io_lsu_exe_0_req_bits_data
  port [:memExeUnit, :io_lsu_io_req_bits_addr] => :io_lsu_exe_0_req_bits_addr
  port [:memExeUnit, :io_lsu_io_req_bits_mxcpt_valid] => :io_lsu_exe_0_req_bits_mxcpt_valid
  port [:memExeUnit, :io_lsu_io_req_bits_sfence_valid] => :_memExeUnit_io_lsu_io_req_bits_sfence_valid
  port [:memExeUnit, :io_lsu_io_req_bits_sfence_bits_rs1] => :_memExeUnit_io_lsu_io_req_bits_sfence_bits_rs1
  port [:memExeUnit, :io_lsu_io_req_bits_sfence_bits_rs2] => :_memExeUnit_io_lsu_io_req_bits_sfence_bits_rs2
  port [:memExeUnit, :io_lsu_io_req_bits_sfence_bits_addr] => :_memExeUnit_io_lsu_io_req_bits_sfence_bits_addr
  port :io_lsu_exe_0_iresp_valid => [:memExeUnit, :io_lsu_io_iresp_valid]
  port :io_lsu_exe_0_iresp_bits_uop_rob_idx => [:memExeUnit, :io_lsu_io_iresp_bits_uop_rob_idx]
  port :io_lsu_exe_0_iresp_bits_uop_pdst => [:memExeUnit, :io_lsu_io_iresp_bits_uop_pdst]
  port :io_lsu_exe_0_iresp_bits_uop_is_amo => [:memExeUnit, :io_lsu_io_iresp_bits_uop_is_amo]
  port :io_lsu_exe_0_iresp_bits_uop_uses_stq => [:memExeUnit, :io_lsu_io_iresp_bits_uop_uses_stq]
  port :io_lsu_exe_0_iresp_bits_uop_dst_rtype => [:memExeUnit, :io_lsu_io_iresp_bits_uop_dst_rtype]
  port :io_lsu_exe_0_iresp_bits_data => [:memExeUnit, :io_lsu_io_iresp_bits_data]
  port :io_lsu_exe_0_fresp_valid => [:memExeUnit, :io_lsu_io_fresp_valid]
  port :io_lsu_exe_0_fresp_bits_uop_uopc => [:memExeUnit, :io_lsu_io_fresp_bits_uop_uopc]
  port :io_lsu_exe_0_fresp_bits_uop_br_mask => [:memExeUnit, :io_lsu_io_fresp_bits_uop_br_mask]
  port :io_lsu_exe_0_fresp_bits_uop_rob_idx => [:memExeUnit, :io_lsu_io_fresp_bits_uop_rob_idx]
  port :io_lsu_exe_0_fresp_bits_uop_stq_idx => [:memExeUnit, :io_lsu_io_fresp_bits_uop_stq_idx]
  port :io_lsu_exe_0_fresp_bits_uop_pdst => [:memExeUnit, :io_lsu_io_fresp_bits_uop_pdst]
  port :io_lsu_exe_0_fresp_bits_uop_mem_size => [:memExeUnit, :io_lsu_io_fresp_bits_uop_mem_size]
  port :io_lsu_exe_0_fresp_bits_uop_is_amo => [:memExeUnit, :io_lsu_io_fresp_bits_uop_is_amo]
  port :io_lsu_exe_0_fresp_bits_uop_uses_stq => [:memExeUnit, :io_lsu_io_fresp_bits_uop_uses_stq]
  port :io_lsu_exe_0_fresp_bits_uop_dst_rtype => [:memExeUnit, :io_lsu_io_fresp_bits_uop_dst_rtype]
  port :io_lsu_exe_0_fresp_bits_uop_fp_val => [:memExeUnit, :io_lsu_io_fresp_bits_uop_fp_val]
  port :io_lsu_exe_0_fresp_bits_data => [:memExeUnit, :io_lsu_io_fresp_bits_data]

  instance :alu_exe_unit, AluExeUnit1
  port :clock => [:alu_exe_unit, :clock]
  port :reset => [:alu_exe_unit, :reset]
  port [:alu_exe_unit, :io_fu_types] => :_alu_exe_unit_io_fu_types
  port :_iregister_read_io_exe_reqs_1_valid => [:alu_exe_unit, :io_req_valid]
  port :_iregister_read_io_exe_reqs_1_bits_uop_uopc => [:alu_exe_unit, :io_req_bits_uop_uopc]
  port :_iregister_read_io_exe_reqs_1_bits_uop_inst => [:alu_exe_unit, :io_req_bits_uop_inst]
  port :_iregister_read_io_exe_reqs_1_bits_uop_debug_inst => [:alu_exe_unit, :io_req_bits_uop_debug_inst]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_rvc => [:alu_exe_unit, :io_req_bits_uop_is_rvc]
  port :_iregister_read_io_exe_reqs_1_bits_uop_debug_pc => [:alu_exe_unit, :io_req_bits_uop_debug_pc]
  port :_iregister_read_io_exe_reqs_1_bits_uop_iq_type => [:alu_exe_unit, :io_req_bits_uop_iq_type]
  port :_iregister_read_io_exe_reqs_1_bits_uop_fu_code => [:alu_exe_unit, :io_req_bits_uop_fu_code]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_br_type => [:alu_exe_unit, :io_req_bits_uop_ctrl_br_type]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op1_sel => [:alu_exe_unit, :io_req_bits_uop_ctrl_op1_sel]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op2_sel => [:alu_exe_unit, :io_req_bits_uop_ctrl_op2_sel]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_imm_sel => [:alu_exe_unit, :io_req_bits_uop_ctrl_imm_sel]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op_fcn => [:alu_exe_unit, :io_req_bits_uop_ctrl_op_fcn]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_fcn_dw => [:alu_exe_unit, :io_req_bits_uop_ctrl_fcn_dw]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_csr_cmd => [:alu_exe_unit, :io_req_bits_uop_ctrl_csr_cmd]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_load => [:alu_exe_unit, :io_req_bits_uop_ctrl_is_load]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_sta => [:alu_exe_unit, :io_req_bits_uop_ctrl_is_sta]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_std => [:alu_exe_unit, :io_req_bits_uop_ctrl_is_std]
  port :_iregister_read_io_exe_reqs_1_bits_uop_iw_state => [:alu_exe_unit, :io_req_bits_uop_iw_state]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_br => [:alu_exe_unit, :io_req_bits_uop_is_br]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_jalr => [:alu_exe_unit, :io_req_bits_uop_is_jalr]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_jal => [:alu_exe_unit, :io_req_bits_uop_is_jal]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_sfb => [:alu_exe_unit, :io_req_bits_uop_is_sfb]
  port :_iregister_read_io_exe_reqs_1_bits_uop_br_mask => [:alu_exe_unit, :io_req_bits_uop_br_mask]
  port :_iregister_read_io_exe_reqs_1_bits_uop_br_tag => [:alu_exe_unit, :io_req_bits_uop_br_tag]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ftq_idx => [:alu_exe_unit, :io_req_bits_uop_ftq_idx]
  port :_iregister_read_io_exe_reqs_1_bits_uop_edge_inst => [:alu_exe_unit, :io_req_bits_uop_edge_inst]
  port :_iregister_read_io_exe_reqs_1_bits_uop_pc_lob => [:alu_exe_unit, :io_req_bits_uop_pc_lob]
  port :_iregister_read_io_exe_reqs_1_bits_uop_taken => [:alu_exe_unit, :io_req_bits_uop_taken]
  port :_iregister_read_io_exe_reqs_1_bits_uop_imm_packed => [:alu_exe_unit, :io_req_bits_uop_imm_packed]
  port :_iregister_read_io_exe_reqs_1_bits_uop_csr_addr => [:alu_exe_unit, :io_req_bits_uop_csr_addr]
  port :_iregister_read_io_exe_reqs_1_bits_uop_rob_idx => [:alu_exe_unit, :io_req_bits_uop_rob_idx]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ldq_idx => [:alu_exe_unit, :io_req_bits_uop_ldq_idx]
  port :_iregister_read_io_exe_reqs_1_bits_uop_stq_idx => [:alu_exe_unit, :io_req_bits_uop_stq_idx]
  port :_iregister_read_io_exe_reqs_1_bits_uop_rxq_idx => [:alu_exe_unit, :io_req_bits_uop_rxq_idx]
  port :_iregister_read_io_exe_reqs_1_bits_uop_pdst => [:alu_exe_unit, :io_req_bits_uop_pdst]
  port :_iregister_read_io_exe_reqs_1_bits_uop_prs1 => [:alu_exe_unit, :io_req_bits_uop_prs1]
  port :_iregister_read_io_exe_reqs_1_bits_uop_prs2 => [:alu_exe_unit, :io_req_bits_uop_prs2]
  port :_iregister_read_io_exe_reqs_1_bits_uop_prs3 => [:alu_exe_unit, :io_req_bits_uop_prs3]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ppred => [:alu_exe_unit, :io_req_bits_uop_ppred]
  port :_iregister_read_io_exe_reqs_1_bits_uop_prs1_busy => [:alu_exe_unit, :io_req_bits_uop_prs1_busy]
  port :_iregister_read_io_exe_reqs_1_bits_uop_prs2_busy => [:alu_exe_unit, :io_req_bits_uop_prs2_busy]
  port :_iregister_read_io_exe_reqs_1_bits_uop_prs3_busy => [:alu_exe_unit, :io_req_bits_uop_prs3_busy]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ppred_busy => [:alu_exe_unit, :io_req_bits_uop_ppred_busy]
  port :_iregister_read_io_exe_reqs_1_bits_uop_stale_pdst => [:alu_exe_unit, :io_req_bits_uop_stale_pdst]
  port :_iregister_read_io_exe_reqs_1_bits_uop_exception => [:alu_exe_unit, :io_req_bits_uop_exception]
  port :_iregister_read_io_exe_reqs_1_bits_uop_exc_cause => [:alu_exe_unit, :io_req_bits_uop_exc_cause]
  port :_iregister_read_io_exe_reqs_1_bits_uop_bypassable => [:alu_exe_unit, :io_req_bits_uop_bypassable]
  port :_iregister_read_io_exe_reqs_1_bits_uop_mem_cmd => [:alu_exe_unit, :io_req_bits_uop_mem_cmd]
  port :_iregister_read_io_exe_reqs_1_bits_uop_mem_size => [:alu_exe_unit, :io_req_bits_uop_mem_size]
  port :_iregister_read_io_exe_reqs_1_bits_uop_mem_signed => [:alu_exe_unit, :io_req_bits_uop_mem_signed]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_fence => [:alu_exe_unit, :io_req_bits_uop_is_fence]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_fencei => [:alu_exe_unit, :io_req_bits_uop_is_fencei]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_amo => [:alu_exe_unit, :io_req_bits_uop_is_amo]
  port :_iregister_read_io_exe_reqs_1_bits_uop_uses_ldq => [:alu_exe_unit, :io_req_bits_uop_uses_ldq]
  port :_iregister_read_io_exe_reqs_1_bits_uop_uses_stq => [:alu_exe_unit, :io_req_bits_uop_uses_stq]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_sys_pc2epc => [:alu_exe_unit, :io_req_bits_uop_is_sys_pc2epc]
  port :_iregister_read_io_exe_reqs_1_bits_uop_is_unique => [:alu_exe_unit, :io_req_bits_uop_is_unique]
  port :_iregister_read_io_exe_reqs_1_bits_uop_flush_on_commit => [:alu_exe_unit, :io_req_bits_uop_flush_on_commit]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ldst_is_rs1 => [:alu_exe_unit, :io_req_bits_uop_ldst_is_rs1]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ldst => [:alu_exe_unit, :io_req_bits_uop_ldst]
  port :_iregister_read_io_exe_reqs_1_bits_uop_lrs1 => [:alu_exe_unit, :io_req_bits_uop_lrs1]
  port :_iregister_read_io_exe_reqs_1_bits_uop_lrs2 => [:alu_exe_unit, :io_req_bits_uop_lrs2]
  port :_iregister_read_io_exe_reqs_1_bits_uop_lrs3 => [:alu_exe_unit, :io_req_bits_uop_lrs3]
  port :_iregister_read_io_exe_reqs_1_bits_uop_ldst_val => [:alu_exe_unit, :io_req_bits_uop_ldst_val]
  port :_iregister_read_io_exe_reqs_1_bits_uop_dst_rtype => [:alu_exe_unit, :io_req_bits_uop_dst_rtype]
  port :_iregister_read_io_exe_reqs_1_bits_uop_lrs1_rtype => [:alu_exe_unit, :io_req_bits_uop_lrs1_rtype]
  port :_iregister_read_io_exe_reqs_1_bits_uop_lrs2_rtype => [:alu_exe_unit, :io_req_bits_uop_lrs2_rtype]
  port :_iregister_read_io_exe_reqs_1_bits_uop_frs3_en => [:alu_exe_unit, :io_req_bits_uop_frs3_en]
  port :_iregister_read_io_exe_reqs_1_bits_uop_fp_val => [:alu_exe_unit, :io_req_bits_uop_fp_val]
  port :_iregister_read_io_exe_reqs_1_bits_uop_fp_single => [:alu_exe_unit, :io_req_bits_uop_fp_single]
  port :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_pf_if => [:alu_exe_unit, :io_req_bits_uop_xcpt_pf_if]
  port :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_ae_if => [:alu_exe_unit, :io_req_bits_uop_xcpt_ae_if]
  port :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_ma_if => [:alu_exe_unit, :io_req_bits_uop_xcpt_ma_if]
  port :_iregister_read_io_exe_reqs_1_bits_uop_bp_debug_if => [:alu_exe_unit, :io_req_bits_uop_bp_debug_if]
  port :_iregister_read_io_exe_reqs_1_bits_uop_bp_xcpt_if => [:alu_exe_unit, :io_req_bits_uop_bp_xcpt_if]
  port :_iregister_read_io_exe_reqs_1_bits_uop_debug_fsrc => [:alu_exe_unit, :io_req_bits_uop_debug_fsrc]
  port :_iregister_read_io_exe_reqs_1_bits_uop_debug_tsrc => [:alu_exe_unit, :io_req_bits_uop_debug_tsrc]
  port :alu_exe_unit_io_req_bits_rs1_data => [:alu_exe_unit, :io_req_bits_rs1_data]
  port :alu_exe_unit_io_req_bits_rs2_data => [:alu_exe_unit, :io_req_bits_rs2_data]
  port :alu_exe_unit_io_req_bits_kill_REG => [:alu_exe_unit, :io_req_bits_kill]
  port [:alu_exe_unit, :io_iresp_valid] => :_alu_exe_unit_io_iresp_valid
  port [:alu_exe_unit, :io_iresp_bits_uop_ctrl_csr_cmd] => :_alu_exe_unit_io_iresp_bits_uop_ctrl_csr_cmd
  port [:alu_exe_unit, :io_iresp_bits_uop_csr_addr] => :_alu_exe_unit_io_iresp_bits_uop_csr_addr
  port [:alu_exe_unit, :io_iresp_bits_uop_rob_idx] => :_alu_exe_unit_io_iresp_bits_uop_rob_idx
  port [:alu_exe_unit, :io_iresp_bits_uop_pdst] => :_alu_exe_unit_io_iresp_bits_uop_pdst
  port [:alu_exe_unit, :io_iresp_bits_uop_bypassable] => :_alu_exe_unit_io_iresp_bits_uop_bypassable
  port [:alu_exe_unit, :io_iresp_bits_uop_is_amo] => :_alu_exe_unit_io_iresp_bits_uop_is_amo
  port [:alu_exe_unit, :io_iresp_bits_uop_uses_stq] => :_alu_exe_unit_io_iresp_bits_uop_uses_stq
  port [:alu_exe_unit, :io_iresp_bits_uop_dst_rtype] => :_alu_exe_unit_io_iresp_bits_uop_dst_rtype
  port [:alu_exe_unit, :io_iresp_bits_data] => :_alu_exe_unit_io_iresp_bits_data
  port :_FpPipeline_io_from_int_ready => [:alu_exe_unit, :io_ll_fresp_ready]
  port [:alu_exe_unit, :io_ll_fresp_valid] => :_alu_exe_unit_io_ll_fresp_valid
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_uopc] => :_alu_exe_unit_io_ll_fresp_bits_uop_uopc
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_br_mask] => :_alu_exe_unit_io_ll_fresp_bits_uop_br_mask
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_rob_idx] => :_alu_exe_unit_io_ll_fresp_bits_uop_rob_idx
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_stq_idx] => :_alu_exe_unit_io_ll_fresp_bits_uop_stq_idx
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_pdst] => :_alu_exe_unit_io_ll_fresp_bits_uop_pdst
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_is_amo] => :_alu_exe_unit_io_ll_fresp_bits_uop_is_amo
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_uses_stq] => :_alu_exe_unit_io_ll_fresp_bits_uop_uses_stq
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_dst_rtype] => :_alu_exe_unit_io_ll_fresp_bits_uop_dst_rtype
  port [:alu_exe_unit, :io_ll_fresp_bits_uop_fp_val] => :_alu_exe_unit_io_ll_fresp_bits_uop_fp_val
  port [:alu_exe_unit, :io_ll_fresp_bits_data] => :_alu_exe_unit_io_ll_fresp_bits_data
  port [:alu_exe_unit, :io_ll_fresp_bits_predicated] => :_alu_exe_unit_io_ll_fresp_bits_predicated
  port [:alu_exe_unit, :io_ll_fresp_bits_fflags_valid] => :_alu_exe_unit_io_ll_fresp_bits_fflags_valid
  port [:alu_exe_unit, :io_ll_fresp_bits_fflags_bits_uop_rob_idx] => :_alu_exe_unit_io_ll_fresp_bits_fflags_bits_uop_rob_idx
  port [:alu_exe_unit, :io_ll_fresp_bits_fflags_bits_flags] => :_alu_exe_unit_io_ll_fresp_bits_fflags_bits_flags
  port [:alu_exe_unit, :io_bypass_0_valid] => :_alu_exe_unit_io_bypass_0_valid
  port [:alu_exe_unit, :io_bypass_0_bits_uop_pdst] => :_alu_exe_unit_io_bypass_0_bits_uop_pdst
  port [:alu_exe_unit, :io_bypass_0_bits_uop_dst_rtype] => :_alu_exe_unit_io_bypass_0_bits_uop_dst_rtype
  port [:alu_exe_unit, :io_bypass_0_bits_data] => :_alu_exe_unit_io_bypass_0_bits_data
  port [:alu_exe_unit, :io_bypass_1_valid] => :_alu_exe_unit_io_bypass_1_valid
  port [:alu_exe_unit, :io_bypass_1_bits_uop_pdst] => :_alu_exe_unit_io_bypass_1_bits_uop_pdst
  port [:alu_exe_unit, :io_bypass_1_bits_uop_dst_rtype] => :_alu_exe_unit_io_bypass_1_bits_uop_dst_rtype
  port [:alu_exe_unit, :io_bypass_1_bits_data] => :_alu_exe_unit_io_bypass_1_bits_data
  port [:alu_exe_unit, :io_bypass_2_valid] => :_alu_exe_unit_io_bypass_2_valid
  port [:alu_exe_unit, :io_bypass_2_bits_uop_pdst] => :_alu_exe_unit_io_bypass_2_bits_uop_pdst
  port [:alu_exe_unit, :io_bypass_2_bits_uop_dst_rtype] => :_alu_exe_unit_io_bypass_2_bits_uop_dst_rtype
  port [:alu_exe_unit, :io_bypass_2_bits_data] => :_alu_exe_unit_io_bypass_2_bits_data
  port :b1_resolve_mask => [:alu_exe_unit, :io_brupdate_b1_resolve_mask]
  port :b1_mispredict_mask => [:alu_exe_unit, :io_brupdate_b1_mispredict_mask]
  port [:alu_exe_unit, :io_brinfo_uop_is_rvc] => :_alu_exe_unit_io_brinfo_uop_is_rvc
  port [:alu_exe_unit, :io_brinfo_uop_br_mask] => :_alu_exe_unit_io_brinfo_uop_br_mask
  port [:alu_exe_unit, :io_brinfo_uop_br_tag] => :_alu_exe_unit_io_brinfo_uop_br_tag
  port [:alu_exe_unit, :io_brinfo_uop_ftq_idx] => :_alu_exe_unit_io_brinfo_uop_ftq_idx
  port [:alu_exe_unit, :io_brinfo_uop_edge_inst] => :_alu_exe_unit_io_brinfo_uop_edge_inst
  port [:alu_exe_unit, :io_brinfo_uop_pc_lob] => :_alu_exe_unit_io_brinfo_uop_pc_lob
  port [:alu_exe_unit, :io_brinfo_uop_rob_idx] => :_alu_exe_unit_io_brinfo_uop_rob_idx
  port [:alu_exe_unit, :io_brinfo_uop_ldq_idx] => :_alu_exe_unit_io_brinfo_uop_ldq_idx
  port [:alu_exe_unit, :io_brinfo_uop_stq_idx] => :_alu_exe_unit_io_brinfo_uop_stq_idx
  port [:alu_exe_unit, :io_brinfo_valid] => :_alu_exe_unit_io_brinfo_valid
  port [:alu_exe_unit, :io_brinfo_mispredict] => :_alu_exe_unit_io_brinfo_mispredict
  port [:alu_exe_unit, :io_brinfo_taken] => :_alu_exe_unit_io_brinfo_taken
  port [:alu_exe_unit, :io_brinfo_cfi_type] => :_alu_exe_unit_io_brinfo_cfi_type
  port [:alu_exe_unit, :io_brinfo_pc_sel] => :_alu_exe_unit_io_brinfo_pc_sel
  port [:alu_exe_unit, :io_brinfo_jalr_target] => :_alu_exe_unit_io_brinfo_jalr_target
  port [:alu_exe_unit, :io_brinfo_target_offset] => :_alu_exe_unit_io_brinfo_target_offset
  port :io_ifu_get_pc_0_entry_cfi_idx_valid => [:alu_exe_unit, :io_get_ftq_pc_entry_cfi_idx_valid]
  port :io_ifu_get_pc_0_entry_cfi_idx_bits => [:alu_exe_unit, :io_get_ftq_pc_entry_cfi_idx_bits]
  port :io_ifu_get_pc_0_entry_start_bank => [:alu_exe_unit, :io_get_ftq_pc_entry_start_bank]
  port :io_ifu_get_pc_0_pc => [:alu_exe_unit, :io_get_ftq_pc_pc]
  port :io_ifu_get_pc_0_next_val => [:alu_exe_unit, :io_get_ftq_pc_next_val]
  port :io_ifu_get_pc_0_next_pc => [:alu_exe_unit, :io_get_ftq_pc_next_pc]
  port :_csr_io_fcsr_rm => [:alu_exe_unit, :io_fcsr_rm]

  instance :FpPipeline, FpPipeline
  port :clock => [:FpPipeline, :clock]
  port :reset => [:FpPipeline, :reset]
  port :b1_resolve_mask => [:FpPipeline, :io_brupdate_b1_resolve_mask]
  port :b1_mispredict_mask => [:FpPipeline, :io_brupdate_b1_mispredict_mask]
  port :REG_5 => [:FpPipeline, :io_flush_pipeline]
  port :_csr_io_fcsr_rm => [:FpPipeline, :io_fcsr_rm]
  port [:FpPipeline, :io_dis_uops_0_ready] => :_FpPipeline_io_dis_uops_0_ready
  port :_dispatcher_io_dis_uops_2_0_valid => [:FpPipeline, :io_dis_uops_0_valid]
  port :_dispatcher_io_dis_uops_2_0_bits_uopc => [:FpPipeline, :io_dis_uops_0_bits_uopc]
  port :_dispatcher_io_dis_uops_2_0_bits_inst => [:FpPipeline, :io_dis_uops_0_bits_inst]
  port :_dispatcher_io_dis_uops_2_0_bits_debug_inst => [:FpPipeline, :io_dis_uops_0_bits_debug_inst]
  port :_dispatcher_io_dis_uops_2_0_bits_is_rvc => [:FpPipeline, :io_dis_uops_0_bits_is_rvc]
  port :_dispatcher_io_dis_uops_2_0_bits_debug_pc => [:FpPipeline, :io_dis_uops_0_bits_debug_pc]
  port :_dispatcher_io_dis_uops_2_0_bits_iq_type => [:FpPipeline, :io_dis_uops_0_bits_iq_type]
  port :_dispatcher_io_dis_uops_2_0_bits_fu_code => [:FpPipeline, :io_dis_uops_0_bits_fu_code]
  port :_dispatcher_io_dis_uops_2_0_bits_is_br => [:FpPipeline, :io_dis_uops_0_bits_is_br]
  port :_dispatcher_io_dis_uops_2_0_bits_is_jalr => [:FpPipeline, :io_dis_uops_0_bits_is_jalr]
  port :_dispatcher_io_dis_uops_2_0_bits_is_jal => [:FpPipeline, :io_dis_uops_0_bits_is_jal]
  port :_dispatcher_io_dis_uops_2_0_bits_is_sfb => [:FpPipeline, :io_dis_uops_0_bits_is_sfb]
  port :_dispatcher_io_dis_uops_2_0_bits_br_mask => [:FpPipeline, :io_dis_uops_0_bits_br_mask]
  port :_dispatcher_io_dis_uops_2_0_bits_br_tag => [:FpPipeline, :io_dis_uops_0_bits_br_tag]
  port :_dispatcher_io_dis_uops_2_0_bits_ftq_idx => [:FpPipeline, :io_dis_uops_0_bits_ftq_idx]
  port :_dispatcher_io_dis_uops_2_0_bits_edge_inst => [:FpPipeline, :io_dis_uops_0_bits_edge_inst]
  port :_dispatcher_io_dis_uops_2_0_bits_pc_lob => [:FpPipeline, :io_dis_uops_0_bits_pc_lob]
  port :_dispatcher_io_dis_uops_2_0_bits_taken => [:FpPipeline, :io_dis_uops_0_bits_taken]
  port :_dispatcher_io_dis_uops_2_0_bits_imm_packed => [:FpPipeline, :io_dis_uops_0_bits_imm_packed]
  port :_dispatcher_io_dis_uops_2_0_bits_csr_addr => [:FpPipeline, :io_dis_uops_0_bits_csr_addr]
  port :_dispatcher_io_dis_uops_2_0_bits_rob_idx => [:FpPipeline, :io_dis_uops_0_bits_rob_idx]
  port :_dispatcher_io_dis_uops_2_0_bits_ldq_idx => [:FpPipeline, :io_dis_uops_0_bits_ldq_idx]
  port :_dispatcher_io_dis_uops_2_0_bits_stq_idx => [:FpPipeline, :io_dis_uops_0_bits_stq_idx]
  port :_dispatcher_io_dis_uops_2_0_bits_rxq_idx => [:FpPipeline, :io_dis_uops_0_bits_rxq_idx]
  port :_dispatcher_io_dis_uops_2_0_bits_pdst => [:FpPipeline, :io_dis_uops_0_bits_pdst]
  port :_dispatcher_io_dis_uops_2_0_bits_prs1 => [:FpPipeline, :io_dis_uops_0_bits_prs1]
  port :_dispatcher_io_dis_uops_2_0_bits_prs2 => [:FpPipeline, :io_dis_uops_0_bits_prs2]
  port :_dispatcher_io_dis_uops_2_0_bits_prs3 => [:FpPipeline, :io_dis_uops_0_bits_prs3]
  port :_dispatcher_io_dis_uops_2_0_bits_prs1_busy => [:FpPipeline, :io_dis_uops_0_bits_prs1_busy]
  port :_dispatcher_io_dis_uops_2_0_bits_prs2_busy => [:FpPipeline, :io_dis_uops_0_bits_prs2_busy]
  port :_dispatcher_io_dis_uops_2_0_bits_prs3_busy => [:FpPipeline, :io_dis_uops_0_bits_prs3_busy]
  port :_dispatcher_io_dis_uops_2_0_bits_stale_pdst => [:FpPipeline, :io_dis_uops_0_bits_stale_pdst]
  port :_dispatcher_io_dis_uops_2_0_bits_exception => [:FpPipeline, :io_dis_uops_0_bits_exception]
  port :_dispatcher_io_dis_uops_2_0_bits_exc_cause => [:FpPipeline, :io_dis_uops_0_bits_exc_cause]
  port :_dispatcher_io_dis_uops_2_0_bits_bypassable => [:FpPipeline, :io_dis_uops_0_bits_bypassable]
  port :_dispatcher_io_dis_uops_2_0_bits_mem_cmd => [:FpPipeline, :io_dis_uops_0_bits_mem_cmd]
  port :_dispatcher_io_dis_uops_2_0_bits_mem_size => [:FpPipeline, :io_dis_uops_0_bits_mem_size]
  port :_dispatcher_io_dis_uops_2_0_bits_mem_signed => [:FpPipeline, :io_dis_uops_0_bits_mem_signed]
  port :_dispatcher_io_dis_uops_2_0_bits_is_fence => [:FpPipeline, :io_dis_uops_0_bits_is_fence]
  port :_dispatcher_io_dis_uops_2_0_bits_is_fencei => [:FpPipeline, :io_dis_uops_0_bits_is_fencei]
  port :_dispatcher_io_dis_uops_2_0_bits_is_amo => [:FpPipeline, :io_dis_uops_0_bits_is_amo]
  port :_dispatcher_io_dis_uops_2_0_bits_uses_ldq => [:FpPipeline, :io_dis_uops_0_bits_uses_ldq]
  port :_dispatcher_io_dis_uops_2_0_bits_uses_stq => [:FpPipeline, :io_dis_uops_0_bits_uses_stq]
  port :_dispatcher_io_dis_uops_2_0_bits_is_sys_pc2epc => [:FpPipeline, :io_dis_uops_0_bits_is_sys_pc2epc]
  port :_dispatcher_io_dis_uops_2_0_bits_is_unique => [:FpPipeline, :io_dis_uops_0_bits_is_unique]
  port :_dispatcher_io_dis_uops_2_0_bits_flush_on_commit => [:FpPipeline, :io_dis_uops_0_bits_flush_on_commit]
  port :_dispatcher_io_dis_uops_2_0_bits_ldst_is_rs1 => [:FpPipeline, :io_dis_uops_0_bits_ldst_is_rs1]
  port :_dispatcher_io_dis_uops_2_0_bits_ldst => [:FpPipeline, :io_dis_uops_0_bits_ldst]
  port :_dispatcher_io_dis_uops_2_0_bits_lrs1 => [:FpPipeline, :io_dis_uops_0_bits_lrs1]
  port :_dispatcher_io_dis_uops_2_0_bits_lrs2 => [:FpPipeline, :io_dis_uops_0_bits_lrs2]
  port :_dispatcher_io_dis_uops_2_0_bits_lrs3 => [:FpPipeline, :io_dis_uops_0_bits_lrs3]
  port :_dispatcher_io_dis_uops_2_0_bits_ldst_val => [:FpPipeline, :io_dis_uops_0_bits_ldst_val]
  port :_dispatcher_io_dis_uops_2_0_bits_dst_rtype => [:FpPipeline, :io_dis_uops_0_bits_dst_rtype]
  port :_dispatcher_io_dis_uops_2_0_bits_lrs1_rtype => [:FpPipeline, :io_dis_uops_0_bits_lrs1_rtype]
  port :_dispatcher_io_dis_uops_2_0_bits_lrs2_rtype => [:FpPipeline, :io_dis_uops_0_bits_lrs2_rtype]
  port :_dispatcher_io_dis_uops_2_0_bits_frs3_en => [:FpPipeline, :io_dis_uops_0_bits_frs3_en]
  port :_dispatcher_io_dis_uops_2_0_bits_fp_val => [:FpPipeline, :io_dis_uops_0_bits_fp_val]
  port :_dispatcher_io_dis_uops_2_0_bits_fp_single => [:FpPipeline, :io_dis_uops_0_bits_fp_single]
  port :_dispatcher_io_dis_uops_2_0_bits_xcpt_pf_if => [:FpPipeline, :io_dis_uops_0_bits_xcpt_pf_if]
  port :_dispatcher_io_dis_uops_2_0_bits_xcpt_ae_if => [:FpPipeline, :io_dis_uops_0_bits_xcpt_ae_if]
  port :_dispatcher_io_dis_uops_2_0_bits_xcpt_ma_if => [:FpPipeline, :io_dis_uops_0_bits_xcpt_ma_if]
  port :_dispatcher_io_dis_uops_2_0_bits_bp_debug_if => [:FpPipeline, :io_dis_uops_0_bits_bp_debug_if]
  port :_dispatcher_io_dis_uops_2_0_bits_bp_xcpt_if => [:FpPipeline, :io_dis_uops_0_bits_bp_xcpt_if]
  port :_dispatcher_io_dis_uops_2_0_bits_debug_fsrc => [:FpPipeline, :io_dis_uops_0_bits_debug_fsrc]
  port :_dispatcher_io_dis_uops_2_0_bits_debug_tsrc => [:FpPipeline, :io_dis_uops_0_bits_debug_tsrc]
  port :_memExeUnit_io_ll_fresp_valid => [:FpPipeline, :io_ll_wports_0_valid]
  port :_memExeUnit_io_ll_fresp_bits_uop_uopc => [:FpPipeline, :io_ll_wports_0_bits_uop_uopc]
  port :_memExeUnit_io_ll_fresp_bits_uop_br_mask => [:FpPipeline, :io_ll_wports_0_bits_uop_br_mask]
  port :_memExeUnit_io_ll_fresp_bits_uop_rob_idx => [:FpPipeline, :io_ll_wports_0_bits_uop_rob_idx]
  port :_memExeUnit_io_ll_fresp_bits_uop_stq_idx => [:FpPipeline, :io_ll_wports_0_bits_uop_stq_idx]
  port :_memExeUnit_io_ll_fresp_bits_uop_pdst => [:FpPipeline, :io_ll_wports_0_bits_uop_pdst]
  port :_memExeUnit_io_ll_fresp_bits_uop_mem_size => [:FpPipeline, :io_ll_wports_0_bits_uop_mem_size]
  port :_memExeUnit_io_ll_fresp_bits_uop_is_amo => [:FpPipeline, :io_ll_wports_0_bits_uop_is_amo]
  port :_memExeUnit_io_ll_fresp_bits_uop_uses_stq => [:FpPipeline, :io_ll_wports_0_bits_uop_uses_stq]
  port :_memExeUnit_io_ll_fresp_bits_uop_dst_rtype => [:FpPipeline, :io_ll_wports_0_bits_uop_dst_rtype]
  port :_memExeUnit_io_ll_fresp_bits_uop_fp_val => [:FpPipeline, :io_ll_wports_0_bits_uop_fp_val]
  port :_memExeUnit_io_ll_fresp_bits_data => [:FpPipeline, :io_ll_wports_0_bits_data]
  port [:FpPipeline, :io_from_int_ready] => :_FpPipeline_io_from_int_ready
  port :_alu_exe_unit_io_ll_fresp_valid => [:FpPipeline, :io_from_int_valid]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_uopc => [:FpPipeline, :io_from_int_bits_uop_uopc]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_br_mask => [:FpPipeline, :io_from_int_bits_uop_br_mask]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_rob_idx => [:FpPipeline, :io_from_int_bits_uop_rob_idx]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_stq_idx => [:FpPipeline, :io_from_int_bits_uop_stq_idx]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_pdst => [:FpPipeline, :io_from_int_bits_uop_pdst]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_is_amo => [:FpPipeline, :io_from_int_bits_uop_is_amo]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_uses_stq => [:FpPipeline, :io_from_int_bits_uop_uses_stq]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_dst_rtype => [:FpPipeline, :io_from_int_bits_uop_dst_rtype]
  port :_alu_exe_unit_io_ll_fresp_bits_uop_fp_val => [:FpPipeline, :io_from_int_bits_uop_fp_val]
  port :_alu_exe_unit_io_ll_fresp_bits_data => [:FpPipeline, :io_from_int_bits_data]
  port :_alu_exe_unit_io_ll_fresp_bits_predicated => [:FpPipeline, :io_from_int_bits_predicated]
  port :_alu_exe_unit_io_ll_fresp_bits_fflags_valid => [:FpPipeline, :io_from_int_bits_fflags_valid]
  port :_alu_exe_unit_io_ll_fresp_bits_fflags_bits_uop_rob_idx => [:FpPipeline, :io_from_int_bits_fflags_bits_uop_rob_idx]
  port :_alu_exe_unit_io_ll_fresp_bits_fflags_bits_flags => [:FpPipeline, :io_from_int_bits_fflags_bits_flags]
  port :io_lsu_fp_stdata_ready => [:FpPipeline, :io_to_sdq_ready]
  port [:FpPipeline, :io_to_sdq_valid] => :io_lsu_fp_stdata_valid
  port [:FpPipeline, :io_to_sdq_bits_uop_br_mask] => :io_lsu_fp_stdata_bits_uop_br_mask
  port [:FpPipeline, :io_to_sdq_bits_uop_rob_idx] => :io_lsu_fp_stdata_bits_uop_rob_idx
  port [:FpPipeline, :io_to_sdq_bits_uop_stq_idx] => :io_lsu_fp_stdata_bits_uop_stq_idx
  port [:FpPipeline, :io_to_sdq_bits_data] => :io_lsu_fp_stdata_bits_data
  port :_ll_wbarb_io_in_1_ready => [:FpPipeline, :io_to_int_ready]
  port [:FpPipeline, :io_to_int_valid] => :_FpPipeline_io_to_int_valid
  port [:FpPipeline, :io_to_int_bits_uop_rob_idx] => :_FpPipeline_io_to_int_bits_uop_rob_idx
  port [:FpPipeline, :io_to_int_bits_uop_pdst] => :_FpPipeline_io_to_int_bits_uop_pdst
  port [:FpPipeline, :io_to_int_bits_uop_is_amo] => :_FpPipeline_io_to_int_bits_uop_is_amo
  port [:FpPipeline, :io_to_int_bits_uop_uses_stq] => :_FpPipeline_io_to_int_bits_uop_uses_stq
  port [:FpPipeline, :io_to_int_bits_uop_dst_rtype] => :_FpPipeline_io_to_int_bits_uop_dst_rtype
  port [:FpPipeline, :io_to_int_bits_data] => :_FpPipeline_io_to_int_bits_data
  port [:FpPipeline, :io_to_int_bits_predicated] => :_FpPipeline_io_to_int_bits_predicated
  port [:FpPipeline, :io_wakeups_0_valid] => :_FpPipeline_io_wakeups_0_valid
  port [:FpPipeline, :io_wakeups_0_bits_uop_rob_idx] => :_FpPipeline_io_wakeups_0_bits_uop_rob_idx
  port [:FpPipeline, :io_wakeups_0_bits_uop_pdst] => :_FpPipeline_io_wakeups_0_bits_uop_pdst
  port [:FpPipeline, :io_wakeups_0_bits_uop_dst_rtype] => :_FpPipeline_io_wakeups_0_bits_uop_dst_rtype
  port [:FpPipeline, :io_wakeups_0_bits_uop_fp_val] => :_FpPipeline_io_wakeups_0_bits_uop_fp_val
  port [:FpPipeline, :io_wakeups_0_bits_predicated] => :_FpPipeline_io_wakeups_0_bits_predicated
  port [:FpPipeline, :io_wakeups_0_bits_fflags_valid] => :_FpPipeline_io_wakeups_0_bits_fflags_valid
  port [:FpPipeline, :io_wakeups_0_bits_fflags_bits_uop_rob_idx] => :_FpPipeline_io_wakeups_0_bits_fflags_bits_uop_rob_idx
  port [:FpPipeline, :io_wakeups_0_bits_fflags_bits_flags] => :_FpPipeline_io_wakeups_0_bits_fflags_bits_flags
  port [:FpPipeline, :io_wakeups_1_valid] => :_FpPipeline_io_wakeups_1_valid
  port [:FpPipeline, :io_wakeups_1_bits_uop_rob_idx] => :_FpPipeline_io_wakeups_1_bits_uop_rob_idx
  port [:FpPipeline, :io_wakeups_1_bits_uop_pdst] => :_FpPipeline_io_wakeups_1_bits_uop_pdst
  port [:FpPipeline, :io_wakeups_1_bits_uop_dst_rtype] => :_FpPipeline_io_wakeups_1_bits_uop_dst_rtype
  port [:FpPipeline, :io_wakeups_1_bits_uop_fp_val] => :_FpPipeline_io_wakeups_1_bits_uop_fp_val
  port [:FpPipeline, :io_wakeups_1_bits_fflags_valid] => :_FpPipeline_io_wakeups_1_bits_fflags_valid
  port [:FpPipeline, :io_wakeups_1_bits_fflags_bits_uop_rob_idx] => :_FpPipeline_io_wakeups_1_bits_fflags_bits_uop_rob_idx
  port [:FpPipeline, :io_wakeups_1_bits_fflags_bits_flags] => :_FpPipeline_io_wakeups_1_bits_fflags_bits_flags

  instance :decode_units_0, DecodeUnit
  port :io_ifu_fetchpacket_bits_uops_0_bits_inst => [:decode_units_0, :io_enq_uop_inst]
  port :io_ifu_fetchpacket_bits_uops_0_bits_debug_inst => [:decode_units_0, :io_enq_uop_debug_inst]
  port :io_ifu_fetchpacket_bits_uops_0_bits_is_rvc => [:decode_units_0, :io_enq_uop_is_rvc]
  port :io_ifu_fetchpacket_bits_uops_0_bits_debug_pc => [:decode_units_0, :io_enq_uop_debug_pc]
  port :io_ifu_fetchpacket_bits_uops_0_bits_is_sfb => [:decode_units_0, :io_enq_uop_is_sfb]
  port :io_ifu_fetchpacket_bits_uops_0_bits_ftq_idx => [:decode_units_0, :io_enq_uop_ftq_idx]
  port :io_ifu_fetchpacket_bits_uops_0_bits_edge_inst => [:decode_units_0, :io_enq_uop_edge_inst]
  port :io_ifu_fetchpacket_bits_uops_0_bits_pc_lob => [:decode_units_0, :io_enq_uop_pc_lob]
  port :io_ifu_fetchpacket_bits_uops_0_bits_taken => [:decode_units_0, :io_enq_uop_taken]
  port :io_ifu_fetchpacket_bits_uops_0_bits_xcpt_pf_if => [:decode_units_0, :io_enq_uop_xcpt_pf_if]
  port :io_ifu_fetchpacket_bits_uops_0_bits_xcpt_ae_if => [:decode_units_0, :io_enq_uop_xcpt_ae_if]
  port :io_ifu_fetchpacket_bits_uops_0_bits_bp_debug_if => [:decode_units_0, :io_enq_uop_bp_debug_if]
  port :io_ifu_fetchpacket_bits_uops_0_bits_bp_xcpt_if => [:decode_units_0, :io_enq_uop_bp_xcpt_if]
  port :io_ifu_fetchpacket_bits_uops_0_bits_debug_fsrc => [:decode_units_0, :io_enq_uop_debug_fsrc]
  port [:decode_units_0, :io_deq_uop_uopc] => :_decode_units_0_io_deq_uop_uopc
  port [:decode_units_0, :io_deq_uop_inst] => :_decode_units_0_io_deq_uop_inst
  port [:decode_units_0, :io_deq_uop_debug_inst] => :_decode_units_0_io_deq_uop_debug_inst
  port [:decode_units_0, :io_deq_uop_is_rvc] => :_decode_units_0_io_deq_uop_is_rvc
  port [:decode_units_0, :io_deq_uop_debug_pc] => :_decode_units_0_io_deq_uop_debug_pc
  port [:decode_units_0, :io_deq_uop_iq_type] => :_decode_units_0_io_deq_uop_iq_type
  port [:decode_units_0, :io_deq_uop_fu_code] => :_decode_units_0_io_deq_uop_fu_code
  port [:decode_units_0, :io_deq_uop_is_br] => :_decode_units_0_io_deq_uop_is_br
  port [:decode_units_0, :io_deq_uop_is_jalr] => :_decode_units_0_io_deq_uop_is_jalr
  port [:decode_units_0, :io_deq_uop_is_jal] => :_decode_units_0_io_deq_uop_is_jal
  port [:decode_units_0, :io_deq_uop_is_sfb] => :_decode_units_0_io_deq_uop_is_sfb
  port [:decode_units_0, :io_deq_uop_ftq_idx] => :_decode_units_0_io_deq_uop_ftq_idx
  port [:decode_units_0, :io_deq_uop_edge_inst] => :_decode_units_0_io_deq_uop_edge_inst
  port [:decode_units_0, :io_deq_uop_pc_lob] => :_decode_units_0_io_deq_uop_pc_lob
  port [:decode_units_0, :io_deq_uop_taken] => :_decode_units_0_io_deq_uop_taken
  port [:decode_units_0, :io_deq_uop_imm_packed] => :_decode_units_0_io_deq_uop_imm_packed
  port [:decode_units_0, :io_deq_uop_exception] => :_decode_units_0_io_deq_uop_exception
  port [:decode_units_0, :io_deq_uop_exc_cause] => :_decode_units_0_io_deq_uop_exc_cause
  port [:decode_units_0, :io_deq_uop_bypassable] => :_decode_units_0_io_deq_uop_bypassable
  port [:decode_units_0, :io_deq_uop_mem_cmd] => :_decode_units_0_io_deq_uop_mem_cmd
  port [:decode_units_0, :io_deq_uop_mem_size] => :_decode_units_0_io_deq_uop_mem_size
  port [:decode_units_0, :io_deq_uop_mem_signed] => :_decode_units_0_io_deq_uop_mem_signed
  port [:decode_units_0, :io_deq_uop_is_fence] => :_decode_units_0_io_deq_uop_is_fence
  port [:decode_units_0, :io_deq_uop_is_fencei] => :_decode_units_0_io_deq_uop_is_fencei
  port [:decode_units_0, :io_deq_uop_is_amo] => :_decode_units_0_io_deq_uop_is_amo
  port [:decode_units_0, :io_deq_uop_uses_ldq] => :_decode_units_0_io_deq_uop_uses_ldq
  port [:decode_units_0, :io_deq_uop_uses_stq] => :_decode_units_0_io_deq_uop_uses_stq
  port [:decode_units_0, :io_deq_uop_is_sys_pc2epc] => :_decode_units_0_io_deq_uop_is_sys_pc2epc
  port [:decode_units_0, :io_deq_uop_is_unique] => :_decode_units_0_io_deq_uop_is_unique
  port [:decode_units_0, :io_deq_uop_flush_on_commit] => :_decode_units_0_io_deq_uop_flush_on_commit
  port [:decode_units_0, :io_deq_uop_ldst] => :_decode_units_0_io_deq_uop_ldst
  port [:decode_units_0, :io_deq_uop_lrs1] => :_decode_units_0_io_deq_uop_lrs1
  port [:decode_units_0, :io_deq_uop_lrs2] => :_decode_units_0_io_deq_uop_lrs2
  port [:decode_units_0, :io_deq_uop_lrs3] => :_decode_units_0_io_deq_uop_lrs3
  port [:decode_units_0, :io_deq_uop_ldst_val] => :_decode_units_0_io_deq_uop_ldst_val
  port [:decode_units_0, :io_deq_uop_dst_rtype] => :_decode_units_0_io_deq_uop_dst_rtype
  port [:decode_units_0, :io_deq_uop_lrs1_rtype] => :_decode_units_0_io_deq_uop_lrs1_rtype
  port [:decode_units_0, :io_deq_uop_lrs2_rtype] => :_decode_units_0_io_deq_uop_lrs2_rtype
  port [:decode_units_0, :io_deq_uop_frs3_en] => :_decode_units_0_io_deq_uop_frs3_en
  port [:decode_units_0, :io_deq_uop_fp_val] => :_decode_units_0_io_deq_uop_fp_val
  port [:decode_units_0, :io_deq_uop_fp_single] => :_decode_units_0_io_deq_uop_fp_single
  port [:decode_units_0, :io_deq_uop_xcpt_pf_if] => :_decode_units_0_io_deq_uop_xcpt_pf_if
  port [:decode_units_0, :io_deq_uop_xcpt_ae_if] => :_decode_units_0_io_deq_uop_xcpt_ae_if
  port [:decode_units_0, :io_deq_uop_bp_debug_if] => :_decode_units_0_io_deq_uop_bp_debug_if
  port [:decode_units_0, :io_deq_uop_bp_xcpt_if] => :_decode_units_0_io_deq_uop_bp_xcpt_if
  port [:decode_units_0, :io_deq_uop_debug_fsrc] => :_decode_units_0_io_deq_uop_debug_fsrc
  port [:decode_units_0, :io_csr_decode_inst] => :_decode_units_0_io_csr_decode_inst
  port :_csr_io_decode_0_fp_illegal => [:decode_units_0, :io_csr_decode_fp_illegal]
  port :_csr_io_decode_0_read_illegal => [:decode_units_0, :io_csr_decode_read_illegal]
  port :_csr_io_decode_0_write_illegal => [:decode_units_0, :io_csr_decode_write_illegal]
  port :_csr_io_decode_0_write_flush => [:decode_units_0, :io_csr_decode_write_flush]
  port :_csr_io_decode_0_system_illegal => [:decode_units_0, :io_csr_decode_system_illegal]
  port :_csr_io_interrupt => [:decode_units_0, :io_interrupt]
  port :_csr_io_interrupt_cause => [:decode_units_0, :io_interrupt_cause]

  instance :dec_brmask_logic, BranchMaskGenerationLogic
  port :clock => [:dec_brmask_logic, :clock]
  port :reset => [:dec_brmask_logic, :reset]
  port :dec_brmask_logic_io_is_branch_0 => [:dec_brmask_logic, :io_is_branch_0]
  port :dec_brmask_logic_io_will_fire_0 => [:dec_brmask_logic, :io_will_fire_0]
  port [:dec_brmask_logic, :io_br_tag_0] => :_dec_brmask_logic_io_br_tag_0
  port [:dec_brmask_logic, :io_br_mask_0] => :_dec_brmask_logic_io_br_mask_0
  port [:dec_brmask_logic, :io_is_full_0] => :_dec_brmask_logic_io_is_full_0
  port :b1_resolve_mask => [:dec_brmask_logic, :io_brupdate_b1_resolve_mask]
  port :b2_uop_br_mask => [:dec_brmask_logic, :io_brupdate_b2_uop_br_mask]
  port :b2_mispredict => [:dec_brmask_logic, :io_brupdate_b2_mispredict]
  port :dec_brmask_logic_io_flush_pipeline_REG => [:dec_brmask_logic, :io_flush_pipeline]

  instance :rename_stage, RenameStage
  port :clock => [:rename_stage, :clock]
  port :reset => [:rename_stage, :reset]
  port [:rename_stage, :io_ren_stalls_0] => :_rename_stage_io_ren_stalls_0
  port :rename_stage_io_kill => [:rename_stage, :io_kill]
  port :dec_ready => [:rename_stage, :io_dec_fire_0]
  port :_decode_units_0_io_deq_uop_uopc => [:rename_stage, :io_dec_uops_0_uopc]
  port :_decode_units_0_io_deq_uop_inst => [:rename_stage, :io_dec_uops_0_inst]
  port :_decode_units_0_io_deq_uop_debug_inst => [:rename_stage, :io_dec_uops_0_debug_inst]
  port :_decode_units_0_io_deq_uop_is_rvc => [:rename_stage, :io_dec_uops_0_is_rvc]
  port :_decode_units_0_io_deq_uop_debug_pc => [:rename_stage, :io_dec_uops_0_debug_pc]
  port :_decode_units_0_io_deq_uop_iq_type => [:rename_stage, :io_dec_uops_0_iq_type]
  port :_decode_units_0_io_deq_uop_fu_code => [:rename_stage, :io_dec_uops_0_fu_code]
  port :_decode_units_0_io_deq_uop_is_br => [:rename_stage, :io_dec_uops_0_is_br]
  port :_decode_units_0_io_deq_uop_is_jalr => [:rename_stage, :io_dec_uops_0_is_jalr]
  port :_decode_units_0_io_deq_uop_is_jal => [:rename_stage, :io_dec_uops_0_is_jal]
  port :_decode_units_0_io_deq_uop_is_sfb => [:rename_stage, :io_dec_uops_0_is_sfb]
  port :_dec_brmask_logic_io_br_mask_0 => [:rename_stage, :io_dec_uops_0_br_mask]
  port :_dec_brmask_logic_io_br_tag_0 => [:rename_stage, :io_dec_uops_0_br_tag]
  port :_decode_units_0_io_deq_uop_ftq_idx => [:rename_stage, :io_dec_uops_0_ftq_idx]
  port :_decode_units_0_io_deq_uop_edge_inst => [:rename_stage, :io_dec_uops_0_edge_inst]
  port :_decode_units_0_io_deq_uop_pc_lob => [:rename_stage, :io_dec_uops_0_pc_lob]
  port :_decode_units_0_io_deq_uop_taken => [:rename_stage, :io_dec_uops_0_taken]
  port :_decode_units_0_io_deq_uop_imm_packed => [:rename_stage, :io_dec_uops_0_imm_packed]
  port :_decode_units_0_io_deq_uop_exception => [:rename_stage, :io_dec_uops_0_exception]
  port :_decode_units_0_io_deq_uop_exc_cause => [:rename_stage, :io_dec_uops_0_exc_cause]
  port :_decode_units_0_io_deq_uop_bypassable => [:rename_stage, :io_dec_uops_0_bypassable]
  port :_decode_units_0_io_deq_uop_mem_cmd => [:rename_stage, :io_dec_uops_0_mem_cmd]
  port :_decode_units_0_io_deq_uop_mem_size => [:rename_stage, :io_dec_uops_0_mem_size]
  port :_decode_units_0_io_deq_uop_mem_signed => [:rename_stage, :io_dec_uops_0_mem_signed]
  port :_decode_units_0_io_deq_uop_is_fence => [:rename_stage, :io_dec_uops_0_is_fence]
  port :_decode_units_0_io_deq_uop_is_fencei => [:rename_stage, :io_dec_uops_0_is_fencei]
  port :_decode_units_0_io_deq_uop_is_amo => [:rename_stage, :io_dec_uops_0_is_amo]
  port :_decode_units_0_io_deq_uop_uses_ldq => [:rename_stage, :io_dec_uops_0_uses_ldq]
  port :_decode_units_0_io_deq_uop_uses_stq => [:rename_stage, :io_dec_uops_0_uses_stq]
  port :_decode_units_0_io_deq_uop_is_sys_pc2epc => [:rename_stage, :io_dec_uops_0_is_sys_pc2epc]
  port :_decode_units_0_io_deq_uop_is_unique => [:rename_stage, :io_dec_uops_0_is_unique]
  port :_decode_units_0_io_deq_uop_flush_on_commit => [:rename_stage, :io_dec_uops_0_flush_on_commit]
  port :_decode_units_0_io_deq_uop_ldst => [:rename_stage, :io_dec_uops_0_ldst]
  port :_decode_units_0_io_deq_uop_lrs1 => [:rename_stage, :io_dec_uops_0_lrs1]
  port :_decode_units_0_io_deq_uop_lrs2 => [:rename_stage, :io_dec_uops_0_lrs2]
  port :_decode_units_0_io_deq_uop_lrs3 => [:rename_stage, :io_dec_uops_0_lrs3]
  port :_decode_units_0_io_deq_uop_ldst_val => [:rename_stage, :io_dec_uops_0_ldst_val]
  port :_decode_units_0_io_deq_uop_dst_rtype => [:rename_stage, :io_dec_uops_0_dst_rtype]
  port :_decode_units_0_io_deq_uop_lrs1_rtype => [:rename_stage, :io_dec_uops_0_lrs1_rtype]
  port :_decode_units_0_io_deq_uop_lrs2_rtype => [:rename_stage, :io_dec_uops_0_lrs2_rtype]
  port :_decode_units_0_io_deq_uop_frs3_en => [:rename_stage, :io_dec_uops_0_frs3_en]
  port :_decode_units_0_io_deq_uop_fp_val => [:rename_stage, :io_dec_uops_0_fp_val]
  port :_decode_units_0_io_deq_uop_fp_single => [:rename_stage, :io_dec_uops_0_fp_single]
  port :_decode_units_0_io_deq_uop_xcpt_pf_if => [:rename_stage, :io_dec_uops_0_xcpt_pf_if]
  port :_decode_units_0_io_deq_uop_xcpt_ae_if => [:rename_stage, :io_dec_uops_0_xcpt_ae_if]
  port :_decode_units_0_io_deq_uop_bp_debug_if => [:rename_stage, :io_dec_uops_0_bp_debug_if]
  port :_decode_units_0_io_deq_uop_bp_xcpt_if => [:rename_stage, :io_dec_uops_0_bp_xcpt_if]
  port :_decode_units_0_io_deq_uop_debug_fsrc => [:rename_stage, :io_dec_uops_0_debug_fsrc]
  port [:rename_stage, :io_ren2_mask_0] => :_rename_stage_io_ren2_mask_0
  port [:rename_stage, :io_ren2_uops_0_uopc] => :_rename_stage_io_ren2_uops_0_uopc
  port [:rename_stage, :io_ren2_uops_0_inst] => :_rename_stage_io_ren2_uops_0_inst
  port [:rename_stage, :io_ren2_uops_0_debug_inst] => :_rename_stage_io_ren2_uops_0_debug_inst
  port [:rename_stage, :io_ren2_uops_0_is_rvc] => :_rename_stage_io_ren2_uops_0_is_rvc
  port [:rename_stage, :io_ren2_uops_0_debug_pc] => :_rename_stage_io_ren2_uops_0_debug_pc
  port [:rename_stage, :io_ren2_uops_0_iq_type] => :_rename_stage_io_ren2_uops_0_iq_type
  port [:rename_stage, :io_ren2_uops_0_fu_code] => :_rename_stage_io_ren2_uops_0_fu_code
  port [:rename_stage, :io_ren2_uops_0_ctrl_br_type] => :io_lsu_dis_uops_0_bits_ctrl_br_type
  port [:rename_stage, :io_ren2_uops_0_ctrl_op1_sel] => :io_lsu_dis_uops_0_bits_ctrl_op1_sel
  port [:rename_stage, :io_ren2_uops_0_ctrl_op2_sel] => :io_lsu_dis_uops_0_bits_ctrl_op2_sel
  port [:rename_stage, :io_ren2_uops_0_ctrl_imm_sel] => :io_lsu_dis_uops_0_bits_ctrl_imm_sel
  port [:rename_stage, :io_ren2_uops_0_ctrl_op_fcn] => :io_lsu_dis_uops_0_bits_ctrl_op_fcn
  port [:rename_stage, :io_ren2_uops_0_ctrl_fcn_dw] => :io_lsu_dis_uops_0_bits_ctrl_fcn_dw
  port [:rename_stage, :io_ren2_uops_0_ctrl_csr_cmd] => :io_lsu_dis_uops_0_bits_ctrl_csr_cmd
  port [:rename_stage, :io_ren2_uops_0_ctrl_is_load] => :io_lsu_dis_uops_0_bits_ctrl_is_load
  port [:rename_stage, :io_ren2_uops_0_ctrl_is_sta] => :io_lsu_dis_uops_0_bits_ctrl_is_sta
  port [:rename_stage, :io_ren2_uops_0_ctrl_is_std] => :io_lsu_dis_uops_0_bits_ctrl_is_std
  port [:rename_stage, :io_ren2_uops_0_iw_state] => :io_lsu_dis_uops_0_bits_iw_state
  port [:rename_stage, :io_ren2_uops_0_iw_p1_poisoned] => :io_lsu_dis_uops_0_bits_iw_p1_poisoned
  port [:rename_stage, :io_ren2_uops_0_iw_p2_poisoned] => :io_lsu_dis_uops_0_bits_iw_p2_poisoned
  port [:rename_stage, :io_ren2_uops_0_is_br] => :_rename_stage_io_ren2_uops_0_is_br
  port [:rename_stage, :io_ren2_uops_0_is_jalr] => :_rename_stage_io_ren2_uops_0_is_jalr
  port [:rename_stage, :io_ren2_uops_0_is_jal] => :_rename_stage_io_ren2_uops_0_is_jal
  port [:rename_stage, :io_ren2_uops_0_is_sfb] => :_rename_stage_io_ren2_uops_0_is_sfb
  port [:rename_stage, :io_ren2_uops_0_br_mask] => :_rename_stage_io_ren2_uops_0_br_mask
  port [:rename_stage, :io_ren2_uops_0_br_tag] => :_rename_stage_io_ren2_uops_0_br_tag
  port [:rename_stage, :io_ren2_uops_0_ftq_idx] => :_rename_stage_io_ren2_uops_0_ftq_idx
  port [:rename_stage, :io_ren2_uops_0_edge_inst] => :_rename_stage_io_ren2_uops_0_edge_inst
  port [:rename_stage, :io_ren2_uops_0_pc_lob] => :_rename_stage_io_ren2_uops_0_pc_lob
  port [:rename_stage, :io_ren2_uops_0_taken] => :_rename_stage_io_ren2_uops_0_taken
  port [:rename_stage, :io_ren2_uops_0_imm_packed] => :_rename_stage_io_ren2_uops_0_imm_packed
  port [:rename_stage, :io_ren2_uops_0_csr_addr] => :_rename_stage_io_ren2_uops_0_csr_addr
  port [:rename_stage, :io_ren2_uops_0_rxq_idx] => :_rename_stage_io_ren2_uops_0_rxq_idx
  port [:rename_stage, :io_ren2_uops_0_pdst] => :_rename_stage_io_ren2_uops_0_pdst
  port [:rename_stage, :io_ren2_uops_0_prs1] => :_rename_stage_io_ren2_uops_0_prs1
  port [:rename_stage, :io_ren2_uops_0_prs2] => :_rename_stage_io_ren2_uops_0_prs2
  port [:rename_stage, :io_ren2_uops_0_prs1_busy] => :_rename_stage_io_ren2_uops_0_prs1_busy
  port [:rename_stage, :io_ren2_uops_0_prs2_busy] => :_rename_stage_io_ren2_uops_0_prs2_busy
  port [:rename_stage, :io_ren2_uops_0_stale_pdst] => :_rename_stage_io_ren2_uops_0_stale_pdst
  port [:rename_stage, :io_ren2_uops_0_exception] => :_rename_stage_io_ren2_uops_0_exception
  port [:rename_stage, :io_ren2_uops_0_exc_cause] => :_rename_stage_io_ren2_uops_0_exc_cause
  port [:rename_stage, :io_ren2_uops_0_bypassable] => :_rename_stage_io_ren2_uops_0_bypassable
  port [:rename_stage, :io_ren2_uops_0_mem_cmd] => :_rename_stage_io_ren2_uops_0_mem_cmd
  port [:rename_stage, :io_ren2_uops_0_mem_size] => :_rename_stage_io_ren2_uops_0_mem_size
  port [:rename_stage, :io_ren2_uops_0_mem_signed] => :_rename_stage_io_ren2_uops_0_mem_signed
  port [:rename_stage, :io_ren2_uops_0_is_fence] => :_rename_stage_io_ren2_uops_0_is_fence
  port [:rename_stage, :io_ren2_uops_0_is_fencei] => :_rename_stage_io_ren2_uops_0_is_fencei
  port [:rename_stage, :io_ren2_uops_0_is_amo] => :_rename_stage_io_ren2_uops_0_is_amo
  port [:rename_stage, :io_ren2_uops_0_uses_ldq] => :_rename_stage_io_ren2_uops_0_uses_ldq
  port [:rename_stage, :io_ren2_uops_0_uses_stq] => :_rename_stage_io_ren2_uops_0_uses_stq
  port [:rename_stage, :io_ren2_uops_0_is_sys_pc2epc] => :_rename_stage_io_ren2_uops_0_is_sys_pc2epc
  port [:rename_stage, :io_ren2_uops_0_is_unique] => :_rename_stage_io_ren2_uops_0_is_unique
  port [:rename_stage, :io_ren2_uops_0_flush_on_commit] => :_rename_stage_io_ren2_uops_0_flush_on_commit
  port [:rename_stage, :io_ren2_uops_0_ldst_is_rs1] => :_rename_stage_io_ren2_uops_0_ldst_is_rs1
  port [:rename_stage, :io_ren2_uops_0_ldst] => :_rename_stage_io_ren2_uops_0_ldst
  port [:rename_stage, :io_ren2_uops_0_lrs1] => :_rename_stage_io_ren2_uops_0_lrs1
  port [:rename_stage, :io_ren2_uops_0_lrs2] => :_rename_stage_io_ren2_uops_0_lrs2
  port [:rename_stage, :io_ren2_uops_0_lrs3] => :_rename_stage_io_ren2_uops_0_lrs3
  port [:rename_stage, :io_ren2_uops_0_ldst_val] => :_rename_stage_io_ren2_uops_0_ldst_val
  port [:rename_stage, :io_ren2_uops_0_dst_rtype] => :_rename_stage_io_ren2_uops_0_dst_rtype
  port [:rename_stage, :io_ren2_uops_0_lrs1_rtype] => :_rename_stage_io_ren2_uops_0_lrs1_rtype
  port [:rename_stage, :io_ren2_uops_0_lrs2_rtype] => :_rename_stage_io_ren2_uops_0_lrs2_rtype
  port [:rename_stage, :io_ren2_uops_0_frs3_en] => :_rename_stage_io_ren2_uops_0_frs3_en
  port [:rename_stage, :io_ren2_uops_0_fp_val] => :_rename_stage_io_ren2_uops_0_fp_val
  port [:rename_stage, :io_ren2_uops_0_fp_single] => :_rename_stage_io_ren2_uops_0_fp_single
  port [:rename_stage, :io_ren2_uops_0_xcpt_pf_if] => :_rename_stage_io_ren2_uops_0_xcpt_pf_if
  port [:rename_stage, :io_ren2_uops_0_xcpt_ae_if] => :_rename_stage_io_ren2_uops_0_xcpt_ae_if
  port [:rename_stage, :io_ren2_uops_0_xcpt_ma_if] => :_rename_stage_io_ren2_uops_0_xcpt_ma_if
  port [:rename_stage, :io_ren2_uops_0_bp_debug_if] => :_rename_stage_io_ren2_uops_0_bp_debug_if
  port [:rename_stage, :io_ren2_uops_0_bp_xcpt_if] => :_rename_stage_io_ren2_uops_0_bp_xcpt_if
  port [:rename_stage, :io_ren2_uops_0_debug_fsrc] => :_rename_stage_io_ren2_uops_0_debug_fsrc
  port [:rename_stage, :io_ren2_uops_0_debug_tsrc] => :_rename_stage_io_ren2_uops_0_debug_tsrc
  port :b1_resolve_mask => [:rename_stage, :io_brupdate_b1_resolve_mask]
  port :b2_uop_br_tag => [:rename_stage, :io_brupdate_b2_uop_br_tag]
  port :b2_mispredict => [:rename_stage, :io_brupdate_b2_mispredict]
  port :dis_fire_0 => [:rename_stage, :io_dis_fire_0]
  port :rename_stage_io_dis_ready => [:rename_stage, :io_dis_ready]
  port :rename_stage_io_wakeups_0_valid => [:rename_stage, :io_wakeups_0_valid]
  port :_ll_wbarb_io_out_bits_uop_pdst => [:rename_stage, :io_wakeups_0_bits_uop_pdst]
  port :_ll_wbarb_io_out_bits_uop_dst_rtype => [:rename_stage, :io_wakeups_0_bits_uop_dst_rtype]
  port :fast_wakeup_valid => [:rename_stage, :io_wakeups_1_valid]
  port :_int_issue_unit_io_iss_uops_0_pdst => [:rename_stage, :io_wakeups_1_bits_uop_pdst]
  port :_int_issue_unit_io_iss_uops_0_dst_rtype => [:rename_stage, :io_wakeups_1_bits_uop_dst_rtype]
  port :slow_wakeup_valid => [:rename_stage, :io_wakeups_2_valid]
  port :_alu_exe_unit_io_iresp_bits_uop_pdst => [:rename_stage, :io_wakeups_2_bits_uop_pdst]
  port :_alu_exe_unit_io_iresp_bits_uop_dst_rtype => [:rename_stage, :io_wakeups_2_bits_uop_dst_rtype]
  port :_rob_io_commit_valids_0 => [:rename_stage, :io_com_valids_0]
  port :_rob_io_commit_uops_0_pdst => [:rename_stage, :io_com_uops_0_pdst]
  port :_rob_io_commit_uops_0_stale_pdst => [:rename_stage, :io_com_uops_0_stale_pdst]
  port :_rob_io_commit_uops_0_ldst => [:rename_stage, :io_com_uops_0_ldst]
  port :_rob_io_commit_uops_0_ldst_val => [:rename_stage, :io_com_uops_0_ldst_val]
  port :_rob_io_commit_uops_0_dst_rtype => [:rename_stage, :io_com_uops_0_dst_rtype]
  port :_rob_io_commit_rbk_valids_0 => [:rename_stage, :io_rbk_valids_0]
  port :_rob_io_commit_rollback => [:rename_stage, :io_rollback]
  port :_rob_io_empty => [:rename_stage, :io_debug_rob_empty]

  instance :fp_rename_stage, RenameStage1
  port :clock => [:fp_rename_stage, :clock]
  port :reset => [:fp_rename_stage, :reset]
  port [:fp_rename_stage, :io_ren_stalls_0] => :_fp_rename_stage_io_ren_stalls_0
  port :rename_stage_io_kill => [:fp_rename_stage, :io_kill]
  port :_decode_units_0_io_deq_uop_is_br => [:fp_rename_stage, :io_dec_uops_0_is_br]
  port :_decode_units_0_io_deq_uop_is_jalr => [:fp_rename_stage, :io_dec_uops_0_is_jalr]
  port :_decode_units_0_io_deq_uop_is_sfb => [:fp_rename_stage, :io_dec_uops_0_is_sfb]
  port :_dec_brmask_logic_io_br_tag_0 => [:fp_rename_stage, :io_dec_uops_0_br_tag]
  port :_decode_units_0_io_deq_uop_ldst => [:fp_rename_stage, :io_dec_uops_0_ldst]
  port :_decode_units_0_io_deq_uop_lrs1 => [:fp_rename_stage, :io_dec_uops_0_lrs1]
  port :_decode_units_0_io_deq_uop_lrs2 => [:fp_rename_stage, :io_dec_uops_0_lrs2]
  port :_decode_units_0_io_deq_uop_lrs3 => [:fp_rename_stage, :io_dec_uops_0_lrs3]
  port :_decode_units_0_io_deq_uop_ldst_val => [:fp_rename_stage, :io_dec_uops_0_ldst_val]
  port :_decode_units_0_io_deq_uop_dst_rtype => [:fp_rename_stage, :io_dec_uops_0_dst_rtype]
  port :_decode_units_0_io_deq_uop_lrs1_rtype => [:fp_rename_stage, :io_dec_uops_0_lrs1_rtype]
  port :_decode_units_0_io_deq_uop_lrs2_rtype => [:fp_rename_stage, :io_dec_uops_0_lrs2_rtype]
  port :_decode_units_0_io_deq_uop_frs3_en => [:fp_rename_stage, :io_dec_uops_0_frs3_en]
  port [:fp_rename_stage, :io_ren2_uops_0_pdst] => :_fp_rename_stage_io_ren2_uops_0_pdst
  port [:fp_rename_stage, :io_ren2_uops_0_prs1] => :_fp_rename_stage_io_ren2_uops_0_prs1
  port [:fp_rename_stage, :io_ren2_uops_0_prs2] => :_fp_rename_stage_io_ren2_uops_0_prs2
  port [:fp_rename_stage, :io_ren2_uops_0_prs3] => :_fp_rename_stage_io_ren2_uops_0_prs3
  port [:fp_rename_stage, :io_ren2_uops_0_prs1_busy] => :_fp_rename_stage_io_ren2_uops_0_prs1_busy
  port [:fp_rename_stage, :io_ren2_uops_0_prs2_busy] => :_fp_rename_stage_io_ren2_uops_0_prs2_busy
  port [:fp_rename_stage, :io_ren2_uops_0_prs3_busy] => :_fp_rename_stage_io_ren2_uops_0_prs3_busy
  port [:fp_rename_stage, :io_ren2_uops_0_stale_pdst] => :_fp_rename_stage_io_ren2_uops_0_stale_pdst
  port :b2_uop_br_tag => [:fp_rename_stage, :io_brupdate_b2_uop_br_tag]
  port :b2_mispredict => [:fp_rename_stage, :io_brupdate_b2_mispredict]
  port :dis_fire_0 => [:fp_rename_stage, :io_dis_fire_0]
  port :fp_rename_stage_io_dis_ready => [:fp_rename_stage, :io_dis_ready]
  port :_FpPipeline_io_wakeups_0_valid => [:fp_rename_stage, :io_wakeups_0_valid]
  port :_FpPipeline_io_wakeups_0_bits_uop_pdst => [:fp_rename_stage, :io_wakeups_0_bits_uop_pdst]
  port :_FpPipeline_io_wakeups_0_bits_uop_dst_rtype => [:fp_rename_stage, :io_wakeups_0_bits_uop_dst_rtype]
  port :_FpPipeline_io_wakeups_1_valid => [:fp_rename_stage, :io_wakeups_1_valid]
  port :_FpPipeline_io_wakeups_1_bits_uop_pdst => [:fp_rename_stage, :io_wakeups_1_bits_uop_pdst]
  port :_FpPipeline_io_wakeups_1_bits_uop_dst_rtype => [:fp_rename_stage, :io_wakeups_1_bits_uop_dst_rtype]
  port :_rob_io_commit_valids_0 => [:fp_rename_stage, :io_com_valids_0]
  port :_rob_io_commit_uops_0_pdst => [:fp_rename_stage, :io_com_uops_0_pdst]
  port :_rob_io_commit_uops_0_stale_pdst => [:fp_rename_stage, :io_com_uops_0_stale_pdst]
  port :_rob_io_commit_uops_0_ldst => [:fp_rename_stage, :io_com_uops_0_ldst]
  port :_rob_io_commit_uops_0_ldst_val => [:fp_rename_stage, :io_com_uops_0_ldst_val]
  port :_rob_io_commit_uops_0_dst_rtype => [:fp_rename_stage, :io_com_uops_0_dst_rtype]
  port :_rob_io_commit_rbk_valids_0 => [:fp_rename_stage, :io_rbk_valids_0]
  port :_rob_io_commit_rollback => [:fp_rename_stage, :io_rollback]
  port :_rob_io_empty => [:fp_rename_stage, :io_debug_rob_empty]

  instance :mem_issue_unit, IssueUnitCollapsing1
  port :clock => [:mem_issue_unit, :clock]
  port :reset => [:mem_issue_unit, :reset]
  port [:mem_issue_unit, :io_dis_uops_0_ready] => :_mem_issue_unit_io_dis_uops_0_ready
  port :_dispatcher_io_dis_uops_0_0_valid => [:mem_issue_unit, :io_dis_uops_0_valid]
  port :_dispatcher_io_dis_uops_0_0_bits_uopc => [:mem_issue_unit, :io_dis_uops_0_bits_uopc]
  port :_dispatcher_io_dis_uops_0_0_bits_inst => [:mem_issue_unit, :io_dis_uops_0_bits_inst]
  port :_dispatcher_io_dis_uops_0_0_bits_debug_inst => [:mem_issue_unit, :io_dis_uops_0_bits_debug_inst]
  port :_dispatcher_io_dis_uops_0_0_bits_is_rvc => [:mem_issue_unit, :io_dis_uops_0_bits_is_rvc]
  port :_dispatcher_io_dis_uops_0_0_bits_debug_pc => [:mem_issue_unit, :io_dis_uops_0_bits_debug_pc]
  port :_dispatcher_io_dis_uops_0_0_bits_iq_type => [:mem_issue_unit, :io_dis_uops_0_bits_iq_type]
  port :_dispatcher_io_dis_uops_0_0_bits_fu_code => [:mem_issue_unit, :io_dis_uops_0_bits_fu_code]
  port :_dispatcher_io_dis_uops_0_0_bits_is_br => [:mem_issue_unit, :io_dis_uops_0_bits_is_br]
  port :_dispatcher_io_dis_uops_0_0_bits_is_jalr => [:mem_issue_unit, :io_dis_uops_0_bits_is_jalr]
  port :_dispatcher_io_dis_uops_0_0_bits_is_jal => [:mem_issue_unit, :io_dis_uops_0_bits_is_jal]
  port :_dispatcher_io_dis_uops_0_0_bits_is_sfb => [:mem_issue_unit, :io_dis_uops_0_bits_is_sfb]
  port :_dispatcher_io_dis_uops_0_0_bits_br_mask => [:mem_issue_unit, :io_dis_uops_0_bits_br_mask]
  port :_dispatcher_io_dis_uops_0_0_bits_br_tag => [:mem_issue_unit, :io_dis_uops_0_bits_br_tag]
  port :_dispatcher_io_dis_uops_0_0_bits_ftq_idx => [:mem_issue_unit, :io_dis_uops_0_bits_ftq_idx]
  port :_dispatcher_io_dis_uops_0_0_bits_edge_inst => [:mem_issue_unit, :io_dis_uops_0_bits_edge_inst]
  port :_dispatcher_io_dis_uops_0_0_bits_pc_lob => [:mem_issue_unit, :io_dis_uops_0_bits_pc_lob]
  port :_dispatcher_io_dis_uops_0_0_bits_taken => [:mem_issue_unit, :io_dis_uops_0_bits_taken]
  port :_dispatcher_io_dis_uops_0_0_bits_imm_packed => [:mem_issue_unit, :io_dis_uops_0_bits_imm_packed]
  port :_dispatcher_io_dis_uops_0_0_bits_csr_addr => [:mem_issue_unit, :io_dis_uops_0_bits_csr_addr]
  port :_dispatcher_io_dis_uops_0_0_bits_rob_idx => [:mem_issue_unit, :io_dis_uops_0_bits_rob_idx]
  port :_dispatcher_io_dis_uops_0_0_bits_ldq_idx => [:mem_issue_unit, :io_dis_uops_0_bits_ldq_idx]
  port :_dispatcher_io_dis_uops_0_0_bits_stq_idx => [:mem_issue_unit, :io_dis_uops_0_bits_stq_idx]
  port :_dispatcher_io_dis_uops_0_0_bits_rxq_idx => [:mem_issue_unit, :io_dis_uops_0_bits_rxq_idx]
  port :_dispatcher_io_dis_uops_0_0_bits_pdst => [:mem_issue_unit, :io_dis_uops_0_bits_pdst]
  port :_dispatcher_io_dis_uops_0_0_bits_prs1 => [:mem_issue_unit, :io_dis_uops_0_bits_prs1]
  port :_dispatcher_io_dis_uops_0_0_bits_prs2 => [:mem_issue_unit, :io_dis_uops_0_bits_prs2]
  port :_dispatcher_io_dis_uops_0_0_bits_prs3 => [:mem_issue_unit, :io_dis_uops_0_bits_prs3]
  port :_dispatcher_io_dis_uops_0_0_bits_prs1_busy => [:mem_issue_unit, :io_dis_uops_0_bits_prs1_busy]
  port :_dispatcher_io_dis_uops_0_0_bits_prs2_busy => [:mem_issue_unit, :io_dis_uops_0_bits_prs2_busy]
  port :_dispatcher_io_dis_uops_0_0_bits_stale_pdst => [:mem_issue_unit, :io_dis_uops_0_bits_stale_pdst]
  port :_dispatcher_io_dis_uops_0_0_bits_exception => [:mem_issue_unit, :io_dis_uops_0_bits_exception]
  port :_dispatcher_io_dis_uops_0_0_bits_exc_cause => [:mem_issue_unit, :io_dis_uops_0_bits_exc_cause]
  port :_dispatcher_io_dis_uops_0_0_bits_bypassable => [:mem_issue_unit, :io_dis_uops_0_bits_bypassable]
  port :_dispatcher_io_dis_uops_0_0_bits_mem_cmd => [:mem_issue_unit, :io_dis_uops_0_bits_mem_cmd]
  port :_dispatcher_io_dis_uops_0_0_bits_mem_size => [:mem_issue_unit, :io_dis_uops_0_bits_mem_size]
  port :_dispatcher_io_dis_uops_0_0_bits_mem_signed => [:mem_issue_unit, :io_dis_uops_0_bits_mem_signed]
  port :_dispatcher_io_dis_uops_0_0_bits_is_fence => [:mem_issue_unit, :io_dis_uops_0_bits_is_fence]
  port :_dispatcher_io_dis_uops_0_0_bits_is_fencei => [:mem_issue_unit, :io_dis_uops_0_bits_is_fencei]
  port :_dispatcher_io_dis_uops_0_0_bits_is_amo => [:mem_issue_unit, :io_dis_uops_0_bits_is_amo]
  port :_dispatcher_io_dis_uops_0_0_bits_uses_ldq => [:mem_issue_unit, :io_dis_uops_0_bits_uses_ldq]
  port :_dispatcher_io_dis_uops_0_0_bits_uses_stq => [:mem_issue_unit, :io_dis_uops_0_bits_uses_stq]
  port :_dispatcher_io_dis_uops_0_0_bits_is_sys_pc2epc => [:mem_issue_unit, :io_dis_uops_0_bits_is_sys_pc2epc]
  port :_dispatcher_io_dis_uops_0_0_bits_is_unique => [:mem_issue_unit, :io_dis_uops_0_bits_is_unique]
  port :_dispatcher_io_dis_uops_0_0_bits_flush_on_commit => [:mem_issue_unit, :io_dis_uops_0_bits_flush_on_commit]
  port :_dispatcher_io_dis_uops_0_0_bits_ldst_is_rs1 => [:mem_issue_unit, :io_dis_uops_0_bits_ldst_is_rs1]
  port :_dispatcher_io_dis_uops_0_0_bits_ldst => [:mem_issue_unit, :io_dis_uops_0_bits_ldst]
  port :_dispatcher_io_dis_uops_0_0_bits_lrs1 => [:mem_issue_unit, :io_dis_uops_0_bits_lrs1]
  port :_dispatcher_io_dis_uops_0_0_bits_lrs2 => [:mem_issue_unit, :io_dis_uops_0_bits_lrs2]
  port :_dispatcher_io_dis_uops_0_0_bits_lrs3 => [:mem_issue_unit, :io_dis_uops_0_bits_lrs3]
  port :_dispatcher_io_dis_uops_0_0_bits_ldst_val => [:mem_issue_unit, :io_dis_uops_0_bits_ldst_val]
  port :_dispatcher_io_dis_uops_0_0_bits_dst_rtype => [:mem_issue_unit, :io_dis_uops_0_bits_dst_rtype]
  port :_dispatcher_io_dis_uops_0_0_bits_lrs1_rtype => [:mem_issue_unit, :io_dis_uops_0_bits_lrs1_rtype]
  port :_dispatcher_io_dis_uops_0_0_bits_lrs2_rtype => [:mem_issue_unit, :io_dis_uops_0_bits_lrs2_rtype]
  port :_dispatcher_io_dis_uops_0_0_bits_frs3_en => [:mem_issue_unit, :io_dis_uops_0_bits_frs3_en]
  port :_dispatcher_io_dis_uops_0_0_bits_fp_val => [:mem_issue_unit, :io_dis_uops_0_bits_fp_val]
  port :_dispatcher_io_dis_uops_0_0_bits_fp_single => [:mem_issue_unit, :io_dis_uops_0_bits_fp_single]
  port :_dispatcher_io_dis_uops_0_0_bits_xcpt_pf_if => [:mem_issue_unit, :io_dis_uops_0_bits_xcpt_pf_if]
  port :_dispatcher_io_dis_uops_0_0_bits_xcpt_ae_if => [:mem_issue_unit, :io_dis_uops_0_bits_xcpt_ae_if]
  port :_dispatcher_io_dis_uops_0_0_bits_xcpt_ma_if => [:mem_issue_unit, :io_dis_uops_0_bits_xcpt_ma_if]
  port :_dispatcher_io_dis_uops_0_0_bits_bp_debug_if => [:mem_issue_unit, :io_dis_uops_0_bits_bp_debug_if]
  port :_dispatcher_io_dis_uops_0_0_bits_bp_xcpt_if => [:mem_issue_unit, :io_dis_uops_0_bits_bp_xcpt_if]
  port :_dispatcher_io_dis_uops_0_0_bits_debug_fsrc => [:mem_issue_unit, :io_dis_uops_0_bits_debug_fsrc]
  port :_dispatcher_io_dis_uops_0_0_bits_debug_tsrc => [:mem_issue_unit, :io_dis_uops_0_bits_debug_tsrc]
  port [:mem_issue_unit, :io_iss_valids_0] => :_mem_issue_unit_io_iss_valids_0
  port [:mem_issue_unit, :io_iss_uops_0_uopc] => :_mem_issue_unit_io_iss_uops_0_uopc
  port [:mem_issue_unit, :io_iss_uops_0_inst] => :_mem_issue_unit_io_iss_uops_0_inst
  port [:mem_issue_unit, :io_iss_uops_0_debug_inst] => :_mem_issue_unit_io_iss_uops_0_debug_inst
  port [:mem_issue_unit, :io_iss_uops_0_is_rvc] => :_mem_issue_unit_io_iss_uops_0_is_rvc
  port [:mem_issue_unit, :io_iss_uops_0_debug_pc] => :_mem_issue_unit_io_iss_uops_0_debug_pc
  port [:mem_issue_unit, :io_iss_uops_0_iq_type] => :_mem_issue_unit_io_iss_uops_0_iq_type
  port [:mem_issue_unit, :io_iss_uops_0_fu_code] => :_mem_issue_unit_io_iss_uops_0_fu_code
  port [:mem_issue_unit, :io_iss_uops_0_iw_state] => :_mem_issue_unit_io_iss_uops_0_iw_state
  port [:mem_issue_unit, :io_iss_uops_0_iw_p1_poisoned] => :_mem_issue_unit_io_iss_uops_0_iw_p1_poisoned
  port [:mem_issue_unit, :io_iss_uops_0_iw_p2_poisoned] => :_mem_issue_unit_io_iss_uops_0_iw_p2_poisoned
  port [:mem_issue_unit, :io_iss_uops_0_is_br] => :_mem_issue_unit_io_iss_uops_0_is_br
  port [:mem_issue_unit, :io_iss_uops_0_is_jalr] => :_mem_issue_unit_io_iss_uops_0_is_jalr
  port [:mem_issue_unit, :io_iss_uops_0_is_jal] => :_mem_issue_unit_io_iss_uops_0_is_jal
  port [:mem_issue_unit, :io_iss_uops_0_is_sfb] => :_mem_issue_unit_io_iss_uops_0_is_sfb
  port [:mem_issue_unit, :io_iss_uops_0_br_mask] => :_mem_issue_unit_io_iss_uops_0_br_mask
  port [:mem_issue_unit, :io_iss_uops_0_br_tag] => :_mem_issue_unit_io_iss_uops_0_br_tag
  port [:mem_issue_unit, :io_iss_uops_0_ftq_idx] => :_mem_issue_unit_io_iss_uops_0_ftq_idx
  port [:mem_issue_unit, :io_iss_uops_0_edge_inst] => :_mem_issue_unit_io_iss_uops_0_edge_inst
  port [:mem_issue_unit, :io_iss_uops_0_pc_lob] => :_mem_issue_unit_io_iss_uops_0_pc_lob
  port [:mem_issue_unit, :io_iss_uops_0_taken] => :_mem_issue_unit_io_iss_uops_0_taken
  port [:mem_issue_unit, :io_iss_uops_0_imm_packed] => :_mem_issue_unit_io_iss_uops_0_imm_packed
  port [:mem_issue_unit, :io_iss_uops_0_csr_addr] => :_mem_issue_unit_io_iss_uops_0_csr_addr
  port [:mem_issue_unit, :io_iss_uops_0_rob_idx] => :_mem_issue_unit_io_iss_uops_0_rob_idx
  port [:mem_issue_unit, :io_iss_uops_0_ldq_idx] => :_mem_issue_unit_io_iss_uops_0_ldq_idx
  port [:mem_issue_unit, :io_iss_uops_0_stq_idx] => :_mem_issue_unit_io_iss_uops_0_stq_idx
  port [:mem_issue_unit, :io_iss_uops_0_rxq_idx] => :_mem_issue_unit_io_iss_uops_0_rxq_idx
  port [:mem_issue_unit, :io_iss_uops_0_pdst] => :_mem_issue_unit_io_iss_uops_0_pdst
  port [:mem_issue_unit, :io_iss_uops_0_prs1] => :_mem_issue_unit_io_iss_uops_0_prs1
  port [:mem_issue_unit, :io_iss_uops_0_prs2] => :_mem_issue_unit_io_iss_uops_0_prs2
  port [:mem_issue_unit, :io_iss_uops_0_prs3] => :_mem_issue_unit_io_iss_uops_0_prs3
  port [:mem_issue_unit, :io_iss_uops_0_ppred] => :_mem_issue_unit_io_iss_uops_0_ppred
  port [:mem_issue_unit, :io_iss_uops_0_prs1_busy] => :_mem_issue_unit_io_iss_uops_0_prs1_busy
  port [:mem_issue_unit, :io_iss_uops_0_prs2_busy] => :_mem_issue_unit_io_iss_uops_0_prs2_busy
  port [:mem_issue_unit, :io_iss_uops_0_prs3_busy] => :_mem_issue_unit_io_iss_uops_0_prs3_busy
  port [:mem_issue_unit, :io_iss_uops_0_ppred_busy] => :_mem_issue_unit_io_iss_uops_0_ppred_busy
  port [:mem_issue_unit, :io_iss_uops_0_stale_pdst] => :_mem_issue_unit_io_iss_uops_0_stale_pdst
  port [:mem_issue_unit, :io_iss_uops_0_exception] => :_mem_issue_unit_io_iss_uops_0_exception
  port [:mem_issue_unit, :io_iss_uops_0_exc_cause] => :_mem_issue_unit_io_iss_uops_0_exc_cause
  port [:mem_issue_unit, :io_iss_uops_0_bypassable] => :_mem_issue_unit_io_iss_uops_0_bypassable
  port [:mem_issue_unit, :io_iss_uops_0_mem_cmd] => :_mem_issue_unit_io_iss_uops_0_mem_cmd
  port [:mem_issue_unit, :io_iss_uops_0_mem_size] => :_mem_issue_unit_io_iss_uops_0_mem_size
  port [:mem_issue_unit, :io_iss_uops_0_mem_signed] => :_mem_issue_unit_io_iss_uops_0_mem_signed
  port [:mem_issue_unit, :io_iss_uops_0_is_fence] => :_mem_issue_unit_io_iss_uops_0_is_fence
  port [:mem_issue_unit, :io_iss_uops_0_is_fencei] => :_mem_issue_unit_io_iss_uops_0_is_fencei
  port [:mem_issue_unit, :io_iss_uops_0_is_amo] => :_mem_issue_unit_io_iss_uops_0_is_amo
  port [:mem_issue_unit, :io_iss_uops_0_uses_ldq] => :_mem_issue_unit_io_iss_uops_0_uses_ldq
  port [:mem_issue_unit, :io_iss_uops_0_uses_stq] => :_mem_issue_unit_io_iss_uops_0_uses_stq
  port [:mem_issue_unit, :io_iss_uops_0_is_sys_pc2epc] => :_mem_issue_unit_io_iss_uops_0_is_sys_pc2epc
  port [:mem_issue_unit, :io_iss_uops_0_is_unique] => :_mem_issue_unit_io_iss_uops_0_is_unique
  port [:mem_issue_unit, :io_iss_uops_0_flush_on_commit] => :_mem_issue_unit_io_iss_uops_0_flush_on_commit
  port [:mem_issue_unit, :io_iss_uops_0_ldst_is_rs1] => :_mem_issue_unit_io_iss_uops_0_ldst_is_rs1
  port [:mem_issue_unit, :io_iss_uops_0_ldst] => :_mem_issue_unit_io_iss_uops_0_ldst
  port [:mem_issue_unit, :io_iss_uops_0_lrs1] => :_mem_issue_unit_io_iss_uops_0_lrs1
  port [:mem_issue_unit, :io_iss_uops_0_lrs2] => :_mem_issue_unit_io_iss_uops_0_lrs2
  port [:mem_issue_unit, :io_iss_uops_0_lrs3] => :_mem_issue_unit_io_iss_uops_0_lrs3
  port [:mem_issue_unit, :io_iss_uops_0_ldst_val] => :_mem_issue_unit_io_iss_uops_0_ldst_val
  port [:mem_issue_unit, :io_iss_uops_0_dst_rtype] => :_mem_issue_unit_io_iss_uops_0_dst_rtype
  port [:mem_issue_unit, :io_iss_uops_0_lrs1_rtype] => :_mem_issue_unit_io_iss_uops_0_lrs1_rtype
  port [:mem_issue_unit, :io_iss_uops_0_lrs2_rtype] => :_mem_issue_unit_io_iss_uops_0_lrs2_rtype
  port [:mem_issue_unit, :io_iss_uops_0_frs3_en] => :_mem_issue_unit_io_iss_uops_0_frs3_en
  port [:mem_issue_unit, :io_iss_uops_0_fp_val] => :_mem_issue_unit_io_iss_uops_0_fp_val
  port [:mem_issue_unit, :io_iss_uops_0_fp_single] => :_mem_issue_unit_io_iss_uops_0_fp_single
  port [:mem_issue_unit, :io_iss_uops_0_xcpt_pf_if] => :_mem_issue_unit_io_iss_uops_0_xcpt_pf_if
  port [:mem_issue_unit, :io_iss_uops_0_xcpt_ae_if] => :_mem_issue_unit_io_iss_uops_0_xcpt_ae_if
  port [:mem_issue_unit, :io_iss_uops_0_xcpt_ma_if] => :_mem_issue_unit_io_iss_uops_0_xcpt_ma_if
  port [:mem_issue_unit, :io_iss_uops_0_bp_debug_if] => :_mem_issue_unit_io_iss_uops_0_bp_debug_if
  port [:mem_issue_unit, :io_iss_uops_0_bp_xcpt_if] => :_mem_issue_unit_io_iss_uops_0_bp_xcpt_if
  port [:mem_issue_unit, :io_iss_uops_0_debug_fsrc] => :_mem_issue_unit_io_iss_uops_0_debug_fsrc
  port [:mem_issue_unit, :io_iss_uops_0_debug_tsrc] => :_mem_issue_unit_io_iss_uops_0_debug_tsrc
  port :int_iss_wakeups_0_valid => [:mem_issue_unit, :io_wakeup_ports_0_valid]
  port :_ll_wbarb_io_out_bits_uop_pdst => [:mem_issue_unit, :io_wakeup_ports_0_bits_pdst]
  port :fast_wakeup_valid => [:mem_issue_unit, :io_wakeup_ports_1_valid]
  port :_int_issue_unit_io_iss_uops_0_pdst => [:mem_issue_unit, :io_wakeup_ports_1_bits_pdst]
  port :slow_wakeup_valid => [:mem_issue_unit, :io_wakeup_ports_2_valid]
  port :_alu_exe_unit_io_iresp_bits_uop_pdst => [:mem_issue_unit, :io_wakeup_ports_2_bits_pdst]
  port :io_lsu_spec_ld_wakeup_0_valid => [:mem_issue_unit, :io_spec_ld_wakeup_0_valid]
  port :io_lsu_spec_ld_wakeup_0_bits => [:mem_issue_unit, :io_spec_ld_wakeup_0_bits]
  port :mem_issue_unit_io_fu_types_0 => [:mem_issue_unit, :io_fu_types_0]
  port :b1_resolve_mask => [:mem_issue_unit, :io_brupdate_b1_resolve_mask]
  port :b1_mispredict_mask => [:mem_issue_unit, :io_brupdate_b1_mispredict_mask]
  port :mem_issue_unit_io_flush_pipeline_REG => [:mem_issue_unit, :io_flush_pipeline]
  port :io_lsu_ld_miss => [:mem_issue_unit, :io_ld_miss]

  instance :int_issue_unit, IssueUnitCollapsing2
  port :clock => [:int_issue_unit, :clock]
  port :reset => [:int_issue_unit, :reset]
  port [:int_issue_unit, :io_dis_uops_0_ready] => :_int_issue_unit_io_dis_uops_0_ready
  port :_dispatcher_io_dis_uops_1_0_valid => [:int_issue_unit, :io_dis_uops_0_valid]
  port :_dispatcher_io_dis_uops_1_0_bits_uopc => [:int_issue_unit, :io_dis_uops_0_bits_uopc]
  port :_dispatcher_io_dis_uops_1_0_bits_inst => [:int_issue_unit, :io_dis_uops_0_bits_inst]
  port :_dispatcher_io_dis_uops_1_0_bits_debug_inst => [:int_issue_unit, :io_dis_uops_0_bits_debug_inst]
  port :_dispatcher_io_dis_uops_1_0_bits_is_rvc => [:int_issue_unit, :io_dis_uops_0_bits_is_rvc]
  port :_dispatcher_io_dis_uops_1_0_bits_debug_pc => [:int_issue_unit, :io_dis_uops_0_bits_debug_pc]
  port :_dispatcher_io_dis_uops_1_0_bits_iq_type => [:int_issue_unit, :io_dis_uops_0_bits_iq_type]
  port :_dispatcher_io_dis_uops_1_0_bits_fu_code => [:int_issue_unit, :io_dis_uops_0_bits_fu_code]
  port :_dispatcher_io_dis_uops_1_0_bits_is_br => [:int_issue_unit, :io_dis_uops_0_bits_is_br]
  port :_dispatcher_io_dis_uops_1_0_bits_is_jalr => [:int_issue_unit, :io_dis_uops_0_bits_is_jalr]
  port :_dispatcher_io_dis_uops_1_0_bits_is_jal => [:int_issue_unit, :io_dis_uops_0_bits_is_jal]
  port :_dispatcher_io_dis_uops_1_0_bits_is_sfb => [:int_issue_unit, :io_dis_uops_0_bits_is_sfb]
  port :_dispatcher_io_dis_uops_1_0_bits_br_mask => [:int_issue_unit, :io_dis_uops_0_bits_br_mask]
  port :_dispatcher_io_dis_uops_1_0_bits_br_tag => [:int_issue_unit, :io_dis_uops_0_bits_br_tag]
  port :_dispatcher_io_dis_uops_1_0_bits_ftq_idx => [:int_issue_unit, :io_dis_uops_0_bits_ftq_idx]
  port :_dispatcher_io_dis_uops_1_0_bits_edge_inst => [:int_issue_unit, :io_dis_uops_0_bits_edge_inst]
  port :_dispatcher_io_dis_uops_1_0_bits_pc_lob => [:int_issue_unit, :io_dis_uops_0_bits_pc_lob]
  port :_dispatcher_io_dis_uops_1_0_bits_taken => [:int_issue_unit, :io_dis_uops_0_bits_taken]
  port :_dispatcher_io_dis_uops_1_0_bits_imm_packed => [:int_issue_unit, :io_dis_uops_0_bits_imm_packed]
  port :_dispatcher_io_dis_uops_1_0_bits_csr_addr => [:int_issue_unit, :io_dis_uops_0_bits_csr_addr]
  port :_dispatcher_io_dis_uops_1_0_bits_rob_idx => [:int_issue_unit, :io_dis_uops_0_bits_rob_idx]
  port :_dispatcher_io_dis_uops_1_0_bits_ldq_idx => [:int_issue_unit, :io_dis_uops_0_bits_ldq_idx]
  port :_dispatcher_io_dis_uops_1_0_bits_stq_idx => [:int_issue_unit, :io_dis_uops_0_bits_stq_idx]
  port :_dispatcher_io_dis_uops_1_0_bits_rxq_idx => [:int_issue_unit, :io_dis_uops_0_bits_rxq_idx]
  port :_dispatcher_io_dis_uops_1_0_bits_pdst => [:int_issue_unit, :io_dis_uops_0_bits_pdst]
  port :_dispatcher_io_dis_uops_1_0_bits_prs1 => [:int_issue_unit, :io_dis_uops_0_bits_prs1]
  port :_dispatcher_io_dis_uops_1_0_bits_prs2 => [:int_issue_unit, :io_dis_uops_0_bits_prs2]
  port :_dispatcher_io_dis_uops_1_0_bits_prs3 => [:int_issue_unit, :io_dis_uops_0_bits_prs3]
  port :_dispatcher_io_dis_uops_1_0_bits_prs1_busy => [:int_issue_unit, :io_dis_uops_0_bits_prs1_busy]
  port :_dispatcher_io_dis_uops_1_0_bits_prs2_busy => [:int_issue_unit, :io_dis_uops_0_bits_prs2_busy]
  port :_dispatcher_io_dis_uops_1_0_bits_stale_pdst => [:int_issue_unit, :io_dis_uops_0_bits_stale_pdst]
  port :_dispatcher_io_dis_uops_1_0_bits_exception => [:int_issue_unit, :io_dis_uops_0_bits_exception]
  port :_dispatcher_io_dis_uops_1_0_bits_exc_cause => [:int_issue_unit, :io_dis_uops_0_bits_exc_cause]
  port :_dispatcher_io_dis_uops_1_0_bits_bypassable => [:int_issue_unit, :io_dis_uops_0_bits_bypassable]
  port :_dispatcher_io_dis_uops_1_0_bits_mem_cmd => [:int_issue_unit, :io_dis_uops_0_bits_mem_cmd]
  port :_dispatcher_io_dis_uops_1_0_bits_mem_size => [:int_issue_unit, :io_dis_uops_0_bits_mem_size]
  port :_dispatcher_io_dis_uops_1_0_bits_mem_signed => [:int_issue_unit, :io_dis_uops_0_bits_mem_signed]
  port :_dispatcher_io_dis_uops_1_0_bits_is_fence => [:int_issue_unit, :io_dis_uops_0_bits_is_fence]
  port :_dispatcher_io_dis_uops_1_0_bits_is_fencei => [:int_issue_unit, :io_dis_uops_0_bits_is_fencei]
  port :_dispatcher_io_dis_uops_1_0_bits_is_amo => [:int_issue_unit, :io_dis_uops_0_bits_is_amo]
  port :_dispatcher_io_dis_uops_1_0_bits_uses_ldq => [:int_issue_unit, :io_dis_uops_0_bits_uses_ldq]
  port :_dispatcher_io_dis_uops_1_0_bits_uses_stq => [:int_issue_unit, :io_dis_uops_0_bits_uses_stq]
  port :_dispatcher_io_dis_uops_1_0_bits_is_sys_pc2epc => [:int_issue_unit, :io_dis_uops_0_bits_is_sys_pc2epc]
  port :_dispatcher_io_dis_uops_1_0_bits_is_unique => [:int_issue_unit, :io_dis_uops_0_bits_is_unique]
  port :_dispatcher_io_dis_uops_1_0_bits_flush_on_commit => [:int_issue_unit, :io_dis_uops_0_bits_flush_on_commit]
  port :_dispatcher_io_dis_uops_1_0_bits_ldst_is_rs1 => [:int_issue_unit, :io_dis_uops_0_bits_ldst_is_rs1]
  port :_dispatcher_io_dis_uops_1_0_bits_ldst => [:int_issue_unit, :io_dis_uops_0_bits_ldst]
  port :_dispatcher_io_dis_uops_1_0_bits_lrs1 => [:int_issue_unit, :io_dis_uops_0_bits_lrs1]
  port :_dispatcher_io_dis_uops_1_0_bits_lrs2 => [:int_issue_unit, :io_dis_uops_0_bits_lrs2]
  port :_dispatcher_io_dis_uops_1_0_bits_lrs3 => [:int_issue_unit, :io_dis_uops_0_bits_lrs3]
  port :_dispatcher_io_dis_uops_1_0_bits_ldst_val => [:int_issue_unit, :io_dis_uops_0_bits_ldst_val]
  port :_dispatcher_io_dis_uops_1_0_bits_dst_rtype => [:int_issue_unit, :io_dis_uops_0_bits_dst_rtype]
  port :_dispatcher_io_dis_uops_1_0_bits_lrs1_rtype => [:int_issue_unit, :io_dis_uops_0_bits_lrs1_rtype]
  port :_dispatcher_io_dis_uops_1_0_bits_lrs2_rtype => [:int_issue_unit, :io_dis_uops_0_bits_lrs2_rtype]
  port :_dispatcher_io_dis_uops_1_0_bits_frs3_en => [:int_issue_unit, :io_dis_uops_0_bits_frs3_en]
  port :_dispatcher_io_dis_uops_1_0_bits_fp_val => [:int_issue_unit, :io_dis_uops_0_bits_fp_val]
  port :_dispatcher_io_dis_uops_1_0_bits_fp_single => [:int_issue_unit, :io_dis_uops_0_bits_fp_single]
  port :_dispatcher_io_dis_uops_1_0_bits_xcpt_pf_if => [:int_issue_unit, :io_dis_uops_0_bits_xcpt_pf_if]
  port :_dispatcher_io_dis_uops_1_0_bits_xcpt_ae_if => [:int_issue_unit, :io_dis_uops_0_bits_xcpt_ae_if]
  port :_dispatcher_io_dis_uops_1_0_bits_xcpt_ma_if => [:int_issue_unit, :io_dis_uops_0_bits_xcpt_ma_if]
  port :_dispatcher_io_dis_uops_1_0_bits_bp_debug_if => [:int_issue_unit, :io_dis_uops_0_bits_bp_debug_if]
  port :_dispatcher_io_dis_uops_1_0_bits_bp_xcpt_if => [:int_issue_unit, :io_dis_uops_0_bits_bp_xcpt_if]
  port :_dispatcher_io_dis_uops_1_0_bits_debug_fsrc => [:int_issue_unit, :io_dis_uops_0_bits_debug_fsrc]
  port :_dispatcher_io_dis_uops_1_0_bits_debug_tsrc => [:int_issue_unit, :io_dis_uops_0_bits_debug_tsrc]
  port [:int_issue_unit, :io_iss_valids_0] => :_int_issue_unit_io_iss_valids_0
  port [:int_issue_unit, :io_iss_uops_0_uopc] => :_int_issue_unit_io_iss_uops_0_uopc
  port [:int_issue_unit, :io_iss_uops_0_inst] => :_int_issue_unit_io_iss_uops_0_inst
  port [:int_issue_unit, :io_iss_uops_0_debug_inst] => :_int_issue_unit_io_iss_uops_0_debug_inst
  port [:int_issue_unit, :io_iss_uops_0_is_rvc] => :_int_issue_unit_io_iss_uops_0_is_rvc
  port [:int_issue_unit, :io_iss_uops_0_debug_pc] => :_int_issue_unit_io_iss_uops_0_debug_pc
  port [:int_issue_unit, :io_iss_uops_0_iq_type] => :_int_issue_unit_io_iss_uops_0_iq_type
  port [:int_issue_unit, :io_iss_uops_0_fu_code] => :_int_issue_unit_io_iss_uops_0_fu_code
  port [:int_issue_unit, :io_iss_uops_0_iw_state] => :_int_issue_unit_io_iss_uops_0_iw_state
  port [:int_issue_unit, :io_iss_uops_0_iw_p1_poisoned] => :_int_issue_unit_io_iss_uops_0_iw_p1_poisoned
  port [:int_issue_unit, :io_iss_uops_0_iw_p2_poisoned] => :_int_issue_unit_io_iss_uops_0_iw_p2_poisoned
  port [:int_issue_unit, :io_iss_uops_0_is_br] => :_int_issue_unit_io_iss_uops_0_is_br
  port [:int_issue_unit, :io_iss_uops_0_is_jalr] => :_int_issue_unit_io_iss_uops_0_is_jalr
  port [:int_issue_unit, :io_iss_uops_0_is_jal] => :_int_issue_unit_io_iss_uops_0_is_jal
  port [:int_issue_unit, :io_iss_uops_0_is_sfb] => :_int_issue_unit_io_iss_uops_0_is_sfb
  port [:int_issue_unit, :io_iss_uops_0_br_mask] => :_int_issue_unit_io_iss_uops_0_br_mask
  port [:int_issue_unit, :io_iss_uops_0_br_tag] => :_int_issue_unit_io_iss_uops_0_br_tag
  port [:int_issue_unit, :io_iss_uops_0_ftq_idx] => :_int_issue_unit_io_iss_uops_0_ftq_idx
  port [:int_issue_unit, :io_iss_uops_0_edge_inst] => :_int_issue_unit_io_iss_uops_0_edge_inst
  port [:int_issue_unit, :io_iss_uops_0_pc_lob] => :_int_issue_unit_io_iss_uops_0_pc_lob
  port [:int_issue_unit, :io_iss_uops_0_taken] => :_int_issue_unit_io_iss_uops_0_taken
  port [:int_issue_unit, :io_iss_uops_0_imm_packed] => :_int_issue_unit_io_iss_uops_0_imm_packed
  port [:int_issue_unit, :io_iss_uops_0_csr_addr] => :_int_issue_unit_io_iss_uops_0_csr_addr
  port [:int_issue_unit, :io_iss_uops_0_rob_idx] => :_int_issue_unit_io_iss_uops_0_rob_idx
  port [:int_issue_unit, :io_iss_uops_0_ldq_idx] => :_int_issue_unit_io_iss_uops_0_ldq_idx
  port [:int_issue_unit, :io_iss_uops_0_stq_idx] => :_int_issue_unit_io_iss_uops_0_stq_idx
  port [:int_issue_unit, :io_iss_uops_0_rxq_idx] => :_int_issue_unit_io_iss_uops_0_rxq_idx
  port [:int_issue_unit, :io_iss_uops_0_pdst] => :_int_issue_unit_io_iss_uops_0_pdst
  port [:int_issue_unit, :io_iss_uops_0_prs1] => :_int_issue_unit_io_iss_uops_0_prs1
  port [:int_issue_unit, :io_iss_uops_0_prs2] => :_int_issue_unit_io_iss_uops_0_prs2
  port [:int_issue_unit, :io_iss_uops_0_prs3] => :_int_issue_unit_io_iss_uops_0_prs3
  port [:int_issue_unit, :io_iss_uops_0_ppred] => :_int_issue_unit_io_iss_uops_0_ppred
  port [:int_issue_unit, :io_iss_uops_0_prs1_busy] => :_int_issue_unit_io_iss_uops_0_prs1_busy
  port [:int_issue_unit, :io_iss_uops_0_prs2_busy] => :_int_issue_unit_io_iss_uops_0_prs2_busy
  port [:int_issue_unit, :io_iss_uops_0_prs3_busy] => :_int_issue_unit_io_iss_uops_0_prs3_busy
  port [:int_issue_unit, :io_iss_uops_0_ppred_busy] => :_int_issue_unit_io_iss_uops_0_ppred_busy
  port [:int_issue_unit, :io_iss_uops_0_stale_pdst] => :_int_issue_unit_io_iss_uops_0_stale_pdst
  port [:int_issue_unit, :io_iss_uops_0_exception] => :_int_issue_unit_io_iss_uops_0_exception
  port [:int_issue_unit, :io_iss_uops_0_exc_cause] => :_int_issue_unit_io_iss_uops_0_exc_cause
  port [:int_issue_unit, :io_iss_uops_0_bypassable] => :_int_issue_unit_io_iss_uops_0_bypassable
  port [:int_issue_unit, :io_iss_uops_0_mem_cmd] => :_int_issue_unit_io_iss_uops_0_mem_cmd
  port [:int_issue_unit, :io_iss_uops_0_mem_size] => :_int_issue_unit_io_iss_uops_0_mem_size
  port [:int_issue_unit, :io_iss_uops_0_mem_signed] => :_int_issue_unit_io_iss_uops_0_mem_signed
  port [:int_issue_unit, :io_iss_uops_0_is_fence] => :_int_issue_unit_io_iss_uops_0_is_fence
  port [:int_issue_unit, :io_iss_uops_0_is_fencei] => :_int_issue_unit_io_iss_uops_0_is_fencei
  port [:int_issue_unit, :io_iss_uops_0_is_amo] => :_int_issue_unit_io_iss_uops_0_is_amo
  port [:int_issue_unit, :io_iss_uops_0_uses_ldq] => :_int_issue_unit_io_iss_uops_0_uses_ldq
  port [:int_issue_unit, :io_iss_uops_0_uses_stq] => :_int_issue_unit_io_iss_uops_0_uses_stq
  port [:int_issue_unit, :io_iss_uops_0_is_sys_pc2epc] => :_int_issue_unit_io_iss_uops_0_is_sys_pc2epc
  port [:int_issue_unit, :io_iss_uops_0_is_unique] => :_int_issue_unit_io_iss_uops_0_is_unique
  port [:int_issue_unit, :io_iss_uops_0_flush_on_commit] => :_int_issue_unit_io_iss_uops_0_flush_on_commit
  port [:int_issue_unit, :io_iss_uops_0_ldst_is_rs1] => :_int_issue_unit_io_iss_uops_0_ldst_is_rs1
  port [:int_issue_unit, :io_iss_uops_0_ldst] => :_int_issue_unit_io_iss_uops_0_ldst
  port [:int_issue_unit, :io_iss_uops_0_lrs1] => :_int_issue_unit_io_iss_uops_0_lrs1
  port [:int_issue_unit, :io_iss_uops_0_lrs2] => :_int_issue_unit_io_iss_uops_0_lrs2
  port [:int_issue_unit, :io_iss_uops_0_lrs3] => :_int_issue_unit_io_iss_uops_0_lrs3
  port [:int_issue_unit, :io_iss_uops_0_ldst_val] => :_int_issue_unit_io_iss_uops_0_ldst_val
  port [:int_issue_unit, :io_iss_uops_0_dst_rtype] => :_int_issue_unit_io_iss_uops_0_dst_rtype
  port [:int_issue_unit, :io_iss_uops_0_lrs1_rtype] => :_int_issue_unit_io_iss_uops_0_lrs1_rtype
  port [:int_issue_unit, :io_iss_uops_0_lrs2_rtype] => :_int_issue_unit_io_iss_uops_0_lrs2_rtype
  port [:int_issue_unit, :io_iss_uops_0_frs3_en] => :_int_issue_unit_io_iss_uops_0_frs3_en
  port [:int_issue_unit, :io_iss_uops_0_fp_val] => :_int_issue_unit_io_iss_uops_0_fp_val
  port [:int_issue_unit, :io_iss_uops_0_fp_single] => :_int_issue_unit_io_iss_uops_0_fp_single
  port [:int_issue_unit, :io_iss_uops_0_xcpt_pf_if] => :_int_issue_unit_io_iss_uops_0_xcpt_pf_if
  port [:int_issue_unit, :io_iss_uops_0_xcpt_ae_if] => :_int_issue_unit_io_iss_uops_0_xcpt_ae_if
  port [:int_issue_unit, :io_iss_uops_0_xcpt_ma_if] => :_int_issue_unit_io_iss_uops_0_xcpt_ma_if
  port [:int_issue_unit, :io_iss_uops_0_bp_debug_if] => :_int_issue_unit_io_iss_uops_0_bp_debug_if
  port [:int_issue_unit, :io_iss_uops_0_bp_xcpt_if] => :_int_issue_unit_io_iss_uops_0_bp_xcpt_if
  port [:int_issue_unit, :io_iss_uops_0_debug_fsrc] => :_int_issue_unit_io_iss_uops_0_debug_fsrc
  port [:int_issue_unit, :io_iss_uops_0_debug_tsrc] => :_int_issue_unit_io_iss_uops_0_debug_tsrc
  port :int_iss_wakeups_0_valid => [:int_issue_unit, :io_wakeup_ports_0_valid]
  port :_ll_wbarb_io_out_bits_uop_pdst => [:int_issue_unit, :io_wakeup_ports_0_bits_pdst]
  port :fast_wakeup_valid => [:int_issue_unit, :io_wakeup_ports_1_valid]
  port :_int_issue_unit_io_iss_uops_0_pdst => [:int_issue_unit, :io_wakeup_ports_1_bits_pdst]
  port :slow_wakeup_valid => [:int_issue_unit, :io_wakeup_ports_2_valid]
  port :_alu_exe_unit_io_iresp_bits_uop_pdst => [:int_issue_unit, :io_wakeup_ports_2_bits_pdst]
  port :io_lsu_spec_ld_wakeup_0_valid => [:int_issue_unit, :io_spec_ld_wakeup_0_valid]
  port :io_lsu_spec_ld_wakeup_0_bits => [:int_issue_unit, :io_spec_ld_wakeup_0_bits]
  port :int_issue_unit_io_fu_types_0 => [:int_issue_unit, :io_fu_types_0]
  port :b1_resolve_mask => [:int_issue_unit, :io_brupdate_b1_resolve_mask]
  port :b1_mispredict_mask => [:int_issue_unit, :io_brupdate_b1_mispredict_mask]
  port :int_issue_unit_io_flush_pipeline_REG => [:int_issue_unit, :io_flush_pipeline]
  port :io_lsu_ld_miss => [:int_issue_unit, :io_ld_miss]

  instance :dispatcher, BasicDispatcher
  port [:dispatcher, :io_ren_uops_0_ready] => :_dispatcher_io_ren_uops_0_ready
  port :dis_fire_0 => [:dispatcher, :io_ren_uops_0_valid]
  port :_rename_stage_io_ren2_uops_0_uopc => [:dispatcher, :io_ren_uops_0_bits_uopc]
  port :_rename_stage_io_ren2_uops_0_inst => [:dispatcher, :io_ren_uops_0_bits_inst]
  port :_rename_stage_io_ren2_uops_0_debug_inst => [:dispatcher, :io_ren_uops_0_bits_debug_inst]
  port :_rename_stage_io_ren2_uops_0_is_rvc => [:dispatcher, :io_ren_uops_0_bits_is_rvc]
  port :_rename_stage_io_ren2_uops_0_debug_pc => [:dispatcher, :io_ren_uops_0_bits_debug_pc]
  port :_rename_stage_io_ren2_uops_0_iq_type => [:dispatcher, :io_ren_uops_0_bits_iq_type]
  port :_rename_stage_io_ren2_uops_0_fu_code => [:dispatcher, :io_ren_uops_0_bits_fu_code]
  port :_rename_stage_io_ren2_uops_0_is_br => [:dispatcher, :io_ren_uops_0_bits_is_br]
  port :_rename_stage_io_ren2_uops_0_is_jalr => [:dispatcher, :io_ren_uops_0_bits_is_jalr]
  port :_rename_stage_io_ren2_uops_0_is_jal => [:dispatcher, :io_ren_uops_0_bits_is_jal]
  port :_rename_stage_io_ren2_uops_0_is_sfb => [:dispatcher, :io_ren_uops_0_bits_is_sfb]
  port :_rename_stage_io_ren2_uops_0_br_mask => [:dispatcher, :io_ren_uops_0_bits_br_mask]
  port :_rename_stage_io_ren2_uops_0_br_tag => [:dispatcher, :io_ren_uops_0_bits_br_tag]
  port :_rename_stage_io_ren2_uops_0_ftq_idx => [:dispatcher, :io_ren_uops_0_bits_ftq_idx]
  port :_rename_stage_io_ren2_uops_0_edge_inst => [:dispatcher, :io_ren_uops_0_bits_edge_inst]
  port :_rename_stage_io_ren2_uops_0_pc_lob => [:dispatcher, :io_ren_uops_0_bits_pc_lob]
  port :_rename_stage_io_ren2_uops_0_taken => [:dispatcher, :io_ren_uops_0_bits_taken]
  port :_rename_stage_io_ren2_uops_0_imm_packed => [:dispatcher, :io_ren_uops_0_bits_imm_packed]
  port :_rename_stage_io_ren2_uops_0_csr_addr => [:dispatcher, :io_ren_uops_0_bits_csr_addr]
  port :_rob_io_rob_tail_idx => [:dispatcher, :io_ren_uops_0_bits_rob_idx]
  port :io_lsu_dis_ldq_idx_0 => [:dispatcher, :io_ren_uops_0_bits_ldq_idx]
  port :io_lsu_dis_stq_idx_0 => [:dispatcher, :io_ren_uops_0_bits_stq_idx]
  port :_rename_stage_io_ren2_uops_0_rxq_idx => [:dispatcher, :io_ren_uops_0_bits_rxq_idx]
  port :dis_uops_0_pdst => [:dispatcher, :io_ren_uops_0_bits_pdst]
  port :dis_uops_0_prs1 => [:dispatcher, :io_ren_uops_0_bits_prs1]
  port :dis_uops_0_prs2 => [:dispatcher, :io_ren_uops_0_bits_prs2]
  port :_fp_rename_stage_io_ren2_uops_0_prs3 => [:dispatcher, :io_ren_uops_0_bits_prs3]
  port :dis_uops_0_prs1_busy => [:dispatcher, :io_ren_uops_0_bits_prs1_busy]
  port :dis_uops_0_prs2_busy => [:dispatcher, :io_ren_uops_0_bits_prs2_busy]
  port :dis_uops_0_prs3_busy => [:dispatcher, :io_ren_uops_0_bits_prs3_busy]
  port :dis_uops_0_stale_pdst => [:dispatcher, :io_ren_uops_0_bits_stale_pdst]
  port :_rename_stage_io_ren2_uops_0_exception => [:dispatcher, :io_ren_uops_0_bits_exception]
  port :_rename_stage_io_ren2_uops_0_exc_cause => [:dispatcher, :io_ren_uops_0_bits_exc_cause]
  port :_rename_stage_io_ren2_uops_0_bypassable => [:dispatcher, :io_ren_uops_0_bits_bypassable]
  port :_rename_stage_io_ren2_uops_0_mem_cmd => [:dispatcher, :io_ren_uops_0_bits_mem_cmd]
  port :_rename_stage_io_ren2_uops_0_mem_size => [:dispatcher, :io_ren_uops_0_bits_mem_size]
  port :_rename_stage_io_ren2_uops_0_mem_signed => [:dispatcher, :io_ren_uops_0_bits_mem_signed]
  port :_rename_stage_io_ren2_uops_0_is_fence => [:dispatcher, :io_ren_uops_0_bits_is_fence]
  port :_rename_stage_io_ren2_uops_0_is_fencei => [:dispatcher, :io_ren_uops_0_bits_is_fencei]
  port :_rename_stage_io_ren2_uops_0_is_amo => [:dispatcher, :io_ren_uops_0_bits_is_amo]
  port :_rename_stage_io_ren2_uops_0_uses_ldq => [:dispatcher, :io_ren_uops_0_bits_uses_ldq]
  port :_rename_stage_io_ren2_uops_0_uses_stq => [:dispatcher, :io_ren_uops_0_bits_uses_stq]
  port :_rename_stage_io_ren2_uops_0_is_sys_pc2epc => [:dispatcher, :io_ren_uops_0_bits_is_sys_pc2epc]
  port :_rename_stage_io_ren2_uops_0_is_unique => [:dispatcher, :io_ren_uops_0_bits_is_unique]
  port :_rename_stage_io_ren2_uops_0_flush_on_commit => [:dispatcher, :io_ren_uops_0_bits_flush_on_commit]
  port :_rename_stage_io_ren2_uops_0_ldst_is_rs1 => [:dispatcher, :io_ren_uops_0_bits_ldst_is_rs1]
  port :_rename_stage_io_ren2_uops_0_ldst => [:dispatcher, :io_ren_uops_0_bits_ldst]
  port :_rename_stage_io_ren2_uops_0_lrs1 => [:dispatcher, :io_ren_uops_0_bits_lrs1]
  port :_rename_stage_io_ren2_uops_0_lrs2 => [:dispatcher, :io_ren_uops_0_bits_lrs2]
  port :_rename_stage_io_ren2_uops_0_lrs3 => [:dispatcher, :io_ren_uops_0_bits_lrs3]
  port :_rename_stage_io_ren2_uops_0_ldst_val => [:dispatcher, :io_ren_uops_0_bits_ldst_val]
  port :_rename_stage_io_ren2_uops_0_dst_rtype => [:dispatcher, :io_ren_uops_0_bits_dst_rtype]
  port :_rename_stage_io_ren2_uops_0_lrs1_rtype => [:dispatcher, :io_ren_uops_0_bits_lrs1_rtype]
  port :_rename_stage_io_ren2_uops_0_lrs2_rtype => [:dispatcher, :io_ren_uops_0_bits_lrs2_rtype]
  port :_rename_stage_io_ren2_uops_0_frs3_en => [:dispatcher, :io_ren_uops_0_bits_frs3_en]
  port :_rename_stage_io_ren2_uops_0_fp_val => [:dispatcher, :io_ren_uops_0_bits_fp_val]
  port :_rename_stage_io_ren2_uops_0_fp_single => [:dispatcher, :io_ren_uops_0_bits_fp_single]
  port :_rename_stage_io_ren2_uops_0_xcpt_pf_if => [:dispatcher, :io_ren_uops_0_bits_xcpt_pf_if]
  port :_rename_stage_io_ren2_uops_0_xcpt_ae_if => [:dispatcher, :io_ren_uops_0_bits_xcpt_ae_if]
  port :_rename_stage_io_ren2_uops_0_xcpt_ma_if => [:dispatcher, :io_ren_uops_0_bits_xcpt_ma_if]
  port :_rename_stage_io_ren2_uops_0_bp_debug_if => [:dispatcher, :io_ren_uops_0_bits_bp_debug_if]
  port :_rename_stage_io_ren2_uops_0_bp_xcpt_if => [:dispatcher, :io_ren_uops_0_bits_bp_xcpt_if]
  port :_rename_stage_io_ren2_uops_0_debug_fsrc => [:dispatcher, :io_ren_uops_0_bits_debug_fsrc]
  port :_rename_stage_io_ren2_uops_0_debug_tsrc => [:dispatcher, :io_ren_uops_0_bits_debug_tsrc]
  port :_FpPipeline_io_dis_uops_0_ready => [:dispatcher, :io_dis_uops_2_0_ready]
  port [:dispatcher, :io_dis_uops_2_0_valid] => :_dispatcher_io_dis_uops_2_0_valid
  port [:dispatcher, :io_dis_uops_2_0_bits_uopc] => :_dispatcher_io_dis_uops_2_0_bits_uopc
  port [:dispatcher, :io_dis_uops_2_0_bits_inst] => :_dispatcher_io_dis_uops_2_0_bits_inst
  port [:dispatcher, :io_dis_uops_2_0_bits_debug_inst] => :_dispatcher_io_dis_uops_2_0_bits_debug_inst
  port [:dispatcher, :io_dis_uops_2_0_bits_is_rvc] => :_dispatcher_io_dis_uops_2_0_bits_is_rvc
  port [:dispatcher, :io_dis_uops_2_0_bits_debug_pc] => :_dispatcher_io_dis_uops_2_0_bits_debug_pc
  port [:dispatcher, :io_dis_uops_2_0_bits_iq_type] => :_dispatcher_io_dis_uops_2_0_bits_iq_type
  port [:dispatcher, :io_dis_uops_2_0_bits_fu_code] => :_dispatcher_io_dis_uops_2_0_bits_fu_code
  port [:dispatcher, :io_dis_uops_2_0_bits_is_br] => :_dispatcher_io_dis_uops_2_0_bits_is_br
  port [:dispatcher, :io_dis_uops_2_0_bits_is_jalr] => :_dispatcher_io_dis_uops_2_0_bits_is_jalr
  port [:dispatcher, :io_dis_uops_2_0_bits_is_jal] => :_dispatcher_io_dis_uops_2_0_bits_is_jal
  port [:dispatcher, :io_dis_uops_2_0_bits_is_sfb] => :_dispatcher_io_dis_uops_2_0_bits_is_sfb
  port [:dispatcher, :io_dis_uops_2_0_bits_br_mask] => :_dispatcher_io_dis_uops_2_0_bits_br_mask
  port [:dispatcher, :io_dis_uops_2_0_bits_br_tag] => :_dispatcher_io_dis_uops_2_0_bits_br_tag
  port [:dispatcher, :io_dis_uops_2_0_bits_ftq_idx] => :_dispatcher_io_dis_uops_2_0_bits_ftq_idx
  port [:dispatcher, :io_dis_uops_2_0_bits_edge_inst] => :_dispatcher_io_dis_uops_2_0_bits_edge_inst
  port [:dispatcher, :io_dis_uops_2_0_bits_pc_lob] => :_dispatcher_io_dis_uops_2_0_bits_pc_lob
  port [:dispatcher, :io_dis_uops_2_0_bits_taken] => :_dispatcher_io_dis_uops_2_0_bits_taken
  port [:dispatcher, :io_dis_uops_2_0_bits_imm_packed] => :_dispatcher_io_dis_uops_2_0_bits_imm_packed
  port [:dispatcher, :io_dis_uops_2_0_bits_csr_addr] => :_dispatcher_io_dis_uops_2_0_bits_csr_addr
  port [:dispatcher, :io_dis_uops_2_0_bits_rob_idx] => :_dispatcher_io_dis_uops_2_0_bits_rob_idx
  port [:dispatcher, :io_dis_uops_2_0_bits_ldq_idx] => :_dispatcher_io_dis_uops_2_0_bits_ldq_idx
  port [:dispatcher, :io_dis_uops_2_0_bits_stq_idx] => :_dispatcher_io_dis_uops_2_0_bits_stq_idx
  port [:dispatcher, :io_dis_uops_2_0_bits_rxq_idx] => :_dispatcher_io_dis_uops_2_0_bits_rxq_idx
  port [:dispatcher, :io_dis_uops_2_0_bits_pdst] => :_dispatcher_io_dis_uops_2_0_bits_pdst
  port [:dispatcher, :io_dis_uops_2_0_bits_prs1] => :_dispatcher_io_dis_uops_2_0_bits_prs1
  port [:dispatcher, :io_dis_uops_2_0_bits_prs2] => :_dispatcher_io_dis_uops_2_0_bits_prs2
  port [:dispatcher, :io_dis_uops_2_0_bits_prs3] => :_dispatcher_io_dis_uops_2_0_bits_prs3
  port [:dispatcher, :io_dis_uops_2_0_bits_prs1_busy] => :_dispatcher_io_dis_uops_2_0_bits_prs1_busy
  port [:dispatcher, :io_dis_uops_2_0_bits_prs2_busy] => :_dispatcher_io_dis_uops_2_0_bits_prs2_busy
  port [:dispatcher, :io_dis_uops_2_0_bits_prs3_busy] => :_dispatcher_io_dis_uops_2_0_bits_prs3_busy
  port [:dispatcher, :io_dis_uops_2_0_bits_stale_pdst] => :_dispatcher_io_dis_uops_2_0_bits_stale_pdst
  port [:dispatcher, :io_dis_uops_2_0_bits_exception] => :_dispatcher_io_dis_uops_2_0_bits_exception
  port [:dispatcher, :io_dis_uops_2_0_bits_exc_cause] => :_dispatcher_io_dis_uops_2_0_bits_exc_cause
  port [:dispatcher, :io_dis_uops_2_0_bits_bypassable] => :_dispatcher_io_dis_uops_2_0_bits_bypassable
  port [:dispatcher, :io_dis_uops_2_0_bits_mem_cmd] => :_dispatcher_io_dis_uops_2_0_bits_mem_cmd
  port [:dispatcher, :io_dis_uops_2_0_bits_mem_size] => :_dispatcher_io_dis_uops_2_0_bits_mem_size
  port [:dispatcher, :io_dis_uops_2_0_bits_mem_signed] => :_dispatcher_io_dis_uops_2_0_bits_mem_signed
  port [:dispatcher, :io_dis_uops_2_0_bits_is_fence] => :_dispatcher_io_dis_uops_2_0_bits_is_fence
  port [:dispatcher, :io_dis_uops_2_0_bits_is_fencei] => :_dispatcher_io_dis_uops_2_0_bits_is_fencei
  port [:dispatcher, :io_dis_uops_2_0_bits_is_amo] => :_dispatcher_io_dis_uops_2_0_bits_is_amo
  port [:dispatcher, :io_dis_uops_2_0_bits_uses_ldq] => :_dispatcher_io_dis_uops_2_0_bits_uses_ldq
  port [:dispatcher, :io_dis_uops_2_0_bits_uses_stq] => :_dispatcher_io_dis_uops_2_0_bits_uses_stq
  port [:dispatcher, :io_dis_uops_2_0_bits_is_sys_pc2epc] => :_dispatcher_io_dis_uops_2_0_bits_is_sys_pc2epc
  port [:dispatcher, :io_dis_uops_2_0_bits_is_unique] => :_dispatcher_io_dis_uops_2_0_bits_is_unique
  port [:dispatcher, :io_dis_uops_2_0_bits_flush_on_commit] => :_dispatcher_io_dis_uops_2_0_bits_flush_on_commit
  port [:dispatcher, :io_dis_uops_2_0_bits_ldst_is_rs1] => :_dispatcher_io_dis_uops_2_0_bits_ldst_is_rs1
  port [:dispatcher, :io_dis_uops_2_0_bits_ldst] => :_dispatcher_io_dis_uops_2_0_bits_ldst
  port [:dispatcher, :io_dis_uops_2_0_bits_lrs1] => :_dispatcher_io_dis_uops_2_0_bits_lrs1
  port [:dispatcher, :io_dis_uops_2_0_bits_lrs2] => :_dispatcher_io_dis_uops_2_0_bits_lrs2
  port [:dispatcher, :io_dis_uops_2_0_bits_lrs3] => :_dispatcher_io_dis_uops_2_0_bits_lrs3
  port [:dispatcher, :io_dis_uops_2_0_bits_ldst_val] => :_dispatcher_io_dis_uops_2_0_bits_ldst_val
  port [:dispatcher, :io_dis_uops_2_0_bits_dst_rtype] => :_dispatcher_io_dis_uops_2_0_bits_dst_rtype
  port [:dispatcher, :io_dis_uops_2_0_bits_lrs1_rtype] => :_dispatcher_io_dis_uops_2_0_bits_lrs1_rtype
  port [:dispatcher, :io_dis_uops_2_0_bits_lrs2_rtype] => :_dispatcher_io_dis_uops_2_0_bits_lrs2_rtype
  port [:dispatcher, :io_dis_uops_2_0_bits_frs3_en] => :_dispatcher_io_dis_uops_2_0_bits_frs3_en
  port [:dispatcher, :io_dis_uops_2_0_bits_fp_val] => :_dispatcher_io_dis_uops_2_0_bits_fp_val
  port [:dispatcher, :io_dis_uops_2_0_bits_fp_single] => :_dispatcher_io_dis_uops_2_0_bits_fp_single
  port [:dispatcher, :io_dis_uops_2_0_bits_xcpt_pf_if] => :_dispatcher_io_dis_uops_2_0_bits_xcpt_pf_if
  port [:dispatcher, :io_dis_uops_2_0_bits_xcpt_ae_if] => :_dispatcher_io_dis_uops_2_0_bits_xcpt_ae_if
  port [:dispatcher, :io_dis_uops_2_0_bits_xcpt_ma_if] => :_dispatcher_io_dis_uops_2_0_bits_xcpt_ma_if
  port [:dispatcher, :io_dis_uops_2_0_bits_bp_debug_if] => :_dispatcher_io_dis_uops_2_0_bits_bp_debug_if
  port [:dispatcher, :io_dis_uops_2_0_bits_bp_xcpt_if] => :_dispatcher_io_dis_uops_2_0_bits_bp_xcpt_if
  port [:dispatcher, :io_dis_uops_2_0_bits_debug_fsrc] => :_dispatcher_io_dis_uops_2_0_bits_debug_fsrc
  port [:dispatcher, :io_dis_uops_2_0_bits_debug_tsrc] => :_dispatcher_io_dis_uops_2_0_bits_debug_tsrc
  port :_int_issue_unit_io_dis_uops_0_ready => [:dispatcher, :io_dis_uops_1_0_ready]
  port [:dispatcher, :io_dis_uops_1_0_valid] => :_dispatcher_io_dis_uops_1_0_valid
  port [:dispatcher, :io_dis_uops_1_0_bits_uopc] => :_dispatcher_io_dis_uops_1_0_bits_uopc
  port [:dispatcher, :io_dis_uops_1_0_bits_inst] => :_dispatcher_io_dis_uops_1_0_bits_inst
  port [:dispatcher, :io_dis_uops_1_0_bits_debug_inst] => :_dispatcher_io_dis_uops_1_0_bits_debug_inst
  port [:dispatcher, :io_dis_uops_1_0_bits_is_rvc] => :_dispatcher_io_dis_uops_1_0_bits_is_rvc
  port [:dispatcher, :io_dis_uops_1_0_bits_debug_pc] => :_dispatcher_io_dis_uops_1_0_bits_debug_pc
  port [:dispatcher, :io_dis_uops_1_0_bits_iq_type] => :_dispatcher_io_dis_uops_1_0_bits_iq_type
  port [:dispatcher, :io_dis_uops_1_0_bits_fu_code] => :_dispatcher_io_dis_uops_1_0_bits_fu_code
  port [:dispatcher, :io_dis_uops_1_0_bits_is_br] => :_dispatcher_io_dis_uops_1_0_bits_is_br
  port [:dispatcher, :io_dis_uops_1_0_bits_is_jalr] => :_dispatcher_io_dis_uops_1_0_bits_is_jalr
  port [:dispatcher, :io_dis_uops_1_0_bits_is_jal] => :_dispatcher_io_dis_uops_1_0_bits_is_jal
  port [:dispatcher, :io_dis_uops_1_0_bits_is_sfb] => :_dispatcher_io_dis_uops_1_0_bits_is_sfb
  port [:dispatcher, :io_dis_uops_1_0_bits_br_mask] => :_dispatcher_io_dis_uops_1_0_bits_br_mask
  port [:dispatcher, :io_dis_uops_1_0_bits_br_tag] => :_dispatcher_io_dis_uops_1_0_bits_br_tag
  port [:dispatcher, :io_dis_uops_1_0_bits_ftq_idx] => :_dispatcher_io_dis_uops_1_0_bits_ftq_idx
  port [:dispatcher, :io_dis_uops_1_0_bits_edge_inst] => :_dispatcher_io_dis_uops_1_0_bits_edge_inst
  port [:dispatcher, :io_dis_uops_1_0_bits_pc_lob] => :_dispatcher_io_dis_uops_1_0_bits_pc_lob
  port [:dispatcher, :io_dis_uops_1_0_bits_taken] => :_dispatcher_io_dis_uops_1_0_bits_taken
  port [:dispatcher, :io_dis_uops_1_0_bits_imm_packed] => :_dispatcher_io_dis_uops_1_0_bits_imm_packed
  port [:dispatcher, :io_dis_uops_1_0_bits_csr_addr] => :_dispatcher_io_dis_uops_1_0_bits_csr_addr
  port [:dispatcher, :io_dis_uops_1_0_bits_rob_idx] => :_dispatcher_io_dis_uops_1_0_bits_rob_idx
  port [:dispatcher, :io_dis_uops_1_0_bits_ldq_idx] => :_dispatcher_io_dis_uops_1_0_bits_ldq_idx
  port [:dispatcher, :io_dis_uops_1_0_bits_stq_idx] => :_dispatcher_io_dis_uops_1_0_bits_stq_idx
  port [:dispatcher, :io_dis_uops_1_0_bits_rxq_idx] => :_dispatcher_io_dis_uops_1_0_bits_rxq_idx
  port [:dispatcher, :io_dis_uops_1_0_bits_pdst] => :_dispatcher_io_dis_uops_1_0_bits_pdst
  port [:dispatcher, :io_dis_uops_1_0_bits_prs1] => :_dispatcher_io_dis_uops_1_0_bits_prs1
  port [:dispatcher, :io_dis_uops_1_0_bits_prs2] => :_dispatcher_io_dis_uops_1_0_bits_prs2
  port [:dispatcher, :io_dis_uops_1_0_bits_prs3] => :_dispatcher_io_dis_uops_1_0_bits_prs3
  port [:dispatcher, :io_dis_uops_1_0_bits_prs1_busy] => :_dispatcher_io_dis_uops_1_0_bits_prs1_busy
  port [:dispatcher, :io_dis_uops_1_0_bits_prs2_busy] => :_dispatcher_io_dis_uops_1_0_bits_prs2_busy
  port [:dispatcher, :io_dis_uops_1_0_bits_stale_pdst] => :_dispatcher_io_dis_uops_1_0_bits_stale_pdst
  port [:dispatcher, :io_dis_uops_1_0_bits_exception] => :_dispatcher_io_dis_uops_1_0_bits_exception
  port [:dispatcher, :io_dis_uops_1_0_bits_exc_cause] => :_dispatcher_io_dis_uops_1_0_bits_exc_cause
  port [:dispatcher, :io_dis_uops_1_0_bits_bypassable] => :_dispatcher_io_dis_uops_1_0_bits_bypassable
  port [:dispatcher, :io_dis_uops_1_0_bits_mem_cmd] => :_dispatcher_io_dis_uops_1_0_bits_mem_cmd
  port [:dispatcher, :io_dis_uops_1_0_bits_mem_size] => :_dispatcher_io_dis_uops_1_0_bits_mem_size
  port [:dispatcher, :io_dis_uops_1_0_bits_mem_signed] => :_dispatcher_io_dis_uops_1_0_bits_mem_signed
  port [:dispatcher, :io_dis_uops_1_0_bits_is_fence] => :_dispatcher_io_dis_uops_1_0_bits_is_fence
  port [:dispatcher, :io_dis_uops_1_0_bits_is_fencei] => :_dispatcher_io_dis_uops_1_0_bits_is_fencei
  port [:dispatcher, :io_dis_uops_1_0_bits_is_amo] => :_dispatcher_io_dis_uops_1_0_bits_is_amo
  port [:dispatcher, :io_dis_uops_1_0_bits_uses_ldq] => :_dispatcher_io_dis_uops_1_0_bits_uses_ldq
  port [:dispatcher, :io_dis_uops_1_0_bits_uses_stq] => :_dispatcher_io_dis_uops_1_0_bits_uses_stq
  port [:dispatcher, :io_dis_uops_1_0_bits_is_sys_pc2epc] => :_dispatcher_io_dis_uops_1_0_bits_is_sys_pc2epc
  port [:dispatcher, :io_dis_uops_1_0_bits_is_unique] => :_dispatcher_io_dis_uops_1_0_bits_is_unique
  port [:dispatcher, :io_dis_uops_1_0_bits_flush_on_commit] => :_dispatcher_io_dis_uops_1_0_bits_flush_on_commit
  port [:dispatcher, :io_dis_uops_1_0_bits_ldst_is_rs1] => :_dispatcher_io_dis_uops_1_0_bits_ldst_is_rs1
  port [:dispatcher, :io_dis_uops_1_0_bits_ldst] => :_dispatcher_io_dis_uops_1_0_bits_ldst
  port [:dispatcher, :io_dis_uops_1_0_bits_lrs1] => :_dispatcher_io_dis_uops_1_0_bits_lrs1
  port [:dispatcher, :io_dis_uops_1_0_bits_lrs2] => :_dispatcher_io_dis_uops_1_0_bits_lrs2
  port [:dispatcher, :io_dis_uops_1_0_bits_lrs3] => :_dispatcher_io_dis_uops_1_0_bits_lrs3
  port [:dispatcher, :io_dis_uops_1_0_bits_ldst_val] => :_dispatcher_io_dis_uops_1_0_bits_ldst_val
  port [:dispatcher, :io_dis_uops_1_0_bits_dst_rtype] => :_dispatcher_io_dis_uops_1_0_bits_dst_rtype
  port [:dispatcher, :io_dis_uops_1_0_bits_lrs1_rtype] => :_dispatcher_io_dis_uops_1_0_bits_lrs1_rtype
  port [:dispatcher, :io_dis_uops_1_0_bits_lrs2_rtype] => :_dispatcher_io_dis_uops_1_0_bits_lrs2_rtype
  port [:dispatcher, :io_dis_uops_1_0_bits_frs3_en] => :_dispatcher_io_dis_uops_1_0_bits_frs3_en
  port [:dispatcher, :io_dis_uops_1_0_bits_fp_val] => :_dispatcher_io_dis_uops_1_0_bits_fp_val
  port [:dispatcher, :io_dis_uops_1_0_bits_fp_single] => :_dispatcher_io_dis_uops_1_0_bits_fp_single
  port [:dispatcher, :io_dis_uops_1_0_bits_xcpt_pf_if] => :_dispatcher_io_dis_uops_1_0_bits_xcpt_pf_if
  port [:dispatcher, :io_dis_uops_1_0_bits_xcpt_ae_if] => :_dispatcher_io_dis_uops_1_0_bits_xcpt_ae_if
  port [:dispatcher, :io_dis_uops_1_0_bits_xcpt_ma_if] => :_dispatcher_io_dis_uops_1_0_bits_xcpt_ma_if
  port [:dispatcher, :io_dis_uops_1_0_bits_bp_debug_if] => :_dispatcher_io_dis_uops_1_0_bits_bp_debug_if
  port [:dispatcher, :io_dis_uops_1_0_bits_bp_xcpt_if] => :_dispatcher_io_dis_uops_1_0_bits_bp_xcpt_if
  port [:dispatcher, :io_dis_uops_1_0_bits_debug_fsrc] => :_dispatcher_io_dis_uops_1_0_bits_debug_fsrc
  port [:dispatcher, :io_dis_uops_1_0_bits_debug_tsrc] => :_dispatcher_io_dis_uops_1_0_bits_debug_tsrc
  port :_mem_issue_unit_io_dis_uops_0_ready => [:dispatcher, :io_dis_uops_0_0_ready]
  port [:dispatcher, :io_dis_uops_0_0_valid] => :_dispatcher_io_dis_uops_0_0_valid
  port [:dispatcher, :io_dis_uops_0_0_bits_uopc] => :_dispatcher_io_dis_uops_0_0_bits_uopc
  port [:dispatcher, :io_dis_uops_0_0_bits_inst] => :_dispatcher_io_dis_uops_0_0_bits_inst
  port [:dispatcher, :io_dis_uops_0_0_bits_debug_inst] => :_dispatcher_io_dis_uops_0_0_bits_debug_inst
  port [:dispatcher, :io_dis_uops_0_0_bits_is_rvc] => :_dispatcher_io_dis_uops_0_0_bits_is_rvc
  port [:dispatcher, :io_dis_uops_0_0_bits_debug_pc] => :_dispatcher_io_dis_uops_0_0_bits_debug_pc
  port [:dispatcher, :io_dis_uops_0_0_bits_iq_type] => :_dispatcher_io_dis_uops_0_0_bits_iq_type
  port [:dispatcher, :io_dis_uops_0_0_bits_fu_code] => :_dispatcher_io_dis_uops_0_0_bits_fu_code
  port [:dispatcher, :io_dis_uops_0_0_bits_is_br] => :_dispatcher_io_dis_uops_0_0_bits_is_br
  port [:dispatcher, :io_dis_uops_0_0_bits_is_jalr] => :_dispatcher_io_dis_uops_0_0_bits_is_jalr
  port [:dispatcher, :io_dis_uops_0_0_bits_is_jal] => :_dispatcher_io_dis_uops_0_0_bits_is_jal
  port [:dispatcher, :io_dis_uops_0_0_bits_is_sfb] => :_dispatcher_io_dis_uops_0_0_bits_is_sfb
  port [:dispatcher, :io_dis_uops_0_0_bits_br_mask] => :_dispatcher_io_dis_uops_0_0_bits_br_mask
  port [:dispatcher, :io_dis_uops_0_0_bits_br_tag] => :_dispatcher_io_dis_uops_0_0_bits_br_tag
  port [:dispatcher, :io_dis_uops_0_0_bits_ftq_idx] => :_dispatcher_io_dis_uops_0_0_bits_ftq_idx
  port [:dispatcher, :io_dis_uops_0_0_bits_edge_inst] => :_dispatcher_io_dis_uops_0_0_bits_edge_inst
  port [:dispatcher, :io_dis_uops_0_0_bits_pc_lob] => :_dispatcher_io_dis_uops_0_0_bits_pc_lob
  port [:dispatcher, :io_dis_uops_0_0_bits_taken] => :_dispatcher_io_dis_uops_0_0_bits_taken
  port [:dispatcher, :io_dis_uops_0_0_bits_imm_packed] => :_dispatcher_io_dis_uops_0_0_bits_imm_packed
  port [:dispatcher, :io_dis_uops_0_0_bits_csr_addr] => :_dispatcher_io_dis_uops_0_0_bits_csr_addr
  port [:dispatcher, :io_dis_uops_0_0_bits_rob_idx] => :_dispatcher_io_dis_uops_0_0_bits_rob_idx
  port [:dispatcher, :io_dis_uops_0_0_bits_ldq_idx] => :_dispatcher_io_dis_uops_0_0_bits_ldq_idx
  port [:dispatcher, :io_dis_uops_0_0_bits_stq_idx] => :_dispatcher_io_dis_uops_0_0_bits_stq_idx
  port [:dispatcher, :io_dis_uops_0_0_bits_rxq_idx] => :_dispatcher_io_dis_uops_0_0_bits_rxq_idx
  port [:dispatcher, :io_dis_uops_0_0_bits_pdst] => :_dispatcher_io_dis_uops_0_0_bits_pdst
  port [:dispatcher, :io_dis_uops_0_0_bits_prs1] => :_dispatcher_io_dis_uops_0_0_bits_prs1
  port [:dispatcher, :io_dis_uops_0_0_bits_prs2] => :_dispatcher_io_dis_uops_0_0_bits_prs2
  port [:dispatcher, :io_dis_uops_0_0_bits_prs3] => :_dispatcher_io_dis_uops_0_0_bits_prs3
  port [:dispatcher, :io_dis_uops_0_0_bits_prs1_busy] => :_dispatcher_io_dis_uops_0_0_bits_prs1_busy
  port [:dispatcher, :io_dis_uops_0_0_bits_prs2_busy] => :_dispatcher_io_dis_uops_0_0_bits_prs2_busy
  port [:dispatcher, :io_dis_uops_0_0_bits_stale_pdst] => :_dispatcher_io_dis_uops_0_0_bits_stale_pdst
  port [:dispatcher, :io_dis_uops_0_0_bits_exception] => :_dispatcher_io_dis_uops_0_0_bits_exception
  port [:dispatcher, :io_dis_uops_0_0_bits_exc_cause] => :_dispatcher_io_dis_uops_0_0_bits_exc_cause
  port [:dispatcher, :io_dis_uops_0_0_bits_bypassable] => :_dispatcher_io_dis_uops_0_0_bits_bypassable
  port [:dispatcher, :io_dis_uops_0_0_bits_mem_cmd] => :_dispatcher_io_dis_uops_0_0_bits_mem_cmd
  port [:dispatcher, :io_dis_uops_0_0_bits_mem_size] => :_dispatcher_io_dis_uops_0_0_bits_mem_size
  port [:dispatcher, :io_dis_uops_0_0_bits_mem_signed] => :_dispatcher_io_dis_uops_0_0_bits_mem_signed
  port [:dispatcher, :io_dis_uops_0_0_bits_is_fence] => :_dispatcher_io_dis_uops_0_0_bits_is_fence
  port [:dispatcher, :io_dis_uops_0_0_bits_is_fencei] => :_dispatcher_io_dis_uops_0_0_bits_is_fencei
  port [:dispatcher, :io_dis_uops_0_0_bits_is_amo] => :_dispatcher_io_dis_uops_0_0_bits_is_amo
  port [:dispatcher, :io_dis_uops_0_0_bits_uses_ldq] => :_dispatcher_io_dis_uops_0_0_bits_uses_ldq
  port [:dispatcher, :io_dis_uops_0_0_bits_uses_stq] => :_dispatcher_io_dis_uops_0_0_bits_uses_stq
  port [:dispatcher, :io_dis_uops_0_0_bits_is_sys_pc2epc] => :_dispatcher_io_dis_uops_0_0_bits_is_sys_pc2epc
  port [:dispatcher, :io_dis_uops_0_0_bits_is_unique] => :_dispatcher_io_dis_uops_0_0_bits_is_unique
  port [:dispatcher, :io_dis_uops_0_0_bits_flush_on_commit] => :_dispatcher_io_dis_uops_0_0_bits_flush_on_commit
  port [:dispatcher, :io_dis_uops_0_0_bits_ldst_is_rs1] => :_dispatcher_io_dis_uops_0_0_bits_ldst_is_rs1
  port [:dispatcher, :io_dis_uops_0_0_bits_ldst] => :_dispatcher_io_dis_uops_0_0_bits_ldst
  port [:dispatcher, :io_dis_uops_0_0_bits_lrs1] => :_dispatcher_io_dis_uops_0_0_bits_lrs1
  port [:dispatcher, :io_dis_uops_0_0_bits_lrs2] => :_dispatcher_io_dis_uops_0_0_bits_lrs2
  port [:dispatcher, :io_dis_uops_0_0_bits_lrs3] => :_dispatcher_io_dis_uops_0_0_bits_lrs3
  port [:dispatcher, :io_dis_uops_0_0_bits_ldst_val] => :_dispatcher_io_dis_uops_0_0_bits_ldst_val
  port [:dispatcher, :io_dis_uops_0_0_bits_dst_rtype] => :_dispatcher_io_dis_uops_0_0_bits_dst_rtype
  port [:dispatcher, :io_dis_uops_0_0_bits_lrs1_rtype] => :_dispatcher_io_dis_uops_0_0_bits_lrs1_rtype
  port [:dispatcher, :io_dis_uops_0_0_bits_lrs2_rtype] => :_dispatcher_io_dis_uops_0_0_bits_lrs2_rtype
  port [:dispatcher, :io_dis_uops_0_0_bits_frs3_en] => :_dispatcher_io_dis_uops_0_0_bits_frs3_en
  port [:dispatcher, :io_dis_uops_0_0_bits_fp_val] => :_dispatcher_io_dis_uops_0_0_bits_fp_val
  port [:dispatcher, :io_dis_uops_0_0_bits_fp_single] => :_dispatcher_io_dis_uops_0_0_bits_fp_single
  port [:dispatcher, :io_dis_uops_0_0_bits_xcpt_pf_if] => :_dispatcher_io_dis_uops_0_0_bits_xcpt_pf_if
  port [:dispatcher, :io_dis_uops_0_0_bits_xcpt_ae_if] => :_dispatcher_io_dis_uops_0_0_bits_xcpt_ae_if
  port [:dispatcher, :io_dis_uops_0_0_bits_xcpt_ma_if] => :_dispatcher_io_dis_uops_0_0_bits_xcpt_ma_if
  port [:dispatcher, :io_dis_uops_0_0_bits_bp_debug_if] => :_dispatcher_io_dis_uops_0_0_bits_bp_debug_if
  port [:dispatcher, :io_dis_uops_0_0_bits_bp_xcpt_if] => :_dispatcher_io_dis_uops_0_0_bits_bp_xcpt_if
  port [:dispatcher, :io_dis_uops_0_0_bits_debug_fsrc] => :_dispatcher_io_dis_uops_0_0_bits_debug_fsrc
  port [:dispatcher, :io_dis_uops_0_0_bits_debug_tsrc] => :_dispatcher_io_dis_uops_0_0_bits_debug_tsrc

  instance :iregfile, RegisterFileSynthesizable1
  port :clock => [:iregfile, :clock]
  port :reset => [:iregfile, :reset]
  port :_iregister_read_io_rf_read_ports_0_addr => [:iregfile, :io_read_ports_0_addr]
  port [:iregfile, :io_read_ports_0_data] => :_iregfile_io_read_ports_0_data
  port :_iregister_read_io_rf_read_ports_1_addr => [:iregfile, :io_read_ports_1_addr]
  port [:iregfile, :io_read_ports_1_data] => :_iregfile_io_read_ports_1_data
  port :_iregister_read_io_rf_read_ports_2_addr => [:iregfile, :io_read_ports_2_addr]
  port [:iregfile, :io_read_ports_2_data] => :_iregfile_io_read_ports_2_data
  port :_iregister_read_io_rf_read_ports_3_addr => [:iregfile, :io_read_ports_3_addr]
  port [:iregfile, :io_read_ports_3_data] => :_iregfile_io_read_ports_3_data
  port :iregfile_io_write_ports_0_valid => [:iregfile, :io_write_ports_0_valid]
  port :_ll_wbarb_io_out_bits_uop_pdst => [:iregfile, :io_write_ports_0_bits_addr]
  port :_ll_wbarb_io_out_bits_data => [:iregfile, :io_write_ports_0_bits_data]
  port :iregfile_io_write_ports_1_valid => [:iregfile, :io_write_ports_1_valid]
  port :_alu_exe_unit_io_iresp_bits_uop_pdst => [:iregfile, :io_write_ports_1_bits_addr]
  port :iregfile_io_write_ports_1_bits_data => [:iregfile, :io_write_ports_1_bits_data]

  instance :ll_wbarb, Arbiter2ExeUnitResp2
  port :_memExeUnit_io_ll_iresp_valid => [:ll_wbarb, :io_in_0_valid]
  port :_memExeUnit_io_ll_iresp_bits_uop_rob_idx => [:ll_wbarb, :io_in_0_bits_uop_rob_idx]
  port :_memExeUnit_io_ll_iresp_bits_uop_pdst => [:ll_wbarb, :io_in_0_bits_uop_pdst]
  port :_memExeUnit_io_ll_iresp_bits_uop_is_amo => [:ll_wbarb, :io_in_0_bits_uop_is_amo]
  port :_memExeUnit_io_ll_iresp_bits_uop_uses_stq => [:ll_wbarb, :io_in_0_bits_uop_uses_stq]
  port :_memExeUnit_io_ll_iresp_bits_uop_dst_rtype => [:ll_wbarb, :io_in_0_bits_uop_dst_rtype]
  port :ll_wbarb_io_in_0_bits_data => [:ll_wbarb, :io_in_0_bits_data]
  port [:ll_wbarb, :io_in_1_ready] => :_ll_wbarb_io_in_1_ready
  port :_FpPipeline_io_to_int_valid => [:ll_wbarb, :io_in_1_valid]
  port :_FpPipeline_io_to_int_bits_uop_rob_idx => [:ll_wbarb, :io_in_1_bits_uop_rob_idx]
  port :_FpPipeline_io_to_int_bits_uop_pdst => [:ll_wbarb, :io_in_1_bits_uop_pdst]
  port :_FpPipeline_io_to_int_bits_uop_is_amo => [:ll_wbarb, :io_in_1_bits_uop_is_amo]
  port :_FpPipeline_io_to_int_bits_uop_uses_stq => [:ll_wbarb, :io_in_1_bits_uop_uses_stq]
  port :_FpPipeline_io_to_int_bits_uop_dst_rtype => [:ll_wbarb, :io_in_1_bits_uop_dst_rtype]
  port :_FpPipeline_io_to_int_bits_data => [:ll_wbarb, :io_in_1_bits_data]
  port :_FpPipeline_io_to_int_bits_predicated => [:ll_wbarb, :io_in_1_bits_predicated]
  port [:ll_wbarb, :io_out_valid] => :_ll_wbarb_io_out_valid
  port [:ll_wbarb, :io_out_bits_uop_rob_idx] => :_ll_wbarb_io_out_bits_uop_rob_idx
  port [:ll_wbarb, :io_out_bits_uop_pdst] => :_ll_wbarb_io_out_bits_uop_pdst
  port [:ll_wbarb, :io_out_bits_uop_is_amo] => :_ll_wbarb_io_out_bits_uop_is_amo
  port [:ll_wbarb, :io_out_bits_uop_uses_stq] => :_ll_wbarb_io_out_bits_uop_uses_stq
  port [:ll_wbarb, :io_out_bits_uop_dst_rtype] => :_ll_wbarb_io_out_bits_uop_dst_rtype
  port [:ll_wbarb, :io_out_bits_data] => :_ll_wbarb_io_out_bits_data
  port [:ll_wbarb, :io_out_bits_predicated] => :_ll_wbarb_io_out_bits_predicated

  instance :iregister_read, RegisterRead1
  port :clock => [:iregister_read, :clock]
  port :reset => [:iregister_read, :reset]
  port :iregister_read_io_iss_valids_0 => [:iregister_read, :io_iss_valids_0]
  port :iregister_read_io_iss_valids_1 => [:iregister_read, :io_iss_valids_1]
  port :_mem_issue_unit_io_iss_uops_0_uopc => [:iregister_read, :io_iss_uops_0_uopc]
  port :_mem_issue_unit_io_iss_uops_0_inst => [:iregister_read, :io_iss_uops_0_inst]
  port :_mem_issue_unit_io_iss_uops_0_debug_inst => [:iregister_read, :io_iss_uops_0_debug_inst]
  port :_mem_issue_unit_io_iss_uops_0_is_rvc => [:iregister_read, :io_iss_uops_0_is_rvc]
  port :_mem_issue_unit_io_iss_uops_0_debug_pc => [:iregister_read, :io_iss_uops_0_debug_pc]
  port :_mem_issue_unit_io_iss_uops_0_iq_type => [:iregister_read, :io_iss_uops_0_iq_type]
  port :_mem_issue_unit_io_iss_uops_0_fu_code => [:iregister_read, :io_iss_uops_0_fu_code]
  port :_mem_issue_unit_io_iss_uops_0_iw_state => [:iregister_read, :io_iss_uops_0_iw_state]
  port :_mem_issue_unit_io_iss_uops_0_is_br => [:iregister_read, :io_iss_uops_0_is_br]
  port :_mem_issue_unit_io_iss_uops_0_is_jalr => [:iregister_read, :io_iss_uops_0_is_jalr]
  port :_mem_issue_unit_io_iss_uops_0_is_jal => [:iregister_read, :io_iss_uops_0_is_jal]
  port :_mem_issue_unit_io_iss_uops_0_is_sfb => [:iregister_read, :io_iss_uops_0_is_sfb]
  port :_mem_issue_unit_io_iss_uops_0_br_mask => [:iregister_read, :io_iss_uops_0_br_mask]
  port :_mem_issue_unit_io_iss_uops_0_br_tag => [:iregister_read, :io_iss_uops_0_br_tag]
  port :_mem_issue_unit_io_iss_uops_0_ftq_idx => [:iregister_read, :io_iss_uops_0_ftq_idx]
  port :_mem_issue_unit_io_iss_uops_0_edge_inst => [:iregister_read, :io_iss_uops_0_edge_inst]
  port :_mem_issue_unit_io_iss_uops_0_pc_lob => [:iregister_read, :io_iss_uops_0_pc_lob]
  port :_mem_issue_unit_io_iss_uops_0_taken => [:iregister_read, :io_iss_uops_0_taken]
  port :_mem_issue_unit_io_iss_uops_0_imm_packed => [:iregister_read, :io_iss_uops_0_imm_packed]
  port :_mem_issue_unit_io_iss_uops_0_csr_addr => [:iregister_read, :io_iss_uops_0_csr_addr]
  port :_mem_issue_unit_io_iss_uops_0_rob_idx => [:iregister_read, :io_iss_uops_0_rob_idx]
  port :_mem_issue_unit_io_iss_uops_0_ldq_idx => [:iregister_read, :io_iss_uops_0_ldq_idx]
  port :_mem_issue_unit_io_iss_uops_0_stq_idx => [:iregister_read, :io_iss_uops_0_stq_idx]
  port :_mem_issue_unit_io_iss_uops_0_rxq_idx => [:iregister_read, :io_iss_uops_0_rxq_idx]
  port :_mem_issue_unit_io_iss_uops_0_pdst => [:iregister_read, :io_iss_uops_0_pdst]
  port :_mem_issue_unit_io_iss_uops_0_prs1 => [:iregister_read, :io_iss_uops_0_prs1]
  port :_mem_issue_unit_io_iss_uops_0_prs2 => [:iregister_read, :io_iss_uops_0_prs2]
  port :_mem_issue_unit_io_iss_uops_0_prs3 => [:iregister_read, :io_iss_uops_0_prs3]
  port :_mem_issue_unit_io_iss_uops_0_ppred => [:iregister_read, :io_iss_uops_0_ppred]
  port :_mem_issue_unit_io_iss_uops_0_prs1_busy => [:iregister_read, :io_iss_uops_0_prs1_busy]
  port :_mem_issue_unit_io_iss_uops_0_prs2_busy => [:iregister_read, :io_iss_uops_0_prs2_busy]
  port :_mem_issue_unit_io_iss_uops_0_prs3_busy => [:iregister_read, :io_iss_uops_0_prs3_busy]
  port :_mem_issue_unit_io_iss_uops_0_ppred_busy => [:iregister_read, :io_iss_uops_0_ppred_busy]
  port :_mem_issue_unit_io_iss_uops_0_stale_pdst => [:iregister_read, :io_iss_uops_0_stale_pdst]
  port :_mem_issue_unit_io_iss_uops_0_exception => [:iregister_read, :io_iss_uops_0_exception]
  port :_mem_issue_unit_io_iss_uops_0_exc_cause => [:iregister_read, :io_iss_uops_0_exc_cause]
  port :_mem_issue_unit_io_iss_uops_0_bypassable => [:iregister_read, :io_iss_uops_0_bypassable]
  port :_mem_issue_unit_io_iss_uops_0_mem_cmd => [:iregister_read, :io_iss_uops_0_mem_cmd]
  port :_mem_issue_unit_io_iss_uops_0_mem_size => [:iregister_read, :io_iss_uops_0_mem_size]
  port :_mem_issue_unit_io_iss_uops_0_mem_signed => [:iregister_read, :io_iss_uops_0_mem_signed]
  port :_mem_issue_unit_io_iss_uops_0_is_fence => [:iregister_read, :io_iss_uops_0_is_fence]
  port :_mem_issue_unit_io_iss_uops_0_is_fencei => [:iregister_read, :io_iss_uops_0_is_fencei]
  port :_mem_issue_unit_io_iss_uops_0_is_amo => [:iregister_read, :io_iss_uops_0_is_amo]
  port :_mem_issue_unit_io_iss_uops_0_uses_ldq => [:iregister_read, :io_iss_uops_0_uses_ldq]
  port :_mem_issue_unit_io_iss_uops_0_uses_stq => [:iregister_read, :io_iss_uops_0_uses_stq]
  port :_mem_issue_unit_io_iss_uops_0_is_sys_pc2epc => [:iregister_read, :io_iss_uops_0_is_sys_pc2epc]
  port :_mem_issue_unit_io_iss_uops_0_is_unique => [:iregister_read, :io_iss_uops_0_is_unique]
  port :_mem_issue_unit_io_iss_uops_0_flush_on_commit => [:iregister_read, :io_iss_uops_0_flush_on_commit]
  port :_mem_issue_unit_io_iss_uops_0_ldst_is_rs1 => [:iregister_read, :io_iss_uops_0_ldst_is_rs1]
  port :_mem_issue_unit_io_iss_uops_0_ldst => [:iregister_read, :io_iss_uops_0_ldst]
  port :_mem_issue_unit_io_iss_uops_0_lrs1 => [:iregister_read, :io_iss_uops_0_lrs1]
  port :_mem_issue_unit_io_iss_uops_0_lrs2 => [:iregister_read, :io_iss_uops_0_lrs2]
  port :_mem_issue_unit_io_iss_uops_0_lrs3 => [:iregister_read, :io_iss_uops_0_lrs3]
  port :_mem_issue_unit_io_iss_uops_0_ldst_val => [:iregister_read, :io_iss_uops_0_ldst_val]
  port :_mem_issue_unit_io_iss_uops_0_dst_rtype => [:iregister_read, :io_iss_uops_0_dst_rtype]
  port :_mem_issue_unit_io_iss_uops_0_lrs1_rtype => [:iregister_read, :io_iss_uops_0_lrs1_rtype]
  port :_mem_issue_unit_io_iss_uops_0_lrs2_rtype => [:iregister_read, :io_iss_uops_0_lrs2_rtype]
  port :_mem_issue_unit_io_iss_uops_0_frs3_en => [:iregister_read, :io_iss_uops_0_frs3_en]
  port :_mem_issue_unit_io_iss_uops_0_fp_val => [:iregister_read, :io_iss_uops_0_fp_val]
  port :_mem_issue_unit_io_iss_uops_0_fp_single => [:iregister_read, :io_iss_uops_0_fp_single]
  port :_mem_issue_unit_io_iss_uops_0_xcpt_pf_if => [:iregister_read, :io_iss_uops_0_xcpt_pf_if]
  port :_mem_issue_unit_io_iss_uops_0_xcpt_ae_if => [:iregister_read, :io_iss_uops_0_xcpt_ae_if]
  port :_mem_issue_unit_io_iss_uops_0_xcpt_ma_if => [:iregister_read, :io_iss_uops_0_xcpt_ma_if]
  port :_mem_issue_unit_io_iss_uops_0_bp_debug_if => [:iregister_read, :io_iss_uops_0_bp_debug_if]
  port :_mem_issue_unit_io_iss_uops_0_bp_xcpt_if => [:iregister_read, :io_iss_uops_0_bp_xcpt_if]
  port :_mem_issue_unit_io_iss_uops_0_debug_fsrc => [:iregister_read, :io_iss_uops_0_debug_fsrc]
  port :_mem_issue_unit_io_iss_uops_0_debug_tsrc => [:iregister_read, :io_iss_uops_0_debug_tsrc]
  port :_int_issue_unit_io_iss_uops_0_uopc => [:iregister_read, :io_iss_uops_1_uopc]
  port :_int_issue_unit_io_iss_uops_0_inst => [:iregister_read, :io_iss_uops_1_inst]
  port :_int_issue_unit_io_iss_uops_0_debug_inst => [:iregister_read, :io_iss_uops_1_debug_inst]
  port :_int_issue_unit_io_iss_uops_0_is_rvc => [:iregister_read, :io_iss_uops_1_is_rvc]
  port :_int_issue_unit_io_iss_uops_0_debug_pc => [:iregister_read, :io_iss_uops_1_debug_pc]
  port :_int_issue_unit_io_iss_uops_0_iq_type => [:iregister_read, :io_iss_uops_1_iq_type]
  port :_int_issue_unit_io_iss_uops_0_fu_code => [:iregister_read, :io_iss_uops_1_fu_code]
  port :_int_issue_unit_io_iss_uops_0_iw_state => [:iregister_read, :io_iss_uops_1_iw_state]
  port :_int_issue_unit_io_iss_uops_0_is_br => [:iregister_read, :io_iss_uops_1_is_br]
  port :_int_issue_unit_io_iss_uops_0_is_jalr => [:iregister_read, :io_iss_uops_1_is_jalr]
  port :_int_issue_unit_io_iss_uops_0_is_jal => [:iregister_read, :io_iss_uops_1_is_jal]
  port :_int_issue_unit_io_iss_uops_0_is_sfb => [:iregister_read, :io_iss_uops_1_is_sfb]
  port :_int_issue_unit_io_iss_uops_0_br_mask => [:iregister_read, :io_iss_uops_1_br_mask]
  port :_int_issue_unit_io_iss_uops_0_br_tag => [:iregister_read, :io_iss_uops_1_br_tag]
  port :_int_issue_unit_io_iss_uops_0_ftq_idx => [:iregister_read, :io_iss_uops_1_ftq_idx]
  port :_int_issue_unit_io_iss_uops_0_edge_inst => [:iregister_read, :io_iss_uops_1_edge_inst]
  port :_int_issue_unit_io_iss_uops_0_pc_lob => [:iregister_read, :io_iss_uops_1_pc_lob]
  port :_int_issue_unit_io_iss_uops_0_taken => [:iregister_read, :io_iss_uops_1_taken]
  port :_int_issue_unit_io_iss_uops_0_imm_packed => [:iregister_read, :io_iss_uops_1_imm_packed]
  port :_int_issue_unit_io_iss_uops_0_csr_addr => [:iregister_read, :io_iss_uops_1_csr_addr]
  port :_int_issue_unit_io_iss_uops_0_rob_idx => [:iregister_read, :io_iss_uops_1_rob_idx]
  port :_int_issue_unit_io_iss_uops_0_ldq_idx => [:iregister_read, :io_iss_uops_1_ldq_idx]
  port :_int_issue_unit_io_iss_uops_0_stq_idx => [:iregister_read, :io_iss_uops_1_stq_idx]
  port :_int_issue_unit_io_iss_uops_0_rxq_idx => [:iregister_read, :io_iss_uops_1_rxq_idx]
  port :_int_issue_unit_io_iss_uops_0_pdst => [:iregister_read, :io_iss_uops_1_pdst]
  port :_int_issue_unit_io_iss_uops_0_prs1 => [:iregister_read, :io_iss_uops_1_prs1]
  port :_int_issue_unit_io_iss_uops_0_prs2 => [:iregister_read, :io_iss_uops_1_prs2]
  port :_int_issue_unit_io_iss_uops_0_prs3 => [:iregister_read, :io_iss_uops_1_prs3]
  port :_int_issue_unit_io_iss_uops_0_ppred => [:iregister_read, :io_iss_uops_1_ppred]
  port :_int_issue_unit_io_iss_uops_0_prs1_busy => [:iregister_read, :io_iss_uops_1_prs1_busy]
  port :_int_issue_unit_io_iss_uops_0_prs2_busy => [:iregister_read, :io_iss_uops_1_prs2_busy]
  port :_int_issue_unit_io_iss_uops_0_prs3_busy => [:iregister_read, :io_iss_uops_1_prs3_busy]
  port :_int_issue_unit_io_iss_uops_0_ppred_busy => [:iregister_read, :io_iss_uops_1_ppred_busy]
  port :_int_issue_unit_io_iss_uops_0_stale_pdst => [:iregister_read, :io_iss_uops_1_stale_pdst]
  port :_int_issue_unit_io_iss_uops_0_exception => [:iregister_read, :io_iss_uops_1_exception]
  port :_int_issue_unit_io_iss_uops_0_exc_cause => [:iregister_read, :io_iss_uops_1_exc_cause]
  port :_int_issue_unit_io_iss_uops_0_bypassable => [:iregister_read, :io_iss_uops_1_bypassable]
  port :_int_issue_unit_io_iss_uops_0_mem_cmd => [:iregister_read, :io_iss_uops_1_mem_cmd]
  port :_int_issue_unit_io_iss_uops_0_mem_size => [:iregister_read, :io_iss_uops_1_mem_size]
  port :_int_issue_unit_io_iss_uops_0_mem_signed => [:iregister_read, :io_iss_uops_1_mem_signed]
  port :_int_issue_unit_io_iss_uops_0_is_fence => [:iregister_read, :io_iss_uops_1_is_fence]
  port :_int_issue_unit_io_iss_uops_0_is_fencei => [:iregister_read, :io_iss_uops_1_is_fencei]
  port :_int_issue_unit_io_iss_uops_0_is_amo => [:iregister_read, :io_iss_uops_1_is_amo]
  port :_int_issue_unit_io_iss_uops_0_uses_ldq => [:iregister_read, :io_iss_uops_1_uses_ldq]
  port :_int_issue_unit_io_iss_uops_0_uses_stq => [:iregister_read, :io_iss_uops_1_uses_stq]
  port :_int_issue_unit_io_iss_uops_0_is_sys_pc2epc => [:iregister_read, :io_iss_uops_1_is_sys_pc2epc]
  port :_int_issue_unit_io_iss_uops_0_is_unique => [:iregister_read, :io_iss_uops_1_is_unique]
  port :_int_issue_unit_io_iss_uops_0_flush_on_commit => [:iregister_read, :io_iss_uops_1_flush_on_commit]
  port :_int_issue_unit_io_iss_uops_0_ldst_is_rs1 => [:iregister_read, :io_iss_uops_1_ldst_is_rs1]
  port :_int_issue_unit_io_iss_uops_0_ldst => [:iregister_read, :io_iss_uops_1_ldst]
  port :_int_issue_unit_io_iss_uops_0_lrs1 => [:iregister_read, :io_iss_uops_1_lrs1]
  port :_int_issue_unit_io_iss_uops_0_lrs2 => [:iregister_read, :io_iss_uops_1_lrs2]
  port :_int_issue_unit_io_iss_uops_0_lrs3 => [:iregister_read, :io_iss_uops_1_lrs3]
  port :_int_issue_unit_io_iss_uops_0_ldst_val => [:iregister_read, :io_iss_uops_1_ldst_val]
  port :_int_issue_unit_io_iss_uops_0_dst_rtype => [:iregister_read, :io_iss_uops_1_dst_rtype]
  port :_int_issue_unit_io_iss_uops_0_lrs1_rtype => [:iregister_read, :io_iss_uops_1_lrs1_rtype]
  port :_int_issue_unit_io_iss_uops_0_lrs2_rtype => [:iregister_read, :io_iss_uops_1_lrs2_rtype]
  port :_int_issue_unit_io_iss_uops_0_frs3_en => [:iregister_read, :io_iss_uops_1_frs3_en]
  port :_int_issue_unit_io_iss_uops_0_fp_val => [:iregister_read, :io_iss_uops_1_fp_val]
  port :_int_issue_unit_io_iss_uops_0_fp_single => [:iregister_read, :io_iss_uops_1_fp_single]
  port :_int_issue_unit_io_iss_uops_0_xcpt_pf_if => [:iregister_read, :io_iss_uops_1_xcpt_pf_if]
  port :_int_issue_unit_io_iss_uops_0_xcpt_ae_if => [:iregister_read, :io_iss_uops_1_xcpt_ae_if]
  port :_int_issue_unit_io_iss_uops_0_xcpt_ma_if => [:iregister_read, :io_iss_uops_1_xcpt_ma_if]
  port :_int_issue_unit_io_iss_uops_0_bp_debug_if => [:iregister_read, :io_iss_uops_1_bp_debug_if]
  port :_int_issue_unit_io_iss_uops_0_bp_xcpt_if => [:iregister_read, :io_iss_uops_1_bp_xcpt_if]
  port :_int_issue_unit_io_iss_uops_0_debug_fsrc => [:iregister_read, :io_iss_uops_1_debug_fsrc]
  port :_int_issue_unit_io_iss_uops_0_debug_tsrc => [:iregister_read, :io_iss_uops_1_debug_tsrc]
  port [:iregister_read, :io_rf_read_ports_0_addr] => :_iregister_read_io_rf_read_ports_0_addr
  port :_iregfile_io_read_ports_0_data => [:iregister_read, :io_rf_read_ports_0_data]
  port [:iregister_read, :io_rf_read_ports_1_addr] => :_iregister_read_io_rf_read_ports_1_addr
  port :_iregfile_io_read_ports_1_data => [:iregister_read, :io_rf_read_ports_1_data]
  port [:iregister_read, :io_rf_read_ports_2_addr] => :_iregister_read_io_rf_read_ports_2_addr
  port :_iregfile_io_read_ports_2_data => [:iregister_read, :io_rf_read_ports_2_data]
  port [:iregister_read, :io_rf_read_ports_3_addr] => :_iregister_read_io_rf_read_ports_3_addr
  port :_iregfile_io_read_ports_3_data => [:iregister_read, :io_rf_read_ports_3_data]
  port :_alu_exe_unit_io_bypass_0_valid => [:iregister_read, :io_bypass_0_valid]
  port :_alu_exe_unit_io_bypass_0_bits_uop_pdst => [:iregister_read, :io_bypass_0_bits_uop_pdst]
  port :_alu_exe_unit_io_bypass_0_bits_uop_dst_rtype => [:iregister_read, :io_bypass_0_bits_uop_dst_rtype]
  port :iregister_read_io_bypass_0_bits_data => [:iregister_read, :io_bypass_0_bits_data]
  port :_alu_exe_unit_io_bypass_1_valid => [:iregister_read, :io_bypass_1_valid]
  port :_alu_exe_unit_io_bypass_1_bits_uop_pdst => [:iregister_read, :io_bypass_1_bits_uop_pdst]
  port :_alu_exe_unit_io_bypass_1_bits_uop_dst_rtype => [:iregister_read, :io_bypass_1_bits_uop_dst_rtype]
  port :iregister_read_io_bypass_1_bits_data => [:iregister_read, :io_bypass_1_bits_data]
  port :_alu_exe_unit_io_bypass_2_valid => [:iregister_read, :io_bypass_2_valid]
  port :_alu_exe_unit_io_bypass_2_bits_uop_pdst => [:iregister_read, :io_bypass_2_bits_uop_pdst]
  port :_alu_exe_unit_io_bypass_2_bits_uop_dst_rtype => [:iregister_read, :io_bypass_2_bits_uop_dst_rtype]
  port :iregister_read_io_bypass_2_bits_data => [:iregister_read, :io_bypass_2_bits_data]
  port [:iregister_read, :io_exe_reqs_0_valid] => :_iregister_read_io_exe_reqs_0_valid
  port [:iregister_read, :io_exe_reqs_0_bits_uop_uopc] => :_iregister_read_io_exe_reqs_0_bits_uop_uopc
  port [:iregister_read, :io_exe_reqs_0_bits_uop_inst] => :_iregister_read_io_exe_reqs_0_bits_uop_inst
  port [:iregister_read, :io_exe_reqs_0_bits_uop_debug_inst] => :_iregister_read_io_exe_reqs_0_bits_uop_debug_inst
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_rvc] => :_iregister_read_io_exe_reqs_0_bits_uop_is_rvc
  port [:iregister_read, :io_exe_reqs_0_bits_uop_debug_pc] => :_iregister_read_io_exe_reqs_0_bits_uop_debug_pc
  port [:iregister_read, :io_exe_reqs_0_bits_uop_iq_type] => :_iregister_read_io_exe_reqs_0_bits_uop_iq_type
  port [:iregister_read, :io_exe_reqs_0_bits_uop_fu_code] => :_iregister_read_io_exe_reqs_0_bits_uop_fu_code
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_br_type] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_br_type
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_op1_sel] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op1_sel
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_op2_sel] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op2_sel
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_imm_sel] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_imm_sel
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_op_fcn] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_op_fcn
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_fcn_dw] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_fcn_dw
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_csr_cmd] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_csr_cmd
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_is_load] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_load
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_is_sta] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_sta
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ctrl_is_std] => :_iregister_read_io_exe_reqs_0_bits_uop_ctrl_is_std
  port [:iregister_read, :io_exe_reqs_0_bits_uop_iw_state] => :_iregister_read_io_exe_reqs_0_bits_uop_iw_state
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_br] => :_iregister_read_io_exe_reqs_0_bits_uop_is_br
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_jalr] => :_iregister_read_io_exe_reqs_0_bits_uop_is_jalr
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_jal] => :_iregister_read_io_exe_reqs_0_bits_uop_is_jal
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_sfb] => :_iregister_read_io_exe_reqs_0_bits_uop_is_sfb
  port [:iregister_read, :io_exe_reqs_0_bits_uop_br_mask] => :_iregister_read_io_exe_reqs_0_bits_uop_br_mask
  port [:iregister_read, :io_exe_reqs_0_bits_uop_br_tag] => :_iregister_read_io_exe_reqs_0_bits_uop_br_tag
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ftq_idx] => :_iregister_read_io_exe_reqs_0_bits_uop_ftq_idx
  port [:iregister_read, :io_exe_reqs_0_bits_uop_edge_inst] => :_iregister_read_io_exe_reqs_0_bits_uop_edge_inst
  port [:iregister_read, :io_exe_reqs_0_bits_uop_pc_lob] => :_iregister_read_io_exe_reqs_0_bits_uop_pc_lob
  port [:iregister_read, :io_exe_reqs_0_bits_uop_taken] => :_iregister_read_io_exe_reqs_0_bits_uop_taken
  port [:iregister_read, :io_exe_reqs_0_bits_uop_imm_packed] => :_iregister_read_io_exe_reqs_0_bits_uop_imm_packed
  port [:iregister_read, :io_exe_reqs_0_bits_uop_csr_addr] => :_iregister_read_io_exe_reqs_0_bits_uop_csr_addr
  port [:iregister_read, :io_exe_reqs_0_bits_uop_rob_idx] => :_iregister_read_io_exe_reqs_0_bits_uop_rob_idx
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ldq_idx] => :_iregister_read_io_exe_reqs_0_bits_uop_ldq_idx
  port [:iregister_read, :io_exe_reqs_0_bits_uop_stq_idx] => :_iregister_read_io_exe_reqs_0_bits_uop_stq_idx
  port [:iregister_read, :io_exe_reqs_0_bits_uop_rxq_idx] => :_iregister_read_io_exe_reqs_0_bits_uop_rxq_idx
  port [:iregister_read, :io_exe_reqs_0_bits_uop_pdst] => :_iregister_read_io_exe_reqs_0_bits_uop_pdst
  port [:iregister_read, :io_exe_reqs_0_bits_uop_prs1] => :_iregister_read_io_exe_reqs_0_bits_uop_prs1
  port [:iregister_read, :io_exe_reqs_0_bits_uop_prs2] => :_iregister_read_io_exe_reqs_0_bits_uop_prs2
  port [:iregister_read, :io_exe_reqs_0_bits_uop_prs3] => :_iregister_read_io_exe_reqs_0_bits_uop_prs3
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ppred] => :_iregister_read_io_exe_reqs_0_bits_uop_ppred
  port [:iregister_read, :io_exe_reqs_0_bits_uop_prs1_busy] => :_iregister_read_io_exe_reqs_0_bits_uop_prs1_busy
  port [:iregister_read, :io_exe_reqs_0_bits_uop_prs2_busy] => :_iregister_read_io_exe_reqs_0_bits_uop_prs2_busy
  port [:iregister_read, :io_exe_reqs_0_bits_uop_prs3_busy] => :_iregister_read_io_exe_reqs_0_bits_uop_prs3_busy
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ppred_busy] => :_iregister_read_io_exe_reqs_0_bits_uop_ppred_busy
  port [:iregister_read, :io_exe_reqs_0_bits_uop_stale_pdst] => :_iregister_read_io_exe_reqs_0_bits_uop_stale_pdst
  port [:iregister_read, :io_exe_reqs_0_bits_uop_exception] => :_iregister_read_io_exe_reqs_0_bits_uop_exception
  port [:iregister_read, :io_exe_reqs_0_bits_uop_exc_cause] => :_iregister_read_io_exe_reqs_0_bits_uop_exc_cause
  port [:iregister_read, :io_exe_reqs_0_bits_uop_bypassable] => :_iregister_read_io_exe_reqs_0_bits_uop_bypassable
  port [:iregister_read, :io_exe_reqs_0_bits_uop_mem_cmd] => :_iregister_read_io_exe_reqs_0_bits_uop_mem_cmd
  port [:iregister_read, :io_exe_reqs_0_bits_uop_mem_size] => :_iregister_read_io_exe_reqs_0_bits_uop_mem_size
  port [:iregister_read, :io_exe_reqs_0_bits_uop_mem_signed] => :_iregister_read_io_exe_reqs_0_bits_uop_mem_signed
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_fence] => :_iregister_read_io_exe_reqs_0_bits_uop_is_fence
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_fencei] => :_iregister_read_io_exe_reqs_0_bits_uop_is_fencei
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_amo] => :_iregister_read_io_exe_reqs_0_bits_uop_is_amo
  port [:iregister_read, :io_exe_reqs_0_bits_uop_uses_ldq] => :_iregister_read_io_exe_reqs_0_bits_uop_uses_ldq
  port [:iregister_read, :io_exe_reqs_0_bits_uop_uses_stq] => :_iregister_read_io_exe_reqs_0_bits_uop_uses_stq
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_sys_pc2epc] => :_iregister_read_io_exe_reqs_0_bits_uop_is_sys_pc2epc
  port [:iregister_read, :io_exe_reqs_0_bits_uop_is_unique] => :_iregister_read_io_exe_reqs_0_bits_uop_is_unique
  port [:iregister_read, :io_exe_reqs_0_bits_uop_flush_on_commit] => :_iregister_read_io_exe_reqs_0_bits_uop_flush_on_commit
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ldst_is_rs1] => :_iregister_read_io_exe_reqs_0_bits_uop_ldst_is_rs1
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ldst] => :_iregister_read_io_exe_reqs_0_bits_uop_ldst
  port [:iregister_read, :io_exe_reqs_0_bits_uop_lrs1] => :_iregister_read_io_exe_reqs_0_bits_uop_lrs1
  port [:iregister_read, :io_exe_reqs_0_bits_uop_lrs2] => :_iregister_read_io_exe_reqs_0_bits_uop_lrs2
  port [:iregister_read, :io_exe_reqs_0_bits_uop_lrs3] => :_iregister_read_io_exe_reqs_0_bits_uop_lrs3
  port [:iregister_read, :io_exe_reqs_0_bits_uop_ldst_val] => :_iregister_read_io_exe_reqs_0_bits_uop_ldst_val
  port [:iregister_read, :io_exe_reqs_0_bits_uop_dst_rtype] => :_iregister_read_io_exe_reqs_0_bits_uop_dst_rtype
  port [:iregister_read, :io_exe_reqs_0_bits_uop_lrs1_rtype] => :_iregister_read_io_exe_reqs_0_bits_uop_lrs1_rtype
  port [:iregister_read, :io_exe_reqs_0_bits_uop_lrs2_rtype] => :_iregister_read_io_exe_reqs_0_bits_uop_lrs2_rtype
  port [:iregister_read, :io_exe_reqs_0_bits_uop_frs3_en] => :_iregister_read_io_exe_reqs_0_bits_uop_frs3_en
  port [:iregister_read, :io_exe_reqs_0_bits_uop_fp_val] => :_iregister_read_io_exe_reqs_0_bits_uop_fp_val
  port [:iregister_read, :io_exe_reqs_0_bits_uop_fp_single] => :_iregister_read_io_exe_reqs_0_bits_uop_fp_single
  port [:iregister_read, :io_exe_reqs_0_bits_uop_xcpt_pf_if] => :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_pf_if
  port [:iregister_read, :io_exe_reqs_0_bits_uop_xcpt_ae_if] => :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_ae_if
  port [:iregister_read, :io_exe_reqs_0_bits_uop_xcpt_ma_if] => :_iregister_read_io_exe_reqs_0_bits_uop_xcpt_ma_if
  port [:iregister_read, :io_exe_reqs_0_bits_uop_bp_debug_if] => :_iregister_read_io_exe_reqs_0_bits_uop_bp_debug_if
  port [:iregister_read, :io_exe_reqs_0_bits_uop_bp_xcpt_if] => :_iregister_read_io_exe_reqs_0_bits_uop_bp_xcpt_if
  port [:iregister_read, :io_exe_reqs_0_bits_uop_debug_fsrc] => :_iregister_read_io_exe_reqs_0_bits_uop_debug_fsrc
  port [:iregister_read, :io_exe_reqs_0_bits_uop_debug_tsrc] => :_iregister_read_io_exe_reqs_0_bits_uop_debug_tsrc
  port [:iregister_read, :io_exe_reqs_0_bits_rs1_data] => :_iregister_read_io_exe_reqs_0_bits_rs1_data
  port [:iregister_read, :io_exe_reqs_0_bits_rs2_data] => :_iregister_read_io_exe_reqs_0_bits_rs2_data
  port [:iregister_read, :io_exe_reqs_1_valid] => :_iregister_read_io_exe_reqs_1_valid
  port [:iregister_read, :io_exe_reqs_1_bits_uop_uopc] => :_iregister_read_io_exe_reqs_1_bits_uop_uopc
  port [:iregister_read, :io_exe_reqs_1_bits_uop_inst] => :_iregister_read_io_exe_reqs_1_bits_uop_inst
  port [:iregister_read, :io_exe_reqs_1_bits_uop_debug_inst] => :_iregister_read_io_exe_reqs_1_bits_uop_debug_inst
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_rvc] => :_iregister_read_io_exe_reqs_1_bits_uop_is_rvc
  port [:iregister_read, :io_exe_reqs_1_bits_uop_debug_pc] => :_iregister_read_io_exe_reqs_1_bits_uop_debug_pc
  port [:iregister_read, :io_exe_reqs_1_bits_uop_iq_type] => :_iregister_read_io_exe_reqs_1_bits_uop_iq_type
  port [:iregister_read, :io_exe_reqs_1_bits_uop_fu_code] => :_iregister_read_io_exe_reqs_1_bits_uop_fu_code
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_br_type] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_br_type
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_op1_sel] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op1_sel
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_op2_sel] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op2_sel
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_imm_sel] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_imm_sel
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_op_fcn] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_op_fcn
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_fcn_dw] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_fcn_dw
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_csr_cmd] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_csr_cmd
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_is_load] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_load
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_is_sta] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_sta
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ctrl_is_std] => :_iregister_read_io_exe_reqs_1_bits_uop_ctrl_is_std
  port [:iregister_read, :io_exe_reqs_1_bits_uop_iw_state] => :_iregister_read_io_exe_reqs_1_bits_uop_iw_state
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_br] => :_iregister_read_io_exe_reqs_1_bits_uop_is_br
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_jalr] => :_iregister_read_io_exe_reqs_1_bits_uop_is_jalr
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_jal] => :_iregister_read_io_exe_reqs_1_bits_uop_is_jal
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_sfb] => :_iregister_read_io_exe_reqs_1_bits_uop_is_sfb
  port [:iregister_read, :io_exe_reqs_1_bits_uop_br_mask] => :_iregister_read_io_exe_reqs_1_bits_uop_br_mask
  port [:iregister_read, :io_exe_reqs_1_bits_uop_br_tag] => :_iregister_read_io_exe_reqs_1_bits_uop_br_tag
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ftq_idx] => :_iregister_read_io_exe_reqs_1_bits_uop_ftq_idx
  port [:iregister_read, :io_exe_reqs_1_bits_uop_edge_inst] => :_iregister_read_io_exe_reqs_1_bits_uop_edge_inst
  port [:iregister_read, :io_exe_reqs_1_bits_uop_pc_lob] => :_iregister_read_io_exe_reqs_1_bits_uop_pc_lob
  port [:iregister_read, :io_exe_reqs_1_bits_uop_taken] => :_iregister_read_io_exe_reqs_1_bits_uop_taken
  port [:iregister_read, :io_exe_reqs_1_bits_uop_imm_packed] => :_iregister_read_io_exe_reqs_1_bits_uop_imm_packed
  port [:iregister_read, :io_exe_reqs_1_bits_uop_csr_addr] => :_iregister_read_io_exe_reqs_1_bits_uop_csr_addr
  port [:iregister_read, :io_exe_reqs_1_bits_uop_rob_idx] => :_iregister_read_io_exe_reqs_1_bits_uop_rob_idx
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ldq_idx] => :_iregister_read_io_exe_reqs_1_bits_uop_ldq_idx
  port [:iregister_read, :io_exe_reqs_1_bits_uop_stq_idx] => :_iregister_read_io_exe_reqs_1_bits_uop_stq_idx
  port [:iregister_read, :io_exe_reqs_1_bits_uop_rxq_idx] => :_iregister_read_io_exe_reqs_1_bits_uop_rxq_idx
  port [:iregister_read, :io_exe_reqs_1_bits_uop_pdst] => :_iregister_read_io_exe_reqs_1_bits_uop_pdst
  port [:iregister_read, :io_exe_reqs_1_bits_uop_prs1] => :_iregister_read_io_exe_reqs_1_bits_uop_prs1
  port [:iregister_read, :io_exe_reqs_1_bits_uop_prs2] => :_iregister_read_io_exe_reqs_1_bits_uop_prs2
  port [:iregister_read, :io_exe_reqs_1_bits_uop_prs3] => :_iregister_read_io_exe_reqs_1_bits_uop_prs3
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ppred] => :_iregister_read_io_exe_reqs_1_bits_uop_ppred
  port [:iregister_read, :io_exe_reqs_1_bits_uop_prs1_busy] => :_iregister_read_io_exe_reqs_1_bits_uop_prs1_busy
  port [:iregister_read, :io_exe_reqs_1_bits_uop_prs2_busy] => :_iregister_read_io_exe_reqs_1_bits_uop_prs2_busy
  port [:iregister_read, :io_exe_reqs_1_bits_uop_prs3_busy] => :_iregister_read_io_exe_reqs_1_bits_uop_prs3_busy
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ppred_busy] => :_iregister_read_io_exe_reqs_1_bits_uop_ppred_busy
  port [:iregister_read, :io_exe_reqs_1_bits_uop_stale_pdst] => :_iregister_read_io_exe_reqs_1_bits_uop_stale_pdst
  port [:iregister_read, :io_exe_reqs_1_bits_uop_exception] => :_iregister_read_io_exe_reqs_1_bits_uop_exception
  port [:iregister_read, :io_exe_reqs_1_bits_uop_exc_cause] => :_iregister_read_io_exe_reqs_1_bits_uop_exc_cause
  port [:iregister_read, :io_exe_reqs_1_bits_uop_bypassable] => :_iregister_read_io_exe_reqs_1_bits_uop_bypassable
  port [:iregister_read, :io_exe_reqs_1_bits_uop_mem_cmd] => :_iregister_read_io_exe_reqs_1_bits_uop_mem_cmd
  port [:iregister_read, :io_exe_reqs_1_bits_uop_mem_size] => :_iregister_read_io_exe_reqs_1_bits_uop_mem_size
  port [:iregister_read, :io_exe_reqs_1_bits_uop_mem_signed] => :_iregister_read_io_exe_reqs_1_bits_uop_mem_signed
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_fence] => :_iregister_read_io_exe_reqs_1_bits_uop_is_fence
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_fencei] => :_iregister_read_io_exe_reqs_1_bits_uop_is_fencei
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_amo] => :_iregister_read_io_exe_reqs_1_bits_uop_is_amo
  port [:iregister_read, :io_exe_reqs_1_bits_uop_uses_ldq] => :_iregister_read_io_exe_reqs_1_bits_uop_uses_ldq
  port [:iregister_read, :io_exe_reqs_1_bits_uop_uses_stq] => :_iregister_read_io_exe_reqs_1_bits_uop_uses_stq
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_sys_pc2epc] => :_iregister_read_io_exe_reqs_1_bits_uop_is_sys_pc2epc
  port [:iregister_read, :io_exe_reqs_1_bits_uop_is_unique] => :_iregister_read_io_exe_reqs_1_bits_uop_is_unique
  port [:iregister_read, :io_exe_reqs_1_bits_uop_flush_on_commit] => :_iregister_read_io_exe_reqs_1_bits_uop_flush_on_commit
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ldst_is_rs1] => :_iregister_read_io_exe_reqs_1_bits_uop_ldst_is_rs1
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ldst] => :_iregister_read_io_exe_reqs_1_bits_uop_ldst
  port [:iregister_read, :io_exe_reqs_1_bits_uop_lrs1] => :_iregister_read_io_exe_reqs_1_bits_uop_lrs1
  port [:iregister_read, :io_exe_reqs_1_bits_uop_lrs2] => :_iregister_read_io_exe_reqs_1_bits_uop_lrs2
  port [:iregister_read, :io_exe_reqs_1_bits_uop_lrs3] => :_iregister_read_io_exe_reqs_1_bits_uop_lrs3
  port [:iregister_read, :io_exe_reqs_1_bits_uop_ldst_val] => :_iregister_read_io_exe_reqs_1_bits_uop_ldst_val
  port [:iregister_read, :io_exe_reqs_1_bits_uop_dst_rtype] => :_iregister_read_io_exe_reqs_1_bits_uop_dst_rtype
  port [:iregister_read, :io_exe_reqs_1_bits_uop_lrs1_rtype] => :_iregister_read_io_exe_reqs_1_bits_uop_lrs1_rtype
  port [:iregister_read, :io_exe_reqs_1_bits_uop_lrs2_rtype] => :_iregister_read_io_exe_reqs_1_bits_uop_lrs2_rtype
  port [:iregister_read, :io_exe_reqs_1_bits_uop_frs3_en] => :_iregister_read_io_exe_reqs_1_bits_uop_frs3_en
  port [:iregister_read, :io_exe_reqs_1_bits_uop_fp_val] => :_iregister_read_io_exe_reqs_1_bits_uop_fp_val
  port [:iregister_read, :io_exe_reqs_1_bits_uop_fp_single] => :_iregister_read_io_exe_reqs_1_bits_uop_fp_single
  port [:iregister_read, :io_exe_reqs_1_bits_uop_xcpt_pf_if] => :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_pf_if
  port [:iregister_read, :io_exe_reqs_1_bits_uop_xcpt_ae_if] => :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_ae_if
  port [:iregister_read, :io_exe_reqs_1_bits_uop_xcpt_ma_if] => :_iregister_read_io_exe_reqs_1_bits_uop_xcpt_ma_if
  port [:iregister_read, :io_exe_reqs_1_bits_uop_bp_debug_if] => :_iregister_read_io_exe_reqs_1_bits_uop_bp_debug_if
  port [:iregister_read, :io_exe_reqs_1_bits_uop_bp_xcpt_if] => :_iregister_read_io_exe_reqs_1_bits_uop_bp_xcpt_if
  port [:iregister_read, :io_exe_reqs_1_bits_uop_debug_fsrc] => :_iregister_read_io_exe_reqs_1_bits_uop_debug_fsrc
  port [:iregister_read, :io_exe_reqs_1_bits_uop_debug_tsrc] => :_iregister_read_io_exe_reqs_1_bits_uop_debug_tsrc
  port [:iregister_read, :io_exe_reqs_1_bits_rs1_data] => :_iregister_read_io_exe_reqs_1_bits_rs1_data
  port [:iregister_read, :io_exe_reqs_1_bits_rs2_data] => :_iregister_read_io_exe_reqs_1_bits_rs2_data
  port :iregister_read_io_kill_REG => [:iregister_read, :io_kill]
  port :b1_resolve_mask => [:iregister_read, :io_brupdate_b1_resolve_mask]
  port :b1_mispredict_mask => [:iregister_read, :io_brupdate_b1_mispredict_mask]

  instance :rob, Rob
  port :clock => [:rob, :clock]
  port :reset => [:rob, :reset]
  port :dis_fire_0 => [:rob, :io_enq_valids_0]
  port :_rename_stage_io_ren2_uops_0_uopc => [:rob, :io_enq_uops_0_uopc]
  port :_rename_stage_io_ren2_uops_0_debug_inst => [:rob, :io_enq_uops_0_debug_inst]
  port :_rename_stage_io_ren2_uops_0_is_rvc => [:rob, :io_enq_uops_0_is_rvc]
  port :_rename_stage_io_ren2_uops_0_is_br => [:rob, :io_enq_uops_0_is_br]
  port :_rename_stage_io_ren2_uops_0_is_jalr => [:rob, :io_enq_uops_0_is_jalr]
  port :_rename_stage_io_ren2_uops_0_is_jal => [:rob, :io_enq_uops_0_is_jal]
  port :_rename_stage_io_ren2_uops_0_br_mask => [:rob, :io_enq_uops_0_br_mask]
  port :_rename_stage_io_ren2_uops_0_ftq_idx => [:rob, :io_enq_uops_0_ftq_idx]
  port :_rename_stage_io_ren2_uops_0_edge_inst => [:rob, :io_enq_uops_0_edge_inst]
  port :_rename_stage_io_ren2_uops_0_pc_lob => [:rob, :io_enq_uops_0_pc_lob]
  port :_rob_io_rob_tail_idx => [:rob, :io_enq_uops_0_rob_idx]
  port :dis_uops_0_pdst => [:rob, :io_enq_uops_0_pdst]
  port :dis_uops_0_stale_pdst => [:rob, :io_enq_uops_0_stale_pdst]
  port :_rename_stage_io_ren2_uops_0_exception => [:rob, :io_enq_uops_0_exception]
  port :_rename_stage_io_ren2_uops_0_exc_cause => [:rob, :io_enq_uops_0_exc_cause]
  port :_rename_stage_io_ren2_uops_0_is_fence => [:rob, :io_enq_uops_0_is_fence]
  port :_rename_stage_io_ren2_uops_0_is_fencei => [:rob, :io_enq_uops_0_is_fencei]
  port :_rename_stage_io_ren2_uops_0_uses_ldq => [:rob, :io_enq_uops_0_uses_ldq]
  port :_rename_stage_io_ren2_uops_0_uses_stq => [:rob, :io_enq_uops_0_uses_stq]
  port :_rename_stage_io_ren2_uops_0_is_sys_pc2epc => [:rob, :io_enq_uops_0_is_sys_pc2epc]
  port :_rename_stage_io_ren2_uops_0_is_unique => [:rob, :io_enq_uops_0_is_unique]
  port :_rename_stage_io_ren2_uops_0_flush_on_commit => [:rob, :io_enq_uops_0_flush_on_commit]
  port :_rename_stage_io_ren2_uops_0_ldst => [:rob, :io_enq_uops_0_ldst]
  port :_rename_stage_io_ren2_uops_0_ldst_val => [:rob, :io_enq_uops_0_ldst_val]
  port :_rename_stage_io_ren2_uops_0_dst_rtype => [:rob, :io_enq_uops_0_dst_rtype]
  port :_rename_stage_io_ren2_uops_0_fp_val => [:rob, :io_enq_uops_0_fp_val]
  port :_rename_stage_io_ren2_uops_0_debug_fsrc => [:rob, :io_enq_uops_0_debug_fsrc]
  port :dis_stalls_0 => [:rob, :io_enq_partial_stall]
  port :io_ifu_get_pc_0_pc => [:rob, :io_xcpt_fetch_pc]
  port [:rob, :io_rob_tail_idx] => :_rob_io_rob_tail_idx
  port [:rob, :io_rob_head_idx] => :io_lsu_rob_head_idx
  port :b1_resolve_mask => [:rob, :io_brupdate_b1_resolve_mask]
  port :b1_mispredict_mask => [:rob, :io_brupdate_b1_mispredict_mask]
  port :b2_uop_rob_idx => [:rob, :io_brupdate_b2_uop_rob_idx]
  port :b2_mispredict => [:rob, :io_brupdate_b2_mispredict]
  port :rob_io_wb_resps_0_valid => [:rob, :io_wb_resps_0_valid]
  port :_ll_wbarb_io_out_bits_uop_rob_idx => [:rob, :io_wb_resps_0_bits_uop_rob_idx]
  port :_ll_wbarb_io_out_bits_uop_pdst => [:rob, :io_wb_resps_0_bits_uop_pdst]
  port :_ll_wbarb_io_out_bits_predicated => [:rob, :io_wb_resps_0_bits_predicated]
  port :rob_io_wb_resps_1_valid => [:rob, :io_wb_resps_1_valid]
  port :_alu_exe_unit_io_iresp_bits_uop_rob_idx => [:rob, :io_wb_resps_1_bits_uop_rob_idx]
  port :_alu_exe_unit_io_iresp_bits_uop_pdst => [:rob, :io_wb_resps_1_bits_uop_pdst]
  port :_FpPipeline_io_wakeups_0_valid => [:rob, :io_wb_resps_2_valid]
  port :_FpPipeline_io_wakeups_0_bits_uop_rob_idx => [:rob, :io_wb_resps_2_bits_uop_rob_idx]
  port :_FpPipeline_io_wakeups_0_bits_uop_pdst => [:rob, :io_wb_resps_2_bits_uop_pdst]
  port :_FpPipeline_io_wakeups_0_bits_predicated => [:rob, :io_wb_resps_2_bits_predicated]
  port :_FpPipeline_io_wakeups_1_valid => [:rob, :io_wb_resps_3_valid]
  port :_FpPipeline_io_wakeups_1_bits_uop_rob_idx => [:rob, :io_wb_resps_3_bits_uop_rob_idx]
  port :_FpPipeline_io_wakeups_1_bits_uop_pdst => [:rob, :io_wb_resps_3_bits_uop_pdst]
  port :io_lsu_clr_bsy_0_valid => [:rob, :io_lsu_clr_bsy_0_valid]
  port :io_lsu_clr_bsy_0_bits => [:rob, :io_lsu_clr_bsy_0_bits]
  port :io_lsu_clr_bsy_1_valid => [:rob, :io_lsu_clr_bsy_1_valid]
  port :io_lsu_clr_bsy_1_bits => [:rob, :io_lsu_clr_bsy_1_bits]
  port :_FpPipeline_io_wakeups_0_bits_fflags_valid => [:rob, :io_fflags_0_valid]
  port :_FpPipeline_io_wakeups_0_bits_fflags_bits_uop_rob_idx => [:rob, :io_fflags_0_bits_uop_rob_idx]
  port :_FpPipeline_io_wakeups_0_bits_fflags_bits_flags => [:rob, :io_fflags_0_bits_flags]
  port :_FpPipeline_io_wakeups_1_bits_fflags_valid => [:rob, :io_fflags_1_valid]
  port :_FpPipeline_io_wakeups_1_bits_fflags_bits_uop_rob_idx => [:rob, :io_fflags_1_bits_uop_rob_idx]
  port :_FpPipeline_io_wakeups_1_bits_fflags_bits_flags => [:rob, :io_fflags_1_bits_flags]
  port :io_lsu_lxcpt_valid => [:rob, :io_lxcpt_valid]
  port :io_lsu_lxcpt_bits_uop_br_mask => [:rob, :io_lxcpt_bits_uop_br_mask]
  port :io_lsu_lxcpt_bits_uop_rob_idx => [:rob, :io_lxcpt_bits_uop_rob_idx]
  port :io_lsu_lxcpt_bits_cause => [:rob, :io_lxcpt_bits_cause]
  port :io_lsu_lxcpt_bits_badvaddr => [:rob, :io_lxcpt_bits_badvaddr]
  port [:rob, :io_commit_valids_0] => :_rob_io_commit_valids_0
  port [:rob, :io_commit_arch_valids_0] => :_rob_io_commit_arch_valids_0
  port [:rob, :io_commit_uops_0_is_br] => :_rob_io_commit_uops_0_is_br
  port [:rob, :io_commit_uops_0_is_jalr] => :_rob_io_commit_uops_0_is_jalr
  port [:rob, :io_commit_uops_0_is_jal] => :_rob_io_commit_uops_0_is_jal
  port [:rob, :io_commit_uops_0_ftq_idx] => :_rob_io_commit_uops_0_ftq_idx
  port [:rob, :io_commit_uops_0_pdst] => :_rob_io_commit_uops_0_pdst
  port [:rob, :io_commit_uops_0_stale_pdst] => :_rob_io_commit_uops_0_stale_pdst
  port [:rob, :io_commit_uops_0_is_fencei] => :_rob_io_commit_uops_0_is_fencei
  port [:rob, :io_commit_uops_0_uses_ldq] => :io_lsu_commit_uops_0_uses_ldq
  port [:rob, :io_commit_uops_0_uses_stq] => :io_lsu_commit_uops_0_uses_stq
  port [:rob, :io_commit_uops_0_ldst] => :_rob_io_commit_uops_0_ldst
  port [:rob, :io_commit_uops_0_ldst_val] => :_rob_io_commit_uops_0_ldst_val
  port [:rob, :io_commit_uops_0_dst_rtype] => :_rob_io_commit_uops_0_dst_rtype
  port [:rob, :io_commit_uops_0_debug_fsrc] => :_rob_io_commit_uops_0_debug_fsrc
  port [:rob, :io_commit_fflags_valid] => :_rob_io_commit_fflags_valid
  port [:rob, :io_commit_fflags_bits] => :_rob_io_commit_fflags_bits
  port [:rob, :io_commit_rbk_valids_0] => :_rob_io_commit_rbk_valids_0
  port [:rob, :io_commit_rollback] => :_rob_io_commit_rollback
  port [:rob, :io_com_load_is_at_rob_head] => :io_lsu_commit_load_at_rob_head
  port [:rob, :io_com_xcpt_valid] => :_rob_io_com_xcpt_valid
  port [:rob, :io_com_xcpt_bits_ftq_idx] => :_rob_io_com_xcpt_bits_ftq_idx
  port [:rob, :io_com_xcpt_bits_edge_inst] => :_rob_io_com_xcpt_bits_edge_inst
  port [:rob, :io_com_xcpt_bits_pc_lob] => :_rob_io_com_xcpt_bits_pc_lob
  port [:rob, :io_com_xcpt_bits_cause] => :_rob_io_com_xcpt_bits_cause
  port [:rob, :io_com_xcpt_bits_badvaddr] => :_rob_io_com_xcpt_bits_badvaddr
  port :_csr_io_csr_stall => [:rob, :io_csr_stall]
  port [:rob, :io_flush_valid] => :_rob_io_flush_valid
  port [:rob, :io_flush_bits_ftq_idx] => :_rob_io_flush_bits_ftq_idx
  port [:rob, :io_flush_bits_edge_inst] => :_rob_io_flush_bits_edge_inst
  port [:rob, :io_flush_bits_is_rvc] => :_rob_io_flush_bits_is_rvc
  port [:rob, :io_flush_bits_pc_lob] => :_rob_io_flush_bits_pc_lob
  port [:rob, :io_flush_bits_flush_typ] => :_rob_io_flush_bits_flush_typ
  port [:rob, :io_empty] => :_rob_io_empty
  port [:rob, :io_ready] => :_rob_io_ready
  port [:rob, :io_flush_frontend] => :_rob_io_flush_frontend

  instance :csr, CsrFile
  port :clock => [:csr, :clock]
  port :reset => [:csr, :reset]
  port :clock => [:csr, :io_ungated_clock]
  port :io_interrupts_debug => [:csr, :io_interrupts_debug]
  port :io_interrupts_mtip => [:csr, :io_interrupts_mtip]
  port :io_interrupts_msip => [:csr, :io_interrupts_msip]
  port :io_interrupts_meip => [:csr, :io_interrupts_meip]
  port :io_interrupts_seip => [:csr, :io_interrupts_seip]
  port :io_hartid => [:csr, :io_hartid]
  port :_alu_exe_unit_io_iresp_bits_uop_csr_addr => [:csr, :io_rw_addr]
  port :csr_io_rw_cmd => [:csr, :io_rw_cmd]
  port [:csr, :io_rw_rdata] => :_csr_io_rw_rdata
  port :csr_io_rw_wdata => [:csr, :io_rw_wdata]
  port :_decode_units_0_io_csr_decode_inst => [:csr, :io_decode_0_inst]
  port [:csr, :io_decode_0_fp_illegal] => :_csr_io_decode_0_fp_illegal
  port [:csr, :io_decode_0_read_illegal] => :_csr_io_decode_0_read_illegal
  port [:csr, :io_decode_0_write_illegal] => :_csr_io_decode_0_write_illegal
  port [:csr, :io_decode_0_write_flush] => :_csr_io_decode_0_write_flush
  port [:csr, :io_decode_0_system_illegal] => :_csr_io_decode_0_system_illegal
  port [:csr, :io_csr_stall] => :_csr_io_csr_stall
  port [:csr, :io_singleStep] => :_csr_io_singleStep
  port [:csr, :io_status_debug] => :_csr_io_status_debug
  port [:csr, :io_status_dprv] => :io_ptw_status_dprv
  port [:csr, :io_status_prv] => :io_ptw_status_prv
  port [:csr, :io_status_mxr] => :io_ptw_status_mxr
  port [:csr, :io_status_sum] => :io_ptw_status_sum
  port [:csr, :io_ptbr_mode] => :io_ptw_ptbr_mode
  port [:csr, :io_ptbr_ppn] => :io_ptw_ptbr_ppn
  port [:csr, :io_evec] => :_csr_io_evec
  port :csr_io_exception_REG => [:csr, :io_exception]
  port :csr_io_retire_REG => [:csr, :io_retire]
  port :csr_io_cause_REG => [:csr, :io_cause]
  port :csr_io_pc => [:csr, :io_pc]
  port :csr_io_tval => [:csr, :io_tval]
  port [:csr, :io_fcsr_rm] => :_csr_io_fcsr_rm
  port :_rob_io_commit_fflags_valid => [:csr, :io_fcsr_flags_valid]
  port :_rob_io_commit_fflags_bits => [:csr, :io_fcsr_flags_bits]
  port :_rob_io_commit_fflags_valid => [:csr, :io_set_fs_dirty]
  port [:csr, :io_interrupt] => :_csr_io_interrupt
  port [:csr, :io_interrupt_cause] => :_csr_io_interrupt_cause
  port [:csr, :io_pmp_0_cfg_l] => :io_ptw_pmp_0_cfg_l
  port [:csr, :io_pmp_0_cfg_a] => :io_ptw_pmp_0_cfg_a
  port [:csr, :io_pmp_0_cfg_x] => :io_ptw_pmp_0_cfg_x
  port [:csr, :io_pmp_0_cfg_w] => :io_ptw_pmp_0_cfg_w
  port [:csr, :io_pmp_0_cfg_r] => :io_ptw_pmp_0_cfg_r
  port [:csr, :io_pmp_0_addr] => :io_ptw_pmp_0_addr
  port [:csr, :io_pmp_0_mask] => :io_ptw_pmp_0_mask
  port [:csr, :io_pmp_1_cfg_l] => :io_ptw_pmp_1_cfg_l
  port [:csr, :io_pmp_1_cfg_a] => :io_ptw_pmp_1_cfg_a
  port [:csr, :io_pmp_1_cfg_x] => :io_ptw_pmp_1_cfg_x
  port [:csr, :io_pmp_1_cfg_w] => :io_ptw_pmp_1_cfg_w
  port [:csr, :io_pmp_1_cfg_r] => :io_ptw_pmp_1_cfg_r
  port [:csr, :io_pmp_1_addr] => :io_ptw_pmp_1_addr
  port [:csr, :io_pmp_1_mask] => :io_ptw_pmp_1_mask
  port [:csr, :io_pmp_2_cfg_l] => :io_ptw_pmp_2_cfg_l
  port [:csr, :io_pmp_2_cfg_a] => :io_ptw_pmp_2_cfg_a
  port [:csr, :io_pmp_2_cfg_x] => :io_ptw_pmp_2_cfg_x
  port [:csr, :io_pmp_2_cfg_w] => :io_ptw_pmp_2_cfg_w
  port [:csr, :io_pmp_2_cfg_r] => :io_ptw_pmp_2_cfg_r
  port [:csr, :io_pmp_2_addr] => :io_ptw_pmp_2_addr
  port [:csr, :io_pmp_2_mask] => :io_ptw_pmp_2_mask
  port [:csr, :io_pmp_3_cfg_l] => :io_ptw_pmp_3_cfg_l
  port [:csr, :io_pmp_3_cfg_a] => :io_ptw_pmp_3_cfg_a
  port [:csr, :io_pmp_3_cfg_x] => :io_ptw_pmp_3_cfg_x
  port [:csr, :io_pmp_3_cfg_w] => :io_ptw_pmp_3_cfg_w
  port [:csr, :io_pmp_3_cfg_r] => :io_ptw_pmp_3_cfg_r
  port [:csr, :io_pmp_3_addr] => :io_ptw_pmp_3_addr
  port [:csr, :io_pmp_3_mask] => :io_ptw_pmp_3_mask
  port [:csr, :io_pmp_4_cfg_l] => :io_ptw_pmp_4_cfg_l
  port [:csr, :io_pmp_4_cfg_a] => :io_ptw_pmp_4_cfg_a
  port [:csr, :io_pmp_4_cfg_x] => :io_ptw_pmp_4_cfg_x
  port [:csr, :io_pmp_4_cfg_w] => :io_ptw_pmp_4_cfg_w
  port [:csr, :io_pmp_4_cfg_r] => :io_ptw_pmp_4_cfg_r
  port [:csr, :io_pmp_4_addr] => :io_ptw_pmp_4_addr
  port [:csr, :io_pmp_4_mask] => :io_ptw_pmp_4_mask
  port [:csr, :io_pmp_5_cfg_l] => :io_ptw_pmp_5_cfg_l
  port [:csr, :io_pmp_5_cfg_a] => :io_ptw_pmp_5_cfg_a
  port [:csr, :io_pmp_5_cfg_x] => :io_ptw_pmp_5_cfg_x
  port [:csr, :io_pmp_5_cfg_w] => :io_ptw_pmp_5_cfg_w
  port [:csr, :io_pmp_5_cfg_r] => :io_ptw_pmp_5_cfg_r
  port [:csr, :io_pmp_5_addr] => :io_ptw_pmp_5_addr
  port [:csr, :io_pmp_5_mask] => :io_ptw_pmp_5_mask
  port [:csr, :io_pmp_6_cfg_l] => :io_ptw_pmp_6_cfg_l
  port [:csr, :io_pmp_6_cfg_a] => :io_ptw_pmp_6_cfg_a
  port [:csr, :io_pmp_6_cfg_x] => :io_ptw_pmp_6_cfg_x
  port [:csr, :io_pmp_6_cfg_w] => :io_ptw_pmp_6_cfg_w
  port [:csr, :io_pmp_6_cfg_r] => :io_ptw_pmp_6_cfg_r
  port [:csr, :io_pmp_6_addr] => :io_ptw_pmp_6_addr
  port [:csr, :io_pmp_6_mask] => :io_ptw_pmp_6_mask
  port [:csr, :io_pmp_7_cfg_l] => :io_ptw_pmp_7_cfg_l
  port [:csr, :io_pmp_7_cfg_a] => :io_ptw_pmp_7_cfg_a
  port [:csr, :io_pmp_7_cfg_x] => :io_ptw_pmp_7_cfg_x
  port [:csr, :io_pmp_7_cfg_w] => :io_ptw_pmp_7_cfg_w
  port [:csr, :io_pmp_7_cfg_r] => :io_ptw_pmp_7_cfg_r
  port [:csr, :io_pmp_7_addr] => :io_ptw_pmp_7_addr
  port [:csr, :io_pmp_7_mask] => :io_ptw_pmp_7_mask
  port [:csr, :io_counters_0_eventSel] => :_csr_io_counters_0_eventSel
  port :csr_io_counters_0_inc_REG => [:csr, :io_counters_0_inc]
  port [:csr, :io_counters_1_eventSel] => :_csr_io_counters_1_eventSel
  port :csr_io_counters_1_inc_REG => [:csr, :io_counters_1_inc]
  port [:csr, :io_customCSRs_0_value] => :_csr_io_customCSRs_0_value

  instance :ftq_arb, Arbiter3UInt4
  port :_rob_io_flush_valid => [:ftq_arb, :io_in_0_valid]
  port :_rob_io_flush_bits_ftq_idx => [:ftq_arb, :io_in_0_bits]
  port :jmp_pc_req_valid_REG => [:ftq_arb, :io_in_1_valid]
  port :jmp_pc_req_bits_REG => [:ftq_arb, :io_in_1_bits]
  port [:ftq_arb, :io_in_2_ready] => :_ftq_arb_io_in_2_ready
  port :_decode_units_0_io_deq_uop_ftq_idx => [:ftq_arb, :io_in_2_bits]
  port [:ftq_arb, :io_out_bits] => :io_ifu_get_pc_0_ftq_idx

  sequential clock: :clock do
    brinfos_0_uop_is_rvc <= _alu_exe_unit_io_brinfo_uop_is_rvc
    brinfos_0_uop_br_mask <= _alu_exe_unit_io_brinfo_uop_br_mask
    brinfos_0_uop_br_tag <= _alu_exe_unit_io_brinfo_uop_br_tag
    brinfos_0_uop_ftq_idx <= _alu_exe_unit_io_brinfo_uop_ftq_idx
    brinfos_0_uop_edge_inst <= _alu_exe_unit_io_brinfo_uop_edge_inst
    brinfos_0_uop_pc_lob <= _alu_exe_unit_io_brinfo_uop_pc_lob
    brinfos_0_uop_rob_idx <= _alu_exe_unit_io_brinfo_uop_rob_idx
    brinfos_0_uop_ldq_idx <= _alu_exe_unit_io_brinfo_uop_ldq_idx
    brinfos_0_uop_stq_idx <= _alu_exe_unit_io_brinfo_uop_stq_idx
    brinfos_0_valid <= (_alu_exe_unit_io_brinfo_valid & (~_rob_io_flush_valid))
    brinfos_0_mispredict <= _alu_exe_unit_io_brinfo_mispredict
    brinfos_0_taken <= _alu_exe_unit_io_brinfo_taken
    brinfos_0_cfi_type <= _alu_exe_unit_io_brinfo_cfi_type
    brinfos_0_pc_sel <= _alu_exe_unit_io_brinfo_pc_sel
    brinfos_0_target_offset <= _alu_exe_unit_io_brinfo_target_offset
    b2_uop_is_rvc <= brinfos_0_uop_is_rvc
    b2_uop_br_mask <= (brinfos_0_uop_br_mask & (~b1_resolve_mask))
    b2_uop_br_tag <= brinfos_0_uop_br_tag
    b2_uop_ftq_idx <= brinfos_0_uop_ftq_idx
    b2_uop_edge_inst <= brinfos_0_uop_edge_inst
    b2_uop_pc_lob <= brinfos_0_uop_pc_lob
    b2_uop_rob_idx <= brinfos_0_uop_rob_idx
    b2_uop_ldq_idx <= brinfos_0_uop_ldq_idx
    b2_uop_stq_idx <= brinfos_0_uop_stq_idx
    b2_mispredict <= _use_this_mispredict_T_1
    b2_taken <= brinfos_0_taken
    b2_cfi_type <= brinfos_0_cfi_type
    b2_pc_sel <= brinfos_0_pc_sel
    b2_jalr_target <= b2_jalr_target_REG
    b2_target_offset <= brinfos_0_target_offset
    b2_jalr_target_REG <= _alu_exe_unit_io_brinfo_jalr_target
    _csr_io_counters_0_inc_reg_1 = (reduce_and(_csr_io_counters_0_eventSel[1..0]) | (_csr_io_counters_0_eventSel[1..0] == lit(2, width: 2)))
    _csr_io_counters_0_inc_reg_2 = cat(
      io_ptw_perf_l2miss, io_lsu_perf_tlbMiss, io_ifu_perf_tlbMiss, io_lsu_perf_release,
      io_lsu_perf_acquire, io_ifu_perf_acquire
    )
    _csr_io_counters_0_inc_reg_3 = mux((_csr_io_counters_0_eventSel[1..0] == lit(1, width: 2)), reduce_or((_csr_io_counters_0_eventSel[11..9] & _GEN_7)), (_csr_io_counters_0_eventSel[8] & _rob_io_com_xcpt_valid))
    csr_io_counters_0_inc_REG <= mux(_csr_io_counters_0_inc_reg_1, reduce_or((_csr_io_counters_0_eventSel[13..8] & _csr_io_counters_0_inc_reg_2)), _csr_io_counters_0_inc_reg_3)
    _csr_io_counters_1_inc_reg_4 = (reduce_and(_csr_io_counters_1_eventSel[1..0]) | (_csr_io_counters_1_eventSel[1..0] == lit(2, width: 2)))
    _csr_io_counters_1_inc_reg_5 = mux((_csr_io_counters_1_eventSel[1..0] == lit(1, width: 2)), reduce_or((_csr_io_counters_1_eventSel[11..9] & _GEN_7)), (_csr_io_counters_1_eventSel[8] & _rob_io_com_xcpt_valid))
    csr_io_counters_1_inc_REG <= mux(_csr_io_counters_1_inc_reg_4, reduce_or((_csr_io_counters_1_eventSel[13..8] & _csr_io_counters_0_inc_reg_2)), _csr_io_counters_1_inc_reg_5)
    _debug_brs_0_6 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_0_T) & _rob_io_commit_uops_0_is_br)
    )
    debug_brs_0 <= (debug_brs_0 + _debug_brs_0_6).resize(64)
    _debug_brs_1_7 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_1_T) & _rob_io_commit_uops_0_is_br)
    )
    debug_brs_1 <= (debug_brs_1 + _debug_brs_1_7).resize(64)
    _debug_brs_2_8 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_2_T) & _rob_io_commit_uops_0_is_br)
    )
    debug_brs_2 <= (debug_brs_2 + _debug_brs_2_8).resize(64)
    _debug_brs_3_9 = ((_rob_io_commit_arch_valids_0 & reduce_and(_rob_io_commit_uops_0_debug_fsrc)) & _rob_io_commit_uops_0_is_br)
    debug_brs_3 <= (debug_brs_3 + cat(lit(0, width: 63), _debug_brs_3_9)).resize(64)
    _debug_jals_0_10 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_0_T) & _rob_io_commit_uops_0_is_jal)
    )
    debug_jals_0 <= (debug_jals_0 + _debug_jals_0_10).resize(64)
    _debug_jals_1_11 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_1_T) & _rob_io_commit_uops_0_is_jal)
    )
    debug_jals_1 <= (debug_jals_1 + _debug_jals_1_11).resize(64)
    _debug_jals_2_12 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_2_T) & _rob_io_commit_uops_0_is_jal)
    )
    debug_jals_2 <= (debug_jals_2 + _debug_jals_2_12).resize(64)
    _debug_jals_3_13 = ((_rob_io_commit_arch_valids_0 & reduce_and(_rob_io_commit_uops_0_debug_fsrc)) & _rob_io_commit_uops_0_is_jal)
    debug_jals_3 <= (debug_jals_3 + cat(lit(0, width: 63), _debug_jals_3_13)).resize(64)
    _debug_jalrs_0_14 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_0_T) & _rob_io_commit_uops_0_is_jalr)
    )
    debug_jalrs_0 <= (debug_jalrs_0 + _debug_jalrs_0_14).resize(64)
    _debug_jalrs_1_15 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_1_T) & _rob_io_commit_uops_0_is_jalr)
    )
    debug_jalrs_1 <= (debug_jalrs_1 + _debug_jalrs_1_15).resize(64)
    _debug_jalrs_2_16 = cat(
      lit(0, width: 63),
      ((_rob_io_commit_arch_valids_0 & _debug_jalrs_2_T) & _rob_io_commit_uops_0_is_jalr)
    )
    debug_jalrs_2 <= (debug_jalrs_2 + _debug_jalrs_2_16).resize(64)
    _debug_jalrs_3_17 = ((_rob_io_commit_arch_valids_0 & reduce_and(_rob_io_commit_uops_0_debug_fsrc)) & _rob_io_commit_uops_0_is_jalr)
    debug_jalrs_3 <= (debug_jalrs_3 + cat(lit(0, width: 63), _debug_jalrs_3_17)).resize(64)
    io_ifu_flush_icache_REG <= ((dec_valids_0 & _decode_units_0_io_deq_uop_is_jalr) & _csr_io_status_debug)
    self.REG <= _rob_io_flush_valid
    flush_typ <= _rob_io_flush_bits_flush_typ
    io_ifu_redirect_pc_REG <= _csr_io_evec
    io_ifu_redirect_pc_REG_1 <= io_ifu_redirect_pc_REG
    flush_pc_REG <= _rob_io_flush_bits_pc_lob
    flush_pc_REG_1 <= _rob_io_flush_bits_edge_inst
    flush_pc_next_REG <= _rob_io_flush_bits_is_rvc
    io_ifu_redirect_ftq_idx_REG <= _rob_io_flush_bits_ftq_idx
    self.REG_1 <= _rob_io_flush_valid
    io_ifu_sfence_REG_valid <= _memExeUnit_io_lsu_io_req_bits_sfence_valid
    io_ifu_sfence_REG_bits_rs1 <= _memExeUnit_io_lsu_io_req_bits_sfence_bits_rs1
    io_ifu_sfence_REG_bits_rs2 <= _memExeUnit_io_lsu_io_req_bits_sfence_bits_rs2
    io_ifu_sfence_REG_bits_addr <= _memExeUnit_io_lsu_io_req_bits_sfence_bits_addr
    jmp_pc_req_valid_REG <= (_int_issue_unit_io_iss_valids_0 & (_int_issue_unit_io_iss_uops_0_fu_code == lit(2, width: 10)))
    jmp_pc_req_bits_REG <= _int_issue_unit_io_iss_uops_0_ftq_idx
    dec_brmask_logic_io_flush_pipeline_REG <= _rob_io_flush_valid
    self.REG_3 <= (dis_fire_0 & _rename_stage_io_ren2_uops_0_is_sys_pc2epc)
    io_ifu_commit_bits_REG <= _rename_stage_io_ren2_uops_0_ftq_idx
    pause_mem_REG <= loads_saturating
    self.REG_4 <= cat(
      lit(31, width: 5),
      (~(_int_issue_unit_io_iss_valids_0 & _int_issue_unit_io_iss_uops_0_fu_code[4])),
      lit(15, width: 4)
    )
    mem_issue_unit_io_flush_pipeline_REG <= _rob_io_flush_valid
    int_issue_unit_io_flush_pipeline_REG <= _rob_io_flush_valid
    iregister_read_io_kill_REG <= _rob_io_flush_valid
    csr_io_retire_REG <= _rob_io_commit_arch_valids_0
    csr_io_exception_REG <= _rob_io_com_xcpt_valid
    csr_io_pc_REG <= _rob_io_com_xcpt_bits_pc_lob
    csr_io_pc_REG_1 <= _rob_io_com_xcpt_bits_edge_inst
    csr_io_cause_REG <= _rob_io_com_xcpt_bits_cause
    _csr_io_tval_reg_18 = ((_rob_io_com_xcpt_bits_badvaddr[63..39] == lit(0, width: 25)) | reduce_and(_rob_io_com_xcpt_bits_badvaddr[63..39]))
    _csr_io_tval_reg_19 = mux(_csr_io_tval_reg_18, _rob_io_com_xcpt_bits_badvaddr[39], (~_rob_io_com_xcpt_bits_badvaddr[38]))
    csr_io_tval_REG <= cat(_csr_io_tval_reg_19, _rob_io_com_xcpt_bits_badvaddr[38..0])
    io_lsu_exception_REG <= _rob_io_flush_valid
    self.REG_5 <= _rob_io_flush_valid
    alu_exe_unit_io_req_bits_kill_REG <= _rob_io_flush_valid
    debug_tsc_reg <= mux(reset, lit(0, width: 64), (debug_tsc_reg + lit(1, width: 64)).resize(64))
    debug_irt_reg <= mux(reset, lit(0, width: 64), (debug_irt_reg + cat(lit(0, width: 63), _rob_io_commit_arch_valids_0)).resize(64))
    dec_finished_mask <= mux(reset, lit(0, width: 1), ((~(dec_ready | rename_stage_io_kill)) & (dec_ready | dec_finished_mask)))
    _saturating_loads_counter_20 = mux(loads_saturating, (saturating_loads_counter + lit(1, width: 5)).resize(5), lit(0, width: 5))
    saturating_loads_counter <= mux(reset, lit(0, width: 5), _saturating_loads_counter_20)
    small_0 <= mux(reset, lit(0, width: 5), mux(_GEN_6, lit(0, width: 5), nextSmall[4..0]))
    _large_0_21 = mux(_GEN_6, lit(0, width: 27), mux(nextSmall[5], (large_0 + lit(1, width: 27)).resize(27), large_0))
    large_0 <= mux(reset, lit(0, width: 27), _large_0_21)
  end

  behavior do
    _GEN <= cat(lit(0, width: 5), brinfos_0_uop_br_tag)
    b1_resolve_mask <= (cat(lit(0, width: 7), brinfos_0_valid) << _GEN)
    _use_this_mispredict_T_1 <= (brinfos_0_valid & brinfos_0_mispredict)
    b1_mispredict_mask <= (cat(lit(0, width: 7), _use_this_mispredict_T_1) << _GEN)
    __flush_pc_t_6_22 = (cat(io_ifu_get_pc_0_pc[39..6], lit(0, width: 6)) + cat(lit(0, width: 34), flush_pc_REG)).resize(40)
    _flush_pc_T_6 <= (__flush_pc_t_6_22 - cat(lit(0, width: 38), flush_pc_REG_1, lit(0, width: 1)))
    _GEN_0 <= (b2_mispredict & (~self.REG_1))
    _GEN_1 <= cat(io_ifu_get_pc_1_pc[39..6], b2_uop_pc_lob)
    __npc_t_2_23 = cat(
      lit(0, width: 37), mux((b2_uop_is_rvc | b2_uop_edge_inst), lit(2, width: 3), lit(4, width: 3))
    )
    _npc_T_2 <= (_GEN_1 + __npc_t_2_23).resize(40)
    _next_ghist_T <= (b2_cfi_type == lit(1, width: 3))
    use_same_ghist <= ((_next_ghist_T & (~b2_taken)) & (cat(io_ifu_get_pc_1_pc[39..6], lit(0, width: 6)) == cat(_npc_T_2[39..3], lit(0, width: 3))))
    _next_ghist_T_3 <= (io_ifu_get_pc_1_entry_cfi_idx_bits == b2_uop_pc_lob[2..1])
    next_ghist_cfi_idx_oh <= (lit(1, width: 4) << b2_uop_pc_lob[2..1])
    _GEN_2 <= (next_ghist_cfi_idx_oh[2..0] | next_ghist_cfi_idx_oh[3..1])
    _GEN_3 <= (_GEN_2[1..0] | next_ghist_cfi_idx_oh[3..2])
    _next_ghist_new_history_old_history_T_1 <= (_next_ghist_T & b2_taken)
    rename_stage_io_kill <= ((self.REG | _GEN_0) | reduce_or(cat(_rob_io_flush_frontend, b1_mispredict_mask)))
    dec_valids_0 <= ((io_ifu_fetchpacket_valid & io_ifu_fetchpacket_bits_uops_0_valid) & (~dec_finished_mask))
    _dec_ready_24 = ((dis_stalls_0 | _rob_io_commit_rollback) | ((_decode_units_0_io_deq_uop_exception & dec_valids_0) & (~_ftq_arb_io_in_2_ready)))
    _dec_ready_25 = (reduce_or(cat((_dec_ready_24 | _dec_brmask_logic_io_is_full_0), b1_mispredict_mask)) | b2_mispredict)
    dec_ready <= (dec_valids_0 & (~(dec_valids_0 & (_dec_ready_25 | rename_stage_io_kill))))
    _dis_uops_0_prs1_busy_T_2 <= (_rename_stage_io_ren2_uops_0_lrs1_rtype == lit(1, width: 2))
    _dis_uops_0_prs1_busy_T <= (_rename_stage_io_ren2_uops_0_lrs1_rtype == lit(0, width: 2))
    _dis_uops_0_prs1_26 = mux(_dis_uops_0_prs1_busy_T, _rename_stage_io_ren2_uops_0_prs1, _rename_stage_io_ren2_uops_0_lrs1)
    dis_uops_0_prs1 <= mux(_dis_uops_0_prs1_busy_T_2, _fp_rename_stage_io_ren2_uops_0_prs1, _dis_uops_0_prs1_26)
    _dis_uops_0_prs2_busy_T_2 <= (_rename_stage_io_ren2_uops_0_lrs2_rtype == lit(1, width: 2))
    dis_uops_0_prs2 <= mux(_dis_uops_0_prs2_busy_T_2, _fp_rename_stage_io_ren2_uops_0_prs2, _rename_stage_io_ren2_uops_0_prs2)
    _dis_uops_0_stale_pdst_T <= (_rename_stage_io_ren2_uops_0_dst_rtype == lit(1, width: 2))
    _dis_uops_0_pdst_27 = mux((_rename_stage_io_ren2_uops_0_dst_rtype == lit(0, width: 2)), _rename_stage_io_ren2_uops_0_pdst, lit(0, width: 6))
    dis_uops_0_pdst <= mux(_dis_uops_0_stale_pdst_T, _fp_rename_stage_io_ren2_uops_0_pdst, _dis_uops_0_pdst_27)
    dis_uops_0_stale_pdst <= mux(_dis_uops_0_stale_pdst_T, _fp_rename_stage_io_ren2_uops_0_stale_pdst, _rename_stage_io_ren2_uops_0_stale_pdst)
    dis_uops_0_prs1_busy <= ((_rename_stage_io_ren2_uops_0_prs1_busy & _dis_uops_0_prs1_busy_T) | (_fp_rename_stage_io_ren2_uops_0_prs1_busy & _dis_uops_0_prs1_busy_T_2))
    _dis_uops_0_prs2_busy_28 = (_rename_stage_io_ren2_uops_0_prs2_busy & (_rename_stage_io_ren2_uops_0_lrs2_rtype == lit(0, width: 2)))
    dis_uops_0_prs2_busy <= (_dis_uops_0_prs2_busy_28 | (_fp_rename_stage_io_ren2_uops_0_prs2_busy & _dis_uops_0_prs2_busy_T_2))
    dis_uops_0_prs3_busy <= (_fp_rename_stage_io_ren2_uops_0_prs3_busy & _rename_stage_io_ren2_uops_0_frs3_en)
    wait_for_empty_pipeline_0 <= ((_rename_stage_io_ren2_uops_0_is_unique | _csr_io_customCSRs_0_value[3]) & ((~_rob_io_empty) | (~io_lsu_fencei_rdy)))
    _dis_stalls_0_29 = ((((~_rob_io_ready) | _rename_stage_io_ren_stalls_0) | _fp_rename_stage_io_ren_stalls_0) | (io_lsu_ldq_full_0 & _rename_stage_io_ren2_uops_0_uses_ldq))
    _dis_stalls_0_30 = ((_dis_stalls_0_29 | (io_lsu_stq_full_0 & _rename_stage_io_ren2_uops_0_uses_stq)) | (~_dispatcher_io_ren_uops_0_ready))
    _dis_stalls_0_31 = (reduce_or(cat((_dis_stalls_0_30 | wait_for_empty_pipeline_0), b1_mispredict_mask)) | b2_mispredict)
    dis_stalls_0 <= (_rename_stage_io_ren2_mask_0 & (_dis_stalls_0_31 | rename_stage_io_kill))
    dis_fire_0 <= (_rename_stage_io_ren2_mask_0 & (~dis_stalls_0))
    _iregfile_io_write_ports_0_wport_valid_T <= (_ll_wbarb_io_out_bits_uop_dst_rtype == lit(0, width: 2))
    int_iss_wakeups_0_valid <= (_ll_wbarb_io_out_valid & _iregfile_io_write_ports_0_wport_valid_T)
    _rob_io_debug_wb_valids_1_T <= (_alu_exe_unit_io_iresp_bits_uop_dst_rtype != lit(2, width: 2))
    _iregister_read_io_iss_valids_1_T <= (_int_issue_unit_io_iss_uops_0_iw_p1_poisoned | _int_issue_unit_io_iss_uops_0_iw_p2_poisoned)
    _fast_wakeup_valid_32 = ((_int_issue_unit_io_iss_valids_0 & _int_issue_unit_io_iss_uops_0_bypassable) & (_int_issue_unit_io_iss_uops_0_dst_rtype == lit(0, width: 2)))
    fast_wakeup_valid <= ((_fast_wakeup_valid_32 & _int_issue_unit_io_iss_uops_0_ldst_val) & (~(io_lsu_ld_miss & _iregister_read_io_iss_valids_1_T)))
    _slow_wakeup_valid_33 = ((_alu_exe_unit_io_iresp_valid & _rob_io_debug_wb_valids_1_T) & (~_alu_exe_unit_io_iresp_bits_uop_bypassable))
    slow_wakeup_valid <= (_slow_wakeup_valid_33 & (~reduce_or(_alu_exe_unit_io_iresp_bits_uop_dst_rtype)))
    nextSmall <= (cat(lit(0, width: 1), small_0) + lit(1, width: 6)).resize(6)
    _GEN_6 <= ((_rob_io_commit_valids_0 | _csr_io_csr_stall) | reset)
    _GEN_7 <= cat(_rob_io_flush_valid, (b2_mispredict & (b2_cfi_type == lit(3, width: 3))), b2_mispredict)
    _debug_jalrs_0_T <= (_rob_io_commit_uops_0_debug_fsrc == lit(0, width: 2))
    _debug_jalrs_1_T <= (_rob_io_commit_uops_0_debug_fsrc == lit(1, width: 2))
    _debug_jalrs_2_T <= (_rob_io_commit_uops_0_debug_fsrc == lit(2, width: 2))
    loads_saturating <= (_mem_issue_unit_io_iss_valids_0 & _mem_issue_unit_io_iss_uops_0_uses_ldq)
    io_ifu_fetchpacket_ready <= dec_ready
    io_ifu_get_pc_1_ftq_idx <= brinfos_0_uop_ftq_idx
    io_ifu_sfence_valid <= io_ifu_sfence_REG_valid
    io_ifu_sfence_bits_rs1 <= io_ifu_sfence_REG_bits_rs1
    io_ifu_sfence_bits_rs2 <= io_ifu_sfence_REG_bits_rs2
    io_ifu_sfence_bits_addr <= io_ifu_sfence_REG_bits_addr
    io_ifu_brupdate_b2_uop_ftq_idx <= b2_uop_ftq_idx
    io_ifu_brupdate_b2_uop_pc_lob <= b2_uop_pc_lob
    io_ifu_brupdate_b2_mispredict <= b2_mispredict
    io_ifu_brupdate_b2_taken <= b2_taken
    io_ifu_redirect_flush <= rename_stage_io_kill
    io_ifu_redirect_val <= (self.REG | _GEN_0)
    _io_ifu_redirect_pc_34 = (_flush_pc_T_6 + cat(lit(0, width: 37), mux(flush_pc_next_REG, lit(2, width: 3), lit(4, width: 3)))).resize(40)
    _io_ifu_redirect_pc_35 = mux(flush_typ[0], mux((flush_typ == lit(3, width: 3)), io_ifu_redirect_pc_REG_1, _csr_io_evec), mux((flush_typ == lit(2, width: 3)), _flush_pc_T_6, _io_ifu_redirect_pc_34))
    _io_ifu_redirect_pc_36 = ((_GEN_1 + cat(b2_target_offset[20].replicate(19), b2_target_offset)).resize(40) + cat(b2_uop_edge_inst.replicate(39), lit(0, width: 1))).resize(40)
    _io_ifu_redirect_pc_37 = mux((b2_pc_sel == lit(0, width: 2)), _npc_T_2, mux((b2_cfi_type == lit(3, width: 3)), b2_jalr_target, _io_ifu_redirect_pc_36))
    io_ifu_redirect_pc <= mux(self.REG, _io_ifu_redirect_pc_35, _io_ifu_redirect_pc_37)
    io_ifu_redirect_ftq_idx <= mux(self.REG, io_ifu_redirect_ftq_idx_REG, b2_uop_ftq_idx)
    _io_ifu_redirect_ghist_old_history_38 = cat(
      reduce_and(b2_uop_pc_lob[2..1]), _GEN_2[2], _GEN_3[1],
      (_GEN_3[0] | reduce_and(b2_uop_pc_lob[2..1]))
    )
    _io_ifu_redirect_ghist_old_history_39 = ((io_ifu_get_pc_1_entry_br_mask & _io_ifu_redirect_ghist_old_history_38) & (~mux(_next_ghist_new_history_old_history_T_1, next_ghist_cfi_idx_oh, lit(0, width: 4))))
    _io_ifu_redirect_ghist_old_history_40 = (reduce_or(_io_ifu_redirect_ghist_old_history_39) | io_ifu_get_pc_1_ghist_current_saw_branch_not_taken)
    _io_ifu_redirect_ghist_old_history_41 = mux(_io_ifu_redirect_ghist_old_history_40, cat(io_ifu_get_pc_1_ghist_old_history[62..0], lit(0, width: 1)), io_ifu_get_pc_1_ghist_old_history)
    _io_ifu_redirect_ghist_old_history_42 = mux(_next_ghist_new_history_old_history_T_1, cat(io_ifu_get_pc_1_ghist_old_history[62..0], lit(1, width: 1)), _io_ifu_redirect_ghist_old_history_41)
    io_ifu_redirect_ghist_old_history <= mux(self.REG, lit(0, width: 64), mux(use_same_ghist, io_ifu_get_pc_1_ghist_old_history, _io_ifu_redirect_ghist_old_history_42))
    io_ifu_redirect_ghist_current_saw_branch_not_taken <= (self.REG | use_same_ghist)
    io_ifu_redirect_ghist_new_saw_branch_not_taken <= (((~self.REG) & use_same_ghist) & io_ifu_get_pc_1_ghist_new_saw_branch_not_taken)
    io_ifu_redirect_ghist_new_saw_branch_taken <= (((~self.REG) & use_same_ghist) & io_ifu_get_pc_1_ghist_new_saw_branch_taken)
    _io_ifu_redirect_ghist_ras_idx_43 = mux((io_ifu_get_pc_1_entry_cfi_is_ret & _next_ghist_T_3), (io_ifu_get_pc_1_ghist_ras_idx - lit(1, width: 5)), io_ifu_get_pc_1_ghist_ras_idx)
    _io_ifu_redirect_ghist_ras_idx_44 = mux((io_ifu_get_pc_1_entry_cfi_is_call & _next_ghist_T_3), (io_ifu_get_pc_1_ghist_ras_idx + lit(1, width: 5)).resize(5), _io_ifu_redirect_ghist_ras_idx_43)
    io_ifu_redirect_ghist_ras_idx <= mux(self.REG, io_ifu_get_pc_0_entry_ras_idx, mux(use_same_ghist, io_ifu_get_pc_1_ghist_ras_idx, _io_ifu_redirect_ghist_ras_idx_44))
    io_ifu_commit_valid <= ((self.REG_3 | _rob_io_commit_valids_0) | _rob_io_com_xcpt_valid)
    _io_ifu_commit_bits_45 = mux(self.REG_3, io_ifu_commit_bits_REG, mux(_rob_io_com_xcpt_valid, _rob_io_com_xcpt_bits_ftq_idx, _rob_io_commit_uops_0_ftq_idx))
    io_ifu_commit_bits <= cat(lit(0, width: 12), _io_ifu_commit_bits_45)
    io_ifu_flush_icache <= ((_rob_io_commit_arch_valids_0 & _rob_io_commit_uops_0_is_fencei) | io_ifu_flush_icache_REG)
    io_ptw_sfence_valid <= io_ifu_sfence_REG_valid
    io_ptw_sfence_bits_rs1 <= io_ifu_sfence_REG_bits_rs1
    io_ptw_sfence_bits_rs2 <= io_ifu_sfence_REG_bits_rs2
    io_ptw_sfence_bits_addr <= io_ifu_sfence_REG_bits_addr
    io_ptw_status_debug <= _csr_io_status_debug
    io_lsu_exe_0_req_bits_sfence_valid <= _memExeUnit_io_lsu_io_req_bits_sfence_valid
    io_lsu_exe_0_req_bits_sfence_bits_rs1 <= _memExeUnit_io_lsu_io_req_bits_sfence_bits_rs1
    io_lsu_exe_0_req_bits_sfence_bits_rs2 <= _memExeUnit_io_lsu_io_req_bits_sfence_bits_rs2
    io_lsu_exe_0_req_bits_sfence_bits_addr <= _memExeUnit_io_lsu_io_req_bits_sfence_bits_addr
    io_lsu_dis_uops_0_valid <= dis_fire_0
    io_lsu_dis_uops_0_bits_uopc <= _rename_stage_io_ren2_uops_0_uopc
    io_lsu_dis_uops_0_bits_inst <= _rename_stage_io_ren2_uops_0_inst
    io_lsu_dis_uops_0_bits_debug_inst <= _rename_stage_io_ren2_uops_0_debug_inst
    io_lsu_dis_uops_0_bits_is_rvc <= _rename_stage_io_ren2_uops_0_is_rvc
    io_lsu_dis_uops_0_bits_debug_pc <= _rename_stage_io_ren2_uops_0_debug_pc
    io_lsu_dis_uops_0_bits_iq_type <= _rename_stage_io_ren2_uops_0_iq_type
    io_lsu_dis_uops_0_bits_fu_code <= _rename_stage_io_ren2_uops_0_fu_code
    io_lsu_dis_uops_0_bits_is_br <= _rename_stage_io_ren2_uops_0_is_br
    io_lsu_dis_uops_0_bits_is_jalr <= _rename_stage_io_ren2_uops_0_is_jalr
    io_lsu_dis_uops_0_bits_is_jal <= _rename_stage_io_ren2_uops_0_is_jal
    io_lsu_dis_uops_0_bits_is_sfb <= _rename_stage_io_ren2_uops_0_is_sfb
    io_lsu_dis_uops_0_bits_br_mask <= _rename_stage_io_ren2_uops_0_br_mask
    io_lsu_dis_uops_0_bits_br_tag <= _rename_stage_io_ren2_uops_0_br_tag
    io_lsu_dis_uops_0_bits_ftq_idx <= _rename_stage_io_ren2_uops_0_ftq_idx
    io_lsu_dis_uops_0_bits_edge_inst <= _rename_stage_io_ren2_uops_0_edge_inst
    io_lsu_dis_uops_0_bits_pc_lob <= _rename_stage_io_ren2_uops_0_pc_lob
    io_lsu_dis_uops_0_bits_taken <= _rename_stage_io_ren2_uops_0_taken
    io_lsu_dis_uops_0_bits_imm_packed <= _rename_stage_io_ren2_uops_0_imm_packed
    io_lsu_dis_uops_0_bits_csr_addr <= _rename_stage_io_ren2_uops_0_csr_addr
    io_lsu_dis_uops_0_bits_rob_idx <= _rob_io_rob_tail_idx
    io_lsu_dis_uops_0_bits_ldq_idx <= io_lsu_dis_ldq_idx_0
    io_lsu_dis_uops_0_bits_stq_idx <= io_lsu_dis_stq_idx_0
    io_lsu_dis_uops_0_bits_rxq_idx <= _rename_stage_io_ren2_uops_0_rxq_idx
    io_lsu_dis_uops_0_bits_pdst <= dis_uops_0_pdst
    io_lsu_dis_uops_0_bits_prs1 <= dis_uops_0_prs1
    io_lsu_dis_uops_0_bits_prs2 <= dis_uops_0_prs2
    io_lsu_dis_uops_0_bits_prs3 <= _fp_rename_stage_io_ren2_uops_0_prs3
    io_lsu_dis_uops_0_bits_prs1_busy <= dis_uops_0_prs1_busy
    io_lsu_dis_uops_0_bits_prs2_busy <= dis_uops_0_prs2_busy
    io_lsu_dis_uops_0_bits_prs3_busy <= dis_uops_0_prs3_busy
    io_lsu_dis_uops_0_bits_stale_pdst <= dis_uops_0_stale_pdst
    io_lsu_dis_uops_0_bits_exception <= _rename_stage_io_ren2_uops_0_exception
    io_lsu_dis_uops_0_bits_exc_cause <= _rename_stage_io_ren2_uops_0_exc_cause
    io_lsu_dis_uops_0_bits_bypassable <= _rename_stage_io_ren2_uops_0_bypassable
    io_lsu_dis_uops_0_bits_mem_cmd <= _rename_stage_io_ren2_uops_0_mem_cmd
    io_lsu_dis_uops_0_bits_mem_size <= _rename_stage_io_ren2_uops_0_mem_size
    io_lsu_dis_uops_0_bits_mem_signed <= _rename_stage_io_ren2_uops_0_mem_signed
    io_lsu_dis_uops_0_bits_is_fence <= _rename_stage_io_ren2_uops_0_is_fence
    io_lsu_dis_uops_0_bits_is_fencei <= _rename_stage_io_ren2_uops_0_is_fencei
    io_lsu_dis_uops_0_bits_is_amo <= _rename_stage_io_ren2_uops_0_is_amo
    io_lsu_dis_uops_0_bits_uses_ldq <= _rename_stage_io_ren2_uops_0_uses_ldq
    io_lsu_dis_uops_0_bits_uses_stq <= _rename_stage_io_ren2_uops_0_uses_stq
    io_lsu_dis_uops_0_bits_is_sys_pc2epc <= _rename_stage_io_ren2_uops_0_is_sys_pc2epc
    io_lsu_dis_uops_0_bits_is_unique <= _rename_stage_io_ren2_uops_0_is_unique
    io_lsu_dis_uops_0_bits_flush_on_commit <= _rename_stage_io_ren2_uops_0_flush_on_commit
    io_lsu_dis_uops_0_bits_ldst_is_rs1 <= _rename_stage_io_ren2_uops_0_ldst_is_rs1
    io_lsu_dis_uops_0_bits_ldst <= _rename_stage_io_ren2_uops_0_ldst
    io_lsu_dis_uops_0_bits_lrs1 <= _rename_stage_io_ren2_uops_0_lrs1
    io_lsu_dis_uops_0_bits_lrs2 <= _rename_stage_io_ren2_uops_0_lrs2
    io_lsu_dis_uops_0_bits_lrs3 <= _rename_stage_io_ren2_uops_0_lrs3
    io_lsu_dis_uops_0_bits_ldst_val <= _rename_stage_io_ren2_uops_0_ldst_val
    io_lsu_dis_uops_0_bits_dst_rtype <= _rename_stage_io_ren2_uops_0_dst_rtype
    io_lsu_dis_uops_0_bits_lrs1_rtype <= _rename_stage_io_ren2_uops_0_lrs1_rtype
    io_lsu_dis_uops_0_bits_lrs2_rtype <= _rename_stage_io_ren2_uops_0_lrs2_rtype
    io_lsu_dis_uops_0_bits_frs3_en <= _rename_stage_io_ren2_uops_0_frs3_en
    io_lsu_dis_uops_0_bits_fp_val <= _rename_stage_io_ren2_uops_0_fp_val
    io_lsu_dis_uops_0_bits_fp_single <= _rename_stage_io_ren2_uops_0_fp_single
    io_lsu_dis_uops_0_bits_xcpt_pf_if <= _rename_stage_io_ren2_uops_0_xcpt_pf_if
    io_lsu_dis_uops_0_bits_xcpt_ae_if <= _rename_stage_io_ren2_uops_0_xcpt_ae_if
    io_lsu_dis_uops_0_bits_xcpt_ma_if <= _rename_stage_io_ren2_uops_0_xcpt_ma_if
    io_lsu_dis_uops_0_bits_bp_debug_if <= _rename_stage_io_ren2_uops_0_bp_debug_if
    io_lsu_dis_uops_0_bits_bp_xcpt_if <= _rename_stage_io_ren2_uops_0_bp_xcpt_if
    io_lsu_dis_uops_0_bits_debug_fsrc <= _rename_stage_io_ren2_uops_0_debug_fsrc
    io_lsu_dis_uops_0_bits_debug_tsrc <= _rename_stage_io_ren2_uops_0_debug_tsrc
    io_lsu_commit_valids_0 <= _rob_io_commit_valids_0
    io_lsu_fence_dmem <= (_rename_stage_io_ren2_mask_0 & wait_for_empty_pipeline_0)
    io_lsu_brupdate_b1_resolve_mask <= b1_resolve_mask
    io_lsu_brupdate_b1_mispredict_mask <= b1_mispredict_mask
    io_lsu_brupdate_b2_uop_ldq_idx <= b2_uop_ldq_idx
    io_lsu_brupdate_b2_uop_stq_idx <= b2_uop_stq_idx
    io_lsu_brupdate_b2_mispredict <= b2_mispredict
    io_lsu_exception <= io_lsu_exception_REG
    memExeUnit_io_req_bits_rs1_data <= cat(lit(0, width: 1), _iregister_read_io_exe_reqs_0_bits_rs1_data)
    memExeUnit_io_req_bits_rs2_data <= cat(lit(0, width: 1), _iregister_read_io_exe_reqs_0_bits_rs2_data)
    alu_exe_unit_io_req_bits_rs1_data <= cat(lit(0, width: 1), _iregister_read_io_exe_reqs_1_bits_rs1_data)
    alu_exe_unit_io_req_bits_rs2_data <= cat(lit(0, width: 1), _iregister_read_io_exe_reqs_1_bits_rs2_data)
    _dec_brmask_logic_io_is_branch_0_46 = ((_decode_units_0_io_deq_uop_is_br & (~_decode_units_0_io_deq_uop_is_sfb)) | _decode_units_0_io_deq_uop_is_jalr)
    dec_brmask_logic_io_is_branch_0 <= ((~dec_finished_mask) & _dec_brmask_logic_io_is_branch_0_46)
    dec_brmask_logic_io_will_fire_0 <= (dec_ready & _dec_brmask_logic_io_is_branch_0_46)
    rename_stage_io_dis_ready <= (~dis_stalls_0)
    rename_stage_io_wakeups_0_valid <= (_ll_wbarb_io_out_valid & _iregfile_io_write_ports_0_wport_valid_T)
    fp_rename_stage_io_dis_ready <= (~dis_stalls_0)
    mem_issue_unit_io_fu_types_0 <= cat(
      lit(0, width: 7), (~(pause_mem_REG & reduce_and(saturating_loads_counter))), lit(0, width: 2)
    )
    int_issue_unit_io_fu_types_0 <= (_alu_exe_unit_io_fu_types & self.REG_4)
    iregfile_io_write_ports_0_valid <= (_ll_wbarb_io_out_valid & _iregfile_io_write_ports_0_wport_valid_T)
    iregfile_io_write_ports_1_valid <= ((_alu_exe_unit_io_iresp_valid & _rob_io_debug_wb_valids_1_T) & (~reduce_or(_alu_exe_unit_io_iresp_bits_uop_dst_rtype)))
    iregfile_io_write_ports_1_bits_data <= mux(reduce_or(_alu_exe_unit_io_iresp_bits_uop_ctrl_csr_cmd), _csr_io_rw_rdata, _alu_exe_unit_io_iresp_bits_data[63..0])
    ll_wbarb_io_in_0_bits_data <= _memExeUnit_io_ll_iresp_bits_data[63..0]
    _iregister_read_io_iss_valids_0_47 = (io_lsu_ld_miss & (_mem_issue_unit_io_iss_uops_0_iw_p1_poisoned | _mem_issue_unit_io_iss_uops_0_iw_p2_poisoned))
    iregister_read_io_iss_valids_0 <= (_mem_issue_unit_io_iss_valids_0 & (~_iregister_read_io_iss_valids_0_47))
    iregister_read_io_iss_valids_1 <= (_int_issue_unit_io_iss_valids_0 & (~(io_lsu_ld_miss & _iregister_read_io_iss_valids_1_T)))
    iregister_read_io_bypass_0_bits_data <= _alu_exe_unit_io_bypass_0_bits_data[63..0]
    iregister_read_io_bypass_1_bits_data <= _alu_exe_unit_io_bypass_1_bits_data[63..0]
    iregister_read_io_bypass_2_bits_data <= _alu_exe_unit_io_bypass_2_bits_data[63..0]
    rob_io_wb_resps_0_valid <= (_ll_wbarb_io_out_valid & (~(_ll_wbarb_io_out_bits_uop_uses_stq & (~_ll_wbarb_io_out_bits_uop_is_amo))))
    rob_io_wb_resps_1_valid <= (_alu_exe_unit_io_iresp_valid & (~(_alu_exe_unit_io_iresp_bits_uop_uses_stq & (~_alu_exe_unit_io_iresp_bits_uop_is_amo))))
    csr_io_rw_cmd <= (_alu_exe_unit_io_iresp_bits_uop_ctrl_csr_cmd & cat(_alu_exe_unit_io_iresp_valid, lit(3, width: 2)))
    csr_io_rw_wdata <= _alu_exe_unit_io_iresp_bits_data[63..0]
    _csr_io_pc_48 = (cat(io_ifu_get_pc_0_com_pc[39..6], lit(0, width: 6)) + cat(lit(0, width: 34), csr_io_pc_REG)).resize(40)
    csr_io_pc <= (_csr_io_pc_48 - cat(lit(0, width: 38), csr_io_pc_REG_1, lit(0, width: 1)))
    _csr_io_tval_49 = (((csr_io_cause_REG == lit(3, width: 64)) | (csr_io_cause_REG == lit(4, width: 64))) | (csr_io_cause_REG == lit(6, width: 64)))
    _csr_io_tval_50 = ((_csr_io_tval_49 | (csr_io_cause_REG == lit(5, width: 64))) | (csr_io_cause_REG == lit(7, width: 64)))
    _csr_io_tval_51 = ((_csr_io_tval_50 | (csr_io_cause_REG == lit(1, width: 64))) | (csr_io_cause_REG == lit(13, width: 64)))
    _csr_io_tval_52 = ((_csr_io_tval_51 | (csr_io_cause_REG == lit(15, width: 64))) | (csr_io_cause_REG == lit(12, width: 64)))
    csr_io_tval <= mux((csr_io_exception_REG & _csr_io_tval_52), csr_io_tval_REG, lit(0, width: 40))
  end
end
