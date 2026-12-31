# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RenameStage.sv:64 (fixed configuration)
class RenameStage < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RenameStage"
  end

  input :clock
  input :reset
  output :io_ren_stalls_0
  input :io_kill
  input :io_dec_fire_0
  input :io_dec_uops_0_uopc, width: 7
  input :io_dec_uops_0_inst, width: 32
  input :io_dec_uops_0_debug_inst, width: 32
  input :io_dec_uops_0_is_rvc
  input :io_dec_uops_0_debug_pc, width: 40
  input :io_dec_uops_0_iq_type, width: 3
  input :io_dec_uops_0_fu_code, width: 10
  input :io_dec_uops_0_is_br
  input :io_dec_uops_0_is_jalr
  input :io_dec_uops_0_is_jal
  input :io_dec_uops_0_is_sfb
  input :io_dec_uops_0_br_mask, width: 8
  input :io_dec_uops_0_br_tag, width: 3
  input :io_dec_uops_0_ftq_idx, width: 4
  input :io_dec_uops_0_edge_inst
  input :io_dec_uops_0_pc_lob, width: 6
  input :io_dec_uops_0_taken
  input :io_dec_uops_0_imm_packed, width: 20
  input :io_dec_uops_0_exception
  input :io_dec_uops_0_exc_cause, width: 64
  input :io_dec_uops_0_bypassable
  input :io_dec_uops_0_mem_cmd, width: 5
  input :io_dec_uops_0_mem_size, width: 2
  input :io_dec_uops_0_mem_signed
  input :io_dec_uops_0_is_fence
  input :io_dec_uops_0_is_fencei
  input :io_dec_uops_0_is_amo
  input :io_dec_uops_0_uses_ldq
  input :io_dec_uops_0_uses_stq
  input :io_dec_uops_0_is_sys_pc2epc
  input :io_dec_uops_0_is_unique
  input :io_dec_uops_0_flush_on_commit
  input :io_dec_uops_0_ldst, width: 6
  input :io_dec_uops_0_lrs1, width: 6
  input :io_dec_uops_0_lrs2, width: 6
  input :io_dec_uops_0_lrs3, width: 6
  input :io_dec_uops_0_ldst_val
  input :io_dec_uops_0_dst_rtype, width: 2
  input :io_dec_uops_0_lrs1_rtype, width: 2
  input :io_dec_uops_0_lrs2_rtype, width: 2
  input :io_dec_uops_0_frs3_en
  input :io_dec_uops_0_fp_val
  input :io_dec_uops_0_fp_single
  input :io_dec_uops_0_xcpt_pf_if
  input :io_dec_uops_0_xcpt_ae_if
  input :io_dec_uops_0_bp_debug_if
  input :io_dec_uops_0_bp_xcpt_if
  input :io_dec_uops_0_debug_fsrc, width: 2
  output :io_ren2_mask_0
  output :io_ren2_uops_0_uopc, width: 7
  output :io_ren2_uops_0_inst, width: 32
  output :io_ren2_uops_0_debug_inst, width: 32
  output :io_ren2_uops_0_is_rvc
  output :io_ren2_uops_0_debug_pc, width: 40
  output :io_ren2_uops_0_iq_type, width: 3
  output :io_ren2_uops_0_fu_code, width: 10
  output :io_ren2_uops_0_ctrl_br_type, width: 4
  output :io_ren2_uops_0_ctrl_op1_sel, width: 2
  output :io_ren2_uops_0_ctrl_op2_sel, width: 3
  output :io_ren2_uops_0_ctrl_imm_sel, width: 3
  output :io_ren2_uops_0_ctrl_op_fcn, width: 5
  output :io_ren2_uops_0_ctrl_fcn_dw
  output :io_ren2_uops_0_ctrl_csr_cmd, width: 3
  output :io_ren2_uops_0_ctrl_is_load
  output :io_ren2_uops_0_ctrl_is_sta
  output :io_ren2_uops_0_ctrl_is_std
  output :io_ren2_uops_0_iw_state, width: 2
  output :io_ren2_uops_0_iw_p1_poisoned
  output :io_ren2_uops_0_iw_p2_poisoned
  output :io_ren2_uops_0_is_br
  output :io_ren2_uops_0_is_jalr
  output :io_ren2_uops_0_is_jal
  output :io_ren2_uops_0_is_sfb
  output :io_ren2_uops_0_br_mask, width: 8
  output :io_ren2_uops_0_br_tag, width: 3
  output :io_ren2_uops_0_ftq_idx, width: 4
  output :io_ren2_uops_0_edge_inst
  output :io_ren2_uops_0_pc_lob, width: 6
  output :io_ren2_uops_0_taken
  output :io_ren2_uops_0_imm_packed, width: 20
  output :io_ren2_uops_0_csr_addr, width: 12
  output :io_ren2_uops_0_rxq_idx, width: 2
  output :io_ren2_uops_0_pdst, width: 6
  output :io_ren2_uops_0_prs1, width: 6
  output :io_ren2_uops_0_prs2, width: 6
  output :io_ren2_uops_0_prs1_busy
  output :io_ren2_uops_0_prs2_busy
  output :io_ren2_uops_0_stale_pdst, width: 6
  output :io_ren2_uops_0_exception
  output :io_ren2_uops_0_exc_cause, width: 64
  output :io_ren2_uops_0_bypassable
  output :io_ren2_uops_0_mem_cmd, width: 5
  output :io_ren2_uops_0_mem_size, width: 2
  output :io_ren2_uops_0_mem_signed
  output :io_ren2_uops_0_is_fence
  output :io_ren2_uops_0_is_fencei
  output :io_ren2_uops_0_is_amo
  output :io_ren2_uops_0_uses_ldq
  output :io_ren2_uops_0_uses_stq
  output :io_ren2_uops_0_is_sys_pc2epc
  output :io_ren2_uops_0_is_unique
  output :io_ren2_uops_0_flush_on_commit
  output :io_ren2_uops_0_ldst_is_rs1
  output :io_ren2_uops_0_ldst, width: 6
  output :io_ren2_uops_0_lrs1, width: 6
  output :io_ren2_uops_0_lrs2, width: 6
  output :io_ren2_uops_0_lrs3, width: 6
  output :io_ren2_uops_0_ldst_val
  output :io_ren2_uops_0_dst_rtype, width: 2
  output :io_ren2_uops_0_lrs1_rtype, width: 2
  output :io_ren2_uops_0_lrs2_rtype, width: 2
  output :io_ren2_uops_0_frs3_en
  output :io_ren2_uops_0_fp_val
  output :io_ren2_uops_0_fp_single
  output :io_ren2_uops_0_xcpt_pf_if
  output :io_ren2_uops_0_xcpt_ae_if
  output :io_ren2_uops_0_xcpt_ma_if
  output :io_ren2_uops_0_bp_debug_if
  output :io_ren2_uops_0_bp_xcpt_if
  output :io_ren2_uops_0_debug_fsrc, width: 2
  output :io_ren2_uops_0_debug_tsrc, width: 2
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b2_uop_br_tag, width: 3
  input :io_brupdate_b2_mispredict
  input :io_dis_fire_0
  input :io_dis_ready
  input :io_wakeups_0_valid
  input :io_wakeups_0_bits_uop_pdst, width: 6
  input :io_wakeups_0_bits_uop_dst_rtype, width: 2
  input :io_wakeups_1_valid
  input :io_wakeups_1_bits_uop_pdst, width: 6
  input :io_wakeups_1_bits_uop_dst_rtype, width: 2
  input :io_wakeups_2_valid
  input :io_wakeups_2_bits_uop_pdst, width: 6
  input :io_wakeups_2_bits_uop_dst_rtype, width: 2
  input :io_com_valids_0
  input :io_com_uops_0_pdst, width: 6
  input :io_com_uops_0_stale_pdst, width: 6
  input :io_com_uops_0_ldst, width: 6
  input :io_com_uops_0_ldst_val
  input :io_com_uops_0_dst_rtype, width: 2
  input :io_rbk_valids_0
  input :io_rollback
  input :io_debug_rob_empty

  wire :bypassed_uop_pdst, width: 6
  wire :_busytable_io_busy_resps_0_prs1_busy
  wire :_busytable_io_busy_resps_0_prs2_busy
  wire :_freelist_io_alloc_pregs_0_valid
  wire :_freelist_io_alloc_pregs_0_bits, width: 6
  wire :_maptable_io_map_resps_0_prs1, width: 6
  wire :_maptable_io_map_resps_0_prs2, width: 6
  wire :_maptable_io_map_resps_0_stale_pdst, width: 6
  wire :r_valid
  wire :r_uop_uopc, width: 7
  wire :r_uop_inst, width: 32
  wire :r_uop_debug_inst, width: 32
  wire :r_uop_is_rvc
  wire :r_uop_debug_pc, width: 40
  wire :r_uop_iq_type, width: 3
  wire :r_uop_fu_code, width: 10
  wire :r_uop_ctrl_br_type, width: 4
  wire :r_uop_ctrl_op1_sel, width: 2
  wire :r_uop_ctrl_op2_sel, width: 3
  wire :r_uop_ctrl_imm_sel, width: 3
  wire :r_uop_ctrl_op_fcn, width: 5
  wire :r_uop_ctrl_fcn_dw
  wire :r_uop_ctrl_csr_cmd, width: 3
  wire :r_uop_ctrl_is_load
  wire :r_uop_ctrl_is_sta
  wire :r_uop_ctrl_is_std
  wire :r_uop_iw_state, width: 2
  wire :r_uop_iw_p1_poisoned
  wire :r_uop_iw_p2_poisoned
  wire :r_uop_is_br
  wire :r_uop_is_jalr
  wire :r_uop_is_jal
  wire :r_uop_is_sfb
  wire :r_uop_br_mask, width: 8
  wire :r_uop_br_tag, width: 3
  wire :r_uop_ftq_idx, width: 4
  wire :r_uop_edge_inst
  wire :r_uop_pc_lob, width: 6
  wire :r_uop_taken
  wire :r_uop_imm_packed, width: 20
  wire :r_uop_csr_addr, width: 12
  wire :r_uop_rxq_idx, width: 2
  wire :r_uop_prs1, width: 6
  wire :r_uop_prs2, width: 6
  wire :r_uop_stale_pdst, width: 6
  wire :r_uop_exception
  wire :r_uop_exc_cause, width: 64
  wire :r_uop_bypassable
  wire :r_uop_mem_cmd, width: 5
  wire :r_uop_mem_size, width: 2
  wire :r_uop_mem_signed
  wire :r_uop_is_fence
  wire :r_uop_is_fencei
  wire :r_uop_is_amo
  wire :r_uop_uses_ldq
  wire :r_uop_uses_stq
  wire :r_uop_is_sys_pc2epc
  wire :r_uop_is_unique
  wire :r_uop_flush_on_commit
  wire :r_uop_ldst_is_rs1
  wire :r_uop_ldst, width: 6
  wire :r_uop_lrs1, width: 6
  wire :r_uop_lrs2, width: 6
  wire :r_uop_lrs3, width: 6
  wire :r_uop_ldst_val
  wire :r_uop_dst_rtype, width: 2
  wire :r_uop_lrs1_rtype, width: 2
  wire :r_uop_lrs2_rtype, width: 2
  wire :r_uop_frs3_en
  wire :r_uop_fp_val
  wire :r_uop_fp_single
  wire :r_uop_xcpt_pf_if
  wire :r_uop_xcpt_ae_if
  wire :r_uop_xcpt_ma_if
  wire :r_uop_bp_debug_if
  wire :r_uop_bp_xcpt_if
  wire :r_uop_debug_fsrc, width: 2
  wire :r_uop_debug_tsrc, width: 2
  wire :_io_ren_stalls_0_T
  wire :freelist_io_reqs_0
  wire :ren2_br_tags_0_valid
  wire :_rbk_valids_0_T
  wire :rbk_valids_0
  wire :_GEN
  wire :maptable_io_remap_reqs_0_ldst, width: 6
  wire :maptable_io_remap_reqs_0_pdst, width: 6
  wire :maptable_io_remap_reqs_0_valid
  wire :freelist_io_dealloc_pregs_0_valid
  wire :freelist_io_dealloc_pregs_0_bits, width: 6

  instance :maptable, RenameMapTable
  port :clock => [:maptable, :clock]
  port :reset => [:maptable, :reset]
  port :io_dec_uops_0_lrs1 => [:maptable, :io_map_reqs_0_lrs1]
  port :io_dec_uops_0_lrs2 => [:maptable, :io_map_reqs_0_lrs2]
  port :io_dec_uops_0_ldst => [:maptable, :io_map_reqs_0_ldst]
  port [:maptable, :io_map_resps_0_prs1] => :_maptable_io_map_resps_0_prs1
  port [:maptable, :io_map_resps_0_prs2] => :_maptable_io_map_resps_0_prs2
  port [:maptable, :io_map_resps_0_stale_pdst] => :_maptable_io_map_resps_0_stale_pdst
  port :maptable_io_remap_reqs_0_ldst => [:maptable, :io_remap_reqs_0_ldst]
  port :maptable_io_remap_reqs_0_pdst => [:maptable, :io_remap_reqs_0_pdst]
  port :maptable_io_remap_reqs_0_valid => [:maptable, :io_remap_reqs_0_valid]
  port :ren2_br_tags_0_valid => [:maptable, :io_ren_br_tags_0_valid]
  port :r_uop_br_tag => [:maptable, :io_ren_br_tags_0_bits]
  port :io_brupdate_b2_uop_br_tag => [:maptable, :io_brupdate_b2_uop_br_tag]
  port :io_brupdate_b2_mispredict => [:maptable, :io_brupdate_b2_mispredict]
  port :io_rollback => [:maptable, :io_rollback]

  instance :freelist, RenameFreeList
  port :clock => [:freelist, :clock]
  port :reset => [:freelist, :reset]
  port :freelist_io_reqs_0 => [:freelist, :io_reqs_0]
  port [:freelist, :io_alloc_pregs_0_valid] => :_freelist_io_alloc_pregs_0_valid
  port [:freelist, :io_alloc_pregs_0_bits] => :_freelist_io_alloc_pregs_0_bits
  port :freelist_io_dealloc_pregs_0_valid => [:freelist, :io_dealloc_pregs_0_valid]
  port :freelist_io_dealloc_pregs_0_bits => [:freelist, :io_dealloc_pregs_0_bits]
  port :ren2_br_tags_0_valid => [:freelist, :io_ren_br_tags_0_valid]
  port :r_uop_br_tag => [:freelist, :io_ren_br_tags_0_bits]
  port :io_brupdate_b2_uop_br_tag => [:freelist, :io_brupdate_b2_uop_br_tag]
  port :io_brupdate_b2_mispredict => [:freelist, :io_brupdate_b2_mispredict]
  port :io_debug_rob_empty => [:freelist, :io_debug_pipeline_empty]

  instance :busytable, RenameBusyTable
  port :clock => [:busytable, :clock]
  port :reset => [:busytable, :reset]
  port :bypassed_uop_pdst => [:busytable, :io_ren_uops_0_pdst]
  port :r_uop_prs1 => [:busytable, :io_ren_uops_0_prs1]
  port :r_uop_prs2 => [:busytable, :io_ren_uops_0_prs2]
  port [:busytable, :io_busy_resps_0_prs1_busy] => :_busytable_io_busy_resps_0_prs1_busy
  port [:busytable, :io_busy_resps_0_prs2_busy] => :_busytable_io_busy_resps_0_prs2_busy
  port :freelist_io_reqs_0 => [:busytable, :io_rebusy_reqs_0]
  port :io_wakeups_0_bits_uop_pdst => [:busytable, :io_wb_pdsts_0]
  port :io_wakeups_1_bits_uop_pdst => [:busytable, :io_wb_pdsts_1]
  port :io_wakeups_2_bits_uop_pdst => [:busytable, :io_wb_pdsts_2]
  port :io_wakeups_0_valid => [:busytable, :io_wb_valids_0]
  port :io_wakeups_1_valid => [:busytable, :io_wb_valids_1]
  port :io_wakeups_2_valid => [:busytable, :io_wb_valids_2]

  sequential clock: :clock do
    r_valid <= mux(reset, lit(0, width: 1), ((~io_kill) & mux(io_dis_ready, io_dec_fire_0, (r_valid & (~io_dis_fire_0)))))
    r_uop_uopc <= mux(_GEN, r_uop_uopc, io_dec_uops_0_uopc)
    r_uop_inst <= mux(_GEN, r_uop_inst, io_dec_uops_0_inst)
    r_uop_debug_inst <= mux(_GEN, r_uop_debug_inst, io_dec_uops_0_debug_inst)
    r_uop_is_rvc <= mux(_GEN, r_uop_is_rvc, io_dec_uops_0_is_rvc)
    r_uop_debug_pc <= mux(_GEN, r_uop_debug_pc, io_dec_uops_0_debug_pc)
    r_uop_iq_type <= mux(_GEN, r_uop_iq_type, io_dec_uops_0_iq_type)
    r_uop_fu_code <= mux(_GEN, r_uop_fu_code, io_dec_uops_0_fu_code)
    r_uop_ctrl_br_type <= mux(_GEN, r_uop_ctrl_br_type, lit(0, width: 4))
    r_uop_ctrl_op1_sel <= mux(_GEN, r_uop_ctrl_op1_sel, lit(0, width: 2))
    r_uop_ctrl_op2_sel <= mux(_GEN, r_uop_ctrl_op2_sel, lit(0, width: 3))
    r_uop_ctrl_imm_sel <= mux(_GEN, r_uop_ctrl_imm_sel, lit(0, width: 3))
    r_uop_ctrl_op_fcn <= mux(_GEN, r_uop_ctrl_op_fcn, lit(0, width: 5))
    r_uop_ctrl_fcn_dw <= (_GEN & r_uop_ctrl_fcn_dw)
    r_uop_ctrl_csr_cmd <= mux(_GEN, r_uop_ctrl_csr_cmd, lit(0, width: 3))
    r_uop_ctrl_is_load <= (_GEN & r_uop_ctrl_is_load)
    r_uop_ctrl_is_sta <= (_GEN & r_uop_ctrl_is_sta)
    r_uop_ctrl_is_std <= (_GEN & r_uop_ctrl_is_std)
    r_uop_iw_state <= mux(_GEN, r_uop_iw_state, lit(0, width: 2))
    r_uop_iw_p1_poisoned <= (_GEN & r_uop_iw_p1_poisoned)
    r_uop_iw_p2_poisoned <= (_GEN & r_uop_iw_p2_poisoned)
    r_uop_is_br <= mux(_GEN, r_uop_is_br, io_dec_uops_0_is_br)
    r_uop_is_jalr <= mux(_GEN, r_uop_is_jalr, io_dec_uops_0_is_jalr)
    r_uop_is_jal <= mux(_GEN, r_uop_is_jal, io_dec_uops_0_is_jal)
    r_uop_is_sfb <= mux(_GEN, r_uop_is_sfb, io_dec_uops_0_is_sfb)
    r_uop_br_mask <= (mux(_GEN, r_uop_br_mask, io_dec_uops_0_br_mask) & (~io_brupdate_b1_resolve_mask))
    r_uop_br_tag <= mux(_GEN, r_uop_br_tag, io_dec_uops_0_br_tag)
    r_uop_ftq_idx <= mux(_GEN, r_uop_ftq_idx, io_dec_uops_0_ftq_idx)
    r_uop_edge_inst <= mux(_GEN, r_uop_edge_inst, io_dec_uops_0_edge_inst)
    r_uop_pc_lob <= mux(_GEN, r_uop_pc_lob, io_dec_uops_0_pc_lob)
    r_uop_taken <= mux(_GEN, r_uop_taken, io_dec_uops_0_taken)
    r_uop_imm_packed <= mux(_GEN, r_uop_imm_packed, io_dec_uops_0_imm_packed)
    r_uop_csr_addr <= mux(_GEN, r_uop_csr_addr, lit(0, width: 12))
    r_uop_rxq_idx <= mux(_GEN, r_uop_rxq_idx, lit(0, width: 2))
    r_uop_prs1 <= mux((freelist_io_reqs_0 & (r_uop_ldst == mux(_GEN, r_uop_lrs1, io_dec_uops_0_lrs1))), bypassed_uop_pdst, mux(_GEN, r_uop_prs1, _maptable_io_map_resps_0_prs1))
    r_uop_prs2 <= mux((freelist_io_reqs_0 & (r_uop_ldst == mux(_GEN, r_uop_lrs2, io_dec_uops_0_lrs2))), bypassed_uop_pdst, mux(_GEN, r_uop_prs2, _maptable_io_map_resps_0_prs2))
    r_uop_stale_pdst <= mux((freelist_io_reqs_0 & (r_uop_ldst == mux(_GEN, r_uop_ldst, io_dec_uops_0_ldst))), bypassed_uop_pdst, mux(_GEN, r_uop_stale_pdst, _maptable_io_map_resps_0_stale_pdst))
    r_uop_exception <= mux(_GEN, r_uop_exception, io_dec_uops_0_exception)
    r_uop_exc_cause <= mux(_GEN, r_uop_exc_cause, io_dec_uops_0_exc_cause)
    r_uop_bypassable <= mux(_GEN, r_uop_bypassable, io_dec_uops_0_bypassable)
    r_uop_mem_cmd <= mux(_GEN, r_uop_mem_cmd, io_dec_uops_0_mem_cmd)
    r_uop_mem_size <= mux(_GEN, r_uop_mem_size, io_dec_uops_0_mem_size)
    r_uop_mem_signed <= mux(_GEN, r_uop_mem_signed, io_dec_uops_0_mem_signed)
    r_uop_is_fence <= mux(_GEN, r_uop_is_fence, io_dec_uops_0_is_fence)
    r_uop_is_fencei <= mux(_GEN, r_uop_is_fencei, io_dec_uops_0_is_fencei)
    r_uop_is_amo <= mux(_GEN, r_uop_is_amo, io_dec_uops_0_is_amo)
    r_uop_uses_ldq <= mux(_GEN, r_uop_uses_ldq, io_dec_uops_0_uses_ldq)
    r_uop_uses_stq <= mux(_GEN, r_uop_uses_stq, io_dec_uops_0_uses_stq)
    r_uop_is_sys_pc2epc <= mux(_GEN, r_uop_is_sys_pc2epc, io_dec_uops_0_is_sys_pc2epc)
    r_uop_is_unique <= mux(_GEN, r_uop_is_unique, io_dec_uops_0_is_unique)
    r_uop_flush_on_commit <= mux(_GEN, r_uop_flush_on_commit, io_dec_uops_0_flush_on_commit)
    r_uop_ldst_is_rs1 <= (_GEN & r_uop_ldst_is_rs1)
    r_uop_ldst <= mux(_GEN, r_uop_ldst, io_dec_uops_0_ldst)
    r_uop_lrs1 <= mux(_GEN, r_uop_lrs1, io_dec_uops_0_lrs1)
    r_uop_lrs2 <= mux(_GEN, r_uop_lrs2, io_dec_uops_0_lrs2)
    r_uop_lrs3 <= mux(_GEN, r_uop_lrs3, io_dec_uops_0_lrs3)
    r_uop_ldst_val <= mux(_GEN, r_uop_ldst_val, io_dec_uops_0_ldst_val)
    r_uop_dst_rtype <= mux(_GEN, r_uop_dst_rtype, io_dec_uops_0_dst_rtype)
    r_uop_lrs1_rtype <= mux(_GEN, r_uop_lrs1_rtype, io_dec_uops_0_lrs1_rtype)
    r_uop_lrs2_rtype <= mux(_GEN, r_uop_lrs2_rtype, io_dec_uops_0_lrs2_rtype)
    r_uop_frs3_en <= mux(_GEN, r_uop_frs3_en, io_dec_uops_0_frs3_en)
    r_uop_fp_val <= mux(_GEN, r_uop_fp_val, io_dec_uops_0_fp_val)
    r_uop_fp_single <= mux(_GEN, r_uop_fp_single, io_dec_uops_0_fp_single)
    r_uop_xcpt_pf_if <= mux(_GEN, r_uop_xcpt_pf_if, io_dec_uops_0_xcpt_pf_if)
    r_uop_xcpt_ae_if <= mux(_GEN, r_uop_xcpt_ae_if, io_dec_uops_0_xcpt_ae_if)
    r_uop_xcpt_ma_if <= (_GEN & r_uop_xcpt_ma_if)
    r_uop_bp_debug_if <= mux(_GEN, r_uop_bp_debug_if, io_dec_uops_0_bp_debug_if)
    r_uop_bp_xcpt_if <= mux(_GEN, r_uop_bp_xcpt_if, io_dec_uops_0_bp_xcpt_if)
    r_uop_debug_fsrc <= mux(_GEN, r_uop_debug_fsrc, io_dec_uops_0_debug_fsrc)
    r_uop_debug_tsrc <= mux(_GEN, r_uop_debug_tsrc, lit(0, width: 2))
  end

  behavior do
    _io_ren_stalls_0_T <= (r_uop_dst_rtype == lit(0, width: 2))
    freelist_io_reqs_0 <= ((r_uop_ldst_val & _io_ren_stalls_0_T) & io_dis_fire_0)
    ren2_br_tags_0_valid <= (io_dis_fire_0 & ((r_uop_is_br & (~r_uop_is_sfb)) | r_uop_is_jalr))
    _rbk_valids_0_T <= (io_com_uops_0_dst_rtype == lit(0, width: 2))
    rbk_valids_0 <= ((io_com_uops_0_ldst_val & _rbk_valids_0_T) & io_rbk_valids_0)
    bypassed_uop_pdst <= mux(reduce_or(r_uop_ldst), _freelist_io_alloc_pregs_0_bits, lit(0, width: 6))
    _GEN <= (io_kill | (~io_dis_ready))
    io_ren_stalls_0 <= (_io_ren_stalls_0_T & (~_freelist_io_alloc_pregs_0_valid))
    io_ren2_mask_0 <= r_valid
    io_ren2_uops_0_uopc <= r_uop_uopc
    io_ren2_uops_0_inst <= r_uop_inst
    io_ren2_uops_0_debug_inst <= r_uop_debug_inst
    io_ren2_uops_0_is_rvc <= r_uop_is_rvc
    io_ren2_uops_0_debug_pc <= r_uop_debug_pc
    io_ren2_uops_0_iq_type <= r_uop_iq_type
    io_ren2_uops_0_fu_code <= r_uop_fu_code
    io_ren2_uops_0_ctrl_br_type <= r_uop_ctrl_br_type
    io_ren2_uops_0_ctrl_op1_sel <= r_uop_ctrl_op1_sel
    io_ren2_uops_0_ctrl_op2_sel <= r_uop_ctrl_op2_sel
    io_ren2_uops_0_ctrl_imm_sel <= r_uop_ctrl_imm_sel
    io_ren2_uops_0_ctrl_op_fcn <= r_uop_ctrl_op_fcn
    io_ren2_uops_0_ctrl_fcn_dw <= r_uop_ctrl_fcn_dw
    io_ren2_uops_0_ctrl_csr_cmd <= r_uop_ctrl_csr_cmd
    io_ren2_uops_0_ctrl_is_load <= r_uop_ctrl_is_load
    io_ren2_uops_0_ctrl_is_sta <= r_uop_ctrl_is_sta
    io_ren2_uops_0_ctrl_is_std <= r_uop_ctrl_is_std
    io_ren2_uops_0_iw_state <= r_uop_iw_state
    io_ren2_uops_0_iw_p1_poisoned <= r_uop_iw_p1_poisoned
    io_ren2_uops_0_iw_p2_poisoned <= r_uop_iw_p2_poisoned
    io_ren2_uops_0_is_br <= r_uop_is_br
    io_ren2_uops_0_is_jalr <= r_uop_is_jalr
    io_ren2_uops_0_is_jal <= r_uop_is_jal
    io_ren2_uops_0_is_sfb <= r_uop_is_sfb
    io_ren2_uops_0_br_mask <= (r_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    io_ren2_uops_0_br_tag <= r_uop_br_tag
    io_ren2_uops_0_ftq_idx <= r_uop_ftq_idx
    io_ren2_uops_0_edge_inst <= r_uop_edge_inst
    io_ren2_uops_0_pc_lob <= r_uop_pc_lob
    io_ren2_uops_0_taken <= r_uop_taken
    io_ren2_uops_0_imm_packed <= r_uop_imm_packed
    io_ren2_uops_0_csr_addr <= r_uop_csr_addr
    io_ren2_uops_0_rxq_idx <= r_uop_rxq_idx
    io_ren2_uops_0_pdst <= bypassed_uop_pdst
    io_ren2_uops_0_prs1 <= r_uop_prs1
    io_ren2_uops_0_prs2 <= r_uop_prs2
    io_ren2_uops_0_prs1_busy <= ((r_uop_lrs1_rtype == lit(0, width: 2)) & _busytable_io_busy_resps_0_prs1_busy)
    io_ren2_uops_0_prs2_busy <= ((r_uop_lrs2_rtype == lit(0, width: 2)) & _busytable_io_busy_resps_0_prs2_busy)
    io_ren2_uops_0_stale_pdst <= r_uop_stale_pdst
    io_ren2_uops_0_exception <= r_uop_exception
    io_ren2_uops_0_exc_cause <= r_uop_exc_cause
    io_ren2_uops_0_bypassable <= r_uop_bypassable
    io_ren2_uops_0_mem_cmd <= r_uop_mem_cmd
    io_ren2_uops_0_mem_size <= r_uop_mem_size
    io_ren2_uops_0_mem_signed <= r_uop_mem_signed
    io_ren2_uops_0_is_fence <= r_uop_is_fence
    io_ren2_uops_0_is_fencei <= r_uop_is_fencei
    io_ren2_uops_0_is_amo <= r_uop_is_amo
    io_ren2_uops_0_uses_ldq <= r_uop_uses_ldq
    io_ren2_uops_0_uses_stq <= r_uop_uses_stq
    io_ren2_uops_0_is_sys_pc2epc <= r_uop_is_sys_pc2epc
    io_ren2_uops_0_is_unique <= r_uop_is_unique
    io_ren2_uops_0_flush_on_commit <= r_uop_flush_on_commit
    io_ren2_uops_0_ldst_is_rs1 <= r_uop_ldst_is_rs1
    io_ren2_uops_0_ldst <= r_uop_ldst
    io_ren2_uops_0_lrs1 <= r_uop_lrs1
    io_ren2_uops_0_lrs2 <= r_uop_lrs2
    io_ren2_uops_0_lrs3 <= r_uop_lrs3
    io_ren2_uops_0_ldst_val <= r_uop_ldst_val
    io_ren2_uops_0_dst_rtype <= r_uop_dst_rtype
    io_ren2_uops_0_lrs1_rtype <= r_uop_lrs1_rtype
    io_ren2_uops_0_lrs2_rtype <= r_uop_lrs2_rtype
    io_ren2_uops_0_frs3_en <= r_uop_frs3_en
    io_ren2_uops_0_fp_val <= r_uop_fp_val
    io_ren2_uops_0_fp_single <= r_uop_fp_single
    io_ren2_uops_0_xcpt_pf_if <= r_uop_xcpt_pf_if
    io_ren2_uops_0_xcpt_ae_if <= r_uop_xcpt_ae_if
    io_ren2_uops_0_xcpt_ma_if <= r_uop_xcpt_ma_if
    io_ren2_uops_0_bp_debug_if <= r_uop_bp_debug_if
    io_ren2_uops_0_bp_xcpt_if <= r_uop_bp_xcpt_if
    io_ren2_uops_0_debug_fsrc <= r_uop_debug_fsrc
    io_ren2_uops_0_debug_tsrc <= r_uop_debug_tsrc
    maptable_io_remap_reqs_0_ldst <= mux(io_rollback, io_com_uops_0_ldst, r_uop_ldst)
    maptable_io_remap_reqs_0_pdst <= mux(io_rollback, io_com_uops_0_stale_pdst, bypassed_uop_pdst)
    maptable_io_remap_reqs_0_valid <= (freelist_io_reqs_0 | rbk_valids_0)
    freelist_io_dealloc_pregs_0_valid <= (((io_com_uops_0_ldst_val & _rbk_valids_0_T) & io_com_valids_0) | rbk_valids_0)
    freelist_io_dealloc_pregs_0_bits <= mux(io_rollback, io_com_uops_0_pdst, io_com_uops_0_stale_pdst)
  end
end
