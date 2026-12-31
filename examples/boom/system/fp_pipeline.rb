# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FpPipeline.sv:64 (fixed configuration)
class FpPipeline < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FpPipeline"
  end

  input :clock
  input :reset
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_flush_pipeline
  input :io_fcsr_rm, width: 3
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
  input :io_ll_wports_0_valid
  input :io_ll_wports_0_bits_uop_uopc, width: 7
  input :io_ll_wports_0_bits_uop_br_mask, width: 8
  input :io_ll_wports_0_bits_uop_rob_idx, width: 5
  input :io_ll_wports_0_bits_uop_stq_idx, width: 3
  input :io_ll_wports_0_bits_uop_pdst, width: 6
  input :io_ll_wports_0_bits_uop_mem_size, width: 2
  input :io_ll_wports_0_bits_uop_is_amo
  input :io_ll_wports_0_bits_uop_uses_stq
  input :io_ll_wports_0_bits_uop_dst_rtype, width: 2
  input :io_ll_wports_0_bits_uop_fp_val
  input :io_ll_wports_0_bits_data, width: 65
  output :io_from_int_ready
  input :io_from_int_valid
  input :io_from_int_bits_uop_uopc, width: 7
  input :io_from_int_bits_uop_br_mask, width: 8
  input :io_from_int_bits_uop_rob_idx, width: 5
  input :io_from_int_bits_uop_stq_idx, width: 3
  input :io_from_int_bits_uop_pdst, width: 6
  input :io_from_int_bits_uop_is_amo
  input :io_from_int_bits_uop_uses_stq
  input :io_from_int_bits_uop_dst_rtype, width: 2
  input :io_from_int_bits_uop_fp_val
  input :io_from_int_bits_data, width: 65
  input :io_from_int_bits_predicated
  input :io_from_int_bits_fflags_valid
  input :io_from_int_bits_fflags_bits_uop_rob_idx, width: 5
  input :io_from_int_bits_fflags_bits_flags, width: 5
  input :io_to_sdq_ready
  output :io_to_sdq_valid
  output :io_to_sdq_bits_uop_br_mask, width: 8
  output :io_to_sdq_bits_uop_rob_idx, width: 5
  output :io_to_sdq_bits_uop_stq_idx, width: 3
  output :io_to_sdq_bits_data, width: 64
  input :io_to_int_ready
  output :io_to_int_valid
  output :io_to_int_bits_uop_rob_idx, width: 5
  output :io_to_int_bits_uop_pdst, width: 6
  output :io_to_int_bits_uop_is_amo
  output :io_to_int_bits_uop_uses_stq
  output :io_to_int_bits_uop_dst_rtype, width: 2
  output :io_to_int_bits_data, width: 64
  output :io_to_int_bits_predicated
  output :io_wakeups_0_valid
  output :io_wakeups_0_bits_uop_rob_idx, width: 5
  output :io_wakeups_0_bits_uop_pdst, width: 6
  output :io_wakeups_0_bits_uop_dst_rtype, width: 2
  output :io_wakeups_0_bits_uop_fp_val
  output :io_wakeups_0_bits_predicated
  output :io_wakeups_0_bits_fflags_valid
  output :io_wakeups_0_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_wakeups_0_bits_fflags_bits_flags, width: 5
  output :io_wakeups_1_valid
  output :io_wakeups_1_bits_uop_rob_idx, width: 5
  output :io_wakeups_1_bits_uop_pdst, width: 6
  output :io_wakeups_1_bits_uop_dst_rtype, width: 2
  output :io_wakeups_1_bits_uop_fp_val
  output :io_wakeups_1_bits_fflags_valid
  output :io_wakeups_1_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_wakeups_1_bits_fflags_bits_flags, width: 5

  wire :fpu_exe_unit_io_ll_iresp_ready
  wire :_ll_wbarb_io_in_0_ready
  wire :_ll_wbarb_io_out_valid
  wire :_ll_wbarb_io_out_bits_uop_pdst, width: 6
  wire :_ll_wbarb_io_out_bits_uop_dst_rtype, width: 2
  wire :_ll_wbarb_io_out_bits_data, width: 65
  wire :_fregister_read_io_rf_read_ports_0_addr, width: 6
  wire :_fregister_read_io_rf_read_ports_1_addr, width: 6
  wire :_fregister_read_io_rf_read_ports_2_addr, width: 6
  wire :_fregister_read_io_exe_reqs_0_valid
  wire :_fregister_read_io_exe_reqs_0_bits_uop_uopc, width: 7
  wire :_fregister_read_io_exe_reqs_0_bits_uop_inst, width: 32
  wire :_fregister_read_io_exe_reqs_0_bits_uop_debug_inst, width: 32
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_rvc
  wire :_fregister_read_io_exe_reqs_0_bits_uop_debug_pc, width: 40
  wire :_fregister_read_io_exe_reqs_0_bits_uop_iq_type, width: 3
  wire :_fregister_read_io_exe_reqs_0_bits_uop_fu_code, width: 10
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_br_type, width: 4
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op1_sel, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op2_sel, width: 3
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_imm_sel, width: 3
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op_fcn, width: 5
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_fcn_dw
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_csr_cmd, width: 3
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_load
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_sta
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_std
  wire :_fregister_read_io_exe_reqs_0_bits_uop_iw_state, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_iw_p1_poisoned
  wire :_fregister_read_io_exe_reqs_0_bits_uop_iw_p2_poisoned
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_br
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_jalr
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_jal
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_sfb
  wire :_fregister_read_io_exe_reqs_0_bits_uop_br_mask, width: 8
  wire :_fregister_read_io_exe_reqs_0_bits_uop_br_tag, width: 3
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ftq_idx, width: 4
  wire :_fregister_read_io_exe_reqs_0_bits_uop_edge_inst
  wire :_fregister_read_io_exe_reqs_0_bits_uop_pc_lob, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_taken
  wire :_fregister_read_io_exe_reqs_0_bits_uop_imm_packed, width: 20
  wire :_fregister_read_io_exe_reqs_0_bits_uop_csr_addr, width: 12
  wire :_fregister_read_io_exe_reqs_0_bits_uop_rob_idx, width: 5
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ldq_idx, width: 3
  wire :_fregister_read_io_exe_reqs_0_bits_uop_stq_idx, width: 3
  wire :_fregister_read_io_exe_reqs_0_bits_uop_rxq_idx, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_pdst, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_prs1, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_prs2, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_prs3, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ppred, width: 4
  wire :_fregister_read_io_exe_reqs_0_bits_uop_prs1_busy
  wire :_fregister_read_io_exe_reqs_0_bits_uop_prs2_busy
  wire :_fregister_read_io_exe_reqs_0_bits_uop_prs3_busy
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ppred_busy
  wire :_fregister_read_io_exe_reqs_0_bits_uop_stale_pdst, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_exception
  wire :_fregister_read_io_exe_reqs_0_bits_uop_exc_cause, width: 64
  wire :_fregister_read_io_exe_reqs_0_bits_uop_bypassable
  wire :_fregister_read_io_exe_reqs_0_bits_uop_mem_cmd, width: 5
  wire :_fregister_read_io_exe_reqs_0_bits_uop_mem_size, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_mem_signed
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_fence
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_fencei
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_amo
  wire :_fregister_read_io_exe_reqs_0_bits_uop_uses_ldq
  wire :_fregister_read_io_exe_reqs_0_bits_uop_uses_stq
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_sys_pc2epc
  wire :_fregister_read_io_exe_reqs_0_bits_uop_is_unique
  wire :_fregister_read_io_exe_reqs_0_bits_uop_flush_on_commit
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ldst_is_rs1
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ldst, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_lrs1, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_lrs2, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_lrs3, width: 6
  wire :_fregister_read_io_exe_reqs_0_bits_uop_ldst_val
  wire :_fregister_read_io_exe_reqs_0_bits_uop_dst_rtype, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_lrs1_rtype, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_lrs2_rtype, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_frs3_en
  wire :_fregister_read_io_exe_reqs_0_bits_uop_fp_val
  wire :_fregister_read_io_exe_reqs_0_bits_uop_fp_single
  wire :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_pf_if
  wire :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_ae_if
  wire :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_ma_if
  wire :_fregister_read_io_exe_reqs_0_bits_uop_bp_debug_if
  wire :_fregister_read_io_exe_reqs_0_bits_uop_bp_xcpt_if
  wire :_fregister_read_io_exe_reqs_0_bits_uop_debug_fsrc, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_uop_debug_tsrc, width: 2
  wire :_fregister_read_io_exe_reqs_0_bits_rs1_data, width: 65
  wire :_fregister_read_io_exe_reqs_0_bits_rs2_data, width: 65
  wire :_fregister_read_io_exe_reqs_0_bits_rs3_data, width: 65
  wire :_fregfile_io_read_ports_0_data, width: 65
  wire :_fregfile_io_read_ports_1_data, width: 65
  wire :_fregfile_io_read_ports_2_data, width: 65
  wire :_fp_issue_unit_io_iss_valids_0
  wire :_fp_issue_unit_io_iss_uops_0_uopc, width: 7
  wire :_fp_issue_unit_io_iss_uops_0_inst, width: 32
  wire :_fp_issue_unit_io_iss_uops_0_debug_inst, width: 32
  wire :_fp_issue_unit_io_iss_uops_0_is_rvc
  wire :_fp_issue_unit_io_iss_uops_0_debug_pc, width: 40
  wire :_fp_issue_unit_io_iss_uops_0_iq_type, width: 3
  wire :_fp_issue_unit_io_iss_uops_0_fu_code, width: 10
  wire :_fp_issue_unit_io_iss_uops_0_iw_state, width: 2
  wire :_fp_issue_unit_io_iss_uops_0_is_br
  wire :_fp_issue_unit_io_iss_uops_0_is_jalr
  wire :_fp_issue_unit_io_iss_uops_0_is_jal
  wire :_fp_issue_unit_io_iss_uops_0_is_sfb
  wire :_fp_issue_unit_io_iss_uops_0_br_mask, width: 8
  wire :_fp_issue_unit_io_iss_uops_0_br_tag, width: 3
  wire :_fp_issue_unit_io_iss_uops_0_ftq_idx, width: 4
  wire :_fp_issue_unit_io_iss_uops_0_edge_inst
  wire :_fp_issue_unit_io_iss_uops_0_pc_lob, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_taken
  wire :_fp_issue_unit_io_iss_uops_0_imm_packed, width: 20
  wire :_fp_issue_unit_io_iss_uops_0_csr_addr, width: 12
  wire :_fp_issue_unit_io_iss_uops_0_rob_idx, width: 5
  wire :_fp_issue_unit_io_iss_uops_0_ldq_idx, width: 3
  wire :_fp_issue_unit_io_iss_uops_0_stq_idx, width: 3
  wire :_fp_issue_unit_io_iss_uops_0_rxq_idx, width: 2
  wire :_fp_issue_unit_io_iss_uops_0_pdst, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_prs1, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_prs2, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_prs3, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_ppred, width: 4
  wire :_fp_issue_unit_io_iss_uops_0_prs1_busy
  wire :_fp_issue_unit_io_iss_uops_0_prs2_busy
  wire :_fp_issue_unit_io_iss_uops_0_prs3_busy
  wire :_fp_issue_unit_io_iss_uops_0_ppred_busy
  wire :_fp_issue_unit_io_iss_uops_0_stale_pdst, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_exception
  wire :_fp_issue_unit_io_iss_uops_0_exc_cause, width: 64
  wire :_fp_issue_unit_io_iss_uops_0_bypassable
  wire :_fp_issue_unit_io_iss_uops_0_mem_cmd, width: 5
  wire :_fp_issue_unit_io_iss_uops_0_mem_size, width: 2
  wire :_fp_issue_unit_io_iss_uops_0_mem_signed
  wire :_fp_issue_unit_io_iss_uops_0_is_fence
  wire :_fp_issue_unit_io_iss_uops_0_is_fencei
  wire :_fp_issue_unit_io_iss_uops_0_is_amo
  wire :_fp_issue_unit_io_iss_uops_0_uses_ldq
  wire :_fp_issue_unit_io_iss_uops_0_uses_stq
  wire :_fp_issue_unit_io_iss_uops_0_is_sys_pc2epc
  wire :_fp_issue_unit_io_iss_uops_0_is_unique
  wire :_fp_issue_unit_io_iss_uops_0_flush_on_commit
  wire :_fp_issue_unit_io_iss_uops_0_ldst_is_rs1
  wire :_fp_issue_unit_io_iss_uops_0_ldst, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_lrs1, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_lrs2, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_lrs3, width: 6
  wire :_fp_issue_unit_io_iss_uops_0_ldst_val
  wire :_fp_issue_unit_io_iss_uops_0_dst_rtype, width: 2
  wire :_fp_issue_unit_io_iss_uops_0_lrs1_rtype, width: 2
  wire :_fp_issue_unit_io_iss_uops_0_lrs2_rtype, width: 2
  wire :_fp_issue_unit_io_iss_uops_0_frs3_en
  wire :_fp_issue_unit_io_iss_uops_0_fp_val
  wire :_fp_issue_unit_io_iss_uops_0_fp_single
  wire :_fp_issue_unit_io_iss_uops_0_xcpt_pf_if
  wire :_fp_issue_unit_io_iss_uops_0_xcpt_ae_if
  wire :_fp_issue_unit_io_iss_uops_0_xcpt_ma_if
  wire :_fp_issue_unit_io_iss_uops_0_bp_debug_if
  wire :_fp_issue_unit_io_iss_uops_0_bp_xcpt_if
  wire :_fp_issue_unit_io_iss_uops_0_debug_fsrc, width: 2
  wire :_fp_issue_unit_io_iss_uops_0_debug_tsrc, width: 2
  wire :_fpu_exe_unit_io_fu_types, width: 10
  wire :_fpu_exe_unit_io_fresp_valid
  wire :_fpu_exe_unit_io_fresp_bits_uop_pdst, width: 6
  wire :_fpu_exe_unit_io_fresp_bits_uop_is_amo
  wire :_fpu_exe_unit_io_fresp_bits_uop_uses_ldq
  wire :_fpu_exe_unit_io_fresp_bits_uop_uses_stq
  wire :_fpu_exe_unit_io_fresp_bits_uop_dst_rtype, width: 2
  wire :_fpu_exe_unit_io_fresp_bits_data, width: 65
  wire :_fpu_exe_unit_io_ll_iresp_valid
  wire :_fpu_exe_unit_io_ll_iresp_bits_uop_uopc, width: 7
  wire :_fpu_exe_unit_io_ll_iresp_bits_uop_rob_idx, width: 5
  wire :_fpu_exe_unit_io_ll_iresp_bits_data, width: 65
  wire :REG, width: 10
  wire :_ll_wbarb_io_in_0_bits_data_T_3, width: 64
  wire :ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn
  wire :ll_wbarb_io_in_0_bits_data_rawIn_normDist, width: 6
  wire :_ll_wbarb_io_in_0_bits_data_rawIn_subnormFract_T, width: 115
  wire :_ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_4, width: 12
  wire :_ll_wbarb_io_in_0_bits_data_rawIn_out_sig_T_2, width: 52
  wire :_ll_wbarb_io_in_0_bits_data_T_5, width: 3
  wire :_GEN
  wire :ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn_1
  wire :ll_wbarb_io_in_0_bits_data_rawIn_normDist_1, width: 5
  wire :_ll_wbarb_io_in_0_bits_data_rawIn_subnormFract_T_2, width: 54
  wire :_ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_9, width: 9
  wire :_ll_wbarb_io_in_0_bits_data_T_14, width: 3
  wire :fregfile_io_write_ports_0_REG_valid
  wire :fregfile_io_write_ports_0_REG_bits_addr, width: 6
  wire :fregfile_io_write_ports_0_REG_bits_data, width: 65
  wire :_io_to_sdq_valid_T
  wire :io_wakeups_1_valid_0
  wire :fp_issue_unit_io_fu_types_0, width: 10
  wire :fregfile_io_write_ports_1_valid
  wire :ll_wbarb_io_in_0_bits_data, width: 65
  wire :ll_wbarb_io_in_0_bits_predicated
  wire :ll_wbarb_io_in_0_bits_fflags_valid
  wire :ll_wbarb_io_in_0_bits_fflags_bits_uop_rob_idx, width: 5
  wire :ll_wbarb_io_in_0_bits_fflags_bits_flags, width: 5
  wire :ll_wbarb_io_out_ready

  instance :fpu_exe_unit, FpuExeUnit
  port :clock => [:fpu_exe_unit, :clock]
  port :reset => [:fpu_exe_unit, :reset]
  port [:fpu_exe_unit, :io_fu_types] => :_fpu_exe_unit_io_fu_types
  port :_fregister_read_io_exe_reqs_0_valid => [:fpu_exe_unit, :io_req_valid]
  port :_fregister_read_io_exe_reqs_0_bits_uop_uopc => [:fpu_exe_unit, :io_req_bits_uop_uopc]
  port :_fregister_read_io_exe_reqs_0_bits_uop_inst => [:fpu_exe_unit, :io_req_bits_uop_inst]
  port :_fregister_read_io_exe_reqs_0_bits_uop_debug_inst => [:fpu_exe_unit, :io_req_bits_uop_debug_inst]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_rvc => [:fpu_exe_unit, :io_req_bits_uop_is_rvc]
  port :_fregister_read_io_exe_reqs_0_bits_uop_debug_pc => [:fpu_exe_unit, :io_req_bits_uop_debug_pc]
  port :_fregister_read_io_exe_reqs_0_bits_uop_iq_type => [:fpu_exe_unit, :io_req_bits_uop_iq_type]
  port :_fregister_read_io_exe_reqs_0_bits_uop_fu_code => [:fpu_exe_unit, :io_req_bits_uop_fu_code]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_br_type => [:fpu_exe_unit, :io_req_bits_uop_ctrl_br_type]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op1_sel => [:fpu_exe_unit, :io_req_bits_uop_ctrl_op1_sel]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op2_sel => [:fpu_exe_unit, :io_req_bits_uop_ctrl_op2_sel]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_imm_sel => [:fpu_exe_unit, :io_req_bits_uop_ctrl_imm_sel]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op_fcn => [:fpu_exe_unit, :io_req_bits_uop_ctrl_op_fcn]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_fcn_dw => [:fpu_exe_unit, :io_req_bits_uop_ctrl_fcn_dw]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_csr_cmd => [:fpu_exe_unit, :io_req_bits_uop_ctrl_csr_cmd]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_load => [:fpu_exe_unit, :io_req_bits_uop_ctrl_is_load]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_sta => [:fpu_exe_unit, :io_req_bits_uop_ctrl_is_sta]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_std => [:fpu_exe_unit, :io_req_bits_uop_ctrl_is_std]
  port :_fregister_read_io_exe_reqs_0_bits_uop_iw_state => [:fpu_exe_unit, :io_req_bits_uop_iw_state]
  port :_fregister_read_io_exe_reqs_0_bits_uop_iw_p1_poisoned => [:fpu_exe_unit, :io_req_bits_uop_iw_p1_poisoned]
  port :_fregister_read_io_exe_reqs_0_bits_uop_iw_p2_poisoned => [:fpu_exe_unit, :io_req_bits_uop_iw_p2_poisoned]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_br => [:fpu_exe_unit, :io_req_bits_uop_is_br]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_jalr => [:fpu_exe_unit, :io_req_bits_uop_is_jalr]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_jal => [:fpu_exe_unit, :io_req_bits_uop_is_jal]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_sfb => [:fpu_exe_unit, :io_req_bits_uop_is_sfb]
  port :_fregister_read_io_exe_reqs_0_bits_uop_br_mask => [:fpu_exe_unit, :io_req_bits_uop_br_mask]
  port :_fregister_read_io_exe_reqs_0_bits_uop_br_tag => [:fpu_exe_unit, :io_req_bits_uop_br_tag]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ftq_idx => [:fpu_exe_unit, :io_req_bits_uop_ftq_idx]
  port :_fregister_read_io_exe_reqs_0_bits_uop_edge_inst => [:fpu_exe_unit, :io_req_bits_uop_edge_inst]
  port :_fregister_read_io_exe_reqs_0_bits_uop_pc_lob => [:fpu_exe_unit, :io_req_bits_uop_pc_lob]
  port :_fregister_read_io_exe_reqs_0_bits_uop_taken => [:fpu_exe_unit, :io_req_bits_uop_taken]
  port :_fregister_read_io_exe_reqs_0_bits_uop_imm_packed => [:fpu_exe_unit, :io_req_bits_uop_imm_packed]
  port :_fregister_read_io_exe_reqs_0_bits_uop_csr_addr => [:fpu_exe_unit, :io_req_bits_uop_csr_addr]
  port :_fregister_read_io_exe_reqs_0_bits_uop_rob_idx => [:fpu_exe_unit, :io_req_bits_uop_rob_idx]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ldq_idx => [:fpu_exe_unit, :io_req_bits_uop_ldq_idx]
  port :_fregister_read_io_exe_reqs_0_bits_uop_stq_idx => [:fpu_exe_unit, :io_req_bits_uop_stq_idx]
  port :_fregister_read_io_exe_reqs_0_bits_uop_rxq_idx => [:fpu_exe_unit, :io_req_bits_uop_rxq_idx]
  port :_fregister_read_io_exe_reqs_0_bits_uop_pdst => [:fpu_exe_unit, :io_req_bits_uop_pdst]
  port :_fregister_read_io_exe_reqs_0_bits_uop_prs1 => [:fpu_exe_unit, :io_req_bits_uop_prs1]
  port :_fregister_read_io_exe_reqs_0_bits_uop_prs2 => [:fpu_exe_unit, :io_req_bits_uop_prs2]
  port :_fregister_read_io_exe_reqs_0_bits_uop_prs3 => [:fpu_exe_unit, :io_req_bits_uop_prs3]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ppred => [:fpu_exe_unit, :io_req_bits_uop_ppred]
  port :_fregister_read_io_exe_reqs_0_bits_uop_prs1_busy => [:fpu_exe_unit, :io_req_bits_uop_prs1_busy]
  port :_fregister_read_io_exe_reqs_0_bits_uop_prs2_busy => [:fpu_exe_unit, :io_req_bits_uop_prs2_busy]
  port :_fregister_read_io_exe_reqs_0_bits_uop_prs3_busy => [:fpu_exe_unit, :io_req_bits_uop_prs3_busy]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ppred_busy => [:fpu_exe_unit, :io_req_bits_uop_ppred_busy]
  port :_fregister_read_io_exe_reqs_0_bits_uop_stale_pdst => [:fpu_exe_unit, :io_req_bits_uop_stale_pdst]
  port :_fregister_read_io_exe_reqs_0_bits_uop_exception => [:fpu_exe_unit, :io_req_bits_uop_exception]
  port :_fregister_read_io_exe_reqs_0_bits_uop_exc_cause => [:fpu_exe_unit, :io_req_bits_uop_exc_cause]
  port :_fregister_read_io_exe_reqs_0_bits_uop_bypassable => [:fpu_exe_unit, :io_req_bits_uop_bypassable]
  port :_fregister_read_io_exe_reqs_0_bits_uop_mem_cmd => [:fpu_exe_unit, :io_req_bits_uop_mem_cmd]
  port :_fregister_read_io_exe_reqs_0_bits_uop_mem_size => [:fpu_exe_unit, :io_req_bits_uop_mem_size]
  port :_fregister_read_io_exe_reqs_0_bits_uop_mem_signed => [:fpu_exe_unit, :io_req_bits_uop_mem_signed]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_fence => [:fpu_exe_unit, :io_req_bits_uop_is_fence]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_fencei => [:fpu_exe_unit, :io_req_bits_uop_is_fencei]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_amo => [:fpu_exe_unit, :io_req_bits_uop_is_amo]
  port :_fregister_read_io_exe_reqs_0_bits_uop_uses_ldq => [:fpu_exe_unit, :io_req_bits_uop_uses_ldq]
  port :_fregister_read_io_exe_reqs_0_bits_uop_uses_stq => [:fpu_exe_unit, :io_req_bits_uop_uses_stq]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_sys_pc2epc => [:fpu_exe_unit, :io_req_bits_uop_is_sys_pc2epc]
  port :_fregister_read_io_exe_reqs_0_bits_uop_is_unique => [:fpu_exe_unit, :io_req_bits_uop_is_unique]
  port :_fregister_read_io_exe_reqs_0_bits_uop_flush_on_commit => [:fpu_exe_unit, :io_req_bits_uop_flush_on_commit]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ldst_is_rs1 => [:fpu_exe_unit, :io_req_bits_uop_ldst_is_rs1]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ldst => [:fpu_exe_unit, :io_req_bits_uop_ldst]
  port :_fregister_read_io_exe_reqs_0_bits_uop_lrs1 => [:fpu_exe_unit, :io_req_bits_uop_lrs1]
  port :_fregister_read_io_exe_reqs_0_bits_uop_lrs2 => [:fpu_exe_unit, :io_req_bits_uop_lrs2]
  port :_fregister_read_io_exe_reqs_0_bits_uop_lrs3 => [:fpu_exe_unit, :io_req_bits_uop_lrs3]
  port :_fregister_read_io_exe_reqs_0_bits_uop_ldst_val => [:fpu_exe_unit, :io_req_bits_uop_ldst_val]
  port :_fregister_read_io_exe_reqs_0_bits_uop_dst_rtype => [:fpu_exe_unit, :io_req_bits_uop_dst_rtype]
  port :_fregister_read_io_exe_reqs_0_bits_uop_lrs1_rtype => [:fpu_exe_unit, :io_req_bits_uop_lrs1_rtype]
  port :_fregister_read_io_exe_reqs_0_bits_uop_lrs2_rtype => [:fpu_exe_unit, :io_req_bits_uop_lrs2_rtype]
  port :_fregister_read_io_exe_reqs_0_bits_uop_frs3_en => [:fpu_exe_unit, :io_req_bits_uop_frs3_en]
  port :_fregister_read_io_exe_reqs_0_bits_uop_fp_val => [:fpu_exe_unit, :io_req_bits_uop_fp_val]
  port :_fregister_read_io_exe_reqs_0_bits_uop_fp_single => [:fpu_exe_unit, :io_req_bits_uop_fp_single]
  port :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_pf_if => [:fpu_exe_unit, :io_req_bits_uop_xcpt_pf_if]
  port :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_ae_if => [:fpu_exe_unit, :io_req_bits_uop_xcpt_ae_if]
  port :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_ma_if => [:fpu_exe_unit, :io_req_bits_uop_xcpt_ma_if]
  port :_fregister_read_io_exe_reqs_0_bits_uop_bp_debug_if => [:fpu_exe_unit, :io_req_bits_uop_bp_debug_if]
  port :_fregister_read_io_exe_reqs_0_bits_uop_bp_xcpt_if => [:fpu_exe_unit, :io_req_bits_uop_bp_xcpt_if]
  port :_fregister_read_io_exe_reqs_0_bits_uop_debug_fsrc => [:fpu_exe_unit, :io_req_bits_uop_debug_fsrc]
  port :_fregister_read_io_exe_reqs_0_bits_uop_debug_tsrc => [:fpu_exe_unit, :io_req_bits_uop_debug_tsrc]
  port :_fregister_read_io_exe_reqs_0_bits_rs1_data => [:fpu_exe_unit, :io_req_bits_rs1_data]
  port :_fregister_read_io_exe_reqs_0_bits_rs2_data => [:fpu_exe_unit, :io_req_bits_rs2_data]
  port :_fregister_read_io_exe_reqs_0_bits_rs3_data => [:fpu_exe_unit, :io_req_bits_rs3_data]
  port :io_flush_pipeline => [:fpu_exe_unit, :io_req_bits_kill]
  port [:fpu_exe_unit, :io_fresp_valid] => :_fpu_exe_unit_io_fresp_valid
  port [:fpu_exe_unit, :io_fresp_bits_uop_rob_idx] => :io_wakeups_1_bits_uop_rob_idx
  port [:fpu_exe_unit, :io_fresp_bits_uop_pdst] => :_fpu_exe_unit_io_fresp_bits_uop_pdst
  port [:fpu_exe_unit, :io_fresp_bits_uop_is_amo] => :_fpu_exe_unit_io_fresp_bits_uop_is_amo
  port [:fpu_exe_unit, :io_fresp_bits_uop_uses_ldq] => :_fpu_exe_unit_io_fresp_bits_uop_uses_ldq
  port [:fpu_exe_unit, :io_fresp_bits_uop_uses_stq] => :_fpu_exe_unit_io_fresp_bits_uop_uses_stq
  port [:fpu_exe_unit, :io_fresp_bits_uop_dst_rtype] => :_fpu_exe_unit_io_fresp_bits_uop_dst_rtype
  port [:fpu_exe_unit, :io_fresp_bits_uop_fp_val] => :io_wakeups_1_bits_uop_fp_val
  port [:fpu_exe_unit, :io_fresp_bits_data] => :_fpu_exe_unit_io_fresp_bits_data
  port [:fpu_exe_unit, :io_fresp_bits_fflags_valid] => :io_wakeups_1_bits_fflags_valid
  port [:fpu_exe_unit, :io_fresp_bits_fflags_bits_uop_rob_idx] => :io_wakeups_1_bits_fflags_bits_uop_rob_idx
  port [:fpu_exe_unit, :io_fresp_bits_fflags_bits_flags] => :io_wakeups_1_bits_fflags_bits_flags
  port :fpu_exe_unit_io_ll_iresp_ready => [:fpu_exe_unit, :io_ll_iresp_ready]
  port [:fpu_exe_unit, :io_ll_iresp_valid] => :_fpu_exe_unit_io_ll_iresp_valid
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_uopc] => :_fpu_exe_unit_io_ll_iresp_bits_uop_uopc
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_br_mask] => :io_to_sdq_bits_uop_br_mask
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_rob_idx] => :_fpu_exe_unit_io_ll_iresp_bits_uop_rob_idx
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_stq_idx] => :io_to_sdq_bits_uop_stq_idx
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_pdst] => :io_to_int_bits_uop_pdst
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_is_amo] => :io_to_int_bits_uop_is_amo
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_uses_stq] => :io_to_int_bits_uop_uses_stq
  port [:fpu_exe_unit, :io_ll_iresp_bits_uop_dst_rtype] => :io_to_int_bits_uop_dst_rtype
  port [:fpu_exe_unit, :io_ll_iresp_bits_data] => :_fpu_exe_unit_io_ll_iresp_bits_data
  port [:fpu_exe_unit, :io_ll_iresp_bits_predicated] => :io_to_int_bits_predicated
  port :io_brupdate_b1_resolve_mask => [:fpu_exe_unit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:fpu_exe_unit, :io_brupdate_b1_mispredict_mask]
  port :io_fcsr_rm => [:fpu_exe_unit, :io_fcsr_rm]

  instance :fp_issue_unit, IssueUnitCollapsing
  port :clock => [:fp_issue_unit, :clock]
  port :reset => [:fp_issue_unit, :reset]
  port [:fp_issue_unit, :io_dis_uops_0_ready] => :io_dis_uops_0_ready
  port :io_dis_uops_0_valid => [:fp_issue_unit, :io_dis_uops_0_valid]
  port :io_dis_uops_0_bits_uopc => [:fp_issue_unit, :io_dis_uops_0_bits_uopc]
  port :io_dis_uops_0_bits_inst => [:fp_issue_unit, :io_dis_uops_0_bits_inst]
  port :io_dis_uops_0_bits_debug_inst => [:fp_issue_unit, :io_dis_uops_0_bits_debug_inst]
  port :io_dis_uops_0_bits_is_rvc => [:fp_issue_unit, :io_dis_uops_0_bits_is_rvc]
  port :io_dis_uops_0_bits_debug_pc => [:fp_issue_unit, :io_dis_uops_0_bits_debug_pc]
  port :io_dis_uops_0_bits_iq_type => [:fp_issue_unit, :io_dis_uops_0_bits_iq_type]
  port :io_dis_uops_0_bits_fu_code => [:fp_issue_unit, :io_dis_uops_0_bits_fu_code]
  port :io_dis_uops_0_bits_is_br => [:fp_issue_unit, :io_dis_uops_0_bits_is_br]
  port :io_dis_uops_0_bits_is_jalr => [:fp_issue_unit, :io_dis_uops_0_bits_is_jalr]
  port :io_dis_uops_0_bits_is_jal => [:fp_issue_unit, :io_dis_uops_0_bits_is_jal]
  port :io_dis_uops_0_bits_is_sfb => [:fp_issue_unit, :io_dis_uops_0_bits_is_sfb]
  port :io_dis_uops_0_bits_br_mask => [:fp_issue_unit, :io_dis_uops_0_bits_br_mask]
  port :io_dis_uops_0_bits_br_tag => [:fp_issue_unit, :io_dis_uops_0_bits_br_tag]
  port :io_dis_uops_0_bits_ftq_idx => [:fp_issue_unit, :io_dis_uops_0_bits_ftq_idx]
  port :io_dis_uops_0_bits_edge_inst => [:fp_issue_unit, :io_dis_uops_0_bits_edge_inst]
  port :io_dis_uops_0_bits_pc_lob => [:fp_issue_unit, :io_dis_uops_0_bits_pc_lob]
  port :io_dis_uops_0_bits_taken => [:fp_issue_unit, :io_dis_uops_0_bits_taken]
  port :io_dis_uops_0_bits_imm_packed => [:fp_issue_unit, :io_dis_uops_0_bits_imm_packed]
  port :io_dis_uops_0_bits_csr_addr => [:fp_issue_unit, :io_dis_uops_0_bits_csr_addr]
  port :io_dis_uops_0_bits_rob_idx => [:fp_issue_unit, :io_dis_uops_0_bits_rob_idx]
  port :io_dis_uops_0_bits_ldq_idx => [:fp_issue_unit, :io_dis_uops_0_bits_ldq_idx]
  port :io_dis_uops_0_bits_stq_idx => [:fp_issue_unit, :io_dis_uops_0_bits_stq_idx]
  port :io_dis_uops_0_bits_rxq_idx => [:fp_issue_unit, :io_dis_uops_0_bits_rxq_idx]
  port :io_dis_uops_0_bits_pdst => [:fp_issue_unit, :io_dis_uops_0_bits_pdst]
  port :io_dis_uops_0_bits_prs1 => [:fp_issue_unit, :io_dis_uops_0_bits_prs1]
  port :io_dis_uops_0_bits_prs2 => [:fp_issue_unit, :io_dis_uops_0_bits_prs2]
  port :io_dis_uops_0_bits_prs3 => [:fp_issue_unit, :io_dis_uops_0_bits_prs3]
  port :io_dis_uops_0_bits_prs1_busy => [:fp_issue_unit, :io_dis_uops_0_bits_prs1_busy]
  port :io_dis_uops_0_bits_prs2_busy => [:fp_issue_unit, :io_dis_uops_0_bits_prs2_busy]
  port :io_dis_uops_0_bits_prs3_busy => [:fp_issue_unit, :io_dis_uops_0_bits_prs3_busy]
  port :io_dis_uops_0_bits_stale_pdst => [:fp_issue_unit, :io_dis_uops_0_bits_stale_pdst]
  port :io_dis_uops_0_bits_exception => [:fp_issue_unit, :io_dis_uops_0_bits_exception]
  port :io_dis_uops_0_bits_exc_cause => [:fp_issue_unit, :io_dis_uops_0_bits_exc_cause]
  port :io_dis_uops_0_bits_bypassable => [:fp_issue_unit, :io_dis_uops_0_bits_bypassable]
  port :io_dis_uops_0_bits_mem_cmd => [:fp_issue_unit, :io_dis_uops_0_bits_mem_cmd]
  port :io_dis_uops_0_bits_mem_size => [:fp_issue_unit, :io_dis_uops_0_bits_mem_size]
  port :io_dis_uops_0_bits_mem_signed => [:fp_issue_unit, :io_dis_uops_0_bits_mem_signed]
  port :io_dis_uops_0_bits_is_fence => [:fp_issue_unit, :io_dis_uops_0_bits_is_fence]
  port :io_dis_uops_0_bits_is_fencei => [:fp_issue_unit, :io_dis_uops_0_bits_is_fencei]
  port :io_dis_uops_0_bits_is_amo => [:fp_issue_unit, :io_dis_uops_0_bits_is_amo]
  port :io_dis_uops_0_bits_uses_ldq => [:fp_issue_unit, :io_dis_uops_0_bits_uses_ldq]
  port :io_dis_uops_0_bits_uses_stq => [:fp_issue_unit, :io_dis_uops_0_bits_uses_stq]
  port :io_dis_uops_0_bits_is_sys_pc2epc => [:fp_issue_unit, :io_dis_uops_0_bits_is_sys_pc2epc]
  port :io_dis_uops_0_bits_is_unique => [:fp_issue_unit, :io_dis_uops_0_bits_is_unique]
  port :io_dis_uops_0_bits_flush_on_commit => [:fp_issue_unit, :io_dis_uops_0_bits_flush_on_commit]
  port :io_dis_uops_0_bits_ldst_is_rs1 => [:fp_issue_unit, :io_dis_uops_0_bits_ldst_is_rs1]
  port :io_dis_uops_0_bits_ldst => [:fp_issue_unit, :io_dis_uops_0_bits_ldst]
  port :io_dis_uops_0_bits_lrs1 => [:fp_issue_unit, :io_dis_uops_0_bits_lrs1]
  port :io_dis_uops_0_bits_lrs2 => [:fp_issue_unit, :io_dis_uops_0_bits_lrs2]
  port :io_dis_uops_0_bits_lrs3 => [:fp_issue_unit, :io_dis_uops_0_bits_lrs3]
  port :io_dis_uops_0_bits_ldst_val => [:fp_issue_unit, :io_dis_uops_0_bits_ldst_val]
  port :io_dis_uops_0_bits_dst_rtype => [:fp_issue_unit, :io_dis_uops_0_bits_dst_rtype]
  port :io_dis_uops_0_bits_lrs1_rtype => [:fp_issue_unit, :io_dis_uops_0_bits_lrs1_rtype]
  port :io_dis_uops_0_bits_lrs2_rtype => [:fp_issue_unit, :io_dis_uops_0_bits_lrs2_rtype]
  port :io_dis_uops_0_bits_frs3_en => [:fp_issue_unit, :io_dis_uops_0_bits_frs3_en]
  port :io_dis_uops_0_bits_fp_val => [:fp_issue_unit, :io_dis_uops_0_bits_fp_val]
  port :io_dis_uops_0_bits_fp_single => [:fp_issue_unit, :io_dis_uops_0_bits_fp_single]
  port :io_dis_uops_0_bits_xcpt_pf_if => [:fp_issue_unit, :io_dis_uops_0_bits_xcpt_pf_if]
  port :io_dis_uops_0_bits_xcpt_ae_if => [:fp_issue_unit, :io_dis_uops_0_bits_xcpt_ae_if]
  port :io_dis_uops_0_bits_xcpt_ma_if => [:fp_issue_unit, :io_dis_uops_0_bits_xcpt_ma_if]
  port :io_dis_uops_0_bits_bp_debug_if => [:fp_issue_unit, :io_dis_uops_0_bits_bp_debug_if]
  port :io_dis_uops_0_bits_bp_xcpt_if => [:fp_issue_unit, :io_dis_uops_0_bits_bp_xcpt_if]
  port :io_dis_uops_0_bits_debug_fsrc => [:fp_issue_unit, :io_dis_uops_0_bits_debug_fsrc]
  port :io_dis_uops_0_bits_debug_tsrc => [:fp_issue_unit, :io_dis_uops_0_bits_debug_tsrc]
  port [:fp_issue_unit, :io_iss_valids_0] => :_fp_issue_unit_io_iss_valids_0
  port [:fp_issue_unit, :io_iss_uops_0_uopc] => :_fp_issue_unit_io_iss_uops_0_uopc
  port [:fp_issue_unit, :io_iss_uops_0_inst] => :_fp_issue_unit_io_iss_uops_0_inst
  port [:fp_issue_unit, :io_iss_uops_0_debug_inst] => :_fp_issue_unit_io_iss_uops_0_debug_inst
  port [:fp_issue_unit, :io_iss_uops_0_is_rvc] => :_fp_issue_unit_io_iss_uops_0_is_rvc
  port [:fp_issue_unit, :io_iss_uops_0_debug_pc] => :_fp_issue_unit_io_iss_uops_0_debug_pc
  port [:fp_issue_unit, :io_iss_uops_0_iq_type] => :_fp_issue_unit_io_iss_uops_0_iq_type
  port [:fp_issue_unit, :io_iss_uops_0_fu_code] => :_fp_issue_unit_io_iss_uops_0_fu_code
  port [:fp_issue_unit, :io_iss_uops_0_iw_state] => :_fp_issue_unit_io_iss_uops_0_iw_state
  port [:fp_issue_unit, :io_iss_uops_0_is_br] => :_fp_issue_unit_io_iss_uops_0_is_br
  port [:fp_issue_unit, :io_iss_uops_0_is_jalr] => :_fp_issue_unit_io_iss_uops_0_is_jalr
  port [:fp_issue_unit, :io_iss_uops_0_is_jal] => :_fp_issue_unit_io_iss_uops_0_is_jal
  port [:fp_issue_unit, :io_iss_uops_0_is_sfb] => :_fp_issue_unit_io_iss_uops_0_is_sfb
  port [:fp_issue_unit, :io_iss_uops_0_br_mask] => :_fp_issue_unit_io_iss_uops_0_br_mask
  port [:fp_issue_unit, :io_iss_uops_0_br_tag] => :_fp_issue_unit_io_iss_uops_0_br_tag
  port [:fp_issue_unit, :io_iss_uops_0_ftq_idx] => :_fp_issue_unit_io_iss_uops_0_ftq_idx
  port [:fp_issue_unit, :io_iss_uops_0_edge_inst] => :_fp_issue_unit_io_iss_uops_0_edge_inst
  port [:fp_issue_unit, :io_iss_uops_0_pc_lob] => :_fp_issue_unit_io_iss_uops_0_pc_lob
  port [:fp_issue_unit, :io_iss_uops_0_taken] => :_fp_issue_unit_io_iss_uops_0_taken
  port [:fp_issue_unit, :io_iss_uops_0_imm_packed] => :_fp_issue_unit_io_iss_uops_0_imm_packed
  port [:fp_issue_unit, :io_iss_uops_0_csr_addr] => :_fp_issue_unit_io_iss_uops_0_csr_addr
  port [:fp_issue_unit, :io_iss_uops_0_rob_idx] => :_fp_issue_unit_io_iss_uops_0_rob_idx
  port [:fp_issue_unit, :io_iss_uops_0_ldq_idx] => :_fp_issue_unit_io_iss_uops_0_ldq_idx
  port [:fp_issue_unit, :io_iss_uops_0_stq_idx] => :_fp_issue_unit_io_iss_uops_0_stq_idx
  port [:fp_issue_unit, :io_iss_uops_0_rxq_idx] => :_fp_issue_unit_io_iss_uops_0_rxq_idx
  port [:fp_issue_unit, :io_iss_uops_0_pdst] => :_fp_issue_unit_io_iss_uops_0_pdst
  port [:fp_issue_unit, :io_iss_uops_0_prs1] => :_fp_issue_unit_io_iss_uops_0_prs1
  port [:fp_issue_unit, :io_iss_uops_0_prs2] => :_fp_issue_unit_io_iss_uops_0_prs2
  port [:fp_issue_unit, :io_iss_uops_0_prs3] => :_fp_issue_unit_io_iss_uops_0_prs3
  port [:fp_issue_unit, :io_iss_uops_0_ppred] => :_fp_issue_unit_io_iss_uops_0_ppred
  port [:fp_issue_unit, :io_iss_uops_0_prs1_busy] => :_fp_issue_unit_io_iss_uops_0_prs1_busy
  port [:fp_issue_unit, :io_iss_uops_0_prs2_busy] => :_fp_issue_unit_io_iss_uops_0_prs2_busy
  port [:fp_issue_unit, :io_iss_uops_0_prs3_busy] => :_fp_issue_unit_io_iss_uops_0_prs3_busy
  port [:fp_issue_unit, :io_iss_uops_0_ppred_busy] => :_fp_issue_unit_io_iss_uops_0_ppred_busy
  port [:fp_issue_unit, :io_iss_uops_0_stale_pdst] => :_fp_issue_unit_io_iss_uops_0_stale_pdst
  port [:fp_issue_unit, :io_iss_uops_0_exception] => :_fp_issue_unit_io_iss_uops_0_exception
  port [:fp_issue_unit, :io_iss_uops_0_exc_cause] => :_fp_issue_unit_io_iss_uops_0_exc_cause
  port [:fp_issue_unit, :io_iss_uops_0_bypassable] => :_fp_issue_unit_io_iss_uops_0_bypassable
  port [:fp_issue_unit, :io_iss_uops_0_mem_cmd] => :_fp_issue_unit_io_iss_uops_0_mem_cmd
  port [:fp_issue_unit, :io_iss_uops_0_mem_size] => :_fp_issue_unit_io_iss_uops_0_mem_size
  port [:fp_issue_unit, :io_iss_uops_0_mem_signed] => :_fp_issue_unit_io_iss_uops_0_mem_signed
  port [:fp_issue_unit, :io_iss_uops_0_is_fence] => :_fp_issue_unit_io_iss_uops_0_is_fence
  port [:fp_issue_unit, :io_iss_uops_0_is_fencei] => :_fp_issue_unit_io_iss_uops_0_is_fencei
  port [:fp_issue_unit, :io_iss_uops_0_is_amo] => :_fp_issue_unit_io_iss_uops_0_is_amo
  port [:fp_issue_unit, :io_iss_uops_0_uses_ldq] => :_fp_issue_unit_io_iss_uops_0_uses_ldq
  port [:fp_issue_unit, :io_iss_uops_0_uses_stq] => :_fp_issue_unit_io_iss_uops_0_uses_stq
  port [:fp_issue_unit, :io_iss_uops_0_is_sys_pc2epc] => :_fp_issue_unit_io_iss_uops_0_is_sys_pc2epc
  port [:fp_issue_unit, :io_iss_uops_0_is_unique] => :_fp_issue_unit_io_iss_uops_0_is_unique
  port [:fp_issue_unit, :io_iss_uops_0_flush_on_commit] => :_fp_issue_unit_io_iss_uops_0_flush_on_commit
  port [:fp_issue_unit, :io_iss_uops_0_ldst_is_rs1] => :_fp_issue_unit_io_iss_uops_0_ldst_is_rs1
  port [:fp_issue_unit, :io_iss_uops_0_ldst] => :_fp_issue_unit_io_iss_uops_0_ldst
  port [:fp_issue_unit, :io_iss_uops_0_lrs1] => :_fp_issue_unit_io_iss_uops_0_lrs1
  port [:fp_issue_unit, :io_iss_uops_0_lrs2] => :_fp_issue_unit_io_iss_uops_0_lrs2
  port [:fp_issue_unit, :io_iss_uops_0_lrs3] => :_fp_issue_unit_io_iss_uops_0_lrs3
  port [:fp_issue_unit, :io_iss_uops_0_ldst_val] => :_fp_issue_unit_io_iss_uops_0_ldst_val
  port [:fp_issue_unit, :io_iss_uops_0_dst_rtype] => :_fp_issue_unit_io_iss_uops_0_dst_rtype
  port [:fp_issue_unit, :io_iss_uops_0_lrs1_rtype] => :_fp_issue_unit_io_iss_uops_0_lrs1_rtype
  port [:fp_issue_unit, :io_iss_uops_0_lrs2_rtype] => :_fp_issue_unit_io_iss_uops_0_lrs2_rtype
  port [:fp_issue_unit, :io_iss_uops_0_frs3_en] => :_fp_issue_unit_io_iss_uops_0_frs3_en
  port [:fp_issue_unit, :io_iss_uops_0_fp_val] => :_fp_issue_unit_io_iss_uops_0_fp_val
  port [:fp_issue_unit, :io_iss_uops_0_fp_single] => :_fp_issue_unit_io_iss_uops_0_fp_single
  port [:fp_issue_unit, :io_iss_uops_0_xcpt_pf_if] => :_fp_issue_unit_io_iss_uops_0_xcpt_pf_if
  port [:fp_issue_unit, :io_iss_uops_0_xcpt_ae_if] => :_fp_issue_unit_io_iss_uops_0_xcpt_ae_if
  port [:fp_issue_unit, :io_iss_uops_0_xcpt_ma_if] => :_fp_issue_unit_io_iss_uops_0_xcpt_ma_if
  port [:fp_issue_unit, :io_iss_uops_0_bp_debug_if] => :_fp_issue_unit_io_iss_uops_0_bp_debug_if
  port [:fp_issue_unit, :io_iss_uops_0_bp_xcpt_if] => :_fp_issue_unit_io_iss_uops_0_bp_xcpt_if
  port [:fp_issue_unit, :io_iss_uops_0_debug_fsrc] => :_fp_issue_unit_io_iss_uops_0_debug_fsrc
  port [:fp_issue_unit, :io_iss_uops_0_debug_tsrc] => :_fp_issue_unit_io_iss_uops_0_debug_tsrc
  port :_ll_wbarb_io_out_valid => [:fp_issue_unit, :io_wakeup_ports_0_valid]
  port :_ll_wbarb_io_out_bits_uop_pdst => [:fp_issue_unit, :io_wakeup_ports_0_bits_pdst]
  port :io_wakeups_1_valid_0 => [:fp_issue_unit, :io_wakeup_ports_1_valid]
  port :_fpu_exe_unit_io_fresp_bits_uop_pdst => [:fp_issue_unit, :io_wakeup_ports_1_bits_pdst]
  port :fp_issue_unit_io_fu_types_0 => [:fp_issue_unit, :io_fu_types_0]
  port :io_brupdate_b1_resolve_mask => [:fp_issue_unit, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:fp_issue_unit, :io_brupdate_b1_mispredict_mask]
  port :io_flush_pipeline => [:fp_issue_unit, :io_flush_pipeline]

  instance :fregfile, RegisterFileSynthesizable
  port :clock => [:fregfile, :clock]
  port :reset => [:fregfile, :reset]
  port :_fregister_read_io_rf_read_ports_0_addr => [:fregfile, :io_read_ports_0_addr]
  port [:fregfile, :io_read_ports_0_data] => :_fregfile_io_read_ports_0_data
  port :_fregister_read_io_rf_read_ports_1_addr => [:fregfile, :io_read_ports_1_addr]
  port [:fregfile, :io_read_ports_1_data] => :_fregfile_io_read_ports_1_data
  port :_fregister_read_io_rf_read_ports_2_addr => [:fregfile, :io_read_ports_2_addr]
  port [:fregfile, :io_read_ports_2_data] => :_fregfile_io_read_ports_2_data
  port :fregfile_io_write_ports_0_REG_valid => [:fregfile, :io_write_ports_0_valid]
  port :fregfile_io_write_ports_0_REG_bits_addr => [:fregfile, :io_write_ports_0_bits_addr]
  port :fregfile_io_write_ports_0_REG_bits_data => [:fregfile, :io_write_ports_0_bits_data]
  port :fregfile_io_write_ports_1_valid => [:fregfile, :io_write_ports_1_valid]
  port :_fpu_exe_unit_io_fresp_bits_uop_pdst => [:fregfile, :io_write_ports_1_bits_addr]
  port :_fpu_exe_unit_io_fresp_bits_data => [:fregfile, :io_write_ports_1_bits_data]

  instance :fregister_read, RegisterRead
  port :clock => [:fregister_read, :clock]
  port :reset => [:fregister_read, :reset]
  port :_fp_issue_unit_io_iss_valids_0 => [:fregister_read, :io_iss_valids_0]
  port :_fp_issue_unit_io_iss_uops_0_uopc => [:fregister_read, :io_iss_uops_0_uopc]
  port :_fp_issue_unit_io_iss_uops_0_inst => [:fregister_read, :io_iss_uops_0_inst]
  port :_fp_issue_unit_io_iss_uops_0_debug_inst => [:fregister_read, :io_iss_uops_0_debug_inst]
  port :_fp_issue_unit_io_iss_uops_0_is_rvc => [:fregister_read, :io_iss_uops_0_is_rvc]
  port :_fp_issue_unit_io_iss_uops_0_debug_pc => [:fregister_read, :io_iss_uops_0_debug_pc]
  port :_fp_issue_unit_io_iss_uops_0_iq_type => [:fregister_read, :io_iss_uops_0_iq_type]
  port :_fp_issue_unit_io_iss_uops_0_fu_code => [:fregister_read, :io_iss_uops_0_fu_code]
  port :_fp_issue_unit_io_iss_uops_0_iw_state => [:fregister_read, :io_iss_uops_0_iw_state]
  port :_fp_issue_unit_io_iss_uops_0_is_br => [:fregister_read, :io_iss_uops_0_is_br]
  port :_fp_issue_unit_io_iss_uops_0_is_jalr => [:fregister_read, :io_iss_uops_0_is_jalr]
  port :_fp_issue_unit_io_iss_uops_0_is_jal => [:fregister_read, :io_iss_uops_0_is_jal]
  port :_fp_issue_unit_io_iss_uops_0_is_sfb => [:fregister_read, :io_iss_uops_0_is_sfb]
  port :_fp_issue_unit_io_iss_uops_0_br_mask => [:fregister_read, :io_iss_uops_0_br_mask]
  port :_fp_issue_unit_io_iss_uops_0_br_tag => [:fregister_read, :io_iss_uops_0_br_tag]
  port :_fp_issue_unit_io_iss_uops_0_ftq_idx => [:fregister_read, :io_iss_uops_0_ftq_idx]
  port :_fp_issue_unit_io_iss_uops_0_edge_inst => [:fregister_read, :io_iss_uops_0_edge_inst]
  port :_fp_issue_unit_io_iss_uops_0_pc_lob => [:fregister_read, :io_iss_uops_0_pc_lob]
  port :_fp_issue_unit_io_iss_uops_0_taken => [:fregister_read, :io_iss_uops_0_taken]
  port :_fp_issue_unit_io_iss_uops_0_imm_packed => [:fregister_read, :io_iss_uops_0_imm_packed]
  port :_fp_issue_unit_io_iss_uops_0_csr_addr => [:fregister_read, :io_iss_uops_0_csr_addr]
  port :_fp_issue_unit_io_iss_uops_0_rob_idx => [:fregister_read, :io_iss_uops_0_rob_idx]
  port :_fp_issue_unit_io_iss_uops_0_ldq_idx => [:fregister_read, :io_iss_uops_0_ldq_idx]
  port :_fp_issue_unit_io_iss_uops_0_stq_idx => [:fregister_read, :io_iss_uops_0_stq_idx]
  port :_fp_issue_unit_io_iss_uops_0_rxq_idx => [:fregister_read, :io_iss_uops_0_rxq_idx]
  port :_fp_issue_unit_io_iss_uops_0_pdst => [:fregister_read, :io_iss_uops_0_pdst]
  port :_fp_issue_unit_io_iss_uops_0_prs1 => [:fregister_read, :io_iss_uops_0_prs1]
  port :_fp_issue_unit_io_iss_uops_0_prs2 => [:fregister_read, :io_iss_uops_0_prs2]
  port :_fp_issue_unit_io_iss_uops_0_prs3 => [:fregister_read, :io_iss_uops_0_prs3]
  port :_fp_issue_unit_io_iss_uops_0_ppred => [:fregister_read, :io_iss_uops_0_ppred]
  port :_fp_issue_unit_io_iss_uops_0_prs1_busy => [:fregister_read, :io_iss_uops_0_prs1_busy]
  port :_fp_issue_unit_io_iss_uops_0_prs2_busy => [:fregister_read, :io_iss_uops_0_prs2_busy]
  port :_fp_issue_unit_io_iss_uops_0_prs3_busy => [:fregister_read, :io_iss_uops_0_prs3_busy]
  port :_fp_issue_unit_io_iss_uops_0_ppred_busy => [:fregister_read, :io_iss_uops_0_ppred_busy]
  port :_fp_issue_unit_io_iss_uops_0_stale_pdst => [:fregister_read, :io_iss_uops_0_stale_pdst]
  port :_fp_issue_unit_io_iss_uops_0_exception => [:fregister_read, :io_iss_uops_0_exception]
  port :_fp_issue_unit_io_iss_uops_0_exc_cause => [:fregister_read, :io_iss_uops_0_exc_cause]
  port :_fp_issue_unit_io_iss_uops_0_bypassable => [:fregister_read, :io_iss_uops_0_bypassable]
  port :_fp_issue_unit_io_iss_uops_0_mem_cmd => [:fregister_read, :io_iss_uops_0_mem_cmd]
  port :_fp_issue_unit_io_iss_uops_0_mem_size => [:fregister_read, :io_iss_uops_0_mem_size]
  port :_fp_issue_unit_io_iss_uops_0_mem_signed => [:fregister_read, :io_iss_uops_0_mem_signed]
  port :_fp_issue_unit_io_iss_uops_0_is_fence => [:fregister_read, :io_iss_uops_0_is_fence]
  port :_fp_issue_unit_io_iss_uops_0_is_fencei => [:fregister_read, :io_iss_uops_0_is_fencei]
  port :_fp_issue_unit_io_iss_uops_0_is_amo => [:fregister_read, :io_iss_uops_0_is_amo]
  port :_fp_issue_unit_io_iss_uops_0_uses_ldq => [:fregister_read, :io_iss_uops_0_uses_ldq]
  port :_fp_issue_unit_io_iss_uops_0_uses_stq => [:fregister_read, :io_iss_uops_0_uses_stq]
  port :_fp_issue_unit_io_iss_uops_0_is_sys_pc2epc => [:fregister_read, :io_iss_uops_0_is_sys_pc2epc]
  port :_fp_issue_unit_io_iss_uops_0_is_unique => [:fregister_read, :io_iss_uops_0_is_unique]
  port :_fp_issue_unit_io_iss_uops_0_flush_on_commit => [:fregister_read, :io_iss_uops_0_flush_on_commit]
  port :_fp_issue_unit_io_iss_uops_0_ldst_is_rs1 => [:fregister_read, :io_iss_uops_0_ldst_is_rs1]
  port :_fp_issue_unit_io_iss_uops_0_ldst => [:fregister_read, :io_iss_uops_0_ldst]
  port :_fp_issue_unit_io_iss_uops_0_lrs1 => [:fregister_read, :io_iss_uops_0_lrs1]
  port :_fp_issue_unit_io_iss_uops_0_lrs2 => [:fregister_read, :io_iss_uops_0_lrs2]
  port :_fp_issue_unit_io_iss_uops_0_lrs3 => [:fregister_read, :io_iss_uops_0_lrs3]
  port :_fp_issue_unit_io_iss_uops_0_ldst_val => [:fregister_read, :io_iss_uops_0_ldst_val]
  port :_fp_issue_unit_io_iss_uops_0_dst_rtype => [:fregister_read, :io_iss_uops_0_dst_rtype]
  port :_fp_issue_unit_io_iss_uops_0_lrs1_rtype => [:fregister_read, :io_iss_uops_0_lrs1_rtype]
  port :_fp_issue_unit_io_iss_uops_0_lrs2_rtype => [:fregister_read, :io_iss_uops_0_lrs2_rtype]
  port :_fp_issue_unit_io_iss_uops_0_frs3_en => [:fregister_read, :io_iss_uops_0_frs3_en]
  port :_fp_issue_unit_io_iss_uops_0_fp_val => [:fregister_read, :io_iss_uops_0_fp_val]
  port :_fp_issue_unit_io_iss_uops_0_fp_single => [:fregister_read, :io_iss_uops_0_fp_single]
  port :_fp_issue_unit_io_iss_uops_0_xcpt_pf_if => [:fregister_read, :io_iss_uops_0_xcpt_pf_if]
  port :_fp_issue_unit_io_iss_uops_0_xcpt_ae_if => [:fregister_read, :io_iss_uops_0_xcpt_ae_if]
  port :_fp_issue_unit_io_iss_uops_0_xcpt_ma_if => [:fregister_read, :io_iss_uops_0_xcpt_ma_if]
  port :_fp_issue_unit_io_iss_uops_0_bp_debug_if => [:fregister_read, :io_iss_uops_0_bp_debug_if]
  port :_fp_issue_unit_io_iss_uops_0_bp_xcpt_if => [:fregister_read, :io_iss_uops_0_bp_xcpt_if]
  port :_fp_issue_unit_io_iss_uops_0_debug_fsrc => [:fregister_read, :io_iss_uops_0_debug_fsrc]
  port :_fp_issue_unit_io_iss_uops_0_debug_tsrc => [:fregister_read, :io_iss_uops_0_debug_tsrc]
  port [:fregister_read, :io_rf_read_ports_0_addr] => :_fregister_read_io_rf_read_ports_0_addr
  port :_fregfile_io_read_ports_0_data => [:fregister_read, :io_rf_read_ports_0_data]
  port [:fregister_read, :io_rf_read_ports_1_addr] => :_fregister_read_io_rf_read_ports_1_addr
  port :_fregfile_io_read_ports_1_data => [:fregister_read, :io_rf_read_ports_1_data]
  port [:fregister_read, :io_rf_read_ports_2_addr] => :_fregister_read_io_rf_read_ports_2_addr
  port :_fregfile_io_read_ports_2_data => [:fregister_read, :io_rf_read_ports_2_data]
  port [:fregister_read, :io_exe_reqs_0_valid] => :_fregister_read_io_exe_reqs_0_valid
  port [:fregister_read, :io_exe_reqs_0_bits_uop_uopc] => :_fregister_read_io_exe_reqs_0_bits_uop_uopc
  port [:fregister_read, :io_exe_reqs_0_bits_uop_inst] => :_fregister_read_io_exe_reqs_0_bits_uop_inst
  port [:fregister_read, :io_exe_reqs_0_bits_uop_debug_inst] => :_fregister_read_io_exe_reqs_0_bits_uop_debug_inst
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_rvc] => :_fregister_read_io_exe_reqs_0_bits_uop_is_rvc
  port [:fregister_read, :io_exe_reqs_0_bits_uop_debug_pc] => :_fregister_read_io_exe_reqs_0_bits_uop_debug_pc
  port [:fregister_read, :io_exe_reqs_0_bits_uop_iq_type] => :_fregister_read_io_exe_reqs_0_bits_uop_iq_type
  port [:fregister_read, :io_exe_reqs_0_bits_uop_fu_code] => :_fregister_read_io_exe_reqs_0_bits_uop_fu_code
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_br_type] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_br_type
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_op1_sel] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op1_sel
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_op2_sel] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op2_sel
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_imm_sel] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_imm_sel
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_op_fcn] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_op_fcn
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_fcn_dw] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_fcn_dw
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_csr_cmd] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_csr_cmd
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_is_load] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_load
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_is_sta] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_sta
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ctrl_is_std] => :_fregister_read_io_exe_reqs_0_bits_uop_ctrl_is_std
  port [:fregister_read, :io_exe_reqs_0_bits_uop_iw_state] => :_fregister_read_io_exe_reqs_0_bits_uop_iw_state
  port [:fregister_read, :io_exe_reqs_0_bits_uop_iw_p1_poisoned] => :_fregister_read_io_exe_reqs_0_bits_uop_iw_p1_poisoned
  port [:fregister_read, :io_exe_reqs_0_bits_uop_iw_p2_poisoned] => :_fregister_read_io_exe_reqs_0_bits_uop_iw_p2_poisoned
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_br] => :_fregister_read_io_exe_reqs_0_bits_uop_is_br
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_jalr] => :_fregister_read_io_exe_reqs_0_bits_uop_is_jalr
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_jal] => :_fregister_read_io_exe_reqs_0_bits_uop_is_jal
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_sfb] => :_fregister_read_io_exe_reqs_0_bits_uop_is_sfb
  port [:fregister_read, :io_exe_reqs_0_bits_uop_br_mask] => :_fregister_read_io_exe_reqs_0_bits_uop_br_mask
  port [:fregister_read, :io_exe_reqs_0_bits_uop_br_tag] => :_fregister_read_io_exe_reqs_0_bits_uop_br_tag
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ftq_idx] => :_fregister_read_io_exe_reqs_0_bits_uop_ftq_idx
  port [:fregister_read, :io_exe_reqs_0_bits_uop_edge_inst] => :_fregister_read_io_exe_reqs_0_bits_uop_edge_inst
  port [:fregister_read, :io_exe_reqs_0_bits_uop_pc_lob] => :_fregister_read_io_exe_reqs_0_bits_uop_pc_lob
  port [:fregister_read, :io_exe_reqs_0_bits_uop_taken] => :_fregister_read_io_exe_reqs_0_bits_uop_taken
  port [:fregister_read, :io_exe_reqs_0_bits_uop_imm_packed] => :_fregister_read_io_exe_reqs_0_bits_uop_imm_packed
  port [:fregister_read, :io_exe_reqs_0_bits_uop_csr_addr] => :_fregister_read_io_exe_reqs_0_bits_uop_csr_addr
  port [:fregister_read, :io_exe_reqs_0_bits_uop_rob_idx] => :_fregister_read_io_exe_reqs_0_bits_uop_rob_idx
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ldq_idx] => :_fregister_read_io_exe_reqs_0_bits_uop_ldq_idx
  port [:fregister_read, :io_exe_reqs_0_bits_uop_stq_idx] => :_fregister_read_io_exe_reqs_0_bits_uop_stq_idx
  port [:fregister_read, :io_exe_reqs_0_bits_uop_rxq_idx] => :_fregister_read_io_exe_reqs_0_bits_uop_rxq_idx
  port [:fregister_read, :io_exe_reqs_0_bits_uop_pdst] => :_fregister_read_io_exe_reqs_0_bits_uop_pdst
  port [:fregister_read, :io_exe_reqs_0_bits_uop_prs1] => :_fregister_read_io_exe_reqs_0_bits_uop_prs1
  port [:fregister_read, :io_exe_reqs_0_bits_uop_prs2] => :_fregister_read_io_exe_reqs_0_bits_uop_prs2
  port [:fregister_read, :io_exe_reqs_0_bits_uop_prs3] => :_fregister_read_io_exe_reqs_0_bits_uop_prs3
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ppred] => :_fregister_read_io_exe_reqs_0_bits_uop_ppred
  port [:fregister_read, :io_exe_reqs_0_bits_uop_prs1_busy] => :_fregister_read_io_exe_reqs_0_bits_uop_prs1_busy
  port [:fregister_read, :io_exe_reqs_0_bits_uop_prs2_busy] => :_fregister_read_io_exe_reqs_0_bits_uop_prs2_busy
  port [:fregister_read, :io_exe_reqs_0_bits_uop_prs3_busy] => :_fregister_read_io_exe_reqs_0_bits_uop_prs3_busy
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ppred_busy] => :_fregister_read_io_exe_reqs_0_bits_uop_ppred_busy
  port [:fregister_read, :io_exe_reqs_0_bits_uop_stale_pdst] => :_fregister_read_io_exe_reqs_0_bits_uop_stale_pdst
  port [:fregister_read, :io_exe_reqs_0_bits_uop_exception] => :_fregister_read_io_exe_reqs_0_bits_uop_exception
  port [:fregister_read, :io_exe_reqs_0_bits_uop_exc_cause] => :_fregister_read_io_exe_reqs_0_bits_uop_exc_cause
  port [:fregister_read, :io_exe_reqs_0_bits_uop_bypassable] => :_fregister_read_io_exe_reqs_0_bits_uop_bypassable
  port [:fregister_read, :io_exe_reqs_0_bits_uop_mem_cmd] => :_fregister_read_io_exe_reqs_0_bits_uop_mem_cmd
  port [:fregister_read, :io_exe_reqs_0_bits_uop_mem_size] => :_fregister_read_io_exe_reqs_0_bits_uop_mem_size
  port [:fregister_read, :io_exe_reqs_0_bits_uop_mem_signed] => :_fregister_read_io_exe_reqs_0_bits_uop_mem_signed
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_fence] => :_fregister_read_io_exe_reqs_0_bits_uop_is_fence
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_fencei] => :_fregister_read_io_exe_reqs_0_bits_uop_is_fencei
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_amo] => :_fregister_read_io_exe_reqs_0_bits_uop_is_amo
  port [:fregister_read, :io_exe_reqs_0_bits_uop_uses_ldq] => :_fregister_read_io_exe_reqs_0_bits_uop_uses_ldq
  port [:fregister_read, :io_exe_reqs_0_bits_uop_uses_stq] => :_fregister_read_io_exe_reqs_0_bits_uop_uses_stq
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_sys_pc2epc] => :_fregister_read_io_exe_reqs_0_bits_uop_is_sys_pc2epc
  port [:fregister_read, :io_exe_reqs_0_bits_uop_is_unique] => :_fregister_read_io_exe_reqs_0_bits_uop_is_unique
  port [:fregister_read, :io_exe_reqs_0_bits_uop_flush_on_commit] => :_fregister_read_io_exe_reqs_0_bits_uop_flush_on_commit
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ldst_is_rs1] => :_fregister_read_io_exe_reqs_0_bits_uop_ldst_is_rs1
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ldst] => :_fregister_read_io_exe_reqs_0_bits_uop_ldst
  port [:fregister_read, :io_exe_reqs_0_bits_uop_lrs1] => :_fregister_read_io_exe_reqs_0_bits_uop_lrs1
  port [:fregister_read, :io_exe_reqs_0_bits_uop_lrs2] => :_fregister_read_io_exe_reqs_0_bits_uop_lrs2
  port [:fregister_read, :io_exe_reqs_0_bits_uop_lrs3] => :_fregister_read_io_exe_reqs_0_bits_uop_lrs3
  port [:fregister_read, :io_exe_reqs_0_bits_uop_ldst_val] => :_fregister_read_io_exe_reqs_0_bits_uop_ldst_val
  port [:fregister_read, :io_exe_reqs_0_bits_uop_dst_rtype] => :_fregister_read_io_exe_reqs_0_bits_uop_dst_rtype
  port [:fregister_read, :io_exe_reqs_0_bits_uop_lrs1_rtype] => :_fregister_read_io_exe_reqs_0_bits_uop_lrs1_rtype
  port [:fregister_read, :io_exe_reqs_0_bits_uop_lrs2_rtype] => :_fregister_read_io_exe_reqs_0_bits_uop_lrs2_rtype
  port [:fregister_read, :io_exe_reqs_0_bits_uop_frs3_en] => :_fregister_read_io_exe_reqs_0_bits_uop_frs3_en
  port [:fregister_read, :io_exe_reqs_0_bits_uop_fp_val] => :_fregister_read_io_exe_reqs_0_bits_uop_fp_val
  port [:fregister_read, :io_exe_reqs_0_bits_uop_fp_single] => :_fregister_read_io_exe_reqs_0_bits_uop_fp_single
  port [:fregister_read, :io_exe_reqs_0_bits_uop_xcpt_pf_if] => :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_pf_if
  port [:fregister_read, :io_exe_reqs_0_bits_uop_xcpt_ae_if] => :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_ae_if
  port [:fregister_read, :io_exe_reqs_0_bits_uop_xcpt_ma_if] => :_fregister_read_io_exe_reqs_0_bits_uop_xcpt_ma_if
  port [:fregister_read, :io_exe_reqs_0_bits_uop_bp_debug_if] => :_fregister_read_io_exe_reqs_0_bits_uop_bp_debug_if
  port [:fregister_read, :io_exe_reqs_0_bits_uop_bp_xcpt_if] => :_fregister_read_io_exe_reqs_0_bits_uop_bp_xcpt_if
  port [:fregister_read, :io_exe_reqs_0_bits_uop_debug_fsrc] => :_fregister_read_io_exe_reqs_0_bits_uop_debug_fsrc
  port [:fregister_read, :io_exe_reqs_0_bits_uop_debug_tsrc] => :_fregister_read_io_exe_reqs_0_bits_uop_debug_tsrc
  port [:fregister_read, :io_exe_reqs_0_bits_rs1_data] => :_fregister_read_io_exe_reqs_0_bits_rs1_data
  port [:fregister_read, :io_exe_reqs_0_bits_rs2_data] => :_fregister_read_io_exe_reqs_0_bits_rs2_data
  port [:fregister_read, :io_exe_reqs_0_bits_rs3_data] => :_fregister_read_io_exe_reqs_0_bits_rs3_data
  port :io_flush_pipeline => [:fregister_read, :io_kill]
  port :io_brupdate_b1_resolve_mask => [:fregister_read, :io_brupdate_b1_resolve_mask]
  port :io_brupdate_b1_mispredict_mask => [:fregister_read, :io_brupdate_b1_mispredict_mask]

  instance :ll_wbarb, Arbiter2ExeUnitResp
  port [:ll_wbarb, :io_in_0_ready] => :_ll_wbarb_io_in_0_ready
  port :io_ll_wports_0_valid => [:ll_wbarb, :io_in_0_valid]
  port :io_ll_wports_0_bits_uop_uopc => [:ll_wbarb, :io_in_0_bits_uop_uopc]
  port :io_ll_wports_0_bits_uop_br_mask => [:ll_wbarb, :io_in_0_bits_uop_br_mask]
  port :io_ll_wports_0_bits_uop_rob_idx => [:ll_wbarb, :io_in_0_bits_uop_rob_idx]
  port :io_ll_wports_0_bits_uop_stq_idx => [:ll_wbarb, :io_in_0_bits_uop_stq_idx]
  port :io_ll_wports_0_bits_uop_pdst => [:ll_wbarb, :io_in_0_bits_uop_pdst]
  port :io_ll_wports_0_bits_uop_is_amo => [:ll_wbarb, :io_in_0_bits_uop_is_amo]
  port :io_ll_wports_0_bits_uop_uses_stq => [:ll_wbarb, :io_in_0_bits_uop_uses_stq]
  port :io_ll_wports_0_bits_uop_dst_rtype => [:ll_wbarb, :io_in_0_bits_uop_dst_rtype]
  port :io_ll_wports_0_bits_uop_fp_val => [:ll_wbarb, :io_in_0_bits_uop_fp_val]
  port :ll_wbarb_io_in_0_bits_data => [:ll_wbarb, :io_in_0_bits_data]
  port :ll_wbarb_io_in_0_bits_predicated => [:ll_wbarb, :io_in_0_bits_predicated]
  port :ll_wbarb_io_in_0_bits_fflags_valid => [:ll_wbarb, :io_in_0_bits_fflags_valid]
  port :ll_wbarb_io_in_0_bits_fflags_bits_uop_rob_idx => [:ll_wbarb, :io_in_0_bits_fflags_bits_uop_rob_idx]
  port :ll_wbarb_io_in_0_bits_fflags_bits_flags => [:ll_wbarb, :io_in_0_bits_fflags_bits_flags]
  port [:ll_wbarb, :io_in_1_ready] => :io_from_int_ready
  port :io_from_int_valid => [:ll_wbarb, :io_in_1_valid]
  port :io_from_int_bits_uop_uopc => [:ll_wbarb, :io_in_1_bits_uop_uopc]
  port :io_from_int_bits_uop_br_mask => [:ll_wbarb, :io_in_1_bits_uop_br_mask]
  port :io_from_int_bits_uop_rob_idx => [:ll_wbarb, :io_in_1_bits_uop_rob_idx]
  port :io_from_int_bits_uop_stq_idx => [:ll_wbarb, :io_in_1_bits_uop_stq_idx]
  port :io_from_int_bits_uop_pdst => [:ll_wbarb, :io_in_1_bits_uop_pdst]
  port :io_from_int_bits_uop_is_amo => [:ll_wbarb, :io_in_1_bits_uop_is_amo]
  port :io_from_int_bits_uop_uses_stq => [:ll_wbarb, :io_in_1_bits_uop_uses_stq]
  port :io_from_int_bits_uop_dst_rtype => [:ll_wbarb, :io_in_1_bits_uop_dst_rtype]
  port :io_from_int_bits_uop_fp_val => [:ll_wbarb, :io_in_1_bits_uop_fp_val]
  port :io_from_int_bits_data => [:ll_wbarb, :io_in_1_bits_data]
  port :io_from_int_bits_predicated => [:ll_wbarb, :io_in_1_bits_predicated]
  port :io_from_int_bits_fflags_valid => [:ll_wbarb, :io_in_1_bits_fflags_valid]
  port :io_from_int_bits_fflags_bits_uop_rob_idx => [:ll_wbarb, :io_in_1_bits_fflags_bits_uop_rob_idx]
  port :io_from_int_bits_fflags_bits_flags => [:ll_wbarb, :io_in_1_bits_fflags_bits_flags]
  port :ll_wbarb_io_out_ready => [:ll_wbarb, :io_out_ready]
  port [:ll_wbarb, :io_out_valid] => :_ll_wbarb_io_out_valid
  port [:ll_wbarb, :io_out_bits_uop_rob_idx] => :io_wakeups_0_bits_uop_rob_idx
  port [:ll_wbarb, :io_out_bits_uop_pdst] => :_ll_wbarb_io_out_bits_uop_pdst
  port [:ll_wbarb, :io_out_bits_uop_dst_rtype] => :_ll_wbarb_io_out_bits_uop_dst_rtype
  port [:ll_wbarb, :io_out_bits_uop_fp_val] => :io_wakeups_0_bits_uop_fp_val
  port [:ll_wbarb, :io_out_bits_data] => :_ll_wbarb_io_out_bits_data
  port [:ll_wbarb, :io_out_bits_predicated] => :io_wakeups_0_bits_predicated
  port [:ll_wbarb, :io_out_bits_fflags_valid] => :io_wakeups_0_bits_fflags_valid
  port [:ll_wbarb, :io_out_bits_fflags_bits_uop_rob_idx] => :io_wakeups_0_bits_fflags_bits_uop_rob_idx
  port [:ll_wbarb, :io_out_bits_fflags_bits_flags] => :io_wakeups_0_bits_fflags_bits_flags

  sequential clock: :clock do
    self.REG <= cat(
      lit(3, width: 2), (~(_fp_issue_unit_io_iss_valids_0 & _fp_issue_unit_io_iss_uops_0_fu_code[7])),
      lit(127, width: 7)
    )
    fregfile_io_write_ports_0_REG_valid <= (_ll_wbarb_io_out_valid & (_ll_wbarb_io_out_bits_uop_dst_rtype == lit(1, width: 2)))
    fregfile_io_write_ports_0_REG_bits_addr <= _ll_wbarb_io_out_bits_uop_pdst
    fregfile_io_write_ports_0_REG_bits_data <= _ll_wbarb_io_out_bits_data
  end

  behavior do
    __ll_wbarb_io_in_0_bits_data_t_3_1 = mux((io_ll_wports_0_bits_uop_mem_size == lit(2, width: 2)), lit(0xffffffff00000000, width: 64), lit(0, width: 64))
    _ll_wbarb_io_in_0_bits_data_T_3 <= (__ll_wbarb_io_in_0_bits_data_t_3_1 | io_ll_wports_0_bits_data[63..0])
    ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn <= (_ll_wbarb_io_in_0_bits_data_T_3[62..52] == lit(0, width: 11))
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_2 = mux(_ll_wbarb_io_in_0_bits_data_T_3[2], lit(49, width: 6), cat(lit(25, width: 5), (~_ll_wbarb_io_in_0_bits_data_T_3[1])))
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_3 = mux(_ll_wbarb_io_in_0_bits_data_T_3[3], lit(48, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_2)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_4 = mux(_ll_wbarb_io_in_0_bits_data_T_3[4], lit(47, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_3)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_5 = mux(_ll_wbarb_io_in_0_bits_data_T_3[5], lit(46, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_4)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_6 = mux(_ll_wbarb_io_in_0_bits_data_T_3[6], lit(45, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_5)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_7 = mux(_ll_wbarb_io_in_0_bits_data_T_3[7], lit(44, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_6)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_8 = mux(_ll_wbarb_io_in_0_bits_data_T_3[8], lit(43, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_7)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_9 = mux(_ll_wbarb_io_in_0_bits_data_T_3[9], lit(42, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_8)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_10 = mux(_ll_wbarb_io_in_0_bits_data_T_3[10], lit(41, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_9)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_11 = mux(_ll_wbarb_io_in_0_bits_data_T_3[11], lit(40, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_10)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_12 = mux(_ll_wbarb_io_in_0_bits_data_T_3[12], lit(39, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_11)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_13 = mux(_ll_wbarb_io_in_0_bits_data_T_3[13], lit(38, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_12)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_14 = mux(_ll_wbarb_io_in_0_bits_data_T_3[14], lit(37, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_13)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_15 = mux(_ll_wbarb_io_in_0_bits_data_T_3[15], lit(36, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_14)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_16 = mux(_ll_wbarb_io_in_0_bits_data_T_3[16], lit(35, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_15)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_17 = mux(_ll_wbarb_io_in_0_bits_data_T_3[17], lit(34, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_16)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_18 = mux(_ll_wbarb_io_in_0_bits_data_T_3[18], lit(33, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_17)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_19 = mux(_ll_wbarb_io_in_0_bits_data_T_3[19], lit(32, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_18)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_20 = mux(_ll_wbarb_io_in_0_bits_data_T_3[20], lit(31, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_19)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_21 = mux(_ll_wbarb_io_in_0_bits_data_T_3[21], lit(30, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_20)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_22 = mux(_ll_wbarb_io_in_0_bits_data_T_3[22], lit(29, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_21)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_23 = mux(_ll_wbarb_io_in_0_bits_data_T_3[23], lit(28, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_22)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_24 = mux(_ll_wbarb_io_in_0_bits_data_T_3[24], lit(27, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_23)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_25 = mux(_ll_wbarb_io_in_0_bits_data_T_3[25], lit(26, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_24)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_26 = mux(_ll_wbarb_io_in_0_bits_data_T_3[26], lit(25, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_25)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_27 = mux(_ll_wbarb_io_in_0_bits_data_T_3[27], lit(24, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_26)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_28 = mux(_ll_wbarb_io_in_0_bits_data_T_3[28], lit(23, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_27)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_29 = mux(_ll_wbarb_io_in_0_bits_data_T_3[29], lit(22, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_28)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_30 = mux(_ll_wbarb_io_in_0_bits_data_T_3[30], lit(21, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_29)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_31 = mux(_ll_wbarb_io_in_0_bits_data_T_3[31], lit(20, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_30)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_32 = mux(_ll_wbarb_io_in_0_bits_data_T_3[32], lit(19, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_31)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_33 = mux(_ll_wbarb_io_in_0_bits_data_T_3[33], lit(18, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_32)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_34 = mux(_ll_wbarb_io_in_0_bits_data_T_3[34], lit(17, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_33)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_35 = mux(_ll_wbarb_io_in_0_bits_data_T_3[35], lit(16, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_34)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_36 = mux(_ll_wbarb_io_in_0_bits_data_T_3[36], lit(15, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_35)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_37 = mux(_ll_wbarb_io_in_0_bits_data_T_3[37], lit(14, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_36)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_38 = mux(_ll_wbarb_io_in_0_bits_data_T_3[38], lit(13, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_37)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_39 = mux(_ll_wbarb_io_in_0_bits_data_T_3[39], lit(12, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_38)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_40 = mux(_ll_wbarb_io_in_0_bits_data_T_3[40], lit(11, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_39)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_41 = mux(_ll_wbarb_io_in_0_bits_data_T_3[41], lit(10, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_40)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_42 = mux(_ll_wbarb_io_in_0_bits_data_T_3[42], lit(9, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_41)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_43 = mux(_ll_wbarb_io_in_0_bits_data_T_3[43], lit(8, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_42)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_44 = mux(_ll_wbarb_io_in_0_bits_data_T_3[44], lit(7, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_43)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_45 = mux(_ll_wbarb_io_in_0_bits_data_T_3[45], lit(6, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_44)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_46 = mux(_ll_wbarb_io_in_0_bits_data_T_3[46], lit(5, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_45)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_47 = mux(_ll_wbarb_io_in_0_bits_data_T_3[47], lit(4, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_46)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_48 = mux(_ll_wbarb_io_in_0_bits_data_T_3[48], lit(3, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_47)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_49 = mux(_ll_wbarb_io_in_0_bits_data_T_3[49], lit(2, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_48)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_50 = mux(_ll_wbarb_io_in_0_bits_data_T_3[50], lit(1, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_49)
    ll_wbarb_io_in_0_bits_data_rawIn_normDist <= mux(_ll_wbarb_io_in_0_bits_data_T_3[51], lit(0, width: 6), _ll_wbarb_io_in_0_bits_data_rawin_normdist_50)
    _ll_wbarb_io_in_0_bits_data_rawIn_subnormFract_T <= (cat(lit(0, width: 63), _ll_wbarb_io_in_0_bits_data_T_3[51..0]) << ll_wbarb_io_in_0_bits_data_rawIn_normDist)
    __ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_4_51 = mux(ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn, cat(lit(63, width: 6), (~ll_wbarb_io_in_0_bits_data_rawIn_normDist)), cat(lit(0, width: 1), _ll_wbarb_io_in_0_bits_data_T_3[62..52]))
    __ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_4_52 = cat(
      lit(0x100, width: 10),
      mux(ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn, lit(2, width: 2), lit(1, width: 2))
    )
    _ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_4 <= (__ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_4_51 + __ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_4_52).resize(12)
    _ll_wbarb_io_in_0_bits_data_rawIn_out_sig_T_2 <= mux(ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn, cat(_ll_wbarb_io_in_0_bits_data_rawIn_subnormFract_T[50..0], lit(0, width: 1)), _ll_wbarb_io_in_0_bits_data_T_3[51..0])
    __ll_wbarb_io_in_0_bits_data_t_5_53 = (ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn & (~reduce_or(_ll_wbarb_io_in_0_bits_data_T_3[51..0])))
    _ll_wbarb_io_in_0_bits_data_T_5 <= mux(__ll_wbarb_io_in_0_bits_data_t_5_53, lit(0, width: 3), _ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_4[11..9])
    __gen_54 = (reduce_and(_ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_4[11..10]) & reduce_or(_ll_wbarb_io_in_0_bits_data_T_3[51..0]))
    _GEN <= (_ll_wbarb_io_in_0_bits_data_T_5[0] | __gen_54)
    ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn_1 <= (_ll_wbarb_io_in_0_bits_data_T_3[30..23] == lit(0, width: 8))
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_55 = mux(_ll_wbarb_io_in_0_bits_data_T_3[2], lit(20, width: 5), mux(_ll_wbarb_io_in_0_bits_data_T_3[1], lit(21, width: 5), lit(22, width: 5)))
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_56 = mux(_ll_wbarb_io_in_0_bits_data_T_3[3], lit(19, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_55)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_57 = mux(_ll_wbarb_io_in_0_bits_data_T_3[4], lit(18, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_56)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_58 = mux(_ll_wbarb_io_in_0_bits_data_T_3[5], lit(17, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_57)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_59 = mux(_ll_wbarb_io_in_0_bits_data_T_3[6], lit(16, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_58)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_60 = mux(_ll_wbarb_io_in_0_bits_data_T_3[7], lit(15, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_59)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_61 = mux(_ll_wbarb_io_in_0_bits_data_T_3[8], lit(14, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_60)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_62 = mux(_ll_wbarb_io_in_0_bits_data_T_3[9], lit(13, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_61)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_63 = mux(_ll_wbarb_io_in_0_bits_data_T_3[10], lit(12, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_62)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_64 = mux(_ll_wbarb_io_in_0_bits_data_T_3[11], lit(11, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_63)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_65 = mux(_ll_wbarb_io_in_0_bits_data_T_3[12], lit(10, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_64)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_66 = mux(_ll_wbarb_io_in_0_bits_data_T_3[13], lit(9, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_65)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_67 = mux(_ll_wbarb_io_in_0_bits_data_T_3[14], lit(8, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_66)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_68 = mux(_ll_wbarb_io_in_0_bits_data_T_3[15], lit(7, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_67)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_69 = mux(_ll_wbarb_io_in_0_bits_data_T_3[16], lit(6, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_68)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_70 = mux(_ll_wbarb_io_in_0_bits_data_T_3[17], lit(5, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_69)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_71 = mux(_ll_wbarb_io_in_0_bits_data_T_3[18], lit(4, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_70)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_72 = mux(_ll_wbarb_io_in_0_bits_data_T_3[19], lit(3, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_71)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_73 = mux(_ll_wbarb_io_in_0_bits_data_T_3[20], lit(2, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_72)
    _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_74 = mux(_ll_wbarb_io_in_0_bits_data_T_3[21], lit(1, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_73)
    ll_wbarb_io_in_0_bits_data_rawIn_normDist_1 <= mux(_ll_wbarb_io_in_0_bits_data_T_3[22], lit(0, width: 5), _ll_wbarb_io_in_0_bits_data_rawin_normdist_1_74)
    _ll_wbarb_io_in_0_bits_data_rawIn_subnormFract_T_2 <= (cat(lit(0, width: 31), _ll_wbarb_io_in_0_bits_data_T_3[22..0]) << ll_wbarb_io_in_0_bits_data_rawIn_normDist_1)
    __ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_9_75 = mux(ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn_1, cat(lit(15, width: 4), (~ll_wbarb_io_in_0_bits_data_rawIn_normDist_1)), cat(lit(0, width: 1), _ll_wbarb_io_in_0_bits_data_T_3[30..23]))
    __ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_9_76 = cat(
      lit(32, width: 7),
      mux(ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn_1, lit(2, width: 2), lit(1, width: 2))
    )
    _ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_9 <= (__ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_9_75 + __ll_wbarb_io_in_0_bits_data_rawin_adjustedexp_t_9_76).resize(9)
    __ll_wbarb_io_in_0_bits_data_t_14_77 = (ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn_1 & (~reduce_or(_ll_wbarb_io_in_0_bits_data_T_3[22..0])))
    _ll_wbarb_io_in_0_bits_data_T_14 <= mux(__ll_wbarb_io_in_0_bits_data_t_14_77, lit(0, width: 3), _ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_9[8..6])
    _io_to_sdq_valid_T <= (fpu_exe_unit_io_ll_iresp_ready & _fpu_exe_unit_io_ll_iresp_valid)
    fpu_exe_unit_io_ll_iresp_ready <= (io_to_sdq_ready & io_to_int_ready)
    io_wakeups_1_valid_0 <= (_fpu_exe_unit_io_fresp_valid & (_fpu_exe_unit_io_fresp_bits_uop_dst_rtype == lit(1, width: 2)))
    io_to_sdq_valid <= (_io_to_sdq_valid_T & (_fpu_exe_unit_io_ll_iresp_bits_uop_uopc == lit(2, width: 7)))
    io_to_sdq_bits_uop_rob_idx <= _fpu_exe_unit_io_ll_iresp_bits_uop_rob_idx
    io_to_sdq_bits_data <= _fpu_exe_unit_io_ll_iresp_bits_data[63..0]
    io_to_int_valid <= (_io_to_sdq_valid_T & (_fpu_exe_unit_io_ll_iresp_bits_uop_uopc != lit(2, width: 7)))
    io_to_int_bits_uop_rob_idx <= _fpu_exe_unit_io_ll_iresp_bits_uop_rob_idx
    io_to_int_bits_data <= _fpu_exe_unit_io_ll_iresp_bits_data[63..0]
    io_wakeups_0_valid <= _ll_wbarb_io_out_valid
    io_wakeups_0_bits_uop_pdst <= _ll_wbarb_io_out_bits_uop_pdst
    io_wakeups_0_bits_uop_dst_rtype <= _ll_wbarb_io_out_bits_uop_dst_rtype
    io_wakeups_1_valid <= io_wakeups_1_valid_0
    io_wakeups_1_bits_uop_pdst <= _fpu_exe_unit_io_fresp_bits_uop_pdst
    io_wakeups_1_bits_uop_dst_rtype <= _fpu_exe_unit_io_fresp_bits_uop_dst_rtype
    fp_issue_unit_io_fu_types_0 <= (_fpu_exe_unit_io_fu_types & self.REG)
    fregfile_io_write_ports_1_valid <= (_fpu_exe_unit_io_fresp_valid & (_fpu_exe_unit_io_fresp_bits_uop_dst_rtype != lit(2, width: 2)))
    _ll_wbarb_io_in_0_bits_data_78 = (reduce_and(_ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_9[8..7]) & reduce_or(_ll_wbarb_io_in_0_bits_data_T_3[22..0]))
    _ll_wbarb_io_in_0_bits_data_79 = mux(ll_wbarb_io_in_0_bits_data_rawIn_isZeroExpIn_1, cat(_ll_wbarb_io_in_0_bits_data_rawIn_subnormFract_T_2[21..0], lit(0, width: 1)), _ll_wbarb_io_in_0_bits_data_T_3[22..0])
    _ll_wbarb_io_in_0_bits_data_80 = cat(
      reduce_and(_ll_wbarb_io_in_0_bits_data_rawIn_out_sig_T_2[51..32]),
      _ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_4[7..1], _ll_wbarb_io_in_0_bits_data_T_14[2],
      _ll_wbarb_io_in_0_bits_data_rawIn_out_sig_T_2[51..32], _ll_wbarb_io_in_0_bits_data_T_3[31],
      _ll_wbarb_io_in_0_bits_data_T_14[1],
      (_ll_wbarb_io_in_0_bits_data_T_14[0] | _ll_wbarb_io_in_0_bits_data_78),
      _ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_9[5..0], _ll_wbarb_io_in_0_bits_data_79
    )
    _ll_wbarb_io_in_0_bits_data_81 = cat(
      _ll_wbarb_io_in_0_bits_data_rawIn_adjustedExp_T_4[8..0],
      _ll_wbarb_io_in_0_bits_data_rawIn_out_sig_T_2
    )
    _ll_wbarb_io_in_0_bits_data_82 = mux(reduce_and(cat(_ll_wbarb_io_in_0_bits_data_T_5[2..1], _GEN)), _ll_wbarb_io_in_0_bits_data_80, _ll_wbarb_io_in_0_bits_data_81)
    ll_wbarb_io_in_0_bits_data <= cat(
      _ll_wbarb_io_in_0_bits_data_T_3[63], _ll_wbarb_io_in_0_bits_data_T_5[2..1], _GEN,
      _ll_wbarb_io_in_0_bits_data_82
    )
    ll_wbarb_io_in_0_bits_predicated <= lit(0, width: 1)
    ll_wbarb_io_in_0_bits_fflags_valid <= lit(0, width: 1)
    ll_wbarb_io_in_0_bits_fflags_bits_uop_rob_idx <= lit(0, width: 5)
    ll_wbarb_io_in_0_bits_fflags_bits_flags <= lit(0, width: 5)
    ll_wbarb_io_out_ready <= lit(1, width: 1)
  end
end
