# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RegisterRead_1.sv:46 (fixed configuration)
class RegisterRead1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RegisterRead_1"
  end

  input :clock
  input :reset
  input :io_iss_valids_0
  input :io_iss_valids_1
  input :io_iss_uops_0_uopc, width: 7
  input :io_iss_uops_0_inst, width: 32
  input :io_iss_uops_0_debug_inst, width: 32
  input :io_iss_uops_0_is_rvc
  input :io_iss_uops_0_debug_pc, width: 40
  input :io_iss_uops_0_iq_type, width: 3
  input :io_iss_uops_0_fu_code, width: 10
  input :io_iss_uops_0_iw_state, width: 2
  input :io_iss_uops_0_is_br
  input :io_iss_uops_0_is_jalr
  input :io_iss_uops_0_is_jal
  input :io_iss_uops_0_is_sfb
  input :io_iss_uops_0_br_mask, width: 8
  input :io_iss_uops_0_br_tag, width: 3
  input :io_iss_uops_0_ftq_idx, width: 4
  input :io_iss_uops_0_edge_inst
  input :io_iss_uops_0_pc_lob, width: 6
  input :io_iss_uops_0_taken
  input :io_iss_uops_0_imm_packed, width: 20
  input :io_iss_uops_0_csr_addr, width: 12
  input :io_iss_uops_0_rob_idx, width: 5
  input :io_iss_uops_0_ldq_idx, width: 3
  input :io_iss_uops_0_stq_idx, width: 3
  input :io_iss_uops_0_rxq_idx, width: 2
  input :io_iss_uops_0_pdst, width: 6
  input :io_iss_uops_0_prs1, width: 6
  input :io_iss_uops_0_prs2, width: 6
  input :io_iss_uops_0_prs3, width: 6
  input :io_iss_uops_0_ppred, width: 4
  input :io_iss_uops_0_prs1_busy
  input :io_iss_uops_0_prs2_busy
  input :io_iss_uops_0_prs3_busy
  input :io_iss_uops_0_ppred_busy
  input :io_iss_uops_0_stale_pdst, width: 6
  input :io_iss_uops_0_exception
  input :io_iss_uops_0_exc_cause, width: 64
  input :io_iss_uops_0_bypassable
  input :io_iss_uops_0_mem_cmd, width: 5
  input :io_iss_uops_0_mem_size, width: 2
  input :io_iss_uops_0_mem_signed
  input :io_iss_uops_0_is_fence
  input :io_iss_uops_0_is_fencei
  input :io_iss_uops_0_is_amo
  input :io_iss_uops_0_uses_ldq
  input :io_iss_uops_0_uses_stq
  input :io_iss_uops_0_is_sys_pc2epc
  input :io_iss_uops_0_is_unique
  input :io_iss_uops_0_flush_on_commit
  input :io_iss_uops_0_ldst_is_rs1
  input :io_iss_uops_0_ldst, width: 6
  input :io_iss_uops_0_lrs1, width: 6
  input :io_iss_uops_0_lrs2, width: 6
  input :io_iss_uops_0_lrs3, width: 6
  input :io_iss_uops_0_ldst_val
  input :io_iss_uops_0_dst_rtype, width: 2
  input :io_iss_uops_0_lrs1_rtype, width: 2
  input :io_iss_uops_0_lrs2_rtype, width: 2
  input :io_iss_uops_0_frs3_en
  input :io_iss_uops_0_fp_val
  input :io_iss_uops_0_fp_single
  input :io_iss_uops_0_xcpt_pf_if
  input :io_iss_uops_0_xcpt_ae_if
  input :io_iss_uops_0_xcpt_ma_if
  input :io_iss_uops_0_bp_debug_if
  input :io_iss_uops_0_bp_xcpt_if
  input :io_iss_uops_0_debug_fsrc, width: 2
  input :io_iss_uops_0_debug_tsrc, width: 2
  input :io_iss_uops_1_uopc, width: 7
  input :io_iss_uops_1_inst, width: 32
  input :io_iss_uops_1_debug_inst, width: 32
  input :io_iss_uops_1_is_rvc
  input :io_iss_uops_1_debug_pc, width: 40
  input :io_iss_uops_1_iq_type, width: 3
  input :io_iss_uops_1_fu_code, width: 10
  input :io_iss_uops_1_iw_state, width: 2
  input :io_iss_uops_1_is_br
  input :io_iss_uops_1_is_jalr
  input :io_iss_uops_1_is_jal
  input :io_iss_uops_1_is_sfb
  input :io_iss_uops_1_br_mask, width: 8
  input :io_iss_uops_1_br_tag, width: 3
  input :io_iss_uops_1_ftq_idx, width: 4
  input :io_iss_uops_1_edge_inst
  input :io_iss_uops_1_pc_lob, width: 6
  input :io_iss_uops_1_taken
  input :io_iss_uops_1_imm_packed, width: 20
  input :io_iss_uops_1_csr_addr, width: 12
  input :io_iss_uops_1_rob_idx, width: 5
  input :io_iss_uops_1_ldq_idx, width: 3
  input :io_iss_uops_1_stq_idx, width: 3
  input :io_iss_uops_1_rxq_idx, width: 2
  input :io_iss_uops_1_pdst, width: 6
  input :io_iss_uops_1_prs1, width: 6
  input :io_iss_uops_1_prs2, width: 6
  input :io_iss_uops_1_prs3, width: 6
  input :io_iss_uops_1_ppred, width: 4
  input :io_iss_uops_1_prs1_busy
  input :io_iss_uops_1_prs2_busy
  input :io_iss_uops_1_prs3_busy
  input :io_iss_uops_1_ppred_busy
  input :io_iss_uops_1_stale_pdst, width: 6
  input :io_iss_uops_1_exception
  input :io_iss_uops_1_exc_cause, width: 64
  input :io_iss_uops_1_bypassable
  input :io_iss_uops_1_mem_cmd, width: 5
  input :io_iss_uops_1_mem_size, width: 2
  input :io_iss_uops_1_mem_signed
  input :io_iss_uops_1_is_fence
  input :io_iss_uops_1_is_fencei
  input :io_iss_uops_1_is_amo
  input :io_iss_uops_1_uses_ldq
  input :io_iss_uops_1_uses_stq
  input :io_iss_uops_1_is_sys_pc2epc
  input :io_iss_uops_1_is_unique
  input :io_iss_uops_1_flush_on_commit
  input :io_iss_uops_1_ldst_is_rs1
  input :io_iss_uops_1_ldst, width: 6
  input :io_iss_uops_1_lrs1, width: 6
  input :io_iss_uops_1_lrs2, width: 6
  input :io_iss_uops_1_lrs3, width: 6
  input :io_iss_uops_1_ldst_val
  input :io_iss_uops_1_dst_rtype, width: 2
  input :io_iss_uops_1_lrs1_rtype, width: 2
  input :io_iss_uops_1_lrs2_rtype, width: 2
  input :io_iss_uops_1_frs3_en
  input :io_iss_uops_1_fp_val
  input :io_iss_uops_1_fp_single
  input :io_iss_uops_1_xcpt_pf_if
  input :io_iss_uops_1_xcpt_ae_if
  input :io_iss_uops_1_xcpt_ma_if
  input :io_iss_uops_1_bp_debug_if
  input :io_iss_uops_1_bp_xcpt_if
  input :io_iss_uops_1_debug_fsrc, width: 2
  input :io_iss_uops_1_debug_tsrc, width: 2
  output :io_rf_read_ports_0_addr, width: 6
  input :io_rf_read_ports_0_data, width: 64
  output :io_rf_read_ports_1_addr, width: 6
  input :io_rf_read_ports_1_data, width: 64
  output :io_rf_read_ports_2_addr, width: 6
  input :io_rf_read_ports_2_data, width: 64
  output :io_rf_read_ports_3_addr, width: 6
  input :io_rf_read_ports_3_data, width: 64
  input :io_bypass_0_valid
  input :io_bypass_0_bits_uop_pdst, width: 6
  input :io_bypass_0_bits_uop_dst_rtype, width: 2
  input :io_bypass_0_bits_data, width: 64
  input :io_bypass_1_valid
  input :io_bypass_1_bits_uop_pdst, width: 6
  input :io_bypass_1_bits_uop_dst_rtype, width: 2
  input :io_bypass_1_bits_data, width: 64
  input :io_bypass_2_valid
  input :io_bypass_2_bits_uop_pdst, width: 6
  input :io_bypass_2_bits_uop_dst_rtype, width: 2
  input :io_bypass_2_bits_data, width: 64
  output :io_exe_reqs_0_valid
  output :io_exe_reqs_0_bits_uop_uopc, width: 7
  output :io_exe_reqs_0_bits_uop_inst, width: 32
  output :io_exe_reqs_0_bits_uop_debug_inst, width: 32
  output :io_exe_reqs_0_bits_uop_is_rvc
  output :io_exe_reqs_0_bits_uop_debug_pc, width: 40
  output :io_exe_reqs_0_bits_uop_iq_type, width: 3
  output :io_exe_reqs_0_bits_uop_fu_code, width: 10
  output :io_exe_reqs_0_bits_uop_ctrl_br_type, width: 4
  output :io_exe_reqs_0_bits_uop_ctrl_op1_sel, width: 2
  output :io_exe_reqs_0_bits_uop_ctrl_op2_sel, width: 3
  output :io_exe_reqs_0_bits_uop_ctrl_imm_sel, width: 3
  output :io_exe_reqs_0_bits_uop_ctrl_op_fcn, width: 5
  output :io_exe_reqs_0_bits_uop_ctrl_fcn_dw
  output :io_exe_reqs_0_bits_uop_ctrl_csr_cmd, width: 3
  output :io_exe_reqs_0_bits_uop_ctrl_is_load
  output :io_exe_reqs_0_bits_uop_ctrl_is_sta
  output :io_exe_reqs_0_bits_uop_ctrl_is_std
  output :io_exe_reqs_0_bits_uop_iw_state, width: 2
  output :io_exe_reqs_0_bits_uop_is_br
  output :io_exe_reqs_0_bits_uop_is_jalr
  output :io_exe_reqs_0_bits_uop_is_jal
  output :io_exe_reqs_0_bits_uop_is_sfb
  output :io_exe_reqs_0_bits_uop_br_mask, width: 8
  output :io_exe_reqs_0_bits_uop_br_tag, width: 3
  output :io_exe_reqs_0_bits_uop_ftq_idx, width: 4
  output :io_exe_reqs_0_bits_uop_edge_inst
  output :io_exe_reqs_0_bits_uop_pc_lob, width: 6
  output :io_exe_reqs_0_bits_uop_taken
  output :io_exe_reqs_0_bits_uop_imm_packed, width: 20
  output :io_exe_reqs_0_bits_uop_csr_addr, width: 12
  output :io_exe_reqs_0_bits_uop_rob_idx, width: 5
  output :io_exe_reqs_0_bits_uop_ldq_idx, width: 3
  output :io_exe_reqs_0_bits_uop_stq_idx, width: 3
  output :io_exe_reqs_0_bits_uop_rxq_idx, width: 2
  output :io_exe_reqs_0_bits_uop_pdst, width: 6
  output :io_exe_reqs_0_bits_uop_prs1, width: 6
  output :io_exe_reqs_0_bits_uop_prs2, width: 6
  output :io_exe_reqs_0_bits_uop_prs3, width: 6
  output :io_exe_reqs_0_bits_uop_ppred, width: 4
  output :io_exe_reqs_0_bits_uop_prs1_busy
  output :io_exe_reqs_0_bits_uop_prs2_busy
  output :io_exe_reqs_0_bits_uop_prs3_busy
  output :io_exe_reqs_0_bits_uop_ppred_busy
  output :io_exe_reqs_0_bits_uop_stale_pdst, width: 6
  output :io_exe_reqs_0_bits_uop_exception
  output :io_exe_reqs_0_bits_uop_exc_cause, width: 64
  output :io_exe_reqs_0_bits_uop_bypassable
  output :io_exe_reqs_0_bits_uop_mem_cmd, width: 5
  output :io_exe_reqs_0_bits_uop_mem_size, width: 2
  output :io_exe_reqs_0_bits_uop_mem_signed
  output :io_exe_reqs_0_bits_uop_is_fence
  output :io_exe_reqs_0_bits_uop_is_fencei
  output :io_exe_reqs_0_bits_uop_is_amo
  output :io_exe_reqs_0_bits_uop_uses_ldq
  output :io_exe_reqs_0_bits_uop_uses_stq
  output :io_exe_reqs_0_bits_uop_is_sys_pc2epc
  output :io_exe_reqs_0_bits_uop_is_unique
  output :io_exe_reqs_0_bits_uop_flush_on_commit
  output :io_exe_reqs_0_bits_uop_ldst_is_rs1
  output :io_exe_reqs_0_bits_uop_ldst, width: 6
  output :io_exe_reqs_0_bits_uop_lrs1, width: 6
  output :io_exe_reqs_0_bits_uop_lrs2, width: 6
  output :io_exe_reqs_0_bits_uop_lrs3, width: 6
  output :io_exe_reqs_0_bits_uop_ldst_val
  output :io_exe_reqs_0_bits_uop_dst_rtype, width: 2
  output :io_exe_reqs_0_bits_uop_lrs1_rtype, width: 2
  output :io_exe_reqs_0_bits_uop_lrs2_rtype, width: 2
  output :io_exe_reqs_0_bits_uop_frs3_en
  output :io_exe_reqs_0_bits_uop_fp_val
  output :io_exe_reqs_0_bits_uop_fp_single
  output :io_exe_reqs_0_bits_uop_xcpt_pf_if
  output :io_exe_reqs_0_bits_uop_xcpt_ae_if
  output :io_exe_reqs_0_bits_uop_xcpt_ma_if
  output :io_exe_reqs_0_bits_uop_bp_debug_if
  output :io_exe_reqs_0_bits_uop_bp_xcpt_if
  output :io_exe_reqs_0_bits_uop_debug_fsrc, width: 2
  output :io_exe_reqs_0_bits_uop_debug_tsrc, width: 2
  output :io_exe_reqs_0_bits_rs1_data, width: 64
  output :io_exe_reqs_0_bits_rs2_data, width: 64
  output :io_exe_reqs_1_valid
  output :io_exe_reqs_1_bits_uop_uopc, width: 7
  output :io_exe_reqs_1_bits_uop_inst, width: 32
  output :io_exe_reqs_1_bits_uop_debug_inst, width: 32
  output :io_exe_reqs_1_bits_uop_is_rvc
  output :io_exe_reqs_1_bits_uop_debug_pc, width: 40
  output :io_exe_reqs_1_bits_uop_iq_type, width: 3
  output :io_exe_reqs_1_bits_uop_fu_code, width: 10
  output :io_exe_reqs_1_bits_uop_ctrl_br_type, width: 4
  output :io_exe_reqs_1_bits_uop_ctrl_op1_sel, width: 2
  output :io_exe_reqs_1_bits_uop_ctrl_op2_sel, width: 3
  output :io_exe_reqs_1_bits_uop_ctrl_imm_sel, width: 3
  output :io_exe_reqs_1_bits_uop_ctrl_op_fcn, width: 5
  output :io_exe_reqs_1_bits_uop_ctrl_fcn_dw
  output :io_exe_reqs_1_bits_uop_ctrl_csr_cmd, width: 3
  output :io_exe_reqs_1_bits_uop_ctrl_is_load
  output :io_exe_reqs_1_bits_uop_ctrl_is_sta
  output :io_exe_reqs_1_bits_uop_ctrl_is_std
  output :io_exe_reqs_1_bits_uop_iw_state, width: 2
  output :io_exe_reqs_1_bits_uop_is_br
  output :io_exe_reqs_1_bits_uop_is_jalr
  output :io_exe_reqs_1_bits_uop_is_jal
  output :io_exe_reqs_1_bits_uop_is_sfb
  output :io_exe_reqs_1_bits_uop_br_mask, width: 8
  output :io_exe_reqs_1_bits_uop_br_tag, width: 3
  output :io_exe_reqs_1_bits_uop_ftq_idx, width: 4
  output :io_exe_reqs_1_bits_uop_edge_inst
  output :io_exe_reqs_1_bits_uop_pc_lob, width: 6
  output :io_exe_reqs_1_bits_uop_taken
  output :io_exe_reqs_1_bits_uop_imm_packed, width: 20
  output :io_exe_reqs_1_bits_uop_csr_addr, width: 12
  output :io_exe_reqs_1_bits_uop_rob_idx, width: 5
  output :io_exe_reqs_1_bits_uop_ldq_idx, width: 3
  output :io_exe_reqs_1_bits_uop_stq_idx, width: 3
  output :io_exe_reqs_1_bits_uop_rxq_idx, width: 2
  output :io_exe_reqs_1_bits_uop_pdst, width: 6
  output :io_exe_reqs_1_bits_uop_prs1, width: 6
  output :io_exe_reqs_1_bits_uop_prs2, width: 6
  output :io_exe_reqs_1_bits_uop_prs3, width: 6
  output :io_exe_reqs_1_bits_uop_ppred, width: 4
  output :io_exe_reqs_1_bits_uop_prs1_busy
  output :io_exe_reqs_1_bits_uop_prs2_busy
  output :io_exe_reqs_1_bits_uop_prs3_busy
  output :io_exe_reqs_1_bits_uop_ppred_busy
  output :io_exe_reqs_1_bits_uop_stale_pdst, width: 6
  output :io_exe_reqs_1_bits_uop_exception
  output :io_exe_reqs_1_bits_uop_exc_cause, width: 64
  output :io_exe_reqs_1_bits_uop_bypassable
  output :io_exe_reqs_1_bits_uop_mem_cmd, width: 5
  output :io_exe_reqs_1_bits_uop_mem_size, width: 2
  output :io_exe_reqs_1_bits_uop_mem_signed
  output :io_exe_reqs_1_bits_uop_is_fence
  output :io_exe_reqs_1_bits_uop_is_fencei
  output :io_exe_reqs_1_bits_uop_is_amo
  output :io_exe_reqs_1_bits_uop_uses_ldq
  output :io_exe_reqs_1_bits_uop_uses_stq
  output :io_exe_reqs_1_bits_uop_is_sys_pc2epc
  output :io_exe_reqs_1_bits_uop_is_unique
  output :io_exe_reqs_1_bits_uop_flush_on_commit
  output :io_exe_reqs_1_bits_uop_ldst_is_rs1
  output :io_exe_reqs_1_bits_uop_ldst, width: 6
  output :io_exe_reqs_1_bits_uop_lrs1, width: 6
  output :io_exe_reqs_1_bits_uop_lrs2, width: 6
  output :io_exe_reqs_1_bits_uop_lrs3, width: 6
  output :io_exe_reqs_1_bits_uop_ldst_val
  output :io_exe_reqs_1_bits_uop_dst_rtype, width: 2
  output :io_exe_reqs_1_bits_uop_lrs1_rtype, width: 2
  output :io_exe_reqs_1_bits_uop_lrs2_rtype, width: 2
  output :io_exe_reqs_1_bits_uop_frs3_en
  output :io_exe_reqs_1_bits_uop_fp_val
  output :io_exe_reqs_1_bits_uop_fp_single
  output :io_exe_reqs_1_bits_uop_xcpt_pf_if
  output :io_exe_reqs_1_bits_uop_xcpt_ae_if
  output :io_exe_reqs_1_bits_uop_xcpt_ma_if
  output :io_exe_reqs_1_bits_uop_bp_debug_if
  output :io_exe_reqs_1_bits_uop_bp_xcpt_if
  output :io_exe_reqs_1_bits_uop_debug_fsrc, width: 2
  output :io_exe_reqs_1_bits_uop_debug_tsrc, width: 2
  output :io_exe_reqs_1_bits_rs1_data, width: 64
  output :io_exe_reqs_1_bits_rs2_data, width: 64
  input :io_kill
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8

  wire :_rrd_decode_unit_1_io_rrd_valid
  wire :_rrd_decode_unit_1_io_rrd_uop_uopc, width: 7
  wire :_rrd_decode_unit_1_io_rrd_uop_inst, width: 32
  wire :_rrd_decode_unit_1_io_rrd_uop_debug_inst, width: 32
  wire :_rrd_decode_unit_1_io_rrd_uop_is_rvc
  wire :_rrd_decode_unit_1_io_rrd_uop_debug_pc, width: 40
  wire :_rrd_decode_unit_1_io_rrd_uop_iq_type, width: 3
  wire :_rrd_decode_unit_1_io_rrd_uop_fu_code, width: 10
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_br_type, width: 4
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_op1_sel, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_op2_sel, width: 3
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_imm_sel, width: 3
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_op_fcn, width: 5
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_fcn_dw
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_csr_cmd, width: 3
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_is_load
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_is_sta
  wire :_rrd_decode_unit_1_io_rrd_uop_ctrl_is_std
  wire :_rrd_decode_unit_1_io_rrd_uop_iw_state, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_is_br
  wire :_rrd_decode_unit_1_io_rrd_uop_is_jalr
  wire :_rrd_decode_unit_1_io_rrd_uop_is_jal
  wire :_rrd_decode_unit_1_io_rrd_uop_is_sfb
  wire :_rrd_decode_unit_1_io_rrd_uop_br_mask, width: 8
  wire :_rrd_decode_unit_1_io_rrd_uop_br_tag, width: 3
  wire :_rrd_decode_unit_1_io_rrd_uop_ftq_idx, width: 4
  wire :_rrd_decode_unit_1_io_rrd_uop_edge_inst
  wire :_rrd_decode_unit_1_io_rrd_uop_pc_lob, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_taken
  wire :_rrd_decode_unit_1_io_rrd_uop_imm_packed, width: 20
  wire :_rrd_decode_unit_1_io_rrd_uop_csr_addr, width: 12
  wire :_rrd_decode_unit_1_io_rrd_uop_rob_idx, width: 5
  wire :_rrd_decode_unit_1_io_rrd_uop_ldq_idx, width: 3
  wire :_rrd_decode_unit_1_io_rrd_uop_stq_idx, width: 3
  wire :_rrd_decode_unit_1_io_rrd_uop_rxq_idx, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_pdst, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_prs1, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_prs2, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_prs3, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_ppred, width: 4
  wire :_rrd_decode_unit_1_io_rrd_uop_prs1_busy
  wire :_rrd_decode_unit_1_io_rrd_uop_prs2_busy
  wire :_rrd_decode_unit_1_io_rrd_uop_prs3_busy
  wire :_rrd_decode_unit_1_io_rrd_uop_ppred_busy
  wire :_rrd_decode_unit_1_io_rrd_uop_stale_pdst, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_exception
  wire :_rrd_decode_unit_1_io_rrd_uop_exc_cause, width: 64
  wire :_rrd_decode_unit_1_io_rrd_uop_bypassable
  wire :_rrd_decode_unit_1_io_rrd_uop_mem_cmd, width: 5
  wire :_rrd_decode_unit_1_io_rrd_uop_mem_size, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_mem_signed
  wire :_rrd_decode_unit_1_io_rrd_uop_is_fence
  wire :_rrd_decode_unit_1_io_rrd_uop_is_fencei
  wire :_rrd_decode_unit_1_io_rrd_uop_is_amo
  wire :_rrd_decode_unit_1_io_rrd_uop_uses_ldq
  wire :_rrd_decode_unit_1_io_rrd_uop_uses_stq
  wire :_rrd_decode_unit_1_io_rrd_uop_is_sys_pc2epc
  wire :_rrd_decode_unit_1_io_rrd_uop_is_unique
  wire :_rrd_decode_unit_1_io_rrd_uop_flush_on_commit
  wire :_rrd_decode_unit_1_io_rrd_uop_ldst_is_rs1
  wire :_rrd_decode_unit_1_io_rrd_uop_ldst, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_lrs1, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_lrs2, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_lrs3, width: 6
  wire :_rrd_decode_unit_1_io_rrd_uop_ldst_val
  wire :_rrd_decode_unit_1_io_rrd_uop_dst_rtype, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_lrs1_rtype, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_lrs2_rtype, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_frs3_en
  wire :_rrd_decode_unit_1_io_rrd_uop_fp_val
  wire :_rrd_decode_unit_1_io_rrd_uop_fp_single
  wire :_rrd_decode_unit_1_io_rrd_uop_xcpt_pf_if
  wire :_rrd_decode_unit_1_io_rrd_uop_xcpt_ae_if
  wire :_rrd_decode_unit_1_io_rrd_uop_xcpt_ma_if
  wire :_rrd_decode_unit_1_io_rrd_uop_bp_debug_if
  wire :_rrd_decode_unit_1_io_rrd_uop_bp_xcpt_if
  wire :_rrd_decode_unit_1_io_rrd_uop_debug_fsrc, width: 2
  wire :_rrd_decode_unit_1_io_rrd_uop_debug_tsrc, width: 2
  wire :_rrd_decode_unit_io_rrd_valid
  wire :_rrd_decode_unit_io_rrd_uop_uopc, width: 7
  wire :_rrd_decode_unit_io_rrd_uop_inst, width: 32
  wire :_rrd_decode_unit_io_rrd_uop_debug_inst, width: 32
  wire :_rrd_decode_unit_io_rrd_uop_is_rvc
  wire :_rrd_decode_unit_io_rrd_uop_debug_pc, width: 40
  wire :_rrd_decode_unit_io_rrd_uop_iq_type, width: 3
  wire :_rrd_decode_unit_io_rrd_uop_fu_code, width: 10
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_br_type, width: 4
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_op1_sel, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_op2_sel, width: 3
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_imm_sel, width: 3
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_op_fcn, width: 5
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_fcn_dw
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_csr_cmd, width: 3
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_is_load
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_is_sta
  wire :_rrd_decode_unit_io_rrd_uop_ctrl_is_std
  wire :_rrd_decode_unit_io_rrd_uop_iw_state, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_is_br
  wire :_rrd_decode_unit_io_rrd_uop_is_jalr
  wire :_rrd_decode_unit_io_rrd_uop_is_jal
  wire :_rrd_decode_unit_io_rrd_uop_is_sfb
  wire :_rrd_decode_unit_io_rrd_uop_br_mask, width: 8
  wire :_rrd_decode_unit_io_rrd_uop_br_tag, width: 3
  wire :_rrd_decode_unit_io_rrd_uop_ftq_idx, width: 4
  wire :_rrd_decode_unit_io_rrd_uop_edge_inst
  wire :_rrd_decode_unit_io_rrd_uop_pc_lob, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_taken
  wire :_rrd_decode_unit_io_rrd_uop_imm_packed, width: 20
  wire :_rrd_decode_unit_io_rrd_uop_csr_addr, width: 12
  wire :_rrd_decode_unit_io_rrd_uop_rob_idx, width: 5
  wire :_rrd_decode_unit_io_rrd_uop_ldq_idx, width: 3
  wire :_rrd_decode_unit_io_rrd_uop_stq_idx, width: 3
  wire :_rrd_decode_unit_io_rrd_uop_rxq_idx, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_pdst, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_prs1, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_prs2, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_prs3, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_ppred, width: 4
  wire :_rrd_decode_unit_io_rrd_uop_prs1_busy
  wire :_rrd_decode_unit_io_rrd_uop_prs2_busy
  wire :_rrd_decode_unit_io_rrd_uop_prs3_busy
  wire :_rrd_decode_unit_io_rrd_uop_ppred_busy
  wire :_rrd_decode_unit_io_rrd_uop_stale_pdst, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_exception
  wire :_rrd_decode_unit_io_rrd_uop_exc_cause, width: 64
  wire :_rrd_decode_unit_io_rrd_uop_bypassable
  wire :_rrd_decode_unit_io_rrd_uop_mem_cmd, width: 5
  wire :_rrd_decode_unit_io_rrd_uop_mem_size, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_mem_signed
  wire :_rrd_decode_unit_io_rrd_uop_is_fence
  wire :_rrd_decode_unit_io_rrd_uop_is_fencei
  wire :_rrd_decode_unit_io_rrd_uop_is_amo
  wire :_rrd_decode_unit_io_rrd_uop_uses_ldq
  wire :_rrd_decode_unit_io_rrd_uop_uses_stq
  wire :_rrd_decode_unit_io_rrd_uop_is_sys_pc2epc
  wire :_rrd_decode_unit_io_rrd_uop_is_unique
  wire :_rrd_decode_unit_io_rrd_uop_flush_on_commit
  wire :_rrd_decode_unit_io_rrd_uop_ldst_is_rs1
  wire :_rrd_decode_unit_io_rrd_uop_ldst, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_lrs1, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_lrs2, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_lrs3, width: 6
  wire :_rrd_decode_unit_io_rrd_uop_ldst_val
  wire :_rrd_decode_unit_io_rrd_uop_dst_rtype, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_lrs1_rtype, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_lrs2_rtype, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_frs3_en
  wire :_rrd_decode_unit_io_rrd_uop_fp_val
  wire :_rrd_decode_unit_io_rrd_uop_fp_single
  wire :_rrd_decode_unit_io_rrd_uop_xcpt_pf_if
  wire :_rrd_decode_unit_io_rrd_uop_xcpt_ae_if
  wire :_rrd_decode_unit_io_rrd_uop_xcpt_ma_if
  wire :_rrd_decode_unit_io_rrd_uop_bp_debug_if
  wire :_rrd_decode_unit_io_rrd_uop_bp_xcpt_if
  wire :_rrd_decode_unit_io_rrd_uop_debug_fsrc, width: 2
  wire :_rrd_decode_unit_io_rrd_uop_debug_tsrc, width: 2
  wire :exe_reg_valids_0
  wire :exe_reg_valids_1
  wire :exe_reg_uops_0_uopc, width: 7
  wire :exe_reg_uops_0_inst, width: 32
  wire :exe_reg_uops_0_debug_inst, width: 32
  wire :exe_reg_uops_0_is_rvc
  wire :exe_reg_uops_0_debug_pc, width: 40
  wire :exe_reg_uops_0_iq_type, width: 3
  wire :exe_reg_uops_0_fu_code, width: 10
  wire :exe_reg_uops_0_ctrl_br_type, width: 4
  wire :exe_reg_uops_0_ctrl_op1_sel, width: 2
  wire :exe_reg_uops_0_ctrl_op2_sel, width: 3
  wire :exe_reg_uops_0_ctrl_imm_sel, width: 3
  wire :exe_reg_uops_0_ctrl_op_fcn, width: 5
  wire :exe_reg_uops_0_ctrl_fcn_dw
  wire :exe_reg_uops_0_ctrl_csr_cmd, width: 3
  wire :exe_reg_uops_0_ctrl_is_load
  wire :exe_reg_uops_0_ctrl_is_sta
  wire :exe_reg_uops_0_ctrl_is_std
  wire :exe_reg_uops_0_iw_state, width: 2
  wire :exe_reg_uops_0_is_br
  wire :exe_reg_uops_0_is_jalr
  wire :exe_reg_uops_0_is_jal
  wire :exe_reg_uops_0_is_sfb
  wire :exe_reg_uops_0_br_mask, width: 8
  wire :exe_reg_uops_0_br_tag, width: 3
  wire :exe_reg_uops_0_ftq_idx, width: 4
  wire :exe_reg_uops_0_edge_inst
  wire :exe_reg_uops_0_pc_lob, width: 6
  wire :exe_reg_uops_0_taken
  wire :exe_reg_uops_0_imm_packed, width: 20
  wire :exe_reg_uops_0_csr_addr, width: 12
  wire :exe_reg_uops_0_rob_idx, width: 5
  wire :exe_reg_uops_0_ldq_idx, width: 3
  wire :exe_reg_uops_0_stq_idx, width: 3
  wire :exe_reg_uops_0_rxq_idx, width: 2
  wire :exe_reg_uops_0_pdst, width: 6
  wire :exe_reg_uops_0_prs1, width: 6
  wire :exe_reg_uops_0_prs2, width: 6
  wire :exe_reg_uops_0_prs3, width: 6
  wire :exe_reg_uops_0_ppred, width: 4
  wire :exe_reg_uops_0_prs1_busy
  wire :exe_reg_uops_0_prs2_busy
  wire :exe_reg_uops_0_prs3_busy
  wire :exe_reg_uops_0_ppred_busy
  wire :exe_reg_uops_0_stale_pdst, width: 6
  wire :exe_reg_uops_0_exception
  wire :exe_reg_uops_0_exc_cause, width: 64
  wire :exe_reg_uops_0_bypassable
  wire :exe_reg_uops_0_mem_cmd, width: 5
  wire :exe_reg_uops_0_mem_size, width: 2
  wire :exe_reg_uops_0_mem_signed
  wire :exe_reg_uops_0_is_fence
  wire :exe_reg_uops_0_is_fencei
  wire :exe_reg_uops_0_is_amo
  wire :exe_reg_uops_0_uses_ldq
  wire :exe_reg_uops_0_uses_stq
  wire :exe_reg_uops_0_is_sys_pc2epc
  wire :exe_reg_uops_0_is_unique
  wire :exe_reg_uops_0_flush_on_commit
  wire :exe_reg_uops_0_ldst_is_rs1
  wire :exe_reg_uops_0_ldst, width: 6
  wire :exe_reg_uops_0_lrs1, width: 6
  wire :exe_reg_uops_0_lrs2, width: 6
  wire :exe_reg_uops_0_lrs3, width: 6
  wire :exe_reg_uops_0_ldst_val
  wire :exe_reg_uops_0_dst_rtype, width: 2
  wire :exe_reg_uops_0_lrs1_rtype, width: 2
  wire :exe_reg_uops_0_lrs2_rtype, width: 2
  wire :exe_reg_uops_0_frs3_en
  wire :exe_reg_uops_0_fp_val
  wire :exe_reg_uops_0_fp_single
  wire :exe_reg_uops_0_xcpt_pf_if
  wire :exe_reg_uops_0_xcpt_ae_if
  wire :exe_reg_uops_0_xcpt_ma_if
  wire :exe_reg_uops_0_bp_debug_if
  wire :exe_reg_uops_0_bp_xcpt_if
  wire :exe_reg_uops_0_debug_fsrc, width: 2
  wire :exe_reg_uops_0_debug_tsrc, width: 2
  wire :exe_reg_uops_1_uopc, width: 7
  wire :exe_reg_uops_1_inst, width: 32
  wire :exe_reg_uops_1_debug_inst, width: 32
  wire :exe_reg_uops_1_is_rvc
  wire :exe_reg_uops_1_debug_pc, width: 40
  wire :exe_reg_uops_1_iq_type, width: 3
  wire :exe_reg_uops_1_fu_code, width: 10
  wire :exe_reg_uops_1_ctrl_br_type, width: 4
  wire :exe_reg_uops_1_ctrl_op1_sel, width: 2
  wire :exe_reg_uops_1_ctrl_op2_sel, width: 3
  wire :exe_reg_uops_1_ctrl_imm_sel, width: 3
  wire :exe_reg_uops_1_ctrl_op_fcn, width: 5
  wire :exe_reg_uops_1_ctrl_fcn_dw
  wire :exe_reg_uops_1_ctrl_csr_cmd, width: 3
  wire :exe_reg_uops_1_ctrl_is_load
  wire :exe_reg_uops_1_ctrl_is_sta
  wire :exe_reg_uops_1_ctrl_is_std
  wire :exe_reg_uops_1_iw_state, width: 2
  wire :exe_reg_uops_1_is_br
  wire :exe_reg_uops_1_is_jalr
  wire :exe_reg_uops_1_is_jal
  wire :exe_reg_uops_1_is_sfb
  wire :exe_reg_uops_1_br_mask, width: 8
  wire :exe_reg_uops_1_br_tag, width: 3
  wire :exe_reg_uops_1_ftq_idx, width: 4
  wire :exe_reg_uops_1_edge_inst
  wire :exe_reg_uops_1_pc_lob, width: 6
  wire :exe_reg_uops_1_taken
  wire :exe_reg_uops_1_imm_packed, width: 20
  wire :exe_reg_uops_1_csr_addr, width: 12
  wire :exe_reg_uops_1_rob_idx, width: 5
  wire :exe_reg_uops_1_ldq_idx, width: 3
  wire :exe_reg_uops_1_stq_idx, width: 3
  wire :exe_reg_uops_1_rxq_idx, width: 2
  wire :exe_reg_uops_1_pdst, width: 6
  wire :exe_reg_uops_1_prs1, width: 6
  wire :exe_reg_uops_1_prs2, width: 6
  wire :exe_reg_uops_1_prs3, width: 6
  wire :exe_reg_uops_1_ppred, width: 4
  wire :exe_reg_uops_1_prs1_busy
  wire :exe_reg_uops_1_prs2_busy
  wire :exe_reg_uops_1_prs3_busy
  wire :exe_reg_uops_1_ppred_busy
  wire :exe_reg_uops_1_stale_pdst, width: 6
  wire :exe_reg_uops_1_exception
  wire :exe_reg_uops_1_exc_cause, width: 64
  wire :exe_reg_uops_1_bypassable
  wire :exe_reg_uops_1_mem_cmd, width: 5
  wire :exe_reg_uops_1_mem_size, width: 2
  wire :exe_reg_uops_1_mem_signed
  wire :exe_reg_uops_1_is_fence
  wire :exe_reg_uops_1_is_fencei
  wire :exe_reg_uops_1_is_amo
  wire :exe_reg_uops_1_uses_ldq
  wire :exe_reg_uops_1_uses_stq
  wire :exe_reg_uops_1_is_sys_pc2epc
  wire :exe_reg_uops_1_is_unique
  wire :exe_reg_uops_1_flush_on_commit
  wire :exe_reg_uops_1_ldst_is_rs1
  wire :exe_reg_uops_1_ldst, width: 6
  wire :exe_reg_uops_1_lrs1, width: 6
  wire :exe_reg_uops_1_lrs2, width: 6
  wire :exe_reg_uops_1_lrs3, width: 6
  wire :exe_reg_uops_1_ldst_val
  wire :exe_reg_uops_1_dst_rtype, width: 2
  wire :exe_reg_uops_1_lrs1_rtype, width: 2
  wire :exe_reg_uops_1_lrs2_rtype, width: 2
  wire :exe_reg_uops_1_frs3_en
  wire :exe_reg_uops_1_fp_val
  wire :exe_reg_uops_1_fp_single
  wire :exe_reg_uops_1_xcpt_pf_if
  wire :exe_reg_uops_1_xcpt_ae_if
  wire :exe_reg_uops_1_xcpt_ma_if
  wire :exe_reg_uops_1_bp_debug_if
  wire :exe_reg_uops_1_bp_xcpt_if
  wire :exe_reg_uops_1_debug_fsrc, width: 2
  wire :exe_reg_uops_1_debug_tsrc, width: 2
  wire :exe_reg_rs1_data_0, width: 64
  wire :exe_reg_rs1_data_1, width: 64
  wire :exe_reg_rs2_data_0, width: 64
  wire :exe_reg_rs2_data_1, width: 64
  wire :rrd_valids_0_REG
  wire :rrd_uops_0_REG_uopc, width: 7
  wire :rrd_uops_0_REG_inst, width: 32
  wire :rrd_uops_0_REG_debug_inst, width: 32
  wire :rrd_uops_0_REG_is_rvc
  wire :rrd_uops_0_REG_debug_pc, width: 40
  wire :rrd_uops_0_REG_iq_type, width: 3
  wire :rrd_uops_0_REG_fu_code, width: 10
  wire :rrd_uops_0_REG_ctrl_br_type, width: 4
  wire :rrd_uops_0_REG_ctrl_op1_sel, width: 2
  wire :rrd_uops_0_REG_ctrl_op2_sel, width: 3
  wire :rrd_uops_0_REG_ctrl_imm_sel, width: 3
  wire :rrd_uops_0_REG_ctrl_op_fcn, width: 5
  wire :rrd_uops_0_REG_ctrl_fcn_dw
  wire :rrd_uops_0_REG_ctrl_csr_cmd, width: 3
  wire :rrd_uops_0_REG_ctrl_is_load
  wire :rrd_uops_0_REG_ctrl_is_sta
  wire :rrd_uops_0_REG_ctrl_is_std
  wire :rrd_uops_0_REG_iw_state, width: 2
  wire :rrd_uops_0_REG_is_br
  wire :rrd_uops_0_REG_is_jalr
  wire :rrd_uops_0_REG_is_jal
  wire :rrd_uops_0_REG_is_sfb
  wire :rrd_uops_0_REG_br_mask, width: 8
  wire :rrd_uops_0_REG_br_tag, width: 3
  wire :rrd_uops_0_REG_ftq_idx, width: 4
  wire :rrd_uops_0_REG_edge_inst
  wire :rrd_uops_0_REG_pc_lob, width: 6
  wire :rrd_uops_0_REG_taken
  wire :rrd_uops_0_REG_imm_packed, width: 20
  wire :rrd_uops_0_REG_csr_addr, width: 12
  wire :rrd_uops_0_REG_rob_idx, width: 5
  wire :rrd_uops_0_REG_ldq_idx, width: 3
  wire :rrd_uops_0_REG_stq_idx, width: 3
  wire :rrd_uops_0_REG_rxq_idx, width: 2
  wire :rrd_uops_0_REG_pdst, width: 6
  wire :rrd_uops_0_REG_prs1, width: 6
  wire :rrd_uops_0_REG_prs2, width: 6
  wire :rrd_uops_0_REG_prs3, width: 6
  wire :rrd_uops_0_REG_ppred, width: 4
  wire :rrd_uops_0_REG_prs1_busy
  wire :rrd_uops_0_REG_prs2_busy
  wire :rrd_uops_0_REG_prs3_busy
  wire :rrd_uops_0_REG_ppred_busy
  wire :rrd_uops_0_REG_stale_pdst, width: 6
  wire :rrd_uops_0_REG_exception
  wire :rrd_uops_0_REG_exc_cause, width: 64
  wire :rrd_uops_0_REG_bypassable
  wire :rrd_uops_0_REG_mem_cmd, width: 5
  wire :rrd_uops_0_REG_mem_size, width: 2
  wire :rrd_uops_0_REG_mem_signed
  wire :rrd_uops_0_REG_is_fence
  wire :rrd_uops_0_REG_is_fencei
  wire :rrd_uops_0_REG_is_amo
  wire :rrd_uops_0_REG_uses_ldq
  wire :rrd_uops_0_REG_uses_stq
  wire :rrd_uops_0_REG_is_sys_pc2epc
  wire :rrd_uops_0_REG_is_unique
  wire :rrd_uops_0_REG_flush_on_commit
  wire :rrd_uops_0_REG_ldst_is_rs1
  wire :rrd_uops_0_REG_ldst, width: 6
  wire :rrd_uops_0_REG_lrs1, width: 6
  wire :rrd_uops_0_REG_lrs2, width: 6
  wire :rrd_uops_0_REG_lrs3, width: 6
  wire :rrd_uops_0_REG_ldst_val
  wire :rrd_uops_0_REG_dst_rtype, width: 2
  wire :rrd_uops_0_REG_lrs1_rtype, width: 2
  wire :rrd_uops_0_REG_lrs2_rtype, width: 2
  wire :rrd_uops_0_REG_frs3_en
  wire :rrd_uops_0_REG_fp_val
  wire :rrd_uops_0_REG_fp_single
  wire :rrd_uops_0_REG_xcpt_pf_if
  wire :rrd_uops_0_REG_xcpt_ae_if
  wire :rrd_uops_0_REG_xcpt_ma_if
  wire :rrd_uops_0_REG_bp_debug_if
  wire :rrd_uops_0_REG_bp_xcpt_if
  wire :rrd_uops_0_REG_debug_fsrc, width: 2
  wire :rrd_uops_0_REG_debug_tsrc, width: 2
  wire :rrd_valids_1_REG
  wire :rrd_uops_1_REG_uopc, width: 7
  wire :rrd_uops_1_REG_inst, width: 32
  wire :rrd_uops_1_REG_debug_inst, width: 32
  wire :rrd_uops_1_REG_is_rvc
  wire :rrd_uops_1_REG_debug_pc, width: 40
  wire :rrd_uops_1_REG_iq_type, width: 3
  wire :rrd_uops_1_REG_fu_code, width: 10
  wire :rrd_uops_1_REG_ctrl_br_type, width: 4
  wire :rrd_uops_1_REG_ctrl_op1_sel, width: 2
  wire :rrd_uops_1_REG_ctrl_op2_sel, width: 3
  wire :rrd_uops_1_REG_ctrl_imm_sel, width: 3
  wire :rrd_uops_1_REG_ctrl_op_fcn, width: 5
  wire :rrd_uops_1_REG_ctrl_fcn_dw
  wire :rrd_uops_1_REG_ctrl_csr_cmd, width: 3
  wire :rrd_uops_1_REG_ctrl_is_load
  wire :rrd_uops_1_REG_ctrl_is_sta
  wire :rrd_uops_1_REG_ctrl_is_std
  wire :rrd_uops_1_REG_iw_state, width: 2
  wire :rrd_uops_1_REG_is_br
  wire :rrd_uops_1_REG_is_jalr
  wire :rrd_uops_1_REG_is_jal
  wire :rrd_uops_1_REG_is_sfb
  wire :rrd_uops_1_REG_br_mask, width: 8
  wire :rrd_uops_1_REG_br_tag, width: 3
  wire :rrd_uops_1_REG_ftq_idx, width: 4
  wire :rrd_uops_1_REG_edge_inst
  wire :rrd_uops_1_REG_pc_lob, width: 6
  wire :rrd_uops_1_REG_taken
  wire :rrd_uops_1_REG_imm_packed, width: 20
  wire :rrd_uops_1_REG_csr_addr, width: 12
  wire :rrd_uops_1_REG_rob_idx, width: 5
  wire :rrd_uops_1_REG_ldq_idx, width: 3
  wire :rrd_uops_1_REG_stq_idx, width: 3
  wire :rrd_uops_1_REG_rxq_idx, width: 2
  wire :rrd_uops_1_REG_pdst, width: 6
  wire :rrd_uops_1_REG_prs1, width: 6
  wire :rrd_uops_1_REG_prs2, width: 6
  wire :rrd_uops_1_REG_prs3, width: 6
  wire :rrd_uops_1_REG_ppred, width: 4
  wire :rrd_uops_1_REG_prs1_busy
  wire :rrd_uops_1_REG_prs2_busy
  wire :rrd_uops_1_REG_prs3_busy
  wire :rrd_uops_1_REG_ppred_busy
  wire :rrd_uops_1_REG_stale_pdst, width: 6
  wire :rrd_uops_1_REG_exception
  wire :rrd_uops_1_REG_exc_cause, width: 64
  wire :rrd_uops_1_REG_bypassable
  wire :rrd_uops_1_REG_mem_cmd, width: 5
  wire :rrd_uops_1_REG_mem_size, width: 2
  wire :rrd_uops_1_REG_mem_signed
  wire :rrd_uops_1_REG_is_fence
  wire :rrd_uops_1_REG_is_fencei
  wire :rrd_uops_1_REG_is_amo
  wire :rrd_uops_1_REG_uses_ldq
  wire :rrd_uops_1_REG_uses_stq
  wire :rrd_uops_1_REG_is_sys_pc2epc
  wire :rrd_uops_1_REG_is_unique
  wire :rrd_uops_1_REG_flush_on_commit
  wire :rrd_uops_1_REG_ldst_is_rs1
  wire :rrd_uops_1_REG_ldst, width: 6
  wire :rrd_uops_1_REG_lrs1, width: 6
  wire :rrd_uops_1_REG_lrs2, width: 6
  wire :rrd_uops_1_REG_lrs3, width: 6
  wire :rrd_uops_1_REG_ldst_val
  wire :rrd_uops_1_REG_dst_rtype, width: 2
  wire :rrd_uops_1_REG_lrs1_rtype, width: 2
  wire :rrd_uops_1_REG_lrs2_rtype, width: 2
  wire :rrd_uops_1_REG_frs3_en
  wire :rrd_uops_1_REG_fp_val
  wire :rrd_uops_1_REG_fp_single
  wire :rrd_uops_1_REG_xcpt_pf_if
  wire :rrd_uops_1_REG_xcpt_ae_if
  wire :rrd_uops_1_REG_xcpt_ma_if
  wire :rrd_uops_1_REG_bp_debug_if
  wire :rrd_uops_1_REG_bp_xcpt_if
  wire :rrd_uops_1_REG_debug_fsrc, width: 2
  wire :rrd_uops_1_REG_debug_tsrc, width: 2
  wire :rrd_rs1_data_0_REG
  wire :rrd_rs2_data_0_REG
  wire :rrd_rs1_data_1_REG
  wire :rrd_rs2_data_1_REG
  wire :_GEN, width: 9
  wire :_GEN_0, width: 9
  wire :_GEN_1
  wire :_GEN_2
  wire :_GEN_3
  wire :_GEN_4
  wire :_GEN_5
  wire :_GEN_6
  wire :_GEN_7
  wire :_GEN_8
  wire :_GEN_9
  wire :_GEN_10

  instance :rrd_decode_unit, RegisterReadDecode1
  port :io_iss_valids_0 => [:rrd_decode_unit, :io_iss_valid]
  port :io_iss_uops_0_uopc => [:rrd_decode_unit, :io_iss_uop_uopc]
  port :io_iss_uops_0_inst => [:rrd_decode_unit, :io_iss_uop_inst]
  port :io_iss_uops_0_debug_inst => [:rrd_decode_unit, :io_iss_uop_debug_inst]
  port :io_iss_uops_0_is_rvc => [:rrd_decode_unit, :io_iss_uop_is_rvc]
  port :io_iss_uops_0_debug_pc => [:rrd_decode_unit, :io_iss_uop_debug_pc]
  port :io_iss_uops_0_iq_type => [:rrd_decode_unit, :io_iss_uop_iq_type]
  port :io_iss_uops_0_fu_code => [:rrd_decode_unit, :io_iss_uop_fu_code]
  port :io_iss_uops_0_iw_state => [:rrd_decode_unit, :io_iss_uop_iw_state]
  port :io_iss_uops_0_is_br => [:rrd_decode_unit, :io_iss_uop_is_br]
  port :io_iss_uops_0_is_jalr => [:rrd_decode_unit, :io_iss_uop_is_jalr]
  port :io_iss_uops_0_is_jal => [:rrd_decode_unit, :io_iss_uop_is_jal]
  port :io_iss_uops_0_is_sfb => [:rrd_decode_unit, :io_iss_uop_is_sfb]
  port :io_iss_uops_0_br_mask => [:rrd_decode_unit, :io_iss_uop_br_mask]
  port :io_iss_uops_0_br_tag => [:rrd_decode_unit, :io_iss_uop_br_tag]
  port :io_iss_uops_0_ftq_idx => [:rrd_decode_unit, :io_iss_uop_ftq_idx]
  port :io_iss_uops_0_edge_inst => [:rrd_decode_unit, :io_iss_uop_edge_inst]
  port :io_iss_uops_0_pc_lob => [:rrd_decode_unit, :io_iss_uop_pc_lob]
  port :io_iss_uops_0_taken => [:rrd_decode_unit, :io_iss_uop_taken]
  port :io_iss_uops_0_imm_packed => [:rrd_decode_unit, :io_iss_uop_imm_packed]
  port :io_iss_uops_0_csr_addr => [:rrd_decode_unit, :io_iss_uop_csr_addr]
  port :io_iss_uops_0_rob_idx => [:rrd_decode_unit, :io_iss_uop_rob_idx]
  port :io_iss_uops_0_ldq_idx => [:rrd_decode_unit, :io_iss_uop_ldq_idx]
  port :io_iss_uops_0_stq_idx => [:rrd_decode_unit, :io_iss_uop_stq_idx]
  port :io_iss_uops_0_rxq_idx => [:rrd_decode_unit, :io_iss_uop_rxq_idx]
  port :io_iss_uops_0_pdst => [:rrd_decode_unit, :io_iss_uop_pdst]
  port :io_iss_uops_0_prs1 => [:rrd_decode_unit, :io_iss_uop_prs1]
  port :io_iss_uops_0_prs2 => [:rrd_decode_unit, :io_iss_uop_prs2]
  port :io_iss_uops_0_prs3 => [:rrd_decode_unit, :io_iss_uop_prs3]
  port :io_iss_uops_0_ppred => [:rrd_decode_unit, :io_iss_uop_ppred]
  port :io_iss_uops_0_prs1_busy => [:rrd_decode_unit, :io_iss_uop_prs1_busy]
  port :io_iss_uops_0_prs2_busy => [:rrd_decode_unit, :io_iss_uop_prs2_busy]
  port :io_iss_uops_0_prs3_busy => [:rrd_decode_unit, :io_iss_uop_prs3_busy]
  port :io_iss_uops_0_ppred_busy => [:rrd_decode_unit, :io_iss_uop_ppred_busy]
  port :io_iss_uops_0_stale_pdst => [:rrd_decode_unit, :io_iss_uop_stale_pdst]
  port :io_iss_uops_0_exception => [:rrd_decode_unit, :io_iss_uop_exception]
  port :io_iss_uops_0_exc_cause => [:rrd_decode_unit, :io_iss_uop_exc_cause]
  port :io_iss_uops_0_bypassable => [:rrd_decode_unit, :io_iss_uop_bypassable]
  port :io_iss_uops_0_mem_cmd => [:rrd_decode_unit, :io_iss_uop_mem_cmd]
  port :io_iss_uops_0_mem_size => [:rrd_decode_unit, :io_iss_uop_mem_size]
  port :io_iss_uops_0_mem_signed => [:rrd_decode_unit, :io_iss_uop_mem_signed]
  port :io_iss_uops_0_is_fence => [:rrd_decode_unit, :io_iss_uop_is_fence]
  port :io_iss_uops_0_is_fencei => [:rrd_decode_unit, :io_iss_uop_is_fencei]
  port :io_iss_uops_0_is_amo => [:rrd_decode_unit, :io_iss_uop_is_amo]
  port :io_iss_uops_0_uses_ldq => [:rrd_decode_unit, :io_iss_uop_uses_ldq]
  port :io_iss_uops_0_uses_stq => [:rrd_decode_unit, :io_iss_uop_uses_stq]
  port :io_iss_uops_0_is_sys_pc2epc => [:rrd_decode_unit, :io_iss_uop_is_sys_pc2epc]
  port :io_iss_uops_0_is_unique => [:rrd_decode_unit, :io_iss_uop_is_unique]
  port :io_iss_uops_0_flush_on_commit => [:rrd_decode_unit, :io_iss_uop_flush_on_commit]
  port :io_iss_uops_0_ldst_is_rs1 => [:rrd_decode_unit, :io_iss_uop_ldst_is_rs1]
  port :io_iss_uops_0_ldst => [:rrd_decode_unit, :io_iss_uop_ldst]
  port :io_iss_uops_0_lrs1 => [:rrd_decode_unit, :io_iss_uop_lrs1]
  port :io_iss_uops_0_lrs2 => [:rrd_decode_unit, :io_iss_uop_lrs2]
  port :io_iss_uops_0_lrs3 => [:rrd_decode_unit, :io_iss_uop_lrs3]
  port :io_iss_uops_0_ldst_val => [:rrd_decode_unit, :io_iss_uop_ldst_val]
  port :io_iss_uops_0_dst_rtype => [:rrd_decode_unit, :io_iss_uop_dst_rtype]
  port :io_iss_uops_0_lrs1_rtype => [:rrd_decode_unit, :io_iss_uop_lrs1_rtype]
  port :io_iss_uops_0_lrs2_rtype => [:rrd_decode_unit, :io_iss_uop_lrs2_rtype]
  port :io_iss_uops_0_frs3_en => [:rrd_decode_unit, :io_iss_uop_frs3_en]
  port :io_iss_uops_0_fp_val => [:rrd_decode_unit, :io_iss_uop_fp_val]
  port :io_iss_uops_0_fp_single => [:rrd_decode_unit, :io_iss_uop_fp_single]
  port :io_iss_uops_0_xcpt_pf_if => [:rrd_decode_unit, :io_iss_uop_xcpt_pf_if]
  port :io_iss_uops_0_xcpt_ae_if => [:rrd_decode_unit, :io_iss_uop_xcpt_ae_if]
  port :io_iss_uops_0_xcpt_ma_if => [:rrd_decode_unit, :io_iss_uop_xcpt_ma_if]
  port :io_iss_uops_0_bp_debug_if => [:rrd_decode_unit, :io_iss_uop_bp_debug_if]
  port :io_iss_uops_0_bp_xcpt_if => [:rrd_decode_unit, :io_iss_uop_bp_xcpt_if]
  port :io_iss_uops_0_debug_fsrc => [:rrd_decode_unit, :io_iss_uop_debug_fsrc]
  port :io_iss_uops_0_debug_tsrc => [:rrd_decode_unit, :io_iss_uop_debug_tsrc]
  port [:rrd_decode_unit, :io_rrd_valid] => :_rrd_decode_unit_io_rrd_valid
  port [:rrd_decode_unit, :io_rrd_uop_uopc] => :_rrd_decode_unit_io_rrd_uop_uopc
  port [:rrd_decode_unit, :io_rrd_uop_inst] => :_rrd_decode_unit_io_rrd_uop_inst
  port [:rrd_decode_unit, :io_rrd_uop_debug_inst] => :_rrd_decode_unit_io_rrd_uop_debug_inst
  port [:rrd_decode_unit, :io_rrd_uop_is_rvc] => :_rrd_decode_unit_io_rrd_uop_is_rvc
  port [:rrd_decode_unit, :io_rrd_uop_debug_pc] => :_rrd_decode_unit_io_rrd_uop_debug_pc
  port [:rrd_decode_unit, :io_rrd_uop_iq_type] => :_rrd_decode_unit_io_rrd_uop_iq_type
  port [:rrd_decode_unit, :io_rrd_uop_fu_code] => :_rrd_decode_unit_io_rrd_uop_fu_code
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_br_type] => :_rrd_decode_unit_io_rrd_uop_ctrl_br_type
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_op1_sel] => :_rrd_decode_unit_io_rrd_uop_ctrl_op1_sel
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_op2_sel] => :_rrd_decode_unit_io_rrd_uop_ctrl_op2_sel
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_imm_sel] => :_rrd_decode_unit_io_rrd_uop_ctrl_imm_sel
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_op_fcn] => :_rrd_decode_unit_io_rrd_uop_ctrl_op_fcn
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_fcn_dw] => :_rrd_decode_unit_io_rrd_uop_ctrl_fcn_dw
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_csr_cmd] => :_rrd_decode_unit_io_rrd_uop_ctrl_csr_cmd
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_is_load] => :_rrd_decode_unit_io_rrd_uop_ctrl_is_load
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_is_sta] => :_rrd_decode_unit_io_rrd_uop_ctrl_is_sta
  port [:rrd_decode_unit, :io_rrd_uop_ctrl_is_std] => :_rrd_decode_unit_io_rrd_uop_ctrl_is_std
  port [:rrd_decode_unit, :io_rrd_uop_iw_state] => :_rrd_decode_unit_io_rrd_uop_iw_state
  port [:rrd_decode_unit, :io_rrd_uop_is_br] => :_rrd_decode_unit_io_rrd_uop_is_br
  port [:rrd_decode_unit, :io_rrd_uop_is_jalr] => :_rrd_decode_unit_io_rrd_uop_is_jalr
  port [:rrd_decode_unit, :io_rrd_uop_is_jal] => :_rrd_decode_unit_io_rrd_uop_is_jal
  port [:rrd_decode_unit, :io_rrd_uop_is_sfb] => :_rrd_decode_unit_io_rrd_uop_is_sfb
  port [:rrd_decode_unit, :io_rrd_uop_br_mask] => :_rrd_decode_unit_io_rrd_uop_br_mask
  port [:rrd_decode_unit, :io_rrd_uop_br_tag] => :_rrd_decode_unit_io_rrd_uop_br_tag
  port [:rrd_decode_unit, :io_rrd_uop_ftq_idx] => :_rrd_decode_unit_io_rrd_uop_ftq_idx
  port [:rrd_decode_unit, :io_rrd_uop_edge_inst] => :_rrd_decode_unit_io_rrd_uop_edge_inst
  port [:rrd_decode_unit, :io_rrd_uop_pc_lob] => :_rrd_decode_unit_io_rrd_uop_pc_lob
  port [:rrd_decode_unit, :io_rrd_uop_taken] => :_rrd_decode_unit_io_rrd_uop_taken
  port [:rrd_decode_unit, :io_rrd_uop_imm_packed] => :_rrd_decode_unit_io_rrd_uop_imm_packed
  port [:rrd_decode_unit, :io_rrd_uop_csr_addr] => :_rrd_decode_unit_io_rrd_uop_csr_addr
  port [:rrd_decode_unit, :io_rrd_uop_rob_idx] => :_rrd_decode_unit_io_rrd_uop_rob_idx
  port [:rrd_decode_unit, :io_rrd_uop_ldq_idx] => :_rrd_decode_unit_io_rrd_uop_ldq_idx
  port [:rrd_decode_unit, :io_rrd_uop_stq_idx] => :_rrd_decode_unit_io_rrd_uop_stq_idx
  port [:rrd_decode_unit, :io_rrd_uop_rxq_idx] => :_rrd_decode_unit_io_rrd_uop_rxq_idx
  port [:rrd_decode_unit, :io_rrd_uop_pdst] => :_rrd_decode_unit_io_rrd_uop_pdst
  port [:rrd_decode_unit, :io_rrd_uop_prs1] => :_rrd_decode_unit_io_rrd_uop_prs1
  port [:rrd_decode_unit, :io_rrd_uop_prs2] => :_rrd_decode_unit_io_rrd_uop_prs2
  port [:rrd_decode_unit, :io_rrd_uop_prs3] => :_rrd_decode_unit_io_rrd_uop_prs3
  port [:rrd_decode_unit, :io_rrd_uop_ppred] => :_rrd_decode_unit_io_rrd_uop_ppred
  port [:rrd_decode_unit, :io_rrd_uop_prs1_busy] => :_rrd_decode_unit_io_rrd_uop_prs1_busy
  port [:rrd_decode_unit, :io_rrd_uop_prs2_busy] => :_rrd_decode_unit_io_rrd_uop_prs2_busy
  port [:rrd_decode_unit, :io_rrd_uop_prs3_busy] => :_rrd_decode_unit_io_rrd_uop_prs3_busy
  port [:rrd_decode_unit, :io_rrd_uop_ppred_busy] => :_rrd_decode_unit_io_rrd_uop_ppred_busy
  port [:rrd_decode_unit, :io_rrd_uop_stale_pdst] => :_rrd_decode_unit_io_rrd_uop_stale_pdst
  port [:rrd_decode_unit, :io_rrd_uop_exception] => :_rrd_decode_unit_io_rrd_uop_exception
  port [:rrd_decode_unit, :io_rrd_uop_exc_cause] => :_rrd_decode_unit_io_rrd_uop_exc_cause
  port [:rrd_decode_unit, :io_rrd_uop_bypassable] => :_rrd_decode_unit_io_rrd_uop_bypassable
  port [:rrd_decode_unit, :io_rrd_uop_mem_cmd] => :_rrd_decode_unit_io_rrd_uop_mem_cmd
  port [:rrd_decode_unit, :io_rrd_uop_mem_size] => :_rrd_decode_unit_io_rrd_uop_mem_size
  port [:rrd_decode_unit, :io_rrd_uop_mem_signed] => :_rrd_decode_unit_io_rrd_uop_mem_signed
  port [:rrd_decode_unit, :io_rrd_uop_is_fence] => :_rrd_decode_unit_io_rrd_uop_is_fence
  port [:rrd_decode_unit, :io_rrd_uop_is_fencei] => :_rrd_decode_unit_io_rrd_uop_is_fencei
  port [:rrd_decode_unit, :io_rrd_uop_is_amo] => :_rrd_decode_unit_io_rrd_uop_is_amo
  port [:rrd_decode_unit, :io_rrd_uop_uses_ldq] => :_rrd_decode_unit_io_rrd_uop_uses_ldq
  port [:rrd_decode_unit, :io_rrd_uop_uses_stq] => :_rrd_decode_unit_io_rrd_uop_uses_stq
  port [:rrd_decode_unit, :io_rrd_uop_is_sys_pc2epc] => :_rrd_decode_unit_io_rrd_uop_is_sys_pc2epc
  port [:rrd_decode_unit, :io_rrd_uop_is_unique] => :_rrd_decode_unit_io_rrd_uop_is_unique
  port [:rrd_decode_unit, :io_rrd_uop_flush_on_commit] => :_rrd_decode_unit_io_rrd_uop_flush_on_commit
  port [:rrd_decode_unit, :io_rrd_uop_ldst_is_rs1] => :_rrd_decode_unit_io_rrd_uop_ldst_is_rs1
  port [:rrd_decode_unit, :io_rrd_uop_ldst] => :_rrd_decode_unit_io_rrd_uop_ldst
  port [:rrd_decode_unit, :io_rrd_uop_lrs1] => :_rrd_decode_unit_io_rrd_uop_lrs1
  port [:rrd_decode_unit, :io_rrd_uop_lrs2] => :_rrd_decode_unit_io_rrd_uop_lrs2
  port [:rrd_decode_unit, :io_rrd_uop_lrs3] => :_rrd_decode_unit_io_rrd_uop_lrs3
  port [:rrd_decode_unit, :io_rrd_uop_ldst_val] => :_rrd_decode_unit_io_rrd_uop_ldst_val
  port [:rrd_decode_unit, :io_rrd_uop_dst_rtype] => :_rrd_decode_unit_io_rrd_uop_dst_rtype
  port [:rrd_decode_unit, :io_rrd_uop_lrs1_rtype] => :_rrd_decode_unit_io_rrd_uop_lrs1_rtype
  port [:rrd_decode_unit, :io_rrd_uop_lrs2_rtype] => :_rrd_decode_unit_io_rrd_uop_lrs2_rtype
  port [:rrd_decode_unit, :io_rrd_uop_frs3_en] => :_rrd_decode_unit_io_rrd_uop_frs3_en
  port [:rrd_decode_unit, :io_rrd_uop_fp_val] => :_rrd_decode_unit_io_rrd_uop_fp_val
  port [:rrd_decode_unit, :io_rrd_uop_fp_single] => :_rrd_decode_unit_io_rrd_uop_fp_single
  port [:rrd_decode_unit, :io_rrd_uop_xcpt_pf_if] => :_rrd_decode_unit_io_rrd_uop_xcpt_pf_if
  port [:rrd_decode_unit, :io_rrd_uop_xcpt_ae_if] => :_rrd_decode_unit_io_rrd_uop_xcpt_ae_if
  port [:rrd_decode_unit, :io_rrd_uop_xcpt_ma_if] => :_rrd_decode_unit_io_rrd_uop_xcpt_ma_if
  port [:rrd_decode_unit, :io_rrd_uop_bp_debug_if] => :_rrd_decode_unit_io_rrd_uop_bp_debug_if
  port [:rrd_decode_unit, :io_rrd_uop_bp_xcpt_if] => :_rrd_decode_unit_io_rrd_uop_bp_xcpt_if
  port [:rrd_decode_unit, :io_rrd_uop_debug_fsrc] => :_rrd_decode_unit_io_rrd_uop_debug_fsrc
  port [:rrd_decode_unit, :io_rrd_uop_debug_tsrc] => :_rrd_decode_unit_io_rrd_uop_debug_tsrc

  instance :rrd_decode_unit_1, RegisterReadDecode2
  port :io_iss_valids_1 => [:rrd_decode_unit_1, :io_iss_valid]
  port :io_iss_uops_1_uopc => [:rrd_decode_unit_1, :io_iss_uop_uopc]
  port :io_iss_uops_1_inst => [:rrd_decode_unit_1, :io_iss_uop_inst]
  port :io_iss_uops_1_debug_inst => [:rrd_decode_unit_1, :io_iss_uop_debug_inst]
  port :io_iss_uops_1_is_rvc => [:rrd_decode_unit_1, :io_iss_uop_is_rvc]
  port :io_iss_uops_1_debug_pc => [:rrd_decode_unit_1, :io_iss_uop_debug_pc]
  port :io_iss_uops_1_iq_type => [:rrd_decode_unit_1, :io_iss_uop_iq_type]
  port :io_iss_uops_1_fu_code => [:rrd_decode_unit_1, :io_iss_uop_fu_code]
  port :io_iss_uops_1_iw_state => [:rrd_decode_unit_1, :io_iss_uop_iw_state]
  port :io_iss_uops_1_is_br => [:rrd_decode_unit_1, :io_iss_uop_is_br]
  port :io_iss_uops_1_is_jalr => [:rrd_decode_unit_1, :io_iss_uop_is_jalr]
  port :io_iss_uops_1_is_jal => [:rrd_decode_unit_1, :io_iss_uop_is_jal]
  port :io_iss_uops_1_is_sfb => [:rrd_decode_unit_1, :io_iss_uop_is_sfb]
  port :io_iss_uops_1_br_mask => [:rrd_decode_unit_1, :io_iss_uop_br_mask]
  port :io_iss_uops_1_br_tag => [:rrd_decode_unit_1, :io_iss_uop_br_tag]
  port :io_iss_uops_1_ftq_idx => [:rrd_decode_unit_1, :io_iss_uop_ftq_idx]
  port :io_iss_uops_1_edge_inst => [:rrd_decode_unit_1, :io_iss_uop_edge_inst]
  port :io_iss_uops_1_pc_lob => [:rrd_decode_unit_1, :io_iss_uop_pc_lob]
  port :io_iss_uops_1_taken => [:rrd_decode_unit_1, :io_iss_uop_taken]
  port :io_iss_uops_1_imm_packed => [:rrd_decode_unit_1, :io_iss_uop_imm_packed]
  port :io_iss_uops_1_csr_addr => [:rrd_decode_unit_1, :io_iss_uop_csr_addr]
  port :io_iss_uops_1_rob_idx => [:rrd_decode_unit_1, :io_iss_uop_rob_idx]
  port :io_iss_uops_1_ldq_idx => [:rrd_decode_unit_1, :io_iss_uop_ldq_idx]
  port :io_iss_uops_1_stq_idx => [:rrd_decode_unit_1, :io_iss_uop_stq_idx]
  port :io_iss_uops_1_rxq_idx => [:rrd_decode_unit_1, :io_iss_uop_rxq_idx]
  port :io_iss_uops_1_pdst => [:rrd_decode_unit_1, :io_iss_uop_pdst]
  port :io_iss_uops_1_prs1 => [:rrd_decode_unit_1, :io_iss_uop_prs1]
  port :io_iss_uops_1_prs2 => [:rrd_decode_unit_1, :io_iss_uop_prs2]
  port :io_iss_uops_1_prs3 => [:rrd_decode_unit_1, :io_iss_uop_prs3]
  port :io_iss_uops_1_ppred => [:rrd_decode_unit_1, :io_iss_uop_ppred]
  port :io_iss_uops_1_prs1_busy => [:rrd_decode_unit_1, :io_iss_uop_prs1_busy]
  port :io_iss_uops_1_prs2_busy => [:rrd_decode_unit_1, :io_iss_uop_prs2_busy]
  port :io_iss_uops_1_prs3_busy => [:rrd_decode_unit_1, :io_iss_uop_prs3_busy]
  port :io_iss_uops_1_ppred_busy => [:rrd_decode_unit_1, :io_iss_uop_ppred_busy]
  port :io_iss_uops_1_stale_pdst => [:rrd_decode_unit_1, :io_iss_uop_stale_pdst]
  port :io_iss_uops_1_exception => [:rrd_decode_unit_1, :io_iss_uop_exception]
  port :io_iss_uops_1_exc_cause => [:rrd_decode_unit_1, :io_iss_uop_exc_cause]
  port :io_iss_uops_1_bypassable => [:rrd_decode_unit_1, :io_iss_uop_bypassable]
  port :io_iss_uops_1_mem_cmd => [:rrd_decode_unit_1, :io_iss_uop_mem_cmd]
  port :io_iss_uops_1_mem_size => [:rrd_decode_unit_1, :io_iss_uop_mem_size]
  port :io_iss_uops_1_mem_signed => [:rrd_decode_unit_1, :io_iss_uop_mem_signed]
  port :io_iss_uops_1_is_fence => [:rrd_decode_unit_1, :io_iss_uop_is_fence]
  port :io_iss_uops_1_is_fencei => [:rrd_decode_unit_1, :io_iss_uop_is_fencei]
  port :io_iss_uops_1_is_amo => [:rrd_decode_unit_1, :io_iss_uop_is_amo]
  port :io_iss_uops_1_uses_ldq => [:rrd_decode_unit_1, :io_iss_uop_uses_ldq]
  port :io_iss_uops_1_uses_stq => [:rrd_decode_unit_1, :io_iss_uop_uses_stq]
  port :io_iss_uops_1_is_sys_pc2epc => [:rrd_decode_unit_1, :io_iss_uop_is_sys_pc2epc]
  port :io_iss_uops_1_is_unique => [:rrd_decode_unit_1, :io_iss_uop_is_unique]
  port :io_iss_uops_1_flush_on_commit => [:rrd_decode_unit_1, :io_iss_uop_flush_on_commit]
  port :io_iss_uops_1_ldst_is_rs1 => [:rrd_decode_unit_1, :io_iss_uop_ldst_is_rs1]
  port :io_iss_uops_1_ldst => [:rrd_decode_unit_1, :io_iss_uop_ldst]
  port :io_iss_uops_1_lrs1 => [:rrd_decode_unit_1, :io_iss_uop_lrs1]
  port :io_iss_uops_1_lrs2 => [:rrd_decode_unit_1, :io_iss_uop_lrs2]
  port :io_iss_uops_1_lrs3 => [:rrd_decode_unit_1, :io_iss_uop_lrs3]
  port :io_iss_uops_1_ldst_val => [:rrd_decode_unit_1, :io_iss_uop_ldst_val]
  port :io_iss_uops_1_dst_rtype => [:rrd_decode_unit_1, :io_iss_uop_dst_rtype]
  port :io_iss_uops_1_lrs1_rtype => [:rrd_decode_unit_1, :io_iss_uop_lrs1_rtype]
  port :io_iss_uops_1_lrs2_rtype => [:rrd_decode_unit_1, :io_iss_uop_lrs2_rtype]
  port :io_iss_uops_1_frs3_en => [:rrd_decode_unit_1, :io_iss_uop_frs3_en]
  port :io_iss_uops_1_fp_val => [:rrd_decode_unit_1, :io_iss_uop_fp_val]
  port :io_iss_uops_1_fp_single => [:rrd_decode_unit_1, :io_iss_uop_fp_single]
  port :io_iss_uops_1_xcpt_pf_if => [:rrd_decode_unit_1, :io_iss_uop_xcpt_pf_if]
  port :io_iss_uops_1_xcpt_ae_if => [:rrd_decode_unit_1, :io_iss_uop_xcpt_ae_if]
  port :io_iss_uops_1_xcpt_ma_if => [:rrd_decode_unit_1, :io_iss_uop_xcpt_ma_if]
  port :io_iss_uops_1_bp_debug_if => [:rrd_decode_unit_1, :io_iss_uop_bp_debug_if]
  port :io_iss_uops_1_bp_xcpt_if => [:rrd_decode_unit_1, :io_iss_uop_bp_xcpt_if]
  port :io_iss_uops_1_debug_fsrc => [:rrd_decode_unit_1, :io_iss_uop_debug_fsrc]
  port :io_iss_uops_1_debug_tsrc => [:rrd_decode_unit_1, :io_iss_uop_debug_tsrc]
  port [:rrd_decode_unit_1, :io_rrd_valid] => :_rrd_decode_unit_1_io_rrd_valid
  port [:rrd_decode_unit_1, :io_rrd_uop_uopc] => :_rrd_decode_unit_1_io_rrd_uop_uopc
  port [:rrd_decode_unit_1, :io_rrd_uop_inst] => :_rrd_decode_unit_1_io_rrd_uop_inst
  port [:rrd_decode_unit_1, :io_rrd_uop_debug_inst] => :_rrd_decode_unit_1_io_rrd_uop_debug_inst
  port [:rrd_decode_unit_1, :io_rrd_uop_is_rvc] => :_rrd_decode_unit_1_io_rrd_uop_is_rvc
  port [:rrd_decode_unit_1, :io_rrd_uop_debug_pc] => :_rrd_decode_unit_1_io_rrd_uop_debug_pc
  port [:rrd_decode_unit_1, :io_rrd_uop_iq_type] => :_rrd_decode_unit_1_io_rrd_uop_iq_type
  port [:rrd_decode_unit_1, :io_rrd_uop_fu_code] => :_rrd_decode_unit_1_io_rrd_uop_fu_code
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_br_type] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_br_type
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_op1_sel] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_op1_sel
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_op2_sel] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_op2_sel
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_imm_sel] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_imm_sel
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_op_fcn] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_op_fcn
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_fcn_dw] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_fcn_dw
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_csr_cmd] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_csr_cmd
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_is_load] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_is_load
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_is_sta] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_is_sta
  port [:rrd_decode_unit_1, :io_rrd_uop_ctrl_is_std] => :_rrd_decode_unit_1_io_rrd_uop_ctrl_is_std
  port [:rrd_decode_unit_1, :io_rrd_uop_iw_state] => :_rrd_decode_unit_1_io_rrd_uop_iw_state
  port [:rrd_decode_unit_1, :io_rrd_uop_is_br] => :_rrd_decode_unit_1_io_rrd_uop_is_br
  port [:rrd_decode_unit_1, :io_rrd_uop_is_jalr] => :_rrd_decode_unit_1_io_rrd_uop_is_jalr
  port [:rrd_decode_unit_1, :io_rrd_uop_is_jal] => :_rrd_decode_unit_1_io_rrd_uop_is_jal
  port [:rrd_decode_unit_1, :io_rrd_uop_is_sfb] => :_rrd_decode_unit_1_io_rrd_uop_is_sfb
  port [:rrd_decode_unit_1, :io_rrd_uop_br_mask] => :_rrd_decode_unit_1_io_rrd_uop_br_mask
  port [:rrd_decode_unit_1, :io_rrd_uop_br_tag] => :_rrd_decode_unit_1_io_rrd_uop_br_tag
  port [:rrd_decode_unit_1, :io_rrd_uop_ftq_idx] => :_rrd_decode_unit_1_io_rrd_uop_ftq_idx
  port [:rrd_decode_unit_1, :io_rrd_uop_edge_inst] => :_rrd_decode_unit_1_io_rrd_uop_edge_inst
  port [:rrd_decode_unit_1, :io_rrd_uop_pc_lob] => :_rrd_decode_unit_1_io_rrd_uop_pc_lob
  port [:rrd_decode_unit_1, :io_rrd_uop_taken] => :_rrd_decode_unit_1_io_rrd_uop_taken
  port [:rrd_decode_unit_1, :io_rrd_uop_imm_packed] => :_rrd_decode_unit_1_io_rrd_uop_imm_packed
  port [:rrd_decode_unit_1, :io_rrd_uop_csr_addr] => :_rrd_decode_unit_1_io_rrd_uop_csr_addr
  port [:rrd_decode_unit_1, :io_rrd_uop_rob_idx] => :_rrd_decode_unit_1_io_rrd_uop_rob_idx
  port [:rrd_decode_unit_1, :io_rrd_uop_ldq_idx] => :_rrd_decode_unit_1_io_rrd_uop_ldq_idx
  port [:rrd_decode_unit_1, :io_rrd_uop_stq_idx] => :_rrd_decode_unit_1_io_rrd_uop_stq_idx
  port [:rrd_decode_unit_1, :io_rrd_uop_rxq_idx] => :_rrd_decode_unit_1_io_rrd_uop_rxq_idx
  port [:rrd_decode_unit_1, :io_rrd_uop_pdst] => :_rrd_decode_unit_1_io_rrd_uop_pdst
  port [:rrd_decode_unit_1, :io_rrd_uop_prs1] => :_rrd_decode_unit_1_io_rrd_uop_prs1
  port [:rrd_decode_unit_1, :io_rrd_uop_prs2] => :_rrd_decode_unit_1_io_rrd_uop_prs2
  port [:rrd_decode_unit_1, :io_rrd_uop_prs3] => :_rrd_decode_unit_1_io_rrd_uop_prs3
  port [:rrd_decode_unit_1, :io_rrd_uop_ppred] => :_rrd_decode_unit_1_io_rrd_uop_ppred
  port [:rrd_decode_unit_1, :io_rrd_uop_prs1_busy] => :_rrd_decode_unit_1_io_rrd_uop_prs1_busy
  port [:rrd_decode_unit_1, :io_rrd_uop_prs2_busy] => :_rrd_decode_unit_1_io_rrd_uop_prs2_busy
  port [:rrd_decode_unit_1, :io_rrd_uop_prs3_busy] => :_rrd_decode_unit_1_io_rrd_uop_prs3_busy
  port [:rrd_decode_unit_1, :io_rrd_uop_ppred_busy] => :_rrd_decode_unit_1_io_rrd_uop_ppred_busy
  port [:rrd_decode_unit_1, :io_rrd_uop_stale_pdst] => :_rrd_decode_unit_1_io_rrd_uop_stale_pdst
  port [:rrd_decode_unit_1, :io_rrd_uop_exception] => :_rrd_decode_unit_1_io_rrd_uop_exception
  port [:rrd_decode_unit_1, :io_rrd_uop_exc_cause] => :_rrd_decode_unit_1_io_rrd_uop_exc_cause
  port [:rrd_decode_unit_1, :io_rrd_uop_bypassable] => :_rrd_decode_unit_1_io_rrd_uop_bypassable
  port [:rrd_decode_unit_1, :io_rrd_uop_mem_cmd] => :_rrd_decode_unit_1_io_rrd_uop_mem_cmd
  port [:rrd_decode_unit_1, :io_rrd_uop_mem_size] => :_rrd_decode_unit_1_io_rrd_uop_mem_size
  port [:rrd_decode_unit_1, :io_rrd_uop_mem_signed] => :_rrd_decode_unit_1_io_rrd_uop_mem_signed
  port [:rrd_decode_unit_1, :io_rrd_uop_is_fence] => :_rrd_decode_unit_1_io_rrd_uop_is_fence
  port [:rrd_decode_unit_1, :io_rrd_uop_is_fencei] => :_rrd_decode_unit_1_io_rrd_uop_is_fencei
  port [:rrd_decode_unit_1, :io_rrd_uop_is_amo] => :_rrd_decode_unit_1_io_rrd_uop_is_amo
  port [:rrd_decode_unit_1, :io_rrd_uop_uses_ldq] => :_rrd_decode_unit_1_io_rrd_uop_uses_ldq
  port [:rrd_decode_unit_1, :io_rrd_uop_uses_stq] => :_rrd_decode_unit_1_io_rrd_uop_uses_stq
  port [:rrd_decode_unit_1, :io_rrd_uop_is_sys_pc2epc] => :_rrd_decode_unit_1_io_rrd_uop_is_sys_pc2epc
  port [:rrd_decode_unit_1, :io_rrd_uop_is_unique] => :_rrd_decode_unit_1_io_rrd_uop_is_unique
  port [:rrd_decode_unit_1, :io_rrd_uop_flush_on_commit] => :_rrd_decode_unit_1_io_rrd_uop_flush_on_commit
  port [:rrd_decode_unit_1, :io_rrd_uop_ldst_is_rs1] => :_rrd_decode_unit_1_io_rrd_uop_ldst_is_rs1
  port [:rrd_decode_unit_1, :io_rrd_uop_ldst] => :_rrd_decode_unit_1_io_rrd_uop_ldst
  port [:rrd_decode_unit_1, :io_rrd_uop_lrs1] => :_rrd_decode_unit_1_io_rrd_uop_lrs1
  port [:rrd_decode_unit_1, :io_rrd_uop_lrs2] => :_rrd_decode_unit_1_io_rrd_uop_lrs2
  port [:rrd_decode_unit_1, :io_rrd_uop_lrs3] => :_rrd_decode_unit_1_io_rrd_uop_lrs3
  port [:rrd_decode_unit_1, :io_rrd_uop_ldst_val] => :_rrd_decode_unit_1_io_rrd_uop_ldst_val
  port [:rrd_decode_unit_1, :io_rrd_uop_dst_rtype] => :_rrd_decode_unit_1_io_rrd_uop_dst_rtype
  port [:rrd_decode_unit_1, :io_rrd_uop_lrs1_rtype] => :_rrd_decode_unit_1_io_rrd_uop_lrs1_rtype
  port [:rrd_decode_unit_1, :io_rrd_uop_lrs2_rtype] => :_rrd_decode_unit_1_io_rrd_uop_lrs2_rtype
  port [:rrd_decode_unit_1, :io_rrd_uop_frs3_en] => :_rrd_decode_unit_1_io_rrd_uop_frs3_en
  port [:rrd_decode_unit_1, :io_rrd_uop_fp_val] => :_rrd_decode_unit_1_io_rrd_uop_fp_val
  port [:rrd_decode_unit_1, :io_rrd_uop_fp_single] => :_rrd_decode_unit_1_io_rrd_uop_fp_single
  port [:rrd_decode_unit_1, :io_rrd_uop_xcpt_pf_if] => :_rrd_decode_unit_1_io_rrd_uop_xcpt_pf_if
  port [:rrd_decode_unit_1, :io_rrd_uop_xcpt_ae_if] => :_rrd_decode_unit_1_io_rrd_uop_xcpt_ae_if
  port [:rrd_decode_unit_1, :io_rrd_uop_xcpt_ma_if] => :_rrd_decode_unit_1_io_rrd_uop_xcpt_ma_if
  port [:rrd_decode_unit_1, :io_rrd_uop_bp_debug_if] => :_rrd_decode_unit_1_io_rrd_uop_bp_debug_if
  port [:rrd_decode_unit_1, :io_rrd_uop_bp_xcpt_if] => :_rrd_decode_unit_1_io_rrd_uop_bp_xcpt_if
  port [:rrd_decode_unit_1, :io_rrd_uop_debug_fsrc] => :_rrd_decode_unit_1_io_rrd_uop_debug_fsrc
  port [:rrd_decode_unit_1, :io_rrd_uop_debug_tsrc] => :_rrd_decode_unit_1_io_rrd_uop_debug_tsrc

  sequential clock: :clock do
    exe_reg_valids_0 <= mux(reset, lit(0, width: 1), ((~reduce_or(_GEN)) & rrd_valids_0_REG))
    exe_reg_valids_1 <= mux(reset, lit(0, width: 1), ((~reduce_or(_GEN_0)) & rrd_valids_1_REG))
    exe_reg_uops_0_uopc <= mux(reduce_or(_GEN), lit(0, width: 7), rrd_uops_0_REG_uopc)
    exe_reg_uops_0_inst <= mux(reduce_or(_GEN), lit(0, width: 32), rrd_uops_0_REG_inst)
    exe_reg_uops_0_debug_inst <= mux(reduce_or(_GEN), lit(0, width: 32), rrd_uops_0_REG_debug_inst)
    exe_reg_uops_0_is_rvc <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_rvc)
    exe_reg_uops_0_debug_pc <= mux(reduce_or(_GEN), lit(0, width: 40), rrd_uops_0_REG_debug_pc)
    exe_reg_uops_0_iq_type <= mux(reduce_or(_GEN), lit(0, width: 3), rrd_uops_0_REG_iq_type)
    exe_reg_uops_0_fu_code <= mux(reduce_or(_GEN), lit(0, width: 10), rrd_uops_0_REG_fu_code)
    exe_reg_uops_0_ctrl_br_type <= mux(reduce_or(_GEN), lit(0, width: 4), rrd_uops_0_REG_ctrl_br_type)
    exe_reg_uops_0_ctrl_op1_sel <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_ctrl_op1_sel)
    exe_reg_uops_0_ctrl_op2_sel <= mux(reduce_or(_GEN), lit(0, width: 3), rrd_uops_0_REG_ctrl_op2_sel)
    exe_reg_uops_0_ctrl_imm_sel <= mux(reduce_or(_GEN), lit(0, width: 3), rrd_uops_0_REG_ctrl_imm_sel)
    exe_reg_uops_0_ctrl_op_fcn <= mux(reduce_or(_GEN), lit(0, width: 5), rrd_uops_0_REG_ctrl_op_fcn)
    exe_reg_uops_0_ctrl_fcn_dw <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_ctrl_fcn_dw)
    exe_reg_uops_0_ctrl_csr_cmd <= mux(reduce_or(_GEN), lit(0, width: 3), rrd_uops_0_REG_ctrl_csr_cmd)
    exe_reg_uops_0_ctrl_is_load <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_ctrl_is_load)
    exe_reg_uops_0_ctrl_is_sta <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_ctrl_is_sta)
    exe_reg_uops_0_ctrl_is_std <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_ctrl_is_std)
    exe_reg_uops_0_iw_state <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_iw_state)
    exe_reg_uops_0_is_br <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_br)
    exe_reg_uops_0_is_jalr <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_jalr)
    exe_reg_uops_0_is_jal <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_jal)
    exe_reg_uops_0_is_sfb <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_sfb)
    exe_reg_uops_0_br_mask <= (rrd_uops_0_REG_br_mask & (~io_brupdate_b1_resolve_mask))
    exe_reg_uops_0_br_tag <= mux(reduce_or(_GEN), lit(0, width: 3), rrd_uops_0_REG_br_tag)
    exe_reg_uops_0_ftq_idx <= mux(reduce_or(_GEN), lit(0, width: 4), rrd_uops_0_REG_ftq_idx)
    exe_reg_uops_0_edge_inst <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_edge_inst)
    exe_reg_uops_0_pc_lob <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_pc_lob)
    exe_reg_uops_0_taken <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_taken)
    exe_reg_uops_0_imm_packed <= mux(reduce_or(_GEN), lit(0, width: 20), rrd_uops_0_REG_imm_packed)
    exe_reg_uops_0_csr_addr <= mux(reduce_or(_GEN), lit(0, width: 12), rrd_uops_0_REG_csr_addr)
    exe_reg_uops_0_rob_idx <= mux(reduce_or(_GEN), lit(0, width: 5), rrd_uops_0_REG_rob_idx)
    exe_reg_uops_0_ldq_idx <= mux(reduce_or(_GEN), lit(0, width: 3), rrd_uops_0_REG_ldq_idx)
    exe_reg_uops_0_stq_idx <= mux(reduce_or(_GEN), lit(0, width: 3), rrd_uops_0_REG_stq_idx)
    exe_reg_uops_0_rxq_idx <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_rxq_idx)
    exe_reg_uops_0_pdst <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_pdst)
    exe_reg_uops_0_prs1 <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_prs1)
    exe_reg_uops_0_prs2 <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_prs2)
    exe_reg_uops_0_prs3 <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_prs3)
    exe_reg_uops_0_ppred <= mux(reduce_or(_GEN), lit(0, width: 4), rrd_uops_0_REG_ppred)
    exe_reg_uops_0_prs1_busy <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_prs1_busy)
    exe_reg_uops_0_prs2_busy <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_prs2_busy)
    exe_reg_uops_0_prs3_busy <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_prs3_busy)
    exe_reg_uops_0_ppred_busy <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_ppred_busy)
    exe_reg_uops_0_stale_pdst <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_stale_pdst)
    exe_reg_uops_0_exception <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_exception)
    exe_reg_uops_0_exc_cause <= mux(reduce_or(_GEN), lit(0, width: 64), rrd_uops_0_REG_exc_cause)
    exe_reg_uops_0_bypassable <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_bypassable)
    exe_reg_uops_0_mem_cmd <= mux(reduce_or(_GEN), lit(0, width: 5), rrd_uops_0_REG_mem_cmd)
    exe_reg_uops_0_mem_size <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_mem_size)
    exe_reg_uops_0_mem_signed <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_mem_signed)
    exe_reg_uops_0_is_fence <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_fence)
    exe_reg_uops_0_is_fencei <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_fencei)
    exe_reg_uops_0_is_amo <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_amo)
    exe_reg_uops_0_uses_ldq <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_uses_ldq)
    exe_reg_uops_0_uses_stq <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_uses_stq)
    exe_reg_uops_0_is_sys_pc2epc <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_sys_pc2epc)
    exe_reg_uops_0_is_unique <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_is_unique)
    exe_reg_uops_0_flush_on_commit <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_flush_on_commit)
    exe_reg_uops_0_ldst_is_rs1 <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_ldst_is_rs1)
    exe_reg_uops_0_ldst <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_ldst)
    exe_reg_uops_0_lrs1 <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_lrs1)
    exe_reg_uops_0_lrs2 <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_lrs2)
    exe_reg_uops_0_lrs3 <= mux(reduce_or(_GEN), lit(0, width: 6), rrd_uops_0_REG_lrs3)
    exe_reg_uops_0_ldst_val <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_ldst_val)
    exe_reg_uops_0_dst_rtype <= mux(reduce_or(_GEN), lit(2, width: 2), rrd_uops_0_REG_dst_rtype)
    exe_reg_uops_0_lrs1_rtype <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_lrs1_rtype)
    exe_reg_uops_0_lrs2_rtype <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_lrs2_rtype)
    exe_reg_uops_0_frs3_en <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_frs3_en)
    exe_reg_uops_0_fp_val <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_fp_val)
    exe_reg_uops_0_fp_single <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_fp_single)
    exe_reg_uops_0_xcpt_pf_if <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_xcpt_pf_if)
    exe_reg_uops_0_xcpt_ae_if <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_xcpt_ae_if)
    exe_reg_uops_0_xcpt_ma_if <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_xcpt_ma_if)
    exe_reg_uops_0_bp_debug_if <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_bp_debug_if)
    exe_reg_uops_0_bp_xcpt_if <= ((~reduce_or(_GEN)) & rrd_uops_0_REG_bp_xcpt_if)
    exe_reg_uops_0_debug_fsrc <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_debug_fsrc)
    exe_reg_uops_0_debug_tsrc <= mux(reduce_or(_GEN), lit(0, width: 2), rrd_uops_0_REG_debug_tsrc)
    exe_reg_uops_1_uopc <= mux(reduce_or(_GEN_0), lit(0, width: 7), rrd_uops_1_REG_uopc)
    exe_reg_uops_1_inst <= mux(reduce_or(_GEN_0), lit(0, width: 32), rrd_uops_1_REG_inst)
    exe_reg_uops_1_debug_inst <= mux(reduce_or(_GEN_0), lit(0, width: 32), rrd_uops_1_REG_debug_inst)
    exe_reg_uops_1_is_rvc <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_rvc)
    exe_reg_uops_1_debug_pc <= mux(reduce_or(_GEN_0), lit(0, width: 40), rrd_uops_1_REG_debug_pc)
    exe_reg_uops_1_iq_type <= mux(reduce_or(_GEN_0), lit(0, width: 3), rrd_uops_1_REG_iq_type)
    exe_reg_uops_1_fu_code <= mux(reduce_or(_GEN_0), lit(0, width: 10), rrd_uops_1_REG_fu_code)
    exe_reg_uops_1_ctrl_br_type <= mux(reduce_or(_GEN_0), lit(0, width: 4), rrd_uops_1_REG_ctrl_br_type)
    exe_reg_uops_1_ctrl_op1_sel <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_ctrl_op1_sel)
    exe_reg_uops_1_ctrl_op2_sel <= mux(reduce_or(_GEN_0), lit(0, width: 3), rrd_uops_1_REG_ctrl_op2_sel)
    exe_reg_uops_1_ctrl_imm_sel <= mux(reduce_or(_GEN_0), lit(0, width: 3), rrd_uops_1_REG_ctrl_imm_sel)
    exe_reg_uops_1_ctrl_op_fcn <= mux(reduce_or(_GEN_0), lit(0, width: 5), rrd_uops_1_REG_ctrl_op_fcn)
    exe_reg_uops_1_ctrl_fcn_dw <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_ctrl_fcn_dw)
    exe_reg_uops_1_ctrl_csr_cmd <= mux(reduce_or(_GEN_0), lit(0, width: 3), rrd_uops_1_REG_ctrl_csr_cmd)
    exe_reg_uops_1_ctrl_is_load <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_ctrl_is_load)
    exe_reg_uops_1_ctrl_is_sta <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_ctrl_is_sta)
    exe_reg_uops_1_ctrl_is_std <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_ctrl_is_std)
    exe_reg_uops_1_iw_state <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_iw_state)
    exe_reg_uops_1_is_br <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_br)
    exe_reg_uops_1_is_jalr <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_jalr)
    exe_reg_uops_1_is_jal <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_jal)
    exe_reg_uops_1_is_sfb <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_sfb)
    exe_reg_uops_1_br_mask <= (rrd_uops_1_REG_br_mask & (~io_brupdate_b1_resolve_mask))
    exe_reg_uops_1_br_tag <= mux(reduce_or(_GEN_0), lit(0, width: 3), rrd_uops_1_REG_br_tag)
    exe_reg_uops_1_ftq_idx <= mux(reduce_or(_GEN_0), lit(0, width: 4), rrd_uops_1_REG_ftq_idx)
    exe_reg_uops_1_edge_inst <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_edge_inst)
    exe_reg_uops_1_pc_lob <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_pc_lob)
    exe_reg_uops_1_taken <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_taken)
    exe_reg_uops_1_imm_packed <= mux(reduce_or(_GEN_0), lit(0, width: 20), rrd_uops_1_REG_imm_packed)
    exe_reg_uops_1_csr_addr <= mux(reduce_or(_GEN_0), lit(0, width: 12), rrd_uops_1_REG_csr_addr)
    exe_reg_uops_1_rob_idx <= mux(reduce_or(_GEN_0), lit(0, width: 5), rrd_uops_1_REG_rob_idx)
    exe_reg_uops_1_ldq_idx <= mux(reduce_or(_GEN_0), lit(0, width: 3), rrd_uops_1_REG_ldq_idx)
    exe_reg_uops_1_stq_idx <= mux(reduce_or(_GEN_0), lit(0, width: 3), rrd_uops_1_REG_stq_idx)
    exe_reg_uops_1_rxq_idx <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_rxq_idx)
    exe_reg_uops_1_pdst <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_pdst)
    exe_reg_uops_1_prs1 <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_prs1)
    exe_reg_uops_1_prs2 <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_prs2)
    exe_reg_uops_1_prs3 <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_prs3)
    exe_reg_uops_1_ppred <= mux(reduce_or(_GEN_0), lit(0, width: 4), rrd_uops_1_REG_ppred)
    exe_reg_uops_1_prs1_busy <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_prs1_busy)
    exe_reg_uops_1_prs2_busy <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_prs2_busy)
    exe_reg_uops_1_prs3_busy <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_prs3_busy)
    exe_reg_uops_1_ppred_busy <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_ppred_busy)
    exe_reg_uops_1_stale_pdst <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_stale_pdst)
    exe_reg_uops_1_exception <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_exception)
    exe_reg_uops_1_exc_cause <= mux(reduce_or(_GEN_0), lit(0, width: 64), rrd_uops_1_REG_exc_cause)
    exe_reg_uops_1_bypassable <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_bypassable)
    exe_reg_uops_1_mem_cmd <= mux(reduce_or(_GEN_0), lit(0, width: 5), rrd_uops_1_REG_mem_cmd)
    exe_reg_uops_1_mem_size <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_mem_size)
    exe_reg_uops_1_mem_signed <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_mem_signed)
    exe_reg_uops_1_is_fence <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_fence)
    exe_reg_uops_1_is_fencei <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_fencei)
    exe_reg_uops_1_is_amo <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_amo)
    exe_reg_uops_1_uses_ldq <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_uses_ldq)
    exe_reg_uops_1_uses_stq <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_uses_stq)
    exe_reg_uops_1_is_sys_pc2epc <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_sys_pc2epc)
    exe_reg_uops_1_is_unique <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_is_unique)
    exe_reg_uops_1_flush_on_commit <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_flush_on_commit)
    exe_reg_uops_1_ldst_is_rs1 <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_ldst_is_rs1)
    exe_reg_uops_1_ldst <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_ldst)
    exe_reg_uops_1_lrs1 <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_lrs1)
    exe_reg_uops_1_lrs2 <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_lrs2)
    exe_reg_uops_1_lrs3 <= mux(reduce_or(_GEN_0), lit(0, width: 6), rrd_uops_1_REG_lrs3)
    exe_reg_uops_1_ldst_val <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_ldst_val)
    exe_reg_uops_1_dst_rtype <= mux(reduce_or(_GEN_0), lit(2, width: 2), rrd_uops_1_REG_dst_rtype)
    exe_reg_uops_1_lrs1_rtype <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_lrs1_rtype)
    exe_reg_uops_1_lrs2_rtype <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_lrs2_rtype)
    exe_reg_uops_1_frs3_en <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_frs3_en)
    exe_reg_uops_1_fp_val <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_fp_val)
    exe_reg_uops_1_fp_single <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_fp_single)
    exe_reg_uops_1_xcpt_pf_if <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_xcpt_pf_if)
    exe_reg_uops_1_xcpt_ae_if <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_xcpt_ae_if)
    exe_reg_uops_1_xcpt_ma_if <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_xcpt_ma_if)
    exe_reg_uops_1_bp_debug_if <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_bp_debug_if)
    exe_reg_uops_1_bp_xcpt_if <= ((~reduce_or(_GEN_0)) & rrd_uops_1_REG_bp_xcpt_if)
    exe_reg_uops_1_debug_fsrc <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_debug_fsrc)
    exe_reg_uops_1_debug_tsrc <= mux(reduce_or(_GEN_0), lit(0, width: 2), rrd_uops_1_REG_debug_tsrc)
    _exe_reg_rs1_data_0_1 = ((((io_bypass_0_valid & (rrd_uops_0_REG_prs1 == io_bypass_0_bits_uop_pdst)) & _GEN_1) & _GEN_2) & _GEN_3)
    _exe_reg_rs1_data_0_2 = ((((io_bypass_1_valid & (rrd_uops_0_REG_prs1 == io_bypass_1_bits_uop_pdst)) & _GEN_5) & _GEN_6) & _GEN_3)
    _exe_reg_rs1_data_0_3 = ((((io_bypass_2_valid & (rrd_uops_0_REG_prs1 == io_bypass_2_bits_uop_pdst)) & _GEN_7) & _GEN_8) & _GEN_3)
    _exe_reg_rs1_data_0_4 = mux((_exe_reg_rs1_data_0_3 & reduce_or(rrd_uops_0_REG_prs1)), io_bypass_2_bits_data, mux(rrd_rs1_data_0_REG, lit(0, width: 64), io_rf_read_ports_0_data))
    _exe_reg_rs1_data_0_5 = mux((_exe_reg_rs1_data_0_2 & reduce_or(rrd_uops_0_REG_prs1)), io_bypass_1_bits_data, _exe_reg_rs1_data_0_4)
    exe_reg_rs1_data_0 <= mux((_exe_reg_rs1_data_0_1 & reduce_or(rrd_uops_0_REG_prs1)), io_bypass_0_bits_data, _exe_reg_rs1_data_0_5)
    _exe_reg_rs1_data_1_6 = ((((io_bypass_0_valid & (rrd_uops_1_REG_prs1 == io_bypass_0_bits_uop_pdst)) & _GEN_1) & _GEN_2) & _GEN_9)
    _exe_reg_rs1_data_1_7 = ((((io_bypass_1_valid & (rrd_uops_1_REG_prs1 == io_bypass_1_bits_uop_pdst)) & _GEN_5) & _GEN_6) & _GEN_9)
    _exe_reg_rs1_data_1_8 = ((((io_bypass_2_valid & (rrd_uops_1_REG_prs1 == io_bypass_2_bits_uop_pdst)) & _GEN_7) & _GEN_8) & _GEN_9)
    _exe_reg_rs1_data_1_9 = mux((_exe_reg_rs1_data_1_8 & reduce_or(rrd_uops_1_REG_prs1)), io_bypass_2_bits_data, mux(rrd_rs1_data_1_REG, lit(0, width: 64), io_rf_read_ports_2_data))
    _exe_reg_rs1_data_1_10 = mux((_exe_reg_rs1_data_1_7 & reduce_or(rrd_uops_1_REG_prs1)), io_bypass_1_bits_data, _exe_reg_rs1_data_1_9)
    exe_reg_rs1_data_1 <= mux((_exe_reg_rs1_data_1_6 & reduce_or(rrd_uops_1_REG_prs1)), io_bypass_0_bits_data, _exe_reg_rs1_data_1_10)
    _exe_reg_rs2_data_0_11 = ((((io_bypass_0_valid & (rrd_uops_0_REG_prs2 == io_bypass_0_bits_uop_pdst)) & _GEN_1) & _GEN_2) & _GEN_4)
    _exe_reg_rs2_data_0_12 = ((((io_bypass_1_valid & (rrd_uops_0_REG_prs2 == io_bypass_1_bits_uop_pdst)) & _GEN_5) & _GEN_6) & _GEN_4)
    _exe_reg_rs2_data_0_13 = ((((io_bypass_2_valid & (rrd_uops_0_REG_prs2 == io_bypass_2_bits_uop_pdst)) & _GEN_7) & _GEN_8) & _GEN_4)
    _exe_reg_rs2_data_0_14 = mux((_exe_reg_rs2_data_0_13 & reduce_or(rrd_uops_0_REG_prs2)), io_bypass_2_bits_data, mux(rrd_rs2_data_0_REG, lit(0, width: 64), io_rf_read_ports_1_data))
    _exe_reg_rs2_data_0_15 = mux((_exe_reg_rs2_data_0_12 & reduce_or(rrd_uops_0_REG_prs2)), io_bypass_1_bits_data, _exe_reg_rs2_data_0_14)
    exe_reg_rs2_data_0 <= mux((_exe_reg_rs2_data_0_11 & reduce_or(rrd_uops_0_REG_prs2)), io_bypass_0_bits_data, _exe_reg_rs2_data_0_15)
    _exe_reg_rs2_data_1_16 = ((((io_bypass_0_valid & (rrd_uops_1_REG_prs2 == io_bypass_0_bits_uop_pdst)) & _GEN_1) & _GEN_2) & _GEN_10)
    _exe_reg_rs2_data_1_17 = ((((io_bypass_1_valid & (rrd_uops_1_REG_prs2 == io_bypass_1_bits_uop_pdst)) & _GEN_5) & _GEN_6) & _GEN_10)
    _exe_reg_rs2_data_1_18 = ((((io_bypass_2_valid & (rrd_uops_1_REG_prs2 == io_bypass_2_bits_uop_pdst)) & _GEN_7) & _GEN_8) & _GEN_10)
    _exe_reg_rs2_data_1_19 = mux((_exe_reg_rs2_data_1_18 & reduce_or(rrd_uops_1_REG_prs2)), io_bypass_2_bits_data, mux(rrd_rs2_data_1_REG, lit(0, width: 64), io_rf_read_ports_3_data))
    _exe_reg_rs2_data_1_20 = mux((_exe_reg_rs2_data_1_17 & reduce_or(rrd_uops_1_REG_prs2)), io_bypass_1_bits_data, _exe_reg_rs2_data_1_19)
    exe_reg_rs2_data_1 <= mux((_exe_reg_rs2_data_1_16 & reduce_or(rrd_uops_1_REG_prs2)), io_bypass_0_bits_data, _exe_reg_rs2_data_1_20)
    rrd_valids_0_REG <= (_rrd_decode_unit_io_rrd_valid & ((io_brupdate_b1_mispredict_mask & _rrd_decode_unit_io_rrd_uop_br_mask) == lit(0, width: 8)))
    rrd_uops_0_REG_uopc <= _rrd_decode_unit_io_rrd_uop_uopc
    rrd_uops_0_REG_inst <= _rrd_decode_unit_io_rrd_uop_inst
    rrd_uops_0_REG_debug_inst <= _rrd_decode_unit_io_rrd_uop_debug_inst
    rrd_uops_0_REG_is_rvc <= _rrd_decode_unit_io_rrd_uop_is_rvc
    rrd_uops_0_REG_debug_pc <= _rrd_decode_unit_io_rrd_uop_debug_pc
    rrd_uops_0_REG_iq_type <= _rrd_decode_unit_io_rrd_uop_iq_type
    rrd_uops_0_REG_fu_code <= _rrd_decode_unit_io_rrd_uop_fu_code
    rrd_uops_0_REG_ctrl_br_type <= _rrd_decode_unit_io_rrd_uop_ctrl_br_type
    rrd_uops_0_REG_ctrl_op1_sel <= _rrd_decode_unit_io_rrd_uop_ctrl_op1_sel
    rrd_uops_0_REG_ctrl_op2_sel <= _rrd_decode_unit_io_rrd_uop_ctrl_op2_sel
    rrd_uops_0_REG_ctrl_imm_sel <= _rrd_decode_unit_io_rrd_uop_ctrl_imm_sel
    rrd_uops_0_REG_ctrl_op_fcn <= _rrd_decode_unit_io_rrd_uop_ctrl_op_fcn
    rrd_uops_0_REG_ctrl_fcn_dw <= _rrd_decode_unit_io_rrd_uop_ctrl_fcn_dw
    rrd_uops_0_REG_ctrl_csr_cmd <= _rrd_decode_unit_io_rrd_uop_ctrl_csr_cmd
    rrd_uops_0_REG_ctrl_is_load <= _rrd_decode_unit_io_rrd_uop_ctrl_is_load
    rrd_uops_0_REG_ctrl_is_sta <= _rrd_decode_unit_io_rrd_uop_ctrl_is_sta
    rrd_uops_0_REG_ctrl_is_std <= _rrd_decode_unit_io_rrd_uop_ctrl_is_std
    rrd_uops_0_REG_iw_state <= _rrd_decode_unit_io_rrd_uop_iw_state
    rrd_uops_0_REG_is_br <= _rrd_decode_unit_io_rrd_uop_is_br
    rrd_uops_0_REG_is_jalr <= _rrd_decode_unit_io_rrd_uop_is_jalr
    rrd_uops_0_REG_is_jal <= _rrd_decode_unit_io_rrd_uop_is_jal
    rrd_uops_0_REG_is_sfb <= _rrd_decode_unit_io_rrd_uop_is_sfb
    rrd_uops_0_REG_br_mask <= (_rrd_decode_unit_io_rrd_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    rrd_uops_0_REG_br_tag <= _rrd_decode_unit_io_rrd_uop_br_tag
    rrd_uops_0_REG_ftq_idx <= _rrd_decode_unit_io_rrd_uop_ftq_idx
    rrd_uops_0_REG_edge_inst <= _rrd_decode_unit_io_rrd_uop_edge_inst
    rrd_uops_0_REG_pc_lob <= _rrd_decode_unit_io_rrd_uop_pc_lob
    rrd_uops_0_REG_taken <= _rrd_decode_unit_io_rrd_uop_taken
    rrd_uops_0_REG_imm_packed <= _rrd_decode_unit_io_rrd_uop_imm_packed
    rrd_uops_0_REG_csr_addr <= _rrd_decode_unit_io_rrd_uop_csr_addr
    rrd_uops_0_REG_rob_idx <= _rrd_decode_unit_io_rrd_uop_rob_idx
    rrd_uops_0_REG_ldq_idx <= _rrd_decode_unit_io_rrd_uop_ldq_idx
    rrd_uops_0_REG_stq_idx <= _rrd_decode_unit_io_rrd_uop_stq_idx
    rrd_uops_0_REG_rxq_idx <= _rrd_decode_unit_io_rrd_uop_rxq_idx
    rrd_uops_0_REG_pdst <= _rrd_decode_unit_io_rrd_uop_pdst
    rrd_uops_0_REG_prs1 <= _rrd_decode_unit_io_rrd_uop_prs1
    rrd_uops_0_REG_prs2 <= _rrd_decode_unit_io_rrd_uop_prs2
    rrd_uops_0_REG_prs3 <= _rrd_decode_unit_io_rrd_uop_prs3
    rrd_uops_0_REG_ppred <= _rrd_decode_unit_io_rrd_uop_ppred
    rrd_uops_0_REG_prs1_busy <= _rrd_decode_unit_io_rrd_uop_prs1_busy
    rrd_uops_0_REG_prs2_busy <= _rrd_decode_unit_io_rrd_uop_prs2_busy
    rrd_uops_0_REG_prs3_busy <= _rrd_decode_unit_io_rrd_uop_prs3_busy
    rrd_uops_0_REG_ppred_busy <= _rrd_decode_unit_io_rrd_uop_ppred_busy
    rrd_uops_0_REG_stale_pdst <= _rrd_decode_unit_io_rrd_uop_stale_pdst
    rrd_uops_0_REG_exception <= _rrd_decode_unit_io_rrd_uop_exception
    rrd_uops_0_REG_exc_cause <= _rrd_decode_unit_io_rrd_uop_exc_cause
    rrd_uops_0_REG_bypassable <= _rrd_decode_unit_io_rrd_uop_bypassable
    rrd_uops_0_REG_mem_cmd <= _rrd_decode_unit_io_rrd_uop_mem_cmd
    rrd_uops_0_REG_mem_size <= _rrd_decode_unit_io_rrd_uop_mem_size
    rrd_uops_0_REG_mem_signed <= _rrd_decode_unit_io_rrd_uop_mem_signed
    rrd_uops_0_REG_is_fence <= _rrd_decode_unit_io_rrd_uop_is_fence
    rrd_uops_0_REG_is_fencei <= _rrd_decode_unit_io_rrd_uop_is_fencei
    rrd_uops_0_REG_is_amo <= _rrd_decode_unit_io_rrd_uop_is_amo
    rrd_uops_0_REG_uses_ldq <= _rrd_decode_unit_io_rrd_uop_uses_ldq
    rrd_uops_0_REG_uses_stq <= _rrd_decode_unit_io_rrd_uop_uses_stq
    rrd_uops_0_REG_is_sys_pc2epc <= _rrd_decode_unit_io_rrd_uop_is_sys_pc2epc
    rrd_uops_0_REG_is_unique <= _rrd_decode_unit_io_rrd_uop_is_unique
    rrd_uops_0_REG_flush_on_commit <= _rrd_decode_unit_io_rrd_uop_flush_on_commit
    rrd_uops_0_REG_ldst_is_rs1 <= _rrd_decode_unit_io_rrd_uop_ldst_is_rs1
    rrd_uops_0_REG_ldst <= _rrd_decode_unit_io_rrd_uop_ldst
    rrd_uops_0_REG_lrs1 <= _rrd_decode_unit_io_rrd_uop_lrs1
    rrd_uops_0_REG_lrs2 <= _rrd_decode_unit_io_rrd_uop_lrs2
    rrd_uops_0_REG_lrs3 <= _rrd_decode_unit_io_rrd_uop_lrs3
    rrd_uops_0_REG_ldst_val <= _rrd_decode_unit_io_rrd_uop_ldst_val
    rrd_uops_0_REG_dst_rtype <= _rrd_decode_unit_io_rrd_uop_dst_rtype
    rrd_uops_0_REG_lrs1_rtype <= _rrd_decode_unit_io_rrd_uop_lrs1_rtype
    rrd_uops_0_REG_lrs2_rtype <= _rrd_decode_unit_io_rrd_uop_lrs2_rtype
    rrd_uops_0_REG_frs3_en <= _rrd_decode_unit_io_rrd_uop_frs3_en
    rrd_uops_0_REG_fp_val <= _rrd_decode_unit_io_rrd_uop_fp_val
    rrd_uops_0_REG_fp_single <= _rrd_decode_unit_io_rrd_uop_fp_single
    rrd_uops_0_REG_xcpt_pf_if <= _rrd_decode_unit_io_rrd_uop_xcpt_pf_if
    rrd_uops_0_REG_xcpt_ae_if <= _rrd_decode_unit_io_rrd_uop_xcpt_ae_if
    rrd_uops_0_REG_xcpt_ma_if <= _rrd_decode_unit_io_rrd_uop_xcpt_ma_if
    rrd_uops_0_REG_bp_debug_if <= _rrd_decode_unit_io_rrd_uop_bp_debug_if
    rrd_uops_0_REG_bp_xcpt_if <= _rrd_decode_unit_io_rrd_uop_bp_xcpt_if
    rrd_uops_0_REG_debug_fsrc <= _rrd_decode_unit_io_rrd_uop_debug_fsrc
    rrd_uops_0_REG_debug_tsrc <= _rrd_decode_unit_io_rrd_uop_debug_tsrc
    rrd_valids_1_REG <= (_rrd_decode_unit_1_io_rrd_valid & ((io_brupdate_b1_mispredict_mask & _rrd_decode_unit_1_io_rrd_uop_br_mask) == lit(0, width: 8)))
    rrd_uops_1_REG_uopc <= _rrd_decode_unit_1_io_rrd_uop_uopc
    rrd_uops_1_REG_inst <= _rrd_decode_unit_1_io_rrd_uop_inst
    rrd_uops_1_REG_debug_inst <= _rrd_decode_unit_1_io_rrd_uop_debug_inst
    rrd_uops_1_REG_is_rvc <= _rrd_decode_unit_1_io_rrd_uop_is_rvc
    rrd_uops_1_REG_debug_pc <= _rrd_decode_unit_1_io_rrd_uop_debug_pc
    rrd_uops_1_REG_iq_type <= _rrd_decode_unit_1_io_rrd_uop_iq_type
    rrd_uops_1_REG_fu_code <= _rrd_decode_unit_1_io_rrd_uop_fu_code
    rrd_uops_1_REG_ctrl_br_type <= _rrd_decode_unit_1_io_rrd_uop_ctrl_br_type
    rrd_uops_1_REG_ctrl_op1_sel <= _rrd_decode_unit_1_io_rrd_uop_ctrl_op1_sel
    rrd_uops_1_REG_ctrl_op2_sel <= _rrd_decode_unit_1_io_rrd_uop_ctrl_op2_sel
    rrd_uops_1_REG_ctrl_imm_sel <= _rrd_decode_unit_1_io_rrd_uop_ctrl_imm_sel
    rrd_uops_1_REG_ctrl_op_fcn <= _rrd_decode_unit_1_io_rrd_uop_ctrl_op_fcn
    rrd_uops_1_REG_ctrl_fcn_dw <= _rrd_decode_unit_1_io_rrd_uop_ctrl_fcn_dw
    rrd_uops_1_REG_ctrl_csr_cmd <= _rrd_decode_unit_1_io_rrd_uop_ctrl_csr_cmd
    rrd_uops_1_REG_ctrl_is_load <= _rrd_decode_unit_1_io_rrd_uop_ctrl_is_load
    rrd_uops_1_REG_ctrl_is_sta <= _rrd_decode_unit_1_io_rrd_uop_ctrl_is_sta
    rrd_uops_1_REG_ctrl_is_std <= _rrd_decode_unit_1_io_rrd_uop_ctrl_is_std
    rrd_uops_1_REG_iw_state <= _rrd_decode_unit_1_io_rrd_uop_iw_state
    rrd_uops_1_REG_is_br <= _rrd_decode_unit_1_io_rrd_uop_is_br
    rrd_uops_1_REG_is_jalr <= _rrd_decode_unit_1_io_rrd_uop_is_jalr
    rrd_uops_1_REG_is_jal <= _rrd_decode_unit_1_io_rrd_uop_is_jal
    rrd_uops_1_REG_is_sfb <= _rrd_decode_unit_1_io_rrd_uop_is_sfb
    rrd_uops_1_REG_br_mask <= (_rrd_decode_unit_1_io_rrd_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    rrd_uops_1_REG_br_tag <= _rrd_decode_unit_1_io_rrd_uop_br_tag
    rrd_uops_1_REG_ftq_idx <= _rrd_decode_unit_1_io_rrd_uop_ftq_idx
    rrd_uops_1_REG_edge_inst <= _rrd_decode_unit_1_io_rrd_uop_edge_inst
    rrd_uops_1_REG_pc_lob <= _rrd_decode_unit_1_io_rrd_uop_pc_lob
    rrd_uops_1_REG_taken <= _rrd_decode_unit_1_io_rrd_uop_taken
    rrd_uops_1_REG_imm_packed <= _rrd_decode_unit_1_io_rrd_uop_imm_packed
    rrd_uops_1_REG_csr_addr <= _rrd_decode_unit_1_io_rrd_uop_csr_addr
    rrd_uops_1_REG_rob_idx <= _rrd_decode_unit_1_io_rrd_uop_rob_idx
    rrd_uops_1_REG_ldq_idx <= _rrd_decode_unit_1_io_rrd_uop_ldq_idx
    rrd_uops_1_REG_stq_idx <= _rrd_decode_unit_1_io_rrd_uop_stq_idx
    rrd_uops_1_REG_rxq_idx <= _rrd_decode_unit_1_io_rrd_uop_rxq_idx
    rrd_uops_1_REG_pdst <= _rrd_decode_unit_1_io_rrd_uop_pdst
    rrd_uops_1_REG_prs1 <= _rrd_decode_unit_1_io_rrd_uop_prs1
    rrd_uops_1_REG_prs2 <= _rrd_decode_unit_1_io_rrd_uop_prs2
    rrd_uops_1_REG_prs3 <= _rrd_decode_unit_1_io_rrd_uop_prs3
    rrd_uops_1_REG_ppred <= _rrd_decode_unit_1_io_rrd_uop_ppred
    rrd_uops_1_REG_prs1_busy <= _rrd_decode_unit_1_io_rrd_uop_prs1_busy
    rrd_uops_1_REG_prs2_busy <= _rrd_decode_unit_1_io_rrd_uop_prs2_busy
    rrd_uops_1_REG_prs3_busy <= _rrd_decode_unit_1_io_rrd_uop_prs3_busy
    rrd_uops_1_REG_ppred_busy <= _rrd_decode_unit_1_io_rrd_uop_ppred_busy
    rrd_uops_1_REG_stale_pdst <= _rrd_decode_unit_1_io_rrd_uop_stale_pdst
    rrd_uops_1_REG_exception <= _rrd_decode_unit_1_io_rrd_uop_exception
    rrd_uops_1_REG_exc_cause <= _rrd_decode_unit_1_io_rrd_uop_exc_cause
    rrd_uops_1_REG_bypassable <= _rrd_decode_unit_1_io_rrd_uop_bypassable
    rrd_uops_1_REG_mem_cmd <= _rrd_decode_unit_1_io_rrd_uop_mem_cmd
    rrd_uops_1_REG_mem_size <= _rrd_decode_unit_1_io_rrd_uop_mem_size
    rrd_uops_1_REG_mem_signed <= _rrd_decode_unit_1_io_rrd_uop_mem_signed
    rrd_uops_1_REG_is_fence <= _rrd_decode_unit_1_io_rrd_uop_is_fence
    rrd_uops_1_REG_is_fencei <= _rrd_decode_unit_1_io_rrd_uop_is_fencei
    rrd_uops_1_REG_is_amo <= _rrd_decode_unit_1_io_rrd_uop_is_amo
    rrd_uops_1_REG_uses_ldq <= _rrd_decode_unit_1_io_rrd_uop_uses_ldq
    rrd_uops_1_REG_uses_stq <= _rrd_decode_unit_1_io_rrd_uop_uses_stq
    rrd_uops_1_REG_is_sys_pc2epc <= _rrd_decode_unit_1_io_rrd_uop_is_sys_pc2epc
    rrd_uops_1_REG_is_unique <= _rrd_decode_unit_1_io_rrd_uop_is_unique
    rrd_uops_1_REG_flush_on_commit <= _rrd_decode_unit_1_io_rrd_uop_flush_on_commit
    rrd_uops_1_REG_ldst_is_rs1 <= _rrd_decode_unit_1_io_rrd_uop_ldst_is_rs1
    rrd_uops_1_REG_ldst <= _rrd_decode_unit_1_io_rrd_uop_ldst
    rrd_uops_1_REG_lrs1 <= _rrd_decode_unit_1_io_rrd_uop_lrs1
    rrd_uops_1_REG_lrs2 <= _rrd_decode_unit_1_io_rrd_uop_lrs2
    rrd_uops_1_REG_lrs3 <= _rrd_decode_unit_1_io_rrd_uop_lrs3
    rrd_uops_1_REG_ldst_val <= _rrd_decode_unit_1_io_rrd_uop_ldst_val
    rrd_uops_1_REG_dst_rtype <= _rrd_decode_unit_1_io_rrd_uop_dst_rtype
    rrd_uops_1_REG_lrs1_rtype <= _rrd_decode_unit_1_io_rrd_uop_lrs1_rtype
    rrd_uops_1_REG_lrs2_rtype <= _rrd_decode_unit_1_io_rrd_uop_lrs2_rtype
    rrd_uops_1_REG_frs3_en <= _rrd_decode_unit_1_io_rrd_uop_frs3_en
    rrd_uops_1_REG_fp_val <= _rrd_decode_unit_1_io_rrd_uop_fp_val
    rrd_uops_1_REG_fp_single <= _rrd_decode_unit_1_io_rrd_uop_fp_single
    rrd_uops_1_REG_xcpt_pf_if <= _rrd_decode_unit_1_io_rrd_uop_xcpt_pf_if
    rrd_uops_1_REG_xcpt_ae_if <= _rrd_decode_unit_1_io_rrd_uop_xcpt_ae_if
    rrd_uops_1_REG_xcpt_ma_if <= _rrd_decode_unit_1_io_rrd_uop_xcpt_ma_if
    rrd_uops_1_REG_bp_debug_if <= _rrd_decode_unit_1_io_rrd_uop_bp_debug_if
    rrd_uops_1_REG_bp_xcpt_if <= _rrd_decode_unit_1_io_rrd_uop_bp_xcpt_if
    rrd_uops_1_REG_debug_fsrc <= _rrd_decode_unit_1_io_rrd_uop_debug_fsrc
    rrd_uops_1_REG_debug_tsrc <= _rrd_decode_unit_1_io_rrd_uop_debug_tsrc
    rrd_rs1_data_0_REG <= (io_iss_uops_0_prs1 == lit(0, width: 6))
    rrd_rs2_data_0_REG <= (io_iss_uops_0_prs2 == lit(0, width: 6))
    rrd_rs1_data_1_REG <= (io_iss_uops_1_prs1 == lit(0, width: 6))
    rrd_rs2_data_1_REG <= (io_iss_uops_1_prs2 == lit(0, width: 6))
  end

  behavior do
    _GEN <= cat(io_kill, (io_brupdate_b1_mispredict_mask & rrd_uops_0_REG_br_mask))
    _GEN_0 <= cat(io_kill, (io_brupdate_b1_mispredict_mask & rrd_uops_1_REG_br_mask))
    _GEN_1 <= (io_bypass_0_bits_uop_dst_rtype != lit(2, width: 2))
    _GEN_2 <= (io_bypass_0_bits_uop_dst_rtype == lit(0, width: 2))
    _GEN_3 <= (rrd_uops_0_REG_lrs1_rtype == lit(0, width: 2))
    _GEN_4 <= (rrd_uops_0_REG_lrs2_rtype == lit(0, width: 2))
    _GEN_5 <= (io_bypass_1_bits_uop_dst_rtype != lit(2, width: 2))
    _GEN_6 <= (io_bypass_1_bits_uop_dst_rtype == lit(0, width: 2))
    _GEN_7 <= (io_bypass_2_bits_uop_dst_rtype != lit(2, width: 2))
    _GEN_8 <= (io_bypass_2_bits_uop_dst_rtype == lit(0, width: 2))
    _GEN_9 <= (rrd_uops_1_REG_lrs1_rtype == lit(0, width: 2))
    _GEN_10 <= (rrd_uops_1_REG_lrs2_rtype == lit(0, width: 2))
    io_rf_read_ports_0_addr <= io_iss_uops_0_prs1
    io_rf_read_ports_1_addr <= io_iss_uops_0_prs2
    io_rf_read_ports_2_addr <= io_iss_uops_1_prs1
    io_rf_read_ports_3_addr <= io_iss_uops_1_prs2
    io_exe_reqs_0_valid <= exe_reg_valids_0
    io_exe_reqs_0_bits_uop_uopc <= exe_reg_uops_0_uopc
    io_exe_reqs_0_bits_uop_inst <= exe_reg_uops_0_inst
    io_exe_reqs_0_bits_uop_debug_inst <= exe_reg_uops_0_debug_inst
    io_exe_reqs_0_bits_uop_is_rvc <= exe_reg_uops_0_is_rvc
    io_exe_reqs_0_bits_uop_debug_pc <= exe_reg_uops_0_debug_pc
    io_exe_reqs_0_bits_uop_iq_type <= exe_reg_uops_0_iq_type
    io_exe_reqs_0_bits_uop_fu_code <= exe_reg_uops_0_fu_code
    io_exe_reqs_0_bits_uop_ctrl_br_type <= exe_reg_uops_0_ctrl_br_type
    io_exe_reqs_0_bits_uop_ctrl_op1_sel <= exe_reg_uops_0_ctrl_op1_sel
    io_exe_reqs_0_bits_uop_ctrl_op2_sel <= exe_reg_uops_0_ctrl_op2_sel
    io_exe_reqs_0_bits_uop_ctrl_imm_sel <= exe_reg_uops_0_ctrl_imm_sel
    io_exe_reqs_0_bits_uop_ctrl_op_fcn <= exe_reg_uops_0_ctrl_op_fcn
    io_exe_reqs_0_bits_uop_ctrl_fcn_dw <= exe_reg_uops_0_ctrl_fcn_dw
    io_exe_reqs_0_bits_uop_ctrl_csr_cmd <= exe_reg_uops_0_ctrl_csr_cmd
    io_exe_reqs_0_bits_uop_ctrl_is_load <= exe_reg_uops_0_ctrl_is_load
    io_exe_reqs_0_bits_uop_ctrl_is_sta <= exe_reg_uops_0_ctrl_is_sta
    io_exe_reqs_0_bits_uop_ctrl_is_std <= exe_reg_uops_0_ctrl_is_std
    io_exe_reqs_0_bits_uop_iw_state <= exe_reg_uops_0_iw_state
    io_exe_reqs_0_bits_uop_is_br <= exe_reg_uops_0_is_br
    io_exe_reqs_0_bits_uop_is_jalr <= exe_reg_uops_0_is_jalr
    io_exe_reqs_0_bits_uop_is_jal <= exe_reg_uops_0_is_jal
    io_exe_reqs_0_bits_uop_is_sfb <= exe_reg_uops_0_is_sfb
    io_exe_reqs_0_bits_uop_br_mask <= exe_reg_uops_0_br_mask
    io_exe_reqs_0_bits_uop_br_tag <= exe_reg_uops_0_br_tag
    io_exe_reqs_0_bits_uop_ftq_idx <= exe_reg_uops_0_ftq_idx
    io_exe_reqs_0_bits_uop_edge_inst <= exe_reg_uops_0_edge_inst
    io_exe_reqs_0_bits_uop_pc_lob <= exe_reg_uops_0_pc_lob
    io_exe_reqs_0_bits_uop_taken <= exe_reg_uops_0_taken
    io_exe_reqs_0_bits_uop_imm_packed <= exe_reg_uops_0_imm_packed
    io_exe_reqs_0_bits_uop_csr_addr <= exe_reg_uops_0_csr_addr
    io_exe_reqs_0_bits_uop_rob_idx <= exe_reg_uops_0_rob_idx
    io_exe_reqs_0_bits_uop_ldq_idx <= exe_reg_uops_0_ldq_idx
    io_exe_reqs_0_bits_uop_stq_idx <= exe_reg_uops_0_stq_idx
    io_exe_reqs_0_bits_uop_rxq_idx <= exe_reg_uops_0_rxq_idx
    io_exe_reqs_0_bits_uop_pdst <= exe_reg_uops_0_pdst
    io_exe_reqs_0_bits_uop_prs1 <= exe_reg_uops_0_prs1
    io_exe_reqs_0_bits_uop_prs2 <= exe_reg_uops_0_prs2
    io_exe_reqs_0_bits_uop_prs3 <= exe_reg_uops_0_prs3
    io_exe_reqs_0_bits_uop_ppred <= exe_reg_uops_0_ppred
    io_exe_reqs_0_bits_uop_prs1_busy <= exe_reg_uops_0_prs1_busy
    io_exe_reqs_0_bits_uop_prs2_busy <= exe_reg_uops_0_prs2_busy
    io_exe_reqs_0_bits_uop_prs3_busy <= exe_reg_uops_0_prs3_busy
    io_exe_reqs_0_bits_uop_ppred_busy <= exe_reg_uops_0_ppred_busy
    io_exe_reqs_0_bits_uop_stale_pdst <= exe_reg_uops_0_stale_pdst
    io_exe_reqs_0_bits_uop_exception <= exe_reg_uops_0_exception
    io_exe_reqs_0_bits_uop_exc_cause <= exe_reg_uops_0_exc_cause
    io_exe_reqs_0_bits_uop_bypassable <= exe_reg_uops_0_bypassable
    io_exe_reqs_0_bits_uop_mem_cmd <= exe_reg_uops_0_mem_cmd
    io_exe_reqs_0_bits_uop_mem_size <= exe_reg_uops_0_mem_size
    io_exe_reqs_0_bits_uop_mem_signed <= exe_reg_uops_0_mem_signed
    io_exe_reqs_0_bits_uop_is_fence <= exe_reg_uops_0_is_fence
    io_exe_reqs_0_bits_uop_is_fencei <= exe_reg_uops_0_is_fencei
    io_exe_reqs_0_bits_uop_is_amo <= exe_reg_uops_0_is_amo
    io_exe_reqs_0_bits_uop_uses_ldq <= exe_reg_uops_0_uses_ldq
    io_exe_reqs_0_bits_uop_uses_stq <= exe_reg_uops_0_uses_stq
    io_exe_reqs_0_bits_uop_is_sys_pc2epc <= exe_reg_uops_0_is_sys_pc2epc
    io_exe_reqs_0_bits_uop_is_unique <= exe_reg_uops_0_is_unique
    io_exe_reqs_0_bits_uop_flush_on_commit <= exe_reg_uops_0_flush_on_commit
    io_exe_reqs_0_bits_uop_ldst_is_rs1 <= exe_reg_uops_0_ldst_is_rs1
    io_exe_reqs_0_bits_uop_ldst <= exe_reg_uops_0_ldst
    io_exe_reqs_0_bits_uop_lrs1 <= exe_reg_uops_0_lrs1
    io_exe_reqs_0_bits_uop_lrs2 <= exe_reg_uops_0_lrs2
    io_exe_reqs_0_bits_uop_lrs3 <= exe_reg_uops_0_lrs3
    io_exe_reqs_0_bits_uop_ldst_val <= exe_reg_uops_0_ldst_val
    io_exe_reqs_0_bits_uop_dst_rtype <= exe_reg_uops_0_dst_rtype
    io_exe_reqs_0_bits_uop_lrs1_rtype <= exe_reg_uops_0_lrs1_rtype
    io_exe_reqs_0_bits_uop_lrs2_rtype <= exe_reg_uops_0_lrs2_rtype
    io_exe_reqs_0_bits_uop_frs3_en <= exe_reg_uops_0_frs3_en
    io_exe_reqs_0_bits_uop_fp_val <= exe_reg_uops_0_fp_val
    io_exe_reqs_0_bits_uop_fp_single <= exe_reg_uops_0_fp_single
    io_exe_reqs_0_bits_uop_xcpt_pf_if <= exe_reg_uops_0_xcpt_pf_if
    io_exe_reqs_0_bits_uop_xcpt_ae_if <= exe_reg_uops_0_xcpt_ae_if
    io_exe_reqs_0_bits_uop_xcpt_ma_if <= exe_reg_uops_0_xcpt_ma_if
    io_exe_reqs_0_bits_uop_bp_debug_if <= exe_reg_uops_0_bp_debug_if
    io_exe_reqs_0_bits_uop_bp_xcpt_if <= exe_reg_uops_0_bp_xcpt_if
    io_exe_reqs_0_bits_uop_debug_fsrc <= exe_reg_uops_0_debug_fsrc
    io_exe_reqs_0_bits_uop_debug_tsrc <= exe_reg_uops_0_debug_tsrc
    io_exe_reqs_0_bits_rs1_data <= exe_reg_rs1_data_0
    io_exe_reqs_0_bits_rs2_data <= exe_reg_rs2_data_0
    io_exe_reqs_1_valid <= exe_reg_valids_1
    io_exe_reqs_1_bits_uop_uopc <= exe_reg_uops_1_uopc
    io_exe_reqs_1_bits_uop_inst <= exe_reg_uops_1_inst
    io_exe_reqs_1_bits_uop_debug_inst <= exe_reg_uops_1_debug_inst
    io_exe_reqs_1_bits_uop_is_rvc <= exe_reg_uops_1_is_rvc
    io_exe_reqs_1_bits_uop_debug_pc <= exe_reg_uops_1_debug_pc
    io_exe_reqs_1_bits_uop_iq_type <= exe_reg_uops_1_iq_type
    io_exe_reqs_1_bits_uop_fu_code <= exe_reg_uops_1_fu_code
    io_exe_reqs_1_bits_uop_ctrl_br_type <= exe_reg_uops_1_ctrl_br_type
    io_exe_reqs_1_bits_uop_ctrl_op1_sel <= exe_reg_uops_1_ctrl_op1_sel
    io_exe_reqs_1_bits_uop_ctrl_op2_sel <= exe_reg_uops_1_ctrl_op2_sel
    io_exe_reqs_1_bits_uop_ctrl_imm_sel <= exe_reg_uops_1_ctrl_imm_sel
    io_exe_reqs_1_bits_uop_ctrl_op_fcn <= exe_reg_uops_1_ctrl_op_fcn
    io_exe_reqs_1_bits_uop_ctrl_fcn_dw <= exe_reg_uops_1_ctrl_fcn_dw
    io_exe_reqs_1_bits_uop_ctrl_csr_cmd <= exe_reg_uops_1_ctrl_csr_cmd
    io_exe_reqs_1_bits_uop_ctrl_is_load <= exe_reg_uops_1_ctrl_is_load
    io_exe_reqs_1_bits_uop_ctrl_is_sta <= exe_reg_uops_1_ctrl_is_sta
    io_exe_reqs_1_bits_uop_ctrl_is_std <= exe_reg_uops_1_ctrl_is_std
    io_exe_reqs_1_bits_uop_iw_state <= exe_reg_uops_1_iw_state
    io_exe_reqs_1_bits_uop_is_br <= exe_reg_uops_1_is_br
    io_exe_reqs_1_bits_uop_is_jalr <= exe_reg_uops_1_is_jalr
    io_exe_reqs_1_bits_uop_is_jal <= exe_reg_uops_1_is_jal
    io_exe_reqs_1_bits_uop_is_sfb <= exe_reg_uops_1_is_sfb
    io_exe_reqs_1_bits_uop_br_mask <= exe_reg_uops_1_br_mask
    io_exe_reqs_1_bits_uop_br_tag <= exe_reg_uops_1_br_tag
    io_exe_reqs_1_bits_uop_ftq_idx <= exe_reg_uops_1_ftq_idx
    io_exe_reqs_1_bits_uop_edge_inst <= exe_reg_uops_1_edge_inst
    io_exe_reqs_1_bits_uop_pc_lob <= exe_reg_uops_1_pc_lob
    io_exe_reqs_1_bits_uop_taken <= exe_reg_uops_1_taken
    io_exe_reqs_1_bits_uop_imm_packed <= exe_reg_uops_1_imm_packed
    io_exe_reqs_1_bits_uop_csr_addr <= exe_reg_uops_1_csr_addr
    io_exe_reqs_1_bits_uop_rob_idx <= exe_reg_uops_1_rob_idx
    io_exe_reqs_1_bits_uop_ldq_idx <= exe_reg_uops_1_ldq_idx
    io_exe_reqs_1_bits_uop_stq_idx <= exe_reg_uops_1_stq_idx
    io_exe_reqs_1_bits_uop_rxq_idx <= exe_reg_uops_1_rxq_idx
    io_exe_reqs_1_bits_uop_pdst <= exe_reg_uops_1_pdst
    io_exe_reqs_1_bits_uop_prs1 <= exe_reg_uops_1_prs1
    io_exe_reqs_1_bits_uop_prs2 <= exe_reg_uops_1_prs2
    io_exe_reqs_1_bits_uop_prs3 <= exe_reg_uops_1_prs3
    io_exe_reqs_1_bits_uop_ppred <= exe_reg_uops_1_ppred
    io_exe_reqs_1_bits_uop_prs1_busy <= exe_reg_uops_1_prs1_busy
    io_exe_reqs_1_bits_uop_prs2_busy <= exe_reg_uops_1_prs2_busy
    io_exe_reqs_1_bits_uop_prs3_busy <= exe_reg_uops_1_prs3_busy
    io_exe_reqs_1_bits_uop_ppred_busy <= exe_reg_uops_1_ppred_busy
    io_exe_reqs_1_bits_uop_stale_pdst <= exe_reg_uops_1_stale_pdst
    io_exe_reqs_1_bits_uop_exception <= exe_reg_uops_1_exception
    io_exe_reqs_1_bits_uop_exc_cause <= exe_reg_uops_1_exc_cause
    io_exe_reqs_1_bits_uop_bypassable <= exe_reg_uops_1_bypassable
    io_exe_reqs_1_bits_uop_mem_cmd <= exe_reg_uops_1_mem_cmd
    io_exe_reqs_1_bits_uop_mem_size <= exe_reg_uops_1_mem_size
    io_exe_reqs_1_bits_uop_mem_signed <= exe_reg_uops_1_mem_signed
    io_exe_reqs_1_bits_uop_is_fence <= exe_reg_uops_1_is_fence
    io_exe_reqs_1_bits_uop_is_fencei <= exe_reg_uops_1_is_fencei
    io_exe_reqs_1_bits_uop_is_amo <= exe_reg_uops_1_is_amo
    io_exe_reqs_1_bits_uop_uses_ldq <= exe_reg_uops_1_uses_ldq
    io_exe_reqs_1_bits_uop_uses_stq <= exe_reg_uops_1_uses_stq
    io_exe_reqs_1_bits_uop_is_sys_pc2epc <= exe_reg_uops_1_is_sys_pc2epc
    io_exe_reqs_1_bits_uop_is_unique <= exe_reg_uops_1_is_unique
    io_exe_reqs_1_bits_uop_flush_on_commit <= exe_reg_uops_1_flush_on_commit
    io_exe_reqs_1_bits_uop_ldst_is_rs1 <= exe_reg_uops_1_ldst_is_rs1
    io_exe_reqs_1_bits_uop_ldst <= exe_reg_uops_1_ldst
    io_exe_reqs_1_bits_uop_lrs1 <= exe_reg_uops_1_lrs1
    io_exe_reqs_1_bits_uop_lrs2 <= exe_reg_uops_1_lrs2
    io_exe_reqs_1_bits_uop_lrs3 <= exe_reg_uops_1_lrs3
    io_exe_reqs_1_bits_uop_ldst_val <= exe_reg_uops_1_ldst_val
    io_exe_reqs_1_bits_uop_dst_rtype <= exe_reg_uops_1_dst_rtype
    io_exe_reqs_1_bits_uop_lrs1_rtype <= exe_reg_uops_1_lrs1_rtype
    io_exe_reqs_1_bits_uop_lrs2_rtype <= exe_reg_uops_1_lrs2_rtype
    io_exe_reqs_1_bits_uop_frs3_en <= exe_reg_uops_1_frs3_en
    io_exe_reqs_1_bits_uop_fp_val <= exe_reg_uops_1_fp_val
    io_exe_reqs_1_bits_uop_fp_single <= exe_reg_uops_1_fp_single
    io_exe_reqs_1_bits_uop_xcpt_pf_if <= exe_reg_uops_1_xcpt_pf_if
    io_exe_reqs_1_bits_uop_xcpt_ae_if <= exe_reg_uops_1_xcpt_ae_if
    io_exe_reqs_1_bits_uop_xcpt_ma_if <= exe_reg_uops_1_xcpt_ma_if
    io_exe_reqs_1_bits_uop_bp_debug_if <= exe_reg_uops_1_bp_debug_if
    io_exe_reqs_1_bits_uop_bp_xcpt_if <= exe_reg_uops_1_bp_xcpt_if
    io_exe_reqs_1_bits_uop_debug_fsrc <= exe_reg_uops_1_debug_fsrc
    io_exe_reqs_1_bits_uop_debug_tsrc <= exe_reg_uops_1_debug_tsrc
    io_exe_reqs_1_bits_rs1_data <= exe_reg_rs1_data_1
    io_exe_reqs_1_bits_rs2_data <= exe_reg_rs2_data_1
  end
end
