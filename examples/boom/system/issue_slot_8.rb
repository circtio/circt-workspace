# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/IssueSlot_8.sv:64 (fixed configuration)
class IssueSlot8 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "IssueSlot_8"
  end

  input :clock
  input :reset
  output :io_valid
  output :io_will_be_valid
  output :io_request
  input :io_grant
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_kill
  input :io_clear
  input :io_ldspec_miss
  input :io_wakeup_ports_0_valid
  input :io_wakeup_ports_0_bits_pdst, width: 6
  input :io_wakeup_ports_1_valid
  input :io_wakeup_ports_1_bits_pdst, width: 6
  input :io_wakeup_ports_2_valid
  input :io_wakeup_ports_2_bits_pdst, width: 6
  input :io_spec_ld_wakeup_0_valid
  input :io_spec_ld_wakeup_0_bits, width: 6
  input :io_in_uop_valid
  input :io_in_uop_bits_uopc, width: 7
  input :io_in_uop_bits_inst, width: 32
  input :io_in_uop_bits_debug_inst, width: 32
  input :io_in_uop_bits_is_rvc
  input :io_in_uop_bits_debug_pc, width: 40
  input :io_in_uop_bits_iq_type, width: 3
  input :io_in_uop_bits_fu_code, width: 10
  input :io_in_uop_bits_iw_state, width: 2
  input :io_in_uop_bits_iw_p1_poisoned
  input :io_in_uop_bits_iw_p2_poisoned
  input :io_in_uop_bits_is_br
  input :io_in_uop_bits_is_jalr
  input :io_in_uop_bits_is_jal
  input :io_in_uop_bits_is_sfb
  input :io_in_uop_bits_br_mask, width: 8
  input :io_in_uop_bits_br_tag, width: 3
  input :io_in_uop_bits_ftq_idx, width: 4
  input :io_in_uop_bits_edge_inst
  input :io_in_uop_bits_pc_lob, width: 6
  input :io_in_uop_bits_taken
  input :io_in_uop_bits_imm_packed, width: 20
  input :io_in_uop_bits_csr_addr, width: 12
  input :io_in_uop_bits_rob_idx, width: 5
  input :io_in_uop_bits_ldq_idx, width: 3
  input :io_in_uop_bits_stq_idx, width: 3
  input :io_in_uop_bits_rxq_idx, width: 2
  input :io_in_uop_bits_pdst, width: 6
  input :io_in_uop_bits_prs1, width: 6
  input :io_in_uop_bits_prs2, width: 6
  input :io_in_uop_bits_prs3, width: 6
  input :io_in_uop_bits_ppred, width: 4
  input :io_in_uop_bits_prs1_busy
  input :io_in_uop_bits_prs2_busy
  input :io_in_uop_bits_prs3_busy
  input :io_in_uop_bits_ppred_busy
  input :io_in_uop_bits_stale_pdst, width: 6
  input :io_in_uop_bits_exception
  input :io_in_uop_bits_exc_cause, width: 64
  input :io_in_uop_bits_bypassable
  input :io_in_uop_bits_mem_cmd, width: 5
  input :io_in_uop_bits_mem_size, width: 2
  input :io_in_uop_bits_mem_signed
  input :io_in_uop_bits_is_fence
  input :io_in_uop_bits_is_fencei
  input :io_in_uop_bits_is_amo
  input :io_in_uop_bits_uses_ldq
  input :io_in_uop_bits_uses_stq
  input :io_in_uop_bits_is_sys_pc2epc
  input :io_in_uop_bits_is_unique
  input :io_in_uop_bits_flush_on_commit
  input :io_in_uop_bits_ldst_is_rs1
  input :io_in_uop_bits_ldst, width: 6
  input :io_in_uop_bits_lrs1, width: 6
  input :io_in_uop_bits_lrs2, width: 6
  input :io_in_uop_bits_lrs3, width: 6
  input :io_in_uop_bits_ldst_val
  input :io_in_uop_bits_dst_rtype, width: 2
  input :io_in_uop_bits_lrs1_rtype, width: 2
  input :io_in_uop_bits_lrs2_rtype, width: 2
  input :io_in_uop_bits_frs3_en
  input :io_in_uop_bits_fp_val
  input :io_in_uop_bits_fp_single
  input :io_in_uop_bits_xcpt_pf_if
  input :io_in_uop_bits_xcpt_ae_if
  input :io_in_uop_bits_xcpt_ma_if
  input :io_in_uop_bits_bp_debug_if
  input :io_in_uop_bits_bp_xcpt_if
  input :io_in_uop_bits_debug_fsrc, width: 2
  input :io_in_uop_bits_debug_tsrc, width: 2
  output :io_out_uop_uopc, width: 7
  output :io_out_uop_inst, width: 32
  output :io_out_uop_debug_inst, width: 32
  output :io_out_uop_is_rvc
  output :io_out_uop_debug_pc, width: 40
  output :io_out_uop_iq_type, width: 3
  output :io_out_uop_fu_code, width: 10
  output :io_out_uop_iw_state, width: 2
  output :io_out_uop_iw_p1_poisoned
  output :io_out_uop_iw_p2_poisoned
  output :io_out_uop_is_br
  output :io_out_uop_is_jalr
  output :io_out_uop_is_jal
  output :io_out_uop_is_sfb
  output :io_out_uop_br_mask, width: 8
  output :io_out_uop_br_tag, width: 3
  output :io_out_uop_ftq_idx, width: 4
  output :io_out_uop_edge_inst
  output :io_out_uop_pc_lob, width: 6
  output :io_out_uop_taken
  output :io_out_uop_imm_packed, width: 20
  output :io_out_uop_csr_addr, width: 12
  output :io_out_uop_rob_idx, width: 5
  output :io_out_uop_ldq_idx, width: 3
  output :io_out_uop_stq_idx, width: 3
  output :io_out_uop_rxq_idx, width: 2
  output :io_out_uop_pdst, width: 6
  output :io_out_uop_prs1, width: 6
  output :io_out_uop_prs2, width: 6
  output :io_out_uop_prs3, width: 6
  output :io_out_uop_ppred, width: 4
  output :io_out_uop_prs1_busy
  output :io_out_uop_prs2_busy
  output :io_out_uop_prs3_busy
  output :io_out_uop_ppred_busy
  output :io_out_uop_stale_pdst, width: 6
  output :io_out_uop_exception
  output :io_out_uop_exc_cause, width: 64
  output :io_out_uop_bypassable
  output :io_out_uop_mem_cmd, width: 5
  output :io_out_uop_mem_size, width: 2
  output :io_out_uop_mem_signed
  output :io_out_uop_is_fence
  output :io_out_uop_is_fencei
  output :io_out_uop_is_amo
  output :io_out_uop_uses_ldq
  output :io_out_uop_uses_stq
  output :io_out_uop_is_sys_pc2epc
  output :io_out_uop_is_unique
  output :io_out_uop_flush_on_commit
  output :io_out_uop_ldst_is_rs1
  output :io_out_uop_ldst, width: 6
  output :io_out_uop_lrs1, width: 6
  output :io_out_uop_lrs2, width: 6
  output :io_out_uop_lrs3, width: 6
  output :io_out_uop_ldst_val
  output :io_out_uop_dst_rtype, width: 2
  output :io_out_uop_lrs1_rtype, width: 2
  output :io_out_uop_lrs2_rtype, width: 2
  output :io_out_uop_frs3_en
  output :io_out_uop_fp_val
  output :io_out_uop_fp_single
  output :io_out_uop_xcpt_pf_if
  output :io_out_uop_xcpt_ae_if
  output :io_out_uop_xcpt_ma_if
  output :io_out_uop_bp_debug_if
  output :io_out_uop_bp_xcpt_if
  output :io_out_uop_debug_fsrc, width: 2
  output :io_out_uop_debug_tsrc, width: 2
  output :io_uop_uopc, width: 7
  output :io_uop_inst, width: 32
  output :io_uop_debug_inst, width: 32
  output :io_uop_is_rvc
  output :io_uop_debug_pc, width: 40
  output :io_uop_iq_type, width: 3
  output :io_uop_fu_code, width: 10
  output :io_uop_iw_state, width: 2
  output :io_uop_iw_p1_poisoned
  output :io_uop_iw_p2_poisoned
  output :io_uop_is_br
  output :io_uop_is_jalr
  output :io_uop_is_jal
  output :io_uop_is_sfb
  output :io_uop_br_mask, width: 8
  output :io_uop_br_tag, width: 3
  output :io_uop_ftq_idx, width: 4
  output :io_uop_edge_inst
  output :io_uop_pc_lob, width: 6
  output :io_uop_taken
  output :io_uop_imm_packed, width: 20
  output :io_uop_csr_addr, width: 12
  output :io_uop_rob_idx, width: 5
  output :io_uop_ldq_idx, width: 3
  output :io_uop_stq_idx, width: 3
  output :io_uop_rxq_idx, width: 2
  output :io_uop_pdst, width: 6
  output :io_uop_prs1, width: 6
  output :io_uop_prs2, width: 6
  output :io_uop_prs3, width: 6
  output :io_uop_ppred, width: 4
  output :io_uop_prs1_busy
  output :io_uop_prs2_busy
  output :io_uop_prs3_busy
  output :io_uop_ppred_busy
  output :io_uop_stale_pdst, width: 6
  output :io_uop_exception
  output :io_uop_exc_cause, width: 64
  output :io_uop_bypassable
  output :io_uop_mem_cmd, width: 5
  output :io_uop_mem_size, width: 2
  output :io_uop_mem_signed
  output :io_uop_is_fence
  output :io_uop_is_fencei
  output :io_uop_is_amo
  output :io_uop_uses_ldq
  output :io_uop_uses_stq
  output :io_uop_is_sys_pc2epc
  output :io_uop_is_unique
  output :io_uop_flush_on_commit
  output :io_uop_ldst_is_rs1
  output :io_uop_ldst, width: 6
  output :io_uop_lrs1, width: 6
  output :io_uop_lrs2, width: 6
  output :io_uop_lrs3, width: 6
  output :io_uop_ldst_val
  output :io_uop_dst_rtype, width: 2
  output :io_uop_lrs1_rtype, width: 2
  output :io_uop_lrs2_rtype, width: 2
  output :io_uop_frs3_en
  output :io_uop_fp_val
  output :io_uop_fp_single
  output :io_uop_xcpt_pf_if
  output :io_uop_xcpt_ae_if
  output :io_uop_xcpt_ma_if
  output :io_uop_bp_debug_if
  output :io_uop_bp_xcpt_if
  output :io_uop_debug_fsrc, width: 2
  output :io_uop_debug_tsrc, width: 2

  wire :state, width: 2
  wire :p1
  wire :p2
  wire :p3
  wire :ppred
  wire :p1_poisoned
  wire :p2_poisoned
  wire :next_p1_poisoned
  wire :next_p2_poisoned
  wire :slot_uop_uopc, width: 7
  wire :slot_uop_inst, width: 32
  wire :slot_uop_debug_inst, width: 32
  wire :slot_uop_is_rvc
  wire :slot_uop_debug_pc, width: 40
  wire :slot_uop_iq_type, width: 3
  wire :slot_uop_fu_code, width: 10
  wire :slot_uop_iw_state, width: 2
  wire :slot_uop_is_br
  wire :slot_uop_is_jalr
  wire :slot_uop_is_jal
  wire :slot_uop_is_sfb
  wire :slot_uop_br_mask, width: 8
  wire :slot_uop_br_tag, width: 3
  wire :slot_uop_ftq_idx, width: 4
  wire :slot_uop_edge_inst
  wire :slot_uop_pc_lob, width: 6
  wire :slot_uop_taken
  wire :slot_uop_imm_packed, width: 20
  wire :slot_uop_csr_addr, width: 12
  wire :slot_uop_rob_idx, width: 5
  wire :slot_uop_ldq_idx, width: 3
  wire :slot_uop_stq_idx, width: 3
  wire :slot_uop_rxq_idx, width: 2
  wire :slot_uop_pdst, width: 6
  wire :slot_uop_prs1, width: 6
  wire :slot_uop_prs2, width: 6
  wire :slot_uop_prs3, width: 6
  wire :slot_uop_ppred, width: 4
  wire :slot_uop_prs1_busy
  wire :slot_uop_prs2_busy
  wire :slot_uop_prs3_busy
  wire :slot_uop_ppred_busy
  wire :slot_uop_stale_pdst, width: 6
  wire :slot_uop_exception
  wire :slot_uop_exc_cause, width: 64
  wire :slot_uop_bypassable
  wire :slot_uop_mem_cmd, width: 5
  wire :slot_uop_mem_size, width: 2
  wire :slot_uop_mem_signed
  wire :slot_uop_is_fence
  wire :slot_uop_is_fencei
  wire :slot_uop_is_amo
  wire :slot_uop_uses_ldq
  wire :slot_uop_uses_stq
  wire :slot_uop_is_sys_pc2epc
  wire :slot_uop_is_unique
  wire :slot_uop_flush_on_commit
  wire :slot_uop_ldst_is_rs1
  wire :slot_uop_ldst, width: 6
  wire :slot_uop_lrs1, width: 6
  wire :slot_uop_lrs2, width: 6
  wire :slot_uop_lrs3, width: 6
  wire :slot_uop_ldst_val
  wire :slot_uop_dst_rtype, width: 2
  wire :slot_uop_lrs1_rtype, width: 2
  wire :slot_uop_lrs2_rtype, width: 2
  wire :slot_uop_frs3_en
  wire :slot_uop_fp_val
  wire :slot_uop_fp_single
  wire :slot_uop_xcpt_pf_if
  wire :slot_uop_xcpt_ae_if
  wire :slot_uop_xcpt_ma_if
  wire :slot_uop_bp_debug_if
  wire :slot_uop_bp_xcpt_if
  wire :slot_uop_debug_fsrc, width: 2
  wire :slot_uop_debug_tsrc, width: 2
  wire :next_uop_prs1, width: 6
  wire :next_uop_prs2, width: 6
  wire :_GEN
  wire :_GEN_0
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
  wire :next_br_mask, width: 8
  wire :_GEN_11
  wire :_may_vacate_T
  wire :_may_vacate_T_1
  wire :_GEN_12
  wire :_GEN_13
  wire :_GEN_14
  wire :next_uop_prs3, width: 6

  sequential clock: :clock do
    _state_1 = mux((io_clear | _GEN_11), lit(0, width: 2), mux(_GEN_1, mux((~_GEN_2), lit(0, width: 2), state), mux(_GEN_3, lit(1, width: 2), state)))
    state <= mux(reset, lit(0, width: 2), mux(io_kill, lit(0, width: 2), mux(io_in_uop_valid, io_in_uop_bits_iw_state, _state_1)))
    _p1_2 = ((_GEN_9 | (io_wakeup_ports_2_valid & (io_wakeup_ports_2_bits_pdst == next_uop_prs1))) | (io_wakeup_ports_1_valid & (io_wakeup_ports_1_bits_pdst == next_uop_prs1)))
    _p1_3 = ((_p1_2 | (io_wakeup_ports_0_valid & (io_wakeup_ports_0_bits_pdst == next_uop_prs1))) | ((~_GEN_7) & mux(io_in_uop_valid, (~io_in_uop_bits_prs1_busy), p1)))
    p1 <= mux(reset, lit(0, width: 1), _p1_3)
    _p2_4 = ((_GEN_10 | (io_wakeup_ports_2_valid & (io_wakeup_ports_2_bits_pdst == next_uop_prs2))) | (io_wakeup_ports_1_valid & (io_wakeup_ports_1_bits_pdst == next_uop_prs2)))
    _p2_5 = ((_p2_4 | (io_wakeup_ports_0_valid & (io_wakeup_ports_0_bits_pdst == next_uop_prs2))) | ((~_GEN_8) & mux(io_in_uop_valid, (~io_in_uop_bits_prs2_busy), p2)))
    p2 <= mux(reset, lit(0, width: 1), _p2_5)
    _p3_6 = ((io_wakeup_ports_2_valid & (io_wakeup_ports_2_bits_pdst == next_uop_prs3)) | (io_wakeup_ports_1_valid & (io_wakeup_ports_1_bits_pdst == next_uop_prs3)))
    _p3_7 = ((_p3_6 | (io_wakeup_ports_0_valid & (io_wakeup_ports_0_bits_pdst == next_uop_prs3))) | mux(io_in_uop_valid, (~io_in_uop_bits_prs3_busy), p3))
    p3 <= mux(reset, lit(0, width: 1), _p3_7)
    ppred <= mux(reset, lit(0, width: 1), mux(io_in_uop_valid, (~io_in_uop_bits_ppred_busy), ppred))
    p1_poisoned <= mux(reset, lit(0, width: 1), _GEN_9)
    p2_poisoned <= mux(reset, lit(0, width: 1), _GEN_10)
    slot_uop_uopc <= mux(reset, lit(0, width: 7), mux(io_in_uop_valid, io_in_uop_bits_uopc, mux(_GEN_5, slot_uop_uopc, lit(3, width: 7))))
    slot_uop_pdst <= mux(reset, lit(0, width: 6), mux(io_in_uop_valid, io_in_uop_bits_pdst, slot_uop_pdst))
    slot_uop_bypassable <= mux(reset, lit(0, width: 1), mux(io_in_uop_valid, io_in_uop_bits_bypassable, slot_uop_bypassable))
    slot_uop_uses_ldq <= mux(reset, lit(0, width: 1), mux(io_in_uop_valid, io_in_uop_bits_uses_ldq, slot_uop_uses_ldq))
    slot_uop_uses_stq <= mux(reset, lit(0, width: 1), mux(io_in_uop_valid, io_in_uop_bits_uses_stq, slot_uop_uses_stq))
    slot_uop_dst_rtype <= mux(reset, lit(2, width: 2), mux(io_in_uop_valid, io_in_uop_bits_dst_rtype, slot_uop_dst_rtype))
    slot_uop_fp_val <= mux(reset, lit(0, width: 1), mux(io_in_uop_valid, io_in_uop_bits_fp_val, slot_uop_fp_val))
    slot_uop_inst <= mux(io_in_uop_valid, io_in_uop_bits_inst, slot_uop_inst)
    slot_uop_debug_inst <= mux(io_in_uop_valid, io_in_uop_bits_debug_inst, slot_uop_debug_inst)
    slot_uop_is_rvc <= mux(io_in_uop_valid, io_in_uop_bits_is_rvc, slot_uop_is_rvc)
    slot_uop_debug_pc <= mux(io_in_uop_valid, io_in_uop_bits_debug_pc, slot_uop_debug_pc)
    slot_uop_iq_type <= mux(io_in_uop_valid, io_in_uop_bits_iq_type, slot_uop_iq_type)
    slot_uop_fu_code <= mux(io_in_uop_valid, io_in_uop_bits_fu_code, slot_uop_fu_code)
    slot_uop_iw_state <= mux(io_in_uop_valid, io_in_uop_bits_iw_state, slot_uop_iw_state)
    slot_uop_is_br <= mux(io_in_uop_valid, io_in_uop_bits_is_br, slot_uop_is_br)
    slot_uop_is_jalr <= mux(io_in_uop_valid, io_in_uop_bits_is_jalr, slot_uop_is_jalr)
    slot_uop_is_jal <= mux(io_in_uop_valid, io_in_uop_bits_is_jal, slot_uop_is_jal)
    slot_uop_is_sfb <= mux(io_in_uop_valid, io_in_uop_bits_is_sfb, slot_uop_is_sfb)
    slot_uop_br_tag <= mux(io_in_uop_valid, io_in_uop_bits_br_tag, slot_uop_br_tag)
    slot_uop_ftq_idx <= mux(io_in_uop_valid, io_in_uop_bits_ftq_idx, slot_uop_ftq_idx)
    slot_uop_edge_inst <= mux(io_in_uop_valid, io_in_uop_bits_edge_inst, slot_uop_edge_inst)
    slot_uop_pc_lob <= mux(io_in_uop_valid, io_in_uop_bits_pc_lob, slot_uop_pc_lob)
    slot_uop_taken <= mux(io_in_uop_valid, io_in_uop_bits_taken, slot_uop_taken)
    slot_uop_imm_packed <= mux(io_in_uop_valid, io_in_uop_bits_imm_packed, slot_uop_imm_packed)
    slot_uop_csr_addr <= mux(io_in_uop_valid, io_in_uop_bits_csr_addr, slot_uop_csr_addr)
    slot_uop_rob_idx <= mux(io_in_uop_valid, io_in_uop_bits_rob_idx, slot_uop_rob_idx)
    slot_uop_ldq_idx <= mux(io_in_uop_valid, io_in_uop_bits_ldq_idx, slot_uop_ldq_idx)
    slot_uop_stq_idx <= mux(io_in_uop_valid, io_in_uop_bits_stq_idx, slot_uop_stq_idx)
    slot_uop_rxq_idx <= mux(io_in_uop_valid, io_in_uop_bits_rxq_idx, slot_uop_rxq_idx)
    slot_uop_prs1 <= mux(io_in_uop_valid, io_in_uop_bits_prs1, slot_uop_prs1)
    slot_uop_prs2 <= mux(io_in_uop_valid, io_in_uop_bits_prs2, slot_uop_prs2)
    slot_uop_prs3 <= mux(io_in_uop_valid, io_in_uop_bits_prs3, slot_uop_prs3)
    slot_uop_ppred <= mux(io_in_uop_valid, io_in_uop_bits_ppred, slot_uop_ppred)
    slot_uop_prs1_busy <= mux(io_in_uop_valid, io_in_uop_bits_prs1_busy, slot_uop_prs1_busy)
    slot_uop_prs2_busy <= mux(io_in_uop_valid, io_in_uop_bits_prs2_busy, slot_uop_prs2_busy)
    slot_uop_prs3_busy <= mux(io_in_uop_valid, io_in_uop_bits_prs3_busy, slot_uop_prs3_busy)
    slot_uop_ppred_busy <= mux(io_in_uop_valid, io_in_uop_bits_ppred_busy, slot_uop_ppred_busy)
    slot_uop_stale_pdst <= mux(io_in_uop_valid, io_in_uop_bits_stale_pdst, slot_uop_stale_pdst)
    slot_uop_exception <= mux(io_in_uop_valid, io_in_uop_bits_exception, slot_uop_exception)
    slot_uop_exc_cause <= mux(io_in_uop_valid, io_in_uop_bits_exc_cause, slot_uop_exc_cause)
    slot_uop_mem_cmd <= mux(io_in_uop_valid, io_in_uop_bits_mem_cmd, slot_uop_mem_cmd)
    slot_uop_mem_size <= mux(io_in_uop_valid, io_in_uop_bits_mem_size, slot_uop_mem_size)
    slot_uop_mem_signed <= mux(io_in_uop_valid, io_in_uop_bits_mem_signed, slot_uop_mem_signed)
    slot_uop_is_fence <= mux(io_in_uop_valid, io_in_uop_bits_is_fence, slot_uop_is_fence)
    slot_uop_is_fencei <= mux(io_in_uop_valid, io_in_uop_bits_is_fencei, slot_uop_is_fencei)
    slot_uop_is_amo <= mux(io_in_uop_valid, io_in_uop_bits_is_amo, slot_uop_is_amo)
    slot_uop_is_sys_pc2epc <= mux(io_in_uop_valid, io_in_uop_bits_is_sys_pc2epc, slot_uop_is_sys_pc2epc)
    slot_uop_is_unique <= mux(io_in_uop_valid, io_in_uop_bits_is_unique, slot_uop_is_unique)
    slot_uop_flush_on_commit <= mux(io_in_uop_valid, io_in_uop_bits_flush_on_commit, slot_uop_flush_on_commit)
    slot_uop_ldst_is_rs1 <= mux(io_in_uop_valid, io_in_uop_bits_ldst_is_rs1, slot_uop_ldst_is_rs1)
    slot_uop_ldst <= mux(io_in_uop_valid, io_in_uop_bits_ldst, slot_uop_ldst)
    slot_uop_lrs1 <= mux(io_in_uop_valid, io_in_uop_bits_lrs1, slot_uop_lrs1)
    slot_uop_lrs2 <= mux(io_in_uop_valid, io_in_uop_bits_lrs2, slot_uop_lrs2)
    slot_uop_lrs3 <= mux(io_in_uop_valid, io_in_uop_bits_lrs3, slot_uop_lrs3)
    slot_uop_ldst_val <= mux(io_in_uop_valid, io_in_uop_bits_ldst_val, slot_uop_ldst_val)
    slot_uop_lrs1_rtype <= mux(io_in_uop_valid, io_in_uop_bits_lrs1_rtype, mux(_GEN_5, slot_uop_lrs1_rtype, lit(2, width: 2)))
    slot_uop_lrs2_rtype <= mux(io_in_uop_valid, io_in_uop_bits_lrs2_rtype, mux(_GEN_6, slot_uop_lrs2_rtype, lit(2, width: 2)))
    slot_uop_frs3_en <= mux(io_in_uop_valid, io_in_uop_bits_frs3_en, slot_uop_frs3_en)
    slot_uop_fp_single <= mux(io_in_uop_valid, io_in_uop_bits_fp_single, slot_uop_fp_single)
    slot_uop_xcpt_pf_if <= mux(io_in_uop_valid, io_in_uop_bits_xcpt_pf_if, slot_uop_xcpt_pf_if)
    slot_uop_xcpt_ae_if <= mux(io_in_uop_valid, io_in_uop_bits_xcpt_ae_if, slot_uop_xcpt_ae_if)
    slot_uop_xcpt_ma_if <= mux(io_in_uop_valid, io_in_uop_bits_xcpt_ma_if, slot_uop_xcpt_ma_if)
    slot_uop_bp_debug_if <= mux(io_in_uop_valid, io_in_uop_bits_bp_debug_if, slot_uop_bp_debug_if)
    slot_uop_bp_xcpt_if <= mux(io_in_uop_valid, io_in_uop_bits_bp_xcpt_if, slot_uop_bp_xcpt_if)
    slot_uop_debug_fsrc <= mux(io_in_uop_valid, io_in_uop_bits_debug_fsrc, slot_uop_debug_fsrc)
    slot_uop_debug_tsrc <= mux(io_in_uop_valid, io_in_uop_bits_debug_tsrc, slot_uop_debug_tsrc)
    slot_uop_br_mask <= mux(io_in_uop_valid, io_in_uop_bits_br_mask, next_br_mask)
  end

  behavior do
    next_p1_poisoned <= mux(io_in_uop_valid, io_in_uop_bits_iw_p1_poisoned, p1_poisoned)
    next_p2_poisoned <= mux(io_in_uop_valid, io_in_uop_bits_iw_p2_poisoned, p2_poisoned)
    next_uop_prs1 <= mux(io_in_uop_valid, io_in_uop_bits_prs1, slot_uop_prs1)
    next_uop_prs2 <= mux(io_in_uop_valid, io_in_uop_bits_prs2, slot_uop_prs2)
    _GEN <= (state == lit(2, width: 2))
    _GEN_0 <= (io_grant & _GEN)
    _GEN_1 <= ((io_grant & (state == lit(1, width: 2))) | (((_GEN_0 & p1) & p2) & ppred))
    _GEN_2 <= (io_ldspec_miss & (p1_poisoned | p2_poisoned))
    _GEN_3 <= (_GEN_0 & (~_GEN_2))
    _GEN_4 <= (io_kill | _GEN_1)
    _GEN_5 <= (_GEN_4 | (~((_GEN_0 & (~_GEN_2)) & p1)))
    _GEN_6 <= ((_GEN_4 | (~_GEN_3)) | p1)
    _GEN_7 <= (io_ldspec_miss & next_p1_poisoned)
    _GEN_8 <= (io_ldspec_miss & next_p2_poisoned)
    _GEN_9 <= ((io_spec_ld_wakeup_0_valid & (io_spec_ld_wakeup_0_bits == next_uop_prs1)) & (mux(io_in_uop_valid, io_in_uop_bits_lrs1_rtype, slot_uop_lrs1_rtype) == lit(0, width: 2)))
    _GEN_10 <= ((io_spec_ld_wakeup_0_valid & (io_spec_ld_wakeup_0_bits == next_uop_prs2)) & (mux(io_in_uop_valid, io_in_uop_bits_lrs2_rtype, slot_uop_lrs2_rtype) == lit(0, width: 2)))
    next_br_mask <= (slot_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    _GEN_11 <= (reduce_or((io_brupdate_b1_mispredict_mask & slot_uop_br_mask)) | io_kill)
    _may_vacate_T <= (state == lit(1, width: 2))
    _may_vacate_T_1 <= (state == lit(2, width: 2))
    _GEN_12 <= ((p1 & p2) & ppred)
    _GEN_13 <= (p1 & ppred)
    _GEN_14 <= ((((~_may_vacate_T_1) | _GEN_12) | _GEN_13) | (~(p2 & ppred)))
    next_uop_prs3 <= mux(io_in_uop_valid, io_in_uop_bits_prs3, slot_uop_prs3)
    io_valid <= reduce_or(state)
    _io_will_be_valid_8 = ((io_grant & (_may_vacate_T | (((_may_vacate_T_1 & p1) & p2) & ppred))) & (~(io_ldspec_miss & (p1_poisoned | p2_poisoned))))
    io_will_be_valid <= (reduce_or(state) & (~_io_will_be_valid_8))
    io_request <= mux(_may_vacate_T, ((((p1 & p2) & p3) & ppred) & (~io_kill)), (((_GEN & (p1 | p2)) & ppred) & (~io_kill)))
    io_out_uop_uopc <= mux(_GEN_5, slot_uop_uopc, lit(3, width: 7))
    io_out_uop_inst <= slot_uop_inst
    io_out_uop_debug_inst <= slot_uop_debug_inst
    io_out_uop_is_rvc <= slot_uop_is_rvc
    io_out_uop_debug_pc <= slot_uop_debug_pc
    io_out_uop_iq_type <= slot_uop_iq_type
    io_out_uop_fu_code <= slot_uop_fu_code
    io_out_uop_iw_state <= mux(_GEN_11, lit(0, width: 2), mux(_GEN_1, mux(_GEN_2, state, lit(0, width: 2)), mux(_GEN_3, lit(1, width: 2), state)))
    io_out_uop_iw_p1_poisoned <= p1_poisoned
    io_out_uop_iw_p2_poisoned <= p2_poisoned
    io_out_uop_is_br <= slot_uop_is_br
    io_out_uop_is_jalr <= slot_uop_is_jalr
    io_out_uop_is_jal <= slot_uop_is_jal
    io_out_uop_is_sfb <= slot_uop_is_sfb
    io_out_uop_br_mask <= next_br_mask
    io_out_uop_br_tag <= slot_uop_br_tag
    io_out_uop_ftq_idx <= slot_uop_ftq_idx
    io_out_uop_edge_inst <= slot_uop_edge_inst
    io_out_uop_pc_lob <= slot_uop_pc_lob
    io_out_uop_taken <= slot_uop_taken
    io_out_uop_imm_packed <= slot_uop_imm_packed
    io_out_uop_csr_addr <= slot_uop_csr_addr
    io_out_uop_rob_idx <= slot_uop_rob_idx
    io_out_uop_ldq_idx <= slot_uop_ldq_idx
    io_out_uop_stq_idx <= slot_uop_stq_idx
    io_out_uop_rxq_idx <= slot_uop_rxq_idx
    io_out_uop_pdst <= slot_uop_pdst
    io_out_uop_prs1 <= slot_uop_prs1
    io_out_uop_prs2 <= slot_uop_prs2
    io_out_uop_prs3 <= slot_uop_prs3
    io_out_uop_ppred <= slot_uop_ppred
    io_out_uop_prs1_busy <= (~p1)
    io_out_uop_prs2_busy <= (~p2)
    io_out_uop_prs3_busy <= (~p3)
    io_out_uop_ppred_busy <= (~ppred)
    io_out_uop_stale_pdst <= slot_uop_stale_pdst
    io_out_uop_exception <= slot_uop_exception
    io_out_uop_exc_cause <= slot_uop_exc_cause
    io_out_uop_bypassable <= slot_uop_bypassable
    io_out_uop_mem_cmd <= slot_uop_mem_cmd
    io_out_uop_mem_size <= slot_uop_mem_size
    io_out_uop_mem_signed <= slot_uop_mem_signed
    io_out_uop_is_fence <= slot_uop_is_fence
    io_out_uop_is_fencei <= slot_uop_is_fencei
    io_out_uop_is_amo <= slot_uop_is_amo
    io_out_uop_uses_ldq <= slot_uop_uses_ldq
    io_out_uop_uses_stq <= slot_uop_uses_stq
    io_out_uop_is_sys_pc2epc <= slot_uop_is_sys_pc2epc
    io_out_uop_is_unique <= slot_uop_is_unique
    io_out_uop_flush_on_commit <= slot_uop_flush_on_commit
    io_out_uop_ldst_is_rs1 <= slot_uop_ldst_is_rs1
    io_out_uop_ldst <= slot_uop_ldst
    io_out_uop_lrs1 <= slot_uop_lrs1
    io_out_uop_lrs2 <= slot_uop_lrs2
    io_out_uop_lrs3 <= slot_uop_lrs3
    io_out_uop_ldst_val <= slot_uop_ldst_val
    io_out_uop_dst_rtype <= slot_uop_dst_rtype
    io_out_uop_lrs1_rtype <= mux(_GEN_5, slot_uop_lrs1_rtype, lit(2, width: 2))
    io_out_uop_lrs2_rtype <= mux(_GEN_6, slot_uop_lrs2_rtype, lit(2, width: 2))
    io_out_uop_frs3_en <= slot_uop_frs3_en
    io_out_uop_fp_val <= slot_uop_fp_val
    io_out_uop_fp_single <= slot_uop_fp_single
    io_out_uop_xcpt_pf_if <= slot_uop_xcpt_pf_if
    io_out_uop_xcpt_ae_if <= slot_uop_xcpt_ae_if
    io_out_uop_xcpt_ma_if <= slot_uop_xcpt_ma_if
    io_out_uop_bp_debug_if <= slot_uop_bp_debug_if
    io_out_uop_bp_xcpt_if <= slot_uop_bp_xcpt_if
    io_out_uop_debug_fsrc <= slot_uop_debug_fsrc
    io_out_uop_debug_tsrc <= slot_uop_debug_tsrc
    io_uop_uopc <= mux(_GEN_14, slot_uop_uopc, lit(3, width: 7))
    io_uop_inst <= slot_uop_inst
    io_uop_debug_inst <= slot_uop_debug_inst
    io_uop_is_rvc <= slot_uop_is_rvc
    io_uop_debug_pc <= slot_uop_debug_pc
    io_uop_iq_type <= slot_uop_iq_type
    io_uop_fu_code <= slot_uop_fu_code
    io_uop_iw_state <= slot_uop_iw_state
    io_uop_iw_p1_poisoned <= p1_poisoned
    io_uop_iw_p2_poisoned <= p2_poisoned
    io_uop_is_br <= slot_uop_is_br
    io_uop_is_jalr <= slot_uop_is_jalr
    io_uop_is_jal <= slot_uop_is_jal
    io_uop_is_sfb <= slot_uop_is_sfb
    io_uop_br_mask <= slot_uop_br_mask
    io_uop_br_tag <= slot_uop_br_tag
    io_uop_ftq_idx <= slot_uop_ftq_idx
    io_uop_edge_inst <= slot_uop_edge_inst
    io_uop_pc_lob <= slot_uop_pc_lob
    io_uop_taken <= slot_uop_taken
    io_uop_imm_packed <= slot_uop_imm_packed
    io_uop_csr_addr <= slot_uop_csr_addr
    io_uop_rob_idx <= slot_uop_rob_idx
    io_uop_ldq_idx <= slot_uop_ldq_idx
    io_uop_stq_idx <= slot_uop_stq_idx
    io_uop_rxq_idx <= slot_uop_rxq_idx
    io_uop_pdst <= slot_uop_pdst
    io_uop_prs1 <= slot_uop_prs1
    io_uop_prs2 <= slot_uop_prs2
    io_uop_prs3 <= slot_uop_prs3
    io_uop_ppred <= slot_uop_ppred
    io_uop_prs1_busy <= slot_uop_prs1_busy
    io_uop_prs2_busy <= slot_uop_prs2_busy
    io_uop_prs3_busy <= slot_uop_prs3_busy
    io_uop_ppred_busy <= slot_uop_ppred_busy
    io_uop_stale_pdst <= slot_uop_stale_pdst
    io_uop_exception <= slot_uop_exception
    io_uop_exc_cause <= slot_uop_exc_cause
    io_uop_bypassable <= slot_uop_bypassable
    io_uop_mem_cmd <= slot_uop_mem_cmd
    io_uop_mem_size <= slot_uop_mem_size
    io_uop_mem_signed <= slot_uop_mem_signed
    io_uop_is_fence <= slot_uop_is_fence
    io_uop_is_fencei <= slot_uop_is_fencei
    io_uop_is_amo <= slot_uop_is_amo
    io_uop_uses_ldq <= slot_uop_uses_ldq
    io_uop_uses_stq <= slot_uop_uses_stq
    io_uop_is_sys_pc2epc <= slot_uop_is_sys_pc2epc
    io_uop_is_unique <= slot_uop_is_unique
    io_uop_flush_on_commit <= slot_uop_flush_on_commit
    io_uop_ldst_is_rs1 <= slot_uop_ldst_is_rs1
    io_uop_ldst <= slot_uop_ldst
    io_uop_lrs1 <= slot_uop_lrs1
    io_uop_lrs2 <= slot_uop_lrs2
    io_uop_lrs3 <= slot_uop_lrs3
    io_uop_ldst_val <= slot_uop_ldst_val
    io_uop_dst_rtype <= slot_uop_dst_rtype
    io_uop_lrs1_rtype <= mux(_GEN_14, slot_uop_lrs1_rtype, lit(2, width: 2))
    io_uop_lrs2_rtype <= mux((((~_may_vacate_T_1) | _GEN_12) | (~_GEN_13)), slot_uop_lrs2_rtype, lit(2, width: 2))
    io_uop_frs3_en <= slot_uop_frs3_en
    io_uop_fp_val <= slot_uop_fp_val
    io_uop_fp_single <= slot_uop_fp_single
    io_uop_xcpt_pf_if <= slot_uop_xcpt_pf_if
    io_uop_xcpt_ae_if <= slot_uop_xcpt_ae_if
    io_uop_xcpt_ma_if <= slot_uop_xcpt_ma_if
    io_uop_bp_debug_if <= slot_uop_bp_debug_if
    io_uop_bp_xcpt_if <= slot_uop_bp_xcpt_if
    io_uop_debug_fsrc <= slot_uop_debug_fsrc
    io_uop_debug_tsrc <= slot_uop_debug_tsrc
  end
end
