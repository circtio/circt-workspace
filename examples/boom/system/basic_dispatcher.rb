# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BasicDispatcher.sv:2 (fixed configuration)
class BasicDispatcher < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "BasicDispatcher"
  end

  output :io_ren_uops_0_ready
  input :io_ren_uops_0_valid
  input :io_ren_uops_0_bits_uopc, width: 7
  input :io_ren_uops_0_bits_inst, width: 32
  input :io_ren_uops_0_bits_debug_inst, width: 32
  input :io_ren_uops_0_bits_is_rvc
  input :io_ren_uops_0_bits_debug_pc, width: 40
  input :io_ren_uops_0_bits_iq_type, width: 3
  input :io_ren_uops_0_bits_fu_code, width: 10
  input :io_ren_uops_0_bits_is_br
  input :io_ren_uops_0_bits_is_jalr
  input :io_ren_uops_0_bits_is_jal
  input :io_ren_uops_0_bits_is_sfb
  input :io_ren_uops_0_bits_br_mask, width: 8
  input :io_ren_uops_0_bits_br_tag, width: 3
  input :io_ren_uops_0_bits_ftq_idx, width: 4
  input :io_ren_uops_0_bits_edge_inst
  input :io_ren_uops_0_bits_pc_lob, width: 6
  input :io_ren_uops_0_bits_taken
  input :io_ren_uops_0_bits_imm_packed, width: 20
  input :io_ren_uops_0_bits_csr_addr, width: 12
  input :io_ren_uops_0_bits_rob_idx, width: 5
  input :io_ren_uops_0_bits_ldq_idx, width: 3
  input :io_ren_uops_0_bits_stq_idx, width: 3
  input :io_ren_uops_0_bits_rxq_idx, width: 2
  input :io_ren_uops_0_bits_pdst, width: 6
  input :io_ren_uops_0_bits_prs1, width: 6
  input :io_ren_uops_0_bits_prs2, width: 6
  input :io_ren_uops_0_bits_prs3, width: 6
  input :io_ren_uops_0_bits_prs1_busy
  input :io_ren_uops_0_bits_prs2_busy
  input :io_ren_uops_0_bits_prs3_busy
  input :io_ren_uops_0_bits_stale_pdst, width: 6
  input :io_ren_uops_0_bits_exception
  input :io_ren_uops_0_bits_exc_cause, width: 64
  input :io_ren_uops_0_bits_bypassable
  input :io_ren_uops_0_bits_mem_cmd, width: 5
  input :io_ren_uops_0_bits_mem_size, width: 2
  input :io_ren_uops_0_bits_mem_signed
  input :io_ren_uops_0_bits_is_fence
  input :io_ren_uops_0_bits_is_fencei
  input :io_ren_uops_0_bits_is_amo
  input :io_ren_uops_0_bits_uses_ldq
  input :io_ren_uops_0_bits_uses_stq
  input :io_ren_uops_0_bits_is_sys_pc2epc
  input :io_ren_uops_0_bits_is_unique
  input :io_ren_uops_0_bits_flush_on_commit
  input :io_ren_uops_0_bits_ldst_is_rs1
  input :io_ren_uops_0_bits_ldst, width: 6
  input :io_ren_uops_0_bits_lrs1, width: 6
  input :io_ren_uops_0_bits_lrs2, width: 6
  input :io_ren_uops_0_bits_lrs3, width: 6
  input :io_ren_uops_0_bits_ldst_val
  input :io_ren_uops_0_bits_dst_rtype, width: 2
  input :io_ren_uops_0_bits_lrs1_rtype, width: 2
  input :io_ren_uops_0_bits_lrs2_rtype, width: 2
  input :io_ren_uops_0_bits_frs3_en
  input :io_ren_uops_0_bits_fp_val
  input :io_ren_uops_0_bits_fp_single
  input :io_ren_uops_0_bits_xcpt_pf_if
  input :io_ren_uops_0_bits_xcpt_ae_if
  input :io_ren_uops_0_bits_xcpt_ma_if
  input :io_ren_uops_0_bits_bp_debug_if
  input :io_ren_uops_0_bits_bp_xcpt_if
  input :io_ren_uops_0_bits_debug_fsrc, width: 2
  input :io_ren_uops_0_bits_debug_tsrc, width: 2
  input :io_dis_uops_2_0_ready
  output :io_dis_uops_2_0_valid
  output :io_dis_uops_2_0_bits_uopc, width: 7
  output :io_dis_uops_2_0_bits_inst, width: 32
  output :io_dis_uops_2_0_bits_debug_inst, width: 32
  output :io_dis_uops_2_0_bits_is_rvc
  output :io_dis_uops_2_0_bits_debug_pc, width: 40
  output :io_dis_uops_2_0_bits_iq_type, width: 3
  output :io_dis_uops_2_0_bits_fu_code, width: 10
  output :io_dis_uops_2_0_bits_is_br
  output :io_dis_uops_2_0_bits_is_jalr
  output :io_dis_uops_2_0_bits_is_jal
  output :io_dis_uops_2_0_bits_is_sfb
  output :io_dis_uops_2_0_bits_br_mask, width: 8
  output :io_dis_uops_2_0_bits_br_tag, width: 3
  output :io_dis_uops_2_0_bits_ftq_idx, width: 4
  output :io_dis_uops_2_0_bits_edge_inst
  output :io_dis_uops_2_0_bits_pc_lob, width: 6
  output :io_dis_uops_2_0_bits_taken
  output :io_dis_uops_2_0_bits_imm_packed, width: 20
  output :io_dis_uops_2_0_bits_csr_addr, width: 12
  output :io_dis_uops_2_0_bits_rob_idx, width: 5
  output :io_dis_uops_2_0_bits_ldq_idx, width: 3
  output :io_dis_uops_2_0_bits_stq_idx, width: 3
  output :io_dis_uops_2_0_bits_rxq_idx, width: 2
  output :io_dis_uops_2_0_bits_pdst, width: 6
  output :io_dis_uops_2_0_bits_prs1, width: 6
  output :io_dis_uops_2_0_bits_prs2, width: 6
  output :io_dis_uops_2_0_bits_prs3, width: 6
  output :io_dis_uops_2_0_bits_prs1_busy
  output :io_dis_uops_2_0_bits_prs2_busy
  output :io_dis_uops_2_0_bits_prs3_busy
  output :io_dis_uops_2_0_bits_stale_pdst, width: 6
  output :io_dis_uops_2_0_bits_exception
  output :io_dis_uops_2_0_bits_exc_cause, width: 64
  output :io_dis_uops_2_0_bits_bypassable
  output :io_dis_uops_2_0_bits_mem_cmd, width: 5
  output :io_dis_uops_2_0_bits_mem_size, width: 2
  output :io_dis_uops_2_0_bits_mem_signed
  output :io_dis_uops_2_0_bits_is_fence
  output :io_dis_uops_2_0_bits_is_fencei
  output :io_dis_uops_2_0_bits_is_amo
  output :io_dis_uops_2_0_bits_uses_ldq
  output :io_dis_uops_2_0_bits_uses_stq
  output :io_dis_uops_2_0_bits_is_sys_pc2epc
  output :io_dis_uops_2_0_bits_is_unique
  output :io_dis_uops_2_0_bits_flush_on_commit
  output :io_dis_uops_2_0_bits_ldst_is_rs1
  output :io_dis_uops_2_0_bits_ldst, width: 6
  output :io_dis_uops_2_0_bits_lrs1, width: 6
  output :io_dis_uops_2_0_bits_lrs2, width: 6
  output :io_dis_uops_2_0_bits_lrs3, width: 6
  output :io_dis_uops_2_0_bits_ldst_val
  output :io_dis_uops_2_0_bits_dst_rtype, width: 2
  output :io_dis_uops_2_0_bits_lrs1_rtype, width: 2
  output :io_dis_uops_2_0_bits_lrs2_rtype, width: 2
  output :io_dis_uops_2_0_bits_frs3_en
  output :io_dis_uops_2_0_bits_fp_val
  output :io_dis_uops_2_0_bits_fp_single
  output :io_dis_uops_2_0_bits_xcpt_pf_if
  output :io_dis_uops_2_0_bits_xcpt_ae_if
  output :io_dis_uops_2_0_bits_xcpt_ma_if
  output :io_dis_uops_2_0_bits_bp_debug_if
  output :io_dis_uops_2_0_bits_bp_xcpt_if
  output :io_dis_uops_2_0_bits_debug_fsrc, width: 2
  output :io_dis_uops_2_0_bits_debug_tsrc, width: 2
  input :io_dis_uops_1_0_ready
  output :io_dis_uops_1_0_valid
  output :io_dis_uops_1_0_bits_uopc, width: 7
  output :io_dis_uops_1_0_bits_inst, width: 32
  output :io_dis_uops_1_0_bits_debug_inst, width: 32
  output :io_dis_uops_1_0_bits_is_rvc
  output :io_dis_uops_1_0_bits_debug_pc, width: 40
  output :io_dis_uops_1_0_bits_iq_type, width: 3
  output :io_dis_uops_1_0_bits_fu_code, width: 10
  output :io_dis_uops_1_0_bits_is_br
  output :io_dis_uops_1_0_bits_is_jalr
  output :io_dis_uops_1_0_bits_is_jal
  output :io_dis_uops_1_0_bits_is_sfb
  output :io_dis_uops_1_0_bits_br_mask, width: 8
  output :io_dis_uops_1_0_bits_br_tag, width: 3
  output :io_dis_uops_1_0_bits_ftq_idx, width: 4
  output :io_dis_uops_1_0_bits_edge_inst
  output :io_dis_uops_1_0_bits_pc_lob, width: 6
  output :io_dis_uops_1_0_bits_taken
  output :io_dis_uops_1_0_bits_imm_packed, width: 20
  output :io_dis_uops_1_0_bits_csr_addr, width: 12
  output :io_dis_uops_1_0_bits_rob_idx, width: 5
  output :io_dis_uops_1_0_bits_ldq_idx, width: 3
  output :io_dis_uops_1_0_bits_stq_idx, width: 3
  output :io_dis_uops_1_0_bits_rxq_idx, width: 2
  output :io_dis_uops_1_0_bits_pdst, width: 6
  output :io_dis_uops_1_0_bits_prs1, width: 6
  output :io_dis_uops_1_0_bits_prs2, width: 6
  output :io_dis_uops_1_0_bits_prs3, width: 6
  output :io_dis_uops_1_0_bits_prs1_busy
  output :io_dis_uops_1_0_bits_prs2_busy
  output :io_dis_uops_1_0_bits_stale_pdst, width: 6
  output :io_dis_uops_1_0_bits_exception
  output :io_dis_uops_1_0_bits_exc_cause, width: 64
  output :io_dis_uops_1_0_bits_bypassable
  output :io_dis_uops_1_0_bits_mem_cmd, width: 5
  output :io_dis_uops_1_0_bits_mem_size, width: 2
  output :io_dis_uops_1_0_bits_mem_signed
  output :io_dis_uops_1_0_bits_is_fence
  output :io_dis_uops_1_0_bits_is_fencei
  output :io_dis_uops_1_0_bits_is_amo
  output :io_dis_uops_1_0_bits_uses_ldq
  output :io_dis_uops_1_0_bits_uses_stq
  output :io_dis_uops_1_0_bits_is_sys_pc2epc
  output :io_dis_uops_1_0_bits_is_unique
  output :io_dis_uops_1_0_bits_flush_on_commit
  output :io_dis_uops_1_0_bits_ldst_is_rs1
  output :io_dis_uops_1_0_bits_ldst, width: 6
  output :io_dis_uops_1_0_bits_lrs1, width: 6
  output :io_dis_uops_1_0_bits_lrs2, width: 6
  output :io_dis_uops_1_0_bits_lrs3, width: 6
  output :io_dis_uops_1_0_bits_ldst_val
  output :io_dis_uops_1_0_bits_dst_rtype, width: 2
  output :io_dis_uops_1_0_bits_lrs1_rtype, width: 2
  output :io_dis_uops_1_0_bits_lrs2_rtype, width: 2
  output :io_dis_uops_1_0_bits_frs3_en
  output :io_dis_uops_1_0_bits_fp_val
  output :io_dis_uops_1_0_bits_fp_single
  output :io_dis_uops_1_0_bits_xcpt_pf_if
  output :io_dis_uops_1_0_bits_xcpt_ae_if
  output :io_dis_uops_1_0_bits_xcpt_ma_if
  output :io_dis_uops_1_0_bits_bp_debug_if
  output :io_dis_uops_1_0_bits_bp_xcpt_if
  output :io_dis_uops_1_0_bits_debug_fsrc, width: 2
  output :io_dis_uops_1_0_bits_debug_tsrc, width: 2
  input :io_dis_uops_0_0_ready
  output :io_dis_uops_0_0_valid
  output :io_dis_uops_0_0_bits_uopc, width: 7
  output :io_dis_uops_0_0_bits_inst, width: 32
  output :io_dis_uops_0_0_bits_debug_inst, width: 32
  output :io_dis_uops_0_0_bits_is_rvc
  output :io_dis_uops_0_0_bits_debug_pc, width: 40
  output :io_dis_uops_0_0_bits_iq_type, width: 3
  output :io_dis_uops_0_0_bits_fu_code, width: 10
  output :io_dis_uops_0_0_bits_is_br
  output :io_dis_uops_0_0_bits_is_jalr
  output :io_dis_uops_0_0_bits_is_jal
  output :io_dis_uops_0_0_bits_is_sfb
  output :io_dis_uops_0_0_bits_br_mask, width: 8
  output :io_dis_uops_0_0_bits_br_tag, width: 3
  output :io_dis_uops_0_0_bits_ftq_idx, width: 4
  output :io_dis_uops_0_0_bits_edge_inst
  output :io_dis_uops_0_0_bits_pc_lob, width: 6
  output :io_dis_uops_0_0_bits_taken
  output :io_dis_uops_0_0_bits_imm_packed, width: 20
  output :io_dis_uops_0_0_bits_csr_addr, width: 12
  output :io_dis_uops_0_0_bits_rob_idx, width: 5
  output :io_dis_uops_0_0_bits_ldq_idx, width: 3
  output :io_dis_uops_0_0_bits_stq_idx, width: 3
  output :io_dis_uops_0_0_bits_rxq_idx, width: 2
  output :io_dis_uops_0_0_bits_pdst, width: 6
  output :io_dis_uops_0_0_bits_prs1, width: 6
  output :io_dis_uops_0_0_bits_prs2, width: 6
  output :io_dis_uops_0_0_bits_prs3, width: 6
  output :io_dis_uops_0_0_bits_prs1_busy
  output :io_dis_uops_0_0_bits_prs2_busy
  output :io_dis_uops_0_0_bits_stale_pdst, width: 6
  output :io_dis_uops_0_0_bits_exception
  output :io_dis_uops_0_0_bits_exc_cause, width: 64
  output :io_dis_uops_0_0_bits_bypassable
  output :io_dis_uops_0_0_bits_mem_cmd, width: 5
  output :io_dis_uops_0_0_bits_mem_size, width: 2
  output :io_dis_uops_0_0_bits_mem_signed
  output :io_dis_uops_0_0_bits_is_fence
  output :io_dis_uops_0_0_bits_is_fencei
  output :io_dis_uops_0_0_bits_is_amo
  output :io_dis_uops_0_0_bits_uses_ldq
  output :io_dis_uops_0_0_bits_uses_stq
  output :io_dis_uops_0_0_bits_is_sys_pc2epc
  output :io_dis_uops_0_0_bits_is_unique
  output :io_dis_uops_0_0_bits_flush_on_commit
  output :io_dis_uops_0_0_bits_ldst_is_rs1
  output :io_dis_uops_0_0_bits_ldst, width: 6
  output :io_dis_uops_0_0_bits_lrs1, width: 6
  output :io_dis_uops_0_0_bits_lrs2, width: 6
  output :io_dis_uops_0_0_bits_lrs3, width: 6
  output :io_dis_uops_0_0_bits_ldst_val
  output :io_dis_uops_0_0_bits_dst_rtype, width: 2
  output :io_dis_uops_0_0_bits_lrs1_rtype, width: 2
  output :io_dis_uops_0_0_bits_lrs2_rtype, width: 2
  output :io_dis_uops_0_0_bits_frs3_en
  output :io_dis_uops_0_0_bits_fp_val
  output :io_dis_uops_0_0_bits_fp_single
  output :io_dis_uops_0_0_bits_xcpt_pf_if
  output :io_dis_uops_0_0_bits_xcpt_ae_if
  output :io_dis_uops_0_0_bits_xcpt_ma_if
  output :io_dis_uops_0_0_bits_bp_debug_if
  output :io_dis_uops_0_0_bits_bp_xcpt_if
  output :io_dis_uops_0_0_bits_debug_fsrc, width: 2
  output :io_dis_uops_0_0_bits_debug_tsrc, width: 2

  behavior do
    io_ren_uops_0_ready <= ((io_dis_uops_0_0_ready & io_dis_uops_1_0_ready) & io_dis_uops_2_0_ready)
    io_dis_uops_2_0_valid <= (io_ren_uops_0_valid & io_ren_uops_0_bits_iq_type[2])
    io_dis_uops_2_0_bits_uopc <= io_ren_uops_0_bits_uopc
    io_dis_uops_2_0_bits_inst <= io_ren_uops_0_bits_inst
    io_dis_uops_2_0_bits_debug_inst <= io_ren_uops_0_bits_debug_inst
    io_dis_uops_2_0_bits_is_rvc <= io_ren_uops_0_bits_is_rvc
    io_dis_uops_2_0_bits_debug_pc <= io_ren_uops_0_bits_debug_pc
    io_dis_uops_2_0_bits_iq_type <= io_ren_uops_0_bits_iq_type
    io_dis_uops_2_0_bits_fu_code <= io_ren_uops_0_bits_fu_code
    io_dis_uops_2_0_bits_is_br <= io_ren_uops_0_bits_is_br
    io_dis_uops_2_0_bits_is_jalr <= io_ren_uops_0_bits_is_jalr
    io_dis_uops_2_0_bits_is_jal <= io_ren_uops_0_bits_is_jal
    io_dis_uops_2_0_bits_is_sfb <= io_ren_uops_0_bits_is_sfb
    io_dis_uops_2_0_bits_br_mask <= io_ren_uops_0_bits_br_mask
    io_dis_uops_2_0_bits_br_tag <= io_ren_uops_0_bits_br_tag
    io_dis_uops_2_0_bits_ftq_idx <= io_ren_uops_0_bits_ftq_idx
    io_dis_uops_2_0_bits_edge_inst <= io_ren_uops_0_bits_edge_inst
    io_dis_uops_2_0_bits_pc_lob <= io_ren_uops_0_bits_pc_lob
    io_dis_uops_2_0_bits_taken <= io_ren_uops_0_bits_taken
    io_dis_uops_2_0_bits_imm_packed <= io_ren_uops_0_bits_imm_packed
    io_dis_uops_2_0_bits_csr_addr <= io_ren_uops_0_bits_csr_addr
    io_dis_uops_2_0_bits_rob_idx <= io_ren_uops_0_bits_rob_idx
    io_dis_uops_2_0_bits_ldq_idx <= io_ren_uops_0_bits_ldq_idx
    io_dis_uops_2_0_bits_stq_idx <= io_ren_uops_0_bits_stq_idx
    io_dis_uops_2_0_bits_rxq_idx <= io_ren_uops_0_bits_rxq_idx
    io_dis_uops_2_0_bits_pdst <= io_ren_uops_0_bits_pdst
    io_dis_uops_2_0_bits_prs1 <= io_ren_uops_0_bits_prs1
    io_dis_uops_2_0_bits_prs2 <= io_ren_uops_0_bits_prs2
    io_dis_uops_2_0_bits_prs3 <= io_ren_uops_0_bits_prs3
    io_dis_uops_2_0_bits_prs1_busy <= io_ren_uops_0_bits_prs1_busy
    io_dis_uops_2_0_bits_prs2_busy <= io_ren_uops_0_bits_prs2_busy
    io_dis_uops_2_0_bits_prs3_busy <= io_ren_uops_0_bits_prs3_busy
    io_dis_uops_2_0_bits_stale_pdst <= io_ren_uops_0_bits_stale_pdst
    io_dis_uops_2_0_bits_exception <= io_ren_uops_0_bits_exception
    io_dis_uops_2_0_bits_exc_cause <= io_ren_uops_0_bits_exc_cause
    io_dis_uops_2_0_bits_bypassable <= io_ren_uops_0_bits_bypassable
    io_dis_uops_2_0_bits_mem_cmd <= io_ren_uops_0_bits_mem_cmd
    io_dis_uops_2_0_bits_mem_size <= io_ren_uops_0_bits_mem_size
    io_dis_uops_2_0_bits_mem_signed <= io_ren_uops_0_bits_mem_signed
    io_dis_uops_2_0_bits_is_fence <= io_ren_uops_0_bits_is_fence
    io_dis_uops_2_0_bits_is_fencei <= io_ren_uops_0_bits_is_fencei
    io_dis_uops_2_0_bits_is_amo <= io_ren_uops_0_bits_is_amo
    io_dis_uops_2_0_bits_uses_ldq <= io_ren_uops_0_bits_uses_ldq
    io_dis_uops_2_0_bits_uses_stq <= io_ren_uops_0_bits_uses_stq
    io_dis_uops_2_0_bits_is_sys_pc2epc <= io_ren_uops_0_bits_is_sys_pc2epc
    io_dis_uops_2_0_bits_is_unique <= io_ren_uops_0_bits_is_unique
    io_dis_uops_2_0_bits_flush_on_commit <= io_ren_uops_0_bits_flush_on_commit
    io_dis_uops_2_0_bits_ldst_is_rs1 <= io_ren_uops_0_bits_ldst_is_rs1
    io_dis_uops_2_0_bits_ldst <= io_ren_uops_0_bits_ldst
    io_dis_uops_2_0_bits_lrs1 <= io_ren_uops_0_bits_lrs1
    io_dis_uops_2_0_bits_lrs2 <= io_ren_uops_0_bits_lrs2
    io_dis_uops_2_0_bits_lrs3 <= io_ren_uops_0_bits_lrs3
    io_dis_uops_2_0_bits_ldst_val <= io_ren_uops_0_bits_ldst_val
    io_dis_uops_2_0_bits_dst_rtype <= io_ren_uops_0_bits_dst_rtype
    io_dis_uops_2_0_bits_lrs1_rtype <= io_ren_uops_0_bits_lrs1_rtype
    io_dis_uops_2_0_bits_lrs2_rtype <= io_ren_uops_0_bits_lrs2_rtype
    io_dis_uops_2_0_bits_frs3_en <= io_ren_uops_0_bits_frs3_en
    io_dis_uops_2_0_bits_fp_val <= io_ren_uops_0_bits_fp_val
    io_dis_uops_2_0_bits_fp_single <= io_ren_uops_0_bits_fp_single
    io_dis_uops_2_0_bits_xcpt_pf_if <= io_ren_uops_0_bits_xcpt_pf_if
    io_dis_uops_2_0_bits_xcpt_ae_if <= io_ren_uops_0_bits_xcpt_ae_if
    io_dis_uops_2_0_bits_xcpt_ma_if <= io_ren_uops_0_bits_xcpt_ma_if
    io_dis_uops_2_0_bits_bp_debug_if <= io_ren_uops_0_bits_bp_debug_if
    io_dis_uops_2_0_bits_bp_xcpt_if <= io_ren_uops_0_bits_bp_xcpt_if
    io_dis_uops_2_0_bits_debug_fsrc <= io_ren_uops_0_bits_debug_fsrc
    io_dis_uops_2_0_bits_debug_tsrc <= io_ren_uops_0_bits_debug_tsrc
    io_dis_uops_1_0_valid <= (io_ren_uops_0_valid & io_ren_uops_0_bits_iq_type[0])
    io_dis_uops_1_0_bits_uopc <= io_ren_uops_0_bits_uopc
    io_dis_uops_1_0_bits_inst <= io_ren_uops_0_bits_inst
    io_dis_uops_1_0_bits_debug_inst <= io_ren_uops_0_bits_debug_inst
    io_dis_uops_1_0_bits_is_rvc <= io_ren_uops_0_bits_is_rvc
    io_dis_uops_1_0_bits_debug_pc <= io_ren_uops_0_bits_debug_pc
    io_dis_uops_1_0_bits_iq_type <= io_ren_uops_0_bits_iq_type
    io_dis_uops_1_0_bits_fu_code <= io_ren_uops_0_bits_fu_code
    io_dis_uops_1_0_bits_is_br <= io_ren_uops_0_bits_is_br
    io_dis_uops_1_0_bits_is_jalr <= io_ren_uops_0_bits_is_jalr
    io_dis_uops_1_0_bits_is_jal <= io_ren_uops_0_bits_is_jal
    io_dis_uops_1_0_bits_is_sfb <= io_ren_uops_0_bits_is_sfb
    io_dis_uops_1_0_bits_br_mask <= io_ren_uops_0_bits_br_mask
    io_dis_uops_1_0_bits_br_tag <= io_ren_uops_0_bits_br_tag
    io_dis_uops_1_0_bits_ftq_idx <= io_ren_uops_0_bits_ftq_idx
    io_dis_uops_1_0_bits_edge_inst <= io_ren_uops_0_bits_edge_inst
    io_dis_uops_1_0_bits_pc_lob <= io_ren_uops_0_bits_pc_lob
    io_dis_uops_1_0_bits_taken <= io_ren_uops_0_bits_taken
    io_dis_uops_1_0_bits_imm_packed <= io_ren_uops_0_bits_imm_packed
    io_dis_uops_1_0_bits_csr_addr <= io_ren_uops_0_bits_csr_addr
    io_dis_uops_1_0_bits_rob_idx <= io_ren_uops_0_bits_rob_idx
    io_dis_uops_1_0_bits_ldq_idx <= io_ren_uops_0_bits_ldq_idx
    io_dis_uops_1_0_bits_stq_idx <= io_ren_uops_0_bits_stq_idx
    io_dis_uops_1_0_bits_rxq_idx <= io_ren_uops_0_bits_rxq_idx
    io_dis_uops_1_0_bits_pdst <= io_ren_uops_0_bits_pdst
    io_dis_uops_1_0_bits_prs1 <= io_ren_uops_0_bits_prs1
    io_dis_uops_1_0_bits_prs2 <= io_ren_uops_0_bits_prs2
    io_dis_uops_1_0_bits_prs3 <= io_ren_uops_0_bits_prs3
    io_dis_uops_1_0_bits_prs1_busy <= io_ren_uops_0_bits_prs1_busy
    io_dis_uops_1_0_bits_prs2_busy <= io_ren_uops_0_bits_prs2_busy
    io_dis_uops_1_0_bits_stale_pdst <= io_ren_uops_0_bits_stale_pdst
    io_dis_uops_1_0_bits_exception <= io_ren_uops_0_bits_exception
    io_dis_uops_1_0_bits_exc_cause <= io_ren_uops_0_bits_exc_cause
    io_dis_uops_1_0_bits_bypassable <= io_ren_uops_0_bits_bypassable
    io_dis_uops_1_0_bits_mem_cmd <= io_ren_uops_0_bits_mem_cmd
    io_dis_uops_1_0_bits_mem_size <= io_ren_uops_0_bits_mem_size
    io_dis_uops_1_0_bits_mem_signed <= io_ren_uops_0_bits_mem_signed
    io_dis_uops_1_0_bits_is_fence <= io_ren_uops_0_bits_is_fence
    io_dis_uops_1_0_bits_is_fencei <= io_ren_uops_0_bits_is_fencei
    io_dis_uops_1_0_bits_is_amo <= io_ren_uops_0_bits_is_amo
    io_dis_uops_1_0_bits_uses_ldq <= io_ren_uops_0_bits_uses_ldq
    io_dis_uops_1_0_bits_uses_stq <= io_ren_uops_0_bits_uses_stq
    io_dis_uops_1_0_bits_is_sys_pc2epc <= io_ren_uops_0_bits_is_sys_pc2epc
    io_dis_uops_1_0_bits_is_unique <= io_ren_uops_0_bits_is_unique
    io_dis_uops_1_0_bits_flush_on_commit <= io_ren_uops_0_bits_flush_on_commit
    io_dis_uops_1_0_bits_ldst_is_rs1 <= io_ren_uops_0_bits_ldst_is_rs1
    io_dis_uops_1_0_bits_ldst <= io_ren_uops_0_bits_ldst
    io_dis_uops_1_0_bits_lrs1 <= io_ren_uops_0_bits_lrs1
    io_dis_uops_1_0_bits_lrs2 <= io_ren_uops_0_bits_lrs2
    io_dis_uops_1_0_bits_lrs3 <= io_ren_uops_0_bits_lrs3
    io_dis_uops_1_0_bits_ldst_val <= io_ren_uops_0_bits_ldst_val
    io_dis_uops_1_0_bits_dst_rtype <= io_ren_uops_0_bits_dst_rtype
    io_dis_uops_1_0_bits_lrs1_rtype <= io_ren_uops_0_bits_lrs1_rtype
    io_dis_uops_1_0_bits_lrs2_rtype <= io_ren_uops_0_bits_lrs2_rtype
    io_dis_uops_1_0_bits_frs3_en <= io_ren_uops_0_bits_frs3_en
    io_dis_uops_1_0_bits_fp_val <= io_ren_uops_0_bits_fp_val
    io_dis_uops_1_0_bits_fp_single <= io_ren_uops_0_bits_fp_single
    io_dis_uops_1_0_bits_xcpt_pf_if <= io_ren_uops_0_bits_xcpt_pf_if
    io_dis_uops_1_0_bits_xcpt_ae_if <= io_ren_uops_0_bits_xcpt_ae_if
    io_dis_uops_1_0_bits_xcpt_ma_if <= io_ren_uops_0_bits_xcpt_ma_if
    io_dis_uops_1_0_bits_bp_debug_if <= io_ren_uops_0_bits_bp_debug_if
    io_dis_uops_1_0_bits_bp_xcpt_if <= io_ren_uops_0_bits_bp_xcpt_if
    io_dis_uops_1_0_bits_debug_fsrc <= io_ren_uops_0_bits_debug_fsrc
    io_dis_uops_1_0_bits_debug_tsrc <= io_ren_uops_0_bits_debug_tsrc
    io_dis_uops_0_0_valid <= (io_ren_uops_0_valid & io_ren_uops_0_bits_iq_type[1])
    io_dis_uops_0_0_bits_uopc <= io_ren_uops_0_bits_uopc
    io_dis_uops_0_0_bits_inst <= io_ren_uops_0_bits_inst
    io_dis_uops_0_0_bits_debug_inst <= io_ren_uops_0_bits_debug_inst
    io_dis_uops_0_0_bits_is_rvc <= io_ren_uops_0_bits_is_rvc
    io_dis_uops_0_0_bits_debug_pc <= io_ren_uops_0_bits_debug_pc
    io_dis_uops_0_0_bits_iq_type <= io_ren_uops_0_bits_iq_type
    io_dis_uops_0_0_bits_fu_code <= io_ren_uops_0_bits_fu_code
    io_dis_uops_0_0_bits_is_br <= io_ren_uops_0_bits_is_br
    io_dis_uops_0_0_bits_is_jalr <= io_ren_uops_0_bits_is_jalr
    io_dis_uops_0_0_bits_is_jal <= io_ren_uops_0_bits_is_jal
    io_dis_uops_0_0_bits_is_sfb <= io_ren_uops_0_bits_is_sfb
    io_dis_uops_0_0_bits_br_mask <= io_ren_uops_0_bits_br_mask
    io_dis_uops_0_0_bits_br_tag <= io_ren_uops_0_bits_br_tag
    io_dis_uops_0_0_bits_ftq_idx <= io_ren_uops_0_bits_ftq_idx
    io_dis_uops_0_0_bits_edge_inst <= io_ren_uops_0_bits_edge_inst
    io_dis_uops_0_0_bits_pc_lob <= io_ren_uops_0_bits_pc_lob
    io_dis_uops_0_0_bits_taken <= io_ren_uops_0_bits_taken
    io_dis_uops_0_0_bits_imm_packed <= io_ren_uops_0_bits_imm_packed
    io_dis_uops_0_0_bits_csr_addr <= io_ren_uops_0_bits_csr_addr
    io_dis_uops_0_0_bits_rob_idx <= io_ren_uops_0_bits_rob_idx
    io_dis_uops_0_0_bits_ldq_idx <= io_ren_uops_0_bits_ldq_idx
    io_dis_uops_0_0_bits_stq_idx <= io_ren_uops_0_bits_stq_idx
    io_dis_uops_0_0_bits_rxq_idx <= io_ren_uops_0_bits_rxq_idx
    io_dis_uops_0_0_bits_pdst <= io_ren_uops_0_bits_pdst
    io_dis_uops_0_0_bits_prs1 <= io_ren_uops_0_bits_prs1
    io_dis_uops_0_0_bits_prs2 <= io_ren_uops_0_bits_prs2
    io_dis_uops_0_0_bits_prs3 <= io_ren_uops_0_bits_prs3
    io_dis_uops_0_0_bits_prs1_busy <= io_ren_uops_0_bits_prs1_busy
    io_dis_uops_0_0_bits_prs2_busy <= io_ren_uops_0_bits_prs2_busy
    io_dis_uops_0_0_bits_stale_pdst <= io_ren_uops_0_bits_stale_pdst
    io_dis_uops_0_0_bits_exception <= io_ren_uops_0_bits_exception
    io_dis_uops_0_0_bits_exc_cause <= io_ren_uops_0_bits_exc_cause
    io_dis_uops_0_0_bits_bypassable <= io_ren_uops_0_bits_bypassable
    io_dis_uops_0_0_bits_mem_cmd <= io_ren_uops_0_bits_mem_cmd
    io_dis_uops_0_0_bits_mem_size <= io_ren_uops_0_bits_mem_size
    io_dis_uops_0_0_bits_mem_signed <= io_ren_uops_0_bits_mem_signed
    io_dis_uops_0_0_bits_is_fence <= io_ren_uops_0_bits_is_fence
    io_dis_uops_0_0_bits_is_fencei <= io_ren_uops_0_bits_is_fencei
    io_dis_uops_0_0_bits_is_amo <= io_ren_uops_0_bits_is_amo
    io_dis_uops_0_0_bits_uses_ldq <= io_ren_uops_0_bits_uses_ldq
    io_dis_uops_0_0_bits_uses_stq <= io_ren_uops_0_bits_uses_stq
    io_dis_uops_0_0_bits_is_sys_pc2epc <= io_ren_uops_0_bits_is_sys_pc2epc
    io_dis_uops_0_0_bits_is_unique <= io_ren_uops_0_bits_is_unique
    io_dis_uops_0_0_bits_flush_on_commit <= io_ren_uops_0_bits_flush_on_commit
    io_dis_uops_0_0_bits_ldst_is_rs1 <= io_ren_uops_0_bits_ldst_is_rs1
    io_dis_uops_0_0_bits_ldst <= io_ren_uops_0_bits_ldst
    io_dis_uops_0_0_bits_lrs1 <= io_ren_uops_0_bits_lrs1
    io_dis_uops_0_0_bits_lrs2 <= io_ren_uops_0_bits_lrs2
    io_dis_uops_0_0_bits_lrs3 <= io_ren_uops_0_bits_lrs3
    io_dis_uops_0_0_bits_ldst_val <= io_ren_uops_0_bits_ldst_val
    io_dis_uops_0_0_bits_dst_rtype <= io_ren_uops_0_bits_dst_rtype
    io_dis_uops_0_0_bits_lrs1_rtype <= io_ren_uops_0_bits_lrs1_rtype
    io_dis_uops_0_0_bits_lrs2_rtype <= io_ren_uops_0_bits_lrs2_rtype
    io_dis_uops_0_0_bits_frs3_en <= io_ren_uops_0_bits_frs3_en
    io_dis_uops_0_0_bits_fp_val <= io_ren_uops_0_bits_fp_val
    io_dis_uops_0_0_bits_fp_single <= io_ren_uops_0_bits_fp_single
    io_dis_uops_0_0_bits_xcpt_pf_if <= io_ren_uops_0_bits_xcpt_pf_if
    io_dis_uops_0_0_bits_xcpt_ae_if <= io_ren_uops_0_bits_xcpt_ae_if
    io_dis_uops_0_0_bits_xcpt_ma_if <= io_ren_uops_0_bits_xcpt_ma_if
    io_dis_uops_0_0_bits_bp_debug_if <= io_ren_uops_0_bits_bp_debug_if
    io_dis_uops_0_0_bits_bp_xcpt_if <= io_ren_uops_0_bits_bp_xcpt_if
    io_dis_uops_0_0_bits_debug_fsrc <= io_ren_uops_0_bits_debug_fsrc
    io_dis_uops_0_0_bits_debug_tsrc <= io_ren_uops_0_bits_debug_tsrc
  end
end
