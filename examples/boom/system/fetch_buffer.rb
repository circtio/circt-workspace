# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FetchBuffer.sv:46 (fixed configuration)
class FetchBuffer < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FetchBuffer"
  end

  input :clock
  input :reset
  output :io_enq_ready
  input :io_enq_valid
  input :io_enq_bits_pc, width: 40
  input :io_enq_bits_edge_inst_0
  input :io_enq_bits_insts_0, width: 32
  input :io_enq_bits_insts_1, width: 32
  input :io_enq_bits_insts_2, width: 32
  input :io_enq_bits_insts_3, width: 32
  input :io_enq_bits_exp_insts_0, width: 32
  input :io_enq_bits_exp_insts_1, width: 32
  input :io_enq_bits_exp_insts_2, width: 32
  input :io_enq_bits_exp_insts_3, width: 32
  input :io_enq_bits_shadowed_mask_0
  input :io_enq_bits_shadowed_mask_1
  input :io_enq_bits_shadowed_mask_2
  input :io_enq_bits_shadowed_mask_3
  input :io_enq_bits_cfi_idx_valid
  input :io_enq_bits_cfi_idx_bits, width: 2
  input :io_enq_bits_ftq_idx, width: 4
  input :io_enq_bits_mask, width: 4
  input :io_enq_bits_xcpt_pf_if
  input :io_enq_bits_xcpt_ae_if
  input :io_enq_bits_bp_debug_if_oh_0
  input :io_enq_bits_bp_debug_if_oh_1
  input :io_enq_bits_bp_debug_if_oh_2
  input :io_enq_bits_bp_debug_if_oh_3
  input :io_enq_bits_bp_xcpt_if_oh_0
  input :io_enq_bits_bp_xcpt_if_oh_1
  input :io_enq_bits_bp_xcpt_if_oh_2
  input :io_enq_bits_bp_xcpt_if_oh_3
  input :io_enq_bits_fsrc, width: 2
  input :io_deq_ready
  output :io_deq_valid
  output :io_deq_bits_uops_0_valid
  output :io_deq_bits_uops_0_bits_inst, width: 32
  output :io_deq_bits_uops_0_bits_debug_inst, width: 32
  output :io_deq_bits_uops_0_bits_is_rvc
  output :io_deq_bits_uops_0_bits_debug_pc, width: 40
  output :io_deq_bits_uops_0_bits_is_sfb
  output :io_deq_bits_uops_0_bits_ftq_idx, width: 4
  output :io_deq_bits_uops_0_bits_edge_inst
  output :io_deq_bits_uops_0_bits_pc_lob, width: 6
  output :io_deq_bits_uops_0_bits_taken
  output :io_deq_bits_uops_0_bits_xcpt_pf_if
  output :io_deq_bits_uops_0_bits_xcpt_ae_if
  output :io_deq_bits_uops_0_bits_bp_debug_if
  output :io_deq_bits_uops_0_bits_bp_xcpt_if
  output :io_deq_bits_uops_0_bits_debug_fsrc, width: 2
  input :io_clear

  wire :fb_uop_ram_0_inst, width: 32
  wire :fb_uop_ram_0_debug_inst, width: 32
  wire :fb_uop_ram_0_is_rvc
  wire :fb_uop_ram_0_debug_pc, width: 40
  wire :fb_uop_ram_0_is_sfb
  wire :fb_uop_ram_0_ftq_idx, width: 4
  wire :fb_uop_ram_0_edge_inst
  wire :fb_uop_ram_0_pc_lob, width: 6
  wire :fb_uop_ram_0_taken
  wire :fb_uop_ram_0_xcpt_pf_if
  wire :fb_uop_ram_0_xcpt_ae_if
  wire :fb_uop_ram_0_bp_debug_if
  wire :fb_uop_ram_0_bp_xcpt_if
  wire :fb_uop_ram_0_debug_fsrc, width: 2
  wire :fb_uop_ram_1_inst, width: 32
  wire :fb_uop_ram_1_debug_inst, width: 32
  wire :fb_uop_ram_1_is_rvc
  wire :fb_uop_ram_1_debug_pc, width: 40
  wire :fb_uop_ram_1_is_sfb
  wire :fb_uop_ram_1_ftq_idx, width: 4
  wire :fb_uop_ram_1_edge_inst
  wire :fb_uop_ram_1_pc_lob, width: 6
  wire :fb_uop_ram_1_taken
  wire :fb_uop_ram_1_xcpt_pf_if
  wire :fb_uop_ram_1_xcpt_ae_if
  wire :fb_uop_ram_1_bp_debug_if
  wire :fb_uop_ram_1_bp_xcpt_if
  wire :fb_uop_ram_1_debug_fsrc, width: 2
  wire :fb_uop_ram_2_inst, width: 32
  wire :fb_uop_ram_2_debug_inst, width: 32
  wire :fb_uop_ram_2_is_rvc
  wire :fb_uop_ram_2_debug_pc, width: 40
  wire :fb_uop_ram_2_is_sfb
  wire :fb_uop_ram_2_ftq_idx, width: 4
  wire :fb_uop_ram_2_edge_inst
  wire :fb_uop_ram_2_pc_lob, width: 6
  wire :fb_uop_ram_2_taken
  wire :fb_uop_ram_2_xcpt_pf_if
  wire :fb_uop_ram_2_xcpt_ae_if
  wire :fb_uop_ram_2_bp_debug_if
  wire :fb_uop_ram_2_bp_xcpt_if
  wire :fb_uop_ram_2_debug_fsrc, width: 2
  wire :fb_uop_ram_3_inst, width: 32
  wire :fb_uop_ram_3_debug_inst, width: 32
  wire :fb_uop_ram_3_is_rvc
  wire :fb_uop_ram_3_debug_pc, width: 40
  wire :fb_uop_ram_3_is_sfb
  wire :fb_uop_ram_3_ftq_idx, width: 4
  wire :fb_uop_ram_3_edge_inst
  wire :fb_uop_ram_3_pc_lob, width: 6
  wire :fb_uop_ram_3_taken
  wire :fb_uop_ram_3_xcpt_pf_if
  wire :fb_uop_ram_3_xcpt_ae_if
  wire :fb_uop_ram_3_bp_debug_if
  wire :fb_uop_ram_3_bp_xcpt_if
  wire :fb_uop_ram_3_debug_fsrc, width: 2
  wire :fb_uop_ram_4_inst, width: 32
  wire :fb_uop_ram_4_debug_inst, width: 32
  wire :fb_uop_ram_4_is_rvc
  wire :fb_uop_ram_4_debug_pc, width: 40
  wire :fb_uop_ram_4_is_sfb
  wire :fb_uop_ram_4_ftq_idx, width: 4
  wire :fb_uop_ram_4_edge_inst
  wire :fb_uop_ram_4_pc_lob, width: 6
  wire :fb_uop_ram_4_taken
  wire :fb_uop_ram_4_xcpt_pf_if
  wire :fb_uop_ram_4_xcpt_ae_if
  wire :fb_uop_ram_4_bp_debug_if
  wire :fb_uop_ram_4_bp_xcpt_if
  wire :fb_uop_ram_4_debug_fsrc, width: 2
  wire :fb_uop_ram_5_inst, width: 32
  wire :fb_uop_ram_5_debug_inst, width: 32
  wire :fb_uop_ram_5_is_rvc
  wire :fb_uop_ram_5_debug_pc, width: 40
  wire :fb_uop_ram_5_is_sfb
  wire :fb_uop_ram_5_ftq_idx, width: 4
  wire :fb_uop_ram_5_edge_inst
  wire :fb_uop_ram_5_pc_lob, width: 6
  wire :fb_uop_ram_5_taken
  wire :fb_uop_ram_5_xcpt_pf_if
  wire :fb_uop_ram_5_xcpt_ae_if
  wire :fb_uop_ram_5_bp_debug_if
  wire :fb_uop_ram_5_bp_xcpt_if
  wire :fb_uop_ram_5_debug_fsrc, width: 2
  wire :fb_uop_ram_6_inst, width: 32
  wire :fb_uop_ram_6_debug_inst, width: 32
  wire :fb_uop_ram_6_is_rvc
  wire :fb_uop_ram_6_debug_pc, width: 40
  wire :fb_uop_ram_6_is_sfb
  wire :fb_uop_ram_6_ftq_idx, width: 4
  wire :fb_uop_ram_6_edge_inst
  wire :fb_uop_ram_6_pc_lob, width: 6
  wire :fb_uop_ram_6_taken
  wire :fb_uop_ram_6_xcpt_pf_if
  wire :fb_uop_ram_6_xcpt_ae_if
  wire :fb_uop_ram_6_bp_debug_if
  wire :fb_uop_ram_6_bp_xcpt_if
  wire :fb_uop_ram_6_debug_fsrc, width: 2
  wire :fb_uop_ram_7_inst, width: 32
  wire :fb_uop_ram_7_debug_inst, width: 32
  wire :fb_uop_ram_7_is_rvc
  wire :fb_uop_ram_7_debug_pc, width: 40
  wire :fb_uop_ram_7_is_sfb
  wire :fb_uop_ram_7_ftq_idx, width: 4
  wire :fb_uop_ram_7_edge_inst
  wire :fb_uop_ram_7_pc_lob, width: 6
  wire :fb_uop_ram_7_taken
  wire :fb_uop_ram_7_xcpt_pf_if
  wire :fb_uop_ram_7_xcpt_ae_if
  wire :fb_uop_ram_7_bp_debug_if
  wire :fb_uop_ram_7_bp_xcpt_if
  wire :fb_uop_ram_7_debug_fsrc, width: 2
  wire :head, width: 8
  wire :tail, width: 8
  wire :maybe_full
  wire :do_enq
  wire :will_hit_tail
  wire :do_deq
  wire :in_mask_0
  wire :_GEN, width: 40
  wire :in_uops_0_debug_pc, width: 40
  wire :in_uops_0_pc_lob, width: 6
  wire :in_uops_0_is_rvc
  wire :in_uops_0_taken
  wire :_pc_T_7, width: 40
  wire :in_mask_1
  wire :in_uops_1_is_rvc
  wire :in_uops_1_taken
  wire :_pc_T_11, width: 40
  wire :in_mask_2
  wire :in_uops_2_is_rvc
  wire :in_uops_2_taken
  wire :_pc_T_15, width: 40
  wire :in_mask_3
  wire :in_uops_3_is_rvc
  wire :in_uops_3_taken
  wire :_GEN_0, width: 8
  wire :enq_idxs_1, width: 8
  wire :_GEN_1, width: 8
  wire :enq_idxs_2, width: 8
  wire :_GEN_2, width: 8
  wire :enq_idxs_3, width: 8
  wire :_GEN_3
  wire :_GEN_4
  wire :_GEN_5
  wire :_GEN_6
  wire :_GEN_7
  wire :_GEN_8
  wire :_GEN_9
  wire :_GEN_10
  wire :_GEN_11
  wire :_GEN_12
  wire :_GEN_13
  wire :_GEN_14
  wire :_GEN_15
  wire :_GEN_16
  wire :_GEN_17
  wire :_GEN_18
  wire :_GEN_19
  wire :_GEN_20
  wire :_GEN_21
  wire :_GEN_22
  wire :_GEN_23
  wire :_GEN_24
  wire :_GEN_25
  wire :_GEN_26
  wire :_GEN_27
  wire :_GEN_28
  wire :_GEN_29
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33
  wire :_GEN_34
  wire :_GEN_35
  wire :_GEN_36
  wire :_GEN_37
  wire :_GEN_38

  sequential clock: :clock do
    _fb_uop_ram_0_inst_1 = mux(_GEN_22, io_enq_bits_exp_insts_2, mux(_GEN_13, io_enq_bits_exp_insts_1, mux(_GEN_4, io_enq_bits_exp_insts_0, fb_uop_ram_0_inst)))
    fb_uop_ram_0_inst <= mux(_GEN_31, io_enq_bits_exp_insts_3, _fb_uop_ram_0_inst_1)
    _fb_uop_ram_0_debug_inst_2 = mux(_GEN_22, io_enq_bits_insts_2, mux(_GEN_13, io_enq_bits_insts_1, mux(_GEN_4, io_enq_bits_insts_0, fb_uop_ram_0_debug_inst)))
    fb_uop_ram_0_debug_inst <= mux(_GEN_31, io_enq_bits_insts_3, _fb_uop_ram_0_debug_inst_2)
    _fb_uop_ram_0_is_rvc_3 = mux(_GEN_22, in_uops_2_is_rvc, mux(_GEN_13, in_uops_1_is_rvc, mux(_GEN_4, in_uops_0_is_rvc, fb_uop_ram_0_is_rvc)))
    fb_uop_ram_0_is_rvc <= mux(_GEN_31, in_uops_3_is_rvc, _fb_uop_ram_0_is_rvc_3)
    _fb_uop_ram_0_debug_pc_4 = mux(_GEN_22, _pc_T_11, mux(_GEN_13, _pc_T_7, mux(_GEN_4, in_uops_0_debug_pc, fb_uop_ram_0_debug_pc)))
    fb_uop_ram_0_debug_pc <= mux(_GEN_31, _pc_T_15, _fb_uop_ram_0_debug_pc_4)
    _fb_uop_ram_0_is_sfb_5 = mux(_GEN_13, io_enq_bits_shadowed_mask_1, mux(_GEN_4, io_enq_bits_shadowed_mask_0, fb_uop_ram_0_is_sfb))
    fb_uop_ram_0_is_sfb <= mux(_GEN_31, io_enq_bits_shadowed_mask_3, mux(_GEN_22, io_enq_bits_shadowed_mask_2, _fb_uop_ram_0_is_sfb_5))
    _fb_uop_ram_0_pc_lob_6 = mux(_GEN_22, _pc_T_11[5..0], mux(_GEN_13, _pc_T_7[5..0], mux(_GEN_4, in_uops_0_pc_lob, fb_uop_ram_0_pc_lob)))
    fb_uop_ram_0_pc_lob <= mux(_GEN_31, _pc_T_15[5..0], _fb_uop_ram_0_pc_lob_6)
    _fb_uop_ram_0_taken_7 = mux(_GEN_22, in_uops_2_taken, mux(_GEN_13, in_uops_1_taken, mux(_GEN_4, in_uops_0_taken, fb_uop_ram_0_taken)))
    fb_uop_ram_0_taken <= mux(_GEN_31, in_uops_3_taken, _fb_uop_ram_0_taken_7)
    _fb_uop_ram_0_bp_debug_if_8 = mux(_GEN_13, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_4, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_0_bp_debug_if))
    fb_uop_ram_0_bp_debug_if <= mux(_GEN_31, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_22, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_0_bp_debug_if_8))
    _fb_uop_ram_0_bp_xcpt_if_9 = mux(_GEN_13, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_4, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_0_bp_xcpt_if))
    fb_uop_ram_0_bp_xcpt_if <= mux(_GEN_31, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_22, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_0_bp_xcpt_if_9))
    fb_uop_ram_0_ftq_idx <= mux((((_GEN_31 | _GEN_22) | _GEN_13) | _GEN_4), io_enq_bits_ftq_idx, fb_uop_ram_0_ftq_idx)
    fb_uop_ram_0_xcpt_pf_if <= mux((((_GEN_31 | _GEN_22) | _GEN_13) | _GEN_4), io_enq_bits_xcpt_pf_if, fb_uop_ram_0_xcpt_pf_if)
    fb_uop_ram_0_xcpt_ae_if <= mux((((_GEN_31 | _GEN_22) | _GEN_13) | _GEN_4), io_enq_bits_xcpt_ae_if, fb_uop_ram_0_xcpt_ae_if)
    fb_uop_ram_0_debug_fsrc <= mux((((_GEN_31 | _GEN_22) | _GEN_13) | _GEN_4), io_enq_bits_fsrc, fb_uop_ram_0_debug_fsrc)
    fb_uop_ram_0_edge_inst <= ((~((_GEN_31 | _GEN_22) | _GEN_13)) & mux(_GEN_4, io_enq_bits_edge_inst_0, fb_uop_ram_0_edge_inst))
    _fb_uop_ram_1_inst_10 = mux(_GEN_23, io_enq_bits_exp_insts_2, mux(_GEN_14, io_enq_bits_exp_insts_1, mux(_GEN_5, io_enq_bits_exp_insts_0, fb_uop_ram_1_inst)))
    fb_uop_ram_1_inst <= mux(_GEN_32, io_enq_bits_exp_insts_3, _fb_uop_ram_1_inst_10)
    _fb_uop_ram_1_debug_inst_11 = mux(_GEN_23, io_enq_bits_insts_2, mux(_GEN_14, io_enq_bits_insts_1, mux(_GEN_5, io_enq_bits_insts_0, fb_uop_ram_1_debug_inst)))
    fb_uop_ram_1_debug_inst <= mux(_GEN_32, io_enq_bits_insts_3, _fb_uop_ram_1_debug_inst_11)
    _fb_uop_ram_1_is_rvc_12 = mux(_GEN_23, in_uops_2_is_rvc, mux(_GEN_14, in_uops_1_is_rvc, mux(_GEN_5, in_uops_0_is_rvc, fb_uop_ram_1_is_rvc)))
    fb_uop_ram_1_is_rvc <= mux(_GEN_32, in_uops_3_is_rvc, _fb_uop_ram_1_is_rvc_12)
    _fb_uop_ram_1_debug_pc_13 = mux(_GEN_23, _pc_T_11, mux(_GEN_14, _pc_T_7, mux(_GEN_5, in_uops_0_debug_pc, fb_uop_ram_1_debug_pc)))
    fb_uop_ram_1_debug_pc <= mux(_GEN_32, _pc_T_15, _fb_uop_ram_1_debug_pc_13)
    _fb_uop_ram_1_is_sfb_14 = mux(_GEN_14, io_enq_bits_shadowed_mask_1, mux(_GEN_5, io_enq_bits_shadowed_mask_0, fb_uop_ram_1_is_sfb))
    fb_uop_ram_1_is_sfb <= mux(_GEN_32, io_enq_bits_shadowed_mask_3, mux(_GEN_23, io_enq_bits_shadowed_mask_2, _fb_uop_ram_1_is_sfb_14))
    _fb_uop_ram_1_pc_lob_15 = mux(_GEN_23, _pc_T_11[5..0], mux(_GEN_14, _pc_T_7[5..0], mux(_GEN_5, in_uops_0_pc_lob, fb_uop_ram_1_pc_lob)))
    fb_uop_ram_1_pc_lob <= mux(_GEN_32, _pc_T_15[5..0], _fb_uop_ram_1_pc_lob_15)
    _fb_uop_ram_1_taken_16 = mux(_GEN_23, in_uops_2_taken, mux(_GEN_14, in_uops_1_taken, mux(_GEN_5, in_uops_0_taken, fb_uop_ram_1_taken)))
    fb_uop_ram_1_taken <= mux(_GEN_32, in_uops_3_taken, _fb_uop_ram_1_taken_16)
    _fb_uop_ram_1_bp_debug_if_17 = mux(_GEN_14, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_5, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_1_bp_debug_if))
    fb_uop_ram_1_bp_debug_if <= mux(_GEN_32, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_23, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_1_bp_debug_if_17))
    _fb_uop_ram_1_bp_xcpt_if_18 = mux(_GEN_14, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_5, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_1_bp_xcpt_if))
    fb_uop_ram_1_bp_xcpt_if <= mux(_GEN_32, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_23, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_1_bp_xcpt_if_18))
    fb_uop_ram_1_ftq_idx <= mux((((_GEN_32 | _GEN_23) | _GEN_14) | _GEN_5), io_enq_bits_ftq_idx, fb_uop_ram_1_ftq_idx)
    fb_uop_ram_1_xcpt_pf_if <= mux((((_GEN_32 | _GEN_23) | _GEN_14) | _GEN_5), io_enq_bits_xcpt_pf_if, fb_uop_ram_1_xcpt_pf_if)
    fb_uop_ram_1_xcpt_ae_if <= mux((((_GEN_32 | _GEN_23) | _GEN_14) | _GEN_5), io_enq_bits_xcpt_ae_if, fb_uop_ram_1_xcpt_ae_if)
    fb_uop_ram_1_debug_fsrc <= mux((((_GEN_32 | _GEN_23) | _GEN_14) | _GEN_5), io_enq_bits_fsrc, fb_uop_ram_1_debug_fsrc)
    fb_uop_ram_1_edge_inst <= ((~((_GEN_32 | _GEN_23) | _GEN_14)) & mux(_GEN_5, io_enq_bits_edge_inst_0, fb_uop_ram_1_edge_inst))
    _fb_uop_ram_2_inst_19 = mux(_GEN_24, io_enq_bits_exp_insts_2, mux(_GEN_15, io_enq_bits_exp_insts_1, mux(_GEN_6, io_enq_bits_exp_insts_0, fb_uop_ram_2_inst)))
    fb_uop_ram_2_inst <= mux(_GEN_33, io_enq_bits_exp_insts_3, _fb_uop_ram_2_inst_19)
    _fb_uop_ram_2_debug_inst_20 = mux(_GEN_24, io_enq_bits_insts_2, mux(_GEN_15, io_enq_bits_insts_1, mux(_GEN_6, io_enq_bits_insts_0, fb_uop_ram_2_debug_inst)))
    fb_uop_ram_2_debug_inst <= mux(_GEN_33, io_enq_bits_insts_3, _fb_uop_ram_2_debug_inst_20)
    _fb_uop_ram_2_is_rvc_21 = mux(_GEN_24, in_uops_2_is_rvc, mux(_GEN_15, in_uops_1_is_rvc, mux(_GEN_6, in_uops_0_is_rvc, fb_uop_ram_2_is_rvc)))
    fb_uop_ram_2_is_rvc <= mux(_GEN_33, in_uops_3_is_rvc, _fb_uop_ram_2_is_rvc_21)
    _fb_uop_ram_2_debug_pc_22 = mux(_GEN_24, _pc_T_11, mux(_GEN_15, _pc_T_7, mux(_GEN_6, in_uops_0_debug_pc, fb_uop_ram_2_debug_pc)))
    fb_uop_ram_2_debug_pc <= mux(_GEN_33, _pc_T_15, _fb_uop_ram_2_debug_pc_22)
    _fb_uop_ram_2_is_sfb_23 = mux(_GEN_15, io_enq_bits_shadowed_mask_1, mux(_GEN_6, io_enq_bits_shadowed_mask_0, fb_uop_ram_2_is_sfb))
    fb_uop_ram_2_is_sfb <= mux(_GEN_33, io_enq_bits_shadowed_mask_3, mux(_GEN_24, io_enq_bits_shadowed_mask_2, _fb_uop_ram_2_is_sfb_23))
    _fb_uop_ram_2_pc_lob_24 = mux(_GEN_24, _pc_T_11[5..0], mux(_GEN_15, _pc_T_7[5..0], mux(_GEN_6, in_uops_0_pc_lob, fb_uop_ram_2_pc_lob)))
    fb_uop_ram_2_pc_lob <= mux(_GEN_33, _pc_T_15[5..0], _fb_uop_ram_2_pc_lob_24)
    _fb_uop_ram_2_taken_25 = mux(_GEN_24, in_uops_2_taken, mux(_GEN_15, in_uops_1_taken, mux(_GEN_6, in_uops_0_taken, fb_uop_ram_2_taken)))
    fb_uop_ram_2_taken <= mux(_GEN_33, in_uops_3_taken, _fb_uop_ram_2_taken_25)
    _fb_uop_ram_2_bp_debug_if_26 = mux(_GEN_15, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_6, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_2_bp_debug_if))
    fb_uop_ram_2_bp_debug_if <= mux(_GEN_33, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_24, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_2_bp_debug_if_26))
    _fb_uop_ram_2_bp_xcpt_if_27 = mux(_GEN_15, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_6, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_2_bp_xcpt_if))
    fb_uop_ram_2_bp_xcpt_if <= mux(_GEN_33, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_24, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_2_bp_xcpt_if_27))
    fb_uop_ram_2_ftq_idx <= mux((((_GEN_33 | _GEN_24) | _GEN_15) | _GEN_6), io_enq_bits_ftq_idx, fb_uop_ram_2_ftq_idx)
    fb_uop_ram_2_xcpt_pf_if <= mux((((_GEN_33 | _GEN_24) | _GEN_15) | _GEN_6), io_enq_bits_xcpt_pf_if, fb_uop_ram_2_xcpt_pf_if)
    fb_uop_ram_2_xcpt_ae_if <= mux((((_GEN_33 | _GEN_24) | _GEN_15) | _GEN_6), io_enq_bits_xcpt_ae_if, fb_uop_ram_2_xcpt_ae_if)
    fb_uop_ram_2_debug_fsrc <= mux((((_GEN_33 | _GEN_24) | _GEN_15) | _GEN_6), io_enq_bits_fsrc, fb_uop_ram_2_debug_fsrc)
    fb_uop_ram_2_edge_inst <= ((~((_GEN_33 | _GEN_24) | _GEN_15)) & mux(_GEN_6, io_enq_bits_edge_inst_0, fb_uop_ram_2_edge_inst))
    _fb_uop_ram_3_inst_28 = mux(_GEN_25, io_enq_bits_exp_insts_2, mux(_GEN_16, io_enq_bits_exp_insts_1, mux(_GEN_7, io_enq_bits_exp_insts_0, fb_uop_ram_3_inst)))
    fb_uop_ram_3_inst <= mux(_GEN_34, io_enq_bits_exp_insts_3, _fb_uop_ram_3_inst_28)
    _fb_uop_ram_3_debug_inst_29 = mux(_GEN_25, io_enq_bits_insts_2, mux(_GEN_16, io_enq_bits_insts_1, mux(_GEN_7, io_enq_bits_insts_0, fb_uop_ram_3_debug_inst)))
    fb_uop_ram_3_debug_inst <= mux(_GEN_34, io_enq_bits_insts_3, _fb_uop_ram_3_debug_inst_29)
    _fb_uop_ram_3_is_rvc_30 = mux(_GEN_25, in_uops_2_is_rvc, mux(_GEN_16, in_uops_1_is_rvc, mux(_GEN_7, in_uops_0_is_rvc, fb_uop_ram_3_is_rvc)))
    fb_uop_ram_3_is_rvc <= mux(_GEN_34, in_uops_3_is_rvc, _fb_uop_ram_3_is_rvc_30)
    _fb_uop_ram_3_debug_pc_31 = mux(_GEN_25, _pc_T_11, mux(_GEN_16, _pc_T_7, mux(_GEN_7, in_uops_0_debug_pc, fb_uop_ram_3_debug_pc)))
    fb_uop_ram_3_debug_pc <= mux(_GEN_34, _pc_T_15, _fb_uop_ram_3_debug_pc_31)
    _fb_uop_ram_3_is_sfb_32 = mux(_GEN_16, io_enq_bits_shadowed_mask_1, mux(_GEN_7, io_enq_bits_shadowed_mask_0, fb_uop_ram_3_is_sfb))
    fb_uop_ram_3_is_sfb <= mux(_GEN_34, io_enq_bits_shadowed_mask_3, mux(_GEN_25, io_enq_bits_shadowed_mask_2, _fb_uop_ram_3_is_sfb_32))
    _fb_uop_ram_3_pc_lob_33 = mux(_GEN_25, _pc_T_11[5..0], mux(_GEN_16, _pc_T_7[5..0], mux(_GEN_7, in_uops_0_pc_lob, fb_uop_ram_3_pc_lob)))
    fb_uop_ram_3_pc_lob <= mux(_GEN_34, _pc_T_15[5..0], _fb_uop_ram_3_pc_lob_33)
    _fb_uop_ram_3_taken_34 = mux(_GEN_25, in_uops_2_taken, mux(_GEN_16, in_uops_1_taken, mux(_GEN_7, in_uops_0_taken, fb_uop_ram_3_taken)))
    fb_uop_ram_3_taken <= mux(_GEN_34, in_uops_3_taken, _fb_uop_ram_3_taken_34)
    _fb_uop_ram_3_bp_debug_if_35 = mux(_GEN_16, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_7, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_3_bp_debug_if))
    fb_uop_ram_3_bp_debug_if <= mux(_GEN_34, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_25, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_3_bp_debug_if_35))
    _fb_uop_ram_3_bp_xcpt_if_36 = mux(_GEN_16, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_7, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_3_bp_xcpt_if))
    fb_uop_ram_3_bp_xcpt_if <= mux(_GEN_34, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_25, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_3_bp_xcpt_if_36))
    fb_uop_ram_3_ftq_idx <= mux((((_GEN_34 | _GEN_25) | _GEN_16) | _GEN_7), io_enq_bits_ftq_idx, fb_uop_ram_3_ftq_idx)
    fb_uop_ram_3_xcpt_pf_if <= mux((((_GEN_34 | _GEN_25) | _GEN_16) | _GEN_7), io_enq_bits_xcpt_pf_if, fb_uop_ram_3_xcpt_pf_if)
    fb_uop_ram_3_xcpt_ae_if <= mux((((_GEN_34 | _GEN_25) | _GEN_16) | _GEN_7), io_enq_bits_xcpt_ae_if, fb_uop_ram_3_xcpt_ae_if)
    fb_uop_ram_3_debug_fsrc <= mux((((_GEN_34 | _GEN_25) | _GEN_16) | _GEN_7), io_enq_bits_fsrc, fb_uop_ram_3_debug_fsrc)
    fb_uop_ram_3_edge_inst <= ((~((_GEN_34 | _GEN_25) | _GEN_16)) & mux(_GEN_7, io_enq_bits_edge_inst_0, fb_uop_ram_3_edge_inst))
    _fb_uop_ram_4_inst_37 = mux(_GEN_26, io_enq_bits_exp_insts_2, mux(_GEN_17, io_enq_bits_exp_insts_1, mux(_GEN_8, io_enq_bits_exp_insts_0, fb_uop_ram_4_inst)))
    fb_uop_ram_4_inst <= mux(_GEN_35, io_enq_bits_exp_insts_3, _fb_uop_ram_4_inst_37)
    _fb_uop_ram_4_debug_inst_38 = mux(_GEN_26, io_enq_bits_insts_2, mux(_GEN_17, io_enq_bits_insts_1, mux(_GEN_8, io_enq_bits_insts_0, fb_uop_ram_4_debug_inst)))
    fb_uop_ram_4_debug_inst <= mux(_GEN_35, io_enq_bits_insts_3, _fb_uop_ram_4_debug_inst_38)
    _fb_uop_ram_4_is_rvc_39 = mux(_GEN_26, in_uops_2_is_rvc, mux(_GEN_17, in_uops_1_is_rvc, mux(_GEN_8, in_uops_0_is_rvc, fb_uop_ram_4_is_rvc)))
    fb_uop_ram_4_is_rvc <= mux(_GEN_35, in_uops_3_is_rvc, _fb_uop_ram_4_is_rvc_39)
    _fb_uop_ram_4_debug_pc_40 = mux(_GEN_26, _pc_T_11, mux(_GEN_17, _pc_T_7, mux(_GEN_8, in_uops_0_debug_pc, fb_uop_ram_4_debug_pc)))
    fb_uop_ram_4_debug_pc <= mux(_GEN_35, _pc_T_15, _fb_uop_ram_4_debug_pc_40)
    _fb_uop_ram_4_is_sfb_41 = mux(_GEN_17, io_enq_bits_shadowed_mask_1, mux(_GEN_8, io_enq_bits_shadowed_mask_0, fb_uop_ram_4_is_sfb))
    fb_uop_ram_4_is_sfb <= mux(_GEN_35, io_enq_bits_shadowed_mask_3, mux(_GEN_26, io_enq_bits_shadowed_mask_2, _fb_uop_ram_4_is_sfb_41))
    _fb_uop_ram_4_pc_lob_42 = mux(_GEN_26, _pc_T_11[5..0], mux(_GEN_17, _pc_T_7[5..0], mux(_GEN_8, in_uops_0_pc_lob, fb_uop_ram_4_pc_lob)))
    fb_uop_ram_4_pc_lob <= mux(_GEN_35, _pc_T_15[5..0], _fb_uop_ram_4_pc_lob_42)
    _fb_uop_ram_4_taken_43 = mux(_GEN_26, in_uops_2_taken, mux(_GEN_17, in_uops_1_taken, mux(_GEN_8, in_uops_0_taken, fb_uop_ram_4_taken)))
    fb_uop_ram_4_taken <= mux(_GEN_35, in_uops_3_taken, _fb_uop_ram_4_taken_43)
    _fb_uop_ram_4_bp_debug_if_44 = mux(_GEN_17, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_8, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_4_bp_debug_if))
    fb_uop_ram_4_bp_debug_if <= mux(_GEN_35, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_26, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_4_bp_debug_if_44))
    _fb_uop_ram_4_bp_xcpt_if_45 = mux(_GEN_17, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_8, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_4_bp_xcpt_if))
    fb_uop_ram_4_bp_xcpt_if <= mux(_GEN_35, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_26, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_4_bp_xcpt_if_45))
    fb_uop_ram_4_ftq_idx <= mux((((_GEN_35 | _GEN_26) | _GEN_17) | _GEN_8), io_enq_bits_ftq_idx, fb_uop_ram_4_ftq_idx)
    fb_uop_ram_4_xcpt_pf_if <= mux((((_GEN_35 | _GEN_26) | _GEN_17) | _GEN_8), io_enq_bits_xcpt_pf_if, fb_uop_ram_4_xcpt_pf_if)
    fb_uop_ram_4_xcpt_ae_if <= mux((((_GEN_35 | _GEN_26) | _GEN_17) | _GEN_8), io_enq_bits_xcpt_ae_if, fb_uop_ram_4_xcpt_ae_if)
    fb_uop_ram_4_debug_fsrc <= mux((((_GEN_35 | _GEN_26) | _GEN_17) | _GEN_8), io_enq_bits_fsrc, fb_uop_ram_4_debug_fsrc)
    fb_uop_ram_4_edge_inst <= ((~((_GEN_35 | _GEN_26) | _GEN_17)) & mux(_GEN_8, io_enq_bits_edge_inst_0, fb_uop_ram_4_edge_inst))
    _fb_uop_ram_5_inst_46 = mux(_GEN_27, io_enq_bits_exp_insts_2, mux(_GEN_18, io_enq_bits_exp_insts_1, mux(_GEN_9, io_enq_bits_exp_insts_0, fb_uop_ram_5_inst)))
    fb_uop_ram_5_inst <= mux(_GEN_36, io_enq_bits_exp_insts_3, _fb_uop_ram_5_inst_46)
    _fb_uop_ram_5_debug_inst_47 = mux(_GEN_27, io_enq_bits_insts_2, mux(_GEN_18, io_enq_bits_insts_1, mux(_GEN_9, io_enq_bits_insts_0, fb_uop_ram_5_debug_inst)))
    fb_uop_ram_5_debug_inst <= mux(_GEN_36, io_enq_bits_insts_3, _fb_uop_ram_5_debug_inst_47)
    _fb_uop_ram_5_is_rvc_48 = mux(_GEN_27, in_uops_2_is_rvc, mux(_GEN_18, in_uops_1_is_rvc, mux(_GEN_9, in_uops_0_is_rvc, fb_uop_ram_5_is_rvc)))
    fb_uop_ram_5_is_rvc <= mux(_GEN_36, in_uops_3_is_rvc, _fb_uop_ram_5_is_rvc_48)
    _fb_uop_ram_5_debug_pc_49 = mux(_GEN_27, _pc_T_11, mux(_GEN_18, _pc_T_7, mux(_GEN_9, in_uops_0_debug_pc, fb_uop_ram_5_debug_pc)))
    fb_uop_ram_5_debug_pc <= mux(_GEN_36, _pc_T_15, _fb_uop_ram_5_debug_pc_49)
    _fb_uop_ram_5_is_sfb_50 = mux(_GEN_18, io_enq_bits_shadowed_mask_1, mux(_GEN_9, io_enq_bits_shadowed_mask_0, fb_uop_ram_5_is_sfb))
    fb_uop_ram_5_is_sfb <= mux(_GEN_36, io_enq_bits_shadowed_mask_3, mux(_GEN_27, io_enq_bits_shadowed_mask_2, _fb_uop_ram_5_is_sfb_50))
    _fb_uop_ram_5_pc_lob_51 = mux(_GEN_27, _pc_T_11[5..0], mux(_GEN_18, _pc_T_7[5..0], mux(_GEN_9, in_uops_0_pc_lob, fb_uop_ram_5_pc_lob)))
    fb_uop_ram_5_pc_lob <= mux(_GEN_36, _pc_T_15[5..0], _fb_uop_ram_5_pc_lob_51)
    _fb_uop_ram_5_taken_52 = mux(_GEN_27, in_uops_2_taken, mux(_GEN_18, in_uops_1_taken, mux(_GEN_9, in_uops_0_taken, fb_uop_ram_5_taken)))
    fb_uop_ram_5_taken <= mux(_GEN_36, in_uops_3_taken, _fb_uop_ram_5_taken_52)
    _fb_uop_ram_5_bp_debug_if_53 = mux(_GEN_18, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_9, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_5_bp_debug_if))
    fb_uop_ram_5_bp_debug_if <= mux(_GEN_36, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_27, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_5_bp_debug_if_53))
    _fb_uop_ram_5_bp_xcpt_if_54 = mux(_GEN_18, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_9, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_5_bp_xcpt_if))
    fb_uop_ram_5_bp_xcpt_if <= mux(_GEN_36, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_27, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_5_bp_xcpt_if_54))
    fb_uop_ram_5_ftq_idx <= mux((((_GEN_36 | _GEN_27) | _GEN_18) | _GEN_9), io_enq_bits_ftq_idx, fb_uop_ram_5_ftq_idx)
    fb_uop_ram_5_xcpt_pf_if <= mux((((_GEN_36 | _GEN_27) | _GEN_18) | _GEN_9), io_enq_bits_xcpt_pf_if, fb_uop_ram_5_xcpt_pf_if)
    fb_uop_ram_5_xcpt_ae_if <= mux((((_GEN_36 | _GEN_27) | _GEN_18) | _GEN_9), io_enq_bits_xcpt_ae_if, fb_uop_ram_5_xcpt_ae_if)
    fb_uop_ram_5_debug_fsrc <= mux((((_GEN_36 | _GEN_27) | _GEN_18) | _GEN_9), io_enq_bits_fsrc, fb_uop_ram_5_debug_fsrc)
    fb_uop_ram_5_edge_inst <= ((~((_GEN_36 | _GEN_27) | _GEN_18)) & mux(_GEN_9, io_enq_bits_edge_inst_0, fb_uop_ram_5_edge_inst))
    _fb_uop_ram_6_inst_55 = mux(_GEN_28, io_enq_bits_exp_insts_2, mux(_GEN_19, io_enq_bits_exp_insts_1, mux(_GEN_10, io_enq_bits_exp_insts_0, fb_uop_ram_6_inst)))
    fb_uop_ram_6_inst <= mux(_GEN_37, io_enq_bits_exp_insts_3, _fb_uop_ram_6_inst_55)
    _fb_uop_ram_6_debug_inst_56 = mux(_GEN_28, io_enq_bits_insts_2, mux(_GEN_19, io_enq_bits_insts_1, mux(_GEN_10, io_enq_bits_insts_0, fb_uop_ram_6_debug_inst)))
    fb_uop_ram_6_debug_inst <= mux(_GEN_37, io_enq_bits_insts_3, _fb_uop_ram_6_debug_inst_56)
    _fb_uop_ram_6_is_rvc_57 = mux(_GEN_28, in_uops_2_is_rvc, mux(_GEN_19, in_uops_1_is_rvc, mux(_GEN_10, in_uops_0_is_rvc, fb_uop_ram_6_is_rvc)))
    fb_uop_ram_6_is_rvc <= mux(_GEN_37, in_uops_3_is_rvc, _fb_uop_ram_6_is_rvc_57)
    _fb_uop_ram_6_debug_pc_58 = mux(_GEN_28, _pc_T_11, mux(_GEN_19, _pc_T_7, mux(_GEN_10, in_uops_0_debug_pc, fb_uop_ram_6_debug_pc)))
    fb_uop_ram_6_debug_pc <= mux(_GEN_37, _pc_T_15, _fb_uop_ram_6_debug_pc_58)
    _fb_uop_ram_6_is_sfb_59 = mux(_GEN_19, io_enq_bits_shadowed_mask_1, mux(_GEN_10, io_enq_bits_shadowed_mask_0, fb_uop_ram_6_is_sfb))
    fb_uop_ram_6_is_sfb <= mux(_GEN_37, io_enq_bits_shadowed_mask_3, mux(_GEN_28, io_enq_bits_shadowed_mask_2, _fb_uop_ram_6_is_sfb_59))
    _fb_uop_ram_6_pc_lob_60 = mux(_GEN_28, _pc_T_11[5..0], mux(_GEN_19, _pc_T_7[5..0], mux(_GEN_10, in_uops_0_pc_lob, fb_uop_ram_6_pc_lob)))
    fb_uop_ram_6_pc_lob <= mux(_GEN_37, _pc_T_15[5..0], _fb_uop_ram_6_pc_lob_60)
    _fb_uop_ram_6_taken_61 = mux(_GEN_28, in_uops_2_taken, mux(_GEN_19, in_uops_1_taken, mux(_GEN_10, in_uops_0_taken, fb_uop_ram_6_taken)))
    fb_uop_ram_6_taken <= mux(_GEN_37, in_uops_3_taken, _fb_uop_ram_6_taken_61)
    _fb_uop_ram_6_bp_debug_if_62 = mux(_GEN_19, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_10, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_6_bp_debug_if))
    fb_uop_ram_6_bp_debug_if <= mux(_GEN_37, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_28, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_6_bp_debug_if_62))
    _fb_uop_ram_6_bp_xcpt_if_63 = mux(_GEN_19, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_10, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_6_bp_xcpt_if))
    fb_uop_ram_6_bp_xcpt_if <= mux(_GEN_37, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_28, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_6_bp_xcpt_if_63))
    fb_uop_ram_6_ftq_idx <= mux((((_GEN_37 | _GEN_28) | _GEN_19) | _GEN_10), io_enq_bits_ftq_idx, fb_uop_ram_6_ftq_idx)
    fb_uop_ram_6_xcpt_pf_if <= mux((((_GEN_37 | _GEN_28) | _GEN_19) | _GEN_10), io_enq_bits_xcpt_pf_if, fb_uop_ram_6_xcpt_pf_if)
    fb_uop_ram_6_xcpt_ae_if <= mux((((_GEN_37 | _GEN_28) | _GEN_19) | _GEN_10), io_enq_bits_xcpt_ae_if, fb_uop_ram_6_xcpt_ae_if)
    fb_uop_ram_6_debug_fsrc <= mux((((_GEN_37 | _GEN_28) | _GEN_19) | _GEN_10), io_enq_bits_fsrc, fb_uop_ram_6_debug_fsrc)
    fb_uop_ram_6_edge_inst <= ((~((_GEN_37 | _GEN_28) | _GEN_19)) & mux(_GEN_10, io_enq_bits_edge_inst_0, fb_uop_ram_6_edge_inst))
    _fb_uop_ram_7_inst_64 = mux(_GEN_29, io_enq_bits_exp_insts_2, mux(_GEN_20, io_enq_bits_exp_insts_1, mux(_GEN_11, io_enq_bits_exp_insts_0, fb_uop_ram_7_inst)))
    fb_uop_ram_7_inst <= mux(_GEN_38, io_enq_bits_exp_insts_3, _fb_uop_ram_7_inst_64)
    _fb_uop_ram_7_debug_inst_65 = mux(_GEN_29, io_enq_bits_insts_2, mux(_GEN_20, io_enq_bits_insts_1, mux(_GEN_11, io_enq_bits_insts_0, fb_uop_ram_7_debug_inst)))
    fb_uop_ram_7_debug_inst <= mux(_GEN_38, io_enq_bits_insts_3, _fb_uop_ram_7_debug_inst_65)
    _fb_uop_ram_7_is_rvc_66 = mux(_GEN_29, in_uops_2_is_rvc, mux(_GEN_20, in_uops_1_is_rvc, mux(_GEN_11, in_uops_0_is_rvc, fb_uop_ram_7_is_rvc)))
    fb_uop_ram_7_is_rvc <= mux(_GEN_38, in_uops_3_is_rvc, _fb_uop_ram_7_is_rvc_66)
    _fb_uop_ram_7_debug_pc_67 = mux(_GEN_29, _pc_T_11, mux(_GEN_20, _pc_T_7, mux(_GEN_11, in_uops_0_debug_pc, fb_uop_ram_7_debug_pc)))
    fb_uop_ram_7_debug_pc <= mux(_GEN_38, _pc_T_15, _fb_uop_ram_7_debug_pc_67)
    _fb_uop_ram_7_is_sfb_68 = mux(_GEN_20, io_enq_bits_shadowed_mask_1, mux(_GEN_11, io_enq_bits_shadowed_mask_0, fb_uop_ram_7_is_sfb))
    fb_uop_ram_7_is_sfb <= mux(_GEN_38, io_enq_bits_shadowed_mask_3, mux(_GEN_29, io_enq_bits_shadowed_mask_2, _fb_uop_ram_7_is_sfb_68))
    _fb_uop_ram_7_pc_lob_69 = mux(_GEN_29, _pc_T_11[5..0], mux(_GEN_20, _pc_T_7[5..0], mux(_GEN_11, in_uops_0_pc_lob, fb_uop_ram_7_pc_lob)))
    fb_uop_ram_7_pc_lob <= mux(_GEN_38, _pc_T_15[5..0], _fb_uop_ram_7_pc_lob_69)
    _fb_uop_ram_7_taken_70 = mux(_GEN_29, in_uops_2_taken, mux(_GEN_20, in_uops_1_taken, mux(_GEN_11, in_uops_0_taken, fb_uop_ram_7_taken)))
    fb_uop_ram_7_taken <= mux(_GEN_38, in_uops_3_taken, _fb_uop_ram_7_taken_70)
    _fb_uop_ram_7_bp_debug_if_71 = mux(_GEN_20, io_enq_bits_bp_debug_if_oh_1, mux(_GEN_11, io_enq_bits_bp_debug_if_oh_0, fb_uop_ram_7_bp_debug_if))
    fb_uop_ram_7_bp_debug_if <= mux(_GEN_38, io_enq_bits_bp_debug_if_oh_3, mux(_GEN_29, io_enq_bits_bp_debug_if_oh_2, _fb_uop_ram_7_bp_debug_if_71))
    _fb_uop_ram_7_bp_xcpt_if_72 = mux(_GEN_20, io_enq_bits_bp_xcpt_if_oh_1, mux(_GEN_11, io_enq_bits_bp_xcpt_if_oh_0, fb_uop_ram_7_bp_xcpt_if))
    fb_uop_ram_7_bp_xcpt_if <= mux(_GEN_38, io_enq_bits_bp_xcpt_if_oh_3, mux(_GEN_29, io_enq_bits_bp_xcpt_if_oh_2, _fb_uop_ram_7_bp_xcpt_if_72))
    fb_uop_ram_7_ftq_idx <= mux((((_GEN_38 | _GEN_29) | _GEN_20) | _GEN_11), io_enq_bits_ftq_idx, fb_uop_ram_7_ftq_idx)
    fb_uop_ram_7_xcpt_pf_if <= mux((((_GEN_38 | _GEN_29) | _GEN_20) | _GEN_11), io_enq_bits_xcpt_pf_if, fb_uop_ram_7_xcpt_pf_if)
    fb_uop_ram_7_xcpt_ae_if <= mux((((_GEN_38 | _GEN_29) | _GEN_20) | _GEN_11), io_enq_bits_xcpt_ae_if, fb_uop_ram_7_xcpt_ae_if)
    fb_uop_ram_7_debug_fsrc <= mux((((_GEN_38 | _GEN_29) | _GEN_20) | _GEN_11), io_enq_bits_fsrc, fb_uop_ram_7_debug_fsrc)
    fb_uop_ram_7_edge_inst <= ((~((_GEN_38 | _GEN_29) | _GEN_20)) & mux(_GEN_11, io_enq_bits_edge_inst_0, fb_uop_ram_7_edge_inst))
    head <= mux(reset, lit(1, width: 8), mux(io_clear, lit(1, width: 8), mux(do_deq, cat(head[6..0], head[7]), head)))
    _tail_73 = mux(in_mask_3, cat(enq_idxs_3[6..0], enq_idxs_3[7]), mux(in_mask_2, _GEN_2, mux(in_mask_1, _GEN_1, mux(in_mask_0, _GEN_0, tail))))
    tail <= mux(reset, lit(1, width: 8), mux(io_clear, lit(1, width: 8), mux(do_enq, _tail_73, tail)))
    _maybe_full_74 = ((~(io_clear | do_deq)) & ((do_enq & (((in_mask_0 | in_mask_1) | in_mask_2) | in_mask_3)) | maybe_full))
    maybe_full <= mux(reset, lit(0, width: 1), _maybe_full_74)
  end

  behavior do
    _do_enq_75 = (((head & cat(tail[6..0], tail[7])) | (head & cat(tail[5..0], tail[7..6]))) | (head & cat(tail[4..0], tail[7..5])))
    do_enq <= (cat((reduce_or((tail & head)) & maybe_full), _do_enq_75) == lit(0, width: 9))
    _will_hit_tail_76 = ((((head[0] & (~maybe_full)) & tail[0]) | ((head[1] & (~maybe_full)) & tail[1])) | ((head[2] & (~maybe_full)) & tail[2]))
    _will_hit_tail_77 = ((_will_hit_tail_76 | ((head[3] & (~maybe_full)) & tail[3])) | ((head[4] & (~maybe_full)) & tail[4]))
    _will_hit_tail_78 = ((_will_hit_tail_77 | ((head[5] & (~maybe_full)) & tail[5])) | ((head[6] & (~maybe_full)) & tail[6]))
    will_hit_tail <= (_will_hit_tail_78 | ((head[7] & (~maybe_full)) & tail[7]))
    do_deq <= (io_deq_ready & (~will_hit_tail))
    in_mask_0 <= (io_enq_valid & io_enq_bits_mask[0])
    _GEN <= cat(io_enq_bits_pc[39..3], lit(0, width: 3))
    in_uops_0_debug_pc <= mux(io_enq_bits_edge_inst_0, (_GEN - lit(2, width: 40)), cat(io_enq_bits_pc[39..3], lit(0, width: 3)))
    in_uops_0_pc_lob <= cat(io_enq_bits_pc[5..3], lit(0, width: 3))
    in_uops_0_is_rvc <= (io_enq_bits_insts_0[1..0] != lit(3, width: 2))
    in_uops_0_taken <= ((io_enq_bits_cfi_idx_bits == lit(0, width: 2)) & io_enq_bits_cfi_idx_valid)
    _pc_T_7 <= (_GEN + lit(2, width: 40)).resize(40)
    in_mask_1 <= (io_enq_valid & io_enq_bits_mask[1])
    in_uops_1_is_rvc <= (io_enq_bits_insts_1[1..0] != lit(3, width: 2))
    in_uops_1_taken <= ((io_enq_bits_cfi_idx_bits == lit(1, width: 2)) & io_enq_bits_cfi_idx_valid)
    _pc_T_11 <= (_GEN + lit(4, width: 40)).resize(40)
    in_mask_2 <= (io_enq_valid & io_enq_bits_mask[2])
    in_uops_2_is_rvc <= (io_enq_bits_insts_2[1..0] != lit(3, width: 2))
    in_uops_2_taken <= ((io_enq_bits_cfi_idx_bits == lit(2, width: 2)) & io_enq_bits_cfi_idx_valid)
    _pc_T_15 <= (_GEN + lit(6, width: 40)).resize(40)
    in_mask_3 <= (io_enq_valid & io_enq_bits_mask[3])
    in_uops_3_is_rvc <= (io_enq_bits_insts_3[1..0] != lit(3, width: 2))
    in_uops_3_taken <= (reduce_and(io_enq_bits_cfi_idx_bits) & io_enq_bits_cfi_idx_valid)
    _GEN_0 <= cat(tail[6..0], tail[7])
    enq_idxs_1 <= mux(in_mask_0, _GEN_0, tail)
    _GEN_1 <= cat(enq_idxs_1[6..0], enq_idxs_1[7])
    enq_idxs_2 <= mux(in_mask_1, _GEN_1, enq_idxs_1)
    _GEN_2 <= cat(enq_idxs_2[6..0], enq_idxs_2[7])
    enq_idxs_3 <= mux(in_mask_2, _GEN_2, enq_idxs_2)
    _GEN_3 <= (do_enq & in_mask_0)
    _GEN_4 <= (_GEN_3 & tail[0])
    _GEN_5 <= (_GEN_3 & tail[1])
    _GEN_6 <= (_GEN_3 & tail[2])
    _GEN_7 <= (_GEN_3 & tail[3])
    _GEN_8 <= (_GEN_3 & tail[4])
    _GEN_9 <= (_GEN_3 & tail[5])
    _GEN_10 <= (_GEN_3 & tail[6])
    _GEN_11 <= (_GEN_3 & tail[7])
    _GEN_12 <= (do_enq & in_mask_1)
    _GEN_13 <= (_GEN_12 & enq_idxs_1[0])
    _GEN_14 <= (_GEN_12 & enq_idxs_1[1])
    _GEN_15 <= (_GEN_12 & enq_idxs_1[2])
    _GEN_16 <= (_GEN_12 & enq_idxs_1[3])
    _GEN_17 <= (_GEN_12 & enq_idxs_1[4])
    _GEN_18 <= (_GEN_12 & enq_idxs_1[5])
    _GEN_19 <= (_GEN_12 & enq_idxs_1[6])
    _GEN_20 <= (_GEN_12 & enq_idxs_1[7])
    _GEN_21 <= (do_enq & in_mask_2)
    _GEN_22 <= (_GEN_21 & enq_idxs_2[0])
    _GEN_23 <= (_GEN_21 & enq_idxs_2[1])
    _GEN_24 <= (_GEN_21 & enq_idxs_2[2])
    _GEN_25 <= (_GEN_21 & enq_idxs_2[3])
    _GEN_26 <= (_GEN_21 & enq_idxs_2[4])
    _GEN_27 <= (_GEN_21 & enq_idxs_2[5])
    _GEN_28 <= (_GEN_21 & enq_idxs_2[6])
    _GEN_29 <= (_GEN_21 & enq_idxs_2[7])
    _GEN_30 <= (do_enq & in_mask_3)
    _GEN_31 <= (_GEN_30 & enq_idxs_3[0])
    _GEN_32 <= (_GEN_30 & enq_idxs_3[1])
    _GEN_33 <= (_GEN_30 & enq_idxs_3[2])
    _GEN_34 <= (_GEN_30 & enq_idxs_3[3])
    _GEN_35 <= (_GEN_30 & enq_idxs_3[4])
    _GEN_36 <= (_GEN_30 & enq_idxs_3[5])
    _GEN_37 <= (_GEN_30 & enq_idxs_3[6])
    _GEN_38 <= (_GEN_30 & enq_idxs_3[7])
    io_enq_ready <= do_enq
    io_deq_valid <= (~will_hit_tail)
    io_deq_bits_uops_0_valid <= ((~reset) & (~will_hit_tail))
    _io_deq_bits_uops_0_bits_inst_79 = (mux(head[0], fb_uop_ram_0_inst, lit(0, width: 32)) | mux(head[1], fb_uop_ram_1_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_inst_80 = ((_io_deq_bits_uops_0_bits_inst_79 | mux(head[2], fb_uop_ram_2_inst, lit(0, width: 32))) | mux(head[3], fb_uop_ram_3_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_inst_81 = ((_io_deq_bits_uops_0_bits_inst_80 | mux(head[4], fb_uop_ram_4_inst, lit(0, width: 32))) | mux(head[5], fb_uop_ram_5_inst, lit(0, width: 32)))
    io_deq_bits_uops_0_bits_inst <= ((_io_deq_bits_uops_0_bits_inst_81 | mux(head[6], fb_uop_ram_6_inst, lit(0, width: 32))) | mux(head[7], fb_uop_ram_7_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_debug_inst_82 = (mux(head[0], fb_uop_ram_0_debug_inst, lit(0, width: 32)) | mux(head[1], fb_uop_ram_1_debug_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_debug_inst_83 = (_io_deq_bits_uops_0_bits_debug_inst_82 | mux(head[2], fb_uop_ram_2_debug_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_debug_inst_84 = (_io_deq_bits_uops_0_bits_debug_inst_83 | mux(head[3], fb_uop_ram_3_debug_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_debug_inst_85 = (_io_deq_bits_uops_0_bits_debug_inst_84 | mux(head[4], fb_uop_ram_4_debug_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_debug_inst_86 = (_io_deq_bits_uops_0_bits_debug_inst_85 | mux(head[5], fb_uop_ram_5_debug_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_debug_inst_87 = (_io_deq_bits_uops_0_bits_debug_inst_86 | mux(head[6], fb_uop_ram_6_debug_inst, lit(0, width: 32)))
    io_deq_bits_uops_0_bits_debug_inst <= (_io_deq_bits_uops_0_bits_debug_inst_87 | mux(head[7], fb_uop_ram_7_debug_inst, lit(0, width: 32)))
    _io_deq_bits_uops_0_bits_is_rvc_88 = (((head[0] & fb_uop_ram_0_is_rvc) | (head[1] & fb_uop_ram_1_is_rvc)) | (head[2] & fb_uop_ram_2_is_rvc))
    _io_deq_bits_uops_0_bits_is_rvc_89 = ((_io_deq_bits_uops_0_bits_is_rvc_88 | (head[3] & fb_uop_ram_3_is_rvc)) | (head[4] & fb_uop_ram_4_is_rvc))
    _io_deq_bits_uops_0_bits_is_rvc_90 = ((_io_deq_bits_uops_0_bits_is_rvc_89 | (head[5] & fb_uop_ram_5_is_rvc)) | (head[6] & fb_uop_ram_6_is_rvc))
    io_deq_bits_uops_0_bits_is_rvc <= (_io_deq_bits_uops_0_bits_is_rvc_90 | (head[7] & fb_uop_ram_7_is_rvc))
    _io_deq_bits_uops_0_bits_debug_pc_91 = (mux(head[0], fb_uop_ram_0_debug_pc, lit(0, width: 40)) | mux(head[1], fb_uop_ram_1_debug_pc, lit(0, width: 40)))
    _io_deq_bits_uops_0_bits_debug_pc_92 = ((_io_deq_bits_uops_0_bits_debug_pc_91 | mux(head[2], fb_uop_ram_2_debug_pc, lit(0, width: 40))) | mux(head[3], fb_uop_ram_3_debug_pc, lit(0, width: 40)))
    _io_deq_bits_uops_0_bits_debug_pc_93 = ((_io_deq_bits_uops_0_bits_debug_pc_92 | mux(head[4], fb_uop_ram_4_debug_pc, lit(0, width: 40))) | mux(head[5], fb_uop_ram_5_debug_pc, lit(0, width: 40)))
    io_deq_bits_uops_0_bits_debug_pc <= ((_io_deq_bits_uops_0_bits_debug_pc_93 | mux(head[6], fb_uop_ram_6_debug_pc, lit(0, width: 40))) | mux(head[7], fb_uop_ram_7_debug_pc, lit(0, width: 40)))
    _io_deq_bits_uops_0_bits_is_sfb_94 = (((head[0] & fb_uop_ram_0_is_sfb) | (head[1] & fb_uop_ram_1_is_sfb)) | (head[2] & fb_uop_ram_2_is_sfb))
    _io_deq_bits_uops_0_bits_is_sfb_95 = ((_io_deq_bits_uops_0_bits_is_sfb_94 | (head[3] & fb_uop_ram_3_is_sfb)) | (head[4] & fb_uop_ram_4_is_sfb))
    _io_deq_bits_uops_0_bits_is_sfb_96 = ((_io_deq_bits_uops_0_bits_is_sfb_95 | (head[5] & fb_uop_ram_5_is_sfb)) | (head[6] & fb_uop_ram_6_is_sfb))
    io_deq_bits_uops_0_bits_is_sfb <= (_io_deq_bits_uops_0_bits_is_sfb_96 | (head[7] & fb_uop_ram_7_is_sfb))
    _io_deq_bits_uops_0_bits_ftq_idx_97 = (mux(head[0], fb_uop_ram_0_ftq_idx, lit(0, width: 4)) | mux(head[1], fb_uop_ram_1_ftq_idx, lit(0, width: 4)))
    _io_deq_bits_uops_0_bits_ftq_idx_98 = ((_io_deq_bits_uops_0_bits_ftq_idx_97 | mux(head[2], fb_uop_ram_2_ftq_idx, lit(0, width: 4))) | mux(head[3], fb_uop_ram_3_ftq_idx, lit(0, width: 4)))
    _io_deq_bits_uops_0_bits_ftq_idx_99 = ((_io_deq_bits_uops_0_bits_ftq_idx_98 | mux(head[4], fb_uop_ram_4_ftq_idx, lit(0, width: 4))) | mux(head[5], fb_uop_ram_5_ftq_idx, lit(0, width: 4)))
    io_deq_bits_uops_0_bits_ftq_idx <= ((_io_deq_bits_uops_0_bits_ftq_idx_99 | mux(head[6], fb_uop_ram_6_ftq_idx, lit(0, width: 4))) | mux(head[7], fb_uop_ram_7_ftq_idx, lit(0, width: 4)))
    _io_deq_bits_uops_0_bits_edge_inst_100 = (((head[0] & fb_uop_ram_0_edge_inst) | (head[1] & fb_uop_ram_1_edge_inst)) | (head[2] & fb_uop_ram_2_edge_inst))
    _io_deq_bits_uops_0_bits_edge_inst_101 = ((_io_deq_bits_uops_0_bits_edge_inst_100 | (head[3] & fb_uop_ram_3_edge_inst)) | (head[4] & fb_uop_ram_4_edge_inst))
    _io_deq_bits_uops_0_bits_edge_inst_102 = ((_io_deq_bits_uops_0_bits_edge_inst_101 | (head[5] & fb_uop_ram_5_edge_inst)) | (head[6] & fb_uop_ram_6_edge_inst))
    io_deq_bits_uops_0_bits_edge_inst <= (_io_deq_bits_uops_0_bits_edge_inst_102 | (head[7] & fb_uop_ram_7_edge_inst))
    _io_deq_bits_uops_0_bits_pc_lob_103 = (mux(head[0], fb_uop_ram_0_pc_lob, lit(0, width: 6)) | mux(head[1], fb_uop_ram_1_pc_lob, lit(0, width: 6)))
    _io_deq_bits_uops_0_bits_pc_lob_104 = ((_io_deq_bits_uops_0_bits_pc_lob_103 | mux(head[2], fb_uop_ram_2_pc_lob, lit(0, width: 6))) | mux(head[3], fb_uop_ram_3_pc_lob, lit(0, width: 6)))
    _io_deq_bits_uops_0_bits_pc_lob_105 = ((_io_deq_bits_uops_0_bits_pc_lob_104 | mux(head[4], fb_uop_ram_4_pc_lob, lit(0, width: 6))) | mux(head[5], fb_uop_ram_5_pc_lob, lit(0, width: 6)))
    io_deq_bits_uops_0_bits_pc_lob <= ((_io_deq_bits_uops_0_bits_pc_lob_105 | mux(head[6], fb_uop_ram_6_pc_lob, lit(0, width: 6))) | mux(head[7], fb_uop_ram_7_pc_lob, lit(0, width: 6)))
    _io_deq_bits_uops_0_bits_taken_106 = (((head[0] & fb_uop_ram_0_taken) | (head[1] & fb_uop_ram_1_taken)) | (head[2] & fb_uop_ram_2_taken))
    _io_deq_bits_uops_0_bits_taken_107 = ((_io_deq_bits_uops_0_bits_taken_106 | (head[3] & fb_uop_ram_3_taken)) | (head[4] & fb_uop_ram_4_taken))
    _io_deq_bits_uops_0_bits_taken_108 = ((_io_deq_bits_uops_0_bits_taken_107 | (head[5] & fb_uop_ram_5_taken)) | (head[6] & fb_uop_ram_6_taken))
    io_deq_bits_uops_0_bits_taken <= (_io_deq_bits_uops_0_bits_taken_108 | (head[7] & fb_uop_ram_7_taken))
    _io_deq_bits_uops_0_bits_xcpt_pf_if_109 = (((head[0] & fb_uop_ram_0_xcpt_pf_if) | (head[1] & fb_uop_ram_1_xcpt_pf_if)) | (head[2] & fb_uop_ram_2_xcpt_pf_if))
    _io_deq_bits_uops_0_bits_xcpt_pf_if_110 = ((_io_deq_bits_uops_0_bits_xcpt_pf_if_109 | (head[3] & fb_uop_ram_3_xcpt_pf_if)) | (head[4] & fb_uop_ram_4_xcpt_pf_if))
    _io_deq_bits_uops_0_bits_xcpt_pf_if_111 = ((_io_deq_bits_uops_0_bits_xcpt_pf_if_110 | (head[5] & fb_uop_ram_5_xcpt_pf_if)) | (head[6] & fb_uop_ram_6_xcpt_pf_if))
    io_deq_bits_uops_0_bits_xcpt_pf_if <= (_io_deq_bits_uops_0_bits_xcpt_pf_if_111 | (head[7] & fb_uop_ram_7_xcpt_pf_if))
    _io_deq_bits_uops_0_bits_xcpt_ae_if_112 = (((head[0] & fb_uop_ram_0_xcpt_ae_if) | (head[1] & fb_uop_ram_1_xcpt_ae_if)) | (head[2] & fb_uop_ram_2_xcpt_ae_if))
    _io_deq_bits_uops_0_bits_xcpt_ae_if_113 = ((_io_deq_bits_uops_0_bits_xcpt_ae_if_112 | (head[3] & fb_uop_ram_3_xcpt_ae_if)) | (head[4] & fb_uop_ram_4_xcpt_ae_if))
    _io_deq_bits_uops_0_bits_xcpt_ae_if_114 = ((_io_deq_bits_uops_0_bits_xcpt_ae_if_113 | (head[5] & fb_uop_ram_5_xcpt_ae_if)) | (head[6] & fb_uop_ram_6_xcpt_ae_if))
    io_deq_bits_uops_0_bits_xcpt_ae_if <= (_io_deq_bits_uops_0_bits_xcpt_ae_if_114 | (head[7] & fb_uop_ram_7_xcpt_ae_if))
    _io_deq_bits_uops_0_bits_bp_debug_if_115 = (((head[0] & fb_uop_ram_0_bp_debug_if) | (head[1] & fb_uop_ram_1_bp_debug_if)) | (head[2] & fb_uop_ram_2_bp_debug_if))
    _io_deq_bits_uops_0_bits_bp_debug_if_116 = ((_io_deq_bits_uops_0_bits_bp_debug_if_115 | (head[3] & fb_uop_ram_3_bp_debug_if)) | (head[4] & fb_uop_ram_4_bp_debug_if))
    _io_deq_bits_uops_0_bits_bp_debug_if_117 = ((_io_deq_bits_uops_0_bits_bp_debug_if_116 | (head[5] & fb_uop_ram_5_bp_debug_if)) | (head[6] & fb_uop_ram_6_bp_debug_if))
    io_deq_bits_uops_0_bits_bp_debug_if <= (_io_deq_bits_uops_0_bits_bp_debug_if_117 | (head[7] & fb_uop_ram_7_bp_debug_if))
    _io_deq_bits_uops_0_bits_bp_xcpt_if_118 = (((head[0] & fb_uop_ram_0_bp_xcpt_if) | (head[1] & fb_uop_ram_1_bp_xcpt_if)) | (head[2] & fb_uop_ram_2_bp_xcpt_if))
    _io_deq_bits_uops_0_bits_bp_xcpt_if_119 = ((_io_deq_bits_uops_0_bits_bp_xcpt_if_118 | (head[3] & fb_uop_ram_3_bp_xcpt_if)) | (head[4] & fb_uop_ram_4_bp_xcpt_if))
    _io_deq_bits_uops_0_bits_bp_xcpt_if_120 = ((_io_deq_bits_uops_0_bits_bp_xcpt_if_119 | (head[5] & fb_uop_ram_5_bp_xcpt_if)) | (head[6] & fb_uop_ram_6_bp_xcpt_if))
    io_deq_bits_uops_0_bits_bp_xcpt_if <= (_io_deq_bits_uops_0_bits_bp_xcpt_if_120 | (head[7] & fb_uop_ram_7_bp_xcpt_if))
    _io_deq_bits_uops_0_bits_debug_fsrc_121 = (mux(head[0], fb_uop_ram_0_debug_fsrc, lit(0, width: 2)) | mux(head[1], fb_uop_ram_1_debug_fsrc, lit(0, width: 2)))
    _io_deq_bits_uops_0_bits_debug_fsrc_122 = (_io_deq_bits_uops_0_bits_debug_fsrc_121 | mux(head[2], fb_uop_ram_2_debug_fsrc, lit(0, width: 2)))
    _io_deq_bits_uops_0_bits_debug_fsrc_123 = (_io_deq_bits_uops_0_bits_debug_fsrc_122 | mux(head[3], fb_uop_ram_3_debug_fsrc, lit(0, width: 2)))
    _io_deq_bits_uops_0_bits_debug_fsrc_124 = (_io_deq_bits_uops_0_bits_debug_fsrc_123 | mux(head[4], fb_uop_ram_4_debug_fsrc, lit(0, width: 2)))
    _io_deq_bits_uops_0_bits_debug_fsrc_125 = (_io_deq_bits_uops_0_bits_debug_fsrc_124 | mux(head[5], fb_uop_ram_5_debug_fsrc, lit(0, width: 2)))
    _io_deq_bits_uops_0_bits_debug_fsrc_126 = (_io_deq_bits_uops_0_bits_debug_fsrc_125 | mux(head[6], fb_uop_ram_6_debug_fsrc, lit(0, width: 2)))
    io_deq_bits_uops_0_bits_debug_fsrc <= (_io_deq_bits_uops_0_bits_debug_fsrc_126 | mux(head[7], fb_uop_ram_7_debug_fsrc, lit(0, width: 2)))
  end
end
