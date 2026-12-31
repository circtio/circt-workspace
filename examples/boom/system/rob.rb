# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Rob.sv:64 (fixed configuration)
class Rob < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "Rob"
  end

  input :clock
  input :reset
  input :io_enq_valids_0
  input :io_enq_uops_0_uopc, width: 7
  input :io_enq_uops_0_debug_inst, width: 32
  input :io_enq_uops_0_is_rvc
  input :io_enq_uops_0_is_br
  input :io_enq_uops_0_is_jalr
  input :io_enq_uops_0_is_jal
  input :io_enq_uops_0_br_mask, width: 8
  input :io_enq_uops_0_ftq_idx, width: 4
  input :io_enq_uops_0_edge_inst
  input :io_enq_uops_0_pc_lob, width: 6
  input :io_enq_uops_0_rob_idx, width: 5
  input :io_enq_uops_0_pdst, width: 6
  input :io_enq_uops_0_stale_pdst, width: 6
  input :io_enq_uops_0_exception
  input :io_enq_uops_0_exc_cause, width: 64
  input :io_enq_uops_0_is_fence
  input :io_enq_uops_0_is_fencei
  input :io_enq_uops_0_uses_ldq
  input :io_enq_uops_0_uses_stq
  input :io_enq_uops_0_is_sys_pc2epc
  input :io_enq_uops_0_is_unique
  input :io_enq_uops_0_flush_on_commit
  input :io_enq_uops_0_ldst, width: 6
  input :io_enq_uops_0_ldst_val
  input :io_enq_uops_0_dst_rtype, width: 2
  input :io_enq_uops_0_fp_val
  input :io_enq_uops_0_debug_fsrc, width: 2
  input :io_enq_partial_stall
  input :io_xcpt_fetch_pc, width: 40
  output :io_rob_tail_idx, width: 5
  output :io_rob_head_idx, width: 5
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_brupdate_b2_uop_rob_idx, width: 5
  input :io_brupdate_b2_mispredict
  input :io_wb_resps_0_valid
  input :io_wb_resps_0_bits_uop_rob_idx, width: 5
  input :io_wb_resps_0_bits_uop_pdst, width: 6
  input :io_wb_resps_0_bits_predicated
  input :io_wb_resps_1_valid
  input :io_wb_resps_1_bits_uop_rob_idx, width: 5
  input :io_wb_resps_1_bits_uop_pdst, width: 6
  input :io_wb_resps_2_valid
  input :io_wb_resps_2_bits_uop_rob_idx, width: 5
  input :io_wb_resps_2_bits_uop_pdst, width: 6
  input :io_wb_resps_2_bits_predicated
  input :io_wb_resps_3_valid
  input :io_wb_resps_3_bits_uop_rob_idx, width: 5
  input :io_wb_resps_3_bits_uop_pdst, width: 6
  input :io_lsu_clr_bsy_0_valid
  input :io_lsu_clr_bsy_0_bits, width: 5
  input :io_lsu_clr_bsy_1_valid
  input :io_lsu_clr_bsy_1_bits, width: 5
  input :io_fflags_0_valid
  input :io_fflags_0_bits_uop_rob_idx, width: 5
  input :io_fflags_0_bits_flags, width: 5
  input :io_fflags_1_valid
  input :io_fflags_1_bits_uop_rob_idx, width: 5
  input :io_fflags_1_bits_flags, width: 5
  input :io_lxcpt_valid
  input :io_lxcpt_bits_uop_br_mask, width: 8
  input :io_lxcpt_bits_uop_rob_idx, width: 5
  input :io_lxcpt_bits_cause, width: 5
  input :io_lxcpt_bits_badvaddr, width: 40
  output :io_commit_valids_0
  output :io_commit_arch_valids_0
  output :io_commit_uops_0_is_br
  output :io_commit_uops_0_is_jalr
  output :io_commit_uops_0_is_jal
  output :io_commit_uops_0_ftq_idx, width: 4
  output :io_commit_uops_0_pdst, width: 6
  output :io_commit_uops_0_stale_pdst, width: 6
  output :io_commit_uops_0_is_fencei
  output :io_commit_uops_0_uses_ldq
  output :io_commit_uops_0_uses_stq
  output :io_commit_uops_0_ldst, width: 6
  output :io_commit_uops_0_ldst_val
  output :io_commit_uops_0_dst_rtype, width: 2
  output :io_commit_uops_0_debug_fsrc, width: 2
  output :io_commit_fflags_valid
  output :io_commit_fflags_bits, width: 5
  output :io_commit_rbk_valids_0
  output :io_commit_rollback
  output :io_com_load_is_at_rob_head
  output :io_com_xcpt_valid
  output :io_com_xcpt_bits_ftq_idx, width: 4
  output :io_com_xcpt_bits_edge_inst
  output :io_com_xcpt_bits_pc_lob, width: 6
  output :io_com_xcpt_bits_cause, width: 64
  output :io_com_xcpt_bits_badvaddr, width: 64
  input :io_csr_stall
  output :io_flush_valid
  output :io_flush_bits_ftq_idx, width: 4
  output :io_flush_bits_edge_inst
  output :io_flush_bits_is_rvc
  output :io_flush_bits_pc_lob, width: 6
  output :io_flush_bits_flush_typ, width: 3
  output :io_empty
  output :io_ready
  output :io_flush_frontend

  wire :empty
  wire :full
  wire :will_commit_0
  wire :rob_state, width: 2
  wire :rob_head, width: 5
  wire :rob_tail, width: 5
  wire :rob_pnr, width: 5
  wire :io_commit_rollback_0
  wire :com_idx, width: 5
  wire :maybe_full
  wire :r_xcpt_val
  wire :r_xcpt_uop_br_mask, width: 8
  wire :r_xcpt_uop_rob_idx, width: 5
  wire :r_xcpt_uop_exc_cause, width: 64
  wire :r_xcpt_badvaddr, width: 40
  wire :rob_fflags_0_0, width: 5
  wire :rob_fflags_0_1, width: 5
  wire :rob_fflags_0_2, width: 5
  wire :rob_fflags_0_3, width: 5
  wire :rob_fflags_0_4, width: 5
  wire :rob_fflags_0_5, width: 5
  wire :rob_fflags_0_6, width: 5
  wire :rob_fflags_0_7, width: 5
  wire :rob_fflags_0_8, width: 5
  wire :rob_fflags_0_9, width: 5
  wire :rob_fflags_0_10, width: 5
  wire :rob_fflags_0_11, width: 5
  wire :rob_fflags_0_12, width: 5
  wire :rob_fflags_0_13, width: 5
  wire :rob_fflags_0_14, width: 5
  wire :rob_fflags_0_15, width: 5
  wire :rob_fflags_0_16, width: 5
  wire :rob_fflags_0_17, width: 5
  wire :rob_fflags_0_18, width: 5
  wire :rob_fflags_0_19, width: 5
  wire :rob_fflags_0_20, width: 5
  wire :rob_fflags_0_21, width: 5
  wire :rob_fflags_0_22, width: 5
  wire :rob_fflags_0_23, width: 5
  wire :rob_fflags_0_24, width: 5
  wire :rob_fflags_0_25, width: 5
  wire :rob_fflags_0_26, width: 5
  wire :rob_fflags_0_27, width: 5
  wire :rob_fflags_0_28, width: 5
  wire :rob_fflags_0_29, width: 5
  wire :rob_fflags_0_30, width: 5
  wire :rob_fflags_0_31, width: 5
  wire :rob_val_0
  wire :rob_val_1
  wire :rob_val_2
  wire :rob_val_3
  wire :rob_val_4
  wire :rob_val_5
  wire :rob_val_6
  wire :rob_val_7
  wire :rob_val_8
  wire :rob_val_9
  wire :rob_val_10
  wire :rob_val_11
  wire :rob_val_12
  wire :rob_val_13
  wire :rob_val_14
  wire :rob_val_15
  wire :rob_val_16
  wire :rob_val_17
  wire :rob_val_18
  wire :rob_val_19
  wire :rob_val_20
  wire :rob_val_21
  wire :rob_val_22
  wire :rob_val_23
  wire :rob_val_24
  wire :rob_val_25
  wire :rob_val_26
  wire :rob_val_27
  wire :rob_val_28
  wire :rob_val_29
  wire :rob_val_30
  wire :rob_val_31
  wire :rob_bsy_0
  wire :rob_bsy_1
  wire :rob_bsy_2
  wire :rob_bsy_3
  wire :rob_bsy_4
  wire :rob_bsy_5
  wire :rob_bsy_6
  wire :rob_bsy_7
  wire :rob_bsy_8
  wire :rob_bsy_9
  wire :rob_bsy_10
  wire :rob_bsy_11
  wire :rob_bsy_12
  wire :rob_bsy_13
  wire :rob_bsy_14
  wire :rob_bsy_15
  wire :rob_bsy_16
  wire :rob_bsy_17
  wire :rob_bsy_18
  wire :rob_bsy_19
  wire :rob_bsy_20
  wire :rob_bsy_21
  wire :rob_bsy_22
  wire :rob_bsy_23
  wire :rob_bsy_24
  wire :rob_bsy_25
  wire :rob_bsy_26
  wire :rob_bsy_27
  wire :rob_bsy_28
  wire :rob_bsy_29
  wire :rob_bsy_30
  wire :rob_bsy_31
  wire :rob_unsafe_0
  wire :rob_unsafe_1
  wire :rob_unsafe_2
  wire :rob_unsafe_3
  wire :rob_unsafe_4
  wire :rob_unsafe_5
  wire :rob_unsafe_6
  wire :rob_unsafe_7
  wire :rob_unsafe_8
  wire :rob_unsafe_9
  wire :rob_unsafe_10
  wire :rob_unsafe_11
  wire :rob_unsafe_12
  wire :rob_unsafe_13
  wire :rob_unsafe_14
  wire :rob_unsafe_15
  wire :rob_unsafe_16
  wire :rob_unsafe_17
  wire :rob_unsafe_18
  wire :rob_unsafe_19
  wire :rob_unsafe_20
  wire :rob_unsafe_21
  wire :rob_unsafe_22
  wire :rob_unsafe_23
  wire :rob_unsafe_24
  wire :rob_unsafe_25
  wire :rob_unsafe_26
  wire :rob_unsafe_27
  wire :rob_unsafe_28
  wire :rob_unsafe_29
  wire :rob_unsafe_30
  wire :rob_unsafe_31
  wire :rob_uop_0_uopc, width: 7
  wire :rob_uop_0_is_rvc
  wire :rob_uop_0_is_br
  wire :rob_uop_0_is_jalr
  wire :rob_uop_0_is_jal
  wire :rob_uop_0_br_mask, width: 8
  wire :rob_uop_0_ftq_idx, width: 4
  wire :rob_uop_0_edge_inst
  wire :rob_uop_0_pc_lob, width: 6
  wire :rob_uop_0_pdst, width: 6
  wire :rob_uop_0_stale_pdst, width: 6
  wire :rob_uop_0_is_fencei
  wire :rob_uop_0_uses_ldq
  wire :rob_uop_0_uses_stq
  wire :rob_uop_0_is_sys_pc2epc
  wire :rob_uop_0_flush_on_commit
  wire :rob_uop_0_ldst, width: 6
  wire :rob_uop_0_ldst_val
  wire :rob_uop_0_dst_rtype, width: 2
  wire :rob_uop_0_fp_val
  wire :rob_uop_0_debug_fsrc, width: 2
  wire :rob_uop_1_uopc, width: 7
  wire :rob_uop_1_is_rvc
  wire :rob_uop_1_is_br
  wire :rob_uop_1_is_jalr
  wire :rob_uop_1_is_jal
  wire :rob_uop_1_br_mask, width: 8
  wire :rob_uop_1_ftq_idx, width: 4
  wire :rob_uop_1_edge_inst
  wire :rob_uop_1_pc_lob, width: 6
  wire :rob_uop_1_pdst, width: 6
  wire :rob_uop_1_stale_pdst, width: 6
  wire :rob_uop_1_is_fencei
  wire :rob_uop_1_uses_ldq
  wire :rob_uop_1_uses_stq
  wire :rob_uop_1_is_sys_pc2epc
  wire :rob_uop_1_flush_on_commit
  wire :rob_uop_1_ldst, width: 6
  wire :rob_uop_1_ldst_val
  wire :rob_uop_1_dst_rtype, width: 2
  wire :rob_uop_1_fp_val
  wire :rob_uop_1_debug_fsrc, width: 2
  wire :rob_uop_2_uopc, width: 7
  wire :rob_uop_2_is_rvc
  wire :rob_uop_2_is_br
  wire :rob_uop_2_is_jalr
  wire :rob_uop_2_is_jal
  wire :rob_uop_2_br_mask, width: 8
  wire :rob_uop_2_ftq_idx, width: 4
  wire :rob_uop_2_edge_inst
  wire :rob_uop_2_pc_lob, width: 6
  wire :rob_uop_2_pdst, width: 6
  wire :rob_uop_2_stale_pdst, width: 6
  wire :rob_uop_2_is_fencei
  wire :rob_uop_2_uses_ldq
  wire :rob_uop_2_uses_stq
  wire :rob_uop_2_is_sys_pc2epc
  wire :rob_uop_2_flush_on_commit
  wire :rob_uop_2_ldst, width: 6
  wire :rob_uop_2_ldst_val
  wire :rob_uop_2_dst_rtype, width: 2
  wire :rob_uop_2_fp_val
  wire :rob_uop_2_debug_fsrc, width: 2
  wire :rob_uop_3_uopc, width: 7
  wire :rob_uop_3_is_rvc
  wire :rob_uop_3_is_br
  wire :rob_uop_3_is_jalr
  wire :rob_uop_3_is_jal
  wire :rob_uop_3_br_mask, width: 8
  wire :rob_uop_3_ftq_idx, width: 4
  wire :rob_uop_3_edge_inst
  wire :rob_uop_3_pc_lob, width: 6
  wire :rob_uop_3_pdst, width: 6
  wire :rob_uop_3_stale_pdst, width: 6
  wire :rob_uop_3_is_fencei
  wire :rob_uop_3_uses_ldq
  wire :rob_uop_3_uses_stq
  wire :rob_uop_3_is_sys_pc2epc
  wire :rob_uop_3_flush_on_commit
  wire :rob_uop_3_ldst, width: 6
  wire :rob_uop_3_ldst_val
  wire :rob_uop_3_dst_rtype, width: 2
  wire :rob_uop_3_fp_val
  wire :rob_uop_3_debug_fsrc, width: 2
  wire :rob_uop_4_uopc, width: 7
  wire :rob_uop_4_is_rvc
  wire :rob_uop_4_is_br
  wire :rob_uop_4_is_jalr
  wire :rob_uop_4_is_jal
  wire :rob_uop_4_br_mask, width: 8
  wire :rob_uop_4_ftq_idx, width: 4
  wire :rob_uop_4_edge_inst
  wire :rob_uop_4_pc_lob, width: 6
  wire :rob_uop_4_pdst, width: 6
  wire :rob_uop_4_stale_pdst, width: 6
  wire :rob_uop_4_is_fencei
  wire :rob_uop_4_uses_ldq
  wire :rob_uop_4_uses_stq
  wire :rob_uop_4_is_sys_pc2epc
  wire :rob_uop_4_flush_on_commit
  wire :rob_uop_4_ldst, width: 6
  wire :rob_uop_4_ldst_val
  wire :rob_uop_4_dst_rtype, width: 2
  wire :rob_uop_4_fp_val
  wire :rob_uop_4_debug_fsrc, width: 2
  wire :rob_uop_5_uopc, width: 7
  wire :rob_uop_5_is_rvc
  wire :rob_uop_5_is_br
  wire :rob_uop_5_is_jalr
  wire :rob_uop_5_is_jal
  wire :rob_uop_5_br_mask, width: 8
  wire :rob_uop_5_ftq_idx, width: 4
  wire :rob_uop_5_edge_inst
  wire :rob_uop_5_pc_lob, width: 6
  wire :rob_uop_5_pdst, width: 6
  wire :rob_uop_5_stale_pdst, width: 6
  wire :rob_uop_5_is_fencei
  wire :rob_uop_5_uses_ldq
  wire :rob_uop_5_uses_stq
  wire :rob_uop_5_is_sys_pc2epc
  wire :rob_uop_5_flush_on_commit
  wire :rob_uop_5_ldst, width: 6
  wire :rob_uop_5_ldst_val
  wire :rob_uop_5_dst_rtype, width: 2
  wire :rob_uop_5_fp_val
  wire :rob_uop_5_debug_fsrc, width: 2
  wire :rob_uop_6_uopc, width: 7
  wire :rob_uop_6_is_rvc
  wire :rob_uop_6_is_br
  wire :rob_uop_6_is_jalr
  wire :rob_uop_6_is_jal
  wire :rob_uop_6_br_mask, width: 8
  wire :rob_uop_6_ftq_idx, width: 4
  wire :rob_uop_6_edge_inst
  wire :rob_uop_6_pc_lob, width: 6
  wire :rob_uop_6_pdst, width: 6
  wire :rob_uop_6_stale_pdst, width: 6
  wire :rob_uop_6_is_fencei
  wire :rob_uop_6_uses_ldq
  wire :rob_uop_6_uses_stq
  wire :rob_uop_6_is_sys_pc2epc
  wire :rob_uop_6_flush_on_commit
  wire :rob_uop_6_ldst, width: 6
  wire :rob_uop_6_ldst_val
  wire :rob_uop_6_dst_rtype, width: 2
  wire :rob_uop_6_fp_val
  wire :rob_uop_6_debug_fsrc, width: 2
  wire :rob_uop_7_uopc, width: 7
  wire :rob_uop_7_is_rvc
  wire :rob_uop_7_is_br
  wire :rob_uop_7_is_jalr
  wire :rob_uop_7_is_jal
  wire :rob_uop_7_br_mask, width: 8
  wire :rob_uop_7_ftq_idx, width: 4
  wire :rob_uop_7_edge_inst
  wire :rob_uop_7_pc_lob, width: 6
  wire :rob_uop_7_pdst, width: 6
  wire :rob_uop_7_stale_pdst, width: 6
  wire :rob_uop_7_is_fencei
  wire :rob_uop_7_uses_ldq
  wire :rob_uop_7_uses_stq
  wire :rob_uop_7_is_sys_pc2epc
  wire :rob_uop_7_flush_on_commit
  wire :rob_uop_7_ldst, width: 6
  wire :rob_uop_7_ldst_val
  wire :rob_uop_7_dst_rtype, width: 2
  wire :rob_uop_7_fp_val
  wire :rob_uop_7_debug_fsrc, width: 2
  wire :rob_uop_8_uopc, width: 7
  wire :rob_uop_8_is_rvc
  wire :rob_uop_8_is_br
  wire :rob_uop_8_is_jalr
  wire :rob_uop_8_is_jal
  wire :rob_uop_8_br_mask, width: 8
  wire :rob_uop_8_ftq_idx, width: 4
  wire :rob_uop_8_edge_inst
  wire :rob_uop_8_pc_lob, width: 6
  wire :rob_uop_8_pdst, width: 6
  wire :rob_uop_8_stale_pdst, width: 6
  wire :rob_uop_8_is_fencei
  wire :rob_uop_8_uses_ldq
  wire :rob_uop_8_uses_stq
  wire :rob_uop_8_is_sys_pc2epc
  wire :rob_uop_8_flush_on_commit
  wire :rob_uop_8_ldst, width: 6
  wire :rob_uop_8_ldst_val
  wire :rob_uop_8_dst_rtype, width: 2
  wire :rob_uop_8_fp_val
  wire :rob_uop_8_debug_fsrc, width: 2
  wire :rob_uop_9_uopc, width: 7
  wire :rob_uop_9_is_rvc
  wire :rob_uop_9_is_br
  wire :rob_uop_9_is_jalr
  wire :rob_uop_9_is_jal
  wire :rob_uop_9_br_mask, width: 8
  wire :rob_uop_9_ftq_idx, width: 4
  wire :rob_uop_9_edge_inst
  wire :rob_uop_9_pc_lob, width: 6
  wire :rob_uop_9_pdst, width: 6
  wire :rob_uop_9_stale_pdst, width: 6
  wire :rob_uop_9_is_fencei
  wire :rob_uop_9_uses_ldq
  wire :rob_uop_9_uses_stq
  wire :rob_uop_9_is_sys_pc2epc
  wire :rob_uop_9_flush_on_commit
  wire :rob_uop_9_ldst, width: 6
  wire :rob_uop_9_ldst_val
  wire :rob_uop_9_dst_rtype, width: 2
  wire :rob_uop_9_fp_val
  wire :rob_uop_9_debug_fsrc, width: 2
  wire :rob_uop_10_uopc, width: 7
  wire :rob_uop_10_is_rvc
  wire :rob_uop_10_is_br
  wire :rob_uop_10_is_jalr
  wire :rob_uop_10_is_jal
  wire :rob_uop_10_br_mask, width: 8
  wire :rob_uop_10_ftq_idx, width: 4
  wire :rob_uop_10_edge_inst
  wire :rob_uop_10_pc_lob, width: 6
  wire :rob_uop_10_pdst, width: 6
  wire :rob_uop_10_stale_pdst, width: 6
  wire :rob_uop_10_is_fencei
  wire :rob_uop_10_uses_ldq
  wire :rob_uop_10_uses_stq
  wire :rob_uop_10_is_sys_pc2epc
  wire :rob_uop_10_flush_on_commit
  wire :rob_uop_10_ldst, width: 6
  wire :rob_uop_10_ldst_val
  wire :rob_uop_10_dst_rtype, width: 2
  wire :rob_uop_10_fp_val
  wire :rob_uop_10_debug_fsrc, width: 2
  wire :rob_uop_11_uopc, width: 7
  wire :rob_uop_11_is_rvc
  wire :rob_uop_11_is_br
  wire :rob_uop_11_is_jalr
  wire :rob_uop_11_is_jal
  wire :rob_uop_11_br_mask, width: 8
  wire :rob_uop_11_ftq_idx, width: 4
  wire :rob_uop_11_edge_inst
  wire :rob_uop_11_pc_lob, width: 6
  wire :rob_uop_11_pdst, width: 6
  wire :rob_uop_11_stale_pdst, width: 6
  wire :rob_uop_11_is_fencei
  wire :rob_uop_11_uses_ldq
  wire :rob_uop_11_uses_stq
  wire :rob_uop_11_is_sys_pc2epc
  wire :rob_uop_11_flush_on_commit
  wire :rob_uop_11_ldst, width: 6
  wire :rob_uop_11_ldst_val
  wire :rob_uop_11_dst_rtype, width: 2
  wire :rob_uop_11_fp_val
  wire :rob_uop_11_debug_fsrc, width: 2
  wire :rob_uop_12_uopc, width: 7
  wire :rob_uop_12_is_rvc
  wire :rob_uop_12_is_br
  wire :rob_uop_12_is_jalr
  wire :rob_uop_12_is_jal
  wire :rob_uop_12_br_mask, width: 8
  wire :rob_uop_12_ftq_idx, width: 4
  wire :rob_uop_12_edge_inst
  wire :rob_uop_12_pc_lob, width: 6
  wire :rob_uop_12_pdst, width: 6
  wire :rob_uop_12_stale_pdst, width: 6
  wire :rob_uop_12_is_fencei
  wire :rob_uop_12_uses_ldq
  wire :rob_uop_12_uses_stq
  wire :rob_uop_12_is_sys_pc2epc
  wire :rob_uop_12_flush_on_commit
  wire :rob_uop_12_ldst, width: 6
  wire :rob_uop_12_ldst_val
  wire :rob_uop_12_dst_rtype, width: 2
  wire :rob_uop_12_fp_val
  wire :rob_uop_12_debug_fsrc, width: 2
  wire :rob_uop_13_uopc, width: 7
  wire :rob_uop_13_is_rvc
  wire :rob_uop_13_is_br
  wire :rob_uop_13_is_jalr
  wire :rob_uop_13_is_jal
  wire :rob_uop_13_br_mask, width: 8
  wire :rob_uop_13_ftq_idx, width: 4
  wire :rob_uop_13_edge_inst
  wire :rob_uop_13_pc_lob, width: 6
  wire :rob_uop_13_pdst, width: 6
  wire :rob_uop_13_stale_pdst, width: 6
  wire :rob_uop_13_is_fencei
  wire :rob_uop_13_uses_ldq
  wire :rob_uop_13_uses_stq
  wire :rob_uop_13_is_sys_pc2epc
  wire :rob_uop_13_flush_on_commit
  wire :rob_uop_13_ldst, width: 6
  wire :rob_uop_13_ldst_val
  wire :rob_uop_13_dst_rtype, width: 2
  wire :rob_uop_13_fp_val
  wire :rob_uop_13_debug_fsrc, width: 2
  wire :rob_uop_14_uopc, width: 7
  wire :rob_uop_14_is_rvc
  wire :rob_uop_14_is_br
  wire :rob_uop_14_is_jalr
  wire :rob_uop_14_is_jal
  wire :rob_uop_14_br_mask, width: 8
  wire :rob_uop_14_ftq_idx, width: 4
  wire :rob_uop_14_edge_inst
  wire :rob_uop_14_pc_lob, width: 6
  wire :rob_uop_14_pdst, width: 6
  wire :rob_uop_14_stale_pdst, width: 6
  wire :rob_uop_14_is_fencei
  wire :rob_uop_14_uses_ldq
  wire :rob_uop_14_uses_stq
  wire :rob_uop_14_is_sys_pc2epc
  wire :rob_uop_14_flush_on_commit
  wire :rob_uop_14_ldst, width: 6
  wire :rob_uop_14_ldst_val
  wire :rob_uop_14_dst_rtype, width: 2
  wire :rob_uop_14_fp_val
  wire :rob_uop_14_debug_fsrc, width: 2
  wire :rob_uop_15_uopc, width: 7
  wire :rob_uop_15_is_rvc
  wire :rob_uop_15_is_br
  wire :rob_uop_15_is_jalr
  wire :rob_uop_15_is_jal
  wire :rob_uop_15_br_mask, width: 8
  wire :rob_uop_15_ftq_idx, width: 4
  wire :rob_uop_15_edge_inst
  wire :rob_uop_15_pc_lob, width: 6
  wire :rob_uop_15_pdst, width: 6
  wire :rob_uop_15_stale_pdst, width: 6
  wire :rob_uop_15_is_fencei
  wire :rob_uop_15_uses_ldq
  wire :rob_uop_15_uses_stq
  wire :rob_uop_15_is_sys_pc2epc
  wire :rob_uop_15_flush_on_commit
  wire :rob_uop_15_ldst, width: 6
  wire :rob_uop_15_ldst_val
  wire :rob_uop_15_dst_rtype, width: 2
  wire :rob_uop_15_fp_val
  wire :rob_uop_15_debug_fsrc, width: 2
  wire :rob_uop_16_uopc, width: 7
  wire :rob_uop_16_is_rvc
  wire :rob_uop_16_is_br
  wire :rob_uop_16_is_jalr
  wire :rob_uop_16_is_jal
  wire :rob_uop_16_br_mask, width: 8
  wire :rob_uop_16_ftq_idx, width: 4
  wire :rob_uop_16_edge_inst
  wire :rob_uop_16_pc_lob, width: 6
  wire :rob_uop_16_pdst, width: 6
  wire :rob_uop_16_stale_pdst, width: 6
  wire :rob_uop_16_is_fencei
  wire :rob_uop_16_uses_ldq
  wire :rob_uop_16_uses_stq
  wire :rob_uop_16_is_sys_pc2epc
  wire :rob_uop_16_flush_on_commit
  wire :rob_uop_16_ldst, width: 6
  wire :rob_uop_16_ldst_val
  wire :rob_uop_16_dst_rtype, width: 2
  wire :rob_uop_16_fp_val
  wire :rob_uop_16_debug_fsrc, width: 2
  wire :rob_uop_17_uopc, width: 7
  wire :rob_uop_17_is_rvc
  wire :rob_uop_17_is_br
  wire :rob_uop_17_is_jalr
  wire :rob_uop_17_is_jal
  wire :rob_uop_17_br_mask, width: 8
  wire :rob_uop_17_ftq_idx, width: 4
  wire :rob_uop_17_edge_inst
  wire :rob_uop_17_pc_lob, width: 6
  wire :rob_uop_17_pdst, width: 6
  wire :rob_uop_17_stale_pdst, width: 6
  wire :rob_uop_17_is_fencei
  wire :rob_uop_17_uses_ldq
  wire :rob_uop_17_uses_stq
  wire :rob_uop_17_is_sys_pc2epc
  wire :rob_uop_17_flush_on_commit
  wire :rob_uop_17_ldst, width: 6
  wire :rob_uop_17_ldst_val
  wire :rob_uop_17_dst_rtype, width: 2
  wire :rob_uop_17_fp_val
  wire :rob_uop_17_debug_fsrc, width: 2
  wire :rob_uop_18_uopc, width: 7
  wire :rob_uop_18_is_rvc
  wire :rob_uop_18_is_br
  wire :rob_uop_18_is_jalr
  wire :rob_uop_18_is_jal
  wire :rob_uop_18_br_mask, width: 8
  wire :rob_uop_18_ftq_idx, width: 4
  wire :rob_uop_18_edge_inst
  wire :rob_uop_18_pc_lob, width: 6
  wire :rob_uop_18_pdst, width: 6
  wire :rob_uop_18_stale_pdst, width: 6
  wire :rob_uop_18_is_fencei
  wire :rob_uop_18_uses_ldq
  wire :rob_uop_18_uses_stq
  wire :rob_uop_18_is_sys_pc2epc
  wire :rob_uop_18_flush_on_commit
  wire :rob_uop_18_ldst, width: 6
  wire :rob_uop_18_ldst_val
  wire :rob_uop_18_dst_rtype, width: 2
  wire :rob_uop_18_fp_val
  wire :rob_uop_18_debug_fsrc, width: 2
  wire :rob_uop_19_uopc, width: 7
  wire :rob_uop_19_is_rvc
  wire :rob_uop_19_is_br
  wire :rob_uop_19_is_jalr
  wire :rob_uop_19_is_jal
  wire :rob_uop_19_br_mask, width: 8
  wire :rob_uop_19_ftq_idx, width: 4
  wire :rob_uop_19_edge_inst
  wire :rob_uop_19_pc_lob, width: 6
  wire :rob_uop_19_pdst, width: 6
  wire :rob_uop_19_stale_pdst, width: 6
  wire :rob_uop_19_is_fencei
  wire :rob_uop_19_uses_ldq
  wire :rob_uop_19_uses_stq
  wire :rob_uop_19_is_sys_pc2epc
  wire :rob_uop_19_flush_on_commit
  wire :rob_uop_19_ldst, width: 6
  wire :rob_uop_19_ldst_val
  wire :rob_uop_19_dst_rtype, width: 2
  wire :rob_uop_19_fp_val
  wire :rob_uop_19_debug_fsrc, width: 2
  wire :rob_uop_20_uopc, width: 7
  wire :rob_uop_20_is_rvc
  wire :rob_uop_20_is_br
  wire :rob_uop_20_is_jalr
  wire :rob_uop_20_is_jal
  wire :rob_uop_20_br_mask, width: 8
  wire :rob_uop_20_ftq_idx, width: 4
  wire :rob_uop_20_edge_inst
  wire :rob_uop_20_pc_lob, width: 6
  wire :rob_uop_20_pdst, width: 6
  wire :rob_uop_20_stale_pdst, width: 6
  wire :rob_uop_20_is_fencei
  wire :rob_uop_20_uses_ldq
  wire :rob_uop_20_uses_stq
  wire :rob_uop_20_is_sys_pc2epc
  wire :rob_uop_20_flush_on_commit
  wire :rob_uop_20_ldst, width: 6
  wire :rob_uop_20_ldst_val
  wire :rob_uop_20_dst_rtype, width: 2
  wire :rob_uop_20_fp_val
  wire :rob_uop_20_debug_fsrc, width: 2
  wire :rob_uop_21_uopc, width: 7
  wire :rob_uop_21_is_rvc
  wire :rob_uop_21_is_br
  wire :rob_uop_21_is_jalr
  wire :rob_uop_21_is_jal
  wire :rob_uop_21_br_mask, width: 8
  wire :rob_uop_21_ftq_idx, width: 4
  wire :rob_uop_21_edge_inst
  wire :rob_uop_21_pc_lob, width: 6
  wire :rob_uop_21_pdst, width: 6
  wire :rob_uop_21_stale_pdst, width: 6
  wire :rob_uop_21_is_fencei
  wire :rob_uop_21_uses_ldq
  wire :rob_uop_21_uses_stq
  wire :rob_uop_21_is_sys_pc2epc
  wire :rob_uop_21_flush_on_commit
  wire :rob_uop_21_ldst, width: 6
  wire :rob_uop_21_ldst_val
  wire :rob_uop_21_dst_rtype, width: 2
  wire :rob_uop_21_fp_val
  wire :rob_uop_21_debug_fsrc, width: 2
  wire :rob_uop_22_uopc, width: 7
  wire :rob_uop_22_is_rvc
  wire :rob_uop_22_is_br
  wire :rob_uop_22_is_jalr
  wire :rob_uop_22_is_jal
  wire :rob_uop_22_br_mask, width: 8
  wire :rob_uop_22_ftq_idx, width: 4
  wire :rob_uop_22_edge_inst
  wire :rob_uop_22_pc_lob, width: 6
  wire :rob_uop_22_pdst, width: 6
  wire :rob_uop_22_stale_pdst, width: 6
  wire :rob_uop_22_is_fencei
  wire :rob_uop_22_uses_ldq
  wire :rob_uop_22_uses_stq
  wire :rob_uop_22_is_sys_pc2epc
  wire :rob_uop_22_flush_on_commit
  wire :rob_uop_22_ldst, width: 6
  wire :rob_uop_22_ldst_val
  wire :rob_uop_22_dst_rtype, width: 2
  wire :rob_uop_22_fp_val
  wire :rob_uop_22_debug_fsrc, width: 2
  wire :rob_uop_23_uopc, width: 7
  wire :rob_uop_23_is_rvc
  wire :rob_uop_23_is_br
  wire :rob_uop_23_is_jalr
  wire :rob_uop_23_is_jal
  wire :rob_uop_23_br_mask, width: 8
  wire :rob_uop_23_ftq_idx, width: 4
  wire :rob_uop_23_edge_inst
  wire :rob_uop_23_pc_lob, width: 6
  wire :rob_uop_23_pdst, width: 6
  wire :rob_uop_23_stale_pdst, width: 6
  wire :rob_uop_23_is_fencei
  wire :rob_uop_23_uses_ldq
  wire :rob_uop_23_uses_stq
  wire :rob_uop_23_is_sys_pc2epc
  wire :rob_uop_23_flush_on_commit
  wire :rob_uop_23_ldst, width: 6
  wire :rob_uop_23_ldst_val
  wire :rob_uop_23_dst_rtype, width: 2
  wire :rob_uop_23_fp_val
  wire :rob_uop_23_debug_fsrc, width: 2
  wire :rob_uop_24_uopc, width: 7
  wire :rob_uop_24_is_rvc
  wire :rob_uop_24_is_br
  wire :rob_uop_24_is_jalr
  wire :rob_uop_24_is_jal
  wire :rob_uop_24_br_mask, width: 8
  wire :rob_uop_24_ftq_idx, width: 4
  wire :rob_uop_24_edge_inst
  wire :rob_uop_24_pc_lob, width: 6
  wire :rob_uop_24_pdst, width: 6
  wire :rob_uop_24_stale_pdst, width: 6
  wire :rob_uop_24_is_fencei
  wire :rob_uop_24_uses_ldq
  wire :rob_uop_24_uses_stq
  wire :rob_uop_24_is_sys_pc2epc
  wire :rob_uop_24_flush_on_commit
  wire :rob_uop_24_ldst, width: 6
  wire :rob_uop_24_ldst_val
  wire :rob_uop_24_dst_rtype, width: 2
  wire :rob_uop_24_fp_val
  wire :rob_uop_24_debug_fsrc, width: 2
  wire :rob_uop_25_uopc, width: 7
  wire :rob_uop_25_is_rvc
  wire :rob_uop_25_is_br
  wire :rob_uop_25_is_jalr
  wire :rob_uop_25_is_jal
  wire :rob_uop_25_br_mask, width: 8
  wire :rob_uop_25_ftq_idx, width: 4
  wire :rob_uop_25_edge_inst
  wire :rob_uop_25_pc_lob, width: 6
  wire :rob_uop_25_pdst, width: 6
  wire :rob_uop_25_stale_pdst, width: 6
  wire :rob_uop_25_is_fencei
  wire :rob_uop_25_uses_ldq
  wire :rob_uop_25_uses_stq
  wire :rob_uop_25_is_sys_pc2epc
  wire :rob_uop_25_flush_on_commit
  wire :rob_uop_25_ldst, width: 6
  wire :rob_uop_25_ldst_val
  wire :rob_uop_25_dst_rtype, width: 2
  wire :rob_uop_25_fp_val
  wire :rob_uop_25_debug_fsrc, width: 2
  wire :rob_uop_26_uopc, width: 7
  wire :rob_uop_26_is_rvc
  wire :rob_uop_26_is_br
  wire :rob_uop_26_is_jalr
  wire :rob_uop_26_is_jal
  wire :rob_uop_26_br_mask, width: 8
  wire :rob_uop_26_ftq_idx, width: 4
  wire :rob_uop_26_edge_inst
  wire :rob_uop_26_pc_lob, width: 6
  wire :rob_uop_26_pdst, width: 6
  wire :rob_uop_26_stale_pdst, width: 6
  wire :rob_uop_26_is_fencei
  wire :rob_uop_26_uses_ldq
  wire :rob_uop_26_uses_stq
  wire :rob_uop_26_is_sys_pc2epc
  wire :rob_uop_26_flush_on_commit
  wire :rob_uop_26_ldst, width: 6
  wire :rob_uop_26_ldst_val
  wire :rob_uop_26_dst_rtype, width: 2
  wire :rob_uop_26_fp_val
  wire :rob_uop_26_debug_fsrc, width: 2
  wire :rob_uop_27_uopc, width: 7
  wire :rob_uop_27_is_rvc
  wire :rob_uop_27_is_br
  wire :rob_uop_27_is_jalr
  wire :rob_uop_27_is_jal
  wire :rob_uop_27_br_mask, width: 8
  wire :rob_uop_27_ftq_idx, width: 4
  wire :rob_uop_27_edge_inst
  wire :rob_uop_27_pc_lob, width: 6
  wire :rob_uop_27_pdst, width: 6
  wire :rob_uop_27_stale_pdst, width: 6
  wire :rob_uop_27_is_fencei
  wire :rob_uop_27_uses_ldq
  wire :rob_uop_27_uses_stq
  wire :rob_uop_27_is_sys_pc2epc
  wire :rob_uop_27_flush_on_commit
  wire :rob_uop_27_ldst, width: 6
  wire :rob_uop_27_ldst_val
  wire :rob_uop_27_dst_rtype, width: 2
  wire :rob_uop_27_fp_val
  wire :rob_uop_27_debug_fsrc, width: 2
  wire :rob_uop_28_uopc, width: 7
  wire :rob_uop_28_is_rvc
  wire :rob_uop_28_is_br
  wire :rob_uop_28_is_jalr
  wire :rob_uop_28_is_jal
  wire :rob_uop_28_br_mask, width: 8
  wire :rob_uop_28_ftq_idx, width: 4
  wire :rob_uop_28_edge_inst
  wire :rob_uop_28_pc_lob, width: 6
  wire :rob_uop_28_pdst, width: 6
  wire :rob_uop_28_stale_pdst, width: 6
  wire :rob_uop_28_is_fencei
  wire :rob_uop_28_uses_ldq
  wire :rob_uop_28_uses_stq
  wire :rob_uop_28_is_sys_pc2epc
  wire :rob_uop_28_flush_on_commit
  wire :rob_uop_28_ldst, width: 6
  wire :rob_uop_28_ldst_val
  wire :rob_uop_28_dst_rtype, width: 2
  wire :rob_uop_28_fp_val
  wire :rob_uop_28_debug_fsrc, width: 2
  wire :rob_uop_29_uopc, width: 7
  wire :rob_uop_29_is_rvc
  wire :rob_uop_29_is_br
  wire :rob_uop_29_is_jalr
  wire :rob_uop_29_is_jal
  wire :rob_uop_29_br_mask, width: 8
  wire :rob_uop_29_ftq_idx, width: 4
  wire :rob_uop_29_edge_inst
  wire :rob_uop_29_pc_lob, width: 6
  wire :rob_uop_29_pdst, width: 6
  wire :rob_uop_29_stale_pdst, width: 6
  wire :rob_uop_29_is_fencei
  wire :rob_uop_29_uses_ldq
  wire :rob_uop_29_uses_stq
  wire :rob_uop_29_is_sys_pc2epc
  wire :rob_uop_29_flush_on_commit
  wire :rob_uop_29_ldst, width: 6
  wire :rob_uop_29_ldst_val
  wire :rob_uop_29_dst_rtype, width: 2
  wire :rob_uop_29_fp_val
  wire :rob_uop_29_debug_fsrc, width: 2
  wire :rob_uop_30_uopc, width: 7
  wire :rob_uop_30_is_rvc
  wire :rob_uop_30_is_br
  wire :rob_uop_30_is_jalr
  wire :rob_uop_30_is_jal
  wire :rob_uop_30_br_mask, width: 8
  wire :rob_uop_30_ftq_idx, width: 4
  wire :rob_uop_30_edge_inst
  wire :rob_uop_30_pc_lob, width: 6
  wire :rob_uop_30_pdst, width: 6
  wire :rob_uop_30_stale_pdst, width: 6
  wire :rob_uop_30_is_fencei
  wire :rob_uop_30_uses_ldq
  wire :rob_uop_30_uses_stq
  wire :rob_uop_30_is_sys_pc2epc
  wire :rob_uop_30_flush_on_commit
  wire :rob_uop_30_ldst, width: 6
  wire :rob_uop_30_ldst_val
  wire :rob_uop_30_dst_rtype, width: 2
  wire :rob_uop_30_fp_val
  wire :rob_uop_30_debug_fsrc, width: 2
  wire :rob_uop_31_uopc, width: 7
  wire :rob_uop_31_is_rvc
  wire :rob_uop_31_is_br
  wire :rob_uop_31_is_jalr
  wire :rob_uop_31_is_jal
  wire :rob_uop_31_br_mask, width: 8
  wire :rob_uop_31_ftq_idx, width: 4
  wire :rob_uop_31_edge_inst
  wire :rob_uop_31_pc_lob, width: 6
  wire :rob_uop_31_pdst, width: 6
  wire :rob_uop_31_stale_pdst, width: 6
  wire :rob_uop_31_is_fencei
  wire :rob_uop_31_uses_ldq
  wire :rob_uop_31_uses_stq
  wire :rob_uop_31_is_sys_pc2epc
  wire :rob_uop_31_flush_on_commit
  wire :rob_uop_31_ldst, width: 6
  wire :rob_uop_31_ldst_val
  wire :rob_uop_31_dst_rtype, width: 2
  wire :rob_uop_31_fp_val
  wire :rob_uop_31_debug_fsrc, width: 2
  wire :rob_exception_0
  wire :rob_exception_1
  wire :rob_exception_2
  wire :rob_exception_3
  wire :rob_exception_4
  wire :rob_exception_5
  wire :rob_exception_6
  wire :rob_exception_7
  wire :rob_exception_8
  wire :rob_exception_9
  wire :rob_exception_10
  wire :rob_exception_11
  wire :rob_exception_12
  wire :rob_exception_13
  wire :rob_exception_14
  wire :rob_exception_15
  wire :rob_exception_16
  wire :rob_exception_17
  wire :rob_exception_18
  wire :rob_exception_19
  wire :rob_exception_20
  wire :rob_exception_21
  wire :rob_exception_22
  wire :rob_exception_23
  wire :rob_exception_24
  wire :rob_exception_25
  wire :rob_exception_26
  wire :rob_exception_27
  wire :rob_exception_28
  wire :rob_exception_29
  wire :rob_exception_30
  wire :rob_exception_31
  wire :rob_predicated_0
  wire :rob_predicated_1
  wire :rob_predicated_2
  wire :rob_predicated_3
  wire :rob_predicated_4
  wire :rob_predicated_5
  wire :rob_predicated_6
  wire :rob_predicated_7
  wire :rob_predicated_8
  wire :rob_predicated_9
  wire :rob_predicated_10
  wire :rob_predicated_11
  wire :rob_predicated_12
  wire :rob_predicated_13
  wire :rob_predicated_14
  wire :rob_predicated_15
  wire :rob_predicated_16
  wire :rob_predicated_17
  wire :rob_predicated_18
  wire :rob_predicated_19
  wire :rob_predicated_20
  wire :rob_predicated_21
  wire :rob_predicated_22
  wire :rob_predicated_23
  wire :rob_predicated_24
  wire :rob_predicated_25
  wire :rob_predicated_26
  wire :rob_predicated_27
  wire :rob_predicated_28
  wire :rob_predicated_29
  wire :rob_predicated_30
  wire :rob_predicated_31
  wire :_GEN, width: 32
  wire :_GEN_0, width: 32
  wire :_GEN_1
  wire :_GEN_2, width: 32
  wire :rob_head_vals_0
  wire :_GEN_3, width: 32
  wire :can_throw_exception_0
  wire :_GEN_4, width: 32
  wire :_GEN_5, width: 224
  wire :_GEN_6, width: 32
  wire :_GEN_7, width: 32
  wire :_GEN_8, width: 32
  wire :_GEN_9, width: 32
  wire :_GEN_10, width: 128
  wire :_GEN_11, width: 32
  wire :_GEN_12, width: 192
  wire :_GEN_13, width: 192
  wire :_GEN_14, width: 192
  wire :_GEN_15, width: 32
  wire :_GEN_16, width: 32
  wire :_GEN_17, width: 32
  wire :_GEN_18, width: 32
  wire :_GEN_19, width: 32
  wire :_GEN_20, width: 192
  wire :_GEN_21, width: 32
  wire :_GEN_22, width: 64
  wire :_GEN_23, width: 32
  wire :_GEN_24, width: 64
  wire :rbk_row
  wire :io_commit_rbk_valids_0_0
  wire :_GEN_25, width: 160
  wire :rob_head_fflags_0, width: 5
  wire :block_commit_REG
  wire :block_commit_REG_1
  wire :block_commit_REG_2
  wire :block_commit
  wire :exception_thrown
  wire :is_mini_exception
  wire :flush_commit_mask_0
  wire :flush_val
  wire :_fflags_val_0_T
  wire :fflags_val_0
  wire :r_partial_row
  wire :_empty_T
  wire :finished_committing_row
  wire :pnr_maybe_at_tail
  wire :_io_ready_T
  wire :_GEN_30
  wire :rob_deq
  wire :REG
  wire :REG_1
  wire :REG_2
  wire :io_com_load_is_at_rob_head_REG
  wire :do_inc_row
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33, width: 2
  wire :_GEN_34, width: 8
  wire :_GEN_35
  wire :_GEN_36
  wire :_GEN_37
  wire :_GEN_38
  wire :_GEN_39
  wire :_GEN_40
  wire :_GEN_41
  wire :_GEN_42
  wire :_GEN_43
  wire :_GEN_44
  wire :_GEN_45
  wire :_GEN_46
  wire :_GEN_47
  wire :_GEN_48
  wire :_GEN_49
  wire :_GEN_50
  wire :_GEN_51
  wire :_GEN_52
  wire :_GEN_53
  wire :_GEN_54
  wire :_GEN_55
  wire :_GEN_56
  wire :_GEN_57
  wire :_GEN_58
  wire :_GEN_59
  wire :_GEN_60
  wire :_GEN_61
  wire :_GEN_62
  wire :_GEN_63
  wire :_GEN_64
  wire :_GEN_65
  wire :_GEN_66
  wire :_rob_bsy_T
  wire :_GEN_67
  wire :_GEN_68
  wire :_GEN_69
  wire :_GEN_70
  wire :_GEN_71
  wire :_GEN_72
  wire :_GEN_73
  wire :_GEN_74
  wire :_GEN_75
  wire :_GEN_76
  wire :_GEN_77
  wire :_GEN_78
  wire :_GEN_79
  wire :_GEN_80
  wire :_GEN_81
  wire :_GEN_82
  wire :_GEN_83
  wire :_GEN_84
  wire :_GEN_85
  wire :_GEN_86
  wire :_GEN_87
  wire :_GEN_88
  wire :_GEN_89
  wire :_GEN_90
  wire :_GEN_91
  wire :_GEN_92
  wire :_GEN_93
  wire :_GEN_94
  wire :_GEN_95
  wire :_GEN_96
  wire :_GEN_97
  wire :_GEN_98
  wire :_rob_unsafe_T_4
  wire :_GEN_99
  wire :_GEN_100
  wire :_GEN_101
  wire :_GEN_102
  wire :_GEN_103
  wire :_GEN_104
  wire :_GEN_105
  wire :_GEN_106
  wire :_GEN_107
  wire :_GEN_108
  wire :_GEN_109
  wire :_GEN_110
  wire :_GEN_111
  wire :_GEN_112
  wire :_GEN_113
  wire :_GEN_114
  wire :_GEN_115
  wire :_GEN_116
  wire :_GEN_117
  wire :_GEN_118
  wire :_GEN_119
  wire :_GEN_120
  wire :_GEN_121
  wire :_GEN_122
  wire :_GEN_123
  wire :_GEN_124
  wire :_GEN_125
  wire :_GEN_126
  wire :_GEN_127
  wire :_GEN_128
  wire :_GEN_129
  wire :_GEN_130
  wire :_GEN_131
  wire :_GEN_132
  wire :_GEN_133
  wire :_GEN_134
  wire :_GEN_135
  wire :_GEN_136
  wire :_GEN_137
  wire :_GEN_138
  wire :_GEN_139
  wire :_GEN_140
  wire :_GEN_141
  wire :_GEN_142
  wire :_GEN_143
  wire :_GEN_144
  wire :_GEN_145
  wire :_GEN_146
  wire :_GEN_147
  wire :_GEN_148
  wire :_GEN_149
  wire :_GEN_150
  wire :_GEN_151
  wire :_GEN_152
  wire :_GEN_153
  wire :_GEN_154
  wire :_GEN_155
  wire :_GEN_156
  wire :_GEN_157
  wire :_GEN_158
  wire :_GEN_159
  wire :_GEN_160
  wire :_GEN_161
  wire :_GEN_162
  wire :_GEN_163
  wire :_GEN_164
  wire :_GEN_165
  wire :_GEN_166
  wire :_GEN_167
  wire :_GEN_168
  wire :_GEN_169
  wire :_GEN_170
  wire :_GEN_171
  wire :_GEN_172
  wire :_GEN_173
  wire :_GEN_174
  wire :_GEN_175
  wire :_GEN_176
  wire :_GEN_177
  wire :_GEN_178
  wire :_GEN_179
  wire :_GEN_180
  wire :_GEN_181
  wire :_GEN_182
  wire :_GEN_183
  wire :_GEN_184
  wire :_GEN_185
  wire :_GEN_186
  wire :_GEN_187
  wire :_GEN_188
  wire :_GEN_189
  wire :_GEN_190
  wire :_GEN_191
  wire :_GEN_192
  wire :_GEN_193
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
  wire :_GEN_210
  wire :_GEN_211
  wire :_GEN_212
  wire :_GEN_213
  wire :_GEN_214
  wire :_GEN_215
  wire :_GEN_216
  wire :_GEN_217
  wire :_GEN_218
  wire :_GEN_219
  wire :_GEN_220
  wire :_GEN_221
  wire :_GEN_222
  wire :_GEN_223
  wire :_GEN_224
  wire :_GEN_225
  wire :_GEN_226
  wire :_GEN_227
  wire :_GEN_228
  wire :_GEN_229
  wire :_GEN_230
  wire :_GEN_231
  wire :_GEN_232
  wire :_GEN_233
  wire :_GEN_234
  wire :_GEN_235
  wire :_GEN_236
  wire :_GEN_237
  wire :_GEN_238
  wire :_GEN_239
  wire :_GEN_240
  wire :_GEN_241
  wire :_GEN_242
  wire :_GEN_243
  wire :_GEN_244
  wire :_GEN_245
  wire :_GEN_246
  wire :_GEN_247
  wire :_GEN_248
  wire :_GEN_249
  wire :_GEN_250
  wire :_GEN_251
  wire :_GEN_252
  wire :_GEN_253
  wire :_GEN_254
  wire :_GEN_255
  wire :_GEN_256
  wire :_GEN_257
  wire :_GEN_258
  wire :_GEN_259
  wire :_GEN_260
  wire :_GEN_261
  wire :_GEN_262
  wire :_GEN_263
  wire :_GEN_264
  wire :_GEN_265
  wire :_GEN_266
  wire :_GEN_267
  wire :_GEN_268
  wire :_GEN_269
  wire :_GEN_270
  wire :_GEN_271
  wire :_GEN_272
  wire :_GEN_273
  wire :_GEN_274
  wire :_GEN_275
  wire :_GEN_276
  wire :_GEN_277
  wire :_GEN_278
  wire :_GEN_279
  wire :_GEN_280
  wire :_GEN_281
  wire :_GEN_282
  wire :_GEN_283
  wire :_GEN_284
  wire :_GEN_285
  wire :_GEN_286
  wire :_GEN_287
  wire :_GEN_288
  wire :_GEN_289
  wire :_GEN_290
  wire :_GEN_291
  wire :_GEN_292
  wire :_GEN_293
  wire :_GEN_294
  wire :_GEN_295
  wire :_GEN_296
  wire :_GEN_297
  wire :_GEN_298
  wire :_GEN_299
  wire :_GEN_300
  wire :_GEN_301
  wire :_GEN_302
  wire :_GEN_303
  wire :_GEN_304
  wire :_GEN_305
  wire :_GEN_306
  wire :_GEN_307
  wire :_GEN_308
  wire :_GEN_309
  wire :_GEN_310
  wire :_GEN_311
  wire :_GEN_312
  wire :_GEN_313
  wire :_GEN_314
  wire :_GEN_315
  wire :_GEN_316
  wire :_GEN_317
  wire :_GEN_318
  wire :_GEN_319
  wire :_GEN_320
  wire :_GEN_321
  wire :_GEN_322
  wire :_GEN_323
  wire :_GEN_324
  wire :_GEN_325
  wire :_GEN_326
  wire :_GEN_327
  wire :_GEN_328
  wire :_GEN_329
  wire :_GEN_330
  wire :_GEN_331
  wire :_GEN_332
  wire :_GEN_333
  wire :_GEN_334
  wire :_GEN_335
  wire :_GEN_336
  wire :_GEN_337
  wire :_GEN_338
  wire :_GEN_339
  wire :_GEN_340
  wire :_GEN_341
  wire :_GEN_342
  wire :_GEN_343
  wire :_GEN_344
  wire :_GEN_345
  wire :_GEN_346
  wire :_GEN_347
  wire :_GEN_348
  wire :_GEN_349
  wire :_GEN_350
  wire :_GEN_351
  wire :_GEN_352
  wire :_GEN_353
  wire :_GEN_354
  wire :_GEN_355
  wire :_GEN_356
  wire :_GEN_357
  wire :_GEN_358
  wire :_GEN_359
  wire :_GEN_360
  wire :_GEN_361
  wire :_GEN_362
  wire :_GEN_363
  wire :_GEN_364
  wire :_GEN_365
  wire :_GEN_366
  wire :_GEN_367
  wire :_GEN_368
  wire :_GEN_369
  wire :_GEN_370
  wire :_GEN_371
  wire :_GEN_372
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
  wire :_GEN_386
  wire :_GEN_387
  wire :_GEN_388
  wire :_GEN_389
  wire :_GEN_390
  wire :_GEN_391
  wire :_GEN_392
  wire :_GEN_393
  wire :_GEN_394
  wire :_GEN_395
  wire :_GEN_396
  wire :_GEN_397
  wire :_GEN_398
  wire :_GEN_399
  wire :_GEN_400
  wire :_GEN_401
  wire :_GEN_402
  wire :_GEN_403
  wire :_GEN_404
  wire :_GEN_405
  wire :_GEN_406
  wire :_GEN_407
  wire :_GEN_408
  wire :_GEN_409
  wire :_GEN_410
  wire :_GEN_411
  wire :_GEN_412
  wire :_GEN_413
  wire :_GEN_414
  wire :_GEN_415
  wire :_GEN_416
  wire :_GEN_417
  wire :_GEN_418
  wire :_GEN_419
  wire :_GEN_420
  wire :_GEN_421
  wire :_GEN_422
  wire :_GEN_423
  wire :_GEN_424
  wire :_GEN_425
  wire :_GEN_426
  wire :_GEN_427
  wire :_GEN_428
  wire :_GEN_429
  wire :_GEN_430
  wire :_GEN_431
  wire :_GEN_432
  wire :_GEN_433
  wire :_GEN_434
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
  wire :_GEN_531
  wire :_GEN_532
  wire :_GEN_533
  wire :_GEN_534
  wire :_GEN_535
  wire :_GEN_536
  wire :_GEN_537
  wire :_GEN_538
  wire :_GEN_539
  wire :_GEN_540
  wire :_GEN_541
  wire :_GEN_542
  wire :_GEN_543
  wire :_GEN_544
  wire :_GEN_545, width: 8
  wire :_GEN_546, width: 8
  wire :_GEN_547, width: 8
  wire :_GEN_548, width: 8
  wire :_GEN_549, width: 8
  wire :_GEN_550, width: 8
  wire :_GEN_551, width: 8
  wire :_GEN_552, width: 8
  wire :_GEN_553, width: 8
  wire :_GEN_554, width: 8
  wire :_GEN_555, width: 8
  wire :_GEN_556, width: 8
  wire :_GEN_557, width: 8
  wire :_GEN_558, width: 8
  wire :_GEN_559, width: 8
  wire :_GEN_560, width: 8
  wire :_GEN_561, width: 8
  wire :_GEN_562, width: 8
  wire :_GEN_563, width: 8
  wire :_GEN_564, width: 8
  wire :_GEN_565, width: 8
  wire :_GEN_566, width: 8
  wire :_GEN_567, width: 8
  wire :_GEN_568, width: 8
  wire :_GEN_569, width: 8
  wire :_GEN_570, width: 8
  wire :_GEN_571, width: 8
  wire :_GEN_572, width: 8
  wire :_GEN_573, width: 8
  wire :_GEN_574, width: 8
  wire :_GEN_575, width: 8
  wire :_GEN_576, width: 8
  wire :_GEN_577
  wire :_GEN_578
  wire :_GEN_579
  wire :next_xcpt_uop_br_mask, width: 8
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

  instance :rob_debug_inst_mem_0, RobDebugInstMem0
  port :rob_head => [:rob_debug_inst_mem_0, :R0_addr]
  port :will_commit_0 => [:rob_debug_inst_mem_0, :R0_en]
  port :clock => [:rob_debug_inst_mem_0, :R0_clk]
  port :rob_tail => [:rob_debug_inst_mem_0, :W0_addr]
  port :io_enq_valids_0 => [:rob_debug_inst_mem_0, :W0_en]
  port :clock => [:rob_debug_inst_mem_0, :W0_clk]
  port :io_enq_uops_0_debug_inst => [:rob_debug_inst_mem_0, :W0_data]

  sequential clock: :clock do
    rob_state <= mux(reset, lit(0, width: 2), (_GEN_34 >> (rob_state.resize(4) * lit(2, width: 4)).resize(4))[1..0])
    rob_head <= mux(reset, lit(0, width: 5), mux(finished_committing_row, (rob_head + lit(1, width: 5)).resize(5), rob_head))
    _rob_tail_1 = mux(io_brupdate_b2_mispredict, (io_brupdate_b2_uop_rob_idx + lit(1, width: 5)).resize(5), mux(_GEN_32, (rob_tail + lit(1, width: 5)).resize(5), rob_tail))
    rob_tail <= mux(reset, lit(0, width: 5), mux(_GEN_30, (rob_tail - lit(1, width: 5)), mux((~_GEN_31), _rob_tail_1, rob_tail)))
    _rob_pnr_2 = mux(((_io_ready_T | reduce_and(rob_state)) & do_inc_row), (rob_pnr + lit(1, width: 5)).resize(5), rob_pnr)
    rob_pnr <= mux(reset, lit(0, width: 5), mux((empty & io_enq_valids_0), rob_head, _rob_pnr_2))
    _maybe_full_3 = cat(
      ((~rob_deq) & (((~((_GEN_30 | _GEN_31) | io_brupdate_b2_mispredict)) & _GEN_32) | maybe_full)),
      io_brupdate_b1_mispredict_mask
    )
    maybe_full <= mux(reset, lit(0, width: 1), reduce_or(_maybe_full_3))
    _r_xcpt_val_4 = mux(_GEN_577, mux(io_lxcpt_valid, (_GEN_578 | r_xcpt_val), (_GEN_579 | r_xcpt_val)), r_xcpt_val)
    _r_xcpt_val_5 = ((cat(flush_val, (io_brupdate_b1_mispredict_mask & next_xcpt_uop_br_mask)) == lit(0, width: 9)) & _r_xcpt_val_4)
    r_xcpt_val <= mux(reset, lit(0, width: 1), _r_xcpt_val_5)
    _rob_val_0_6 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(0, width: 5)), _GEN_545)) | _GEN_513)) & _GEN_580), ((~(reduce_or(_GEN_545) | _GEN_513)) & _GEN_580))
    rob_val_0 <= mux(reset, lit(0, width: 1), _rob_val_0_6)
    _rob_val_1_7 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(1, width: 5)), _GEN_546)) | _GEN_514)) & _GEN_581), ((~(reduce_or(_GEN_546) | _GEN_514)) & _GEN_581))
    rob_val_1 <= mux(reset, lit(0, width: 1), _rob_val_1_7)
    _rob_val_2_8 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(2, width: 5)), _GEN_547)) | _GEN_515)) & _GEN_582), ((~(reduce_or(_GEN_547) | _GEN_515)) & _GEN_582))
    rob_val_2 <= mux(reset, lit(0, width: 1), _rob_val_2_8)
    _rob_val_3_9 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(3, width: 5)), _GEN_548)) | _GEN_516)) & _GEN_583), ((~(reduce_or(_GEN_548) | _GEN_516)) & _GEN_583))
    rob_val_3 <= mux(reset, lit(0, width: 1), _rob_val_3_9)
    _rob_val_4_10 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(4, width: 5)), _GEN_549)) | _GEN_517)) & _GEN_584), ((~(reduce_or(_GEN_549) | _GEN_517)) & _GEN_584))
    rob_val_4 <= mux(reset, lit(0, width: 1), _rob_val_4_10)
    _rob_val_5_11 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(5, width: 5)), _GEN_550)) | _GEN_518)) & _GEN_585), ((~(reduce_or(_GEN_550) | _GEN_518)) & _GEN_585))
    rob_val_5 <= mux(reset, lit(0, width: 1), _rob_val_5_11)
    _rob_val_6_12 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(6, width: 5)), _GEN_551)) | _GEN_519)) & _GEN_586), ((~(reduce_or(_GEN_551) | _GEN_519)) & _GEN_586))
    rob_val_6 <= mux(reset, lit(0, width: 1), _rob_val_6_12)
    _rob_val_7_13 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(7, width: 5)), _GEN_552)) | _GEN_520)) & _GEN_587), ((~(reduce_or(_GEN_552) | _GEN_520)) & _GEN_587))
    rob_val_7 <= mux(reset, lit(0, width: 1), _rob_val_7_13)
    _rob_val_8_14 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(8, width: 5)), _GEN_553)) | _GEN_521)) & _GEN_588), ((~(reduce_or(_GEN_553) | _GEN_521)) & _GEN_588))
    rob_val_8 <= mux(reset, lit(0, width: 1), _rob_val_8_14)
    _rob_val_9_15 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(9, width: 5)), _GEN_554)) | _GEN_522)) & _GEN_589), ((~(reduce_or(_GEN_554) | _GEN_522)) & _GEN_589))
    rob_val_9 <= mux(reset, lit(0, width: 1), _rob_val_9_15)
    _rob_val_10_16 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(10, width: 5)), _GEN_555)) | _GEN_523)) & _GEN_590), ((~(reduce_or(_GEN_555) | _GEN_523)) & _GEN_590))
    rob_val_10 <= mux(reset, lit(0, width: 1), _rob_val_10_16)
    _rob_val_11_17 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(11, width: 5)), _GEN_556)) | _GEN_524)) & _GEN_591), ((~(reduce_or(_GEN_556) | _GEN_524)) & _GEN_591))
    rob_val_11 <= mux(reset, lit(0, width: 1), _rob_val_11_17)
    _rob_val_12_18 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(12, width: 5)), _GEN_557)) | _GEN_525)) & _GEN_592), ((~(reduce_or(_GEN_557) | _GEN_525)) & _GEN_592))
    rob_val_12 <= mux(reset, lit(0, width: 1), _rob_val_12_18)
    _rob_val_13_19 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(13, width: 5)), _GEN_558)) | _GEN_526)) & _GEN_593), ((~(reduce_or(_GEN_558) | _GEN_526)) & _GEN_593))
    rob_val_13 <= mux(reset, lit(0, width: 1), _rob_val_13_19)
    _rob_val_14_20 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(14, width: 5)), _GEN_559)) | _GEN_527)) & _GEN_594), ((~(reduce_or(_GEN_559) | _GEN_527)) & _GEN_594))
    rob_val_14 <= mux(reset, lit(0, width: 1), _rob_val_14_20)
    _rob_val_15_21 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(15, width: 5)), _GEN_560)) | _GEN_528)) & _GEN_595), ((~(reduce_or(_GEN_560) | _GEN_528)) & _GEN_595))
    rob_val_15 <= mux(reset, lit(0, width: 1), _rob_val_15_21)
    _rob_val_16_22 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(16, width: 5)), _GEN_561)) | _GEN_529)) & _GEN_596), ((~(reduce_or(_GEN_561) | _GEN_529)) & _GEN_596))
    rob_val_16 <= mux(reset, lit(0, width: 1), _rob_val_16_22)
    _rob_val_17_23 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(17, width: 5)), _GEN_562)) | _GEN_530)) & _GEN_597), ((~(reduce_or(_GEN_562) | _GEN_530)) & _GEN_597))
    rob_val_17 <= mux(reset, lit(0, width: 1), _rob_val_17_23)
    _rob_val_18_24 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(18, width: 5)), _GEN_563)) | _GEN_531)) & _GEN_598), ((~(reduce_or(_GEN_563) | _GEN_531)) & _GEN_598))
    rob_val_18 <= mux(reset, lit(0, width: 1), _rob_val_18_24)
    _rob_val_19_25 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(19, width: 5)), _GEN_564)) | _GEN_532)) & _GEN_599), ((~(reduce_or(_GEN_564) | _GEN_532)) & _GEN_599))
    rob_val_19 <= mux(reset, lit(0, width: 1), _rob_val_19_25)
    _rob_val_20_26 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(20, width: 5)), _GEN_565)) | _GEN_533)) & _GEN_600), ((~(reduce_or(_GEN_565) | _GEN_533)) & _GEN_600))
    rob_val_20 <= mux(reset, lit(0, width: 1), _rob_val_20_26)
    _rob_val_21_27 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(21, width: 5)), _GEN_566)) | _GEN_534)) & _GEN_601), ((~(reduce_or(_GEN_566) | _GEN_534)) & _GEN_601))
    rob_val_21 <= mux(reset, lit(0, width: 1), _rob_val_21_27)
    _rob_val_22_28 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(22, width: 5)), _GEN_567)) | _GEN_535)) & _GEN_602), ((~(reduce_or(_GEN_567) | _GEN_535)) & _GEN_602))
    rob_val_22 <= mux(reset, lit(0, width: 1), _rob_val_22_28)
    _rob_val_23_29 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(23, width: 5)), _GEN_568)) | _GEN_536)) & _GEN_603), ((~(reduce_or(_GEN_568) | _GEN_536)) & _GEN_603))
    rob_val_23 <= mux(reset, lit(0, width: 1), _rob_val_23_29)
    _rob_val_24_30 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(24, width: 5)), _GEN_569)) | _GEN_537)) & _GEN_604), ((~(reduce_or(_GEN_569) | _GEN_537)) & _GEN_604))
    rob_val_24 <= mux(reset, lit(0, width: 1), _rob_val_24_30)
    _rob_val_25_31 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(25, width: 5)), _GEN_570)) | _GEN_538)) & _GEN_605), ((~(reduce_or(_GEN_570) | _GEN_538)) & _GEN_605))
    rob_val_25 <= mux(reset, lit(0, width: 1), _rob_val_25_31)
    _rob_val_26_32 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(26, width: 5)), _GEN_571)) | _GEN_539)) & _GEN_606), ((~(reduce_or(_GEN_571) | _GEN_539)) & _GEN_606))
    rob_val_26 <= mux(reset, lit(0, width: 1), _rob_val_26_32)
    _rob_val_27_33 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(27, width: 5)), _GEN_572)) | _GEN_540)) & _GEN_607), ((~(reduce_or(_GEN_572) | _GEN_540)) & _GEN_607))
    rob_val_27 <= mux(reset, lit(0, width: 1), _rob_val_27_33)
    _rob_val_28_34 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(28, width: 5)), _GEN_573)) | _GEN_541)) & _GEN_608), ((~(reduce_or(_GEN_573) | _GEN_541)) & _GEN_608))
    rob_val_28 <= mux(reset, lit(0, width: 1), _rob_val_28_34)
    _rob_val_29_35 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(29, width: 5)), _GEN_574)) | _GEN_542)) & _GEN_609), ((~(reduce_or(_GEN_574) | _GEN_542)) & _GEN_609))
    rob_val_29 <= mux(reset, lit(0, width: 1), _rob_val_29_35)
    _rob_val_30_36 = mux(will_commit_0, ((~(reduce_or(cat((rob_head == lit(30, width: 5)), _GEN_575)) | _GEN_543)) & _GEN_610), ((~(reduce_or(_GEN_575) | _GEN_543)) & _GEN_610))
    rob_val_30 <= mux(reset, lit(0, width: 1), _rob_val_30_36)
    _rob_val_31_37 = mux(will_commit_0, ((~(reduce_or(cat(reduce_and(rob_head), _GEN_576)) | _GEN_544)) & _GEN_611), ((~(reduce_or(_GEN_576) | _GEN_544)) & _GEN_611))
    rob_val_31 <= mux(reset, lit(0, width: 1), _rob_val_31_37)
    r_partial_row <= mux(reset, lit(0, width: 1), mux(io_enq_valids_0, io_enq_partial_stall, r_partial_row))
    pnr_maybe_at_tail <= mux(reset, lit(0, width: 1), ((~rob_deq) & (do_inc_row | pnr_maybe_at_tail)))
    r_xcpt_uop_br_mask <= (next_xcpt_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    _r_xcpt_uop_rob_idx_38 = mux(io_lxcpt_valid, mux(_GEN_578, io_lxcpt_bits_uop_rob_idx, r_xcpt_uop_rob_idx), mux(_GEN_579, io_enq_uops_0_rob_idx, r_xcpt_uop_rob_idx))
    r_xcpt_uop_rob_idx <= mux(_GEN_577, _r_xcpt_uop_rob_idx_38, r_xcpt_uop_rob_idx)
    _r_xcpt_uop_exc_cause_39 = mux(io_lxcpt_valid, mux(_GEN_578, cat(lit(0, width: 59), io_lxcpt_bits_cause), r_xcpt_uop_exc_cause), mux(_GEN_579, io_enq_uops_0_exc_cause, r_xcpt_uop_exc_cause))
    r_xcpt_uop_exc_cause <= mux(_GEN_577, _r_xcpt_uop_exc_cause_39, r_xcpt_uop_exc_cause)
    _r_xcpt_badvaddr_40 = mux(io_lxcpt_valid, mux(_GEN_578, io_lxcpt_bits_badvaddr, r_xcpt_badvaddr), mux(_GEN_579, cat(io_xcpt_fetch_pc[39..6], io_enq_uops_0_pc_lob), r_xcpt_badvaddr))
    r_xcpt_badvaddr <= mux(_GEN_577, _r_xcpt_badvaddr_40, r_xcpt_badvaddr)
    _rob_fflags_0_0_41 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(0, width: 5))), io_fflags_0_bits_flags, mux(_GEN_35, lit(0, width: 5), rob_fflags_0_0))
    rob_fflags_0_0 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(0, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_0_41)
    _rob_fflags_0_1_42 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(1, width: 5))), io_fflags_0_bits_flags, mux(_GEN_36, lit(0, width: 5), rob_fflags_0_1))
    rob_fflags_0_1 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(1, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_1_42)
    _rob_fflags_0_2_43 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(2, width: 5))), io_fflags_0_bits_flags, mux(_GEN_37, lit(0, width: 5), rob_fflags_0_2))
    rob_fflags_0_2 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(2, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_2_43)
    _rob_fflags_0_3_44 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(3, width: 5))), io_fflags_0_bits_flags, mux(_GEN_38, lit(0, width: 5), rob_fflags_0_3))
    rob_fflags_0_3 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(3, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_3_44)
    _rob_fflags_0_4_45 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(4, width: 5))), io_fflags_0_bits_flags, mux(_GEN_39, lit(0, width: 5), rob_fflags_0_4))
    rob_fflags_0_4 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(4, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_4_45)
    _rob_fflags_0_5_46 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(5, width: 5))), io_fflags_0_bits_flags, mux(_GEN_40, lit(0, width: 5), rob_fflags_0_5))
    rob_fflags_0_5 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(5, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_5_46)
    _rob_fflags_0_6_47 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(6, width: 5))), io_fflags_0_bits_flags, mux(_GEN_41, lit(0, width: 5), rob_fflags_0_6))
    rob_fflags_0_6 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(6, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_6_47)
    _rob_fflags_0_7_48 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(7, width: 5))), io_fflags_0_bits_flags, mux(_GEN_42, lit(0, width: 5), rob_fflags_0_7))
    rob_fflags_0_7 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(7, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_7_48)
    _rob_fflags_0_8_49 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(8, width: 5))), io_fflags_0_bits_flags, mux(_GEN_43, lit(0, width: 5), rob_fflags_0_8))
    rob_fflags_0_8 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(8, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_8_49)
    _rob_fflags_0_9_50 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(9, width: 5))), io_fflags_0_bits_flags, mux(_GEN_44, lit(0, width: 5), rob_fflags_0_9))
    rob_fflags_0_9 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(9, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_9_50)
    _rob_fflags_0_10_51 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(10, width: 5))), io_fflags_0_bits_flags, mux(_GEN_45, lit(0, width: 5), rob_fflags_0_10))
    rob_fflags_0_10 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(10, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_10_51)
    _rob_fflags_0_11_52 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(11, width: 5))), io_fflags_0_bits_flags, mux(_GEN_46, lit(0, width: 5), rob_fflags_0_11))
    rob_fflags_0_11 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(11, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_11_52)
    _rob_fflags_0_12_53 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(12, width: 5))), io_fflags_0_bits_flags, mux(_GEN_47, lit(0, width: 5), rob_fflags_0_12))
    rob_fflags_0_12 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(12, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_12_53)
    _rob_fflags_0_13_54 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(13, width: 5))), io_fflags_0_bits_flags, mux(_GEN_48, lit(0, width: 5), rob_fflags_0_13))
    rob_fflags_0_13 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(13, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_13_54)
    _rob_fflags_0_14_55 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(14, width: 5))), io_fflags_0_bits_flags, mux(_GEN_49, lit(0, width: 5), rob_fflags_0_14))
    rob_fflags_0_14 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(14, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_14_55)
    _rob_fflags_0_15_56 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(15, width: 5))), io_fflags_0_bits_flags, mux(_GEN_50, lit(0, width: 5), rob_fflags_0_15))
    rob_fflags_0_15 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(15, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_15_56)
    _rob_fflags_0_16_57 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(16, width: 5))), io_fflags_0_bits_flags, mux(_GEN_51, lit(0, width: 5), rob_fflags_0_16))
    rob_fflags_0_16 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(16, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_16_57)
    _rob_fflags_0_17_58 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(17, width: 5))), io_fflags_0_bits_flags, mux(_GEN_52, lit(0, width: 5), rob_fflags_0_17))
    rob_fflags_0_17 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(17, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_17_58)
    _rob_fflags_0_18_59 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(18, width: 5))), io_fflags_0_bits_flags, mux(_GEN_53, lit(0, width: 5), rob_fflags_0_18))
    rob_fflags_0_18 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(18, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_18_59)
    _rob_fflags_0_19_60 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(19, width: 5))), io_fflags_0_bits_flags, mux(_GEN_54, lit(0, width: 5), rob_fflags_0_19))
    rob_fflags_0_19 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(19, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_19_60)
    _rob_fflags_0_20_61 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(20, width: 5))), io_fflags_0_bits_flags, mux(_GEN_55, lit(0, width: 5), rob_fflags_0_20))
    rob_fflags_0_20 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(20, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_20_61)
    _rob_fflags_0_21_62 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(21, width: 5))), io_fflags_0_bits_flags, mux(_GEN_56, lit(0, width: 5), rob_fflags_0_21))
    rob_fflags_0_21 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(21, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_21_62)
    _rob_fflags_0_22_63 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(22, width: 5))), io_fflags_0_bits_flags, mux(_GEN_57, lit(0, width: 5), rob_fflags_0_22))
    rob_fflags_0_22 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(22, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_22_63)
    _rob_fflags_0_23_64 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(23, width: 5))), io_fflags_0_bits_flags, mux(_GEN_58, lit(0, width: 5), rob_fflags_0_23))
    rob_fflags_0_23 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(23, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_23_64)
    _rob_fflags_0_24_65 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(24, width: 5))), io_fflags_0_bits_flags, mux(_GEN_59, lit(0, width: 5), rob_fflags_0_24))
    rob_fflags_0_24 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(24, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_24_65)
    _rob_fflags_0_25_66 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(25, width: 5))), io_fflags_0_bits_flags, mux(_GEN_60, lit(0, width: 5), rob_fflags_0_25))
    rob_fflags_0_25 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(25, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_25_66)
    _rob_fflags_0_26_67 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(26, width: 5))), io_fflags_0_bits_flags, mux(_GEN_61, lit(0, width: 5), rob_fflags_0_26))
    rob_fflags_0_26 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(26, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_26_67)
    _rob_fflags_0_27_68 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(27, width: 5))), io_fflags_0_bits_flags, mux(_GEN_62, lit(0, width: 5), rob_fflags_0_27))
    rob_fflags_0_27 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(27, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_27_68)
    _rob_fflags_0_28_69 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(28, width: 5))), io_fflags_0_bits_flags, mux(_GEN_63, lit(0, width: 5), rob_fflags_0_28))
    rob_fflags_0_28 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(28, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_28_69)
    _rob_fflags_0_29_70 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(29, width: 5))), io_fflags_0_bits_flags, mux(_GEN_64, lit(0, width: 5), rob_fflags_0_29))
    rob_fflags_0_29 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(29, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_29_70)
    _rob_fflags_0_30_71 = mux((io_fflags_0_valid & (io_fflags_0_bits_uop_rob_idx == lit(30, width: 5))), io_fflags_0_bits_flags, mux(_GEN_65, lit(0, width: 5), rob_fflags_0_30))
    rob_fflags_0_30 <= mux((io_fflags_1_valid & (io_fflags_1_bits_uop_rob_idx == lit(30, width: 5))), io_fflags_1_bits_flags, _rob_fflags_0_30_71)
    _rob_fflags_0_31_72 = mux((io_fflags_0_valid & reduce_and(io_fflags_0_bits_uop_rob_idx)), io_fflags_0_bits_flags, mux(_GEN_66, lit(0, width: 5), rob_fflags_0_31))
    rob_fflags_0_31 <= mux((io_fflags_1_valid & reduce_and(io_fflags_1_bits_uop_rob_idx)), io_fflags_1_bits_flags, _rob_fflags_0_31_72)
    rob_bsy_0 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_481) & _GEN_324), ((~_GEN_449) & _GEN_324))
    rob_bsy_1 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_482) & _GEN_327), ((~_GEN_450) & _GEN_327))
    rob_bsy_2 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_483) & _GEN_330), ((~_GEN_451) & _GEN_330))
    rob_bsy_3 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_484) & _GEN_333), ((~_GEN_452) & _GEN_333))
    rob_bsy_4 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_485) & _GEN_336), ((~_GEN_453) & _GEN_336))
    rob_bsy_5 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_486) & _GEN_339), ((~_GEN_454) & _GEN_339))
    rob_bsy_6 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_487) & _GEN_342), ((~_GEN_455) & _GEN_342))
    rob_bsy_7 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_488) & _GEN_345), ((~_GEN_456) & _GEN_345))
    rob_bsy_8 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_489) & _GEN_348), ((~_GEN_457) & _GEN_348))
    rob_bsy_9 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_490) & _GEN_351), ((~_GEN_458) & _GEN_351))
    rob_bsy_10 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_491) & _GEN_354), ((~_GEN_459) & _GEN_354))
    rob_bsy_11 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_492) & _GEN_357), ((~_GEN_460) & _GEN_357))
    rob_bsy_12 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_493) & _GEN_360), ((~_GEN_461) & _GEN_360))
    rob_bsy_13 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_494) & _GEN_363), ((~_GEN_462) & _GEN_363))
    rob_bsy_14 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_495) & _GEN_366), ((~_GEN_463) & _GEN_366))
    rob_bsy_15 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_496) & _GEN_369), ((~_GEN_464) & _GEN_369))
    rob_bsy_16 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_497) & _GEN_372), ((~_GEN_465) & _GEN_372))
    rob_bsy_17 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_498) & _GEN_375), ((~_GEN_466) & _GEN_375))
    rob_bsy_18 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_499) & _GEN_378), ((~_GEN_467) & _GEN_378))
    rob_bsy_19 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_500) & _GEN_381), ((~_GEN_468) & _GEN_381))
    rob_bsy_20 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_501) & _GEN_384), ((~_GEN_469) & _GEN_384))
    rob_bsy_21 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_502) & _GEN_387), ((~_GEN_470) & _GEN_387))
    rob_bsy_22 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_503) & _GEN_390), ((~_GEN_471) & _GEN_390))
    rob_bsy_23 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_504) & _GEN_393), ((~_GEN_472) & _GEN_393))
    rob_bsy_24 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_505) & _GEN_396), ((~_GEN_473) & _GEN_396))
    rob_bsy_25 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_506) & _GEN_399), ((~_GEN_474) & _GEN_399))
    rob_bsy_26 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_507) & _GEN_402), ((~_GEN_475) & _GEN_402))
    rob_bsy_27 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_508) & _GEN_405), ((~_GEN_476) & _GEN_405))
    rob_bsy_28 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_509) & _GEN_408), ((~_GEN_477) & _GEN_408))
    rob_bsy_29 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_510) & _GEN_411), ((~_GEN_478) & _GEN_411))
    rob_bsy_30 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_511) & _GEN_414), ((~_GEN_479) & _GEN_414))
    rob_bsy_31 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_512) & _GEN_416), ((~_GEN_480) & _GEN_416))
    rob_unsafe_0 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_481) & _GEN_417), ((~_GEN_449) & _GEN_417))
    rob_unsafe_1 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_482) & _GEN_418), ((~_GEN_450) & _GEN_418))
    rob_unsafe_2 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_483) & _GEN_419), ((~_GEN_451) & _GEN_419))
    rob_unsafe_3 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_484) & _GEN_420), ((~_GEN_452) & _GEN_420))
    rob_unsafe_4 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_485) & _GEN_421), ((~_GEN_453) & _GEN_421))
    rob_unsafe_5 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_486) & _GEN_422), ((~_GEN_454) & _GEN_422))
    rob_unsafe_6 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_487) & _GEN_423), ((~_GEN_455) & _GEN_423))
    rob_unsafe_7 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_488) & _GEN_424), ((~_GEN_456) & _GEN_424))
    rob_unsafe_8 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_489) & _GEN_425), ((~_GEN_457) & _GEN_425))
    rob_unsafe_9 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_490) & _GEN_426), ((~_GEN_458) & _GEN_426))
    rob_unsafe_10 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_491) & _GEN_427), ((~_GEN_459) & _GEN_427))
    rob_unsafe_11 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_492) & _GEN_428), ((~_GEN_460) & _GEN_428))
    rob_unsafe_12 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_493) & _GEN_429), ((~_GEN_461) & _GEN_429))
    rob_unsafe_13 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_494) & _GEN_430), ((~_GEN_462) & _GEN_430))
    rob_unsafe_14 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_495) & _GEN_431), ((~_GEN_463) & _GEN_431))
    rob_unsafe_15 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_496) & _GEN_432), ((~_GEN_464) & _GEN_432))
    rob_unsafe_16 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_497) & _GEN_433), ((~_GEN_465) & _GEN_433))
    rob_unsafe_17 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_498) & _GEN_434), ((~_GEN_466) & _GEN_434))
    rob_unsafe_18 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_499) & _GEN_435), ((~_GEN_467) & _GEN_435))
    rob_unsafe_19 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_500) & _GEN_436), ((~_GEN_468) & _GEN_436))
    rob_unsafe_20 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_501) & _GEN_437), ((~_GEN_469) & _GEN_437))
    rob_unsafe_21 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_502) & _GEN_438), ((~_GEN_470) & _GEN_438))
    rob_unsafe_22 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_503) & _GEN_439), ((~_GEN_471) & _GEN_439))
    rob_unsafe_23 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_504) & _GEN_440), ((~_GEN_472) & _GEN_440))
    rob_unsafe_24 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_505) & _GEN_441), ((~_GEN_473) & _GEN_441))
    rob_unsafe_25 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_506) & _GEN_442), ((~_GEN_474) & _GEN_442))
    rob_unsafe_26 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_507) & _GEN_443), ((~_GEN_475) & _GEN_443))
    rob_unsafe_27 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_508) & _GEN_444), ((~_GEN_476) & _GEN_444))
    rob_unsafe_28 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_509) & _GEN_445), ((~_GEN_477) & _GEN_445))
    rob_unsafe_29 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_510) & _GEN_446), ((~_GEN_478) & _GEN_446))
    rob_unsafe_30 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_511) & _GEN_447), ((~_GEN_479) & _GEN_447))
    rob_unsafe_31 <= mux(io_lsu_clr_bsy_1_valid, ((~_GEN_512) & _GEN_448), ((~_GEN_480) & _GEN_448))
    rob_uop_0_uopc <= mux(_GEN_35, io_enq_uops_0_uopc, rob_uop_0_uopc)
    rob_uop_0_is_rvc <= mux(_GEN_35, io_enq_uops_0_is_rvc, rob_uop_0_is_rvc)
    rob_uop_0_is_br <= mux(_GEN_35, io_enq_uops_0_is_br, rob_uop_0_is_br)
    rob_uop_0_is_jalr <= mux(_GEN_35, io_enq_uops_0_is_jalr, rob_uop_0_is_jalr)
    rob_uop_0_is_jal <= mux(_GEN_35, io_enq_uops_0_is_jal, rob_uop_0_is_jal)
    rob_uop_0_ftq_idx <= mux(_GEN_35, io_enq_uops_0_ftq_idx, rob_uop_0_ftq_idx)
    rob_uop_0_edge_inst <= mux(_GEN_35, io_enq_uops_0_edge_inst, rob_uop_0_edge_inst)
    rob_uop_0_pc_lob <= mux(_GEN_35, io_enq_uops_0_pc_lob, rob_uop_0_pc_lob)
    rob_uop_0_pdst <= mux(_GEN_35, io_enq_uops_0_pdst, rob_uop_0_pdst)
    rob_uop_0_stale_pdst <= mux(_GEN_35, io_enq_uops_0_stale_pdst, rob_uop_0_stale_pdst)
    rob_uop_0_is_fencei <= mux(_GEN_35, io_enq_uops_0_is_fencei, rob_uop_0_is_fencei)
    rob_uop_0_uses_ldq <= mux(_GEN_35, io_enq_uops_0_uses_ldq, rob_uop_0_uses_ldq)
    rob_uop_0_uses_stq <= mux(_GEN_35, io_enq_uops_0_uses_stq, rob_uop_0_uses_stq)
    rob_uop_0_is_sys_pc2epc <= mux(_GEN_35, io_enq_uops_0_is_sys_pc2epc, rob_uop_0_is_sys_pc2epc)
    rob_uop_0_flush_on_commit <= mux(_GEN_35, io_enq_uops_0_flush_on_commit, rob_uop_0_flush_on_commit)
    rob_uop_0_ldst <= mux(_GEN_35, io_enq_uops_0_ldst, rob_uop_0_ldst)
    rob_uop_0_ldst_val <= mux(_GEN_35, io_enq_uops_0_ldst_val, rob_uop_0_ldst_val)
    rob_uop_0_dst_rtype <= mux(_GEN_35, io_enq_uops_0_dst_rtype, rob_uop_0_dst_rtype)
    rob_uop_0_fp_val <= mux(_GEN_35, io_enq_uops_0_fp_val, rob_uop_0_fp_val)
    rob_uop_0_br_mask <= mux((reduce_or(_GEN_545) | (~rob_val_0)), mux(_GEN_35, io_enq_uops_0_br_mask, rob_uop_0_br_mask), (rob_uop_0_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_0_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(0, width: 5))), lit(3, width: 2), mux(_GEN_35, io_enq_uops_0_debug_fsrc, rob_uop_0_debug_fsrc))
    rob_uop_1_uopc <= mux(_GEN_36, io_enq_uops_0_uopc, rob_uop_1_uopc)
    rob_uop_1_is_rvc <= mux(_GEN_36, io_enq_uops_0_is_rvc, rob_uop_1_is_rvc)
    rob_uop_1_is_br <= mux(_GEN_36, io_enq_uops_0_is_br, rob_uop_1_is_br)
    rob_uop_1_is_jalr <= mux(_GEN_36, io_enq_uops_0_is_jalr, rob_uop_1_is_jalr)
    rob_uop_1_is_jal <= mux(_GEN_36, io_enq_uops_0_is_jal, rob_uop_1_is_jal)
    rob_uop_1_ftq_idx <= mux(_GEN_36, io_enq_uops_0_ftq_idx, rob_uop_1_ftq_idx)
    rob_uop_1_edge_inst <= mux(_GEN_36, io_enq_uops_0_edge_inst, rob_uop_1_edge_inst)
    rob_uop_1_pc_lob <= mux(_GEN_36, io_enq_uops_0_pc_lob, rob_uop_1_pc_lob)
    rob_uop_1_pdst <= mux(_GEN_36, io_enq_uops_0_pdst, rob_uop_1_pdst)
    rob_uop_1_stale_pdst <= mux(_GEN_36, io_enq_uops_0_stale_pdst, rob_uop_1_stale_pdst)
    rob_uop_1_is_fencei <= mux(_GEN_36, io_enq_uops_0_is_fencei, rob_uop_1_is_fencei)
    rob_uop_1_uses_ldq <= mux(_GEN_36, io_enq_uops_0_uses_ldq, rob_uop_1_uses_ldq)
    rob_uop_1_uses_stq <= mux(_GEN_36, io_enq_uops_0_uses_stq, rob_uop_1_uses_stq)
    rob_uop_1_is_sys_pc2epc <= mux(_GEN_36, io_enq_uops_0_is_sys_pc2epc, rob_uop_1_is_sys_pc2epc)
    rob_uop_1_flush_on_commit <= mux(_GEN_36, io_enq_uops_0_flush_on_commit, rob_uop_1_flush_on_commit)
    rob_uop_1_ldst <= mux(_GEN_36, io_enq_uops_0_ldst, rob_uop_1_ldst)
    rob_uop_1_ldst_val <= mux(_GEN_36, io_enq_uops_0_ldst_val, rob_uop_1_ldst_val)
    rob_uop_1_dst_rtype <= mux(_GEN_36, io_enq_uops_0_dst_rtype, rob_uop_1_dst_rtype)
    rob_uop_1_fp_val <= mux(_GEN_36, io_enq_uops_0_fp_val, rob_uop_1_fp_val)
    rob_uop_1_br_mask <= mux((reduce_or(_GEN_546) | (~rob_val_1)), mux(_GEN_36, io_enq_uops_0_br_mask, rob_uop_1_br_mask), (rob_uop_1_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_1_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(1, width: 5))), lit(3, width: 2), mux(_GEN_36, io_enq_uops_0_debug_fsrc, rob_uop_1_debug_fsrc))
    rob_uop_2_uopc <= mux(_GEN_37, io_enq_uops_0_uopc, rob_uop_2_uopc)
    rob_uop_2_is_rvc <= mux(_GEN_37, io_enq_uops_0_is_rvc, rob_uop_2_is_rvc)
    rob_uop_2_is_br <= mux(_GEN_37, io_enq_uops_0_is_br, rob_uop_2_is_br)
    rob_uop_2_is_jalr <= mux(_GEN_37, io_enq_uops_0_is_jalr, rob_uop_2_is_jalr)
    rob_uop_2_is_jal <= mux(_GEN_37, io_enq_uops_0_is_jal, rob_uop_2_is_jal)
    rob_uop_2_ftq_idx <= mux(_GEN_37, io_enq_uops_0_ftq_idx, rob_uop_2_ftq_idx)
    rob_uop_2_edge_inst <= mux(_GEN_37, io_enq_uops_0_edge_inst, rob_uop_2_edge_inst)
    rob_uop_2_pc_lob <= mux(_GEN_37, io_enq_uops_0_pc_lob, rob_uop_2_pc_lob)
    rob_uop_2_pdst <= mux(_GEN_37, io_enq_uops_0_pdst, rob_uop_2_pdst)
    rob_uop_2_stale_pdst <= mux(_GEN_37, io_enq_uops_0_stale_pdst, rob_uop_2_stale_pdst)
    rob_uop_2_is_fencei <= mux(_GEN_37, io_enq_uops_0_is_fencei, rob_uop_2_is_fencei)
    rob_uop_2_uses_ldq <= mux(_GEN_37, io_enq_uops_0_uses_ldq, rob_uop_2_uses_ldq)
    rob_uop_2_uses_stq <= mux(_GEN_37, io_enq_uops_0_uses_stq, rob_uop_2_uses_stq)
    rob_uop_2_is_sys_pc2epc <= mux(_GEN_37, io_enq_uops_0_is_sys_pc2epc, rob_uop_2_is_sys_pc2epc)
    rob_uop_2_flush_on_commit <= mux(_GEN_37, io_enq_uops_0_flush_on_commit, rob_uop_2_flush_on_commit)
    rob_uop_2_ldst <= mux(_GEN_37, io_enq_uops_0_ldst, rob_uop_2_ldst)
    rob_uop_2_ldst_val <= mux(_GEN_37, io_enq_uops_0_ldst_val, rob_uop_2_ldst_val)
    rob_uop_2_dst_rtype <= mux(_GEN_37, io_enq_uops_0_dst_rtype, rob_uop_2_dst_rtype)
    rob_uop_2_fp_val <= mux(_GEN_37, io_enq_uops_0_fp_val, rob_uop_2_fp_val)
    rob_uop_2_br_mask <= mux((reduce_or(_GEN_547) | (~rob_val_2)), mux(_GEN_37, io_enq_uops_0_br_mask, rob_uop_2_br_mask), (rob_uop_2_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_2_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(2, width: 5))), lit(3, width: 2), mux(_GEN_37, io_enq_uops_0_debug_fsrc, rob_uop_2_debug_fsrc))
    rob_uop_3_uopc <= mux(_GEN_38, io_enq_uops_0_uopc, rob_uop_3_uopc)
    rob_uop_3_is_rvc <= mux(_GEN_38, io_enq_uops_0_is_rvc, rob_uop_3_is_rvc)
    rob_uop_3_is_br <= mux(_GEN_38, io_enq_uops_0_is_br, rob_uop_3_is_br)
    rob_uop_3_is_jalr <= mux(_GEN_38, io_enq_uops_0_is_jalr, rob_uop_3_is_jalr)
    rob_uop_3_is_jal <= mux(_GEN_38, io_enq_uops_0_is_jal, rob_uop_3_is_jal)
    rob_uop_3_ftq_idx <= mux(_GEN_38, io_enq_uops_0_ftq_idx, rob_uop_3_ftq_idx)
    rob_uop_3_edge_inst <= mux(_GEN_38, io_enq_uops_0_edge_inst, rob_uop_3_edge_inst)
    rob_uop_3_pc_lob <= mux(_GEN_38, io_enq_uops_0_pc_lob, rob_uop_3_pc_lob)
    rob_uop_3_pdst <= mux(_GEN_38, io_enq_uops_0_pdst, rob_uop_3_pdst)
    rob_uop_3_stale_pdst <= mux(_GEN_38, io_enq_uops_0_stale_pdst, rob_uop_3_stale_pdst)
    rob_uop_3_is_fencei <= mux(_GEN_38, io_enq_uops_0_is_fencei, rob_uop_3_is_fencei)
    rob_uop_3_uses_ldq <= mux(_GEN_38, io_enq_uops_0_uses_ldq, rob_uop_3_uses_ldq)
    rob_uop_3_uses_stq <= mux(_GEN_38, io_enq_uops_0_uses_stq, rob_uop_3_uses_stq)
    rob_uop_3_is_sys_pc2epc <= mux(_GEN_38, io_enq_uops_0_is_sys_pc2epc, rob_uop_3_is_sys_pc2epc)
    rob_uop_3_flush_on_commit <= mux(_GEN_38, io_enq_uops_0_flush_on_commit, rob_uop_3_flush_on_commit)
    rob_uop_3_ldst <= mux(_GEN_38, io_enq_uops_0_ldst, rob_uop_3_ldst)
    rob_uop_3_ldst_val <= mux(_GEN_38, io_enq_uops_0_ldst_val, rob_uop_3_ldst_val)
    rob_uop_3_dst_rtype <= mux(_GEN_38, io_enq_uops_0_dst_rtype, rob_uop_3_dst_rtype)
    rob_uop_3_fp_val <= mux(_GEN_38, io_enq_uops_0_fp_val, rob_uop_3_fp_val)
    rob_uop_3_br_mask <= mux((reduce_or(_GEN_548) | (~rob_val_3)), mux(_GEN_38, io_enq_uops_0_br_mask, rob_uop_3_br_mask), (rob_uop_3_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_3_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(3, width: 5))), lit(3, width: 2), mux(_GEN_38, io_enq_uops_0_debug_fsrc, rob_uop_3_debug_fsrc))
    rob_uop_4_uopc <= mux(_GEN_39, io_enq_uops_0_uopc, rob_uop_4_uopc)
    rob_uop_4_is_rvc <= mux(_GEN_39, io_enq_uops_0_is_rvc, rob_uop_4_is_rvc)
    rob_uop_4_is_br <= mux(_GEN_39, io_enq_uops_0_is_br, rob_uop_4_is_br)
    rob_uop_4_is_jalr <= mux(_GEN_39, io_enq_uops_0_is_jalr, rob_uop_4_is_jalr)
    rob_uop_4_is_jal <= mux(_GEN_39, io_enq_uops_0_is_jal, rob_uop_4_is_jal)
    rob_uop_4_ftq_idx <= mux(_GEN_39, io_enq_uops_0_ftq_idx, rob_uop_4_ftq_idx)
    rob_uop_4_edge_inst <= mux(_GEN_39, io_enq_uops_0_edge_inst, rob_uop_4_edge_inst)
    rob_uop_4_pc_lob <= mux(_GEN_39, io_enq_uops_0_pc_lob, rob_uop_4_pc_lob)
    rob_uop_4_pdst <= mux(_GEN_39, io_enq_uops_0_pdst, rob_uop_4_pdst)
    rob_uop_4_stale_pdst <= mux(_GEN_39, io_enq_uops_0_stale_pdst, rob_uop_4_stale_pdst)
    rob_uop_4_is_fencei <= mux(_GEN_39, io_enq_uops_0_is_fencei, rob_uop_4_is_fencei)
    rob_uop_4_uses_ldq <= mux(_GEN_39, io_enq_uops_0_uses_ldq, rob_uop_4_uses_ldq)
    rob_uop_4_uses_stq <= mux(_GEN_39, io_enq_uops_0_uses_stq, rob_uop_4_uses_stq)
    rob_uop_4_is_sys_pc2epc <= mux(_GEN_39, io_enq_uops_0_is_sys_pc2epc, rob_uop_4_is_sys_pc2epc)
    rob_uop_4_flush_on_commit <= mux(_GEN_39, io_enq_uops_0_flush_on_commit, rob_uop_4_flush_on_commit)
    rob_uop_4_ldst <= mux(_GEN_39, io_enq_uops_0_ldst, rob_uop_4_ldst)
    rob_uop_4_ldst_val <= mux(_GEN_39, io_enq_uops_0_ldst_val, rob_uop_4_ldst_val)
    rob_uop_4_dst_rtype <= mux(_GEN_39, io_enq_uops_0_dst_rtype, rob_uop_4_dst_rtype)
    rob_uop_4_fp_val <= mux(_GEN_39, io_enq_uops_0_fp_val, rob_uop_4_fp_val)
    rob_uop_4_br_mask <= mux((reduce_or(_GEN_549) | (~rob_val_4)), mux(_GEN_39, io_enq_uops_0_br_mask, rob_uop_4_br_mask), (rob_uop_4_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_4_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(4, width: 5))), lit(3, width: 2), mux(_GEN_39, io_enq_uops_0_debug_fsrc, rob_uop_4_debug_fsrc))
    rob_uop_5_uopc <= mux(_GEN_40, io_enq_uops_0_uopc, rob_uop_5_uopc)
    rob_uop_5_is_rvc <= mux(_GEN_40, io_enq_uops_0_is_rvc, rob_uop_5_is_rvc)
    rob_uop_5_is_br <= mux(_GEN_40, io_enq_uops_0_is_br, rob_uop_5_is_br)
    rob_uop_5_is_jalr <= mux(_GEN_40, io_enq_uops_0_is_jalr, rob_uop_5_is_jalr)
    rob_uop_5_is_jal <= mux(_GEN_40, io_enq_uops_0_is_jal, rob_uop_5_is_jal)
    rob_uop_5_ftq_idx <= mux(_GEN_40, io_enq_uops_0_ftq_idx, rob_uop_5_ftq_idx)
    rob_uop_5_edge_inst <= mux(_GEN_40, io_enq_uops_0_edge_inst, rob_uop_5_edge_inst)
    rob_uop_5_pc_lob <= mux(_GEN_40, io_enq_uops_0_pc_lob, rob_uop_5_pc_lob)
    rob_uop_5_pdst <= mux(_GEN_40, io_enq_uops_0_pdst, rob_uop_5_pdst)
    rob_uop_5_stale_pdst <= mux(_GEN_40, io_enq_uops_0_stale_pdst, rob_uop_5_stale_pdst)
    rob_uop_5_is_fencei <= mux(_GEN_40, io_enq_uops_0_is_fencei, rob_uop_5_is_fencei)
    rob_uop_5_uses_ldq <= mux(_GEN_40, io_enq_uops_0_uses_ldq, rob_uop_5_uses_ldq)
    rob_uop_5_uses_stq <= mux(_GEN_40, io_enq_uops_0_uses_stq, rob_uop_5_uses_stq)
    rob_uop_5_is_sys_pc2epc <= mux(_GEN_40, io_enq_uops_0_is_sys_pc2epc, rob_uop_5_is_sys_pc2epc)
    rob_uop_5_flush_on_commit <= mux(_GEN_40, io_enq_uops_0_flush_on_commit, rob_uop_5_flush_on_commit)
    rob_uop_5_ldst <= mux(_GEN_40, io_enq_uops_0_ldst, rob_uop_5_ldst)
    rob_uop_5_ldst_val <= mux(_GEN_40, io_enq_uops_0_ldst_val, rob_uop_5_ldst_val)
    rob_uop_5_dst_rtype <= mux(_GEN_40, io_enq_uops_0_dst_rtype, rob_uop_5_dst_rtype)
    rob_uop_5_fp_val <= mux(_GEN_40, io_enq_uops_0_fp_val, rob_uop_5_fp_val)
    rob_uop_5_br_mask <= mux((reduce_or(_GEN_550) | (~rob_val_5)), mux(_GEN_40, io_enq_uops_0_br_mask, rob_uop_5_br_mask), (rob_uop_5_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_5_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(5, width: 5))), lit(3, width: 2), mux(_GEN_40, io_enq_uops_0_debug_fsrc, rob_uop_5_debug_fsrc))
    rob_uop_6_uopc <= mux(_GEN_41, io_enq_uops_0_uopc, rob_uop_6_uopc)
    rob_uop_6_is_rvc <= mux(_GEN_41, io_enq_uops_0_is_rvc, rob_uop_6_is_rvc)
    rob_uop_6_is_br <= mux(_GEN_41, io_enq_uops_0_is_br, rob_uop_6_is_br)
    rob_uop_6_is_jalr <= mux(_GEN_41, io_enq_uops_0_is_jalr, rob_uop_6_is_jalr)
    rob_uop_6_is_jal <= mux(_GEN_41, io_enq_uops_0_is_jal, rob_uop_6_is_jal)
    rob_uop_6_ftq_idx <= mux(_GEN_41, io_enq_uops_0_ftq_idx, rob_uop_6_ftq_idx)
    rob_uop_6_edge_inst <= mux(_GEN_41, io_enq_uops_0_edge_inst, rob_uop_6_edge_inst)
    rob_uop_6_pc_lob <= mux(_GEN_41, io_enq_uops_0_pc_lob, rob_uop_6_pc_lob)
    rob_uop_6_pdst <= mux(_GEN_41, io_enq_uops_0_pdst, rob_uop_6_pdst)
    rob_uop_6_stale_pdst <= mux(_GEN_41, io_enq_uops_0_stale_pdst, rob_uop_6_stale_pdst)
    rob_uop_6_is_fencei <= mux(_GEN_41, io_enq_uops_0_is_fencei, rob_uop_6_is_fencei)
    rob_uop_6_uses_ldq <= mux(_GEN_41, io_enq_uops_0_uses_ldq, rob_uop_6_uses_ldq)
    rob_uop_6_uses_stq <= mux(_GEN_41, io_enq_uops_0_uses_stq, rob_uop_6_uses_stq)
    rob_uop_6_is_sys_pc2epc <= mux(_GEN_41, io_enq_uops_0_is_sys_pc2epc, rob_uop_6_is_sys_pc2epc)
    rob_uop_6_flush_on_commit <= mux(_GEN_41, io_enq_uops_0_flush_on_commit, rob_uop_6_flush_on_commit)
    rob_uop_6_ldst <= mux(_GEN_41, io_enq_uops_0_ldst, rob_uop_6_ldst)
    rob_uop_6_ldst_val <= mux(_GEN_41, io_enq_uops_0_ldst_val, rob_uop_6_ldst_val)
    rob_uop_6_dst_rtype <= mux(_GEN_41, io_enq_uops_0_dst_rtype, rob_uop_6_dst_rtype)
    rob_uop_6_fp_val <= mux(_GEN_41, io_enq_uops_0_fp_val, rob_uop_6_fp_val)
    rob_uop_6_br_mask <= mux((reduce_or(_GEN_551) | (~rob_val_6)), mux(_GEN_41, io_enq_uops_0_br_mask, rob_uop_6_br_mask), (rob_uop_6_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_6_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(6, width: 5))), lit(3, width: 2), mux(_GEN_41, io_enq_uops_0_debug_fsrc, rob_uop_6_debug_fsrc))
    rob_uop_7_uopc <= mux(_GEN_42, io_enq_uops_0_uopc, rob_uop_7_uopc)
    rob_uop_7_is_rvc <= mux(_GEN_42, io_enq_uops_0_is_rvc, rob_uop_7_is_rvc)
    rob_uop_7_is_br <= mux(_GEN_42, io_enq_uops_0_is_br, rob_uop_7_is_br)
    rob_uop_7_is_jalr <= mux(_GEN_42, io_enq_uops_0_is_jalr, rob_uop_7_is_jalr)
    rob_uop_7_is_jal <= mux(_GEN_42, io_enq_uops_0_is_jal, rob_uop_7_is_jal)
    rob_uop_7_ftq_idx <= mux(_GEN_42, io_enq_uops_0_ftq_idx, rob_uop_7_ftq_idx)
    rob_uop_7_edge_inst <= mux(_GEN_42, io_enq_uops_0_edge_inst, rob_uop_7_edge_inst)
    rob_uop_7_pc_lob <= mux(_GEN_42, io_enq_uops_0_pc_lob, rob_uop_7_pc_lob)
    rob_uop_7_pdst <= mux(_GEN_42, io_enq_uops_0_pdst, rob_uop_7_pdst)
    rob_uop_7_stale_pdst <= mux(_GEN_42, io_enq_uops_0_stale_pdst, rob_uop_7_stale_pdst)
    rob_uop_7_is_fencei <= mux(_GEN_42, io_enq_uops_0_is_fencei, rob_uop_7_is_fencei)
    rob_uop_7_uses_ldq <= mux(_GEN_42, io_enq_uops_0_uses_ldq, rob_uop_7_uses_ldq)
    rob_uop_7_uses_stq <= mux(_GEN_42, io_enq_uops_0_uses_stq, rob_uop_7_uses_stq)
    rob_uop_7_is_sys_pc2epc <= mux(_GEN_42, io_enq_uops_0_is_sys_pc2epc, rob_uop_7_is_sys_pc2epc)
    rob_uop_7_flush_on_commit <= mux(_GEN_42, io_enq_uops_0_flush_on_commit, rob_uop_7_flush_on_commit)
    rob_uop_7_ldst <= mux(_GEN_42, io_enq_uops_0_ldst, rob_uop_7_ldst)
    rob_uop_7_ldst_val <= mux(_GEN_42, io_enq_uops_0_ldst_val, rob_uop_7_ldst_val)
    rob_uop_7_dst_rtype <= mux(_GEN_42, io_enq_uops_0_dst_rtype, rob_uop_7_dst_rtype)
    rob_uop_7_fp_val <= mux(_GEN_42, io_enq_uops_0_fp_val, rob_uop_7_fp_val)
    rob_uop_7_br_mask <= mux((reduce_or(_GEN_552) | (~rob_val_7)), mux(_GEN_42, io_enq_uops_0_br_mask, rob_uop_7_br_mask), (rob_uop_7_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_7_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(7, width: 5))), lit(3, width: 2), mux(_GEN_42, io_enq_uops_0_debug_fsrc, rob_uop_7_debug_fsrc))
    rob_uop_8_uopc <= mux(_GEN_43, io_enq_uops_0_uopc, rob_uop_8_uopc)
    rob_uop_8_is_rvc <= mux(_GEN_43, io_enq_uops_0_is_rvc, rob_uop_8_is_rvc)
    rob_uop_8_is_br <= mux(_GEN_43, io_enq_uops_0_is_br, rob_uop_8_is_br)
    rob_uop_8_is_jalr <= mux(_GEN_43, io_enq_uops_0_is_jalr, rob_uop_8_is_jalr)
    rob_uop_8_is_jal <= mux(_GEN_43, io_enq_uops_0_is_jal, rob_uop_8_is_jal)
    rob_uop_8_ftq_idx <= mux(_GEN_43, io_enq_uops_0_ftq_idx, rob_uop_8_ftq_idx)
    rob_uop_8_edge_inst <= mux(_GEN_43, io_enq_uops_0_edge_inst, rob_uop_8_edge_inst)
    rob_uop_8_pc_lob <= mux(_GEN_43, io_enq_uops_0_pc_lob, rob_uop_8_pc_lob)
    rob_uop_8_pdst <= mux(_GEN_43, io_enq_uops_0_pdst, rob_uop_8_pdst)
    rob_uop_8_stale_pdst <= mux(_GEN_43, io_enq_uops_0_stale_pdst, rob_uop_8_stale_pdst)
    rob_uop_8_is_fencei <= mux(_GEN_43, io_enq_uops_0_is_fencei, rob_uop_8_is_fencei)
    rob_uop_8_uses_ldq <= mux(_GEN_43, io_enq_uops_0_uses_ldq, rob_uop_8_uses_ldq)
    rob_uop_8_uses_stq <= mux(_GEN_43, io_enq_uops_0_uses_stq, rob_uop_8_uses_stq)
    rob_uop_8_is_sys_pc2epc <= mux(_GEN_43, io_enq_uops_0_is_sys_pc2epc, rob_uop_8_is_sys_pc2epc)
    rob_uop_8_flush_on_commit <= mux(_GEN_43, io_enq_uops_0_flush_on_commit, rob_uop_8_flush_on_commit)
    rob_uop_8_ldst <= mux(_GEN_43, io_enq_uops_0_ldst, rob_uop_8_ldst)
    rob_uop_8_ldst_val <= mux(_GEN_43, io_enq_uops_0_ldst_val, rob_uop_8_ldst_val)
    rob_uop_8_dst_rtype <= mux(_GEN_43, io_enq_uops_0_dst_rtype, rob_uop_8_dst_rtype)
    rob_uop_8_fp_val <= mux(_GEN_43, io_enq_uops_0_fp_val, rob_uop_8_fp_val)
    rob_uop_8_br_mask <= mux((reduce_or(_GEN_553) | (~rob_val_8)), mux(_GEN_43, io_enq_uops_0_br_mask, rob_uop_8_br_mask), (rob_uop_8_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_8_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(8, width: 5))), lit(3, width: 2), mux(_GEN_43, io_enq_uops_0_debug_fsrc, rob_uop_8_debug_fsrc))
    rob_uop_9_uopc <= mux(_GEN_44, io_enq_uops_0_uopc, rob_uop_9_uopc)
    rob_uop_9_is_rvc <= mux(_GEN_44, io_enq_uops_0_is_rvc, rob_uop_9_is_rvc)
    rob_uop_9_is_br <= mux(_GEN_44, io_enq_uops_0_is_br, rob_uop_9_is_br)
    rob_uop_9_is_jalr <= mux(_GEN_44, io_enq_uops_0_is_jalr, rob_uop_9_is_jalr)
    rob_uop_9_is_jal <= mux(_GEN_44, io_enq_uops_0_is_jal, rob_uop_9_is_jal)
    rob_uop_9_ftq_idx <= mux(_GEN_44, io_enq_uops_0_ftq_idx, rob_uop_9_ftq_idx)
    rob_uop_9_edge_inst <= mux(_GEN_44, io_enq_uops_0_edge_inst, rob_uop_9_edge_inst)
    rob_uop_9_pc_lob <= mux(_GEN_44, io_enq_uops_0_pc_lob, rob_uop_9_pc_lob)
    rob_uop_9_pdst <= mux(_GEN_44, io_enq_uops_0_pdst, rob_uop_9_pdst)
    rob_uop_9_stale_pdst <= mux(_GEN_44, io_enq_uops_0_stale_pdst, rob_uop_9_stale_pdst)
    rob_uop_9_is_fencei <= mux(_GEN_44, io_enq_uops_0_is_fencei, rob_uop_9_is_fencei)
    rob_uop_9_uses_ldq <= mux(_GEN_44, io_enq_uops_0_uses_ldq, rob_uop_9_uses_ldq)
    rob_uop_9_uses_stq <= mux(_GEN_44, io_enq_uops_0_uses_stq, rob_uop_9_uses_stq)
    rob_uop_9_is_sys_pc2epc <= mux(_GEN_44, io_enq_uops_0_is_sys_pc2epc, rob_uop_9_is_sys_pc2epc)
    rob_uop_9_flush_on_commit <= mux(_GEN_44, io_enq_uops_0_flush_on_commit, rob_uop_9_flush_on_commit)
    rob_uop_9_ldst <= mux(_GEN_44, io_enq_uops_0_ldst, rob_uop_9_ldst)
    rob_uop_9_ldst_val <= mux(_GEN_44, io_enq_uops_0_ldst_val, rob_uop_9_ldst_val)
    rob_uop_9_dst_rtype <= mux(_GEN_44, io_enq_uops_0_dst_rtype, rob_uop_9_dst_rtype)
    rob_uop_9_fp_val <= mux(_GEN_44, io_enq_uops_0_fp_val, rob_uop_9_fp_val)
    rob_uop_9_br_mask <= mux((reduce_or(_GEN_554) | (~rob_val_9)), mux(_GEN_44, io_enq_uops_0_br_mask, rob_uop_9_br_mask), (rob_uop_9_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_9_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(9, width: 5))), lit(3, width: 2), mux(_GEN_44, io_enq_uops_0_debug_fsrc, rob_uop_9_debug_fsrc))
    rob_uop_10_uopc <= mux(_GEN_45, io_enq_uops_0_uopc, rob_uop_10_uopc)
    rob_uop_10_is_rvc <= mux(_GEN_45, io_enq_uops_0_is_rvc, rob_uop_10_is_rvc)
    rob_uop_10_is_br <= mux(_GEN_45, io_enq_uops_0_is_br, rob_uop_10_is_br)
    rob_uop_10_is_jalr <= mux(_GEN_45, io_enq_uops_0_is_jalr, rob_uop_10_is_jalr)
    rob_uop_10_is_jal <= mux(_GEN_45, io_enq_uops_0_is_jal, rob_uop_10_is_jal)
    rob_uop_10_ftq_idx <= mux(_GEN_45, io_enq_uops_0_ftq_idx, rob_uop_10_ftq_idx)
    rob_uop_10_edge_inst <= mux(_GEN_45, io_enq_uops_0_edge_inst, rob_uop_10_edge_inst)
    rob_uop_10_pc_lob <= mux(_GEN_45, io_enq_uops_0_pc_lob, rob_uop_10_pc_lob)
    rob_uop_10_pdst <= mux(_GEN_45, io_enq_uops_0_pdst, rob_uop_10_pdst)
    rob_uop_10_stale_pdst <= mux(_GEN_45, io_enq_uops_0_stale_pdst, rob_uop_10_stale_pdst)
    rob_uop_10_is_fencei <= mux(_GEN_45, io_enq_uops_0_is_fencei, rob_uop_10_is_fencei)
    rob_uop_10_uses_ldq <= mux(_GEN_45, io_enq_uops_0_uses_ldq, rob_uop_10_uses_ldq)
    rob_uop_10_uses_stq <= mux(_GEN_45, io_enq_uops_0_uses_stq, rob_uop_10_uses_stq)
    rob_uop_10_is_sys_pc2epc <= mux(_GEN_45, io_enq_uops_0_is_sys_pc2epc, rob_uop_10_is_sys_pc2epc)
    rob_uop_10_flush_on_commit <= mux(_GEN_45, io_enq_uops_0_flush_on_commit, rob_uop_10_flush_on_commit)
    rob_uop_10_ldst <= mux(_GEN_45, io_enq_uops_0_ldst, rob_uop_10_ldst)
    rob_uop_10_ldst_val <= mux(_GEN_45, io_enq_uops_0_ldst_val, rob_uop_10_ldst_val)
    rob_uop_10_dst_rtype <= mux(_GEN_45, io_enq_uops_0_dst_rtype, rob_uop_10_dst_rtype)
    rob_uop_10_fp_val <= mux(_GEN_45, io_enq_uops_0_fp_val, rob_uop_10_fp_val)
    rob_uop_10_br_mask <= mux((reduce_or(_GEN_555) | (~rob_val_10)), mux(_GEN_45, io_enq_uops_0_br_mask, rob_uop_10_br_mask), (rob_uop_10_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_10_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(10, width: 5))), lit(3, width: 2), mux(_GEN_45, io_enq_uops_0_debug_fsrc, rob_uop_10_debug_fsrc))
    rob_uop_11_uopc <= mux(_GEN_46, io_enq_uops_0_uopc, rob_uop_11_uopc)
    rob_uop_11_is_rvc <= mux(_GEN_46, io_enq_uops_0_is_rvc, rob_uop_11_is_rvc)
    rob_uop_11_is_br <= mux(_GEN_46, io_enq_uops_0_is_br, rob_uop_11_is_br)
    rob_uop_11_is_jalr <= mux(_GEN_46, io_enq_uops_0_is_jalr, rob_uop_11_is_jalr)
    rob_uop_11_is_jal <= mux(_GEN_46, io_enq_uops_0_is_jal, rob_uop_11_is_jal)
    rob_uop_11_ftq_idx <= mux(_GEN_46, io_enq_uops_0_ftq_idx, rob_uop_11_ftq_idx)
    rob_uop_11_edge_inst <= mux(_GEN_46, io_enq_uops_0_edge_inst, rob_uop_11_edge_inst)
    rob_uop_11_pc_lob <= mux(_GEN_46, io_enq_uops_0_pc_lob, rob_uop_11_pc_lob)
    rob_uop_11_pdst <= mux(_GEN_46, io_enq_uops_0_pdst, rob_uop_11_pdst)
    rob_uop_11_stale_pdst <= mux(_GEN_46, io_enq_uops_0_stale_pdst, rob_uop_11_stale_pdst)
    rob_uop_11_is_fencei <= mux(_GEN_46, io_enq_uops_0_is_fencei, rob_uop_11_is_fencei)
    rob_uop_11_uses_ldq <= mux(_GEN_46, io_enq_uops_0_uses_ldq, rob_uop_11_uses_ldq)
    rob_uop_11_uses_stq <= mux(_GEN_46, io_enq_uops_0_uses_stq, rob_uop_11_uses_stq)
    rob_uop_11_is_sys_pc2epc <= mux(_GEN_46, io_enq_uops_0_is_sys_pc2epc, rob_uop_11_is_sys_pc2epc)
    rob_uop_11_flush_on_commit <= mux(_GEN_46, io_enq_uops_0_flush_on_commit, rob_uop_11_flush_on_commit)
    rob_uop_11_ldst <= mux(_GEN_46, io_enq_uops_0_ldst, rob_uop_11_ldst)
    rob_uop_11_ldst_val <= mux(_GEN_46, io_enq_uops_0_ldst_val, rob_uop_11_ldst_val)
    rob_uop_11_dst_rtype <= mux(_GEN_46, io_enq_uops_0_dst_rtype, rob_uop_11_dst_rtype)
    rob_uop_11_fp_val <= mux(_GEN_46, io_enq_uops_0_fp_val, rob_uop_11_fp_val)
    rob_uop_11_br_mask <= mux((reduce_or(_GEN_556) | (~rob_val_11)), mux(_GEN_46, io_enq_uops_0_br_mask, rob_uop_11_br_mask), (rob_uop_11_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_11_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(11, width: 5))), lit(3, width: 2), mux(_GEN_46, io_enq_uops_0_debug_fsrc, rob_uop_11_debug_fsrc))
    rob_uop_12_uopc <= mux(_GEN_47, io_enq_uops_0_uopc, rob_uop_12_uopc)
    rob_uop_12_is_rvc <= mux(_GEN_47, io_enq_uops_0_is_rvc, rob_uop_12_is_rvc)
    rob_uop_12_is_br <= mux(_GEN_47, io_enq_uops_0_is_br, rob_uop_12_is_br)
    rob_uop_12_is_jalr <= mux(_GEN_47, io_enq_uops_0_is_jalr, rob_uop_12_is_jalr)
    rob_uop_12_is_jal <= mux(_GEN_47, io_enq_uops_0_is_jal, rob_uop_12_is_jal)
    rob_uop_12_ftq_idx <= mux(_GEN_47, io_enq_uops_0_ftq_idx, rob_uop_12_ftq_idx)
    rob_uop_12_edge_inst <= mux(_GEN_47, io_enq_uops_0_edge_inst, rob_uop_12_edge_inst)
    rob_uop_12_pc_lob <= mux(_GEN_47, io_enq_uops_0_pc_lob, rob_uop_12_pc_lob)
    rob_uop_12_pdst <= mux(_GEN_47, io_enq_uops_0_pdst, rob_uop_12_pdst)
    rob_uop_12_stale_pdst <= mux(_GEN_47, io_enq_uops_0_stale_pdst, rob_uop_12_stale_pdst)
    rob_uop_12_is_fencei <= mux(_GEN_47, io_enq_uops_0_is_fencei, rob_uop_12_is_fencei)
    rob_uop_12_uses_ldq <= mux(_GEN_47, io_enq_uops_0_uses_ldq, rob_uop_12_uses_ldq)
    rob_uop_12_uses_stq <= mux(_GEN_47, io_enq_uops_0_uses_stq, rob_uop_12_uses_stq)
    rob_uop_12_is_sys_pc2epc <= mux(_GEN_47, io_enq_uops_0_is_sys_pc2epc, rob_uop_12_is_sys_pc2epc)
    rob_uop_12_flush_on_commit <= mux(_GEN_47, io_enq_uops_0_flush_on_commit, rob_uop_12_flush_on_commit)
    rob_uop_12_ldst <= mux(_GEN_47, io_enq_uops_0_ldst, rob_uop_12_ldst)
    rob_uop_12_ldst_val <= mux(_GEN_47, io_enq_uops_0_ldst_val, rob_uop_12_ldst_val)
    rob_uop_12_dst_rtype <= mux(_GEN_47, io_enq_uops_0_dst_rtype, rob_uop_12_dst_rtype)
    rob_uop_12_fp_val <= mux(_GEN_47, io_enq_uops_0_fp_val, rob_uop_12_fp_val)
    rob_uop_12_br_mask <= mux((reduce_or(_GEN_557) | (~rob_val_12)), mux(_GEN_47, io_enq_uops_0_br_mask, rob_uop_12_br_mask), (rob_uop_12_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_12_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(12, width: 5))), lit(3, width: 2), mux(_GEN_47, io_enq_uops_0_debug_fsrc, rob_uop_12_debug_fsrc))
    rob_uop_13_uopc <= mux(_GEN_48, io_enq_uops_0_uopc, rob_uop_13_uopc)
    rob_uop_13_is_rvc <= mux(_GEN_48, io_enq_uops_0_is_rvc, rob_uop_13_is_rvc)
    rob_uop_13_is_br <= mux(_GEN_48, io_enq_uops_0_is_br, rob_uop_13_is_br)
    rob_uop_13_is_jalr <= mux(_GEN_48, io_enq_uops_0_is_jalr, rob_uop_13_is_jalr)
    rob_uop_13_is_jal <= mux(_GEN_48, io_enq_uops_0_is_jal, rob_uop_13_is_jal)
    rob_uop_13_ftq_idx <= mux(_GEN_48, io_enq_uops_0_ftq_idx, rob_uop_13_ftq_idx)
    rob_uop_13_edge_inst <= mux(_GEN_48, io_enq_uops_0_edge_inst, rob_uop_13_edge_inst)
    rob_uop_13_pc_lob <= mux(_GEN_48, io_enq_uops_0_pc_lob, rob_uop_13_pc_lob)
    rob_uop_13_pdst <= mux(_GEN_48, io_enq_uops_0_pdst, rob_uop_13_pdst)
    rob_uop_13_stale_pdst <= mux(_GEN_48, io_enq_uops_0_stale_pdst, rob_uop_13_stale_pdst)
    rob_uop_13_is_fencei <= mux(_GEN_48, io_enq_uops_0_is_fencei, rob_uop_13_is_fencei)
    rob_uop_13_uses_ldq <= mux(_GEN_48, io_enq_uops_0_uses_ldq, rob_uop_13_uses_ldq)
    rob_uop_13_uses_stq <= mux(_GEN_48, io_enq_uops_0_uses_stq, rob_uop_13_uses_stq)
    rob_uop_13_is_sys_pc2epc <= mux(_GEN_48, io_enq_uops_0_is_sys_pc2epc, rob_uop_13_is_sys_pc2epc)
    rob_uop_13_flush_on_commit <= mux(_GEN_48, io_enq_uops_0_flush_on_commit, rob_uop_13_flush_on_commit)
    rob_uop_13_ldst <= mux(_GEN_48, io_enq_uops_0_ldst, rob_uop_13_ldst)
    rob_uop_13_ldst_val <= mux(_GEN_48, io_enq_uops_0_ldst_val, rob_uop_13_ldst_val)
    rob_uop_13_dst_rtype <= mux(_GEN_48, io_enq_uops_0_dst_rtype, rob_uop_13_dst_rtype)
    rob_uop_13_fp_val <= mux(_GEN_48, io_enq_uops_0_fp_val, rob_uop_13_fp_val)
    rob_uop_13_br_mask <= mux((reduce_or(_GEN_558) | (~rob_val_13)), mux(_GEN_48, io_enq_uops_0_br_mask, rob_uop_13_br_mask), (rob_uop_13_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_13_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(13, width: 5))), lit(3, width: 2), mux(_GEN_48, io_enq_uops_0_debug_fsrc, rob_uop_13_debug_fsrc))
    rob_uop_14_uopc <= mux(_GEN_49, io_enq_uops_0_uopc, rob_uop_14_uopc)
    rob_uop_14_is_rvc <= mux(_GEN_49, io_enq_uops_0_is_rvc, rob_uop_14_is_rvc)
    rob_uop_14_is_br <= mux(_GEN_49, io_enq_uops_0_is_br, rob_uop_14_is_br)
    rob_uop_14_is_jalr <= mux(_GEN_49, io_enq_uops_0_is_jalr, rob_uop_14_is_jalr)
    rob_uop_14_is_jal <= mux(_GEN_49, io_enq_uops_0_is_jal, rob_uop_14_is_jal)
    rob_uop_14_ftq_idx <= mux(_GEN_49, io_enq_uops_0_ftq_idx, rob_uop_14_ftq_idx)
    rob_uop_14_edge_inst <= mux(_GEN_49, io_enq_uops_0_edge_inst, rob_uop_14_edge_inst)
    rob_uop_14_pc_lob <= mux(_GEN_49, io_enq_uops_0_pc_lob, rob_uop_14_pc_lob)
    rob_uop_14_pdst <= mux(_GEN_49, io_enq_uops_0_pdst, rob_uop_14_pdst)
    rob_uop_14_stale_pdst <= mux(_GEN_49, io_enq_uops_0_stale_pdst, rob_uop_14_stale_pdst)
    rob_uop_14_is_fencei <= mux(_GEN_49, io_enq_uops_0_is_fencei, rob_uop_14_is_fencei)
    rob_uop_14_uses_ldq <= mux(_GEN_49, io_enq_uops_0_uses_ldq, rob_uop_14_uses_ldq)
    rob_uop_14_uses_stq <= mux(_GEN_49, io_enq_uops_0_uses_stq, rob_uop_14_uses_stq)
    rob_uop_14_is_sys_pc2epc <= mux(_GEN_49, io_enq_uops_0_is_sys_pc2epc, rob_uop_14_is_sys_pc2epc)
    rob_uop_14_flush_on_commit <= mux(_GEN_49, io_enq_uops_0_flush_on_commit, rob_uop_14_flush_on_commit)
    rob_uop_14_ldst <= mux(_GEN_49, io_enq_uops_0_ldst, rob_uop_14_ldst)
    rob_uop_14_ldst_val <= mux(_GEN_49, io_enq_uops_0_ldst_val, rob_uop_14_ldst_val)
    rob_uop_14_dst_rtype <= mux(_GEN_49, io_enq_uops_0_dst_rtype, rob_uop_14_dst_rtype)
    rob_uop_14_fp_val <= mux(_GEN_49, io_enq_uops_0_fp_val, rob_uop_14_fp_val)
    rob_uop_14_br_mask <= mux((reduce_or(_GEN_559) | (~rob_val_14)), mux(_GEN_49, io_enq_uops_0_br_mask, rob_uop_14_br_mask), (rob_uop_14_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_14_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(14, width: 5))), lit(3, width: 2), mux(_GEN_49, io_enq_uops_0_debug_fsrc, rob_uop_14_debug_fsrc))
    rob_uop_15_uopc <= mux(_GEN_50, io_enq_uops_0_uopc, rob_uop_15_uopc)
    rob_uop_15_is_rvc <= mux(_GEN_50, io_enq_uops_0_is_rvc, rob_uop_15_is_rvc)
    rob_uop_15_is_br <= mux(_GEN_50, io_enq_uops_0_is_br, rob_uop_15_is_br)
    rob_uop_15_is_jalr <= mux(_GEN_50, io_enq_uops_0_is_jalr, rob_uop_15_is_jalr)
    rob_uop_15_is_jal <= mux(_GEN_50, io_enq_uops_0_is_jal, rob_uop_15_is_jal)
    rob_uop_15_ftq_idx <= mux(_GEN_50, io_enq_uops_0_ftq_idx, rob_uop_15_ftq_idx)
    rob_uop_15_edge_inst <= mux(_GEN_50, io_enq_uops_0_edge_inst, rob_uop_15_edge_inst)
    rob_uop_15_pc_lob <= mux(_GEN_50, io_enq_uops_0_pc_lob, rob_uop_15_pc_lob)
    rob_uop_15_pdst <= mux(_GEN_50, io_enq_uops_0_pdst, rob_uop_15_pdst)
    rob_uop_15_stale_pdst <= mux(_GEN_50, io_enq_uops_0_stale_pdst, rob_uop_15_stale_pdst)
    rob_uop_15_is_fencei <= mux(_GEN_50, io_enq_uops_0_is_fencei, rob_uop_15_is_fencei)
    rob_uop_15_uses_ldq <= mux(_GEN_50, io_enq_uops_0_uses_ldq, rob_uop_15_uses_ldq)
    rob_uop_15_uses_stq <= mux(_GEN_50, io_enq_uops_0_uses_stq, rob_uop_15_uses_stq)
    rob_uop_15_is_sys_pc2epc <= mux(_GEN_50, io_enq_uops_0_is_sys_pc2epc, rob_uop_15_is_sys_pc2epc)
    rob_uop_15_flush_on_commit <= mux(_GEN_50, io_enq_uops_0_flush_on_commit, rob_uop_15_flush_on_commit)
    rob_uop_15_ldst <= mux(_GEN_50, io_enq_uops_0_ldst, rob_uop_15_ldst)
    rob_uop_15_ldst_val <= mux(_GEN_50, io_enq_uops_0_ldst_val, rob_uop_15_ldst_val)
    rob_uop_15_dst_rtype <= mux(_GEN_50, io_enq_uops_0_dst_rtype, rob_uop_15_dst_rtype)
    rob_uop_15_fp_val <= mux(_GEN_50, io_enq_uops_0_fp_val, rob_uop_15_fp_val)
    rob_uop_15_br_mask <= mux((reduce_or(_GEN_560) | (~rob_val_15)), mux(_GEN_50, io_enq_uops_0_br_mask, rob_uop_15_br_mask), (rob_uop_15_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_15_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(15, width: 5))), lit(3, width: 2), mux(_GEN_50, io_enq_uops_0_debug_fsrc, rob_uop_15_debug_fsrc))
    rob_uop_16_uopc <= mux(_GEN_51, io_enq_uops_0_uopc, rob_uop_16_uopc)
    rob_uop_16_is_rvc <= mux(_GEN_51, io_enq_uops_0_is_rvc, rob_uop_16_is_rvc)
    rob_uop_16_is_br <= mux(_GEN_51, io_enq_uops_0_is_br, rob_uop_16_is_br)
    rob_uop_16_is_jalr <= mux(_GEN_51, io_enq_uops_0_is_jalr, rob_uop_16_is_jalr)
    rob_uop_16_is_jal <= mux(_GEN_51, io_enq_uops_0_is_jal, rob_uop_16_is_jal)
    rob_uop_16_ftq_idx <= mux(_GEN_51, io_enq_uops_0_ftq_idx, rob_uop_16_ftq_idx)
    rob_uop_16_edge_inst <= mux(_GEN_51, io_enq_uops_0_edge_inst, rob_uop_16_edge_inst)
    rob_uop_16_pc_lob <= mux(_GEN_51, io_enq_uops_0_pc_lob, rob_uop_16_pc_lob)
    rob_uop_16_pdst <= mux(_GEN_51, io_enq_uops_0_pdst, rob_uop_16_pdst)
    rob_uop_16_stale_pdst <= mux(_GEN_51, io_enq_uops_0_stale_pdst, rob_uop_16_stale_pdst)
    rob_uop_16_is_fencei <= mux(_GEN_51, io_enq_uops_0_is_fencei, rob_uop_16_is_fencei)
    rob_uop_16_uses_ldq <= mux(_GEN_51, io_enq_uops_0_uses_ldq, rob_uop_16_uses_ldq)
    rob_uop_16_uses_stq <= mux(_GEN_51, io_enq_uops_0_uses_stq, rob_uop_16_uses_stq)
    rob_uop_16_is_sys_pc2epc <= mux(_GEN_51, io_enq_uops_0_is_sys_pc2epc, rob_uop_16_is_sys_pc2epc)
    rob_uop_16_flush_on_commit <= mux(_GEN_51, io_enq_uops_0_flush_on_commit, rob_uop_16_flush_on_commit)
    rob_uop_16_ldst <= mux(_GEN_51, io_enq_uops_0_ldst, rob_uop_16_ldst)
    rob_uop_16_ldst_val <= mux(_GEN_51, io_enq_uops_0_ldst_val, rob_uop_16_ldst_val)
    rob_uop_16_dst_rtype <= mux(_GEN_51, io_enq_uops_0_dst_rtype, rob_uop_16_dst_rtype)
    rob_uop_16_fp_val <= mux(_GEN_51, io_enq_uops_0_fp_val, rob_uop_16_fp_val)
    rob_uop_16_br_mask <= mux((reduce_or(_GEN_561) | (~rob_val_16)), mux(_GEN_51, io_enq_uops_0_br_mask, rob_uop_16_br_mask), (rob_uop_16_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_16_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(16, width: 5))), lit(3, width: 2), mux(_GEN_51, io_enq_uops_0_debug_fsrc, rob_uop_16_debug_fsrc))
    rob_uop_17_uopc <= mux(_GEN_52, io_enq_uops_0_uopc, rob_uop_17_uopc)
    rob_uop_17_is_rvc <= mux(_GEN_52, io_enq_uops_0_is_rvc, rob_uop_17_is_rvc)
    rob_uop_17_is_br <= mux(_GEN_52, io_enq_uops_0_is_br, rob_uop_17_is_br)
    rob_uop_17_is_jalr <= mux(_GEN_52, io_enq_uops_0_is_jalr, rob_uop_17_is_jalr)
    rob_uop_17_is_jal <= mux(_GEN_52, io_enq_uops_0_is_jal, rob_uop_17_is_jal)
    rob_uop_17_ftq_idx <= mux(_GEN_52, io_enq_uops_0_ftq_idx, rob_uop_17_ftq_idx)
    rob_uop_17_edge_inst <= mux(_GEN_52, io_enq_uops_0_edge_inst, rob_uop_17_edge_inst)
    rob_uop_17_pc_lob <= mux(_GEN_52, io_enq_uops_0_pc_lob, rob_uop_17_pc_lob)
    rob_uop_17_pdst <= mux(_GEN_52, io_enq_uops_0_pdst, rob_uop_17_pdst)
    rob_uop_17_stale_pdst <= mux(_GEN_52, io_enq_uops_0_stale_pdst, rob_uop_17_stale_pdst)
    rob_uop_17_is_fencei <= mux(_GEN_52, io_enq_uops_0_is_fencei, rob_uop_17_is_fencei)
    rob_uop_17_uses_ldq <= mux(_GEN_52, io_enq_uops_0_uses_ldq, rob_uop_17_uses_ldq)
    rob_uop_17_uses_stq <= mux(_GEN_52, io_enq_uops_0_uses_stq, rob_uop_17_uses_stq)
    rob_uop_17_is_sys_pc2epc <= mux(_GEN_52, io_enq_uops_0_is_sys_pc2epc, rob_uop_17_is_sys_pc2epc)
    rob_uop_17_flush_on_commit <= mux(_GEN_52, io_enq_uops_0_flush_on_commit, rob_uop_17_flush_on_commit)
    rob_uop_17_ldst <= mux(_GEN_52, io_enq_uops_0_ldst, rob_uop_17_ldst)
    rob_uop_17_ldst_val <= mux(_GEN_52, io_enq_uops_0_ldst_val, rob_uop_17_ldst_val)
    rob_uop_17_dst_rtype <= mux(_GEN_52, io_enq_uops_0_dst_rtype, rob_uop_17_dst_rtype)
    rob_uop_17_fp_val <= mux(_GEN_52, io_enq_uops_0_fp_val, rob_uop_17_fp_val)
    rob_uop_17_br_mask <= mux((reduce_or(_GEN_562) | (~rob_val_17)), mux(_GEN_52, io_enq_uops_0_br_mask, rob_uop_17_br_mask), (rob_uop_17_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_17_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(17, width: 5))), lit(3, width: 2), mux(_GEN_52, io_enq_uops_0_debug_fsrc, rob_uop_17_debug_fsrc))
    rob_uop_18_uopc <= mux(_GEN_53, io_enq_uops_0_uopc, rob_uop_18_uopc)
    rob_uop_18_is_rvc <= mux(_GEN_53, io_enq_uops_0_is_rvc, rob_uop_18_is_rvc)
    rob_uop_18_is_br <= mux(_GEN_53, io_enq_uops_0_is_br, rob_uop_18_is_br)
    rob_uop_18_is_jalr <= mux(_GEN_53, io_enq_uops_0_is_jalr, rob_uop_18_is_jalr)
    rob_uop_18_is_jal <= mux(_GEN_53, io_enq_uops_0_is_jal, rob_uop_18_is_jal)
    rob_uop_18_ftq_idx <= mux(_GEN_53, io_enq_uops_0_ftq_idx, rob_uop_18_ftq_idx)
    rob_uop_18_edge_inst <= mux(_GEN_53, io_enq_uops_0_edge_inst, rob_uop_18_edge_inst)
    rob_uop_18_pc_lob <= mux(_GEN_53, io_enq_uops_0_pc_lob, rob_uop_18_pc_lob)
    rob_uop_18_pdst <= mux(_GEN_53, io_enq_uops_0_pdst, rob_uop_18_pdst)
    rob_uop_18_stale_pdst <= mux(_GEN_53, io_enq_uops_0_stale_pdst, rob_uop_18_stale_pdst)
    rob_uop_18_is_fencei <= mux(_GEN_53, io_enq_uops_0_is_fencei, rob_uop_18_is_fencei)
    rob_uop_18_uses_ldq <= mux(_GEN_53, io_enq_uops_0_uses_ldq, rob_uop_18_uses_ldq)
    rob_uop_18_uses_stq <= mux(_GEN_53, io_enq_uops_0_uses_stq, rob_uop_18_uses_stq)
    rob_uop_18_is_sys_pc2epc <= mux(_GEN_53, io_enq_uops_0_is_sys_pc2epc, rob_uop_18_is_sys_pc2epc)
    rob_uop_18_flush_on_commit <= mux(_GEN_53, io_enq_uops_0_flush_on_commit, rob_uop_18_flush_on_commit)
    rob_uop_18_ldst <= mux(_GEN_53, io_enq_uops_0_ldst, rob_uop_18_ldst)
    rob_uop_18_ldst_val <= mux(_GEN_53, io_enq_uops_0_ldst_val, rob_uop_18_ldst_val)
    rob_uop_18_dst_rtype <= mux(_GEN_53, io_enq_uops_0_dst_rtype, rob_uop_18_dst_rtype)
    rob_uop_18_fp_val <= mux(_GEN_53, io_enq_uops_0_fp_val, rob_uop_18_fp_val)
    rob_uop_18_br_mask <= mux((reduce_or(_GEN_563) | (~rob_val_18)), mux(_GEN_53, io_enq_uops_0_br_mask, rob_uop_18_br_mask), (rob_uop_18_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_18_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(18, width: 5))), lit(3, width: 2), mux(_GEN_53, io_enq_uops_0_debug_fsrc, rob_uop_18_debug_fsrc))
    rob_uop_19_uopc <= mux(_GEN_54, io_enq_uops_0_uopc, rob_uop_19_uopc)
    rob_uop_19_is_rvc <= mux(_GEN_54, io_enq_uops_0_is_rvc, rob_uop_19_is_rvc)
    rob_uop_19_is_br <= mux(_GEN_54, io_enq_uops_0_is_br, rob_uop_19_is_br)
    rob_uop_19_is_jalr <= mux(_GEN_54, io_enq_uops_0_is_jalr, rob_uop_19_is_jalr)
    rob_uop_19_is_jal <= mux(_GEN_54, io_enq_uops_0_is_jal, rob_uop_19_is_jal)
    rob_uop_19_ftq_idx <= mux(_GEN_54, io_enq_uops_0_ftq_idx, rob_uop_19_ftq_idx)
    rob_uop_19_edge_inst <= mux(_GEN_54, io_enq_uops_0_edge_inst, rob_uop_19_edge_inst)
    rob_uop_19_pc_lob <= mux(_GEN_54, io_enq_uops_0_pc_lob, rob_uop_19_pc_lob)
    rob_uop_19_pdst <= mux(_GEN_54, io_enq_uops_0_pdst, rob_uop_19_pdst)
    rob_uop_19_stale_pdst <= mux(_GEN_54, io_enq_uops_0_stale_pdst, rob_uop_19_stale_pdst)
    rob_uop_19_is_fencei <= mux(_GEN_54, io_enq_uops_0_is_fencei, rob_uop_19_is_fencei)
    rob_uop_19_uses_ldq <= mux(_GEN_54, io_enq_uops_0_uses_ldq, rob_uop_19_uses_ldq)
    rob_uop_19_uses_stq <= mux(_GEN_54, io_enq_uops_0_uses_stq, rob_uop_19_uses_stq)
    rob_uop_19_is_sys_pc2epc <= mux(_GEN_54, io_enq_uops_0_is_sys_pc2epc, rob_uop_19_is_sys_pc2epc)
    rob_uop_19_flush_on_commit <= mux(_GEN_54, io_enq_uops_0_flush_on_commit, rob_uop_19_flush_on_commit)
    rob_uop_19_ldst <= mux(_GEN_54, io_enq_uops_0_ldst, rob_uop_19_ldst)
    rob_uop_19_ldst_val <= mux(_GEN_54, io_enq_uops_0_ldst_val, rob_uop_19_ldst_val)
    rob_uop_19_dst_rtype <= mux(_GEN_54, io_enq_uops_0_dst_rtype, rob_uop_19_dst_rtype)
    rob_uop_19_fp_val <= mux(_GEN_54, io_enq_uops_0_fp_val, rob_uop_19_fp_val)
    rob_uop_19_br_mask <= mux((reduce_or(_GEN_564) | (~rob_val_19)), mux(_GEN_54, io_enq_uops_0_br_mask, rob_uop_19_br_mask), (rob_uop_19_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_19_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(19, width: 5))), lit(3, width: 2), mux(_GEN_54, io_enq_uops_0_debug_fsrc, rob_uop_19_debug_fsrc))
    rob_uop_20_uopc <= mux(_GEN_55, io_enq_uops_0_uopc, rob_uop_20_uopc)
    rob_uop_20_is_rvc <= mux(_GEN_55, io_enq_uops_0_is_rvc, rob_uop_20_is_rvc)
    rob_uop_20_is_br <= mux(_GEN_55, io_enq_uops_0_is_br, rob_uop_20_is_br)
    rob_uop_20_is_jalr <= mux(_GEN_55, io_enq_uops_0_is_jalr, rob_uop_20_is_jalr)
    rob_uop_20_is_jal <= mux(_GEN_55, io_enq_uops_0_is_jal, rob_uop_20_is_jal)
    rob_uop_20_ftq_idx <= mux(_GEN_55, io_enq_uops_0_ftq_idx, rob_uop_20_ftq_idx)
    rob_uop_20_edge_inst <= mux(_GEN_55, io_enq_uops_0_edge_inst, rob_uop_20_edge_inst)
    rob_uop_20_pc_lob <= mux(_GEN_55, io_enq_uops_0_pc_lob, rob_uop_20_pc_lob)
    rob_uop_20_pdst <= mux(_GEN_55, io_enq_uops_0_pdst, rob_uop_20_pdst)
    rob_uop_20_stale_pdst <= mux(_GEN_55, io_enq_uops_0_stale_pdst, rob_uop_20_stale_pdst)
    rob_uop_20_is_fencei <= mux(_GEN_55, io_enq_uops_0_is_fencei, rob_uop_20_is_fencei)
    rob_uop_20_uses_ldq <= mux(_GEN_55, io_enq_uops_0_uses_ldq, rob_uop_20_uses_ldq)
    rob_uop_20_uses_stq <= mux(_GEN_55, io_enq_uops_0_uses_stq, rob_uop_20_uses_stq)
    rob_uop_20_is_sys_pc2epc <= mux(_GEN_55, io_enq_uops_0_is_sys_pc2epc, rob_uop_20_is_sys_pc2epc)
    rob_uop_20_flush_on_commit <= mux(_GEN_55, io_enq_uops_0_flush_on_commit, rob_uop_20_flush_on_commit)
    rob_uop_20_ldst <= mux(_GEN_55, io_enq_uops_0_ldst, rob_uop_20_ldst)
    rob_uop_20_ldst_val <= mux(_GEN_55, io_enq_uops_0_ldst_val, rob_uop_20_ldst_val)
    rob_uop_20_dst_rtype <= mux(_GEN_55, io_enq_uops_0_dst_rtype, rob_uop_20_dst_rtype)
    rob_uop_20_fp_val <= mux(_GEN_55, io_enq_uops_0_fp_val, rob_uop_20_fp_val)
    rob_uop_20_br_mask <= mux((reduce_or(_GEN_565) | (~rob_val_20)), mux(_GEN_55, io_enq_uops_0_br_mask, rob_uop_20_br_mask), (rob_uop_20_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_20_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(20, width: 5))), lit(3, width: 2), mux(_GEN_55, io_enq_uops_0_debug_fsrc, rob_uop_20_debug_fsrc))
    rob_uop_21_uopc <= mux(_GEN_56, io_enq_uops_0_uopc, rob_uop_21_uopc)
    rob_uop_21_is_rvc <= mux(_GEN_56, io_enq_uops_0_is_rvc, rob_uop_21_is_rvc)
    rob_uop_21_is_br <= mux(_GEN_56, io_enq_uops_0_is_br, rob_uop_21_is_br)
    rob_uop_21_is_jalr <= mux(_GEN_56, io_enq_uops_0_is_jalr, rob_uop_21_is_jalr)
    rob_uop_21_is_jal <= mux(_GEN_56, io_enq_uops_0_is_jal, rob_uop_21_is_jal)
    rob_uop_21_ftq_idx <= mux(_GEN_56, io_enq_uops_0_ftq_idx, rob_uop_21_ftq_idx)
    rob_uop_21_edge_inst <= mux(_GEN_56, io_enq_uops_0_edge_inst, rob_uop_21_edge_inst)
    rob_uop_21_pc_lob <= mux(_GEN_56, io_enq_uops_0_pc_lob, rob_uop_21_pc_lob)
    rob_uop_21_pdst <= mux(_GEN_56, io_enq_uops_0_pdst, rob_uop_21_pdst)
    rob_uop_21_stale_pdst <= mux(_GEN_56, io_enq_uops_0_stale_pdst, rob_uop_21_stale_pdst)
    rob_uop_21_is_fencei <= mux(_GEN_56, io_enq_uops_0_is_fencei, rob_uop_21_is_fencei)
    rob_uop_21_uses_ldq <= mux(_GEN_56, io_enq_uops_0_uses_ldq, rob_uop_21_uses_ldq)
    rob_uop_21_uses_stq <= mux(_GEN_56, io_enq_uops_0_uses_stq, rob_uop_21_uses_stq)
    rob_uop_21_is_sys_pc2epc <= mux(_GEN_56, io_enq_uops_0_is_sys_pc2epc, rob_uop_21_is_sys_pc2epc)
    rob_uop_21_flush_on_commit <= mux(_GEN_56, io_enq_uops_0_flush_on_commit, rob_uop_21_flush_on_commit)
    rob_uop_21_ldst <= mux(_GEN_56, io_enq_uops_0_ldst, rob_uop_21_ldst)
    rob_uop_21_ldst_val <= mux(_GEN_56, io_enq_uops_0_ldst_val, rob_uop_21_ldst_val)
    rob_uop_21_dst_rtype <= mux(_GEN_56, io_enq_uops_0_dst_rtype, rob_uop_21_dst_rtype)
    rob_uop_21_fp_val <= mux(_GEN_56, io_enq_uops_0_fp_val, rob_uop_21_fp_val)
    rob_uop_21_br_mask <= mux((reduce_or(_GEN_566) | (~rob_val_21)), mux(_GEN_56, io_enq_uops_0_br_mask, rob_uop_21_br_mask), (rob_uop_21_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_21_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(21, width: 5))), lit(3, width: 2), mux(_GEN_56, io_enq_uops_0_debug_fsrc, rob_uop_21_debug_fsrc))
    rob_uop_22_uopc <= mux(_GEN_57, io_enq_uops_0_uopc, rob_uop_22_uopc)
    rob_uop_22_is_rvc <= mux(_GEN_57, io_enq_uops_0_is_rvc, rob_uop_22_is_rvc)
    rob_uop_22_is_br <= mux(_GEN_57, io_enq_uops_0_is_br, rob_uop_22_is_br)
    rob_uop_22_is_jalr <= mux(_GEN_57, io_enq_uops_0_is_jalr, rob_uop_22_is_jalr)
    rob_uop_22_is_jal <= mux(_GEN_57, io_enq_uops_0_is_jal, rob_uop_22_is_jal)
    rob_uop_22_ftq_idx <= mux(_GEN_57, io_enq_uops_0_ftq_idx, rob_uop_22_ftq_idx)
    rob_uop_22_edge_inst <= mux(_GEN_57, io_enq_uops_0_edge_inst, rob_uop_22_edge_inst)
    rob_uop_22_pc_lob <= mux(_GEN_57, io_enq_uops_0_pc_lob, rob_uop_22_pc_lob)
    rob_uop_22_pdst <= mux(_GEN_57, io_enq_uops_0_pdst, rob_uop_22_pdst)
    rob_uop_22_stale_pdst <= mux(_GEN_57, io_enq_uops_0_stale_pdst, rob_uop_22_stale_pdst)
    rob_uop_22_is_fencei <= mux(_GEN_57, io_enq_uops_0_is_fencei, rob_uop_22_is_fencei)
    rob_uop_22_uses_ldq <= mux(_GEN_57, io_enq_uops_0_uses_ldq, rob_uop_22_uses_ldq)
    rob_uop_22_uses_stq <= mux(_GEN_57, io_enq_uops_0_uses_stq, rob_uop_22_uses_stq)
    rob_uop_22_is_sys_pc2epc <= mux(_GEN_57, io_enq_uops_0_is_sys_pc2epc, rob_uop_22_is_sys_pc2epc)
    rob_uop_22_flush_on_commit <= mux(_GEN_57, io_enq_uops_0_flush_on_commit, rob_uop_22_flush_on_commit)
    rob_uop_22_ldst <= mux(_GEN_57, io_enq_uops_0_ldst, rob_uop_22_ldst)
    rob_uop_22_ldst_val <= mux(_GEN_57, io_enq_uops_0_ldst_val, rob_uop_22_ldst_val)
    rob_uop_22_dst_rtype <= mux(_GEN_57, io_enq_uops_0_dst_rtype, rob_uop_22_dst_rtype)
    rob_uop_22_fp_val <= mux(_GEN_57, io_enq_uops_0_fp_val, rob_uop_22_fp_val)
    rob_uop_22_br_mask <= mux((reduce_or(_GEN_567) | (~rob_val_22)), mux(_GEN_57, io_enq_uops_0_br_mask, rob_uop_22_br_mask), (rob_uop_22_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_22_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(22, width: 5))), lit(3, width: 2), mux(_GEN_57, io_enq_uops_0_debug_fsrc, rob_uop_22_debug_fsrc))
    rob_uop_23_uopc <= mux(_GEN_58, io_enq_uops_0_uopc, rob_uop_23_uopc)
    rob_uop_23_is_rvc <= mux(_GEN_58, io_enq_uops_0_is_rvc, rob_uop_23_is_rvc)
    rob_uop_23_is_br <= mux(_GEN_58, io_enq_uops_0_is_br, rob_uop_23_is_br)
    rob_uop_23_is_jalr <= mux(_GEN_58, io_enq_uops_0_is_jalr, rob_uop_23_is_jalr)
    rob_uop_23_is_jal <= mux(_GEN_58, io_enq_uops_0_is_jal, rob_uop_23_is_jal)
    rob_uop_23_ftq_idx <= mux(_GEN_58, io_enq_uops_0_ftq_idx, rob_uop_23_ftq_idx)
    rob_uop_23_edge_inst <= mux(_GEN_58, io_enq_uops_0_edge_inst, rob_uop_23_edge_inst)
    rob_uop_23_pc_lob <= mux(_GEN_58, io_enq_uops_0_pc_lob, rob_uop_23_pc_lob)
    rob_uop_23_pdst <= mux(_GEN_58, io_enq_uops_0_pdst, rob_uop_23_pdst)
    rob_uop_23_stale_pdst <= mux(_GEN_58, io_enq_uops_0_stale_pdst, rob_uop_23_stale_pdst)
    rob_uop_23_is_fencei <= mux(_GEN_58, io_enq_uops_0_is_fencei, rob_uop_23_is_fencei)
    rob_uop_23_uses_ldq <= mux(_GEN_58, io_enq_uops_0_uses_ldq, rob_uop_23_uses_ldq)
    rob_uop_23_uses_stq <= mux(_GEN_58, io_enq_uops_0_uses_stq, rob_uop_23_uses_stq)
    rob_uop_23_is_sys_pc2epc <= mux(_GEN_58, io_enq_uops_0_is_sys_pc2epc, rob_uop_23_is_sys_pc2epc)
    rob_uop_23_flush_on_commit <= mux(_GEN_58, io_enq_uops_0_flush_on_commit, rob_uop_23_flush_on_commit)
    rob_uop_23_ldst <= mux(_GEN_58, io_enq_uops_0_ldst, rob_uop_23_ldst)
    rob_uop_23_ldst_val <= mux(_GEN_58, io_enq_uops_0_ldst_val, rob_uop_23_ldst_val)
    rob_uop_23_dst_rtype <= mux(_GEN_58, io_enq_uops_0_dst_rtype, rob_uop_23_dst_rtype)
    rob_uop_23_fp_val <= mux(_GEN_58, io_enq_uops_0_fp_val, rob_uop_23_fp_val)
    rob_uop_23_br_mask <= mux((reduce_or(_GEN_568) | (~rob_val_23)), mux(_GEN_58, io_enq_uops_0_br_mask, rob_uop_23_br_mask), (rob_uop_23_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_23_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(23, width: 5))), lit(3, width: 2), mux(_GEN_58, io_enq_uops_0_debug_fsrc, rob_uop_23_debug_fsrc))
    rob_uop_24_uopc <= mux(_GEN_59, io_enq_uops_0_uopc, rob_uop_24_uopc)
    rob_uop_24_is_rvc <= mux(_GEN_59, io_enq_uops_0_is_rvc, rob_uop_24_is_rvc)
    rob_uop_24_is_br <= mux(_GEN_59, io_enq_uops_0_is_br, rob_uop_24_is_br)
    rob_uop_24_is_jalr <= mux(_GEN_59, io_enq_uops_0_is_jalr, rob_uop_24_is_jalr)
    rob_uop_24_is_jal <= mux(_GEN_59, io_enq_uops_0_is_jal, rob_uop_24_is_jal)
    rob_uop_24_ftq_idx <= mux(_GEN_59, io_enq_uops_0_ftq_idx, rob_uop_24_ftq_idx)
    rob_uop_24_edge_inst <= mux(_GEN_59, io_enq_uops_0_edge_inst, rob_uop_24_edge_inst)
    rob_uop_24_pc_lob <= mux(_GEN_59, io_enq_uops_0_pc_lob, rob_uop_24_pc_lob)
    rob_uop_24_pdst <= mux(_GEN_59, io_enq_uops_0_pdst, rob_uop_24_pdst)
    rob_uop_24_stale_pdst <= mux(_GEN_59, io_enq_uops_0_stale_pdst, rob_uop_24_stale_pdst)
    rob_uop_24_is_fencei <= mux(_GEN_59, io_enq_uops_0_is_fencei, rob_uop_24_is_fencei)
    rob_uop_24_uses_ldq <= mux(_GEN_59, io_enq_uops_0_uses_ldq, rob_uop_24_uses_ldq)
    rob_uop_24_uses_stq <= mux(_GEN_59, io_enq_uops_0_uses_stq, rob_uop_24_uses_stq)
    rob_uop_24_is_sys_pc2epc <= mux(_GEN_59, io_enq_uops_0_is_sys_pc2epc, rob_uop_24_is_sys_pc2epc)
    rob_uop_24_flush_on_commit <= mux(_GEN_59, io_enq_uops_0_flush_on_commit, rob_uop_24_flush_on_commit)
    rob_uop_24_ldst <= mux(_GEN_59, io_enq_uops_0_ldst, rob_uop_24_ldst)
    rob_uop_24_ldst_val <= mux(_GEN_59, io_enq_uops_0_ldst_val, rob_uop_24_ldst_val)
    rob_uop_24_dst_rtype <= mux(_GEN_59, io_enq_uops_0_dst_rtype, rob_uop_24_dst_rtype)
    rob_uop_24_fp_val <= mux(_GEN_59, io_enq_uops_0_fp_val, rob_uop_24_fp_val)
    rob_uop_24_br_mask <= mux((reduce_or(_GEN_569) | (~rob_val_24)), mux(_GEN_59, io_enq_uops_0_br_mask, rob_uop_24_br_mask), (rob_uop_24_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_24_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(24, width: 5))), lit(3, width: 2), mux(_GEN_59, io_enq_uops_0_debug_fsrc, rob_uop_24_debug_fsrc))
    rob_uop_25_uopc <= mux(_GEN_60, io_enq_uops_0_uopc, rob_uop_25_uopc)
    rob_uop_25_is_rvc <= mux(_GEN_60, io_enq_uops_0_is_rvc, rob_uop_25_is_rvc)
    rob_uop_25_is_br <= mux(_GEN_60, io_enq_uops_0_is_br, rob_uop_25_is_br)
    rob_uop_25_is_jalr <= mux(_GEN_60, io_enq_uops_0_is_jalr, rob_uop_25_is_jalr)
    rob_uop_25_is_jal <= mux(_GEN_60, io_enq_uops_0_is_jal, rob_uop_25_is_jal)
    rob_uop_25_ftq_idx <= mux(_GEN_60, io_enq_uops_0_ftq_idx, rob_uop_25_ftq_idx)
    rob_uop_25_edge_inst <= mux(_GEN_60, io_enq_uops_0_edge_inst, rob_uop_25_edge_inst)
    rob_uop_25_pc_lob <= mux(_GEN_60, io_enq_uops_0_pc_lob, rob_uop_25_pc_lob)
    rob_uop_25_pdst <= mux(_GEN_60, io_enq_uops_0_pdst, rob_uop_25_pdst)
    rob_uop_25_stale_pdst <= mux(_GEN_60, io_enq_uops_0_stale_pdst, rob_uop_25_stale_pdst)
    rob_uop_25_is_fencei <= mux(_GEN_60, io_enq_uops_0_is_fencei, rob_uop_25_is_fencei)
    rob_uop_25_uses_ldq <= mux(_GEN_60, io_enq_uops_0_uses_ldq, rob_uop_25_uses_ldq)
    rob_uop_25_uses_stq <= mux(_GEN_60, io_enq_uops_0_uses_stq, rob_uop_25_uses_stq)
    rob_uop_25_is_sys_pc2epc <= mux(_GEN_60, io_enq_uops_0_is_sys_pc2epc, rob_uop_25_is_sys_pc2epc)
    rob_uop_25_flush_on_commit <= mux(_GEN_60, io_enq_uops_0_flush_on_commit, rob_uop_25_flush_on_commit)
    rob_uop_25_ldst <= mux(_GEN_60, io_enq_uops_0_ldst, rob_uop_25_ldst)
    rob_uop_25_ldst_val <= mux(_GEN_60, io_enq_uops_0_ldst_val, rob_uop_25_ldst_val)
    rob_uop_25_dst_rtype <= mux(_GEN_60, io_enq_uops_0_dst_rtype, rob_uop_25_dst_rtype)
    rob_uop_25_fp_val <= mux(_GEN_60, io_enq_uops_0_fp_val, rob_uop_25_fp_val)
    rob_uop_25_br_mask <= mux((reduce_or(_GEN_570) | (~rob_val_25)), mux(_GEN_60, io_enq_uops_0_br_mask, rob_uop_25_br_mask), (rob_uop_25_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_25_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(25, width: 5))), lit(3, width: 2), mux(_GEN_60, io_enq_uops_0_debug_fsrc, rob_uop_25_debug_fsrc))
    rob_uop_26_uopc <= mux(_GEN_61, io_enq_uops_0_uopc, rob_uop_26_uopc)
    rob_uop_26_is_rvc <= mux(_GEN_61, io_enq_uops_0_is_rvc, rob_uop_26_is_rvc)
    rob_uop_26_is_br <= mux(_GEN_61, io_enq_uops_0_is_br, rob_uop_26_is_br)
    rob_uop_26_is_jalr <= mux(_GEN_61, io_enq_uops_0_is_jalr, rob_uop_26_is_jalr)
    rob_uop_26_is_jal <= mux(_GEN_61, io_enq_uops_0_is_jal, rob_uop_26_is_jal)
    rob_uop_26_ftq_idx <= mux(_GEN_61, io_enq_uops_0_ftq_idx, rob_uop_26_ftq_idx)
    rob_uop_26_edge_inst <= mux(_GEN_61, io_enq_uops_0_edge_inst, rob_uop_26_edge_inst)
    rob_uop_26_pc_lob <= mux(_GEN_61, io_enq_uops_0_pc_lob, rob_uop_26_pc_lob)
    rob_uop_26_pdst <= mux(_GEN_61, io_enq_uops_0_pdst, rob_uop_26_pdst)
    rob_uop_26_stale_pdst <= mux(_GEN_61, io_enq_uops_0_stale_pdst, rob_uop_26_stale_pdst)
    rob_uop_26_is_fencei <= mux(_GEN_61, io_enq_uops_0_is_fencei, rob_uop_26_is_fencei)
    rob_uop_26_uses_ldq <= mux(_GEN_61, io_enq_uops_0_uses_ldq, rob_uop_26_uses_ldq)
    rob_uop_26_uses_stq <= mux(_GEN_61, io_enq_uops_0_uses_stq, rob_uop_26_uses_stq)
    rob_uop_26_is_sys_pc2epc <= mux(_GEN_61, io_enq_uops_0_is_sys_pc2epc, rob_uop_26_is_sys_pc2epc)
    rob_uop_26_flush_on_commit <= mux(_GEN_61, io_enq_uops_0_flush_on_commit, rob_uop_26_flush_on_commit)
    rob_uop_26_ldst <= mux(_GEN_61, io_enq_uops_0_ldst, rob_uop_26_ldst)
    rob_uop_26_ldst_val <= mux(_GEN_61, io_enq_uops_0_ldst_val, rob_uop_26_ldst_val)
    rob_uop_26_dst_rtype <= mux(_GEN_61, io_enq_uops_0_dst_rtype, rob_uop_26_dst_rtype)
    rob_uop_26_fp_val <= mux(_GEN_61, io_enq_uops_0_fp_val, rob_uop_26_fp_val)
    rob_uop_26_br_mask <= mux((reduce_or(_GEN_571) | (~rob_val_26)), mux(_GEN_61, io_enq_uops_0_br_mask, rob_uop_26_br_mask), (rob_uop_26_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_26_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(26, width: 5))), lit(3, width: 2), mux(_GEN_61, io_enq_uops_0_debug_fsrc, rob_uop_26_debug_fsrc))
    rob_uop_27_uopc <= mux(_GEN_62, io_enq_uops_0_uopc, rob_uop_27_uopc)
    rob_uop_27_is_rvc <= mux(_GEN_62, io_enq_uops_0_is_rvc, rob_uop_27_is_rvc)
    rob_uop_27_is_br <= mux(_GEN_62, io_enq_uops_0_is_br, rob_uop_27_is_br)
    rob_uop_27_is_jalr <= mux(_GEN_62, io_enq_uops_0_is_jalr, rob_uop_27_is_jalr)
    rob_uop_27_is_jal <= mux(_GEN_62, io_enq_uops_0_is_jal, rob_uop_27_is_jal)
    rob_uop_27_ftq_idx <= mux(_GEN_62, io_enq_uops_0_ftq_idx, rob_uop_27_ftq_idx)
    rob_uop_27_edge_inst <= mux(_GEN_62, io_enq_uops_0_edge_inst, rob_uop_27_edge_inst)
    rob_uop_27_pc_lob <= mux(_GEN_62, io_enq_uops_0_pc_lob, rob_uop_27_pc_lob)
    rob_uop_27_pdst <= mux(_GEN_62, io_enq_uops_0_pdst, rob_uop_27_pdst)
    rob_uop_27_stale_pdst <= mux(_GEN_62, io_enq_uops_0_stale_pdst, rob_uop_27_stale_pdst)
    rob_uop_27_is_fencei <= mux(_GEN_62, io_enq_uops_0_is_fencei, rob_uop_27_is_fencei)
    rob_uop_27_uses_ldq <= mux(_GEN_62, io_enq_uops_0_uses_ldq, rob_uop_27_uses_ldq)
    rob_uop_27_uses_stq <= mux(_GEN_62, io_enq_uops_0_uses_stq, rob_uop_27_uses_stq)
    rob_uop_27_is_sys_pc2epc <= mux(_GEN_62, io_enq_uops_0_is_sys_pc2epc, rob_uop_27_is_sys_pc2epc)
    rob_uop_27_flush_on_commit <= mux(_GEN_62, io_enq_uops_0_flush_on_commit, rob_uop_27_flush_on_commit)
    rob_uop_27_ldst <= mux(_GEN_62, io_enq_uops_0_ldst, rob_uop_27_ldst)
    rob_uop_27_ldst_val <= mux(_GEN_62, io_enq_uops_0_ldst_val, rob_uop_27_ldst_val)
    rob_uop_27_dst_rtype <= mux(_GEN_62, io_enq_uops_0_dst_rtype, rob_uop_27_dst_rtype)
    rob_uop_27_fp_val <= mux(_GEN_62, io_enq_uops_0_fp_val, rob_uop_27_fp_val)
    rob_uop_27_br_mask <= mux((reduce_or(_GEN_572) | (~rob_val_27)), mux(_GEN_62, io_enq_uops_0_br_mask, rob_uop_27_br_mask), (rob_uop_27_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_27_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(27, width: 5))), lit(3, width: 2), mux(_GEN_62, io_enq_uops_0_debug_fsrc, rob_uop_27_debug_fsrc))
    rob_uop_28_uopc <= mux(_GEN_63, io_enq_uops_0_uopc, rob_uop_28_uopc)
    rob_uop_28_is_rvc <= mux(_GEN_63, io_enq_uops_0_is_rvc, rob_uop_28_is_rvc)
    rob_uop_28_is_br <= mux(_GEN_63, io_enq_uops_0_is_br, rob_uop_28_is_br)
    rob_uop_28_is_jalr <= mux(_GEN_63, io_enq_uops_0_is_jalr, rob_uop_28_is_jalr)
    rob_uop_28_is_jal <= mux(_GEN_63, io_enq_uops_0_is_jal, rob_uop_28_is_jal)
    rob_uop_28_ftq_idx <= mux(_GEN_63, io_enq_uops_0_ftq_idx, rob_uop_28_ftq_idx)
    rob_uop_28_edge_inst <= mux(_GEN_63, io_enq_uops_0_edge_inst, rob_uop_28_edge_inst)
    rob_uop_28_pc_lob <= mux(_GEN_63, io_enq_uops_0_pc_lob, rob_uop_28_pc_lob)
    rob_uop_28_pdst <= mux(_GEN_63, io_enq_uops_0_pdst, rob_uop_28_pdst)
    rob_uop_28_stale_pdst <= mux(_GEN_63, io_enq_uops_0_stale_pdst, rob_uop_28_stale_pdst)
    rob_uop_28_is_fencei <= mux(_GEN_63, io_enq_uops_0_is_fencei, rob_uop_28_is_fencei)
    rob_uop_28_uses_ldq <= mux(_GEN_63, io_enq_uops_0_uses_ldq, rob_uop_28_uses_ldq)
    rob_uop_28_uses_stq <= mux(_GEN_63, io_enq_uops_0_uses_stq, rob_uop_28_uses_stq)
    rob_uop_28_is_sys_pc2epc <= mux(_GEN_63, io_enq_uops_0_is_sys_pc2epc, rob_uop_28_is_sys_pc2epc)
    rob_uop_28_flush_on_commit <= mux(_GEN_63, io_enq_uops_0_flush_on_commit, rob_uop_28_flush_on_commit)
    rob_uop_28_ldst <= mux(_GEN_63, io_enq_uops_0_ldst, rob_uop_28_ldst)
    rob_uop_28_ldst_val <= mux(_GEN_63, io_enq_uops_0_ldst_val, rob_uop_28_ldst_val)
    rob_uop_28_dst_rtype <= mux(_GEN_63, io_enq_uops_0_dst_rtype, rob_uop_28_dst_rtype)
    rob_uop_28_fp_val <= mux(_GEN_63, io_enq_uops_0_fp_val, rob_uop_28_fp_val)
    rob_uop_28_br_mask <= mux((reduce_or(_GEN_573) | (~rob_val_28)), mux(_GEN_63, io_enq_uops_0_br_mask, rob_uop_28_br_mask), (rob_uop_28_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_28_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(28, width: 5))), lit(3, width: 2), mux(_GEN_63, io_enq_uops_0_debug_fsrc, rob_uop_28_debug_fsrc))
    rob_uop_29_uopc <= mux(_GEN_64, io_enq_uops_0_uopc, rob_uop_29_uopc)
    rob_uop_29_is_rvc <= mux(_GEN_64, io_enq_uops_0_is_rvc, rob_uop_29_is_rvc)
    rob_uop_29_is_br <= mux(_GEN_64, io_enq_uops_0_is_br, rob_uop_29_is_br)
    rob_uop_29_is_jalr <= mux(_GEN_64, io_enq_uops_0_is_jalr, rob_uop_29_is_jalr)
    rob_uop_29_is_jal <= mux(_GEN_64, io_enq_uops_0_is_jal, rob_uop_29_is_jal)
    rob_uop_29_ftq_idx <= mux(_GEN_64, io_enq_uops_0_ftq_idx, rob_uop_29_ftq_idx)
    rob_uop_29_edge_inst <= mux(_GEN_64, io_enq_uops_0_edge_inst, rob_uop_29_edge_inst)
    rob_uop_29_pc_lob <= mux(_GEN_64, io_enq_uops_0_pc_lob, rob_uop_29_pc_lob)
    rob_uop_29_pdst <= mux(_GEN_64, io_enq_uops_0_pdst, rob_uop_29_pdst)
    rob_uop_29_stale_pdst <= mux(_GEN_64, io_enq_uops_0_stale_pdst, rob_uop_29_stale_pdst)
    rob_uop_29_is_fencei <= mux(_GEN_64, io_enq_uops_0_is_fencei, rob_uop_29_is_fencei)
    rob_uop_29_uses_ldq <= mux(_GEN_64, io_enq_uops_0_uses_ldq, rob_uop_29_uses_ldq)
    rob_uop_29_uses_stq <= mux(_GEN_64, io_enq_uops_0_uses_stq, rob_uop_29_uses_stq)
    rob_uop_29_is_sys_pc2epc <= mux(_GEN_64, io_enq_uops_0_is_sys_pc2epc, rob_uop_29_is_sys_pc2epc)
    rob_uop_29_flush_on_commit <= mux(_GEN_64, io_enq_uops_0_flush_on_commit, rob_uop_29_flush_on_commit)
    rob_uop_29_ldst <= mux(_GEN_64, io_enq_uops_0_ldst, rob_uop_29_ldst)
    rob_uop_29_ldst_val <= mux(_GEN_64, io_enq_uops_0_ldst_val, rob_uop_29_ldst_val)
    rob_uop_29_dst_rtype <= mux(_GEN_64, io_enq_uops_0_dst_rtype, rob_uop_29_dst_rtype)
    rob_uop_29_fp_val <= mux(_GEN_64, io_enq_uops_0_fp_val, rob_uop_29_fp_val)
    rob_uop_29_br_mask <= mux((reduce_or(_GEN_574) | (~rob_val_29)), mux(_GEN_64, io_enq_uops_0_br_mask, rob_uop_29_br_mask), (rob_uop_29_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_29_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(29, width: 5))), lit(3, width: 2), mux(_GEN_64, io_enq_uops_0_debug_fsrc, rob_uop_29_debug_fsrc))
    rob_uop_30_uopc <= mux(_GEN_65, io_enq_uops_0_uopc, rob_uop_30_uopc)
    rob_uop_30_is_rvc <= mux(_GEN_65, io_enq_uops_0_is_rvc, rob_uop_30_is_rvc)
    rob_uop_30_is_br <= mux(_GEN_65, io_enq_uops_0_is_br, rob_uop_30_is_br)
    rob_uop_30_is_jalr <= mux(_GEN_65, io_enq_uops_0_is_jalr, rob_uop_30_is_jalr)
    rob_uop_30_is_jal <= mux(_GEN_65, io_enq_uops_0_is_jal, rob_uop_30_is_jal)
    rob_uop_30_ftq_idx <= mux(_GEN_65, io_enq_uops_0_ftq_idx, rob_uop_30_ftq_idx)
    rob_uop_30_edge_inst <= mux(_GEN_65, io_enq_uops_0_edge_inst, rob_uop_30_edge_inst)
    rob_uop_30_pc_lob <= mux(_GEN_65, io_enq_uops_0_pc_lob, rob_uop_30_pc_lob)
    rob_uop_30_pdst <= mux(_GEN_65, io_enq_uops_0_pdst, rob_uop_30_pdst)
    rob_uop_30_stale_pdst <= mux(_GEN_65, io_enq_uops_0_stale_pdst, rob_uop_30_stale_pdst)
    rob_uop_30_is_fencei <= mux(_GEN_65, io_enq_uops_0_is_fencei, rob_uop_30_is_fencei)
    rob_uop_30_uses_ldq <= mux(_GEN_65, io_enq_uops_0_uses_ldq, rob_uop_30_uses_ldq)
    rob_uop_30_uses_stq <= mux(_GEN_65, io_enq_uops_0_uses_stq, rob_uop_30_uses_stq)
    rob_uop_30_is_sys_pc2epc <= mux(_GEN_65, io_enq_uops_0_is_sys_pc2epc, rob_uop_30_is_sys_pc2epc)
    rob_uop_30_flush_on_commit <= mux(_GEN_65, io_enq_uops_0_flush_on_commit, rob_uop_30_flush_on_commit)
    rob_uop_30_ldst <= mux(_GEN_65, io_enq_uops_0_ldst, rob_uop_30_ldst)
    rob_uop_30_ldst_val <= mux(_GEN_65, io_enq_uops_0_ldst_val, rob_uop_30_ldst_val)
    rob_uop_30_dst_rtype <= mux(_GEN_65, io_enq_uops_0_dst_rtype, rob_uop_30_dst_rtype)
    rob_uop_30_fp_val <= mux(_GEN_65, io_enq_uops_0_fp_val, rob_uop_30_fp_val)
    rob_uop_30_br_mask <= mux((reduce_or(_GEN_575) | (~rob_val_30)), mux(_GEN_65, io_enq_uops_0_br_mask, rob_uop_30_br_mask), (rob_uop_30_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_30_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == lit(30, width: 5))), lit(3, width: 2), mux(_GEN_65, io_enq_uops_0_debug_fsrc, rob_uop_30_debug_fsrc))
    rob_uop_31_uopc <= mux(_GEN_66, io_enq_uops_0_uopc, rob_uop_31_uopc)
    rob_uop_31_is_rvc <= mux(_GEN_66, io_enq_uops_0_is_rvc, rob_uop_31_is_rvc)
    rob_uop_31_is_br <= mux(_GEN_66, io_enq_uops_0_is_br, rob_uop_31_is_br)
    rob_uop_31_is_jalr <= mux(_GEN_66, io_enq_uops_0_is_jalr, rob_uop_31_is_jalr)
    rob_uop_31_is_jal <= mux(_GEN_66, io_enq_uops_0_is_jal, rob_uop_31_is_jal)
    rob_uop_31_ftq_idx <= mux(_GEN_66, io_enq_uops_0_ftq_idx, rob_uop_31_ftq_idx)
    rob_uop_31_edge_inst <= mux(_GEN_66, io_enq_uops_0_edge_inst, rob_uop_31_edge_inst)
    rob_uop_31_pc_lob <= mux(_GEN_66, io_enq_uops_0_pc_lob, rob_uop_31_pc_lob)
    rob_uop_31_pdst <= mux(_GEN_66, io_enq_uops_0_pdst, rob_uop_31_pdst)
    rob_uop_31_stale_pdst <= mux(_GEN_66, io_enq_uops_0_stale_pdst, rob_uop_31_stale_pdst)
    rob_uop_31_is_fencei <= mux(_GEN_66, io_enq_uops_0_is_fencei, rob_uop_31_is_fencei)
    rob_uop_31_uses_ldq <= mux(_GEN_66, io_enq_uops_0_uses_ldq, rob_uop_31_uses_ldq)
    rob_uop_31_uses_stq <= mux(_GEN_66, io_enq_uops_0_uses_stq, rob_uop_31_uses_stq)
    rob_uop_31_is_sys_pc2epc <= mux(_GEN_66, io_enq_uops_0_is_sys_pc2epc, rob_uop_31_is_sys_pc2epc)
    rob_uop_31_flush_on_commit <= mux(_GEN_66, io_enq_uops_0_flush_on_commit, rob_uop_31_flush_on_commit)
    rob_uop_31_ldst <= mux(_GEN_66, io_enq_uops_0_ldst, rob_uop_31_ldst)
    rob_uop_31_ldst_val <= mux(_GEN_66, io_enq_uops_0_ldst_val, rob_uop_31_ldst_val)
    rob_uop_31_dst_rtype <= mux(_GEN_66, io_enq_uops_0_dst_rtype, rob_uop_31_dst_rtype)
    rob_uop_31_fp_val <= mux(_GEN_66, io_enq_uops_0_fp_val, rob_uop_31_fp_val)
    rob_uop_31_br_mask <= mux((reduce_or(_GEN_576) | (~rob_val_31)), mux(_GEN_66, io_enq_uops_0_br_mask, rob_uop_31_br_mask), (rob_uop_31_br_mask & (~io_brupdate_b1_resolve_mask)))
    rob_uop_31_debug_fsrc <= mux((io_brupdate_b2_mispredict & reduce_and(io_brupdate_b2_uop_rob_idx)), lit(3, width: 2), mux(_GEN_66, io_enq_uops_0_debug_fsrc, rob_uop_31_debug_fsrc))
    _rob_exception_0_73 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(0, width: 5))) | mux(_GEN_35, io_enq_uops_0_exception, rob_exception_0))
    rob_exception_0 <= ((~_GEN_513) & _rob_exception_0_73)
    _rob_exception_1_74 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(1, width: 5))) | mux(_GEN_36, io_enq_uops_0_exception, rob_exception_1))
    rob_exception_1 <= ((~_GEN_514) & _rob_exception_1_74)
    _rob_exception_2_75 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(2, width: 5))) | mux(_GEN_37, io_enq_uops_0_exception, rob_exception_2))
    rob_exception_2 <= ((~_GEN_515) & _rob_exception_2_75)
    _rob_exception_3_76 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(3, width: 5))) | mux(_GEN_38, io_enq_uops_0_exception, rob_exception_3))
    rob_exception_3 <= ((~_GEN_516) & _rob_exception_3_76)
    _rob_exception_4_77 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(4, width: 5))) | mux(_GEN_39, io_enq_uops_0_exception, rob_exception_4))
    rob_exception_4 <= ((~_GEN_517) & _rob_exception_4_77)
    _rob_exception_5_78 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(5, width: 5))) | mux(_GEN_40, io_enq_uops_0_exception, rob_exception_5))
    rob_exception_5 <= ((~_GEN_518) & _rob_exception_5_78)
    _rob_exception_6_79 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(6, width: 5))) | mux(_GEN_41, io_enq_uops_0_exception, rob_exception_6))
    rob_exception_6 <= ((~_GEN_519) & _rob_exception_6_79)
    _rob_exception_7_80 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(7, width: 5))) | mux(_GEN_42, io_enq_uops_0_exception, rob_exception_7))
    rob_exception_7 <= ((~_GEN_520) & _rob_exception_7_80)
    _rob_exception_8_81 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(8, width: 5))) | mux(_GEN_43, io_enq_uops_0_exception, rob_exception_8))
    rob_exception_8 <= ((~_GEN_521) & _rob_exception_8_81)
    _rob_exception_9_82 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(9, width: 5))) | mux(_GEN_44, io_enq_uops_0_exception, rob_exception_9))
    rob_exception_9 <= ((~_GEN_522) & _rob_exception_9_82)
    _rob_exception_10_83 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(10, width: 5))) | mux(_GEN_45, io_enq_uops_0_exception, rob_exception_10))
    rob_exception_10 <= ((~_GEN_523) & _rob_exception_10_83)
    _rob_exception_11_84 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(11, width: 5))) | mux(_GEN_46, io_enq_uops_0_exception, rob_exception_11))
    rob_exception_11 <= ((~_GEN_524) & _rob_exception_11_84)
    _rob_exception_12_85 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(12, width: 5))) | mux(_GEN_47, io_enq_uops_0_exception, rob_exception_12))
    rob_exception_12 <= ((~_GEN_525) & _rob_exception_12_85)
    _rob_exception_13_86 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(13, width: 5))) | mux(_GEN_48, io_enq_uops_0_exception, rob_exception_13))
    rob_exception_13 <= ((~_GEN_526) & _rob_exception_13_86)
    _rob_exception_14_87 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(14, width: 5))) | mux(_GEN_49, io_enq_uops_0_exception, rob_exception_14))
    rob_exception_14 <= ((~_GEN_527) & _rob_exception_14_87)
    _rob_exception_15_88 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(15, width: 5))) | mux(_GEN_50, io_enq_uops_0_exception, rob_exception_15))
    rob_exception_15 <= ((~_GEN_528) & _rob_exception_15_88)
    _rob_exception_16_89 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(16, width: 5))) | mux(_GEN_51, io_enq_uops_0_exception, rob_exception_16))
    rob_exception_16 <= ((~_GEN_529) & _rob_exception_16_89)
    _rob_exception_17_90 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(17, width: 5))) | mux(_GEN_52, io_enq_uops_0_exception, rob_exception_17))
    rob_exception_17 <= ((~_GEN_530) & _rob_exception_17_90)
    _rob_exception_18_91 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(18, width: 5))) | mux(_GEN_53, io_enq_uops_0_exception, rob_exception_18))
    rob_exception_18 <= ((~_GEN_531) & _rob_exception_18_91)
    _rob_exception_19_92 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(19, width: 5))) | mux(_GEN_54, io_enq_uops_0_exception, rob_exception_19))
    rob_exception_19 <= ((~_GEN_532) & _rob_exception_19_92)
    _rob_exception_20_93 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(20, width: 5))) | mux(_GEN_55, io_enq_uops_0_exception, rob_exception_20))
    rob_exception_20 <= ((~_GEN_533) & _rob_exception_20_93)
    _rob_exception_21_94 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(21, width: 5))) | mux(_GEN_56, io_enq_uops_0_exception, rob_exception_21))
    rob_exception_21 <= ((~_GEN_534) & _rob_exception_21_94)
    _rob_exception_22_95 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(22, width: 5))) | mux(_GEN_57, io_enq_uops_0_exception, rob_exception_22))
    rob_exception_22 <= ((~_GEN_535) & _rob_exception_22_95)
    _rob_exception_23_96 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(23, width: 5))) | mux(_GEN_58, io_enq_uops_0_exception, rob_exception_23))
    rob_exception_23 <= ((~_GEN_536) & _rob_exception_23_96)
    _rob_exception_24_97 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(24, width: 5))) | mux(_GEN_59, io_enq_uops_0_exception, rob_exception_24))
    rob_exception_24 <= ((~_GEN_537) & _rob_exception_24_97)
    _rob_exception_25_98 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(25, width: 5))) | mux(_GEN_60, io_enq_uops_0_exception, rob_exception_25))
    rob_exception_25 <= ((~_GEN_538) & _rob_exception_25_98)
    _rob_exception_26_99 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(26, width: 5))) | mux(_GEN_61, io_enq_uops_0_exception, rob_exception_26))
    rob_exception_26 <= ((~_GEN_539) & _rob_exception_26_99)
    _rob_exception_27_100 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(27, width: 5))) | mux(_GEN_62, io_enq_uops_0_exception, rob_exception_27))
    rob_exception_27 <= ((~_GEN_540) & _rob_exception_27_100)
    _rob_exception_28_101 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(28, width: 5))) | mux(_GEN_63, io_enq_uops_0_exception, rob_exception_28))
    rob_exception_28 <= ((~_GEN_541) & _rob_exception_28_101)
    _rob_exception_29_102 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(29, width: 5))) | mux(_GEN_64, io_enq_uops_0_exception, rob_exception_29))
    rob_exception_29 <= ((~_GEN_542) & _rob_exception_29_102)
    _rob_exception_30_103 = ((io_lxcpt_valid & (io_lxcpt_bits_uop_rob_idx == lit(30, width: 5))) | mux(_GEN_65, io_enq_uops_0_exception, rob_exception_30))
    rob_exception_30 <= ((~_GEN_543) & _rob_exception_30_103)
    _rob_exception_31_104 = ((io_lxcpt_valid & reduce_and(io_lxcpt_bits_uop_rob_idx)) | mux(_GEN_66, io_enq_uops_0_exception, rob_exception_31))
    rob_exception_31 <= ((~_GEN_544) & _rob_exception_31_104)
    _rob_predicated_0_105 = ((~(io_wb_resps_1_valid & _GEN_163)) & mux(_GEN_131, io_wb_resps_0_bits_predicated, ((~_GEN_35) & rob_predicated_0)))
    rob_predicated_0 <= ((~(io_wb_resps_3_valid & _GEN_322)) & mux(_GEN_290, io_wb_resps_2_bits_predicated, _rob_predicated_0_105))
    _rob_predicated_1_106 = ((~(io_wb_resps_1_valid & _GEN_166)) & mux(_GEN_132, io_wb_resps_0_bits_predicated, ((~_GEN_36) & rob_predicated_1)))
    rob_predicated_1 <= ((~(io_wb_resps_3_valid & _GEN_325)) & mux(_GEN_291, io_wb_resps_2_bits_predicated, _rob_predicated_1_106))
    _rob_predicated_2_107 = ((~(io_wb_resps_1_valid & _GEN_169)) & mux(_GEN_133, io_wb_resps_0_bits_predicated, ((~_GEN_37) & rob_predicated_2)))
    rob_predicated_2 <= ((~(io_wb_resps_3_valid & _GEN_328)) & mux(_GEN_292, io_wb_resps_2_bits_predicated, _rob_predicated_2_107))
    _rob_predicated_3_108 = ((~(io_wb_resps_1_valid & _GEN_172)) & mux(_GEN_134, io_wb_resps_0_bits_predicated, ((~_GEN_38) & rob_predicated_3)))
    rob_predicated_3 <= ((~(io_wb_resps_3_valid & _GEN_331)) & mux(_GEN_293, io_wb_resps_2_bits_predicated, _rob_predicated_3_108))
    _rob_predicated_4_109 = ((~(io_wb_resps_1_valid & _GEN_175)) & mux(_GEN_135, io_wb_resps_0_bits_predicated, ((~_GEN_39) & rob_predicated_4)))
    rob_predicated_4 <= ((~(io_wb_resps_3_valid & _GEN_334)) & mux(_GEN_294, io_wb_resps_2_bits_predicated, _rob_predicated_4_109))
    _rob_predicated_5_110 = ((~(io_wb_resps_1_valid & _GEN_178)) & mux(_GEN_136, io_wb_resps_0_bits_predicated, ((~_GEN_40) & rob_predicated_5)))
    rob_predicated_5 <= ((~(io_wb_resps_3_valid & _GEN_337)) & mux(_GEN_295, io_wb_resps_2_bits_predicated, _rob_predicated_5_110))
    _rob_predicated_6_111 = ((~(io_wb_resps_1_valid & _GEN_181)) & mux(_GEN_137, io_wb_resps_0_bits_predicated, ((~_GEN_41) & rob_predicated_6)))
    rob_predicated_6 <= ((~(io_wb_resps_3_valid & _GEN_340)) & mux(_GEN_296, io_wb_resps_2_bits_predicated, _rob_predicated_6_111))
    _rob_predicated_7_112 = ((~(io_wb_resps_1_valid & _GEN_184)) & mux(_GEN_138, io_wb_resps_0_bits_predicated, ((~_GEN_42) & rob_predicated_7)))
    rob_predicated_7 <= ((~(io_wb_resps_3_valid & _GEN_343)) & mux(_GEN_297, io_wb_resps_2_bits_predicated, _rob_predicated_7_112))
    _rob_predicated_8_113 = ((~(io_wb_resps_1_valid & _GEN_187)) & mux(_GEN_139, io_wb_resps_0_bits_predicated, ((~_GEN_43) & rob_predicated_8)))
    rob_predicated_8 <= ((~(io_wb_resps_3_valid & _GEN_346)) & mux(_GEN_298, io_wb_resps_2_bits_predicated, _rob_predicated_8_113))
    _rob_predicated_9_114 = ((~(io_wb_resps_1_valid & _GEN_190)) & mux(_GEN_140, io_wb_resps_0_bits_predicated, ((~_GEN_44) & rob_predicated_9)))
    rob_predicated_9 <= ((~(io_wb_resps_3_valid & _GEN_349)) & mux(_GEN_299, io_wb_resps_2_bits_predicated, _rob_predicated_9_114))
    _rob_predicated_10_115 = ((~(io_wb_resps_1_valid & _GEN_193)) & mux(_GEN_141, io_wb_resps_0_bits_predicated, ((~_GEN_45) & rob_predicated_10)))
    rob_predicated_10 <= ((~(io_wb_resps_3_valid & _GEN_352)) & mux(_GEN_300, io_wb_resps_2_bits_predicated, _rob_predicated_10_115))
    _rob_predicated_11_116 = ((~(io_wb_resps_1_valid & _GEN_196)) & mux(_GEN_142, io_wb_resps_0_bits_predicated, ((~_GEN_46) & rob_predicated_11)))
    rob_predicated_11 <= ((~(io_wb_resps_3_valid & _GEN_355)) & mux(_GEN_301, io_wb_resps_2_bits_predicated, _rob_predicated_11_116))
    _rob_predicated_12_117 = ((~(io_wb_resps_1_valid & _GEN_199)) & mux(_GEN_143, io_wb_resps_0_bits_predicated, ((~_GEN_47) & rob_predicated_12)))
    rob_predicated_12 <= ((~(io_wb_resps_3_valid & _GEN_358)) & mux(_GEN_302, io_wb_resps_2_bits_predicated, _rob_predicated_12_117))
    _rob_predicated_13_118 = ((~(io_wb_resps_1_valid & _GEN_202)) & mux(_GEN_144, io_wb_resps_0_bits_predicated, ((~_GEN_48) & rob_predicated_13)))
    rob_predicated_13 <= ((~(io_wb_resps_3_valid & _GEN_361)) & mux(_GEN_303, io_wb_resps_2_bits_predicated, _rob_predicated_13_118))
    _rob_predicated_14_119 = ((~(io_wb_resps_1_valid & _GEN_205)) & mux(_GEN_145, io_wb_resps_0_bits_predicated, ((~_GEN_49) & rob_predicated_14)))
    rob_predicated_14 <= ((~(io_wb_resps_3_valid & _GEN_364)) & mux(_GEN_304, io_wb_resps_2_bits_predicated, _rob_predicated_14_119))
    _rob_predicated_15_120 = ((~(io_wb_resps_1_valid & _GEN_208)) & mux(_GEN_146, io_wb_resps_0_bits_predicated, ((~_GEN_50) & rob_predicated_15)))
    rob_predicated_15 <= ((~(io_wb_resps_3_valid & _GEN_367)) & mux(_GEN_305, io_wb_resps_2_bits_predicated, _rob_predicated_15_120))
    _rob_predicated_16_121 = ((~(io_wb_resps_1_valid & _GEN_211)) & mux(_GEN_147, io_wb_resps_0_bits_predicated, ((~_GEN_51) & rob_predicated_16)))
    rob_predicated_16 <= ((~(io_wb_resps_3_valid & _GEN_370)) & mux(_GEN_306, io_wb_resps_2_bits_predicated, _rob_predicated_16_121))
    _rob_predicated_17_122 = ((~(io_wb_resps_1_valid & _GEN_214)) & mux(_GEN_148, io_wb_resps_0_bits_predicated, ((~_GEN_52) & rob_predicated_17)))
    rob_predicated_17 <= ((~(io_wb_resps_3_valid & _GEN_373)) & mux(_GEN_307, io_wb_resps_2_bits_predicated, _rob_predicated_17_122))
    _rob_predicated_18_123 = ((~(io_wb_resps_1_valid & _GEN_217)) & mux(_GEN_149, io_wb_resps_0_bits_predicated, ((~_GEN_53) & rob_predicated_18)))
    rob_predicated_18 <= ((~(io_wb_resps_3_valid & _GEN_376)) & mux(_GEN_308, io_wb_resps_2_bits_predicated, _rob_predicated_18_123))
    _rob_predicated_19_124 = ((~(io_wb_resps_1_valid & _GEN_220)) & mux(_GEN_150, io_wb_resps_0_bits_predicated, ((~_GEN_54) & rob_predicated_19)))
    rob_predicated_19 <= ((~(io_wb_resps_3_valid & _GEN_379)) & mux(_GEN_309, io_wb_resps_2_bits_predicated, _rob_predicated_19_124))
    _rob_predicated_20_125 = ((~(io_wb_resps_1_valid & _GEN_223)) & mux(_GEN_151, io_wb_resps_0_bits_predicated, ((~_GEN_55) & rob_predicated_20)))
    rob_predicated_20 <= ((~(io_wb_resps_3_valid & _GEN_382)) & mux(_GEN_310, io_wb_resps_2_bits_predicated, _rob_predicated_20_125))
    _rob_predicated_21_126 = ((~(io_wb_resps_1_valid & _GEN_226)) & mux(_GEN_152, io_wb_resps_0_bits_predicated, ((~_GEN_56) & rob_predicated_21)))
    rob_predicated_21 <= ((~(io_wb_resps_3_valid & _GEN_385)) & mux(_GEN_311, io_wb_resps_2_bits_predicated, _rob_predicated_21_126))
    _rob_predicated_22_127 = ((~(io_wb_resps_1_valid & _GEN_229)) & mux(_GEN_153, io_wb_resps_0_bits_predicated, ((~_GEN_57) & rob_predicated_22)))
    rob_predicated_22 <= ((~(io_wb_resps_3_valid & _GEN_388)) & mux(_GEN_312, io_wb_resps_2_bits_predicated, _rob_predicated_22_127))
    _rob_predicated_23_128 = ((~(io_wb_resps_1_valid & _GEN_232)) & mux(_GEN_154, io_wb_resps_0_bits_predicated, ((~_GEN_58) & rob_predicated_23)))
    rob_predicated_23 <= ((~(io_wb_resps_3_valid & _GEN_391)) & mux(_GEN_313, io_wb_resps_2_bits_predicated, _rob_predicated_23_128))
    _rob_predicated_24_129 = ((~(io_wb_resps_1_valid & _GEN_235)) & mux(_GEN_155, io_wb_resps_0_bits_predicated, ((~_GEN_59) & rob_predicated_24)))
    rob_predicated_24 <= ((~(io_wb_resps_3_valid & _GEN_394)) & mux(_GEN_314, io_wb_resps_2_bits_predicated, _rob_predicated_24_129))
    _rob_predicated_25_130 = ((~(io_wb_resps_1_valid & _GEN_238)) & mux(_GEN_156, io_wb_resps_0_bits_predicated, ((~_GEN_60) & rob_predicated_25)))
    rob_predicated_25 <= ((~(io_wb_resps_3_valid & _GEN_397)) & mux(_GEN_315, io_wb_resps_2_bits_predicated, _rob_predicated_25_130))
    _rob_predicated_26_131 = ((~(io_wb_resps_1_valid & _GEN_241)) & mux(_GEN_157, io_wb_resps_0_bits_predicated, ((~_GEN_61) & rob_predicated_26)))
    rob_predicated_26 <= ((~(io_wb_resps_3_valid & _GEN_400)) & mux(_GEN_316, io_wb_resps_2_bits_predicated, _rob_predicated_26_131))
    _rob_predicated_27_132 = ((~(io_wb_resps_1_valid & _GEN_244)) & mux(_GEN_158, io_wb_resps_0_bits_predicated, ((~_GEN_62) & rob_predicated_27)))
    rob_predicated_27 <= ((~(io_wb_resps_3_valid & _GEN_403)) & mux(_GEN_317, io_wb_resps_2_bits_predicated, _rob_predicated_27_132))
    _rob_predicated_28_133 = ((~(io_wb_resps_1_valid & _GEN_247)) & mux(_GEN_159, io_wb_resps_0_bits_predicated, ((~_GEN_63) & rob_predicated_28)))
    rob_predicated_28 <= ((~(io_wb_resps_3_valid & _GEN_406)) & mux(_GEN_318, io_wb_resps_2_bits_predicated, _rob_predicated_28_133))
    _rob_predicated_29_134 = ((~(io_wb_resps_1_valid & _GEN_250)) & mux(_GEN_160, io_wb_resps_0_bits_predicated, ((~_GEN_64) & rob_predicated_29)))
    rob_predicated_29 <= ((~(io_wb_resps_3_valid & _GEN_409)) & mux(_GEN_319, io_wb_resps_2_bits_predicated, _rob_predicated_29_134))
    _rob_predicated_30_135 = ((~(io_wb_resps_1_valid & _GEN_253)) & mux(_GEN_161, io_wb_resps_0_bits_predicated, ((~_GEN_65) & rob_predicated_30)))
    rob_predicated_30 <= ((~(io_wb_resps_3_valid & _GEN_412)) & mux(_GEN_320, io_wb_resps_2_bits_predicated, _rob_predicated_30_135))
    _rob_predicated_31_136 = ((~(io_wb_resps_1_valid & reduce_and(io_wb_resps_1_bits_uop_rob_idx))) & mux(_GEN_162, io_wb_resps_0_bits_predicated, ((~_GEN_66) & rob_predicated_31)))
    rob_predicated_31 <= ((~(io_wb_resps_3_valid & reduce_and(io_wb_resps_3_bits_uop_rob_idx))) & mux(_GEN_321, io_wb_resps_2_bits_predicated, _rob_predicated_31_136))
    block_commit_REG <= exception_thrown
    block_commit_REG_1 <= exception_thrown
    block_commit_REG_2 <= block_commit_REG_1
    self.REG <= exception_thrown
    self.REG_1 <= self.REG
    self.REG_2 <= exception_thrown
    io_com_load_is_at_rob_head_REG <= ((_GEN_16 >> rob_head)[0] & (~will_commit_0))
  end

  behavior do
    io_commit_rollback_0 <= (rob_state == lit(2, width: 2))
    com_idx <= mux(io_commit_rollback_0, rob_tail, rob_head)
    _GEN <= cat(
      rob_val_31, rob_val_30, rob_val_29, rob_val_28, rob_val_27, rob_val_26, rob_val_25, rob_val_24,
      rob_val_23, rob_val_22, rob_val_21, rob_val_20, rob_val_19, rob_val_18, rob_val_17, rob_val_16,
      rob_val_15, rob_val_14, rob_val_13, rob_val_12, rob_val_11, rob_val_10, rob_val_9, rob_val_8,
      rob_val_7, rob_val_6, rob_val_5, rob_val_4, rob_val_3, rob_val_2, rob_val_1, rob_val_0
    )
    _GEN_0 <= cat(
      rob_bsy_31, rob_bsy_30, rob_bsy_29, rob_bsy_28, rob_bsy_27, rob_bsy_26, rob_bsy_25, rob_bsy_24,
      rob_bsy_23, rob_bsy_22, rob_bsy_21, rob_bsy_20, rob_bsy_19, rob_bsy_18, rob_bsy_17, rob_bsy_16,
      rob_bsy_15, rob_bsy_14, rob_bsy_13, rob_bsy_12, rob_bsy_11, rob_bsy_10, rob_bsy_9, rob_bsy_8,
      rob_bsy_7, rob_bsy_6, rob_bsy_5, rob_bsy_4, rob_bsy_3, rob_bsy_2, rob_bsy_1, rob_bsy_0
    )
    _GEN_1 <= ((io_lxcpt_valid & (io_lxcpt_bits_cause != lit(16, width: 5))) & (~reset))
    _GEN_2 <= cat(
      rob_unsafe_31, rob_unsafe_30, rob_unsafe_29, rob_unsafe_28, rob_unsafe_27, rob_unsafe_26,
      rob_unsafe_25, rob_unsafe_24, rob_unsafe_23, rob_unsafe_22, rob_unsafe_21, rob_unsafe_20,
      rob_unsafe_19, rob_unsafe_18, rob_unsafe_17, rob_unsafe_16, rob_unsafe_15, rob_unsafe_14,
      rob_unsafe_13, rob_unsafe_12, rob_unsafe_11, rob_unsafe_10, rob_unsafe_9, rob_unsafe_8,
      rob_unsafe_7, rob_unsafe_6, rob_unsafe_5, rob_unsafe_4, rob_unsafe_3, rob_unsafe_2,
      rob_unsafe_1, rob_unsafe_0
    )
    rob_head_vals_0 <= (_GEN >> rob_head)[0]
    _GEN_3 <= cat(
      rob_exception_31, rob_exception_30, rob_exception_29, rob_exception_28, rob_exception_27,
      rob_exception_26, rob_exception_25, rob_exception_24, rob_exception_23, rob_exception_22,
      rob_exception_21, rob_exception_20, rob_exception_19, rob_exception_18, rob_exception_17,
      rob_exception_16, rob_exception_15, rob_exception_14, rob_exception_13, rob_exception_12,
      rob_exception_11, rob_exception_10, rob_exception_9, rob_exception_8, rob_exception_7,
      rob_exception_6, rob_exception_5, rob_exception_4, rob_exception_3, rob_exception_2,
      rob_exception_1, rob_exception_0
    )
    can_throw_exception_0 <= (rob_head_vals_0 & (_GEN_3 >> rob_head)[0])
    _GEN_4 <= cat(
      rob_predicated_31, rob_predicated_30, rob_predicated_29, rob_predicated_28, rob_predicated_27,
      rob_predicated_26, rob_predicated_25, rob_predicated_24, rob_predicated_23, rob_predicated_22,
      rob_predicated_21, rob_predicated_20, rob_predicated_19, rob_predicated_18, rob_predicated_17,
      rob_predicated_16, rob_predicated_15, rob_predicated_14, rob_predicated_13, rob_predicated_12,
      rob_predicated_11, rob_predicated_10, rob_predicated_9, rob_predicated_8, rob_predicated_7,
      rob_predicated_6, rob_predicated_5, rob_predicated_4, rob_predicated_3, rob_predicated_2,
      rob_predicated_1, rob_predicated_0
    )
    _GEN_5 <= cat(
      rob_uop_31_uopc, rob_uop_30_uopc, rob_uop_29_uopc, rob_uop_28_uopc, rob_uop_27_uopc,
      rob_uop_26_uopc, rob_uop_25_uopc, rob_uop_24_uopc, rob_uop_23_uopc, rob_uop_22_uopc,
      rob_uop_21_uopc, rob_uop_20_uopc, rob_uop_19_uopc, rob_uop_18_uopc, rob_uop_17_uopc,
      rob_uop_16_uopc, rob_uop_15_uopc, rob_uop_14_uopc, rob_uop_13_uopc, rob_uop_12_uopc,
      rob_uop_11_uopc, rob_uop_10_uopc, rob_uop_9_uopc, rob_uop_8_uopc, rob_uop_7_uopc,
      rob_uop_6_uopc, rob_uop_5_uopc, rob_uop_4_uopc, rob_uop_3_uopc, rob_uop_2_uopc, rob_uop_1_uopc,
      rob_uop_0_uopc
    )
    _GEN_6 <= cat(
      rob_uop_31_is_rvc, rob_uop_30_is_rvc, rob_uop_29_is_rvc, rob_uop_28_is_rvc, rob_uop_27_is_rvc,
      rob_uop_26_is_rvc, rob_uop_25_is_rvc, rob_uop_24_is_rvc, rob_uop_23_is_rvc, rob_uop_22_is_rvc,
      rob_uop_21_is_rvc, rob_uop_20_is_rvc, rob_uop_19_is_rvc, rob_uop_18_is_rvc, rob_uop_17_is_rvc,
      rob_uop_16_is_rvc, rob_uop_15_is_rvc, rob_uop_14_is_rvc, rob_uop_13_is_rvc, rob_uop_12_is_rvc,
      rob_uop_11_is_rvc, rob_uop_10_is_rvc, rob_uop_9_is_rvc, rob_uop_8_is_rvc, rob_uop_7_is_rvc,
      rob_uop_6_is_rvc, rob_uop_5_is_rvc, rob_uop_4_is_rvc, rob_uop_3_is_rvc, rob_uop_2_is_rvc,
      rob_uop_1_is_rvc, rob_uop_0_is_rvc
    )
    _GEN_7 <= cat(
      rob_uop_31_is_br, rob_uop_30_is_br, rob_uop_29_is_br, rob_uop_28_is_br, rob_uop_27_is_br,
      rob_uop_26_is_br, rob_uop_25_is_br, rob_uop_24_is_br, rob_uop_23_is_br, rob_uop_22_is_br,
      rob_uop_21_is_br, rob_uop_20_is_br, rob_uop_19_is_br, rob_uop_18_is_br, rob_uop_17_is_br,
      rob_uop_16_is_br, rob_uop_15_is_br, rob_uop_14_is_br, rob_uop_13_is_br, rob_uop_12_is_br,
      rob_uop_11_is_br, rob_uop_10_is_br, rob_uop_9_is_br, rob_uop_8_is_br, rob_uop_7_is_br,
      rob_uop_6_is_br, rob_uop_5_is_br, rob_uop_4_is_br, rob_uop_3_is_br, rob_uop_2_is_br,
      rob_uop_1_is_br, rob_uop_0_is_br
    )
    _GEN_8 <= cat(
      rob_uop_31_is_jalr, rob_uop_30_is_jalr, rob_uop_29_is_jalr, rob_uop_28_is_jalr,
      rob_uop_27_is_jalr, rob_uop_26_is_jalr, rob_uop_25_is_jalr, rob_uop_24_is_jalr,
      rob_uop_23_is_jalr, rob_uop_22_is_jalr, rob_uop_21_is_jalr, rob_uop_20_is_jalr,
      rob_uop_19_is_jalr, rob_uop_18_is_jalr, rob_uop_17_is_jalr, rob_uop_16_is_jalr,
      rob_uop_15_is_jalr, rob_uop_14_is_jalr, rob_uop_13_is_jalr, rob_uop_12_is_jalr,
      rob_uop_11_is_jalr, rob_uop_10_is_jalr, rob_uop_9_is_jalr, rob_uop_8_is_jalr, rob_uop_7_is_jalr,
      rob_uop_6_is_jalr, rob_uop_5_is_jalr, rob_uop_4_is_jalr, rob_uop_3_is_jalr, rob_uop_2_is_jalr,
      rob_uop_1_is_jalr, rob_uop_0_is_jalr
    )
    _GEN_9 <= cat(
      rob_uop_31_is_jal, rob_uop_30_is_jal, rob_uop_29_is_jal, rob_uop_28_is_jal, rob_uop_27_is_jal,
      rob_uop_26_is_jal, rob_uop_25_is_jal, rob_uop_24_is_jal, rob_uop_23_is_jal, rob_uop_22_is_jal,
      rob_uop_21_is_jal, rob_uop_20_is_jal, rob_uop_19_is_jal, rob_uop_18_is_jal, rob_uop_17_is_jal,
      rob_uop_16_is_jal, rob_uop_15_is_jal, rob_uop_14_is_jal, rob_uop_13_is_jal, rob_uop_12_is_jal,
      rob_uop_11_is_jal, rob_uop_10_is_jal, rob_uop_9_is_jal, rob_uop_8_is_jal, rob_uop_7_is_jal,
      rob_uop_6_is_jal, rob_uop_5_is_jal, rob_uop_4_is_jal, rob_uop_3_is_jal, rob_uop_2_is_jal,
      rob_uop_1_is_jal, rob_uop_0_is_jal
    )
    _GEN_10 <= cat(
      rob_uop_31_ftq_idx, rob_uop_30_ftq_idx, rob_uop_29_ftq_idx, rob_uop_28_ftq_idx,
      rob_uop_27_ftq_idx, rob_uop_26_ftq_idx, rob_uop_25_ftq_idx, rob_uop_24_ftq_idx,
      rob_uop_23_ftq_idx, rob_uop_22_ftq_idx, rob_uop_21_ftq_idx, rob_uop_20_ftq_idx,
      rob_uop_19_ftq_idx, rob_uop_18_ftq_idx, rob_uop_17_ftq_idx, rob_uop_16_ftq_idx,
      rob_uop_15_ftq_idx, rob_uop_14_ftq_idx, rob_uop_13_ftq_idx, rob_uop_12_ftq_idx,
      rob_uop_11_ftq_idx, rob_uop_10_ftq_idx, rob_uop_9_ftq_idx, rob_uop_8_ftq_idx, rob_uop_7_ftq_idx,
      rob_uop_6_ftq_idx, rob_uop_5_ftq_idx, rob_uop_4_ftq_idx, rob_uop_3_ftq_idx, rob_uop_2_ftq_idx,
      rob_uop_1_ftq_idx, rob_uop_0_ftq_idx
    )
    _GEN_11 <= cat(
      rob_uop_31_edge_inst, rob_uop_30_edge_inst, rob_uop_29_edge_inst, rob_uop_28_edge_inst,
      rob_uop_27_edge_inst, rob_uop_26_edge_inst, rob_uop_25_edge_inst, rob_uop_24_edge_inst,
      rob_uop_23_edge_inst, rob_uop_22_edge_inst, rob_uop_21_edge_inst, rob_uop_20_edge_inst,
      rob_uop_19_edge_inst, rob_uop_18_edge_inst, rob_uop_17_edge_inst, rob_uop_16_edge_inst,
      rob_uop_15_edge_inst, rob_uop_14_edge_inst, rob_uop_13_edge_inst, rob_uop_12_edge_inst,
      rob_uop_11_edge_inst, rob_uop_10_edge_inst, rob_uop_9_edge_inst, rob_uop_8_edge_inst,
      rob_uop_7_edge_inst, rob_uop_6_edge_inst, rob_uop_5_edge_inst, rob_uop_4_edge_inst,
      rob_uop_3_edge_inst, rob_uop_2_edge_inst, rob_uop_1_edge_inst, rob_uop_0_edge_inst
    )
    _GEN_12 <= cat(
      rob_uop_31_pc_lob, rob_uop_30_pc_lob, rob_uop_29_pc_lob, rob_uop_28_pc_lob, rob_uop_27_pc_lob,
      rob_uop_26_pc_lob, rob_uop_25_pc_lob, rob_uop_24_pc_lob, rob_uop_23_pc_lob, rob_uop_22_pc_lob,
      rob_uop_21_pc_lob, rob_uop_20_pc_lob, rob_uop_19_pc_lob, rob_uop_18_pc_lob, rob_uop_17_pc_lob,
      rob_uop_16_pc_lob, rob_uop_15_pc_lob, rob_uop_14_pc_lob, rob_uop_13_pc_lob, rob_uop_12_pc_lob,
      rob_uop_11_pc_lob, rob_uop_10_pc_lob, rob_uop_9_pc_lob, rob_uop_8_pc_lob, rob_uop_7_pc_lob,
      rob_uop_6_pc_lob, rob_uop_5_pc_lob, rob_uop_4_pc_lob, rob_uop_3_pc_lob, rob_uop_2_pc_lob,
      rob_uop_1_pc_lob, rob_uop_0_pc_lob
    )
    _GEN_13 <= cat(
      rob_uop_31_pdst, rob_uop_30_pdst, rob_uop_29_pdst, rob_uop_28_pdst, rob_uop_27_pdst,
      rob_uop_26_pdst, rob_uop_25_pdst, rob_uop_24_pdst, rob_uop_23_pdst, rob_uop_22_pdst,
      rob_uop_21_pdst, rob_uop_20_pdst, rob_uop_19_pdst, rob_uop_18_pdst, rob_uop_17_pdst,
      rob_uop_16_pdst, rob_uop_15_pdst, rob_uop_14_pdst, rob_uop_13_pdst, rob_uop_12_pdst,
      rob_uop_11_pdst, rob_uop_10_pdst, rob_uop_9_pdst, rob_uop_8_pdst, rob_uop_7_pdst,
      rob_uop_6_pdst, rob_uop_5_pdst, rob_uop_4_pdst, rob_uop_3_pdst, rob_uop_2_pdst, rob_uop_1_pdst,
      rob_uop_0_pdst
    )
    _GEN_14 <= cat(
      rob_uop_31_stale_pdst, rob_uop_30_stale_pdst, rob_uop_29_stale_pdst, rob_uop_28_stale_pdst,
      rob_uop_27_stale_pdst, rob_uop_26_stale_pdst, rob_uop_25_stale_pdst, rob_uop_24_stale_pdst,
      rob_uop_23_stale_pdst, rob_uop_22_stale_pdst, rob_uop_21_stale_pdst, rob_uop_20_stale_pdst,
      rob_uop_19_stale_pdst, rob_uop_18_stale_pdst, rob_uop_17_stale_pdst, rob_uop_16_stale_pdst,
      rob_uop_15_stale_pdst, rob_uop_14_stale_pdst, rob_uop_13_stale_pdst, rob_uop_12_stale_pdst,
      rob_uop_11_stale_pdst, rob_uop_10_stale_pdst, rob_uop_9_stale_pdst, rob_uop_8_stale_pdst,
      rob_uop_7_stale_pdst, rob_uop_6_stale_pdst, rob_uop_5_stale_pdst, rob_uop_4_stale_pdst,
      rob_uop_3_stale_pdst, rob_uop_2_stale_pdst, rob_uop_1_stale_pdst, rob_uop_0_stale_pdst
    )
    _GEN_15 <= cat(
      rob_uop_31_is_fencei, rob_uop_30_is_fencei, rob_uop_29_is_fencei, rob_uop_28_is_fencei,
      rob_uop_27_is_fencei, rob_uop_26_is_fencei, rob_uop_25_is_fencei, rob_uop_24_is_fencei,
      rob_uop_23_is_fencei, rob_uop_22_is_fencei, rob_uop_21_is_fencei, rob_uop_20_is_fencei,
      rob_uop_19_is_fencei, rob_uop_18_is_fencei, rob_uop_17_is_fencei, rob_uop_16_is_fencei,
      rob_uop_15_is_fencei, rob_uop_14_is_fencei, rob_uop_13_is_fencei, rob_uop_12_is_fencei,
      rob_uop_11_is_fencei, rob_uop_10_is_fencei, rob_uop_9_is_fencei, rob_uop_8_is_fencei,
      rob_uop_7_is_fencei, rob_uop_6_is_fencei, rob_uop_5_is_fencei, rob_uop_4_is_fencei,
      rob_uop_3_is_fencei, rob_uop_2_is_fencei, rob_uop_1_is_fencei, rob_uop_0_is_fencei
    )
    _GEN_16 <= cat(
      rob_uop_31_uses_ldq, rob_uop_30_uses_ldq, rob_uop_29_uses_ldq, rob_uop_28_uses_ldq,
      rob_uop_27_uses_ldq, rob_uop_26_uses_ldq, rob_uop_25_uses_ldq, rob_uop_24_uses_ldq,
      rob_uop_23_uses_ldq, rob_uop_22_uses_ldq, rob_uop_21_uses_ldq, rob_uop_20_uses_ldq,
      rob_uop_19_uses_ldq, rob_uop_18_uses_ldq, rob_uop_17_uses_ldq, rob_uop_16_uses_ldq,
      rob_uop_15_uses_ldq, rob_uop_14_uses_ldq, rob_uop_13_uses_ldq, rob_uop_12_uses_ldq,
      rob_uop_11_uses_ldq, rob_uop_10_uses_ldq, rob_uop_9_uses_ldq, rob_uop_8_uses_ldq,
      rob_uop_7_uses_ldq, rob_uop_6_uses_ldq, rob_uop_5_uses_ldq, rob_uop_4_uses_ldq,
      rob_uop_3_uses_ldq, rob_uop_2_uses_ldq, rob_uop_1_uses_ldq, rob_uop_0_uses_ldq
    )
    _GEN_17 <= cat(
      rob_uop_31_uses_stq, rob_uop_30_uses_stq, rob_uop_29_uses_stq, rob_uop_28_uses_stq,
      rob_uop_27_uses_stq, rob_uop_26_uses_stq, rob_uop_25_uses_stq, rob_uop_24_uses_stq,
      rob_uop_23_uses_stq, rob_uop_22_uses_stq, rob_uop_21_uses_stq, rob_uop_20_uses_stq,
      rob_uop_19_uses_stq, rob_uop_18_uses_stq, rob_uop_17_uses_stq, rob_uop_16_uses_stq,
      rob_uop_15_uses_stq, rob_uop_14_uses_stq, rob_uop_13_uses_stq, rob_uop_12_uses_stq,
      rob_uop_11_uses_stq, rob_uop_10_uses_stq, rob_uop_9_uses_stq, rob_uop_8_uses_stq,
      rob_uop_7_uses_stq, rob_uop_6_uses_stq, rob_uop_5_uses_stq, rob_uop_4_uses_stq,
      rob_uop_3_uses_stq, rob_uop_2_uses_stq, rob_uop_1_uses_stq, rob_uop_0_uses_stq
    )
    _GEN_18 <= cat(
      rob_uop_31_is_sys_pc2epc, rob_uop_30_is_sys_pc2epc, rob_uop_29_is_sys_pc2epc,
      rob_uop_28_is_sys_pc2epc, rob_uop_27_is_sys_pc2epc, rob_uop_26_is_sys_pc2epc,
      rob_uop_25_is_sys_pc2epc, rob_uop_24_is_sys_pc2epc, rob_uop_23_is_sys_pc2epc,
      rob_uop_22_is_sys_pc2epc, rob_uop_21_is_sys_pc2epc, rob_uop_20_is_sys_pc2epc,
      rob_uop_19_is_sys_pc2epc, rob_uop_18_is_sys_pc2epc, rob_uop_17_is_sys_pc2epc,
      rob_uop_16_is_sys_pc2epc, rob_uop_15_is_sys_pc2epc, rob_uop_14_is_sys_pc2epc,
      rob_uop_13_is_sys_pc2epc, rob_uop_12_is_sys_pc2epc, rob_uop_11_is_sys_pc2epc,
      rob_uop_10_is_sys_pc2epc, rob_uop_9_is_sys_pc2epc, rob_uop_8_is_sys_pc2epc,
      rob_uop_7_is_sys_pc2epc, rob_uop_6_is_sys_pc2epc, rob_uop_5_is_sys_pc2epc,
      rob_uop_4_is_sys_pc2epc, rob_uop_3_is_sys_pc2epc, rob_uop_2_is_sys_pc2epc,
      rob_uop_1_is_sys_pc2epc, rob_uop_0_is_sys_pc2epc
    )
    _GEN_19 <= cat(
      rob_uop_31_flush_on_commit, rob_uop_30_flush_on_commit, rob_uop_29_flush_on_commit,
      rob_uop_28_flush_on_commit, rob_uop_27_flush_on_commit, rob_uop_26_flush_on_commit,
      rob_uop_25_flush_on_commit, rob_uop_24_flush_on_commit, rob_uop_23_flush_on_commit,
      rob_uop_22_flush_on_commit, rob_uop_21_flush_on_commit, rob_uop_20_flush_on_commit,
      rob_uop_19_flush_on_commit, rob_uop_18_flush_on_commit, rob_uop_17_flush_on_commit,
      rob_uop_16_flush_on_commit, rob_uop_15_flush_on_commit, rob_uop_14_flush_on_commit,
      rob_uop_13_flush_on_commit, rob_uop_12_flush_on_commit, rob_uop_11_flush_on_commit,
      rob_uop_10_flush_on_commit, rob_uop_9_flush_on_commit, rob_uop_8_flush_on_commit,
      rob_uop_7_flush_on_commit, rob_uop_6_flush_on_commit, rob_uop_5_flush_on_commit,
      rob_uop_4_flush_on_commit, rob_uop_3_flush_on_commit, rob_uop_2_flush_on_commit,
      rob_uop_1_flush_on_commit, rob_uop_0_flush_on_commit
    )
    _GEN_20 <= cat(
      rob_uop_31_ldst, rob_uop_30_ldst, rob_uop_29_ldst, rob_uop_28_ldst, rob_uop_27_ldst,
      rob_uop_26_ldst, rob_uop_25_ldst, rob_uop_24_ldst, rob_uop_23_ldst, rob_uop_22_ldst,
      rob_uop_21_ldst, rob_uop_20_ldst, rob_uop_19_ldst, rob_uop_18_ldst, rob_uop_17_ldst,
      rob_uop_16_ldst, rob_uop_15_ldst, rob_uop_14_ldst, rob_uop_13_ldst, rob_uop_12_ldst,
      rob_uop_11_ldst, rob_uop_10_ldst, rob_uop_9_ldst, rob_uop_8_ldst, rob_uop_7_ldst,
      rob_uop_6_ldst, rob_uop_5_ldst, rob_uop_4_ldst, rob_uop_3_ldst, rob_uop_2_ldst, rob_uop_1_ldst,
      rob_uop_0_ldst
    )
    _GEN_21 <= cat(
      rob_uop_31_ldst_val, rob_uop_30_ldst_val, rob_uop_29_ldst_val, rob_uop_28_ldst_val,
      rob_uop_27_ldst_val, rob_uop_26_ldst_val, rob_uop_25_ldst_val, rob_uop_24_ldst_val,
      rob_uop_23_ldst_val, rob_uop_22_ldst_val, rob_uop_21_ldst_val, rob_uop_20_ldst_val,
      rob_uop_19_ldst_val, rob_uop_18_ldst_val, rob_uop_17_ldst_val, rob_uop_16_ldst_val,
      rob_uop_15_ldst_val, rob_uop_14_ldst_val, rob_uop_13_ldst_val, rob_uop_12_ldst_val,
      rob_uop_11_ldst_val, rob_uop_10_ldst_val, rob_uop_9_ldst_val, rob_uop_8_ldst_val,
      rob_uop_7_ldst_val, rob_uop_6_ldst_val, rob_uop_5_ldst_val, rob_uop_4_ldst_val,
      rob_uop_3_ldst_val, rob_uop_2_ldst_val, rob_uop_1_ldst_val, rob_uop_0_ldst_val
    )
    _GEN_22 <= cat(
      rob_uop_31_dst_rtype, rob_uop_30_dst_rtype, rob_uop_29_dst_rtype, rob_uop_28_dst_rtype,
      rob_uop_27_dst_rtype, rob_uop_26_dst_rtype, rob_uop_25_dst_rtype, rob_uop_24_dst_rtype,
      rob_uop_23_dst_rtype, rob_uop_22_dst_rtype, rob_uop_21_dst_rtype, rob_uop_20_dst_rtype,
      rob_uop_19_dst_rtype, rob_uop_18_dst_rtype, rob_uop_17_dst_rtype, rob_uop_16_dst_rtype,
      rob_uop_15_dst_rtype, rob_uop_14_dst_rtype, rob_uop_13_dst_rtype, rob_uop_12_dst_rtype,
      rob_uop_11_dst_rtype, rob_uop_10_dst_rtype, rob_uop_9_dst_rtype, rob_uop_8_dst_rtype,
      rob_uop_7_dst_rtype, rob_uop_6_dst_rtype, rob_uop_5_dst_rtype, rob_uop_4_dst_rtype,
      rob_uop_3_dst_rtype, rob_uop_2_dst_rtype, rob_uop_1_dst_rtype, rob_uop_0_dst_rtype
    )
    _GEN_23 <= cat(
      rob_uop_31_fp_val, rob_uop_30_fp_val, rob_uop_29_fp_val, rob_uop_28_fp_val, rob_uop_27_fp_val,
      rob_uop_26_fp_val, rob_uop_25_fp_val, rob_uop_24_fp_val, rob_uop_23_fp_val, rob_uop_22_fp_val,
      rob_uop_21_fp_val, rob_uop_20_fp_val, rob_uop_19_fp_val, rob_uop_18_fp_val, rob_uop_17_fp_val,
      rob_uop_16_fp_val, rob_uop_15_fp_val, rob_uop_14_fp_val, rob_uop_13_fp_val, rob_uop_12_fp_val,
      rob_uop_11_fp_val, rob_uop_10_fp_val, rob_uop_9_fp_val, rob_uop_8_fp_val, rob_uop_7_fp_val,
      rob_uop_6_fp_val, rob_uop_5_fp_val, rob_uop_4_fp_val, rob_uop_3_fp_val, rob_uop_2_fp_val,
      rob_uop_1_fp_val, rob_uop_0_fp_val
    )
    _GEN_24 <= cat(
      rob_uop_31_debug_fsrc, rob_uop_30_debug_fsrc, rob_uop_29_debug_fsrc, rob_uop_28_debug_fsrc,
      rob_uop_27_debug_fsrc, rob_uop_26_debug_fsrc, rob_uop_25_debug_fsrc, rob_uop_24_debug_fsrc,
      rob_uop_23_debug_fsrc, rob_uop_22_debug_fsrc, rob_uop_21_debug_fsrc, rob_uop_20_debug_fsrc,
      rob_uop_19_debug_fsrc, rob_uop_18_debug_fsrc, rob_uop_17_debug_fsrc, rob_uop_16_debug_fsrc,
      rob_uop_15_debug_fsrc, rob_uop_14_debug_fsrc, rob_uop_13_debug_fsrc, rob_uop_12_debug_fsrc,
      rob_uop_11_debug_fsrc, rob_uop_10_debug_fsrc, rob_uop_9_debug_fsrc, rob_uop_8_debug_fsrc,
      rob_uop_7_debug_fsrc, rob_uop_6_debug_fsrc, rob_uop_5_debug_fsrc, rob_uop_4_debug_fsrc,
      rob_uop_3_debug_fsrc, rob_uop_2_debug_fsrc, rob_uop_1_debug_fsrc, rob_uop_0_debug_fsrc
    )
    rbk_row <= (io_commit_rollback_0 & (~full))
    io_commit_rbk_valids_0_0 <= (rbk_row & (_GEN >> com_idx)[0])
    _GEN_25 <= cat(
      rob_fflags_0_31, rob_fflags_0_30, rob_fflags_0_29, rob_fflags_0_28, rob_fflags_0_27,
      rob_fflags_0_26, rob_fflags_0_25, rob_fflags_0_24, rob_fflags_0_23, rob_fflags_0_22,
      rob_fflags_0_21, rob_fflags_0_20, rob_fflags_0_19, rob_fflags_0_18, rob_fflags_0_17,
      rob_fflags_0_16, rob_fflags_0_15, rob_fflags_0_14, rob_fflags_0_13, rob_fflags_0_12,
      rob_fflags_0_11, rob_fflags_0_10, rob_fflags_0_9, rob_fflags_0_8, rob_fflags_0_7,
      rob_fflags_0_6, rob_fflags_0_5, rob_fflags_0_4, rob_fflags_0_3, rob_fflags_0_2, rob_fflags_0_1,
      rob_fflags_0_0
    )
    rob_head_fflags_0 <= (_GEN_25 >> (rob_head.resize(9) * lit(5, width: 9)).resize(9))[4..0]
    block_commit <= ((((rob_state != lit(1, width: 2)) & (rob_state != lit(3, width: 2))) | block_commit_REG) | block_commit_REG_2)
    exception_thrown <= (can_throw_exception_0 & (~block_commit))
    will_commit_0 <= ((((rob_head_vals_0 & (~(_GEN_0 >> rob_head)[0])) & (~io_csr_stall)) & (~can_throw_exception_0)) & (~block_commit))
    is_mini_exception <= ((r_xcpt_uop_exc_cause == lit(16, width: 64)) | (r_xcpt_uop_exc_cause == lit(17, width: 64)))
    flush_commit_mask_0 <= (will_commit_0 & (_GEN_19 >> com_idx)[0])
    flush_val <= (exception_thrown | flush_commit_mask_0)
    _fflags_val_0_T <= (will_commit_0 & (_GEN_23 >> com_idx)[0])
    fflags_val_0 <= (_fflags_val_0_T & (~(_GEN_17 >> com_idx)[0]))
    _empty_T <= (rob_head == rob_tail)
    finished_committing_row <= ((will_commit_0 & (will_commit_0 ^ (~rob_head_vals_0))) & (~((r_partial_row & _empty_T) & (~maybe_full))))
    _io_ready_T <= (rob_state == lit(1, width: 2))
    _GEN_30 <= (io_commit_rollback_0 & ((rob_tail != rob_head) | maybe_full))
    rob_deq <= (_GEN_30 | finished_committing_row)
    full <= (_empty_T & maybe_full)
    empty <= (_empty_T & (~rob_head_vals_0))
    do_inc_row <= ((~((_GEN >> rob_pnr)[0] & ((_GEN_2 >> rob_pnr)[0] | (_GEN_3 >> rob_pnr)[0]))) & ((rob_pnr != rob_tail) | (full & (~pnr_maybe_at_tail))))
    _GEN_31 <= ((io_commit_rollback_0 & _empty_T) & (~maybe_full))
    _GEN_32 <= (io_enq_valids_0 & (~io_enq_partial_stall))
    _GEN_33 <= mux(empty, lit(1, width: 2), rob_state)
    __gen_34_137 = mux(self.REG_1, lit(2, width: 2), mux((io_enq_valids_0 & io_enq_uops_0_is_unique), lit(3, width: 2), rob_state))
    _GEN_34 <= cat(mux(self.REG_2, lit(2, width: 2), _GEN_33), _GEN_33, __gen_34_137, lit(1, width: 2))
    _GEN_35 <= (io_enq_valids_0 & (rob_tail == lit(0, width: 5)))
    _GEN_36 <= (io_enq_valids_0 & (rob_tail == lit(1, width: 5)))
    _GEN_37 <= (io_enq_valids_0 & (rob_tail == lit(2, width: 5)))
    _GEN_38 <= (io_enq_valids_0 & (rob_tail == lit(3, width: 5)))
    _GEN_39 <= (io_enq_valids_0 & (rob_tail == lit(4, width: 5)))
    _GEN_40 <= (io_enq_valids_0 & (rob_tail == lit(5, width: 5)))
    _GEN_41 <= (io_enq_valids_0 & (rob_tail == lit(6, width: 5)))
    _GEN_42 <= (io_enq_valids_0 & (rob_tail == lit(7, width: 5)))
    _GEN_43 <= (io_enq_valids_0 & (rob_tail == lit(8, width: 5)))
    _GEN_44 <= (io_enq_valids_0 & (rob_tail == lit(9, width: 5)))
    _GEN_45 <= (io_enq_valids_0 & (rob_tail == lit(10, width: 5)))
    _GEN_46 <= (io_enq_valids_0 & (rob_tail == lit(11, width: 5)))
    _GEN_47 <= (io_enq_valids_0 & (rob_tail == lit(12, width: 5)))
    _GEN_48 <= (io_enq_valids_0 & (rob_tail == lit(13, width: 5)))
    _GEN_49 <= (io_enq_valids_0 & (rob_tail == lit(14, width: 5)))
    _GEN_50 <= (io_enq_valids_0 & (rob_tail == lit(15, width: 5)))
    _GEN_51 <= (io_enq_valids_0 & (rob_tail == lit(16, width: 5)))
    _GEN_52 <= (io_enq_valids_0 & (rob_tail == lit(17, width: 5)))
    _GEN_53 <= (io_enq_valids_0 & (rob_tail == lit(18, width: 5)))
    _GEN_54 <= (io_enq_valids_0 & (rob_tail == lit(19, width: 5)))
    _GEN_55 <= (io_enq_valids_0 & (rob_tail == lit(20, width: 5)))
    _GEN_56 <= (io_enq_valids_0 & (rob_tail == lit(21, width: 5)))
    _GEN_57 <= (io_enq_valids_0 & (rob_tail == lit(22, width: 5)))
    _GEN_58 <= (io_enq_valids_0 & (rob_tail == lit(23, width: 5)))
    _GEN_59 <= (io_enq_valids_0 & (rob_tail == lit(24, width: 5)))
    _GEN_60 <= (io_enq_valids_0 & (rob_tail == lit(25, width: 5)))
    _GEN_61 <= (io_enq_valids_0 & (rob_tail == lit(26, width: 5)))
    _GEN_62 <= (io_enq_valids_0 & (rob_tail == lit(27, width: 5)))
    _GEN_63 <= (io_enq_valids_0 & (rob_tail == lit(28, width: 5)))
    _GEN_64 <= (io_enq_valids_0 & (rob_tail == lit(29, width: 5)))
    _GEN_65 <= (io_enq_valids_0 & (rob_tail == lit(30, width: 5)))
    _GEN_66 <= (io_enq_valids_0 & reduce_and(rob_tail))
    _rob_bsy_T <= (io_enq_uops_0_is_fence | io_enq_uops_0_is_fencei)
    _GEN_67 <= mux(_GEN_35, (~_rob_bsy_T), rob_bsy_0)
    _GEN_68 <= mux(_GEN_36, (~_rob_bsy_T), rob_bsy_1)
    _GEN_69 <= mux(_GEN_37, (~_rob_bsy_T), rob_bsy_2)
    _GEN_70 <= mux(_GEN_38, (~_rob_bsy_T), rob_bsy_3)
    _GEN_71 <= mux(_GEN_39, (~_rob_bsy_T), rob_bsy_4)
    _GEN_72 <= mux(_GEN_40, (~_rob_bsy_T), rob_bsy_5)
    _GEN_73 <= mux(_GEN_41, (~_rob_bsy_T), rob_bsy_6)
    _GEN_74 <= mux(_GEN_42, (~_rob_bsy_T), rob_bsy_7)
    _GEN_75 <= mux(_GEN_43, (~_rob_bsy_T), rob_bsy_8)
    _GEN_76 <= mux(_GEN_44, (~_rob_bsy_T), rob_bsy_9)
    _GEN_77 <= mux(_GEN_45, (~_rob_bsy_T), rob_bsy_10)
    _GEN_78 <= mux(_GEN_46, (~_rob_bsy_T), rob_bsy_11)
    _GEN_79 <= mux(_GEN_47, (~_rob_bsy_T), rob_bsy_12)
    _GEN_80 <= mux(_GEN_48, (~_rob_bsy_T), rob_bsy_13)
    _GEN_81 <= mux(_GEN_49, (~_rob_bsy_T), rob_bsy_14)
    _GEN_82 <= mux(_GEN_50, (~_rob_bsy_T), rob_bsy_15)
    _GEN_83 <= mux(_GEN_51, (~_rob_bsy_T), rob_bsy_16)
    _GEN_84 <= mux(_GEN_52, (~_rob_bsy_T), rob_bsy_17)
    _GEN_85 <= mux(_GEN_53, (~_rob_bsy_T), rob_bsy_18)
    _GEN_86 <= mux(_GEN_54, (~_rob_bsy_T), rob_bsy_19)
    _GEN_87 <= mux(_GEN_55, (~_rob_bsy_T), rob_bsy_20)
    _GEN_88 <= mux(_GEN_56, (~_rob_bsy_T), rob_bsy_21)
    _GEN_89 <= mux(_GEN_57, (~_rob_bsy_T), rob_bsy_22)
    _GEN_90 <= mux(_GEN_58, (~_rob_bsy_T), rob_bsy_23)
    _GEN_91 <= mux(_GEN_59, (~_rob_bsy_T), rob_bsy_24)
    _GEN_92 <= mux(_GEN_60, (~_rob_bsy_T), rob_bsy_25)
    _GEN_93 <= mux(_GEN_61, (~_rob_bsy_T), rob_bsy_26)
    _GEN_94 <= mux(_GEN_62, (~_rob_bsy_T), rob_bsy_27)
    _GEN_95 <= mux(_GEN_63, (~_rob_bsy_T), rob_bsy_28)
    _GEN_96 <= mux(_GEN_64, (~_rob_bsy_T), rob_bsy_29)
    _GEN_97 <= mux(_GEN_65, (~_rob_bsy_T), rob_bsy_30)
    _GEN_98 <= mux(_GEN_66, (~_rob_bsy_T), rob_bsy_31)
    __rob_unsafe_t_4_138 = ((io_enq_uops_0_uses_ldq | (io_enq_uops_0_uses_stq & (~io_enq_uops_0_is_fence))) | io_enq_uops_0_is_br)
    _rob_unsafe_T_4 <= (__rob_unsafe_t_4_138 | io_enq_uops_0_is_jalr)
    _GEN_99 <= mux(_GEN_35, _rob_unsafe_T_4, rob_unsafe_0)
    _GEN_100 <= mux(_GEN_36, _rob_unsafe_T_4, rob_unsafe_1)
    _GEN_101 <= mux(_GEN_37, _rob_unsafe_T_4, rob_unsafe_2)
    _GEN_102 <= mux(_GEN_38, _rob_unsafe_T_4, rob_unsafe_3)
    _GEN_103 <= mux(_GEN_39, _rob_unsafe_T_4, rob_unsafe_4)
    _GEN_104 <= mux(_GEN_40, _rob_unsafe_T_4, rob_unsafe_5)
    _GEN_105 <= mux(_GEN_41, _rob_unsafe_T_4, rob_unsafe_6)
    _GEN_106 <= mux(_GEN_42, _rob_unsafe_T_4, rob_unsafe_7)
    _GEN_107 <= mux(_GEN_43, _rob_unsafe_T_4, rob_unsafe_8)
    _GEN_108 <= mux(_GEN_44, _rob_unsafe_T_4, rob_unsafe_9)
    _GEN_109 <= mux(_GEN_45, _rob_unsafe_T_4, rob_unsafe_10)
    _GEN_110 <= mux(_GEN_46, _rob_unsafe_T_4, rob_unsafe_11)
    _GEN_111 <= mux(_GEN_47, _rob_unsafe_T_4, rob_unsafe_12)
    _GEN_112 <= mux(_GEN_48, _rob_unsafe_T_4, rob_unsafe_13)
    _GEN_113 <= mux(_GEN_49, _rob_unsafe_T_4, rob_unsafe_14)
    _GEN_114 <= mux(_GEN_50, _rob_unsafe_T_4, rob_unsafe_15)
    _GEN_115 <= mux(_GEN_51, _rob_unsafe_T_4, rob_unsafe_16)
    _GEN_116 <= mux(_GEN_52, _rob_unsafe_T_4, rob_unsafe_17)
    _GEN_117 <= mux(_GEN_53, _rob_unsafe_T_4, rob_unsafe_18)
    _GEN_118 <= mux(_GEN_54, _rob_unsafe_T_4, rob_unsafe_19)
    _GEN_119 <= mux(_GEN_55, _rob_unsafe_T_4, rob_unsafe_20)
    _GEN_120 <= mux(_GEN_56, _rob_unsafe_T_4, rob_unsafe_21)
    _GEN_121 <= mux(_GEN_57, _rob_unsafe_T_4, rob_unsafe_22)
    _GEN_122 <= mux(_GEN_58, _rob_unsafe_T_4, rob_unsafe_23)
    _GEN_123 <= mux(_GEN_59, _rob_unsafe_T_4, rob_unsafe_24)
    _GEN_124 <= mux(_GEN_60, _rob_unsafe_T_4, rob_unsafe_25)
    _GEN_125 <= mux(_GEN_61, _rob_unsafe_T_4, rob_unsafe_26)
    _GEN_126 <= mux(_GEN_62, _rob_unsafe_T_4, rob_unsafe_27)
    _GEN_127 <= mux(_GEN_63, _rob_unsafe_T_4, rob_unsafe_28)
    _GEN_128 <= mux(_GEN_64, _rob_unsafe_T_4, rob_unsafe_29)
    _GEN_129 <= mux(_GEN_65, _rob_unsafe_T_4, rob_unsafe_30)
    _GEN_130 <= mux(_GEN_66, _rob_unsafe_T_4, rob_unsafe_31)
    _GEN_131 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(0, width: 5)))
    _GEN_132 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(1, width: 5)))
    _GEN_133 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(2, width: 5)))
    _GEN_134 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(3, width: 5)))
    _GEN_135 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(4, width: 5)))
    _GEN_136 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(5, width: 5)))
    _GEN_137 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(6, width: 5)))
    _GEN_138 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(7, width: 5)))
    _GEN_139 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(8, width: 5)))
    _GEN_140 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(9, width: 5)))
    _GEN_141 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(10, width: 5)))
    _GEN_142 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(11, width: 5)))
    _GEN_143 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(12, width: 5)))
    _GEN_144 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(13, width: 5)))
    _GEN_145 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(14, width: 5)))
    _GEN_146 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(15, width: 5)))
    _GEN_147 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(16, width: 5)))
    _GEN_148 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(17, width: 5)))
    _GEN_149 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(18, width: 5)))
    _GEN_150 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(19, width: 5)))
    _GEN_151 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(20, width: 5)))
    _GEN_152 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(21, width: 5)))
    _GEN_153 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(22, width: 5)))
    _GEN_154 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(23, width: 5)))
    _GEN_155 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(24, width: 5)))
    _GEN_156 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(25, width: 5)))
    _GEN_157 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(26, width: 5)))
    _GEN_158 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(27, width: 5)))
    _GEN_159 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(28, width: 5)))
    _GEN_160 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(29, width: 5)))
    _GEN_161 <= (io_wb_resps_0_valid & (io_wb_resps_0_bits_uop_rob_idx == lit(30, width: 5)))
    _GEN_162 <= (io_wb_resps_0_valid & reduce_and(io_wb_resps_0_bits_uop_rob_idx))
    _GEN_163 <= (io_wb_resps_1_bits_uop_rob_idx == lit(0, width: 5))
    _GEN_164 <= (_GEN_163 | _GEN_131)
    _GEN_165 <= mux(io_wb_resps_1_valid, ((~_GEN_164) & _GEN_67), ((~_GEN_131) & _GEN_67))
    _GEN_166 <= (io_wb_resps_1_bits_uop_rob_idx == lit(1, width: 5))
    _GEN_167 <= (_GEN_166 | _GEN_132)
    _GEN_168 <= mux(io_wb_resps_1_valid, ((~_GEN_167) & _GEN_68), ((~_GEN_132) & _GEN_68))
    _GEN_169 <= (io_wb_resps_1_bits_uop_rob_idx == lit(2, width: 5))
    _GEN_170 <= (_GEN_169 | _GEN_133)
    _GEN_171 <= mux(io_wb_resps_1_valid, ((~_GEN_170) & _GEN_69), ((~_GEN_133) & _GEN_69))
    _GEN_172 <= (io_wb_resps_1_bits_uop_rob_idx == lit(3, width: 5))
    _GEN_173 <= (_GEN_172 | _GEN_134)
    _GEN_174 <= mux(io_wb_resps_1_valid, ((~_GEN_173) & _GEN_70), ((~_GEN_134) & _GEN_70))
    _GEN_175 <= (io_wb_resps_1_bits_uop_rob_idx == lit(4, width: 5))
    _GEN_176 <= (_GEN_175 | _GEN_135)
    _GEN_177 <= mux(io_wb_resps_1_valid, ((~_GEN_176) & _GEN_71), ((~_GEN_135) & _GEN_71))
    _GEN_178 <= (io_wb_resps_1_bits_uop_rob_idx == lit(5, width: 5))
    _GEN_179 <= (_GEN_178 | _GEN_136)
    _GEN_180 <= mux(io_wb_resps_1_valid, ((~_GEN_179) & _GEN_72), ((~_GEN_136) & _GEN_72))
    _GEN_181 <= (io_wb_resps_1_bits_uop_rob_idx == lit(6, width: 5))
    _GEN_182 <= (_GEN_181 | _GEN_137)
    _GEN_183 <= mux(io_wb_resps_1_valid, ((~_GEN_182) & _GEN_73), ((~_GEN_137) & _GEN_73))
    _GEN_184 <= (io_wb_resps_1_bits_uop_rob_idx == lit(7, width: 5))
    _GEN_185 <= (_GEN_184 | _GEN_138)
    _GEN_186 <= mux(io_wb_resps_1_valid, ((~_GEN_185) & _GEN_74), ((~_GEN_138) & _GEN_74))
    _GEN_187 <= (io_wb_resps_1_bits_uop_rob_idx == lit(8, width: 5))
    _GEN_188 <= (_GEN_187 | _GEN_139)
    _GEN_189 <= mux(io_wb_resps_1_valid, ((~_GEN_188) & _GEN_75), ((~_GEN_139) & _GEN_75))
    _GEN_190 <= (io_wb_resps_1_bits_uop_rob_idx == lit(9, width: 5))
    _GEN_191 <= (_GEN_190 | _GEN_140)
    _GEN_192 <= mux(io_wb_resps_1_valid, ((~_GEN_191) & _GEN_76), ((~_GEN_140) & _GEN_76))
    _GEN_193 <= (io_wb_resps_1_bits_uop_rob_idx == lit(10, width: 5))
    _GEN_194 <= (_GEN_193 | _GEN_141)
    _GEN_195 <= mux(io_wb_resps_1_valid, ((~_GEN_194) & _GEN_77), ((~_GEN_141) & _GEN_77))
    _GEN_196 <= (io_wb_resps_1_bits_uop_rob_idx == lit(11, width: 5))
    _GEN_197 <= (_GEN_196 | _GEN_142)
    _GEN_198 <= mux(io_wb_resps_1_valid, ((~_GEN_197) & _GEN_78), ((~_GEN_142) & _GEN_78))
    _GEN_199 <= (io_wb_resps_1_bits_uop_rob_idx == lit(12, width: 5))
    _GEN_200 <= (_GEN_199 | _GEN_143)
    _GEN_201 <= mux(io_wb_resps_1_valid, ((~_GEN_200) & _GEN_79), ((~_GEN_143) & _GEN_79))
    _GEN_202 <= (io_wb_resps_1_bits_uop_rob_idx == lit(13, width: 5))
    _GEN_203 <= (_GEN_202 | _GEN_144)
    _GEN_204 <= mux(io_wb_resps_1_valid, ((~_GEN_203) & _GEN_80), ((~_GEN_144) & _GEN_80))
    _GEN_205 <= (io_wb_resps_1_bits_uop_rob_idx == lit(14, width: 5))
    _GEN_206 <= (_GEN_205 | _GEN_145)
    _GEN_207 <= mux(io_wb_resps_1_valid, ((~_GEN_206) & _GEN_81), ((~_GEN_145) & _GEN_81))
    _GEN_208 <= (io_wb_resps_1_bits_uop_rob_idx == lit(15, width: 5))
    _GEN_209 <= (_GEN_208 | _GEN_146)
    _GEN_210 <= mux(io_wb_resps_1_valid, ((~_GEN_209) & _GEN_82), ((~_GEN_146) & _GEN_82))
    _GEN_211 <= (io_wb_resps_1_bits_uop_rob_idx == lit(16, width: 5))
    _GEN_212 <= (_GEN_211 | _GEN_147)
    _GEN_213 <= mux(io_wb_resps_1_valid, ((~_GEN_212) & _GEN_83), ((~_GEN_147) & _GEN_83))
    _GEN_214 <= (io_wb_resps_1_bits_uop_rob_idx == lit(17, width: 5))
    _GEN_215 <= (_GEN_214 | _GEN_148)
    _GEN_216 <= mux(io_wb_resps_1_valid, ((~_GEN_215) & _GEN_84), ((~_GEN_148) & _GEN_84))
    _GEN_217 <= (io_wb_resps_1_bits_uop_rob_idx == lit(18, width: 5))
    _GEN_218 <= (_GEN_217 | _GEN_149)
    _GEN_219 <= mux(io_wb_resps_1_valid, ((~_GEN_218) & _GEN_85), ((~_GEN_149) & _GEN_85))
    _GEN_220 <= (io_wb_resps_1_bits_uop_rob_idx == lit(19, width: 5))
    _GEN_221 <= (_GEN_220 | _GEN_150)
    _GEN_222 <= mux(io_wb_resps_1_valid, ((~_GEN_221) & _GEN_86), ((~_GEN_150) & _GEN_86))
    _GEN_223 <= (io_wb_resps_1_bits_uop_rob_idx == lit(20, width: 5))
    _GEN_224 <= (_GEN_223 | _GEN_151)
    _GEN_225 <= mux(io_wb_resps_1_valid, ((~_GEN_224) & _GEN_87), ((~_GEN_151) & _GEN_87))
    _GEN_226 <= (io_wb_resps_1_bits_uop_rob_idx == lit(21, width: 5))
    _GEN_227 <= (_GEN_226 | _GEN_152)
    _GEN_228 <= mux(io_wb_resps_1_valid, ((~_GEN_227) & _GEN_88), ((~_GEN_152) & _GEN_88))
    _GEN_229 <= (io_wb_resps_1_bits_uop_rob_idx == lit(22, width: 5))
    _GEN_230 <= (_GEN_229 | _GEN_153)
    _GEN_231 <= mux(io_wb_resps_1_valid, ((~_GEN_230) & _GEN_89), ((~_GEN_153) & _GEN_89))
    _GEN_232 <= (io_wb_resps_1_bits_uop_rob_idx == lit(23, width: 5))
    _GEN_233 <= (_GEN_232 | _GEN_154)
    _GEN_234 <= mux(io_wb_resps_1_valid, ((~_GEN_233) & _GEN_90), ((~_GEN_154) & _GEN_90))
    _GEN_235 <= (io_wb_resps_1_bits_uop_rob_idx == lit(24, width: 5))
    _GEN_236 <= (_GEN_235 | _GEN_155)
    _GEN_237 <= mux(io_wb_resps_1_valid, ((~_GEN_236) & _GEN_91), ((~_GEN_155) & _GEN_91))
    _GEN_238 <= (io_wb_resps_1_bits_uop_rob_idx == lit(25, width: 5))
    _GEN_239 <= (_GEN_238 | _GEN_156)
    _GEN_240 <= mux(io_wb_resps_1_valid, ((~_GEN_239) & _GEN_92), ((~_GEN_156) & _GEN_92))
    _GEN_241 <= (io_wb_resps_1_bits_uop_rob_idx == lit(26, width: 5))
    _GEN_242 <= (_GEN_241 | _GEN_157)
    _GEN_243 <= mux(io_wb_resps_1_valid, ((~_GEN_242) & _GEN_93), ((~_GEN_157) & _GEN_93))
    _GEN_244 <= (io_wb_resps_1_bits_uop_rob_idx == lit(27, width: 5))
    _GEN_245 <= (_GEN_244 | _GEN_158)
    _GEN_246 <= mux(io_wb_resps_1_valid, ((~_GEN_245) & _GEN_94), ((~_GEN_158) & _GEN_94))
    _GEN_247 <= (io_wb_resps_1_bits_uop_rob_idx == lit(28, width: 5))
    _GEN_248 <= (_GEN_247 | _GEN_159)
    _GEN_249 <= mux(io_wb_resps_1_valid, ((~_GEN_248) & _GEN_95), ((~_GEN_159) & _GEN_95))
    _GEN_250 <= (io_wb_resps_1_bits_uop_rob_idx == lit(29, width: 5))
    _GEN_251 <= (_GEN_250 | _GEN_160)
    _GEN_252 <= mux(io_wb_resps_1_valid, ((~_GEN_251) & _GEN_96), ((~_GEN_160) & _GEN_96))
    _GEN_253 <= (io_wb_resps_1_bits_uop_rob_idx == lit(30, width: 5))
    _GEN_254 <= (_GEN_253 | _GEN_161)
    _GEN_255 <= mux(io_wb_resps_1_valid, ((~_GEN_254) & _GEN_97), ((~_GEN_161) & _GEN_97))
    _GEN_256 <= (reduce_and(io_wb_resps_1_bits_uop_rob_idx) | _GEN_162)
    _GEN_257 <= mux(io_wb_resps_1_valid, ((~_GEN_256) & _GEN_98), ((~_GEN_162) & _GEN_98))
    _GEN_258 <= mux(io_wb_resps_1_valid, ((~_GEN_164) & _GEN_99), ((~_GEN_131) & _GEN_99))
    _GEN_259 <= mux(io_wb_resps_1_valid, ((~_GEN_167) & _GEN_100), ((~_GEN_132) & _GEN_100))
    _GEN_260 <= mux(io_wb_resps_1_valid, ((~_GEN_170) & _GEN_101), ((~_GEN_133) & _GEN_101))
    _GEN_261 <= mux(io_wb_resps_1_valid, ((~_GEN_173) & _GEN_102), ((~_GEN_134) & _GEN_102))
    _GEN_262 <= mux(io_wb_resps_1_valid, ((~_GEN_176) & _GEN_103), ((~_GEN_135) & _GEN_103))
    _GEN_263 <= mux(io_wb_resps_1_valid, ((~_GEN_179) & _GEN_104), ((~_GEN_136) & _GEN_104))
    _GEN_264 <= mux(io_wb_resps_1_valid, ((~_GEN_182) & _GEN_105), ((~_GEN_137) & _GEN_105))
    _GEN_265 <= mux(io_wb_resps_1_valid, ((~_GEN_185) & _GEN_106), ((~_GEN_138) & _GEN_106))
    _GEN_266 <= mux(io_wb_resps_1_valid, ((~_GEN_188) & _GEN_107), ((~_GEN_139) & _GEN_107))
    _GEN_267 <= mux(io_wb_resps_1_valid, ((~_GEN_191) & _GEN_108), ((~_GEN_140) & _GEN_108))
    _GEN_268 <= mux(io_wb_resps_1_valid, ((~_GEN_194) & _GEN_109), ((~_GEN_141) & _GEN_109))
    _GEN_269 <= mux(io_wb_resps_1_valid, ((~_GEN_197) & _GEN_110), ((~_GEN_142) & _GEN_110))
    _GEN_270 <= mux(io_wb_resps_1_valid, ((~_GEN_200) & _GEN_111), ((~_GEN_143) & _GEN_111))
    _GEN_271 <= mux(io_wb_resps_1_valid, ((~_GEN_203) & _GEN_112), ((~_GEN_144) & _GEN_112))
    _GEN_272 <= mux(io_wb_resps_1_valid, ((~_GEN_206) & _GEN_113), ((~_GEN_145) & _GEN_113))
    _GEN_273 <= mux(io_wb_resps_1_valid, ((~_GEN_209) & _GEN_114), ((~_GEN_146) & _GEN_114))
    _GEN_274 <= mux(io_wb_resps_1_valid, ((~_GEN_212) & _GEN_115), ((~_GEN_147) & _GEN_115))
    _GEN_275 <= mux(io_wb_resps_1_valid, ((~_GEN_215) & _GEN_116), ((~_GEN_148) & _GEN_116))
    _GEN_276 <= mux(io_wb_resps_1_valid, ((~_GEN_218) & _GEN_117), ((~_GEN_149) & _GEN_117))
    _GEN_277 <= mux(io_wb_resps_1_valid, ((~_GEN_221) & _GEN_118), ((~_GEN_150) & _GEN_118))
    _GEN_278 <= mux(io_wb_resps_1_valid, ((~_GEN_224) & _GEN_119), ((~_GEN_151) & _GEN_119))
    _GEN_279 <= mux(io_wb_resps_1_valid, ((~_GEN_227) & _GEN_120), ((~_GEN_152) & _GEN_120))
    _GEN_280 <= mux(io_wb_resps_1_valid, ((~_GEN_230) & _GEN_121), ((~_GEN_153) & _GEN_121))
    _GEN_281 <= mux(io_wb_resps_1_valid, ((~_GEN_233) & _GEN_122), ((~_GEN_154) & _GEN_122))
    _GEN_282 <= mux(io_wb_resps_1_valid, ((~_GEN_236) & _GEN_123), ((~_GEN_155) & _GEN_123))
    _GEN_283 <= mux(io_wb_resps_1_valid, ((~_GEN_239) & _GEN_124), ((~_GEN_156) & _GEN_124))
    _GEN_284 <= mux(io_wb_resps_1_valid, ((~_GEN_242) & _GEN_125), ((~_GEN_157) & _GEN_125))
    _GEN_285 <= mux(io_wb_resps_1_valid, ((~_GEN_245) & _GEN_126), ((~_GEN_158) & _GEN_126))
    _GEN_286 <= mux(io_wb_resps_1_valid, ((~_GEN_248) & _GEN_127), ((~_GEN_159) & _GEN_127))
    _GEN_287 <= mux(io_wb_resps_1_valid, ((~_GEN_251) & _GEN_128), ((~_GEN_160) & _GEN_128))
    _GEN_288 <= mux(io_wb_resps_1_valid, ((~_GEN_254) & _GEN_129), ((~_GEN_161) & _GEN_129))
    _GEN_289 <= mux(io_wb_resps_1_valid, ((~_GEN_256) & _GEN_130), ((~_GEN_162) & _GEN_130))
    _GEN_290 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(0, width: 5)))
    _GEN_291 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(1, width: 5)))
    _GEN_292 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(2, width: 5)))
    _GEN_293 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(3, width: 5)))
    _GEN_294 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(4, width: 5)))
    _GEN_295 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(5, width: 5)))
    _GEN_296 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(6, width: 5)))
    _GEN_297 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(7, width: 5)))
    _GEN_298 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(8, width: 5)))
    _GEN_299 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(9, width: 5)))
    _GEN_300 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(10, width: 5)))
    _GEN_301 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(11, width: 5)))
    _GEN_302 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(12, width: 5)))
    _GEN_303 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(13, width: 5)))
    _GEN_304 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(14, width: 5)))
    _GEN_305 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(15, width: 5)))
    _GEN_306 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(16, width: 5)))
    _GEN_307 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(17, width: 5)))
    _GEN_308 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(18, width: 5)))
    _GEN_309 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(19, width: 5)))
    _GEN_310 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(20, width: 5)))
    _GEN_311 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(21, width: 5)))
    _GEN_312 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(22, width: 5)))
    _GEN_313 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(23, width: 5)))
    _GEN_314 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(24, width: 5)))
    _GEN_315 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(25, width: 5)))
    _GEN_316 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(26, width: 5)))
    _GEN_317 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(27, width: 5)))
    _GEN_318 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(28, width: 5)))
    _GEN_319 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(29, width: 5)))
    _GEN_320 <= (io_wb_resps_2_valid & (io_wb_resps_2_bits_uop_rob_idx == lit(30, width: 5)))
    _GEN_321 <= (io_wb_resps_2_valid & reduce_and(io_wb_resps_2_bits_uop_rob_idx))
    _GEN_322 <= (io_wb_resps_3_bits_uop_rob_idx == lit(0, width: 5))
    _GEN_323 <= (_GEN_322 | _GEN_290)
    _GEN_324 <= mux(io_wb_resps_3_valid, ((~_GEN_323) & _GEN_165), ((~_GEN_290) & _GEN_165))
    _GEN_325 <= (io_wb_resps_3_bits_uop_rob_idx == lit(1, width: 5))
    _GEN_326 <= (_GEN_325 | _GEN_291)
    _GEN_327 <= mux(io_wb_resps_3_valid, ((~_GEN_326) & _GEN_168), ((~_GEN_291) & _GEN_168))
    _GEN_328 <= (io_wb_resps_3_bits_uop_rob_idx == lit(2, width: 5))
    _GEN_329 <= (_GEN_328 | _GEN_292)
    _GEN_330 <= mux(io_wb_resps_3_valid, ((~_GEN_329) & _GEN_171), ((~_GEN_292) & _GEN_171))
    _GEN_331 <= (io_wb_resps_3_bits_uop_rob_idx == lit(3, width: 5))
    _GEN_332 <= (_GEN_331 | _GEN_293)
    _GEN_333 <= mux(io_wb_resps_3_valid, ((~_GEN_332) & _GEN_174), ((~_GEN_293) & _GEN_174))
    _GEN_334 <= (io_wb_resps_3_bits_uop_rob_idx == lit(4, width: 5))
    _GEN_335 <= (_GEN_334 | _GEN_294)
    _GEN_336 <= mux(io_wb_resps_3_valid, ((~_GEN_335) & _GEN_177), ((~_GEN_294) & _GEN_177))
    _GEN_337 <= (io_wb_resps_3_bits_uop_rob_idx == lit(5, width: 5))
    _GEN_338 <= (_GEN_337 | _GEN_295)
    _GEN_339 <= mux(io_wb_resps_3_valid, ((~_GEN_338) & _GEN_180), ((~_GEN_295) & _GEN_180))
    _GEN_340 <= (io_wb_resps_3_bits_uop_rob_idx == lit(6, width: 5))
    _GEN_341 <= (_GEN_340 | _GEN_296)
    _GEN_342 <= mux(io_wb_resps_3_valid, ((~_GEN_341) & _GEN_183), ((~_GEN_296) & _GEN_183))
    _GEN_343 <= (io_wb_resps_3_bits_uop_rob_idx == lit(7, width: 5))
    _GEN_344 <= (_GEN_343 | _GEN_297)
    _GEN_345 <= mux(io_wb_resps_3_valid, ((~_GEN_344) & _GEN_186), ((~_GEN_297) & _GEN_186))
    _GEN_346 <= (io_wb_resps_3_bits_uop_rob_idx == lit(8, width: 5))
    _GEN_347 <= (_GEN_346 | _GEN_298)
    _GEN_348 <= mux(io_wb_resps_3_valid, ((~_GEN_347) & _GEN_189), ((~_GEN_298) & _GEN_189))
    _GEN_349 <= (io_wb_resps_3_bits_uop_rob_idx == lit(9, width: 5))
    _GEN_350 <= (_GEN_349 | _GEN_299)
    _GEN_351 <= mux(io_wb_resps_3_valid, ((~_GEN_350) & _GEN_192), ((~_GEN_299) & _GEN_192))
    _GEN_352 <= (io_wb_resps_3_bits_uop_rob_idx == lit(10, width: 5))
    _GEN_353 <= (_GEN_352 | _GEN_300)
    _GEN_354 <= mux(io_wb_resps_3_valid, ((~_GEN_353) & _GEN_195), ((~_GEN_300) & _GEN_195))
    _GEN_355 <= (io_wb_resps_3_bits_uop_rob_idx == lit(11, width: 5))
    _GEN_356 <= (_GEN_355 | _GEN_301)
    _GEN_357 <= mux(io_wb_resps_3_valid, ((~_GEN_356) & _GEN_198), ((~_GEN_301) & _GEN_198))
    _GEN_358 <= (io_wb_resps_3_bits_uop_rob_idx == lit(12, width: 5))
    _GEN_359 <= (_GEN_358 | _GEN_302)
    _GEN_360 <= mux(io_wb_resps_3_valid, ((~_GEN_359) & _GEN_201), ((~_GEN_302) & _GEN_201))
    _GEN_361 <= (io_wb_resps_3_bits_uop_rob_idx == lit(13, width: 5))
    _GEN_362 <= (_GEN_361 | _GEN_303)
    _GEN_363 <= mux(io_wb_resps_3_valid, ((~_GEN_362) & _GEN_204), ((~_GEN_303) & _GEN_204))
    _GEN_364 <= (io_wb_resps_3_bits_uop_rob_idx == lit(14, width: 5))
    _GEN_365 <= (_GEN_364 | _GEN_304)
    _GEN_366 <= mux(io_wb_resps_3_valid, ((~_GEN_365) & _GEN_207), ((~_GEN_304) & _GEN_207))
    _GEN_367 <= (io_wb_resps_3_bits_uop_rob_idx == lit(15, width: 5))
    _GEN_368 <= (_GEN_367 | _GEN_305)
    _GEN_369 <= mux(io_wb_resps_3_valid, ((~_GEN_368) & _GEN_210), ((~_GEN_305) & _GEN_210))
    _GEN_370 <= (io_wb_resps_3_bits_uop_rob_idx == lit(16, width: 5))
    _GEN_371 <= (_GEN_370 | _GEN_306)
    _GEN_372 <= mux(io_wb_resps_3_valid, ((~_GEN_371) & _GEN_213), ((~_GEN_306) & _GEN_213))
    _GEN_373 <= (io_wb_resps_3_bits_uop_rob_idx == lit(17, width: 5))
    _GEN_374 <= (_GEN_373 | _GEN_307)
    _GEN_375 <= mux(io_wb_resps_3_valid, ((~_GEN_374) & _GEN_216), ((~_GEN_307) & _GEN_216))
    _GEN_376 <= (io_wb_resps_3_bits_uop_rob_idx == lit(18, width: 5))
    _GEN_377 <= (_GEN_376 | _GEN_308)
    _GEN_378 <= mux(io_wb_resps_3_valid, ((~_GEN_377) & _GEN_219), ((~_GEN_308) & _GEN_219))
    _GEN_379 <= (io_wb_resps_3_bits_uop_rob_idx == lit(19, width: 5))
    _GEN_380 <= (_GEN_379 | _GEN_309)
    _GEN_381 <= mux(io_wb_resps_3_valid, ((~_GEN_380) & _GEN_222), ((~_GEN_309) & _GEN_222))
    _GEN_382 <= (io_wb_resps_3_bits_uop_rob_idx == lit(20, width: 5))
    _GEN_383 <= (_GEN_382 | _GEN_310)
    _GEN_384 <= mux(io_wb_resps_3_valid, ((~_GEN_383) & _GEN_225), ((~_GEN_310) & _GEN_225))
    _GEN_385 <= (io_wb_resps_3_bits_uop_rob_idx == lit(21, width: 5))
    _GEN_386 <= (_GEN_385 | _GEN_311)
    _GEN_387 <= mux(io_wb_resps_3_valid, ((~_GEN_386) & _GEN_228), ((~_GEN_311) & _GEN_228))
    _GEN_388 <= (io_wb_resps_3_bits_uop_rob_idx == lit(22, width: 5))
    _GEN_389 <= (_GEN_388 | _GEN_312)
    _GEN_390 <= mux(io_wb_resps_3_valid, ((~_GEN_389) & _GEN_231), ((~_GEN_312) & _GEN_231))
    _GEN_391 <= (io_wb_resps_3_bits_uop_rob_idx == lit(23, width: 5))
    _GEN_392 <= (_GEN_391 | _GEN_313)
    _GEN_393 <= mux(io_wb_resps_3_valid, ((~_GEN_392) & _GEN_234), ((~_GEN_313) & _GEN_234))
    _GEN_394 <= (io_wb_resps_3_bits_uop_rob_idx == lit(24, width: 5))
    _GEN_395 <= (_GEN_394 | _GEN_314)
    _GEN_396 <= mux(io_wb_resps_3_valid, ((~_GEN_395) & _GEN_237), ((~_GEN_314) & _GEN_237))
    _GEN_397 <= (io_wb_resps_3_bits_uop_rob_idx == lit(25, width: 5))
    _GEN_398 <= (_GEN_397 | _GEN_315)
    _GEN_399 <= mux(io_wb_resps_3_valid, ((~_GEN_398) & _GEN_240), ((~_GEN_315) & _GEN_240))
    _GEN_400 <= (io_wb_resps_3_bits_uop_rob_idx == lit(26, width: 5))
    _GEN_401 <= (_GEN_400 | _GEN_316)
    _GEN_402 <= mux(io_wb_resps_3_valid, ((~_GEN_401) & _GEN_243), ((~_GEN_316) & _GEN_243))
    _GEN_403 <= (io_wb_resps_3_bits_uop_rob_idx == lit(27, width: 5))
    _GEN_404 <= (_GEN_403 | _GEN_317)
    _GEN_405 <= mux(io_wb_resps_3_valid, ((~_GEN_404) & _GEN_246), ((~_GEN_317) & _GEN_246))
    _GEN_406 <= (io_wb_resps_3_bits_uop_rob_idx == lit(28, width: 5))
    _GEN_407 <= (_GEN_406 | _GEN_318)
    _GEN_408 <= mux(io_wb_resps_3_valid, ((~_GEN_407) & _GEN_249), ((~_GEN_318) & _GEN_249))
    _GEN_409 <= (io_wb_resps_3_bits_uop_rob_idx == lit(29, width: 5))
    _GEN_410 <= (_GEN_409 | _GEN_319)
    _GEN_411 <= mux(io_wb_resps_3_valid, ((~_GEN_410) & _GEN_252), ((~_GEN_319) & _GEN_252))
    _GEN_412 <= (io_wb_resps_3_bits_uop_rob_idx == lit(30, width: 5))
    _GEN_413 <= (_GEN_412 | _GEN_320)
    _GEN_414 <= mux(io_wb_resps_3_valid, ((~_GEN_413) & _GEN_255), ((~_GEN_320) & _GEN_255))
    _GEN_415 <= (reduce_and(io_wb_resps_3_bits_uop_rob_idx) | _GEN_321)
    _GEN_416 <= mux(io_wb_resps_3_valid, ((~_GEN_415) & _GEN_257), ((~_GEN_321) & _GEN_257))
    _GEN_417 <= mux(io_wb_resps_3_valid, ((~_GEN_323) & _GEN_258), ((~_GEN_290) & _GEN_258))
    _GEN_418 <= mux(io_wb_resps_3_valid, ((~_GEN_326) & _GEN_259), ((~_GEN_291) & _GEN_259))
    _GEN_419 <= mux(io_wb_resps_3_valid, ((~_GEN_329) & _GEN_260), ((~_GEN_292) & _GEN_260))
    _GEN_420 <= mux(io_wb_resps_3_valid, ((~_GEN_332) & _GEN_261), ((~_GEN_293) & _GEN_261))
    _GEN_421 <= mux(io_wb_resps_3_valid, ((~_GEN_335) & _GEN_262), ((~_GEN_294) & _GEN_262))
    _GEN_422 <= mux(io_wb_resps_3_valid, ((~_GEN_338) & _GEN_263), ((~_GEN_295) & _GEN_263))
    _GEN_423 <= mux(io_wb_resps_3_valid, ((~_GEN_341) & _GEN_264), ((~_GEN_296) & _GEN_264))
    _GEN_424 <= mux(io_wb_resps_3_valid, ((~_GEN_344) & _GEN_265), ((~_GEN_297) & _GEN_265))
    _GEN_425 <= mux(io_wb_resps_3_valid, ((~_GEN_347) & _GEN_266), ((~_GEN_298) & _GEN_266))
    _GEN_426 <= mux(io_wb_resps_3_valid, ((~_GEN_350) & _GEN_267), ((~_GEN_299) & _GEN_267))
    _GEN_427 <= mux(io_wb_resps_3_valid, ((~_GEN_353) & _GEN_268), ((~_GEN_300) & _GEN_268))
    _GEN_428 <= mux(io_wb_resps_3_valid, ((~_GEN_356) & _GEN_269), ((~_GEN_301) & _GEN_269))
    _GEN_429 <= mux(io_wb_resps_3_valid, ((~_GEN_359) & _GEN_270), ((~_GEN_302) & _GEN_270))
    _GEN_430 <= mux(io_wb_resps_3_valid, ((~_GEN_362) & _GEN_271), ((~_GEN_303) & _GEN_271))
    _GEN_431 <= mux(io_wb_resps_3_valid, ((~_GEN_365) & _GEN_272), ((~_GEN_304) & _GEN_272))
    _GEN_432 <= mux(io_wb_resps_3_valid, ((~_GEN_368) & _GEN_273), ((~_GEN_305) & _GEN_273))
    _GEN_433 <= mux(io_wb_resps_3_valid, ((~_GEN_371) & _GEN_274), ((~_GEN_306) & _GEN_274))
    _GEN_434 <= mux(io_wb_resps_3_valid, ((~_GEN_374) & _GEN_275), ((~_GEN_307) & _GEN_275))
    _GEN_435 <= mux(io_wb_resps_3_valid, ((~_GEN_377) & _GEN_276), ((~_GEN_308) & _GEN_276))
    _GEN_436 <= mux(io_wb_resps_3_valid, ((~_GEN_380) & _GEN_277), ((~_GEN_309) & _GEN_277))
    _GEN_437 <= mux(io_wb_resps_3_valid, ((~_GEN_383) & _GEN_278), ((~_GEN_310) & _GEN_278))
    _GEN_438 <= mux(io_wb_resps_3_valid, ((~_GEN_386) & _GEN_279), ((~_GEN_311) & _GEN_279))
    _GEN_439 <= mux(io_wb_resps_3_valid, ((~_GEN_389) & _GEN_280), ((~_GEN_312) & _GEN_280))
    _GEN_440 <= mux(io_wb_resps_3_valid, ((~_GEN_392) & _GEN_281), ((~_GEN_313) & _GEN_281))
    _GEN_441 <= mux(io_wb_resps_3_valid, ((~_GEN_395) & _GEN_282), ((~_GEN_314) & _GEN_282))
    _GEN_442 <= mux(io_wb_resps_3_valid, ((~_GEN_398) & _GEN_283), ((~_GEN_315) & _GEN_283))
    _GEN_443 <= mux(io_wb_resps_3_valid, ((~_GEN_401) & _GEN_284), ((~_GEN_316) & _GEN_284))
    _GEN_444 <= mux(io_wb_resps_3_valid, ((~_GEN_404) & _GEN_285), ((~_GEN_317) & _GEN_285))
    _GEN_445 <= mux(io_wb_resps_3_valid, ((~_GEN_407) & _GEN_286), ((~_GEN_318) & _GEN_286))
    _GEN_446 <= mux(io_wb_resps_3_valid, ((~_GEN_410) & _GEN_287), ((~_GEN_319) & _GEN_287))
    _GEN_447 <= mux(io_wb_resps_3_valid, ((~_GEN_413) & _GEN_288), ((~_GEN_320) & _GEN_288))
    _GEN_448 <= mux(io_wb_resps_3_valid, ((~_GEN_415) & _GEN_289), ((~_GEN_321) & _GEN_289))
    _GEN_449 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(0, width: 5)))
    _GEN_450 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(1, width: 5)))
    _GEN_451 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(2, width: 5)))
    _GEN_452 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(3, width: 5)))
    _GEN_453 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(4, width: 5)))
    _GEN_454 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(5, width: 5)))
    _GEN_455 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(6, width: 5)))
    _GEN_456 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(7, width: 5)))
    _GEN_457 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(8, width: 5)))
    _GEN_458 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(9, width: 5)))
    _GEN_459 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(10, width: 5)))
    _GEN_460 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(11, width: 5)))
    _GEN_461 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(12, width: 5)))
    _GEN_462 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(13, width: 5)))
    _GEN_463 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(14, width: 5)))
    _GEN_464 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(15, width: 5)))
    _GEN_465 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(16, width: 5)))
    _GEN_466 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(17, width: 5)))
    _GEN_467 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(18, width: 5)))
    _GEN_468 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(19, width: 5)))
    _GEN_469 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(20, width: 5)))
    _GEN_470 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(21, width: 5)))
    _GEN_471 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(22, width: 5)))
    _GEN_472 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(23, width: 5)))
    _GEN_473 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(24, width: 5)))
    _GEN_474 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(25, width: 5)))
    _GEN_475 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(26, width: 5)))
    _GEN_476 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(27, width: 5)))
    _GEN_477 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(28, width: 5)))
    _GEN_478 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(29, width: 5)))
    _GEN_479 <= (io_lsu_clr_bsy_0_valid & (io_lsu_clr_bsy_0_bits == lit(30, width: 5)))
    _GEN_480 <= (io_lsu_clr_bsy_0_valid & reduce_and(io_lsu_clr_bsy_0_bits))
    _GEN_481 <= ((io_lsu_clr_bsy_1_bits == lit(0, width: 5)) | _GEN_449)
    _GEN_482 <= ((io_lsu_clr_bsy_1_bits == lit(1, width: 5)) | _GEN_450)
    _GEN_483 <= ((io_lsu_clr_bsy_1_bits == lit(2, width: 5)) | _GEN_451)
    _GEN_484 <= ((io_lsu_clr_bsy_1_bits == lit(3, width: 5)) | _GEN_452)
    _GEN_485 <= ((io_lsu_clr_bsy_1_bits == lit(4, width: 5)) | _GEN_453)
    _GEN_486 <= ((io_lsu_clr_bsy_1_bits == lit(5, width: 5)) | _GEN_454)
    _GEN_487 <= ((io_lsu_clr_bsy_1_bits == lit(6, width: 5)) | _GEN_455)
    _GEN_488 <= ((io_lsu_clr_bsy_1_bits == lit(7, width: 5)) | _GEN_456)
    _GEN_489 <= ((io_lsu_clr_bsy_1_bits == lit(8, width: 5)) | _GEN_457)
    _GEN_490 <= ((io_lsu_clr_bsy_1_bits == lit(9, width: 5)) | _GEN_458)
    _GEN_491 <= ((io_lsu_clr_bsy_1_bits == lit(10, width: 5)) | _GEN_459)
    _GEN_492 <= ((io_lsu_clr_bsy_1_bits == lit(11, width: 5)) | _GEN_460)
    _GEN_493 <= ((io_lsu_clr_bsy_1_bits == lit(12, width: 5)) | _GEN_461)
    _GEN_494 <= ((io_lsu_clr_bsy_1_bits == lit(13, width: 5)) | _GEN_462)
    _GEN_495 <= ((io_lsu_clr_bsy_1_bits == lit(14, width: 5)) | _GEN_463)
    _GEN_496 <= ((io_lsu_clr_bsy_1_bits == lit(15, width: 5)) | _GEN_464)
    _GEN_497 <= ((io_lsu_clr_bsy_1_bits == lit(16, width: 5)) | _GEN_465)
    _GEN_498 <= ((io_lsu_clr_bsy_1_bits == lit(17, width: 5)) | _GEN_466)
    _GEN_499 <= ((io_lsu_clr_bsy_1_bits == lit(18, width: 5)) | _GEN_467)
    _GEN_500 <= ((io_lsu_clr_bsy_1_bits == lit(19, width: 5)) | _GEN_468)
    _GEN_501 <= ((io_lsu_clr_bsy_1_bits == lit(20, width: 5)) | _GEN_469)
    _GEN_502 <= ((io_lsu_clr_bsy_1_bits == lit(21, width: 5)) | _GEN_470)
    _GEN_503 <= ((io_lsu_clr_bsy_1_bits == lit(22, width: 5)) | _GEN_471)
    _GEN_504 <= ((io_lsu_clr_bsy_1_bits == lit(23, width: 5)) | _GEN_472)
    _GEN_505 <= ((io_lsu_clr_bsy_1_bits == lit(24, width: 5)) | _GEN_473)
    _GEN_506 <= ((io_lsu_clr_bsy_1_bits == lit(25, width: 5)) | _GEN_474)
    _GEN_507 <= ((io_lsu_clr_bsy_1_bits == lit(26, width: 5)) | _GEN_475)
    _GEN_508 <= ((io_lsu_clr_bsy_1_bits == lit(27, width: 5)) | _GEN_476)
    _GEN_509 <= ((io_lsu_clr_bsy_1_bits == lit(28, width: 5)) | _GEN_477)
    _GEN_510 <= ((io_lsu_clr_bsy_1_bits == lit(29, width: 5)) | _GEN_478)
    _GEN_511 <= ((io_lsu_clr_bsy_1_bits == lit(30, width: 5)) | _GEN_479)
    _GEN_512 <= (reduce_and(io_lsu_clr_bsy_1_bits) | _GEN_480)
    _GEN_513 <= (rbk_row & (com_idx == lit(0, width: 5)))
    _GEN_514 <= (rbk_row & (com_idx == lit(1, width: 5)))
    _GEN_515 <= (rbk_row & (com_idx == lit(2, width: 5)))
    _GEN_516 <= (rbk_row & (com_idx == lit(3, width: 5)))
    _GEN_517 <= (rbk_row & (com_idx == lit(4, width: 5)))
    _GEN_518 <= (rbk_row & (com_idx == lit(5, width: 5)))
    _GEN_519 <= (rbk_row & (com_idx == lit(6, width: 5)))
    _GEN_520 <= (rbk_row & (com_idx == lit(7, width: 5)))
    _GEN_521 <= (rbk_row & (com_idx == lit(8, width: 5)))
    _GEN_522 <= (rbk_row & (com_idx == lit(9, width: 5)))
    _GEN_523 <= (rbk_row & (com_idx == lit(10, width: 5)))
    _GEN_524 <= (rbk_row & (com_idx == lit(11, width: 5)))
    _GEN_525 <= (rbk_row & (com_idx == lit(12, width: 5)))
    _GEN_526 <= (rbk_row & (com_idx == lit(13, width: 5)))
    _GEN_527 <= (rbk_row & (com_idx == lit(14, width: 5)))
    _GEN_528 <= (rbk_row & (com_idx == lit(15, width: 5)))
    _GEN_529 <= (rbk_row & (com_idx == lit(16, width: 5)))
    _GEN_530 <= (rbk_row & (com_idx == lit(17, width: 5)))
    _GEN_531 <= (rbk_row & (com_idx == lit(18, width: 5)))
    _GEN_532 <= (rbk_row & (com_idx == lit(19, width: 5)))
    _GEN_533 <= (rbk_row & (com_idx == lit(20, width: 5)))
    _GEN_534 <= (rbk_row & (com_idx == lit(21, width: 5)))
    _GEN_535 <= (rbk_row & (com_idx == lit(22, width: 5)))
    _GEN_536 <= (rbk_row & (com_idx == lit(23, width: 5)))
    _GEN_537 <= (rbk_row & (com_idx == lit(24, width: 5)))
    _GEN_538 <= (rbk_row & (com_idx == lit(25, width: 5)))
    _GEN_539 <= (rbk_row & (com_idx == lit(26, width: 5)))
    _GEN_540 <= (rbk_row & (com_idx == lit(27, width: 5)))
    _GEN_541 <= (rbk_row & (com_idx == lit(28, width: 5)))
    _GEN_542 <= (rbk_row & (com_idx == lit(29, width: 5)))
    _GEN_543 <= (rbk_row & (com_idx == lit(30, width: 5)))
    _GEN_544 <= (rbk_row & reduce_and(com_idx))
    _GEN_545 <= (io_brupdate_b1_mispredict_mask & rob_uop_0_br_mask)
    _GEN_546 <= (io_brupdate_b1_mispredict_mask & rob_uop_1_br_mask)
    _GEN_547 <= (io_brupdate_b1_mispredict_mask & rob_uop_2_br_mask)
    _GEN_548 <= (io_brupdate_b1_mispredict_mask & rob_uop_3_br_mask)
    _GEN_549 <= (io_brupdate_b1_mispredict_mask & rob_uop_4_br_mask)
    _GEN_550 <= (io_brupdate_b1_mispredict_mask & rob_uop_5_br_mask)
    _GEN_551 <= (io_brupdate_b1_mispredict_mask & rob_uop_6_br_mask)
    _GEN_552 <= (io_brupdate_b1_mispredict_mask & rob_uop_7_br_mask)
    _GEN_553 <= (io_brupdate_b1_mispredict_mask & rob_uop_8_br_mask)
    _GEN_554 <= (io_brupdate_b1_mispredict_mask & rob_uop_9_br_mask)
    _GEN_555 <= (io_brupdate_b1_mispredict_mask & rob_uop_10_br_mask)
    _GEN_556 <= (io_brupdate_b1_mispredict_mask & rob_uop_11_br_mask)
    _GEN_557 <= (io_brupdate_b1_mispredict_mask & rob_uop_12_br_mask)
    _GEN_558 <= (io_brupdate_b1_mispredict_mask & rob_uop_13_br_mask)
    _GEN_559 <= (io_brupdate_b1_mispredict_mask & rob_uop_14_br_mask)
    _GEN_560 <= (io_brupdate_b1_mispredict_mask & rob_uop_15_br_mask)
    _GEN_561 <= (io_brupdate_b1_mispredict_mask & rob_uop_16_br_mask)
    _GEN_562 <= (io_brupdate_b1_mispredict_mask & rob_uop_17_br_mask)
    _GEN_563 <= (io_brupdate_b1_mispredict_mask & rob_uop_18_br_mask)
    _GEN_564 <= (io_brupdate_b1_mispredict_mask & rob_uop_19_br_mask)
    _GEN_565 <= (io_brupdate_b1_mispredict_mask & rob_uop_20_br_mask)
    _GEN_566 <= (io_brupdate_b1_mispredict_mask & rob_uop_21_br_mask)
    _GEN_567 <= (io_brupdate_b1_mispredict_mask & rob_uop_22_br_mask)
    _GEN_568 <= (io_brupdate_b1_mispredict_mask & rob_uop_23_br_mask)
    _GEN_569 <= (io_brupdate_b1_mispredict_mask & rob_uop_24_br_mask)
    _GEN_570 <= (io_brupdate_b1_mispredict_mask & rob_uop_25_br_mask)
    _GEN_571 <= (io_brupdate_b1_mispredict_mask & rob_uop_26_br_mask)
    _GEN_572 <= (io_brupdate_b1_mispredict_mask & rob_uop_27_br_mask)
    _GEN_573 <= (io_brupdate_b1_mispredict_mask & rob_uop_28_br_mask)
    _GEN_574 <= (io_brupdate_b1_mispredict_mask & rob_uop_29_br_mask)
    _GEN_575 <= (io_brupdate_b1_mispredict_mask & rob_uop_30_br_mask)
    _GEN_576 <= (io_brupdate_b1_mispredict_mask & rob_uop_31_br_mask)
    _GEN_577 <= ((~flush_val) & (rob_state != lit(2, width: 2)))
    __gen_578_139 = (((io_lxcpt_bits_uop_rob_idx < r_xcpt_uop_rob_idx) ^ (io_lxcpt_bits_uop_rob_idx < rob_head)) ^ (r_xcpt_uop_rob_idx < rob_head))
    _GEN_578 <= ((~r_xcpt_val) | __gen_578_139)
    _GEN_579 <= (((~r_xcpt_val) & io_enq_valids_0) & io_enq_uops_0_exception)
    _next_xcpt_uop_br_mask_140 = mux(io_lxcpt_valid, mux(_GEN_578, io_lxcpt_bits_uop_br_mask, r_xcpt_uop_br_mask), mux(_GEN_579, io_enq_uops_0_br_mask, r_xcpt_uop_br_mask))
    next_xcpt_uop_br_mask <= mux(_GEN_577, _next_xcpt_uop_br_mask_140, r_xcpt_uop_br_mask)
    _GEN_580 <= (_GEN_35 | rob_val_0)
    _GEN_581 <= (_GEN_36 | rob_val_1)
    _GEN_582 <= (_GEN_37 | rob_val_2)
    _GEN_583 <= (_GEN_38 | rob_val_3)
    _GEN_584 <= (_GEN_39 | rob_val_4)
    _GEN_585 <= (_GEN_40 | rob_val_5)
    _GEN_586 <= (_GEN_41 | rob_val_6)
    _GEN_587 <= (_GEN_42 | rob_val_7)
    _GEN_588 <= (_GEN_43 | rob_val_8)
    _GEN_589 <= (_GEN_44 | rob_val_9)
    _GEN_590 <= (_GEN_45 | rob_val_10)
    _GEN_591 <= (_GEN_46 | rob_val_11)
    _GEN_592 <= (_GEN_47 | rob_val_12)
    _GEN_593 <= (_GEN_48 | rob_val_13)
    _GEN_594 <= (_GEN_49 | rob_val_14)
    _GEN_595 <= (_GEN_50 | rob_val_15)
    _GEN_596 <= (_GEN_51 | rob_val_16)
    _GEN_597 <= (_GEN_52 | rob_val_17)
    _GEN_598 <= (_GEN_53 | rob_val_18)
    _GEN_599 <= (_GEN_54 | rob_val_19)
    _GEN_600 <= (_GEN_55 | rob_val_20)
    _GEN_601 <= (_GEN_56 | rob_val_21)
    _GEN_602 <= (_GEN_57 | rob_val_22)
    _GEN_603 <= (_GEN_58 | rob_val_23)
    _GEN_604 <= (_GEN_59 | rob_val_24)
    _GEN_605 <= (_GEN_60 | rob_val_25)
    _GEN_606 <= (_GEN_61 | rob_val_26)
    _GEN_607 <= (_GEN_62 | rob_val_27)
    _GEN_608 <= (_GEN_63 | rob_val_28)
    _GEN_609 <= (_GEN_64 | rob_val_29)
    _GEN_610 <= (_GEN_65 | rob_val_30)
    _GEN_611 <= (_GEN_66 | rob_val_31)
    io_rob_tail_idx <= rob_tail
    io_rob_head_idx <= rob_head
    io_commit_valids_0 <= will_commit_0
    io_commit_arch_valids_0 <= (will_commit_0 & (~(_GEN_4 >> com_idx)[0]))
    io_commit_uops_0_is_br <= (_GEN_7 >> com_idx)[0]
    io_commit_uops_0_is_jalr <= (_GEN_8 >> com_idx)[0]
    io_commit_uops_0_is_jal <= (_GEN_9 >> com_idx)[0]
    io_commit_uops_0_ftq_idx <= (_GEN_10 >> (com_idx.resize(8) * lit(4, width: 8)).resize(8))[3..0]
    io_commit_uops_0_pdst <= (_GEN_13 >> (com_idx.resize(9) * lit(6, width: 9)).resize(9))[5..0]
    io_commit_uops_0_stale_pdst <= (_GEN_14 >> (com_idx.resize(9) * lit(6, width: 9)).resize(9))[5..0]
    io_commit_uops_0_is_fencei <= (_GEN_15 >> com_idx)[0]
    io_commit_uops_0_uses_ldq <= (_GEN_16 >> com_idx)[0]
    io_commit_uops_0_uses_stq <= (_GEN_17 >> com_idx)[0]
    io_commit_uops_0_ldst <= (_GEN_20 >> (com_idx.resize(9) * lit(6, width: 9)).resize(9))[5..0]
    io_commit_uops_0_ldst_val <= (_GEN_21 >> com_idx)[0]
    io_commit_uops_0_dst_rtype <= (_GEN_22 >> (com_idx.resize(7) * lit(2, width: 7)).resize(7))[1..0]
    io_commit_uops_0_debug_fsrc <= mux((io_brupdate_b2_mispredict & (io_brupdate_b2_uop_rob_idx == com_idx)), lit(3, width: 2), (_GEN_24 >> (com_idx.resize(7) * lit(2, width: 7)).resize(7))[1..0])
    io_commit_fflags_valid <= fflags_val_0
    io_commit_fflags_bits <= mux(fflags_val_0, rob_head_fflags_0, lit(0, width: 5))
    io_commit_rbk_valids_0 <= io_commit_rbk_valids_0_0
    io_commit_rollback <= io_commit_rollback_0
    io_com_load_is_at_rob_head <= io_com_load_is_at_rob_head_REG
    io_com_xcpt_valid <= (exception_thrown & (~is_mini_exception))
    io_com_xcpt_bits_ftq_idx <= (_GEN_10 >> (com_idx.resize(8) * lit(4, width: 8)).resize(8))[3..0]
    io_com_xcpt_bits_edge_inst <= (_GEN_11 >> com_idx)[0]
    io_com_xcpt_bits_pc_lob <= (_GEN_12 >> (com_idx.resize(9) * lit(6, width: 9)).resize(9))[5..0]
    io_com_xcpt_bits_cause <= r_xcpt_uop_exc_cause
    io_com_xcpt_bits_badvaddr <= cat(r_xcpt_badvaddr[39].replicate(24), r_xcpt_badvaddr)
    io_flush_valid <= flush_val
    io_flush_bits_ftq_idx <= (_GEN_10 >> (com_idx.resize(8) * lit(4, width: 8)).resize(8))[3..0]
    io_flush_bits_edge_inst <= (_GEN_11 >> com_idx)[0]
    io_flush_bits_is_rvc <= (_GEN_6 >> com_idx)[0]
    io_flush_bits_pc_lob <= (_GEN_12 >> (com_idx.resize(9) * lit(6, width: 9)).resize(9))[5..0]
    _io_flush_bits_flush_typ_141 = (flush_commit_mask_0 & ((_GEN_5 >> (com_idx.resize(9) * lit(7, width: 9)).resize(9))[6..0] == lit(106, width: 7)))
    _io_flush_bits_flush_typ_142 = mux((exception_thrown | (rob_head_vals_0 & (_GEN_18 >> com_idx)[0])), lit(2, width: 3), lit(4, width: 3))
    _io_flush_bits_flush_typ_143 = mux(_io_flush_bits_flush_typ_141, lit(3, width: 3), mux((exception_thrown & (~is_mini_exception)), lit(1, width: 3), _io_flush_bits_flush_typ_142))
    io_flush_bits_flush_typ <= mux(flush_val, _io_flush_bits_flush_typ_143, lit(0, width: 3))
    io_empty <= empty
    io_ready <= ((_io_ready_T & (~full)) & (~r_xcpt_val))
    io_flush_frontend <= r_xcpt_val
  end
end
