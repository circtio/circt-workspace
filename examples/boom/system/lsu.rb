# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/LSU.sv:64 (fixed configuration)
class Lsu < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "LSU"
  end

  input :clock
  input :reset
  input :io_ptw_req_ready
  output :io_ptw_req_valid
  output :io_ptw_req_bits_valid
  output :io_ptw_req_bits_bits_addr, width: 27
  input :io_ptw_resp_valid
  input :io_ptw_resp_bits_ae_final
  input :io_ptw_resp_bits_pte_ppn, width: 44
  input :io_ptw_resp_bits_pte_d
  input :io_ptw_resp_bits_pte_a
  input :io_ptw_resp_bits_pte_g
  input :io_ptw_resp_bits_pte_u
  input :io_ptw_resp_bits_pte_x
  input :io_ptw_resp_bits_pte_w
  input :io_ptw_resp_bits_pte_r
  input :io_ptw_resp_bits_pte_v
  input :io_ptw_resp_bits_level, width: 2
  input :io_ptw_resp_bits_homogeneous
  input :io_ptw_ptbr_mode, width: 4
  input :io_ptw_status_debug
  input :io_ptw_status_dprv, width: 2
  input :io_ptw_status_mxr
  input :io_ptw_status_sum
  input :io_ptw_pmp_0_cfg_l
  input :io_ptw_pmp_0_cfg_a, width: 2
  input :io_ptw_pmp_0_cfg_x
  input :io_ptw_pmp_0_cfg_w
  input :io_ptw_pmp_0_cfg_r
  input :io_ptw_pmp_0_addr, width: 30
  input :io_ptw_pmp_0_mask, width: 32
  input :io_ptw_pmp_1_cfg_l
  input :io_ptw_pmp_1_cfg_a, width: 2
  input :io_ptw_pmp_1_cfg_x
  input :io_ptw_pmp_1_cfg_w
  input :io_ptw_pmp_1_cfg_r
  input :io_ptw_pmp_1_addr, width: 30
  input :io_ptw_pmp_1_mask, width: 32
  input :io_ptw_pmp_2_cfg_l
  input :io_ptw_pmp_2_cfg_a, width: 2
  input :io_ptw_pmp_2_cfg_x
  input :io_ptw_pmp_2_cfg_w
  input :io_ptw_pmp_2_cfg_r
  input :io_ptw_pmp_2_addr, width: 30
  input :io_ptw_pmp_2_mask, width: 32
  input :io_ptw_pmp_3_cfg_l
  input :io_ptw_pmp_3_cfg_a, width: 2
  input :io_ptw_pmp_3_cfg_x
  input :io_ptw_pmp_3_cfg_w
  input :io_ptw_pmp_3_cfg_r
  input :io_ptw_pmp_3_addr, width: 30
  input :io_ptw_pmp_3_mask, width: 32
  input :io_ptw_pmp_4_cfg_l
  input :io_ptw_pmp_4_cfg_a, width: 2
  input :io_ptw_pmp_4_cfg_x
  input :io_ptw_pmp_4_cfg_w
  input :io_ptw_pmp_4_cfg_r
  input :io_ptw_pmp_4_addr, width: 30
  input :io_ptw_pmp_4_mask, width: 32
  input :io_ptw_pmp_5_cfg_l
  input :io_ptw_pmp_5_cfg_a, width: 2
  input :io_ptw_pmp_5_cfg_x
  input :io_ptw_pmp_5_cfg_w
  input :io_ptw_pmp_5_cfg_r
  input :io_ptw_pmp_5_addr, width: 30
  input :io_ptw_pmp_5_mask, width: 32
  input :io_ptw_pmp_6_cfg_l
  input :io_ptw_pmp_6_cfg_a, width: 2
  input :io_ptw_pmp_6_cfg_x
  input :io_ptw_pmp_6_cfg_w
  input :io_ptw_pmp_6_cfg_r
  input :io_ptw_pmp_6_addr, width: 30
  input :io_ptw_pmp_6_mask, width: 32
  input :io_ptw_pmp_7_cfg_l
  input :io_ptw_pmp_7_cfg_a, width: 2
  input :io_ptw_pmp_7_cfg_x
  input :io_ptw_pmp_7_cfg_w
  input :io_ptw_pmp_7_cfg_r
  input :io_ptw_pmp_7_addr, width: 30
  input :io_ptw_pmp_7_mask, width: 32
  input :io_core_exe_0_req_valid
  input :io_core_exe_0_req_bits_uop_uopc, width: 7
  input :io_core_exe_0_req_bits_uop_inst, width: 32
  input :io_core_exe_0_req_bits_uop_debug_inst, width: 32
  input :io_core_exe_0_req_bits_uop_is_rvc
  input :io_core_exe_0_req_bits_uop_debug_pc, width: 40
  input :io_core_exe_0_req_bits_uop_iq_type, width: 3
  input :io_core_exe_0_req_bits_uop_fu_code, width: 10
  input :io_core_exe_0_req_bits_uop_ctrl_br_type, width: 4
  input :io_core_exe_0_req_bits_uop_ctrl_op1_sel, width: 2
  input :io_core_exe_0_req_bits_uop_ctrl_op2_sel, width: 3
  input :io_core_exe_0_req_bits_uop_ctrl_imm_sel, width: 3
  input :io_core_exe_0_req_bits_uop_ctrl_op_fcn, width: 5
  input :io_core_exe_0_req_bits_uop_ctrl_fcn_dw
  input :io_core_exe_0_req_bits_uop_ctrl_csr_cmd, width: 3
  input :io_core_exe_0_req_bits_uop_ctrl_is_load
  input :io_core_exe_0_req_bits_uop_ctrl_is_sta
  input :io_core_exe_0_req_bits_uop_ctrl_is_std
  input :io_core_exe_0_req_bits_uop_iw_state, width: 2
  input :io_core_exe_0_req_bits_uop_is_br
  input :io_core_exe_0_req_bits_uop_is_jalr
  input :io_core_exe_0_req_bits_uop_is_jal
  input :io_core_exe_0_req_bits_uop_is_sfb
  input :io_core_exe_0_req_bits_uop_br_mask, width: 8
  input :io_core_exe_0_req_bits_uop_br_tag, width: 3
  input :io_core_exe_0_req_bits_uop_ftq_idx, width: 4
  input :io_core_exe_0_req_bits_uop_edge_inst
  input :io_core_exe_0_req_bits_uop_pc_lob, width: 6
  input :io_core_exe_0_req_bits_uop_taken
  input :io_core_exe_0_req_bits_uop_imm_packed, width: 20
  input :io_core_exe_0_req_bits_uop_csr_addr, width: 12
  input :io_core_exe_0_req_bits_uop_rob_idx, width: 5
  input :io_core_exe_0_req_bits_uop_ldq_idx, width: 3
  input :io_core_exe_0_req_bits_uop_stq_idx, width: 3
  input :io_core_exe_0_req_bits_uop_rxq_idx, width: 2
  input :io_core_exe_0_req_bits_uop_pdst, width: 6
  input :io_core_exe_0_req_bits_uop_prs1, width: 6
  input :io_core_exe_0_req_bits_uop_prs2, width: 6
  input :io_core_exe_0_req_bits_uop_prs3, width: 6
  input :io_core_exe_0_req_bits_uop_ppred, width: 4
  input :io_core_exe_0_req_bits_uop_prs1_busy
  input :io_core_exe_0_req_bits_uop_prs2_busy
  input :io_core_exe_0_req_bits_uop_prs3_busy
  input :io_core_exe_0_req_bits_uop_ppred_busy
  input :io_core_exe_0_req_bits_uop_stale_pdst, width: 6
  input :io_core_exe_0_req_bits_uop_exception
  input :io_core_exe_0_req_bits_uop_exc_cause, width: 64
  input :io_core_exe_0_req_bits_uop_bypassable
  input :io_core_exe_0_req_bits_uop_mem_cmd, width: 5
  input :io_core_exe_0_req_bits_uop_mem_size, width: 2
  input :io_core_exe_0_req_bits_uop_mem_signed
  input :io_core_exe_0_req_bits_uop_is_fence
  input :io_core_exe_0_req_bits_uop_is_fencei
  input :io_core_exe_0_req_bits_uop_is_amo
  input :io_core_exe_0_req_bits_uop_uses_ldq
  input :io_core_exe_0_req_bits_uop_uses_stq
  input :io_core_exe_0_req_bits_uop_is_sys_pc2epc
  input :io_core_exe_0_req_bits_uop_is_unique
  input :io_core_exe_0_req_bits_uop_flush_on_commit
  input :io_core_exe_0_req_bits_uop_ldst_is_rs1
  input :io_core_exe_0_req_bits_uop_ldst, width: 6
  input :io_core_exe_0_req_bits_uop_lrs1, width: 6
  input :io_core_exe_0_req_bits_uop_lrs2, width: 6
  input :io_core_exe_0_req_bits_uop_lrs3, width: 6
  input :io_core_exe_0_req_bits_uop_ldst_val
  input :io_core_exe_0_req_bits_uop_dst_rtype, width: 2
  input :io_core_exe_0_req_bits_uop_lrs1_rtype, width: 2
  input :io_core_exe_0_req_bits_uop_lrs2_rtype, width: 2
  input :io_core_exe_0_req_bits_uop_frs3_en
  input :io_core_exe_0_req_bits_uop_fp_val
  input :io_core_exe_0_req_bits_uop_fp_single
  input :io_core_exe_0_req_bits_uop_xcpt_pf_if
  input :io_core_exe_0_req_bits_uop_xcpt_ae_if
  input :io_core_exe_0_req_bits_uop_xcpt_ma_if
  input :io_core_exe_0_req_bits_uop_bp_debug_if
  input :io_core_exe_0_req_bits_uop_bp_xcpt_if
  input :io_core_exe_0_req_bits_uop_debug_fsrc, width: 2
  input :io_core_exe_0_req_bits_uop_debug_tsrc, width: 2
  input :io_core_exe_0_req_bits_data, width: 64
  input :io_core_exe_0_req_bits_addr, width: 40
  input :io_core_exe_0_req_bits_mxcpt_valid
  input :io_core_exe_0_req_bits_sfence_valid
  input :io_core_exe_0_req_bits_sfence_bits_rs1
  input :io_core_exe_0_req_bits_sfence_bits_rs2
  input :io_core_exe_0_req_bits_sfence_bits_addr, width: 39
  output :io_core_exe_0_iresp_valid
  output :io_core_exe_0_iresp_bits_uop_rob_idx, width: 5
  output :io_core_exe_0_iresp_bits_uop_pdst, width: 6
  output :io_core_exe_0_iresp_bits_uop_is_amo
  output :io_core_exe_0_iresp_bits_uop_uses_stq
  output :io_core_exe_0_iresp_bits_uop_dst_rtype, width: 2
  output :io_core_exe_0_iresp_bits_data, width: 64
  output :io_core_exe_0_fresp_valid
  output :io_core_exe_0_fresp_bits_uop_uopc, width: 7
  output :io_core_exe_0_fresp_bits_uop_br_mask, width: 8
  output :io_core_exe_0_fresp_bits_uop_rob_idx, width: 5
  output :io_core_exe_0_fresp_bits_uop_stq_idx, width: 3
  output :io_core_exe_0_fresp_bits_uop_pdst, width: 6
  output :io_core_exe_0_fresp_bits_uop_mem_size, width: 2
  output :io_core_exe_0_fresp_bits_uop_is_amo
  output :io_core_exe_0_fresp_bits_uop_uses_stq
  output :io_core_exe_0_fresp_bits_uop_dst_rtype, width: 2
  output :io_core_exe_0_fresp_bits_uop_fp_val
  output :io_core_exe_0_fresp_bits_data, width: 65
  input :io_core_dis_uops_0_valid
  input :io_core_dis_uops_0_bits_uopc, width: 7
  input :io_core_dis_uops_0_bits_inst, width: 32
  input :io_core_dis_uops_0_bits_debug_inst, width: 32
  input :io_core_dis_uops_0_bits_is_rvc
  input :io_core_dis_uops_0_bits_debug_pc, width: 40
  input :io_core_dis_uops_0_bits_iq_type, width: 3
  input :io_core_dis_uops_0_bits_fu_code, width: 10
  input :io_core_dis_uops_0_bits_ctrl_br_type, width: 4
  input :io_core_dis_uops_0_bits_ctrl_op1_sel, width: 2
  input :io_core_dis_uops_0_bits_ctrl_op2_sel, width: 3
  input :io_core_dis_uops_0_bits_ctrl_imm_sel, width: 3
  input :io_core_dis_uops_0_bits_ctrl_op_fcn, width: 5
  input :io_core_dis_uops_0_bits_ctrl_fcn_dw
  input :io_core_dis_uops_0_bits_ctrl_csr_cmd, width: 3
  input :io_core_dis_uops_0_bits_ctrl_is_load
  input :io_core_dis_uops_0_bits_ctrl_is_sta
  input :io_core_dis_uops_0_bits_ctrl_is_std
  input :io_core_dis_uops_0_bits_iw_state, width: 2
  input :io_core_dis_uops_0_bits_iw_p1_poisoned
  input :io_core_dis_uops_0_bits_iw_p2_poisoned
  input :io_core_dis_uops_0_bits_is_br
  input :io_core_dis_uops_0_bits_is_jalr
  input :io_core_dis_uops_0_bits_is_jal
  input :io_core_dis_uops_0_bits_is_sfb
  input :io_core_dis_uops_0_bits_br_mask, width: 8
  input :io_core_dis_uops_0_bits_br_tag, width: 3
  input :io_core_dis_uops_0_bits_ftq_idx, width: 4
  input :io_core_dis_uops_0_bits_edge_inst
  input :io_core_dis_uops_0_bits_pc_lob, width: 6
  input :io_core_dis_uops_0_bits_taken
  input :io_core_dis_uops_0_bits_imm_packed, width: 20
  input :io_core_dis_uops_0_bits_csr_addr, width: 12
  input :io_core_dis_uops_0_bits_rob_idx, width: 5
  input :io_core_dis_uops_0_bits_ldq_idx, width: 3
  input :io_core_dis_uops_0_bits_stq_idx, width: 3
  input :io_core_dis_uops_0_bits_rxq_idx, width: 2
  input :io_core_dis_uops_0_bits_pdst, width: 6
  input :io_core_dis_uops_0_bits_prs1, width: 6
  input :io_core_dis_uops_0_bits_prs2, width: 6
  input :io_core_dis_uops_0_bits_prs3, width: 6
  input :io_core_dis_uops_0_bits_prs1_busy
  input :io_core_dis_uops_0_bits_prs2_busy
  input :io_core_dis_uops_0_bits_prs3_busy
  input :io_core_dis_uops_0_bits_stale_pdst, width: 6
  input :io_core_dis_uops_0_bits_exception
  input :io_core_dis_uops_0_bits_exc_cause, width: 64
  input :io_core_dis_uops_0_bits_bypassable
  input :io_core_dis_uops_0_bits_mem_cmd, width: 5
  input :io_core_dis_uops_0_bits_mem_size, width: 2
  input :io_core_dis_uops_0_bits_mem_signed
  input :io_core_dis_uops_0_bits_is_fence
  input :io_core_dis_uops_0_bits_is_fencei
  input :io_core_dis_uops_0_bits_is_amo
  input :io_core_dis_uops_0_bits_uses_ldq
  input :io_core_dis_uops_0_bits_uses_stq
  input :io_core_dis_uops_0_bits_is_sys_pc2epc
  input :io_core_dis_uops_0_bits_is_unique
  input :io_core_dis_uops_0_bits_flush_on_commit
  input :io_core_dis_uops_0_bits_ldst_is_rs1
  input :io_core_dis_uops_0_bits_ldst, width: 6
  input :io_core_dis_uops_0_bits_lrs1, width: 6
  input :io_core_dis_uops_0_bits_lrs2, width: 6
  input :io_core_dis_uops_0_bits_lrs3, width: 6
  input :io_core_dis_uops_0_bits_ldst_val
  input :io_core_dis_uops_0_bits_dst_rtype, width: 2
  input :io_core_dis_uops_0_bits_lrs1_rtype, width: 2
  input :io_core_dis_uops_0_bits_lrs2_rtype, width: 2
  input :io_core_dis_uops_0_bits_frs3_en
  input :io_core_dis_uops_0_bits_fp_val
  input :io_core_dis_uops_0_bits_fp_single
  input :io_core_dis_uops_0_bits_xcpt_pf_if
  input :io_core_dis_uops_0_bits_xcpt_ae_if
  input :io_core_dis_uops_0_bits_xcpt_ma_if
  input :io_core_dis_uops_0_bits_bp_debug_if
  input :io_core_dis_uops_0_bits_bp_xcpt_if
  input :io_core_dis_uops_0_bits_debug_fsrc, width: 2
  input :io_core_dis_uops_0_bits_debug_tsrc, width: 2
  output :io_core_dis_ldq_idx_0, width: 3
  output :io_core_dis_stq_idx_0, width: 3
  output :io_core_ldq_full_0
  output :io_core_stq_full_0
  output :io_core_fp_stdata_ready
  input :io_core_fp_stdata_valid
  input :io_core_fp_stdata_bits_uop_br_mask, width: 8
  input :io_core_fp_stdata_bits_uop_rob_idx, width: 5
  input :io_core_fp_stdata_bits_uop_stq_idx, width: 3
  input :io_core_fp_stdata_bits_data, width: 64
  input :io_core_commit_valids_0
  input :io_core_commit_uops_0_uses_ldq
  input :io_core_commit_uops_0_uses_stq
  input :io_core_commit_load_at_rob_head
  output :io_core_clr_bsy_0_valid
  output :io_core_clr_bsy_0_bits, width: 5
  output :io_core_clr_bsy_1_valid
  output :io_core_clr_bsy_1_bits, width: 5
  input :io_core_fence_dmem
  output :io_core_spec_ld_wakeup_0_valid
  output :io_core_spec_ld_wakeup_0_bits, width: 6
  output :io_core_ld_miss
  input :io_core_brupdate_b1_resolve_mask, width: 8
  input :io_core_brupdate_b1_mispredict_mask, width: 8
  input :io_core_brupdate_b2_uop_ldq_idx, width: 3
  input :io_core_brupdate_b2_uop_stq_idx, width: 3
  input :io_core_brupdate_b2_mispredict
  input :io_core_rob_head_idx, width: 5
  input :io_core_exception
  output :io_core_fencei_rdy
  output :io_core_lxcpt_valid
  output :io_core_lxcpt_bits_uop_br_mask, width: 8
  output :io_core_lxcpt_bits_uop_rob_idx, width: 5
  output :io_core_lxcpt_bits_cause, width: 5
  output :io_core_lxcpt_bits_badvaddr, width: 40
  output :io_core_perf_acquire
  output :io_core_perf_release
  output :io_core_perf_tlbMiss
  input :io_dmem_req_ready
  output :io_dmem_req_valid
  output :io_dmem_req_bits_0_valid
  output :io_dmem_req_bits_0_bits_uop_uopc, width: 7
  output :io_dmem_req_bits_0_bits_uop_inst, width: 32
  output :io_dmem_req_bits_0_bits_uop_debug_inst, width: 32
  output :io_dmem_req_bits_0_bits_uop_is_rvc
  output :io_dmem_req_bits_0_bits_uop_debug_pc, width: 40
  output :io_dmem_req_bits_0_bits_uop_iq_type, width: 3
  output :io_dmem_req_bits_0_bits_uop_fu_code, width: 10
  output :io_dmem_req_bits_0_bits_uop_ctrl_br_type, width: 4
  output :io_dmem_req_bits_0_bits_uop_ctrl_op1_sel, width: 2
  output :io_dmem_req_bits_0_bits_uop_ctrl_op2_sel, width: 3
  output :io_dmem_req_bits_0_bits_uop_ctrl_imm_sel, width: 3
  output :io_dmem_req_bits_0_bits_uop_ctrl_op_fcn, width: 5
  output :io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw
  output :io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd, width: 3
  output :io_dmem_req_bits_0_bits_uop_ctrl_is_load
  output :io_dmem_req_bits_0_bits_uop_ctrl_is_sta
  output :io_dmem_req_bits_0_bits_uop_ctrl_is_std
  output :io_dmem_req_bits_0_bits_uop_iw_state, width: 2
  output :io_dmem_req_bits_0_bits_uop_iw_p1_poisoned
  output :io_dmem_req_bits_0_bits_uop_iw_p2_poisoned
  output :io_dmem_req_bits_0_bits_uop_is_br
  output :io_dmem_req_bits_0_bits_uop_is_jalr
  output :io_dmem_req_bits_0_bits_uop_is_jal
  output :io_dmem_req_bits_0_bits_uop_is_sfb
  output :io_dmem_req_bits_0_bits_uop_br_mask, width: 8
  output :io_dmem_req_bits_0_bits_uop_br_tag, width: 3
  output :io_dmem_req_bits_0_bits_uop_ftq_idx, width: 4
  output :io_dmem_req_bits_0_bits_uop_edge_inst
  output :io_dmem_req_bits_0_bits_uop_pc_lob, width: 6
  output :io_dmem_req_bits_0_bits_uop_taken
  output :io_dmem_req_bits_0_bits_uop_imm_packed, width: 20
  output :io_dmem_req_bits_0_bits_uop_csr_addr, width: 12
  output :io_dmem_req_bits_0_bits_uop_rob_idx, width: 5
  output :io_dmem_req_bits_0_bits_uop_ldq_idx, width: 3
  output :io_dmem_req_bits_0_bits_uop_stq_idx, width: 3
  output :io_dmem_req_bits_0_bits_uop_rxq_idx, width: 2
  output :io_dmem_req_bits_0_bits_uop_pdst, width: 6
  output :io_dmem_req_bits_0_bits_uop_prs1, width: 6
  output :io_dmem_req_bits_0_bits_uop_prs2, width: 6
  output :io_dmem_req_bits_0_bits_uop_prs3, width: 6
  output :io_dmem_req_bits_0_bits_uop_ppred, width: 4
  output :io_dmem_req_bits_0_bits_uop_prs1_busy
  output :io_dmem_req_bits_0_bits_uop_prs2_busy
  output :io_dmem_req_bits_0_bits_uop_prs3_busy
  output :io_dmem_req_bits_0_bits_uop_ppred_busy
  output :io_dmem_req_bits_0_bits_uop_stale_pdst, width: 6
  output :io_dmem_req_bits_0_bits_uop_exception
  output :io_dmem_req_bits_0_bits_uop_exc_cause, width: 64
  output :io_dmem_req_bits_0_bits_uop_bypassable
  output :io_dmem_req_bits_0_bits_uop_mem_cmd, width: 5
  output :io_dmem_req_bits_0_bits_uop_mem_size, width: 2
  output :io_dmem_req_bits_0_bits_uop_mem_signed
  output :io_dmem_req_bits_0_bits_uop_is_fence
  output :io_dmem_req_bits_0_bits_uop_is_fencei
  output :io_dmem_req_bits_0_bits_uop_is_amo
  output :io_dmem_req_bits_0_bits_uop_uses_ldq
  output :io_dmem_req_bits_0_bits_uop_uses_stq
  output :io_dmem_req_bits_0_bits_uop_is_sys_pc2epc
  output :io_dmem_req_bits_0_bits_uop_is_unique
  output :io_dmem_req_bits_0_bits_uop_flush_on_commit
  output :io_dmem_req_bits_0_bits_uop_ldst_is_rs1
  output :io_dmem_req_bits_0_bits_uop_ldst, width: 6
  output :io_dmem_req_bits_0_bits_uop_lrs1, width: 6
  output :io_dmem_req_bits_0_bits_uop_lrs2, width: 6
  output :io_dmem_req_bits_0_bits_uop_lrs3, width: 6
  output :io_dmem_req_bits_0_bits_uop_ldst_val
  output :io_dmem_req_bits_0_bits_uop_dst_rtype, width: 2
  output :io_dmem_req_bits_0_bits_uop_lrs1_rtype, width: 2
  output :io_dmem_req_bits_0_bits_uop_lrs2_rtype, width: 2
  output :io_dmem_req_bits_0_bits_uop_frs3_en
  output :io_dmem_req_bits_0_bits_uop_fp_val
  output :io_dmem_req_bits_0_bits_uop_fp_single
  output :io_dmem_req_bits_0_bits_uop_xcpt_pf_if
  output :io_dmem_req_bits_0_bits_uop_xcpt_ae_if
  output :io_dmem_req_bits_0_bits_uop_xcpt_ma_if
  output :io_dmem_req_bits_0_bits_uop_bp_debug_if
  output :io_dmem_req_bits_0_bits_uop_bp_xcpt_if
  output :io_dmem_req_bits_0_bits_uop_debug_fsrc, width: 2
  output :io_dmem_req_bits_0_bits_uop_debug_tsrc, width: 2
  output :io_dmem_req_bits_0_bits_addr, width: 40
  output :io_dmem_req_bits_0_bits_data, width: 64
  output :io_dmem_req_bits_0_bits_is_hella
  output :io_dmem_s1_kill_0
  input :io_dmem_resp_0_valid
  input :io_dmem_resp_0_bits_uop_ldq_idx, width: 3
  input :io_dmem_resp_0_bits_uop_stq_idx, width: 3
  input :io_dmem_resp_0_bits_uop_is_amo
  input :io_dmem_resp_0_bits_uop_uses_ldq
  input :io_dmem_resp_0_bits_uop_uses_stq
  input :io_dmem_resp_0_bits_data, width: 64
  input :io_dmem_resp_0_bits_is_hella
  input :io_dmem_nack_0_valid
  input :io_dmem_nack_0_bits_uop_ldq_idx, width: 3
  input :io_dmem_nack_0_bits_uop_stq_idx, width: 3
  input :io_dmem_nack_0_bits_uop_uses_ldq
  input :io_dmem_nack_0_bits_uop_uses_stq
  input :io_dmem_nack_0_bits_is_hella
  output :io_dmem_brupdate_b1_resolve_mask, width: 8
  output :io_dmem_brupdate_b1_mispredict_mask, width: 8
  output :io_dmem_exception
  output :io_dmem_release_ready
  input :io_dmem_release_valid
  input :io_dmem_release_bits_address, width: 32
  output :io_dmem_force_order
  input :io_dmem_ordered
  input :io_dmem_perf_acquire
  input :io_dmem_perf_release
  output :io_hellacache_req_ready
  input :io_hellacache_req_valid
  input :io_hellacache_req_bits_addr, width: 40
  input :io_hellacache_s1_kill
  output :io_hellacache_s2_nack
  output :io_hellacache_resp_valid
  output :io_hellacache_resp_bits_data, width: 64
  output :io_hellacache_s2_xcpt_ae_ld

  wire :_GEN
  wire :_GEN_0
  wire :store_needs_order
  wire :nacking_loads_7
  wire :nacking_loads_6
  wire :nacking_loads_5
  wire :nacking_loads_4
  wire :nacking_loads_3
  wire :nacking_loads_2
  wire :nacking_loads_1
  wire :nacking_loads_0
  wire :block_load_wakeup
  wire :_GEN_1
  wire :_GEN_2
  wire :mem_xcpt_valids_0
  wire :_will_fire_store_commit_0_T_2
  wire :_forwarding_age_logic_0_io_forwarding_idx, width: 3
  wire :_dtlb_io_miss_rdy
  wire :_dtlb_io_resp_0_miss
  wire :_dtlb_io_resp_0_paddr, width: 32
  wire :_dtlb_io_resp_0_pf_ld
  wire :_dtlb_io_resp_0_pf_st
  wire :_dtlb_io_resp_0_ae_ld
  wire :_dtlb_io_resp_0_ae_st
  wire :_dtlb_io_resp_0_ma_ld
  wire :_dtlb_io_resp_0_ma_st
  wire :_dtlb_io_resp_0_cacheable
  wire :_dtlb_io_ptw_req_valid
  wire :ldq_0_valid
  wire :ldq_0_bits_uop_uopc, width: 7
  wire :ldq_0_bits_uop_inst, width: 32
  wire :ldq_0_bits_uop_debug_inst, width: 32
  wire :ldq_0_bits_uop_is_rvc
  wire :ldq_0_bits_uop_debug_pc, width: 40
  wire :ldq_0_bits_uop_iq_type, width: 3
  wire :ldq_0_bits_uop_fu_code, width: 10
  wire :ldq_0_bits_uop_ctrl_br_type, width: 4
  wire :ldq_0_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_0_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_0_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_0_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_0_bits_uop_ctrl_fcn_dw
  wire :ldq_0_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_0_bits_uop_ctrl_is_load
  wire :ldq_0_bits_uop_ctrl_is_sta
  wire :ldq_0_bits_uop_ctrl_is_std
  wire :ldq_0_bits_uop_iw_state, width: 2
  wire :ldq_0_bits_uop_iw_p1_poisoned
  wire :ldq_0_bits_uop_iw_p2_poisoned
  wire :ldq_0_bits_uop_is_br
  wire :ldq_0_bits_uop_is_jalr
  wire :ldq_0_bits_uop_is_jal
  wire :ldq_0_bits_uop_is_sfb
  wire :ldq_0_bits_uop_br_mask, width: 8
  wire :ldq_0_bits_uop_br_tag, width: 3
  wire :ldq_0_bits_uop_ftq_idx, width: 4
  wire :ldq_0_bits_uop_edge_inst
  wire :ldq_0_bits_uop_pc_lob, width: 6
  wire :ldq_0_bits_uop_taken
  wire :ldq_0_bits_uop_imm_packed, width: 20
  wire :ldq_0_bits_uop_csr_addr, width: 12
  wire :ldq_0_bits_uop_rob_idx, width: 5
  wire :ldq_0_bits_uop_ldq_idx, width: 3
  wire :ldq_0_bits_uop_stq_idx, width: 3
  wire :ldq_0_bits_uop_rxq_idx, width: 2
  wire :ldq_0_bits_uop_pdst, width: 6
  wire :ldq_0_bits_uop_prs1, width: 6
  wire :ldq_0_bits_uop_prs2, width: 6
  wire :ldq_0_bits_uop_prs3, width: 6
  wire :ldq_0_bits_uop_prs1_busy
  wire :ldq_0_bits_uop_prs2_busy
  wire :ldq_0_bits_uop_prs3_busy
  wire :ldq_0_bits_uop_stale_pdst, width: 6
  wire :ldq_0_bits_uop_exception
  wire :ldq_0_bits_uop_exc_cause, width: 64
  wire :ldq_0_bits_uop_bypassable
  wire :ldq_0_bits_uop_mem_cmd, width: 5
  wire :ldq_0_bits_uop_mem_size, width: 2
  wire :ldq_0_bits_uop_mem_signed
  wire :ldq_0_bits_uop_is_fence
  wire :ldq_0_bits_uop_is_fencei
  wire :ldq_0_bits_uop_is_amo
  wire :ldq_0_bits_uop_uses_ldq
  wire :ldq_0_bits_uop_uses_stq
  wire :ldq_0_bits_uop_is_sys_pc2epc
  wire :ldq_0_bits_uop_is_unique
  wire :ldq_0_bits_uop_flush_on_commit
  wire :ldq_0_bits_uop_ldst_is_rs1
  wire :ldq_0_bits_uop_ldst, width: 6
  wire :ldq_0_bits_uop_lrs1, width: 6
  wire :ldq_0_bits_uop_lrs2, width: 6
  wire :ldq_0_bits_uop_lrs3, width: 6
  wire :ldq_0_bits_uop_ldst_val
  wire :ldq_0_bits_uop_dst_rtype, width: 2
  wire :ldq_0_bits_uop_lrs1_rtype, width: 2
  wire :ldq_0_bits_uop_lrs2_rtype, width: 2
  wire :ldq_0_bits_uop_frs3_en
  wire :ldq_0_bits_uop_fp_val
  wire :ldq_0_bits_uop_fp_single
  wire :ldq_0_bits_uop_xcpt_pf_if
  wire :ldq_0_bits_uop_xcpt_ae_if
  wire :ldq_0_bits_uop_xcpt_ma_if
  wire :ldq_0_bits_uop_bp_debug_if
  wire :ldq_0_bits_uop_bp_xcpt_if
  wire :ldq_0_bits_uop_debug_fsrc, width: 2
  wire :ldq_0_bits_uop_debug_tsrc, width: 2
  wire :ldq_0_bits_addr_valid
  wire :ldq_0_bits_addr_bits, width: 40
  wire :ldq_0_bits_addr_is_virtual
  wire :ldq_0_bits_addr_is_uncacheable
  wire :ldq_0_bits_executed
  wire :ldq_0_bits_succeeded
  wire :ldq_0_bits_order_fail
  wire :ldq_0_bits_observed
  wire :ldq_0_bits_st_dep_mask, width: 8
  wire :ldq_0_bits_youngest_stq_idx, width: 3
  wire :ldq_0_bits_forward_std_val
  wire :ldq_0_bits_forward_stq_idx, width: 3
  wire :ldq_1_valid
  wire :ldq_1_bits_uop_uopc, width: 7
  wire :ldq_1_bits_uop_inst, width: 32
  wire :ldq_1_bits_uop_debug_inst, width: 32
  wire :ldq_1_bits_uop_is_rvc
  wire :ldq_1_bits_uop_debug_pc, width: 40
  wire :ldq_1_bits_uop_iq_type, width: 3
  wire :ldq_1_bits_uop_fu_code, width: 10
  wire :ldq_1_bits_uop_ctrl_br_type, width: 4
  wire :ldq_1_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_1_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_1_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_1_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_1_bits_uop_ctrl_fcn_dw
  wire :ldq_1_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_1_bits_uop_ctrl_is_load
  wire :ldq_1_bits_uop_ctrl_is_sta
  wire :ldq_1_bits_uop_ctrl_is_std
  wire :ldq_1_bits_uop_iw_state, width: 2
  wire :ldq_1_bits_uop_iw_p1_poisoned
  wire :ldq_1_bits_uop_iw_p2_poisoned
  wire :ldq_1_bits_uop_is_br
  wire :ldq_1_bits_uop_is_jalr
  wire :ldq_1_bits_uop_is_jal
  wire :ldq_1_bits_uop_is_sfb
  wire :ldq_1_bits_uop_br_mask, width: 8
  wire :ldq_1_bits_uop_br_tag, width: 3
  wire :ldq_1_bits_uop_ftq_idx, width: 4
  wire :ldq_1_bits_uop_edge_inst
  wire :ldq_1_bits_uop_pc_lob, width: 6
  wire :ldq_1_bits_uop_taken
  wire :ldq_1_bits_uop_imm_packed, width: 20
  wire :ldq_1_bits_uop_csr_addr, width: 12
  wire :ldq_1_bits_uop_rob_idx, width: 5
  wire :ldq_1_bits_uop_ldq_idx, width: 3
  wire :ldq_1_bits_uop_stq_idx, width: 3
  wire :ldq_1_bits_uop_rxq_idx, width: 2
  wire :ldq_1_bits_uop_pdst, width: 6
  wire :ldq_1_bits_uop_prs1, width: 6
  wire :ldq_1_bits_uop_prs2, width: 6
  wire :ldq_1_bits_uop_prs3, width: 6
  wire :ldq_1_bits_uop_prs1_busy
  wire :ldq_1_bits_uop_prs2_busy
  wire :ldq_1_bits_uop_prs3_busy
  wire :ldq_1_bits_uop_stale_pdst, width: 6
  wire :ldq_1_bits_uop_exception
  wire :ldq_1_bits_uop_exc_cause, width: 64
  wire :ldq_1_bits_uop_bypassable
  wire :ldq_1_bits_uop_mem_cmd, width: 5
  wire :ldq_1_bits_uop_mem_size, width: 2
  wire :ldq_1_bits_uop_mem_signed
  wire :ldq_1_bits_uop_is_fence
  wire :ldq_1_bits_uop_is_fencei
  wire :ldq_1_bits_uop_is_amo
  wire :ldq_1_bits_uop_uses_ldq
  wire :ldq_1_bits_uop_uses_stq
  wire :ldq_1_bits_uop_is_sys_pc2epc
  wire :ldq_1_bits_uop_is_unique
  wire :ldq_1_bits_uop_flush_on_commit
  wire :ldq_1_bits_uop_ldst_is_rs1
  wire :ldq_1_bits_uop_ldst, width: 6
  wire :ldq_1_bits_uop_lrs1, width: 6
  wire :ldq_1_bits_uop_lrs2, width: 6
  wire :ldq_1_bits_uop_lrs3, width: 6
  wire :ldq_1_bits_uop_ldst_val
  wire :ldq_1_bits_uop_dst_rtype, width: 2
  wire :ldq_1_bits_uop_lrs1_rtype, width: 2
  wire :ldq_1_bits_uop_lrs2_rtype, width: 2
  wire :ldq_1_bits_uop_frs3_en
  wire :ldq_1_bits_uop_fp_val
  wire :ldq_1_bits_uop_fp_single
  wire :ldq_1_bits_uop_xcpt_pf_if
  wire :ldq_1_bits_uop_xcpt_ae_if
  wire :ldq_1_bits_uop_xcpt_ma_if
  wire :ldq_1_bits_uop_bp_debug_if
  wire :ldq_1_bits_uop_bp_xcpt_if
  wire :ldq_1_bits_uop_debug_fsrc, width: 2
  wire :ldq_1_bits_uop_debug_tsrc, width: 2
  wire :ldq_1_bits_addr_valid
  wire :ldq_1_bits_addr_bits, width: 40
  wire :ldq_1_bits_addr_is_virtual
  wire :ldq_1_bits_addr_is_uncacheable
  wire :ldq_1_bits_executed
  wire :ldq_1_bits_succeeded
  wire :ldq_1_bits_order_fail
  wire :ldq_1_bits_observed
  wire :ldq_1_bits_st_dep_mask, width: 8
  wire :ldq_1_bits_youngest_stq_idx, width: 3
  wire :ldq_1_bits_forward_std_val
  wire :ldq_1_bits_forward_stq_idx, width: 3
  wire :ldq_2_valid
  wire :ldq_2_bits_uop_uopc, width: 7
  wire :ldq_2_bits_uop_inst, width: 32
  wire :ldq_2_bits_uop_debug_inst, width: 32
  wire :ldq_2_bits_uop_is_rvc
  wire :ldq_2_bits_uop_debug_pc, width: 40
  wire :ldq_2_bits_uop_iq_type, width: 3
  wire :ldq_2_bits_uop_fu_code, width: 10
  wire :ldq_2_bits_uop_ctrl_br_type, width: 4
  wire :ldq_2_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_2_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_2_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_2_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_2_bits_uop_ctrl_fcn_dw
  wire :ldq_2_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_2_bits_uop_ctrl_is_load
  wire :ldq_2_bits_uop_ctrl_is_sta
  wire :ldq_2_bits_uop_ctrl_is_std
  wire :ldq_2_bits_uop_iw_state, width: 2
  wire :ldq_2_bits_uop_iw_p1_poisoned
  wire :ldq_2_bits_uop_iw_p2_poisoned
  wire :ldq_2_bits_uop_is_br
  wire :ldq_2_bits_uop_is_jalr
  wire :ldq_2_bits_uop_is_jal
  wire :ldq_2_bits_uop_is_sfb
  wire :ldq_2_bits_uop_br_mask, width: 8
  wire :ldq_2_bits_uop_br_tag, width: 3
  wire :ldq_2_bits_uop_ftq_idx, width: 4
  wire :ldq_2_bits_uop_edge_inst
  wire :ldq_2_bits_uop_pc_lob, width: 6
  wire :ldq_2_bits_uop_taken
  wire :ldq_2_bits_uop_imm_packed, width: 20
  wire :ldq_2_bits_uop_csr_addr, width: 12
  wire :ldq_2_bits_uop_rob_idx, width: 5
  wire :ldq_2_bits_uop_ldq_idx, width: 3
  wire :ldq_2_bits_uop_stq_idx, width: 3
  wire :ldq_2_bits_uop_rxq_idx, width: 2
  wire :ldq_2_bits_uop_pdst, width: 6
  wire :ldq_2_bits_uop_prs1, width: 6
  wire :ldq_2_bits_uop_prs2, width: 6
  wire :ldq_2_bits_uop_prs3, width: 6
  wire :ldq_2_bits_uop_prs1_busy
  wire :ldq_2_bits_uop_prs2_busy
  wire :ldq_2_bits_uop_prs3_busy
  wire :ldq_2_bits_uop_stale_pdst, width: 6
  wire :ldq_2_bits_uop_exception
  wire :ldq_2_bits_uop_exc_cause, width: 64
  wire :ldq_2_bits_uop_bypassable
  wire :ldq_2_bits_uop_mem_cmd, width: 5
  wire :ldq_2_bits_uop_mem_size, width: 2
  wire :ldq_2_bits_uop_mem_signed
  wire :ldq_2_bits_uop_is_fence
  wire :ldq_2_bits_uop_is_fencei
  wire :ldq_2_bits_uop_is_amo
  wire :ldq_2_bits_uop_uses_ldq
  wire :ldq_2_bits_uop_uses_stq
  wire :ldq_2_bits_uop_is_sys_pc2epc
  wire :ldq_2_bits_uop_is_unique
  wire :ldq_2_bits_uop_flush_on_commit
  wire :ldq_2_bits_uop_ldst_is_rs1
  wire :ldq_2_bits_uop_ldst, width: 6
  wire :ldq_2_bits_uop_lrs1, width: 6
  wire :ldq_2_bits_uop_lrs2, width: 6
  wire :ldq_2_bits_uop_lrs3, width: 6
  wire :ldq_2_bits_uop_ldst_val
  wire :ldq_2_bits_uop_dst_rtype, width: 2
  wire :ldq_2_bits_uop_lrs1_rtype, width: 2
  wire :ldq_2_bits_uop_lrs2_rtype, width: 2
  wire :ldq_2_bits_uop_frs3_en
  wire :ldq_2_bits_uop_fp_val
  wire :ldq_2_bits_uop_fp_single
  wire :ldq_2_bits_uop_xcpt_pf_if
  wire :ldq_2_bits_uop_xcpt_ae_if
  wire :ldq_2_bits_uop_xcpt_ma_if
  wire :ldq_2_bits_uop_bp_debug_if
  wire :ldq_2_bits_uop_bp_xcpt_if
  wire :ldq_2_bits_uop_debug_fsrc, width: 2
  wire :ldq_2_bits_uop_debug_tsrc, width: 2
  wire :ldq_2_bits_addr_valid
  wire :ldq_2_bits_addr_bits, width: 40
  wire :ldq_2_bits_addr_is_virtual
  wire :ldq_2_bits_addr_is_uncacheable
  wire :ldq_2_bits_executed
  wire :ldq_2_bits_succeeded
  wire :ldq_2_bits_order_fail
  wire :ldq_2_bits_observed
  wire :ldq_2_bits_st_dep_mask, width: 8
  wire :ldq_2_bits_youngest_stq_idx, width: 3
  wire :ldq_2_bits_forward_std_val
  wire :ldq_2_bits_forward_stq_idx, width: 3
  wire :ldq_3_valid
  wire :ldq_3_bits_uop_uopc, width: 7
  wire :ldq_3_bits_uop_inst, width: 32
  wire :ldq_3_bits_uop_debug_inst, width: 32
  wire :ldq_3_bits_uop_is_rvc
  wire :ldq_3_bits_uop_debug_pc, width: 40
  wire :ldq_3_bits_uop_iq_type, width: 3
  wire :ldq_3_bits_uop_fu_code, width: 10
  wire :ldq_3_bits_uop_ctrl_br_type, width: 4
  wire :ldq_3_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_3_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_3_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_3_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_3_bits_uop_ctrl_fcn_dw
  wire :ldq_3_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_3_bits_uop_ctrl_is_load
  wire :ldq_3_bits_uop_ctrl_is_sta
  wire :ldq_3_bits_uop_ctrl_is_std
  wire :ldq_3_bits_uop_iw_state, width: 2
  wire :ldq_3_bits_uop_iw_p1_poisoned
  wire :ldq_3_bits_uop_iw_p2_poisoned
  wire :ldq_3_bits_uop_is_br
  wire :ldq_3_bits_uop_is_jalr
  wire :ldq_3_bits_uop_is_jal
  wire :ldq_3_bits_uop_is_sfb
  wire :ldq_3_bits_uop_br_mask, width: 8
  wire :ldq_3_bits_uop_br_tag, width: 3
  wire :ldq_3_bits_uop_ftq_idx, width: 4
  wire :ldq_3_bits_uop_edge_inst
  wire :ldq_3_bits_uop_pc_lob, width: 6
  wire :ldq_3_bits_uop_taken
  wire :ldq_3_bits_uop_imm_packed, width: 20
  wire :ldq_3_bits_uop_csr_addr, width: 12
  wire :ldq_3_bits_uop_rob_idx, width: 5
  wire :ldq_3_bits_uop_ldq_idx, width: 3
  wire :ldq_3_bits_uop_stq_idx, width: 3
  wire :ldq_3_bits_uop_rxq_idx, width: 2
  wire :ldq_3_bits_uop_pdst, width: 6
  wire :ldq_3_bits_uop_prs1, width: 6
  wire :ldq_3_bits_uop_prs2, width: 6
  wire :ldq_3_bits_uop_prs3, width: 6
  wire :ldq_3_bits_uop_prs1_busy
  wire :ldq_3_bits_uop_prs2_busy
  wire :ldq_3_bits_uop_prs3_busy
  wire :ldq_3_bits_uop_stale_pdst, width: 6
  wire :ldq_3_bits_uop_exception
  wire :ldq_3_bits_uop_exc_cause, width: 64
  wire :ldq_3_bits_uop_bypassable
  wire :ldq_3_bits_uop_mem_cmd, width: 5
  wire :ldq_3_bits_uop_mem_size, width: 2
  wire :ldq_3_bits_uop_mem_signed
  wire :ldq_3_bits_uop_is_fence
  wire :ldq_3_bits_uop_is_fencei
  wire :ldq_3_bits_uop_is_amo
  wire :ldq_3_bits_uop_uses_ldq
  wire :ldq_3_bits_uop_uses_stq
  wire :ldq_3_bits_uop_is_sys_pc2epc
  wire :ldq_3_bits_uop_is_unique
  wire :ldq_3_bits_uop_flush_on_commit
  wire :ldq_3_bits_uop_ldst_is_rs1
  wire :ldq_3_bits_uop_ldst, width: 6
  wire :ldq_3_bits_uop_lrs1, width: 6
  wire :ldq_3_bits_uop_lrs2, width: 6
  wire :ldq_3_bits_uop_lrs3, width: 6
  wire :ldq_3_bits_uop_ldst_val
  wire :ldq_3_bits_uop_dst_rtype, width: 2
  wire :ldq_3_bits_uop_lrs1_rtype, width: 2
  wire :ldq_3_bits_uop_lrs2_rtype, width: 2
  wire :ldq_3_bits_uop_frs3_en
  wire :ldq_3_bits_uop_fp_val
  wire :ldq_3_bits_uop_fp_single
  wire :ldq_3_bits_uop_xcpt_pf_if
  wire :ldq_3_bits_uop_xcpt_ae_if
  wire :ldq_3_bits_uop_xcpt_ma_if
  wire :ldq_3_bits_uop_bp_debug_if
  wire :ldq_3_bits_uop_bp_xcpt_if
  wire :ldq_3_bits_uop_debug_fsrc, width: 2
  wire :ldq_3_bits_uop_debug_tsrc, width: 2
  wire :ldq_3_bits_addr_valid
  wire :ldq_3_bits_addr_bits, width: 40
  wire :ldq_3_bits_addr_is_virtual
  wire :ldq_3_bits_addr_is_uncacheable
  wire :ldq_3_bits_executed
  wire :ldq_3_bits_succeeded
  wire :ldq_3_bits_order_fail
  wire :ldq_3_bits_observed
  wire :ldq_3_bits_st_dep_mask, width: 8
  wire :ldq_3_bits_youngest_stq_idx, width: 3
  wire :ldq_3_bits_forward_std_val
  wire :ldq_3_bits_forward_stq_idx, width: 3
  wire :ldq_4_valid
  wire :ldq_4_bits_uop_uopc, width: 7
  wire :ldq_4_bits_uop_inst, width: 32
  wire :ldq_4_bits_uop_debug_inst, width: 32
  wire :ldq_4_bits_uop_is_rvc
  wire :ldq_4_bits_uop_debug_pc, width: 40
  wire :ldq_4_bits_uop_iq_type, width: 3
  wire :ldq_4_bits_uop_fu_code, width: 10
  wire :ldq_4_bits_uop_ctrl_br_type, width: 4
  wire :ldq_4_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_4_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_4_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_4_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_4_bits_uop_ctrl_fcn_dw
  wire :ldq_4_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_4_bits_uop_ctrl_is_load
  wire :ldq_4_bits_uop_ctrl_is_sta
  wire :ldq_4_bits_uop_ctrl_is_std
  wire :ldq_4_bits_uop_iw_state, width: 2
  wire :ldq_4_bits_uop_iw_p1_poisoned
  wire :ldq_4_bits_uop_iw_p2_poisoned
  wire :ldq_4_bits_uop_is_br
  wire :ldq_4_bits_uop_is_jalr
  wire :ldq_4_bits_uop_is_jal
  wire :ldq_4_bits_uop_is_sfb
  wire :ldq_4_bits_uop_br_mask, width: 8
  wire :ldq_4_bits_uop_br_tag, width: 3
  wire :ldq_4_bits_uop_ftq_idx, width: 4
  wire :ldq_4_bits_uop_edge_inst
  wire :ldq_4_bits_uop_pc_lob, width: 6
  wire :ldq_4_bits_uop_taken
  wire :ldq_4_bits_uop_imm_packed, width: 20
  wire :ldq_4_bits_uop_csr_addr, width: 12
  wire :ldq_4_bits_uop_rob_idx, width: 5
  wire :ldq_4_bits_uop_ldq_idx, width: 3
  wire :ldq_4_bits_uop_stq_idx, width: 3
  wire :ldq_4_bits_uop_rxq_idx, width: 2
  wire :ldq_4_bits_uop_pdst, width: 6
  wire :ldq_4_bits_uop_prs1, width: 6
  wire :ldq_4_bits_uop_prs2, width: 6
  wire :ldq_4_bits_uop_prs3, width: 6
  wire :ldq_4_bits_uop_prs1_busy
  wire :ldq_4_bits_uop_prs2_busy
  wire :ldq_4_bits_uop_prs3_busy
  wire :ldq_4_bits_uop_stale_pdst, width: 6
  wire :ldq_4_bits_uop_exception
  wire :ldq_4_bits_uop_exc_cause, width: 64
  wire :ldq_4_bits_uop_bypassable
  wire :ldq_4_bits_uop_mem_cmd, width: 5
  wire :ldq_4_bits_uop_mem_size, width: 2
  wire :ldq_4_bits_uop_mem_signed
  wire :ldq_4_bits_uop_is_fence
  wire :ldq_4_bits_uop_is_fencei
  wire :ldq_4_bits_uop_is_amo
  wire :ldq_4_bits_uop_uses_ldq
  wire :ldq_4_bits_uop_uses_stq
  wire :ldq_4_bits_uop_is_sys_pc2epc
  wire :ldq_4_bits_uop_is_unique
  wire :ldq_4_bits_uop_flush_on_commit
  wire :ldq_4_bits_uop_ldst_is_rs1
  wire :ldq_4_bits_uop_ldst, width: 6
  wire :ldq_4_bits_uop_lrs1, width: 6
  wire :ldq_4_bits_uop_lrs2, width: 6
  wire :ldq_4_bits_uop_lrs3, width: 6
  wire :ldq_4_bits_uop_ldst_val
  wire :ldq_4_bits_uop_dst_rtype, width: 2
  wire :ldq_4_bits_uop_lrs1_rtype, width: 2
  wire :ldq_4_bits_uop_lrs2_rtype, width: 2
  wire :ldq_4_bits_uop_frs3_en
  wire :ldq_4_bits_uop_fp_val
  wire :ldq_4_bits_uop_fp_single
  wire :ldq_4_bits_uop_xcpt_pf_if
  wire :ldq_4_bits_uop_xcpt_ae_if
  wire :ldq_4_bits_uop_xcpt_ma_if
  wire :ldq_4_bits_uop_bp_debug_if
  wire :ldq_4_bits_uop_bp_xcpt_if
  wire :ldq_4_bits_uop_debug_fsrc, width: 2
  wire :ldq_4_bits_uop_debug_tsrc, width: 2
  wire :ldq_4_bits_addr_valid
  wire :ldq_4_bits_addr_bits, width: 40
  wire :ldq_4_bits_addr_is_virtual
  wire :ldq_4_bits_addr_is_uncacheable
  wire :ldq_4_bits_executed
  wire :ldq_4_bits_succeeded
  wire :ldq_4_bits_order_fail
  wire :ldq_4_bits_observed
  wire :ldq_4_bits_st_dep_mask, width: 8
  wire :ldq_4_bits_youngest_stq_idx, width: 3
  wire :ldq_4_bits_forward_std_val
  wire :ldq_4_bits_forward_stq_idx, width: 3
  wire :ldq_5_valid
  wire :ldq_5_bits_uop_uopc, width: 7
  wire :ldq_5_bits_uop_inst, width: 32
  wire :ldq_5_bits_uop_debug_inst, width: 32
  wire :ldq_5_bits_uop_is_rvc
  wire :ldq_5_bits_uop_debug_pc, width: 40
  wire :ldq_5_bits_uop_iq_type, width: 3
  wire :ldq_5_bits_uop_fu_code, width: 10
  wire :ldq_5_bits_uop_ctrl_br_type, width: 4
  wire :ldq_5_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_5_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_5_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_5_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_5_bits_uop_ctrl_fcn_dw
  wire :ldq_5_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_5_bits_uop_ctrl_is_load
  wire :ldq_5_bits_uop_ctrl_is_sta
  wire :ldq_5_bits_uop_ctrl_is_std
  wire :ldq_5_bits_uop_iw_state, width: 2
  wire :ldq_5_bits_uop_iw_p1_poisoned
  wire :ldq_5_bits_uop_iw_p2_poisoned
  wire :ldq_5_bits_uop_is_br
  wire :ldq_5_bits_uop_is_jalr
  wire :ldq_5_bits_uop_is_jal
  wire :ldq_5_bits_uop_is_sfb
  wire :ldq_5_bits_uop_br_mask, width: 8
  wire :ldq_5_bits_uop_br_tag, width: 3
  wire :ldq_5_bits_uop_ftq_idx, width: 4
  wire :ldq_5_bits_uop_edge_inst
  wire :ldq_5_bits_uop_pc_lob, width: 6
  wire :ldq_5_bits_uop_taken
  wire :ldq_5_bits_uop_imm_packed, width: 20
  wire :ldq_5_bits_uop_csr_addr, width: 12
  wire :ldq_5_bits_uop_rob_idx, width: 5
  wire :ldq_5_bits_uop_ldq_idx, width: 3
  wire :ldq_5_bits_uop_stq_idx, width: 3
  wire :ldq_5_bits_uop_rxq_idx, width: 2
  wire :ldq_5_bits_uop_pdst, width: 6
  wire :ldq_5_bits_uop_prs1, width: 6
  wire :ldq_5_bits_uop_prs2, width: 6
  wire :ldq_5_bits_uop_prs3, width: 6
  wire :ldq_5_bits_uop_prs1_busy
  wire :ldq_5_bits_uop_prs2_busy
  wire :ldq_5_bits_uop_prs3_busy
  wire :ldq_5_bits_uop_stale_pdst, width: 6
  wire :ldq_5_bits_uop_exception
  wire :ldq_5_bits_uop_exc_cause, width: 64
  wire :ldq_5_bits_uop_bypassable
  wire :ldq_5_bits_uop_mem_cmd, width: 5
  wire :ldq_5_bits_uop_mem_size, width: 2
  wire :ldq_5_bits_uop_mem_signed
  wire :ldq_5_bits_uop_is_fence
  wire :ldq_5_bits_uop_is_fencei
  wire :ldq_5_bits_uop_is_amo
  wire :ldq_5_bits_uop_uses_ldq
  wire :ldq_5_bits_uop_uses_stq
  wire :ldq_5_bits_uop_is_sys_pc2epc
  wire :ldq_5_bits_uop_is_unique
  wire :ldq_5_bits_uop_flush_on_commit
  wire :ldq_5_bits_uop_ldst_is_rs1
  wire :ldq_5_bits_uop_ldst, width: 6
  wire :ldq_5_bits_uop_lrs1, width: 6
  wire :ldq_5_bits_uop_lrs2, width: 6
  wire :ldq_5_bits_uop_lrs3, width: 6
  wire :ldq_5_bits_uop_ldst_val
  wire :ldq_5_bits_uop_dst_rtype, width: 2
  wire :ldq_5_bits_uop_lrs1_rtype, width: 2
  wire :ldq_5_bits_uop_lrs2_rtype, width: 2
  wire :ldq_5_bits_uop_frs3_en
  wire :ldq_5_bits_uop_fp_val
  wire :ldq_5_bits_uop_fp_single
  wire :ldq_5_bits_uop_xcpt_pf_if
  wire :ldq_5_bits_uop_xcpt_ae_if
  wire :ldq_5_bits_uop_xcpt_ma_if
  wire :ldq_5_bits_uop_bp_debug_if
  wire :ldq_5_bits_uop_bp_xcpt_if
  wire :ldq_5_bits_uop_debug_fsrc, width: 2
  wire :ldq_5_bits_uop_debug_tsrc, width: 2
  wire :ldq_5_bits_addr_valid
  wire :ldq_5_bits_addr_bits, width: 40
  wire :ldq_5_bits_addr_is_virtual
  wire :ldq_5_bits_addr_is_uncacheable
  wire :ldq_5_bits_executed
  wire :ldq_5_bits_succeeded
  wire :ldq_5_bits_order_fail
  wire :ldq_5_bits_observed
  wire :ldq_5_bits_st_dep_mask, width: 8
  wire :ldq_5_bits_youngest_stq_idx, width: 3
  wire :ldq_5_bits_forward_std_val
  wire :ldq_5_bits_forward_stq_idx, width: 3
  wire :ldq_6_valid
  wire :ldq_6_bits_uop_uopc, width: 7
  wire :ldq_6_bits_uop_inst, width: 32
  wire :ldq_6_bits_uop_debug_inst, width: 32
  wire :ldq_6_bits_uop_is_rvc
  wire :ldq_6_bits_uop_debug_pc, width: 40
  wire :ldq_6_bits_uop_iq_type, width: 3
  wire :ldq_6_bits_uop_fu_code, width: 10
  wire :ldq_6_bits_uop_ctrl_br_type, width: 4
  wire :ldq_6_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_6_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_6_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_6_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_6_bits_uop_ctrl_fcn_dw
  wire :ldq_6_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_6_bits_uop_ctrl_is_load
  wire :ldq_6_bits_uop_ctrl_is_sta
  wire :ldq_6_bits_uop_ctrl_is_std
  wire :ldq_6_bits_uop_iw_state, width: 2
  wire :ldq_6_bits_uop_iw_p1_poisoned
  wire :ldq_6_bits_uop_iw_p2_poisoned
  wire :ldq_6_bits_uop_is_br
  wire :ldq_6_bits_uop_is_jalr
  wire :ldq_6_bits_uop_is_jal
  wire :ldq_6_bits_uop_is_sfb
  wire :ldq_6_bits_uop_br_mask, width: 8
  wire :ldq_6_bits_uop_br_tag, width: 3
  wire :ldq_6_bits_uop_ftq_idx, width: 4
  wire :ldq_6_bits_uop_edge_inst
  wire :ldq_6_bits_uop_pc_lob, width: 6
  wire :ldq_6_bits_uop_taken
  wire :ldq_6_bits_uop_imm_packed, width: 20
  wire :ldq_6_bits_uop_csr_addr, width: 12
  wire :ldq_6_bits_uop_rob_idx, width: 5
  wire :ldq_6_bits_uop_ldq_idx, width: 3
  wire :ldq_6_bits_uop_stq_idx, width: 3
  wire :ldq_6_bits_uop_rxq_idx, width: 2
  wire :ldq_6_bits_uop_pdst, width: 6
  wire :ldq_6_bits_uop_prs1, width: 6
  wire :ldq_6_bits_uop_prs2, width: 6
  wire :ldq_6_bits_uop_prs3, width: 6
  wire :ldq_6_bits_uop_prs1_busy
  wire :ldq_6_bits_uop_prs2_busy
  wire :ldq_6_bits_uop_prs3_busy
  wire :ldq_6_bits_uop_stale_pdst, width: 6
  wire :ldq_6_bits_uop_exception
  wire :ldq_6_bits_uop_exc_cause, width: 64
  wire :ldq_6_bits_uop_bypassable
  wire :ldq_6_bits_uop_mem_cmd, width: 5
  wire :ldq_6_bits_uop_mem_size, width: 2
  wire :ldq_6_bits_uop_mem_signed
  wire :ldq_6_bits_uop_is_fence
  wire :ldq_6_bits_uop_is_fencei
  wire :ldq_6_bits_uop_is_amo
  wire :ldq_6_bits_uop_uses_ldq
  wire :ldq_6_bits_uop_uses_stq
  wire :ldq_6_bits_uop_is_sys_pc2epc
  wire :ldq_6_bits_uop_is_unique
  wire :ldq_6_bits_uop_flush_on_commit
  wire :ldq_6_bits_uop_ldst_is_rs1
  wire :ldq_6_bits_uop_ldst, width: 6
  wire :ldq_6_bits_uop_lrs1, width: 6
  wire :ldq_6_bits_uop_lrs2, width: 6
  wire :ldq_6_bits_uop_lrs3, width: 6
  wire :ldq_6_bits_uop_ldst_val
  wire :ldq_6_bits_uop_dst_rtype, width: 2
  wire :ldq_6_bits_uop_lrs1_rtype, width: 2
  wire :ldq_6_bits_uop_lrs2_rtype, width: 2
  wire :ldq_6_bits_uop_frs3_en
  wire :ldq_6_bits_uop_fp_val
  wire :ldq_6_bits_uop_fp_single
  wire :ldq_6_bits_uop_xcpt_pf_if
  wire :ldq_6_bits_uop_xcpt_ae_if
  wire :ldq_6_bits_uop_xcpt_ma_if
  wire :ldq_6_bits_uop_bp_debug_if
  wire :ldq_6_bits_uop_bp_xcpt_if
  wire :ldq_6_bits_uop_debug_fsrc, width: 2
  wire :ldq_6_bits_uop_debug_tsrc, width: 2
  wire :ldq_6_bits_addr_valid
  wire :ldq_6_bits_addr_bits, width: 40
  wire :ldq_6_bits_addr_is_virtual
  wire :ldq_6_bits_addr_is_uncacheable
  wire :ldq_6_bits_executed
  wire :ldq_6_bits_succeeded
  wire :ldq_6_bits_order_fail
  wire :ldq_6_bits_observed
  wire :ldq_6_bits_st_dep_mask, width: 8
  wire :ldq_6_bits_youngest_stq_idx, width: 3
  wire :ldq_6_bits_forward_std_val
  wire :ldq_6_bits_forward_stq_idx, width: 3
  wire :ldq_7_valid
  wire :ldq_7_bits_uop_uopc, width: 7
  wire :ldq_7_bits_uop_inst, width: 32
  wire :ldq_7_bits_uop_debug_inst, width: 32
  wire :ldq_7_bits_uop_is_rvc
  wire :ldq_7_bits_uop_debug_pc, width: 40
  wire :ldq_7_bits_uop_iq_type, width: 3
  wire :ldq_7_bits_uop_fu_code, width: 10
  wire :ldq_7_bits_uop_ctrl_br_type, width: 4
  wire :ldq_7_bits_uop_ctrl_op1_sel, width: 2
  wire :ldq_7_bits_uop_ctrl_op2_sel, width: 3
  wire :ldq_7_bits_uop_ctrl_imm_sel, width: 3
  wire :ldq_7_bits_uop_ctrl_op_fcn, width: 5
  wire :ldq_7_bits_uop_ctrl_fcn_dw
  wire :ldq_7_bits_uop_ctrl_csr_cmd, width: 3
  wire :ldq_7_bits_uop_ctrl_is_load
  wire :ldq_7_bits_uop_ctrl_is_sta
  wire :ldq_7_bits_uop_ctrl_is_std
  wire :ldq_7_bits_uop_iw_state, width: 2
  wire :ldq_7_bits_uop_iw_p1_poisoned
  wire :ldq_7_bits_uop_iw_p2_poisoned
  wire :ldq_7_bits_uop_is_br
  wire :ldq_7_bits_uop_is_jalr
  wire :ldq_7_bits_uop_is_jal
  wire :ldq_7_bits_uop_is_sfb
  wire :ldq_7_bits_uop_br_mask, width: 8
  wire :ldq_7_bits_uop_br_tag, width: 3
  wire :ldq_7_bits_uop_ftq_idx, width: 4
  wire :ldq_7_bits_uop_edge_inst
  wire :ldq_7_bits_uop_pc_lob, width: 6
  wire :ldq_7_bits_uop_taken
  wire :ldq_7_bits_uop_imm_packed, width: 20
  wire :ldq_7_bits_uop_csr_addr, width: 12
  wire :ldq_7_bits_uop_rob_idx, width: 5
  wire :ldq_7_bits_uop_ldq_idx, width: 3
  wire :ldq_7_bits_uop_stq_idx, width: 3
  wire :ldq_7_bits_uop_rxq_idx, width: 2
  wire :ldq_7_bits_uop_pdst, width: 6
  wire :ldq_7_bits_uop_prs1, width: 6
  wire :ldq_7_bits_uop_prs2, width: 6
  wire :ldq_7_bits_uop_prs3, width: 6
  wire :ldq_7_bits_uop_prs1_busy
  wire :ldq_7_bits_uop_prs2_busy
  wire :ldq_7_bits_uop_prs3_busy
  wire :ldq_7_bits_uop_stale_pdst, width: 6
  wire :ldq_7_bits_uop_exception
  wire :ldq_7_bits_uop_exc_cause, width: 64
  wire :ldq_7_bits_uop_bypassable
  wire :ldq_7_bits_uop_mem_cmd, width: 5
  wire :ldq_7_bits_uop_mem_size, width: 2
  wire :ldq_7_bits_uop_mem_signed
  wire :ldq_7_bits_uop_is_fence
  wire :ldq_7_bits_uop_is_fencei
  wire :ldq_7_bits_uop_is_amo
  wire :ldq_7_bits_uop_uses_ldq
  wire :ldq_7_bits_uop_uses_stq
  wire :ldq_7_bits_uop_is_sys_pc2epc
  wire :ldq_7_bits_uop_is_unique
  wire :ldq_7_bits_uop_flush_on_commit
  wire :ldq_7_bits_uop_ldst_is_rs1
  wire :ldq_7_bits_uop_ldst, width: 6
  wire :ldq_7_bits_uop_lrs1, width: 6
  wire :ldq_7_bits_uop_lrs2, width: 6
  wire :ldq_7_bits_uop_lrs3, width: 6
  wire :ldq_7_bits_uop_ldst_val
  wire :ldq_7_bits_uop_dst_rtype, width: 2
  wire :ldq_7_bits_uop_lrs1_rtype, width: 2
  wire :ldq_7_bits_uop_lrs2_rtype, width: 2
  wire :ldq_7_bits_uop_frs3_en
  wire :ldq_7_bits_uop_fp_val
  wire :ldq_7_bits_uop_fp_single
  wire :ldq_7_bits_uop_xcpt_pf_if
  wire :ldq_7_bits_uop_xcpt_ae_if
  wire :ldq_7_bits_uop_xcpt_ma_if
  wire :ldq_7_bits_uop_bp_debug_if
  wire :ldq_7_bits_uop_bp_xcpt_if
  wire :ldq_7_bits_uop_debug_fsrc, width: 2
  wire :ldq_7_bits_uop_debug_tsrc, width: 2
  wire :ldq_7_bits_addr_valid
  wire :ldq_7_bits_addr_bits, width: 40
  wire :ldq_7_bits_addr_is_virtual
  wire :ldq_7_bits_addr_is_uncacheable
  wire :ldq_7_bits_executed
  wire :ldq_7_bits_succeeded
  wire :ldq_7_bits_order_fail
  wire :ldq_7_bits_observed
  wire :ldq_7_bits_st_dep_mask, width: 8
  wire :ldq_7_bits_youngest_stq_idx, width: 3
  wire :ldq_7_bits_forward_std_val
  wire :ldq_7_bits_forward_stq_idx, width: 3
  wire :stq_0_valid
  wire :stq_0_bits_uop_uopc, width: 7
  wire :stq_0_bits_uop_inst, width: 32
  wire :stq_0_bits_uop_debug_inst, width: 32
  wire :stq_0_bits_uop_is_rvc
  wire :stq_0_bits_uop_debug_pc, width: 40
  wire :stq_0_bits_uop_iq_type, width: 3
  wire :stq_0_bits_uop_fu_code, width: 10
  wire :stq_0_bits_uop_ctrl_br_type, width: 4
  wire :stq_0_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_0_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_0_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_0_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_0_bits_uop_ctrl_fcn_dw
  wire :stq_0_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_0_bits_uop_ctrl_is_load
  wire :stq_0_bits_uop_ctrl_is_sta
  wire :stq_0_bits_uop_ctrl_is_std
  wire :stq_0_bits_uop_iw_state, width: 2
  wire :stq_0_bits_uop_iw_p1_poisoned
  wire :stq_0_bits_uop_iw_p2_poisoned
  wire :stq_0_bits_uop_is_br
  wire :stq_0_bits_uop_is_jalr
  wire :stq_0_bits_uop_is_jal
  wire :stq_0_bits_uop_is_sfb
  wire :stq_0_bits_uop_br_mask, width: 8
  wire :stq_0_bits_uop_br_tag, width: 3
  wire :stq_0_bits_uop_ftq_idx, width: 4
  wire :stq_0_bits_uop_edge_inst
  wire :stq_0_bits_uop_pc_lob, width: 6
  wire :stq_0_bits_uop_taken
  wire :stq_0_bits_uop_imm_packed, width: 20
  wire :stq_0_bits_uop_csr_addr, width: 12
  wire :stq_0_bits_uop_rob_idx, width: 5
  wire :stq_0_bits_uop_ldq_idx, width: 3
  wire :stq_0_bits_uop_stq_idx, width: 3
  wire :stq_0_bits_uop_rxq_idx, width: 2
  wire :stq_0_bits_uop_pdst, width: 6
  wire :stq_0_bits_uop_prs1, width: 6
  wire :stq_0_bits_uop_prs2, width: 6
  wire :stq_0_bits_uop_prs3, width: 6
  wire :stq_0_bits_uop_ppred, width: 4
  wire :stq_0_bits_uop_prs1_busy
  wire :stq_0_bits_uop_prs2_busy
  wire :stq_0_bits_uop_prs3_busy
  wire :stq_0_bits_uop_ppred_busy
  wire :stq_0_bits_uop_stale_pdst, width: 6
  wire :stq_0_bits_uop_exception
  wire :stq_0_bits_uop_exc_cause, width: 64
  wire :stq_0_bits_uop_bypassable
  wire :stq_0_bits_uop_mem_cmd, width: 5
  wire :stq_0_bits_uop_mem_size, width: 2
  wire :stq_0_bits_uop_mem_signed
  wire :stq_0_bits_uop_is_fence
  wire :stq_0_bits_uop_is_fencei
  wire :stq_0_bits_uop_is_amo
  wire :stq_0_bits_uop_uses_ldq
  wire :stq_0_bits_uop_uses_stq
  wire :stq_0_bits_uop_is_sys_pc2epc
  wire :stq_0_bits_uop_is_unique
  wire :stq_0_bits_uop_flush_on_commit
  wire :stq_0_bits_uop_ldst_is_rs1
  wire :stq_0_bits_uop_ldst, width: 6
  wire :stq_0_bits_uop_lrs1, width: 6
  wire :stq_0_bits_uop_lrs2, width: 6
  wire :stq_0_bits_uop_lrs3, width: 6
  wire :stq_0_bits_uop_ldst_val
  wire :stq_0_bits_uop_dst_rtype, width: 2
  wire :stq_0_bits_uop_lrs1_rtype, width: 2
  wire :stq_0_bits_uop_lrs2_rtype, width: 2
  wire :stq_0_bits_uop_frs3_en
  wire :stq_0_bits_uop_fp_val
  wire :stq_0_bits_uop_fp_single
  wire :stq_0_bits_uop_xcpt_pf_if
  wire :stq_0_bits_uop_xcpt_ae_if
  wire :stq_0_bits_uop_xcpt_ma_if
  wire :stq_0_bits_uop_bp_debug_if
  wire :stq_0_bits_uop_bp_xcpt_if
  wire :stq_0_bits_uop_debug_fsrc, width: 2
  wire :stq_0_bits_uop_debug_tsrc, width: 2
  wire :stq_0_bits_addr_valid
  wire :stq_0_bits_addr_bits, width: 40
  wire :stq_0_bits_addr_is_virtual
  wire :stq_0_bits_data_valid
  wire :stq_0_bits_data_bits, width: 64
  wire :stq_0_bits_committed
  wire :stq_0_bits_succeeded
  wire :stq_1_valid
  wire :stq_1_bits_uop_uopc, width: 7
  wire :stq_1_bits_uop_inst, width: 32
  wire :stq_1_bits_uop_debug_inst, width: 32
  wire :stq_1_bits_uop_is_rvc
  wire :stq_1_bits_uop_debug_pc, width: 40
  wire :stq_1_bits_uop_iq_type, width: 3
  wire :stq_1_bits_uop_fu_code, width: 10
  wire :stq_1_bits_uop_ctrl_br_type, width: 4
  wire :stq_1_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_1_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_1_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_1_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_1_bits_uop_ctrl_fcn_dw
  wire :stq_1_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_1_bits_uop_ctrl_is_load
  wire :stq_1_bits_uop_ctrl_is_sta
  wire :stq_1_bits_uop_ctrl_is_std
  wire :stq_1_bits_uop_iw_state, width: 2
  wire :stq_1_bits_uop_iw_p1_poisoned
  wire :stq_1_bits_uop_iw_p2_poisoned
  wire :stq_1_bits_uop_is_br
  wire :stq_1_bits_uop_is_jalr
  wire :stq_1_bits_uop_is_jal
  wire :stq_1_bits_uop_is_sfb
  wire :stq_1_bits_uop_br_mask, width: 8
  wire :stq_1_bits_uop_br_tag, width: 3
  wire :stq_1_bits_uop_ftq_idx, width: 4
  wire :stq_1_bits_uop_edge_inst
  wire :stq_1_bits_uop_pc_lob, width: 6
  wire :stq_1_bits_uop_taken
  wire :stq_1_bits_uop_imm_packed, width: 20
  wire :stq_1_bits_uop_csr_addr, width: 12
  wire :stq_1_bits_uop_rob_idx, width: 5
  wire :stq_1_bits_uop_ldq_idx, width: 3
  wire :stq_1_bits_uop_stq_idx, width: 3
  wire :stq_1_bits_uop_rxq_idx, width: 2
  wire :stq_1_bits_uop_pdst, width: 6
  wire :stq_1_bits_uop_prs1, width: 6
  wire :stq_1_bits_uop_prs2, width: 6
  wire :stq_1_bits_uop_prs3, width: 6
  wire :stq_1_bits_uop_ppred, width: 4
  wire :stq_1_bits_uop_prs1_busy
  wire :stq_1_bits_uop_prs2_busy
  wire :stq_1_bits_uop_prs3_busy
  wire :stq_1_bits_uop_ppred_busy
  wire :stq_1_bits_uop_stale_pdst, width: 6
  wire :stq_1_bits_uop_exception
  wire :stq_1_bits_uop_exc_cause, width: 64
  wire :stq_1_bits_uop_bypassable
  wire :stq_1_bits_uop_mem_cmd, width: 5
  wire :stq_1_bits_uop_mem_size, width: 2
  wire :stq_1_bits_uop_mem_signed
  wire :stq_1_bits_uop_is_fence
  wire :stq_1_bits_uop_is_fencei
  wire :stq_1_bits_uop_is_amo
  wire :stq_1_bits_uop_uses_ldq
  wire :stq_1_bits_uop_uses_stq
  wire :stq_1_bits_uop_is_sys_pc2epc
  wire :stq_1_bits_uop_is_unique
  wire :stq_1_bits_uop_flush_on_commit
  wire :stq_1_bits_uop_ldst_is_rs1
  wire :stq_1_bits_uop_ldst, width: 6
  wire :stq_1_bits_uop_lrs1, width: 6
  wire :stq_1_bits_uop_lrs2, width: 6
  wire :stq_1_bits_uop_lrs3, width: 6
  wire :stq_1_bits_uop_ldst_val
  wire :stq_1_bits_uop_dst_rtype, width: 2
  wire :stq_1_bits_uop_lrs1_rtype, width: 2
  wire :stq_1_bits_uop_lrs2_rtype, width: 2
  wire :stq_1_bits_uop_frs3_en
  wire :stq_1_bits_uop_fp_val
  wire :stq_1_bits_uop_fp_single
  wire :stq_1_bits_uop_xcpt_pf_if
  wire :stq_1_bits_uop_xcpt_ae_if
  wire :stq_1_bits_uop_xcpt_ma_if
  wire :stq_1_bits_uop_bp_debug_if
  wire :stq_1_bits_uop_bp_xcpt_if
  wire :stq_1_bits_uop_debug_fsrc, width: 2
  wire :stq_1_bits_uop_debug_tsrc, width: 2
  wire :stq_1_bits_addr_valid
  wire :stq_1_bits_addr_bits, width: 40
  wire :stq_1_bits_addr_is_virtual
  wire :stq_1_bits_data_valid
  wire :stq_1_bits_data_bits, width: 64
  wire :stq_1_bits_committed
  wire :stq_1_bits_succeeded
  wire :stq_2_valid
  wire :stq_2_bits_uop_uopc, width: 7
  wire :stq_2_bits_uop_inst, width: 32
  wire :stq_2_bits_uop_debug_inst, width: 32
  wire :stq_2_bits_uop_is_rvc
  wire :stq_2_bits_uop_debug_pc, width: 40
  wire :stq_2_bits_uop_iq_type, width: 3
  wire :stq_2_bits_uop_fu_code, width: 10
  wire :stq_2_bits_uop_ctrl_br_type, width: 4
  wire :stq_2_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_2_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_2_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_2_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_2_bits_uop_ctrl_fcn_dw
  wire :stq_2_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_2_bits_uop_ctrl_is_load
  wire :stq_2_bits_uop_ctrl_is_sta
  wire :stq_2_bits_uop_ctrl_is_std
  wire :stq_2_bits_uop_iw_state, width: 2
  wire :stq_2_bits_uop_iw_p1_poisoned
  wire :stq_2_bits_uop_iw_p2_poisoned
  wire :stq_2_bits_uop_is_br
  wire :stq_2_bits_uop_is_jalr
  wire :stq_2_bits_uop_is_jal
  wire :stq_2_bits_uop_is_sfb
  wire :stq_2_bits_uop_br_mask, width: 8
  wire :stq_2_bits_uop_br_tag, width: 3
  wire :stq_2_bits_uop_ftq_idx, width: 4
  wire :stq_2_bits_uop_edge_inst
  wire :stq_2_bits_uop_pc_lob, width: 6
  wire :stq_2_bits_uop_taken
  wire :stq_2_bits_uop_imm_packed, width: 20
  wire :stq_2_bits_uop_csr_addr, width: 12
  wire :stq_2_bits_uop_rob_idx, width: 5
  wire :stq_2_bits_uop_ldq_idx, width: 3
  wire :stq_2_bits_uop_stq_idx, width: 3
  wire :stq_2_bits_uop_rxq_idx, width: 2
  wire :stq_2_bits_uop_pdst, width: 6
  wire :stq_2_bits_uop_prs1, width: 6
  wire :stq_2_bits_uop_prs2, width: 6
  wire :stq_2_bits_uop_prs3, width: 6
  wire :stq_2_bits_uop_ppred, width: 4
  wire :stq_2_bits_uop_prs1_busy
  wire :stq_2_bits_uop_prs2_busy
  wire :stq_2_bits_uop_prs3_busy
  wire :stq_2_bits_uop_ppred_busy
  wire :stq_2_bits_uop_stale_pdst, width: 6
  wire :stq_2_bits_uop_exception
  wire :stq_2_bits_uop_exc_cause, width: 64
  wire :stq_2_bits_uop_bypassable
  wire :stq_2_bits_uop_mem_cmd, width: 5
  wire :stq_2_bits_uop_mem_size, width: 2
  wire :stq_2_bits_uop_mem_signed
  wire :stq_2_bits_uop_is_fence
  wire :stq_2_bits_uop_is_fencei
  wire :stq_2_bits_uop_is_amo
  wire :stq_2_bits_uop_uses_ldq
  wire :stq_2_bits_uop_uses_stq
  wire :stq_2_bits_uop_is_sys_pc2epc
  wire :stq_2_bits_uop_is_unique
  wire :stq_2_bits_uop_flush_on_commit
  wire :stq_2_bits_uop_ldst_is_rs1
  wire :stq_2_bits_uop_ldst, width: 6
  wire :stq_2_bits_uop_lrs1, width: 6
  wire :stq_2_bits_uop_lrs2, width: 6
  wire :stq_2_bits_uop_lrs3, width: 6
  wire :stq_2_bits_uop_ldst_val
  wire :stq_2_bits_uop_dst_rtype, width: 2
  wire :stq_2_bits_uop_lrs1_rtype, width: 2
  wire :stq_2_bits_uop_lrs2_rtype, width: 2
  wire :stq_2_bits_uop_frs3_en
  wire :stq_2_bits_uop_fp_val
  wire :stq_2_bits_uop_fp_single
  wire :stq_2_bits_uop_xcpt_pf_if
  wire :stq_2_bits_uop_xcpt_ae_if
  wire :stq_2_bits_uop_xcpt_ma_if
  wire :stq_2_bits_uop_bp_debug_if
  wire :stq_2_bits_uop_bp_xcpt_if
  wire :stq_2_bits_uop_debug_fsrc, width: 2
  wire :stq_2_bits_uop_debug_tsrc, width: 2
  wire :stq_2_bits_addr_valid
  wire :stq_2_bits_addr_bits, width: 40
  wire :stq_2_bits_addr_is_virtual
  wire :stq_2_bits_data_valid
  wire :stq_2_bits_data_bits, width: 64
  wire :stq_2_bits_committed
  wire :stq_2_bits_succeeded
  wire :stq_3_valid
  wire :stq_3_bits_uop_uopc, width: 7
  wire :stq_3_bits_uop_inst, width: 32
  wire :stq_3_bits_uop_debug_inst, width: 32
  wire :stq_3_bits_uop_is_rvc
  wire :stq_3_bits_uop_debug_pc, width: 40
  wire :stq_3_bits_uop_iq_type, width: 3
  wire :stq_3_bits_uop_fu_code, width: 10
  wire :stq_3_bits_uop_ctrl_br_type, width: 4
  wire :stq_3_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_3_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_3_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_3_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_3_bits_uop_ctrl_fcn_dw
  wire :stq_3_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_3_bits_uop_ctrl_is_load
  wire :stq_3_bits_uop_ctrl_is_sta
  wire :stq_3_bits_uop_ctrl_is_std
  wire :stq_3_bits_uop_iw_state, width: 2
  wire :stq_3_bits_uop_iw_p1_poisoned
  wire :stq_3_bits_uop_iw_p2_poisoned
  wire :stq_3_bits_uop_is_br
  wire :stq_3_bits_uop_is_jalr
  wire :stq_3_bits_uop_is_jal
  wire :stq_3_bits_uop_is_sfb
  wire :stq_3_bits_uop_br_mask, width: 8
  wire :stq_3_bits_uop_br_tag, width: 3
  wire :stq_3_bits_uop_ftq_idx, width: 4
  wire :stq_3_bits_uop_edge_inst
  wire :stq_3_bits_uop_pc_lob, width: 6
  wire :stq_3_bits_uop_taken
  wire :stq_3_bits_uop_imm_packed, width: 20
  wire :stq_3_bits_uop_csr_addr, width: 12
  wire :stq_3_bits_uop_rob_idx, width: 5
  wire :stq_3_bits_uop_ldq_idx, width: 3
  wire :stq_3_bits_uop_stq_idx, width: 3
  wire :stq_3_bits_uop_rxq_idx, width: 2
  wire :stq_3_bits_uop_pdst, width: 6
  wire :stq_3_bits_uop_prs1, width: 6
  wire :stq_3_bits_uop_prs2, width: 6
  wire :stq_3_bits_uop_prs3, width: 6
  wire :stq_3_bits_uop_ppred, width: 4
  wire :stq_3_bits_uop_prs1_busy
  wire :stq_3_bits_uop_prs2_busy
  wire :stq_3_bits_uop_prs3_busy
  wire :stq_3_bits_uop_ppred_busy
  wire :stq_3_bits_uop_stale_pdst, width: 6
  wire :stq_3_bits_uop_exception
  wire :stq_3_bits_uop_exc_cause, width: 64
  wire :stq_3_bits_uop_bypassable
  wire :stq_3_bits_uop_mem_cmd, width: 5
  wire :stq_3_bits_uop_mem_size, width: 2
  wire :stq_3_bits_uop_mem_signed
  wire :stq_3_bits_uop_is_fence
  wire :stq_3_bits_uop_is_fencei
  wire :stq_3_bits_uop_is_amo
  wire :stq_3_bits_uop_uses_ldq
  wire :stq_3_bits_uop_uses_stq
  wire :stq_3_bits_uop_is_sys_pc2epc
  wire :stq_3_bits_uop_is_unique
  wire :stq_3_bits_uop_flush_on_commit
  wire :stq_3_bits_uop_ldst_is_rs1
  wire :stq_3_bits_uop_ldst, width: 6
  wire :stq_3_bits_uop_lrs1, width: 6
  wire :stq_3_bits_uop_lrs2, width: 6
  wire :stq_3_bits_uop_lrs3, width: 6
  wire :stq_3_bits_uop_ldst_val
  wire :stq_3_bits_uop_dst_rtype, width: 2
  wire :stq_3_bits_uop_lrs1_rtype, width: 2
  wire :stq_3_bits_uop_lrs2_rtype, width: 2
  wire :stq_3_bits_uop_frs3_en
  wire :stq_3_bits_uop_fp_val
  wire :stq_3_bits_uop_fp_single
  wire :stq_3_bits_uop_xcpt_pf_if
  wire :stq_3_bits_uop_xcpt_ae_if
  wire :stq_3_bits_uop_xcpt_ma_if
  wire :stq_3_bits_uop_bp_debug_if
  wire :stq_3_bits_uop_bp_xcpt_if
  wire :stq_3_bits_uop_debug_fsrc, width: 2
  wire :stq_3_bits_uop_debug_tsrc, width: 2
  wire :stq_3_bits_addr_valid
  wire :stq_3_bits_addr_bits, width: 40
  wire :stq_3_bits_addr_is_virtual
  wire :stq_3_bits_data_valid
  wire :stq_3_bits_data_bits, width: 64
  wire :stq_3_bits_committed
  wire :stq_3_bits_succeeded
  wire :stq_4_valid
  wire :stq_4_bits_uop_uopc, width: 7
  wire :stq_4_bits_uop_inst, width: 32
  wire :stq_4_bits_uop_debug_inst, width: 32
  wire :stq_4_bits_uop_is_rvc
  wire :stq_4_bits_uop_debug_pc, width: 40
  wire :stq_4_bits_uop_iq_type, width: 3
  wire :stq_4_bits_uop_fu_code, width: 10
  wire :stq_4_bits_uop_ctrl_br_type, width: 4
  wire :stq_4_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_4_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_4_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_4_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_4_bits_uop_ctrl_fcn_dw
  wire :stq_4_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_4_bits_uop_ctrl_is_load
  wire :stq_4_bits_uop_ctrl_is_sta
  wire :stq_4_bits_uop_ctrl_is_std
  wire :stq_4_bits_uop_iw_state, width: 2
  wire :stq_4_bits_uop_iw_p1_poisoned
  wire :stq_4_bits_uop_iw_p2_poisoned
  wire :stq_4_bits_uop_is_br
  wire :stq_4_bits_uop_is_jalr
  wire :stq_4_bits_uop_is_jal
  wire :stq_4_bits_uop_is_sfb
  wire :stq_4_bits_uop_br_mask, width: 8
  wire :stq_4_bits_uop_br_tag, width: 3
  wire :stq_4_bits_uop_ftq_idx, width: 4
  wire :stq_4_bits_uop_edge_inst
  wire :stq_4_bits_uop_pc_lob, width: 6
  wire :stq_4_bits_uop_taken
  wire :stq_4_bits_uop_imm_packed, width: 20
  wire :stq_4_bits_uop_csr_addr, width: 12
  wire :stq_4_bits_uop_rob_idx, width: 5
  wire :stq_4_bits_uop_ldq_idx, width: 3
  wire :stq_4_bits_uop_stq_idx, width: 3
  wire :stq_4_bits_uop_rxq_idx, width: 2
  wire :stq_4_bits_uop_pdst, width: 6
  wire :stq_4_bits_uop_prs1, width: 6
  wire :stq_4_bits_uop_prs2, width: 6
  wire :stq_4_bits_uop_prs3, width: 6
  wire :stq_4_bits_uop_ppred, width: 4
  wire :stq_4_bits_uop_prs1_busy
  wire :stq_4_bits_uop_prs2_busy
  wire :stq_4_bits_uop_prs3_busy
  wire :stq_4_bits_uop_ppred_busy
  wire :stq_4_bits_uop_stale_pdst, width: 6
  wire :stq_4_bits_uop_exception
  wire :stq_4_bits_uop_exc_cause, width: 64
  wire :stq_4_bits_uop_bypassable
  wire :stq_4_bits_uop_mem_cmd, width: 5
  wire :stq_4_bits_uop_mem_size, width: 2
  wire :stq_4_bits_uop_mem_signed
  wire :stq_4_bits_uop_is_fence
  wire :stq_4_bits_uop_is_fencei
  wire :stq_4_bits_uop_is_amo
  wire :stq_4_bits_uop_uses_ldq
  wire :stq_4_bits_uop_uses_stq
  wire :stq_4_bits_uop_is_sys_pc2epc
  wire :stq_4_bits_uop_is_unique
  wire :stq_4_bits_uop_flush_on_commit
  wire :stq_4_bits_uop_ldst_is_rs1
  wire :stq_4_bits_uop_ldst, width: 6
  wire :stq_4_bits_uop_lrs1, width: 6
  wire :stq_4_bits_uop_lrs2, width: 6
  wire :stq_4_bits_uop_lrs3, width: 6
  wire :stq_4_bits_uop_ldst_val
  wire :stq_4_bits_uop_dst_rtype, width: 2
  wire :stq_4_bits_uop_lrs1_rtype, width: 2
  wire :stq_4_bits_uop_lrs2_rtype, width: 2
  wire :stq_4_bits_uop_frs3_en
  wire :stq_4_bits_uop_fp_val
  wire :stq_4_bits_uop_fp_single
  wire :stq_4_bits_uop_xcpt_pf_if
  wire :stq_4_bits_uop_xcpt_ae_if
  wire :stq_4_bits_uop_xcpt_ma_if
  wire :stq_4_bits_uop_bp_debug_if
  wire :stq_4_bits_uop_bp_xcpt_if
  wire :stq_4_bits_uop_debug_fsrc, width: 2
  wire :stq_4_bits_uop_debug_tsrc, width: 2
  wire :stq_4_bits_addr_valid
  wire :stq_4_bits_addr_bits, width: 40
  wire :stq_4_bits_addr_is_virtual
  wire :stq_4_bits_data_valid
  wire :stq_4_bits_data_bits, width: 64
  wire :stq_4_bits_committed
  wire :stq_4_bits_succeeded
  wire :stq_5_valid
  wire :stq_5_bits_uop_uopc, width: 7
  wire :stq_5_bits_uop_inst, width: 32
  wire :stq_5_bits_uop_debug_inst, width: 32
  wire :stq_5_bits_uop_is_rvc
  wire :stq_5_bits_uop_debug_pc, width: 40
  wire :stq_5_bits_uop_iq_type, width: 3
  wire :stq_5_bits_uop_fu_code, width: 10
  wire :stq_5_bits_uop_ctrl_br_type, width: 4
  wire :stq_5_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_5_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_5_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_5_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_5_bits_uop_ctrl_fcn_dw
  wire :stq_5_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_5_bits_uop_ctrl_is_load
  wire :stq_5_bits_uop_ctrl_is_sta
  wire :stq_5_bits_uop_ctrl_is_std
  wire :stq_5_bits_uop_iw_state, width: 2
  wire :stq_5_bits_uop_iw_p1_poisoned
  wire :stq_5_bits_uop_iw_p2_poisoned
  wire :stq_5_bits_uop_is_br
  wire :stq_5_bits_uop_is_jalr
  wire :stq_5_bits_uop_is_jal
  wire :stq_5_bits_uop_is_sfb
  wire :stq_5_bits_uop_br_mask, width: 8
  wire :stq_5_bits_uop_br_tag, width: 3
  wire :stq_5_bits_uop_ftq_idx, width: 4
  wire :stq_5_bits_uop_edge_inst
  wire :stq_5_bits_uop_pc_lob, width: 6
  wire :stq_5_bits_uop_taken
  wire :stq_5_bits_uop_imm_packed, width: 20
  wire :stq_5_bits_uop_csr_addr, width: 12
  wire :stq_5_bits_uop_rob_idx, width: 5
  wire :stq_5_bits_uop_ldq_idx, width: 3
  wire :stq_5_bits_uop_stq_idx, width: 3
  wire :stq_5_bits_uop_rxq_idx, width: 2
  wire :stq_5_bits_uop_pdst, width: 6
  wire :stq_5_bits_uop_prs1, width: 6
  wire :stq_5_bits_uop_prs2, width: 6
  wire :stq_5_bits_uop_prs3, width: 6
  wire :stq_5_bits_uop_ppred, width: 4
  wire :stq_5_bits_uop_prs1_busy
  wire :stq_5_bits_uop_prs2_busy
  wire :stq_5_bits_uop_prs3_busy
  wire :stq_5_bits_uop_ppred_busy
  wire :stq_5_bits_uop_stale_pdst, width: 6
  wire :stq_5_bits_uop_exception
  wire :stq_5_bits_uop_exc_cause, width: 64
  wire :stq_5_bits_uop_bypassable
  wire :stq_5_bits_uop_mem_cmd, width: 5
  wire :stq_5_bits_uop_mem_size, width: 2
  wire :stq_5_bits_uop_mem_signed
  wire :stq_5_bits_uop_is_fence
  wire :stq_5_bits_uop_is_fencei
  wire :stq_5_bits_uop_is_amo
  wire :stq_5_bits_uop_uses_ldq
  wire :stq_5_bits_uop_uses_stq
  wire :stq_5_bits_uop_is_sys_pc2epc
  wire :stq_5_bits_uop_is_unique
  wire :stq_5_bits_uop_flush_on_commit
  wire :stq_5_bits_uop_ldst_is_rs1
  wire :stq_5_bits_uop_ldst, width: 6
  wire :stq_5_bits_uop_lrs1, width: 6
  wire :stq_5_bits_uop_lrs2, width: 6
  wire :stq_5_bits_uop_lrs3, width: 6
  wire :stq_5_bits_uop_ldst_val
  wire :stq_5_bits_uop_dst_rtype, width: 2
  wire :stq_5_bits_uop_lrs1_rtype, width: 2
  wire :stq_5_bits_uop_lrs2_rtype, width: 2
  wire :stq_5_bits_uop_frs3_en
  wire :stq_5_bits_uop_fp_val
  wire :stq_5_bits_uop_fp_single
  wire :stq_5_bits_uop_xcpt_pf_if
  wire :stq_5_bits_uop_xcpt_ae_if
  wire :stq_5_bits_uop_xcpt_ma_if
  wire :stq_5_bits_uop_bp_debug_if
  wire :stq_5_bits_uop_bp_xcpt_if
  wire :stq_5_bits_uop_debug_fsrc, width: 2
  wire :stq_5_bits_uop_debug_tsrc, width: 2
  wire :stq_5_bits_addr_valid
  wire :stq_5_bits_addr_bits, width: 40
  wire :stq_5_bits_addr_is_virtual
  wire :stq_5_bits_data_valid
  wire :stq_5_bits_data_bits, width: 64
  wire :stq_5_bits_committed
  wire :stq_5_bits_succeeded
  wire :stq_6_valid
  wire :stq_6_bits_uop_uopc, width: 7
  wire :stq_6_bits_uop_inst, width: 32
  wire :stq_6_bits_uop_debug_inst, width: 32
  wire :stq_6_bits_uop_is_rvc
  wire :stq_6_bits_uop_debug_pc, width: 40
  wire :stq_6_bits_uop_iq_type, width: 3
  wire :stq_6_bits_uop_fu_code, width: 10
  wire :stq_6_bits_uop_ctrl_br_type, width: 4
  wire :stq_6_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_6_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_6_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_6_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_6_bits_uop_ctrl_fcn_dw
  wire :stq_6_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_6_bits_uop_ctrl_is_load
  wire :stq_6_bits_uop_ctrl_is_sta
  wire :stq_6_bits_uop_ctrl_is_std
  wire :stq_6_bits_uop_iw_state, width: 2
  wire :stq_6_bits_uop_iw_p1_poisoned
  wire :stq_6_bits_uop_iw_p2_poisoned
  wire :stq_6_bits_uop_is_br
  wire :stq_6_bits_uop_is_jalr
  wire :stq_6_bits_uop_is_jal
  wire :stq_6_bits_uop_is_sfb
  wire :stq_6_bits_uop_br_mask, width: 8
  wire :stq_6_bits_uop_br_tag, width: 3
  wire :stq_6_bits_uop_ftq_idx, width: 4
  wire :stq_6_bits_uop_edge_inst
  wire :stq_6_bits_uop_pc_lob, width: 6
  wire :stq_6_bits_uop_taken
  wire :stq_6_bits_uop_imm_packed, width: 20
  wire :stq_6_bits_uop_csr_addr, width: 12
  wire :stq_6_bits_uop_rob_idx, width: 5
  wire :stq_6_bits_uop_ldq_idx, width: 3
  wire :stq_6_bits_uop_stq_idx, width: 3
  wire :stq_6_bits_uop_rxq_idx, width: 2
  wire :stq_6_bits_uop_pdst, width: 6
  wire :stq_6_bits_uop_prs1, width: 6
  wire :stq_6_bits_uop_prs2, width: 6
  wire :stq_6_bits_uop_prs3, width: 6
  wire :stq_6_bits_uop_ppred, width: 4
  wire :stq_6_bits_uop_prs1_busy
  wire :stq_6_bits_uop_prs2_busy
  wire :stq_6_bits_uop_prs3_busy
  wire :stq_6_bits_uop_ppred_busy
  wire :stq_6_bits_uop_stale_pdst, width: 6
  wire :stq_6_bits_uop_exception
  wire :stq_6_bits_uop_exc_cause, width: 64
  wire :stq_6_bits_uop_bypassable
  wire :stq_6_bits_uop_mem_cmd, width: 5
  wire :stq_6_bits_uop_mem_size, width: 2
  wire :stq_6_bits_uop_mem_signed
  wire :stq_6_bits_uop_is_fence
  wire :stq_6_bits_uop_is_fencei
  wire :stq_6_bits_uop_is_amo
  wire :stq_6_bits_uop_uses_ldq
  wire :stq_6_bits_uop_uses_stq
  wire :stq_6_bits_uop_is_sys_pc2epc
  wire :stq_6_bits_uop_is_unique
  wire :stq_6_bits_uop_flush_on_commit
  wire :stq_6_bits_uop_ldst_is_rs1
  wire :stq_6_bits_uop_ldst, width: 6
  wire :stq_6_bits_uop_lrs1, width: 6
  wire :stq_6_bits_uop_lrs2, width: 6
  wire :stq_6_bits_uop_lrs3, width: 6
  wire :stq_6_bits_uop_ldst_val
  wire :stq_6_bits_uop_dst_rtype, width: 2
  wire :stq_6_bits_uop_lrs1_rtype, width: 2
  wire :stq_6_bits_uop_lrs2_rtype, width: 2
  wire :stq_6_bits_uop_frs3_en
  wire :stq_6_bits_uop_fp_val
  wire :stq_6_bits_uop_fp_single
  wire :stq_6_bits_uop_xcpt_pf_if
  wire :stq_6_bits_uop_xcpt_ae_if
  wire :stq_6_bits_uop_xcpt_ma_if
  wire :stq_6_bits_uop_bp_debug_if
  wire :stq_6_bits_uop_bp_xcpt_if
  wire :stq_6_bits_uop_debug_fsrc, width: 2
  wire :stq_6_bits_uop_debug_tsrc, width: 2
  wire :stq_6_bits_addr_valid
  wire :stq_6_bits_addr_bits, width: 40
  wire :stq_6_bits_addr_is_virtual
  wire :stq_6_bits_data_valid
  wire :stq_6_bits_data_bits, width: 64
  wire :stq_6_bits_committed
  wire :stq_6_bits_succeeded
  wire :stq_7_valid
  wire :stq_7_bits_uop_uopc, width: 7
  wire :stq_7_bits_uop_inst, width: 32
  wire :stq_7_bits_uop_debug_inst, width: 32
  wire :stq_7_bits_uop_is_rvc
  wire :stq_7_bits_uop_debug_pc, width: 40
  wire :stq_7_bits_uop_iq_type, width: 3
  wire :stq_7_bits_uop_fu_code, width: 10
  wire :stq_7_bits_uop_ctrl_br_type, width: 4
  wire :stq_7_bits_uop_ctrl_op1_sel, width: 2
  wire :stq_7_bits_uop_ctrl_op2_sel, width: 3
  wire :stq_7_bits_uop_ctrl_imm_sel, width: 3
  wire :stq_7_bits_uop_ctrl_op_fcn, width: 5
  wire :stq_7_bits_uop_ctrl_fcn_dw
  wire :stq_7_bits_uop_ctrl_csr_cmd, width: 3
  wire :stq_7_bits_uop_ctrl_is_load
  wire :stq_7_bits_uop_ctrl_is_sta
  wire :stq_7_bits_uop_ctrl_is_std
  wire :stq_7_bits_uop_iw_state, width: 2
  wire :stq_7_bits_uop_iw_p1_poisoned
  wire :stq_7_bits_uop_iw_p2_poisoned
  wire :stq_7_bits_uop_is_br
  wire :stq_7_bits_uop_is_jalr
  wire :stq_7_bits_uop_is_jal
  wire :stq_7_bits_uop_is_sfb
  wire :stq_7_bits_uop_br_mask, width: 8
  wire :stq_7_bits_uop_br_tag, width: 3
  wire :stq_7_bits_uop_ftq_idx, width: 4
  wire :stq_7_bits_uop_edge_inst
  wire :stq_7_bits_uop_pc_lob, width: 6
  wire :stq_7_bits_uop_taken
  wire :stq_7_bits_uop_imm_packed, width: 20
  wire :stq_7_bits_uop_csr_addr, width: 12
  wire :stq_7_bits_uop_rob_idx, width: 5
  wire :stq_7_bits_uop_ldq_idx, width: 3
  wire :stq_7_bits_uop_stq_idx, width: 3
  wire :stq_7_bits_uop_rxq_idx, width: 2
  wire :stq_7_bits_uop_pdst, width: 6
  wire :stq_7_bits_uop_prs1, width: 6
  wire :stq_7_bits_uop_prs2, width: 6
  wire :stq_7_bits_uop_prs3, width: 6
  wire :stq_7_bits_uop_ppred, width: 4
  wire :stq_7_bits_uop_prs1_busy
  wire :stq_7_bits_uop_prs2_busy
  wire :stq_7_bits_uop_prs3_busy
  wire :stq_7_bits_uop_ppred_busy
  wire :stq_7_bits_uop_stale_pdst, width: 6
  wire :stq_7_bits_uop_exception
  wire :stq_7_bits_uop_exc_cause, width: 64
  wire :stq_7_bits_uop_bypassable
  wire :stq_7_bits_uop_mem_cmd, width: 5
  wire :stq_7_bits_uop_mem_size, width: 2
  wire :stq_7_bits_uop_mem_signed
  wire :stq_7_bits_uop_is_fence
  wire :stq_7_bits_uop_is_fencei
  wire :stq_7_bits_uop_is_amo
  wire :stq_7_bits_uop_uses_ldq
  wire :stq_7_bits_uop_uses_stq
  wire :stq_7_bits_uop_is_sys_pc2epc
  wire :stq_7_bits_uop_is_unique
  wire :stq_7_bits_uop_flush_on_commit
  wire :stq_7_bits_uop_ldst_is_rs1
  wire :stq_7_bits_uop_ldst, width: 6
  wire :stq_7_bits_uop_lrs1, width: 6
  wire :stq_7_bits_uop_lrs2, width: 6
  wire :stq_7_bits_uop_lrs3, width: 6
  wire :stq_7_bits_uop_ldst_val
  wire :stq_7_bits_uop_dst_rtype, width: 2
  wire :stq_7_bits_uop_lrs1_rtype, width: 2
  wire :stq_7_bits_uop_lrs2_rtype, width: 2
  wire :stq_7_bits_uop_frs3_en
  wire :stq_7_bits_uop_fp_val
  wire :stq_7_bits_uop_fp_single
  wire :stq_7_bits_uop_xcpt_pf_if
  wire :stq_7_bits_uop_xcpt_ae_if
  wire :stq_7_bits_uop_xcpt_ma_if
  wire :stq_7_bits_uop_bp_debug_if
  wire :stq_7_bits_uop_bp_xcpt_if
  wire :stq_7_bits_uop_debug_fsrc, width: 2
  wire :stq_7_bits_uop_debug_tsrc, width: 2
  wire :stq_7_bits_addr_valid
  wire :stq_7_bits_addr_bits, width: 40
  wire :stq_7_bits_addr_is_virtual
  wire :stq_7_bits_data_valid
  wire :stq_7_bits_data_bits, width: 64
  wire :stq_7_bits_committed
  wire :stq_7_bits_succeeded
  wire :ldq_head, width: 3
  wire :ldq_tail, width: 3
  wire :stq_head, width: 3
  wire :stq_tail, width: 3
  wire :stq_commit_head, width: 3
  wire :stq_execute_head, width: 3
  wire :_GEN_3, width: 8
  wire :_GEN_4
  wire :_GEN_5, width: 56
  wire :_GEN_6, width: 256
  wire :_GEN_7, width: 256
  wire :_GEN_8, width: 8
  wire :_GEN_9, width: 320
  wire :_GEN_10, width: 24
  wire :_GEN_11, width: 80
  wire :_GEN_12, width: 32
  wire :_GEN_13, width: 16
  wire :_GEN_14, width: 24
  wire :_GEN_15, width: 24
  wire :_GEN_16, width: 40
  wire :_GEN_17, width: 8
  wire :_GEN_18, width: 24
  wire :_GEN_19, width: 8
  wire :_GEN_20, width: 8
  wire :_GEN_21, width: 8
  wire :_GEN_22, width: 16
  wire :_GEN_23, width: 8
  wire :_GEN_24, width: 8
  wire :_GEN_25, width: 8
  wire :_GEN_26, width: 8
  wire :_GEN_27, width: 8
  wire :_GEN_28, width: 8
  wire :_GEN_29, width: 64
  wire :_GEN_30, width: 24
  wire :_GEN_31, width: 32
  wire :_GEN_32, width: 8
  wire :_GEN_33, width: 48
  wire :_GEN_34, width: 8
  wire :_GEN_35, width: 160
  wire :_GEN_36, width: 96
  wire :_GEN_37, width: 40
  wire :_GEN_38, width: 24
  wire :_GEN_39, width: 24
  wire :_GEN_40, width: 16
  wire :_GEN_41, width: 48
  wire :_GEN_42, width: 48
  wire :_GEN_43, width: 48
  wire :_GEN_44, width: 48
  wire :_GEN_45, width: 32
  wire :_GEN_46, width: 8
  wire :_GEN_47, width: 8
  wire :_GEN_48, width: 8
  wire :_GEN_49, width: 8
  wire :_GEN_50, width: 48
  wire :_GEN_51, width: 8
  wire :_GEN_52
  wire :_GEN_53, width: 512
  wire :_GEN_54, width: 8
  wire :_GEN_55, width: 40
  wire :_GEN_56, width: 16
  wire :dmem_req_0_bits_data_size, width: 2
  wire :_GEN_57, width: 8
  wire :_GEN_58, width: 8
  wire :_GEN_59
  wire :_GEN_60, width: 8
  wire :_GEN_61, width: 8
  wire :_GEN_62
  wire :_GEN_63, width: 8
  wire :_GEN_64, width: 8
  wire :_GEN_65, width: 8
  wire :_GEN_66, width: 8
  wire :_GEN_67, width: 8
  wire :_GEN_68, width: 8
  wire :_GEN_69, width: 48
  wire :_GEN_70, width: 48
  wire :_GEN_71, width: 48
  wire :_GEN_72, width: 48
  wire :_GEN_73, width: 8
  wire :_GEN_74, width: 16
  wire :_GEN_75, width: 16
  wire :_GEN_76, width: 16
  wire :_GEN_77, width: 8
  wire :_GEN_78, width: 8
  wire :_GEN_79, width: 8
  wire :_GEN_80, width: 8
  wire :_GEN_81, width: 8
  wire :_GEN_82, width: 8
  wire :_GEN_83, width: 8
  wire :_GEN_84, width: 8
  wire :_GEN_85, width: 16
  wire :_GEN_86, width: 16
  wire :_GEN_87, width: 8
  wire :_GEN_88, width: 320
  wire :_GEN_89, width: 8
  wire :_GEN_90, width: 8
  wire :_GEN_91, width: 512
  wire :_GEN_92, width: 64
  wire :_GEN_93, width: 8
  wire :hella_state, width: 3
  wire :hella_req_addr, width: 40
  wire :hella_data_data, width: 64
  wire :hella_paddr, width: 32
  wire :hella_xcpt_ma_ld
  wire :hella_xcpt_ma_st
  wire :hella_xcpt_pf_ld
  wire :hella_xcpt_pf_st
  wire :hella_xcpt_gf_ld
  wire :hella_xcpt_gf_st
  wire :hella_xcpt_ae_ld
  wire :hella_xcpt_ae_st
  wire :live_store_mask, width: 8
  wire :_GEN_94, width: 3
  wire :_GEN_95, width: 3
  wire :dis_ld_val
  wire :dis_st_val
  wire :_GEN_96, width: 8
  wire :p1_block_load_mask_0
  wire :p1_block_load_mask_1
  wire :p1_block_load_mask_2
  wire :p1_block_load_mask_3
  wire :p1_block_load_mask_4
  wire :p1_block_load_mask_5
  wire :p1_block_load_mask_6
  wire :p1_block_load_mask_7
  wire :p2_block_load_mask_0
  wire :p2_block_load_mask_1
  wire :p2_block_load_mask_2
  wire :p2_block_load_mask_3
  wire :p2_block_load_mask_4
  wire :p2_block_load_mask_5
  wire :p2_block_load_mask_6
  wire :p2_block_load_mask_7
  wire :_GEN_97, width: 64
  wire :_GEN_98, width: 24
  wire :_GEN_99, width: 16
  wire :_GEN_100, width: 8
  wire :_GEN_101, width: 8
  wire :_GEN_102, width: 64
  wire :ldq_retry_idx, width: 3
  wire :stq_retry_idx, width: 3
  wire :ldq_wakeup_idx, width: 3
  wire :will_fire_load_incoming_0_will_fire
  wire :_can_fire_sta_incoming_T
  wire :_GEN_103, width: 56
  wire :_GEN_104, width: 256
  wire :_GEN_105, width: 256
  wire :_GEN_106, width: 8
  wire :_GEN_107, width: 320
  wire :_GEN_108, width: 24
  wire :_GEN_109, width: 80
  wire :_GEN_110, width: 32
  wire :_GEN_111, width: 16
  wire :_GEN_112, width: 24
  wire :_GEN_113, width: 24
  wire :_GEN_114, width: 40
  wire :_GEN_115, width: 8
  wire :_GEN_116, width: 24
  wire :_GEN_117, width: 8
  wire :_GEN_118, width: 8
  wire :_GEN_119, width: 8
  wire :_GEN_120, width: 16
  wire :_GEN_121, width: 8
  wire :_GEN_122, width: 8
  wire :_GEN_123, width: 8
  wire :_GEN_124, width: 8
  wire :_GEN_125, width: 8
  wire :_GEN_126, width: 8
  wire :_GEN_127, width: 8
  wire :_GEN_128, width: 24
  wire :_GEN_129, width: 32
  wire :_GEN_130, width: 8
  wire :_GEN_131, width: 48
  wire :_GEN_132, width: 8
  wire :_GEN_133, width: 160
  wire :_GEN_134, width: 96
  wire :_GEN_135, width: 40
  wire :_GEN_136, width: 24
  wire :mem_ldq_retry_e_out_bits_uop_stq_idx, width: 3
  wire :_GEN_137, width: 16
  wire :_GEN_138, width: 48
  wire :_GEN_139, width: 6
  wire :_GEN_140, width: 48
  wire :_GEN_141, width: 48
  wire :_GEN_142, width: 48
  wire :_GEN_143, width: 8
  wire :_GEN_144, width: 8
  wire :_GEN_145, width: 8
  wire :_GEN_146, width: 48
  wire :_GEN_147, width: 8
  wire :_GEN_148, width: 512
  wire :_GEN_149, width: 8
  wire :_GEN_150, width: 40
  wire :mem_ldq_retry_e_out_bits_uop_mem_size, width: 2
  wire :_GEN_151, width: 8
  wire :_GEN_152, width: 8
  wire :_GEN_153, width: 8
  wire :_GEN_154, width: 8
  wire :_GEN_155, width: 8
  wire :_GEN_156, width: 8
  wire :_GEN_157, width: 8
  wire :_GEN_158, width: 8
  wire :_GEN_159, width: 8
  wire :_GEN_160, width: 8
  wire :_GEN_161, width: 48
  wire :_GEN_162, width: 48
  wire :_GEN_163, width: 48
  wire :_GEN_164, width: 48
  wire :_GEN_165, width: 8
  wire :_GEN_166, width: 16
  wire :_GEN_167, width: 16
  wire :_GEN_168, width: 16
  wire :_GEN_169, width: 8
  wire :_GEN_170, width: 8
  wire :_GEN_171, width: 8
  wire :_GEN_172, width: 8
  wire :_GEN_173, width: 8
  wire :_GEN_174, width: 8
  wire :_GEN_175, width: 8
  wire :_GEN_176, width: 8
  wire :_GEN_177, width: 16
  wire :_GEN_178, width: 16
  wire :_GEN_179, width: 320
  wire :_GEN_180, width: 40
  wire :_GEN_181, width: 8
  wire :_GEN_182, width: 8
  wire :_GEN_183, width: 8
  wire :_GEN_184, width: 8
  wire :can_fire_load_retry_REG
  wire :_GEN_185
  wire :_GEN_186, width: 8
  wire :mem_stq_retry_e_out_bits_uop_rob_idx, width: 5
  wire :mem_stq_retry_e_out_bits_uop_stq_idx, width: 3
  wire :_GEN_187, width: 6
  wire :mem_stq_retry_e_out_bits_uop_mem_size, width: 2
  wire :mem_stq_retry_e_out_bits_uop_is_amo
  wire :_GEN_188, width: 40
  wire :can_fire_sta_retry_REG
  wire :can_fire_store_commit_0
  wire :_GEN_189, width: 8
  wire :mem_ldq_wakeup_e_out_bits_uop_stq_idx, width: 3
  wire :mem_ldq_wakeup_e_out_bits_uop_mem_size, width: 2
  wire :_GEN_190
  wire :_GEN_191, width: 8
  wire :_GEN_192
  wire :_GEN_193, width: 8
  wire :mem_ldq_wakeup_e_out_bits_st_dep_mask, width: 8
  wire :will_fire_stad_incoming_0_will_fire
  wire :_will_fire_sta_incoming_0_will_fire_T_2
  wire :_will_fire_sta_incoming_0_will_fire_T_6
  wire :will_fire_sta_incoming_0_will_fire
  wire :_will_fire_sfence_0_will_fire_T_2
  wire :_will_fire_release_0_will_fire_T_6
  wire :_will_fire_std_incoming_0_will_fire_T_14
  wire :will_fire_std_incoming_0_will_fire
  wire :_will_fire_sfence_0_will_fire_T_14
  wire :will_fire_sfence_0_will_fire
  wire :_will_fire_hella_incoming_0_will_fire_T_2
  wire :will_fire_release_0_will_fire
  wire :_will_fire_load_retry_0_will_fire_T_6
  wire :will_fire_hella_incoming_0_will_fire
  wire :_will_fire_load_retry_0_will_fire_T_2
  wire :_will_fire_hella_wakeup_0_will_fire_T_10
  wire :will_fire_hella_wakeup_0_will_fire
  wire :_will_fire_load_retry_0_will_fire_T_10
  wire :will_fire_load_retry_0_will_fire
  wire :_will_fire_sta_retry_0_will_fire_T_2
  wire :_will_fire_sta_retry_0_will_fire_T_6
  wire :_will_fire_load_wakeup_0_will_fire_T_10
  wire :will_fire_sta_retry_0_will_fire
  wire :will_fire_load_wakeup_0_will_fire
  wire :will_fire_store_commit_0_will_fire
  wire :_exe_cmd_T
  wire :_GEN_194
  wire :_GEN_195
  wire :_GEN_196
  wire :_GEN_197
  wire :_GEN_198
  wire :_GEN_199
  wire :_GEN_200
  wire :_GEN_201
  wire :_GEN_202
  wire :_GEN_203
  wire :_GEN_204
  wire :_GEN_205
  wire :_GEN_206
  wire :_GEN_207
  wire :_GEN_208
  wire :_GEN_209
  wire :block_load_mask_0
  wire :_GEN_210
  wire :block_load_mask_1
  wire :_GEN_211
  wire :block_load_mask_2
  wire :_GEN_212
  wire :block_load_mask_3
  wire :_GEN_213
  wire :block_load_mask_4
  wire :_GEN_214
  wire :block_load_mask_5
  wire :_GEN_215
  wire :block_load_mask_6
  wire :block_load_mask_7
  wire :_exe_tlb_uop_T_2
  wire :_exe_tlb_uop_T_4_pdst, width: 6
  wire :exe_tlb_uop_0_ctrl_is_load
  wire :exe_tlb_uop_0_ctrl_is_sta
  wire :exe_tlb_uop_0_br_mask, width: 8
  wire :exe_tlb_uop_0_rob_idx, width: 5
  wire :exe_tlb_uop_0_ldq_idx, width: 3
  wire :exe_tlb_uop_0_stq_idx, width: 3
  wire :exe_tlb_uop_0_mem_cmd, width: 5
  wire :exe_tlb_uop_0_mem_size, width: 2
  wire :exe_tlb_uop_0_is_fence
  wire :exe_tlb_uop_0_uses_ldq
  wire :exe_tlb_uop_0_uses_stq
  wire :_exe_tlb_vaddr_T_1
  wire :_exe_tlb_vaddr_T_2, width: 40
  wire :_exe_tlb_vaddr_T_3, width: 40
  wire :_GEN_216, width: 40
  wire :exe_tlb_vaddr_0, width: 40
  wire :_stq_idx_T
  wire :mem_xcpt_uops_0_br_mask, width: 8
  wire :mem_xcpt_uops_0_rob_idx, width: 5
  wire :mem_xcpt_uops_0_ldq_idx, width: 3
  wire :mem_xcpt_uops_0_stq_idx, width: 3
  wire :mem_xcpt_uops_0_uses_ldq
  wire :mem_xcpt_uops_0_uses_stq
  wire :mem_xcpt_causes_0, width: 4
  wire :mem_xcpt_vaddrs_0, width: 40
  wire :exe_tlb_miss_0
  wire :exe_tlb_paddr_0, width: 32
  wire :REG
  wire :_GEN_217, width: 40
  wire :_GEN_218, width: 256
  wire :_GEN_219
  wire :_GEN_220
  wire :dmem_req_0_valid
  wire :dmem_req_0_bits_addr, width: 40
  wire :_GEN_221
  wire :io_core_fp_stdata_ready_0
  wire :fp_stdata_fire
  wire :_stq_bits_data_bits_T
  wire :_GEN_222
  wire :sidx, width: 3
  wire :fired_load_incoming_REG
  wire :fired_stad_incoming_REG
  wire :fired_sta_incoming_REG
  wire :fired_std_incoming_REG
  wire :fired_stdf_incoming
  wire :fired_sfence_0
  wire :fired_release_0
  wire :fired_load_retry_REG
  wire :fired_sta_retry_REG
  wire :fired_load_wakeup_REG
  wire :mem_incoming_uop_0_br_mask, width: 8
  wire :mem_incoming_uop_0_rob_idx, width: 5
  wire :mem_incoming_uop_0_ldq_idx, width: 3
  wire :mem_incoming_uop_0_stq_idx, width: 3
  wire :mem_incoming_uop_0_pdst, width: 6
  wire :mem_incoming_uop_0_fp_val
  wire :mem_ldq_incoming_e_0_bits_uop_br_mask, width: 8
  wire :mem_ldq_incoming_e_0_bits_uop_stq_idx, width: 3
  wire :mem_ldq_incoming_e_0_bits_uop_mem_size, width: 2
  wire :mem_ldq_incoming_e_0_bits_st_dep_mask, width: 8
  wire :mem_stq_incoming_e_0_valid
  wire :mem_stq_incoming_e_0_bits_uop_br_mask, width: 8
  wire :mem_stq_incoming_e_0_bits_uop_rob_idx, width: 5
  wire :mem_stq_incoming_e_0_bits_uop_stq_idx, width: 3
  wire :mem_stq_incoming_e_0_bits_uop_mem_size, width: 2
  wire :mem_stq_incoming_e_0_bits_uop_is_amo
  wire :mem_stq_incoming_e_0_bits_addr_valid
  wire :mem_stq_incoming_e_0_bits_addr_is_virtual
  wire :mem_stq_incoming_e_0_bits_data_valid
  wire :mem_ldq_wakeup_e_bits_uop_br_mask, width: 8
  wire :mem_ldq_wakeup_e_bits_uop_stq_idx, width: 3
  wire :mem_ldq_wakeup_e_bits_uop_mem_size, width: 2
  wire :mem_ldq_wakeup_e_bits_st_dep_mask, width: 8
  wire :mem_ldq_retry_e_bits_uop_br_mask, width: 8
  wire :mem_ldq_retry_e_bits_uop_stq_idx, width: 3
  wire :mem_ldq_retry_e_bits_uop_mem_size, width: 2
  wire :mem_ldq_retry_e_bits_st_dep_mask, width: 8
  wire :mem_stq_retry_e_valid
  wire :mem_stq_retry_e_bits_uop_br_mask, width: 8
  wire :mem_stq_retry_e_bits_uop_rob_idx, width: 5
  wire :mem_stq_retry_e_bits_uop_stq_idx, width: 3
  wire :mem_stq_retry_e_bits_uop_mem_size, width: 2
  wire :mem_stq_retry_e_bits_uop_is_amo
  wire :mem_stq_retry_e_bits_data_valid
  wire :lcam_st_dep_mask_0, width: 8
  wire :_lcam_stq_idx_T
  wire :mem_stdf_uop_br_mask, width: 8
  wire :mem_stdf_uop_rob_idx, width: 5
  wire :mem_stdf_uop_stq_idx, width: 3
  wire :mem_tlb_miss_0
  wire :mem_tlb_uncacheable_0
  wire :mem_paddr_0, width: 40
  wire :clr_bsy_valid_0
  wire :clr_bsy_rob_idx_0, width: 5
  wire :clr_bsy_brmask_0, width: 8
  wire :io_core_clr_bsy_0_valid_REG
  wire :io_core_clr_bsy_0_valid_REG_1
  wire :io_core_clr_bsy_0_valid_REG_2
  wire :stdf_clr_bsy_valid
  wire :stdf_clr_bsy_rob_idx, width: 5
  wire :stdf_clr_bsy_brmask, width: 8
  wire :io_core_clr_bsy_1_valid_REG
  wire :io_core_clr_bsy_1_valid_REG_1
  wire :io_core_clr_bsy_1_valid_REG_2
  wire :do_st_search_0
  wire :_can_forward_T
  wire :do_ld_search_0
  wire :lcam_addr_REG, width: 32
  wire :lcam_addr_REG_1, width: 32
  wire :lcam_addr_0, width: 40
  wire :_lcam_mask_mask_T_2, width: 15
  wire :_lcam_mask_mask_T_6, width: 15
  wire :_GEN_223, width: 32
  wire :lcam_mask_0, width: 8
  wire :lcam_ldq_idx_REG, width: 3
  wire :lcam_ldq_idx_REG_1, width: 3
  wire :lcam_ldq_idx_0, width: 3
  wire :lcam_stq_idx_REG, width: 3
  wire :lcam_stq_idx_0, width: 3
  wire :s1_executing_loads_0
  wire :s1_executing_loads_1
  wire :s1_executing_loads_2
  wire :s1_executing_loads_3
  wire :s1_executing_loads_4
  wire :s1_executing_loads_5
  wire :s1_executing_loads_6
  wire :s1_executing_loads_7
  wire :wb_forward_valid_0
  wire :wb_forward_ldq_idx_0, width: 3
  wire :wb_forward_ld_addr_0, width: 40
  wire :wb_forward_stq_idx_0, width: 3
  wire :_l_mask_mask_T_2, width: 15
  wire :_l_mask_mask_T_6, width: 15
  wire :_GEN_224, width: 32
  wire :l_forwarders_0
  wire :block_addr_matches_0
  wire :dword_addr_matches_0
  wire :_mask_overlap_T, width: 8
  wire :_GEN_225
  wire :_GEN_226
  wire :_GEN_227
  wire :_GEN_228, width: 8
  wire :_GEN_229, width: 8
  wire :_GEN_230
  wire :_GEN_231
  wire :searcher_is_older
  wire :older_nacked_REG
  wire :_GEN_232
  wire :_GEN_233
  wire :_GEN_234
  wire :_GEN_235
  wire :_GEN_236
  wire :_GEN_237
  wire :_GEN_238
  wire :_GEN_239
  wire :io_dmem_s1_kill_0_REG
  wire :_GEN_240
  wire :_l_mask_mask_T_17, width: 15
  wire :_l_mask_mask_T_21, width: 15
  wire :_GEN_241, width: 32
  wire :l_forwarders_1_0
  wire :block_addr_matches_1_0
  wire :dword_addr_matches_1_0
  wire :_mask_overlap_T_2, width: 8
  wire :_GEN_242
  wire :_GEN_243
  wire :_GEN_244
  wire :_GEN_245, width: 8
  wire :_GEN_246
  wire :_GEN_247
  wire :searcher_is_older_1
  wire :older_nacked_REG_1
  wire :_GEN_248
  wire :_GEN_249
  wire :_GEN_250
  wire :io_dmem_s1_kill_0_REG_1
  wire :_GEN_251
  wire :_l_mask_mask_T_32, width: 15
  wire :_l_mask_mask_T_36, width: 15
  wire :_GEN_252, width: 32
  wire :l_forwarders_2_0
  wire :block_addr_matches_2_0
  wire :dword_addr_matches_2_0
  wire :_mask_overlap_T_4, width: 8
  wire :_GEN_253
  wire :_GEN_254
  wire :_GEN_255
  wire :_GEN_256, width: 8
  wire :_GEN_257
  wire :_GEN_258
  wire :searcher_is_older_2
  wire :older_nacked_REG_2
  wire :_GEN_259
  wire :_GEN_260
  wire :_GEN_261
  wire :io_dmem_s1_kill_0_REG_2
  wire :_GEN_262
  wire :_l_mask_mask_T_47, width: 15
  wire :_l_mask_mask_T_51, width: 15
  wire :_GEN_263, width: 32
  wire :l_forwarders_3_0
  wire :block_addr_matches_3_0
  wire :dword_addr_matches_3_0
  wire :_mask_overlap_T_6, width: 8
  wire :_GEN_264
  wire :_GEN_265
  wire :_GEN_266
  wire :_GEN_267, width: 8
  wire :_GEN_268
  wire :_GEN_269
  wire :searcher_is_older_3
  wire :older_nacked_REG_3
  wire :_GEN_270
  wire :_GEN_271
  wire :_GEN_272
  wire :io_dmem_s1_kill_0_REG_3
  wire :_GEN_273
  wire :_l_mask_mask_T_62, width: 15
  wire :_l_mask_mask_T_66, width: 15
  wire :_GEN_274, width: 32
  wire :l_forwarders_4_0
  wire :block_addr_matches_4_0
  wire :dword_addr_matches_4_0
  wire :_mask_overlap_T_8, width: 8
  wire :_GEN_275
  wire :_GEN_276
  wire :_GEN_277
  wire :_GEN_278, width: 8
  wire :_GEN_279
  wire :_GEN_280
  wire :searcher_is_older_4
  wire :older_nacked_REG_4
  wire :_GEN_281
  wire :_GEN_282
  wire :_GEN_283
  wire :io_dmem_s1_kill_0_REG_4
  wire :_GEN_284
  wire :_l_mask_mask_T_77, width: 15
  wire :_l_mask_mask_T_81, width: 15
  wire :_GEN_285, width: 32
  wire :l_forwarders_5_0
  wire :block_addr_matches_5_0
  wire :dword_addr_matches_5_0
  wire :_mask_overlap_T_10, width: 8
  wire :_GEN_286
  wire :_GEN_287
  wire :_GEN_288
  wire :_GEN_289, width: 8
  wire :_GEN_290
  wire :_GEN_291
  wire :searcher_is_older_5
  wire :older_nacked_REG_5
  wire :_GEN_292
  wire :_GEN_293
  wire :_GEN_294
  wire :io_dmem_s1_kill_0_REG_5
  wire :_GEN_295
  wire :_l_mask_mask_T_92, width: 15
  wire :_l_mask_mask_T_96, width: 15
  wire :_GEN_296, width: 32
  wire :l_forwarders_6_0
  wire :block_addr_matches_6_0
  wire :dword_addr_matches_6_0
  wire :_mask_overlap_T_12, width: 8
  wire :_GEN_297
  wire :_GEN_298
  wire :_GEN_299
  wire :_GEN_300, width: 8
  wire :_GEN_301
  wire :_GEN_302
  wire :searcher_is_older_6
  wire :older_nacked_REG_6
  wire :_GEN_303
  wire :_GEN_304
  wire :_GEN_305
  wire :io_dmem_s1_kill_0_REG_6
  wire :_GEN_306
  wire :_l_mask_mask_T_107, width: 15
  wire :_l_mask_mask_T_111, width: 15
  wire :_GEN_307, width: 32
  wire :l_forwarders_7_0
  wire :block_addr_matches_7_0
  wire :dword_addr_matches_7_0
  wire :_mask_overlap_T_14, width: 8
  wire :_GEN_308
  wire :_GEN_309
  wire :_GEN_310
  wire :_GEN_311, width: 8
  wire :_GEN_312
  wire :_GEN_313
  wire :searcher_is_older_7
  wire :older_nacked_REG_7
  wire :_GEN_314
  wire :_GEN_315
  wire :io_dmem_s1_kill_0_REG_7
  wire :_GEN_316
  wire :_GEN_317
  wire :can_forward_0
  wire :dword_addr_matches_8_0
  wire :_write_mask_mask_T_2, width: 15
  wire :_write_mask_mask_T_6, width: 15
  wire :_GEN_318, width: 32
  wire :_GEN_319
  wire :_GEN_320, width: 8
  wire :_GEN_321
  wire :io_dmem_s1_kill_0_REG_8
  wire :_GEN_322
  wire :io_dmem_s1_kill_0_REG_9
  wire :_GEN_323
  wire :ldst_addr_matches_0_0
  wire :io_dmem_s1_kill_0_REG_10
  wire :_GEN_324
  wire :dword_addr_matches_9_0
  wire :_write_mask_mask_T_17, width: 15
  wire :_write_mask_mask_T_21, width: 15
  wire :_GEN_325, width: 32
  wire :_GEN_326
  wire :_GEN_327, width: 8
  wire :_GEN_328
  wire :io_dmem_s1_kill_0_REG_11
  wire :_GEN_329
  wire :io_dmem_s1_kill_0_REG_12
  wire :_GEN_330
  wire :ldst_addr_matches_0_1
  wire :io_dmem_s1_kill_0_REG_13
  wire :_GEN_331
  wire :dword_addr_matches_10_0
  wire :_write_mask_mask_T_32, width: 15
  wire :_write_mask_mask_T_36, width: 15
  wire :_GEN_332, width: 32
  wire :_GEN_333
  wire :_GEN_334, width: 8
  wire :_GEN_335
  wire :io_dmem_s1_kill_0_REG_14
  wire :_GEN_336
  wire :io_dmem_s1_kill_0_REG_15
  wire :_GEN_337
  wire :ldst_addr_matches_0_2
  wire :io_dmem_s1_kill_0_REG_16
  wire :_GEN_338
  wire :dword_addr_matches_11_0
  wire :_write_mask_mask_T_47, width: 15
  wire :_write_mask_mask_T_51, width: 15
  wire :_GEN_339, width: 32
  wire :_GEN_340
  wire :_GEN_341, width: 8
  wire :_GEN_342
  wire :io_dmem_s1_kill_0_REG_17
  wire :_GEN_343
  wire :io_dmem_s1_kill_0_REG_18
  wire :_GEN_344
  wire :ldst_addr_matches_0_3
  wire :io_dmem_s1_kill_0_REG_19
  wire :_GEN_345
  wire :dword_addr_matches_12_0
  wire :_write_mask_mask_T_62, width: 15
  wire :_write_mask_mask_T_66, width: 15
  wire :_GEN_346, width: 32
  wire :_GEN_347
  wire :_GEN_348, width: 8
  wire :_GEN_349
  wire :io_dmem_s1_kill_0_REG_20
  wire :_GEN_350
  wire :io_dmem_s1_kill_0_REG_21
  wire :_GEN_351
  wire :ldst_addr_matches_0_4
  wire :io_dmem_s1_kill_0_REG_22
  wire :_GEN_352
  wire :dword_addr_matches_13_0
  wire :_write_mask_mask_T_77, width: 15
  wire :_write_mask_mask_T_81, width: 15
  wire :_GEN_353, width: 32
  wire :_GEN_354
  wire :_GEN_355, width: 8
  wire :_GEN_356
  wire :io_dmem_s1_kill_0_REG_23
  wire :_GEN_357
  wire :io_dmem_s1_kill_0_REG_24
  wire :_GEN_358
  wire :ldst_addr_matches_0_5
  wire :io_dmem_s1_kill_0_REG_25
  wire :_GEN_359
  wire :dword_addr_matches_14_0
  wire :_write_mask_mask_T_92, width: 15
  wire :_write_mask_mask_T_96, width: 15
  wire :_GEN_360, width: 32
  wire :_GEN_361
  wire :_GEN_362, width: 8
  wire :_GEN_363
  wire :io_dmem_s1_kill_0_REG_26
  wire :_GEN_364
  wire :io_dmem_s1_kill_0_REG_27
  wire :_GEN_365
  wire :ldst_addr_matches_0_6
  wire :io_dmem_s1_kill_0_REG_28
  wire :_GEN_366
  wire :dword_addr_matches_15_0
  wire :_write_mask_mask_T_107, width: 15
  wire :_write_mask_mask_T_111, width: 15
  wire :_GEN_367, width: 32
  wire :_GEN_368
  wire :_GEN_369, width: 8
  wire :_GEN_370
  wire :io_dmem_s1_kill_0_REG_29
  wire :_GEN_371
  wire :io_dmem_s1_kill_0_REG_30
  wire :_GEN_372
  wire :ldst_addr_matches_0_7
  wire :io_dmem_s1_kill_0_REG_31
  wire :REG_1
  wire :REG_2
  wire :store_blocked_counter, width: 4
  wire :r_xcpt_valid
  wire :r_xcpt_uop_br_mask, width: 8
  wire :r_xcpt_uop_rob_idx, width: 5
  wire :r_xcpt_cause, width: 5
  wire :r_xcpt_badvaddr, width: 40
  wire :io_core_spec_ld_wakeup_0_valid_0
  wire :_GEN_373
  wire :_GEN_374
  wire :_GEN_375
  wire :_GEN_376
  wire :_GEN_377
  wire :_GEN_378
  wire :_GEN_379
  wire :_GEN_380
  wire :_GEN_381
  wire :_GEN_382
  wire :_GEN_383
  wire :_GEN_384
  wire :_GEN_385
  wire :send_iresp
  wire :send_fresp
  wire :_GEN_386
  wire :dmem_resp_fired_0
  wire :_GEN_387
  wire :_GEN_388
  wire :_GEN_389, width: 8
  wire :_GEN_390, width: 5
  wire :_GEN_391, width: 6
  wire :size_1, width: 2
  wire :_GEN_392
  wire :_GEN_393
  wire :_GEN_394
  wire :_GEN_395, width: 2
  wire :live
  wire :_GEN_396
  wire :_GEN_397, width: 64
  wire :_GEN_398, width: 256
  wire :_GEN_399, width: 64
  wire :_GEN_400
  wire :io_core_exe_0_iresp_valid_0
  wire :io_core_exe_0_fresp_valid_0
  wire :io_core_exe_0_iresp_bits_data_zeroed, width: 32
  wire :_ldq_bits_debug_wb_data_T_1
  wire :io_core_exe_0_iresp_bits_data_zeroed_1, width: 16
  wire :_ldq_bits_debug_wb_data_T_9
  wire :io_core_exe_0_iresp_bits_data_zeroed_2, width: 8
  wire :_ldq_bits_debug_wb_data_T_17
  wire :io_core_exe_0_fresp_bits_data_zeroed, width: 32
  wire :io_core_exe_0_fresp_bits_data_zeroed_1, width: 16
  wire :io_core_exe_0_fresp_bits_data_zeroed_2, width: 8
  wire :io_core_ld_miss_REG
  wire :spec_ld_succeed_REG
  wire :spec_ld_succeed_REG_1, width: 3
  wire :_GEN_401, width: 8
  wire :_GEN_402
  wire :_GEN_403, width: 8
  wire :_GEN_404
  wire :_GEN_405, width: 8
  wire :_GEN_406
  wire :_GEN_407, width: 8
  wire :_GEN_408
  wire :_GEN_409, width: 8
  wire :_GEN_410
  wire :_GEN_411, width: 8
  wire :_GEN_412
  wire :_GEN_413, width: 8
  wire :_GEN_414
  wire :_GEN_415, width: 8
  wire :_GEN_416
  wire :commit_store
  wire :commit_load
  wire :idx, width: 3
  wire :_GEN_417
  wire :_GEN_425
  wire :_GEN_426, width: 8
  wire :_GEN_427
  wire :_GEN_428
  wire :clear_store
  wire :io_hellacache_req_ready_0
  wire :_GEN_429
  wire :_GEN_430
  wire :_GEN_431
  wire :_GEN_432
  wire :_GEN_433, width: 3
  wire :_ldq_7_bits_st_dep_mask_T, width: 8
  wire :_GEN_434, width: 8
  wire :next_live_store_mask, width: 8
  wire :_GEN_435
  wire :_GEN_436
  wire :_GEN_437
  wire :_GEN_438
  wire :_GEN_439
  wire :_GEN_440
  wire :_GEN_441
  wire :_GEN_442
  wire :_GEN_443
  wire :_GEN_444
  wire :_GEN_445
  wire :_GEN_446
  wire :_GEN_447
  wire :_GEN_448
  wire :_GEN_449
  wire :_GEN_450
  wire :_GEN_451
  wire :_GEN_452
  wire :_GEN_453
  wire :_GEN_454
  wire :_GEN_455
  wire :_GEN_456
  wire :_GEN_457
  wire :_GEN_458
  wire :_GEN_459
  wire :_GEN_460
  wire :_GEN_461
  wire :_GEN_462
  wire :_GEN_463
  wire :_GEN_464
  wire :_GEN_465
  wire :_GEN_466
  wire :_GEN_467
  wire :_GEN_468
  wire :_GEN_469
  wire :_GEN_470
  wire :_GEN_471
  wire :_GEN_472
  wire :_GEN_473
  wire :_GEN_474
  wire :_GEN_475
  wire :_GEN_476
  wire :_GEN_477
  wire :_GEN_478
  wire :_GEN_479
  wire :_GEN_480
  wire :_GEN_481
  wire :_GEN_482
  wire :ldq_retry_idx_block
  wire :_ldq_retry_idx_T_2
  wire :ldq_retry_idx_block_1
  wire :_ldq_retry_idx_T_5
  wire :ldq_retry_idx_block_2
  wire :_ldq_retry_idx_T_8
  wire :ldq_retry_idx_block_3
  wire :_ldq_retry_idx_T_11
  wire :ldq_retry_idx_block_4
  wire :_ldq_retry_idx_T_14
  wire :ldq_retry_idx_block_5
  wire :_ldq_retry_idx_T_17
  wire :ldq_retry_idx_block_6
  wire :_ldq_retry_idx_T_20
  wire :ldq_retry_idx_block_7
  wire :_temp_bits_T
  wire :_temp_bits_T_2
  wire :_temp_bits_T_4
  wire :_temp_bits_T_8
  wire :_temp_bits_T_10
  wire :_temp_bits_T_12
  wire :_stq_retry_idx_T
  wire :_stq_retry_idx_T_1
  wire :_stq_retry_idx_T_2
  wire :_stq_retry_idx_T_3
  wire :_stq_retry_idx_T_4
  wire :_stq_retry_idx_T_5
  wire :_stq_retry_idx_T_6
  wire :_ldq_wakeup_idx_T_7
  wire :_ldq_wakeup_idx_T_15
  wire :_ldq_wakeup_idx_T_23
  wire :_ldq_wakeup_idx_T_31
  wire :_ldq_wakeup_idx_T_39
  wire :_ldq_wakeup_idx_T_47
  wire :_ldq_wakeup_idx_T_55
  wire :ma_ld_0
  wire :ma_st_0
  wire :pf_ld_0
  wire :pf_st_0
  wire :ae_ld_0
  wire :dmem_req_fire_0
  wire :ldq_idx, width: 3
  wire :_GEN_483
  wire :_GEN_484
  wire :_GEN_485
  wire :_GEN_486
  wire :_GEN_487
  wire :_GEN_488
  wire :_GEN_489
  wire :_GEN_490
  wire :_GEN_491
  wire :_GEN_492
  wire :_GEN_493
  wire :_GEN_494
  wire :_GEN_495
  wire :_GEN_496
  wire :_GEN_497
  wire :_GEN_498
  wire :_ldq_bits_addr_is_uncacheable_T_1
  wire :stq_idx, width: 3
  wire :_GEN_499
  wire :_GEN_500
  wire :_GEN_501
  wire :_GEN_502
  wire :_GEN_503
  wire :_GEN_504
  wire :_GEN_505
  wire :_GEN_506
  wire :_GEN_507
  wire :_GEN_508
  wire :_GEN_509
  wire :_GEN_510
  wire :_GEN_511
  wire :_GEN_512
  wire :_GEN_513
  wire :_GEN_514
  wire :_GEN_515
  wire :_GEN_516
  wire :_GEN_517
  wire :_GEN_518
  wire :_GEN_519
  wire :_GEN_520
  wire :_GEN_521
  wire :_GEN_522
  wire :_GEN_523
  wire :_GEN_524
  wire :_GEN_525
  wire :_GEN_526
  wire :_GEN_527
  wire :_GEN_528
  wire :_GEN_529
  wire :_GEN_530
  wire :_stq_bits_data_bits_T_1, width: 64
  wire :_fired_std_incoming_T
  wire :_mem_stq_retry_e_out_valid_T, width: 8
  wire :l_forward_stq_idx, width: 3
  wire :_GEN_531
  wire :_GEN_532
  wire :failed_loads_0
  wire :l_forward_stq_idx_1, width: 3
  wire :_GEN_533
  wire :_GEN_534
  wire :failed_loads_1
  wire :l_forward_stq_idx_2, width: 3
  wire :_GEN_535
  wire :_GEN_536
  wire :failed_loads_2
  wire :l_forward_stq_idx_3, width: 3
  wire :_GEN_537
  wire :_GEN_538
  wire :failed_loads_3
  wire :l_forward_stq_idx_4, width: 3
  wire :_GEN_539
  wire :_GEN_540
  wire :failed_loads_4
  wire :l_forward_stq_idx_5, width: 3
  wire :_GEN_541
  wire :_GEN_542
  wire :failed_loads_5
  wire :l_forward_stq_idx_6, width: 3
  wire :_GEN_543
  wire :_GEN_544
  wire :failed_loads_6
  wire :_GEN_545
  wire :l_forward_stq_idx_7, width: 3
  wire :_GEN_546
  wire :_GEN_547
  wire :failed_loads_7
  wire :_GEN_548
  wire :_GEN_549
  wire :_GEN_550
  wire :_GEN_551
  wire :_GEN_552
  wire :_GEN_553
  wire :_GEN_554
  wire :_GEN_555
  wire :_GEN_556
  wire :_GEN_557
  wire :_GEN_558
  wire :_GEN_559
  wire :_GEN_560
  wire :_GEN_561
  wire :_GEN_562
  wire :_GEN_563
  wire :_GEN_564
  wire :_GEN_565
  wire :_GEN_566
  wire :_GEN_567
  wire :_GEN_568
  wire :_GEN_569
  wire :_GEN_570
  wire :_GEN_571
  wire :_GEN_572
  wire :_GEN_573
  wire :_GEN_574
  wire :_GEN_575
  wire :_GEN_576
  wire :_GEN_577
  wire :_GEN_578
  wire :_GEN_579
  wire :_GEN_580
  wire :_GEN_581
  wire :_GEN_582
  wire :_GEN_583
  wire :_GEN_584
  wire :_GEN_585
  wire :_GEN_586
  wire :_GEN_587
  wire :_GEN_588
  wire :_GEN_589
  wire :_GEN_590
  wire :_GEN_591
  wire :_GEN_592
  wire :_GEN_593
  wire :_GEN_594
  wire :_GEN_595
  wire :_GEN_596
  wire :_GEN_597
  wire :_GEN_598
  wire :_GEN_599
  wire :_GEN_600
  wire :_GEN_601
  wire :_GEN_602
  wire :_GEN_603
  wire :_GEN_604
  wire :_GEN_605
  wire :_GEN_606
  wire :_GEN_607
  wire :_GEN_608
  wire :_GEN_609
  wire :_GEN_610
  wire :_GEN_611
  wire :_GEN_612
  wire :_GEN_613
  wire :_GEN_614
  wire :_GEN_615
  wire :_GEN_616
  wire :_GEN_617
  wire :_GEN_618
  wire :_GEN_619, width: 8
  wire :mem_forward_valid_0
  wire :l_idx, width: 3
  wire :ld_xcpt_valid
  wire :use_mem_xcpt
  wire :xcpt_uop_br_mask, width: 8
  wire :_ldq_bits_succeeded_T
  wire :_GEN_620
  wire :_GEN_621
  wire :_GEN_622
  wire :_GEN_623
  wire :_GEN_624
  wire :_GEN_625
  wire :_GEN_626
  wire :_GEN_627
  wire :_GEN_628
  wire :_GEN_629
  wire :_GEN_630
  wire :_GEN_631
  wire :_GEN_632
  wire :_GEN_633
  wire :_GEN_634
  wire :_GEN_635
  wire :_GEN_636
  wire :_GEN_637
  wire :_GEN_638
  wire :_GEN_639
  wire :_GEN_640
  wire :_GEN_641
  wire :_GEN_642
  wire :_GEN_643
  wire :_GEN_644
  wire :_GEN_645
  wire :_GEN_646
  wire :_GEN_647
  wire :_GEN_648
  wire :_GEN_649
  wire :_GEN_650
  wire :_GEN_651
  wire :_GEN_652
  wire :_GEN_653
  wire :_GEN_654
  wire :_GEN_655
  wire :_GEN_656
  wire :_GEN_657
  wire :_GEN_658
  wire :_GEN_659
  wire :_GEN_660
  wire :_GEN_661
  wire :_GEN_662
  wire :_GEN_663
  wire :_GEN_664
  wire :_GEN_665
  wire :_GEN_666
  wire :_GEN_667
  wire :_GEN_668
  wire :_GEN_669
  wire :_GEN_670
  wire :_GEN_671
  wire :_GEN_672
  wire :_GEN_673
  wire :_GEN_674
  wire :_GEN_675
  wire :_GEN_676
  wire :_GEN_677
  wire :_GEN_678
  wire :_GEN_679
  wire :_GEN_680
  wire :_GEN_681
  wire :_GEN_682
  wire :_GEN_683
  wire :_GEN_684
  wire :_GEN_685
  wire :_GEN_686
  wire :_GEN_687
  wire :_GEN_688
  wire :_GEN_689
  wire :_GEN_690
  wire :_GEN_691
  wire :_GEN_692
  wire :_GEN_693
  wire :_GEN_694
  wire :_GEN_695
  wire :_GEN_696
  wire :_GEN_697
  wire :_GEN_698
  wire :_GEN_699
  wire :_GEN_700
  wire :_GEN_701
  wire :_GEN_702
  wire :_GEN_703
  wire :_GEN_704
  wire :_GEN_705
  wire :_GEN_706
  wire :_GEN_707
  wire :_GEN_708
  wire :_GEN_709
  wire :_GEN_710
  wire :_GEN_711
  wire :_GEN_712
  wire :_GEN_713, width: 24
  wire :dtlb_io_req_0_valid
  wire :dtlb_io_req_0_bits_size, width: 2
  wire :dtlb_io_req_0_bits_cmd, width: 5
  wire :dtlb_io_sfence_valid
  wire :dtlb_io_sfence_bits_rs1
  wire :dtlb_io_sfence_bits_rs2
  wire :dtlb_io_sfence_bits_addr, width: 39
  wire :dtlb_io_kill
  wire :forwarding_age_logic_0_io_addr_matches, width: 8
  wire :forwarding_age_logic_0_io_youngest_st_idx, width: 3

  instance :dtlb, Nbdtlb
  port :clock => [:dtlb, :clock]
  port :reset => [:dtlb, :reset]
  port :dtlb_io_req_0_valid => [:dtlb, :io_req_0_valid]
  port :exe_tlb_vaddr_0 => [:dtlb, :io_req_0_bits_vaddr]
  port :will_fire_hella_incoming_0_will_fire => [:dtlb, :io_req_0_bits_passthrough]
  port :dtlb_io_req_0_bits_size => [:dtlb, :io_req_0_bits_size]
  port :dtlb_io_req_0_bits_cmd => [:dtlb, :io_req_0_bits_cmd]
  port [:dtlb, :io_miss_rdy] => :_dtlb_io_miss_rdy
  port [:dtlb, :io_resp_0_miss] => :_dtlb_io_resp_0_miss
  port [:dtlb, :io_resp_0_paddr] => :_dtlb_io_resp_0_paddr
  port [:dtlb, :io_resp_0_pf_ld] => :_dtlb_io_resp_0_pf_ld
  port [:dtlb, :io_resp_0_pf_st] => :_dtlb_io_resp_0_pf_st
  port [:dtlb, :io_resp_0_ae_ld] => :_dtlb_io_resp_0_ae_ld
  port [:dtlb, :io_resp_0_ae_st] => :_dtlb_io_resp_0_ae_st
  port [:dtlb, :io_resp_0_ma_ld] => :_dtlb_io_resp_0_ma_ld
  port [:dtlb, :io_resp_0_ma_st] => :_dtlb_io_resp_0_ma_st
  port [:dtlb, :io_resp_0_cacheable] => :_dtlb_io_resp_0_cacheable
  port :dtlb_io_sfence_valid => [:dtlb, :io_sfence_valid]
  port :dtlb_io_sfence_bits_rs1 => [:dtlb, :io_sfence_bits_rs1]
  port :dtlb_io_sfence_bits_rs2 => [:dtlb, :io_sfence_bits_rs2]
  port :dtlb_io_sfence_bits_addr => [:dtlb, :io_sfence_bits_addr]
  port :io_ptw_req_ready => [:dtlb, :io_ptw_req_ready]
  port [:dtlb, :io_ptw_req_valid] => :_dtlb_io_ptw_req_valid
  port [:dtlb, :io_ptw_req_bits_valid] => :io_ptw_req_bits_valid
  port [:dtlb, :io_ptw_req_bits_bits_addr] => :io_ptw_req_bits_bits_addr
  port :io_ptw_resp_valid => [:dtlb, :io_ptw_resp_valid]
  port :io_ptw_resp_bits_ae_final => [:dtlb, :io_ptw_resp_bits_ae_final]
  port :io_ptw_resp_bits_pte_ppn => [:dtlb, :io_ptw_resp_bits_pte_ppn]
  port :io_ptw_resp_bits_pte_d => [:dtlb, :io_ptw_resp_bits_pte_d]
  port :io_ptw_resp_bits_pte_a => [:dtlb, :io_ptw_resp_bits_pte_a]
  port :io_ptw_resp_bits_pte_g => [:dtlb, :io_ptw_resp_bits_pte_g]
  port :io_ptw_resp_bits_pte_u => [:dtlb, :io_ptw_resp_bits_pte_u]
  port :io_ptw_resp_bits_pte_x => [:dtlb, :io_ptw_resp_bits_pte_x]
  port :io_ptw_resp_bits_pte_w => [:dtlb, :io_ptw_resp_bits_pte_w]
  port :io_ptw_resp_bits_pte_r => [:dtlb, :io_ptw_resp_bits_pte_r]
  port :io_ptw_resp_bits_pte_v => [:dtlb, :io_ptw_resp_bits_pte_v]
  port :io_ptw_resp_bits_level => [:dtlb, :io_ptw_resp_bits_level]
  port :io_ptw_resp_bits_homogeneous => [:dtlb, :io_ptw_resp_bits_homogeneous]
  port :io_ptw_ptbr_mode => [:dtlb, :io_ptw_ptbr_mode]
  port :io_ptw_status_debug => [:dtlb, :io_ptw_status_debug]
  port :io_ptw_status_dprv => [:dtlb, :io_ptw_status_dprv]
  port :io_ptw_status_mxr => [:dtlb, :io_ptw_status_mxr]
  port :io_ptw_status_sum => [:dtlb, :io_ptw_status_sum]
  port :io_ptw_pmp_0_cfg_l => [:dtlb, :io_ptw_pmp_0_cfg_l]
  port :io_ptw_pmp_0_cfg_a => [:dtlb, :io_ptw_pmp_0_cfg_a]
  port :io_ptw_pmp_0_cfg_x => [:dtlb, :io_ptw_pmp_0_cfg_x]
  port :io_ptw_pmp_0_cfg_w => [:dtlb, :io_ptw_pmp_0_cfg_w]
  port :io_ptw_pmp_0_cfg_r => [:dtlb, :io_ptw_pmp_0_cfg_r]
  port :io_ptw_pmp_0_addr => [:dtlb, :io_ptw_pmp_0_addr]
  port :io_ptw_pmp_0_mask => [:dtlb, :io_ptw_pmp_0_mask]
  port :io_ptw_pmp_1_cfg_l => [:dtlb, :io_ptw_pmp_1_cfg_l]
  port :io_ptw_pmp_1_cfg_a => [:dtlb, :io_ptw_pmp_1_cfg_a]
  port :io_ptw_pmp_1_cfg_x => [:dtlb, :io_ptw_pmp_1_cfg_x]
  port :io_ptw_pmp_1_cfg_w => [:dtlb, :io_ptw_pmp_1_cfg_w]
  port :io_ptw_pmp_1_cfg_r => [:dtlb, :io_ptw_pmp_1_cfg_r]
  port :io_ptw_pmp_1_addr => [:dtlb, :io_ptw_pmp_1_addr]
  port :io_ptw_pmp_1_mask => [:dtlb, :io_ptw_pmp_1_mask]
  port :io_ptw_pmp_2_cfg_l => [:dtlb, :io_ptw_pmp_2_cfg_l]
  port :io_ptw_pmp_2_cfg_a => [:dtlb, :io_ptw_pmp_2_cfg_a]
  port :io_ptw_pmp_2_cfg_x => [:dtlb, :io_ptw_pmp_2_cfg_x]
  port :io_ptw_pmp_2_cfg_w => [:dtlb, :io_ptw_pmp_2_cfg_w]
  port :io_ptw_pmp_2_cfg_r => [:dtlb, :io_ptw_pmp_2_cfg_r]
  port :io_ptw_pmp_2_addr => [:dtlb, :io_ptw_pmp_2_addr]
  port :io_ptw_pmp_2_mask => [:dtlb, :io_ptw_pmp_2_mask]
  port :io_ptw_pmp_3_cfg_l => [:dtlb, :io_ptw_pmp_3_cfg_l]
  port :io_ptw_pmp_3_cfg_a => [:dtlb, :io_ptw_pmp_3_cfg_a]
  port :io_ptw_pmp_3_cfg_x => [:dtlb, :io_ptw_pmp_3_cfg_x]
  port :io_ptw_pmp_3_cfg_w => [:dtlb, :io_ptw_pmp_3_cfg_w]
  port :io_ptw_pmp_3_cfg_r => [:dtlb, :io_ptw_pmp_3_cfg_r]
  port :io_ptw_pmp_3_addr => [:dtlb, :io_ptw_pmp_3_addr]
  port :io_ptw_pmp_3_mask => [:dtlb, :io_ptw_pmp_3_mask]
  port :io_ptw_pmp_4_cfg_l => [:dtlb, :io_ptw_pmp_4_cfg_l]
  port :io_ptw_pmp_4_cfg_a => [:dtlb, :io_ptw_pmp_4_cfg_a]
  port :io_ptw_pmp_4_cfg_x => [:dtlb, :io_ptw_pmp_4_cfg_x]
  port :io_ptw_pmp_4_cfg_w => [:dtlb, :io_ptw_pmp_4_cfg_w]
  port :io_ptw_pmp_4_cfg_r => [:dtlb, :io_ptw_pmp_4_cfg_r]
  port :io_ptw_pmp_4_addr => [:dtlb, :io_ptw_pmp_4_addr]
  port :io_ptw_pmp_4_mask => [:dtlb, :io_ptw_pmp_4_mask]
  port :io_ptw_pmp_5_cfg_l => [:dtlb, :io_ptw_pmp_5_cfg_l]
  port :io_ptw_pmp_5_cfg_a => [:dtlb, :io_ptw_pmp_5_cfg_a]
  port :io_ptw_pmp_5_cfg_x => [:dtlb, :io_ptw_pmp_5_cfg_x]
  port :io_ptw_pmp_5_cfg_w => [:dtlb, :io_ptw_pmp_5_cfg_w]
  port :io_ptw_pmp_5_cfg_r => [:dtlb, :io_ptw_pmp_5_cfg_r]
  port :io_ptw_pmp_5_addr => [:dtlb, :io_ptw_pmp_5_addr]
  port :io_ptw_pmp_5_mask => [:dtlb, :io_ptw_pmp_5_mask]
  port :io_ptw_pmp_6_cfg_l => [:dtlb, :io_ptw_pmp_6_cfg_l]
  port :io_ptw_pmp_6_cfg_a => [:dtlb, :io_ptw_pmp_6_cfg_a]
  port :io_ptw_pmp_6_cfg_x => [:dtlb, :io_ptw_pmp_6_cfg_x]
  port :io_ptw_pmp_6_cfg_w => [:dtlb, :io_ptw_pmp_6_cfg_w]
  port :io_ptw_pmp_6_cfg_r => [:dtlb, :io_ptw_pmp_6_cfg_r]
  port :io_ptw_pmp_6_addr => [:dtlb, :io_ptw_pmp_6_addr]
  port :io_ptw_pmp_6_mask => [:dtlb, :io_ptw_pmp_6_mask]
  port :io_ptw_pmp_7_cfg_l => [:dtlb, :io_ptw_pmp_7_cfg_l]
  port :io_ptw_pmp_7_cfg_a => [:dtlb, :io_ptw_pmp_7_cfg_a]
  port :io_ptw_pmp_7_cfg_x => [:dtlb, :io_ptw_pmp_7_cfg_x]
  port :io_ptw_pmp_7_cfg_w => [:dtlb, :io_ptw_pmp_7_cfg_w]
  port :io_ptw_pmp_7_cfg_r => [:dtlb, :io_ptw_pmp_7_cfg_r]
  port :io_ptw_pmp_7_addr => [:dtlb, :io_ptw_pmp_7_addr]
  port :io_ptw_pmp_7_mask => [:dtlb, :io_ptw_pmp_7_mask]
  port :dtlb_io_kill => [:dtlb, :io_kill]

  instance :forwarding_age_logic_0, ForwardingAgeLogic
  port :forwarding_age_logic_0_io_addr_matches => [:forwarding_age_logic_0, :io_addr_matches]
  port :forwarding_age_logic_0_io_youngest_st_idx => [:forwarding_age_logic_0, :io_youngest_st_idx]
  port [:forwarding_age_logic_0, :io_forwarding_idx] => :_forwarding_age_logic_0_io_forwarding_idx

  sequential clock: :clock do
    ldq_0_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_637) & _GEN_436), ((~_GEN_652) & _GEN_436)))
    ldq_0_bits_uop_uopc <= mux(_GEN_435, io_core_dis_uops_0_bits_uopc, ldq_0_bits_uop_uopc)
    ldq_0_bits_uop_inst <= mux(_GEN_435, io_core_dis_uops_0_bits_inst, ldq_0_bits_uop_inst)
    ldq_0_bits_uop_debug_inst <= mux(_GEN_435, io_core_dis_uops_0_bits_debug_inst, ldq_0_bits_uop_debug_inst)
    ldq_0_bits_uop_is_rvc <= mux(_GEN_435, io_core_dis_uops_0_bits_is_rvc, ldq_0_bits_uop_is_rvc)
    ldq_0_bits_uop_debug_pc <= mux(_GEN_435, io_core_dis_uops_0_bits_debug_pc, ldq_0_bits_uop_debug_pc)
    ldq_0_bits_uop_iq_type <= mux(_GEN_435, io_core_dis_uops_0_bits_iq_type, ldq_0_bits_uop_iq_type)
    ldq_0_bits_uop_fu_code <= mux(_GEN_435, io_core_dis_uops_0_bits_fu_code, ldq_0_bits_uop_fu_code)
    ldq_0_bits_uop_ctrl_br_type <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_br_type, ldq_0_bits_uop_ctrl_br_type)
    ldq_0_bits_uop_ctrl_op1_sel <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_0_bits_uop_ctrl_op1_sel)
    ldq_0_bits_uop_ctrl_op2_sel <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_0_bits_uop_ctrl_op2_sel)
    ldq_0_bits_uop_ctrl_imm_sel <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_0_bits_uop_ctrl_imm_sel)
    ldq_0_bits_uop_ctrl_op_fcn <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_0_bits_uop_ctrl_op_fcn)
    ldq_0_bits_uop_ctrl_fcn_dw <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_0_bits_uop_ctrl_fcn_dw)
    ldq_0_bits_uop_ctrl_csr_cmd <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_0_bits_uop_ctrl_csr_cmd)
    ldq_0_bits_uop_ctrl_is_load <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_is_load, ldq_0_bits_uop_ctrl_is_load)
    ldq_0_bits_uop_ctrl_is_sta <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_0_bits_uop_ctrl_is_sta)
    ldq_0_bits_uop_ctrl_is_std <= mux(_GEN_435, io_core_dis_uops_0_bits_ctrl_is_std, ldq_0_bits_uop_ctrl_is_std)
    ldq_0_bits_uop_iw_state <= mux(_GEN_435, io_core_dis_uops_0_bits_iw_state, ldq_0_bits_uop_iw_state)
    ldq_0_bits_uop_iw_p1_poisoned <= mux(_GEN_435, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_0_bits_uop_iw_p1_poisoned)
    ldq_0_bits_uop_iw_p2_poisoned <= mux(_GEN_435, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_0_bits_uop_iw_p2_poisoned)
    ldq_0_bits_uop_is_br <= mux(_GEN_435, io_core_dis_uops_0_bits_is_br, ldq_0_bits_uop_is_br)
    ldq_0_bits_uop_is_jalr <= mux(_GEN_435, io_core_dis_uops_0_bits_is_jalr, ldq_0_bits_uop_is_jalr)
    ldq_0_bits_uop_is_jal <= mux(_GEN_435, io_core_dis_uops_0_bits_is_jal, ldq_0_bits_uop_is_jal)
    ldq_0_bits_uop_is_sfb <= mux(_GEN_435, io_core_dis_uops_0_bits_is_sfb, ldq_0_bits_uop_is_sfb)
    ldq_0_bits_uop_br_tag <= mux(_GEN_435, io_core_dis_uops_0_bits_br_tag, ldq_0_bits_uop_br_tag)
    ldq_0_bits_uop_ftq_idx <= mux(_GEN_435, io_core_dis_uops_0_bits_ftq_idx, ldq_0_bits_uop_ftq_idx)
    ldq_0_bits_uop_edge_inst <= mux(_GEN_435, io_core_dis_uops_0_bits_edge_inst, ldq_0_bits_uop_edge_inst)
    ldq_0_bits_uop_pc_lob <= mux(_GEN_435, io_core_dis_uops_0_bits_pc_lob, ldq_0_bits_uop_pc_lob)
    ldq_0_bits_uop_taken <= mux(_GEN_435, io_core_dis_uops_0_bits_taken, ldq_0_bits_uop_taken)
    ldq_0_bits_uop_imm_packed <= mux(_GEN_435, io_core_dis_uops_0_bits_imm_packed, ldq_0_bits_uop_imm_packed)
    ldq_0_bits_uop_csr_addr <= mux(_GEN_435, io_core_dis_uops_0_bits_csr_addr, ldq_0_bits_uop_csr_addr)
    ldq_0_bits_uop_rob_idx <= mux(_GEN_435, io_core_dis_uops_0_bits_rob_idx, ldq_0_bits_uop_rob_idx)
    ldq_0_bits_uop_ldq_idx <= mux(_GEN_435, io_core_dis_uops_0_bits_ldq_idx, ldq_0_bits_uop_ldq_idx)
    ldq_0_bits_uop_stq_idx <= mux(_GEN_435, io_core_dis_uops_0_bits_stq_idx, ldq_0_bits_uop_stq_idx)
    ldq_0_bits_uop_rxq_idx <= mux(_GEN_435, io_core_dis_uops_0_bits_rxq_idx, ldq_0_bits_uop_rxq_idx)
    ldq_0_bits_uop_prs1 <= mux(_GEN_435, io_core_dis_uops_0_bits_prs1, ldq_0_bits_uop_prs1)
    ldq_0_bits_uop_prs2 <= mux(_GEN_435, io_core_dis_uops_0_bits_prs2, ldq_0_bits_uop_prs2)
    ldq_0_bits_uop_prs3 <= mux(_GEN_435, io_core_dis_uops_0_bits_prs3, ldq_0_bits_uop_prs3)
    ldq_0_bits_uop_prs1_busy <= mux(_GEN_435, io_core_dis_uops_0_bits_prs1_busy, ldq_0_bits_uop_prs1_busy)
    ldq_0_bits_uop_prs2_busy <= mux(_GEN_435, io_core_dis_uops_0_bits_prs2_busy, ldq_0_bits_uop_prs2_busy)
    ldq_0_bits_uop_prs3_busy <= mux(_GEN_435, io_core_dis_uops_0_bits_prs3_busy, ldq_0_bits_uop_prs3_busy)
    ldq_0_bits_uop_stale_pdst <= mux(_GEN_435, io_core_dis_uops_0_bits_stale_pdst, ldq_0_bits_uop_stale_pdst)
    ldq_0_bits_uop_exc_cause <= mux(_GEN_435, io_core_dis_uops_0_bits_exc_cause, ldq_0_bits_uop_exc_cause)
    ldq_0_bits_uop_bypassable <= mux(_GEN_435, io_core_dis_uops_0_bits_bypassable, ldq_0_bits_uop_bypassable)
    ldq_0_bits_uop_mem_cmd <= mux(_GEN_435, io_core_dis_uops_0_bits_mem_cmd, ldq_0_bits_uop_mem_cmd)
    ldq_0_bits_uop_mem_size <= mux(_GEN_435, io_core_dis_uops_0_bits_mem_size, ldq_0_bits_uop_mem_size)
    ldq_0_bits_uop_mem_signed <= mux(_GEN_435, io_core_dis_uops_0_bits_mem_signed, ldq_0_bits_uop_mem_signed)
    ldq_0_bits_uop_is_fence <= mux(_GEN_435, io_core_dis_uops_0_bits_is_fence, ldq_0_bits_uop_is_fence)
    ldq_0_bits_uop_is_fencei <= mux(_GEN_435, io_core_dis_uops_0_bits_is_fencei, ldq_0_bits_uop_is_fencei)
    ldq_0_bits_uop_is_amo <= mux(_GEN_435, io_core_dis_uops_0_bits_is_amo, ldq_0_bits_uop_is_amo)
    ldq_0_bits_uop_uses_ldq <= mux(_GEN_435, io_core_dis_uops_0_bits_uses_ldq, ldq_0_bits_uop_uses_ldq)
    ldq_0_bits_uop_uses_stq <= mux(_GEN_435, io_core_dis_uops_0_bits_uses_stq, ldq_0_bits_uop_uses_stq)
    ldq_0_bits_uop_is_sys_pc2epc <= mux(_GEN_435, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_0_bits_uop_is_sys_pc2epc)
    ldq_0_bits_uop_is_unique <= mux(_GEN_435, io_core_dis_uops_0_bits_is_unique, ldq_0_bits_uop_is_unique)
    ldq_0_bits_uop_flush_on_commit <= mux(_GEN_435, io_core_dis_uops_0_bits_flush_on_commit, ldq_0_bits_uop_flush_on_commit)
    ldq_0_bits_uop_ldst_is_rs1 <= mux(_GEN_435, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_0_bits_uop_ldst_is_rs1)
    ldq_0_bits_uop_ldst <= mux(_GEN_435, io_core_dis_uops_0_bits_ldst, ldq_0_bits_uop_ldst)
    ldq_0_bits_uop_lrs1 <= mux(_GEN_435, io_core_dis_uops_0_bits_lrs1, ldq_0_bits_uop_lrs1)
    ldq_0_bits_uop_lrs2 <= mux(_GEN_435, io_core_dis_uops_0_bits_lrs2, ldq_0_bits_uop_lrs2)
    ldq_0_bits_uop_lrs3 <= mux(_GEN_435, io_core_dis_uops_0_bits_lrs3, ldq_0_bits_uop_lrs3)
    ldq_0_bits_uop_ldst_val <= mux(_GEN_435, io_core_dis_uops_0_bits_ldst_val, ldq_0_bits_uop_ldst_val)
    ldq_0_bits_uop_dst_rtype <= mux(_GEN_435, io_core_dis_uops_0_bits_dst_rtype, ldq_0_bits_uop_dst_rtype)
    ldq_0_bits_uop_lrs1_rtype <= mux(_GEN_435, io_core_dis_uops_0_bits_lrs1_rtype, ldq_0_bits_uop_lrs1_rtype)
    ldq_0_bits_uop_lrs2_rtype <= mux(_GEN_435, io_core_dis_uops_0_bits_lrs2_rtype, ldq_0_bits_uop_lrs2_rtype)
    ldq_0_bits_uop_frs3_en <= mux(_GEN_435, io_core_dis_uops_0_bits_frs3_en, ldq_0_bits_uop_frs3_en)
    ldq_0_bits_uop_fp_val <= mux(_GEN_435, io_core_dis_uops_0_bits_fp_val, ldq_0_bits_uop_fp_val)
    ldq_0_bits_uop_fp_single <= mux(_GEN_435, io_core_dis_uops_0_bits_fp_single, ldq_0_bits_uop_fp_single)
    ldq_0_bits_uop_xcpt_pf_if <= mux(_GEN_435, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_0_bits_uop_xcpt_pf_if)
    ldq_0_bits_uop_xcpt_ae_if <= mux(_GEN_435, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_0_bits_uop_xcpt_ae_if)
    ldq_0_bits_uop_xcpt_ma_if <= mux(_GEN_435, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_0_bits_uop_xcpt_ma_if)
    ldq_0_bits_uop_bp_debug_if <= mux(_GEN_435, io_core_dis_uops_0_bits_bp_debug_if, ldq_0_bits_uop_bp_debug_if)
    ldq_0_bits_uop_bp_xcpt_if <= mux(_GEN_435, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_0_bits_uop_bp_xcpt_if)
    ldq_0_bits_uop_debug_fsrc <= mux(_GEN_435, io_core_dis_uops_0_bits_debug_fsrc, ldq_0_bits_uop_debug_fsrc)
    ldq_0_bits_uop_debug_tsrc <= mux(_GEN_435, io_core_dis_uops_0_bits_debug_tsrc, ldq_0_bits_uop_debug_tsrc)
    ldq_0_bits_youngest_stq_idx <= mux(_GEN_435, stq_tail, ldq_0_bits_youngest_stq_idx)
    ldq_0_bits_uop_br_mask <= mux(ldq_0_valid, (ldq_0_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_435, io_core_dis_uops_0_bits_br_mask, ldq_0_bits_uop_br_mask))
    _ldq_0_bits_uop_pdst_1 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, mux(will_fire_load_retry_0_will_fire, _GEN_139, _exe_tlb_uop_T_4_pdst))
    ldq_0_bits_uop_pdst <= mux(_GEN_483, _ldq_0_bits_uop_pdst_1, mux(_GEN_435, io_core_dis_uops_0_bits_pdst, ldq_0_bits_uop_pdst))
    _ldq_0_bits_addr_bits_2 = mux(will_fire_sfence_0_will_fire, _GEN_216, mux(will_fire_load_retry_0_will_fire, _GEN_180, _exe_tlb_vaddr_T_3))
    _ldq_0_bits_addr_bits_3 = mux(exe_tlb_miss_0, mux(_exe_tlb_vaddr_T_1, io_core_exe_0_req_bits_addr, _ldq_0_bits_addr_bits_2), _GEN_217)
    ldq_0_bits_addr_bits <= mux(_GEN_483, _ldq_0_bits_addr_bits_3, ldq_0_bits_addr_bits)
    ldq_0_bits_addr_is_virtual <= mux(_GEN_483, exe_tlb_miss_0, ldq_0_bits_addr_is_virtual)
    ldq_0_bits_addr_is_uncacheable <= mux(_GEN_483, _ldq_bits_addr_is_uncacheable_T_1, ldq_0_bits_addr_is_uncacheable)
    _ldq_0_bits_uop_exception_4 = ((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & (mem_xcpt_uops_0_ldq_idx == lit(0, width: 3)))
    ldq_0_bits_uop_exception <= (_ldq_0_bits_uop_exception_4 | mux(_GEN_435, io_core_dis_uops_0_bits_exception, ldq_0_bits_uop_exception))
    ldq_0_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_637) & _GEN_484), ((~_GEN_652) & _GEN_484)))
    _ldq_0_bits_executed_5 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & _GEN_378)))
    _ldq_0_bits_executed_6 = mux(_GEN_618, (reduce_or(lcam_ldq_idx_0) & _GEN_610), ((~(_GEN_372 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_610))
    ldq_0_bits_executed <= ((((~_GEN_694) & _GEN_661) & _ldq_0_bits_executed_5) & (mux(_GEN_368, _ldq_0_bits_executed_6, _GEN_610) | ((~_GEN_435) & ldq_0_bits_executed)))
    _ldq_0_bits_succeeded_7 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & (io_dmem_resp_0_bits_uop_ldq_idx == lit(0, width: 3)))
    _ldq_0_bits_succeeded_8 = mux(_GEN_622, mux(_ldq_0_bits_succeeded_7, _ldq_bits_succeeded_T, ((~_GEN_435) & ldq_0_bits_succeeded)), _GEN_396)
    ldq_0_bits_succeeded <= (_GEN_661 & _ldq_0_bits_succeeded_8)
    _ldq_0_bits_order_fail_9 = mux(_GEN_225, _GEN_451, mux(_GEN_230, (_GEN_531 | _GEN_451), (((_GEN_231 & searcher_is_older) & _GEN_532) | _GEN_451)))
    ldq_0_bits_order_fail <= (_GEN_661 & _ldq_0_bits_order_fail_9)
    ldq_0_bits_observed <= (_GEN_225 | ((~_GEN_435) & ldq_0_bits_observed))
    ldq_0_bits_st_dep_mask <= mux(_GEN_435, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_0_bits_st_dep_mask))
    ldq_0_bits_forward_std_val <= (_GEN_661 & (((~_GEN_387) & _GEN_621) | ((~_GEN_435) & ldq_0_bits_forward_std_val)))
    ldq_0_bits_forward_stq_idx <= mux(_GEN_622, ldq_0_bits_forward_stq_idx, wb_forward_stq_idx_0)
    ldq_1_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_638) & _GEN_438), ((~_GEN_654) & _GEN_438)))
    ldq_1_bits_uop_uopc <= mux(_GEN_437, io_core_dis_uops_0_bits_uopc, ldq_1_bits_uop_uopc)
    ldq_1_bits_uop_inst <= mux(_GEN_437, io_core_dis_uops_0_bits_inst, ldq_1_bits_uop_inst)
    ldq_1_bits_uop_debug_inst <= mux(_GEN_437, io_core_dis_uops_0_bits_debug_inst, ldq_1_bits_uop_debug_inst)
    ldq_1_bits_uop_is_rvc <= mux(_GEN_437, io_core_dis_uops_0_bits_is_rvc, ldq_1_bits_uop_is_rvc)
    ldq_1_bits_uop_debug_pc <= mux(_GEN_437, io_core_dis_uops_0_bits_debug_pc, ldq_1_bits_uop_debug_pc)
    ldq_1_bits_uop_iq_type <= mux(_GEN_437, io_core_dis_uops_0_bits_iq_type, ldq_1_bits_uop_iq_type)
    ldq_1_bits_uop_fu_code <= mux(_GEN_437, io_core_dis_uops_0_bits_fu_code, ldq_1_bits_uop_fu_code)
    ldq_1_bits_uop_ctrl_br_type <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_br_type, ldq_1_bits_uop_ctrl_br_type)
    ldq_1_bits_uop_ctrl_op1_sel <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_1_bits_uop_ctrl_op1_sel)
    ldq_1_bits_uop_ctrl_op2_sel <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_1_bits_uop_ctrl_op2_sel)
    ldq_1_bits_uop_ctrl_imm_sel <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_1_bits_uop_ctrl_imm_sel)
    ldq_1_bits_uop_ctrl_op_fcn <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_1_bits_uop_ctrl_op_fcn)
    ldq_1_bits_uop_ctrl_fcn_dw <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_1_bits_uop_ctrl_fcn_dw)
    ldq_1_bits_uop_ctrl_csr_cmd <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_1_bits_uop_ctrl_csr_cmd)
    ldq_1_bits_uop_ctrl_is_load <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_is_load, ldq_1_bits_uop_ctrl_is_load)
    ldq_1_bits_uop_ctrl_is_sta <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_1_bits_uop_ctrl_is_sta)
    ldq_1_bits_uop_ctrl_is_std <= mux(_GEN_437, io_core_dis_uops_0_bits_ctrl_is_std, ldq_1_bits_uop_ctrl_is_std)
    ldq_1_bits_uop_iw_state <= mux(_GEN_437, io_core_dis_uops_0_bits_iw_state, ldq_1_bits_uop_iw_state)
    ldq_1_bits_uop_iw_p1_poisoned <= mux(_GEN_437, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_1_bits_uop_iw_p1_poisoned)
    ldq_1_bits_uop_iw_p2_poisoned <= mux(_GEN_437, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_1_bits_uop_iw_p2_poisoned)
    ldq_1_bits_uop_is_br <= mux(_GEN_437, io_core_dis_uops_0_bits_is_br, ldq_1_bits_uop_is_br)
    ldq_1_bits_uop_is_jalr <= mux(_GEN_437, io_core_dis_uops_0_bits_is_jalr, ldq_1_bits_uop_is_jalr)
    ldq_1_bits_uop_is_jal <= mux(_GEN_437, io_core_dis_uops_0_bits_is_jal, ldq_1_bits_uop_is_jal)
    ldq_1_bits_uop_is_sfb <= mux(_GEN_437, io_core_dis_uops_0_bits_is_sfb, ldq_1_bits_uop_is_sfb)
    ldq_1_bits_uop_br_tag <= mux(_GEN_437, io_core_dis_uops_0_bits_br_tag, ldq_1_bits_uop_br_tag)
    ldq_1_bits_uop_ftq_idx <= mux(_GEN_437, io_core_dis_uops_0_bits_ftq_idx, ldq_1_bits_uop_ftq_idx)
    ldq_1_bits_uop_edge_inst <= mux(_GEN_437, io_core_dis_uops_0_bits_edge_inst, ldq_1_bits_uop_edge_inst)
    ldq_1_bits_uop_pc_lob <= mux(_GEN_437, io_core_dis_uops_0_bits_pc_lob, ldq_1_bits_uop_pc_lob)
    ldq_1_bits_uop_taken <= mux(_GEN_437, io_core_dis_uops_0_bits_taken, ldq_1_bits_uop_taken)
    ldq_1_bits_uop_imm_packed <= mux(_GEN_437, io_core_dis_uops_0_bits_imm_packed, ldq_1_bits_uop_imm_packed)
    ldq_1_bits_uop_csr_addr <= mux(_GEN_437, io_core_dis_uops_0_bits_csr_addr, ldq_1_bits_uop_csr_addr)
    ldq_1_bits_uop_rob_idx <= mux(_GEN_437, io_core_dis_uops_0_bits_rob_idx, ldq_1_bits_uop_rob_idx)
    ldq_1_bits_uop_ldq_idx <= mux(_GEN_437, io_core_dis_uops_0_bits_ldq_idx, ldq_1_bits_uop_ldq_idx)
    ldq_1_bits_uop_stq_idx <= mux(_GEN_437, io_core_dis_uops_0_bits_stq_idx, ldq_1_bits_uop_stq_idx)
    ldq_1_bits_uop_rxq_idx <= mux(_GEN_437, io_core_dis_uops_0_bits_rxq_idx, ldq_1_bits_uop_rxq_idx)
    ldq_1_bits_uop_prs1 <= mux(_GEN_437, io_core_dis_uops_0_bits_prs1, ldq_1_bits_uop_prs1)
    ldq_1_bits_uop_prs2 <= mux(_GEN_437, io_core_dis_uops_0_bits_prs2, ldq_1_bits_uop_prs2)
    ldq_1_bits_uop_prs3 <= mux(_GEN_437, io_core_dis_uops_0_bits_prs3, ldq_1_bits_uop_prs3)
    ldq_1_bits_uop_prs1_busy <= mux(_GEN_437, io_core_dis_uops_0_bits_prs1_busy, ldq_1_bits_uop_prs1_busy)
    ldq_1_bits_uop_prs2_busy <= mux(_GEN_437, io_core_dis_uops_0_bits_prs2_busy, ldq_1_bits_uop_prs2_busy)
    ldq_1_bits_uop_prs3_busy <= mux(_GEN_437, io_core_dis_uops_0_bits_prs3_busy, ldq_1_bits_uop_prs3_busy)
    ldq_1_bits_uop_stale_pdst <= mux(_GEN_437, io_core_dis_uops_0_bits_stale_pdst, ldq_1_bits_uop_stale_pdst)
    ldq_1_bits_uop_exc_cause <= mux(_GEN_437, io_core_dis_uops_0_bits_exc_cause, ldq_1_bits_uop_exc_cause)
    ldq_1_bits_uop_bypassable <= mux(_GEN_437, io_core_dis_uops_0_bits_bypassable, ldq_1_bits_uop_bypassable)
    ldq_1_bits_uop_mem_cmd <= mux(_GEN_437, io_core_dis_uops_0_bits_mem_cmd, ldq_1_bits_uop_mem_cmd)
    ldq_1_bits_uop_mem_size <= mux(_GEN_437, io_core_dis_uops_0_bits_mem_size, ldq_1_bits_uop_mem_size)
    ldq_1_bits_uop_mem_signed <= mux(_GEN_437, io_core_dis_uops_0_bits_mem_signed, ldq_1_bits_uop_mem_signed)
    ldq_1_bits_uop_is_fence <= mux(_GEN_437, io_core_dis_uops_0_bits_is_fence, ldq_1_bits_uop_is_fence)
    ldq_1_bits_uop_is_fencei <= mux(_GEN_437, io_core_dis_uops_0_bits_is_fencei, ldq_1_bits_uop_is_fencei)
    ldq_1_bits_uop_is_amo <= mux(_GEN_437, io_core_dis_uops_0_bits_is_amo, ldq_1_bits_uop_is_amo)
    ldq_1_bits_uop_uses_ldq <= mux(_GEN_437, io_core_dis_uops_0_bits_uses_ldq, ldq_1_bits_uop_uses_ldq)
    ldq_1_bits_uop_uses_stq <= mux(_GEN_437, io_core_dis_uops_0_bits_uses_stq, ldq_1_bits_uop_uses_stq)
    ldq_1_bits_uop_is_sys_pc2epc <= mux(_GEN_437, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_1_bits_uop_is_sys_pc2epc)
    ldq_1_bits_uop_is_unique <= mux(_GEN_437, io_core_dis_uops_0_bits_is_unique, ldq_1_bits_uop_is_unique)
    ldq_1_bits_uop_flush_on_commit <= mux(_GEN_437, io_core_dis_uops_0_bits_flush_on_commit, ldq_1_bits_uop_flush_on_commit)
    ldq_1_bits_uop_ldst_is_rs1 <= mux(_GEN_437, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_1_bits_uop_ldst_is_rs1)
    ldq_1_bits_uop_ldst <= mux(_GEN_437, io_core_dis_uops_0_bits_ldst, ldq_1_bits_uop_ldst)
    ldq_1_bits_uop_lrs1 <= mux(_GEN_437, io_core_dis_uops_0_bits_lrs1, ldq_1_bits_uop_lrs1)
    ldq_1_bits_uop_lrs2 <= mux(_GEN_437, io_core_dis_uops_0_bits_lrs2, ldq_1_bits_uop_lrs2)
    ldq_1_bits_uop_lrs3 <= mux(_GEN_437, io_core_dis_uops_0_bits_lrs3, ldq_1_bits_uop_lrs3)
    ldq_1_bits_uop_ldst_val <= mux(_GEN_437, io_core_dis_uops_0_bits_ldst_val, ldq_1_bits_uop_ldst_val)
    ldq_1_bits_uop_dst_rtype <= mux(_GEN_437, io_core_dis_uops_0_bits_dst_rtype, ldq_1_bits_uop_dst_rtype)
    ldq_1_bits_uop_lrs1_rtype <= mux(_GEN_437, io_core_dis_uops_0_bits_lrs1_rtype, ldq_1_bits_uop_lrs1_rtype)
    ldq_1_bits_uop_lrs2_rtype <= mux(_GEN_437, io_core_dis_uops_0_bits_lrs2_rtype, ldq_1_bits_uop_lrs2_rtype)
    ldq_1_bits_uop_frs3_en <= mux(_GEN_437, io_core_dis_uops_0_bits_frs3_en, ldq_1_bits_uop_frs3_en)
    ldq_1_bits_uop_fp_val <= mux(_GEN_437, io_core_dis_uops_0_bits_fp_val, ldq_1_bits_uop_fp_val)
    ldq_1_bits_uop_fp_single <= mux(_GEN_437, io_core_dis_uops_0_bits_fp_single, ldq_1_bits_uop_fp_single)
    ldq_1_bits_uop_xcpt_pf_if <= mux(_GEN_437, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_1_bits_uop_xcpt_pf_if)
    ldq_1_bits_uop_xcpt_ae_if <= mux(_GEN_437, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_1_bits_uop_xcpt_ae_if)
    ldq_1_bits_uop_xcpt_ma_if <= mux(_GEN_437, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_1_bits_uop_xcpt_ma_if)
    ldq_1_bits_uop_bp_debug_if <= mux(_GEN_437, io_core_dis_uops_0_bits_bp_debug_if, ldq_1_bits_uop_bp_debug_if)
    ldq_1_bits_uop_bp_xcpt_if <= mux(_GEN_437, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_1_bits_uop_bp_xcpt_if)
    ldq_1_bits_uop_debug_fsrc <= mux(_GEN_437, io_core_dis_uops_0_bits_debug_fsrc, ldq_1_bits_uop_debug_fsrc)
    ldq_1_bits_uop_debug_tsrc <= mux(_GEN_437, io_core_dis_uops_0_bits_debug_tsrc, ldq_1_bits_uop_debug_tsrc)
    ldq_1_bits_youngest_stq_idx <= mux(_GEN_437, stq_tail, ldq_1_bits_youngest_stq_idx)
    ldq_1_bits_uop_br_mask <= mux(ldq_1_valid, (ldq_1_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_437, io_core_dis_uops_0_bits_br_mask, ldq_1_bits_uop_br_mask))
    ldq_1_bits_uop_pdst <= mux(_GEN_485, _ldq_0_bits_uop_pdst_1, mux(_GEN_437, io_core_dis_uops_0_bits_pdst, ldq_1_bits_uop_pdst))
    ldq_1_bits_addr_bits <= mux(_GEN_485, _ldq_0_bits_addr_bits_3, ldq_1_bits_addr_bits)
    ldq_1_bits_addr_is_virtual <= mux(_GEN_485, exe_tlb_miss_0, ldq_1_bits_addr_is_virtual)
    ldq_1_bits_addr_is_uncacheable <= mux(_GEN_485, _ldq_bits_addr_is_uncacheable_T_1, ldq_1_bits_addr_is_uncacheable)
    _ldq_1_bits_uop_exception_10 = ((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & (mem_xcpt_uops_0_ldq_idx == lit(1, width: 3)))
    ldq_1_bits_uop_exception <= (_ldq_1_bits_uop_exception_10 | mux(_GEN_437, io_core_dis_uops_0_bits_exception, ldq_1_bits_uop_exception))
    ldq_1_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_638) & _GEN_486), ((~_GEN_654) & _GEN_486)))
    _ldq_1_bits_executed_11 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & _GEN_379)))
    _ldq_1_bits_executed_12 = mux(_GEN_368, mux(_GEN_618, ((~_GEN_234) & _GEN_611), ((~(_GEN_372 & _GEN_234)) & _GEN_611)), _GEN_611)
    ldq_1_bits_executed <= ((((~_GEN_694) & _GEN_662) & _ldq_1_bits_executed_11) & (_ldq_1_bits_executed_12 | ((~_GEN_437) & ldq_1_bits_executed)))
    _ldq_1_bits_succeeded_13 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & (io_dmem_resp_0_bits_uop_ldq_idx == lit(1, width: 3)))
    _ldq_1_bits_succeeded_14 = mux(_GEN_624, mux(_ldq_1_bits_succeeded_13, _ldq_bits_succeeded_T, ((~_GEN_437) & ldq_1_bits_succeeded)), _GEN_396)
    ldq_1_bits_succeeded <= (_GEN_662 & _ldq_1_bits_succeeded_14)
    _ldq_1_bits_order_fail_15 = mux(_GEN_246, (_GEN_533 | _GEN_452), (((_GEN_247 & searcher_is_older_1) & _GEN_534) | _GEN_452))
    ldq_1_bits_order_fail <= (_GEN_662 & mux(_GEN_242, _GEN_452, _ldq_1_bits_order_fail_15))
    ldq_1_bits_observed <= (_GEN_242 | ((~_GEN_437) & ldq_1_bits_observed))
    ldq_1_bits_st_dep_mask <= mux(_GEN_437, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_1_bits_st_dep_mask))
    ldq_1_bits_forward_std_val <= (_GEN_662 & (((~_GEN_387) & _GEN_623) | ((~_GEN_437) & ldq_1_bits_forward_std_val)))
    ldq_1_bits_forward_stq_idx <= mux(_GEN_624, ldq_1_bits_forward_stq_idx, wb_forward_stq_idx_0)
    ldq_2_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_639) & _GEN_440), ((~_GEN_655) & _GEN_440)))
    ldq_2_bits_uop_uopc <= mux(_GEN_439, io_core_dis_uops_0_bits_uopc, ldq_2_bits_uop_uopc)
    ldq_2_bits_uop_inst <= mux(_GEN_439, io_core_dis_uops_0_bits_inst, ldq_2_bits_uop_inst)
    ldq_2_bits_uop_debug_inst <= mux(_GEN_439, io_core_dis_uops_0_bits_debug_inst, ldq_2_bits_uop_debug_inst)
    ldq_2_bits_uop_is_rvc <= mux(_GEN_439, io_core_dis_uops_0_bits_is_rvc, ldq_2_bits_uop_is_rvc)
    ldq_2_bits_uop_debug_pc <= mux(_GEN_439, io_core_dis_uops_0_bits_debug_pc, ldq_2_bits_uop_debug_pc)
    ldq_2_bits_uop_iq_type <= mux(_GEN_439, io_core_dis_uops_0_bits_iq_type, ldq_2_bits_uop_iq_type)
    ldq_2_bits_uop_fu_code <= mux(_GEN_439, io_core_dis_uops_0_bits_fu_code, ldq_2_bits_uop_fu_code)
    ldq_2_bits_uop_ctrl_br_type <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_br_type, ldq_2_bits_uop_ctrl_br_type)
    ldq_2_bits_uop_ctrl_op1_sel <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_2_bits_uop_ctrl_op1_sel)
    ldq_2_bits_uop_ctrl_op2_sel <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_2_bits_uop_ctrl_op2_sel)
    ldq_2_bits_uop_ctrl_imm_sel <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_2_bits_uop_ctrl_imm_sel)
    ldq_2_bits_uop_ctrl_op_fcn <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_2_bits_uop_ctrl_op_fcn)
    ldq_2_bits_uop_ctrl_fcn_dw <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_2_bits_uop_ctrl_fcn_dw)
    ldq_2_bits_uop_ctrl_csr_cmd <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_2_bits_uop_ctrl_csr_cmd)
    ldq_2_bits_uop_ctrl_is_load <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_is_load, ldq_2_bits_uop_ctrl_is_load)
    ldq_2_bits_uop_ctrl_is_sta <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_2_bits_uop_ctrl_is_sta)
    ldq_2_bits_uop_ctrl_is_std <= mux(_GEN_439, io_core_dis_uops_0_bits_ctrl_is_std, ldq_2_bits_uop_ctrl_is_std)
    ldq_2_bits_uop_iw_state <= mux(_GEN_439, io_core_dis_uops_0_bits_iw_state, ldq_2_bits_uop_iw_state)
    ldq_2_bits_uop_iw_p1_poisoned <= mux(_GEN_439, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_2_bits_uop_iw_p1_poisoned)
    ldq_2_bits_uop_iw_p2_poisoned <= mux(_GEN_439, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_2_bits_uop_iw_p2_poisoned)
    ldq_2_bits_uop_is_br <= mux(_GEN_439, io_core_dis_uops_0_bits_is_br, ldq_2_bits_uop_is_br)
    ldq_2_bits_uop_is_jalr <= mux(_GEN_439, io_core_dis_uops_0_bits_is_jalr, ldq_2_bits_uop_is_jalr)
    ldq_2_bits_uop_is_jal <= mux(_GEN_439, io_core_dis_uops_0_bits_is_jal, ldq_2_bits_uop_is_jal)
    ldq_2_bits_uop_is_sfb <= mux(_GEN_439, io_core_dis_uops_0_bits_is_sfb, ldq_2_bits_uop_is_sfb)
    ldq_2_bits_uop_br_tag <= mux(_GEN_439, io_core_dis_uops_0_bits_br_tag, ldq_2_bits_uop_br_tag)
    ldq_2_bits_uop_ftq_idx <= mux(_GEN_439, io_core_dis_uops_0_bits_ftq_idx, ldq_2_bits_uop_ftq_idx)
    ldq_2_bits_uop_edge_inst <= mux(_GEN_439, io_core_dis_uops_0_bits_edge_inst, ldq_2_bits_uop_edge_inst)
    ldq_2_bits_uop_pc_lob <= mux(_GEN_439, io_core_dis_uops_0_bits_pc_lob, ldq_2_bits_uop_pc_lob)
    ldq_2_bits_uop_taken <= mux(_GEN_439, io_core_dis_uops_0_bits_taken, ldq_2_bits_uop_taken)
    ldq_2_bits_uop_imm_packed <= mux(_GEN_439, io_core_dis_uops_0_bits_imm_packed, ldq_2_bits_uop_imm_packed)
    ldq_2_bits_uop_csr_addr <= mux(_GEN_439, io_core_dis_uops_0_bits_csr_addr, ldq_2_bits_uop_csr_addr)
    ldq_2_bits_uop_rob_idx <= mux(_GEN_439, io_core_dis_uops_0_bits_rob_idx, ldq_2_bits_uop_rob_idx)
    ldq_2_bits_uop_ldq_idx <= mux(_GEN_439, io_core_dis_uops_0_bits_ldq_idx, ldq_2_bits_uop_ldq_idx)
    ldq_2_bits_uop_stq_idx <= mux(_GEN_439, io_core_dis_uops_0_bits_stq_idx, ldq_2_bits_uop_stq_idx)
    ldq_2_bits_uop_rxq_idx <= mux(_GEN_439, io_core_dis_uops_0_bits_rxq_idx, ldq_2_bits_uop_rxq_idx)
    ldq_2_bits_uop_prs1 <= mux(_GEN_439, io_core_dis_uops_0_bits_prs1, ldq_2_bits_uop_prs1)
    ldq_2_bits_uop_prs2 <= mux(_GEN_439, io_core_dis_uops_0_bits_prs2, ldq_2_bits_uop_prs2)
    ldq_2_bits_uop_prs3 <= mux(_GEN_439, io_core_dis_uops_0_bits_prs3, ldq_2_bits_uop_prs3)
    ldq_2_bits_uop_prs1_busy <= mux(_GEN_439, io_core_dis_uops_0_bits_prs1_busy, ldq_2_bits_uop_prs1_busy)
    ldq_2_bits_uop_prs2_busy <= mux(_GEN_439, io_core_dis_uops_0_bits_prs2_busy, ldq_2_bits_uop_prs2_busy)
    ldq_2_bits_uop_prs3_busy <= mux(_GEN_439, io_core_dis_uops_0_bits_prs3_busy, ldq_2_bits_uop_prs3_busy)
    ldq_2_bits_uop_stale_pdst <= mux(_GEN_439, io_core_dis_uops_0_bits_stale_pdst, ldq_2_bits_uop_stale_pdst)
    ldq_2_bits_uop_exc_cause <= mux(_GEN_439, io_core_dis_uops_0_bits_exc_cause, ldq_2_bits_uop_exc_cause)
    ldq_2_bits_uop_bypassable <= mux(_GEN_439, io_core_dis_uops_0_bits_bypassable, ldq_2_bits_uop_bypassable)
    ldq_2_bits_uop_mem_cmd <= mux(_GEN_439, io_core_dis_uops_0_bits_mem_cmd, ldq_2_bits_uop_mem_cmd)
    ldq_2_bits_uop_mem_size <= mux(_GEN_439, io_core_dis_uops_0_bits_mem_size, ldq_2_bits_uop_mem_size)
    ldq_2_bits_uop_mem_signed <= mux(_GEN_439, io_core_dis_uops_0_bits_mem_signed, ldq_2_bits_uop_mem_signed)
    ldq_2_bits_uop_is_fence <= mux(_GEN_439, io_core_dis_uops_0_bits_is_fence, ldq_2_bits_uop_is_fence)
    ldq_2_bits_uop_is_fencei <= mux(_GEN_439, io_core_dis_uops_0_bits_is_fencei, ldq_2_bits_uop_is_fencei)
    ldq_2_bits_uop_is_amo <= mux(_GEN_439, io_core_dis_uops_0_bits_is_amo, ldq_2_bits_uop_is_amo)
    ldq_2_bits_uop_uses_ldq <= mux(_GEN_439, io_core_dis_uops_0_bits_uses_ldq, ldq_2_bits_uop_uses_ldq)
    ldq_2_bits_uop_uses_stq <= mux(_GEN_439, io_core_dis_uops_0_bits_uses_stq, ldq_2_bits_uop_uses_stq)
    ldq_2_bits_uop_is_sys_pc2epc <= mux(_GEN_439, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_2_bits_uop_is_sys_pc2epc)
    ldq_2_bits_uop_is_unique <= mux(_GEN_439, io_core_dis_uops_0_bits_is_unique, ldq_2_bits_uop_is_unique)
    ldq_2_bits_uop_flush_on_commit <= mux(_GEN_439, io_core_dis_uops_0_bits_flush_on_commit, ldq_2_bits_uop_flush_on_commit)
    ldq_2_bits_uop_ldst_is_rs1 <= mux(_GEN_439, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_2_bits_uop_ldst_is_rs1)
    ldq_2_bits_uop_ldst <= mux(_GEN_439, io_core_dis_uops_0_bits_ldst, ldq_2_bits_uop_ldst)
    ldq_2_bits_uop_lrs1 <= mux(_GEN_439, io_core_dis_uops_0_bits_lrs1, ldq_2_bits_uop_lrs1)
    ldq_2_bits_uop_lrs2 <= mux(_GEN_439, io_core_dis_uops_0_bits_lrs2, ldq_2_bits_uop_lrs2)
    ldq_2_bits_uop_lrs3 <= mux(_GEN_439, io_core_dis_uops_0_bits_lrs3, ldq_2_bits_uop_lrs3)
    ldq_2_bits_uop_ldst_val <= mux(_GEN_439, io_core_dis_uops_0_bits_ldst_val, ldq_2_bits_uop_ldst_val)
    ldq_2_bits_uop_dst_rtype <= mux(_GEN_439, io_core_dis_uops_0_bits_dst_rtype, ldq_2_bits_uop_dst_rtype)
    ldq_2_bits_uop_lrs1_rtype <= mux(_GEN_439, io_core_dis_uops_0_bits_lrs1_rtype, ldq_2_bits_uop_lrs1_rtype)
    ldq_2_bits_uop_lrs2_rtype <= mux(_GEN_439, io_core_dis_uops_0_bits_lrs2_rtype, ldq_2_bits_uop_lrs2_rtype)
    ldq_2_bits_uop_frs3_en <= mux(_GEN_439, io_core_dis_uops_0_bits_frs3_en, ldq_2_bits_uop_frs3_en)
    ldq_2_bits_uop_fp_val <= mux(_GEN_439, io_core_dis_uops_0_bits_fp_val, ldq_2_bits_uop_fp_val)
    ldq_2_bits_uop_fp_single <= mux(_GEN_439, io_core_dis_uops_0_bits_fp_single, ldq_2_bits_uop_fp_single)
    ldq_2_bits_uop_xcpt_pf_if <= mux(_GEN_439, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_2_bits_uop_xcpt_pf_if)
    ldq_2_bits_uop_xcpt_ae_if <= mux(_GEN_439, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_2_bits_uop_xcpt_ae_if)
    ldq_2_bits_uop_xcpt_ma_if <= mux(_GEN_439, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_2_bits_uop_xcpt_ma_if)
    ldq_2_bits_uop_bp_debug_if <= mux(_GEN_439, io_core_dis_uops_0_bits_bp_debug_if, ldq_2_bits_uop_bp_debug_if)
    ldq_2_bits_uop_bp_xcpt_if <= mux(_GEN_439, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_2_bits_uop_bp_xcpt_if)
    ldq_2_bits_uop_debug_fsrc <= mux(_GEN_439, io_core_dis_uops_0_bits_debug_fsrc, ldq_2_bits_uop_debug_fsrc)
    ldq_2_bits_uop_debug_tsrc <= mux(_GEN_439, io_core_dis_uops_0_bits_debug_tsrc, ldq_2_bits_uop_debug_tsrc)
    ldq_2_bits_youngest_stq_idx <= mux(_GEN_439, stq_tail, ldq_2_bits_youngest_stq_idx)
    ldq_2_bits_uop_br_mask <= mux(ldq_2_valid, (ldq_2_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_439, io_core_dis_uops_0_bits_br_mask, ldq_2_bits_uop_br_mask))
    ldq_2_bits_uop_pdst <= mux(_GEN_487, _ldq_0_bits_uop_pdst_1, mux(_GEN_439, io_core_dis_uops_0_bits_pdst, ldq_2_bits_uop_pdst))
    ldq_2_bits_addr_bits <= mux(_GEN_487, _ldq_0_bits_addr_bits_3, ldq_2_bits_addr_bits)
    ldq_2_bits_addr_is_virtual <= mux(_GEN_487, exe_tlb_miss_0, ldq_2_bits_addr_is_virtual)
    ldq_2_bits_addr_is_uncacheable <= mux(_GEN_487, _ldq_bits_addr_is_uncacheable_T_1, ldq_2_bits_addr_is_uncacheable)
    _ldq_2_bits_uop_exception_16 = ((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & (mem_xcpt_uops_0_ldq_idx == lit(2, width: 3)))
    ldq_2_bits_uop_exception <= (_ldq_2_bits_uop_exception_16 | mux(_GEN_439, io_core_dis_uops_0_bits_exception, ldq_2_bits_uop_exception))
    ldq_2_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_639) & _GEN_488), ((~_GEN_655) & _GEN_488)))
    _ldq_2_bits_executed_17 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & _GEN_380)))
    _ldq_2_bits_executed_18 = mux(_GEN_368, mux(_GEN_618, ((~_GEN_235) & _GEN_612), ((~(_GEN_372 & _GEN_235)) & _GEN_612)), _GEN_612)
    ldq_2_bits_executed <= ((((~_GEN_694) & _GEN_663) & _ldq_2_bits_executed_17) & (_ldq_2_bits_executed_18 | ((~_GEN_439) & ldq_2_bits_executed)))
    _ldq_2_bits_succeeded_19 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & (io_dmem_resp_0_bits_uop_ldq_idx == lit(2, width: 3)))
    _ldq_2_bits_succeeded_20 = mux(_GEN_626, mux(_ldq_2_bits_succeeded_19, _ldq_bits_succeeded_T, ((~_GEN_439) & ldq_2_bits_succeeded)), _GEN_396)
    ldq_2_bits_succeeded <= (_GEN_663 & _ldq_2_bits_succeeded_20)
    _ldq_2_bits_order_fail_21 = mux(_GEN_257, (_GEN_535 | _GEN_453), (((_GEN_258 & searcher_is_older_2) & _GEN_536) | _GEN_453))
    ldq_2_bits_order_fail <= (_GEN_663 & mux(_GEN_253, _GEN_453, _ldq_2_bits_order_fail_21))
    ldq_2_bits_observed <= (_GEN_253 | ((~_GEN_439) & ldq_2_bits_observed))
    ldq_2_bits_st_dep_mask <= mux(_GEN_439, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_2_bits_st_dep_mask))
    ldq_2_bits_forward_std_val <= (_GEN_663 & (((~_GEN_387) & _GEN_625) | ((~_GEN_439) & ldq_2_bits_forward_std_val)))
    ldq_2_bits_forward_stq_idx <= mux(_GEN_626, ldq_2_bits_forward_stq_idx, wb_forward_stq_idx_0)
    ldq_3_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_640) & _GEN_442), ((~_GEN_656) & _GEN_442)))
    ldq_3_bits_uop_uopc <= mux(_GEN_441, io_core_dis_uops_0_bits_uopc, ldq_3_bits_uop_uopc)
    ldq_3_bits_uop_inst <= mux(_GEN_441, io_core_dis_uops_0_bits_inst, ldq_3_bits_uop_inst)
    ldq_3_bits_uop_debug_inst <= mux(_GEN_441, io_core_dis_uops_0_bits_debug_inst, ldq_3_bits_uop_debug_inst)
    ldq_3_bits_uop_is_rvc <= mux(_GEN_441, io_core_dis_uops_0_bits_is_rvc, ldq_3_bits_uop_is_rvc)
    ldq_3_bits_uop_debug_pc <= mux(_GEN_441, io_core_dis_uops_0_bits_debug_pc, ldq_3_bits_uop_debug_pc)
    ldq_3_bits_uop_iq_type <= mux(_GEN_441, io_core_dis_uops_0_bits_iq_type, ldq_3_bits_uop_iq_type)
    ldq_3_bits_uop_fu_code <= mux(_GEN_441, io_core_dis_uops_0_bits_fu_code, ldq_3_bits_uop_fu_code)
    ldq_3_bits_uop_ctrl_br_type <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_br_type, ldq_3_bits_uop_ctrl_br_type)
    ldq_3_bits_uop_ctrl_op1_sel <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_3_bits_uop_ctrl_op1_sel)
    ldq_3_bits_uop_ctrl_op2_sel <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_3_bits_uop_ctrl_op2_sel)
    ldq_3_bits_uop_ctrl_imm_sel <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_3_bits_uop_ctrl_imm_sel)
    ldq_3_bits_uop_ctrl_op_fcn <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_3_bits_uop_ctrl_op_fcn)
    ldq_3_bits_uop_ctrl_fcn_dw <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_3_bits_uop_ctrl_fcn_dw)
    ldq_3_bits_uop_ctrl_csr_cmd <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_3_bits_uop_ctrl_csr_cmd)
    ldq_3_bits_uop_ctrl_is_load <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_is_load, ldq_3_bits_uop_ctrl_is_load)
    ldq_3_bits_uop_ctrl_is_sta <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_3_bits_uop_ctrl_is_sta)
    ldq_3_bits_uop_ctrl_is_std <= mux(_GEN_441, io_core_dis_uops_0_bits_ctrl_is_std, ldq_3_bits_uop_ctrl_is_std)
    ldq_3_bits_uop_iw_state <= mux(_GEN_441, io_core_dis_uops_0_bits_iw_state, ldq_3_bits_uop_iw_state)
    ldq_3_bits_uop_iw_p1_poisoned <= mux(_GEN_441, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_3_bits_uop_iw_p1_poisoned)
    ldq_3_bits_uop_iw_p2_poisoned <= mux(_GEN_441, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_3_bits_uop_iw_p2_poisoned)
    ldq_3_bits_uop_is_br <= mux(_GEN_441, io_core_dis_uops_0_bits_is_br, ldq_3_bits_uop_is_br)
    ldq_3_bits_uop_is_jalr <= mux(_GEN_441, io_core_dis_uops_0_bits_is_jalr, ldq_3_bits_uop_is_jalr)
    ldq_3_bits_uop_is_jal <= mux(_GEN_441, io_core_dis_uops_0_bits_is_jal, ldq_3_bits_uop_is_jal)
    ldq_3_bits_uop_is_sfb <= mux(_GEN_441, io_core_dis_uops_0_bits_is_sfb, ldq_3_bits_uop_is_sfb)
    ldq_3_bits_uop_br_tag <= mux(_GEN_441, io_core_dis_uops_0_bits_br_tag, ldq_3_bits_uop_br_tag)
    ldq_3_bits_uop_ftq_idx <= mux(_GEN_441, io_core_dis_uops_0_bits_ftq_idx, ldq_3_bits_uop_ftq_idx)
    ldq_3_bits_uop_edge_inst <= mux(_GEN_441, io_core_dis_uops_0_bits_edge_inst, ldq_3_bits_uop_edge_inst)
    ldq_3_bits_uop_pc_lob <= mux(_GEN_441, io_core_dis_uops_0_bits_pc_lob, ldq_3_bits_uop_pc_lob)
    ldq_3_bits_uop_taken <= mux(_GEN_441, io_core_dis_uops_0_bits_taken, ldq_3_bits_uop_taken)
    ldq_3_bits_uop_imm_packed <= mux(_GEN_441, io_core_dis_uops_0_bits_imm_packed, ldq_3_bits_uop_imm_packed)
    ldq_3_bits_uop_csr_addr <= mux(_GEN_441, io_core_dis_uops_0_bits_csr_addr, ldq_3_bits_uop_csr_addr)
    ldq_3_bits_uop_rob_idx <= mux(_GEN_441, io_core_dis_uops_0_bits_rob_idx, ldq_3_bits_uop_rob_idx)
    ldq_3_bits_uop_ldq_idx <= mux(_GEN_441, io_core_dis_uops_0_bits_ldq_idx, ldq_3_bits_uop_ldq_idx)
    ldq_3_bits_uop_stq_idx <= mux(_GEN_441, io_core_dis_uops_0_bits_stq_idx, ldq_3_bits_uop_stq_idx)
    ldq_3_bits_uop_rxq_idx <= mux(_GEN_441, io_core_dis_uops_0_bits_rxq_idx, ldq_3_bits_uop_rxq_idx)
    ldq_3_bits_uop_prs1 <= mux(_GEN_441, io_core_dis_uops_0_bits_prs1, ldq_3_bits_uop_prs1)
    ldq_3_bits_uop_prs2 <= mux(_GEN_441, io_core_dis_uops_0_bits_prs2, ldq_3_bits_uop_prs2)
    ldq_3_bits_uop_prs3 <= mux(_GEN_441, io_core_dis_uops_0_bits_prs3, ldq_3_bits_uop_prs3)
    ldq_3_bits_uop_prs1_busy <= mux(_GEN_441, io_core_dis_uops_0_bits_prs1_busy, ldq_3_bits_uop_prs1_busy)
    ldq_3_bits_uop_prs2_busy <= mux(_GEN_441, io_core_dis_uops_0_bits_prs2_busy, ldq_3_bits_uop_prs2_busy)
    ldq_3_bits_uop_prs3_busy <= mux(_GEN_441, io_core_dis_uops_0_bits_prs3_busy, ldq_3_bits_uop_prs3_busy)
    ldq_3_bits_uop_stale_pdst <= mux(_GEN_441, io_core_dis_uops_0_bits_stale_pdst, ldq_3_bits_uop_stale_pdst)
    ldq_3_bits_uop_exc_cause <= mux(_GEN_441, io_core_dis_uops_0_bits_exc_cause, ldq_3_bits_uop_exc_cause)
    ldq_3_bits_uop_bypassable <= mux(_GEN_441, io_core_dis_uops_0_bits_bypassable, ldq_3_bits_uop_bypassable)
    ldq_3_bits_uop_mem_cmd <= mux(_GEN_441, io_core_dis_uops_0_bits_mem_cmd, ldq_3_bits_uop_mem_cmd)
    ldq_3_bits_uop_mem_size <= mux(_GEN_441, io_core_dis_uops_0_bits_mem_size, ldq_3_bits_uop_mem_size)
    ldq_3_bits_uop_mem_signed <= mux(_GEN_441, io_core_dis_uops_0_bits_mem_signed, ldq_3_bits_uop_mem_signed)
    ldq_3_bits_uop_is_fence <= mux(_GEN_441, io_core_dis_uops_0_bits_is_fence, ldq_3_bits_uop_is_fence)
    ldq_3_bits_uop_is_fencei <= mux(_GEN_441, io_core_dis_uops_0_bits_is_fencei, ldq_3_bits_uop_is_fencei)
    ldq_3_bits_uop_is_amo <= mux(_GEN_441, io_core_dis_uops_0_bits_is_amo, ldq_3_bits_uop_is_amo)
    ldq_3_bits_uop_uses_ldq <= mux(_GEN_441, io_core_dis_uops_0_bits_uses_ldq, ldq_3_bits_uop_uses_ldq)
    ldq_3_bits_uop_uses_stq <= mux(_GEN_441, io_core_dis_uops_0_bits_uses_stq, ldq_3_bits_uop_uses_stq)
    ldq_3_bits_uop_is_sys_pc2epc <= mux(_GEN_441, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_3_bits_uop_is_sys_pc2epc)
    ldq_3_bits_uop_is_unique <= mux(_GEN_441, io_core_dis_uops_0_bits_is_unique, ldq_3_bits_uop_is_unique)
    ldq_3_bits_uop_flush_on_commit <= mux(_GEN_441, io_core_dis_uops_0_bits_flush_on_commit, ldq_3_bits_uop_flush_on_commit)
    ldq_3_bits_uop_ldst_is_rs1 <= mux(_GEN_441, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_3_bits_uop_ldst_is_rs1)
    ldq_3_bits_uop_ldst <= mux(_GEN_441, io_core_dis_uops_0_bits_ldst, ldq_3_bits_uop_ldst)
    ldq_3_bits_uop_lrs1 <= mux(_GEN_441, io_core_dis_uops_0_bits_lrs1, ldq_3_bits_uop_lrs1)
    ldq_3_bits_uop_lrs2 <= mux(_GEN_441, io_core_dis_uops_0_bits_lrs2, ldq_3_bits_uop_lrs2)
    ldq_3_bits_uop_lrs3 <= mux(_GEN_441, io_core_dis_uops_0_bits_lrs3, ldq_3_bits_uop_lrs3)
    ldq_3_bits_uop_ldst_val <= mux(_GEN_441, io_core_dis_uops_0_bits_ldst_val, ldq_3_bits_uop_ldst_val)
    ldq_3_bits_uop_dst_rtype <= mux(_GEN_441, io_core_dis_uops_0_bits_dst_rtype, ldq_3_bits_uop_dst_rtype)
    ldq_3_bits_uop_lrs1_rtype <= mux(_GEN_441, io_core_dis_uops_0_bits_lrs1_rtype, ldq_3_bits_uop_lrs1_rtype)
    ldq_3_bits_uop_lrs2_rtype <= mux(_GEN_441, io_core_dis_uops_0_bits_lrs2_rtype, ldq_3_bits_uop_lrs2_rtype)
    ldq_3_bits_uop_frs3_en <= mux(_GEN_441, io_core_dis_uops_0_bits_frs3_en, ldq_3_bits_uop_frs3_en)
    ldq_3_bits_uop_fp_val <= mux(_GEN_441, io_core_dis_uops_0_bits_fp_val, ldq_3_bits_uop_fp_val)
    ldq_3_bits_uop_fp_single <= mux(_GEN_441, io_core_dis_uops_0_bits_fp_single, ldq_3_bits_uop_fp_single)
    ldq_3_bits_uop_xcpt_pf_if <= mux(_GEN_441, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_3_bits_uop_xcpt_pf_if)
    ldq_3_bits_uop_xcpt_ae_if <= mux(_GEN_441, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_3_bits_uop_xcpt_ae_if)
    ldq_3_bits_uop_xcpt_ma_if <= mux(_GEN_441, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_3_bits_uop_xcpt_ma_if)
    ldq_3_bits_uop_bp_debug_if <= mux(_GEN_441, io_core_dis_uops_0_bits_bp_debug_if, ldq_3_bits_uop_bp_debug_if)
    ldq_3_bits_uop_bp_xcpt_if <= mux(_GEN_441, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_3_bits_uop_bp_xcpt_if)
    ldq_3_bits_uop_debug_fsrc <= mux(_GEN_441, io_core_dis_uops_0_bits_debug_fsrc, ldq_3_bits_uop_debug_fsrc)
    ldq_3_bits_uop_debug_tsrc <= mux(_GEN_441, io_core_dis_uops_0_bits_debug_tsrc, ldq_3_bits_uop_debug_tsrc)
    ldq_3_bits_youngest_stq_idx <= mux(_GEN_441, stq_tail, ldq_3_bits_youngest_stq_idx)
    ldq_3_bits_uop_br_mask <= mux(ldq_3_valid, (ldq_3_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_441, io_core_dis_uops_0_bits_br_mask, ldq_3_bits_uop_br_mask))
    ldq_3_bits_uop_pdst <= mux(_GEN_489, _ldq_0_bits_uop_pdst_1, mux(_GEN_441, io_core_dis_uops_0_bits_pdst, ldq_3_bits_uop_pdst))
    ldq_3_bits_addr_bits <= mux(_GEN_489, _ldq_0_bits_addr_bits_3, ldq_3_bits_addr_bits)
    ldq_3_bits_addr_is_virtual <= mux(_GEN_489, exe_tlb_miss_0, ldq_3_bits_addr_is_virtual)
    ldq_3_bits_addr_is_uncacheable <= mux(_GEN_489, _ldq_bits_addr_is_uncacheable_T_1, ldq_3_bits_addr_is_uncacheable)
    _ldq_3_bits_uop_exception_22 = ((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & (mem_xcpt_uops_0_ldq_idx == lit(3, width: 3)))
    ldq_3_bits_uop_exception <= (_ldq_3_bits_uop_exception_22 | mux(_GEN_441, io_core_dis_uops_0_bits_exception, ldq_3_bits_uop_exception))
    ldq_3_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_640) & _GEN_490), ((~_GEN_656) & _GEN_490)))
    _ldq_3_bits_executed_23 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & _GEN_381)))
    _ldq_3_bits_executed_24 = mux(_GEN_368, mux(_GEN_618, ((~_GEN_236) & _GEN_613), ((~(_GEN_372 & _GEN_236)) & _GEN_613)), _GEN_613)
    ldq_3_bits_executed <= ((((~_GEN_694) & _GEN_664) & _ldq_3_bits_executed_23) & (_ldq_3_bits_executed_24 | ((~_GEN_441) & ldq_3_bits_executed)))
    _ldq_3_bits_succeeded_25 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & (io_dmem_resp_0_bits_uop_ldq_idx == lit(3, width: 3)))
    _ldq_3_bits_succeeded_26 = mux(_GEN_628, mux(_ldq_3_bits_succeeded_25, _ldq_bits_succeeded_T, ((~_GEN_441) & ldq_3_bits_succeeded)), _GEN_396)
    ldq_3_bits_succeeded <= (_GEN_664 & _ldq_3_bits_succeeded_26)
    _ldq_3_bits_order_fail_27 = mux(_GEN_268, (_GEN_537 | _GEN_454), (((_GEN_269 & searcher_is_older_3) & _GEN_538) | _GEN_454))
    ldq_3_bits_order_fail <= (_GEN_664 & mux(_GEN_264, _GEN_454, _ldq_3_bits_order_fail_27))
    ldq_3_bits_observed <= (_GEN_264 | ((~_GEN_441) & ldq_3_bits_observed))
    ldq_3_bits_st_dep_mask <= mux(_GEN_441, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_3_bits_st_dep_mask))
    ldq_3_bits_forward_std_val <= (_GEN_664 & (((~_GEN_387) & _GEN_627) | ((~_GEN_441) & ldq_3_bits_forward_std_val)))
    ldq_3_bits_forward_stq_idx <= mux(_GEN_628, ldq_3_bits_forward_stq_idx, wb_forward_stq_idx_0)
    ldq_4_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_641) & _GEN_444), ((~_GEN_657) & _GEN_444)))
    ldq_4_bits_uop_uopc <= mux(_GEN_443, io_core_dis_uops_0_bits_uopc, ldq_4_bits_uop_uopc)
    ldq_4_bits_uop_inst <= mux(_GEN_443, io_core_dis_uops_0_bits_inst, ldq_4_bits_uop_inst)
    ldq_4_bits_uop_debug_inst <= mux(_GEN_443, io_core_dis_uops_0_bits_debug_inst, ldq_4_bits_uop_debug_inst)
    ldq_4_bits_uop_is_rvc <= mux(_GEN_443, io_core_dis_uops_0_bits_is_rvc, ldq_4_bits_uop_is_rvc)
    ldq_4_bits_uop_debug_pc <= mux(_GEN_443, io_core_dis_uops_0_bits_debug_pc, ldq_4_bits_uop_debug_pc)
    ldq_4_bits_uop_iq_type <= mux(_GEN_443, io_core_dis_uops_0_bits_iq_type, ldq_4_bits_uop_iq_type)
    ldq_4_bits_uop_fu_code <= mux(_GEN_443, io_core_dis_uops_0_bits_fu_code, ldq_4_bits_uop_fu_code)
    ldq_4_bits_uop_ctrl_br_type <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_br_type, ldq_4_bits_uop_ctrl_br_type)
    ldq_4_bits_uop_ctrl_op1_sel <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_4_bits_uop_ctrl_op1_sel)
    ldq_4_bits_uop_ctrl_op2_sel <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_4_bits_uop_ctrl_op2_sel)
    ldq_4_bits_uop_ctrl_imm_sel <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_4_bits_uop_ctrl_imm_sel)
    ldq_4_bits_uop_ctrl_op_fcn <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_4_bits_uop_ctrl_op_fcn)
    ldq_4_bits_uop_ctrl_fcn_dw <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_4_bits_uop_ctrl_fcn_dw)
    ldq_4_bits_uop_ctrl_csr_cmd <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_4_bits_uop_ctrl_csr_cmd)
    ldq_4_bits_uop_ctrl_is_load <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_is_load, ldq_4_bits_uop_ctrl_is_load)
    ldq_4_bits_uop_ctrl_is_sta <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_4_bits_uop_ctrl_is_sta)
    ldq_4_bits_uop_ctrl_is_std <= mux(_GEN_443, io_core_dis_uops_0_bits_ctrl_is_std, ldq_4_bits_uop_ctrl_is_std)
    ldq_4_bits_uop_iw_state <= mux(_GEN_443, io_core_dis_uops_0_bits_iw_state, ldq_4_bits_uop_iw_state)
    ldq_4_bits_uop_iw_p1_poisoned <= mux(_GEN_443, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_4_bits_uop_iw_p1_poisoned)
    ldq_4_bits_uop_iw_p2_poisoned <= mux(_GEN_443, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_4_bits_uop_iw_p2_poisoned)
    ldq_4_bits_uop_is_br <= mux(_GEN_443, io_core_dis_uops_0_bits_is_br, ldq_4_bits_uop_is_br)
    ldq_4_bits_uop_is_jalr <= mux(_GEN_443, io_core_dis_uops_0_bits_is_jalr, ldq_4_bits_uop_is_jalr)
    ldq_4_bits_uop_is_jal <= mux(_GEN_443, io_core_dis_uops_0_bits_is_jal, ldq_4_bits_uop_is_jal)
    ldq_4_bits_uop_is_sfb <= mux(_GEN_443, io_core_dis_uops_0_bits_is_sfb, ldq_4_bits_uop_is_sfb)
    ldq_4_bits_uop_br_tag <= mux(_GEN_443, io_core_dis_uops_0_bits_br_tag, ldq_4_bits_uop_br_tag)
    ldq_4_bits_uop_ftq_idx <= mux(_GEN_443, io_core_dis_uops_0_bits_ftq_idx, ldq_4_bits_uop_ftq_idx)
    ldq_4_bits_uop_edge_inst <= mux(_GEN_443, io_core_dis_uops_0_bits_edge_inst, ldq_4_bits_uop_edge_inst)
    ldq_4_bits_uop_pc_lob <= mux(_GEN_443, io_core_dis_uops_0_bits_pc_lob, ldq_4_bits_uop_pc_lob)
    ldq_4_bits_uop_taken <= mux(_GEN_443, io_core_dis_uops_0_bits_taken, ldq_4_bits_uop_taken)
    ldq_4_bits_uop_imm_packed <= mux(_GEN_443, io_core_dis_uops_0_bits_imm_packed, ldq_4_bits_uop_imm_packed)
    ldq_4_bits_uop_csr_addr <= mux(_GEN_443, io_core_dis_uops_0_bits_csr_addr, ldq_4_bits_uop_csr_addr)
    ldq_4_bits_uop_rob_idx <= mux(_GEN_443, io_core_dis_uops_0_bits_rob_idx, ldq_4_bits_uop_rob_idx)
    ldq_4_bits_uop_ldq_idx <= mux(_GEN_443, io_core_dis_uops_0_bits_ldq_idx, ldq_4_bits_uop_ldq_idx)
    ldq_4_bits_uop_stq_idx <= mux(_GEN_443, io_core_dis_uops_0_bits_stq_idx, ldq_4_bits_uop_stq_idx)
    ldq_4_bits_uop_rxq_idx <= mux(_GEN_443, io_core_dis_uops_0_bits_rxq_idx, ldq_4_bits_uop_rxq_idx)
    ldq_4_bits_uop_prs1 <= mux(_GEN_443, io_core_dis_uops_0_bits_prs1, ldq_4_bits_uop_prs1)
    ldq_4_bits_uop_prs2 <= mux(_GEN_443, io_core_dis_uops_0_bits_prs2, ldq_4_bits_uop_prs2)
    ldq_4_bits_uop_prs3 <= mux(_GEN_443, io_core_dis_uops_0_bits_prs3, ldq_4_bits_uop_prs3)
    ldq_4_bits_uop_prs1_busy <= mux(_GEN_443, io_core_dis_uops_0_bits_prs1_busy, ldq_4_bits_uop_prs1_busy)
    ldq_4_bits_uop_prs2_busy <= mux(_GEN_443, io_core_dis_uops_0_bits_prs2_busy, ldq_4_bits_uop_prs2_busy)
    ldq_4_bits_uop_prs3_busy <= mux(_GEN_443, io_core_dis_uops_0_bits_prs3_busy, ldq_4_bits_uop_prs3_busy)
    ldq_4_bits_uop_stale_pdst <= mux(_GEN_443, io_core_dis_uops_0_bits_stale_pdst, ldq_4_bits_uop_stale_pdst)
    ldq_4_bits_uop_exc_cause <= mux(_GEN_443, io_core_dis_uops_0_bits_exc_cause, ldq_4_bits_uop_exc_cause)
    ldq_4_bits_uop_bypassable <= mux(_GEN_443, io_core_dis_uops_0_bits_bypassable, ldq_4_bits_uop_bypassable)
    ldq_4_bits_uop_mem_cmd <= mux(_GEN_443, io_core_dis_uops_0_bits_mem_cmd, ldq_4_bits_uop_mem_cmd)
    ldq_4_bits_uop_mem_size <= mux(_GEN_443, io_core_dis_uops_0_bits_mem_size, ldq_4_bits_uop_mem_size)
    ldq_4_bits_uop_mem_signed <= mux(_GEN_443, io_core_dis_uops_0_bits_mem_signed, ldq_4_bits_uop_mem_signed)
    ldq_4_bits_uop_is_fence <= mux(_GEN_443, io_core_dis_uops_0_bits_is_fence, ldq_4_bits_uop_is_fence)
    ldq_4_bits_uop_is_fencei <= mux(_GEN_443, io_core_dis_uops_0_bits_is_fencei, ldq_4_bits_uop_is_fencei)
    ldq_4_bits_uop_is_amo <= mux(_GEN_443, io_core_dis_uops_0_bits_is_amo, ldq_4_bits_uop_is_amo)
    ldq_4_bits_uop_uses_ldq <= mux(_GEN_443, io_core_dis_uops_0_bits_uses_ldq, ldq_4_bits_uop_uses_ldq)
    ldq_4_bits_uop_uses_stq <= mux(_GEN_443, io_core_dis_uops_0_bits_uses_stq, ldq_4_bits_uop_uses_stq)
    ldq_4_bits_uop_is_sys_pc2epc <= mux(_GEN_443, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_4_bits_uop_is_sys_pc2epc)
    ldq_4_bits_uop_is_unique <= mux(_GEN_443, io_core_dis_uops_0_bits_is_unique, ldq_4_bits_uop_is_unique)
    ldq_4_bits_uop_flush_on_commit <= mux(_GEN_443, io_core_dis_uops_0_bits_flush_on_commit, ldq_4_bits_uop_flush_on_commit)
    ldq_4_bits_uop_ldst_is_rs1 <= mux(_GEN_443, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_4_bits_uop_ldst_is_rs1)
    ldq_4_bits_uop_ldst <= mux(_GEN_443, io_core_dis_uops_0_bits_ldst, ldq_4_bits_uop_ldst)
    ldq_4_bits_uop_lrs1 <= mux(_GEN_443, io_core_dis_uops_0_bits_lrs1, ldq_4_bits_uop_lrs1)
    ldq_4_bits_uop_lrs2 <= mux(_GEN_443, io_core_dis_uops_0_bits_lrs2, ldq_4_bits_uop_lrs2)
    ldq_4_bits_uop_lrs3 <= mux(_GEN_443, io_core_dis_uops_0_bits_lrs3, ldq_4_bits_uop_lrs3)
    ldq_4_bits_uop_ldst_val <= mux(_GEN_443, io_core_dis_uops_0_bits_ldst_val, ldq_4_bits_uop_ldst_val)
    ldq_4_bits_uop_dst_rtype <= mux(_GEN_443, io_core_dis_uops_0_bits_dst_rtype, ldq_4_bits_uop_dst_rtype)
    ldq_4_bits_uop_lrs1_rtype <= mux(_GEN_443, io_core_dis_uops_0_bits_lrs1_rtype, ldq_4_bits_uop_lrs1_rtype)
    ldq_4_bits_uop_lrs2_rtype <= mux(_GEN_443, io_core_dis_uops_0_bits_lrs2_rtype, ldq_4_bits_uop_lrs2_rtype)
    ldq_4_bits_uop_frs3_en <= mux(_GEN_443, io_core_dis_uops_0_bits_frs3_en, ldq_4_bits_uop_frs3_en)
    ldq_4_bits_uop_fp_val <= mux(_GEN_443, io_core_dis_uops_0_bits_fp_val, ldq_4_bits_uop_fp_val)
    ldq_4_bits_uop_fp_single <= mux(_GEN_443, io_core_dis_uops_0_bits_fp_single, ldq_4_bits_uop_fp_single)
    ldq_4_bits_uop_xcpt_pf_if <= mux(_GEN_443, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_4_bits_uop_xcpt_pf_if)
    ldq_4_bits_uop_xcpt_ae_if <= mux(_GEN_443, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_4_bits_uop_xcpt_ae_if)
    ldq_4_bits_uop_xcpt_ma_if <= mux(_GEN_443, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_4_bits_uop_xcpt_ma_if)
    ldq_4_bits_uop_bp_debug_if <= mux(_GEN_443, io_core_dis_uops_0_bits_bp_debug_if, ldq_4_bits_uop_bp_debug_if)
    ldq_4_bits_uop_bp_xcpt_if <= mux(_GEN_443, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_4_bits_uop_bp_xcpt_if)
    ldq_4_bits_uop_debug_fsrc <= mux(_GEN_443, io_core_dis_uops_0_bits_debug_fsrc, ldq_4_bits_uop_debug_fsrc)
    ldq_4_bits_uop_debug_tsrc <= mux(_GEN_443, io_core_dis_uops_0_bits_debug_tsrc, ldq_4_bits_uop_debug_tsrc)
    ldq_4_bits_youngest_stq_idx <= mux(_GEN_443, stq_tail, ldq_4_bits_youngest_stq_idx)
    ldq_4_bits_uop_br_mask <= mux(ldq_4_valid, (ldq_4_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_443, io_core_dis_uops_0_bits_br_mask, ldq_4_bits_uop_br_mask))
    ldq_4_bits_uop_pdst <= mux(_GEN_491, _ldq_0_bits_uop_pdst_1, mux(_GEN_443, io_core_dis_uops_0_bits_pdst, ldq_4_bits_uop_pdst))
    ldq_4_bits_addr_bits <= mux(_GEN_491, _ldq_0_bits_addr_bits_3, ldq_4_bits_addr_bits)
    ldq_4_bits_addr_is_virtual <= mux(_GEN_491, exe_tlb_miss_0, ldq_4_bits_addr_is_virtual)
    ldq_4_bits_addr_is_uncacheable <= mux(_GEN_491, _ldq_bits_addr_is_uncacheable_T_1, ldq_4_bits_addr_is_uncacheable)
    _ldq_4_bits_uop_exception_28 = ((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & (mem_xcpt_uops_0_ldq_idx == lit(4, width: 3)))
    ldq_4_bits_uop_exception <= (_ldq_4_bits_uop_exception_28 | mux(_GEN_443, io_core_dis_uops_0_bits_exception, ldq_4_bits_uop_exception))
    ldq_4_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_641) & _GEN_492), ((~_GEN_657) & _GEN_492)))
    _ldq_4_bits_executed_29 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & _GEN_382)))
    _ldq_4_bits_executed_30 = mux(_GEN_368, mux(_GEN_618, ((~_GEN_237) & _GEN_614), ((~(_GEN_372 & _GEN_237)) & _GEN_614)), _GEN_614)
    ldq_4_bits_executed <= ((((~_GEN_694) & _GEN_665) & _ldq_4_bits_executed_29) & (_ldq_4_bits_executed_30 | ((~_GEN_443) & ldq_4_bits_executed)))
    _ldq_4_bits_succeeded_31 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & (io_dmem_resp_0_bits_uop_ldq_idx == lit(4, width: 3)))
    _ldq_4_bits_succeeded_32 = mux(_GEN_630, mux(_ldq_4_bits_succeeded_31, _ldq_bits_succeeded_T, ((~_GEN_443) & ldq_4_bits_succeeded)), _GEN_396)
    ldq_4_bits_succeeded <= (_GEN_665 & _ldq_4_bits_succeeded_32)
    _ldq_4_bits_order_fail_33 = mux(_GEN_279, (_GEN_539 | _GEN_455), (((_GEN_280 & searcher_is_older_4) & _GEN_540) | _GEN_455))
    ldq_4_bits_order_fail <= (_GEN_665 & mux(_GEN_275, _GEN_455, _ldq_4_bits_order_fail_33))
    ldq_4_bits_observed <= (_GEN_275 | ((~_GEN_443) & ldq_4_bits_observed))
    ldq_4_bits_st_dep_mask <= mux(_GEN_443, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_4_bits_st_dep_mask))
    ldq_4_bits_forward_std_val <= (_GEN_665 & (((~_GEN_387) & _GEN_629) | ((~_GEN_443) & ldq_4_bits_forward_std_val)))
    ldq_4_bits_forward_stq_idx <= mux(_GEN_630, ldq_4_bits_forward_stq_idx, wb_forward_stq_idx_0)
    ldq_5_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_642) & _GEN_446), ((~_GEN_658) & _GEN_446)))
    ldq_5_bits_uop_uopc <= mux(_GEN_445, io_core_dis_uops_0_bits_uopc, ldq_5_bits_uop_uopc)
    ldq_5_bits_uop_inst <= mux(_GEN_445, io_core_dis_uops_0_bits_inst, ldq_5_bits_uop_inst)
    ldq_5_bits_uop_debug_inst <= mux(_GEN_445, io_core_dis_uops_0_bits_debug_inst, ldq_5_bits_uop_debug_inst)
    ldq_5_bits_uop_is_rvc <= mux(_GEN_445, io_core_dis_uops_0_bits_is_rvc, ldq_5_bits_uop_is_rvc)
    ldq_5_bits_uop_debug_pc <= mux(_GEN_445, io_core_dis_uops_0_bits_debug_pc, ldq_5_bits_uop_debug_pc)
    ldq_5_bits_uop_iq_type <= mux(_GEN_445, io_core_dis_uops_0_bits_iq_type, ldq_5_bits_uop_iq_type)
    ldq_5_bits_uop_fu_code <= mux(_GEN_445, io_core_dis_uops_0_bits_fu_code, ldq_5_bits_uop_fu_code)
    ldq_5_bits_uop_ctrl_br_type <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_br_type, ldq_5_bits_uop_ctrl_br_type)
    ldq_5_bits_uop_ctrl_op1_sel <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_5_bits_uop_ctrl_op1_sel)
    ldq_5_bits_uop_ctrl_op2_sel <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_5_bits_uop_ctrl_op2_sel)
    ldq_5_bits_uop_ctrl_imm_sel <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_5_bits_uop_ctrl_imm_sel)
    ldq_5_bits_uop_ctrl_op_fcn <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_5_bits_uop_ctrl_op_fcn)
    ldq_5_bits_uop_ctrl_fcn_dw <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_5_bits_uop_ctrl_fcn_dw)
    ldq_5_bits_uop_ctrl_csr_cmd <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_5_bits_uop_ctrl_csr_cmd)
    ldq_5_bits_uop_ctrl_is_load <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_is_load, ldq_5_bits_uop_ctrl_is_load)
    ldq_5_bits_uop_ctrl_is_sta <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_5_bits_uop_ctrl_is_sta)
    ldq_5_bits_uop_ctrl_is_std <= mux(_GEN_445, io_core_dis_uops_0_bits_ctrl_is_std, ldq_5_bits_uop_ctrl_is_std)
    ldq_5_bits_uop_iw_state <= mux(_GEN_445, io_core_dis_uops_0_bits_iw_state, ldq_5_bits_uop_iw_state)
    ldq_5_bits_uop_iw_p1_poisoned <= mux(_GEN_445, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_5_bits_uop_iw_p1_poisoned)
    ldq_5_bits_uop_iw_p2_poisoned <= mux(_GEN_445, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_5_bits_uop_iw_p2_poisoned)
    ldq_5_bits_uop_is_br <= mux(_GEN_445, io_core_dis_uops_0_bits_is_br, ldq_5_bits_uop_is_br)
    ldq_5_bits_uop_is_jalr <= mux(_GEN_445, io_core_dis_uops_0_bits_is_jalr, ldq_5_bits_uop_is_jalr)
    ldq_5_bits_uop_is_jal <= mux(_GEN_445, io_core_dis_uops_0_bits_is_jal, ldq_5_bits_uop_is_jal)
    ldq_5_bits_uop_is_sfb <= mux(_GEN_445, io_core_dis_uops_0_bits_is_sfb, ldq_5_bits_uop_is_sfb)
    ldq_5_bits_uop_br_tag <= mux(_GEN_445, io_core_dis_uops_0_bits_br_tag, ldq_5_bits_uop_br_tag)
    ldq_5_bits_uop_ftq_idx <= mux(_GEN_445, io_core_dis_uops_0_bits_ftq_idx, ldq_5_bits_uop_ftq_idx)
    ldq_5_bits_uop_edge_inst <= mux(_GEN_445, io_core_dis_uops_0_bits_edge_inst, ldq_5_bits_uop_edge_inst)
    ldq_5_bits_uop_pc_lob <= mux(_GEN_445, io_core_dis_uops_0_bits_pc_lob, ldq_5_bits_uop_pc_lob)
    ldq_5_bits_uop_taken <= mux(_GEN_445, io_core_dis_uops_0_bits_taken, ldq_5_bits_uop_taken)
    ldq_5_bits_uop_imm_packed <= mux(_GEN_445, io_core_dis_uops_0_bits_imm_packed, ldq_5_bits_uop_imm_packed)
    ldq_5_bits_uop_csr_addr <= mux(_GEN_445, io_core_dis_uops_0_bits_csr_addr, ldq_5_bits_uop_csr_addr)
    ldq_5_bits_uop_rob_idx <= mux(_GEN_445, io_core_dis_uops_0_bits_rob_idx, ldq_5_bits_uop_rob_idx)
    ldq_5_bits_uop_ldq_idx <= mux(_GEN_445, io_core_dis_uops_0_bits_ldq_idx, ldq_5_bits_uop_ldq_idx)
    ldq_5_bits_uop_stq_idx <= mux(_GEN_445, io_core_dis_uops_0_bits_stq_idx, ldq_5_bits_uop_stq_idx)
    ldq_5_bits_uop_rxq_idx <= mux(_GEN_445, io_core_dis_uops_0_bits_rxq_idx, ldq_5_bits_uop_rxq_idx)
    ldq_5_bits_uop_prs1 <= mux(_GEN_445, io_core_dis_uops_0_bits_prs1, ldq_5_bits_uop_prs1)
    ldq_5_bits_uop_prs2 <= mux(_GEN_445, io_core_dis_uops_0_bits_prs2, ldq_5_bits_uop_prs2)
    ldq_5_bits_uop_prs3 <= mux(_GEN_445, io_core_dis_uops_0_bits_prs3, ldq_5_bits_uop_prs3)
    ldq_5_bits_uop_prs1_busy <= mux(_GEN_445, io_core_dis_uops_0_bits_prs1_busy, ldq_5_bits_uop_prs1_busy)
    ldq_5_bits_uop_prs2_busy <= mux(_GEN_445, io_core_dis_uops_0_bits_prs2_busy, ldq_5_bits_uop_prs2_busy)
    ldq_5_bits_uop_prs3_busy <= mux(_GEN_445, io_core_dis_uops_0_bits_prs3_busy, ldq_5_bits_uop_prs3_busy)
    ldq_5_bits_uop_stale_pdst <= mux(_GEN_445, io_core_dis_uops_0_bits_stale_pdst, ldq_5_bits_uop_stale_pdst)
    ldq_5_bits_uop_exc_cause <= mux(_GEN_445, io_core_dis_uops_0_bits_exc_cause, ldq_5_bits_uop_exc_cause)
    ldq_5_bits_uop_bypassable <= mux(_GEN_445, io_core_dis_uops_0_bits_bypassable, ldq_5_bits_uop_bypassable)
    ldq_5_bits_uop_mem_cmd <= mux(_GEN_445, io_core_dis_uops_0_bits_mem_cmd, ldq_5_bits_uop_mem_cmd)
    ldq_5_bits_uop_mem_size <= mux(_GEN_445, io_core_dis_uops_0_bits_mem_size, ldq_5_bits_uop_mem_size)
    ldq_5_bits_uop_mem_signed <= mux(_GEN_445, io_core_dis_uops_0_bits_mem_signed, ldq_5_bits_uop_mem_signed)
    ldq_5_bits_uop_is_fence <= mux(_GEN_445, io_core_dis_uops_0_bits_is_fence, ldq_5_bits_uop_is_fence)
    ldq_5_bits_uop_is_fencei <= mux(_GEN_445, io_core_dis_uops_0_bits_is_fencei, ldq_5_bits_uop_is_fencei)
    ldq_5_bits_uop_is_amo <= mux(_GEN_445, io_core_dis_uops_0_bits_is_amo, ldq_5_bits_uop_is_amo)
    ldq_5_bits_uop_uses_ldq <= mux(_GEN_445, io_core_dis_uops_0_bits_uses_ldq, ldq_5_bits_uop_uses_ldq)
    ldq_5_bits_uop_uses_stq <= mux(_GEN_445, io_core_dis_uops_0_bits_uses_stq, ldq_5_bits_uop_uses_stq)
    ldq_5_bits_uop_is_sys_pc2epc <= mux(_GEN_445, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_5_bits_uop_is_sys_pc2epc)
    ldq_5_bits_uop_is_unique <= mux(_GEN_445, io_core_dis_uops_0_bits_is_unique, ldq_5_bits_uop_is_unique)
    ldq_5_bits_uop_flush_on_commit <= mux(_GEN_445, io_core_dis_uops_0_bits_flush_on_commit, ldq_5_bits_uop_flush_on_commit)
    ldq_5_bits_uop_ldst_is_rs1 <= mux(_GEN_445, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_5_bits_uop_ldst_is_rs1)
    ldq_5_bits_uop_ldst <= mux(_GEN_445, io_core_dis_uops_0_bits_ldst, ldq_5_bits_uop_ldst)
    ldq_5_bits_uop_lrs1 <= mux(_GEN_445, io_core_dis_uops_0_bits_lrs1, ldq_5_bits_uop_lrs1)
    ldq_5_bits_uop_lrs2 <= mux(_GEN_445, io_core_dis_uops_0_bits_lrs2, ldq_5_bits_uop_lrs2)
    ldq_5_bits_uop_lrs3 <= mux(_GEN_445, io_core_dis_uops_0_bits_lrs3, ldq_5_bits_uop_lrs3)
    ldq_5_bits_uop_ldst_val <= mux(_GEN_445, io_core_dis_uops_0_bits_ldst_val, ldq_5_bits_uop_ldst_val)
    ldq_5_bits_uop_dst_rtype <= mux(_GEN_445, io_core_dis_uops_0_bits_dst_rtype, ldq_5_bits_uop_dst_rtype)
    ldq_5_bits_uop_lrs1_rtype <= mux(_GEN_445, io_core_dis_uops_0_bits_lrs1_rtype, ldq_5_bits_uop_lrs1_rtype)
    ldq_5_bits_uop_lrs2_rtype <= mux(_GEN_445, io_core_dis_uops_0_bits_lrs2_rtype, ldq_5_bits_uop_lrs2_rtype)
    ldq_5_bits_uop_frs3_en <= mux(_GEN_445, io_core_dis_uops_0_bits_frs3_en, ldq_5_bits_uop_frs3_en)
    ldq_5_bits_uop_fp_val <= mux(_GEN_445, io_core_dis_uops_0_bits_fp_val, ldq_5_bits_uop_fp_val)
    ldq_5_bits_uop_fp_single <= mux(_GEN_445, io_core_dis_uops_0_bits_fp_single, ldq_5_bits_uop_fp_single)
    ldq_5_bits_uop_xcpt_pf_if <= mux(_GEN_445, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_5_bits_uop_xcpt_pf_if)
    ldq_5_bits_uop_xcpt_ae_if <= mux(_GEN_445, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_5_bits_uop_xcpt_ae_if)
    ldq_5_bits_uop_xcpt_ma_if <= mux(_GEN_445, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_5_bits_uop_xcpt_ma_if)
    ldq_5_bits_uop_bp_debug_if <= mux(_GEN_445, io_core_dis_uops_0_bits_bp_debug_if, ldq_5_bits_uop_bp_debug_if)
    ldq_5_bits_uop_bp_xcpt_if <= mux(_GEN_445, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_5_bits_uop_bp_xcpt_if)
    ldq_5_bits_uop_debug_fsrc <= mux(_GEN_445, io_core_dis_uops_0_bits_debug_fsrc, ldq_5_bits_uop_debug_fsrc)
    ldq_5_bits_uop_debug_tsrc <= mux(_GEN_445, io_core_dis_uops_0_bits_debug_tsrc, ldq_5_bits_uop_debug_tsrc)
    ldq_5_bits_youngest_stq_idx <= mux(_GEN_445, stq_tail, ldq_5_bits_youngest_stq_idx)
    ldq_5_bits_uop_br_mask <= mux(ldq_5_valid, (ldq_5_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_445, io_core_dis_uops_0_bits_br_mask, ldq_5_bits_uop_br_mask))
    ldq_5_bits_uop_pdst <= mux(_GEN_493, _ldq_0_bits_uop_pdst_1, mux(_GEN_445, io_core_dis_uops_0_bits_pdst, ldq_5_bits_uop_pdst))
    ldq_5_bits_addr_bits <= mux(_GEN_493, _ldq_0_bits_addr_bits_3, ldq_5_bits_addr_bits)
    ldq_5_bits_addr_is_virtual <= mux(_GEN_493, exe_tlb_miss_0, ldq_5_bits_addr_is_virtual)
    ldq_5_bits_addr_is_uncacheable <= mux(_GEN_493, _ldq_bits_addr_is_uncacheable_T_1, ldq_5_bits_addr_is_uncacheable)
    _ldq_5_bits_uop_exception_34 = ((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & (mem_xcpt_uops_0_ldq_idx == lit(5, width: 3)))
    ldq_5_bits_uop_exception <= (_ldq_5_bits_uop_exception_34 | mux(_GEN_445, io_core_dis_uops_0_bits_exception, ldq_5_bits_uop_exception))
    ldq_5_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_642) & _GEN_494), ((~_GEN_658) & _GEN_494)))
    _ldq_5_bits_executed_35 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & _GEN_383)))
    _ldq_5_bits_executed_36 = mux(_GEN_368, mux(_GEN_618, ((~_GEN_238) & _GEN_615), ((~(_GEN_372 & _GEN_238)) & _GEN_615)), _GEN_615)
    ldq_5_bits_executed <= ((((~_GEN_694) & _GEN_666) & _ldq_5_bits_executed_35) & (_ldq_5_bits_executed_36 | ((~_GEN_445) & ldq_5_bits_executed)))
    _ldq_5_bits_succeeded_37 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & (io_dmem_resp_0_bits_uop_ldq_idx == lit(5, width: 3)))
    _ldq_5_bits_succeeded_38 = mux(_GEN_632, mux(_ldq_5_bits_succeeded_37, _ldq_bits_succeeded_T, ((~_GEN_445) & ldq_5_bits_succeeded)), _GEN_396)
    ldq_5_bits_succeeded <= (_GEN_666 & _ldq_5_bits_succeeded_38)
    _ldq_5_bits_order_fail_39 = mux(_GEN_290, (_GEN_541 | _GEN_456), (((_GEN_291 & searcher_is_older_5) & _GEN_542) | _GEN_456))
    ldq_5_bits_order_fail <= (_GEN_666 & mux(_GEN_286, _GEN_456, _ldq_5_bits_order_fail_39))
    ldq_5_bits_observed <= (_GEN_286 | ((~_GEN_445) & ldq_5_bits_observed))
    ldq_5_bits_st_dep_mask <= mux(_GEN_445, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_5_bits_st_dep_mask))
    ldq_5_bits_forward_std_val <= (_GEN_666 & (((~_GEN_387) & _GEN_631) | ((~_GEN_445) & ldq_5_bits_forward_std_val)))
    ldq_5_bits_forward_stq_idx <= mux(_GEN_632, ldq_5_bits_forward_stq_idx, wb_forward_stq_idx_0)
    ldq_6_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_643) & _GEN_448), ((~_GEN_659) & _GEN_448)))
    ldq_6_bits_uop_uopc <= mux(_GEN_447, io_core_dis_uops_0_bits_uopc, ldq_6_bits_uop_uopc)
    ldq_6_bits_uop_inst <= mux(_GEN_447, io_core_dis_uops_0_bits_inst, ldq_6_bits_uop_inst)
    ldq_6_bits_uop_debug_inst <= mux(_GEN_447, io_core_dis_uops_0_bits_debug_inst, ldq_6_bits_uop_debug_inst)
    ldq_6_bits_uop_is_rvc <= mux(_GEN_447, io_core_dis_uops_0_bits_is_rvc, ldq_6_bits_uop_is_rvc)
    ldq_6_bits_uop_debug_pc <= mux(_GEN_447, io_core_dis_uops_0_bits_debug_pc, ldq_6_bits_uop_debug_pc)
    ldq_6_bits_uop_iq_type <= mux(_GEN_447, io_core_dis_uops_0_bits_iq_type, ldq_6_bits_uop_iq_type)
    ldq_6_bits_uop_fu_code <= mux(_GEN_447, io_core_dis_uops_0_bits_fu_code, ldq_6_bits_uop_fu_code)
    ldq_6_bits_uop_ctrl_br_type <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_br_type, ldq_6_bits_uop_ctrl_br_type)
    ldq_6_bits_uop_ctrl_op1_sel <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_6_bits_uop_ctrl_op1_sel)
    ldq_6_bits_uop_ctrl_op2_sel <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_6_bits_uop_ctrl_op2_sel)
    ldq_6_bits_uop_ctrl_imm_sel <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_6_bits_uop_ctrl_imm_sel)
    ldq_6_bits_uop_ctrl_op_fcn <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_6_bits_uop_ctrl_op_fcn)
    ldq_6_bits_uop_ctrl_fcn_dw <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_6_bits_uop_ctrl_fcn_dw)
    ldq_6_bits_uop_ctrl_csr_cmd <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_6_bits_uop_ctrl_csr_cmd)
    ldq_6_bits_uop_ctrl_is_load <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_is_load, ldq_6_bits_uop_ctrl_is_load)
    ldq_6_bits_uop_ctrl_is_sta <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_6_bits_uop_ctrl_is_sta)
    ldq_6_bits_uop_ctrl_is_std <= mux(_GEN_447, io_core_dis_uops_0_bits_ctrl_is_std, ldq_6_bits_uop_ctrl_is_std)
    ldq_6_bits_uop_iw_state <= mux(_GEN_447, io_core_dis_uops_0_bits_iw_state, ldq_6_bits_uop_iw_state)
    ldq_6_bits_uop_iw_p1_poisoned <= mux(_GEN_447, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_6_bits_uop_iw_p1_poisoned)
    ldq_6_bits_uop_iw_p2_poisoned <= mux(_GEN_447, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_6_bits_uop_iw_p2_poisoned)
    ldq_6_bits_uop_is_br <= mux(_GEN_447, io_core_dis_uops_0_bits_is_br, ldq_6_bits_uop_is_br)
    ldq_6_bits_uop_is_jalr <= mux(_GEN_447, io_core_dis_uops_0_bits_is_jalr, ldq_6_bits_uop_is_jalr)
    ldq_6_bits_uop_is_jal <= mux(_GEN_447, io_core_dis_uops_0_bits_is_jal, ldq_6_bits_uop_is_jal)
    ldq_6_bits_uop_is_sfb <= mux(_GEN_447, io_core_dis_uops_0_bits_is_sfb, ldq_6_bits_uop_is_sfb)
    ldq_6_bits_uop_br_tag <= mux(_GEN_447, io_core_dis_uops_0_bits_br_tag, ldq_6_bits_uop_br_tag)
    ldq_6_bits_uop_ftq_idx <= mux(_GEN_447, io_core_dis_uops_0_bits_ftq_idx, ldq_6_bits_uop_ftq_idx)
    ldq_6_bits_uop_edge_inst <= mux(_GEN_447, io_core_dis_uops_0_bits_edge_inst, ldq_6_bits_uop_edge_inst)
    ldq_6_bits_uop_pc_lob <= mux(_GEN_447, io_core_dis_uops_0_bits_pc_lob, ldq_6_bits_uop_pc_lob)
    ldq_6_bits_uop_taken <= mux(_GEN_447, io_core_dis_uops_0_bits_taken, ldq_6_bits_uop_taken)
    ldq_6_bits_uop_imm_packed <= mux(_GEN_447, io_core_dis_uops_0_bits_imm_packed, ldq_6_bits_uop_imm_packed)
    ldq_6_bits_uop_csr_addr <= mux(_GEN_447, io_core_dis_uops_0_bits_csr_addr, ldq_6_bits_uop_csr_addr)
    ldq_6_bits_uop_rob_idx <= mux(_GEN_447, io_core_dis_uops_0_bits_rob_idx, ldq_6_bits_uop_rob_idx)
    ldq_6_bits_uop_ldq_idx <= mux(_GEN_447, io_core_dis_uops_0_bits_ldq_idx, ldq_6_bits_uop_ldq_idx)
    ldq_6_bits_uop_stq_idx <= mux(_GEN_447, io_core_dis_uops_0_bits_stq_idx, ldq_6_bits_uop_stq_idx)
    ldq_6_bits_uop_rxq_idx <= mux(_GEN_447, io_core_dis_uops_0_bits_rxq_idx, ldq_6_bits_uop_rxq_idx)
    ldq_6_bits_uop_prs1 <= mux(_GEN_447, io_core_dis_uops_0_bits_prs1, ldq_6_bits_uop_prs1)
    ldq_6_bits_uop_prs2 <= mux(_GEN_447, io_core_dis_uops_0_bits_prs2, ldq_6_bits_uop_prs2)
    ldq_6_bits_uop_prs3 <= mux(_GEN_447, io_core_dis_uops_0_bits_prs3, ldq_6_bits_uop_prs3)
    ldq_6_bits_uop_prs1_busy <= mux(_GEN_447, io_core_dis_uops_0_bits_prs1_busy, ldq_6_bits_uop_prs1_busy)
    ldq_6_bits_uop_prs2_busy <= mux(_GEN_447, io_core_dis_uops_0_bits_prs2_busy, ldq_6_bits_uop_prs2_busy)
    ldq_6_bits_uop_prs3_busy <= mux(_GEN_447, io_core_dis_uops_0_bits_prs3_busy, ldq_6_bits_uop_prs3_busy)
    ldq_6_bits_uop_stale_pdst <= mux(_GEN_447, io_core_dis_uops_0_bits_stale_pdst, ldq_6_bits_uop_stale_pdst)
    ldq_6_bits_uop_exc_cause <= mux(_GEN_447, io_core_dis_uops_0_bits_exc_cause, ldq_6_bits_uop_exc_cause)
    ldq_6_bits_uop_bypassable <= mux(_GEN_447, io_core_dis_uops_0_bits_bypassable, ldq_6_bits_uop_bypassable)
    ldq_6_bits_uop_mem_cmd <= mux(_GEN_447, io_core_dis_uops_0_bits_mem_cmd, ldq_6_bits_uop_mem_cmd)
    ldq_6_bits_uop_mem_size <= mux(_GEN_447, io_core_dis_uops_0_bits_mem_size, ldq_6_bits_uop_mem_size)
    ldq_6_bits_uop_mem_signed <= mux(_GEN_447, io_core_dis_uops_0_bits_mem_signed, ldq_6_bits_uop_mem_signed)
    ldq_6_bits_uop_is_fence <= mux(_GEN_447, io_core_dis_uops_0_bits_is_fence, ldq_6_bits_uop_is_fence)
    ldq_6_bits_uop_is_fencei <= mux(_GEN_447, io_core_dis_uops_0_bits_is_fencei, ldq_6_bits_uop_is_fencei)
    ldq_6_bits_uop_is_amo <= mux(_GEN_447, io_core_dis_uops_0_bits_is_amo, ldq_6_bits_uop_is_amo)
    ldq_6_bits_uop_uses_ldq <= mux(_GEN_447, io_core_dis_uops_0_bits_uses_ldq, ldq_6_bits_uop_uses_ldq)
    ldq_6_bits_uop_uses_stq <= mux(_GEN_447, io_core_dis_uops_0_bits_uses_stq, ldq_6_bits_uop_uses_stq)
    ldq_6_bits_uop_is_sys_pc2epc <= mux(_GEN_447, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_6_bits_uop_is_sys_pc2epc)
    ldq_6_bits_uop_is_unique <= mux(_GEN_447, io_core_dis_uops_0_bits_is_unique, ldq_6_bits_uop_is_unique)
    ldq_6_bits_uop_flush_on_commit <= mux(_GEN_447, io_core_dis_uops_0_bits_flush_on_commit, ldq_6_bits_uop_flush_on_commit)
    ldq_6_bits_uop_ldst_is_rs1 <= mux(_GEN_447, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_6_bits_uop_ldst_is_rs1)
    ldq_6_bits_uop_ldst <= mux(_GEN_447, io_core_dis_uops_0_bits_ldst, ldq_6_bits_uop_ldst)
    ldq_6_bits_uop_lrs1 <= mux(_GEN_447, io_core_dis_uops_0_bits_lrs1, ldq_6_bits_uop_lrs1)
    ldq_6_bits_uop_lrs2 <= mux(_GEN_447, io_core_dis_uops_0_bits_lrs2, ldq_6_bits_uop_lrs2)
    ldq_6_bits_uop_lrs3 <= mux(_GEN_447, io_core_dis_uops_0_bits_lrs3, ldq_6_bits_uop_lrs3)
    ldq_6_bits_uop_ldst_val <= mux(_GEN_447, io_core_dis_uops_0_bits_ldst_val, ldq_6_bits_uop_ldst_val)
    ldq_6_bits_uop_dst_rtype <= mux(_GEN_447, io_core_dis_uops_0_bits_dst_rtype, ldq_6_bits_uop_dst_rtype)
    ldq_6_bits_uop_lrs1_rtype <= mux(_GEN_447, io_core_dis_uops_0_bits_lrs1_rtype, ldq_6_bits_uop_lrs1_rtype)
    ldq_6_bits_uop_lrs2_rtype <= mux(_GEN_447, io_core_dis_uops_0_bits_lrs2_rtype, ldq_6_bits_uop_lrs2_rtype)
    ldq_6_bits_uop_frs3_en <= mux(_GEN_447, io_core_dis_uops_0_bits_frs3_en, ldq_6_bits_uop_frs3_en)
    ldq_6_bits_uop_fp_val <= mux(_GEN_447, io_core_dis_uops_0_bits_fp_val, ldq_6_bits_uop_fp_val)
    ldq_6_bits_uop_fp_single <= mux(_GEN_447, io_core_dis_uops_0_bits_fp_single, ldq_6_bits_uop_fp_single)
    ldq_6_bits_uop_xcpt_pf_if <= mux(_GEN_447, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_6_bits_uop_xcpt_pf_if)
    ldq_6_bits_uop_xcpt_ae_if <= mux(_GEN_447, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_6_bits_uop_xcpt_ae_if)
    ldq_6_bits_uop_xcpt_ma_if <= mux(_GEN_447, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_6_bits_uop_xcpt_ma_if)
    ldq_6_bits_uop_bp_debug_if <= mux(_GEN_447, io_core_dis_uops_0_bits_bp_debug_if, ldq_6_bits_uop_bp_debug_if)
    ldq_6_bits_uop_bp_xcpt_if <= mux(_GEN_447, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_6_bits_uop_bp_xcpt_if)
    ldq_6_bits_uop_debug_fsrc <= mux(_GEN_447, io_core_dis_uops_0_bits_debug_fsrc, ldq_6_bits_uop_debug_fsrc)
    ldq_6_bits_uop_debug_tsrc <= mux(_GEN_447, io_core_dis_uops_0_bits_debug_tsrc, ldq_6_bits_uop_debug_tsrc)
    ldq_6_bits_youngest_stq_idx <= mux(_GEN_447, stq_tail, ldq_6_bits_youngest_stq_idx)
    ldq_6_bits_uop_br_mask <= mux(ldq_6_valid, (ldq_6_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_447, io_core_dis_uops_0_bits_br_mask, ldq_6_bits_uop_br_mask))
    ldq_6_bits_uop_pdst <= mux(_GEN_495, _ldq_0_bits_uop_pdst_1, mux(_GEN_447, io_core_dis_uops_0_bits_pdst, ldq_6_bits_uop_pdst))
    ldq_6_bits_addr_bits <= mux(_GEN_495, _ldq_0_bits_addr_bits_3, ldq_6_bits_addr_bits)
    ldq_6_bits_addr_is_virtual <= mux(_GEN_495, exe_tlb_miss_0, ldq_6_bits_addr_is_virtual)
    ldq_6_bits_addr_is_uncacheable <= mux(_GEN_495, _ldq_bits_addr_is_uncacheable_T_1, ldq_6_bits_addr_is_uncacheable)
    _ldq_6_bits_uop_exception_40 = ((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & (mem_xcpt_uops_0_ldq_idx == lit(6, width: 3)))
    ldq_6_bits_uop_exception <= (_ldq_6_bits_uop_exception_40 | mux(_GEN_447, io_core_dis_uops_0_bits_exception, ldq_6_bits_uop_exception))
    ldq_6_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_643) & _GEN_496), ((~_GEN_659) & _GEN_496)))
    _ldq_6_bits_executed_41 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & _GEN_384)))
    _ldq_6_bits_executed_42 = mux(_GEN_368, mux(_GEN_618, ((~_GEN_239) & _GEN_616), ((~(_GEN_372 & _GEN_239)) & _GEN_616)), _GEN_616)
    ldq_6_bits_executed <= ((((~_GEN_694) & _GEN_667) & _ldq_6_bits_executed_41) & (_ldq_6_bits_executed_42 | ((~_GEN_447) & ldq_6_bits_executed)))
    _ldq_6_bits_succeeded_43 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & (io_dmem_resp_0_bits_uop_ldq_idx == lit(6, width: 3)))
    _ldq_6_bits_succeeded_44 = mux(_GEN_634, mux(_ldq_6_bits_succeeded_43, _ldq_bits_succeeded_T, ((~_GEN_447) & ldq_6_bits_succeeded)), _GEN_396)
    ldq_6_bits_succeeded <= (_GEN_667 & _ldq_6_bits_succeeded_44)
    _ldq_6_bits_order_fail_45 = mux(_GEN_301, (_GEN_543 | _GEN_457), (((_GEN_302 & searcher_is_older_6) & _GEN_544) | _GEN_457))
    ldq_6_bits_order_fail <= (_GEN_667 & mux(_GEN_297, _GEN_457, _ldq_6_bits_order_fail_45))
    ldq_6_bits_observed <= (_GEN_297 | ((~_GEN_447) & ldq_6_bits_observed))
    ldq_6_bits_st_dep_mask <= mux(_GEN_447, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_6_bits_st_dep_mask))
    ldq_6_bits_forward_std_val <= (_GEN_667 & (((~_GEN_387) & _GEN_633) | ((~_GEN_447) & ldq_6_bits_forward_std_val)))
    ldq_6_bits_forward_stq_idx <= mux(_GEN_634, ldq_6_bits_forward_stq_idx, wb_forward_stq_idx_0)
    ldq_7_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_644) & _GEN_450), ((~_GEN_660) & _GEN_450)))
    ldq_7_bits_uop_uopc <= mux(_GEN_449, io_core_dis_uops_0_bits_uopc, ldq_7_bits_uop_uopc)
    ldq_7_bits_uop_inst <= mux(_GEN_449, io_core_dis_uops_0_bits_inst, ldq_7_bits_uop_inst)
    ldq_7_bits_uop_debug_inst <= mux(_GEN_449, io_core_dis_uops_0_bits_debug_inst, ldq_7_bits_uop_debug_inst)
    ldq_7_bits_uop_is_rvc <= mux(_GEN_449, io_core_dis_uops_0_bits_is_rvc, ldq_7_bits_uop_is_rvc)
    ldq_7_bits_uop_debug_pc <= mux(_GEN_449, io_core_dis_uops_0_bits_debug_pc, ldq_7_bits_uop_debug_pc)
    ldq_7_bits_uop_iq_type <= mux(_GEN_449, io_core_dis_uops_0_bits_iq_type, ldq_7_bits_uop_iq_type)
    ldq_7_bits_uop_fu_code <= mux(_GEN_449, io_core_dis_uops_0_bits_fu_code, ldq_7_bits_uop_fu_code)
    ldq_7_bits_uop_ctrl_br_type <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_br_type, ldq_7_bits_uop_ctrl_br_type)
    ldq_7_bits_uop_ctrl_op1_sel <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_op1_sel, ldq_7_bits_uop_ctrl_op1_sel)
    ldq_7_bits_uop_ctrl_op2_sel <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_op2_sel, ldq_7_bits_uop_ctrl_op2_sel)
    ldq_7_bits_uop_ctrl_imm_sel <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_imm_sel, ldq_7_bits_uop_ctrl_imm_sel)
    ldq_7_bits_uop_ctrl_op_fcn <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_op_fcn, ldq_7_bits_uop_ctrl_op_fcn)
    ldq_7_bits_uop_ctrl_fcn_dw <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_fcn_dw, ldq_7_bits_uop_ctrl_fcn_dw)
    ldq_7_bits_uop_ctrl_csr_cmd <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_csr_cmd, ldq_7_bits_uop_ctrl_csr_cmd)
    ldq_7_bits_uop_ctrl_is_load <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_is_load, ldq_7_bits_uop_ctrl_is_load)
    ldq_7_bits_uop_ctrl_is_sta <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_is_sta, ldq_7_bits_uop_ctrl_is_sta)
    ldq_7_bits_uop_ctrl_is_std <= mux(_GEN_449, io_core_dis_uops_0_bits_ctrl_is_std, ldq_7_bits_uop_ctrl_is_std)
    ldq_7_bits_uop_iw_state <= mux(_GEN_449, io_core_dis_uops_0_bits_iw_state, ldq_7_bits_uop_iw_state)
    ldq_7_bits_uop_iw_p1_poisoned <= mux(_GEN_449, io_core_dis_uops_0_bits_iw_p1_poisoned, ldq_7_bits_uop_iw_p1_poisoned)
    ldq_7_bits_uop_iw_p2_poisoned <= mux(_GEN_449, io_core_dis_uops_0_bits_iw_p2_poisoned, ldq_7_bits_uop_iw_p2_poisoned)
    ldq_7_bits_uop_is_br <= mux(_GEN_449, io_core_dis_uops_0_bits_is_br, ldq_7_bits_uop_is_br)
    ldq_7_bits_uop_is_jalr <= mux(_GEN_449, io_core_dis_uops_0_bits_is_jalr, ldq_7_bits_uop_is_jalr)
    ldq_7_bits_uop_is_jal <= mux(_GEN_449, io_core_dis_uops_0_bits_is_jal, ldq_7_bits_uop_is_jal)
    ldq_7_bits_uop_is_sfb <= mux(_GEN_449, io_core_dis_uops_0_bits_is_sfb, ldq_7_bits_uop_is_sfb)
    ldq_7_bits_uop_br_tag <= mux(_GEN_449, io_core_dis_uops_0_bits_br_tag, ldq_7_bits_uop_br_tag)
    ldq_7_bits_uop_ftq_idx <= mux(_GEN_449, io_core_dis_uops_0_bits_ftq_idx, ldq_7_bits_uop_ftq_idx)
    ldq_7_bits_uop_edge_inst <= mux(_GEN_449, io_core_dis_uops_0_bits_edge_inst, ldq_7_bits_uop_edge_inst)
    ldq_7_bits_uop_pc_lob <= mux(_GEN_449, io_core_dis_uops_0_bits_pc_lob, ldq_7_bits_uop_pc_lob)
    ldq_7_bits_uop_taken <= mux(_GEN_449, io_core_dis_uops_0_bits_taken, ldq_7_bits_uop_taken)
    ldq_7_bits_uop_imm_packed <= mux(_GEN_449, io_core_dis_uops_0_bits_imm_packed, ldq_7_bits_uop_imm_packed)
    ldq_7_bits_uop_csr_addr <= mux(_GEN_449, io_core_dis_uops_0_bits_csr_addr, ldq_7_bits_uop_csr_addr)
    ldq_7_bits_uop_rob_idx <= mux(_GEN_449, io_core_dis_uops_0_bits_rob_idx, ldq_7_bits_uop_rob_idx)
    ldq_7_bits_uop_ldq_idx <= mux(_GEN_449, io_core_dis_uops_0_bits_ldq_idx, ldq_7_bits_uop_ldq_idx)
    ldq_7_bits_uop_stq_idx <= mux(_GEN_449, io_core_dis_uops_0_bits_stq_idx, ldq_7_bits_uop_stq_idx)
    ldq_7_bits_uop_rxq_idx <= mux(_GEN_449, io_core_dis_uops_0_bits_rxq_idx, ldq_7_bits_uop_rxq_idx)
    ldq_7_bits_uop_prs1 <= mux(_GEN_449, io_core_dis_uops_0_bits_prs1, ldq_7_bits_uop_prs1)
    ldq_7_bits_uop_prs2 <= mux(_GEN_449, io_core_dis_uops_0_bits_prs2, ldq_7_bits_uop_prs2)
    ldq_7_bits_uop_prs3 <= mux(_GEN_449, io_core_dis_uops_0_bits_prs3, ldq_7_bits_uop_prs3)
    ldq_7_bits_uop_prs1_busy <= mux(_GEN_449, io_core_dis_uops_0_bits_prs1_busy, ldq_7_bits_uop_prs1_busy)
    ldq_7_bits_uop_prs2_busy <= mux(_GEN_449, io_core_dis_uops_0_bits_prs2_busy, ldq_7_bits_uop_prs2_busy)
    ldq_7_bits_uop_prs3_busy <= mux(_GEN_449, io_core_dis_uops_0_bits_prs3_busy, ldq_7_bits_uop_prs3_busy)
    ldq_7_bits_uop_stale_pdst <= mux(_GEN_449, io_core_dis_uops_0_bits_stale_pdst, ldq_7_bits_uop_stale_pdst)
    ldq_7_bits_uop_exc_cause <= mux(_GEN_449, io_core_dis_uops_0_bits_exc_cause, ldq_7_bits_uop_exc_cause)
    ldq_7_bits_uop_bypassable <= mux(_GEN_449, io_core_dis_uops_0_bits_bypassable, ldq_7_bits_uop_bypassable)
    ldq_7_bits_uop_mem_cmd <= mux(_GEN_449, io_core_dis_uops_0_bits_mem_cmd, ldq_7_bits_uop_mem_cmd)
    ldq_7_bits_uop_mem_size <= mux(_GEN_449, io_core_dis_uops_0_bits_mem_size, ldq_7_bits_uop_mem_size)
    ldq_7_bits_uop_mem_signed <= mux(_GEN_449, io_core_dis_uops_0_bits_mem_signed, ldq_7_bits_uop_mem_signed)
    ldq_7_bits_uop_is_fence <= mux(_GEN_449, io_core_dis_uops_0_bits_is_fence, ldq_7_bits_uop_is_fence)
    ldq_7_bits_uop_is_fencei <= mux(_GEN_449, io_core_dis_uops_0_bits_is_fencei, ldq_7_bits_uop_is_fencei)
    ldq_7_bits_uop_is_amo <= mux(_GEN_449, io_core_dis_uops_0_bits_is_amo, ldq_7_bits_uop_is_amo)
    ldq_7_bits_uop_uses_ldq <= mux(_GEN_449, io_core_dis_uops_0_bits_uses_ldq, ldq_7_bits_uop_uses_ldq)
    ldq_7_bits_uop_uses_stq <= mux(_GEN_449, io_core_dis_uops_0_bits_uses_stq, ldq_7_bits_uop_uses_stq)
    ldq_7_bits_uop_is_sys_pc2epc <= mux(_GEN_449, io_core_dis_uops_0_bits_is_sys_pc2epc, ldq_7_bits_uop_is_sys_pc2epc)
    ldq_7_bits_uop_is_unique <= mux(_GEN_449, io_core_dis_uops_0_bits_is_unique, ldq_7_bits_uop_is_unique)
    ldq_7_bits_uop_flush_on_commit <= mux(_GEN_449, io_core_dis_uops_0_bits_flush_on_commit, ldq_7_bits_uop_flush_on_commit)
    ldq_7_bits_uop_ldst_is_rs1 <= mux(_GEN_449, io_core_dis_uops_0_bits_ldst_is_rs1, ldq_7_bits_uop_ldst_is_rs1)
    ldq_7_bits_uop_ldst <= mux(_GEN_449, io_core_dis_uops_0_bits_ldst, ldq_7_bits_uop_ldst)
    ldq_7_bits_uop_lrs1 <= mux(_GEN_449, io_core_dis_uops_0_bits_lrs1, ldq_7_bits_uop_lrs1)
    ldq_7_bits_uop_lrs2 <= mux(_GEN_449, io_core_dis_uops_0_bits_lrs2, ldq_7_bits_uop_lrs2)
    ldq_7_bits_uop_lrs3 <= mux(_GEN_449, io_core_dis_uops_0_bits_lrs3, ldq_7_bits_uop_lrs3)
    ldq_7_bits_uop_ldst_val <= mux(_GEN_449, io_core_dis_uops_0_bits_ldst_val, ldq_7_bits_uop_ldst_val)
    ldq_7_bits_uop_dst_rtype <= mux(_GEN_449, io_core_dis_uops_0_bits_dst_rtype, ldq_7_bits_uop_dst_rtype)
    ldq_7_bits_uop_lrs1_rtype <= mux(_GEN_449, io_core_dis_uops_0_bits_lrs1_rtype, ldq_7_bits_uop_lrs1_rtype)
    ldq_7_bits_uop_lrs2_rtype <= mux(_GEN_449, io_core_dis_uops_0_bits_lrs2_rtype, ldq_7_bits_uop_lrs2_rtype)
    ldq_7_bits_uop_frs3_en <= mux(_GEN_449, io_core_dis_uops_0_bits_frs3_en, ldq_7_bits_uop_frs3_en)
    ldq_7_bits_uop_fp_val <= mux(_GEN_449, io_core_dis_uops_0_bits_fp_val, ldq_7_bits_uop_fp_val)
    ldq_7_bits_uop_fp_single <= mux(_GEN_449, io_core_dis_uops_0_bits_fp_single, ldq_7_bits_uop_fp_single)
    ldq_7_bits_uop_xcpt_pf_if <= mux(_GEN_449, io_core_dis_uops_0_bits_xcpt_pf_if, ldq_7_bits_uop_xcpt_pf_if)
    ldq_7_bits_uop_xcpt_ae_if <= mux(_GEN_449, io_core_dis_uops_0_bits_xcpt_ae_if, ldq_7_bits_uop_xcpt_ae_if)
    ldq_7_bits_uop_xcpt_ma_if <= mux(_GEN_449, io_core_dis_uops_0_bits_xcpt_ma_if, ldq_7_bits_uop_xcpt_ma_if)
    ldq_7_bits_uop_bp_debug_if <= mux(_GEN_449, io_core_dis_uops_0_bits_bp_debug_if, ldq_7_bits_uop_bp_debug_if)
    ldq_7_bits_uop_bp_xcpt_if <= mux(_GEN_449, io_core_dis_uops_0_bits_bp_xcpt_if, ldq_7_bits_uop_bp_xcpt_if)
    ldq_7_bits_uop_debug_fsrc <= mux(_GEN_449, io_core_dis_uops_0_bits_debug_fsrc, ldq_7_bits_uop_debug_fsrc)
    ldq_7_bits_uop_debug_tsrc <= mux(_GEN_449, io_core_dis_uops_0_bits_debug_tsrc, ldq_7_bits_uop_debug_tsrc)
    ldq_7_bits_youngest_stq_idx <= mux(_GEN_449, stq_tail, ldq_7_bits_youngest_stq_idx)
    ldq_7_bits_uop_br_mask <= mux(ldq_7_valid, (ldq_7_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_449, io_core_dis_uops_0_bits_br_mask, ldq_7_bits_uop_br_mask))
    ldq_7_bits_uop_pdst <= mux(_GEN_497, _ldq_0_bits_uop_pdst_1, mux(_GEN_449, io_core_dis_uops_0_bits_pdst, ldq_7_bits_uop_pdst))
    ldq_7_bits_addr_bits <= mux(_GEN_497, _ldq_0_bits_addr_bits_3, ldq_7_bits_addr_bits)
    ldq_7_bits_addr_is_virtual <= mux(_GEN_497, exe_tlb_miss_0, ldq_7_bits_addr_is_virtual)
    ldq_7_bits_addr_is_uncacheable <= mux(_GEN_497, _ldq_bits_addr_is_uncacheable_T_1, ldq_7_bits_addr_is_uncacheable)
    ldq_7_bits_uop_exception <= (((mem_xcpt_valids_0 & mem_xcpt_uops_0_uses_ldq) & reduce_and(mem_xcpt_uops_0_ldq_idx)) | mux(_GEN_449, io_core_dis_uops_0_bits_exception, ldq_7_bits_uop_exception))
    ldq_7_bits_addr_valid <= ((~_GEN_694) & mux(_GEN_653, ((~_GEN_644) & _GEN_498), ((~_GEN_660) & _GEN_498)))
    _ldq_7_bits_executed_46 = (((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | (~(io_dmem_nack_0_bits_uop_uses_ldq & reduce_and(io_dmem_nack_0_bits_uop_ldq_idx))))
    _ldq_7_bits_executed_47 = mux(_GEN_618, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_617), ((~(_GEN_372 & reduce_and(lcam_ldq_idx_0))) & _GEN_617))
    ldq_7_bits_executed <= ((((~_GEN_694) & _GEN_668) & _ldq_7_bits_executed_46) & (mux(_GEN_368, _ldq_7_bits_executed_47, _GEN_617) | ((~_GEN_449) & ldq_7_bits_executed)))
    _ldq_7_bits_succeeded_48 = ((io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq) & reduce_and(io_dmem_resp_0_bits_uop_ldq_idx))
    _ldq_7_bits_succeeded_49 = mux(_GEN_636, mux(_ldq_7_bits_succeeded_48, _ldq_bits_succeeded_T, ((~_GEN_449) & ldq_7_bits_succeeded)), _GEN_396)
    ldq_7_bits_succeeded <= (_GEN_668 & _ldq_7_bits_succeeded_49)
    _ldq_7_bits_order_fail_50 = mux(_GEN_312, (_GEN_546 | _GEN_458), (((_GEN_313 & searcher_is_older_7) & _GEN_547) | _GEN_458))
    ldq_7_bits_order_fail <= (_GEN_668 & mux(_GEN_308, _GEN_458, _ldq_7_bits_order_fail_50))
    ldq_7_bits_observed <= (_GEN_308 | ((~_GEN_449) & ldq_7_bits_observed))
    ldq_7_bits_st_dep_mask <= mux(_GEN_449, next_live_store_mask, ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & ldq_7_bits_st_dep_mask))
    ldq_7_bits_forward_std_val <= (_GEN_668 & (((~_GEN_387) & _GEN_635) | ((~_GEN_449) & ldq_7_bits_forward_std_val)))
    ldq_7_bits_forward_stq_idx <= mux(_GEN_636, ldq_7_bits_forward_stq_idx, wb_forward_stq_idx_0)
    stq_0_valid <= ((~_GEN_697) & mux(clear_store, ((~_GEN_670) & _GEN_460), ((~_GEN_402) & _GEN_460)))
    stq_0_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_475, stq_0_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_0_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_475, stq_0_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_0_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_475, stq_0_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_0_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_475, stq_0_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_0_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_475, stq_0_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_0_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_475, stq_0_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_0_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_475, stq_0_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_0_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_0_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_475, stq_0_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_0_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_475, stq_0_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_0_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_475, stq_0_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_0_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_475, stq_0_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_0_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_0_bits_uop_br_mask_51 = mux(stq_0_valid, (stq_0_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_475, stq_0_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_0_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_0_bits_uop_br_mask_51)
    stq_0_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_475, stq_0_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_0_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_475, stq_0_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_0_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_0_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_475, stq_0_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_0_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_475, stq_0_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_0_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_475, stq_0_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_0_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_475, stq_0_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_0_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_475, stq_0_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_0_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_0_bits_uop_pdst_52 = mux(will_fire_load_retry_0_will_fire, _GEN_139, mux(will_fire_sta_retry_0_will_fire, _GEN_187, lit(0, width: 6)))
    _stq_0_bits_uop_pdst_53 = mux(_GEN_499, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_475, stq_0_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_0_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_0_bits_uop_pdst_53)
    stq_0_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_0_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_0_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_0_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_0_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_475, stq_0_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_0_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_475, stq_0_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_0_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_0_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_0_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_0_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_0_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_475, stq_0_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_0_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_475, stq_0_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_0_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_0_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_0_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_0_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_475, stq_0_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_1_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_476, stq_1_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_1_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_476, stq_1_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_1_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_476, stq_1_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_1_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_476, stq_1_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_1_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_476, stq_1_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_1_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_476, stq_1_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_1_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_476, stq_1_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_1_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_1_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_476, stq_1_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_1_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_476, stq_1_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_1_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_476, stq_1_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_1_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_476, stq_1_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_1_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_1_bits_uop_br_mask_54 = mux(stq_1_valid, (stq_1_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_476, stq_1_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_1_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_1_bits_uop_br_mask_54)
    stq_1_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_476, stq_1_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_1_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_476, stq_1_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_1_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_1_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_476, stq_1_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_1_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_476, stq_1_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_1_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_476, stq_1_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_1_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_476, stq_1_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_1_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_476, stq_1_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_1_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_1_bits_uop_pdst_55 = mux(_GEN_501, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_476, stq_1_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_1_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_1_bits_uop_pdst_55)
    stq_1_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_1_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_1_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_1_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_1_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_476, stq_1_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_1_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_476, stq_1_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_1_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_1_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_1_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_1_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_1_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_476, stq_1_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_1_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_476, stq_1_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_1_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_1_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_1_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_1_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_476, stq_1_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_2_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_477, stq_2_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_2_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_477, stq_2_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_2_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_477, stq_2_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_2_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_477, stq_2_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_2_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_477, stq_2_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_2_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_477, stq_2_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_2_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_477, stq_2_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_2_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_2_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_477, stq_2_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_2_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_477, stq_2_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_2_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_477, stq_2_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_2_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_477, stq_2_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_2_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_2_bits_uop_br_mask_56 = mux(stq_2_valid, (stq_2_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_477, stq_2_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_2_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_2_bits_uop_br_mask_56)
    stq_2_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_477, stq_2_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_2_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_477, stq_2_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_2_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_2_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_477, stq_2_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_2_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_477, stq_2_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_2_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_477, stq_2_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_2_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_477, stq_2_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_2_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_477, stq_2_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_2_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_2_bits_uop_pdst_57 = mux(_GEN_503, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_477, stq_2_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_2_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_2_bits_uop_pdst_57)
    stq_2_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_2_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_2_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_2_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_2_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_477, stq_2_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_2_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_477, stq_2_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_2_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_2_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_2_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_2_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_2_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_477, stq_2_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_2_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_477, stq_2_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_2_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_2_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_2_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_2_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_477, stq_2_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_3_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_478, stq_3_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_3_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_478, stq_3_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_3_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_478, stq_3_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_3_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_478, stq_3_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_3_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_478, stq_3_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_3_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_478, stq_3_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_3_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_478, stq_3_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_3_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_3_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_478, stq_3_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_3_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_478, stq_3_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_3_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_478, stq_3_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_3_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_478, stq_3_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_3_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_3_bits_uop_br_mask_58 = mux(stq_3_valid, (stq_3_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_478, stq_3_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_3_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_3_bits_uop_br_mask_58)
    stq_3_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_478, stq_3_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_3_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_478, stq_3_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_3_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_3_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_478, stq_3_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_3_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_478, stq_3_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_3_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_478, stq_3_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_3_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_478, stq_3_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_3_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_478, stq_3_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_3_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_3_bits_uop_pdst_59 = mux(_GEN_505, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_478, stq_3_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_3_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_3_bits_uop_pdst_59)
    stq_3_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_3_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_3_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_3_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_3_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_478, stq_3_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_3_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_478, stq_3_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_3_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_3_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_3_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_3_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_3_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_478, stq_3_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_3_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_478, stq_3_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_3_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_3_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_3_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_3_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_478, stq_3_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_4_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_479, stq_4_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_4_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_479, stq_4_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_4_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_479, stq_4_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_4_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_479, stq_4_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_4_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_479, stq_4_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_4_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_479, stq_4_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_4_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_479, stq_4_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_4_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_4_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_479, stq_4_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_4_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_479, stq_4_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_4_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_479, stq_4_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_4_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_479, stq_4_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_4_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_4_bits_uop_br_mask_60 = mux(stq_4_valid, (stq_4_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_479, stq_4_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_4_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_4_bits_uop_br_mask_60)
    stq_4_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_479, stq_4_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_4_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_479, stq_4_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_4_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_4_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_479, stq_4_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_4_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_479, stq_4_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_4_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_479, stq_4_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_4_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_479, stq_4_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_4_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_479, stq_4_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_4_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_4_bits_uop_pdst_61 = mux(_GEN_507, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_479, stq_4_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_4_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_4_bits_uop_pdst_61)
    stq_4_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_4_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_4_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_4_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_4_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_479, stq_4_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_4_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_479, stq_4_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_4_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_4_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_4_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_4_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_4_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_479, stq_4_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_4_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_479, stq_4_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_4_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_4_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_4_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_4_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_479, stq_4_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_5_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_480, stq_5_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_5_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_480, stq_5_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_5_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_480, stq_5_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_5_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_480, stq_5_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_5_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_480, stq_5_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_5_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_480, stq_5_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_5_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_480, stq_5_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_5_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_5_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_480, stq_5_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_5_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_480, stq_5_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_5_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_480, stq_5_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_5_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_480, stq_5_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_5_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_5_bits_uop_br_mask_62 = mux(stq_5_valid, (stq_5_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_480, stq_5_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_5_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_5_bits_uop_br_mask_62)
    stq_5_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_480, stq_5_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_5_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_480, stq_5_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_5_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_5_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_480, stq_5_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_5_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_480, stq_5_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_5_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_480, stq_5_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_5_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_480, stq_5_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_5_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_480, stq_5_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_5_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_5_bits_uop_pdst_63 = mux(_GEN_509, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_480, stq_5_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_5_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_5_bits_uop_pdst_63)
    stq_5_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_5_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_5_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_5_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_5_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_480, stq_5_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_5_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_480, stq_5_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_5_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_5_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_5_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_5_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_5_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_480, stq_5_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_5_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_480, stq_5_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_5_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_5_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_5_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_5_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_480, stq_5_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_6_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_481, stq_6_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_6_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_481, stq_6_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_6_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_481, stq_6_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_6_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_481, stq_6_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_6_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_481, stq_6_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_6_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_481, stq_6_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_6_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_481, stq_6_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_6_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_6_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_481, stq_6_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_6_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_481, stq_6_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_6_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_481, stq_6_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_6_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_481, stq_6_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_6_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_6_bits_uop_br_mask_64 = mux(stq_6_valid, (stq_6_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_481, stq_6_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_6_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_6_bits_uop_br_mask_64)
    stq_6_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_481, stq_6_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_6_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_481, stq_6_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_6_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_6_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_481, stq_6_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_6_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_481, stq_6_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_6_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_481, stq_6_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_6_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_481, stq_6_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_6_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_481, stq_6_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_6_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_6_bits_uop_pdst_65 = mux(_GEN_511, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_481, stq_6_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_6_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_6_bits_uop_pdst_65)
    stq_6_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_6_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_6_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_6_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_6_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_481, stq_6_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_6_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_481, stq_6_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_6_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_6_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_6_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_6_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_6_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_481, stq_6_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_6_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_481, stq_6_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_6_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_6_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_6_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_6_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_481, stq_6_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_7_bits_uop_uopc <= mux(_GEN_695, lit(0, width: 7), mux(_GEN_482, stq_7_bits_uop_uopc, io_core_dis_uops_0_bits_uopc))
    stq_7_bits_uop_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_482, stq_7_bits_uop_inst, io_core_dis_uops_0_bits_inst))
    stq_7_bits_uop_debug_inst <= mux(_GEN_695, lit(0, width: 32), mux(_GEN_482, stq_7_bits_uop_debug_inst, io_core_dis_uops_0_bits_debug_inst))
    stq_7_bits_uop_debug_pc <= mux(_GEN_695, lit(0, width: 40), mux(_GEN_482, stq_7_bits_uop_debug_pc, io_core_dis_uops_0_bits_debug_pc))
    stq_7_bits_uop_iq_type <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_482, stq_7_bits_uop_iq_type, io_core_dis_uops_0_bits_iq_type))
    stq_7_bits_uop_fu_code <= mux(_GEN_695, lit(0, width: 10), mux(_GEN_482, stq_7_bits_uop_fu_code, io_core_dis_uops_0_bits_fu_code))
    stq_7_bits_uop_ctrl_br_type <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_482, stq_7_bits_uop_ctrl_br_type, io_core_dis_uops_0_bits_ctrl_br_type))
    stq_7_bits_uop_ctrl_op1_sel <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_ctrl_op1_sel, io_core_dis_uops_0_bits_ctrl_op1_sel))
    stq_7_bits_uop_ctrl_op2_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_482, stq_7_bits_uop_ctrl_op2_sel, io_core_dis_uops_0_bits_ctrl_op2_sel))
    stq_7_bits_uop_ctrl_imm_sel <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_482, stq_7_bits_uop_ctrl_imm_sel, io_core_dis_uops_0_bits_ctrl_imm_sel))
    stq_7_bits_uop_ctrl_op_fcn <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_482, stq_7_bits_uop_ctrl_op_fcn, io_core_dis_uops_0_bits_ctrl_op_fcn))
    stq_7_bits_uop_ctrl_csr_cmd <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_482, stq_7_bits_uop_ctrl_csr_cmd, io_core_dis_uops_0_bits_ctrl_csr_cmd))
    stq_7_bits_uop_iw_state <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_iw_state, io_core_dis_uops_0_bits_iw_state))
    _stq_7_bits_uop_br_mask_66 = mux(stq_7_valid, (stq_7_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), mux(_GEN_482, stq_7_bits_uop_br_mask, io_core_dis_uops_0_bits_br_mask))
    stq_7_bits_uop_br_mask <= mux(_GEN_695, lit(0, width: 8), _stq_7_bits_uop_br_mask_66)
    stq_7_bits_uop_br_tag <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_482, stq_7_bits_uop_br_tag, io_core_dis_uops_0_bits_br_tag))
    stq_7_bits_uop_ftq_idx <= mux(_GEN_695, lit(0, width: 4), mux(_GEN_482, stq_7_bits_uop_ftq_idx, io_core_dis_uops_0_bits_ftq_idx))
    stq_7_bits_uop_pc_lob <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_pc_lob, io_core_dis_uops_0_bits_pc_lob))
    stq_7_bits_uop_imm_packed <= mux(_GEN_695, lit(0, width: 20), mux(_GEN_482, stq_7_bits_uop_imm_packed, io_core_dis_uops_0_bits_imm_packed))
    stq_7_bits_uop_csr_addr <= mux(_GEN_695, lit(0, width: 12), mux(_GEN_482, stq_7_bits_uop_csr_addr, io_core_dis_uops_0_bits_csr_addr))
    stq_7_bits_uop_rob_idx <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_482, stq_7_bits_uop_rob_idx, io_core_dis_uops_0_bits_rob_idx))
    stq_7_bits_uop_ldq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_482, stq_7_bits_uop_ldq_idx, io_core_dis_uops_0_bits_ldq_idx))
    stq_7_bits_uop_stq_idx <= mux(_GEN_695, lit(0, width: 3), mux(_GEN_482, stq_7_bits_uop_stq_idx, io_core_dis_uops_0_bits_stq_idx))
    stq_7_bits_uop_rxq_idx <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_rxq_idx, io_core_dis_uops_0_bits_rxq_idx))
    _stq_7_bits_uop_pdst_67 = mux(_GEN_513, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, _stq_0_bits_uop_pdst_52), mux(_GEN_482, stq_7_bits_uop_pdst, io_core_dis_uops_0_bits_pdst))
    stq_7_bits_uop_pdst <= mux(_GEN_695, lit(0, width: 6), _stq_7_bits_uop_pdst_67)
    stq_7_bits_uop_prs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_prs1, io_core_dis_uops_0_bits_prs1))
    stq_7_bits_uop_prs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_prs2, io_core_dis_uops_0_bits_prs2))
    stq_7_bits_uop_prs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_prs3, io_core_dis_uops_0_bits_prs3))
    stq_7_bits_uop_stale_pdst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_stale_pdst, io_core_dis_uops_0_bits_stale_pdst))
    stq_7_bits_uop_exc_cause <= mux(_GEN_695, lit(0, width: 64), mux(_GEN_482, stq_7_bits_uop_exc_cause, io_core_dis_uops_0_bits_exc_cause))
    stq_7_bits_uop_mem_cmd <= mux(_GEN_695, lit(0, width: 5), mux(_GEN_482, stq_7_bits_uop_mem_cmd, io_core_dis_uops_0_bits_mem_cmd))
    stq_7_bits_uop_mem_size <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_mem_size, io_core_dis_uops_0_bits_mem_size))
    stq_7_bits_uop_ldst <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_ldst, io_core_dis_uops_0_bits_ldst))
    stq_7_bits_uop_lrs1 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_lrs1, io_core_dis_uops_0_bits_lrs1))
    stq_7_bits_uop_lrs2 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_lrs2, io_core_dis_uops_0_bits_lrs2))
    stq_7_bits_uop_lrs3 <= mux(_GEN_695, lit(0, width: 6), mux(_GEN_482, stq_7_bits_uop_lrs3, io_core_dis_uops_0_bits_lrs3))
    stq_7_bits_uop_dst_rtype <= mux(_GEN_695, lit(2, width: 2), mux(_GEN_482, stq_7_bits_uop_dst_rtype, io_core_dis_uops_0_bits_dst_rtype))
    stq_7_bits_uop_lrs1_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_lrs1_rtype, io_core_dis_uops_0_bits_lrs1_rtype))
    stq_7_bits_uop_lrs2_rtype <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_lrs2_rtype, io_core_dis_uops_0_bits_lrs2_rtype))
    stq_7_bits_uop_debug_fsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_debug_fsrc, io_core_dis_uops_0_bits_debug_fsrc))
    stq_7_bits_uop_debug_tsrc <= mux(_GEN_695, lit(0, width: 2), mux(_GEN_482, stq_7_bits_uop_debug_tsrc, io_core_dis_uops_0_bits_debug_tsrc))
    stq_head <= mux(_GEN_695, lit(0, width: 3), mux(clear_store, (stq_head + lit(1, width: 3)).resize(3), stq_head))
    stq_commit_head <= mux(_GEN_695, lit(0, width: 3), mux(commit_store, (stq_commit_head + lit(1, width: 3)).resize(3), stq_commit_head))
    _stq_execute_head_68 = (((io_dmem_nack_0_bits_uop_stq_idx < stq_head) ^ (stq_execute_head < stq_head)) ^ io_dmem_nack_0_bits_uop_stq_idx.uge(stq_execute_head))
    _stq_execute_head_69 = ((((~io_dmem_nack_0_valid) | io_dmem_nack_0_bits_is_hella) | io_dmem_nack_0_bits_uop_uses_ldq) | _stq_execute_head_68)
    _stq_execute_head_70 = mux((_GEN_219 | (~(will_fire_store_commit_0_will_fire & dmem_req_fire_0))), stq_execute_head, (stq_execute_head + lit(1, width: 3)).resize(3))
    _stq_execute_head_71 = mux((clear_store & _GEN_425), (stq_execute_head + lit(1, width: 3)).resize(3), mux(_stq_execute_head_69, _stq_execute_head_70, io_dmem_nack_0_bits_uop_stq_idx))
    stq_execute_head <= mux(_GEN_695, lit(0, width: 3), _stq_execute_head_71)
    stq_0_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_0_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_0_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_0_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_0_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_0_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_0_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_0_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_0_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_0_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_0_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_0_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_0_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_0_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_475)), lit(0, width: 4), stq_0_bits_uop_ppred)
    stq_0_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_0_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_0_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_0_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_475) & stq_0_bits_uop_ppred_busy)
    _stq_0_bits_uop_exception_72 = ((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & (mem_xcpt_uops_0_stq_idx == lit(0, width: 3)))
    _stq_0_bits_uop_exception_73 = (_stq_0_bits_uop_exception_72 | mux(_GEN_475, stq_0_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_0_bits_uop_exception <= ((~_GEN_695) & _stq_0_bits_uop_exception_73)
    stq_0_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_0_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_0_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_0_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_0_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_0_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_0_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_0_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_0_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_0_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_0_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_0_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_0_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_0_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_0_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_0_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_0_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_0_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_0_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_0_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_475, stq_0_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_0_bits_addr_valid <= ((~_GEN_697) & mux(clear_store, ((~_GEN_670) & _GEN_500), ((~_GEN_402) & _GEN_500)))
    _stq_0_bits_addr_bits_74 = mux(will_fire_load_retry_0_will_fire, _GEN_180, mux(will_fire_sta_retry_0_will_fire, _GEN_188, _exe_tlb_vaddr_T_2))
    _stq_0_bits_addr_bits_75 = mux(_exe_tlb_vaddr_T_1, io_core_exe_0_req_bits_addr, mux(will_fire_sfence_0_will_fire, _GEN_216, _stq_0_bits_addr_bits_74))
    stq_0_bits_addr_bits <= mux(_GEN_499, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_0_bits_addr_bits)
    stq_0_bits_addr_is_virtual <= mux(_GEN_499, exe_tlb_miss_0, stq_0_bits_addr_is_virtual)
    stq_0_bits_data_valid <= ((~_GEN_697) & mux(clear_store, ((~_GEN_670) & _GEN_516), ((~_GEN_402) & _GEN_516)))
    stq_0_bits_data_bits <= mux(_GEN_515, _stq_bits_data_bits_T_1, stq_0_bits_data_bits)
    stq_0_bits_committed <= ((~_GEN_684) & ((commit_store & _GEN_645) | (_GEN_475 & stq_0_bits_committed)))
    _stq_0_bits_succeeded_76 = ((io_dmem_resp_0_valid & (~io_dmem_resp_0_bits_uop_uses_ldq)) & io_dmem_resp_0_bits_uop_uses_stq)
    _stq_0_bits_succeeded_77 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & (stq_execute_head == lit(0, width: 3))))) & _GEN_475)
    _stq_0_bits_succeeded_78 = ((_stq_0_bits_succeeded_76 & (io_dmem_resp_0_bits_uop_stq_idx == lit(0, width: 3))) | (_stq_0_bits_succeeded_77 & stq_0_bits_succeeded))
    stq_0_bits_succeeded <= ((~_GEN_684) & _stq_0_bits_succeeded_78)
    stq_1_valid <= ((~_GEN_699) & mux(clear_store, ((~_GEN_672) & _GEN_462), ((~_GEN_404) & _GEN_462)))
    stq_1_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_1_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_1_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_1_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_1_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_1_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_1_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_1_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_1_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_1_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_1_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_1_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_1_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_1_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_476)), lit(0, width: 4), stq_1_bits_uop_ppred)
    stq_1_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_1_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_1_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_1_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_476) & stq_1_bits_uop_ppred_busy)
    _stq_1_bits_uop_exception_79 = ((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & (mem_xcpt_uops_0_stq_idx == lit(1, width: 3)))
    _stq_1_bits_uop_exception_80 = (_stq_1_bits_uop_exception_79 | mux(_GEN_476, stq_1_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_1_bits_uop_exception <= ((~_GEN_695) & _stq_1_bits_uop_exception_80)
    stq_1_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_1_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_1_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_1_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_1_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_1_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_1_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_1_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_1_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_1_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_1_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_1_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_1_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_1_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_1_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_1_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_1_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_1_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_1_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_1_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_476, stq_1_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_1_bits_addr_valid <= ((~_GEN_699) & mux(clear_store, ((~_GEN_672) & _GEN_502), ((~_GEN_404) & _GEN_502)))
    stq_1_bits_addr_bits <= mux(_GEN_501, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_1_bits_addr_bits)
    stq_1_bits_addr_is_virtual <= mux(_GEN_501, exe_tlb_miss_0, stq_1_bits_addr_is_virtual)
    stq_1_bits_data_valid <= ((~_GEN_699) & mux(clear_store, ((~_GEN_672) & _GEN_518), ((~_GEN_404) & _GEN_518)))
    stq_1_bits_data_bits <= mux(_GEN_517, _stq_bits_data_bits_T_1, stq_1_bits_data_bits)
    stq_1_bits_committed <= ((~_GEN_685) & ((commit_store & _GEN_646) | (_GEN_476 & stq_1_bits_committed)))
    _stq_1_bits_succeeded_81 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & (stq_execute_head == lit(1, width: 3))))) & _GEN_476)
    _stq_1_bits_succeeded_82 = ((_stq_0_bits_succeeded_76 & (io_dmem_resp_0_bits_uop_stq_idx == lit(1, width: 3))) | (_stq_1_bits_succeeded_81 & stq_1_bits_succeeded))
    stq_1_bits_succeeded <= ((~_GEN_685) & _stq_1_bits_succeeded_82)
    stq_2_valid <= ((~_GEN_701) & mux(clear_store, ((~_GEN_674) & _GEN_464), ((~_GEN_406) & _GEN_464)))
    stq_2_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_2_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_2_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_2_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_2_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_2_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_2_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_2_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_2_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_2_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_2_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_2_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_2_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_2_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_477)), lit(0, width: 4), stq_2_bits_uop_ppred)
    stq_2_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_2_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_2_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_2_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_477) & stq_2_bits_uop_ppred_busy)
    _stq_2_bits_uop_exception_83 = ((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & (mem_xcpt_uops_0_stq_idx == lit(2, width: 3)))
    _stq_2_bits_uop_exception_84 = (_stq_2_bits_uop_exception_83 | mux(_GEN_477, stq_2_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_2_bits_uop_exception <= ((~_GEN_695) & _stq_2_bits_uop_exception_84)
    stq_2_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_2_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_2_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_2_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_2_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_2_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_2_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_2_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_2_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_2_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_2_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_2_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_2_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_2_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_2_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_2_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_2_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_2_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_2_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_2_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_477, stq_2_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_2_bits_addr_valid <= ((~_GEN_701) & mux(clear_store, ((~_GEN_674) & _GEN_504), ((~_GEN_406) & _GEN_504)))
    stq_2_bits_addr_bits <= mux(_GEN_503, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_2_bits_addr_bits)
    stq_2_bits_addr_is_virtual <= mux(_GEN_503, exe_tlb_miss_0, stq_2_bits_addr_is_virtual)
    stq_2_bits_data_valid <= ((~_GEN_701) & mux(clear_store, ((~_GEN_674) & _GEN_520), ((~_GEN_406) & _GEN_520)))
    stq_2_bits_data_bits <= mux(_GEN_519, _stq_bits_data_bits_T_1, stq_2_bits_data_bits)
    stq_2_bits_committed <= ((~_GEN_686) & ((commit_store & _GEN_647) | (_GEN_477 & stq_2_bits_committed)))
    _stq_2_bits_succeeded_85 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & (stq_execute_head == lit(2, width: 3))))) & _GEN_477)
    _stq_2_bits_succeeded_86 = ((_stq_0_bits_succeeded_76 & (io_dmem_resp_0_bits_uop_stq_idx == lit(2, width: 3))) | (_stq_2_bits_succeeded_85 & stq_2_bits_succeeded))
    stq_2_bits_succeeded <= ((~_GEN_686) & _stq_2_bits_succeeded_86)
    stq_3_valid <= ((~_GEN_703) & mux(clear_store, ((~_GEN_676) & _GEN_466), ((~_GEN_408) & _GEN_466)))
    stq_3_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_3_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_3_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_3_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_3_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_3_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_3_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_3_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_3_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_3_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_3_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_3_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_3_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_3_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_478)), lit(0, width: 4), stq_3_bits_uop_ppred)
    stq_3_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_3_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_3_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_3_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_478) & stq_3_bits_uop_ppred_busy)
    _stq_3_bits_uop_exception_87 = ((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & (mem_xcpt_uops_0_stq_idx == lit(3, width: 3)))
    _stq_3_bits_uop_exception_88 = (_stq_3_bits_uop_exception_87 | mux(_GEN_478, stq_3_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_3_bits_uop_exception <= ((~_GEN_695) & _stq_3_bits_uop_exception_88)
    stq_3_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_3_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_3_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_3_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_3_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_3_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_3_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_3_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_3_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_3_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_3_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_3_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_3_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_3_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_3_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_3_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_3_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_3_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_3_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_3_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_478, stq_3_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_3_bits_addr_valid <= ((~_GEN_703) & mux(clear_store, ((~_GEN_676) & _GEN_506), ((~_GEN_408) & _GEN_506)))
    stq_3_bits_addr_bits <= mux(_GEN_505, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_3_bits_addr_bits)
    stq_3_bits_addr_is_virtual <= mux(_GEN_505, exe_tlb_miss_0, stq_3_bits_addr_is_virtual)
    stq_3_bits_data_valid <= ((~_GEN_703) & mux(clear_store, ((~_GEN_676) & _GEN_522), ((~_GEN_408) & _GEN_522)))
    stq_3_bits_data_bits <= mux(_GEN_521, _stq_bits_data_bits_T_1, stq_3_bits_data_bits)
    stq_3_bits_committed <= ((~_GEN_687) & ((commit_store & _GEN_648) | (_GEN_478 & stq_3_bits_committed)))
    _stq_3_bits_succeeded_89 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & (stq_execute_head == lit(3, width: 3))))) & _GEN_478)
    _stq_3_bits_succeeded_90 = ((_stq_0_bits_succeeded_76 & (io_dmem_resp_0_bits_uop_stq_idx == lit(3, width: 3))) | (_stq_3_bits_succeeded_89 & stq_3_bits_succeeded))
    stq_3_bits_succeeded <= ((~_GEN_687) & _stq_3_bits_succeeded_90)
    stq_4_valid <= ((~_GEN_705) & mux(clear_store, ((~_GEN_678) & _GEN_468), ((~_GEN_410) & _GEN_468)))
    stq_4_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_4_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_4_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_4_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_4_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_4_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_4_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_4_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_4_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_4_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_4_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_4_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_4_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_4_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_479)), lit(0, width: 4), stq_4_bits_uop_ppred)
    stq_4_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_4_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_4_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_4_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_479) & stq_4_bits_uop_ppred_busy)
    _stq_4_bits_uop_exception_91 = ((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & (mem_xcpt_uops_0_stq_idx == lit(4, width: 3)))
    _stq_4_bits_uop_exception_92 = (_stq_4_bits_uop_exception_91 | mux(_GEN_479, stq_4_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_4_bits_uop_exception <= ((~_GEN_695) & _stq_4_bits_uop_exception_92)
    stq_4_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_4_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_4_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_4_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_4_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_4_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_4_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_4_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_4_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_4_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_4_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_4_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_4_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_4_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_4_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_4_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_4_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_4_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_4_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_4_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_479, stq_4_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_4_bits_addr_valid <= ((~_GEN_705) & mux(clear_store, ((~_GEN_678) & _GEN_508), ((~_GEN_410) & _GEN_508)))
    stq_4_bits_addr_bits <= mux(_GEN_507, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_4_bits_addr_bits)
    stq_4_bits_addr_is_virtual <= mux(_GEN_507, exe_tlb_miss_0, stq_4_bits_addr_is_virtual)
    stq_4_bits_data_valid <= ((~_GEN_705) & mux(clear_store, ((~_GEN_678) & _GEN_524), ((~_GEN_410) & _GEN_524)))
    stq_4_bits_data_bits <= mux(_GEN_523, _stq_bits_data_bits_T_1, stq_4_bits_data_bits)
    stq_4_bits_committed <= ((~_GEN_688) & ((commit_store & _GEN_649) | (_GEN_479 & stq_4_bits_committed)))
    _stq_4_bits_succeeded_93 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & (stq_execute_head == lit(4, width: 3))))) & _GEN_479)
    _stq_4_bits_succeeded_94 = ((_stq_0_bits_succeeded_76 & (io_dmem_resp_0_bits_uop_stq_idx == lit(4, width: 3))) | (_stq_4_bits_succeeded_93 & stq_4_bits_succeeded))
    stq_4_bits_succeeded <= ((~_GEN_688) & _stq_4_bits_succeeded_94)
    stq_5_valid <= ((~_GEN_707) & mux(clear_store, ((~_GEN_680) & _GEN_470), ((~_GEN_412) & _GEN_470)))
    stq_5_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_5_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_5_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_5_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_5_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_5_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_5_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_5_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_5_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_5_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_5_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_5_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_5_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_5_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_480)), lit(0, width: 4), stq_5_bits_uop_ppred)
    stq_5_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_5_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_5_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_5_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_480) & stq_5_bits_uop_ppred_busy)
    _stq_5_bits_uop_exception_95 = ((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & (mem_xcpt_uops_0_stq_idx == lit(5, width: 3)))
    _stq_5_bits_uop_exception_96 = (_stq_5_bits_uop_exception_95 | mux(_GEN_480, stq_5_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_5_bits_uop_exception <= ((~_GEN_695) & _stq_5_bits_uop_exception_96)
    stq_5_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_5_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_5_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_5_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_5_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_5_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_5_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_5_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_5_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_5_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_5_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_5_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_5_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_5_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_5_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_5_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_5_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_5_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_5_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_5_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_480, stq_5_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_5_bits_addr_valid <= ((~_GEN_707) & mux(clear_store, ((~_GEN_680) & _GEN_510), ((~_GEN_412) & _GEN_510)))
    stq_5_bits_addr_bits <= mux(_GEN_509, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_5_bits_addr_bits)
    stq_5_bits_addr_is_virtual <= mux(_GEN_509, exe_tlb_miss_0, stq_5_bits_addr_is_virtual)
    stq_5_bits_data_valid <= ((~_GEN_707) & mux(clear_store, ((~_GEN_680) & _GEN_526), ((~_GEN_412) & _GEN_526)))
    stq_5_bits_data_bits <= mux(_GEN_525, _stq_bits_data_bits_T_1, stq_5_bits_data_bits)
    stq_5_bits_committed <= ((~_GEN_689) & ((commit_store & _GEN_650) | (_GEN_480 & stq_5_bits_committed)))
    _stq_5_bits_succeeded_97 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & (stq_execute_head == lit(5, width: 3))))) & _GEN_480)
    _stq_5_bits_succeeded_98 = ((_stq_0_bits_succeeded_76 & (io_dmem_resp_0_bits_uop_stq_idx == lit(5, width: 3))) | (_stq_5_bits_succeeded_97 & stq_5_bits_succeeded))
    stq_5_bits_succeeded <= ((~_GEN_689) & _stq_5_bits_succeeded_98)
    stq_6_valid <= ((~_GEN_709) & mux(clear_store, ((~_GEN_682) & _GEN_472), ((~_GEN_414) & _GEN_472)))
    stq_6_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_6_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_6_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_6_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_6_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_6_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_6_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_6_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_6_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_6_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_6_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_6_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_6_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_6_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_481)), lit(0, width: 4), stq_6_bits_uop_ppred)
    stq_6_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_6_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_6_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_6_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_481) & stq_6_bits_uop_ppred_busy)
    _stq_6_bits_uop_exception_99 = ((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & (mem_xcpt_uops_0_stq_idx == lit(6, width: 3)))
    _stq_6_bits_uop_exception_100 = (_stq_6_bits_uop_exception_99 | mux(_GEN_481, stq_6_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_6_bits_uop_exception <= ((~_GEN_695) & _stq_6_bits_uop_exception_100)
    stq_6_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_6_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_6_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_6_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_6_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_6_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_6_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_6_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_6_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_6_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_6_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_6_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_6_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_6_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_6_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_6_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_6_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_6_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_6_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_6_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_481, stq_6_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_6_bits_addr_valid <= ((~_GEN_709) & mux(clear_store, ((~_GEN_682) & _GEN_512), ((~_GEN_414) & _GEN_512)))
    stq_6_bits_addr_bits <= mux(_GEN_511, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_6_bits_addr_bits)
    stq_6_bits_addr_is_virtual <= mux(_GEN_511, exe_tlb_miss_0, stq_6_bits_addr_is_virtual)
    stq_6_bits_data_valid <= ((~_GEN_709) & mux(clear_store, ((~_GEN_682) & _GEN_528), ((~_GEN_414) & _GEN_528)))
    stq_6_bits_data_bits <= mux(_GEN_527, _stq_bits_data_bits_T_1, stq_6_bits_data_bits)
    stq_6_bits_committed <= ((~_GEN_690) & ((commit_store & _GEN_651) | (_GEN_481 & stq_6_bits_committed)))
    _stq_6_bits_succeeded_101 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & (stq_execute_head == lit(6, width: 3))))) & _GEN_481)
    _stq_6_bits_succeeded_102 = ((_stq_0_bits_succeeded_76 & (io_dmem_resp_0_bits_uop_stq_idx == lit(6, width: 3))) | (_stq_6_bits_succeeded_101 & stq_6_bits_succeeded))
    stq_6_bits_succeeded <= ((~_GEN_690) & _stq_6_bits_succeeded_102)
    stq_7_valid <= ((~_GEN_711) & mux(clear_store, ((~_GEN_683) & _GEN_474), ((~_GEN_416) & _GEN_474)))
    stq_7_bits_uop_is_rvc <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_rvc, io_core_dis_uops_0_bits_is_rvc))
    stq_7_bits_uop_ctrl_fcn_dw <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_ctrl_fcn_dw, io_core_dis_uops_0_bits_ctrl_fcn_dw))
    stq_7_bits_uop_ctrl_is_load <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_ctrl_is_load, io_core_dis_uops_0_bits_ctrl_is_load))
    stq_7_bits_uop_ctrl_is_sta <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_ctrl_is_sta, io_core_dis_uops_0_bits_ctrl_is_sta))
    stq_7_bits_uop_ctrl_is_std <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_ctrl_is_std, io_core_dis_uops_0_bits_ctrl_is_std))
    stq_7_bits_uop_iw_p1_poisoned <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_iw_p1_poisoned, io_core_dis_uops_0_bits_iw_p1_poisoned))
    stq_7_bits_uop_iw_p2_poisoned <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_iw_p2_poisoned, io_core_dis_uops_0_bits_iw_p2_poisoned))
    stq_7_bits_uop_is_br <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_br, io_core_dis_uops_0_bits_is_br))
    stq_7_bits_uop_is_jalr <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_jalr, io_core_dis_uops_0_bits_is_jalr))
    stq_7_bits_uop_is_jal <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_jal, io_core_dis_uops_0_bits_is_jal))
    stq_7_bits_uop_is_sfb <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_sfb, io_core_dis_uops_0_bits_is_sfb))
    stq_7_bits_uop_edge_inst <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_edge_inst, io_core_dis_uops_0_bits_edge_inst))
    stq_7_bits_uop_taken <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_taken, io_core_dis_uops_0_bits_taken))
    stq_7_bits_uop_ppred <= mux((_GEN_695 | (~_GEN_482)), lit(0, width: 4), stq_7_bits_uop_ppred)
    stq_7_bits_uop_prs1_busy <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_prs1_busy, io_core_dis_uops_0_bits_prs1_busy))
    stq_7_bits_uop_prs2_busy <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_prs2_busy, io_core_dis_uops_0_bits_prs2_busy))
    stq_7_bits_uop_prs3_busy <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_prs3_busy, io_core_dis_uops_0_bits_prs3_busy))
    stq_7_bits_uop_ppred_busy <= (((~_GEN_695) & _GEN_482) & stq_7_bits_uop_ppred_busy)
    _stq_7_bits_uop_exception_103 = (((mem_xcpt_valids_0 & (~mem_xcpt_uops_0_uses_ldq)) & reduce_and(mem_xcpt_uops_0_stq_idx)) | mux(_GEN_482, stq_7_bits_uop_exception, io_core_dis_uops_0_bits_exception))
    stq_7_bits_uop_exception <= ((~_GEN_695) & _stq_7_bits_uop_exception_103)
    stq_7_bits_uop_bypassable <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_bypassable, io_core_dis_uops_0_bits_bypassable))
    stq_7_bits_uop_mem_signed <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_mem_signed, io_core_dis_uops_0_bits_mem_signed))
    stq_7_bits_uop_is_fence <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_fence, io_core_dis_uops_0_bits_is_fence))
    stq_7_bits_uop_is_fencei <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_fencei, io_core_dis_uops_0_bits_is_fencei))
    stq_7_bits_uop_is_amo <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_amo, io_core_dis_uops_0_bits_is_amo))
    stq_7_bits_uop_uses_ldq <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_uses_ldq, io_core_dis_uops_0_bits_uses_ldq))
    stq_7_bits_uop_uses_stq <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_uses_stq, io_core_dis_uops_0_bits_uses_stq))
    stq_7_bits_uop_is_sys_pc2epc <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_sys_pc2epc, io_core_dis_uops_0_bits_is_sys_pc2epc))
    stq_7_bits_uop_is_unique <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_is_unique, io_core_dis_uops_0_bits_is_unique))
    stq_7_bits_uop_flush_on_commit <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_flush_on_commit, io_core_dis_uops_0_bits_flush_on_commit))
    stq_7_bits_uop_ldst_is_rs1 <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_ldst_is_rs1, io_core_dis_uops_0_bits_ldst_is_rs1))
    stq_7_bits_uop_ldst_val <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_ldst_val, io_core_dis_uops_0_bits_ldst_val))
    stq_7_bits_uop_frs3_en <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_frs3_en, io_core_dis_uops_0_bits_frs3_en))
    stq_7_bits_uop_fp_val <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_fp_val, io_core_dis_uops_0_bits_fp_val))
    stq_7_bits_uop_fp_single <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_fp_single, io_core_dis_uops_0_bits_fp_single))
    stq_7_bits_uop_xcpt_pf_if <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_xcpt_pf_if, io_core_dis_uops_0_bits_xcpt_pf_if))
    stq_7_bits_uop_xcpt_ae_if <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_xcpt_ae_if, io_core_dis_uops_0_bits_xcpt_ae_if))
    stq_7_bits_uop_xcpt_ma_if <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_xcpt_ma_if, io_core_dis_uops_0_bits_xcpt_ma_if))
    stq_7_bits_uop_bp_debug_if <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_bp_debug_if, io_core_dis_uops_0_bits_bp_debug_if))
    stq_7_bits_uop_bp_xcpt_if <= ((~_GEN_695) & mux(_GEN_482, stq_7_bits_uop_bp_xcpt_if, io_core_dis_uops_0_bits_bp_xcpt_if))
    stq_7_bits_addr_valid <= ((~_GEN_711) & mux(clear_store, ((~_GEN_683) & _GEN_514), ((~_GEN_416) & _GEN_514)))
    stq_7_bits_addr_bits <= mux(_GEN_513, mux(exe_tlb_miss_0, _stq_0_bits_addr_bits_75, _GEN_217), stq_7_bits_addr_bits)
    stq_7_bits_addr_is_virtual <= mux(_GEN_513, exe_tlb_miss_0, stq_7_bits_addr_is_virtual)
    stq_7_bits_data_valid <= ((~_GEN_711) & mux(clear_store, ((~_GEN_683) & _GEN_530), ((~_GEN_416) & _GEN_530)))
    stq_7_bits_data_bits <= mux(_GEN_529, _stq_bits_data_bits_T_1, stq_7_bits_data_bits)
    stq_7_bits_committed <= ((~_GEN_691) & ((commit_store & reduce_and(idx)) | (_GEN_482 & stq_7_bits_committed)))
    _stq_7_bits_succeeded_104 = ((_GEN_219 | (~(will_fire_store_commit_0_will_fire & reduce_and(stq_execute_head)))) & _GEN_482)
    _stq_7_bits_succeeded_105 = ((_stq_0_bits_succeeded_76 & reduce_and(io_dmem_resp_0_bits_uop_stq_idx)) | (_stq_7_bits_succeeded_104 & stq_7_bits_succeeded))
    stq_7_bits_succeeded <= ((~_GEN_691) & _stq_7_bits_succeeded_105)
    ldq_head <= mux(_GEN_694, lit(0, width: 3), mux(commit_load, (ldq_head + lit(1, width: 3)).resize(3), ldq_head))
    _ldq_tail_106 = mux((io_core_brupdate_b2_mispredict & (~io_core_exception)), io_core_brupdate_b2_uop_ldq_idx, mux(dis_ld_val, _GEN_94, ldq_tail))
    ldq_tail <= mux(_GEN_694, lit(0, width: 3), _ldq_tail_106)
    _stq_tail_107 = mux((io_core_brupdate_b2_mispredict & (~io_core_exception)), io_core_brupdate_b2_uop_stq_idx, mux(dis_st_val, _GEN_95, stq_tail))
    stq_tail <= mux(_GEN_694, mux(reset, lit(0, width: 3), stq_commit_head), _stq_tail_107)
    hella_req_addr <= mux(_GEN_692, io_hellacache_req_bits_addr, hella_req_addr)
    hella_data_data <= mux(_GEN_693, hella_data_data, lit(0, width: 64))
    _hella_paddr_108 = (((will_fire_load_incoming_0_will_fire | will_fire_load_retry_0_will_fire) | _GEN_220) | (~will_fire_hella_incoming_0_will_fire))
    hella_paddr <= mux(_hella_paddr_108, hella_paddr, exe_tlb_paddr_0)
    hella_xcpt_ma_ld <= mux(_GEN_693, hella_xcpt_ma_ld, _dtlb_io_resp_0_ma_ld)
    hella_xcpt_ma_st <= mux(_GEN_693, hella_xcpt_ma_st, _dtlb_io_resp_0_ma_st)
    hella_xcpt_pf_ld <= mux(_GEN_693, hella_xcpt_pf_ld, _dtlb_io_resp_0_pf_ld)
    hella_xcpt_pf_st <= mux(_GEN_693, hella_xcpt_pf_st, _dtlb_io_resp_0_pf_st)
    hella_xcpt_gf_ld <= (_GEN_693 & hella_xcpt_gf_ld)
    hella_xcpt_gf_st <= (_GEN_693 & hella_xcpt_gf_st)
    hella_xcpt_ae_ld <= mux(_GEN_693, hella_xcpt_ae_ld, _dtlb_io_resp_0_ae_ld)
    hella_xcpt_ae_st <= mux(_GEN_693, hella_xcpt_ae_st, _dtlb_io_resp_0_ae_st)
    p1_block_load_mask_0 <= block_load_mask_0
    p1_block_load_mask_1 <= block_load_mask_1
    p1_block_load_mask_2 <= block_load_mask_2
    p1_block_load_mask_3 <= block_load_mask_3
    p1_block_load_mask_4 <= block_load_mask_4
    p1_block_load_mask_5 <= block_load_mask_5
    p1_block_load_mask_6 <= block_load_mask_6
    p1_block_load_mask_7 <= block_load_mask_7
    p2_block_load_mask_0 <= p1_block_load_mask_0
    p2_block_load_mask_1 <= p1_block_load_mask_1
    p2_block_load_mask_2 <= p1_block_load_mask_2
    p2_block_load_mask_3 <= p1_block_load_mask_3
    p2_block_load_mask_4 <= p1_block_load_mask_4
    p2_block_load_mask_5 <= p1_block_load_mask_5
    p2_block_load_mask_6 <= p1_block_load_mask_6
    p2_block_load_mask_7 <= p1_block_load_mask_7
    _ldq_retry_idx_109 = mux(_ldq_retry_idx_T_14, lit(4, width: 3), mux(_ldq_retry_idx_T_17, lit(5, width: 3), cat(lit(3, width: 2), (~_ldq_retry_idx_T_20))))
    _ldq_retry_idx_110 = mux(_ldq_retry_idx_T_8, lit(2, width: 3), mux(_ldq_retry_idx_T_11, lit(3, width: 3), _ldq_retry_idx_109))
    _ldq_retry_idx_111 = mux(_ldq_retry_idx_T_2, lit(0, width: 3), mux(_ldq_retry_idx_T_5, lit(1, width: 3), _ldq_retry_idx_110))
    _ldq_retry_idx_112 = mux(((ldq_7_bits_addr_valid & ldq_7_bits_addr_is_virtual) & (~ldq_retry_idx_block_7)), lit(7, width: 3), _ldq_retry_idx_111)
    _ldq_retry_idx_113 = mux((_ldq_retry_idx_T_17 & _temp_bits_T_10), lit(5, width: 3), mux((_ldq_retry_idx_T_20 & _temp_bits_T_12), lit(6, width: 3), _ldq_retry_idx_112))
    _ldq_retry_idx_114 = mux((_ldq_retry_idx_T_11 & (~ldq_head[2])), lit(3, width: 3), mux((_ldq_retry_idx_T_14 & _temp_bits_T_8), lit(4, width: 3), _ldq_retry_idx_113))
    _ldq_retry_idx_115 = mux((_ldq_retry_idx_T_5 & _temp_bits_T_2), lit(1, width: 3), mux((_ldq_retry_idx_T_8 & _temp_bits_T_4), lit(2, width: 3), _ldq_retry_idx_114))
    ldq_retry_idx <= mux((_ldq_retry_idx_T_2 & _temp_bits_T), lit(0, width: 3), _ldq_retry_idx_115)
    _stq_retry_idx_116 = mux(_stq_retry_idx_T_4, lit(4, width: 3), mux(_stq_retry_idx_T_5, lit(5, width: 3), cat(lit(3, width: 2), (~_stq_retry_idx_T_6))))
    _stq_retry_idx_117 = mux(_stq_retry_idx_T_2, lit(2, width: 3), mux(_stq_retry_idx_T_3, lit(3, width: 3), _stq_retry_idx_116))
    _stq_retry_idx_118 = mux(_stq_retry_idx_T, lit(0, width: 3), mux(_stq_retry_idx_T_1, lit(1, width: 3), _stq_retry_idx_117))
    _stq_retry_idx_119 = mux((_stq_retry_idx_T_6 & (stq_commit_head != lit(7, width: 3))), lit(6, width: 3), mux((stq_7_bits_addr_valid & stq_7_bits_addr_is_virtual), lit(7, width: 3), _stq_retry_idx_118))
    _stq_retry_idx_120 = mux((_stq_retry_idx_T_5 & (stq_commit_head[2..1] != lit(3, width: 2))), lit(5, width: 3), _stq_retry_idx_119)
    _stq_retry_idx_121 = mux((_stq_retry_idx_T_4 & (stq_commit_head < lit(5, width: 3))), lit(4, width: 3), _stq_retry_idx_120)
    _stq_retry_idx_122 = mux((_stq_retry_idx_T_2 & (stq_commit_head < lit(3, width: 3))), lit(2, width: 3), mux((_stq_retry_idx_T_3 & (~stq_commit_head[2])), lit(3, width: 3), _stq_retry_idx_121))
    _stq_retry_idx_123 = mux((_stq_retry_idx_T_1 & (stq_commit_head < lit(2, width: 3))), lit(1, width: 3), _stq_retry_idx_122)
    stq_retry_idx <= mux((_stq_retry_idx_T & (stq_commit_head == lit(0, width: 3))), lit(0, width: 3), _stq_retry_idx_123)
    _ldq_wakeup_idx_124 = (((ldq_7_bits_addr_valid & (~ldq_7_bits_executed)) & (~ldq_7_bits_succeeded)) & (~ldq_7_bits_addr_is_virtual))
    _ldq_wakeup_idx_125 = mux(_ldq_wakeup_idx_T_39, lit(4, width: 3), mux(_ldq_wakeup_idx_T_47, lit(5, width: 3), cat(lit(3, width: 2), (~_ldq_wakeup_idx_T_55))))
    _ldq_wakeup_idx_126 = mux(_ldq_wakeup_idx_T_23, lit(2, width: 3), mux(_ldq_wakeup_idx_T_31, lit(3, width: 3), _ldq_wakeup_idx_125))
    _ldq_wakeup_idx_127 = mux(_ldq_wakeup_idx_T_7, lit(0, width: 3), mux(_ldq_wakeup_idx_T_15, lit(1, width: 3), _ldq_wakeup_idx_126))
    _ldq_wakeup_idx_128 = mux((_ldq_wakeup_idx_T_55 & _temp_bits_T_12), lit(6, width: 3), mux((_ldq_wakeup_idx_124 & (~ldq_retry_idx_block_7)), lit(7, width: 3), _ldq_wakeup_idx_127))
    _ldq_wakeup_idx_129 = mux((_ldq_wakeup_idx_T_39 & _temp_bits_T_8), lit(4, width: 3), mux((_ldq_wakeup_idx_T_47 & _temp_bits_T_10), lit(5, width: 3), _ldq_wakeup_idx_128))
    _ldq_wakeup_idx_130 = mux((_ldq_wakeup_idx_T_23 & _temp_bits_T_4), lit(2, width: 3), mux((_ldq_wakeup_idx_T_31 & (~ldq_head[2])), lit(3, width: 3), _ldq_wakeup_idx_129))
    ldq_wakeup_idx <= mux((_ldq_wakeup_idx_T_7 & _temp_bits_T), lit(0, width: 3), mux((_ldq_wakeup_idx_T_15 & _temp_bits_T_2), lit(1, width: 3), _ldq_wakeup_idx_130))
    can_fire_load_retry_REG <= _dtlb_io_miss_rdy
    can_fire_sta_retry_REG <= _dtlb_io_miss_rdy
    _mem_xcpt_valids_0_131 = ((((~_will_fire_store_commit_0_T_2) & _dtlb_io_resp_0_ae_st) & exe_tlb_uop_0_uses_stq) & (~_dtlb_io_resp_0_miss))
    _mem_xcpt_valids_0_132 = ((((((pf_ld_0 | pf_st_0) | ae_ld_0) | _mem_xcpt_valids_0_131) | ma_ld_0) | ma_st_0) & (~io_core_exception))
    mem_xcpt_valids_0 <= (_mem_xcpt_valids_0_132 & ((io_core_brupdate_b1_mispredict_mask & exe_tlb_uop_0_br_mask) == lit(0, width: 8)))
    mem_xcpt_uops_0_br_mask <= (exe_tlb_uop_0_br_mask & (~io_core_brupdate_b1_resolve_mask))
    mem_xcpt_uops_0_rob_idx <= exe_tlb_uop_0_rob_idx
    mem_xcpt_uops_0_ldq_idx <= exe_tlb_uop_0_ldq_idx
    mem_xcpt_uops_0_stq_idx <= exe_tlb_uop_0_stq_idx
    mem_xcpt_uops_0_uses_ldq <= exe_tlb_uop_0_uses_ldq
    mem_xcpt_uops_0_uses_stq <= exe_tlb_uop_0_uses_stq
    _mem_xcpt_causes_0_133 = mux(pf_ld_0, lit(13, width: 4), mux(pf_st_0, lit(15, width: 4), cat(lit(1, width: 2), (~ae_ld_0), lit(1, width: 1))))
    mem_xcpt_causes_0 <= mux(ma_ld_0, lit(4, width: 4), mux(ma_st_0, lit(6, width: 4), _mem_xcpt_causes_0_133))
    mem_xcpt_vaddrs_0 <= exe_tlb_vaddr_0
    self.REG <= ((_GEN_194 | will_fire_load_retry_0_will_fire) | will_fire_sta_retry_0_will_fire)
    fired_load_incoming_REG <= (will_fire_load_incoming_0_will_fire & _fired_std_incoming_T)
    fired_stad_incoming_REG <= (will_fire_stad_incoming_0_will_fire & _fired_std_incoming_T)
    fired_sta_incoming_REG <= (will_fire_sta_incoming_0_will_fire & _fired_std_incoming_T)
    fired_std_incoming_REG <= (will_fire_std_incoming_0_will_fire & _fired_std_incoming_T)
    _fired_stdf_incoming_134 = ((io_core_brupdate_b1_mispredict_mask & io_core_fp_stdata_bits_uop_br_mask) == lit(0, width: 8))
    fired_stdf_incoming <= (fp_stdata_fire & _fired_stdf_incoming_134)
    fired_sfence_0 <= will_fire_sfence_0_will_fire
    fired_release_0 <= will_fire_release_0_will_fire
    fired_load_retry_REG <= (will_fire_load_retry_0_will_fire & ((io_core_brupdate_b1_mispredict_mask & _GEN_127) == lit(0, width: 8)))
    fired_sta_retry_REG <= (will_fire_sta_retry_0_will_fire & (_mem_stq_retry_e_out_valid_T == lit(0, width: 8)))
    fired_load_wakeup_REG <= (will_fire_load_wakeup_0_will_fire & ((io_core_brupdate_b1_mispredict_mask & _GEN_189) == lit(0, width: 8)))
    mem_incoming_uop_0_br_mask <= (io_core_exe_0_req_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask))
    mem_incoming_uop_0_rob_idx <= io_core_exe_0_req_bits_uop_rob_idx
    mem_incoming_uop_0_ldq_idx <= io_core_exe_0_req_bits_uop_ldq_idx
    mem_incoming_uop_0_stq_idx <= io_core_exe_0_req_bits_uop_stq_idx
    mem_incoming_uop_0_pdst <= io_core_exe_0_req_bits_uop_pdst
    mem_incoming_uop_0_fp_val <= io_core_exe_0_req_bits_uop_fp_val
    mem_ldq_incoming_e_0_bits_uop_br_mask <= ((_GEN_97 >> (io_core_exe_0_req_bits_uop_ldq_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0] & (~io_core_brupdate_b1_resolve_mask))
    mem_ldq_incoming_e_0_bits_uop_stq_idx <= (_GEN_98 >> (io_core_exe_0_req_bits_uop_ldq_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0]
    mem_ldq_incoming_e_0_bits_uop_mem_size <= (_GEN_99 >> (io_core_exe_0_req_bits_uop_ldq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    mem_ldq_incoming_e_0_bits_st_dep_mask <= (_GEN_102 >> (io_core_exe_0_req_bits_uop_ldq_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0]
    _mem_stq_incoming_e_0_valid_135 = (io_core_brupdate_b1_mispredict_mask & (_GEN_29 >> (io_core_exe_0_req_bits_uop_stq_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0])
    mem_stq_incoming_e_0_valid <= ((_GEN_3 >> io_core_exe_0_req_bits_uop_stq_idx)[0] & (_mem_stq_incoming_e_0_valid_135 == lit(0, width: 8)))
    mem_stq_incoming_e_0_bits_uop_br_mask <= ((_GEN_29 >> (io_core_exe_0_req_bits_uop_stq_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0] & (~io_core_brupdate_b1_resolve_mask))
    mem_stq_incoming_e_0_bits_uop_rob_idx <= (_GEN_37 >> (io_core_exe_0_req_bits_uop_stq_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0]
    mem_stq_incoming_e_0_bits_uop_stq_idx <= (_GEN_39 >> (io_core_exe_0_req_bits_uop_stq_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0]
    mem_stq_incoming_e_0_bits_uop_mem_size <= (_GEN_56 >> (io_core_exe_0_req_bits_uop_stq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    mem_stq_incoming_e_0_bits_uop_is_amo <= (_GEN_61 >> io_core_exe_0_req_bits_uop_stq_idx)[0]
    mem_stq_incoming_e_0_bits_addr_valid <= (_GEN_87 >> io_core_exe_0_req_bits_uop_stq_idx)[0]
    mem_stq_incoming_e_0_bits_addr_is_virtual <= (_GEN_89 >> io_core_exe_0_req_bits_uop_stq_idx)[0]
    mem_stq_incoming_e_0_bits_data_valid <= (_GEN_90 >> io_core_exe_0_req_bits_uop_stq_idx)[0]
    mem_ldq_wakeup_e_bits_uop_br_mask <= (_GEN_189 & (~io_core_brupdate_b1_resolve_mask))
    mem_ldq_wakeup_e_bits_uop_stq_idx <= mem_ldq_wakeup_e_out_bits_uop_stq_idx
    mem_ldq_wakeup_e_bits_uop_mem_size <= mem_ldq_wakeup_e_out_bits_uop_mem_size
    mem_ldq_wakeup_e_bits_st_dep_mask <= mem_ldq_wakeup_e_out_bits_st_dep_mask
    mem_ldq_retry_e_bits_uop_br_mask <= (_GEN_127 & (~io_core_brupdate_b1_resolve_mask))
    mem_ldq_retry_e_bits_uop_stq_idx <= mem_ldq_retry_e_out_bits_uop_stq_idx
    mem_ldq_retry_e_bits_uop_mem_size <= mem_ldq_retry_e_out_bits_uop_mem_size
    mem_ldq_retry_e_bits_st_dep_mask <= (_GEN_102 >> (ldq_retry_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0]
    mem_stq_retry_e_valid <= (_GEN_185 & (_mem_stq_retry_e_out_valid_T == lit(0, width: 8)))
    mem_stq_retry_e_bits_uop_br_mask <= (_GEN_186 & (~io_core_brupdate_b1_resolve_mask))
    mem_stq_retry_e_bits_uop_rob_idx <= mem_stq_retry_e_out_bits_uop_rob_idx
    mem_stq_retry_e_bits_uop_stq_idx <= mem_stq_retry_e_out_bits_uop_stq_idx
    mem_stq_retry_e_bits_uop_mem_size <= mem_stq_retry_e_out_bits_uop_mem_size
    mem_stq_retry_e_bits_uop_is_amo <= mem_stq_retry_e_out_bits_uop_is_amo
    mem_stq_retry_e_bits_data_valid <= (_GEN_90 >> stq_retry_idx)[0]
    mem_stdf_uop_br_mask <= (io_core_fp_stdata_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask))
    mem_stdf_uop_rob_idx <= io_core_fp_stdata_bits_uop_rob_idx
    mem_stdf_uop_stq_idx <= io_core_fp_stdata_bits_uop_stq_idx
    mem_tlb_miss_0 <= exe_tlb_miss_0
    mem_tlb_uncacheable_0 <= (~_dtlb_io_resp_0_cacheable)
    mem_paddr_0 <= dmem_req_0_bits_addr
    _clr_bsy_rob_idx_0_136 = mux(fired_sfence_0, mem_incoming_uop_0_rob_idx, mux(fired_sta_retry_REG, mem_stq_retry_e_bits_uop_rob_idx, lit(0, width: 5)))
    clr_bsy_rob_idx_0 <= mux(((fired_stad_incoming_REG | fired_sta_incoming_REG) | fired_std_incoming_REG), mem_stq_incoming_e_0_bits_uop_rob_idx, _clr_bsy_rob_idx_0_136)
    _clr_bsy_brmask_0_137 = mux(fired_sta_retry_REG, (mem_stq_retry_e_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), lit(0, width: 8))
    _clr_bsy_brmask_0_138 = mux(fired_sfence_0, (mem_incoming_uop_0_br_mask & (~io_core_brupdate_b1_resolve_mask)), _clr_bsy_brmask_0_137)
    _clr_bsy_brmask_0_139 = mux(fired_std_incoming_REG, (mem_stq_incoming_e_0_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), _clr_bsy_brmask_0_138)
    _clr_bsy_brmask_0_140 = mux(fired_sta_incoming_REG, (mem_stq_incoming_e_0_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), _clr_bsy_brmask_0_139)
    clr_bsy_brmask_0 <= mux(fired_stad_incoming_REG, (mem_stq_incoming_e_0_bits_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), _clr_bsy_brmask_0_140)
    io_core_clr_bsy_0_valid_REG <= io_core_exception
    io_core_clr_bsy_0_valid_REG_1 <= io_core_exception
    io_core_clr_bsy_0_valid_REG_2 <= io_core_clr_bsy_0_valid_REG_1
    stdf_clr_bsy_rob_idx <= mux(fired_stdf_incoming, mem_stdf_uop_rob_idx, lit(0, width: 5))
    stdf_clr_bsy_brmask <= mux(fired_stdf_incoming, (mem_stdf_uop_br_mask & (~io_core_brupdate_b1_resolve_mask)), lit(0, width: 8))
    io_core_clr_bsy_1_valid_REG <= io_core_exception
    io_core_clr_bsy_1_valid_REG_1 <= io_core_exception
    io_core_clr_bsy_1_valid_REG_2 <= io_core_clr_bsy_1_valid_REG_1
    lcam_addr_REG <= exe_tlb_paddr_0
    lcam_addr_REG_1 <= io_dmem_release_bits_address
    lcam_ldq_idx_REG <= ldq_wakeup_idx
    lcam_ldq_idx_REG_1 <= ldq_retry_idx
    lcam_stq_idx_REG <= stq_retry_idx
    _s1_executing_loads_0_141 = ((((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & _GEN_195) & dmem_req_fire_0)
    s1_executing_loads_0 <= mux(will_fire_load_incoming_0_will_fire, (_GEN_202 & dmem_req_fire_0), mux(will_fire_load_retry_0_will_fire, (_GEN_209 & dmem_req_fire_0), _s1_executing_loads_0_141))
    _s1_executing_loads_1_142 = ((((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & _GEN_196) & dmem_req_fire_0)
    s1_executing_loads_1 <= mux(will_fire_load_incoming_0_will_fire, (_GEN_203 & dmem_req_fire_0), mux(will_fire_load_retry_0_will_fire, (_GEN_210 & dmem_req_fire_0), _s1_executing_loads_1_142))
    _s1_executing_loads_2_143 = ((((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & _GEN_197) & dmem_req_fire_0)
    s1_executing_loads_2 <= mux(will_fire_load_incoming_0_will_fire, (_GEN_204 & dmem_req_fire_0), mux(will_fire_load_retry_0_will_fire, (_GEN_211 & dmem_req_fire_0), _s1_executing_loads_2_143))
    _s1_executing_loads_3_144 = ((((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & _GEN_198) & dmem_req_fire_0)
    s1_executing_loads_3 <= mux(will_fire_load_incoming_0_will_fire, (_GEN_205 & dmem_req_fire_0), mux(will_fire_load_retry_0_will_fire, (_GEN_212 & dmem_req_fire_0), _s1_executing_loads_3_144))
    _s1_executing_loads_4_145 = ((((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & _GEN_199) & dmem_req_fire_0)
    s1_executing_loads_4 <= mux(will_fire_load_incoming_0_will_fire, (_GEN_206 & dmem_req_fire_0), mux(will_fire_load_retry_0_will_fire, (_GEN_213 & dmem_req_fire_0), _s1_executing_loads_4_145))
    _s1_executing_loads_5_146 = ((((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & _GEN_200) & dmem_req_fire_0)
    s1_executing_loads_5 <= mux(will_fire_load_incoming_0_will_fire, (_GEN_207 & dmem_req_fire_0), mux(will_fire_load_retry_0_will_fire, (_GEN_214 & dmem_req_fire_0), _s1_executing_loads_5_146))
    _s1_executing_loads_6_147 = ((((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & _GEN_201) & dmem_req_fire_0)
    s1_executing_loads_6 <= mux(will_fire_load_incoming_0_will_fire, (_GEN_208 & dmem_req_fire_0), mux(will_fire_load_retry_0_will_fire, (_GEN_215 & dmem_req_fire_0), _s1_executing_loads_6_147))
    _s1_executing_loads_7_148 = (((~will_fire_store_commit_0_will_fire) & will_fire_load_wakeup_0_will_fire) & reduce_and(ldq_wakeup_idx))
    _s1_executing_loads_7_149 = mux(will_fire_load_retry_0_will_fire, (reduce_and(ldq_retry_idx) & dmem_req_fire_0), (_s1_executing_loads_7_148 & dmem_req_fire_0))
    s1_executing_loads_7 <= mux(will_fire_load_incoming_0_will_fire, (reduce_and(io_core_exe_0_req_bits_uop_ldq_idx) & dmem_req_fire_0), _s1_executing_loads_7_149)
    wb_forward_valid_0 <= mem_forward_valid_0
    wb_forward_ldq_idx_0 <= lcam_ldq_idx_0
    wb_forward_ld_addr_0 <= lcam_addr_0
    wb_forward_stq_idx_0 <= _forwarding_age_logic_0_io_forwarding_idx
    older_nacked_REG <= nacking_loads_0
    io_dmem_s1_kill_0_REG <= dmem_req_fire_0
    older_nacked_REG_1 <= nacking_loads_1
    io_dmem_s1_kill_0_REG_1 <= dmem_req_fire_0
    older_nacked_REG_2 <= nacking_loads_2
    io_dmem_s1_kill_0_REG_2 <= dmem_req_fire_0
    older_nacked_REG_3 <= nacking_loads_3
    io_dmem_s1_kill_0_REG_3 <= dmem_req_fire_0
    older_nacked_REG_4 <= nacking_loads_4
    io_dmem_s1_kill_0_REG_4 <= dmem_req_fire_0
    older_nacked_REG_5 <= nacking_loads_5
    io_dmem_s1_kill_0_REG_5 <= dmem_req_fire_0
    older_nacked_REG_6 <= nacking_loads_6
    io_dmem_s1_kill_0_REG_6 <= dmem_req_fire_0
    older_nacked_REG_7 <= nacking_loads_7
    io_dmem_s1_kill_0_REG_7 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_8 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_9 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_10 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_11 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_12 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_13 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_14 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_15 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_16 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_17 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_18 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_19 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_20 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_21 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_22 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_23 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_24 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_25 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_26 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_27 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_28 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_29 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_30 <= dmem_req_fire_0
    io_dmem_s1_kill_0_REG_31 <= dmem_req_fire_0
    self.REG_1 <= io_core_exception
    _reg_2_150 = (((ldst_addr_matches_0_0 | ldst_addr_matches_0_1) | ldst_addr_matches_0_2) | ldst_addr_matches_0_3)
    _reg_2_151 = ((((_reg_2_150 | ldst_addr_matches_0_4) | ldst_addr_matches_0_5) | ldst_addr_matches_0_6) | ldst_addr_matches_0_7)
    self.REG_2 <= (_reg_2_151 & (~mem_forward_valid_0))
    _store_blocked_counter_152 = mux(reduce_and(store_blocked_counter), lit(15, width: 4), (store_blocked_counter + lit(1, width: 4)).resize(4))
    _store_blocked_counter_153 = mux((can_fire_store_commit_0 & (~will_fire_store_commit_0_will_fire)), _store_blocked_counter_152, store_blocked_counter)
    store_blocked_counter <= mux((will_fire_store_commit_0_will_fire | (~can_fire_store_commit_0)), lit(0, width: 4), _store_blocked_counter_153)
    r_xcpt_uop_br_mask <= (xcpt_uop_br_mask & (~io_core_brupdate_b1_resolve_mask))
    r_xcpt_uop_rob_idx <= mux(use_mem_xcpt, mem_xcpt_uops_0_rob_idx, (_GEN_135 >> (l_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0])
    r_xcpt_cause <= mux(use_mem_xcpt, cat(lit(0, width: 1), mem_xcpt_causes_0), lit(16, width: 5))
    r_xcpt_badvaddr <= mem_xcpt_vaddrs_0
    io_core_ld_miss_REG <= io_core_spec_ld_wakeup_0_valid_0
    spec_ld_succeed_REG <= io_core_spec_ld_wakeup_0_valid_0
    spec_ld_succeed_REG_1 <= mem_incoming_uop_0_ldq_idx
    hella_state <= mux(reset, lit(0, width: 3), (_GEN_713 >> (hella_state.resize(6) * lit(3, width: 6)).resize(6))[2..0])
    _live_store_mask_154 = cat(
      (stq_7_valid & reduce_or(_GEN_415)), (stq_6_valid & reduce_or(_GEN_413)),
      (stq_5_valid & reduce_or(_GEN_411)), (stq_4_valid & reduce_or(_GEN_409)),
      (stq_3_valid & reduce_or(_GEN_407)), (stq_2_valid & reduce_or(_GEN_405)),
      (stq_1_valid & reduce_or(_GEN_403)), (stq_0_valid & reduce_or(_GEN_401))
    )
    _live_store_mask_155 = (((dis_st_val.replicate(8) & (lit(1, width: 8) << stq_tail)) | next_live_store_mask) & (~_live_store_mask_154))
    _live_store_mask_156 = cat(
      ((_GEN_694 & (~reset)) & _GEN_710), ((_GEN_694 & (~reset)) & _GEN_708),
      ((_GEN_694 & (~reset)) & _GEN_706), ((_GEN_694 & (~reset)) & _GEN_704),
      ((_GEN_694 & (~reset)) & _GEN_702), ((_GEN_694 & (~reset)) & _GEN_700),
      ((_GEN_694 & (~reset)) & _GEN_698), ((_GEN_694 & (~reset)) & _GEN_696)
    )
    live_store_mask <= mux(reset, lit(0, width: 8), (_live_store_mask_155 & (~_live_store_mask_156)))
    _clr_bsy_valid_0_157 = ((io_core_brupdate_b1_mispredict_mask & mem_stq_incoming_e_0_bits_uop_br_mask) == lit(0, width: 8))
    _clr_bsy_valid_0_158 = (((mem_stq_incoming_e_0_valid & (~mem_tlb_miss_0)) & (~mem_stq_incoming_e_0_bits_uop_is_amo)) & _clr_bsy_valid_0_157)
    _clr_bsy_valid_0_159 = (((mem_stq_incoming_e_0_valid & mem_stq_incoming_e_0_bits_data_valid) & (~mem_tlb_miss_0)) & (~mem_stq_incoming_e_0_bits_uop_is_amo))
    _clr_bsy_valid_0_160 = ((mem_stq_incoming_e_0_valid & mem_stq_incoming_e_0_bits_addr_valid) & (~mem_stq_incoming_e_0_bits_addr_is_virtual))
    _clr_bsy_valid_0_161 = (((fired_sta_retry_REG & mem_stq_retry_e_valid) & mem_stq_retry_e_bits_data_valid) & (~mem_tlb_miss_0))
    _clr_bsy_valid_0_162 = ((_clr_bsy_valid_0_161 & (~mem_stq_retry_e_bits_uop_is_amo)) & ((io_core_brupdate_b1_mispredict_mask & mem_stq_retry_e_bits_uop_br_mask) == lit(0, width: 8)))
    _clr_bsy_valid_0_163 = mux(fired_std_incoming_REG, ((_clr_bsy_valid_0_160 & (~mem_stq_incoming_e_0_bits_uop_is_amo)) & _clr_bsy_valid_0_157), (fired_sfence_0 | _clr_bsy_valid_0_162))
    _clr_bsy_valid_0_164 = mux(fired_sta_incoming_REG, (_clr_bsy_valid_0_159 & _clr_bsy_valid_0_157), _clr_bsy_valid_0_163)
    clr_bsy_valid_0 <= mux(reset, lit(0, width: 1), mux(fired_stad_incoming_REG, _clr_bsy_valid_0_158, _clr_bsy_valid_0_164))
    _stdf_clr_bsy_valid_165 = ((fired_stdf_incoming & (_GEN_3 >> mem_stdf_uop_stq_idx)[0]) & (_GEN_87 >> mem_stdf_uop_stq_idx)[0])
    _stdf_clr_bsy_valid_166 = ((_stdf_clr_bsy_valid_165 & (~(_GEN_89 >> mem_stdf_uop_stq_idx)[0])) & (~(_GEN_61 >> mem_stdf_uop_stq_idx)[0]))
    _stdf_clr_bsy_valid_167 = (_stdf_clr_bsy_valid_166 & ((io_core_brupdate_b1_mispredict_mask & mem_stdf_uop_br_mask) == lit(0, width: 8)))
    stdf_clr_bsy_valid <= mux(reset, lit(0, width: 1), _stdf_clr_bsy_valid_167)
    _r_xcpt_valid_168 = (((ld_xcpt_valid | mem_xcpt_valids_0) & (~io_core_exception)) & ((io_core_brupdate_b1_mispredict_mask & xcpt_uop_br_mask) == lit(0, width: 8)))
    r_xcpt_valid <= mux(reset, lit(0, width: 1), _r_xcpt_valid_168)
  end

  behavior do
    _GEN_3 <= cat(
      stq_7_valid, stq_6_valid, stq_5_valid, stq_4_valid, stq_3_valid, stq_2_valid, stq_1_valid,
      stq_0_valid
    )
    _GEN_4 <= (_GEN_3 >> stq_execute_head)[0]
    _GEN_5 <= cat(
      stq_7_bits_uop_uopc, stq_6_bits_uop_uopc, stq_5_bits_uop_uopc, stq_4_bits_uop_uopc,
      stq_3_bits_uop_uopc, stq_2_bits_uop_uopc, stq_1_bits_uop_uopc, stq_0_bits_uop_uopc
    )
    _GEN_6 <= cat(
      stq_7_bits_uop_inst, stq_6_bits_uop_inst, stq_5_bits_uop_inst, stq_4_bits_uop_inst,
      stq_3_bits_uop_inst, stq_2_bits_uop_inst, stq_1_bits_uop_inst, stq_0_bits_uop_inst
    )
    _GEN_7 <= cat(
      stq_7_bits_uop_debug_inst, stq_6_bits_uop_debug_inst, stq_5_bits_uop_debug_inst,
      stq_4_bits_uop_debug_inst, stq_3_bits_uop_debug_inst, stq_2_bits_uop_debug_inst,
      stq_1_bits_uop_debug_inst, stq_0_bits_uop_debug_inst
    )
    _GEN_8 <= cat(
      stq_7_bits_uop_is_rvc, stq_6_bits_uop_is_rvc, stq_5_bits_uop_is_rvc, stq_4_bits_uop_is_rvc,
      stq_3_bits_uop_is_rvc, stq_2_bits_uop_is_rvc, stq_1_bits_uop_is_rvc, stq_0_bits_uop_is_rvc
    )
    _GEN_9 <= cat(
      stq_7_bits_uop_debug_pc, stq_6_bits_uop_debug_pc, stq_5_bits_uop_debug_pc,
      stq_4_bits_uop_debug_pc, stq_3_bits_uop_debug_pc, stq_2_bits_uop_debug_pc,
      stq_1_bits_uop_debug_pc, stq_0_bits_uop_debug_pc
    )
    _GEN_10 <= cat(
      stq_7_bits_uop_iq_type, stq_6_bits_uop_iq_type, stq_5_bits_uop_iq_type, stq_4_bits_uop_iq_type,
      stq_3_bits_uop_iq_type, stq_2_bits_uop_iq_type, stq_1_bits_uop_iq_type, stq_0_bits_uop_iq_type
    )
    _GEN_11 <= cat(
      stq_7_bits_uop_fu_code, stq_6_bits_uop_fu_code, stq_5_bits_uop_fu_code, stq_4_bits_uop_fu_code,
      stq_3_bits_uop_fu_code, stq_2_bits_uop_fu_code, stq_1_bits_uop_fu_code, stq_0_bits_uop_fu_code
    )
    _GEN_12 <= cat(
      stq_7_bits_uop_ctrl_br_type, stq_6_bits_uop_ctrl_br_type, stq_5_bits_uop_ctrl_br_type,
      stq_4_bits_uop_ctrl_br_type, stq_3_bits_uop_ctrl_br_type, stq_2_bits_uop_ctrl_br_type,
      stq_1_bits_uop_ctrl_br_type, stq_0_bits_uop_ctrl_br_type
    )
    _GEN_13 <= cat(
      stq_7_bits_uop_ctrl_op1_sel, stq_6_bits_uop_ctrl_op1_sel, stq_5_bits_uop_ctrl_op1_sel,
      stq_4_bits_uop_ctrl_op1_sel, stq_3_bits_uop_ctrl_op1_sel, stq_2_bits_uop_ctrl_op1_sel,
      stq_1_bits_uop_ctrl_op1_sel, stq_0_bits_uop_ctrl_op1_sel
    )
    _GEN_14 <= cat(
      stq_7_bits_uop_ctrl_op2_sel, stq_6_bits_uop_ctrl_op2_sel, stq_5_bits_uop_ctrl_op2_sel,
      stq_4_bits_uop_ctrl_op2_sel, stq_3_bits_uop_ctrl_op2_sel, stq_2_bits_uop_ctrl_op2_sel,
      stq_1_bits_uop_ctrl_op2_sel, stq_0_bits_uop_ctrl_op2_sel
    )
    _GEN_15 <= cat(
      stq_7_bits_uop_ctrl_imm_sel, stq_6_bits_uop_ctrl_imm_sel, stq_5_bits_uop_ctrl_imm_sel,
      stq_4_bits_uop_ctrl_imm_sel, stq_3_bits_uop_ctrl_imm_sel, stq_2_bits_uop_ctrl_imm_sel,
      stq_1_bits_uop_ctrl_imm_sel, stq_0_bits_uop_ctrl_imm_sel
    )
    _GEN_16 <= cat(
      stq_7_bits_uop_ctrl_op_fcn, stq_6_bits_uop_ctrl_op_fcn, stq_5_bits_uop_ctrl_op_fcn,
      stq_4_bits_uop_ctrl_op_fcn, stq_3_bits_uop_ctrl_op_fcn, stq_2_bits_uop_ctrl_op_fcn,
      stq_1_bits_uop_ctrl_op_fcn, stq_0_bits_uop_ctrl_op_fcn
    )
    _GEN_17 <= cat(
      stq_7_bits_uop_ctrl_fcn_dw, stq_6_bits_uop_ctrl_fcn_dw, stq_5_bits_uop_ctrl_fcn_dw,
      stq_4_bits_uop_ctrl_fcn_dw, stq_3_bits_uop_ctrl_fcn_dw, stq_2_bits_uop_ctrl_fcn_dw,
      stq_1_bits_uop_ctrl_fcn_dw, stq_0_bits_uop_ctrl_fcn_dw
    )
    _GEN_18 <= cat(
      stq_7_bits_uop_ctrl_csr_cmd, stq_6_bits_uop_ctrl_csr_cmd, stq_5_bits_uop_ctrl_csr_cmd,
      stq_4_bits_uop_ctrl_csr_cmd, stq_3_bits_uop_ctrl_csr_cmd, stq_2_bits_uop_ctrl_csr_cmd,
      stq_1_bits_uop_ctrl_csr_cmd, stq_0_bits_uop_ctrl_csr_cmd
    )
    _GEN_19 <= cat(
      stq_7_bits_uop_ctrl_is_load, stq_6_bits_uop_ctrl_is_load, stq_5_bits_uop_ctrl_is_load,
      stq_4_bits_uop_ctrl_is_load, stq_3_bits_uop_ctrl_is_load, stq_2_bits_uop_ctrl_is_load,
      stq_1_bits_uop_ctrl_is_load, stq_0_bits_uop_ctrl_is_load
    )
    _GEN_20 <= cat(
      stq_7_bits_uop_ctrl_is_sta, stq_6_bits_uop_ctrl_is_sta, stq_5_bits_uop_ctrl_is_sta,
      stq_4_bits_uop_ctrl_is_sta, stq_3_bits_uop_ctrl_is_sta, stq_2_bits_uop_ctrl_is_sta,
      stq_1_bits_uop_ctrl_is_sta, stq_0_bits_uop_ctrl_is_sta
    )
    _GEN_21 <= cat(
      stq_7_bits_uop_ctrl_is_std, stq_6_bits_uop_ctrl_is_std, stq_5_bits_uop_ctrl_is_std,
      stq_4_bits_uop_ctrl_is_std, stq_3_bits_uop_ctrl_is_std, stq_2_bits_uop_ctrl_is_std,
      stq_1_bits_uop_ctrl_is_std, stq_0_bits_uop_ctrl_is_std
    )
    _GEN_22 <= cat(
      stq_7_bits_uop_iw_state, stq_6_bits_uop_iw_state, stq_5_bits_uop_iw_state,
      stq_4_bits_uop_iw_state, stq_3_bits_uop_iw_state, stq_2_bits_uop_iw_state,
      stq_1_bits_uop_iw_state, stq_0_bits_uop_iw_state
    )
    _GEN_23 <= cat(
      stq_7_bits_uop_iw_p1_poisoned, stq_6_bits_uop_iw_p1_poisoned, stq_5_bits_uop_iw_p1_poisoned,
      stq_4_bits_uop_iw_p1_poisoned, stq_3_bits_uop_iw_p1_poisoned, stq_2_bits_uop_iw_p1_poisoned,
      stq_1_bits_uop_iw_p1_poisoned, stq_0_bits_uop_iw_p1_poisoned
    )
    _GEN_24 <= cat(
      stq_7_bits_uop_iw_p2_poisoned, stq_6_bits_uop_iw_p2_poisoned, stq_5_bits_uop_iw_p2_poisoned,
      stq_4_bits_uop_iw_p2_poisoned, stq_3_bits_uop_iw_p2_poisoned, stq_2_bits_uop_iw_p2_poisoned,
      stq_1_bits_uop_iw_p2_poisoned, stq_0_bits_uop_iw_p2_poisoned
    )
    _GEN_25 <= cat(
      stq_7_bits_uop_is_br, stq_6_bits_uop_is_br, stq_5_bits_uop_is_br, stq_4_bits_uop_is_br,
      stq_3_bits_uop_is_br, stq_2_bits_uop_is_br, stq_1_bits_uop_is_br, stq_0_bits_uop_is_br
    )
    _GEN_26 <= cat(
      stq_7_bits_uop_is_jalr, stq_6_bits_uop_is_jalr, stq_5_bits_uop_is_jalr, stq_4_bits_uop_is_jalr,
      stq_3_bits_uop_is_jalr, stq_2_bits_uop_is_jalr, stq_1_bits_uop_is_jalr, stq_0_bits_uop_is_jalr
    )
    _GEN_27 <= cat(
      stq_7_bits_uop_is_jal, stq_6_bits_uop_is_jal, stq_5_bits_uop_is_jal, stq_4_bits_uop_is_jal,
      stq_3_bits_uop_is_jal, stq_2_bits_uop_is_jal, stq_1_bits_uop_is_jal, stq_0_bits_uop_is_jal
    )
    _GEN_28 <= cat(
      stq_7_bits_uop_is_sfb, stq_6_bits_uop_is_sfb, stq_5_bits_uop_is_sfb, stq_4_bits_uop_is_sfb,
      stq_3_bits_uop_is_sfb, stq_2_bits_uop_is_sfb, stq_1_bits_uop_is_sfb, stq_0_bits_uop_is_sfb
    )
    _GEN_29 <= cat(
      stq_7_bits_uop_br_mask, stq_6_bits_uop_br_mask, stq_5_bits_uop_br_mask, stq_4_bits_uop_br_mask,
      stq_3_bits_uop_br_mask, stq_2_bits_uop_br_mask, stq_1_bits_uop_br_mask, stq_0_bits_uop_br_mask
    )
    _GEN_30 <= cat(
      stq_7_bits_uop_br_tag, stq_6_bits_uop_br_tag, stq_5_bits_uop_br_tag, stq_4_bits_uop_br_tag,
      stq_3_bits_uop_br_tag, stq_2_bits_uop_br_tag, stq_1_bits_uop_br_tag, stq_0_bits_uop_br_tag
    )
    _GEN_31 <= cat(
      stq_7_bits_uop_ftq_idx, stq_6_bits_uop_ftq_idx, stq_5_bits_uop_ftq_idx, stq_4_bits_uop_ftq_idx,
      stq_3_bits_uop_ftq_idx, stq_2_bits_uop_ftq_idx, stq_1_bits_uop_ftq_idx, stq_0_bits_uop_ftq_idx
    )
    _GEN_32 <= cat(
      stq_7_bits_uop_edge_inst, stq_6_bits_uop_edge_inst, stq_5_bits_uop_edge_inst,
      stq_4_bits_uop_edge_inst, stq_3_bits_uop_edge_inst, stq_2_bits_uop_edge_inst,
      stq_1_bits_uop_edge_inst, stq_0_bits_uop_edge_inst
    )
    _GEN_33 <= cat(
      stq_7_bits_uop_pc_lob, stq_6_bits_uop_pc_lob, stq_5_bits_uop_pc_lob, stq_4_bits_uop_pc_lob,
      stq_3_bits_uop_pc_lob, stq_2_bits_uop_pc_lob, stq_1_bits_uop_pc_lob, stq_0_bits_uop_pc_lob
    )
    _GEN_34 <= cat(
      stq_7_bits_uop_taken, stq_6_bits_uop_taken, stq_5_bits_uop_taken, stq_4_bits_uop_taken,
      stq_3_bits_uop_taken, stq_2_bits_uop_taken, stq_1_bits_uop_taken, stq_0_bits_uop_taken
    )
    _GEN_35 <= cat(
      stq_7_bits_uop_imm_packed, stq_6_bits_uop_imm_packed, stq_5_bits_uop_imm_packed,
      stq_4_bits_uop_imm_packed, stq_3_bits_uop_imm_packed, stq_2_bits_uop_imm_packed,
      stq_1_bits_uop_imm_packed, stq_0_bits_uop_imm_packed
    )
    _GEN_36 <= cat(
      stq_7_bits_uop_csr_addr, stq_6_bits_uop_csr_addr, stq_5_bits_uop_csr_addr,
      stq_4_bits_uop_csr_addr, stq_3_bits_uop_csr_addr, stq_2_bits_uop_csr_addr,
      stq_1_bits_uop_csr_addr, stq_0_bits_uop_csr_addr
    )
    _GEN_37 <= cat(
      stq_7_bits_uop_rob_idx, stq_6_bits_uop_rob_idx, stq_5_bits_uop_rob_idx, stq_4_bits_uop_rob_idx,
      stq_3_bits_uop_rob_idx, stq_2_bits_uop_rob_idx, stq_1_bits_uop_rob_idx, stq_0_bits_uop_rob_idx
    )
    _GEN_38 <= cat(
      stq_7_bits_uop_ldq_idx, stq_6_bits_uop_ldq_idx, stq_5_bits_uop_ldq_idx, stq_4_bits_uop_ldq_idx,
      stq_3_bits_uop_ldq_idx, stq_2_bits_uop_ldq_idx, stq_1_bits_uop_ldq_idx, stq_0_bits_uop_ldq_idx
    )
    _GEN_39 <= cat(
      stq_7_bits_uop_stq_idx, stq_6_bits_uop_stq_idx, stq_5_bits_uop_stq_idx, stq_4_bits_uop_stq_idx,
      stq_3_bits_uop_stq_idx, stq_2_bits_uop_stq_idx, stq_1_bits_uop_stq_idx, stq_0_bits_uop_stq_idx
    )
    _GEN_40 <= cat(
      stq_7_bits_uop_rxq_idx, stq_6_bits_uop_rxq_idx, stq_5_bits_uop_rxq_idx, stq_4_bits_uop_rxq_idx,
      stq_3_bits_uop_rxq_idx, stq_2_bits_uop_rxq_idx, stq_1_bits_uop_rxq_idx, stq_0_bits_uop_rxq_idx
    )
    _GEN_41 <= cat(
      stq_7_bits_uop_pdst, stq_6_bits_uop_pdst, stq_5_bits_uop_pdst, stq_4_bits_uop_pdst,
      stq_3_bits_uop_pdst, stq_2_bits_uop_pdst, stq_1_bits_uop_pdst, stq_0_bits_uop_pdst
    )
    _GEN_42 <= cat(
      stq_7_bits_uop_prs1, stq_6_bits_uop_prs1, stq_5_bits_uop_prs1, stq_4_bits_uop_prs1,
      stq_3_bits_uop_prs1, stq_2_bits_uop_prs1, stq_1_bits_uop_prs1, stq_0_bits_uop_prs1
    )
    _GEN_43 <= cat(
      stq_7_bits_uop_prs2, stq_6_bits_uop_prs2, stq_5_bits_uop_prs2, stq_4_bits_uop_prs2,
      stq_3_bits_uop_prs2, stq_2_bits_uop_prs2, stq_1_bits_uop_prs2, stq_0_bits_uop_prs2
    )
    _GEN_44 <= cat(
      stq_7_bits_uop_prs3, stq_6_bits_uop_prs3, stq_5_bits_uop_prs3, stq_4_bits_uop_prs3,
      stq_3_bits_uop_prs3, stq_2_bits_uop_prs3, stq_1_bits_uop_prs3, stq_0_bits_uop_prs3
    )
    _GEN_45 <= cat(
      stq_7_bits_uop_ppred, stq_6_bits_uop_ppred, stq_5_bits_uop_ppred, stq_4_bits_uop_ppred,
      stq_3_bits_uop_ppred, stq_2_bits_uop_ppred, stq_1_bits_uop_ppred, stq_0_bits_uop_ppred
    )
    _GEN_46 <= cat(
      stq_7_bits_uop_prs1_busy, stq_6_bits_uop_prs1_busy, stq_5_bits_uop_prs1_busy,
      stq_4_bits_uop_prs1_busy, stq_3_bits_uop_prs1_busy, stq_2_bits_uop_prs1_busy,
      stq_1_bits_uop_prs1_busy, stq_0_bits_uop_prs1_busy
    )
    _GEN_47 <= cat(
      stq_7_bits_uop_prs2_busy, stq_6_bits_uop_prs2_busy, stq_5_bits_uop_prs2_busy,
      stq_4_bits_uop_prs2_busy, stq_3_bits_uop_prs2_busy, stq_2_bits_uop_prs2_busy,
      stq_1_bits_uop_prs2_busy, stq_0_bits_uop_prs2_busy
    )
    _GEN_48 <= cat(
      stq_7_bits_uop_prs3_busy, stq_6_bits_uop_prs3_busy, stq_5_bits_uop_prs3_busy,
      stq_4_bits_uop_prs3_busy, stq_3_bits_uop_prs3_busy, stq_2_bits_uop_prs3_busy,
      stq_1_bits_uop_prs3_busy, stq_0_bits_uop_prs3_busy
    )
    _GEN_49 <= cat(
      stq_7_bits_uop_ppred_busy, stq_6_bits_uop_ppred_busy, stq_5_bits_uop_ppred_busy,
      stq_4_bits_uop_ppred_busy, stq_3_bits_uop_ppred_busy, stq_2_bits_uop_ppred_busy,
      stq_1_bits_uop_ppred_busy, stq_0_bits_uop_ppred_busy
    )
    _GEN_50 <= cat(
      stq_7_bits_uop_stale_pdst, stq_6_bits_uop_stale_pdst, stq_5_bits_uop_stale_pdst,
      stq_4_bits_uop_stale_pdst, stq_3_bits_uop_stale_pdst, stq_2_bits_uop_stale_pdst,
      stq_1_bits_uop_stale_pdst, stq_0_bits_uop_stale_pdst
    )
    _GEN_51 <= cat(
      stq_7_bits_uop_exception, stq_6_bits_uop_exception, stq_5_bits_uop_exception,
      stq_4_bits_uop_exception, stq_3_bits_uop_exception, stq_2_bits_uop_exception,
      stq_1_bits_uop_exception, stq_0_bits_uop_exception
    )
    _GEN_52 <= (_GEN_51 >> stq_execute_head)[0]
    _GEN_53 <= cat(
      stq_7_bits_uop_exc_cause, stq_6_bits_uop_exc_cause, stq_5_bits_uop_exc_cause,
      stq_4_bits_uop_exc_cause, stq_3_bits_uop_exc_cause, stq_2_bits_uop_exc_cause,
      stq_1_bits_uop_exc_cause, stq_0_bits_uop_exc_cause
    )
    _GEN_54 <= cat(
      stq_7_bits_uop_bypassable, stq_6_bits_uop_bypassable, stq_5_bits_uop_bypassable,
      stq_4_bits_uop_bypassable, stq_3_bits_uop_bypassable, stq_2_bits_uop_bypassable,
      stq_1_bits_uop_bypassable, stq_0_bits_uop_bypassable
    )
    _GEN_55 <= cat(
      stq_7_bits_uop_mem_cmd, stq_6_bits_uop_mem_cmd, stq_5_bits_uop_mem_cmd, stq_4_bits_uop_mem_cmd,
      stq_3_bits_uop_mem_cmd, stq_2_bits_uop_mem_cmd, stq_1_bits_uop_mem_cmd, stq_0_bits_uop_mem_cmd
    )
    _GEN_56 <= cat(
      stq_7_bits_uop_mem_size, stq_6_bits_uop_mem_size, stq_5_bits_uop_mem_size,
      stq_4_bits_uop_mem_size, stq_3_bits_uop_mem_size, stq_2_bits_uop_mem_size,
      stq_1_bits_uop_mem_size, stq_0_bits_uop_mem_size
    )
    dmem_req_0_bits_data_size <= (_GEN_56 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    _GEN_57 <= cat(
      stq_7_bits_uop_mem_signed, stq_6_bits_uop_mem_signed, stq_5_bits_uop_mem_signed,
      stq_4_bits_uop_mem_signed, stq_3_bits_uop_mem_signed, stq_2_bits_uop_mem_signed,
      stq_1_bits_uop_mem_signed, stq_0_bits_uop_mem_signed
    )
    _GEN_58 <= cat(
      stq_7_bits_uop_is_fence, stq_6_bits_uop_is_fence, stq_5_bits_uop_is_fence,
      stq_4_bits_uop_is_fence, stq_3_bits_uop_is_fence, stq_2_bits_uop_is_fence,
      stq_1_bits_uop_is_fence, stq_0_bits_uop_is_fence
    )
    _GEN_59 <= (_GEN_58 >> stq_execute_head)[0]
    _GEN_60 <= cat(
      stq_7_bits_uop_is_fencei, stq_6_bits_uop_is_fencei, stq_5_bits_uop_is_fencei,
      stq_4_bits_uop_is_fencei, stq_3_bits_uop_is_fencei, stq_2_bits_uop_is_fencei,
      stq_1_bits_uop_is_fencei, stq_0_bits_uop_is_fencei
    )
    _GEN_61 <= cat(
      stq_7_bits_uop_is_amo, stq_6_bits_uop_is_amo, stq_5_bits_uop_is_amo, stq_4_bits_uop_is_amo,
      stq_3_bits_uop_is_amo, stq_2_bits_uop_is_amo, stq_1_bits_uop_is_amo, stq_0_bits_uop_is_amo
    )
    _GEN_62 <= (_GEN_61 >> stq_execute_head)[0]
    _GEN_63 <= cat(
      stq_7_bits_uop_uses_ldq, stq_6_bits_uop_uses_ldq, stq_5_bits_uop_uses_ldq,
      stq_4_bits_uop_uses_ldq, stq_3_bits_uop_uses_ldq, stq_2_bits_uop_uses_ldq,
      stq_1_bits_uop_uses_ldq, stq_0_bits_uop_uses_ldq
    )
    _GEN_64 <= cat(
      stq_7_bits_uop_uses_stq, stq_6_bits_uop_uses_stq, stq_5_bits_uop_uses_stq,
      stq_4_bits_uop_uses_stq, stq_3_bits_uop_uses_stq, stq_2_bits_uop_uses_stq,
      stq_1_bits_uop_uses_stq, stq_0_bits_uop_uses_stq
    )
    _GEN_65 <= cat(
      stq_7_bits_uop_is_sys_pc2epc, stq_6_bits_uop_is_sys_pc2epc, stq_5_bits_uop_is_sys_pc2epc,
      stq_4_bits_uop_is_sys_pc2epc, stq_3_bits_uop_is_sys_pc2epc, stq_2_bits_uop_is_sys_pc2epc,
      stq_1_bits_uop_is_sys_pc2epc, stq_0_bits_uop_is_sys_pc2epc
    )
    _GEN_66 <= cat(
      stq_7_bits_uop_is_unique, stq_6_bits_uop_is_unique, stq_5_bits_uop_is_unique,
      stq_4_bits_uop_is_unique, stq_3_bits_uop_is_unique, stq_2_bits_uop_is_unique,
      stq_1_bits_uop_is_unique, stq_0_bits_uop_is_unique
    )
    _GEN_67 <= cat(
      stq_7_bits_uop_flush_on_commit, stq_6_bits_uop_flush_on_commit, stq_5_bits_uop_flush_on_commit,
      stq_4_bits_uop_flush_on_commit, stq_3_bits_uop_flush_on_commit, stq_2_bits_uop_flush_on_commit,
      stq_1_bits_uop_flush_on_commit, stq_0_bits_uop_flush_on_commit
    )
    _GEN_68 <= cat(
      stq_7_bits_uop_ldst_is_rs1, stq_6_bits_uop_ldst_is_rs1, stq_5_bits_uop_ldst_is_rs1,
      stq_4_bits_uop_ldst_is_rs1, stq_3_bits_uop_ldst_is_rs1, stq_2_bits_uop_ldst_is_rs1,
      stq_1_bits_uop_ldst_is_rs1, stq_0_bits_uop_ldst_is_rs1
    )
    _GEN_69 <= cat(
      stq_7_bits_uop_ldst, stq_6_bits_uop_ldst, stq_5_bits_uop_ldst, stq_4_bits_uop_ldst,
      stq_3_bits_uop_ldst, stq_2_bits_uop_ldst, stq_1_bits_uop_ldst, stq_0_bits_uop_ldst
    )
    _GEN_70 <= cat(
      stq_7_bits_uop_lrs1, stq_6_bits_uop_lrs1, stq_5_bits_uop_lrs1, stq_4_bits_uop_lrs1,
      stq_3_bits_uop_lrs1, stq_2_bits_uop_lrs1, stq_1_bits_uop_lrs1, stq_0_bits_uop_lrs1
    )
    _GEN_71 <= cat(
      stq_7_bits_uop_lrs2, stq_6_bits_uop_lrs2, stq_5_bits_uop_lrs2, stq_4_bits_uop_lrs2,
      stq_3_bits_uop_lrs2, stq_2_bits_uop_lrs2, stq_1_bits_uop_lrs2, stq_0_bits_uop_lrs2
    )
    _GEN_72 <= cat(
      stq_7_bits_uop_lrs3, stq_6_bits_uop_lrs3, stq_5_bits_uop_lrs3, stq_4_bits_uop_lrs3,
      stq_3_bits_uop_lrs3, stq_2_bits_uop_lrs3, stq_1_bits_uop_lrs3, stq_0_bits_uop_lrs3
    )
    _GEN_73 <= cat(
      stq_7_bits_uop_ldst_val, stq_6_bits_uop_ldst_val, stq_5_bits_uop_ldst_val,
      stq_4_bits_uop_ldst_val, stq_3_bits_uop_ldst_val, stq_2_bits_uop_ldst_val,
      stq_1_bits_uop_ldst_val, stq_0_bits_uop_ldst_val
    )
    _GEN_74 <= cat(
      stq_7_bits_uop_dst_rtype, stq_6_bits_uop_dst_rtype, stq_5_bits_uop_dst_rtype,
      stq_4_bits_uop_dst_rtype, stq_3_bits_uop_dst_rtype, stq_2_bits_uop_dst_rtype,
      stq_1_bits_uop_dst_rtype, stq_0_bits_uop_dst_rtype
    )
    _GEN_75 <= cat(
      stq_7_bits_uop_lrs1_rtype, stq_6_bits_uop_lrs1_rtype, stq_5_bits_uop_lrs1_rtype,
      stq_4_bits_uop_lrs1_rtype, stq_3_bits_uop_lrs1_rtype, stq_2_bits_uop_lrs1_rtype,
      stq_1_bits_uop_lrs1_rtype, stq_0_bits_uop_lrs1_rtype
    )
    _GEN_76 <= cat(
      stq_7_bits_uop_lrs2_rtype, stq_6_bits_uop_lrs2_rtype, stq_5_bits_uop_lrs2_rtype,
      stq_4_bits_uop_lrs2_rtype, stq_3_bits_uop_lrs2_rtype, stq_2_bits_uop_lrs2_rtype,
      stq_1_bits_uop_lrs2_rtype, stq_0_bits_uop_lrs2_rtype
    )
    _GEN_77 <= cat(
      stq_7_bits_uop_frs3_en, stq_6_bits_uop_frs3_en, stq_5_bits_uop_frs3_en, stq_4_bits_uop_frs3_en,
      stq_3_bits_uop_frs3_en, stq_2_bits_uop_frs3_en, stq_1_bits_uop_frs3_en, stq_0_bits_uop_frs3_en
    )
    _GEN_78 <= cat(
      stq_7_bits_uop_fp_val, stq_6_bits_uop_fp_val, stq_5_bits_uop_fp_val, stq_4_bits_uop_fp_val,
      stq_3_bits_uop_fp_val, stq_2_bits_uop_fp_val, stq_1_bits_uop_fp_val, stq_0_bits_uop_fp_val
    )
    _GEN_79 <= cat(
      stq_7_bits_uop_fp_single, stq_6_bits_uop_fp_single, stq_5_bits_uop_fp_single,
      stq_4_bits_uop_fp_single, stq_3_bits_uop_fp_single, stq_2_bits_uop_fp_single,
      stq_1_bits_uop_fp_single, stq_0_bits_uop_fp_single
    )
    _GEN_80 <= cat(
      stq_7_bits_uop_xcpt_pf_if, stq_6_bits_uop_xcpt_pf_if, stq_5_bits_uop_xcpt_pf_if,
      stq_4_bits_uop_xcpt_pf_if, stq_3_bits_uop_xcpt_pf_if, stq_2_bits_uop_xcpt_pf_if,
      stq_1_bits_uop_xcpt_pf_if, stq_0_bits_uop_xcpt_pf_if
    )
    _GEN_81 <= cat(
      stq_7_bits_uop_xcpt_ae_if, stq_6_bits_uop_xcpt_ae_if, stq_5_bits_uop_xcpt_ae_if,
      stq_4_bits_uop_xcpt_ae_if, stq_3_bits_uop_xcpt_ae_if, stq_2_bits_uop_xcpt_ae_if,
      stq_1_bits_uop_xcpt_ae_if, stq_0_bits_uop_xcpt_ae_if
    )
    _GEN_82 <= cat(
      stq_7_bits_uop_xcpt_ma_if, stq_6_bits_uop_xcpt_ma_if, stq_5_bits_uop_xcpt_ma_if,
      stq_4_bits_uop_xcpt_ma_if, stq_3_bits_uop_xcpt_ma_if, stq_2_bits_uop_xcpt_ma_if,
      stq_1_bits_uop_xcpt_ma_if, stq_0_bits_uop_xcpt_ma_if
    )
    _GEN_83 <= cat(
      stq_7_bits_uop_bp_debug_if, stq_6_bits_uop_bp_debug_if, stq_5_bits_uop_bp_debug_if,
      stq_4_bits_uop_bp_debug_if, stq_3_bits_uop_bp_debug_if, stq_2_bits_uop_bp_debug_if,
      stq_1_bits_uop_bp_debug_if, stq_0_bits_uop_bp_debug_if
    )
    _GEN_84 <= cat(
      stq_7_bits_uop_bp_xcpt_if, stq_6_bits_uop_bp_xcpt_if, stq_5_bits_uop_bp_xcpt_if,
      stq_4_bits_uop_bp_xcpt_if, stq_3_bits_uop_bp_xcpt_if, stq_2_bits_uop_bp_xcpt_if,
      stq_1_bits_uop_bp_xcpt_if, stq_0_bits_uop_bp_xcpt_if
    )
    _GEN_85 <= cat(
      stq_7_bits_uop_debug_fsrc, stq_6_bits_uop_debug_fsrc, stq_5_bits_uop_debug_fsrc,
      stq_4_bits_uop_debug_fsrc, stq_3_bits_uop_debug_fsrc, stq_2_bits_uop_debug_fsrc,
      stq_1_bits_uop_debug_fsrc, stq_0_bits_uop_debug_fsrc
    )
    _GEN_86 <= cat(
      stq_7_bits_uop_debug_tsrc, stq_6_bits_uop_debug_tsrc, stq_5_bits_uop_debug_tsrc,
      stq_4_bits_uop_debug_tsrc, stq_3_bits_uop_debug_tsrc, stq_2_bits_uop_debug_tsrc,
      stq_1_bits_uop_debug_tsrc, stq_0_bits_uop_debug_tsrc
    )
    _GEN_87 <= cat(
      stq_7_bits_addr_valid, stq_6_bits_addr_valid, stq_5_bits_addr_valid, stq_4_bits_addr_valid,
      stq_3_bits_addr_valid, stq_2_bits_addr_valid, stq_1_bits_addr_valid, stq_0_bits_addr_valid
    )
    _GEN_88 <= cat(
      stq_7_bits_addr_bits, stq_6_bits_addr_bits, stq_5_bits_addr_bits, stq_4_bits_addr_bits,
      stq_3_bits_addr_bits, stq_2_bits_addr_bits, stq_1_bits_addr_bits, stq_0_bits_addr_bits
    )
    _GEN_89 <= cat(
      stq_7_bits_addr_is_virtual, stq_6_bits_addr_is_virtual, stq_5_bits_addr_is_virtual,
      stq_4_bits_addr_is_virtual, stq_3_bits_addr_is_virtual, stq_2_bits_addr_is_virtual,
      stq_1_bits_addr_is_virtual, stq_0_bits_addr_is_virtual
    )
    _GEN_90 <= cat(
      stq_7_bits_data_valid, stq_6_bits_data_valid, stq_5_bits_data_valid, stq_4_bits_data_valid,
      stq_3_bits_data_valid, stq_2_bits_data_valid, stq_1_bits_data_valid, stq_0_bits_data_valid
    )
    _GEN_91 <= cat(
      stq_7_bits_data_bits, stq_6_bits_data_bits, stq_5_bits_data_bits, stq_4_bits_data_bits,
      stq_3_bits_data_bits, stq_2_bits_data_bits, stq_1_bits_data_bits, stq_0_bits_data_bits
    )
    _GEN_92 <= (_GEN_91 >> (stq_execute_head.resize(10) * lit(64, width: 10)).resize(10))[63..0]
    _GEN_93 <= cat(
      stq_7_bits_committed, stq_6_bits_committed, stq_5_bits_committed, stq_4_bits_committed,
      stq_3_bits_committed, stq_2_bits_committed, stq_1_bits_committed, stq_0_bits_committed
    )
    _GEN_94 <= (ldq_tail + lit(1, width: 3)).resize(3)
    _GEN_95 <= (stq_tail + lit(1, width: 3)).resize(3)
    dis_ld_val <= ((io_core_dis_uops_0_valid & io_core_dis_uops_0_bits_uses_ldq) & (~io_core_dis_uops_0_bits_exception))
    dis_st_val <= ((io_core_dis_uops_0_valid & io_core_dis_uops_0_bits_uses_stq) & (~io_core_dis_uops_0_bits_exception))
    _GEN_96 <= cat(
      ldq_7_valid, ldq_6_valid, ldq_5_valid, ldq_4_valid, ldq_3_valid, ldq_2_valid, ldq_1_valid,
      ldq_0_valid
    )
    _GEN_97 <= cat(
      ldq_7_bits_uop_br_mask, ldq_6_bits_uop_br_mask, ldq_5_bits_uop_br_mask, ldq_4_bits_uop_br_mask,
      ldq_3_bits_uop_br_mask, ldq_2_bits_uop_br_mask, ldq_1_bits_uop_br_mask, ldq_0_bits_uop_br_mask
    )
    _GEN_98 <= cat(
      ldq_7_bits_uop_stq_idx, ldq_6_bits_uop_stq_idx, ldq_5_bits_uop_stq_idx, ldq_4_bits_uop_stq_idx,
      ldq_3_bits_uop_stq_idx, ldq_2_bits_uop_stq_idx, ldq_1_bits_uop_stq_idx, ldq_0_bits_uop_stq_idx
    )
    _GEN_99 <= cat(
      ldq_7_bits_uop_mem_size, ldq_6_bits_uop_mem_size, ldq_5_bits_uop_mem_size,
      ldq_4_bits_uop_mem_size, ldq_3_bits_uop_mem_size, ldq_2_bits_uop_mem_size,
      ldq_1_bits_uop_mem_size, ldq_0_bits_uop_mem_size
    )
    _GEN_100 <= cat(
      ldq_7_bits_addr_valid, ldq_6_bits_addr_valid, ldq_5_bits_addr_valid, ldq_4_bits_addr_valid,
      ldq_3_bits_addr_valid, ldq_2_bits_addr_valid, ldq_1_bits_addr_valid, ldq_0_bits_addr_valid
    )
    _GEN_101 <= cat(
      ldq_7_bits_executed, ldq_6_bits_executed, ldq_5_bits_executed, ldq_4_bits_executed,
      ldq_3_bits_executed, ldq_2_bits_executed, ldq_1_bits_executed, ldq_0_bits_executed
    )
    _GEN_102 <= cat(
      ldq_7_bits_st_dep_mask, ldq_6_bits_st_dep_mask, ldq_5_bits_st_dep_mask, ldq_4_bits_st_dep_mask,
      ldq_3_bits_st_dep_mask, ldq_2_bits_st_dep_mask, ldq_1_bits_st_dep_mask, ldq_0_bits_st_dep_mask
    )
    will_fire_load_incoming_0_will_fire <= (io_core_exe_0_req_valid & io_core_exe_0_req_bits_uop_ctrl_is_load)
    _can_fire_sta_incoming_T <= (io_core_exe_0_req_valid & io_core_exe_0_req_bits_uop_ctrl_is_sta)
    _GEN_103 <= cat(
      ldq_7_bits_uop_uopc, ldq_6_bits_uop_uopc, ldq_5_bits_uop_uopc, ldq_4_bits_uop_uopc,
      ldq_3_bits_uop_uopc, ldq_2_bits_uop_uopc, ldq_1_bits_uop_uopc, ldq_0_bits_uop_uopc
    )
    _GEN_104 <= cat(
      ldq_7_bits_uop_inst, ldq_6_bits_uop_inst, ldq_5_bits_uop_inst, ldq_4_bits_uop_inst,
      ldq_3_bits_uop_inst, ldq_2_bits_uop_inst, ldq_1_bits_uop_inst, ldq_0_bits_uop_inst
    )
    _GEN_105 <= cat(
      ldq_7_bits_uop_debug_inst, ldq_6_bits_uop_debug_inst, ldq_5_bits_uop_debug_inst,
      ldq_4_bits_uop_debug_inst, ldq_3_bits_uop_debug_inst, ldq_2_bits_uop_debug_inst,
      ldq_1_bits_uop_debug_inst, ldq_0_bits_uop_debug_inst
    )
    _GEN_106 <= cat(
      ldq_7_bits_uop_is_rvc, ldq_6_bits_uop_is_rvc, ldq_5_bits_uop_is_rvc, ldq_4_bits_uop_is_rvc,
      ldq_3_bits_uop_is_rvc, ldq_2_bits_uop_is_rvc, ldq_1_bits_uop_is_rvc, ldq_0_bits_uop_is_rvc
    )
    _GEN_107 <= cat(
      ldq_7_bits_uop_debug_pc, ldq_6_bits_uop_debug_pc, ldq_5_bits_uop_debug_pc,
      ldq_4_bits_uop_debug_pc, ldq_3_bits_uop_debug_pc, ldq_2_bits_uop_debug_pc,
      ldq_1_bits_uop_debug_pc, ldq_0_bits_uop_debug_pc
    )
    _GEN_108 <= cat(
      ldq_7_bits_uop_iq_type, ldq_6_bits_uop_iq_type, ldq_5_bits_uop_iq_type, ldq_4_bits_uop_iq_type,
      ldq_3_bits_uop_iq_type, ldq_2_bits_uop_iq_type, ldq_1_bits_uop_iq_type, ldq_0_bits_uop_iq_type
    )
    _GEN_109 <= cat(
      ldq_7_bits_uop_fu_code, ldq_6_bits_uop_fu_code, ldq_5_bits_uop_fu_code, ldq_4_bits_uop_fu_code,
      ldq_3_bits_uop_fu_code, ldq_2_bits_uop_fu_code, ldq_1_bits_uop_fu_code, ldq_0_bits_uop_fu_code
    )
    _GEN_110 <= cat(
      ldq_7_bits_uop_ctrl_br_type, ldq_6_bits_uop_ctrl_br_type, ldq_5_bits_uop_ctrl_br_type,
      ldq_4_bits_uop_ctrl_br_type, ldq_3_bits_uop_ctrl_br_type, ldq_2_bits_uop_ctrl_br_type,
      ldq_1_bits_uop_ctrl_br_type, ldq_0_bits_uop_ctrl_br_type
    )
    _GEN_111 <= cat(
      ldq_7_bits_uop_ctrl_op1_sel, ldq_6_bits_uop_ctrl_op1_sel, ldq_5_bits_uop_ctrl_op1_sel,
      ldq_4_bits_uop_ctrl_op1_sel, ldq_3_bits_uop_ctrl_op1_sel, ldq_2_bits_uop_ctrl_op1_sel,
      ldq_1_bits_uop_ctrl_op1_sel, ldq_0_bits_uop_ctrl_op1_sel
    )
    _GEN_112 <= cat(
      ldq_7_bits_uop_ctrl_op2_sel, ldq_6_bits_uop_ctrl_op2_sel, ldq_5_bits_uop_ctrl_op2_sel,
      ldq_4_bits_uop_ctrl_op2_sel, ldq_3_bits_uop_ctrl_op2_sel, ldq_2_bits_uop_ctrl_op2_sel,
      ldq_1_bits_uop_ctrl_op2_sel, ldq_0_bits_uop_ctrl_op2_sel
    )
    _GEN_113 <= cat(
      ldq_7_bits_uop_ctrl_imm_sel, ldq_6_bits_uop_ctrl_imm_sel, ldq_5_bits_uop_ctrl_imm_sel,
      ldq_4_bits_uop_ctrl_imm_sel, ldq_3_bits_uop_ctrl_imm_sel, ldq_2_bits_uop_ctrl_imm_sel,
      ldq_1_bits_uop_ctrl_imm_sel, ldq_0_bits_uop_ctrl_imm_sel
    )
    _GEN_114 <= cat(
      ldq_7_bits_uop_ctrl_op_fcn, ldq_6_bits_uop_ctrl_op_fcn, ldq_5_bits_uop_ctrl_op_fcn,
      ldq_4_bits_uop_ctrl_op_fcn, ldq_3_bits_uop_ctrl_op_fcn, ldq_2_bits_uop_ctrl_op_fcn,
      ldq_1_bits_uop_ctrl_op_fcn, ldq_0_bits_uop_ctrl_op_fcn
    )
    _GEN_115 <= cat(
      ldq_7_bits_uop_ctrl_fcn_dw, ldq_6_bits_uop_ctrl_fcn_dw, ldq_5_bits_uop_ctrl_fcn_dw,
      ldq_4_bits_uop_ctrl_fcn_dw, ldq_3_bits_uop_ctrl_fcn_dw, ldq_2_bits_uop_ctrl_fcn_dw,
      ldq_1_bits_uop_ctrl_fcn_dw, ldq_0_bits_uop_ctrl_fcn_dw
    )
    _GEN_116 <= cat(
      ldq_7_bits_uop_ctrl_csr_cmd, ldq_6_bits_uop_ctrl_csr_cmd, ldq_5_bits_uop_ctrl_csr_cmd,
      ldq_4_bits_uop_ctrl_csr_cmd, ldq_3_bits_uop_ctrl_csr_cmd, ldq_2_bits_uop_ctrl_csr_cmd,
      ldq_1_bits_uop_ctrl_csr_cmd, ldq_0_bits_uop_ctrl_csr_cmd
    )
    _GEN_117 <= cat(
      ldq_7_bits_uop_ctrl_is_load, ldq_6_bits_uop_ctrl_is_load, ldq_5_bits_uop_ctrl_is_load,
      ldq_4_bits_uop_ctrl_is_load, ldq_3_bits_uop_ctrl_is_load, ldq_2_bits_uop_ctrl_is_load,
      ldq_1_bits_uop_ctrl_is_load, ldq_0_bits_uop_ctrl_is_load
    )
    _GEN_118 <= cat(
      ldq_7_bits_uop_ctrl_is_sta, ldq_6_bits_uop_ctrl_is_sta, ldq_5_bits_uop_ctrl_is_sta,
      ldq_4_bits_uop_ctrl_is_sta, ldq_3_bits_uop_ctrl_is_sta, ldq_2_bits_uop_ctrl_is_sta,
      ldq_1_bits_uop_ctrl_is_sta, ldq_0_bits_uop_ctrl_is_sta
    )
    _GEN_119 <= cat(
      ldq_7_bits_uop_ctrl_is_std, ldq_6_bits_uop_ctrl_is_std, ldq_5_bits_uop_ctrl_is_std,
      ldq_4_bits_uop_ctrl_is_std, ldq_3_bits_uop_ctrl_is_std, ldq_2_bits_uop_ctrl_is_std,
      ldq_1_bits_uop_ctrl_is_std, ldq_0_bits_uop_ctrl_is_std
    )
    _GEN_120 <= cat(
      ldq_7_bits_uop_iw_state, ldq_6_bits_uop_iw_state, ldq_5_bits_uop_iw_state,
      ldq_4_bits_uop_iw_state, ldq_3_bits_uop_iw_state, ldq_2_bits_uop_iw_state,
      ldq_1_bits_uop_iw_state, ldq_0_bits_uop_iw_state
    )
    _GEN_121 <= cat(
      ldq_7_bits_uop_iw_p1_poisoned, ldq_6_bits_uop_iw_p1_poisoned, ldq_5_bits_uop_iw_p1_poisoned,
      ldq_4_bits_uop_iw_p1_poisoned, ldq_3_bits_uop_iw_p1_poisoned, ldq_2_bits_uop_iw_p1_poisoned,
      ldq_1_bits_uop_iw_p1_poisoned, ldq_0_bits_uop_iw_p1_poisoned
    )
    _GEN_122 <= cat(
      ldq_7_bits_uop_iw_p2_poisoned, ldq_6_bits_uop_iw_p2_poisoned, ldq_5_bits_uop_iw_p2_poisoned,
      ldq_4_bits_uop_iw_p2_poisoned, ldq_3_bits_uop_iw_p2_poisoned, ldq_2_bits_uop_iw_p2_poisoned,
      ldq_1_bits_uop_iw_p2_poisoned, ldq_0_bits_uop_iw_p2_poisoned
    )
    _GEN_123 <= cat(
      ldq_7_bits_uop_is_br, ldq_6_bits_uop_is_br, ldq_5_bits_uop_is_br, ldq_4_bits_uop_is_br,
      ldq_3_bits_uop_is_br, ldq_2_bits_uop_is_br, ldq_1_bits_uop_is_br, ldq_0_bits_uop_is_br
    )
    _GEN_124 <= cat(
      ldq_7_bits_uop_is_jalr, ldq_6_bits_uop_is_jalr, ldq_5_bits_uop_is_jalr, ldq_4_bits_uop_is_jalr,
      ldq_3_bits_uop_is_jalr, ldq_2_bits_uop_is_jalr, ldq_1_bits_uop_is_jalr, ldq_0_bits_uop_is_jalr
    )
    _GEN_125 <= cat(
      ldq_7_bits_uop_is_jal, ldq_6_bits_uop_is_jal, ldq_5_bits_uop_is_jal, ldq_4_bits_uop_is_jal,
      ldq_3_bits_uop_is_jal, ldq_2_bits_uop_is_jal, ldq_1_bits_uop_is_jal, ldq_0_bits_uop_is_jal
    )
    _GEN_126 <= cat(
      ldq_7_bits_uop_is_sfb, ldq_6_bits_uop_is_sfb, ldq_5_bits_uop_is_sfb, ldq_4_bits_uop_is_sfb,
      ldq_3_bits_uop_is_sfb, ldq_2_bits_uop_is_sfb, ldq_1_bits_uop_is_sfb, ldq_0_bits_uop_is_sfb
    )
    _GEN_127 <= (_GEN_97 >> (ldq_retry_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0]
    _GEN_128 <= cat(
      ldq_7_bits_uop_br_tag, ldq_6_bits_uop_br_tag, ldq_5_bits_uop_br_tag, ldq_4_bits_uop_br_tag,
      ldq_3_bits_uop_br_tag, ldq_2_bits_uop_br_tag, ldq_1_bits_uop_br_tag, ldq_0_bits_uop_br_tag
    )
    _GEN_129 <= cat(
      ldq_7_bits_uop_ftq_idx, ldq_6_bits_uop_ftq_idx, ldq_5_bits_uop_ftq_idx, ldq_4_bits_uop_ftq_idx,
      ldq_3_bits_uop_ftq_idx, ldq_2_bits_uop_ftq_idx, ldq_1_bits_uop_ftq_idx, ldq_0_bits_uop_ftq_idx
    )
    _GEN_130 <= cat(
      ldq_7_bits_uop_edge_inst, ldq_6_bits_uop_edge_inst, ldq_5_bits_uop_edge_inst,
      ldq_4_bits_uop_edge_inst, ldq_3_bits_uop_edge_inst, ldq_2_bits_uop_edge_inst,
      ldq_1_bits_uop_edge_inst, ldq_0_bits_uop_edge_inst
    )
    _GEN_131 <= cat(
      ldq_7_bits_uop_pc_lob, ldq_6_bits_uop_pc_lob, ldq_5_bits_uop_pc_lob, ldq_4_bits_uop_pc_lob,
      ldq_3_bits_uop_pc_lob, ldq_2_bits_uop_pc_lob, ldq_1_bits_uop_pc_lob, ldq_0_bits_uop_pc_lob
    )
    _GEN_132 <= cat(
      ldq_7_bits_uop_taken, ldq_6_bits_uop_taken, ldq_5_bits_uop_taken, ldq_4_bits_uop_taken,
      ldq_3_bits_uop_taken, ldq_2_bits_uop_taken, ldq_1_bits_uop_taken, ldq_0_bits_uop_taken
    )
    _GEN_133 <= cat(
      ldq_7_bits_uop_imm_packed, ldq_6_bits_uop_imm_packed, ldq_5_bits_uop_imm_packed,
      ldq_4_bits_uop_imm_packed, ldq_3_bits_uop_imm_packed, ldq_2_bits_uop_imm_packed,
      ldq_1_bits_uop_imm_packed, ldq_0_bits_uop_imm_packed
    )
    _GEN_134 <= cat(
      ldq_7_bits_uop_csr_addr, ldq_6_bits_uop_csr_addr, ldq_5_bits_uop_csr_addr,
      ldq_4_bits_uop_csr_addr, ldq_3_bits_uop_csr_addr, ldq_2_bits_uop_csr_addr,
      ldq_1_bits_uop_csr_addr, ldq_0_bits_uop_csr_addr
    )
    _GEN_135 <= cat(
      ldq_7_bits_uop_rob_idx, ldq_6_bits_uop_rob_idx, ldq_5_bits_uop_rob_idx, ldq_4_bits_uop_rob_idx,
      ldq_3_bits_uop_rob_idx, ldq_2_bits_uop_rob_idx, ldq_1_bits_uop_rob_idx, ldq_0_bits_uop_rob_idx
    )
    _GEN_136 <= cat(
      ldq_7_bits_uop_ldq_idx, ldq_6_bits_uop_ldq_idx, ldq_5_bits_uop_ldq_idx, ldq_4_bits_uop_ldq_idx,
      ldq_3_bits_uop_ldq_idx, ldq_2_bits_uop_ldq_idx, ldq_1_bits_uop_ldq_idx, ldq_0_bits_uop_ldq_idx
    )
    mem_ldq_retry_e_out_bits_uop_stq_idx <= (_GEN_98 >> (ldq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0]
    _GEN_137 <= cat(
      ldq_7_bits_uop_rxq_idx, ldq_6_bits_uop_rxq_idx, ldq_5_bits_uop_rxq_idx, ldq_4_bits_uop_rxq_idx,
      ldq_3_bits_uop_rxq_idx, ldq_2_bits_uop_rxq_idx, ldq_1_bits_uop_rxq_idx, ldq_0_bits_uop_rxq_idx
    )
    _GEN_138 <= cat(
      ldq_7_bits_uop_pdst, ldq_6_bits_uop_pdst, ldq_5_bits_uop_pdst, ldq_4_bits_uop_pdst,
      ldq_3_bits_uop_pdst, ldq_2_bits_uop_pdst, ldq_1_bits_uop_pdst, ldq_0_bits_uop_pdst
    )
    _GEN_139 <= (_GEN_138 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0]
    _GEN_140 <= cat(
      ldq_7_bits_uop_prs1, ldq_6_bits_uop_prs1, ldq_5_bits_uop_prs1, ldq_4_bits_uop_prs1,
      ldq_3_bits_uop_prs1, ldq_2_bits_uop_prs1, ldq_1_bits_uop_prs1, ldq_0_bits_uop_prs1
    )
    _GEN_141 <= cat(
      ldq_7_bits_uop_prs2, ldq_6_bits_uop_prs2, ldq_5_bits_uop_prs2, ldq_4_bits_uop_prs2,
      ldq_3_bits_uop_prs2, ldq_2_bits_uop_prs2, ldq_1_bits_uop_prs2, ldq_0_bits_uop_prs2
    )
    _GEN_142 <= cat(
      ldq_7_bits_uop_prs3, ldq_6_bits_uop_prs3, ldq_5_bits_uop_prs3, ldq_4_bits_uop_prs3,
      ldq_3_bits_uop_prs3, ldq_2_bits_uop_prs3, ldq_1_bits_uop_prs3, ldq_0_bits_uop_prs3
    )
    _GEN_143 <= cat(
      ldq_7_bits_uop_prs1_busy, ldq_6_bits_uop_prs1_busy, ldq_5_bits_uop_prs1_busy,
      ldq_4_bits_uop_prs1_busy, ldq_3_bits_uop_prs1_busy, ldq_2_bits_uop_prs1_busy,
      ldq_1_bits_uop_prs1_busy, ldq_0_bits_uop_prs1_busy
    )
    _GEN_144 <= cat(
      ldq_7_bits_uop_prs2_busy, ldq_6_bits_uop_prs2_busy, ldq_5_bits_uop_prs2_busy,
      ldq_4_bits_uop_prs2_busy, ldq_3_bits_uop_prs2_busy, ldq_2_bits_uop_prs2_busy,
      ldq_1_bits_uop_prs2_busy, ldq_0_bits_uop_prs2_busy
    )
    _GEN_145 <= cat(
      ldq_7_bits_uop_prs3_busy, ldq_6_bits_uop_prs3_busy, ldq_5_bits_uop_prs3_busy,
      ldq_4_bits_uop_prs3_busy, ldq_3_bits_uop_prs3_busy, ldq_2_bits_uop_prs3_busy,
      ldq_1_bits_uop_prs3_busy, ldq_0_bits_uop_prs3_busy
    )
    _GEN_146 <= cat(
      ldq_7_bits_uop_stale_pdst, ldq_6_bits_uop_stale_pdst, ldq_5_bits_uop_stale_pdst,
      ldq_4_bits_uop_stale_pdst, ldq_3_bits_uop_stale_pdst, ldq_2_bits_uop_stale_pdst,
      ldq_1_bits_uop_stale_pdst, ldq_0_bits_uop_stale_pdst
    )
    _GEN_147 <= cat(
      ldq_7_bits_uop_exception, ldq_6_bits_uop_exception, ldq_5_bits_uop_exception,
      ldq_4_bits_uop_exception, ldq_3_bits_uop_exception, ldq_2_bits_uop_exception,
      ldq_1_bits_uop_exception, ldq_0_bits_uop_exception
    )
    _GEN_148 <= cat(
      ldq_7_bits_uop_exc_cause, ldq_6_bits_uop_exc_cause, ldq_5_bits_uop_exc_cause,
      ldq_4_bits_uop_exc_cause, ldq_3_bits_uop_exc_cause, ldq_2_bits_uop_exc_cause,
      ldq_1_bits_uop_exc_cause, ldq_0_bits_uop_exc_cause
    )
    _GEN_149 <= cat(
      ldq_7_bits_uop_bypassable, ldq_6_bits_uop_bypassable, ldq_5_bits_uop_bypassable,
      ldq_4_bits_uop_bypassable, ldq_3_bits_uop_bypassable, ldq_2_bits_uop_bypassable,
      ldq_1_bits_uop_bypassable, ldq_0_bits_uop_bypassable
    )
    _GEN_150 <= cat(
      ldq_7_bits_uop_mem_cmd, ldq_6_bits_uop_mem_cmd, ldq_5_bits_uop_mem_cmd, ldq_4_bits_uop_mem_cmd,
      ldq_3_bits_uop_mem_cmd, ldq_2_bits_uop_mem_cmd, ldq_1_bits_uop_mem_cmd, ldq_0_bits_uop_mem_cmd
    )
    mem_ldq_retry_e_out_bits_uop_mem_size <= (_GEN_99 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    _GEN_151 <= cat(
      ldq_7_bits_uop_mem_signed, ldq_6_bits_uop_mem_signed, ldq_5_bits_uop_mem_signed,
      ldq_4_bits_uop_mem_signed, ldq_3_bits_uop_mem_signed, ldq_2_bits_uop_mem_signed,
      ldq_1_bits_uop_mem_signed, ldq_0_bits_uop_mem_signed
    )
    _GEN_152 <= cat(
      ldq_7_bits_uop_is_fence, ldq_6_bits_uop_is_fence, ldq_5_bits_uop_is_fence,
      ldq_4_bits_uop_is_fence, ldq_3_bits_uop_is_fence, ldq_2_bits_uop_is_fence,
      ldq_1_bits_uop_is_fence, ldq_0_bits_uop_is_fence
    )
    _GEN_153 <= cat(
      ldq_7_bits_uop_is_fencei, ldq_6_bits_uop_is_fencei, ldq_5_bits_uop_is_fencei,
      ldq_4_bits_uop_is_fencei, ldq_3_bits_uop_is_fencei, ldq_2_bits_uop_is_fencei,
      ldq_1_bits_uop_is_fencei, ldq_0_bits_uop_is_fencei
    )
    _GEN_154 <= cat(
      ldq_7_bits_uop_is_amo, ldq_6_bits_uop_is_amo, ldq_5_bits_uop_is_amo, ldq_4_bits_uop_is_amo,
      ldq_3_bits_uop_is_amo, ldq_2_bits_uop_is_amo, ldq_1_bits_uop_is_amo, ldq_0_bits_uop_is_amo
    )
    _GEN_155 <= cat(
      ldq_7_bits_uop_uses_ldq, ldq_6_bits_uop_uses_ldq, ldq_5_bits_uop_uses_ldq,
      ldq_4_bits_uop_uses_ldq, ldq_3_bits_uop_uses_ldq, ldq_2_bits_uop_uses_ldq,
      ldq_1_bits_uop_uses_ldq, ldq_0_bits_uop_uses_ldq
    )
    _GEN_156 <= cat(
      ldq_7_bits_uop_uses_stq, ldq_6_bits_uop_uses_stq, ldq_5_bits_uop_uses_stq,
      ldq_4_bits_uop_uses_stq, ldq_3_bits_uop_uses_stq, ldq_2_bits_uop_uses_stq,
      ldq_1_bits_uop_uses_stq, ldq_0_bits_uop_uses_stq
    )
    _GEN_157 <= cat(
      ldq_7_bits_uop_is_sys_pc2epc, ldq_6_bits_uop_is_sys_pc2epc, ldq_5_bits_uop_is_sys_pc2epc,
      ldq_4_bits_uop_is_sys_pc2epc, ldq_3_bits_uop_is_sys_pc2epc, ldq_2_bits_uop_is_sys_pc2epc,
      ldq_1_bits_uop_is_sys_pc2epc, ldq_0_bits_uop_is_sys_pc2epc
    )
    _GEN_158 <= cat(
      ldq_7_bits_uop_is_unique, ldq_6_bits_uop_is_unique, ldq_5_bits_uop_is_unique,
      ldq_4_bits_uop_is_unique, ldq_3_bits_uop_is_unique, ldq_2_bits_uop_is_unique,
      ldq_1_bits_uop_is_unique, ldq_0_bits_uop_is_unique
    )
    _GEN_159 <= cat(
      ldq_7_bits_uop_flush_on_commit, ldq_6_bits_uop_flush_on_commit, ldq_5_bits_uop_flush_on_commit,
      ldq_4_bits_uop_flush_on_commit, ldq_3_bits_uop_flush_on_commit, ldq_2_bits_uop_flush_on_commit,
      ldq_1_bits_uop_flush_on_commit, ldq_0_bits_uop_flush_on_commit
    )
    _GEN_160 <= cat(
      ldq_7_bits_uop_ldst_is_rs1, ldq_6_bits_uop_ldst_is_rs1, ldq_5_bits_uop_ldst_is_rs1,
      ldq_4_bits_uop_ldst_is_rs1, ldq_3_bits_uop_ldst_is_rs1, ldq_2_bits_uop_ldst_is_rs1,
      ldq_1_bits_uop_ldst_is_rs1, ldq_0_bits_uop_ldst_is_rs1
    )
    _GEN_161 <= cat(
      ldq_7_bits_uop_ldst, ldq_6_bits_uop_ldst, ldq_5_bits_uop_ldst, ldq_4_bits_uop_ldst,
      ldq_3_bits_uop_ldst, ldq_2_bits_uop_ldst, ldq_1_bits_uop_ldst, ldq_0_bits_uop_ldst
    )
    _GEN_162 <= cat(
      ldq_7_bits_uop_lrs1, ldq_6_bits_uop_lrs1, ldq_5_bits_uop_lrs1, ldq_4_bits_uop_lrs1,
      ldq_3_bits_uop_lrs1, ldq_2_bits_uop_lrs1, ldq_1_bits_uop_lrs1, ldq_0_bits_uop_lrs1
    )
    _GEN_163 <= cat(
      ldq_7_bits_uop_lrs2, ldq_6_bits_uop_lrs2, ldq_5_bits_uop_lrs2, ldq_4_bits_uop_lrs2,
      ldq_3_bits_uop_lrs2, ldq_2_bits_uop_lrs2, ldq_1_bits_uop_lrs2, ldq_0_bits_uop_lrs2
    )
    _GEN_164 <= cat(
      ldq_7_bits_uop_lrs3, ldq_6_bits_uop_lrs3, ldq_5_bits_uop_lrs3, ldq_4_bits_uop_lrs3,
      ldq_3_bits_uop_lrs3, ldq_2_bits_uop_lrs3, ldq_1_bits_uop_lrs3, ldq_0_bits_uop_lrs3
    )
    _GEN_165 <= cat(
      ldq_7_bits_uop_ldst_val, ldq_6_bits_uop_ldst_val, ldq_5_bits_uop_ldst_val,
      ldq_4_bits_uop_ldst_val, ldq_3_bits_uop_ldst_val, ldq_2_bits_uop_ldst_val,
      ldq_1_bits_uop_ldst_val, ldq_0_bits_uop_ldst_val
    )
    _GEN_166 <= cat(
      ldq_7_bits_uop_dst_rtype, ldq_6_bits_uop_dst_rtype, ldq_5_bits_uop_dst_rtype,
      ldq_4_bits_uop_dst_rtype, ldq_3_bits_uop_dst_rtype, ldq_2_bits_uop_dst_rtype,
      ldq_1_bits_uop_dst_rtype, ldq_0_bits_uop_dst_rtype
    )
    _GEN_167 <= cat(
      ldq_7_bits_uop_lrs1_rtype, ldq_6_bits_uop_lrs1_rtype, ldq_5_bits_uop_lrs1_rtype,
      ldq_4_bits_uop_lrs1_rtype, ldq_3_bits_uop_lrs1_rtype, ldq_2_bits_uop_lrs1_rtype,
      ldq_1_bits_uop_lrs1_rtype, ldq_0_bits_uop_lrs1_rtype
    )
    _GEN_168 <= cat(
      ldq_7_bits_uop_lrs2_rtype, ldq_6_bits_uop_lrs2_rtype, ldq_5_bits_uop_lrs2_rtype,
      ldq_4_bits_uop_lrs2_rtype, ldq_3_bits_uop_lrs2_rtype, ldq_2_bits_uop_lrs2_rtype,
      ldq_1_bits_uop_lrs2_rtype, ldq_0_bits_uop_lrs2_rtype
    )
    _GEN_169 <= cat(
      ldq_7_bits_uop_frs3_en, ldq_6_bits_uop_frs3_en, ldq_5_bits_uop_frs3_en, ldq_4_bits_uop_frs3_en,
      ldq_3_bits_uop_frs3_en, ldq_2_bits_uop_frs3_en, ldq_1_bits_uop_frs3_en, ldq_0_bits_uop_frs3_en
    )
    _GEN_170 <= cat(
      ldq_7_bits_uop_fp_val, ldq_6_bits_uop_fp_val, ldq_5_bits_uop_fp_val, ldq_4_bits_uop_fp_val,
      ldq_3_bits_uop_fp_val, ldq_2_bits_uop_fp_val, ldq_1_bits_uop_fp_val, ldq_0_bits_uop_fp_val
    )
    _GEN_171 <= cat(
      ldq_7_bits_uop_fp_single, ldq_6_bits_uop_fp_single, ldq_5_bits_uop_fp_single,
      ldq_4_bits_uop_fp_single, ldq_3_bits_uop_fp_single, ldq_2_bits_uop_fp_single,
      ldq_1_bits_uop_fp_single, ldq_0_bits_uop_fp_single
    )
    _GEN_172 <= cat(
      ldq_7_bits_uop_xcpt_pf_if, ldq_6_bits_uop_xcpt_pf_if, ldq_5_bits_uop_xcpt_pf_if,
      ldq_4_bits_uop_xcpt_pf_if, ldq_3_bits_uop_xcpt_pf_if, ldq_2_bits_uop_xcpt_pf_if,
      ldq_1_bits_uop_xcpt_pf_if, ldq_0_bits_uop_xcpt_pf_if
    )
    _GEN_173 <= cat(
      ldq_7_bits_uop_xcpt_ae_if, ldq_6_bits_uop_xcpt_ae_if, ldq_5_bits_uop_xcpt_ae_if,
      ldq_4_bits_uop_xcpt_ae_if, ldq_3_bits_uop_xcpt_ae_if, ldq_2_bits_uop_xcpt_ae_if,
      ldq_1_bits_uop_xcpt_ae_if, ldq_0_bits_uop_xcpt_ae_if
    )
    _GEN_174 <= cat(
      ldq_7_bits_uop_xcpt_ma_if, ldq_6_bits_uop_xcpt_ma_if, ldq_5_bits_uop_xcpt_ma_if,
      ldq_4_bits_uop_xcpt_ma_if, ldq_3_bits_uop_xcpt_ma_if, ldq_2_bits_uop_xcpt_ma_if,
      ldq_1_bits_uop_xcpt_ma_if, ldq_0_bits_uop_xcpt_ma_if
    )
    _GEN_175 <= cat(
      ldq_7_bits_uop_bp_debug_if, ldq_6_bits_uop_bp_debug_if, ldq_5_bits_uop_bp_debug_if,
      ldq_4_bits_uop_bp_debug_if, ldq_3_bits_uop_bp_debug_if, ldq_2_bits_uop_bp_debug_if,
      ldq_1_bits_uop_bp_debug_if, ldq_0_bits_uop_bp_debug_if
    )
    _GEN_176 <= cat(
      ldq_7_bits_uop_bp_xcpt_if, ldq_6_bits_uop_bp_xcpt_if, ldq_5_bits_uop_bp_xcpt_if,
      ldq_4_bits_uop_bp_xcpt_if, ldq_3_bits_uop_bp_xcpt_if, ldq_2_bits_uop_bp_xcpt_if,
      ldq_1_bits_uop_bp_xcpt_if, ldq_0_bits_uop_bp_xcpt_if
    )
    _GEN_177 <= cat(
      ldq_7_bits_uop_debug_fsrc, ldq_6_bits_uop_debug_fsrc, ldq_5_bits_uop_debug_fsrc,
      ldq_4_bits_uop_debug_fsrc, ldq_3_bits_uop_debug_fsrc, ldq_2_bits_uop_debug_fsrc,
      ldq_1_bits_uop_debug_fsrc, ldq_0_bits_uop_debug_fsrc
    )
    _GEN_178 <= cat(
      ldq_7_bits_uop_debug_tsrc, ldq_6_bits_uop_debug_tsrc, ldq_5_bits_uop_debug_tsrc,
      ldq_4_bits_uop_debug_tsrc, ldq_3_bits_uop_debug_tsrc, ldq_2_bits_uop_debug_tsrc,
      ldq_1_bits_uop_debug_tsrc, ldq_0_bits_uop_debug_tsrc
    )
    _GEN_179 <= cat(
      ldq_7_bits_addr_bits, ldq_6_bits_addr_bits, ldq_5_bits_addr_bits, ldq_4_bits_addr_bits,
      ldq_3_bits_addr_bits, ldq_2_bits_addr_bits, ldq_1_bits_addr_bits, ldq_0_bits_addr_bits
    )
    _GEN_180 <= (_GEN_179 >> (ldq_retry_idx.resize(10) * lit(40, width: 10)).resize(10))[39..0]
    _GEN_181 <= cat(
      ldq_7_bits_addr_is_virtual, ldq_6_bits_addr_is_virtual, ldq_5_bits_addr_is_virtual,
      ldq_4_bits_addr_is_virtual, ldq_3_bits_addr_is_virtual, ldq_2_bits_addr_is_virtual,
      ldq_1_bits_addr_is_virtual, ldq_0_bits_addr_is_virtual
    )
    _GEN_182 <= cat(
      ldq_7_bits_order_fail, ldq_6_bits_order_fail, ldq_5_bits_order_fail, ldq_4_bits_order_fail,
      ldq_3_bits_order_fail, ldq_2_bits_order_fail, ldq_1_bits_order_fail, ldq_0_bits_order_fail
    )
    _GEN_183 <= cat(
      p1_block_load_mask_7, p1_block_load_mask_6, p1_block_load_mask_5, p1_block_load_mask_4,
      p1_block_load_mask_3, p1_block_load_mask_2, p1_block_load_mask_1, p1_block_load_mask_0
    )
    _GEN_184 <= cat(
      p2_block_load_mask_7, p2_block_load_mask_6, p2_block_load_mask_5, p2_block_load_mask_4,
      p2_block_load_mask_3, p2_block_load_mask_2, p2_block_load_mask_1, p2_block_load_mask_0
    )
    _GEN_185 <= (_GEN_3 >> stq_retry_idx)[0]
    _GEN_186 <= (_GEN_29 >> (stq_retry_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0]
    mem_stq_retry_e_out_bits_uop_rob_idx <= (_GEN_37 >> (stq_retry_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0]
    mem_stq_retry_e_out_bits_uop_stq_idx <= (_GEN_39 >> (stq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0]
    _GEN_187 <= (_GEN_41 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0]
    mem_stq_retry_e_out_bits_uop_mem_size <= (_GEN_56 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    mem_stq_retry_e_out_bits_uop_is_amo <= (_GEN_61 >> stq_retry_idx)[0]
    _GEN_188 <= (_GEN_88 >> (stq_retry_idx.resize(10) * lit(40, width: 10)).resize(10))[39..0]
    _can_fire_store_commit_0_169 = (((_GEN_62 & (_GEN_87 >> stq_execute_head)[0]) & (~(_GEN_89 >> stq_execute_head)[0])) & (_GEN_90 >> stq_execute_head)[0])
    can_fire_store_commit_0 <= ((((_GEN_4 & (~_GEN_59)) & (~mem_xcpt_valids_0)) & (~_GEN_52)) & ((_GEN_93 >> stq_execute_head)[0] | _can_fire_store_commit_0_169))
    _GEN_189 <= (_GEN_97 >> (ldq_wakeup_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0]
    mem_ldq_wakeup_e_out_bits_uop_stq_idx <= (_GEN_98 >> (ldq_wakeup_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0]
    mem_ldq_wakeup_e_out_bits_uop_mem_size <= (_GEN_99 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    _GEN_190 <= (_GEN_181 >> ldq_wakeup_idx)[0]
    _GEN_191 <= cat(
      ldq_7_bits_addr_is_uncacheable, ldq_6_bits_addr_is_uncacheable, ldq_5_bits_addr_is_uncacheable,
      ldq_4_bits_addr_is_uncacheable, ldq_3_bits_addr_is_uncacheable, ldq_2_bits_addr_is_uncacheable,
      ldq_1_bits_addr_is_uncacheable, ldq_0_bits_addr_is_uncacheable
    )
    _GEN_192 <= (_GEN_101 >> ldq_wakeup_idx)[0]
    _GEN_193 <= cat(
      ldq_7_bits_succeeded, ldq_6_bits_succeeded, ldq_5_bits_succeeded, ldq_4_bits_succeeded,
      ldq_3_bits_succeeded, ldq_2_bits_succeeded, ldq_1_bits_succeeded, ldq_0_bits_succeeded
    )
    mem_ldq_wakeup_e_out_bits_st_dep_mask <= (_GEN_102 >> (ldq_wakeup_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0]
    _will_fire_stad_incoming_0_will_fire_170 = ((_can_fire_sta_incoming_T & io_core_exe_0_req_bits_uop_ctrl_is_std) & (~will_fire_load_incoming_0_will_fire))
    will_fire_stad_incoming_0_will_fire <= (_will_fire_stad_incoming_0_will_fire_170 & (~will_fire_load_incoming_0_will_fire))
    _will_fire_sta_incoming_0_will_fire_T_2 <= ((~will_fire_load_incoming_0_will_fire) & (~will_fire_stad_incoming_0_will_fire))
    _will_fire_sta_incoming_0_will_fire_T_6 <= ((~will_fire_load_incoming_0_will_fire) & (~will_fire_stad_incoming_0_will_fire))
    _will_fire_sta_incoming_0_will_fire_171 = ((_can_fire_sta_incoming_T & (~io_core_exe_0_req_bits_uop_ctrl_is_std)) & _will_fire_sta_incoming_0_will_fire_T_2)
    will_fire_sta_incoming_0_will_fire <= ((_will_fire_sta_incoming_0_will_fire_171 & _will_fire_sta_incoming_0_will_fire_T_6) & (~will_fire_stad_incoming_0_will_fire))
    _will_fire_sfence_0_will_fire_T_2 <= (_will_fire_sta_incoming_0_will_fire_T_2 & (~will_fire_sta_incoming_0_will_fire))
    _will_fire_release_0_will_fire_T_6 <= (_will_fire_sta_incoming_0_will_fire_T_6 & (~will_fire_sta_incoming_0_will_fire))
    _will_fire_std_incoming_0_will_fire_T_14 <= ((~will_fire_stad_incoming_0_will_fire) & (~will_fire_sta_incoming_0_will_fire))
    _will_fire_std_incoming_0_will_fire_172 = ((io_core_exe_0_req_valid & io_core_exe_0_req_bits_uop_ctrl_is_std) & (~io_core_exe_0_req_bits_uop_ctrl_is_sta))
    will_fire_std_incoming_0_will_fire <= (_will_fire_std_incoming_0_will_fire_172 & _will_fire_std_incoming_0_will_fire_T_14)
    _will_fire_sfence_0_will_fire_T_14 <= (_will_fire_std_incoming_0_will_fire_T_14 & (~will_fire_std_incoming_0_will_fire))
    _will_fire_sfence_0_will_fire_173 = ((io_core_exe_0_req_valid & io_core_exe_0_req_bits_sfence_valid) & _will_fire_sfence_0_will_fire_T_2)
    will_fire_sfence_0_will_fire <= (_will_fire_sfence_0_will_fire_173 & _will_fire_sfence_0_will_fire_T_14)
    _will_fire_hella_incoming_0_will_fire_T_2 <= (_will_fire_sfence_0_will_fire_T_2 & (~will_fire_sfence_0_will_fire))
    will_fire_release_0_will_fire <= (io_dmem_release_valid & _will_fire_release_0_will_fire_T_6)
    _will_fire_load_retry_0_will_fire_T_6 <= (_will_fire_release_0_will_fire_T_6 & (~will_fire_release_0_will_fire))
    will_fire_hella_incoming_0_will_fire <= (((_GEN_0 & _GEN_2) & _will_fire_hella_incoming_0_will_fire_T_2) & (~will_fire_load_incoming_0_will_fire))
    _will_fire_load_retry_0_will_fire_T_2 <= (_will_fire_hella_incoming_0_will_fire_T_2 & (~will_fire_hella_incoming_0_will_fire))
    _will_fire_hella_wakeup_0_will_fire_T_10 <= ((~will_fire_load_incoming_0_will_fire) & (~will_fire_hella_incoming_0_will_fire))
    will_fire_hella_wakeup_0_will_fire <= ((_GEN & _GEN_1) & _will_fire_hella_wakeup_0_will_fire_T_10)
    _will_fire_load_retry_0_will_fire_T_10 <= (_will_fire_hella_wakeup_0_will_fire_T_10 & (~will_fire_hella_wakeup_0_will_fire))
    _will_fire_load_retry_0_will_fire_174 = (((_GEN_96 >> ldq_retry_idx)[0] & (_GEN_100 >> ldq_retry_idx)[0]) & (_GEN_181 >> ldq_retry_idx)[0])
    _will_fire_load_retry_0_will_fire_175 = ((_will_fire_load_retry_0_will_fire_174 & (~(_GEN_183 >> ldq_retry_idx)[0])) & (~(_GEN_184 >> ldq_retry_idx)[0]))
    _will_fire_load_retry_0_will_fire_176 = (((_will_fire_load_retry_0_will_fire_175 & can_fire_load_retry_REG) & (~store_needs_order)) & (~(_GEN_182 >> ldq_retry_idx)[0]))
    _will_fire_load_retry_0_will_fire_177 = ((_will_fire_load_retry_0_will_fire_176 & _will_fire_load_retry_0_will_fire_T_2) & _will_fire_load_retry_0_will_fire_T_6)
    will_fire_load_retry_0_will_fire <= (_will_fire_load_retry_0_will_fire_177 & _will_fire_load_retry_0_will_fire_T_10)
    _will_fire_sta_retry_0_will_fire_T_2 <= (_will_fire_load_retry_0_will_fire_T_2 & (~will_fire_load_retry_0_will_fire))
    _will_fire_sta_retry_0_will_fire_T_6 <= (_will_fire_load_retry_0_will_fire_T_6 & (~will_fire_load_retry_0_will_fire))
    _will_fire_load_wakeup_0_will_fire_T_10 <= (_will_fire_load_retry_0_will_fire_T_10 & (~will_fire_load_retry_0_will_fire))
    _will_fire_sta_retry_0_will_fire_178 = (((_GEN_185 & (_GEN_87 >> stq_retry_idx)[0]) & (_GEN_89 >> stq_retry_idx)[0]) & can_fire_sta_retry_REG)
    _will_fire_sta_retry_0_will_fire_179 = ((_will_fire_sta_retry_0_will_fire_178 & _will_fire_sta_retry_0_will_fire_T_2) & _will_fire_sta_retry_0_will_fire_T_6)
    will_fire_sta_retry_0_will_fire <= ((_will_fire_sta_retry_0_will_fire_179 & _will_fire_sfence_0_will_fire_T_14) & (~will_fire_sfence_0_will_fire))
    _will_fire_store_commit_0_T_2 <= (_will_fire_sta_retry_0_will_fire_T_2 & (~will_fire_sta_retry_0_will_fire))
    _will_fire_load_wakeup_0_will_fire_180 = (((_GEN_96 >> ldq_wakeup_idx)[0] & (_GEN_100 >> ldq_wakeup_idx)[0]) & (~(_GEN_193 >> ldq_wakeup_idx)[0]))
    _will_fire_load_wakeup_0_will_fire_181 = (((_will_fire_load_wakeup_0_will_fire_180 & (~_GEN_190)) & (~_GEN_192)) & (~(_GEN_182 >> ldq_wakeup_idx)[0]))
    _will_fire_load_wakeup_0_will_fire_182 = ((_will_fire_load_wakeup_0_will_fire_181 & (~(_GEN_183 >> ldq_wakeup_idx)[0])) & (~(_GEN_184 >> ldq_wakeup_idx)[0]))
    _will_fire_load_wakeup_0_will_fire_183 = ((io_core_commit_load_at_rob_head & (ldq_head == ldq_wakeup_idx)) & (mem_ldq_wakeup_e_out_bits_st_dep_mask == lit(0, width: 8)))
    _will_fire_load_wakeup_0_will_fire_184 = (((_will_fire_load_wakeup_0_will_fire_182 & (~store_needs_order)) & (~block_load_wakeup)) & ((~(_GEN_191 >> ldq_wakeup_idx)[0]) | _will_fire_load_wakeup_0_will_fire_183))
    _will_fire_load_wakeup_0_will_fire_185 = ((_will_fire_load_wakeup_0_will_fire_184 & _will_fire_sta_retry_0_will_fire_T_6) & (~will_fire_sta_retry_0_will_fire))
    will_fire_load_wakeup_0_will_fire <= (_will_fire_load_wakeup_0_will_fire_185 & _will_fire_load_wakeup_0_will_fire_T_10)
    will_fire_store_commit_0_will_fire <= ((can_fire_store_commit_0 & _will_fire_load_wakeup_0_will_fire_T_10) & (~will_fire_load_wakeup_0_will_fire))
    _exe_cmd_T <= (will_fire_load_incoming_0_will_fire | will_fire_stad_incoming_0_will_fire)
    _GEN_194 <= (_exe_cmd_T | will_fire_sta_incoming_0_will_fire)
    _GEN_195 <= (ldq_wakeup_idx == lit(0, width: 3))
    _GEN_196 <= (ldq_wakeup_idx == lit(1, width: 3))
    _GEN_197 <= (ldq_wakeup_idx == lit(2, width: 3))
    _GEN_198 <= (ldq_wakeup_idx == lit(3, width: 3))
    _GEN_199 <= (ldq_wakeup_idx == lit(4, width: 3))
    _GEN_200 <= (ldq_wakeup_idx == lit(5, width: 3))
    _GEN_201 <= (ldq_wakeup_idx == lit(6, width: 3))
    _GEN_202 <= (io_core_exe_0_req_bits_uop_ldq_idx == lit(0, width: 3))
    _GEN_203 <= (io_core_exe_0_req_bits_uop_ldq_idx == lit(1, width: 3))
    _GEN_204 <= (io_core_exe_0_req_bits_uop_ldq_idx == lit(2, width: 3))
    _GEN_205 <= (io_core_exe_0_req_bits_uop_ldq_idx == lit(3, width: 3))
    _GEN_206 <= (io_core_exe_0_req_bits_uop_ldq_idx == lit(4, width: 3))
    _GEN_207 <= (io_core_exe_0_req_bits_uop_ldq_idx == lit(5, width: 3))
    _GEN_208 <= (io_core_exe_0_req_bits_uop_ldq_idx == lit(6, width: 3))
    _GEN_209 <= (ldq_retry_idx == lit(0, width: 3))
    _block_load_mask_0_186 = mux(will_fire_load_incoming_0_will_fire, _GEN_202, (will_fire_load_retry_0_will_fire & _GEN_209))
    block_load_mask_0 <= mux(will_fire_load_wakeup_0_will_fire, _GEN_195, _block_load_mask_0_186)
    _GEN_210 <= (ldq_retry_idx == lit(1, width: 3))
    _block_load_mask_1_187 = mux(will_fire_load_incoming_0_will_fire, _GEN_203, (will_fire_load_retry_0_will_fire & _GEN_210))
    block_load_mask_1 <= mux(will_fire_load_wakeup_0_will_fire, _GEN_196, _block_load_mask_1_187)
    _GEN_211 <= (ldq_retry_idx == lit(2, width: 3))
    _block_load_mask_2_188 = mux(will_fire_load_incoming_0_will_fire, _GEN_204, (will_fire_load_retry_0_will_fire & _GEN_211))
    block_load_mask_2 <= mux(will_fire_load_wakeup_0_will_fire, _GEN_197, _block_load_mask_2_188)
    _GEN_212 <= (ldq_retry_idx == lit(3, width: 3))
    _block_load_mask_3_189 = mux(will_fire_load_incoming_0_will_fire, _GEN_205, (will_fire_load_retry_0_will_fire & _GEN_212))
    block_load_mask_3 <= mux(will_fire_load_wakeup_0_will_fire, _GEN_198, _block_load_mask_3_189)
    _GEN_213 <= (ldq_retry_idx == lit(4, width: 3))
    _block_load_mask_4_190 = mux(will_fire_load_incoming_0_will_fire, _GEN_206, (will_fire_load_retry_0_will_fire & _GEN_213))
    block_load_mask_4 <= mux(will_fire_load_wakeup_0_will_fire, _GEN_199, _block_load_mask_4_190)
    _GEN_214 <= (ldq_retry_idx == lit(5, width: 3))
    _block_load_mask_5_191 = mux(will_fire_load_incoming_0_will_fire, _GEN_207, (will_fire_load_retry_0_will_fire & _GEN_214))
    block_load_mask_5 <= mux(will_fire_load_wakeup_0_will_fire, _GEN_200, _block_load_mask_5_191)
    _GEN_215 <= (ldq_retry_idx == lit(6, width: 3))
    _block_load_mask_6_192 = mux(will_fire_load_incoming_0_will_fire, _GEN_208, (will_fire_load_retry_0_will_fire & _GEN_215))
    block_load_mask_6 <= mux(will_fire_load_wakeup_0_will_fire, _GEN_201, _block_load_mask_6_192)
    _block_load_mask_7_193 = mux(will_fire_load_incoming_0_will_fire, reduce_and(io_core_exe_0_req_bits_uop_ldq_idx), (will_fire_load_retry_0_will_fire & reduce_and(ldq_retry_idx)))
    block_load_mask_7 <= mux(will_fire_load_wakeup_0_will_fire, reduce_and(ldq_wakeup_idx), _block_load_mask_7_193)
    _exe_tlb_uop_T_2 <= ((_exe_cmd_T | will_fire_sta_incoming_0_will_fire) | will_fire_sfence_0_will_fire)
    _exe_tlb_uop_T_4_pdst <= mux(will_fire_sta_retry_0_will_fire, _GEN_187, lit(0, width: 6))
    _exe_tlb_uop_0_ctrl_is_load_194 = mux(will_fire_load_retry_0_will_fire, (_GEN_117 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_19 >> stq_retry_idx)[0]))
    exe_tlb_uop_0_ctrl_is_load <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_is_load, _exe_tlb_uop_0_ctrl_is_load_194)
    _exe_tlb_uop_0_ctrl_is_sta_195 = mux(will_fire_load_retry_0_will_fire, (_GEN_118 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_20 >> stq_retry_idx)[0]))
    exe_tlb_uop_0_ctrl_is_sta <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_is_sta, _exe_tlb_uop_0_ctrl_is_sta_195)
    _exe_tlb_uop_0_br_mask_196 = mux(will_fire_load_retry_0_will_fire, _GEN_127, mux(will_fire_sta_retry_0_will_fire, _GEN_186, lit(0, width: 8)))
    exe_tlb_uop_0_br_mask <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_br_mask, _exe_tlb_uop_0_br_mask_196)
    _exe_tlb_uop_0_rob_idx_197 = mux(will_fire_load_retry_0_will_fire, (_GEN_135 >> (ldq_retry_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], mux(will_fire_sta_retry_0_will_fire, mem_stq_retry_e_out_bits_uop_rob_idx, lit(0, width: 5)))
    exe_tlb_uop_0_rob_idx <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_rob_idx, _exe_tlb_uop_0_rob_idx_197)
    _exe_tlb_uop_0_ldq_idx_198 = mux(will_fire_sta_retry_0_will_fire, (_GEN_38 >> (stq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _exe_tlb_uop_0_ldq_idx_199 = mux(will_fire_load_retry_0_will_fire, (_GEN_136 >> (ldq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], _exe_tlb_uop_0_ldq_idx_198)
    exe_tlb_uop_0_ldq_idx <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ldq_idx, _exe_tlb_uop_0_ldq_idx_199)
    _exe_tlb_uop_0_stq_idx_200 = mux(will_fire_load_retry_0_will_fire, mem_ldq_retry_e_out_bits_uop_stq_idx, mux(will_fire_sta_retry_0_will_fire, mem_stq_retry_e_out_bits_uop_stq_idx, lit(0, width: 3)))
    exe_tlb_uop_0_stq_idx <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_stq_idx, _exe_tlb_uop_0_stq_idx_200)
    _exe_tlb_uop_0_mem_cmd_201 = mux(will_fire_sta_retry_0_will_fire, (_GEN_55 >> (stq_retry_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], lit(0, width: 5))
    _exe_tlb_uop_0_mem_cmd_202 = mux(will_fire_load_retry_0_will_fire, (_GEN_150 >> (ldq_retry_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], _exe_tlb_uop_0_mem_cmd_201)
    exe_tlb_uop_0_mem_cmd <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_mem_cmd, _exe_tlb_uop_0_mem_cmd_202)
    _exe_tlb_uop_0_mem_size_203 = mux(will_fire_load_retry_0_will_fire, mem_ldq_retry_e_out_bits_uop_mem_size, mux(will_fire_sta_retry_0_will_fire, mem_stq_retry_e_out_bits_uop_mem_size, lit(0, width: 2)))
    exe_tlb_uop_0_mem_size <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_mem_size, _exe_tlb_uop_0_mem_size_203)
    _exe_tlb_uop_0_is_fence_204 = mux(will_fire_load_retry_0_will_fire, (_GEN_152 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_58 >> stq_retry_idx)[0]))
    exe_tlb_uop_0_is_fence <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_fence, _exe_tlb_uop_0_is_fence_204)
    _exe_tlb_uop_0_uses_ldq_205 = mux(will_fire_load_retry_0_will_fire, (_GEN_155 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_63 >> stq_retry_idx)[0]))
    exe_tlb_uop_0_uses_ldq <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_uses_ldq, _exe_tlb_uop_0_uses_ldq_205)
    _exe_tlb_uop_0_uses_stq_206 = mux(will_fire_load_retry_0_will_fire, (_GEN_156 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_64 >> stq_retry_idx)[0]))
    exe_tlb_uop_0_uses_stq <= mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_uses_stq, _exe_tlb_uop_0_uses_stq_206)
    _exe_tlb_vaddr_T_1 <= (_exe_cmd_T | will_fire_sta_incoming_0_will_fire)
    _exe_tlb_vaddr_T_2 <= mux(will_fire_hella_incoming_0_will_fire, hella_req_addr, lit(0, width: 40))
    _exe_tlb_vaddr_T_3 <= mux(will_fire_sta_retry_0_will_fire, _GEN_188, _exe_tlb_vaddr_T_2)
    _GEN_216 <= cat(lit(0, width: 1), io_core_exe_0_req_bits_sfence_bits_addr)
    _exe_tlb_vaddr_0_207 = mux(will_fire_sfence_0_will_fire, _GEN_216, mux(will_fire_load_retry_0_will_fire, _GEN_180, _exe_tlb_vaddr_T_3))
    exe_tlb_vaddr_0 <= mux(_exe_tlb_vaddr_T_1, io_core_exe_0_req_bits_addr, _exe_tlb_vaddr_0_207)
    _stq_idx_T <= (will_fire_sta_incoming_0_will_fire | will_fire_stad_incoming_0_will_fire)
    exe_tlb_miss_0 <= ((~_will_fire_store_commit_0_T_2) & _dtlb_io_resp_0_miss)
    exe_tlb_paddr_0 <= cat(_dtlb_io_resp_0_paddr[31..12], exe_tlb_vaddr_0[11..0])
    _GEN_217 <= cat(lit(0, width: 8), _dtlb_io_resp_0_paddr[31..12], exe_tlb_vaddr_0[11..0])
    _GEN_218 <= cat(
      _GEN_92, _GEN_92[31..0].replicate(2), _GEN_92[15..0].replicate(2).replicate(2),
      _GEN_92[7..0].replicate(2).replicate(2).replicate(2)
    )
    _GEN_219 <= (will_fire_load_incoming_0_will_fire | will_fire_load_retry_0_will_fire)
    _GEN_2 <= (hella_state == lit(1, width: 3))
    _GEN_220 <= (will_fire_store_commit_0_will_fire | will_fire_load_wakeup_0_will_fire)
    _GEN_1 <= (hella_state == lit(5, width: 3))
    _dmem_req_0_valid_208 = mux(will_fire_hella_incoming_0_will_fire, (~io_hellacache_s1_kill), will_fire_hella_wakeup_0_will_fire)
    _dmem_req_0_valid_209 = mux(will_fire_load_retry_0_will_fire, ((~exe_tlb_miss_0) & _dtlb_io_resp_0_cacheable), (_GEN_220 | _dmem_req_0_valid_208))
    dmem_req_0_valid <= mux(will_fire_load_incoming_0_will_fire, ((~exe_tlb_miss_0) & _dtlb_io_resp_0_cacheable), _dmem_req_0_valid_209)
    _dmem_req_0_bits_addr_210 = mux(will_fire_hella_incoming_0_will_fire, _GEN_217, mux(will_fire_hella_wakeup_0_will_fire, cat(lit(0, width: 8), hella_paddr), lit(0, width: 40)))
    _dmem_req_0_bits_addr_211 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_179 >> (ldq_wakeup_idx.resize(10) * lit(40, width: 10)).resize(10))[39..0], _dmem_req_0_bits_addr_210)
    _dmem_req_0_bits_addr_212 = mux(will_fire_store_commit_0_will_fire, (_GEN_88 >> (stq_execute_head.resize(10) * lit(40, width: 10)).resize(10))[39..0], _dmem_req_0_bits_addr_211)
    dmem_req_0_bits_addr <= mux((will_fire_load_incoming_0_will_fire | will_fire_load_retry_0_will_fire), _GEN_217, _dmem_req_0_bits_addr_212)
    _GEN_221 <= (_stq_idx_T | will_fire_sta_retry_0_will_fire)
    io_core_fp_stdata_ready_0 <= ((~will_fire_std_incoming_0_will_fire) & (~will_fire_stad_incoming_0_will_fire))
    fp_stdata_fire <= (io_core_fp_stdata_ready_0 & io_core_fp_stdata_valid)
    _stq_bits_data_bits_T <= (will_fire_std_incoming_0_will_fire | will_fire_stad_incoming_0_will_fire)
    _GEN_222 <= (_stq_bits_data_bits_T | fp_stdata_fire)
    sidx <= mux(_stq_bits_data_bits_T, io_core_exe_0_req_bits_uop_stq_idx, io_core_fp_stdata_bits_uop_stq_idx)
    _lcam_st_dep_mask_0_213 = mux(fired_load_retry_REG, mem_ldq_retry_e_bits_st_dep_mask, mux(fired_load_wakeup_REG, mem_ldq_wakeup_e_bits_st_dep_mask, lit(0, width: 8)))
    lcam_st_dep_mask_0 <= mux(fired_load_incoming_REG, mem_ldq_incoming_e_0_bits_st_dep_mask, _lcam_st_dep_mask_0_213)
    _lcam_stq_idx_T <= (fired_stad_incoming_REG | fired_sta_incoming_REG)
    do_st_search_0 <= ((_lcam_stq_idx_T | fired_sta_retry_REG) & (~mem_tlb_miss_0))
    _can_forward_T <= (fired_load_incoming_REG | fired_load_retry_REG)
    do_ld_search_0 <= ((_can_forward_T & (~mem_tlb_miss_0)) | fired_load_wakeup_REG)
    lcam_addr_0 <= mux((_lcam_stq_idx_T | fired_sta_retry_REG), cat(lit(0, width: 8), lcam_addr_REG), mux(fired_release_0, cat(lit(0, width: 8), lcam_addr_REG_1), mem_paddr_0))
    _lcam_mask_mask_T_2 <= (lit(1, width: 15) << lcam_addr_0[2..0])
    _lcam_mask_mask_T_6 <= (lit(3, width: 15) << cat(lit(0, width: 12), lcam_addr_0[2..1], lit(0, width: 1)))
    _GEN_223 <= cat(
      lit(255, width: 8), mux(lcam_addr_0[2], lit(240, width: 8), lit(15, width: 8)),
      _lcam_mask_mask_T_6[7..0], _lcam_mask_mask_T_2[7..0]
    )
    _lcam_mask_0_214 = mux(_lcam_stq_idx_T, mem_stq_incoming_e_0_bits_uop_mem_size, mux(fired_sta_retry_REG, mem_stq_retry_e_bits_uop_mem_size, lit(0, width: 2)))
    _lcam_mask_0_215 = mux(fired_load_retry_REG, mem_ldq_retry_e_bits_uop_mem_size, mux(fired_load_wakeup_REG, mem_ldq_wakeup_e_bits_uop_mem_size, lit(0, width: 2)))
    _lcam_mask_0_216 = mux(do_ld_search_0, mux(fired_load_incoming_REG, mem_ldq_incoming_e_0_bits_uop_mem_size, _lcam_mask_0_215), lit(0, width: 2))
    _lcam_mask_0_217 = (mux(do_st_search_0, _lcam_mask_0_214, _lcam_mask_0_216).resize(6) * lit(8, width: 6)).resize(6)
    lcam_mask_0 <= (_GEN_223 >> _lcam_mask_0_217)[7..0]
    _lcam_ldq_idx_0_218 = mux(fired_load_wakeup_REG, lcam_ldq_idx_REG, mux(fired_load_retry_REG, lcam_ldq_idx_REG_1, lit(0, width: 3)))
    lcam_ldq_idx_0 <= mux(fired_load_incoming_REG, mem_incoming_uop_0_ldq_idx, _lcam_ldq_idx_0_218)
    lcam_stq_idx_0 <= mux(_lcam_stq_idx_T, mem_incoming_uop_0_stq_idx, mux(fired_sta_retry_REG, lcam_stq_idx_REG, lit(0, width: 3)))
    _l_mask_mask_T_2 <= (lit(1, width: 15) << ldq_0_bits_addr_bits[2..0])
    _l_mask_mask_T_6 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_0_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_224 <= cat(
      lit(255, width: 8), mux(ldq_0_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_6[7..0], _l_mask_mask_T_2[7..0]
    )
    l_forwarders_0 <= (wb_forward_valid_0 & (~reduce_or(wb_forward_ldq_idx_0)))
    block_addr_matches_0 <= (lcam_addr_0[39..6] == ldq_0_bits_addr_bits[39..6])
    dword_addr_matches_0 <= (block_addr_matches_0 & (lcam_addr_0[5..3] == ldq_0_bits_addr_bits[5..3]))
    _mask_overlap_T <= ((_GEN_224 >> (ldq_0_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_225 <= (((fired_release_0 & ldq_0_valid) & ldq_0_bits_addr_valid) & block_addr_matches_0)
    _GEN_226 <= (ldq_0_bits_executed | ldq_0_bits_succeeded)
    _GEN_227 <= (_GEN_226 | l_forwarders_0)
    _GEN_228 <= cat(lit(0, width: 5), lcam_stq_idx_0)
    _GEN_229 <= (ldq_0_bits_st_dep_mask >> _GEN_228)
    __gen_230_219 = ((((do_st_search_0 & ldq_0_valid) & ldq_0_bits_addr_valid) & _GEN_227) & (~ldq_0_bits_addr_is_virtual))
    _GEN_230 <= (((__gen_230_219 & _GEN_229[0]) & dword_addr_matches_0) & reduce_or(_mask_overlap_T))
    __gen_231_220 = ((((do_ld_search_0 & ldq_0_valid) & ldq_0_bits_addr_valid) & (~ldq_0_bits_addr_is_virtual)) & dword_addr_matches_0)
    _GEN_231 <= (__gen_231_220 & reduce_or(_mask_overlap_T))
    searcher_is_older <= ((lcam_ldq_idx_0 < ldq_head) ^ reduce_or(ldq_head))
    _GEN_232 <= (((~_GEN_226) | nacking_loads_0) | older_nacked_REG)
    _GEN_233 <= (_GEN_225 | _GEN_230)
    _GEN_234 <= (lcam_ldq_idx_0 == lit(1, width: 3))
    _GEN_235 <= (lcam_ldq_idx_0 == lit(2, width: 3))
    _GEN_236 <= (lcam_ldq_idx_0 == lit(3, width: 3))
    _GEN_237 <= (lcam_ldq_idx_0 == lit(4, width: 3))
    _GEN_238 <= (lcam_ldq_idx_0 == lit(5, width: 3))
    _GEN_239 <= (lcam_ldq_idx_0 == lit(6, width: 3))
    _GEN_240 <= (reduce_or(lcam_ldq_idx_0) & _GEN_232)
    _l_mask_mask_T_17 <= (lit(1, width: 15) << ldq_1_bits_addr_bits[2..0])
    _l_mask_mask_T_21 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_1_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_241 <= cat(
      lit(255, width: 8), mux(ldq_1_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_21[7..0], _l_mask_mask_T_17[7..0]
    )
    l_forwarders_1_0 <= (wb_forward_valid_0 & (wb_forward_ldq_idx_0 == lit(1, width: 3)))
    block_addr_matches_1_0 <= (lcam_addr_0[39..6] == ldq_1_bits_addr_bits[39..6])
    dword_addr_matches_1_0 <= (block_addr_matches_1_0 & (lcam_addr_0[5..3] == ldq_1_bits_addr_bits[5..3]))
    _mask_overlap_T_2 <= ((_GEN_241 >> (ldq_1_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_242 <= (((fired_release_0 & ldq_1_valid) & ldq_1_bits_addr_valid) & block_addr_matches_1_0)
    _GEN_243 <= (ldq_1_bits_executed | ldq_1_bits_succeeded)
    _GEN_244 <= (_GEN_243 | l_forwarders_1_0)
    _GEN_245 <= (ldq_1_bits_st_dep_mask >> _GEN_228)
    __gen_246_221 = ((((do_st_search_0 & ldq_1_valid) & ldq_1_bits_addr_valid) & _GEN_244) & (~ldq_1_bits_addr_is_virtual))
    _GEN_246 <= (((__gen_246_221 & _GEN_245[0]) & dword_addr_matches_1_0) & reduce_or(_mask_overlap_T_2))
    __gen_247_222 = ((((do_ld_search_0 & ldq_1_valid) & ldq_1_bits_addr_valid) & (~ldq_1_bits_addr_is_virtual)) & dword_addr_matches_1_0)
    _GEN_247 <= (__gen_247_222 & reduce_or(_mask_overlap_T_2))
    searcher_is_older_1 <= (((lcam_ldq_idx_0 == lit(0, width: 3)) ^ (lcam_ldq_idx_0 < ldq_head)) ^ reduce_or(ldq_head[2..1]))
    _GEN_248 <= (((~_GEN_243) | nacking_loads_1) | older_nacked_REG_1)
    _GEN_249 <= (searcher_is_older_1 | _GEN_234)
    _GEN_250 <= (_GEN_242 | _GEN_246)
    _GEN_251 <= (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~_GEN_248))
    _l_mask_mask_T_32 <= (lit(1, width: 15) << ldq_2_bits_addr_bits[2..0])
    _l_mask_mask_T_36 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_2_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_252 <= cat(
      lit(255, width: 8), mux(ldq_2_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_36[7..0], _l_mask_mask_T_32[7..0]
    )
    l_forwarders_2_0 <= (wb_forward_valid_0 & (wb_forward_ldq_idx_0 == lit(2, width: 3)))
    block_addr_matches_2_0 <= (lcam_addr_0[39..6] == ldq_2_bits_addr_bits[39..6])
    dword_addr_matches_2_0 <= (block_addr_matches_2_0 & (lcam_addr_0[5..3] == ldq_2_bits_addr_bits[5..3]))
    _mask_overlap_T_4 <= ((_GEN_252 >> (ldq_2_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_253 <= (((fired_release_0 & ldq_2_valid) & ldq_2_bits_addr_valid) & block_addr_matches_2_0)
    _GEN_254 <= (ldq_2_bits_executed | ldq_2_bits_succeeded)
    _GEN_255 <= (_GEN_254 | l_forwarders_2_0)
    _GEN_256 <= (ldq_2_bits_st_dep_mask >> _GEN_228)
    __gen_257_223 = ((((do_st_search_0 & ldq_2_valid) & ldq_2_bits_addr_valid) & _GEN_255) & (~ldq_2_bits_addr_is_virtual))
    _GEN_257 <= (((__gen_257_223 & _GEN_256[0]) & dword_addr_matches_2_0) & reduce_or(_mask_overlap_T_4))
    __gen_258_224 = ((((do_ld_search_0 & ldq_2_valid) & ldq_2_bits_addr_valid) & (~ldq_2_bits_addr_is_virtual)) & dword_addr_matches_2_0)
    _GEN_258 <= (__gen_258_224 & reduce_or(_mask_overlap_T_4))
    searcher_is_older_2 <= (((lcam_ldq_idx_0 < lit(2, width: 3)) ^ (lcam_ldq_idx_0 < ldq_head)) ^ (ldq_head > lit(2, width: 3)))
    _GEN_259 <= (((~_GEN_254) | nacking_loads_2) | older_nacked_REG_2)
    _GEN_260 <= (searcher_is_older_2 | _GEN_235)
    _GEN_261 <= (_GEN_253 | _GEN_257)
    _GEN_262 <= (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~_GEN_259))
    _l_mask_mask_T_47 <= (lit(1, width: 15) << ldq_3_bits_addr_bits[2..0])
    _l_mask_mask_T_51 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_3_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_263 <= cat(
      lit(255, width: 8), mux(ldq_3_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_51[7..0], _l_mask_mask_T_47[7..0]
    )
    l_forwarders_3_0 <= (wb_forward_valid_0 & (wb_forward_ldq_idx_0 == lit(3, width: 3)))
    block_addr_matches_3_0 <= (lcam_addr_0[39..6] == ldq_3_bits_addr_bits[39..6])
    dword_addr_matches_3_0 <= (block_addr_matches_3_0 & (lcam_addr_0[5..3] == ldq_3_bits_addr_bits[5..3]))
    _mask_overlap_T_6 <= ((_GEN_263 >> (ldq_3_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_264 <= (((fired_release_0 & ldq_3_valid) & ldq_3_bits_addr_valid) & block_addr_matches_3_0)
    _GEN_265 <= (ldq_3_bits_executed | ldq_3_bits_succeeded)
    _GEN_266 <= (_GEN_265 | l_forwarders_3_0)
    _GEN_267 <= (ldq_3_bits_st_dep_mask >> _GEN_228)
    __gen_268_225 = ((((do_st_search_0 & ldq_3_valid) & ldq_3_bits_addr_valid) & _GEN_266) & (~ldq_3_bits_addr_is_virtual))
    _GEN_268 <= (((__gen_268_225 & _GEN_267[0]) & dword_addr_matches_3_0) & reduce_or(_mask_overlap_T_6))
    __gen_269_226 = ((((do_ld_search_0 & ldq_3_valid) & ldq_3_bits_addr_valid) & (~ldq_3_bits_addr_is_virtual)) & dword_addr_matches_3_0)
    _GEN_269 <= (__gen_269_226 & reduce_or(_mask_overlap_T_6))
    searcher_is_older_3 <= (((lcam_ldq_idx_0 < lit(3, width: 3)) ^ (lcam_ldq_idx_0 < ldq_head)) ^ ldq_head[2])
    _GEN_270 <= (((~_GEN_265) | nacking_loads_3) | older_nacked_REG_3)
    _GEN_271 <= (searcher_is_older_3 | _GEN_236)
    _GEN_272 <= (_GEN_264 | _GEN_268)
    _GEN_273 <= (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~_GEN_270))
    _l_mask_mask_T_62 <= (lit(1, width: 15) << ldq_4_bits_addr_bits[2..0])
    _l_mask_mask_T_66 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_4_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_274 <= cat(
      lit(255, width: 8), mux(ldq_4_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_66[7..0], _l_mask_mask_T_62[7..0]
    )
    l_forwarders_4_0 <= (wb_forward_valid_0 & (wb_forward_ldq_idx_0 == lit(4, width: 3)))
    block_addr_matches_4_0 <= (lcam_addr_0[39..6] == ldq_4_bits_addr_bits[39..6])
    dword_addr_matches_4_0 <= (block_addr_matches_4_0 & (lcam_addr_0[5..3] == ldq_4_bits_addr_bits[5..3]))
    _mask_overlap_T_8 <= ((_GEN_274 >> (ldq_4_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_275 <= (((fired_release_0 & ldq_4_valid) & ldq_4_bits_addr_valid) & block_addr_matches_4_0)
    _GEN_276 <= (ldq_4_bits_executed | ldq_4_bits_succeeded)
    _GEN_277 <= (_GEN_276 | l_forwarders_4_0)
    _GEN_278 <= (ldq_4_bits_st_dep_mask >> _GEN_228)
    __gen_279_227 = ((((do_st_search_0 & ldq_4_valid) & ldq_4_bits_addr_valid) & _GEN_277) & (~ldq_4_bits_addr_is_virtual))
    _GEN_279 <= (((__gen_279_227 & _GEN_278[0]) & dword_addr_matches_4_0) & reduce_or(_mask_overlap_T_8))
    __gen_280_228 = ((((do_ld_search_0 & ldq_4_valid) & ldq_4_bits_addr_valid) & (~ldq_4_bits_addr_is_virtual)) & dword_addr_matches_4_0)
    _GEN_280 <= (__gen_280_228 & reduce_or(_mask_overlap_T_8))
    searcher_is_older_4 <= ((lcam_ldq_idx_0[2] ^ (ldq_head > lit(4, width: 3))) ^ lcam_ldq_idx_0.uge(ldq_head))
    _GEN_281 <= (((~_GEN_276) | nacking_loads_4) | older_nacked_REG_4)
    _GEN_282 <= (searcher_is_older_4 | _GEN_237)
    _GEN_283 <= (_GEN_275 | _GEN_279)
    _GEN_284 <= (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~_GEN_281))
    _l_mask_mask_T_77 <= (lit(1, width: 15) << ldq_5_bits_addr_bits[2..0])
    _l_mask_mask_T_81 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_5_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_285 <= cat(
      lit(255, width: 8), mux(ldq_5_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_81[7..0], _l_mask_mask_T_77[7..0]
    )
    l_forwarders_5_0 <= (wb_forward_valid_0 & (wb_forward_ldq_idx_0 == lit(5, width: 3)))
    block_addr_matches_5_0 <= (lcam_addr_0[39..6] == ldq_5_bits_addr_bits[39..6])
    dword_addr_matches_5_0 <= (block_addr_matches_5_0 & (lcam_addr_0[5..3] == ldq_5_bits_addr_bits[5..3]))
    _mask_overlap_T_10 <= ((_GEN_285 >> (ldq_5_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_286 <= (((fired_release_0 & ldq_5_valid) & ldq_5_bits_addr_valid) & block_addr_matches_5_0)
    _GEN_287 <= (ldq_5_bits_executed | ldq_5_bits_succeeded)
    _GEN_288 <= (_GEN_287 | l_forwarders_5_0)
    _GEN_289 <= (ldq_5_bits_st_dep_mask >> _GEN_228)
    __gen_290_229 = ((((do_st_search_0 & ldq_5_valid) & ldq_5_bits_addr_valid) & _GEN_288) & (~ldq_5_bits_addr_is_virtual))
    _GEN_290 <= (((__gen_290_229 & _GEN_289[0]) & dword_addr_matches_5_0) & reduce_or(_mask_overlap_T_10))
    __gen_291_230 = ((((do_ld_search_0 & ldq_5_valid) & ldq_5_bits_addr_valid) & (~ldq_5_bits_addr_is_virtual)) & dword_addr_matches_5_0)
    _GEN_291 <= (__gen_291_230 & reduce_or(_mask_overlap_T_10))
    searcher_is_older_5 <= (((lcam_ldq_idx_0 < lit(5, width: 3)) ^ (lcam_ldq_idx_0 < ldq_head)) ^ (ldq_head > lit(5, width: 3)))
    _GEN_292 <= (((~_GEN_287) | nacking_loads_5) | older_nacked_REG_5)
    _GEN_293 <= (searcher_is_older_5 | _GEN_238)
    _GEN_294 <= (_GEN_286 | _GEN_290)
    _GEN_295 <= (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~_GEN_292))
    _l_mask_mask_T_92 <= (lit(1, width: 15) << ldq_6_bits_addr_bits[2..0])
    _l_mask_mask_T_96 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_6_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_296 <= cat(
      lit(255, width: 8), mux(ldq_6_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_96[7..0], _l_mask_mask_T_92[7..0]
    )
    l_forwarders_6_0 <= (wb_forward_valid_0 & (wb_forward_ldq_idx_0 == lit(6, width: 3)))
    block_addr_matches_6_0 <= (lcam_addr_0[39..6] == ldq_6_bits_addr_bits[39..6])
    dword_addr_matches_6_0 <= (block_addr_matches_6_0 & (lcam_addr_0[5..3] == ldq_6_bits_addr_bits[5..3]))
    _mask_overlap_T_12 <= ((_GEN_296 >> (ldq_6_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_297 <= (((fired_release_0 & ldq_6_valid) & ldq_6_bits_addr_valid) & block_addr_matches_6_0)
    _GEN_298 <= (ldq_6_bits_executed | ldq_6_bits_succeeded)
    _GEN_299 <= (_GEN_298 | l_forwarders_6_0)
    _GEN_300 <= (ldq_6_bits_st_dep_mask >> _GEN_228)
    __gen_301_231 = ((((do_st_search_0 & ldq_6_valid) & ldq_6_bits_addr_valid) & _GEN_299) & (~ldq_6_bits_addr_is_virtual))
    _GEN_301 <= (((__gen_301_231 & _GEN_300[0]) & dword_addr_matches_6_0) & reduce_or(_mask_overlap_T_12))
    __gen_302_232 = ((((do_ld_search_0 & ldq_6_valid) & ldq_6_bits_addr_valid) & (~ldq_6_bits_addr_is_virtual)) & dword_addr_matches_6_0)
    _GEN_302 <= (__gen_302_232 & reduce_or(_mask_overlap_T_12))
    searcher_is_older_6 <= (((lcam_ldq_idx_0[2..1] != lit(3, width: 2)) ^ (lcam_ldq_idx_0 < ldq_head)) ^ reduce_and(ldq_head))
    _GEN_303 <= (((~_GEN_298) | nacking_loads_6) | older_nacked_REG_6)
    _GEN_304 <= (searcher_is_older_6 | _GEN_239)
    _GEN_305 <= (_GEN_297 | _GEN_301)
    _GEN_306 <= (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~_GEN_303))
    _l_mask_mask_T_107 <= (lit(1, width: 15) << ldq_7_bits_addr_bits[2..0])
    _l_mask_mask_T_111 <= (lit(3, width: 15) << cat(lit(0, width: 12), ldq_7_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_307 <= cat(
      lit(255, width: 8), mux(ldq_7_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _l_mask_mask_T_111[7..0], _l_mask_mask_T_107[7..0]
    )
    l_forwarders_7_0 <= (wb_forward_valid_0 & reduce_and(wb_forward_ldq_idx_0))
    block_addr_matches_7_0 <= (lcam_addr_0[39..6] == ldq_7_bits_addr_bits[39..6])
    dword_addr_matches_7_0 <= (block_addr_matches_7_0 & (lcam_addr_0[5..3] == ldq_7_bits_addr_bits[5..3]))
    _mask_overlap_T_14 <= ((_GEN_307 >> (ldq_7_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0] & lcam_mask_0)
    _GEN_308 <= (((fired_release_0 & ldq_7_valid) & ldq_7_bits_addr_valid) & block_addr_matches_7_0)
    _GEN_309 <= (ldq_7_bits_executed | ldq_7_bits_succeeded)
    _GEN_310 <= (_GEN_309 | l_forwarders_7_0)
    _GEN_311 <= (ldq_7_bits_st_dep_mask >> _GEN_228)
    __gen_312_233 = ((((do_st_search_0 & ldq_7_valid) & ldq_7_bits_addr_valid) & _GEN_310) & (~ldq_7_bits_addr_is_virtual))
    _GEN_312 <= (((__gen_312_233 & _GEN_311[0]) & dword_addr_matches_7_0) & reduce_or(_mask_overlap_T_14))
    __gen_313_234 = ((((do_ld_search_0 & ldq_7_valid) & ldq_7_bits_addr_valid) & (~ldq_7_bits_addr_is_virtual)) & dword_addr_matches_7_0)
    _GEN_313 <= (__gen_313_234 & reduce_or(_mask_overlap_T_14))
    searcher_is_older_7 <= ((lcam_ldq_idx_0 != lit(7, width: 3)) ^ (lcam_ldq_idx_0 < ldq_head))
    _GEN_314 <= (((~_GEN_309) | nacking_loads_7) | older_nacked_REG_7)
    _GEN_315 <= (_GEN_308 | _GEN_312)
    _GEN_316 <= (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~((~reduce_and(lcam_ldq_idx_0)) & _GEN_314)))
    __gen_317_235 = mux(_GEN_251, (((((~_GEN_233) & _GEN_231) & (~searcher_is_older)) & _GEN_240) & io_dmem_s1_kill_0_REG), io_dmem_s1_kill_0_REG_1)
    __gen_317_236 = mux(_GEN_284, mux(_GEN_273, mux(_GEN_262, __gen_317_235, io_dmem_s1_kill_0_REG_2), io_dmem_s1_kill_0_REG_3), io_dmem_s1_kill_0_REG_4)
    _GEN_317 <= mux(_GEN_316, mux(_GEN_306, mux(_GEN_295, __gen_317_236, io_dmem_s1_kill_0_REG_5), io_dmem_s1_kill_0_REG_6), io_dmem_s1_kill_0_REG_7)
    _can_forward_0_237 = (((((((_GEN_316 & _GEN_306) & _GEN_295) & _GEN_284) & _GEN_273) & _GEN_262) & _GEN_251) & (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~_GEN_240)))
    can_forward_0 <= (_can_forward_0_237 & mux(_can_forward_T, (~mem_tlb_uncacheable_0), (~(_GEN_191 >> lcam_ldq_idx_0)[0])))
    dword_addr_matches_8_0 <= ((stq_0_bits_addr_valid & (~stq_0_bits_addr_is_virtual)) & (stq_0_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_2 <= (lit(1, width: 15) << stq_0_bits_addr_bits[2..0])
    _write_mask_mask_T_6 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_0_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_318 <= cat(
      lit(255, width: 8), mux(stq_0_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_6[7..0], _write_mask_mask_T_2[7..0]
    )
    _GEN_319 <= ((do_ld_search_0 & stq_0_valid) & lcam_st_dep_mask_0[0])
    _GEN_320 <= (lcam_mask_0 & (_GEN_318 >> (stq_0_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_321_238 = ((((_GEN_320 == lcam_mask_0) & (~stq_0_bits_uop_is_fence)) & (~stq_0_bits_uop_is_amo)) & dword_addr_matches_8_0)
    _GEN_321 <= (__gen_321_238 & can_forward_0)
    _GEN_322 <= (reduce_or(_GEN_320) & dword_addr_matches_8_0)
    _GEN_323 <= (stq_0_bits_uop_is_fence | stq_0_bits_uop_is_amo)
    ldst_addr_matches_0_0 <= (_GEN_319 & ((_GEN_321 | _GEN_322) | _GEN_323))
    __gen_324_239 = mux(_GEN_321, io_dmem_s1_kill_0_REG_8, mux(_GEN_322, io_dmem_s1_kill_0_REG_9, mux(_GEN_323, io_dmem_s1_kill_0_REG_10, _GEN_317)))
    _GEN_324 <= mux(_GEN_319, __gen_324_239, _GEN_317)
    dword_addr_matches_9_0 <= ((stq_1_bits_addr_valid & (~stq_1_bits_addr_is_virtual)) & (stq_1_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_17 <= (lit(1, width: 15) << stq_1_bits_addr_bits[2..0])
    _write_mask_mask_T_21 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_1_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_325 <= cat(
      lit(255, width: 8), mux(stq_1_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_21[7..0], _write_mask_mask_T_17[7..0]
    )
    _GEN_326 <= ((do_ld_search_0 & stq_1_valid) & lcam_st_dep_mask_0[1])
    _GEN_327 <= (lcam_mask_0 & (_GEN_325 >> (stq_1_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_328_240 = ((((_GEN_327 == lcam_mask_0) & (~stq_1_bits_uop_is_fence)) & (~stq_1_bits_uop_is_amo)) & dword_addr_matches_9_0)
    _GEN_328 <= (__gen_328_240 & can_forward_0)
    _GEN_329 <= (reduce_or(_GEN_327) & dword_addr_matches_9_0)
    _GEN_330 <= (stq_1_bits_uop_is_fence | stq_1_bits_uop_is_amo)
    ldst_addr_matches_0_1 <= (_GEN_326 & ((_GEN_328 | _GEN_329) | _GEN_330))
    __gen_331_241 = mux(_GEN_328, io_dmem_s1_kill_0_REG_11, mux(_GEN_329, io_dmem_s1_kill_0_REG_12, mux(_GEN_330, io_dmem_s1_kill_0_REG_13, _GEN_324)))
    _GEN_331 <= mux(_GEN_326, __gen_331_241, _GEN_324)
    dword_addr_matches_10_0 <= ((stq_2_bits_addr_valid & (~stq_2_bits_addr_is_virtual)) & (stq_2_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_32 <= (lit(1, width: 15) << stq_2_bits_addr_bits[2..0])
    _write_mask_mask_T_36 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_2_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_332 <= cat(
      lit(255, width: 8), mux(stq_2_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_36[7..0], _write_mask_mask_T_32[7..0]
    )
    _GEN_333 <= ((do_ld_search_0 & stq_2_valid) & lcam_st_dep_mask_0[2])
    _GEN_334 <= (lcam_mask_0 & (_GEN_332 >> (stq_2_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_335_242 = ((((_GEN_334 == lcam_mask_0) & (~stq_2_bits_uop_is_fence)) & (~stq_2_bits_uop_is_amo)) & dword_addr_matches_10_0)
    _GEN_335 <= (__gen_335_242 & can_forward_0)
    _GEN_336 <= (reduce_or(_GEN_334) & dword_addr_matches_10_0)
    _GEN_337 <= (stq_2_bits_uop_is_fence | stq_2_bits_uop_is_amo)
    ldst_addr_matches_0_2 <= (_GEN_333 & ((_GEN_335 | _GEN_336) | _GEN_337))
    __gen_338_243 = mux(_GEN_335, io_dmem_s1_kill_0_REG_14, mux(_GEN_336, io_dmem_s1_kill_0_REG_15, mux(_GEN_337, io_dmem_s1_kill_0_REG_16, _GEN_331)))
    _GEN_338 <= mux(_GEN_333, __gen_338_243, _GEN_331)
    dword_addr_matches_11_0 <= ((stq_3_bits_addr_valid & (~stq_3_bits_addr_is_virtual)) & (stq_3_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_47 <= (lit(1, width: 15) << stq_3_bits_addr_bits[2..0])
    _write_mask_mask_T_51 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_3_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_339 <= cat(
      lit(255, width: 8), mux(stq_3_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_51[7..0], _write_mask_mask_T_47[7..0]
    )
    _GEN_340 <= ((do_ld_search_0 & stq_3_valid) & lcam_st_dep_mask_0[3])
    _GEN_341 <= (lcam_mask_0 & (_GEN_339 >> (stq_3_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_342_244 = ((((_GEN_341 == lcam_mask_0) & (~stq_3_bits_uop_is_fence)) & (~stq_3_bits_uop_is_amo)) & dword_addr_matches_11_0)
    _GEN_342 <= (__gen_342_244 & can_forward_0)
    _GEN_343 <= (reduce_or(_GEN_341) & dword_addr_matches_11_0)
    _GEN_344 <= (stq_3_bits_uop_is_fence | stq_3_bits_uop_is_amo)
    ldst_addr_matches_0_3 <= (_GEN_340 & ((_GEN_342 | _GEN_343) | _GEN_344))
    __gen_345_245 = mux(_GEN_342, io_dmem_s1_kill_0_REG_17, mux(_GEN_343, io_dmem_s1_kill_0_REG_18, mux(_GEN_344, io_dmem_s1_kill_0_REG_19, _GEN_338)))
    _GEN_345 <= mux(_GEN_340, __gen_345_245, _GEN_338)
    dword_addr_matches_12_0 <= ((stq_4_bits_addr_valid & (~stq_4_bits_addr_is_virtual)) & (stq_4_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_62 <= (lit(1, width: 15) << stq_4_bits_addr_bits[2..0])
    _write_mask_mask_T_66 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_4_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_346 <= cat(
      lit(255, width: 8), mux(stq_4_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_66[7..0], _write_mask_mask_T_62[7..0]
    )
    _GEN_347 <= ((do_ld_search_0 & stq_4_valid) & lcam_st_dep_mask_0[4])
    _GEN_348 <= (lcam_mask_0 & (_GEN_346 >> (stq_4_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_349_246 = ((((_GEN_348 == lcam_mask_0) & (~stq_4_bits_uop_is_fence)) & (~stq_4_bits_uop_is_amo)) & dword_addr_matches_12_0)
    _GEN_349 <= (__gen_349_246 & can_forward_0)
    _GEN_350 <= (reduce_or(_GEN_348) & dword_addr_matches_12_0)
    _GEN_351 <= (stq_4_bits_uop_is_fence | stq_4_bits_uop_is_amo)
    ldst_addr_matches_0_4 <= (_GEN_347 & ((_GEN_349 | _GEN_350) | _GEN_351))
    __gen_352_247 = mux(_GEN_349, io_dmem_s1_kill_0_REG_20, mux(_GEN_350, io_dmem_s1_kill_0_REG_21, mux(_GEN_351, io_dmem_s1_kill_0_REG_22, _GEN_345)))
    _GEN_352 <= mux(_GEN_347, __gen_352_247, _GEN_345)
    dword_addr_matches_13_0 <= ((stq_5_bits_addr_valid & (~stq_5_bits_addr_is_virtual)) & (stq_5_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_77 <= (lit(1, width: 15) << stq_5_bits_addr_bits[2..0])
    _write_mask_mask_T_81 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_5_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_353 <= cat(
      lit(255, width: 8), mux(stq_5_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_81[7..0], _write_mask_mask_T_77[7..0]
    )
    _GEN_354 <= ((do_ld_search_0 & stq_5_valid) & lcam_st_dep_mask_0[5])
    _GEN_355 <= (lcam_mask_0 & (_GEN_353 >> (stq_5_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_356_248 = ((((_GEN_355 == lcam_mask_0) & (~stq_5_bits_uop_is_fence)) & (~stq_5_bits_uop_is_amo)) & dword_addr_matches_13_0)
    _GEN_356 <= (__gen_356_248 & can_forward_0)
    _GEN_357 <= (reduce_or(_GEN_355) & dword_addr_matches_13_0)
    _GEN_358 <= (stq_5_bits_uop_is_fence | stq_5_bits_uop_is_amo)
    ldst_addr_matches_0_5 <= (_GEN_354 & ((_GEN_356 | _GEN_357) | _GEN_358))
    __gen_359_249 = mux(_GEN_356, io_dmem_s1_kill_0_REG_23, mux(_GEN_357, io_dmem_s1_kill_0_REG_24, mux(_GEN_358, io_dmem_s1_kill_0_REG_25, _GEN_352)))
    _GEN_359 <= mux(_GEN_354, __gen_359_249, _GEN_352)
    dword_addr_matches_14_0 <= ((stq_6_bits_addr_valid & (~stq_6_bits_addr_is_virtual)) & (stq_6_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_92 <= (lit(1, width: 15) << stq_6_bits_addr_bits[2..0])
    _write_mask_mask_T_96 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_6_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_360 <= cat(
      lit(255, width: 8), mux(stq_6_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_96[7..0], _write_mask_mask_T_92[7..0]
    )
    _GEN_361 <= ((do_ld_search_0 & stq_6_valid) & lcam_st_dep_mask_0[6])
    _GEN_362 <= (lcam_mask_0 & (_GEN_360 >> (stq_6_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_363_250 = ((((_GEN_362 == lcam_mask_0) & (~stq_6_bits_uop_is_fence)) & (~stq_6_bits_uop_is_amo)) & dword_addr_matches_14_0)
    _GEN_363 <= (__gen_363_250 & can_forward_0)
    _GEN_364 <= (reduce_or(_GEN_362) & dword_addr_matches_14_0)
    _GEN_365 <= (stq_6_bits_uop_is_fence | stq_6_bits_uop_is_amo)
    ldst_addr_matches_0_6 <= (_GEN_361 & ((_GEN_363 | _GEN_364) | _GEN_365))
    __gen_366_251 = mux(_GEN_363, io_dmem_s1_kill_0_REG_26, mux(_GEN_364, io_dmem_s1_kill_0_REG_27, mux(_GEN_365, io_dmem_s1_kill_0_REG_28, _GEN_359)))
    _GEN_366 <= mux(_GEN_361, __gen_366_251, _GEN_359)
    dword_addr_matches_15_0 <= ((stq_7_bits_addr_valid & (~stq_7_bits_addr_is_virtual)) & (stq_7_bits_addr_bits[31..3] == lcam_addr_0[31..3]))
    _write_mask_mask_T_107 <= (lit(1, width: 15) << stq_7_bits_addr_bits[2..0])
    _write_mask_mask_T_111 <= (lit(3, width: 15) << cat(lit(0, width: 12), stq_7_bits_addr_bits[2..1], lit(0, width: 1)))
    _GEN_367 <= cat(
      lit(255, width: 8), mux(stq_7_bits_addr_bits[2], lit(240, width: 8), lit(15, width: 8)),
      _write_mask_mask_T_111[7..0], _write_mask_mask_T_107[7..0]
    )
    _GEN_368 <= ((do_ld_search_0 & stq_7_valid) & lcam_st_dep_mask_0[7])
    _GEN_369 <= (lcam_mask_0 & (_GEN_367 >> (stq_7_bits_uop_mem_size.resize(6) * lit(8, width: 6)).resize(6))[7..0])
    __gen_370_252 = ((((_GEN_369 == lcam_mask_0) & (~stq_7_bits_uop_is_fence)) & (~stq_7_bits_uop_is_amo)) & dword_addr_matches_15_0)
    _GEN_370 <= (__gen_370_252 & can_forward_0)
    _GEN_371 <= (reduce_or(_GEN_369) & dword_addr_matches_15_0)
    _GEN_372 <= (stq_7_bits_uop_is_fence | stq_7_bits_uop_is_amo)
    ldst_addr_matches_0_7 <= (_GEN_368 & ((_GEN_370 | _GEN_371) | _GEN_372))
    block_load_wakeup <= (reduce_and(store_blocked_counter) | self.REG_2)
    io_core_spec_ld_wakeup_0_valid_0 <= ((fired_load_incoming_REG & (~mem_incoming_uop_0_fp_val)) & reduce_or(mem_incoming_uop_0_pdst))
    _GEN_373 <= (io_dmem_nack_0_valid & io_dmem_nack_0_bits_is_hella)
    _GEN_374 <= (hella_state == lit(4, width: 3))
    _GEN_375 <= (hella_state == lit(6, width: 3))
    _GEN_376 <= (io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella))
    _GEN_377 <= ((_GEN_376 & io_dmem_nack_0_bits_uop_uses_ldq) & (~reset))
    _GEN_378 <= (io_dmem_nack_0_bits_uop_ldq_idx == lit(0, width: 3))
    _GEN_379 <= (io_dmem_nack_0_bits_uop_ldq_idx == lit(1, width: 3))
    _GEN_380 <= (io_dmem_nack_0_bits_uop_ldq_idx == lit(2, width: 3))
    _GEN_381 <= (io_dmem_nack_0_bits_uop_ldq_idx == lit(3, width: 3))
    _GEN_382 <= (io_dmem_nack_0_bits_uop_ldq_idx == lit(4, width: 3))
    _GEN_383 <= (io_dmem_nack_0_bits_uop_ldq_idx == lit(5, width: 3))
    _GEN_384 <= (io_dmem_nack_0_bits_uop_ldq_idx == lit(6, width: 3))
    nacking_loads_0 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & _GEN_378)
    nacking_loads_1 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & _GEN_379)
    nacking_loads_2 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & _GEN_380)
    nacking_loads_3 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & _GEN_381)
    nacking_loads_4 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & _GEN_382)
    nacking_loads_5 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & _GEN_383)
    nacking_loads_6 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & _GEN_384)
    nacking_loads_7 <= (((io_dmem_nack_0_valid & (~io_dmem_nack_0_bits_is_hella)) & io_dmem_nack_0_bits_uop_uses_ldq) & reduce_and(io_dmem_nack_0_bits_uop_ldq_idx))
    _GEN_385 <= (io_dmem_resp_0_valid & io_dmem_resp_0_bits_uop_uses_ldq)
    send_iresp <= ((_GEN_166 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0] == lit(0, width: 2))
    send_fresp <= ((_GEN_166 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0] == lit(1, width: 2))
    _GEN_386 <= (io_dmem_resp_0_bits_uop_uses_stq & io_dmem_resp_0_bits_uop_is_amo)
    dmem_resp_fired_0 <= (io_dmem_resp_0_valid & (io_dmem_resp_0_bits_uop_uses_ldq | _GEN_386))
    _GEN_387 <= (dmem_resp_fired_0 & wb_forward_valid_0)
    _GEN_388 <= ((~dmem_resp_fired_0) & wb_forward_valid_0)
    _GEN_389 <= (_GEN_97 >> (wb_forward_ldq_idx_0.resize(7) * lit(8, width: 7)).resize(7))[7..0]
    _GEN_390 <= (_GEN_135 >> (wb_forward_ldq_idx_0.resize(7) * lit(5, width: 7)).resize(7))[4..0]
    _GEN_391 <= (_GEN_138 >> (wb_forward_ldq_idx_0.resize(7) * lit(6, width: 7)).resize(7))[5..0]
    size_1 <= (_GEN_99 >> (wb_forward_ldq_idx_0.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    _GEN_392 <= (_GEN_151 >> wb_forward_ldq_idx_0)[0]
    _GEN_393 <= (_GEN_154 >> wb_forward_ldq_idx_0)[0]
    _GEN_394 <= (_GEN_156 >> wb_forward_ldq_idx_0)[0]
    _GEN_395 <= (_GEN_166 >> (wb_forward_ldq_idx_0.resize(5) * lit(2, width: 5)).resize(5))[1..0]
    live <= ((io_core_brupdate_b1_mispredict_mask & _GEN_389) == lit(0, width: 8))
    _GEN_396 <= (_GEN_90 >> wb_forward_stq_idx_0)[0]
    _GEN_397 <= (_GEN_91 >> (wb_forward_stq_idx_0.resize(10) * lit(64, width: 10)).resize(10))[63..0]
    _GEN_398 <= cat(
      _GEN_397, _GEN_397[31..0].replicate(2), _GEN_397[15..0].replicate(2).replicate(2),
      _GEN_397[7..0].replicate(2).replicate(2).replicate(2)
    )
    __gen_399_253 = ((_GEN_56 >> (wb_forward_stq_idx_0.resize(5) * lit(2, width: 5)).resize(5))[1..0].resize(9) * lit(64, width: 9)).resize(9)
    _GEN_399 <= (_GEN_398 >> __gen_399_253)[63..0]
    _GEN_400 <= (_GEN_387 | (~_GEN_388))
    io_core_exe_0_iresp_valid_0 <= mux(_GEN_400, (io_dmem_resp_0_valid & mux(io_dmem_resp_0_bits_uop_uses_ldq, send_iresp, _GEN_386)), (((_GEN_395 == lit(0, width: 2)) & _GEN_396) & live))
    io_core_exe_0_fresp_valid_0 <= mux(_GEN_400, (_GEN_385 & send_fresp), (((_GEN_395 == lit(1, width: 2)) & _GEN_396) & live))
    io_core_exe_0_iresp_bits_data_zeroed <= mux(wb_forward_ld_addr_0[2], _GEN_399[63..32], _GEN_399[31..0])
    _ldq_bits_debug_wb_data_T_1 <= (size_1 == lit(2, width: 2))
    io_core_exe_0_iresp_bits_data_zeroed_1 <= mux(wb_forward_ld_addr_0[1], io_core_exe_0_iresp_bits_data_zeroed[31..16], io_core_exe_0_iresp_bits_data_zeroed[15..0])
    _ldq_bits_debug_wb_data_T_9 <= (size_1 == lit(1, width: 2))
    io_core_exe_0_iresp_bits_data_zeroed_2 <= mux(wb_forward_ld_addr_0[0], io_core_exe_0_iresp_bits_data_zeroed_1[15..8], io_core_exe_0_iresp_bits_data_zeroed_1[7..0])
    _ldq_bits_debug_wb_data_T_17 <= (size_1 == lit(0, width: 2))
    io_core_exe_0_fresp_bits_data_zeroed <= mux(wb_forward_ld_addr_0[2], _GEN_399[63..32], _GEN_399[31..0])
    io_core_exe_0_fresp_bits_data_zeroed_1 <= mux(wb_forward_ld_addr_0[1], io_core_exe_0_fresp_bits_data_zeroed[31..16], io_core_exe_0_fresp_bits_data_zeroed[15..0])
    io_core_exe_0_fresp_bits_data_zeroed_2 <= mux(wb_forward_ld_addr_0[0], io_core_exe_0_fresp_bits_data_zeroed_1[15..8], io_core_exe_0_fresp_bits_data_zeroed_1[7..0])
    _GEN_401 <= (io_core_brupdate_b1_mispredict_mask & stq_0_bits_uop_br_mask)
    _GEN_402 <= (stq_0_valid & reduce_or(_GEN_401))
    _GEN_403 <= (io_core_brupdate_b1_mispredict_mask & stq_1_bits_uop_br_mask)
    _GEN_404 <= (stq_1_valid & reduce_or(_GEN_403))
    _GEN_405 <= (io_core_brupdate_b1_mispredict_mask & stq_2_bits_uop_br_mask)
    _GEN_406 <= (stq_2_valid & reduce_or(_GEN_405))
    _GEN_407 <= (io_core_brupdate_b1_mispredict_mask & stq_3_bits_uop_br_mask)
    _GEN_408 <= (stq_3_valid & reduce_or(_GEN_407))
    _GEN_409 <= (io_core_brupdate_b1_mispredict_mask & stq_4_bits_uop_br_mask)
    _GEN_410 <= (stq_4_valid & reduce_or(_GEN_409))
    _GEN_411 <= (io_core_brupdate_b1_mispredict_mask & stq_5_bits_uop_br_mask)
    _GEN_412 <= (stq_5_valid & reduce_or(_GEN_411))
    _GEN_413 <= (io_core_brupdate_b1_mispredict_mask & stq_6_bits_uop_br_mask)
    _GEN_414 <= (stq_6_valid & reduce_or(_GEN_413))
    _GEN_415 <= (io_core_brupdate_b1_mispredict_mask & stq_7_bits_uop_br_mask)
    _GEN_416 <= (stq_7_valid & reduce_or(_GEN_415))
    commit_store <= (io_core_commit_valids_0 & io_core_commit_uops_0_uses_stq)
    commit_load <= (io_core_commit_valids_0 & io_core_commit_uops_0_uses_ldq)
    idx <= mux(commit_store, stq_commit_head, ldq_head)
    _GEN_417 <= (((~commit_store) & commit_load) & (~reset))
    _GEN_425 <= (_GEN_58 >> stq_head)[0]
    _GEN_426 <= cat(
      stq_7_bits_succeeded, stq_6_bits_succeeded, stq_5_bits_succeeded, stq_4_bits_succeeded,
      stq_3_bits_succeeded, stq_2_bits_succeeded, stq_1_bits_succeeded, stq_0_bits_succeeded
    )
    _GEN_427 <= ((_GEN_3 >> stq_head)[0] & (_GEN_93 >> stq_head)[0])
    _GEN_428 <= (_GEN_425 & (~io_dmem_ordered))
    store_needs_order <= (_GEN_427 & _GEN_428)
    clear_store <= (_GEN_427 & mux(_GEN_425, io_dmem_ordered, (_GEN_426 >> stq_head)[0]))
    io_hellacache_req_ready_0 <= (hella_state == lit(0, width: 3))
    _GEN_0 <= (~io_hellacache_req_ready_0)
    _GEN_429 <= (hella_state == lit(3, width: 3))
    _GEN_430 <= (io_hellacache_req_ready_0 | _GEN_2)
    _GEN_431 <= (hella_state == lit(2, width: 3))
    _GEN_432 <= (io_dmem_resp_0_valid & io_dmem_resp_0_bits_is_hella)
    _GEN <= (~((((io_hellacache_req_ready_0 | _GEN_2) | _GEN_429) | _GEN_431) | _GEN_374))
    _GEN_433 <= mux((_GEN_375 & _GEN_432), lit(0, width: 3), hella_state)
    _ldq_7_bits_st_dep_mask_T <= (lit(1, width: 8) << stq_head)
    _GEN_434 <= (~clear_store).replicate(8)
    next_live_store_mask <= ((_GEN_434 | (~_ldq_7_bits_st_dep_mask_T)) & live_store_mask)
    _GEN_435 <= (dis_ld_val & (ldq_tail == lit(0, width: 3)))
    _GEN_436 <= (_GEN_435 | ldq_0_valid)
    _GEN_437 <= (dis_ld_val & (ldq_tail == lit(1, width: 3)))
    _GEN_438 <= (_GEN_437 | ldq_1_valid)
    _GEN_439 <= (dis_ld_val & (ldq_tail == lit(2, width: 3)))
    _GEN_440 <= (_GEN_439 | ldq_2_valid)
    _GEN_441 <= (dis_ld_val & (ldq_tail == lit(3, width: 3)))
    _GEN_442 <= (_GEN_441 | ldq_3_valid)
    _GEN_443 <= (dis_ld_val & (ldq_tail == lit(4, width: 3)))
    _GEN_444 <= (_GEN_443 | ldq_4_valid)
    _GEN_445 <= (dis_ld_val & (ldq_tail == lit(5, width: 3)))
    _GEN_446 <= (_GEN_445 | ldq_5_valid)
    _GEN_447 <= (dis_ld_val & (ldq_tail == lit(6, width: 3)))
    _GEN_448 <= (_GEN_447 | ldq_6_valid)
    _GEN_449 <= (dis_ld_val & reduce_and(ldq_tail))
    _GEN_450 <= (_GEN_449 | ldq_7_valid)
    _GEN_451 <= ((~_GEN_435) & ldq_0_bits_order_fail)
    _GEN_452 <= ((~_GEN_437) & ldq_1_bits_order_fail)
    _GEN_453 <= ((~_GEN_439) & ldq_2_bits_order_fail)
    _GEN_454 <= ((~_GEN_441) & ldq_3_bits_order_fail)
    _GEN_455 <= ((~_GEN_443) & ldq_4_bits_order_fail)
    _GEN_456 <= ((~_GEN_445) & ldq_5_bits_order_fail)
    _GEN_457 <= ((~_GEN_447) & ldq_6_bits_order_fail)
    _GEN_458 <= ((~_GEN_449) & ldq_7_bits_order_fail)
    _GEN_459 <= (dis_st_val & (stq_tail == lit(0, width: 3)))
    _GEN_460 <= (((~dis_ld_val) & _GEN_459) | stq_0_valid)
    _GEN_461 <= (dis_st_val & (stq_tail == lit(1, width: 3)))
    _GEN_462 <= (((~dis_ld_val) & _GEN_461) | stq_1_valid)
    _GEN_463 <= (dis_st_val & (stq_tail == lit(2, width: 3)))
    _GEN_464 <= (((~dis_ld_val) & _GEN_463) | stq_2_valid)
    _GEN_465 <= (dis_st_val & (stq_tail == lit(3, width: 3)))
    _GEN_466 <= (((~dis_ld_val) & _GEN_465) | stq_3_valid)
    _GEN_467 <= (dis_st_val & (stq_tail == lit(4, width: 3)))
    _GEN_468 <= (((~dis_ld_val) & _GEN_467) | stq_4_valid)
    _GEN_469 <= (dis_st_val & (stq_tail == lit(5, width: 3)))
    _GEN_470 <= (((~dis_ld_val) & _GEN_469) | stq_5_valid)
    _GEN_471 <= (dis_st_val & (stq_tail == lit(6, width: 3)))
    _GEN_472 <= (((~dis_ld_val) & _GEN_471) | stq_6_valid)
    _GEN_473 <= (dis_st_val & reduce_and(stq_tail))
    _GEN_474 <= (((~dis_ld_val) & _GEN_473) | stq_7_valid)
    _GEN_475 <= (dis_ld_val | (~_GEN_459))
    _GEN_476 <= (dis_ld_val | (~_GEN_461))
    _GEN_477 <= (dis_ld_val | (~_GEN_463))
    _GEN_478 <= (dis_ld_val | (~_GEN_465))
    _GEN_479 <= (dis_ld_val | (~_GEN_467))
    _GEN_480 <= (dis_ld_val | (~_GEN_469))
    _GEN_481 <= (dis_ld_val | (~_GEN_471))
    _GEN_482 <= (dis_ld_val | (~_GEN_473))
    ldq_retry_idx_block <= (block_load_mask_0 | p1_block_load_mask_0)
    _ldq_retry_idx_T_2 <= ((ldq_0_bits_addr_valid & ldq_0_bits_addr_is_virtual) & (~ldq_retry_idx_block))
    ldq_retry_idx_block_1 <= (block_load_mask_1 | p1_block_load_mask_1)
    _ldq_retry_idx_T_5 <= ((ldq_1_bits_addr_valid & ldq_1_bits_addr_is_virtual) & (~ldq_retry_idx_block_1))
    ldq_retry_idx_block_2 <= (block_load_mask_2 | p1_block_load_mask_2)
    _ldq_retry_idx_T_8 <= ((ldq_2_bits_addr_valid & ldq_2_bits_addr_is_virtual) & (~ldq_retry_idx_block_2))
    ldq_retry_idx_block_3 <= (block_load_mask_3 | p1_block_load_mask_3)
    _ldq_retry_idx_T_11 <= ((ldq_3_bits_addr_valid & ldq_3_bits_addr_is_virtual) & (~ldq_retry_idx_block_3))
    ldq_retry_idx_block_4 <= (block_load_mask_4 | p1_block_load_mask_4)
    _ldq_retry_idx_T_14 <= ((ldq_4_bits_addr_valid & ldq_4_bits_addr_is_virtual) & (~ldq_retry_idx_block_4))
    ldq_retry_idx_block_5 <= (block_load_mask_5 | p1_block_load_mask_5)
    _ldq_retry_idx_T_17 <= ((ldq_5_bits_addr_valid & ldq_5_bits_addr_is_virtual) & (~ldq_retry_idx_block_5))
    ldq_retry_idx_block_6 <= (block_load_mask_6 | p1_block_load_mask_6)
    _ldq_retry_idx_T_20 <= ((ldq_6_bits_addr_valid & ldq_6_bits_addr_is_virtual) & (~ldq_retry_idx_block_6))
    ldq_retry_idx_block_7 <= (block_load_mask_7 | p1_block_load_mask_7)
    _temp_bits_T <= (ldq_head == lit(0, width: 3))
    _temp_bits_T_2 <= (ldq_head < lit(2, width: 3))
    _temp_bits_T_4 <= (ldq_head < lit(3, width: 3))
    _temp_bits_T_8 <= (ldq_head < lit(5, width: 3))
    _temp_bits_T_10 <= (ldq_head[2..1] != lit(3, width: 2))
    _temp_bits_T_12 <= (ldq_head != lit(7, width: 3))
    _stq_retry_idx_T <= (stq_0_bits_addr_valid & stq_0_bits_addr_is_virtual)
    _stq_retry_idx_T_1 <= (stq_1_bits_addr_valid & stq_1_bits_addr_is_virtual)
    _stq_retry_idx_T_2 <= (stq_2_bits_addr_valid & stq_2_bits_addr_is_virtual)
    _stq_retry_idx_T_3 <= (stq_3_bits_addr_valid & stq_3_bits_addr_is_virtual)
    _stq_retry_idx_T_4 <= (stq_4_bits_addr_valid & stq_4_bits_addr_is_virtual)
    _stq_retry_idx_T_5 <= (stq_5_bits_addr_valid & stq_5_bits_addr_is_virtual)
    _stq_retry_idx_T_6 <= (stq_6_bits_addr_valid & stq_6_bits_addr_is_virtual)
    __ldq_wakeup_idx_t_7_254 = (((ldq_0_bits_addr_valid & (~ldq_0_bits_executed)) & (~ldq_0_bits_succeeded)) & (~ldq_0_bits_addr_is_virtual))
    _ldq_wakeup_idx_T_7 <= (__ldq_wakeup_idx_t_7_254 & (~ldq_retry_idx_block))
    __ldq_wakeup_idx_t_15_255 = (((ldq_1_bits_addr_valid & (~ldq_1_bits_executed)) & (~ldq_1_bits_succeeded)) & (~ldq_1_bits_addr_is_virtual))
    _ldq_wakeup_idx_T_15 <= (__ldq_wakeup_idx_t_15_255 & (~ldq_retry_idx_block_1))
    __ldq_wakeup_idx_t_23_256 = (((ldq_2_bits_addr_valid & (~ldq_2_bits_executed)) & (~ldq_2_bits_succeeded)) & (~ldq_2_bits_addr_is_virtual))
    _ldq_wakeup_idx_T_23 <= (__ldq_wakeup_idx_t_23_256 & (~ldq_retry_idx_block_2))
    __ldq_wakeup_idx_t_31_257 = (((ldq_3_bits_addr_valid & (~ldq_3_bits_executed)) & (~ldq_3_bits_succeeded)) & (~ldq_3_bits_addr_is_virtual))
    _ldq_wakeup_idx_T_31 <= (__ldq_wakeup_idx_t_31_257 & (~ldq_retry_idx_block_3))
    __ldq_wakeup_idx_t_39_258 = (((ldq_4_bits_addr_valid & (~ldq_4_bits_executed)) & (~ldq_4_bits_succeeded)) & (~ldq_4_bits_addr_is_virtual))
    _ldq_wakeup_idx_T_39 <= (__ldq_wakeup_idx_t_39_258 & (~ldq_retry_idx_block_4))
    __ldq_wakeup_idx_t_47_259 = (((ldq_5_bits_addr_valid & (~ldq_5_bits_executed)) & (~ldq_5_bits_succeeded)) & (~ldq_5_bits_addr_is_virtual))
    _ldq_wakeup_idx_T_47 <= (__ldq_wakeup_idx_t_47_259 & (~ldq_retry_idx_block_5))
    __ldq_wakeup_idx_t_55_260 = (((ldq_6_bits_addr_valid & (~ldq_6_bits_executed)) & (~ldq_6_bits_succeeded)) & (~ldq_6_bits_addr_is_virtual))
    _ldq_wakeup_idx_T_55 <= (__ldq_wakeup_idx_t_55_260 & (~ldq_retry_idx_block_6))
    ma_ld_0 <= (will_fire_load_incoming_0_will_fire & io_core_exe_0_req_bits_mxcpt_valid)
    ma_st_0 <= (_stq_idx_T & io_core_exe_0_req_bits_mxcpt_valid)
    pf_ld_0 <= ((((~_will_fire_store_commit_0_T_2) & _dtlb_io_resp_0_pf_ld) & exe_tlb_uop_0_uses_ldq) & (~_dtlb_io_resp_0_miss))
    pf_st_0 <= ((((~_will_fire_store_commit_0_T_2) & _dtlb_io_resp_0_pf_st) & exe_tlb_uop_0_uses_stq) & (~_dtlb_io_resp_0_miss))
    ae_ld_0 <= ((((~_will_fire_store_commit_0_T_2) & _dtlb_io_resp_0_ae_ld) & exe_tlb_uop_0_uses_ldq) & (~_dtlb_io_resp_0_miss))
    dmem_req_fire_0 <= (dmem_req_0_valid & io_dmem_req_ready)
    ldq_idx <= mux(will_fire_load_incoming_0_will_fire, io_core_exe_0_req_bits_uop_ldq_idx, ldq_retry_idx)
    _GEN_483 <= (_GEN_219 & (ldq_idx == lit(0, width: 3)))
    _GEN_484 <= (_GEN_483 | ((~_GEN_435) & ldq_0_bits_addr_valid))
    _GEN_485 <= (_GEN_219 & (ldq_idx == lit(1, width: 3)))
    _GEN_486 <= (_GEN_485 | ((~_GEN_437) & ldq_1_bits_addr_valid))
    _GEN_487 <= (_GEN_219 & (ldq_idx == lit(2, width: 3)))
    _GEN_488 <= (_GEN_487 | ((~_GEN_439) & ldq_2_bits_addr_valid))
    _GEN_489 <= (_GEN_219 & (ldq_idx == lit(3, width: 3)))
    _GEN_490 <= (_GEN_489 | ((~_GEN_441) & ldq_3_bits_addr_valid))
    _GEN_491 <= (_GEN_219 & (ldq_idx == lit(4, width: 3)))
    _GEN_492 <= (_GEN_491 | ((~_GEN_443) & ldq_4_bits_addr_valid))
    _GEN_493 <= (_GEN_219 & (ldq_idx == lit(5, width: 3)))
    _GEN_494 <= (_GEN_493 | ((~_GEN_445) & ldq_5_bits_addr_valid))
    _GEN_495 <= (_GEN_219 & (ldq_idx == lit(6, width: 3)))
    _GEN_496 <= (_GEN_495 | ((~_GEN_447) & ldq_6_bits_addr_valid))
    _GEN_497 <= (_GEN_219 & reduce_and(ldq_idx))
    _GEN_498 <= (_GEN_497 | ((~_GEN_449) & ldq_7_bits_addr_valid))
    _ldq_bits_addr_is_uncacheable_T_1 <= ((~_dtlb_io_resp_0_cacheable) & (~exe_tlb_miss_0))
    stq_idx <= mux(_stq_idx_T, io_core_exe_0_req_bits_uop_stq_idx, stq_retry_idx)
    _GEN_499 <= (_GEN_221 & (stq_idx == lit(0, width: 3)))
    _GEN_500 <= mux(_GEN_499, (~pf_st_0), (_GEN_475 & stq_0_bits_addr_valid))
    _GEN_501 <= (_GEN_221 & (stq_idx == lit(1, width: 3)))
    _GEN_502 <= mux(_GEN_501, (~pf_st_0), (_GEN_476 & stq_1_bits_addr_valid))
    _GEN_503 <= (_GEN_221 & (stq_idx == lit(2, width: 3)))
    _GEN_504 <= mux(_GEN_503, (~pf_st_0), (_GEN_477 & stq_2_bits_addr_valid))
    _GEN_505 <= (_GEN_221 & (stq_idx == lit(3, width: 3)))
    _GEN_506 <= mux(_GEN_505, (~pf_st_0), (_GEN_478 & stq_3_bits_addr_valid))
    _GEN_507 <= (_GEN_221 & (stq_idx == lit(4, width: 3)))
    _GEN_508 <= mux(_GEN_507, (~pf_st_0), (_GEN_479 & stq_4_bits_addr_valid))
    _GEN_509 <= (_GEN_221 & (stq_idx == lit(5, width: 3)))
    _GEN_510 <= mux(_GEN_509, (~pf_st_0), (_GEN_480 & stq_5_bits_addr_valid))
    _GEN_511 <= (_GEN_221 & (stq_idx == lit(6, width: 3)))
    _GEN_512 <= mux(_GEN_511, (~pf_st_0), (_GEN_481 & stq_6_bits_addr_valid))
    _GEN_513 <= (_GEN_221 & reduce_and(stq_idx))
    _GEN_514 <= mux(_GEN_513, (~pf_st_0), (_GEN_482 & stq_7_bits_addr_valid))
    _GEN_515 <= (_GEN_222 & (sidx == lit(0, width: 3)))
    _GEN_516 <= (_GEN_515 | (_GEN_475 & stq_0_bits_data_valid))
    _GEN_517 <= (_GEN_222 & (sidx == lit(1, width: 3)))
    _GEN_518 <= (_GEN_517 | (_GEN_476 & stq_1_bits_data_valid))
    _GEN_519 <= (_GEN_222 & (sidx == lit(2, width: 3)))
    _GEN_520 <= (_GEN_519 | (_GEN_477 & stq_2_bits_data_valid))
    _GEN_521 <= (_GEN_222 & (sidx == lit(3, width: 3)))
    _GEN_522 <= (_GEN_521 | (_GEN_478 & stq_3_bits_data_valid))
    _GEN_523 <= (_GEN_222 & (sidx == lit(4, width: 3)))
    _GEN_524 <= (_GEN_523 | (_GEN_479 & stq_4_bits_data_valid))
    _GEN_525 <= (_GEN_222 & (sidx == lit(5, width: 3)))
    _GEN_526 <= (_GEN_525 | (_GEN_480 & stq_5_bits_data_valid))
    _GEN_527 <= (_GEN_222 & (sidx == lit(6, width: 3)))
    _GEN_528 <= (_GEN_527 | (_GEN_481 & stq_6_bits_data_valid))
    _GEN_529 <= (_GEN_222 & reduce_and(sidx))
    _GEN_530 <= (_GEN_529 | (_GEN_482 & stq_7_bits_data_valid))
    _stq_bits_data_bits_T_1 <= mux(_stq_bits_data_bits_T, io_core_exe_0_req_bits_data, io_core_fp_stdata_bits_data)
    _fired_std_incoming_T <= ((io_core_brupdate_b1_mispredict_mask & io_core_exe_0_req_bits_uop_br_mask) == lit(0, width: 8))
    _mem_stq_retry_e_out_valid_T <= (io_core_brupdate_b1_mispredict_mask & _GEN_186)
    l_forward_stq_idx <= mux(l_forwarders_0, wb_forward_stq_idx_0, ldq_0_bits_forward_stq_idx)
    __gen_531_261 = (((l_forward_stq_idx < lcam_stq_idx_0) ^ (l_forward_stq_idx < ldq_0_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_0_bits_youngest_stq_idx))
    _GEN_531 <= ((~ldq_0_bits_forward_std_val) | ((l_forward_stq_idx != lcam_stq_idx_0) & __gen_531_261))
    _GEN_532 <= ((_GEN_227 & (~s1_executing_loads_0)) & ldq_0_bits_observed)
    failed_loads_0 <= ((~_GEN_225) & mux(_GEN_230, _GEN_531, ((_GEN_231 & searcher_is_older) & _GEN_532)))
    l_forward_stq_idx_1 <= mux(l_forwarders_1_0, wb_forward_stq_idx_0, ldq_1_bits_forward_stq_idx)
    __gen_533_262 = (((l_forward_stq_idx_1 < lcam_stq_idx_0) ^ (l_forward_stq_idx_1 < ldq_1_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_1_bits_youngest_stq_idx))
    _GEN_533 <= ((~ldq_1_bits_forward_std_val) | ((l_forward_stq_idx_1 != lcam_stq_idx_0) & __gen_533_262))
    _GEN_534 <= ((_GEN_244 & (~s1_executing_loads_1)) & ldq_1_bits_observed)
    failed_loads_1 <= ((~_GEN_242) & mux(_GEN_246, _GEN_533, ((_GEN_247 & searcher_is_older_1) & _GEN_534)))
    l_forward_stq_idx_2 <= mux(l_forwarders_2_0, wb_forward_stq_idx_0, ldq_2_bits_forward_stq_idx)
    __gen_535_263 = (((l_forward_stq_idx_2 < lcam_stq_idx_0) ^ (l_forward_stq_idx_2 < ldq_2_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_2_bits_youngest_stq_idx))
    _GEN_535 <= ((~ldq_2_bits_forward_std_val) | ((l_forward_stq_idx_2 != lcam_stq_idx_0) & __gen_535_263))
    _GEN_536 <= ((_GEN_255 & (~s1_executing_loads_2)) & ldq_2_bits_observed)
    failed_loads_2 <= ((~_GEN_253) & mux(_GEN_257, _GEN_535, ((_GEN_258 & searcher_is_older_2) & _GEN_536)))
    l_forward_stq_idx_3 <= mux(l_forwarders_3_0, wb_forward_stq_idx_0, ldq_3_bits_forward_stq_idx)
    __gen_537_264 = (((l_forward_stq_idx_3 < lcam_stq_idx_0) ^ (l_forward_stq_idx_3 < ldq_3_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_3_bits_youngest_stq_idx))
    _GEN_537 <= ((~ldq_3_bits_forward_std_val) | ((l_forward_stq_idx_3 != lcam_stq_idx_0) & __gen_537_264))
    _GEN_538 <= ((_GEN_266 & (~s1_executing_loads_3)) & ldq_3_bits_observed)
    failed_loads_3 <= ((~_GEN_264) & mux(_GEN_268, _GEN_537, ((_GEN_269 & searcher_is_older_3) & _GEN_538)))
    l_forward_stq_idx_4 <= mux(l_forwarders_4_0, wb_forward_stq_idx_0, ldq_4_bits_forward_stq_idx)
    __gen_539_265 = (((l_forward_stq_idx_4 < lcam_stq_idx_0) ^ (l_forward_stq_idx_4 < ldq_4_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_4_bits_youngest_stq_idx))
    _GEN_539 <= ((~ldq_4_bits_forward_std_val) | ((l_forward_stq_idx_4 != lcam_stq_idx_0) & __gen_539_265))
    _GEN_540 <= ((_GEN_277 & (~s1_executing_loads_4)) & ldq_4_bits_observed)
    failed_loads_4 <= ((~_GEN_275) & mux(_GEN_279, _GEN_539, ((_GEN_280 & searcher_is_older_4) & _GEN_540)))
    l_forward_stq_idx_5 <= mux(l_forwarders_5_0, wb_forward_stq_idx_0, ldq_5_bits_forward_stq_idx)
    __gen_541_266 = (((l_forward_stq_idx_5 < lcam_stq_idx_0) ^ (l_forward_stq_idx_5 < ldq_5_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_5_bits_youngest_stq_idx))
    _GEN_541 <= ((~ldq_5_bits_forward_std_val) | ((l_forward_stq_idx_5 != lcam_stq_idx_0) & __gen_541_266))
    _GEN_542 <= ((_GEN_288 & (~s1_executing_loads_5)) & ldq_5_bits_observed)
    failed_loads_5 <= ((~_GEN_286) & mux(_GEN_290, _GEN_541, ((_GEN_291 & searcher_is_older_5) & _GEN_542)))
    l_forward_stq_idx_6 <= mux(l_forwarders_6_0, wb_forward_stq_idx_0, ldq_6_bits_forward_stq_idx)
    __gen_543_267 = (((l_forward_stq_idx_6 < lcam_stq_idx_0) ^ (l_forward_stq_idx_6 < ldq_6_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_6_bits_youngest_stq_idx))
    _GEN_543 <= ((~ldq_6_bits_forward_std_val) | ((l_forward_stq_idx_6 != lcam_stq_idx_0) & __gen_543_267))
    _GEN_544 <= ((_GEN_299 & (~s1_executing_loads_6)) & ldq_6_bits_observed)
    failed_loads_6 <= ((~_GEN_297) & mux(_GEN_301, _GEN_543, ((_GEN_302 & searcher_is_older_6) & _GEN_544)))
    __gen_545_268 = ((((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & reduce_and(lcam_ldq_idx_0)))) & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & reduce_and(lcam_ldq_idx_0)))))
    __gen_545_269 = (__gen_545_268 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & reduce_and(lcam_ldq_idx_0)))))
    __gen_545_270 = (__gen_545_269 & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & reduce_and(lcam_ldq_idx_0)))))
    __gen_545_271 = (__gen_545_270 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & reduce_and(lcam_ldq_idx_0)))))
    __gen_545_272 = (__gen_545_271 & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & reduce_and(lcam_ldq_idx_0)))))
    __gen_545_273 = (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~((reduce_or(lcam_ldq_idx_0) & _GEN_232) & reduce_and(lcam_ldq_idx_0))))
    _GEN_545 <= ((__gen_545_272 & __gen_545_273) & s1_executing_loads_7)
    l_forward_stq_idx_7 <= mux(l_forwarders_7_0, wb_forward_stq_idx_0, ldq_7_bits_forward_stq_idx)
    __gen_546_274 = (((l_forward_stq_idx_7 < lcam_stq_idx_0) ^ (l_forward_stq_idx_7 < ldq_7_bits_youngest_stq_idx)) ^ (lcam_stq_idx_0 < ldq_7_bits_youngest_stq_idx))
    _GEN_546 <= ((~ldq_7_bits_forward_std_val) | ((l_forward_stq_idx_7 != lcam_stq_idx_0) & __gen_546_274))
    _GEN_547 <= ((_GEN_310 & (~s1_executing_loads_7)) & ldq_7_bits_observed)
    failed_loads_7 <= ((~_GEN_308) & mux(_GEN_312, _GEN_546, ((_GEN_313 & searcher_is_older_7) & _GEN_547)))
    __gen_548_275 = (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~(((~reduce_and(lcam_ldq_idx_0)) & _GEN_314) & (~reduce_or(lcam_ldq_idx_0)))))
    __gen_548_276 = (__gen_548_275 & (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & (~reduce_or(lcam_ldq_idx_0))))))
    __gen_548_277 = (__gen_548_276 & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & (~reduce_or(lcam_ldq_idx_0))))))
    __gen_548_278 = (__gen_548_277 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & (~reduce_or(lcam_ldq_idx_0))))))
    __gen_548_279 = (__gen_548_278 & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & (~reduce_or(lcam_ldq_idx_0))))))
    __gen_548_280 = (__gen_548_279 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & (~reduce_or(lcam_ldq_idx_0))))))
    __gen_548_281 = (__gen_548_280 & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & (~reduce_or(lcam_ldq_idx_0))))))
    _GEN_548 <= (__gen_548_281 & s1_executing_loads_0)
    __gen_549_282 = (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~(((~reduce_and(lcam_ldq_idx_0)) & _GEN_314) & _GEN_234)))
    __gen_549_283 = ((__gen_549_282 & (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & _GEN_234)))) & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & _GEN_234))))
    __gen_549_284 = ((__gen_549_283 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & _GEN_234)))) & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & _GEN_234))))
    __gen_549_285 = ((__gen_549_284 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & _GEN_234)))) & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & _GEN_234))))
    __gen_549_286 = (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~((reduce_or(lcam_ldq_idx_0) & _GEN_232) & _GEN_234)))
    _GEN_549 <= ((__gen_549_285 & __gen_549_286) & s1_executing_loads_1)
    __gen_550_287 = (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~(((~reduce_and(lcam_ldq_idx_0)) & _GEN_314) & _GEN_235)))
    __gen_550_288 = ((__gen_550_287 & (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & _GEN_235)))) & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & _GEN_235))))
    __gen_550_289 = ((__gen_550_288 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & _GEN_235)))) & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & _GEN_235))))
    __gen_550_290 = ((__gen_550_289 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & _GEN_235)))) & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & _GEN_235))))
    __gen_550_291 = (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~((reduce_or(lcam_ldq_idx_0) & _GEN_232) & _GEN_235)))
    _GEN_550 <= ((__gen_550_290 & __gen_550_291) & s1_executing_loads_2)
    __gen_551_292 = (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~(((~reduce_and(lcam_ldq_idx_0)) & _GEN_314) & _GEN_236)))
    __gen_551_293 = ((__gen_551_292 & (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & _GEN_236)))) & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & _GEN_236))))
    __gen_551_294 = ((__gen_551_293 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & _GEN_236)))) & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & _GEN_236))))
    __gen_551_295 = ((__gen_551_294 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & _GEN_236)))) & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & _GEN_236))))
    __gen_551_296 = (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~((reduce_or(lcam_ldq_idx_0) & _GEN_232) & _GEN_236)))
    _GEN_551 <= ((__gen_551_295 & __gen_551_296) & s1_executing_loads_3)
    __gen_552_297 = (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~(((~reduce_and(lcam_ldq_idx_0)) & _GEN_314) & _GEN_237)))
    __gen_552_298 = ((__gen_552_297 & (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & _GEN_237)))) & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & _GEN_237))))
    __gen_552_299 = ((__gen_552_298 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & _GEN_237)))) & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & _GEN_237))))
    __gen_552_300 = ((__gen_552_299 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & _GEN_237)))) & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & _GEN_237))))
    __gen_552_301 = (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~((reduce_or(lcam_ldq_idx_0) & _GEN_232) & _GEN_237)))
    _GEN_552 <= ((__gen_552_300 & __gen_552_301) & s1_executing_loads_4)
    __gen_553_302 = (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~(((~reduce_and(lcam_ldq_idx_0)) & _GEN_314) & _GEN_238)))
    __gen_553_303 = ((__gen_553_302 & (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & _GEN_238)))) & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & _GEN_238))))
    __gen_553_304 = ((__gen_553_303 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & _GEN_238)))) & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & _GEN_238))))
    __gen_553_305 = ((__gen_553_304 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & _GEN_238)))) & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & _GEN_238))))
    __gen_553_306 = (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~((reduce_or(lcam_ldq_idx_0) & _GEN_232) & _GEN_238)))
    _GEN_553 <= ((__gen_553_305 & __gen_553_306) & s1_executing_loads_5)
    __gen_554_307 = (((_GEN_315 | (~_GEN_313)) | searcher_is_older_7) | (~(((~reduce_and(lcam_ldq_idx_0)) & _GEN_314) & _GEN_239)))
    __gen_554_308 = ((__gen_554_307 & (((_GEN_305 | (~_GEN_302)) | _GEN_304) | (~(_GEN_303 & _GEN_239)))) & (((_GEN_294 | (~_GEN_291)) | _GEN_293) | (~(_GEN_292 & _GEN_239))))
    __gen_554_309 = ((__gen_554_308 & (((_GEN_283 | (~_GEN_280)) | _GEN_282) | (~(_GEN_281 & _GEN_239)))) & (((_GEN_272 | (~_GEN_269)) | _GEN_271) | (~(_GEN_270 & _GEN_239))))
    __gen_554_310 = ((__gen_554_309 & (((_GEN_261 | (~_GEN_258)) | _GEN_260) | (~(_GEN_259 & _GEN_239)))) & (((_GEN_250 | (~_GEN_247)) | _GEN_249) | (~(_GEN_248 & _GEN_239))))
    __gen_554_311 = (((_GEN_233 | (~_GEN_231)) | searcher_is_older) | (~((reduce_or(lcam_ldq_idx_0) & _GEN_232) & _GEN_239)))
    _GEN_554 <= ((__gen_554_310 & __gen_554_311) & s1_executing_loads_6)
    _GEN_555 <= (_GEN_321 | _GEN_322)
    __gen_556_312 = mux(_GEN_555, (reduce_or(lcam_ldq_idx_0) & _GEN_548), ((~(_GEN_323 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_548))
    _GEN_556 <= mux(_GEN_319, __gen_556_312, _GEN_548)
    _GEN_557 <= mux(_GEN_319, mux(_GEN_555, ((~_GEN_234) & _GEN_549), ((~(_GEN_323 & _GEN_234)) & _GEN_549)), _GEN_549)
    _GEN_558 <= mux(_GEN_319, mux(_GEN_555, ((~_GEN_235) & _GEN_550), ((~(_GEN_323 & _GEN_235)) & _GEN_550)), _GEN_550)
    _GEN_559 <= mux(_GEN_319, mux(_GEN_555, ((~_GEN_236) & _GEN_551), ((~(_GEN_323 & _GEN_236)) & _GEN_551)), _GEN_551)
    _GEN_560 <= mux(_GEN_319, mux(_GEN_555, ((~_GEN_237) & _GEN_552), ((~(_GEN_323 & _GEN_237)) & _GEN_552)), _GEN_552)
    _GEN_561 <= mux(_GEN_319, mux(_GEN_555, ((~_GEN_238) & _GEN_553), ((~(_GEN_323 & _GEN_238)) & _GEN_553)), _GEN_553)
    _GEN_562 <= mux(_GEN_319, mux(_GEN_555, ((~_GEN_239) & _GEN_554), ((~(_GEN_323 & _GEN_239)) & _GEN_554)), _GEN_554)
    __gen_563_313 = mux(_GEN_555, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_545), ((~(_GEN_323 & reduce_and(lcam_ldq_idx_0))) & _GEN_545))
    _GEN_563 <= mux(_GEN_319, __gen_563_313, _GEN_545)
    _GEN_564 <= (_GEN_328 | _GEN_329)
    __gen_565_314 = mux(_GEN_564, (reduce_or(lcam_ldq_idx_0) & _GEN_556), ((~(_GEN_330 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_556))
    _GEN_565 <= mux(_GEN_326, __gen_565_314, _GEN_556)
    _GEN_566 <= mux(_GEN_326, mux(_GEN_564, ((~_GEN_234) & _GEN_557), ((~(_GEN_330 & _GEN_234)) & _GEN_557)), _GEN_557)
    _GEN_567 <= mux(_GEN_326, mux(_GEN_564, ((~_GEN_235) & _GEN_558), ((~(_GEN_330 & _GEN_235)) & _GEN_558)), _GEN_558)
    _GEN_568 <= mux(_GEN_326, mux(_GEN_564, ((~_GEN_236) & _GEN_559), ((~(_GEN_330 & _GEN_236)) & _GEN_559)), _GEN_559)
    _GEN_569 <= mux(_GEN_326, mux(_GEN_564, ((~_GEN_237) & _GEN_560), ((~(_GEN_330 & _GEN_237)) & _GEN_560)), _GEN_560)
    _GEN_570 <= mux(_GEN_326, mux(_GEN_564, ((~_GEN_238) & _GEN_561), ((~(_GEN_330 & _GEN_238)) & _GEN_561)), _GEN_561)
    _GEN_571 <= mux(_GEN_326, mux(_GEN_564, ((~_GEN_239) & _GEN_562), ((~(_GEN_330 & _GEN_239)) & _GEN_562)), _GEN_562)
    __gen_572_315 = mux(_GEN_564, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_563), ((~(_GEN_330 & reduce_and(lcam_ldq_idx_0))) & _GEN_563))
    _GEN_572 <= mux(_GEN_326, __gen_572_315, _GEN_563)
    _GEN_573 <= (_GEN_335 | _GEN_336)
    __gen_574_316 = mux(_GEN_573, (reduce_or(lcam_ldq_idx_0) & _GEN_565), ((~(_GEN_337 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_565))
    _GEN_574 <= mux(_GEN_333, __gen_574_316, _GEN_565)
    _GEN_575 <= mux(_GEN_333, mux(_GEN_573, ((~_GEN_234) & _GEN_566), ((~(_GEN_337 & _GEN_234)) & _GEN_566)), _GEN_566)
    _GEN_576 <= mux(_GEN_333, mux(_GEN_573, ((~_GEN_235) & _GEN_567), ((~(_GEN_337 & _GEN_235)) & _GEN_567)), _GEN_567)
    _GEN_577 <= mux(_GEN_333, mux(_GEN_573, ((~_GEN_236) & _GEN_568), ((~(_GEN_337 & _GEN_236)) & _GEN_568)), _GEN_568)
    _GEN_578 <= mux(_GEN_333, mux(_GEN_573, ((~_GEN_237) & _GEN_569), ((~(_GEN_337 & _GEN_237)) & _GEN_569)), _GEN_569)
    _GEN_579 <= mux(_GEN_333, mux(_GEN_573, ((~_GEN_238) & _GEN_570), ((~(_GEN_337 & _GEN_238)) & _GEN_570)), _GEN_570)
    _GEN_580 <= mux(_GEN_333, mux(_GEN_573, ((~_GEN_239) & _GEN_571), ((~(_GEN_337 & _GEN_239)) & _GEN_571)), _GEN_571)
    __gen_581_317 = mux(_GEN_573, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_572), ((~(_GEN_337 & reduce_and(lcam_ldq_idx_0))) & _GEN_572))
    _GEN_581 <= mux(_GEN_333, __gen_581_317, _GEN_572)
    _GEN_582 <= (_GEN_342 | _GEN_343)
    __gen_583_318 = mux(_GEN_582, (reduce_or(lcam_ldq_idx_0) & _GEN_574), ((~(_GEN_344 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_574))
    _GEN_583 <= mux(_GEN_340, __gen_583_318, _GEN_574)
    _GEN_584 <= mux(_GEN_340, mux(_GEN_582, ((~_GEN_234) & _GEN_575), ((~(_GEN_344 & _GEN_234)) & _GEN_575)), _GEN_575)
    _GEN_585 <= mux(_GEN_340, mux(_GEN_582, ((~_GEN_235) & _GEN_576), ((~(_GEN_344 & _GEN_235)) & _GEN_576)), _GEN_576)
    _GEN_586 <= mux(_GEN_340, mux(_GEN_582, ((~_GEN_236) & _GEN_577), ((~(_GEN_344 & _GEN_236)) & _GEN_577)), _GEN_577)
    _GEN_587 <= mux(_GEN_340, mux(_GEN_582, ((~_GEN_237) & _GEN_578), ((~(_GEN_344 & _GEN_237)) & _GEN_578)), _GEN_578)
    _GEN_588 <= mux(_GEN_340, mux(_GEN_582, ((~_GEN_238) & _GEN_579), ((~(_GEN_344 & _GEN_238)) & _GEN_579)), _GEN_579)
    _GEN_589 <= mux(_GEN_340, mux(_GEN_582, ((~_GEN_239) & _GEN_580), ((~(_GEN_344 & _GEN_239)) & _GEN_580)), _GEN_580)
    __gen_590_319 = mux(_GEN_582, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_581), ((~(_GEN_344 & reduce_and(lcam_ldq_idx_0))) & _GEN_581))
    _GEN_590 <= mux(_GEN_340, __gen_590_319, _GEN_581)
    _GEN_591 <= (_GEN_349 | _GEN_350)
    __gen_592_320 = mux(_GEN_591, (reduce_or(lcam_ldq_idx_0) & _GEN_583), ((~(_GEN_351 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_583))
    _GEN_592 <= mux(_GEN_347, __gen_592_320, _GEN_583)
    _GEN_593 <= mux(_GEN_347, mux(_GEN_591, ((~_GEN_234) & _GEN_584), ((~(_GEN_351 & _GEN_234)) & _GEN_584)), _GEN_584)
    _GEN_594 <= mux(_GEN_347, mux(_GEN_591, ((~_GEN_235) & _GEN_585), ((~(_GEN_351 & _GEN_235)) & _GEN_585)), _GEN_585)
    _GEN_595 <= mux(_GEN_347, mux(_GEN_591, ((~_GEN_236) & _GEN_586), ((~(_GEN_351 & _GEN_236)) & _GEN_586)), _GEN_586)
    _GEN_596 <= mux(_GEN_347, mux(_GEN_591, ((~_GEN_237) & _GEN_587), ((~(_GEN_351 & _GEN_237)) & _GEN_587)), _GEN_587)
    _GEN_597 <= mux(_GEN_347, mux(_GEN_591, ((~_GEN_238) & _GEN_588), ((~(_GEN_351 & _GEN_238)) & _GEN_588)), _GEN_588)
    _GEN_598 <= mux(_GEN_347, mux(_GEN_591, ((~_GEN_239) & _GEN_589), ((~(_GEN_351 & _GEN_239)) & _GEN_589)), _GEN_589)
    __gen_599_321 = mux(_GEN_591, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_590), ((~(_GEN_351 & reduce_and(lcam_ldq_idx_0))) & _GEN_590))
    _GEN_599 <= mux(_GEN_347, __gen_599_321, _GEN_590)
    _GEN_600 <= (_GEN_356 | _GEN_357)
    __gen_601_322 = mux(_GEN_600, (reduce_or(lcam_ldq_idx_0) & _GEN_592), ((~(_GEN_358 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_592))
    _GEN_601 <= mux(_GEN_354, __gen_601_322, _GEN_592)
    _GEN_602 <= mux(_GEN_354, mux(_GEN_600, ((~_GEN_234) & _GEN_593), ((~(_GEN_358 & _GEN_234)) & _GEN_593)), _GEN_593)
    _GEN_603 <= mux(_GEN_354, mux(_GEN_600, ((~_GEN_235) & _GEN_594), ((~(_GEN_358 & _GEN_235)) & _GEN_594)), _GEN_594)
    _GEN_604 <= mux(_GEN_354, mux(_GEN_600, ((~_GEN_236) & _GEN_595), ((~(_GEN_358 & _GEN_236)) & _GEN_595)), _GEN_595)
    _GEN_605 <= mux(_GEN_354, mux(_GEN_600, ((~_GEN_237) & _GEN_596), ((~(_GEN_358 & _GEN_237)) & _GEN_596)), _GEN_596)
    _GEN_606 <= mux(_GEN_354, mux(_GEN_600, ((~_GEN_238) & _GEN_597), ((~(_GEN_358 & _GEN_238)) & _GEN_597)), _GEN_597)
    _GEN_607 <= mux(_GEN_354, mux(_GEN_600, ((~_GEN_239) & _GEN_598), ((~(_GEN_358 & _GEN_239)) & _GEN_598)), _GEN_598)
    __gen_608_323 = mux(_GEN_600, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_599), ((~(_GEN_358 & reduce_and(lcam_ldq_idx_0))) & _GEN_599))
    _GEN_608 <= mux(_GEN_354, __gen_608_323, _GEN_599)
    _GEN_609 <= (_GEN_363 | _GEN_364)
    __gen_610_324 = mux(_GEN_609, (reduce_or(lcam_ldq_idx_0) & _GEN_601), ((~(_GEN_365 & (~reduce_or(lcam_ldq_idx_0)))) & _GEN_601))
    _GEN_610 <= mux(_GEN_361, __gen_610_324, _GEN_601)
    _GEN_611 <= mux(_GEN_361, mux(_GEN_609, ((~_GEN_234) & _GEN_602), ((~(_GEN_365 & _GEN_234)) & _GEN_602)), _GEN_602)
    _GEN_612 <= mux(_GEN_361, mux(_GEN_609, ((~_GEN_235) & _GEN_603), ((~(_GEN_365 & _GEN_235)) & _GEN_603)), _GEN_603)
    _GEN_613 <= mux(_GEN_361, mux(_GEN_609, ((~_GEN_236) & _GEN_604), ((~(_GEN_365 & _GEN_236)) & _GEN_604)), _GEN_604)
    _GEN_614 <= mux(_GEN_361, mux(_GEN_609, ((~_GEN_237) & _GEN_605), ((~(_GEN_365 & _GEN_237)) & _GEN_605)), _GEN_605)
    _GEN_615 <= mux(_GEN_361, mux(_GEN_609, ((~_GEN_238) & _GEN_606), ((~(_GEN_365 & _GEN_238)) & _GEN_606)), _GEN_606)
    _GEN_616 <= mux(_GEN_361, mux(_GEN_609, ((~_GEN_239) & _GEN_607), ((~(_GEN_365 & _GEN_239)) & _GEN_607)), _GEN_607)
    __gen_617_325 = mux(_GEN_609, ((~reduce_and(lcam_ldq_idx_0)) & _GEN_608), ((~(_GEN_365 & reduce_and(lcam_ldq_idx_0))) & _GEN_608))
    _GEN_617 <= mux(_GEN_361, __gen_617_325, _GEN_608)
    _GEN_618 <= (_GEN_370 | _GEN_371)
    _GEN_619 <= cat(
      (_GEN_368 & _GEN_370), (_GEN_361 & _GEN_363), (_GEN_354 & _GEN_356), (_GEN_347 & _GEN_349),
      (_GEN_340 & _GEN_342), (_GEN_333 & _GEN_335), (_GEN_326 & _GEN_328), (_GEN_319 & _GEN_321)
    )
    _mem_forward_valid_0_326 = mux(_lcam_stq_idx_T, mem_stq_incoming_e_0_bits_uop_br_mask, mux(fired_sta_retry_REG, mem_stq_retry_e_bits_uop_br_mask, lit(0, width: 8)))
    _mem_forward_valid_0_327 = mux(fired_load_retry_REG, mem_ldq_retry_e_bits_uop_br_mask, mux(fired_load_wakeup_REG, mem_ldq_wakeup_e_bits_uop_br_mask, lit(0, width: 8)))
    _mem_forward_valid_0_328 = mux(do_ld_search_0, mux(fired_load_incoming_REG, mem_ldq_incoming_e_0_bits_uop_br_mask, _mem_forward_valid_0_327), lit(0, width: 8))
    _mem_forward_valid_0_329 = (io_core_brupdate_b1_mispredict_mask & mux(do_st_search_0, _mem_forward_valid_0_326, _mem_forward_valid_0_328))
    _mem_forward_valid_0_330 = ((_GEN_619 >> _forwarding_age_logic_0_io_forwarding_idx)[0] & (_mem_forward_valid_0_329 == lit(0, width: 8)))
    mem_forward_valid_0 <= ((_mem_forward_valid_0_330 & (~io_core_exception)) & (~self.REG_1))
    _l_idx_331 = mux(failed_loads_4, lit(4, width: 3), mux(failed_loads_5, lit(5, width: 3), cat(lit(3, width: 2), (~failed_loads_6))))
    _l_idx_332 = mux(failed_loads_1, lit(1, width: 3), mux(failed_loads_2, lit(2, width: 3), mux(failed_loads_3, lit(3, width: 3), _l_idx_331)))
    _l_idx_333 = mux((failed_loads_6 & _temp_bits_T_12), lit(6, width: 3), mux(failed_loads_7, lit(7, width: 3), mux(failed_loads_0, lit(0, width: 3), _l_idx_332)))
    _l_idx_334 = mux((failed_loads_4 & _temp_bits_T_8), lit(4, width: 3), mux((failed_loads_5 & _temp_bits_T_10), lit(5, width: 3), _l_idx_333))
    _l_idx_335 = mux((failed_loads_2 & _temp_bits_T_4), lit(2, width: 3), mux((failed_loads_3 & (~ldq_head[2])), lit(3, width: 3), _l_idx_334))
    l_idx <= mux((failed_loads_0 & _temp_bits_T), lit(0, width: 3), mux((failed_loads_1 & _temp_bits_T_2), lit(1, width: 3), _l_idx_335))
    _ld_xcpt_valid_336 = (((((failed_loads_0 | failed_loads_1) | failed_loads_2) | failed_loads_3) | failed_loads_4) | failed_loads_5)
    ld_xcpt_valid <= ((_ld_xcpt_valid_336 | failed_loads_6) | failed_loads_7)
    _use_mem_xcpt_337 = ((mem_xcpt_uops_0_rob_idx < (_GEN_135 >> (l_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0]) ^ (mem_xcpt_uops_0_rob_idx < io_core_rob_head_idx))
    _use_mem_xcpt_338 = (_use_mem_xcpt_337 ^ ((_GEN_135 >> (l_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0] < io_core_rob_head_idx))
    use_mem_xcpt <= ((mem_xcpt_valids_0 & _use_mem_xcpt_338) | (~ld_xcpt_valid))
    xcpt_uop_br_mask <= mux(use_mem_xcpt, mem_xcpt_uops_0_br_mask, (_GEN_97 >> (l_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0])
    _ldq_bits_succeeded_T <= (io_core_exe_0_iresp_valid_0 | io_core_exe_0_fresp_valid_0)
    _GEN_620 <= (_GEN_396 & live)
    _GEN_621 <= ((_GEN_388 & _GEN_620) & (~reduce_or(wb_forward_ldq_idx_0)))
    _GEN_622 <= (_GEN_387 | (~_GEN_621))
    _GEN_623 <= ((_GEN_388 & _GEN_620) & (wb_forward_ldq_idx_0 == lit(1, width: 3)))
    _GEN_624 <= (_GEN_387 | (~_GEN_623))
    _GEN_625 <= ((_GEN_388 & _GEN_620) & (wb_forward_ldq_idx_0 == lit(2, width: 3)))
    _GEN_626 <= (_GEN_387 | (~_GEN_625))
    _GEN_627 <= ((_GEN_388 & _GEN_620) & (wb_forward_ldq_idx_0 == lit(3, width: 3)))
    _GEN_628 <= (_GEN_387 | (~_GEN_627))
    _GEN_629 <= ((_GEN_388 & _GEN_620) & (wb_forward_ldq_idx_0 == lit(4, width: 3)))
    _GEN_630 <= (_GEN_387 | (~_GEN_629))
    _GEN_631 <= ((_GEN_388 & _GEN_620) & (wb_forward_ldq_idx_0 == lit(5, width: 3)))
    _GEN_632 <= (_GEN_387 | (~_GEN_631))
    _GEN_633 <= ((_GEN_388 & _GEN_620) & (wb_forward_ldq_idx_0 == lit(6, width: 3)))
    _GEN_634 <= (_GEN_387 | (~_GEN_633))
    _GEN_635 <= ((_GEN_388 & _GEN_620) & reduce_and(wb_forward_ldq_idx_0))
    _GEN_636 <= (_GEN_387 | (~_GEN_635))
    _GEN_637 <= (ldq_0_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_0_bits_uop_br_mask)))
    _GEN_638 <= (ldq_1_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_1_bits_uop_br_mask)))
    _GEN_639 <= (ldq_2_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_2_bits_uop_br_mask)))
    _GEN_640 <= (ldq_3_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_3_bits_uop_br_mask)))
    _GEN_641 <= (ldq_4_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_4_bits_uop_br_mask)))
    _GEN_642 <= (ldq_5_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_5_bits_uop_br_mask)))
    _GEN_643 <= (ldq_6_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_6_bits_uop_br_mask)))
    _GEN_644 <= (ldq_7_valid & reduce_or((io_core_brupdate_b1_mispredict_mask & ldq_7_bits_uop_br_mask)))
    _GEN_645 <= (idx == lit(0, width: 3))
    _GEN_646 <= (idx == lit(1, width: 3))
    _GEN_647 <= (idx == lit(2, width: 3))
    _GEN_648 <= (idx == lit(3, width: 3))
    _GEN_649 <= (idx == lit(4, width: 3))
    _GEN_650 <= (idx == lit(5, width: 3))
    _GEN_651 <= (idx == lit(6, width: 3))
    _GEN_652 <= (_GEN_645 | _GEN_637)
    _GEN_653 <= (commit_store | (~commit_load))
    _GEN_654 <= (_GEN_646 | _GEN_638)
    _GEN_655 <= (_GEN_647 | _GEN_639)
    _GEN_656 <= (_GEN_648 | _GEN_640)
    _GEN_657 <= (_GEN_649 | _GEN_641)
    _GEN_658 <= (_GEN_650 | _GEN_642)
    _GEN_659 <= (_GEN_651 | _GEN_643)
    _GEN_660 <= (reduce_and(idx) | _GEN_644)
    _GEN_661 <= (commit_store | (~(commit_load & _GEN_645)))
    _GEN_662 <= (commit_store | (~(commit_load & _GEN_646)))
    _GEN_663 <= (commit_store | (~(commit_load & _GEN_647)))
    _GEN_664 <= (commit_store | (~(commit_load & _GEN_648)))
    _GEN_665 <= (commit_store | (~(commit_load & _GEN_649)))
    _GEN_666 <= (commit_store | (~(commit_load & _GEN_650)))
    _GEN_667 <= (commit_store | (~(commit_load & _GEN_651)))
    _GEN_668 <= (commit_store | (~(commit_load & reduce_and(idx))))
    _GEN_669 <= (stq_head == lit(0, width: 3))
    _GEN_670 <= (_GEN_669 | _GEN_402)
    _GEN_671 <= (stq_head == lit(1, width: 3))
    _GEN_672 <= (_GEN_671 | _GEN_404)
    _GEN_673 <= (stq_head == lit(2, width: 3))
    _GEN_674 <= (_GEN_673 | _GEN_406)
    _GEN_675 <= (stq_head == lit(3, width: 3))
    _GEN_676 <= (_GEN_675 | _GEN_408)
    _GEN_677 <= (stq_head == lit(4, width: 3))
    _GEN_678 <= (_GEN_677 | _GEN_410)
    _GEN_679 <= (stq_head == lit(5, width: 3))
    _GEN_680 <= (_GEN_679 | _GEN_412)
    _GEN_681 <= (stq_head == lit(6, width: 3))
    _GEN_682 <= (_GEN_681 | _GEN_414)
    _GEN_683 <= (reduce_and(stq_head) | _GEN_416)
    _GEN_684 <= (clear_store & _GEN_669)
    _GEN_685 <= (clear_store & _GEN_671)
    _GEN_686 <= (clear_store & _GEN_673)
    _GEN_687 <= (clear_store & _GEN_675)
    _GEN_688 <= (clear_store & _GEN_677)
    _GEN_689 <= (clear_store & _GEN_679)
    _GEN_690 <= (clear_store & _GEN_681)
    _GEN_691 <= (clear_store & reduce_and(stq_head))
    _GEN_692 <= (io_hellacache_req_ready_0 & io_hellacache_req_valid)
    _GEN_693 <= (io_hellacache_req_ready_0 | (~_GEN_2))
    _GEN_694 <= (reset | io_core_exception)
    _GEN_695 <= (_GEN_694 & reset)
    _GEN_696 <= ((~stq_0_bits_committed) & (~stq_0_bits_succeeded))
    _GEN_697 <= (_GEN_694 & (reset | _GEN_696))
    _GEN_698 <= ((~stq_1_bits_committed) & (~stq_1_bits_succeeded))
    _GEN_699 <= (_GEN_694 & (reset | _GEN_698))
    _GEN_700 <= ((~stq_2_bits_committed) & (~stq_2_bits_succeeded))
    _GEN_701 <= (_GEN_694 & (reset | _GEN_700))
    _GEN_702 <= ((~stq_3_bits_committed) & (~stq_3_bits_succeeded))
    _GEN_703 <= (_GEN_694 & (reset | _GEN_702))
    _GEN_704 <= ((~stq_4_bits_committed) & (~stq_4_bits_succeeded))
    _GEN_705 <= (_GEN_694 & (reset | _GEN_704))
    _GEN_706 <= ((~stq_5_bits_committed) & (~stq_5_bits_succeeded))
    _GEN_707 <= (_GEN_694 & (reset | _GEN_706))
    _GEN_708 <= ((~stq_6_bits_committed) & (~stq_6_bits_succeeded))
    _GEN_709 <= (_GEN_694 & (reset | _GEN_708))
    _GEN_710 <= ((~stq_7_bits_committed) & (~stq_7_bits_succeeded))
    _GEN_711 <= (_GEN_694 & (reset | _GEN_710))
    _GEN_712 <= (will_fire_hella_incoming_0_will_fire & dmem_req_fire_0)
    __gen_713_339 = cat(
      hella_xcpt_ma_ld, hella_xcpt_ma_st, hella_xcpt_pf_ld, hella_xcpt_pf_st, hella_xcpt_gf_ld,
      hella_xcpt_gf_st, hella_xcpt_ae_ld, hella_xcpt_ae_st
    )
    __gen_713_340 = mux(io_hellacache_s1_kill, mux(_GEN_712, lit(6, width: 3), lit(0, width: 3)), cat(lit(1, width: 2), (~_GEN_712)))
    _GEN_713 <= cat(
      _GEN_433, _GEN_433,
      mux((will_fire_hella_wakeup_0_will_fire & dmem_req_fire_0), lit(4, width: 3), hella_state),
      mux(_GEN_432, lit(0, width: 3), mux(_GEN_373, lit(5, width: 3), hella_state)), lit(0, width: 3),
      cat(lit(1, width: 1), reduce_or(__gen_713_339), lit(0, width: 1)), __gen_713_340,
      mux(_GEN_692, lit(1, width: 3), hella_state)
    )
    io_ptw_req_valid <= _dtlb_io_ptw_req_valid
    io_core_exe_0_iresp_valid <= io_core_exe_0_iresp_valid_0
    _io_core_exe_0_iresp_bits_uop_rob_idx_341 = mux(io_dmem_resp_0_bits_uop_uses_ldq, (_GEN_135 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], (_GEN_37 >> (io_dmem_resp_0_bits_uop_stq_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0])
    io_core_exe_0_iresp_bits_uop_rob_idx <= mux(_GEN_400, _io_core_exe_0_iresp_bits_uop_rob_idx_341, _GEN_390)
    _io_core_exe_0_iresp_bits_uop_pdst_342 = mux(io_dmem_resp_0_bits_uop_uses_ldq, (_GEN_138 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], (_GEN_41 >> (io_dmem_resp_0_bits_uop_stq_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0])
    io_core_exe_0_iresp_bits_uop_pdst <= mux(_GEN_400, _io_core_exe_0_iresp_bits_uop_pdst_342, _GEN_391)
    _io_core_exe_0_iresp_bits_uop_is_amo_343 = mux(io_dmem_resp_0_bits_uop_uses_ldq, (_GEN_154 >> io_dmem_resp_0_bits_uop_ldq_idx)[0], (_GEN_61 >> io_dmem_resp_0_bits_uop_stq_idx)[0])
    io_core_exe_0_iresp_bits_uop_is_amo <= mux(_GEN_400, _io_core_exe_0_iresp_bits_uop_is_amo_343, _GEN_393)
    _io_core_exe_0_iresp_bits_uop_uses_stq_344 = mux(io_dmem_resp_0_bits_uop_uses_ldq, (_GEN_156 >> io_dmem_resp_0_bits_uop_ldq_idx)[0], (_GEN_64 >> io_dmem_resp_0_bits_uop_stq_idx)[0])
    io_core_exe_0_iresp_bits_uop_uses_stq <= mux(_GEN_400, _io_core_exe_0_iresp_bits_uop_uses_stq_344, _GEN_394)
    _io_core_exe_0_iresp_bits_uop_dst_rtype_345 = mux(io_dmem_resp_0_bits_uop_uses_ldq, (_GEN_166 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], (_GEN_74 >> (io_dmem_resp_0_bits_uop_stq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0])
    io_core_exe_0_iresp_bits_uop_dst_rtype <= mux(_GEN_400, _io_core_exe_0_iresp_bits_uop_dst_rtype_345, _GEN_395)
    _io_core_exe_0_iresp_bits_data_346 = mux(_ldq_bits_debug_wb_data_T_1, (_GEN_392 & io_core_exe_0_iresp_bits_data_zeroed[31]).replicate(32), _GEN_399[63..32])
    _io_core_exe_0_iresp_bits_data_347 = mux(_ldq_bits_debug_wb_data_T_9, (_GEN_392 & io_core_exe_0_iresp_bits_data_zeroed_1[15]).replicate(48), cat(_io_core_exe_0_iresp_bits_data_346, io_core_exe_0_iresp_bits_data_zeroed[31..16]))
    _io_core_exe_0_iresp_bits_data_348 = mux(_ldq_bits_debug_wb_data_T_17, (_GEN_392 & io_core_exe_0_iresp_bits_data_zeroed_2[7]).replicate(56), cat(_io_core_exe_0_iresp_bits_data_347, io_core_exe_0_iresp_bits_data_zeroed_1[15..8]))
    io_core_exe_0_iresp_bits_data <= mux(_GEN_400, io_dmem_resp_0_bits_data, cat(_io_core_exe_0_iresp_bits_data_348, io_core_exe_0_iresp_bits_data_zeroed_2))
    io_core_exe_0_fresp_valid <= io_core_exe_0_fresp_valid_0
    io_core_exe_0_fresp_bits_uop_uopc <= mux(_GEN_400, (_GEN_103 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(7) * lit(7, width: 7)).resize(7))[6..0], (_GEN_103 >> (wb_forward_ldq_idx_0.resize(7) * lit(7, width: 7)).resize(7))[6..0])
    io_core_exe_0_fresp_bits_uop_br_mask <= mux(_GEN_400, (_GEN_97 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(7) * lit(8, width: 7)).resize(7))[7..0], _GEN_389)
    io_core_exe_0_fresp_bits_uop_rob_idx <= mux(_GEN_400, (_GEN_135 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], _GEN_390)
    io_core_exe_0_fresp_bits_uop_stq_idx <= mux(_GEN_400, (_GEN_98 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], (_GEN_98 >> (wb_forward_ldq_idx_0.resize(6) * lit(3, width: 6)).resize(6))[2..0])
    io_core_exe_0_fresp_bits_uop_pdst <= mux(_GEN_400, (_GEN_138 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _GEN_391)
    io_core_exe_0_fresp_bits_uop_mem_size <= mux(_GEN_400, (_GEN_99 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], size_1)
    io_core_exe_0_fresp_bits_uop_is_amo <= mux(_GEN_400, (_GEN_154 >> io_dmem_resp_0_bits_uop_ldq_idx)[0], _GEN_393)
    io_core_exe_0_fresp_bits_uop_uses_stq <= mux(_GEN_400, (_GEN_156 >> io_dmem_resp_0_bits_uop_ldq_idx)[0], _GEN_394)
    io_core_exe_0_fresp_bits_uop_dst_rtype <= mux(_GEN_400, (_GEN_166 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _GEN_395)
    io_core_exe_0_fresp_bits_uop_fp_val <= mux(_GEN_400, (_GEN_170 >> io_dmem_resp_0_bits_uop_ldq_idx)[0], (_GEN_170 >> wb_forward_ldq_idx_0)[0])
    _io_core_exe_0_fresp_bits_data_349 = mux(_ldq_bits_debug_wb_data_T_1, (_GEN_392 & io_core_exe_0_fresp_bits_data_zeroed[31]).replicate(32), _GEN_399[63..32])
    _io_core_exe_0_fresp_bits_data_350 = mux(_ldq_bits_debug_wb_data_T_9, (_GEN_392 & io_core_exe_0_fresp_bits_data_zeroed_1[15]).replicate(48), cat(_io_core_exe_0_fresp_bits_data_349, io_core_exe_0_fresp_bits_data_zeroed[31..16]))
    _io_core_exe_0_fresp_bits_data_351 = mux(_ldq_bits_debug_wb_data_T_17, (_GEN_392 & io_core_exe_0_fresp_bits_data_zeroed_2[7]).replicate(56), cat(_io_core_exe_0_fresp_bits_data_350, io_core_exe_0_fresp_bits_data_zeroed_1[15..8]))
    _io_core_exe_0_fresp_bits_data_352 = mux(_GEN_400, io_dmem_resp_0_bits_data, cat(_io_core_exe_0_fresp_bits_data_351, io_core_exe_0_fresp_bits_data_zeroed_2))
    io_core_exe_0_fresp_bits_data <= cat(lit(0, width: 1), _io_core_exe_0_fresp_bits_data_352)
    io_core_dis_ldq_idx_0 <= ldq_tail
    io_core_dis_stq_idx_0 <= stq_tail
    io_core_ldq_full_0 <= (_GEN_94 == ldq_head)
    io_core_stq_full_0 <= (_GEN_95 == stq_head)
    io_core_fp_stdata_ready <= io_core_fp_stdata_ready_0
    _io_core_clr_bsy_0_valid_353 = (clr_bsy_valid_0 & ((io_core_brupdate_b1_mispredict_mask & clr_bsy_brmask_0) == lit(0, width: 8)))
    io_core_clr_bsy_0_valid <= (((_io_core_clr_bsy_0_valid_353 & (~io_core_exception)) & (~io_core_clr_bsy_0_valid_REG)) & (~io_core_clr_bsy_0_valid_REG_2))
    io_core_clr_bsy_0_bits <= clr_bsy_rob_idx_0
    _io_core_clr_bsy_1_valid_354 = (stdf_clr_bsy_valid & ((io_core_brupdate_b1_mispredict_mask & stdf_clr_bsy_brmask) == lit(0, width: 8)))
    io_core_clr_bsy_1_valid <= (((_io_core_clr_bsy_1_valid_354 & (~io_core_exception)) & (~io_core_clr_bsy_1_valid_REG)) & (~io_core_clr_bsy_1_valid_REG_2))
    io_core_clr_bsy_1_bits <= stdf_clr_bsy_rob_idx
    io_core_spec_ld_wakeup_0_valid <= io_core_spec_ld_wakeup_0_valid_0
    io_core_spec_ld_wakeup_0_bits <= mem_incoming_uop_0_pdst
    _io_core_ld_miss_355 = mux(io_dmem_resp_0_bits_uop_uses_ldq, (_GEN_136 >> (io_dmem_resp_0_bits_uop_ldq_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], (_GEN_38 >> (io_dmem_resp_0_bits_uop_stq_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0])
    _io_core_ld_miss_356 = mux(_GEN_400, _io_core_ld_miss_355, (_GEN_136 >> (wb_forward_ldq_idx_0.resize(6) * lit(3, width: 6)).resize(6))[2..0])
    _io_core_ld_miss_357 = ((~spec_ld_succeed_REG) | (io_core_exe_0_iresp_valid_0 & (_io_core_ld_miss_356 == spec_ld_succeed_REG_1)))
    io_core_ld_miss <= ((~_io_core_ld_miss_357) & io_core_ld_miss_REG)
    _io_core_fencei_rdy_358 = ((((((stq_0_valid | stq_1_valid) | stq_2_valid) | stq_3_valid) | stq_4_valid) | stq_5_valid) | stq_6_valid)
    io_core_fencei_rdy <= ((~(_io_core_fencei_rdy_358 | stq_7_valid)) & io_dmem_ordered)
    io_core_lxcpt_valid <= ((r_xcpt_valid & (~io_core_exception)) & ((io_core_brupdate_b1_mispredict_mask & r_xcpt_uop_br_mask) == lit(0, width: 8)))
    io_core_lxcpt_bits_uop_br_mask <= r_xcpt_uop_br_mask
    io_core_lxcpt_bits_uop_rob_idx <= r_xcpt_uop_rob_idx
    io_core_lxcpt_bits_cause <= r_xcpt_cause
    io_core_lxcpt_bits_badvaddr <= r_xcpt_badvaddr
    io_core_perf_acquire <= io_dmem_perf_acquire
    io_core_perf_release <= io_dmem_perf_release
    io_core_perf_tlbMiss <= (io_ptw_req_ready & _dtlb_io_ptw_req_valid)
    io_dmem_req_valid <= dmem_req_0_valid
    io_dmem_req_bits_0_valid <= dmem_req_0_valid
    _io_dmem_req_bits_0_bits_uop_uopc_359 = mux(will_fire_sta_retry_0_will_fire, (_GEN_5 >> (stq_retry_idx.resize(7) * lit(7, width: 7)).resize(7))[6..0], lit(0, width: 7))
    _io_dmem_req_bits_0_bits_uop_uopc_360 = mux(will_fire_load_retry_0_will_fire, (_GEN_103 >> (ldq_retry_idx.resize(7) * lit(7, width: 7)).resize(7))[6..0], _io_dmem_req_bits_0_bits_uop_uopc_359)
    _io_dmem_req_bits_0_bits_uop_uopc_361 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_103 >> (ldq_wakeup_idx.resize(7) * lit(7, width: 7)).resize(7))[6..0], lit(0, width: 7))
    _io_dmem_req_bits_0_bits_uop_uopc_362 = mux(will_fire_store_commit_0_will_fire, (_GEN_5 >> (stq_execute_head.resize(7) * lit(7, width: 7)).resize(7))[6..0], _io_dmem_req_bits_0_bits_uop_uopc_361)
    io_dmem_req_bits_0_bits_uop_uopc <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_uopc, _io_dmem_req_bits_0_bits_uop_uopc_360), _io_dmem_req_bits_0_bits_uop_uopc_362)
    _io_dmem_req_bits_0_bits_uop_inst_363 = mux(will_fire_sta_retry_0_will_fire, (_GEN_6 >> (stq_retry_idx.resize(9) * lit(32, width: 9)).resize(9))[31..0], lit(0, width: 32))
    _io_dmem_req_bits_0_bits_uop_inst_364 = mux(will_fire_load_retry_0_will_fire, (_GEN_104 >> (ldq_retry_idx.resize(9) * lit(32, width: 9)).resize(9))[31..0], _io_dmem_req_bits_0_bits_uop_inst_363)
    _io_dmem_req_bits_0_bits_uop_inst_365 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_104 >> (ldq_wakeup_idx.resize(9) * lit(32, width: 9)).resize(9))[31..0], lit(0, width: 32))
    _io_dmem_req_bits_0_bits_uop_inst_366 = mux(will_fire_store_commit_0_will_fire, (_GEN_6 >> (stq_execute_head.resize(9) * lit(32, width: 9)).resize(9))[31..0], _io_dmem_req_bits_0_bits_uop_inst_365)
    io_dmem_req_bits_0_bits_uop_inst <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_inst, _io_dmem_req_bits_0_bits_uop_inst_364), _io_dmem_req_bits_0_bits_uop_inst_366)
    _io_dmem_req_bits_0_bits_uop_debug_inst_367 = mux(will_fire_sta_retry_0_will_fire, (_GEN_7 >> (stq_retry_idx.resize(9) * lit(32, width: 9)).resize(9))[31..0], lit(0, width: 32))
    _io_dmem_req_bits_0_bits_uop_debug_inst_368 = mux(will_fire_load_retry_0_will_fire, (_GEN_105 >> (ldq_retry_idx.resize(9) * lit(32, width: 9)).resize(9))[31..0], _io_dmem_req_bits_0_bits_uop_debug_inst_367)
    _io_dmem_req_bits_0_bits_uop_debug_inst_369 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_debug_inst, _io_dmem_req_bits_0_bits_uop_debug_inst_368)
    _io_dmem_req_bits_0_bits_uop_debug_inst_370 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_105 >> (ldq_wakeup_idx.resize(9) * lit(32, width: 9)).resize(9))[31..0], lit(0, width: 32))
    _io_dmem_req_bits_0_bits_uop_debug_inst_371 = mux(will_fire_store_commit_0_will_fire, (_GEN_7 >> (stq_execute_head.resize(9) * lit(32, width: 9)).resize(9))[31..0], _io_dmem_req_bits_0_bits_uop_debug_inst_370)
    io_dmem_req_bits_0_bits_uop_debug_inst <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_debug_inst_369, _io_dmem_req_bits_0_bits_uop_debug_inst_371)
    _io_dmem_req_bits_0_bits_uop_is_rvc_372 = mux(will_fire_load_retry_0_will_fire, (_GEN_106 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_8 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_rvc_373 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_rvc, _io_dmem_req_bits_0_bits_uop_is_rvc_372)
    _io_dmem_req_bits_0_bits_uop_is_rvc_374 = mux(will_fire_store_commit_0_will_fire, (_GEN_8 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_106 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_rvc <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_rvc_373, _io_dmem_req_bits_0_bits_uop_is_rvc_374)
    _io_dmem_req_bits_0_bits_uop_debug_pc_375 = mux(will_fire_sta_retry_0_will_fire, (_GEN_9 >> (stq_retry_idx.resize(10) * lit(40, width: 10)).resize(10))[39..0], lit(0, width: 40))
    _io_dmem_req_bits_0_bits_uop_debug_pc_376 = mux(will_fire_load_retry_0_will_fire, (_GEN_107 >> (ldq_retry_idx.resize(10) * lit(40, width: 10)).resize(10))[39..0], _io_dmem_req_bits_0_bits_uop_debug_pc_375)
    _io_dmem_req_bits_0_bits_uop_debug_pc_377 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_debug_pc, _io_dmem_req_bits_0_bits_uop_debug_pc_376)
    _io_dmem_req_bits_0_bits_uop_debug_pc_378 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_107 >> (ldq_wakeup_idx.resize(10) * lit(40, width: 10)).resize(10))[39..0], lit(0, width: 40))
    _io_dmem_req_bits_0_bits_uop_debug_pc_379 = mux(will_fire_store_commit_0_will_fire, (_GEN_9 >> (stq_execute_head.resize(10) * lit(40, width: 10)).resize(10))[39..0], _io_dmem_req_bits_0_bits_uop_debug_pc_378)
    io_dmem_req_bits_0_bits_uop_debug_pc <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_debug_pc_377, _io_dmem_req_bits_0_bits_uop_debug_pc_379)
    _io_dmem_req_bits_0_bits_uop_iq_type_380 = mux(will_fire_sta_retry_0_will_fire, (_GEN_10 >> (stq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_iq_type_381 = mux(will_fire_load_retry_0_will_fire, (_GEN_108 >> (ldq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_iq_type_380)
    _io_dmem_req_bits_0_bits_uop_iq_type_382 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_iq_type, _io_dmem_req_bits_0_bits_uop_iq_type_381)
    _io_dmem_req_bits_0_bits_uop_iq_type_383 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_108 >> (ldq_wakeup_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_iq_type_384 = mux(will_fire_store_commit_0_will_fire, (_GEN_10 >> (stq_execute_head.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_iq_type_383)
    io_dmem_req_bits_0_bits_uop_iq_type <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_iq_type_382, _io_dmem_req_bits_0_bits_uop_iq_type_384)
    _io_dmem_req_bits_0_bits_uop_fu_code_385 = mux(will_fire_sta_retry_0_will_fire, (_GEN_11 >> (stq_retry_idx.resize(8) * lit(10, width: 8)).resize(8))[9..0], lit(0, width: 10))
    _io_dmem_req_bits_0_bits_uop_fu_code_386 = mux(will_fire_load_retry_0_will_fire, (_GEN_109 >> (ldq_retry_idx.resize(8) * lit(10, width: 8)).resize(8))[9..0], _io_dmem_req_bits_0_bits_uop_fu_code_385)
    _io_dmem_req_bits_0_bits_uop_fu_code_387 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_fu_code, _io_dmem_req_bits_0_bits_uop_fu_code_386)
    _io_dmem_req_bits_0_bits_uop_fu_code_388 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_109 >> (ldq_wakeup_idx.resize(8) * lit(10, width: 8)).resize(8))[9..0], lit(0, width: 10))
    _io_dmem_req_bits_0_bits_uop_fu_code_389 = mux(will_fire_store_commit_0_will_fire, (_GEN_11 >> (stq_execute_head.resize(8) * lit(10, width: 8)).resize(8))[9..0], _io_dmem_req_bits_0_bits_uop_fu_code_388)
    io_dmem_req_bits_0_bits_uop_fu_code <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_fu_code_387, _io_dmem_req_bits_0_bits_uop_fu_code_389)
    _io_dmem_req_bits_0_bits_uop_ctrl_br_type_390 = mux(will_fire_sta_retry_0_will_fire, (_GEN_12 >> (stq_retry_idx.resize(6) * lit(4, width: 6)).resize(6))[3..0], lit(0, width: 4))
    _io_dmem_req_bits_0_bits_uop_ctrl_br_type_391 = mux(will_fire_load_retry_0_will_fire, (_GEN_110 >> (ldq_retry_idx.resize(6) * lit(4, width: 6)).resize(6))[3..0], _io_dmem_req_bits_0_bits_uop_ctrl_br_type_390)
    _io_dmem_req_bits_0_bits_uop_ctrl_br_type_392 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_br_type, _io_dmem_req_bits_0_bits_uop_ctrl_br_type_391)
    _io_dmem_req_bits_0_bits_uop_ctrl_br_type_393 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_110 >> (ldq_wakeup_idx.resize(6) * lit(4, width: 6)).resize(6))[3..0], lit(0, width: 4))
    _io_dmem_req_bits_0_bits_uop_ctrl_br_type_394 = mux(will_fire_store_commit_0_will_fire, (_GEN_12 >> (stq_execute_head.resize(6) * lit(4, width: 6)).resize(6))[3..0], _io_dmem_req_bits_0_bits_uop_ctrl_br_type_393)
    io_dmem_req_bits_0_bits_uop_ctrl_br_type <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_br_type_392, _io_dmem_req_bits_0_bits_uop_ctrl_br_type_394)
    _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_395 = mux(will_fire_sta_retry_0_will_fire, (_GEN_13 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_396 = mux(will_fire_load_retry_0_will_fire, (_GEN_111 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_395)
    _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_397 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_op1_sel, _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_396)
    _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_398 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_111 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_399 = mux(will_fire_store_commit_0_will_fire, (_GEN_13 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_398)
    io_dmem_req_bits_0_bits_uop_ctrl_op1_sel <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_397, _io_dmem_req_bits_0_bits_uop_ctrl_op1_sel_399)
    _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_400 = mux(will_fire_sta_retry_0_will_fire, (_GEN_14 >> (stq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_401 = mux(will_fire_load_retry_0_will_fire, (_GEN_112 >> (ldq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_400)
    _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_402 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_op2_sel, _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_401)
    _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_403 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_112 >> (ldq_wakeup_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_404 = mux(will_fire_store_commit_0_will_fire, (_GEN_14 >> (stq_execute_head.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_403)
    io_dmem_req_bits_0_bits_uop_ctrl_op2_sel <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_402, _io_dmem_req_bits_0_bits_uop_ctrl_op2_sel_404)
    _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_405 = mux(will_fire_sta_retry_0_will_fire, (_GEN_15 >> (stq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_406 = mux(will_fire_load_retry_0_will_fire, (_GEN_113 >> (ldq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_405)
    _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_407 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_imm_sel, _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_406)
    _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_408 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_113 >> (ldq_wakeup_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_409 = mux(will_fire_store_commit_0_will_fire, (_GEN_15 >> (stq_execute_head.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_408)
    io_dmem_req_bits_0_bits_uop_ctrl_imm_sel <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_407, _io_dmem_req_bits_0_bits_uop_ctrl_imm_sel_409)
    _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_410 = mux(will_fire_sta_retry_0_will_fire, (_GEN_16 >> (stq_retry_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], lit(0, width: 5))
    _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_411 = mux(will_fire_load_retry_0_will_fire, (_GEN_114 >> (ldq_retry_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_410)
    _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_412 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_op_fcn, _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_411)
    _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_413 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_114 >> (ldq_wakeup_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], lit(0, width: 5))
    _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_414 = mux(will_fire_store_commit_0_will_fire, (_GEN_16 >> (stq_execute_head.resize(7) * lit(5, width: 7)).resize(7))[4..0], _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_413)
    io_dmem_req_bits_0_bits_uop_ctrl_op_fcn <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_412, _io_dmem_req_bits_0_bits_uop_ctrl_op_fcn_414)
    _io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw_415 = mux(will_fire_load_retry_0_will_fire, (_GEN_115 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_17 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw_416 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_fcn_dw, _io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw_415)
    _io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw_417 = mux(will_fire_store_commit_0_will_fire, (_GEN_17 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_115 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw_416, _io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw_417)
    _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_418 = mux(will_fire_sta_retry_0_will_fire, (_GEN_18 >> (stq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_419 = mux(will_fire_load_retry_0_will_fire, (_GEN_116 >> (ldq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_418)
    _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_420 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_csr_cmd, _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_419)
    _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_421 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_116 >> (ldq_wakeup_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_422 = mux(will_fire_store_commit_0_will_fire, (_GEN_18 >> (stq_execute_head.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_421)
    io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_420, _io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd_422)
    _io_dmem_req_bits_0_bits_uop_ctrl_is_load_423 = mux(will_fire_store_commit_0_will_fire, (_GEN_19 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_117 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_ctrl_is_load <= mux(_GEN_219, exe_tlb_uop_0_ctrl_is_load, _io_dmem_req_bits_0_bits_uop_ctrl_is_load_423)
    _io_dmem_req_bits_0_bits_uop_ctrl_is_sta_424 = mux(will_fire_store_commit_0_will_fire, (_GEN_20 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_118 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_ctrl_is_sta <= mux(_GEN_219, exe_tlb_uop_0_ctrl_is_sta, _io_dmem_req_bits_0_bits_uop_ctrl_is_sta_424)
    _io_dmem_req_bits_0_bits_uop_ctrl_is_std_425 = mux(will_fire_load_retry_0_will_fire, (_GEN_119 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_21 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_ctrl_is_std_426 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ctrl_is_std, _io_dmem_req_bits_0_bits_uop_ctrl_is_std_425)
    _io_dmem_req_bits_0_bits_uop_ctrl_is_std_427 = mux(will_fire_store_commit_0_will_fire, (_GEN_21 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_119 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_ctrl_is_std <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ctrl_is_std_426, _io_dmem_req_bits_0_bits_uop_ctrl_is_std_427)
    _io_dmem_req_bits_0_bits_uop_iw_state_428 = mux(will_fire_sta_retry_0_will_fire, (_GEN_22 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_iw_state_429 = mux(will_fire_load_retry_0_will_fire, (_GEN_120 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_iw_state_428)
    _io_dmem_req_bits_0_bits_uop_iw_state_430 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_iw_state, _io_dmem_req_bits_0_bits_uop_iw_state_429)
    _io_dmem_req_bits_0_bits_uop_iw_state_431 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_120 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_iw_state_432 = mux(will_fire_store_commit_0_will_fire, (_GEN_22 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_iw_state_431)
    io_dmem_req_bits_0_bits_uop_iw_state <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_iw_state_430, _io_dmem_req_bits_0_bits_uop_iw_state_432)
    _io_dmem_req_bits_0_bits_uop_iw_p1_poisoned_433 = mux(will_fire_load_retry_0_will_fire, (_GEN_121 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_23 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_iw_p1_poisoned_434 = mux(will_fire_store_commit_0_will_fire, (_GEN_23 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_121 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_iw_p1_poisoned <= mux(_GEN_219, ((~_exe_tlb_uop_T_2) & _io_dmem_req_bits_0_bits_uop_iw_p1_poisoned_433), _io_dmem_req_bits_0_bits_uop_iw_p1_poisoned_434)
    _io_dmem_req_bits_0_bits_uop_iw_p2_poisoned_435 = mux(will_fire_load_retry_0_will_fire, (_GEN_122 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_24 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_iw_p2_poisoned_436 = mux(will_fire_store_commit_0_will_fire, (_GEN_24 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_122 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_iw_p2_poisoned <= mux(_GEN_219, ((~_exe_tlb_uop_T_2) & _io_dmem_req_bits_0_bits_uop_iw_p2_poisoned_435), _io_dmem_req_bits_0_bits_uop_iw_p2_poisoned_436)
    _io_dmem_req_bits_0_bits_uop_is_br_437 = mux(will_fire_load_retry_0_will_fire, (_GEN_123 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_25 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_br_438 = mux(will_fire_store_commit_0_will_fire, (_GEN_25 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_123 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_br <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_br, _io_dmem_req_bits_0_bits_uop_is_br_437), _io_dmem_req_bits_0_bits_uop_is_br_438)
    _io_dmem_req_bits_0_bits_uop_is_jalr_439 = mux(will_fire_load_retry_0_will_fire, (_GEN_124 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_26 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_jalr_440 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_jalr, _io_dmem_req_bits_0_bits_uop_is_jalr_439)
    _io_dmem_req_bits_0_bits_uop_is_jalr_441 = mux(will_fire_store_commit_0_will_fire, (_GEN_26 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_124 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_jalr <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_jalr_440, _io_dmem_req_bits_0_bits_uop_is_jalr_441)
    _io_dmem_req_bits_0_bits_uop_is_jal_442 = mux(will_fire_load_retry_0_will_fire, (_GEN_125 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_27 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_jal_443 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_jal, _io_dmem_req_bits_0_bits_uop_is_jal_442)
    _io_dmem_req_bits_0_bits_uop_is_jal_444 = mux(will_fire_store_commit_0_will_fire, (_GEN_27 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_125 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_jal <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_jal_443, _io_dmem_req_bits_0_bits_uop_is_jal_444)
    _io_dmem_req_bits_0_bits_uop_is_sfb_445 = mux(will_fire_load_retry_0_will_fire, (_GEN_126 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_28 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_sfb_446 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_sfb, _io_dmem_req_bits_0_bits_uop_is_sfb_445)
    _io_dmem_req_bits_0_bits_uop_is_sfb_447 = mux(will_fire_store_commit_0_will_fire, (_GEN_28 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_126 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_sfb <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_sfb_446, _io_dmem_req_bits_0_bits_uop_is_sfb_447)
    _io_dmem_req_bits_0_bits_uop_br_mask_448 = mux(will_fire_store_commit_0_will_fire, (_GEN_29 >> (stq_execute_head.resize(7) * lit(8, width: 7)).resize(7))[7..0], mux(will_fire_load_wakeup_0_will_fire, _GEN_189, lit(0, width: 8)))
    io_dmem_req_bits_0_bits_uop_br_mask <= mux(_GEN_219, exe_tlb_uop_0_br_mask, _io_dmem_req_bits_0_bits_uop_br_mask_448)
    _io_dmem_req_bits_0_bits_uop_br_tag_449 = mux(will_fire_sta_retry_0_will_fire, (_GEN_30 >> (stq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_br_tag_450 = mux(will_fire_load_retry_0_will_fire, (_GEN_128 >> (ldq_retry_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_br_tag_449)
    _io_dmem_req_bits_0_bits_uop_br_tag_451 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_br_tag, _io_dmem_req_bits_0_bits_uop_br_tag_450)
    _io_dmem_req_bits_0_bits_uop_br_tag_452 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_128 >> (ldq_wakeup_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_br_tag_453 = mux(will_fire_store_commit_0_will_fire, (_GEN_30 >> (stq_execute_head.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_br_tag_452)
    io_dmem_req_bits_0_bits_uop_br_tag <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_br_tag_451, _io_dmem_req_bits_0_bits_uop_br_tag_453)
    _io_dmem_req_bits_0_bits_uop_ftq_idx_454 = mux(will_fire_sta_retry_0_will_fire, (_GEN_31 >> (stq_retry_idx.resize(6) * lit(4, width: 6)).resize(6))[3..0], lit(0, width: 4))
    _io_dmem_req_bits_0_bits_uop_ftq_idx_455 = mux(will_fire_load_retry_0_will_fire, (_GEN_129 >> (ldq_retry_idx.resize(6) * lit(4, width: 6)).resize(6))[3..0], _io_dmem_req_bits_0_bits_uop_ftq_idx_454)
    _io_dmem_req_bits_0_bits_uop_ftq_idx_456 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ftq_idx, _io_dmem_req_bits_0_bits_uop_ftq_idx_455)
    _io_dmem_req_bits_0_bits_uop_ftq_idx_457 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_129 >> (ldq_wakeup_idx.resize(6) * lit(4, width: 6)).resize(6))[3..0], lit(0, width: 4))
    _io_dmem_req_bits_0_bits_uop_ftq_idx_458 = mux(will_fire_store_commit_0_will_fire, (_GEN_31 >> (stq_execute_head.resize(6) * lit(4, width: 6)).resize(6))[3..0], _io_dmem_req_bits_0_bits_uop_ftq_idx_457)
    io_dmem_req_bits_0_bits_uop_ftq_idx <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ftq_idx_456, _io_dmem_req_bits_0_bits_uop_ftq_idx_458)
    _io_dmem_req_bits_0_bits_uop_edge_inst_459 = mux(will_fire_load_retry_0_will_fire, (_GEN_130 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_32 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_edge_inst_460 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_edge_inst, _io_dmem_req_bits_0_bits_uop_edge_inst_459)
    _io_dmem_req_bits_0_bits_uop_edge_inst_461 = mux(will_fire_store_commit_0_will_fire, (_GEN_32 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_130 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_edge_inst <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_edge_inst_460, _io_dmem_req_bits_0_bits_uop_edge_inst_461)
    _io_dmem_req_bits_0_bits_uop_pc_lob_462 = mux(will_fire_sta_retry_0_will_fire, (_GEN_33 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_pc_lob_463 = mux(will_fire_load_retry_0_will_fire, (_GEN_131 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_pc_lob_462)
    _io_dmem_req_bits_0_bits_uop_pc_lob_464 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pc_lob, _io_dmem_req_bits_0_bits_uop_pc_lob_463)
    _io_dmem_req_bits_0_bits_uop_pc_lob_465 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_131 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_pc_lob_466 = mux(will_fire_store_commit_0_will_fire, (_GEN_33 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_pc_lob_465)
    io_dmem_req_bits_0_bits_uop_pc_lob <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_pc_lob_464, _io_dmem_req_bits_0_bits_uop_pc_lob_466)
    _io_dmem_req_bits_0_bits_uop_taken_467 = mux(will_fire_load_retry_0_will_fire, (_GEN_132 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_34 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_taken_468 = mux(will_fire_store_commit_0_will_fire, (_GEN_34 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_132 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_taken <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_taken, _io_dmem_req_bits_0_bits_uop_taken_467), _io_dmem_req_bits_0_bits_uop_taken_468)
    _io_dmem_req_bits_0_bits_uop_imm_packed_469 = mux(will_fire_sta_retry_0_will_fire, (_GEN_35 >> (stq_retry_idx.resize(9) * lit(20, width: 9)).resize(9))[19..0], lit(0, width: 20))
    _io_dmem_req_bits_0_bits_uop_imm_packed_470 = mux(will_fire_load_retry_0_will_fire, (_GEN_133 >> (ldq_retry_idx.resize(9) * lit(20, width: 9)).resize(9))[19..0], _io_dmem_req_bits_0_bits_uop_imm_packed_469)
    _io_dmem_req_bits_0_bits_uop_imm_packed_471 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_imm_packed, _io_dmem_req_bits_0_bits_uop_imm_packed_470)
    _io_dmem_req_bits_0_bits_uop_imm_packed_472 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_133 >> (ldq_wakeup_idx.resize(9) * lit(20, width: 9)).resize(9))[19..0], lit(0, width: 20))
    _io_dmem_req_bits_0_bits_uop_imm_packed_473 = mux(will_fire_store_commit_0_will_fire, (_GEN_35 >> (stq_execute_head.resize(9) * lit(20, width: 9)).resize(9))[19..0], _io_dmem_req_bits_0_bits_uop_imm_packed_472)
    io_dmem_req_bits_0_bits_uop_imm_packed <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_imm_packed_471, _io_dmem_req_bits_0_bits_uop_imm_packed_473)
    _io_dmem_req_bits_0_bits_uop_csr_addr_474 = mux(will_fire_sta_retry_0_will_fire, (_GEN_36 >> (stq_retry_idx.resize(8) * lit(12, width: 8)).resize(8))[11..0], lit(0, width: 12))
    _io_dmem_req_bits_0_bits_uop_csr_addr_475 = mux(will_fire_load_retry_0_will_fire, (_GEN_134 >> (ldq_retry_idx.resize(8) * lit(12, width: 8)).resize(8))[11..0], _io_dmem_req_bits_0_bits_uop_csr_addr_474)
    _io_dmem_req_bits_0_bits_uop_csr_addr_476 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_csr_addr, _io_dmem_req_bits_0_bits_uop_csr_addr_475)
    _io_dmem_req_bits_0_bits_uop_csr_addr_477 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_134 >> (ldq_wakeup_idx.resize(8) * lit(12, width: 8)).resize(8))[11..0], lit(0, width: 12))
    _io_dmem_req_bits_0_bits_uop_csr_addr_478 = mux(will_fire_store_commit_0_will_fire, (_GEN_36 >> (stq_execute_head.resize(8) * lit(12, width: 8)).resize(8))[11..0], _io_dmem_req_bits_0_bits_uop_csr_addr_477)
    io_dmem_req_bits_0_bits_uop_csr_addr <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_csr_addr_476, _io_dmem_req_bits_0_bits_uop_csr_addr_478)
    _io_dmem_req_bits_0_bits_uop_rob_idx_479 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_135 >> (ldq_wakeup_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], lit(0, width: 5))
    _io_dmem_req_bits_0_bits_uop_rob_idx_480 = mux(will_fire_store_commit_0_will_fire, (_GEN_37 >> (stq_execute_head.resize(7) * lit(5, width: 7)).resize(7))[4..0], _io_dmem_req_bits_0_bits_uop_rob_idx_479)
    io_dmem_req_bits_0_bits_uop_rob_idx <= mux(_GEN_219, exe_tlb_uop_0_rob_idx, _io_dmem_req_bits_0_bits_uop_rob_idx_480)
    _io_dmem_req_bits_0_bits_uop_ldq_idx_481 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_136 >> (ldq_wakeup_idx.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(0, width: 3))
    _io_dmem_req_bits_0_bits_uop_ldq_idx_482 = mux(will_fire_store_commit_0_will_fire, (_GEN_38 >> (stq_execute_head.resize(6) * lit(3, width: 6)).resize(6))[2..0], _io_dmem_req_bits_0_bits_uop_ldq_idx_481)
    io_dmem_req_bits_0_bits_uop_ldq_idx <= mux(_GEN_219, exe_tlb_uop_0_ldq_idx, _io_dmem_req_bits_0_bits_uop_ldq_idx_482)
    _io_dmem_req_bits_0_bits_uop_stq_idx_483 = mux(will_fire_store_commit_0_will_fire, (_GEN_39 >> (stq_execute_head.resize(6) * lit(3, width: 6)).resize(6))[2..0], mux(will_fire_load_wakeup_0_will_fire, mem_ldq_wakeup_e_out_bits_uop_stq_idx, lit(0, width: 3)))
    io_dmem_req_bits_0_bits_uop_stq_idx <= mux(_GEN_219, exe_tlb_uop_0_stq_idx, _io_dmem_req_bits_0_bits_uop_stq_idx_483)
    _io_dmem_req_bits_0_bits_uop_rxq_idx_484 = mux(will_fire_sta_retry_0_will_fire, (_GEN_40 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_rxq_idx_485 = mux(will_fire_load_retry_0_will_fire, (_GEN_137 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_rxq_idx_484)
    _io_dmem_req_bits_0_bits_uop_rxq_idx_486 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_rxq_idx, _io_dmem_req_bits_0_bits_uop_rxq_idx_485)
    _io_dmem_req_bits_0_bits_uop_rxq_idx_487 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_137 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_rxq_idx_488 = mux(will_fire_store_commit_0_will_fire, (_GEN_40 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_rxq_idx_487)
    io_dmem_req_bits_0_bits_uop_rxq_idx <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_rxq_idx_486, _io_dmem_req_bits_0_bits_uop_rxq_idx_488)
    _io_dmem_req_bits_0_bits_uop_pdst_489 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_pdst, mux(will_fire_load_retry_0_will_fire, _GEN_139, _exe_tlb_uop_T_4_pdst))
    _io_dmem_req_bits_0_bits_uop_pdst_490 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_138 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_pdst_491 = mux(will_fire_store_commit_0_will_fire, (_GEN_41 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_pdst_490)
    io_dmem_req_bits_0_bits_uop_pdst <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_pdst_489, _io_dmem_req_bits_0_bits_uop_pdst_491)
    _io_dmem_req_bits_0_bits_uop_prs1_492 = mux(will_fire_sta_retry_0_will_fire, (_GEN_42 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_prs1_493 = mux(will_fire_load_retry_0_will_fire, (_GEN_140 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_prs1_492)
    _io_dmem_req_bits_0_bits_uop_prs1_494 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_140 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_prs1_495 = mux(will_fire_store_commit_0_will_fire, (_GEN_42 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_prs1_494)
    io_dmem_req_bits_0_bits_uop_prs1 <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_prs1, _io_dmem_req_bits_0_bits_uop_prs1_493), _io_dmem_req_bits_0_bits_uop_prs1_495)
    _io_dmem_req_bits_0_bits_uop_prs2_496 = mux(will_fire_sta_retry_0_will_fire, (_GEN_43 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_prs2_497 = mux(will_fire_load_retry_0_will_fire, (_GEN_141 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_prs2_496)
    _io_dmem_req_bits_0_bits_uop_prs2_498 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_141 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_prs2_499 = mux(will_fire_store_commit_0_will_fire, (_GEN_43 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_prs2_498)
    io_dmem_req_bits_0_bits_uop_prs2 <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_prs2, _io_dmem_req_bits_0_bits_uop_prs2_497), _io_dmem_req_bits_0_bits_uop_prs2_499)
    _io_dmem_req_bits_0_bits_uop_prs3_500 = mux(will_fire_sta_retry_0_will_fire, (_GEN_44 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_prs3_501 = mux(will_fire_load_retry_0_will_fire, (_GEN_142 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_prs3_500)
    _io_dmem_req_bits_0_bits_uop_prs3_502 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_142 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_prs3_503 = mux(will_fire_store_commit_0_will_fire, (_GEN_44 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_prs3_502)
    io_dmem_req_bits_0_bits_uop_prs3 <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_prs3, _io_dmem_req_bits_0_bits_uop_prs3_501), _io_dmem_req_bits_0_bits_uop_prs3_503)
    _io_dmem_req_bits_0_bits_uop_ppred_504 = mux((will_fire_load_retry_0_will_fire | (~will_fire_sta_retry_0_will_fire)), lit(0, width: 4), (_GEN_45 >> (stq_retry_idx.resize(6) * lit(4, width: 6)).resize(6))[3..0])
    _io_dmem_req_bits_0_bits_uop_ppred_505 = mux(will_fire_store_commit_0_will_fire, (_GEN_45 >> (stq_execute_head.resize(6) * lit(4, width: 6)).resize(6))[3..0], lit(0, width: 4))
    io_dmem_req_bits_0_bits_uop_ppred <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ppred, _io_dmem_req_bits_0_bits_uop_ppred_504), _io_dmem_req_bits_0_bits_uop_ppred_505)
    _io_dmem_req_bits_0_bits_uop_prs1_busy_506 = mux(will_fire_load_retry_0_will_fire, (_GEN_143 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_46 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_prs1_busy_507 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_prs1_busy, _io_dmem_req_bits_0_bits_uop_prs1_busy_506)
    _io_dmem_req_bits_0_bits_uop_prs1_busy_508 = mux(will_fire_store_commit_0_will_fire, (_GEN_46 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_143 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_prs1_busy <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_prs1_busy_507, _io_dmem_req_bits_0_bits_uop_prs1_busy_508)
    _io_dmem_req_bits_0_bits_uop_prs2_busy_509 = mux(will_fire_load_retry_0_will_fire, (_GEN_144 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_47 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_prs2_busy_510 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_prs2_busy, _io_dmem_req_bits_0_bits_uop_prs2_busy_509)
    _io_dmem_req_bits_0_bits_uop_prs2_busy_511 = mux(will_fire_store_commit_0_will_fire, (_GEN_47 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_144 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_prs2_busy <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_prs2_busy_510, _io_dmem_req_bits_0_bits_uop_prs2_busy_511)
    _io_dmem_req_bits_0_bits_uop_prs3_busy_512 = mux(will_fire_load_retry_0_will_fire, (_GEN_145 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_48 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_prs3_busy_513 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_prs3_busy, _io_dmem_req_bits_0_bits_uop_prs3_busy_512)
    _io_dmem_req_bits_0_bits_uop_prs3_busy_514 = mux(will_fire_store_commit_0_will_fire, (_GEN_48 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_145 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_prs3_busy <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_prs3_busy_513, _io_dmem_req_bits_0_bits_uop_prs3_busy_514)
    _io_dmem_req_bits_0_bits_uop_ppred_busy_515 = (((~will_fire_load_retry_0_will_fire) & will_fire_sta_retry_0_will_fire) & (_GEN_49 >> stq_retry_idx)[0])
    _io_dmem_req_bits_0_bits_uop_ppred_busy_516 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ppred_busy, _io_dmem_req_bits_0_bits_uop_ppred_busy_515)
    io_dmem_req_bits_0_bits_uop_ppred_busy <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ppred_busy_516, (will_fire_store_commit_0_will_fire & (_GEN_49 >> stq_execute_head)[0]))
    _io_dmem_req_bits_0_bits_uop_stale_pdst_517 = mux(will_fire_sta_retry_0_will_fire, (_GEN_50 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_stale_pdst_518 = mux(will_fire_load_retry_0_will_fire, (_GEN_146 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_stale_pdst_517)
    _io_dmem_req_bits_0_bits_uop_stale_pdst_519 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_stale_pdst, _io_dmem_req_bits_0_bits_uop_stale_pdst_518)
    _io_dmem_req_bits_0_bits_uop_stale_pdst_520 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_146 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_stale_pdst_521 = mux(will_fire_store_commit_0_will_fire, (_GEN_50 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_stale_pdst_520)
    io_dmem_req_bits_0_bits_uop_stale_pdst <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_stale_pdst_519, _io_dmem_req_bits_0_bits_uop_stale_pdst_521)
    _io_dmem_req_bits_0_bits_uop_exception_522 = mux(will_fire_load_retry_0_will_fire, (_GEN_147 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_51 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_exception_523 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_exception, _io_dmem_req_bits_0_bits_uop_exception_522)
    _io_dmem_req_bits_0_bits_uop_exception_524 = mux(will_fire_store_commit_0_will_fire, _GEN_52, (will_fire_load_wakeup_0_will_fire & (_GEN_147 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_exception <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_exception_523, _io_dmem_req_bits_0_bits_uop_exception_524)
    _io_dmem_req_bits_0_bits_uop_exc_cause_525 = mux(will_fire_sta_retry_0_will_fire, (_GEN_53 >> (stq_retry_idx.resize(10) * lit(64, width: 10)).resize(10))[63..0], lit(0, width: 64))
    _io_dmem_req_bits_0_bits_uop_exc_cause_526 = mux(will_fire_load_retry_0_will_fire, (_GEN_148 >> (ldq_retry_idx.resize(10) * lit(64, width: 10)).resize(10))[63..0], _io_dmem_req_bits_0_bits_uop_exc_cause_525)
    _io_dmem_req_bits_0_bits_uop_exc_cause_527 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_exc_cause, _io_dmem_req_bits_0_bits_uop_exc_cause_526)
    _io_dmem_req_bits_0_bits_uop_exc_cause_528 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_148 >> (ldq_wakeup_idx.resize(10) * lit(64, width: 10)).resize(10))[63..0], lit(0, width: 64))
    _io_dmem_req_bits_0_bits_uop_exc_cause_529 = mux(will_fire_store_commit_0_will_fire, (_GEN_53 >> (stq_execute_head.resize(10) * lit(64, width: 10)).resize(10))[63..0], _io_dmem_req_bits_0_bits_uop_exc_cause_528)
    io_dmem_req_bits_0_bits_uop_exc_cause <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_exc_cause_527, _io_dmem_req_bits_0_bits_uop_exc_cause_529)
    _io_dmem_req_bits_0_bits_uop_bypassable_530 = mux(will_fire_load_retry_0_will_fire, (_GEN_149 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_54 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_bypassable_531 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_bypassable, _io_dmem_req_bits_0_bits_uop_bypassable_530)
    _io_dmem_req_bits_0_bits_uop_bypassable_532 = mux(will_fire_store_commit_0_will_fire, (_GEN_54 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_149 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_bypassable <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_bypassable_531, _io_dmem_req_bits_0_bits_uop_bypassable_532)
    _io_dmem_req_bits_0_bits_uop_mem_cmd_533 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_150 >> (ldq_wakeup_idx.resize(7) * lit(5, width: 7)).resize(7))[4..0], lit(0, width: 5))
    _io_dmem_req_bits_0_bits_uop_mem_cmd_534 = mux(will_fire_store_commit_0_will_fire, (_GEN_55 >> (stq_execute_head.resize(7) * lit(5, width: 7)).resize(7))[4..0], _io_dmem_req_bits_0_bits_uop_mem_cmd_533)
    io_dmem_req_bits_0_bits_uop_mem_cmd <= mux(_GEN_219, exe_tlb_uop_0_mem_cmd, _io_dmem_req_bits_0_bits_uop_mem_cmd_534)
    _io_dmem_req_bits_0_bits_uop_mem_size_535 = mux(will_fire_load_wakeup_0_will_fire, mem_ldq_wakeup_e_out_bits_uop_mem_size, (will_fire_hella_incoming_0_will_fire | will_fire_hella_wakeup_0_will_fire).replicate(2))
    _io_dmem_req_bits_0_bits_uop_mem_size_536 = mux(will_fire_store_commit_0_will_fire, dmem_req_0_bits_data_size, _io_dmem_req_bits_0_bits_uop_mem_size_535)
    io_dmem_req_bits_0_bits_uop_mem_size <= mux(_GEN_219, exe_tlb_uop_0_mem_size, _io_dmem_req_bits_0_bits_uop_mem_size_536)
    _io_dmem_req_bits_0_bits_uop_mem_signed_537 = mux(will_fire_load_retry_0_will_fire, (_GEN_151 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_57 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_mem_signed_538 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_mem_signed, _io_dmem_req_bits_0_bits_uop_mem_signed_537)
    _io_dmem_req_bits_0_bits_uop_mem_signed_539 = mux(will_fire_store_commit_0_will_fire, (_GEN_57 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_151 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_mem_signed <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_mem_signed_538, _io_dmem_req_bits_0_bits_uop_mem_signed_539)
    _io_dmem_req_bits_0_bits_uop_is_fence_540 = mux(will_fire_store_commit_0_will_fire, _GEN_59, (will_fire_load_wakeup_0_will_fire & (_GEN_152 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_fence <= mux(_GEN_219, exe_tlb_uop_0_is_fence, _io_dmem_req_bits_0_bits_uop_is_fence_540)
    _io_dmem_req_bits_0_bits_uop_is_fencei_541 = mux(will_fire_load_retry_0_will_fire, (_GEN_153 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_60 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_fencei_542 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_fencei, _io_dmem_req_bits_0_bits_uop_is_fencei_541)
    _io_dmem_req_bits_0_bits_uop_is_fencei_543 = mux(will_fire_store_commit_0_will_fire, (_GEN_60 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_153 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_fencei <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_fencei_542, _io_dmem_req_bits_0_bits_uop_is_fencei_543)
    _io_dmem_req_bits_0_bits_uop_is_amo_544 = mux(will_fire_load_retry_0_will_fire, (_GEN_154 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & mem_stq_retry_e_out_bits_uop_is_amo))
    _io_dmem_req_bits_0_bits_uop_is_amo_545 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_amo, _io_dmem_req_bits_0_bits_uop_is_amo_544)
    _io_dmem_req_bits_0_bits_uop_is_amo_546 = mux(will_fire_store_commit_0_will_fire, _GEN_62, (will_fire_load_wakeup_0_will_fire & (_GEN_154 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_amo <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_amo_545, _io_dmem_req_bits_0_bits_uop_is_amo_546)
    _io_dmem_req_bits_0_bits_uop_uses_ldq_547 = mux(will_fire_store_commit_0_will_fire, (_GEN_63 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_155 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_uses_ldq <= mux(_GEN_219, exe_tlb_uop_0_uses_ldq, _io_dmem_req_bits_0_bits_uop_uses_ldq_547)
    _io_dmem_req_bits_0_bits_uop_uses_stq_548 = mux(will_fire_store_commit_0_will_fire, (_GEN_64 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_156 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_uses_stq <= mux(_GEN_219, exe_tlb_uop_0_uses_stq, _io_dmem_req_bits_0_bits_uop_uses_stq_548)
    _io_dmem_req_bits_0_bits_uop_is_sys_pc2epc_549 = mux(will_fire_load_retry_0_will_fire, (_GEN_157 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_65 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_sys_pc2epc_550 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_sys_pc2epc, _io_dmem_req_bits_0_bits_uop_is_sys_pc2epc_549)
    _io_dmem_req_bits_0_bits_uop_is_sys_pc2epc_551 = mux(will_fire_store_commit_0_will_fire, (_GEN_65 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_157 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_sys_pc2epc <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_sys_pc2epc_550, _io_dmem_req_bits_0_bits_uop_is_sys_pc2epc_551)
    _io_dmem_req_bits_0_bits_uop_is_unique_552 = mux(will_fire_load_retry_0_will_fire, (_GEN_158 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_66 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_is_unique_553 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_is_unique, _io_dmem_req_bits_0_bits_uop_is_unique_552)
    _io_dmem_req_bits_0_bits_uop_is_unique_554 = mux(will_fire_store_commit_0_will_fire, (_GEN_66 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_158 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_is_unique <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_is_unique_553, _io_dmem_req_bits_0_bits_uop_is_unique_554)
    _io_dmem_req_bits_0_bits_uop_flush_on_commit_555 = mux(will_fire_load_retry_0_will_fire, (_GEN_159 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_67 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_flush_on_commit_556 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_flush_on_commit, _io_dmem_req_bits_0_bits_uop_flush_on_commit_555)
    _io_dmem_req_bits_0_bits_uop_flush_on_commit_557 = mux(will_fire_store_commit_0_will_fire, (_GEN_67 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_159 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_flush_on_commit <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_flush_on_commit_556, _io_dmem_req_bits_0_bits_uop_flush_on_commit_557)
    _io_dmem_req_bits_0_bits_uop_ldst_is_rs1_558 = mux(will_fire_load_retry_0_will_fire, (_GEN_160 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_68 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_ldst_is_rs1_559 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ldst_is_rs1, _io_dmem_req_bits_0_bits_uop_ldst_is_rs1_558)
    _io_dmem_req_bits_0_bits_uop_ldst_is_rs1_560 = mux(will_fire_store_commit_0_will_fire, (_GEN_68 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_160 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_ldst_is_rs1 <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ldst_is_rs1_559, _io_dmem_req_bits_0_bits_uop_ldst_is_rs1_560)
    _io_dmem_req_bits_0_bits_uop_ldst_561 = mux(will_fire_sta_retry_0_will_fire, (_GEN_69 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_ldst_562 = mux(will_fire_load_retry_0_will_fire, (_GEN_161 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_ldst_561)
    _io_dmem_req_bits_0_bits_uop_ldst_563 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_161 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_ldst_564 = mux(will_fire_store_commit_0_will_fire, (_GEN_69 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_ldst_563)
    io_dmem_req_bits_0_bits_uop_ldst <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ldst, _io_dmem_req_bits_0_bits_uop_ldst_562), _io_dmem_req_bits_0_bits_uop_ldst_564)
    _io_dmem_req_bits_0_bits_uop_lrs1_565 = mux(will_fire_sta_retry_0_will_fire, (_GEN_70 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_lrs1_566 = mux(will_fire_load_retry_0_will_fire, (_GEN_162 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_lrs1_565)
    _io_dmem_req_bits_0_bits_uop_lrs1_567 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_162 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_lrs1_568 = mux(will_fire_store_commit_0_will_fire, (_GEN_70 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_lrs1_567)
    io_dmem_req_bits_0_bits_uop_lrs1 <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_lrs1, _io_dmem_req_bits_0_bits_uop_lrs1_566), _io_dmem_req_bits_0_bits_uop_lrs1_568)
    _io_dmem_req_bits_0_bits_uop_lrs2_569 = mux(will_fire_sta_retry_0_will_fire, (_GEN_71 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_lrs2_570 = mux(will_fire_load_retry_0_will_fire, (_GEN_163 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_lrs2_569)
    _io_dmem_req_bits_0_bits_uop_lrs2_571 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_163 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_lrs2_572 = mux(will_fire_store_commit_0_will_fire, (_GEN_71 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_lrs2_571)
    io_dmem_req_bits_0_bits_uop_lrs2 <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_lrs2, _io_dmem_req_bits_0_bits_uop_lrs2_570), _io_dmem_req_bits_0_bits_uop_lrs2_572)
    _io_dmem_req_bits_0_bits_uop_lrs3_573 = mux(will_fire_sta_retry_0_will_fire, (_GEN_72 >> (stq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_lrs3_574 = mux(will_fire_load_retry_0_will_fire, (_GEN_164 >> (ldq_retry_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_lrs3_573)
    _io_dmem_req_bits_0_bits_uop_lrs3_575 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_164 >> (ldq_wakeup_idx.resize(7) * lit(6, width: 7)).resize(7))[5..0], lit(0, width: 6))
    _io_dmem_req_bits_0_bits_uop_lrs3_576 = mux(will_fire_store_commit_0_will_fire, (_GEN_72 >> (stq_execute_head.resize(7) * lit(6, width: 7)).resize(7))[5..0], _io_dmem_req_bits_0_bits_uop_lrs3_575)
    io_dmem_req_bits_0_bits_uop_lrs3 <= mux(_GEN_219, mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_lrs3, _io_dmem_req_bits_0_bits_uop_lrs3_574), _io_dmem_req_bits_0_bits_uop_lrs3_576)
    _io_dmem_req_bits_0_bits_uop_ldst_val_577 = mux(will_fire_load_retry_0_will_fire, (_GEN_165 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_73 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_ldst_val_578 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_ldst_val, _io_dmem_req_bits_0_bits_uop_ldst_val_577)
    _io_dmem_req_bits_0_bits_uop_ldst_val_579 = mux(will_fire_store_commit_0_will_fire, (_GEN_73 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_165 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_ldst_val <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_ldst_val_578, _io_dmem_req_bits_0_bits_uop_ldst_val_579)
    _io_dmem_req_bits_0_bits_uop_dst_rtype_580 = mux(will_fire_sta_retry_0_will_fire, (_GEN_74 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(2, width: 2))
    _io_dmem_req_bits_0_bits_uop_dst_rtype_581 = mux(will_fire_load_retry_0_will_fire, (_GEN_166 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_dst_rtype_580)
    _io_dmem_req_bits_0_bits_uop_dst_rtype_582 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_dst_rtype, _io_dmem_req_bits_0_bits_uop_dst_rtype_581)
    _io_dmem_req_bits_0_bits_uop_dst_rtype_583 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_166 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(2, width: 2))
    _io_dmem_req_bits_0_bits_uop_dst_rtype_584 = mux(will_fire_store_commit_0_will_fire, (_GEN_74 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_dst_rtype_583)
    io_dmem_req_bits_0_bits_uop_dst_rtype <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_dst_rtype_582, _io_dmem_req_bits_0_bits_uop_dst_rtype_584)
    _io_dmem_req_bits_0_bits_uop_lrs1_rtype_585 = mux(will_fire_sta_retry_0_will_fire, (_GEN_75 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_lrs1_rtype_586 = mux(will_fire_load_retry_0_will_fire, (_GEN_167 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_lrs1_rtype_585)
    _io_dmem_req_bits_0_bits_uop_lrs1_rtype_587 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_lrs1_rtype, _io_dmem_req_bits_0_bits_uop_lrs1_rtype_586)
    _io_dmem_req_bits_0_bits_uop_lrs1_rtype_588 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_167 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_lrs1_rtype_589 = mux(will_fire_store_commit_0_will_fire, (_GEN_75 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_lrs1_rtype_588)
    io_dmem_req_bits_0_bits_uop_lrs1_rtype <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_lrs1_rtype_587, _io_dmem_req_bits_0_bits_uop_lrs1_rtype_589)
    _io_dmem_req_bits_0_bits_uop_lrs2_rtype_590 = mux(will_fire_sta_retry_0_will_fire, (_GEN_76 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_lrs2_rtype_591 = mux(will_fire_load_retry_0_will_fire, (_GEN_168 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_lrs2_rtype_590)
    _io_dmem_req_bits_0_bits_uop_lrs2_rtype_592 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_lrs2_rtype, _io_dmem_req_bits_0_bits_uop_lrs2_rtype_591)
    _io_dmem_req_bits_0_bits_uop_lrs2_rtype_593 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_168 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_lrs2_rtype_594 = mux(will_fire_store_commit_0_will_fire, (_GEN_76 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_lrs2_rtype_593)
    io_dmem_req_bits_0_bits_uop_lrs2_rtype <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_lrs2_rtype_592, _io_dmem_req_bits_0_bits_uop_lrs2_rtype_594)
    _io_dmem_req_bits_0_bits_uop_frs3_en_595 = mux(will_fire_load_retry_0_will_fire, (_GEN_169 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_77 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_frs3_en_596 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_frs3_en, _io_dmem_req_bits_0_bits_uop_frs3_en_595)
    _io_dmem_req_bits_0_bits_uop_frs3_en_597 = mux(will_fire_store_commit_0_will_fire, (_GEN_77 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_169 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_frs3_en <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_frs3_en_596, _io_dmem_req_bits_0_bits_uop_frs3_en_597)
    _io_dmem_req_bits_0_bits_uop_fp_val_598 = mux(will_fire_load_retry_0_will_fire, (_GEN_170 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_78 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_fp_val_599 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_fp_val, _io_dmem_req_bits_0_bits_uop_fp_val_598)
    _io_dmem_req_bits_0_bits_uop_fp_val_600 = mux(will_fire_store_commit_0_will_fire, (_GEN_78 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_170 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_fp_val <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_fp_val_599, _io_dmem_req_bits_0_bits_uop_fp_val_600)
    _io_dmem_req_bits_0_bits_uop_fp_single_601 = mux(will_fire_load_retry_0_will_fire, (_GEN_171 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_79 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_fp_single_602 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_fp_single, _io_dmem_req_bits_0_bits_uop_fp_single_601)
    _io_dmem_req_bits_0_bits_uop_fp_single_603 = mux(will_fire_store_commit_0_will_fire, (_GEN_79 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_171 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_fp_single <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_fp_single_602, _io_dmem_req_bits_0_bits_uop_fp_single_603)
    _io_dmem_req_bits_0_bits_uop_xcpt_pf_if_604 = mux(will_fire_load_retry_0_will_fire, (_GEN_172 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_80 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_xcpt_pf_if_605 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_xcpt_pf_if, _io_dmem_req_bits_0_bits_uop_xcpt_pf_if_604)
    _io_dmem_req_bits_0_bits_uop_xcpt_pf_if_606 = mux(will_fire_store_commit_0_will_fire, (_GEN_80 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_172 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_xcpt_pf_if <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_xcpt_pf_if_605, _io_dmem_req_bits_0_bits_uop_xcpt_pf_if_606)
    _io_dmem_req_bits_0_bits_uop_xcpt_ae_if_607 = mux(will_fire_load_retry_0_will_fire, (_GEN_173 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_81 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_xcpt_ae_if_608 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_xcpt_ae_if, _io_dmem_req_bits_0_bits_uop_xcpt_ae_if_607)
    _io_dmem_req_bits_0_bits_uop_xcpt_ae_if_609 = mux(will_fire_store_commit_0_will_fire, (_GEN_81 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_173 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_xcpt_ae_if <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_xcpt_ae_if_608, _io_dmem_req_bits_0_bits_uop_xcpt_ae_if_609)
    _io_dmem_req_bits_0_bits_uop_xcpt_ma_if_610 = mux(will_fire_load_retry_0_will_fire, (_GEN_174 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_82 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_xcpt_ma_if_611 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_xcpt_ma_if, _io_dmem_req_bits_0_bits_uop_xcpt_ma_if_610)
    _io_dmem_req_bits_0_bits_uop_xcpt_ma_if_612 = mux(will_fire_store_commit_0_will_fire, (_GEN_82 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_174 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_xcpt_ma_if <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_xcpt_ma_if_611, _io_dmem_req_bits_0_bits_uop_xcpt_ma_if_612)
    _io_dmem_req_bits_0_bits_uop_bp_debug_if_613 = mux(will_fire_load_retry_0_will_fire, (_GEN_175 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_83 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_bp_debug_if_614 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_bp_debug_if, _io_dmem_req_bits_0_bits_uop_bp_debug_if_613)
    _io_dmem_req_bits_0_bits_uop_bp_debug_if_615 = mux(will_fire_store_commit_0_will_fire, (_GEN_83 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_175 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_bp_debug_if <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_bp_debug_if_614, _io_dmem_req_bits_0_bits_uop_bp_debug_if_615)
    _io_dmem_req_bits_0_bits_uop_bp_xcpt_if_616 = mux(will_fire_load_retry_0_will_fire, (_GEN_176 >> ldq_retry_idx)[0], (will_fire_sta_retry_0_will_fire & (_GEN_84 >> stq_retry_idx)[0]))
    _io_dmem_req_bits_0_bits_uop_bp_xcpt_if_617 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_bp_xcpt_if, _io_dmem_req_bits_0_bits_uop_bp_xcpt_if_616)
    _io_dmem_req_bits_0_bits_uop_bp_xcpt_if_618 = mux(will_fire_store_commit_0_will_fire, (_GEN_84 >> stq_execute_head)[0], (will_fire_load_wakeup_0_will_fire & (_GEN_176 >> ldq_wakeup_idx)[0]))
    io_dmem_req_bits_0_bits_uop_bp_xcpt_if <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_bp_xcpt_if_617, _io_dmem_req_bits_0_bits_uop_bp_xcpt_if_618)
    _io_dmem_req_bits_0_bits_uop_debug_fsrc_619 = mux(will_fire_sta_retry_0_will_fire, (_GEN_85 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_debug_fsrc_620 = mux(will_fire_load_retry_0_will_fire, (_GEN_177 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_debug_fsrc_619)
    _io_dmem_req_bits_0_bits_uop_debug_fsrc_621 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_debug_fsrc, _io_dmem_req_bits_0_bits_uop_debug_fsrc_620)
    _io_dmem_req_bits_0_bits_uop_debug_fsrc_622 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_177 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_debug_fsrc_623 = mux(will_fire_store_commit_0_will_fire, (_GEN_85 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_debug_fsrc_622)
    io_dmem_req_bits_0_bits_uop_debug_fsrc <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_debug_fsrc_621, _io_dmem_req_bits_0_bits_uop_debug_fsrc_623)
    _io_dmem_req_bits_0_bits_uop_debug_tsrc_624 = mux(will_fire_sta_retry_0_will_fire, (_GEN_86 >> (stq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_debug_tsrc_625 = mux(will_fire_load_retry_0_will_fire, (_GEN_178 >> (ldq_retry_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_debug_tsrc_624)
    _io_dmem_req_bits_0_bits_uop_debug_tsrc_626 = mux(_exe_tlb_uop_T_2, io_core_exe_0_req_bits_uop_debug_tsrc, _io_dmem_req_bits_0_bits_uop_debug_tsrc_625)
    _io_dmem_req_bits_0_bits_uop_debug_tsrc_627 = mux(will_fire_load_wakeup_0_will_fire, (_GEN_178 >> (ldq_wakeup_idx.resize(5) * lit(2, width: 5)).resize(5))[1..0], lit(0, width: 2))
    _io_dmem_req_bits_0_bits_uop_debug_tsrc_628 = mux(will_fire_store_commit_0_will_fire, (_GEN_86 >> (stq_execute_head.resize(5) * lit(2, width: 5)).resize(5))[1..0], _io_dmem_req_bits_0_bits_uop_debug_tsrc_627)
    io_dmem_req_bits_0_bits_uop_debug_tsrc <= mux(_GEN_219, _io_dmem_req_bits_0_bits_uop_debug_tsrc_626, _io_dmem_req_bits_0_bits_uop_debug_tsrc_628)
    io_dmem_req_bits_0_bits_addr <= dmem_req_0_bits_addr
    _io_dmem_req_bits_0_bits_data_629 = ((will_fire_load_wakeup_0_will_fire | will_fire_hella_incoming_0_will_fire) | (~will_fire_hella_wakeup_0_will_fire))
    _io_dmem_req_bits_0_bits_data_630 = mux(will_fire_store_commit_0_will_fire, (_GEN_218 >> (dmem_req_0_bits_data_size.resize(9) * lit(64, width: 9)).resize(9))[63..0], mux(_io_dmem_req_bits_0_bits_data_629, lit(0, width: 64), hella_data_data))
    io_dmem_req_bits_0_bits_data <= mux(_GEN_219, lit(0, width: 64), _io_dmem_req_bits_0_bits_data_630)
    io_dmem_req_bits_0_bits_is_hella <= ((~((_GEN_219 | will_fire_store_commit_0_will_fire) | will_fire_load_wakeup_0_will_fire)) & (will_fire_hella_incoming_0_will_fire | will_fire_hella_wakeup_0_will_fire))
    _io_dmem_s1_kill_0_631 = mux(_GEN_370, io_dmem_s1_kill_0_REG_29, mux(_GEN_371, io_dmem_s1_kill_0_REG_30, mux(_GEN_372, io_dmem_s1_kill_0_REG_31, _GEN_366)))
    io_dmem_s1_kill_0 <= mux(_GEN_368, _io_dmem_s1_kill_0_631, _GEN_366)
    io_dmem_brupdate_b1_resolve_mask <= io_core_brupdate_b1_resolve_mask
    io_dmem_brupdate_b1_mispredict_mask <= io_core_brupdate_b1_mispredict_mask
    io_dmem_exception <= io_core_exception
    io_dmem_release_ready <= will_fire_release_0_will_fire
    io_dmem_force_order <= ((_GEN_427 & _GEN_428) | io_core_fence_dmem)
    io_hellacache_req_ready <= io_hellacache_req_ready_0
    io_hellacache_s2_nack <= ((~_GEN_430) & _GEN_429)
    io_hellacache_resp_valid <= (((~((_GEN_430 | _GEN_429) | _GEN_431)) & _GEN_374) & _GEN_432)
    io_hellacache_resp_bits_data <= io_dmem_resp_0_bits_data
    io_hellacache_s2_xcpt_ae_ld <= (((~((io_hellacache_req_ready_0 | _GEN_2) | _GEN_429)) & _GEN_431) & hella_xcpt_ae_ld)
    dtlb_io_req_0_valid <= (~_will_fire_store_commit_0_T_2)
    _dtlb_io_req_0_bits_size_632 = (((_exe_cmd_T | will_fire_sta_incoming_0_will_fire) | will_fire_sfence_0_will_fire) | will_fire_load_retry_0_will_fire)
    dtlb_io_req_0_bits_size <= mux((_dtlb_io_req_0_bits_size_632 | will_fire_sta_retry_0_will_fire), exe_tlb_uop_0_mem_size, will_fire_hella_incoming_0_will_fire.replicate(2))
    dtlb_io_req_0_bits_cmd <= mux((_dtlb_io_req_0_bits_size_632 | will_fire_sta_retry_0_will_fire), exe_tlb_uop_0_mem_cmd, lit(0, width: 5))
    dtlb_io_sfence_valid <= (will_fire_sfence_0_will_fire & io_core_exe_0_req_bits_sfence_valid)
    dtlb_io_sfence_bits_rs1 <= (will_fire_sfence_0_will_fire & io_core_exe_0_req_bits_sfence_bits_rs1)
    dtlb_io_sfence_bits_rs2 <= (will_fire_sfence_0_will_fire & io_core_exe_0_req_bits_sfence_bits_rs2)
    dtlb_io_sfence_bits_addr <= mux(will_fire_sfence_0_will_fire, io_core_exe_0_req_bits_sfence_bits_addr, lit(0, width: 39))
    dtlb_io_kill <= (will_fire_hella_incoming_0_will_fire & io_hellacache_s1_kill)
    forwarding_age_logic_0_io_addr_matches <= cat(
      ldst_addr_matches_0_7, ldst_addr_matches_0_6, ldst_addr_matches_0_5, ldst_addr_matches_0_4,
      ldst_addr_matches_0_3, ldst_addr_matches_0_2, ldst_addr_matches_0_1, ldst_addr_matches_0_0
    )
    _forwarding_age_logic_0_io_youngest_st_idx_633 = mux(_lcam_stq_idx_T, mem_stq_incoming_e_0_bits_uop_stq_idx, mux(fired_sta_retry_REG, mem_stq_retry_e_bits_uop_stq_idx, lit(0, width: 3)))
    _forwarding_age_logic_0_io_youngest_st_idx_634 = mux(fired_load_retry_REG, mem_ldq_retry_e_bits_uop_stq_idx, mux(fired_load_wakeup_REG, mem_ldq_wakeup_e_bits_uop_stq_idx, lit(0, width: 3)))
    _forwarding_age_logic_0_io_youngest_st_idx_635 = mux(fired_load_incoming_REG, mem_ldq_incoming_e_0_bits_uop_stq_idx, _forwarding_age_logic_0_io_youngest_st_idx_634)
    forwarding_age_logic_0_io_youngest_st_idx <= mux(do_st_search_0, _forwarding_age_logic_0_io_youngest_st_idx_633, mux(do_ld_search_0, _forwarding_age_logic_0_io_youngest_st_idx_635, lit(0, width: 3)))
  end
end
