# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomIOMSHR.sv:64 (fixed configuration)
class BoomIomshr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomIOMSHR"
  end

  input :clock
  input :reset
  output :io_req_ready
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
  input :io_req_bits_uop_iw_p1_poisoned
  input :io_req_bits_uop_iw_p2_poisoned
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
  input :io_req_bits_addr, width: 40
  input :io_req_bits_data, width: 64
  input :io_req_bits_is_hella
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
  input :io_mem_access_ready
  output :io_mem_access_valid
  output :io_mem_access_bits_opcode, width: 3
  output :io_mem_access_bits_param, width: 3
  output :io_mem_access_bits_size, width: 4
  output :io_mem_access_bits_source, width: 2
  output :io_mem_access_bits_address, width: 32
  output :io_mem_access_bits_mask, width: 8
  output :io_mem_access_bits_data, width: 64
  input :io_mem_ack_valid
  input :io_mem_ack_bits_data, width: 64

  wire :req_uop_uopc, width: 7
  wire :req_uop_inst, width: 32
  wire :req_uop_debug_inst, width: 32
  wire :req_uop_is_rvc
  wire :req_uop_debug_pc, width: 40
  wire :req_uop_iq_type, width: 3
  wire :req_uop_fu_code, width: 10
  wire :req_uop_ctrl_br_type, width: 4
  wire :req_uop_ctrl_op1_sel, width: 2
  wire :req_uop_ctrl_op2_sel, width: 3
  wire :req_uop_ctrl_imm_sel, width: 3
  wire :req_uop_ctrl_op_fcn, width: 5
  wire :req_uop_ctrl_fcn_dw
  wire :req_uop_ctrl_csr_cmd, width: 3
  wire :req_uop_ctrl_is_load
  wire :req_uop_ctrl_is_sta
  wire :req_uop_ctrl_is_std
  wire :req_uop_iw_state, width: 2
  wire :req_uop_iw_p1_poisoned
  wire :req_uop_iw_p2_poisoned
  wire :req_uop_is_br
  wire :req_uop_is_jalr
  wire :req_uop_is_jal
  wire :req_uop_is_sfb
  wire :req_uop_br_mask, width: 8
  wire :req_uop_br_tag, width: 3
  wire :req_uop_ftq_idx, width: 4
  wire :req_uop_edge_inst
  wire :req_uop_pc_lob, width: 6
  wire :req_uop_taken
  wire :req_uop_imm_packed, width: 20
  wire :req_uop_csr_addr, width: 12
  wire :req_uop_rob_idx, width: 5
  wire :req_uop_ldq_idx, width: 3
  wire :req_uop_stq_idx, width: 3
  wire :req_uop_rxq_idx, width: 2
  wire :req_uop_pdst, width: 6
  wire :req_uop_prs1, width: 6
  wire :req_uop_prs2, width: 6
  wire :req_uop_prs3, width: 6
  wire :req_uop_ppred, width: 4
  wire :req_uop_prs1_busy
  wire :req_uop_prs2_busy
  wire :req_uop_prs3_busy
  wire :req_uop_ppred_busy
  wire :req_uop_stale_pdst, width: 6
  wire :req_uop_exception
  wire :req_uop_exc_cause, width: 64
  wire :req_uop_bypassable
  wire :req_uop_mem_cmd, width: 5
  wire :req_uop_mem_size, width: 2
  wire :req_uop_mem_signed
  wire :req_uop_is_fence
  wire :req_uop_is_fencei
  wire :req_uop_is_amo
  wire :req_uop_uses_ldq
  wire :req_uop_uses_stq
  wire :req_uop_is_sys_pc2epc
  wire :req_uop_is_unique
  wire :req_uop_flush_on_commit
  wire :req_uop_ldst_is_rs1
  wire :req_uop_ldst, width: 6
  wire :req_uop_lrs1, width: 6
  wire :req_uop_lrs2, width: 6
  wire :req_uop_lrs3, width: 6
  wire :req_uop_ldst_val
  wire :req_uop_dst_rtype, width: 2
  wire :req_uop_lrs1_rtype, width: 2
  wire :req_uop_lrs2_rtype, width: 2
  wire :req_uop_frs3_en
  wire :req_uop_fp_val
  wire :req_uop_fp_single
  wire :req_uop_xcpt_pf_if
  wire :req_uop_xcpt_ae_if
  wire :req_uop_xcpt_ma_if
  wire :req_uop_bp_debug_if
  wire :req_uop_bp_xcpt_if
  wire :req_uop_debug_fsrc, width: 2
  wire :req_uop_debug_tsrc, width: 2
  wire :req_addr, width: 40
  wire :req_data, width: 64
  wire :req_is_hella
  wire :grant_word, width: 64
  wire :state, width: 2
  wire :io_req_ready_0
  wire :get_a_mask_sub_sub_size
  wire :get_a_mask_sub_sub_0_1
  wire :get_a_mask_sub_sub_1_1
  wire :get_a_mask_sub_size
  wire :get_a_mask_sub_0_2
  wire :get_a_mask_sub_0_1
  wire :get_a_mask_sub_1_2
  wire :get_a_mask_sub_1_1
  wire :get_a_mask_sub_2_2
  wire :get_a_mask_sub_2_1
  wire :get_a_mask_sub_3_2
  wire :get_a_mask_sub_3_1
  wire :put_a_mask_sub_sub_size
  wire :put_a_mask_sub_sub_0_1
  wire :put_a_mask_sub_sub_1_1
  wire :put_a_mask_sub_size
  wire :put_a_mask_sub_0_2
  wire :put_a_mask_sub_0_1
  wire :put_a_mask_sub_1_2
  wire :put_a_mask_sub_1_1
  wire :put_a_mask_sub_2_2
  wire :put_a_mask_sub_2_1
  wire :put_a_mask_sub_3_2
  wire :put_a_mask_sub_3_1
  wire :atomics_a_mask_sub_sub_size
  wire :atomics_a_mask_sub_sub_0_1
  wire :atomics_a_mask_sub_sub_1_1
  wire :atomics_a_mask_sub_size
  wire :atomics_a_mask_sub_0_2
  wire :atomics_a_mask_sub_0_1
  wire :atomics_a_mask_sub_1_2
  wire :atomics_a_mask_sub_1_1
  wire :atomics_a_mask_sub_2_2
  wire :atomics_a_mask_sub_2_1
  wire :atomics_a_mask_sub_3_2
  wire :atomics_a_mask_sub_3_1
  wire :atomics_a_mask_sub_sub_size_1
  wire :atomics_a_mask_sub_sub_0_1_1
  wire :atomics_a_mask_sub_sub_1_1_1
  wire :atomics_a_mask_sub_size_1
  wire :atomics_a_mask_sub_0_2_1
  wire :atomics_a_mask_sub_0_1_1
  wire :atomics_a_mask_sub_1_2_1
  wire :atomics_a_mask_sub_1_1_1
  wire :atomics_a_mask_sub_2_2_1
  wire :atomics_a_mask_sub_2_1_1
  wire :atomics_a_mask_sub_3_2_1
  wire :atomics_a_mask_sub_3_1_1
  wire :atomics_a_mask_sub_sub_size_2
  wire :atomics_a_mask_sub_sub_0_1_2
  wire :atomics_a_mask_sub_sub_1_1_2
  wire :atomics_a_mask_sub_size_2
  wire :atomics_a_mask_sub_0_2_2
  wire :atomics_a_mask_sub_0_1_2
  wire :atomics_a_mask_sub_1_2_2
  wire :atomics_a_mask_sub_1_1_2
  wire :atomics_a_mask_sub_2_2_2
  wire :atomics_a_mask_sub_2_1_2
  wire :atomics_a_mask_sub_3_2_2
  wire :atomics_a_mask_sub_3_1_2
  wire :atomics_a_mask_sub_sub_size_3
  wire :atomics_a_mask_sub_sub_0_1_3
  wire :atomics_a_mask_sub_sub_1_1_3
  wire :atomics_a_mask_sub_size_3
  wire :atomics_a_mask_sub_0_2_3
  wire :atomics_a_mask_sub_0_1_3
  wire :atomics_a_mask_sub_1_2_3
  wire :atomics_a_mask_sub_1_1_3
  wire :atomics_a_mask_sub_2_2_3
  wire :atomics_a_mask_sub_2_1_3
  wire :atomics_a_mask_sub_3_2_3
  wire :atomics_a_mask_sub_3_1_3
  wire :atomics_a_mask_sub_sub_size_4
  wire :atomics_a_mask_sub_sub_0_1_4
  wire :atomics_a_mask_sub_sub_1_1_4
  wire :atomics_a_mask_sub_size_4
  wire :atomics_a_mask_sub_0_2_4
  wire :atomics_a_mask_sub_0_1_4
  wire :atomics_a_mask_sub_1_2_4
  wire :atomics_a_mask_sub_1_1_4
  wire :atomics_a_mask_sub_2_2_4
  wire :atomics_a_mask_sub_2_1_4
  wire :atomics_a_mask_sub_3_2_4
  wire :atomics_a_mask_sub_3_1_4
  wire :atomics_a_mask_sub_sub_size_5
  wire :atomics_a_mask_sub_sub_0_1_5
  wire :atomics_a_mask_sub_sub_1_1_5
  wire :atomics_a_mask_sub_size_5
  wire :atomics_a_mask_sub_0_2_5
  wire :atomics_a_mask_sub_0_1_5
  wire :atomics_a_mask_sub_1_2_5
  wire :atomics_a_mask_sub_1_1_5
  wire :atomics_a_mask_sub_2_2_5
  wire :atomics_a_mask_sub_2_1_5
  wire :atomics_a_mask_sub_3_2_5
  wire :atomics_a_mask_sub_3_1_5
  wire :atomics_a_mask_sub_sub_size_6
  wire :atomics_a_mask_sub_sub_0_1_6
  wire :atomics_a_mask_sub_sub_1_1_6
  wire :atomics_a_mask_sub_size_6
  wire :atomics_a_mask_sub_0_2_6
  wire :atomics_a_mask_sub_0_1_6
  wire :atomics_a_mask_sub_1_2_6
  wire :atomics_a_mask_sub_1_1_6
  wire :atomics_a_mask_sub_2_2_6
  wire :atomics_a_mask_sub_2_1_6
  wire :atomics_a_mask_sub_3_2_6
  wire :atomics_a_mask_sub_3_1_6
  wire :atomics_a_mask_sub_sub_size_7
  wire :atomics_a_mask_sub_sub_0_1_7
  wire :atomics_a_mask_sub_sub_1_1_7
  wire :atomics_a_mask_sub_size_7
  wire :atomics_a_mask_sub_0_2_7
  wire :atomics_a_mask_sub_0_1_7
  wire :atomics_a_mask_sub_1_2_7
  wire :atomics_a_mask_sub_1_1_7
  wire :atomics_a_mask_sub_2_2_7
  wire :atomics_a_mask_sub_2_1_7
  wire :atomics_a_mask_sub_3_2_7
  wire :atomics_a_mask_sub_3_1_7
  wire :atomics_a_mask_sub_sub_size_8
  wire :atomics_a_mask_sub_sub_0_1_8
  wire :atomics_a_mask_sub_sub_1_1_8
  wire :atomics_a_mask_sub_size_8
  wire :atomics_a_mask_sub_0_2_8
  wire :atomics_a_mask_sub_0_1_8
  wire :atomics_a_mask_sub_1_2_8
  wire :atomics_a_mask_sub_1_1_8
  wire :atomics_a_mask_sub_2_2_8
  wire :atomics_a_mask_sub_2_1_8
  wire :atomics_a_mask_sub_3_2_8
  wire :atomics_a_mask_sub_3_1_8
  wire :_send_resp_T_7
  wire :_send_resp_T_8
  wire :_send_resp_T_9
  wire :_send_resp_T_10
  wire :_GEN
  wire :_send_resp_T_14
  wire :_send_resp_T_15
  wire :_send_resp_T_16
  wire :_send_resp_T_17
  wire :_send_resp_T_18
  wire :_GEN_0
  wire :atomics_mask, width: 8
  wire :io_mem_access_valid_0
  wire :_io_mem_access_bits_T_16
  wire :_send_resp_T
  wire :_send_resp_T_1
  wire :_send_resp_T_2
  wire :_send_resp_T_3
  wire :_io_mem_access_bits_T_41
  wire :_GEN_1
  wire :send_resp
  wire :io_resp_valid_0
  wire :io_resp_bits_data_zeroed, width: 32
  wire :io_resp_bits_data_zeroed_1, width: 16
  wire :io_resp_bits_data_zeroed_2, width: 8
  wire :_GEN_2
  wire :_GEN_3

  sequential clock: :clock do
    req_uop_uopc <= mux(_GEN_2, io_req_bits_uop_uopc, req_uop_uopc)
    req_uop_inst <= mux(_GEN_2, io_req_bits_uop_inst, req_uop_inst)
    req_uop_debug_inst <= mux(_GEN_2, io_req_bits_uop_debug_inst, req_uop_debug_inst)
    req_uop_is_rvc <= mux(_GEN_2, io_req_bits_uop_is_rvc, req_uop_is_rvc)
    req_uop_debug_pc <= mux(_GEN_2, io_req_bits_uop_debug_pc, req_uop_debug_pc)
    req_uop_iq_type <= mux(_GEN_2, io_req_bits_uop_iq_type, req_uop_iq_type)
    req_uop_fu_code <= mux(_GEN_2, io_req_bits_uop_fu_code, req_uop_fu_code)
    req_uop_ctrl_br_type <= mux(_GEN_2, io_req_bits_uop_ctrl_br_type, req_uop_ctrl_br_type)
    req_uop_ctrl_op1_sel <= mux(_GEN_2, io_req_bits_uop_ctrl_op1_sel, req_uop_ctrl_op1_sel)
    req_uop_ctrl_op2_sel <= mux(_GEN_2, io_req_bits_uop_ctrl_op2_sel, req_uop_ctrl_op2_sel)
    req_uop_ctrl_imm_sel <= mux(_GEN_2, io_req_bits_uop_ctrl_imm_sel, req_uop_ctrl_imm_sel)
    req_uop_ctrl_op_fcn <= mux(_GEN_2, io_req_bits_uop_ctrl_op_fcn, req_uop_ctrl_op_fcn)
    req_uop_ctrl_fcn_dw <= mux(_GEN_2, io_req_bits_uop_ctrl_fcn_dw, req_uop_ctrl_fcn_dw)
    req_uop_ctrl_csr_cmd <= mux(_GEN_2, io_req_bits_uop_ctrl_csr_cmd, req_uop_ctrl_csr_cmd)
    req_uop_ctrl_is_load <= mux(_GEN_2, io_req_bits_uop_ctrl_is_load, req_uop_ctrl_is_load)
    req_uop_ctrl_is_sta <= mux(_GEN_2, io_req_bits_uop_ctrl_is_sta, req_uop_ctrl_is_sta)
    req_uop_ctrl_is_std <= mux(_GEN_2, io_req_bits_uop_ctrl_is_std, req_uop_ctrl_is_std)
    req_uop_iw_state <= mux(_GEN_2, io_req_bits_uop_iw_state, req_uop_iw_state)
    req_uop_iw_p1_poisoned <= mux(_GEN_2, io_req_bits_uop_iw_p1_poisoned, req_uop_iw_p1_poisoned)
    req_uop_iw_p2_poisoned <= mux(_GEN_2, io_req_bits_uop_iw_p2_poisoned, req_uop_iw_p2_poisoned)
    req_uop_is_br <= mux(_GEN_2, io_req_bits_uop_is_br, req_uop_is_br)
    req_uop_is_jalr <= mux(_GEN_2, io_req_bits_uop_is_jalr, req_uop_is_jalr)
    req_uop_is_jal <= mux(_GEN_2, io_req_bits_uop_is_jal, req_uop_is_jal)
    req_uop_is_sfb <= mux(_GEN_2, io_req_bits_uop_is_sfb, req_uop_is_sfb)
    req_uop_br_mask <= mux(_GEN_2, io_req_bits_uop_br_mask, req_uop_br_mask)
    req_uop_br_tag <= mux(_GEN_2, io_req_bits_uop_br_tag, req_uop_br_tag)
    req_uop_ftq_idx <= mux(_GEN_2, io_req_bits_uop_ftq_idx, req_uop_ftq_idx)
    req_uop_edge_inst <= mux(_GEN_2, io_req_bits_uop_edge_inst, req_uop_edge_inst)
    req_uop_pc_lob <= mux(_GEN_2, io_req_bits_uop_pc_lob, req_uop_pc_lob)
    req_uop_taken <= mux(_GEN_2, io_req_bits_uop_taken, req_uop_taken)
    req_uop_imm_packed <= mux(_GEN_2, io_req_bits_uop_imm_packed, req_uop_imm_packed)
    req_uop_csr_addr <= mux(_GEN_2, io_req_bits_uop_csr_addr, req_uop_csr_addr)
    req_uop_rob_idx <= mux(_GEN_2, io_req_bits_uop_rob_idx, req_uop_rob_idx)
    req_uop_ldq_idx <= mux(_GEN_2, io_req_bits_uop_ldq_idx, req_uop_ldq_idx)
    req_uop_stq_idx <= mux(_GEN_2, io_req_bits_uop_stq_idx, req_uop_stq_idx)
    req_uop_rxq_idx <= mux(_GEN_2, io_req_bits_uop_rxq_idx, req_uop_rxq_idx)
    req_uop_pdst <= mux(_GEN_2, io_req_bits_uop_pdst, req_uop_pdst)
    req_uop_prs1 <= mux(_GEN_2, io_req_bits_uop_prs1, req_uop_prs1)
    req_uop_prs2 <= mux(_GEN_2, io_req_bits_uop_prs2, req_uop_prs2)
    req_uop_prs3 <= mux(_GEN_2, io_req_bits_uop_prs3, req_uop_prs3)
    req_uop_ppred <= mux(_GEN_2, io_req_bits_uop_ppred, req_uop_ppred)
    req_uop_prs1_busy <= mux(_GEN_2, io_req_bits_uop_prs1_busy, req_uop_prs1_busy)
    req_uop_prs2_busy <= mux(_GEN_2, io_req_bits_uop_prs2_busy, req_uop_prs2_busy)
    req_uop_prs3_busy <= mux(_GEN_2, io_req_bits_uop_prs3_busy, req_uop_prs3_busy)
    req_uop_ppred_busy <= mux(_GEN_2, io_req_bits_uop_ppred_busy, req_uop_ppred_busy)
    req_uop_stale_pdst <= mux(_GEN_2, io_req_bits_uop_stale_pdst, req_uop_stale_pdst)
    req_uop_exception <= mux(_GEN_2, io_req_bits_uop_exception, req_uop_exception)
    req_uop_exc_cause <= mux(_GEN_2, io_req_bits_uop_exc_cause, req_uop_exc_cause)
    req_uop_bypassable <= mux(_GEN_2, io_req_bits_uop_bypassable, req_uop_bypassable)
    req_uop_mem_cmd <= mux(_GEN_2, io_req_bits_uop_mem_cmd, req_uop_mem_cmd)
    req_uop_mem_size <= mux(_GEN_2, io_req_bits_uop_mem_size, req_uop_mem_size)
    req_uop_mem_signed <= mux(_GEN_2, io_req_bits_uop_mem_signed, req_uop_mem_signed)
    req_uop_is_fence <= mux(_GEN_2, io_req_bits_uop_is_fence, req_uop_is_fence)
    req_uop_is_fencei <= mux(_GEN_2, io_req_bits_uop_is_fencei, req_uop_is_fencei)
    req_uop_is_amo <= mux(_GEN_2, io_req_bits_uop_is_amo, req_uop_is_amo)
    req_uop_uses_ldq <= mux(_GEN_2, io_req_bits_uop_uses_ldq, req_uop_uses_ldq)
    req_uop_uses_stq <= mux(_GEN_2, io_req_bits_uop_uses_stq, req_uop_uses_stq)
    req_uop_is_sys_pc2epc <= mux(_GEN_2, io_req_bits_uop_is_sys_pc2epc, req_uop_is_sys_pc2epc)
    req_uop_is_unique <= mux(_GEN_2, io_req_bits_uop_is_unique, req_uop_is_unique)
    req_uop_flush_on_commit <= mux(_GEN_2, io_req_bits_uop_flush_on_commit, req_uop_flush_on_commit)
    req_uop_ldst_is_rs1 <= mux(_GEN_2, io_req_bits_uop_ldst_is_rs1, req_uop_ldst_is_rs1)
    req_uop_ldst <= mux(_GEN_2, io_req_bits_uop_ldst, req_uop_ldst)
    req_uop_lrs1 <= mux(_GEN_2, io_req_bits_uop_lrs1, req_uop_lrs1)
    req_uop_lrs2 <= mux(_GEN_2, io_req_bits_uop_lrs2, req_uop_lrs2)
    req_uop_lrs3 <= mux(_GEN_2, io_req_bits_uop_lrs3, req_uop_lrs3)
    req_uop_ldst_val <= mux(_GEN_2, io_req_bits_uop_ldst_val, req_uop_ldst_val)
    req_uop_dst_rtype <= mux(_GEN_2, io_req_bits_uop_dst_rtype, req_uop_dst_rtype)
    req_uop_lrs1_rtype <= mux(_GEN_2, io_req_bits_uop_lrs1_rtype, req_uop_lrs1_rtype)
    req_uop_lrs2_rtype <= mux(_GEN_2, io_req_bits_uop_lrs2_rtype, req_uop_lrs2_rtype)
    req_uop_frs3_en <= mux(_GEN_2, io_req_bits_uop_frs3_en, req_uop_frs3_en)
    req_uop_fp_val <= mux(_GEN_2, io_req_bits_uop_fp_val, req_uop_fp_val)
    req_uop_fp_single <= mux(_GEN_2, io_req_bits_uop_fp_single, req_uop_fp_single)
    req_uop_xcpt_pf_if <= mux(_GEN_2, io_req_bits_uop_xcpt_pf_if, req_uop_xcpt_pf_if)
    req_uop_xcpt_ae_if <= mux(_GEN_2, io_req_bits_uop_xcpt_ae_if, req_uop_xcpt_ae_if)
    req_uop_xcpt_ma_if <= mux(_GEN_2, io_req_bits_uop_xcpt_ma_if, req_uop_xcpt_ma_if)
    req_uop_bp_debug_if <= mux(_GEN_2, io_req_bits_uop_bp_debug_if, req_uop_bp_debug_if)
    req_uop_bp_xcpt_if <= mux(_GEN_2, io_req_bits_uop_bp_xcpt_if, req_uop_bp_xcpt_if)
    req_uop_debug_fsrc <= mux(_GEN_2, io_req_bits_uop_debug_fsrc, req_uop_debug_fsrc)
    req_uop_debug_tsrc <= mux(_GEN_2, io_req_bits_uop_debug_tsrc, req_uop_debug_tsrc)
    req_addr <= mux(_GEN_2, io_req_bits_addr, req_addr)
    req_data <= mux(_GEN_2, io_req_bits_data, req_data)
    req_is_hella <= mux(_GEN_2, io_req_bits_is_hella, req_is_hella)
    _grant_word_1 = (_GEN_3 & (((((_send_resp_T | _send_resp_T_1) | _send_resp_T_2) | _send_resp_T_3) | _GEN) | _GEN_0))
    grant_word <= mux(_grant_word_1, io_mem_ack_bits_data, grant_word)
    _state_2 = mux((io_mem_access_ready & io_mem_access_valid_0), lit(2, width: 2), mux(_GEN_2, lit(1, width: 2), state))
    _state_3 = mux((reduce_and(state) & ((~send_resp) | (io_resp_ready & io_resp_valid_0))), lit(0, width: 2), mux(_GEN_3, lit(3, width: 2), _state_2))
    state <= mux(reset, lit(0, width: 2), _state_3)
  end

  behavior do
    io_req_ready_0 <= (state == lit(0, width: 2))
    get_a_mask_sub_sub_size <= (req_uop_mem_size == lit(2, width: 2))
    get_a_mask_sub_sub_0_1 <= (reduce_and(req_uop_mem_size) | (get_a_mask_sub_sub_size & (~req_addr[2])))
    get_a_mask_sub_sub_1_1 <= (reduce_and(req_uop_mem_size) | (get_a_mask_sub_sub_size & req_addr[2]))
    get_a_mask_sub_size <= (req_uop_mem_size == lit(1, width: 2))
    get_a_mask_sub_0_2 <= ((~req_addr[2]) & (~req_addr[1]))
    get_a_mask_sub_0_1 <= (get_a_mask_sub_sub_0_1 | (get_a_mask_sub_size & get_a_mask_sub_0_2))
    get_a_mask_sub_1_2 <= ((~req_addr[2]) & req_addr[1])
    get_a_mask_sub_1_1 <= (get_a_mask_sub_sub_0_1 | (get_a_mask_sub_size & get_a_mask_sub_1_2))
    get_a_mask_sub_2_2 <= (req_addr[2] & (~req_addr[1]))
    get_a_mask_sub_2_1 <= (get_a_mask_sub_sub_1_1 | (get_a_mask_sub_size & get_a_mask_sub_2_2))
    get_a_mask_sub_3_2 <= (req_addr[2] & req_addr[1])
    get_a_mask_sub_3_1 <= (get_a_mask_sub_sub_1_1 | (get_a_mask_sub_size & get_a_mask_sub_3_2))
    put_a_mask_sub_sub_size <= (req_uop_mem_size == lit(2, width: 2))
    put_a_mask_sub_sub_0_1 <= (reduce_and(req_uop_mem_size) | (put_a_mask_sub_sub_size & (~req_addr[2])))
    put_a_mask_sub_sub_1_1 <= (reduce_and(req_uop_mem_size) | (put_a_mask_sub_sub_size & req_addr[2]))
    put_a_mask_sub_size <= (req_uop_mem_size == lit(1, width: 2))
    put_a_mask_sub_0_2 <= ((~req_addr[2]) & (~req_addr[1]))
    put_a_mask_sub_0_1 <= (put_a_mask_sub_sub_0_1 | (put_a_mask_sub_size & put_a_mask_sub_0_2))
    put_a_mask_sub_1_2 <= ((~req_addr[2]) & req_addr[1])
    put_a_mask_sub_1_1 <= (put_a_mask_sub_sub_0_1 | (put_a_mask_sub_size & put_a_mask_sub_1_2))
    put_a_mask_sub_2_2 <= (req_addr[2] & (~req_addr[1]))
    put_a_mask_sub_2_1 <= (put_a_mask_sub_sub_1_1 | (put_a_mask_sub_size & put_a_mask_sub_2_2))
    put_a_mask_sub_3_2 <= (req_addr[2] & req_addr[1])
    put_a_mask_sub_3_1 <= (put_a_mask_sub_sub_1_1 | (put_a_mask_sub_size & put_a_mask_sub_3_2))
    atomics_a_mask_sub_sub_size <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size & req_addr[2]))
    atomics_a_mask_sub_size <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1 <= (atomics_a_mask_sub_sub_0_1 | (atomics_a_mask_sub_size & atomics_a_mask_sub_0_2))
    atomics_a_mask_sub_1_2 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1 <= (atomics_a_mask_sub_sub_0_1 | (atomics_a_mask_sub_size & atomics_a_mask_sub_1_2))
    atomics_a_mask_sub_2_2 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1 <= (atomics_a_mask_sub_sub_1_1 | (atomics_a_mask_sub_size & atomics_a_mask_sub_2_2))
    atomics_a_mask_sub_3_2 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1 <= (atomics_a_mask_sub_sub_1_1 | (atomics_a_mask_sub_size & atomics_a_mask_sub_3_2))
    atomics_a_mask_sub_sub_size_1 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_1 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_1 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_1 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_1 & req_addr[2]))
    atomics_a_mask_sub_size_1 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_1 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_1 <= (atomics_a_mask_sub_sub_0_1_1 | (atomics_a_mask_sub_size_1 & atomics_a_mask_sub_0_2_1))
    atomics_a_mask_sub_1_2_1 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_1 <= (atomics_a_mask_sub_sub_0_1_1 | (atomics_a_mask_sub_size_1 & atomics_a_mask_sub_1_2_1))
    atomics_a_mask_sub_2_2_1 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_1 <= (atomics_a_mask_sub_sub_1_1_1 | (atomics_a_mask_sub_size_1 & atomics_a_mask_sub_2_2_1))
    atomics_a_mask_sub_3_2_1 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_1 <= (atomics_a_mask_sub_sub_1_1_1 | (atomics_a_mask_sub_size_1 & atomics_a_mask_sub_3_2_1))
    atomics_a_mask_sub_sub_size_2 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_2 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_2 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_2 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_2 & req_addr[2]))
    atomics_a_mask_sub_size_2 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_2 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_2 <= (atomics_a_mask_sub_sub_0_1_2 | (atomics_a_mask_sub_size_2 & atomics_a_mask_sub_0_2_2))
    atomics_a_mask_sub_1_2_2 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_2 <= (atomics_a_mask_sub_sub_0_1_2 | (atomics_a_mask_sub_size_2 & atomics_a_mask_sub_1_2_2))
    atomics_a_mask_sub_2_2_2 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_2 <= (atomics_a_mask_sub_sub_1_1_2 | (atomics_a_mask_sub_size_2 & atomics_a_mask_sub_2_2_2))
    atomics_a_mask_sub_3_2_2 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_2 <= (atomics_a_mask_sub_sub_1_1_2 | (atomics_a_mask_sub_size_2 & atomics_a_mask_sub_3_2_2))
    atomics_a_mask_sub_sub_size_3 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_3 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_3 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_3 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_3 & req_addr[2]))
    atomics_a_mask_sub_size_3 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_3 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_3 <= (atomics_a_mask_sub_sub_0_1_3 | (atomics_a_mask_sub_size_3 & atomics_a_mask_sub_0_2_3))
    atomics_a_mask_sub_1_2_3 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_3 <= (atomics_a_mask_sub_sub_0_1_3 | (atomics_a_mask_sub_size_3 & atomics_a_mask_sub_1_2_3))
    atomics_a_mask_sub_2_2_3 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_3 <= (atomics_a_mask_sub_sub_1_1_3 | (atomics_a_mask_sub_size_3 & atomics_a_mask_sub_2_2_3))
    atomics_a_mask_sub_3_2_3 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_3 <= (atomics_a_mask_sub_sub_1_1_3 | (atomics_a_mask_sub_size_3 & atomics_a_mask_sub_3_2_3))
    atomics_a_mask_sub_sub_size_4 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_4 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_4 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_4 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_4 & req_addr[2]))
    atomics_a_mask_sub_size_4 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_4 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_4 <= (atomics_a_mask_sub_sub_0_1_4 | (atomics_a_mask_sub_size_4 & atomics_a_mask_sub_0_2_4))
    atomics_a_mask_sub_1_2_4 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_4 <= (atomics_a_mask_sub_sub_0_1_4 | (atomics_a_mask_sub_size_4 & atomics_a_mask_sub_1_2_4))
    atomics_a_mask_sub_2_2_4 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_4 <= (atomics_a_mask_sub_sub_1_1_4 | (atomics_a_mask_sub_size_4 & atomics_a_mask_sub_2_2_4))
    atomics_a_mask_sub_3_2_4 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_4 <= (atomics_a_mask_sub_sub_1_1_4 | (atomics_a_mask_sub_size_4 & atomics_a_mask_sub_3_2_4))
    atomics_a_mask_sub_sub_size_5 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_5 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_5 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_5 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_5 & req_addr[2]))
    atomics_a_mask_sub_size_5 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_5 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_5 <= (atomics_a_mask_sub_sub_0_1_5 | (atomics_a_mask_sub_size_5 & atomics_a_mask_sub_0_2_5))
    atomics_a_mask_sub_1_2_5 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_5 <= (atomics_a_mask_sub_sub_0_1_5 | (atomics_a_mask_sub_size_5 & atomics_a_mask_sub_1_2_5))
    atomics_a_mask_sub_2_2_5 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_5 <= (atomics_a_mask_sub_sub_1_1_5 | (atomics_a_mask_sub_size_5 & atomics_a_mask_sub_2_2_5))
    atomics_a_mask_sub_3_2_5 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_5 <= (atomics_a_mask_sub_sub_1_1_5 | (atomics_a_mask_sub_size_5 & atomics_a_mask_sub_3_2_5))
    atomics_a_mask_sub_sub_size_6 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_6 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_6 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_6 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_6 & req_addr[2]))
    atomics_a_mask_sub_size_6 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_6 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_6 <= (atomics_a_mask_sub_sub_0_1_6 | (atomics_a_mask_sub_size_6 & atomics_a_mask_sub_0_2_6))
    atomics_a_mask_sub_1_2_6 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_6 <= (atomics_a_mask_sub_sub_0_1_6 | (atomics_a_mask_sub_size_6 & atomics_a_mask_sub_1_2_6))
    atomics_a_mask_sub_2_2_6 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_6 <= (atomics_a_mask_sub_sub_1_1_6 | (atomics_a_mask_sub_size_6 & atomics_a_mask_sub_2_2_6))
    atomics_a_mask_sub_3_2_6 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_6 <= (atomics_a_mask_sub_sub_1_1_6 | (atomics_a_mask_sub_size_6 & atomics_a_mask_sub_3_2_6))
    atomics_a_mask_sub_sub_size_7 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_7 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_7 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_7 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_7 & req_addr[2]))
    atomics_a_mask_sub_size_7 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_7 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_7 <= (atomics_a_mask_sub_sub_0_1_7 | (atomics_a_mask_sub_size_7 & atomics_a_mask_sub_0_2_7))
    atomics_a_mask_sub_1_2_7 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_7 <= (atomics_a_mask_sub_sub_0_1_7 | (atomics_a_mask_sub_size_7 & atomics_a_mask_sub_1_2_7))
    atomics_a_mask_sub_2_2_7 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_7 <= (atomics_a_mask_sub_sub_1_1_7 | (atomics_a_mask_sub_size_7 & atomics_a_mask_sub_2_2_7))
    atomics_a_mask_sub_3_2_7 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_7 <= (atomics_a_mask_sub_sub_1_1_7 | (atomics_a_mask_sub_size_7 & atomics_a_mask_sub_3_2_7))
    atomics_a_mask_sub_sub_size_8 <= (req_uop_mem_size == lit(2, width: 2))
    atomics_a_mask_sub_sub_0_1_8 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_8 & (~req_addr[2])))
    atomics_a_mask_sub_sub_1_1_8 <= (reduce_and(req_uop_mem_size) | (atomics_a_mask_sub_sub_size_8 & req_addr[2]))
    atomics_a_mask_sub_size_8 <= (req_uop_mem_size == lit(1, width: 2))
    atomics_a_mask_sub_0_2_8 <= ((~req_addr[2]) & (~req_addr[1]))
    atomics_a_mask_sub_0_1_8 <= (atomics_a_mask_sub_sub_0_1_8 | (atomics_a_mask_sub_size_8 & atomics_a_mask_sub_0_2_8))
    atomics_a_mask_sub_1_2_8 <= ((~req_addr[2]) & req_addr[1])
    atomics_a_mask_sub_1_1_8 <= (atomics_a_mask_sub_sub_0_1_8 | (atomics_a_mask_sub_size_8 & atomics_a_mask_sub_1_2_8))
    atomics_a_mask_sub_2_2_8 <= (req_addr[2] & (~req_addr[1]))
    atomics_a_mask_sub_2_1_8 <= (atomics_a_mask_sub_sub_1_1_8 | (atomics_a_mask_sub_size_8 & atomics_a_mask_sub_2_2_8))
    atomics_a_mask_sub_3_2_8 <= (req_addr[2] & req_addr[1])
    atomics_a_mask_sub_3_1_8 <= (atomics_a_mask_sub_sub_1_1_8 | (atomics_a_mask_sub_size_8 & atomics_a_mask_sub_3_2_8))
    _send_resp_T_7 <= (req_uop_mem_cmd == lit(4, width: 5))
    _send_resp_T_8 <= (req_uop_mem_cmd == lit(9, width: 5))
    _send_resp_T_9 <= (req_uop_mem_cmd == lit(10, width: 5))
    _send_resp_T_10 <= (req_uop_mem_cmd == lit(11, width: 5))
    _GEN <= (((_send_resp_T_10 | _send_resp_T_9) | _send_resp_T_8) | _send_resp_T_7)
    _send_resp_T_14 <= (req_uop_mem_cmd == lit(8, width: 5))
    _send_resp_T_15 <= (req_uop_mem_cmd == lit(12, width: 5))
    _send_resp_T_16 <= (req_uop_mem_cmd == lit(13, width: 5))
    _send_resp_T_17 <= (req_uop_mem_cmd == lit(14, width: 5))
    _send_resp_T_18 <= (req_uop_mem_cmd == lit(15, width: 5))
    _GEN_0 <= ((((_send_resp_T_18 | _send_resp_T_17) | _send_resp_T_16) | _send_resp_T_15) | _send_resp_T_14)
    _atomics_mask_4 = cat(
      (atomics_a_mask_sub_3_1_8 | (atomics_a_mask_sub_3_2_8 & req_addr[0])),
      (atomics_a_mask_sub_3_1_8 | (atomics_a_mask_sub_3_2_8 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_8 | (atomics_a_mask_sub_2_2_8 & req_addr[0])),
      (atomics_a_mask_sub_2_1_8 | (atomics_a_mask_sub_2_2_8 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_8 | (atomics_a_mask_sub_1_2_8 & req_addr[0])),
      (atomics_a_mask_sub_1_1_8 | (atomics_a_mask_sub_1_2_8 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_8 | (atomics_a_mask_sub_0_2_8 & req_addr[0])),
      (atomics_a_mask_sub_0_1_8 | (atomics_a_mask_sub_0_2_8 & (~req_addr[0])))
    )
    _atomics_mask_5 = cat(
      (atomics_a_mask_sub_3_1_7 | (atomics_a_mask_sub_3_2_7 & req_addr[0])),
      (atomics_a_mask_sub_3_1_7 | (atomics_a_mask_sub_3_2_7 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_7 | (atomics_a_mask_sub_2_2_7 & req_addr[0])),
      (atomics_a_mask_sub_2_1_7 | (atomics_a_mask_sub_2_2_7 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_7 | (atomics_a_mask_sub_1_2_7 & req_addr[0])),
      (atomics_a_mask_sub_1_1_7 | (atomics_a_mask_sub_1_2_7 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_7 | (atomics_a_mask_sub_0_2_7 & req_addr[0])),
      (atomics_a_mask_sub_0_1_7 | (atomics_a_mask_sub_0_2_7 & (~req_addr[0])))
    )
    _atomics_mask_6 = cat(
      (atomics_a_mask_sub_3_1_6 | (atomics_a_mask_sub_3_2_6 & req_addr[0])),
      (atomics_a_mask_sub_3_1_6 | (atomics_a_mask_sub_3_2_6 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_6 | (atomics_a_mask_sub_2_2_6 & req_addr[0])),
      (atomics_a_mask_sub_2_1_6 | (atomics_a_mask_sub_2_2_6 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_6 | (atomics_a_mask_sub_1_2_6 & req_addr[0])),
      (atomics_a_mask_sub_1_1_6 | (atomics_a_mask_sub_1_2_6 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_6 | (atomics_a_mask_sub_0_2_6 & req_addr[0])),
      (atomics_a_mask_sub_0_1_6 | (atomics_a_mask_sub_0_2_6 & (~req_addr[0])))
    )
    _atomics_mask_7 = cat(
      (atomics_a_mask_sub_3_1_5 | (atomics_a_mask_sub_3_2_5 & req_addr[0])),
      (atomics_a_mask_sub_3_1_5 | (atomics_a_mask_sub_3_2_5 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_5 | (atomics_a_mask_sub_2_2_5 & req_addr[0])),
      (atomics_a_mask_sub_2_1_5 | (atomics_a_mask_sub_2_2_5 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_5 | (atomics_a_mask_sub_1_2_5 & req_addr[0])),
      (atomics_a_mask_sub_1_1_5 | (atomics_a_mask_sub_1_2_5 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_5 | (atomics_a_mask_sub_0_2_5 & req_addr[0])),
      (atomics_a_mask_sub_0_1_5 | (atomics_a_mask_sub_0_2_5 & (~req_addr[0])))
    )
    _atomics_mask_8 = cat(
      (atomics_a_mask_sub_3_1_4 | (atomics_a_mask_sub_3_2_4 & req_addr[0])),
      (atomics_a_mask_sub_3_1_4 | (atomics_a_mask_sub_3_2_4 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_4 | (atomics_a_mask_sub_2_2_4 & req_addr[0])),
      (atomics_a_mask_sub_2_1_4 | (atomics_a_mask_sub_2_2_4 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_4 | (atomics_a_mask_sub_1_2_4 & req_addr[0])),
      (atomics_a_mask_sub_1_1_4 | (atomics_a_mask_sub_1_2_4 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_4 | (atomics_a_mask_sub_0_2_4 & req_addr[0])),
      (atomics_a_mask_sub_0_1_4 | (atomics_a_mask_sub_0_2_4 & (~req_addr[0])))
    )
    _atomics_mask_9 = cat(
      (atomics_a_mask_sub_3_1_3 | (atomics_a_mask_sub_3_2_3 & req_addr[0])),
      (atomics_a_mask_sub_3_1_3 | (atomics_a_mask_sub_3_2_3 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_3 | (atomics_a_mask_sub_2_2_3 & req_addr[0])),
      (atomics_a_mask_sub_2_1_3 | (atomics_a_mask_sub_2_2_3 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_3 | (atomics_a_mask_sub_1_2_3 & req_addr[0])),
      (atomics_a_mask_sub_1_1_3 | (atomics_a_mask_sub_1_2_3 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_3 | (atomics_a_mask_sub_0_2_3 & req_addr[0])),
      (atomics_a_mask_sub_0_1_3 | (atomics_a_mask_sub_0_2_3 & (~req_addr[0])))
    )
    _atomics_mask_10 = cat(
      (atomics_a_mask_sub_3_1_2 | (atomics_a_mask_sub_3_2_2 & req_addr[0])),
      (atomics_a_mask_sub_3_1_2 | (atomics_a_mask_sub_3_2_2 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_2 | (atomics_a_mask_sub_2_2_2 & req_addr[0])),
      (atomics_a_mask_sub_2_1_2 | (atomics_a_mask_sub_2_2_2 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_2 | (atomics_a_mask_sub_1_2_2 & req_addr[0])),
      (atomics_a_mask_sub_1_1_2 | (atomics_a_mask_sub_1_2_2 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_2 | (atomics_a_mask_sub_0_2_2 & req_addr[0])),
      (atomics_a_mask_sub_0_1_2 | (atomics_a_mask_sub_0_2_2 & (~req_addr[0])))
    )
    _atomics_mask_11 = cat(
      (atomics_a_mask_sub_3_1_1 | (atomics_a_mask_sub_3_2_1 & req_addr[0])),
      (atomics_a_mask_sub_3_1_1 | (atomics_a_mask_sub_3_2_1 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1_1 | (atomics_a_mask_sub_2_2_1 & req_addr[0])),
      (atomics_a_mask_sub_2_1_1 | (atomics_a_mask_sub_2_2_1 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1_1 | (atomics_a_mask_sub_1_2_1 & req_addr[0])),
      (atomics_a_mask_sub_1_1_1 | (atomics_a_mask_sub_1_2_1 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1_1 | (atomics_a_mask_sub_0_2_1 & req_addr[0])),
      (atomics_a_mask_sub_0_1_1 | (atomics_a_mask_sub_0_2_1 & (~req_addr[0])))
    )
    _atomics_mask_12 = cat(
      (atomics_a_mask_sub_3_1 | (atomics_a_mask_sub_3_2 & req_addr[0])),
      (atomics_a_mask_sub_3_1 | (atomics_a_mask_sub_3_2 & (~req_addr[0]))),
      (atomics_a_mask_sub_2_1 | (atomics_a_mask_sub_2_2 & req_addr[0])),
      (atomics_a_mask_sub_2_1 | (atomics_a_mask_sub_2_2 & (~req_addr[0]))),
      (atomics_a_mask_sub_1_1 | (atomics_a_mask_sub_1_2 & req_addr[0])),
      (atomics_a_mask_sub_1_1 | (atomics_a_mask_sub_1_2 & (~req_addr[0]))),
      (atomics_a_mask_sub_0_1 | (atomics_a_mask_sub_0_2 & req_addr[0])),
      (atomics_a_mask_sub_0_1 | (atomics_a_mask_sub_0_2 & (~req_addr[0])))
    )
    _atomics_mask_13 = mux(_send_resp_T_9, _atomics_mask_10, mux(_send_resp_T_8, _atomics_mask_11, mux(_send_resp_T_7, _atomics_mask_12, lit(0, width: 8))))
    _atomics_mask_14 = mux(_send_resp_T_15, _atomics_mask_7, mux(_send_resp_T_14, _atomics_mask_8, mux(_send_resp_T_10, _atomics_mask_9, _atomics_mask_13)))
    atomics_mask <= mux(_send_resp_T_18, _atomics_mask_4, mux(_send_resp_T_17, _atomics_mask_5, mux(_send_resp_T_16, _atomics_mask_6, _atomics_mask_14)))
    io_mem_access_valid_0 <= (state == lit(1, width: 2))
    __io_mem_access_bits_t_16_15 = (((((_send_resp_T_7 | _send_resp_T_8) | _send_resp_T_9) | _send_resp_T_10) | _send_resp_T_14) | _send_resp_T_15)
    _io_mem_access_bits_T_16 <= (((__io_mem_access_bits_t_16_15 | _send_resp_T_16) | _send_resp_T_17) | _send_resp_T_18)
    _send_resp_T <= (req_uop_mem_cmd == lit(0, width: 5))
    _send_resp_T_1 <= (req_uop_mem_cmd == lit(16, width: 5))
    _send_resp_T_2 <= (req_uop_mem_cmd == lit(6, width: 5))
    _send_resp_T_3 <= (req_uop_mem_cmd == lit(7, width: 5))
    __io_mem_access_bits_t_41_16 = (((((_send_resp_T | _send_resp_T_1) | _send_resp_T_2) | _send_resp_T_3) | _send_resp_T_7) | _send_resp_T_8)
    __io_mem_access_bits_t_41_17 = ((((__io_mem_access_bits_t_41_16 | _send_resp_T_9) | _send_resp_T_10) | _send_resp_T_14) | _send_resp_T_15)
    _io_mem_access_bits_T_41 <= (((__io_mem_access_bits_t_41_17 | _send_resp_T_16) | _send_resp_T_17) | _send_resp_T_18)
    __gen_1_18 = (((((~_io_mem_access_bits_T_16) | _send_resp_T_18) | _send_resp_T_17) | _send_resp_T_16) | _send_resp_T_15)
    _GEN_1 <= (((((__gen_1_18 | _send_resp_T_14) | _send_resp_T_10) | _send_resp_T_9) | _send_resp_T_8) | _send_resp_T_7)
    send_resp <= (((__io_mem_access_bits_t_41_17 | _send_resp_T_16) | _send_resp_T_17) | _send_resp_T_18)
    io_resp_valid_0 <= (reduce_and(state) & send_resp)
    io_resp_bits_data_zeroed <= mux(req_addr[2], grant_word[63..32], grant_word[31..0])
    io_resp_bits_data_zeroed_1 <= mux(req_addr[1], io_resp_bits_data_zeroed[31..16], io_resp_bits_data_zeroed[15..0])
    io_resp_bits_data_zeroed_2 <= mux(req_addr[0], io_resp_bits_data_zeroed_1[15..8], io_resp_bits_data_zeroed_1[7..0])
    _GEN_2 <= (io_req_ready_0 & io_req_valid)
    _GEN_3 <= ((state == lit(2, width: 2)) & io_mem_ack_valid)
    io_req_ready <= io_req_ready_0
    io_resp_valid <= io_resp_valid_0
    io_resp_bits_uop_uopc <= req_uop_uopc
    io_resp_bits_uop_inst <= req_uop_inst
    io_resp_bits_uop_debug_inst <= req_uop_debug_inst
    io_resp_bits_uop_is_rvc <= req_uop_is_rvc
    io_resp_bits_uop_debug_pc <= req_uop_debug_pc
    io_resp_bits_uop_iq_type <= req_uop_iq_type
    io_resp_bits_uop_fu_code <= req_uop_fu_code
    io_resp_bits_uop_ctrl_br_type <= req_uop_ctrl_br_type
    io_resp_bits_uop_ctrl_op1_sel <= req_uop_ctrl_op1_sel
    io_resp_bits_uop_ctrl_op2_sel <= req_uop_ctrl_op2_sel
    io_resp_bits_uop_ctrl_imm_sel <= req_uop_ctrl_imm_sel
    io_resp_bits_uop_ctrl_op_fcn <= req_uop_ctrl_op_fcn
    io_resp_bits_uop_ctrl_fcn_dw <= req_uop_ctrl_fcn_dw
    io_resp_bits_uop_ctrl_csr_cmd <= req_uop_ctrl_csr_cmd
    io_resp_bits_uop_ctrl_is_load <= req_uop_ctrl_is_load
    io_resp_bits_uop_ctrl_is_sta <= req_uop_ctrl_is_sta
    io_resp_bits_uop_ctrl_is_std <= req_uop_ctrl_is_std
    io_resp_bits_uop_iw_state <= req_uop_iw_state
    io_resp_bits_uop_iw_p1_poisoned <= req_uop_iw_p1_poisoned
    io_resp_bits_uop_iw_p2_poisoned <= req_uop_iw_p2_poisoned
    io_resp_bits_uop_is_br <= req_uop_is_br
    io_resp_bits_uop_is_jalr <= req_uop_is_jalr
    io_resp_bits_uop_is_jal <= req_uop_is_jal
    io_resp_bits_uop_is_sfb <= req_uop_is_sfb
    io_resp_bits_uop_br_mask <= req_uop_br_mask
    io_resp_bits_uop_br_tag <= req_uop_br_tag
    io_resp_bits_uop_ftq_idx <= req_uop_ftq_idx
    io_resp_bits_uop_edge_inst <= req_uop_edge_inst
    io_resp_bits_uop_pc_lob <= req_uop_pc_lob
    io_resp_bits_uop_taken <= req_uop_taken
    io_resp_bits_uop_imm_packed <= req_uop_imm_packed
    io_resp_bits_uop_csr_addr <= req_uop_csr_addr
    io_resp_bits_uop_rob_idx <= req_uop_rob_idx
    io_resp_bits_uop_ldq_idx <= req_uop_ldq_idx
    io_resp_bits_uop_stq_idx <= req_uop_stq_idx
    io_resp_bits_uop_rxq_idx <= req_uop_rxq_idx
    io_resp_bits_uop_pdst <= req_uop_pdst
    io_resp_bits_uop_prs1 <= req_uop_prs1
    io_resp_bits_uop_prs2 <= req_uop_prs2
    io_resp_bits_uop_prs3 <= req_uop_prs3
    io_resp_bits_uop_ppred <= req_uop_ppred
    io_resp_bits_uop_prs1_busy <= req_uop_prs1_busy
    io_resp_bits_uop_prs2_busy <= req_uop_prs2_busy
    io_resp_bits_uop_prs3_busy <= req_uop_prs3_busy
    io_resp_bits_uop_ppred_busy <= req_uop_ppred_busy
    io_resp_bits_uop_stale_pdst <= req_uop_stale_pdst
    io_resp_bits_uop_exception <= req_uop_exception
    io_resp_bits_uop_exc_cause <= req_uop_exc_cause
    io_resp_bits_uop_bypassable <= req_uop_bypassable
    io_resp_bits_uop_mem_cmd <= req_uop_mem_cmd
    io_resp_bits_uop_mem_size <= req_uop_mem_size
    io_resp_bits_uop_mem_signed <= req_uop_mem_signed
    io_resp_bits_uop_is_fence <= req_uop_is_fence
    io_resp_bits_uop_is_fencei <= req_uop_is_fencei
    io_resp_bits_uop_is_amo <= req_uop_is_amo
    io_resp_bits_uop_uses_ldq <= req_uop_uses_ldq
    io_resp_bits_uop_uses_stq <= req_uop_uses_stq
    io_resp_bits_uop_is_sys_pc2epc <= req_uop_is_sys_pc2epc
    io_resp_bits_uop_is_unique <= req_uop_is_unique
    io_resp_bits_uop_flush_on_commit <= req_uop_flush_on_commit
    io_resp_bits_uop_ldst_is_rs1 <= req_uop_ldst_is_rs1
    io_resp_bits_uop_ldst <= req_uop_ldst
    io_resp_bits_uop_lrs1 <= req_uop_lrs1
    io_resp_bits_uop_lrs2 <= req_uop_lrs2
    io_resp_bits_uop_lrs3 <= req_uop_lrs3
    io_resp_bits_uop_ldst_val <= req_uop_ldst_val
    io_resp_bits_uop_dst_rtype <= req_uop_dst_rtype
    io_resp_bits_uop_lrs1_rtype <= req_uop_lrs1_rtype
    io_resp_bits_uop_lrs2_rtype <= req_uop_lrs2_rtype
    io_resp_bits_uop_frs3_en <= req_uop_frs3_en
    io_resp_bits_uop_fp_val <= req_uop_fp_val
    io_resp_bits_uop_fp_single <= req_uop_fp_single
    io_resp_bits_uop_xcpt_pf_if <= req_uop_xcpt_pf_if
    io_resp_bits_uop_xcpt_ae_if <= req_uop_xcpt_ae_if
    io_resp_bits_uop_xcpt_ma_if <= req_uop_xcpt_ma_if
    io_resp_bits_uop_bp_debug_if <= req_uop_bp_debug_if
    io_resp_bits_uop_bp_xcpt_if <= req_uop_bp_xcpt_if
    io_resp_bits_uop_debug_fsrc <= req_uop_debug_fsrc
    io_resp_bits_uop_debug_tsrc <= req_uop_debug_tsrc
    _io_resp_bits_data_19 = mux((req_uop_mem_size == lit(2, width: 2)), (req_uop_mem_signed & io_resp_bits_data_zeroed[31]).replicate(32), grant_word[63..32])
    _io_resp_bits_data_20 = mux((req_uop_mem_size == lit(1, width: 2)), (req_uop_mem_signed & io_resp_bits_data_zeroed_1[15]).replicate(48), cat(_io_resp_bits_data_19, io_resp_bits_data_zeroed[31..16]))
    _io_resp_bits_data_21 = mux((req_uop_mem_size == lit(0, width: 2)), (req_uop_mem_signed & io_resp_bits_data_zeroed_2[7]).replicate(56), cat(_io_resp_bits_data_20, io_resp_bits_data_zeroed_1[15..8]))
    io_resp_bits_data <= cat(_io_resp_bits_data_21, io_resp_bits_data_zeroed_2)
    io_resp_bits_is_hella <= req_is_hella
    io_mem_access_valid <= io_mem_access_valid_0
    io_mem_access_bits_opcode <= mux(_io_mem_access_bits_T_16, mux(_GEN_0, lit(2, width: 3), mux(_GEN, lit(3, width: 3), lit(0, width: 3))), cat(_io_mem_access_bits_T_41, lit(0, width: 2)))
    _io_mem_access_bits_param_22 = mux(_send_resp_T_9, lit(1, width: 3), mux((_send_resp_T_8 | (~_send_resp_T_7)), lit(0, width: 3), lit(3, width: 3)))
    _io_mem_access_bits_param_23 = mux(_send_resp_T_14, lit(4, width: 3), mux(_send_resp_T_10, lit(2, width: 3), _io_mem_access_bits_param_22))
    _io_mem_access_bits_param_24 = mux(_send_resp_T_16, lit(1, width: 3), mux(_send_resp_T_15, lit(0, width: 3), _io_mem_access_bits_param_23))
    _io_mem_access_bits_param_25 = mux(_send_resp_T_18, lit(3, width: 3), mux(_send_resp_T_17, lit(2, width: 3), _io_mem_access_bits_param_24))
    io_mem_access_bits_param <= mux(_io_mem_access_bits_T_16, _io_mem_access_bits_param_25, lit(0, width: 3))
    io_mem_access_bits_size <= mux(_GEN_1, cat(lit(0, width: 2), req_uop_mem_size), lit(0, width: 4))
    _io_mem_access_bits_source_26 = (((((_send_resp_T_18 | _send_resp_T_17) | _send_resp_T_16) | _send_resp_T_15) | _send_resp_T_14) | _GEN)
    io_mem_access_bits_source <= mux(_io_mem_access_bits_T_16, _io_mem_access_bits_source_26.replicate(2), lit(3, width: 2))
    io_mem_access_bits_address <= mux(_GEN_1, req_addr[31..0], lit(0, width: 32))
    _io_mem_access_bits_mask_27 = cat(
      (get_a_mask_sub_3_1 | (get_a_mask_sub_3_2 & req_addr[0])),
      (get_a_mask_sub_3_1 | (get_a_mask_sub_3_2 & (~req_addr[0]))),
      (get_a_mask_sub_2_1 | (get_a_mask_sub_2_2 & req_addr[0])),
      (get_a_mask_sub_2_1 | (get_a_mask_sub_2_2 & (~req_addr[0]))),
      (get_a_mask_sub_1_1 | (get_a_mask_sub_1_2 & req_addr[0])),
      (get_a_mask_sub_1_1 | (get_a_mask_sub_1_2 & (~req_addr[0]))),
      (get_a_mask_sub_0_1 | (get_a_mask_sub_0_2 & req_addr[0])),
      (get_a_mask_sub_0_1 | (get_a_mask_sub_0_2 & (~req_addr[0])))
    )
    _io_mem_access_bits_mask_28 = cat(
      (put_a_mask_sub_3_1 | (put_a_mask_sub_3_2 & req_addr[0])),
      (put_a_mask_sub_3_1 | (put_a_mask_sub_3_2 & (~req_addr[0]))),
      (put_a_mask_sub_2_1 | (put_a_mask_sub_2_2 & req_addr[0])),
      (put_a_mask_sub_2_1 | (put_a_mask_sub_2_2 & (~req_addr[0]))),
      (put_a_mask_sub_1_1 | (put_a_mask_sub_1_2 & req_addr[0])),
      (put_a_mask_sub_1_1 | (put_a_mask_sub_1_2 & (~req_addr[0]))),
      (put_a_mask_sub_0_1 | (put_a_mask_sub_0_2 & req_addr[0])),
      (put_a_mask_sub_0_1 | (put_a_mask_sub_0_2 & (~req_addr[0])))
    )
    io_mem_access_bits_mask <= mux(_io_mem_access_bits_T_16, atomics_mask, mux(_io_mem_access_bits_T_41, _io_mem_access_bits_mask_27, _io_mem_access_bits_mask_28))
    _io_mem_access_bits_data_29 = (((((_send_resp_T_18 | _send_resp_T_17) | _send_resp_T_16) | _send_resp_T_15) | _send_resp_T_14) | _send_resp_T_10)
    _io_mem_access_bits_data_30 = mux((((_io_mem_access_bits_data_29 | _send_resp_T_9) | _send_resp_T_8) | _send_resp_T_7), req_data, lit(0, width: 64))
    io_mem_access_bits_data <= mux(_io_mem_access_bits_T_16, _io_mem_access_bits_data_30, mux(_io_mem_access_bits_T_41, lit(0, width: 64), req_data))
  end
end
