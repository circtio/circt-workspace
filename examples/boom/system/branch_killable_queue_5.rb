# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BranchKillableQueue_5.sv:59 (fixed configuration)
class BranchKillableQueue5 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BranchKillableQueue_5"
  end

  input :clock
  input :reset
  output :io_enq_ready
  input :io_enq_valid
  input :io_enq_bits_uop_uopc, width: 7
  input :io_enq_bits_uop_inst, width: 32
  input :io_enq_bits_uop_debug_inst, width: 32
  input :io_enq_bits_uop_is_rvc
  input :io_enq_bits_uop_debug_pc, width: 40
  input :io_enq_bits_uop_iq_type, width: 3
  input :io_enq_bits_uop_fu_code, width: 10
  input :io_enq_bits_uop_ctrl_br_type, width: 4
  input :io_enq_bits_uop_ctrl_op1_sel, width: 2
  input :io_enq_bits_uop_ctrl_op2_sel, width: 3
  input :io_enq_bits_uop_ctrl_imm_sel, width: 3
  input :io_enq_bits_uop_ctrl_op_fcn, width: 5
  input :io_enq_bits_uop_ctrl_fcn_dw
  input :io_enq_bits_uop_ctrl_csr_cmd, width: 3
  input :io_enq_bits_uop_ctrl_is_load
  input :io_enq_bits_uop_ctrl_is_sta
  input :io_enq_bits_uop_ctrl_is_std
  input :io_enq_bits_uop_iw_state, width: 2
  input :io_enq_bits_uop_iw_p1_poisoned
  input :io_enq_bits_uop_iw_p2_poisoned
  input :io_enq_bits_uop_is_br
  input :io_enq_bits_uop_is_jalr
  input :io_enq_bits_uop_is_jal
  input :io_enq_bits_uop_is_sfb
  input :io_enq_bits_uop_br_mask, width: 8
  input :io_enq_bits_uop_br_tag, width: 3
  input :io_enq_bits_uop_ftq_idx, width: 4
  input :io_enq_bits_uop_edge_inst
  input :io_enq_bits_uop_pc_lob, width: 6
  input :io_enq_bits_uop_taken
  input :io_enq_bits_uop_imm_packed, width: 20
  input :io_enq_bits_uop_csr_addr, width: 12
  input :io_enq_bits_uop_rob_idx, width: 5
  input :io_enq_bits_uop_ldq_idx, width: 3
  input :io_enq_bits_uop_stq_idx, width: 3
  input :io_enq_bits_uop_rxq_idx, width: 2
  input :io_enq_bits_uop_pdst, width: 6
  input :io_enq_bits_uop_prs1, width: 6
  input :io_enq_bits_uop_prs2, width: 6
  input :io_enq_bits_uop_prs3, width: 6
  input :io_enq_bits_uop_ppred, width: 4
  input :io_enq_bits_uop_prs1_busy
  input :io_enq_bits_uop_prs2_busy
  input :io_enq_bits_uop_prs3_busy
  input :io_enq_bits_uop_ppred_busy
  input :io_enq_bits_uop_stale_pdst, width: 6
  input :io_enq_bits_uop_exception
  input :io_enq_bits_uop_exc_cause, width: 64
  input :io_enq_bits_uop_bypassable
  input :io_enq_bits_uop_mem_cmd, width: 5
  input :io_enq_bits_uop_mem_size, width: 2
  input :io_enq_bits_uop_mem_signed
  input :io_enq_bits_uop_is_fence
  input :io_enq_bits_uop_is_fencei
  input :io_enq_bits_uop_is_amo
  input :io_enq_bits_uop_uses_ldq
  input :io_enq_bits_uop_uses_stq
  input :io_enq_bits_uop_is_sys_pc2epc
  input :io_enq_bits_uop_is_unique
  input :io_enq_bits_uop_flush_on_commit
  input :io_enq_bits_uop_ldst_is_rs1
  input :io_enq_bits_uop_ldst, width: 6
  input :io_enq_bits_uop_lrs1, width: 6
  input :io_enq_bits_uop_lrs2, width: 6
  input :io_enq_bits_uop_lrs3, width: 6
  input :io_enq_bits_uop_ldst_val
  input :io_enq_bits_uop_dst_rtype, width: 2
  input :io_enq_bits_uop_lrs1_rtype, width: 2
  input :io_enq_bits_uop_lrs2_rtype, width: 2
  input :io_enq_bits_uop_frs3_en
  input :io_enq_bits_uop_fp_val
  input :io_enq_bits_uop_fp_single
  input :io_enq_bits_uop_xcpt_pf_if
  input :io_enq_bits_uop_xcpt_ae_if
  input :io_enq_bits_uop_xcpt_ma_if
  input :io_enq_bits_uop_bp_debug_if
  input :io_enq_bits_uop_bp_xcpt_if
  input :io_enq_bits_uop_debug_fsrc, width: 2
  input :io_enq_bits_uop_debug_tsrc, width: 2
  input :io_enq_bits_data, width: 65
  input :io_deq_ready
  output :io_deq_valid
  output :io_deq_bits_uop_uopc, width: 7
  output :io_deq_bits_uop_br_mask, width: 8
  output :io_deq_bits_uop_rob_idx, width: 5
  output :io_deq_bits_uop_stq_idx, width: 3
  output :io_deq_bits_uop_pdst, width: 6
  output :io_deq_bits_uop_is_amo
  output :io_deq_bits_uop_uses_stq
  output :io_deq_bits_uop_dst_rtype, width: 2
  output :io_deq_bits_uop_fp_val
  output :io_deq_bits_data, width: 65
  output :io_deq_bits_predicated
  output :io_deq_bits_fflags_valid
  output :io_deq_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_deq_bits_fflags_bits_flags, width: 5
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_flush
  output :io_empty

  wire :_ram_ext_R0_data, width: 77
  wire :valids_0
  wire :valids_1
  wire :valids_2
  wire :uops_0_uopc, width: 7
  wire :uops_0_br_mask, width: 8
  wire :uops_0_rob_idx, width: 5
  wire :uops_0_stq_idx, width: 3
  wire :uops_0_pdst, width: 6
  wire :uops_0_is_amo
  wire :uops_0_uses_stq
  wire :uops_0_dst_rtype, width: 2
  wire :uops_0_fp_val
  wire :uops_1_uopc, width: 7
  wire :uops_1_br_mask, width: 8
  wire :uops_1_rob_idx, width: 5
  wire :uops_1_stq_idx, width: 3
  wire :uops_1_pdst, width: 6
  wire :uops_1_is_amo
  wire :uops_1_uses_stq
  wire :uops_1_dst_rtype, width: 2
  wire :uops_1_fp_val
  wire :uops_2_uopc, width: 7
  wire :uops_2_br_mask, width: 8
  wire :uops_2_rob_idx, width: 5
  wire :uops_2_stq_idx, width: 3
  wire :uops_2_pdst, width: 6
  wire :uops_2_is_amo
  wire :uops_2_uses_stq
  wire :uops_2_dst_rtype, width: 2
  wire :uops_2_fp_val
  wire :enq_ptr_value, width: 2
  wire :deq_ptr_value, width: 2
  wire :maybe_full
  wire :ptr_match
  wire :io_empty_0
  wire :full
  wire :_GEN, width: 4
  wire :_GEN_0
  wire :_GEN_1, width: 28
  wire :_GEN_2, width: 32
  wire :out_uop_br_mask, width: 8
  wire :_GEN_3, width: 20
  wire :_GEN_4, width: 12
  wire :_GEN_5, width: 24
  wire :_GEN_6, width: 4
  wire :_GEN_7, width: 4
  wire :_GEN_8, width: 8
  wire :_GEN_9, width: 4
  wire :do_deq
  wire :do_enq
  wire :_GEN_10
  wire :_GEN_11
  wire :_GEN_12
  wire :_GEN_13
  wire :_GEN_14
  wire :_GEN_15
  wire :_uops_br_mask_T_1, width: 8
  wire :ram_ext_R0_en
  wire :ram_ext_W0_data, width: 77

  instance :ram_ext, Ram3x77
  port :deq_ptr_value => [:ram_ext, :R0_addr]
  port :ram_ext_R0_en => [:ram_ext, :R0_en]
  port :clock => [:ram_ext, :R0_clk]
  port [:ram_ext, :R0_data] => :_ram_ext_R0_data
  port :enq_ptr_value => [:ram_ext, :W0_addr]
  port :do_enq => [:ram_ext, :W0_en]
  port :clock => [:ram_ext, :W0_clk]
  port :ram_ext_W0_data => [:ram_ext, :W0_data]

  sequential clock: :clock do
    _valids_0_1 = ((valids_0 & ((io_brupdate_b1_mispredict_mask & uops_0_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_0 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(0, width: 2)))) & (_GEN_11 | _valids_0_1)))
    _valids_1_2 = ((valids_1 & ((io_brupdate_b1_mispredict_mask & uops_1_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_1 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(1, width: 2)))) & (_GEN_13 | _valids_1_2)))
    _valids_2_3 = ((valids_2 & ((io_brupdate_b1_mispredict_mask & uops_2_br_mask) == lit(0, width: 8))) & (~io_flush))
    valids_2 <= mux(reset, lit(0, width: 1), ((~(do_deq & (deq_ptr_value == lit(2, width: 2)))) & (_GEN_15 | _valids_2_3)))
    _enq_ptr_value_4 = mux((enq_ptr_value == lit(2, width: 2)), lit(0, width: 2), (enq_ptr_value + lit(1, width: 2)).resize(2))
    enq_ptr_value <= mux(reset, lit(0, width: 2), mux(do_enq, _enq_ptr_value_4, enq_ptr_value))
    _deq_ptr_value_5 = mux((deq_ptr_value == lit(2, width: 2)), lit(0, width: 2), (deq_ptr_value + lit(1, width: 2)).resize(2))
    deq_ptr_value <= mux(reset, lit(0, width: 2), mux(do_deq, _deq_ptr_value_5, deq_ptr_value))
    maybe_full <= mux(reset, lit(0, width: 1), mux((~(do_enq == do_deq)), do_enq, maybe_full))
    uops_0_uopc <= mux(_GEN_11, io_enq_bits_uop_uopc, uops_0_uopc)
    uops_0_rob_idx <= mux(_GEN_11, io_enq_bits_uop_rob_idx, uops_0_rob_idx)
    uops_0_stq_idx <= mux(_GEN_11, io_enq_bits_uop_stq_idx, uops_0_stq_idx)
    uops_0_pdst <= mux(_GEN_11, io_enq_bits_uop_pdst, uops_0_pdst)
    uops_0_is_amo <= mux(_GEN_11, io_enq_bits_uop_is_amo, uops_0_is_amo)
    uops_0_uses_stq <= mux(_GEN_11, io_enq_bits_uop_uses_stq, uops_0_uses_stq)
    uops_0_dst_rtype <= mux(_GEN_11, io_enq_bits_uop_dst_rtype, uops_0_dst_rtype)
    uops_0_fp_val <= mux(_GEN_11, io_enq_bits_uop_fp_val, uops_0_fp_val)
    uops_0_br_mask <= mux((do_enq & _GEN_10), _uops_br_mask_T_1, (((~valids_0).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_0_br_mask))
    uops_1_uopc <= mux(_GEN_13, io_enq_bits_uop_uopc, uops_1_uopc)
    uops_1_rob_idx <= mux(_GEN_13, io_enq_bits_uop_rob_idx, uops_1_rob_idx)
    uops_1_stq_idx <= mux(_GEN_13, io_enq_bits_uop_stq_idx, uops_1_stq_idx)
    uops_1_pdst <= mux(_GEN_13, io_enq_bits_uop_pdst, uops_1_pdst)
    uops_1_is_amo <= mux(_GEN_13, io_enq_bits_uop_is_amo, uops_1_is_amo)
    uops_1_uses_stq <= mux(_GEN_13, io_enq_bits_uop_uses_stq, uops_1_uses_stq)
    uops_1_dst_rtype <= mux(_GEN_13, io_enq_bits_uop_dst_rtype, uops_1_dst_rtype)
    uops_1_fp_val <= mux(_GEN_13, io_enq_bits_uop_fp_val, uops_1_fp_val)
    uops_1_br_mask <= mux((do_enq & _GEN_12), _uops_br_mask_T_1, (((~valids_1).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_1_br_mask))
    uops_2_uopc <= mux(_GEN_15, io_enq_bits_uop_uopc, uops_2_uopc)
    uops_2_rob_idx <= mux(_GEN_15, io_enq_bits_uop_rob_idx, uops_2_rob_idx)
    uops_2_stq_idx <= mux(_GEN_15, io_enq_bits_uop_stq_idx, uops_2_stq_idx)
    uops_2_pdst <= mux(_GEN_15, io_enq_bits_uop_pdst, uops_2_pdst)
    uops_2_is_amo <= mux(_GEN_15, io_enq_bits_uop_is_amo, uops_2_is_amo)
    uops_2_uses_stq <= mux(_GEN_15, io_enq_bits_uop_uses_stq, uops_2_uses_stq)
    uops_2_dst_rtype <= mux(_GEN_15, io_enq_bits_uop_dst_rtype, uops_2_dst_rtype)
    uops_2_fp_val <= mux(_GEN_15, io_enq_bits_uop_fp_val, uops_2_fp_val)
    uops_2_br_mask <= mux((do_enq & _GEN_14), _uops_br_mask_T_1, (((~valids_2).replicate(8) | (~io_brupdate_b1_resolve_mask)) & uops_2_br_mask))
  end

  behavior do
    ptr_match <= (enq_ptr_value == deq_ptr_value)
    io_empty_0 <= (ptr_match & (~maybe_full))
    full <= (ptr_match & maybe_full)
    _GEN <= cat(valids_0, valids_2, valids_1, valids_0)
    _GEN_0 <= (_GEN >> deq_ptr_value)[0]
    _GEN_1 <= cat(uops_0_uopc, uops_2_uopc, uops_1_uopc, uops_0_uopc)
    _GEN_2 <= cat(uops_0_br_mask, uops_2_br_mask, uops_1_br_mask, uops_0_br_mask)
    out_uop_br_mask <= (_GEN_2 >> (deq_ptr_value.resize(6) * lit(8, width: 6)).resize(6))[7..0]
    _GEN_3 <= cat(uops_0_rob_idx, uops_2_rob_idx, uops_1_rob_idx, uops_0_rob_idx)
    _GEN_4 <= cat(uops_0_stq_idx, uops_2_stq_idx, uops_1_stq_idx, uops_0_stq_idx)
    _GEN_5 <= cat(uops_0_pdst, uops_2_pdst, uops_1_pdst, uops_0_pdst)
    _GEN_6 <= cat(uops_0_is_amo, uops_2_is_amo, uops_1_is_amo, uops_0_is_amo)
    _GEN_7 <= cat(uops_0_uses_stq, uops_2_uses_stq, uops_1_uses_stq, uops_0_uses_stq)
    _GEN_8 <= cat(uops_0_dst_rtype, uops_2_dst_rtype, uops_1_dst_rtype, uops_0_dst_rtype)
    _GEN_9 <= cat(uops_0_fp_val, uops_2_fp_val, uops_1_fp_val, uops_0_fp_val)
    do_deq <= (((~io_empty_0) & (io_deq_ready | (~_GEN_0))) & (~io_empty_0))
    do_enq <= (((~(io_empty_0 & io_deq_ready)) & (~full)) & io_enq_valid)
    _GEN_10 <= (enq_ptr_value == lit(0, width: 2))
    _GEN_11 <= (do_enq & _GEN_10)
    _GEN_12 <= (enq_ptr_value == lit(1, width: 2))
    _GEN_13 <= (do_enq & _GEN_12)
    _GEN_14 <= (enq_ptr_value == lit(2, width: 2))
    _GEN_15 <= (do_enq & _GEN_14)
    _uops_br_mask_T_1 <= (io_enq_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    io_enq_ready <= (~full)
    _io_deq_valid_6 = (((~io_empty_0) & _GEN_0) & ((io_brupdate_b1_mispredict_mask & out_uop_br_mask) == lit(0, width: 8)))
    io_deq_valid <= mux(io_empty_0, io_enq_valid, (_io_deq_valid_6 & (~io_flush)))
    io_deq_bits_uop_uopc <= mux(io_empty_0, io_enq_bits_uop_uopc, (_GEN_1 >> (deq_ptr_value.resize(6) * lit(7, width: 6)).resize(6))[6..0])
    io_deq_bits_uop_br_mask <= mux(io_empty_0, (io_enq_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask)), (out_uop_br_mask & (~io_brupdate_b1_resolve_mask)))
    io_deq_bits_uop_rob_idx <= mux(io_empty_0, io_enq_bits_uop_rob_idx, (_GEN_3 >> (deq_ptr_value.resize(6) * lit(5, width: 6)).resize(6))[4..0])
    io_deq_bits_uop_stq_idx <= mux(io_empty_0, io_enq_bits_uop_stq_idx, (_GEN_4 >> (deq_ptr_value.resize(5) * lit(3, width: 5)).resize(5))[2..0])
    io_deq_bits_uop_pdst <= mux(io_empty_0, io_enq_bits_uop_pdst, (_GEN_5 >> (deq_ptr_value.resize(6) * lit(6, width: 6)).resize(6))[5..0])
    io_deq_bits_uop_is_amo <= mux(io_empty_0, io_enq_bits_uop_is_amo, (_GEN_6 >> deq_ptr_value)[0])
    io_deq_bits_uop_uses_stq <= mux(io_empty_0, io_enq_bits_uop_uses_stq, (_GEN_7 >> deq_ptr_value)[0])
    io_deq_bits_uop_dst_rtype <= mux(io_empty_0, io_enq_bits_uop_dst_rtype, (_GEN_8 >> (deq_ptr_value.resize(4) * lit(2, width: 4)).resize(4))[1..0])
    io_deq_bits_uop_fp_val <= mux(io_empty_0, io_enq_bits_uop_fp_val, (_GEN_9 >> deq_ptr_value)[0])
    io_deq_bits_data <= mux(io_empty_0, io_enq_bits_data, _ram_ext_R0_data[64..0])
    io_deq_bits_predicated <= ((~io_empty_0) & _ram_ext_R0_data[65])
    io_deq_bits_fflags_valid <= ((~io_empty_0) & _ram_ext_R0_data[66])
    io_deq_bits_fflags_bits_uop_rob_idx <= mux(io_empty_0, lit(0, width: 5), _ram_ext_R0_data[71..67])
    io_deq_bits_fflags_bits_flags <= mux(io_empty_0, lit(0, width: 5), _ram_ext_R0_data[76..72])
    io_empty <= io_empty_0
    ram_ext_R0_en <= lit(1, width: 1)
    ram_ext_W0_data <= cat(lit(0, width: 12), io_enq_bits_data)
  end
end
