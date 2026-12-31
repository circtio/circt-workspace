# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RegisterReadDecode_2.sv:2 (fixed configuration)
class RegisterReadDecode2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RegisterReadDecode_2"
  end

  input :io_iss_valid
  input :io_iss_uop_uopc, width: 7
  input :io_iss_uop_inst, width: 32
  input :io_iss_uop_debug_inst, width: 32
  input :io_iss_uop_is_rvc
  input :io_iss_uop_debug_pc, width: 40
  input :io_iss_uop_iq_type, width: 3
  input :io_iss_uop_fu_code, width: 10
  input :io_iss_uop_iw_state, width: 2
  input :io_iss_uop_is_br
  input :io_iss_uop_is_jalr
  input :io_iss_uop_is_jal
  input :io_iss_uop_is_sfb
  input :io_iss_uop_br_mask, width: 8
  input :io_iss_uop_br_tag, width: 3
  input :io_iss_uop_ftq_idx, width: 4
  input :io_iss_uop_edge_inst
  input :io_iss_uop_pc_lob, width: 6
  input :io_iss_uop_taken
  input :io_iss_uop_imm_packed, width: 20
  input :io_iss_uop_csr_addr, width: 12
  input :io_iss_uop_rob_idx, width: 5
  input :io_iss_uop_ldq_idx, width: 3
  input :io_iss_uop_stq_idx, width: 3
  input :io_iss_uop_rxq_idx, width: 2
  input :io_iss_uop_pdst, width: 6
  input :io_iss_uop_prs1, width: 6
  input :io_iss_uop_prs2, width: 6
  input :io_iss_uop_prs3, width: 6
  input :io_iss_uop_ppred, width: 4
  input :io_iss_uop_prs1_busy
  input :io_iss_uop_prs2_busy
  input :io_iss_uop_prs3_busy
  input :io_iss_uop_ppred_busy
  input :io_iss_uop_stale_pdst, width: 6
  input :io_iss_uop_exception
  input :io_iss_uop_exc_cause, width: 64
  input :io_iss_uop_bypassable
  input :io_iss_uop_mem_cmd, width: 5
  input :io_iss_uop_mem_size, width: 2
  input :io_iss_uop_mem_signed
  input :io_iss_uop_is_fence
  input :io_iss_uop_is_fencei
  input :io_iss_uop_is_amo
  input :io_iss_uop_uses_ldq
  input :io_iss_uop_uses_stq
  input :io_iss_uop_is_sys_pc2epc
  input :io_iss_uop_is_unique
  input :io_iss_uop_flush_on_commit
  input :io_iss_uop_ldst_is_rs1
  input :io_iss_uop_ldst, width: 6
  input :io_iss_uop_lrs1, width: 6
  input :io_iss_uop_lrs2, width: 6
  input :io_iss_uop_lrs3, width: 6
  input :io_iss_uop_ldst_val
  input :io_iss_uop_dst_rtype, width: 2
  input :io_iss_uop_lrs1_rtype, width: 2
  input :io_iss_uop_lrs2_rtype, width: 2
  input :io_iss_uop_frs3_en
  input :io_iss_uop_fp_val
  input :io_iss_uop_fp_single
  input :io_iss_uop_xcpt_pf_if
  input :io_iss_uop_xcpt_ae_if
  input :io_iss_uop_xcpt_ma_if
  input :io_iss_uop_bp_debug_if
  input :io_iss_uop_bp_xcpt_if
  input :io_iss_uop_debug_fsrc, width: 2
  input :io_iss_uop_debug_tsrc, width: 2
  output :io_rrd_valid
  output :io_rrd_uop_uopc, width: 7
  output :io_rrd_uop_inst, width: 32
  output :io_rrd_uop_debug_inst, width: 32
  output :io_rrd_uop_is_rvc
  output :io_rrd_uop_debug_pc, width: 40
  output :io_rrd_uop_iq_type, width: 3
  output :io_rrd_uop_fu_code, width: 10
  output :io_rrd_uop_ctrl_br_type, width: 4
  output :io_rrd_uop_ctrl_op1_sel, width: 2
  output :io_rrd_uop_ctrl_op2_sel, width: 3
  output :io_rrd_uop_ctrl_imm_sel, width: 3
  output :io_rrd_uop_ctrl_op_fcn, width: 5
  output :io_rrd_uop_ctrl_fcn_dw
  output :io_rrd_uop_ctrl_csr_cmd, width: 3
  output :io_rrd_uop_ctrl_is_load
  output :io_rrd_uop_ctrl_is_sta
  output :io_rrd_uop_ctrl_is_std
  output :io_rrd_uop_iw_state, width: 2
  output :io_rrd_uop_is_br
  output :io_rrd_uop_is_jalr
  output :io_rrd_uop_is_jal
  output :io_rrd_uop_is_sfb
  output :io_rrd_uop_br_mask, width: 8
  output :io_rrd_uop_br_tag, width: 3
  output :io_rrd_uop_ftq_idx, width: 4
  output :io_rrd_uop_edge_inst
  output :io_rrd_uop_pc_lob, width: 6
  output :io_rrd_uop_taken
  output :io_rrd_uop_imm_packed, width: 20
  output :io_rrd_uop_csr_addr, width: 12
  output :io_rrd_uop_rob_idx, width: 5
  output :io_rrd_uop_ldq_idx, width: 3
  output :io_rrd_uop_stq_idx, width: 3
  output :io_rrd_uop_rxq_idx, width: 2
  output :io_rrd_uop_pdst, width: 6
  output :io_rrd_uop_prs1, width: 6
  output :io_rrd_uop_prs2, width: 6
  output :io_rrd_uop_prs3, width: 6
  output :io_rrd_uop_ppred, width: 4
  output :io_rrd_uop_prs1_busy
  output :io_rrd_uop_prs2_busy
  output :io_rrd_uop_prs3_busy
  output :io_rrd_uop_ppred_busy
  output :io_rrd_uop_stale_pdst, width: 6
  output :io_rrd_uop_exception
  output :io_rrd_uop_exc_cause, width: 64
  output :io_rrd_uop_bypassable
  output :io_rrd_uop_mem_cmd, width: 5
  output :io_rrd_uop_mem_size, width: 2
  output :io_rrd_uop_mem_signed
  output :io_rrd_uop_is_fence
  output :io_rrd_uop_is_fencei
  output :io_rrd_uop_is_amo
  output :io_rrd_uop_uses_ldq
  output :io_rrd_uop_uses_stq
  output :io_rrd_uop_is_sys_pc2epc
  output :io_rrd_uop_is_unique
  output :io_rrd_uop_flush_on_commit
  output :io_rrd_uop_ldst_is_rs1
  output :io_rrd_uop_ldst, width: 6
  output :io_rrd_uop_lrs1, width: 6
  output :io_rrd_uop_lrs2, width: 6
  output :io_rrd_uop_lrs3, width: 6
  output :io_rrd_uop_ldst_val
  output :io_rrd_uop_dst_rtype, width: 2
  output :io_rrd_uop_lrs1_rtype, width: 2
  output :io_rrd_uop_lrs2_rtype, width: 2
  output :io_rrd_uop_frs3_en
  output :io_rrd_uop_fp_val
  output :io_rrd_uop_fp_single
  output :io_rrd_uop_xcpt_pf_if
  output :io_rrd_uop_xcpt_ae_if
  output :io_rrd_uop_xcpt_ma_if
  output :io_rrd_uop_bp_debug_if
  output :io_rrd_uop_bp_xcpt_if
  output :io_rrd_uop_debug_fsrc, width: 2
  output :io_rrd_uop_debug_tsrc, width: 2

  wire :rrd_cs_decoder_decoded_invInputs, width: 7
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_3, width: 7
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_9, width: 6
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_34, width: 5
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_35, width: 5
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_52, width: 6
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_53, width: 6
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_56, width: 6
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_57, width: 7
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_59, width: 7
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_60, width: 7
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_64, width: 7
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_69, width: 5
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_82, width: 6
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_84, width: 5
  wire :_rrd_cs_decoder_decoded_andMatrixOutputs_T_85, width: 2
  wire :rrd_cs_csr_cmd, width: 3
  wire :io_rrd_uop_ctrl_is_load_0
  wire :_io_rrd_uop_ctrl_is_sta_T_1
  wire :io_rrd_uop_ctrl_is_sta_0

  behavior do
    rrd_cs_decoder_decoded_invInputs <= (~io_iss_uop_uopc)
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_3 <= cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2],
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_9 <= cat(
      io_iss_uop_uopc[1], io_iss_uop_uopc[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_34 <= cat(
      rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_35 <= cat(
      rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_52 <= cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_53 <= cat(
      io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_56 <= cat(
      rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_57 <= cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2],
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_59 <= cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], io_iss_uop_uopc[2],
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_60 <= cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], io_iss_uop_uopc[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_64 <= cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_69 <= cat(
      rrd_cs_decoder_decoded_invInputs[2], rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4],
      io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_82 <= cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1],
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4],
      rrd_cs_decoder_decoded_invInputs[5], io_iss_uop_uopc[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_84 <= cat(
      rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2], rrd_cs_decoder_decoded_invInputs[4],
      rrd_cs_decoder_decoded_invInputs[5], io_iss_uop_uopc[6]
    )
    _rrd_cs_decoder_decoded_andMatrixOutputs_T_85 <= cat(io_iss_uop_uopc[5], io_iss_uop_uopc[6])
    _rrd_cs_csr_cmd_1 = cat(
      io_iss_uop_uopc[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_csr_cmd_2 = cat(
      rrd_cs_decoder_decoded_invInputs[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_csr_cmd_3 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[2],
      io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], io_iss_uop_uopc[6]
    )
    _rrd_cs_csr_cmd_4 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2],
      io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], io_iss_uop_uopc[6]
    )
    _rrd_cs_csr_cmd_5 = cat(
      reduce_and(_rrd_cs_csr_cmd_1), reduce_and(_rrd_cs_csr_cmd_2), reduce_and(_rrd_cs_csr_cmd_3),
      reduce_and(_rrd_cs_csr_cmd_4)
    )
    _rrd_cs_csr_cmd_6 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3],
      io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_csr_cmd_7 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[2],
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_csr_cmd_8 = cat(
      reduce_and(_rrd_cs_csr_cmd_6), reduce_and(_rrd_cs_csr_cmd_7),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_53)
    )
    _rrd_cs_csr_cmd_9 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3],
      io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_csr_cmd_10 = cat(
      rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[2],
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _rrd_cs_csr_cmd_11 = cat(
      reduce_and(_rrd_cs_csr_cmd_9), reduce_and(_rrd_cs_csr_cmd_10),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_52)
    )
    rrd_cs_csr_cmd <= cat(reduce_or(_rrd_cs_csr_cmd_5), reduce_or(_rrd_cs_csr_cmd_8), reduce_or(_rrd_cs_csr_cmd_11))
    io_rrd_uop_ctrl_is_load_0 <= (io_iss_uop_uopc == lit(1, width: 7))
    _io_rrd_uop_ctrl_is_sta_T_1 <= (io_iss_uop_uopc == lit(67, width: 7))
    io_rrd_uop_ctrl_is_sta_0 <= ((io_iss_uop_uopc == lit(2, width: 7)) | _io_rrd_uop_ctrl_is_sta_T_1)
    io_rrd_valid <= io_iss_valid
    io_rrd_uop_uopc <= io_iss_uop_uopc
    io_rrd_uop_inst <= io_iss_uop_inst
    io_rrd_uop_debug_inst <= io_iss_uop_debug_inst
    io_rrd_uop_is_rvc <= io_iss_uop_is_rvc
    io_rrd_uop_debug_pc <= io_iss_uop_debug_pc
    io_rrd_uop_iq_type <= io_iss_uop_iq_type
    io_rrd_uop_fu_code <= io_iss_uop_fu_code
    _io_rrd_uop_ctrl_br_type_12 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[3],
      io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_br_type_13 = cat(
      rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_br_type_14 = cat(
      reduce_and(_io_rrd_uop_ctrl_br_type_12), reduce_and(_io_rrd_uop_ctrl_br_type_13),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_57)
    )
    _io_rrd_uop_ctrl_br_type_15 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[3],
      io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_br_type_16 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3],
      io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_br_type_17 = cat(
      reduce_and(_io_rrd_uop_ctrl_br_type_15), reduce_and(_io_rrd_uop_ctrl_br_type_16),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_57)
    )
    _io_rrd_uop_ctrl_br_type_18 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[2],
      io_iss_uop_uopc[3], io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_br_type_19 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2],
      io_iss_uop_uopc[3], io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_br_type_20 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2],
      io_iss_uop_uopc[3], io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_br_type_21 = cat(
      reduce_and(_io_rrd_uop_ctrl_br_type_18), reduce_and(_io_rrd_uop_ctrl_br_type_19),
      reduce_and(_io_rrd_uop_ctrl_br_type_20),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_57)
    )
    io_rrd_uop_ctrl_br_type <= cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_59),
      reduce_or(_io_rrd_uop_ctrl_br_type_14), reduce_or(_io_rrd_uop_ctrl_br_type_17),
      reduce_or(_io_rrd_uop_ctrl_br_type_21)
    )
    _io_rrd_uop_ctrl_op1_sel_22 = cat(
      io_iss_uop_uopc[2], rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4],
      io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op1_sel_23 = cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_3),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_52),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_53),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_85)
    )
    io_rrd_uop_ctrl_op1_sel <= cat(reduce_and(_io_rrd_uop_ctrl_op1_sel_22), reduce_or(_io_rrd_uop_ctrl_op1_sel_23))
    _io_rrd_uop_ctrl_op2_sel_24 = cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_52),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_53),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_85)
    )
    _io_rrd_uop_ctrl_op2_sel_25 = cat(
      io_iss_uop_uopc[3], io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_26 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1],
      rrd_cs_decoder_decoded_invInputs[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_27 = cat(
      reduce_and(_io_rrd_uop_ctrl_op2_sel_25), reduce_and(_io_rrd_uop_ctrl_op2_sel_26),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_56),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_59)
    )
    _io_rrd_uop_ctrl_op2_sel_28 = cat(
      rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_29 = cat(
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_30 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_31 = cat(
      rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_32 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_33 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], io_iss_uop_uopc[2],
      rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_34 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[2],
      rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op2_sel_35 = cat(
      reduce_and(_io_rrd_uop_ctrl_op2_sel_28), reduce_and(_io_rrd_uop_ctrl_op2_sel_29),
      reduce_and(_io_rrd_uop_ctrl_op2_sel_30), reduce_and(_io_rrd_uop_ctrl_op2_sel_31),
      reduce_and(_io_rrd_uop_ctrl_op2_sel_32), reduce_and(_io_rrd_uop_ctrl_op2_sel_33),
      reduce_and(_io_rrd_uop_ctrl_op2_sel_34)
    )
    io_rrd_uop_ctrl_op2_sel <= cat(
      reduce_or(_io_rrd_uop_ctrl_op2_sel_24), reduce_or(_io_rrd_uop_ctrl_op2_sel_27),
      reduce_or(_io_rrd_uop_ctrl_op2_sel_35)
    )
    _io_rrd_uop_ctrl_imm_sel_36 = cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_3),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_34),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_35),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_60)
    )
    _io_rrd_uop_ctrl_imm_sel_37 = cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_3),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_60)
    )
    io_rrd_uop_ctrl_imm_sel <= cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_56),
      reduce_or(_io_rrd_uop_ctrl_imm_sel_36), reduce_or(_io_rrd_uop_ctrl_imm_sel_37)
    )
    _io_rrd_uop_ctrl_op_fcn_38 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[2],
      io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_39 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2],
      io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_40 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2],
      io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_41 = cat(
      rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[2],
      rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_42 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[3],
      io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_43 = cat(
      reduce_and(_io_rrd_uop_ctrl_op_fcn_38), reduce_and(_io_rrd_uop_ctrl_op_fcn_39),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_40), reduce_and(_io_rrd_uop_ctrl_op_fcn_41),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_42),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_34),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_35),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_64),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_84)
    )
    _io_rrd_uop_ctrl_op_fcn_44 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_45 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_46 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_47 = cat(
      io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_48 = cat(
      rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_49 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[3], io_iss_uop_uopc[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_50 = cat(
      io_iss_uop_uopc[2], io_iss_uop_uopc[3], io_iss_uop_uopc[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_51 = cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_9),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_44), reduce_and(_io_rrd_uop_ctrl_op_fcn_45),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_46), reduce_and(_io_rrd_uop_ctrl_op_fcn_47),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_48), reduce_and(_io_rrd_uop_ctrl_op_fcn_49),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_50),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_82),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_84)
    )
    _io_rrd_uop_ctrl_op_fcn_52 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2],
      io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_53 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2],
      io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5]
    )
    _io_rrd_uop_ctrl_op_fcn_54 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1],
      rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_55 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_56 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_57 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_58 = cat(
      rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[2],
      rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_59 = cat(
      io_iss_uop_uopc[1], io_iss_uop_uopc[2], rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4],
      io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_60 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], io_iss_uop_uopc[3], io_iss_uop_uopc[4],
      io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_61 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2],
      io_iss_uop_uopc[3], io_iss_uop_uopc[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_62 = cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_9),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_52), reduce_and(_io_rrd_uop_ctrl_op_fcn_53),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_54), reduce_and(_io_rrd_uop_ctrl_op_fcn_55),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_56), reduce_and(_io_rrd_uop_ctrl_op_fcn_57),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_64),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_58), reduce_and(_io_rrd_uop_ctrl_op_fcn_59),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_60), reduce_and(_io_rrd_uop_ctrl_op_fcn_61),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_82),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_84)
    )
    _io_rrd_uop_ctrl_op_fcn_63 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], io_iss_uop_uopc[2],
      rrd_cs_decoder_decoded_invInputs[3], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_64 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], io_iss_uop_uopc[2],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_65 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_66 = cat(
      rrd_cs_decoder_decoded_invInputs[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5]
    )
    _io_rrd_uop_ctrl_op_fcn_67 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], rrd_cs_decoder_decoded_invInputs[3], io_iss_uop_uopc[4],
      rrd_cs_decoder_decoded_invInputs[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_68 = cat(
      io_iss_uop_uopc[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4],
      io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_69 = cat(
      io_iss_uop_uopc[0], rrd_cs_decoder_decoded_invInputs[1], rrd_cs_decoder_decoded_invInputs[3],
      io_iss_uop_uopc[4], io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_70 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[1], io_iss_uop_uopc[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_71 = cat(
      rrd_cs_decoder_decoded_invInputs[0], io_iss_uop_uopc[2], io_iss_uop_uopc[3], io_iss_uop_uopc[4],
      io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_op_fcn_72 = cat(
      reduce_and(_io_rrd_uop_ctrl_op_fcn_63), reduce_and(_io_rrd_uop_ctrl_op_fcn_64),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_65), reduce_and(_io_rrd_uop_ctrl_op_fcn_66),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_67), reduce_and(_io_rrd_uop_ctrl_op_fcn_68),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_69),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_69), reduce_and(_io_rrd_uop_ctrl_op_fcn_70),
      reduce_and(_io_rrd_uop_ctrl_op_fcn_71),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_82),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_84)
    )
    io_rrd_uop_ctrl_op_fcn <= cat(
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_84),
      reduce_or(_io_rrd_uop_ctrl_op_fcn_43), reduce_or(_io_rrd_uop_ctrl_op_fcn_51),
      reduce_or(_io_rrd_uop_ctrl_op_fcn_62), reduce_or(_io_rrd_uop_ctrl_op_fcn_72)
    )
    _io_rrd_uop_ctrl_fcn_dw_73 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[1], io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4],
      io_iss_uop_uopc[5], rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_fcn_dw_74 = cat(
      io_iss_uop_uopc[2], io_iss_uop_uopc[3], rrd_cs_decoder_decoded_invInputs[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_fcn_dw_75 = cat(
      io_iss_uop_uopc[0], io_iss_uop_uopc[2], io_iss_uop_uopc[3], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_fcn_dw_76 = cat(
      io_iss_uop_uopc[1], io_iss_uop_uopc[2], io_iss_uop_uopc[3], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_fcn_dw_77 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1],
      rrd_cs_decoder_decoded_invInputs[2], io_iss_uop_uopc[4], io_iss_uop_uopc[5],
      rrd_cs_decoder_decoded_invInputs[6]
    )
    _io_rrd_uop_ctrl_fcn_dw_78 = cat(
      rrd_cs_decoder_decoded_invInputs[0], rrd_cs_decoder_decoded_invInputs[1],
      rrd_cs_decoder_decoded_invInputs[2], rrd_cs_decoder_decoded_invInputs[3],
      rrd_cs_decoder_decoded_invInputs[4], rrd_cs_decoder_decoded_invInputs[5], io_iss_uop_uopc[6]
    )
    _io_rrd_uop_ctrl_fcn_dw_79 = cat(
      reduce_and(_io_rrd_uop_ctrl_fcn_dw_73), reduce_and(_io_rrd_uop_ctrl_fcn_dw_74),
      reduce_and(_io_rrd_uop_ctrl_fcn_dw_75), reduce_and(_io_rrd_uop_ctrl_fcn_dw_76),
      reduce_and(_io_rrd_uop_ctrl_fcn_dw_77),
      reduce_and(_rrd_cs_decoder_decoded_andMatrixOutputs_T_69),
      reduce_and(_io_rrd_uop_ctrl_fcn_dw_78)
    )
    io_rrd_uop_ctrl_fcn_dw <= (_io_rrd_uop_ctrl_fcn_dw_79 == lit(0, width: 7))
    _io_rrd_uop_ctrl_csr_cmd_80 = (((rrd_cs_csr_cmd == lit(6, width: 3)) | reduce_and(rrd_cs_csr_cmd)) & (io_iss_uop_prs1 == lit(0, width: 6)))
    io_rrd_uop_ctrl_csr_cmd <= mux(_io_rrd_uop_ctrl_csr_cmd_80, lit(2, width: 3), rrd_cs_csr_cmd)
    io_rrd_uop_ctrl_is_load <= io_rrd_uop_ctrl_is_load_0
    io_rrd_uop_ctrl_is_sta <= io_rrd_uop_ctrl_is_sta_0
    io_rrd_uop_ctrl_is_std <= ((io_iss_uop_uopc == lit(3, width: 7)) | (io_rrd_uop_ctrl_is_sta_0 & (io_iss_uop_lrs2_rtype == lit(0, width: 2))))
    io_rrd_uop_iw_state <= io_iss_uop_iw_state
    io_rrd_uop_is_br <= io_iss_uop_is_br
    io_rrd_uop_is_jalr <= io_iss_uop_is_jalr
    io_rrd_uop_is_jal <= io_iss_uop_is_jal
    io_rrd_uop_is_sfb <= io_iss_uop_is_sfb
    io_rrd_uop_br_mask <= io_iss_uop_br_mask
    io_rrd_uop_br_tag <= io_iss_uop_br_tag
    io_rrd_uop_ftq_idx <= io_iss_uop_ftq_idx
    io_rrd_uop_edge_inst <= io_iss_uop_edge_inst
    io_rrd_uop_pc_lob <= io_iss_uop_pc_lob
    io_rrd_uop_taken <= io_iss_uop_taken
    _io_rrd_uop_imm_packed_81 = (_io_rrd_uop_ctrl_is_sta_T_1 | (io_rrd_uop_ctrl_is_load_0 & (io_iss_uop_mem_cmd == lit(6, width: 5))))
    io_rrd_uop_imm_packed <= mux(_io_rrd_uop_imm_packed_81, lit(0, width: 20), io_iss_uop_imm_packed)
    io_rrd_uop_csr_addr <= io_iss_uop_csr_addr
    io_rrd_uop_rob_idx <= io_iss_uop_rob_idx
    io_rrd_uop_ldq_idx <= io_iss_uop_ldq_idx
    io_rrd_uop_stq_idx <= io_iss_uop_stq_idx
    io_rrd_uop_rxq_idx <= io_iss_uop_rxq_idx
    io_rrd_uop_pdst <= io_iss_uop_pdst
    io_rrd_uop_prs1 <= io_iss_uop_prs1
    io_rrd_uop_prs2 <= io_iss_uop_prs2
    io_rrd_uop_prs3 <= io_iss_uop_prs3
    io_rrd_uop_ppred <= io_iss_uop_ppred
    io_rrd_uop_prs1_busy <= io_iss_uop_prs1_busy
    io_rrd_uop_prs2_busy <= io_iss_uop_prs2_busy
    io_rrd_uop_prs3_busy <= io_iss_uop_prs3_busy
    io_rrd_uop_ppred_busy <= io_iss_uop_ppred_busy
    io_rrd_uop_stale_pdst <= io_iss_uop_stale_pdst
    io_rrd_uop_exception <= io_iss_uop_exception
    io_rrd_uop_exc_cause <= io_iss_uop_exc_cause
    io_rrd_uop_bypassable <= io_iss_uop_bypassable
    io_rrd_uop_mem_cmd <= io_iss_uop_mem_cmd
    io_rrd_uop_mem_size <= io_iss_uop_mem_size
    io_rrd_uop_mem_signed <= io_iss_uop_mem_signed
    io_rrd_uop_is_fence <= io_iss_uop_is_fence
    io_rrd_uop_is_fencei <= io_iss_uop_is_fencei
    io_rrd_uop_is_amo <= io_iss_uop_is_amo
    io_rrd_uop_uses_ldq <= io_iss_uop_uses_ldq
    io_rrd_uop_uses_stq <= io_iss_uop_uses_stq
    io_rrd_uop_is_sys_pc2epc <= io_iss_uop_is_sys_pc2epc
    io_rrd_uop_is_unique <= io_iss_uop_is_unique
    io_rrd_uop_flush_on_commit <= io_iss_uop_flush_on_commit
    io_rrd_uop_ldst_is_rs1 <= io_iss_uop_ldst_is_rs1
    io_rrd_uop_ldst <= io_iss_uop_ldst
    io_rrd_uop_lrs1 <= io_iss_uop_lrs1
    io_rrd_uop_lrs2 <= io_iss_uop_lrs2
    io_rrd_uop_lrs3 <= io_iss_uop_lrs3
    io_rrd_uop_ldst_val <= io_iss_uop_ldst_val
    io_rrd_uop_dst_rtype <= io_iss_uop_dst_rtype
    io_rrd_uop_lrs1_rtype <= io_iss_uop_lrs1_rtype
    io_rrd_uop_lrs2_rtype <= io_iss_uop_lrs2_rtype
    io_rrd_uop_frs3_en <= io_iss_uop_frs3_en
    io_rrd_uop_fp_val <= io_iss_uop_fp_val
    io_rrd_uop_fp_single <= io_iss_uop_fp_single
    io_rrd_uop_xcpt_pf_if <= io_iss_uop_xcpt_pf_if
    io_rrd_uop_xcpt_ae_if <= io_iss_uop_xcpt_ae_if
    io_rrd_uop_xcpt_ma_if <= io_iss_uop_xcpt_ma_if
    io_rrd_uop_bp_debug_if <= io_iss_uop_bp_debug_if
    io_rrd_uop_bp_xcpt_if <= io_iss_uop_bp_xcpt_if
    io_rrd_uop_debug_fsrc <= io_iss_uop_debug_fsrc
    io_rrd_uop_debug_tsrc <= io_iss_uop_debug_tsrc
  end
end
