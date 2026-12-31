# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomFrontend.sv:64 (fixed configuration)
class BoomFrontend < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomFrontend"
  end

  input :clock
  input :reset
  input :auto_icache_master_out_a_ready
  output :auto_icache_master_out_a_valid
  output :auto_icache_master_out_a_bits_address, width: 32
  input :auto_icache_master_out_d_valid
  input :auto_icache_master_out_d_bits_opcode, width: 3
  input :auto_icache_master_out_d_bits_size, width: 4
  input :auto_icache_master_out_d_bits_data, width: 64
  input :io_cpu_fetchpacket_ready
  output :io_cpu_fetchpacket_valid
  output :io_cpu_fetchpacket_bits_uops_0_valid
  output :io_cpu_fetchpacket_bits_uops_0_bits_inst, width: 32
  output :io_cpu_fetchpacket_bits_uops_0_bits_debug_inst, width: 32
  output :io_cpu_fetchpacket_bits_uops_0_bits_is_rvc
  output :io_cpu_fetchpacket_bits_uops_0_bits_debug_pc, width: 40
  output :io_cpu_fetchpacket_bits_uops_0_bits_is_sfb
  output :io_cpu_fetchpacket_bits_uops_0_bits_ftq_idx, width: 4
  output :io_cpu_fetchpacket_bits_uops_0_bits_edge_inst
  output :io_cpu_fetchpacket_bits_uops_0_bits_pc_lob, width: 6
  output :io_cpu_fetchpacket_bits_uops_0_bits_taken
  output :io_cpu_fetchpacket_bits_uops_0_bits_xcpt_pf_if
  output :io_cpu_fetchpacket_bits_uops_0_bits_xcpt_ae_if
  output :io_cpu_fetchpacket_bits_uops_0_bits_bp_debug_if
  output :io_cpu_fetchpacket_bits_uops_0_bits_bp_xcpt_if
  output :io_cpu_fetchpacket_bits_uops_0_bits_debug_fsrc, width: 2
  input :io_cpu_get_pc_0_ftq_idx, width: 4
  output :io_cpu_get_pc_0_entry_cfi_idx_valid
  output :io_cpu_get_pc_0_entry_cfi_idx_bits, width: 2
  output :io_cpu_get_pc_0_entry_ras_idx, width: 5
  output :io_cpu_get_pc_0_entry_start_bank
  output :io_cpu_get_pc_0_pc, width: 40
  output :io_cpu_get_pc_0_com_pc, width: 40
  output :io_cpu_get_pc_0_next_val
  output :io_cpu_get_pc_0_next_pc, width: 40
  input :io_cpu_get_pc_1_ftq_idx, width: 4
  output :io_cpu_get_pc_1_entry_cfi_idx_bits, width: 2
  output :io_cpu_get_pc_1_entry_br_mask, width: 4
  output :io_cpu_get_pc_1_entry_cfi_is_call
  output :io_cpu_get_pc_1_entry_cfi_is_ret
  output :io_cpu_get_pc_1_entry_start_bank
  output :io_cpu_get_pc_1_ghist_old_history, width: 64
  output :io_cpu_get_pc_1_ghist_current_saw_branch_not_taken
  output :io_cpu_get_pc_1_ghist_new_saw_branch_not_taken
  output :io_cpu_get_pc_1_ghist_new_saw_branch_taken
  output :io_cpu_get_pc_1_ghist_ras_idx, width: 5
  output :io_cpu_get_pc_1_pc, width: 40
  input :io_cpu_sfence_valid
  input :io_cpu_sfence_bits_rs1
  input :io_cpu_sfence_bits_rs2
  input :io_cpu_sfence_bits_addr, width: 39
  input :io_cpu_brupdate_b2_uop_ftq_idx, width: 4
  input :io_cpu_brupdate_b2_uop_pc_lob, width: 6
  input :io_cpu_brupdate_b2_mispredict
  input :io_cpu_brupdate_b2_taken
  input :io_cpu_redirect_flush
  input :io_cpu_redirect_val
  input :io_cpu_redirect_pc, width: 40
  input :io_cpu_redirect_ftq_idx, width: 4
  input :io_cpu_redirect_ghist_old_history, width: 64
  input :io_cpu_redirect_ghist_current_saw_branch_not_taken
  input :io_cpu_redirect_ghist_new_saw_branch_not_taken
  input :io_cpu_redirect_ghist_new_saw_branch_taken
  input :io_cpu_redirect_ghist_ras_idx, width: 5
  input :io_cpu_commit_valid
  input :io_cpu_commit_bits, width: 16
  input :io_cpu_flush_icache
  output :io_cpu_perf_acquire
  output :io_cpu_perf_tlbMiss
  input :io_ptw_req_ready
  output :io_ptw_req_valid
  output :io_ptw_req_bits_bits_addr, width: 27
  output :io_ptw_req_bits_bits_need_gpa
  input :io_ptw_resp_valid
  input :io_ptw_resp_bits_ae_ptw
  input :io_ptw_resp_bits_ae_final
  input :io_ptw_resp_bits_pf
  input :io_ptw_resp_bits_gf
  input :io_ptw_resp_bits_hr
  input :io_ptw_resp_bits_hw
  input :io_ptw_resp_bits_hx
  input :io_ptw_resp_bits_pte_ppn, width: 44
  input :io_ptw_resp_bits_pte_d
  input :io_ptw_resp_bits_pte_a
  input :io_ptw_resp_bits_pte_g
  input :io_ptw_resp_bits_pte_u
  input :io_ptw_resp_bits_pte_x
  input :io_ptw_resp_bits_pte_w
  input :io_ptw_resp_bits_pte_r
  input :io_ptw_resp_bits_pte_v
  input :io_ptw_resp_bits_level, width: 2
  input :io_ptw_resp_bits_homogeneous
  input :io_ptw_ptbr_mode, width: 4
  input :io_ptw_status_debug
  input :io_ptw_status_prv, width: 2
  input :io_ptw_pmp_0_cfg_l
  input :io_ptw_pmp_0_cfg_a, width: 2
  input :io_ptw_pmp_0_cfg_x
  input :io_ptw_pmp_0_cfg_w
  input :io_ptw_pmp_0_cfg_r
  input :io_ptw_pmp_0_addr, width: 30
  input :io_ptw_pmp_0_mask, width: 32
  input :io_ptw_pmp_1_cfg_l
  input :io_ptw_pmp_1_cfg_a, width: 2
  input :io_ptw_pmp_1_cfg_x
  input :io_ptw_pmp_1_cfg_w
  input :io_ptw_pmp_1_cfg_r
  input :io_ptw_pmp_1_addr, width: 30
  input :io_ptw_pmp_1_mask, width: 32
  input :io_ptw_pmp_2_cfg_l
  input :io_ptw_pmp_2_cfg_a, width: 2
  input :io_ptw_pmp_2_cfg_x
  input :io_ptw_pmp_2_cfg_w
  input :io_ptw_pmp_2_cfg_r
  input :io_ptw_pmp_2_addr, width: 30
  input :io_ptw_pmp_2_mask, width: 32
  input :io_ptw_pmp_3_cfg_l
  input :io_ptw_pmp_3_cfg_a, width: 2
  input :io_ptw_pmp_3_cfg_x
  input :io_ptw_pmp_3_cfg_w
  input :io_ptw_pmp_3_cfg_r
  input :io_ptw_pmp_3_addr, width: 30
  input :io_ptw_pmp_3_mask, width: 32
  input :io_ptw_pmp_4_cfg_l
  input :io_ptw_pmp_4_cfg_a, width: 2
  input :io_ptw_pmp_4_cfg_x
  input :io_ptw_pmp_4_cfg_w
  input :io_ptw_pmp_4_cfg_r
  input :io_ptw_pmp_4_addr, width: 30
  input :io_ptw_pmp_4_mask, width: 32
  input :io_ptw_pmp_5_cfg_l
  input :io_ptw_pmp_5_cfg_a, width: 2
  input :io_ptw_pmp_5_cfg_x
  input :io_ptw_pmp_5_cfg_w
  input :io_ptw_pmp_5_cfg_r
  input :io_ptw_pmp_5_addr, width: 30
  input :io_ptw_pmp_5_mask, width: 32
  input :io_ptw_pmp_6_cfg_l
  input :io_ptw_pmp_6_cfg_a, width: 2
  input :io_ptw_pmp_6_cfg_x
  input :io_ptw_pmp_6_cfg_w
  input :io_ptw_pmp_6_cfg_r
  input :io_ptw_pmp_6_addr, width: 30
  input :io_ptw_pmp_6_mask, width: 32
  input :io_ptw_pmp_7_cfg_l
  input :io_ptw_pmp_7_cfg_a, width: 2
  input :io_ptw_pmp_7_cfg_x
  input :io_ptw_pmp_7_cfg_w
  input :io_ptw_pmp_7_cfg_r
  input :io_ptw_pmp_7_addr, width: 30
  input :io_ptw_pmp_7_mask, width: 32

  wire :s0_vpc, width: 40
  wire :f1_clear
  wire :f2_clear
  wire :f4_clear
  wire :f4_io_enq_valid
  wire :f3_io_enq_bits_ghist_ras_idx, width: 5
  wire :f4_io_enq_bits_cfi_idx_bits, width: 2
  wire :f3_br_mask_3
  wire :f3_mask_3
  wire :inst_2, width: 32
  wire :f3_br_mask_2
  wire :f3_mask_2
  wire :inst_1, width: 32
  wire :f3_br_mask_1
  wire :f3_mask_1
  wire :inst, width: 32
  wire :f3_br_mask_0
  wire :f3_mask_0
  wire :_bpd_update_arbiter_io_in_1_ready
  wire :_bpd_update_arbiter_io_out_valid
  wire :_bpd_update_arbiter_io_out_bits_is_mispredict_update
  wire :_bpd_update_arbiter_io_out_bits_is_repair_update
  wire :_bpd_update_arbiter_io_out_bits_btb_mispredicts, width: 4
  wire :_bpd_update_arbiter_io_out_bits_pc, width: 40
  wire :_bpd_update_arbiter_io_out_bits_br_mask, width: 4
  wire :_bpd_update_arbiter_io_out_bits_cfi_idx_valid
  wire :_bpd_update_arbiter_io_out_bits_cfi_idx_bits, width: 2
  wire :_bpd_update_arbiter_io_out_bits_cfi_taken
  wire :_bpd_update_arbiter_io_out_bits_cfi_mispredicted
  wire :_bpd_update_arbiter_io_out_bits_cfi_is_br
  wire :_bpd_update_arbiter_io_out_bits_cfi_is_jal
  wire :_bpd_update_arbiter_io_out_bits_ghist_old_history, width: 64
  wire :_bpd_update_arbiter_io_out_bits_target, width: 40
  wire :_bpd_update_arbiter_io_out_bits_meta_0, width: 120
  wire :_ftq_io_enq_ready
  wire :_ftq_io_enq_idx, width: 4
  wire :_ftq_io_bpdupdate_valid
  wire :_ftq_io_bpdupdate_bits_is_mispredict_update
  wire :_ftq_io_bpdupdate_bits_is_repair_update
  wire :_ftq_io_bpdupdate_bits_pc, width: 40
  wire :_ftq_io_bpdupdate_bits_br_mask, width: 4
  wire :_ftq_io_bpdupdate_bits_cfi_idx_valid
  wire :_ftq_io_bpdupdate_bits_cfi_idx_bits, width: 2
  wire :_ftq_io_bpdupdate_bits_cfi_taken
  wire :_ftq_io_bpdupdate_bits_cfi_mispredicted
  wire :_ftq_io_bpdupdate_bits_cfi_is_br
  wire :_ftq_io_bpdupdate_bits_cfi_is_jal
  wire :_ftq_io_bpdupdate_bits_ghist_old_history, width: 64
  wire :_ftq_io_bpdupdate_bits_target, width: 40
  wire :_ftq_io_bpdupdate_bits_meta_0, width: 120
  wire :_ftq_io_ras_update
  wire :_ftq_io_ras_update_idx, width: 5
  wire :_ftq_io_ras_update_pc, width: 40
  wire :_fb_io_enq_ready
  wire :_f4_io_enq_ready
  wire :_f4_io_deq_valid
  wire :_f4_io_deq_bits_pc, width: 40
  wire :_f4_io_deq_bits_edge_inst_0
  wire :_f4_io_deq_bits_insts_0, width: 32
  wire :_f4_io_deq_bits_insts_1, width: 32
  wire :_f4_io_deq_bits_insts_2, width: 32
  wire :_f4_io_deq_bits_insts_3, width: 32
  wire :_f4_io_deq_bits_exp_insts_0, width: 32
  wire :_f4_io_deq_bits_exp_insts_1, width: 32
  wire :_f4_io_deq_bits_exp_insts_2, width: 32
  wire :_f4_io_deq_bits_exp_insts_3, width: 32
  wire :_f4_io_deq_bits_sfbs_0
  wire :_f4_io_deq_bits_sfbs_1
  wire :_f4_io_deq_bits_sfbs_2
  wire :_f4_io_deq_bits_sfbs_3
  wire :_f4_io_deq_bits_shadowed_mask_0
  wire :_f4_io_deq_bits_shadowed_mask_1
  wire :_f4_io_deq_bits_shadowed_mask_2
  wire :_f4_io_deq_bits_shadowed_mask_3
  wire :_f4_io_deq_bits_cfi_idx_valid
  wire :_f4_io_deq_bits_cfi_idx_bits, width: 2
  wire :_f4_io_deq_bits_cfi_type, width: 3
  wire :_f4_io_deq_bits_cfi_is_call
  wire :_f4_io_deq_bits_cfi_is_ret
  wire :_f4_io_deq_bits_ras_top, width: 40
  wire :_f4_io_deq_bits_mask, width: 4
  wire :_f4_io_deq_bits_br_mask, width: 4
  wire :_f4_io_deq_bits_ghist_old_history, width: 64
  wire :_f4_io_deq_bits_ghist_current_saw_branch_not_taken
  wire :_f4_io_deq_bits_ghist_new_saw_branch_not_taken
  wire :_f4_io_deq_bits_ghist_new_saw_branch_taken
  wire :_f4_io_deq_bits_ghist_ras_idx, width: 5
  wire :_f4_io_deq_bits_xcpt_pf_if
  wire :_f4_io_deq_bits_xcpt_ae_if
  wire :_f4_io_deq_bits_bp_debug_if_oh_0
  wire :_f4_io_deq_bits_bp_debug_if_oh_1
  wire :_f4_io_deq_bits_bp_debug_if_oh_2
  wire :_f4_io_deq_bits_bp_debug_if_oh_3
  wire :_f4_io_deq_bits_bp_xcpt_if_oh_0
  wire :_f4_io_deq_bits_bp_xcpt_if_oh_1
  wire :_f4_io_deq_bits_bp_xcpt_if_oh_2
  wire :_f4_io_deq_bits_bp_xcpt_if_oh_3
  wire :_f4_io_deq_bits_bpd_meta_0, width: 120
  wire :_f4_io_deq_bits_fsrc, width: 2
  wire :_f4_btb_corrections_io_deq_valid
  wire :_f4_btb_corrections_io_deq_bits_is_mispredict_update
  wire :_f4_btb_corrections_io_deq_bits_is_repair_update
  wire :_f4_btb_corrections_io_deq_bits_btb_mispredicts, width: 4
  wire :_f4_btb_corrections_io_deq_bits_pc, width: 40
  wire :_f4_btb_corrections_io_deq_bits_br_mask, width: 4
  wire :_f4_btb_corrections_io_deq_bits_cfi_idx_valid
  wire :_f4_btb_corrections_io_deq_bits_cfi_idx_bits, width: 2
  wire :_f4_btb_corrections_io_deq_bits_cfi_taken
  wire :_f4_btb_corrections_io_deq_bits_cfi_mispredicted
  wire :_f4_btb_corrections_io_deq_bits_cfi_is_br
  wire :_f4_btb_corrections_io_deq_bits_cfi_is_jal
  wire :_f4_btb_corrections_io_deq_bits_ghist_old_history, width: 64
  wire :_f4_btb_corrections_io_deq_bits_target, width: 40
  wire :_f4_btb_corrections_io_deq_bits_meta_0, width: 120
  wire :_bpd_decoder_2_io_out_is_ret
  wire :_bpd_decoder_2_io_out_is_call
  wire :_bpd_decoder_2_io_out_target, width: 40
  wire :_bpd_decoder_2_io_out_cfi_type, width: 3
  wire :_bpd_decoder_2_io_out_sfb_offset_valid
  wire :_bpd_decoder_2_io_out_sfb_offset_bits, width: 6
  wire :_bpd_decoder_2_io_out_shadowable
  wire :_exp_inst_rvc_exp_2_io_out_bits, width: 32
  wire :_exp_inst_rvc_exp_2_io_rvc
  wire :_bpd_decoder_1_io_out_is_ret
  wire :_bpd_decoder_1_io_out_is_call
  wire :_bpd_decoder_1_io_out_target, width: 40
  wire :_bpd_decoder_1_io_out_cfi_type, width: 3
  wire :_bpd_decoder_1_io_out_sfb_offset_valid
  wire :_bpd_decoder_1_io_out_sfb_offset_bits, width: 6
  wire :_bpd_decoder_1_io_out_shadowable
  wire :_exp_inst_rvc_exp_1_io_out_bits, width: 32
  wire :_exp_inst_rvc_exp_1_io_rvc
  wire :_bpd_decoder_io_out_is_ret
  wire :_bpd_decoder_io_out_is_call
  wire :_bpd_decoder_io_out_target, width: 40
  wire :_bpd_decoder_io_out_cfi_type, width: 3
  wire :_bpd_decoder_io_out_sfb_offset_valid
  wire :_bpd_decoder_io_out_sfb_offset_bits, width: 6
  wire :_bpd_decoder_io_out_shadowable
  wire :_exp_inst_rvc_exp_io_out_bits, width: 32
  wire :_exp_inst_rvc_exp_io_rvc
  wire :_bpd_decoder1_io_out_is_ret
  wire :_bpd_decoder1_io_out_is_call
  wire :_bpd_decoder1_io_out_target, width: 40
  wire :_bpd_decoder1_io_out_cfi_type, width: 3
  wire :_bpd_decoder1_io_out_sfb_offset_valid
  wire :_bpd_decoder1_io_out_sfb_offset_bits, width: 6
  wire :_bpd_decoder1_io_out_shadowable
  wire :_bpd_decoder0_io_out_is_ret
  wire :_bpd_decoder0_io_out_is_call
  wire :_bpd_decoder0_io_out_target, width: 40
  wire :_bpd_decoder0_io_out_cfi_type, width: 3
  wire :_bpd_decoder0_io_out_sfb_offset_valid
  wire :_bpd_decoder0_io_out_sfb_offset_bits, width: 6
  wire :_bpd_decoder0_io_out_shadowable
  wire :_exp_inst1_rvc_exp_io_out_bits, width: 32
  wire :_exp_inst1_rvc_exp_io_rvc
  wire :_exp_inst0_rvc_exp_io_out_bits, width: 32
  wire :_exp_inst0_rvc_exp_io_rvc
  wire :_f3_bpd_resp_io_enq_ready
  wire :_f3_bpd_resp_io_deq_bits_pc, width: 40
  wire :_f3_bpd_resp_io_deq_bits_preds_0_taken
  wire :_f3_bpd_resp_io_deq_bits_preds_0_predicted_pc_valid
  wire :_f3_bpd_resp_io_deq_bits_preds_0_predicted_pc_bits, width: 40
  wire :_f3_bpd_resp_io_deq_bits_preds_1_taken
  wire :_f3_bpd_resp_io_deq_bits_preds_1_predicted_pc_valid
  wire :_f3_bpd_resp_io_deq_bits_preds_1_predicted_pc_bits, width: 40
  wire :_f3_bpd_resp_io_deq_bits_preds_2_taken
  wire :_f3_bpd_resp_io_deq_bits_preds_2_predicted_pc_valid
  wire :_f3_bpd_resp_io_deq_bits_preds_2_predicted_pc_bits, width: 40
  wire :_f3_bpd_resp_io_deq_bits_preds_3_taken
  wire :_f3_bpd_resp_io_deq_bits_preds_3_predicted_pc_valid
  wire :_f3_bpd_resp_io_deq_bits_preds_3_predicted_pc_bits, width: 40
  wire :_f3_bpd_resp_io_deq_bits_meta_0, width: 120
  wire :_f3_bpd_resp_io_deq_bits_lhist_0
  wire :_f3_io_enq_ready
  wire :_f3_io_deq_valid
  wire :_f3_io_deq_bits_pc, width: 40
  wire :_f3_io_deq_bits_data, width: 64
  wire :_f3_io_deq_bits_mask, width: 4
  wire :_f3_io_deq_bits_xcpt_pf_inst
  wire :_f3_io_deq_bits_xcpt_ae_inst
  wire :_f3_io_deq_bits_ghist_old_history, width: 64
  wire :_f3_io_deq_bits_ghist_current_saw_branch_not_taken
  wire :_f3_io_deq_bits_ghist_new_saw_branch_not_taken
  wire :_f3_io_deq_bits_ghist_new_saw_branch_taken
  wire :_f3_io_deq_bits_ghist_ras_idx, width: 5
  wire :_f3_io_deq_bits_fsrc, width: 2
  wire :_f3_io_deq_bits_tsrc, width: 2
  wire :_tlb_io_resp_miss
  wire :_tlb_io_resp_paddr, width: 32
  wire :_tlb_io_resp_pf_inst
  wire :_tlb_io_resp_ae_inst
  wire :_tlb_io_ptw_req_valid
  wire :_ras_io_read_addr, width: 40
  wire :_bpd_io_resp_f1_preds_0_taken
  wire :_bpd_io_resp_f1_preds_0_is_br
  wire :_bpd_io_resp_f1_preds_0_is_jal
  wire :_bpd_io_resp_f1_preds_0_predicted_pc_valid
  wire :_bpd_io_resp_f1_preds_0_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f1_preds_1_taken
  wire :_bpd_io_resp_f1_preds_1_is_br
  wire :_bpd_io_resp_f1_preds_1_is_jal
  wire :_bpd_io_resp_f1_preds_1_predicted_pc_valid
  wire :_bpd_io_resp_f1_preds_1_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f1_preds_2_taken
  wire :_bpd_io_resp_f1_preds_2_is_br
  wire :_bpd_io_resp_f1_preds_2_is_jal
  wire :_bpd_io_resp_f1_preds_2_predicted_pc_valid
  wire :_bpd_io_resp_f1_preds_2_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f1_preds_3_taken
  wire :_bpd_io_resp_f1_preds_3_is_br
  wire :_bpd_io_resp_f1_preds_3_is_jal
  wire :_bpd_io_resp_f1_preds_3_predicted_pc_valid
  wire :_bpd_io_resp_f1_preds_3_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f2_preds_0_taken
  wire :_bpd_io_resp_f2_preds_0_is_br
  wire :_bpd_io_resp_f2_preds_0_is_jal
  wire :_bpd_io_resp_f2_preds_0_predicted_pc_valid
  wire :_bpd_io_resp_f2_preds_0_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f2_preds_1_taken
  wire :_bpd_io_resp_f2_preds_1_is_br
  wire :_bpd_io_resp_f2_preds_1_is_jal
  wire :_bpd_io_resp_f2_preds_1_predicted_pc_valid
  wire :_bpd_io_resp_f2_preds_1_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f2_preds_2_taken
  wire :_bpd_io_resp_f2_preds_2_is_br
  wire :_bpd_io_resp_f2_preds_2_is_jal
  wire :_bpd_io_resp_f2_preds_2_predicted_pc_valid
  wire :_bpd_io_resp_f2_preds_2_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f2_preds_3_taken
  wire :_bpd_io_resp_f2_preds_3_is_br
  wire :_bpd_io_resp_f2_preds_3_is_jal
  wire :_bpd_io_resp_f2_preds_3_predicted_pc_valid
  wire :_bpd_io_resp_f2_preds_3_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f3_pc, width: 40
  wire :_bpd_io_resp_f3_preds_0_taken
  wire :_bpd_io_resp_f3_preds_0_is_br
  wire :_bpd_io_resp_f3_preds_0_is_jal
  wire :_bpd_io_resp_f3_preds_0_predicted_pc_valid
  wire :_bpd_io_resp_f3_preds_0_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f3_preds_1_taken
  wire :_bpd_io_resp_f3_preds_1_is_br
  wire :_bpd_io_resp_f3_preds_1_is_jal
  wire :_bpd_io_resp_f3_preds_1_predicted_pc_valid
  wire :_bpd_io_resp_f3_preds_1_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f3_preds_2_taken
  wire :_bpd_io_resp_f3_preds_2_is_br
  wire :_bpd_io_resp_f3_preds_2_is_jal
  wire :_bpd_io_resp_f3_preds_2_predicted_pc_valid
  wire :_bpd_io_resp_f3_preds_2_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f3_preds_3_taken
  wire :_bpd_io_resp_f3_preds_3_is_br
  wire :_bpd_io_resp_f3_preds_3_is_jal
  wire :_bpd_io_resp_f3_preds_3_predicted_pc_valid
  wire :_bpd_io_resp_f3_preds_3_predicted_pc_bits, width: 40
  wire :_bpd_io_resp_f3_meta_0, width: 120
  wire :_icache_io_resp_valid
  wire :_icache_io_resp_bits_data, width: 64
  wire :REG
  wire :_GEN
  wire :s1_vpc, width: 40
  wire :s1_valid
  wire :s1_ghist_old_history, width: 64
  wire :s1_ghist_current_saw_branch_not_taken
  wire :s1_ghist_new_saw_branch_not_taken
  wire :s1_ghist_new_saw_branch_taken
  wire :s1_ghist_ras_idx, width: 5
  wire :s1_is_replay
  wire :s1_is_sfence
  wire :s1_tsrc, width: 2
  wire :tlb_io_sfence_REG_valid
  wire :tlb_io_sfence_REG_bits_rs1
  wire :tlb_io_sfence_REG_bits_rs2
  wire :tlb_io_sfence_REG_bits_addr, width: 39
  wire :s1_tlb_miss
  wire :s1_tlb_resp_REG_pf_inst
  wire :s1_tlb_resp_REG_gf_inst
  wire :s1_tlb_resp_REG_ae_inst
  wire :s1_tlb_resp_pf_inst
  wire :s1_tlb_resp_ae_inst
  wire :s1_ppc_REG, width: 32
  wire :s1_ppc, width: 32
  wire :f1_mask, width: 7
  wire :f1_redirects_0
  wire :f1_redirects_1
  wire :f1_redirects_2
  wire :f1_redirect_idx, width: 2
  wire :f1_do_redirect
  wire :_GEN_0, width: 160
  wire :_GEN_1, width: 4
  wire :_GEN_2, width: 4
  wire :f1_predicted_ghist_cfi_idx_oh, width: 4
  wire :_GEN_3, width: 3
  wire :_GEN_4, width: 2
  wire :_f1_predicted_ghist_new_history_old_history_T
  wire :_f1_predicted_ghist_new_history_old_history_T_6, width: 64
  wire :_GEN_5
  wire :s2_valid
  wire :s2_vpc, width: 40
  wire :s2_ghist_old_history, width: 64
  wire :s2_ghist_current_saw_branch_not_taken
  wire :s2_ghist_new_saw_branch_not_taken
  wire :s2_ghist_new_saw_branch_taken
  wire :s2_ghist_ras_idx, width: 5
  wire :s2_ppc, width: 32
  wire :s2_tsrc, width: 2
  wire :s2_tlb_resp_pf_inst
  wire :s2_tlb_resp_gf_inst
  wire :s2_tlb_resp_ae_inst
  wire :s2_tlb_miss
  wire :s2_is_replay_REG
  wire :s2_is_replay
  wire :_f3_io_enq_valid_T_2
  wire :s2_xcpt
  wire :_GEN_6, width: 7
  wire :f2_mask, width: 7
  wire :f2_redirects_0
  wire :f2_redirects_1
  wire :f2_redirects_2
  wire :f2_redirect_idx, width: 2
  wire :f2_do_redirect
  wire :_GEN_7, width: 160
  wire :f2_predicted_target, width: 40
  wire :_GEN_8, width: 4
  wire :_GEN_9, width: 4
  wire :f2_predicted_ghist_cfi_idx_oh, width: 4
  wire :_GEN_10, width: 3
  wire :_GEN_11, width: 2
  wire :_f2_predicted_ghist_new_history_old_history_T
  wire :_f2_predicted_ghist_new_history_old_history_T_6, width: 64
  wire :_f2_correct_f1_ghist_T_4
  wire :_s0_is_replay_T
  wire :_GEN_12
  wire :_GEN_13
  wire :_GEN_14
  wire :_GEN_15
  wire :_GEN_16
  wire :_GEN_17
  wire :f3_io_enq_valid
  wire :_f3_io_enq_bits_mask_T, width: 7
  wire :ras_read_idx, width: 5
  wire :_GEN_18
  wire :f3_bpd_resp_io_enq_valid_REG
  wire :f3_bpd_resp_io_enq_valid
  wire :f4_io_enq_bits_br_mask, width: 4
  wire :f3_prev_half, width: 16
  wire :f3_prev_is_half
  wire :inst0, width: 32
  wire :exp_inst0, width: 32
  wire :exp_inst1, width: 32
  wire :_GEN_19, width: 40
  wire :bank_insts_0, width: 32
  wire :brsigs_cfi_type, width: 3
  wire :brsigs_target, width: 40
  wire :_f3_redirects_0_T_1
  wire :_f3_redirects_0_T
  wire :f3_btb_mispredicts_0
  wire :_offset_from_aligned_pc_T_4, width: 7
  wire :_upper_mask_T_1, width: 16
  wire :_GEN_20
  wire :_GEN_21, width: 6
  wire :_GEN_22, width: 4
  wire :_GEN_23, width: 2
  wire :_s0_valid_T_11
  wire :_f3_br_mask_0_T
  wire :f3_redirects_0
  wire :exp_inst, width: 32
  wire :valid_1
  wire :_f3_redirects_1_T_1
  wire :_f3_redirects_1_T
  wire :f3_btb_mispredicts_1
  wire :_offset_from_aligned_pc_T_5, width: 7
  wire :_upper_mask_T_5, width: 16
  wire :_GEN_24
  wire :_GEN_25, width: 6
  wire :_GEN_26, width: 4
  wire :_GEN_27, width: 2
  wire :_f3_br_mask_1_T
  wire :f3_redirects_1
  wire :_GEN_28
  wire :exp_inst_1, width: 32
  wire :_valid_T_9
  wire :bank_mask_2
  wire :_f3_redirects_2_T_1
  wire :_f3_redirects_2_T
  wire :f3_btb_mispredicts_2
  wire :_offset_from_aligned_pc_T_10, width: 7
  wire :_upper_mask_T_9, width: 16
  wire :_GEN_29
  wire :_GEN_30, width: 6
  wire :_GEN_31, width: 4
  wire :_GEN_32, width: 2
  wire :_f3_br_mask_2_T
  wire :f3_redirects_2
  wire :exp_inst_2, width: 32
  wire :_valid_T_18
  wire :_f3_redirects_3_T_1
  wire :_f3_redirects_3_T
  wire :f3_btb_mispredicts_3
  wire :_offset_from_aligned_pc_T_15, width: 7
  wire :_upper_mask_T_13, width: 16
  wire :_GEN_33
  wire :_GEN_34, width: 6
  wire :_GEN_35, width: 4
  wire :_GEN_36, width: 2
  wire :_f3_br_mask_3_T
  wire :f3_redirects_3
  wire :f4_io_enq_bits_end_half_valid
  wire :_GEN_37, width: 12
  wire :_GEN_38, width: 4
  wire :f4_io_enq_bits_cfi_is_call
  wire :_GEN_39, width: 4
  wire :f4_io_enq_bits_cfi_is_ret
  wire :_GEN_40, width: 4
  wire :f4_io_enq_bits_cfi_npc_plus4
  wire :_f4_btb_corrections_io_enq_valid_T
  wire :_f3_predicted_target_T
  wire :f4_io_enq_bits_cfi_idx_valid
  wire :_f3_predicted_target_T_5, width: 2
  wire :_GEN_41, width: 160
  wire :f3_predicted_target, width: 40
  wire :_GEN_42, width: 4
  wire :_f3_predicted_ghist_T, width: 4
  wire :f3_predicted_ghist_cfi_idx_oh, width: 4
  wire :_GEN_43, width: 3
  wire :_GEN_44, width: 2
  wire :_f3_predicted_ghist_new_history_old_history_T
  wire :_f3_predicted_ghist_new_history_old_history_T_6, width: 64
  wire :_f3_predicted_ghist_new_history_ras_idx_T
  wire :_ras_io_write_idx_T, width: 5
  wire :f3_predicted_ghist_ras_idx, width: 5
  wire :_f3_correct_f1_ghist_T_4
  wire :_f3_correct_f2_ghist_T_4
  wire :_GEN_45
  wire :_GEN_46
  wire :_GEN_47
  wire :_GEN_48
  wire :_GEN_49
  wire :_GEN_50
  wire :_GEN_51
  wire :_GEN_52
  wire :f4_delay
  wire :_GEN_53
  wire :_GEN_54
  wire :s0_valid
  wire :_GEN_55
  wire :_GEN_56
  wire :_GEN_57
  wire :icache_io_req_bits_addr, width: 39
  wire :icache_io_s1_kill
  wire :bpd_io_f0_req_bits_ghist_old_history, width: 64
  wire :bpd_io_f3_fire
  wire :ras_io_read_idx, width: 5
  wire :ras_io_write_valid
  wire :ras_io_write_idx, width: 5
  wire :ras_io_write_addr, width: 40
  wire :tlb_io_req_valid
  wire :f3_io_enq_bits_data, width: 64
  wire :f3_io_enq_bits_mask, width: 4
  wire :f3_io_enq_bits_ghist_old_history, width: 64
  wire :f3_io_enq_bits_ghist_current_saw_branch_not_taken
  wire :f3_io_enq_bits_ghist_new_saw_branch_not_taken
  wire :f3_io_enq_bits_ghist_new_saw_branch_taken
  wire :f3_io_enq_bits_fsrc, width: 2
  wire :exp_inst1_rvc_exp_io_in, width: 32
  wire :bpd_decoder0_io_pc, width: 40
  wire :bpd_decoder1_io_pc, width: 40
  wire :bpd_decoder_io_pc, width: 40
  wire :bpd_decoder_1_io_pc, width: 40
  wire :bpd_decoder_2_io_pc, width: 40
  wire :f4_btb_corrections_io_enq_valid
  wire :f4_btb_corrections_io_enq_bits_btb_mispredicts, width: 4
  wire :f4_io_enq_bits_exp_insts_0, width: 32
  wire :f4_io_enq_bits_sfbs_0
  wire :f4_io_enq_bits_sfbs_1
  wire :f4_io_enq_bits_sfbs_2
  wire :f4_io_enq_bits_sfbs_3
  wire :f4_io_enq_bits_sfb_masks_0, width: 8
  wire :f4_io_enq_bits_sfb_masks_1, width: 8
  wire :f4_io_enq_bits_sfb_masks_2, width: 8
  wire :f4_io_enq_bits_sfb_masks_3, width: 8
  wire :f4_io_enq_bits_sfb_dests_0, width: 4
  wire :f4_io_enq_bits_sfb_dests_1, width: 4
  wire :f4_io_enq_bits_sfb_dests_2, width: 4
  wire :f4_io_enq_bits_sfb_dests_3, width: 4
  wire :f4_io_enq_bits_shadowable_mask_0
  wire :f4_io_enq_bits_shadowable_mask_1
  wire :f4_io_enq_bits_shadowable_mask_2
  wire :f4_io_enq_bits_shadowable_mask_3
  wire :f4_io_enq_bits_cfi_type, width: 3
  wire :f4_io_enq_bits_mask, width: 4
  wire :f4_io_enq_bits_end_half_bits, width: 16
  wire :f4_io_enq_bits_fsrc, width: 2
  wire :f4_io_deq_ready
  wire :fb_io_enq_valid
  wire :ftq_io_enq_valid
  wire :ftq_io_deq_bits, width: 4

  instance :icache, ICache
  port :clock => [:icache, :clock]
  port :reset => [:icache, :reset]
  port :auto_icache_master_out_a_ready => [:icache, :auto_master_out_a_ready]
  port [:icache, :auto_master_out_a_valid] => :auto_icache_master_out_a_valid
  port [:icache, :auto_master_out_a_bits_address] => :auto_icache_master_out_a_bits_address
  port :auto_icache_master_out_d_valid => [:icache, :auto_master_out_d_valid]
  port :auto_icache_master_out_d_bits_opcode => [:icache, :auto_master_out_d_bits_opcode]
  port :auto_icache_master_out_d_bits_size => [:icache, :auto_master_out_d_bits_size]
  port :auto_icache_master_out_d_bits_data => [:icache, :auto_master_out_d_bits_data]
  port :s0_valid => [:icache, :io_req_valid]
  port :icache_io_req_bits_addr => [:icache, :io_req_bits_addr]
  port :s1_ppc => [:icache, :io_s1_paddr]
  port :icache_io_s1_kill => [:icache, :io_s1_kill]
  port :s2_xcpt => [:icache, :io_s2_kill]
  port [:icache, :io_resp_valid] => :_icache_io_resp_valid
  port [:icache, :io_resp_bits_data] => :_icache_io_resp_bits_data
  port :io_cpu_flush_icache => [:icache, :io_invalidate]
  port [:icache, :io_perf_acquire] => :io_cpu_perf_acquire

  instance :bpd, BranchPredictor
  port :clock => [:bpd, :clock]
  port :reset => [:bpd, :reset]
  port :s0_valid => [:bpd, :io_f0_req_valid]
  port :s0_vpc => [:bpd, :io_f0_req_bits_pc]
  port :bpd_io_f0_req_bits_ghist_old_history => [:bpd, :io_f0_req_bits_ghist_old_history]
  port [:bpd, :io_resp_f1_preds_0_taken] => :_bpd_io_resp_f1_preds_0_taken
  port [:bpd, :io_resp_f1_preds_0_is_br] => :_bpd_io_resp_f1_preds_0_is_br
  port [:bpd, :io_resp_f1_preds_0_is_jal] => :_bpd_io_resp_f1_preds_0_is_jal
  port [:bpd, :io_resp_f1_preds_0_predicted_pc_valid] => :_bpd_io_resp_f1_preds_0_predicted_pc_valid
  port [:bpd, :io_resp_f1_preds_0_predicted_pc_bits] => :_bpd_io_resp_f1_preds_0_predicted_pc_bits
  port [:bpd, :io_resp_f1_preds_1_taken] => :_bpd_io_resp_f1_preds_1_taken
  port [:bpd, :io_resp_f1_preds_1_is_br] => :_bpd_io_resp_f1_preds_1_is_br
  port [:bpd, :io_resp_f1_preds_1_is_jal] => :_bpd_io_resp_f1_preds_1_is_jal
  port [:bpd, :io_resp_f1_preds_1_predicted_pc_valid] => :_bpd_io_resp_f1_preds_1_predicted_pc_valid
  port [:bpd, :io_resp_f1_preds_1_predicted_pc_bits] => :_bpd_io_resp_f1_preds_1_predicted_pc_bits
  port [:bpd, :io_resp_f1_preds_2_taken] => :_bpd_io_resp_f1_preds_2_taken
  port [:bpd, :io_resp_f1_preds_2_is_br] => :_bpd_io_resp_f1_preds_2_is_br
  port [:bpd, :io_resp_f1_preds_2_is_jal] => :_bpd_io_resp_f1_preds_2_is_jal
  port [:bpd, :io_resp_f1_preds_2_predicted_pc_valid] => :_bpd_io_resp_f1_preds_2_predicted_pc_valid
  port [:bpd, :io_resp_f1_preds_2_predicted_pc_bits] => :_bpd_io_resp_f1_preds_2_predicted_pc_bits
  port [:bpd, :io_resp_f1_preds_3_taken] => :_bpd_io_resp_f1_preds_3_taken
  port [:bpd, :io_resp_f1_preds_3_is_br] => :_bpd_io_resp_f1_preds_3_is_br
  port [:bpd, :io_resp_f1_preds_3_is_jal] => :_bpd_io_resp_f1_preds_3_is_jal
  port [:bpd, :io_resp_f1_preds_3_predicted_pc_valid] => :_bpd_io_resp_f1_preds_3_predicted_pc_valid
  port [:bpd, :io_resp_f1_preds_3_predicted_pc_bits] => :_bpd_io_resp_f1_preds_3_predicted_pc_bits
  port [:bpd, :io_resp_f2_preds_0_taken] => :_bpd_io_resp_f2_preds_0_taken
  port [:bpd, :io_resp_f2_preds_0_is_br] => :_bpd_io_resp_f2_preds_0_is_br
  port [:bpd, :io_resp_f2_preds_0_is_jal] => :_bpd_io_resp_f2_preds_0_is_jal
  port [:bpd, :io_resp_f2_preds_0_predicted_pc_valid] => :_bpd_io_resp_f2_preds_0_predicted_pc_valid
  port [:bpd, :io_resp_f2_preds_0_predicted_pc_bits] => :_bpd_io_resp_f2_preds_0_predicted_pc_bits
  port [:bpd, :io_resp_f2_preds_1_taken] => :_bpd_io_resp_f2_preds_1_taken
  port [:bpd, :io_resp_f2_preds_1_is_br] => :_bpd_io_resp_f2_preds_1_is_br
  port [:bpd, :io_resp_f2_preds_1_is_jal] => :_bpd_io_resp_f2_preds_1_is_jal
  port [:bpd, :io_resp_f2_preds_1_predicted_pc_valid] => :_bpd_io_resp_f2_preds_1_predicted_pc_valid
  port [:bpd, :io_resp_f2_preds_1_predicted_pc_bits] => :_bpd_io_resp_f2_preds_1_predicted_pc_bits
  port [:bpd, :io_resp_f2_preds_2_taken] => :_bpd_io_resp_f2_preds_2_taken
  port [:bpd, :io_resp_f2_preds_2_is_br] => :_bpd_io_resp_f2_preds_2_is_br
  port [:bpd, :io_resp_f2_preds_2_is_jal] => :_bpd_io_resp_f2_preds_2_is_jal
  port [:bpd, :io_resp_f2_preds_2_predicted_pc_valid] => :_bpd_io_resp_f2_preds_2_predicted_pc_valid
  port [:bpd, :io_resp_f2_preds_2_predicted_pc_bits] => :_bpd_io_resp_f2_preds_2_predicted_pc_bits
  port [:bpd, :io_resp_f2_preds_3_taken] => :_bpd_io_resp_f2_preds_3_taken
  port [:bpd, :io_resp_f2_preds_3_is_br] => :_bpd_io_resp_f2_preds_3_is_br
  port [:bpd, :io_resp_f2_preds_3_is_jal] => :_bpd_io_resp_f2_preds_3_is_jal
  port [:bpd, :io_resp_f2_preds_3_predicted_pc_valid] => :_bpd_io_resp_f2_preds_3_predicted_pc_valid
  port [:bpd, :io_resp_f2_preds_3_predicted_pc_bits] => :_bpd_io_resp_f2_preds_3_predicted_pc_bits
  port [:bpd, :io_resp_f3_pc] => :_bpd_io_resp_f3_pc
  port [:bpd, :io_resp_f3_preds_0_taken] => :_bpd_io_resp_f3_preds_0_taken
  port [:bpd, :io_resp_f3_preds_0_is_br] => :_bpd_io_resp_f3_preds_0_is_br
  port [:bpd, :io_resp_f3_preds_0_is_jal] => :_bpd_io_resp_f3_preds_0_is_jal
  port [:bpd, :io_resp_f3_preds_0_predicted_pc_valid] => :_bpd_io_resp_f3_preds_0_predicted_pc_valid
  port [:bpd, :io_resp_f3_preds_0_predicted_pc_bits] => :_bpd_io_resp_f3_preds_0_predicted_pc_bits
  port [:bpd, :io_resp_f3_preds_1_taken] => :_bpd_io_resp_f3_preds_1_taken
  port [:bpd, :io_resp_f3_preds_1_is_br] => :_bpd_io_resp_f3_preds_1_is_br
  port [:bpd, :io_resp_f3_preds_1_is_jal] => :_bpd_io_resp_f3_preds_1_is_jal
  port [:bpd, :io_resp_f3_preds_1_predicted_pc_valid] => :_bpd_io_resp_f3_preds_1_predicted_pc_valid
  port [:bpd, :io_resp_f3_preds_1_predicted_pc_bits] => :_bpd_io_resp_f3_preds_1_predicted_pc_bits
  port [:bpd, :io_resp_f3_preds_2_taken] => :_bpd_io_resp_f3_preds_2_taken
  port [:bpd, :io_resp_f3_preds_2_is_br] => :_bpd_io_resp_f3_preds_2_is_br
  port [:bpd, :io_resp_f3_preds_2_is_jal] => :_bpd_io_resp_f3_preds_2_is_jal
  port [:bpd, :io_resp_f3_preds_2_predicted_pc_valid] => :_bpd_io_resp_f3_preds_2_predicted_pc_valid
  port [:bpd, :io_resp_f3_preds_2_predicted_pc_bits] => :_bpd_io_resp_f3_preds_2_predicted_pc_bits
  port [:bpd, :io_resp_f3_preds_3_taken] => :_bpd_io_resp_f3_preds_3_taken
  port [:bpd, :io_resp_f3_preds_3_is_br] => :_bpd_io_resp_f3_preds_3_is_br
  port [:bpd, :io_resp_f3_preds_3_is_jal] => :_bpd_io_resp_f3_preds_3_is_jal
  port [:bpd, :io_resp_f3_preds_3_predicted_pc_valid] => :_bpd_io_resp_f3_preds_3_predicted_pc_valid
  port [:bpd, :io_resp_f3_preds_3_predicted_pc_bits] => :_bpd_io_resp_f3_preds_3_predicted_pc_bits
  port [:bpd, :io_resp_f3_meta_0] => :_bpd_io_resp_f3_meta_0
  port :bpd_io_f3_fire => [:bpd, :io_f3_fire]
  port :_bpd_update_arbiter_io_out_valid => [:bpd, :io_update_valid]
  port :_bpd_update_arbiter_io_out_bits_is_mispredict_update => [:bpd, :io_update_bits_is_mispredict_update]
  port :_bpd_update_arbiter_io_out_bits_is_repair_update => [:bpd, :io_update_bits_is_repair_update]
  port :_bpd_update_arbiter_io_out_bits_btb_mispredicts => [:bpd, :io_update_bits_btb_mispredicts]
  port :_bpd_update_arbiter_io_out_bits_pc => [:bpd, :io_update_bits_pc]
  port :_bpd_update_arbiter_io_out_bits_br_mask => [:bpd, :io_update_bits_br_mask]
  port :_bpd_update_arbiter_io_out_bits_cfi_idx_valid => [:bpd, :io_update_bits_cfi_idx_valid]
  port :_bpd_update_arbiter_io_out_bits_cfi_idx_bits => [:bpd, :io_update_bits_cfi_idx_bits]
  port :_bpd_update_arbiter_io_out_bits_cfi_taken => [:bpd, :io_update_bits_cfi_taken]
  port :_bpd_update_arbiter_io_out_bits_cfi_mispredicted => [:bpd, :io_update_bits_cfi_mispredicted]
  port :_bpd_update_arbiter_io_out_bits_cfi_is_br => [:bpd, :io_update_bits_cfi_is_br]
  port :_bpd_update_arbiter_io_out_bits_cfi_is_jal => [:bpd, :io_update_bits_cfi_is_jal]
  port :_bpd_update_arbiter_io_out_bits_ghist_old_history => [:bpd, :io_update_bits_ghist_old_history]
  port :_bpd_update_arbiter_io_out_bits_target => [:bpd, :io_update_bits_target]
  port :_bpd_update_arbiter_io_out_bits_meta_0 => [:bpd, :io_update_bits_meta_0]

  instance :ras, BoomRas
  port :clock => [:ras, :clock]
  port :ras_io_read_idx => [:ras, :io_read_idx]
  port [:ras, :io_read_addr] => :_ras_io_read_addr
  port :ras_io_write_valid => [:ras, :io_write_valid]
  port :ras_io_write_idx => [:ras, :io_write_idx]
  port :ras_io_write_addr => [:ras, :io_write_addr]

  instance :tlb, Itlb
  port :clock => [:tlb, :clock]
  port :reset => [:tlb, :reset]
  port :tlb_io_req_valid => [:tlb, :io_req_valid]
  port :s1_vpc => [:tlb, :io_req_bits_vaddr]
  port :io_ptw_status_prv => [:tlb, :io_req_bits_prv]
  port [:tlb, :io_resp_miss] => :_tlb_io_resp_miss
  port [:tlb, :io_resp_paddr] => :_tlb_io_resp_paddr
  port [:tlb, :io_resp_pf_inst] => :_tlb_io_resp_pf_inst
  port [:tlb, :io_resp_ae_inst] => :_tlb_io_resp_ae_inst
  port :tlb_io_sfence_REG_valid => [:tlb, :io_sfence_valid]
  port :tlb_io_sfence_REG_bits_rs1 => [:tlb, :io_sfence_bits_rs1]
  port :tlb_io_sfence_REG_bits_rs2 => [:tlb, :io_sfence_bits_rs2]
  port :tlb_io_sfence_REG_bits_addr => [:tlb, :io_sfence_bits_addr]
  port :io_ptw_req_ready => [:tlb, :io_ptw_req_ready]
  port [:tlb, :io_ptw_req_valid] => :_tlb_io_ptw_req_valid
  port [:tlb, :io_ptw_req_bits_bits_addr] => :io_ptw_req_bits_bits_addr
  port [:tlb, :io_ptw_req_bits_bits_need_gpa] => :io_ptw_req_bits_bits_need_gpa
  port :io_ptw_resp_valid => [:tlb, :io_ptw_resp_valid]
  port :io_ptw_resp_bits_ae_ptw => [:tlb, :io_ptw_resp_bits_ae_ptw]
  port :io_ptw_resp_bits_ae_final => [:tlb, :io_ptw_resp_bits_ae_final]
  port :io_ptw_resp_bits_pf => [:tlb, :io_ptw_resp_bits_pf]
  port :io_ptw_resp_bits_gf => [:tlb, :io_ptw_resp_bits_gf]
  port :io_ptw_resp_bits_hr => [:tlb, :io_ptw_resp_bits_hr]
  port :io_ptw_resp_bits_hw => [:tlb, :io_ptw_resp_bits_hw]
  port :io_ptw_resp_bits_hx => [:tlb, :io_ptw_resp_bits_hx]
  port :io_ptw_resp_bits_pte_ppn => [:tlb, :io_ptw_resp_bits_pte_ppn]
  port :io_ptw_resp_bits_pte_d => [:tlb, :io_ptw_resp_bits_pte_d]
  port :io_ptw_resp_bits_pte_a => [:tlb, :io_ptw_resp_bits_pte_a]
  port :io_ptw_resp_bits_pte_g => [:tlb, :io_ptw_resp_bits_pte_g]
  port :io_ptw_resp_bits_pte_u => [:tlb, :io_ptw_resp_bits_pte_u]
  port :io_ptw_resp_bits_pte_x => [:tlb, :io_ptw_resp_bits_pte_x]
  port :io_ptw_resp_bits_pte_w => [:tlb, :io_ptw_resp_bits_pte_w]
  port :io_ptw_resp_bits_pte_r => [:tlb, :io_ptw_resp_bits_pte_r]
  port :io_ptw_resp_bits_pte_v => [:tlb, :io_ptw_resp_bits_pte_v]
  port :io_ptw_resp_bits_level => [:tlb, :io_ptw_resp_bits_level]
  port :io_ptw_resp_bits_homogeneous => [:tlb, :io_ptw_resp_bits_homogeneous]
  port :io_ptw_ptbr_mode => [:tlb, :io_ptw_ptbr_mode]
  port :io_ptw_status_debug => [:tlb, :io_ptw_status_debug]
  port :io_ptw_pmp_0_cfg_l => [:tlb, :io_ptw_pmp_0_cfg_l]
  port :io_ptw_pmp_0_cfg_a => [:tlb, :io_ptw_pmp_0_cfg_a]
  port :io_ptw_pmp_0_cfg_x => [:tlb, :io_ptw_pmp_0_cfg_x]
  port :io_ptw_pmp_0_cfg_w => [:tlb, :io_ptw_pmp_0_cfg_w]
  port :io_ptw_pmp_0_cfg_r => [:tlb, :io_ptw_pmp_0_cfg_r]
  port :io_ptw_pmp_0_addr => [:tlb, :io_ptw_pmp_0_addr]
  port :io_ptw_pmp_0_mask => [:tlb, :io_ptw_pmp_0_mask]
  port :io_ptw_pmp_1_cfg_l => [:tlb, :io_ptw_pmp_1_cfg_l]
  port :io_ptw_pmp_1_cfg_a => [:tlb, :io_ptw_pmp_1_cfg_a]
  port :io_ptw_pmp_1_cfg_x => [:tlb, :io_ptw_pmp_1_cfg_x]
  port :io_ptw_pmp_1_cfg_w => [:tlb, :io_ptw_pmp_1_cfg_w]
  port :io_ptw_pmp_1_cfg_r => [:tlb, :io_ptw_pmp_1_cfg_r]
  port :io_ptw_pmp_1_addr => [:tlb, :io_ptw_pmp_1_addr]
  port :io_ptw_pmp_1_mask => [:tlb, :io_ptw_pmp_1_mask]
  port :io_ptw_pmp_2_cfg_l => [:tlb, :io_ptw_pmp_2_cfg_l]
  port :io_ptw_pmp_2_cfg_a => [:tlb, :io_ptw_pmp_2_cfg_a]
  port :io_ptw_pmp_2_cfg_x => [:tlb, :io_ptw_pmp_2_cfg_x]
  port :io_ptw_pmp_2_cfg_w => [:tlb, :io_ptw_pmp_2_cfg_w]
  port :io_ptw_pmp_2_cfg_r => [:tlb, :io_ptw_pmp_2_cfg_r]
  port :io_ptw_pmp_2_addr => [:tlb, :io_ptw_pmp_2_addr]
  port :io_ptw_pmp_2_mask => [:tlb, :io_ptw_pmp_2_mask]
  port :io_ptw_pmp_3_cfg_l => [:tlb, :io_ptw_pmp_3_cfg_l]
  port :io_ptw_pmp_3_cfg_a => [:tlb, :io_ptw_pmp_3_cfg_a]
  port :io_ptw_pmp_3_cfg_x => [:tlb, :io_ptw_pmp_3_cfg_x]
  port :io_ptw_pmp_3_cfg_w => [:tlb, :io_ptw_pmp_3_cfg_w]
  port :io_ptw_pmp_3_cfg_r => [:tlb, :io_ptw_pmp_3_cfg_r]
  port :io_ptw_pmp_3_addr => [:tlb, :io_ptw_pmp_3_addr]
  port :io_ptw_pmp_3_mask => [:tlb, :io_ptw_pmp_3_mask]
  port :io_ptw_pmp_4_cfg_l => [:tlb, :io_ptw_pmp_4_cfg_l]
  port :io_ptw_pmp_4_cfg_a => [:tlb, :io_ptw_pmp_4_cfg_a]
  port :io_ptw_pmp_4_cfg_x => [:tlb, :io_ptw_pmp_4_cfg_x]
  port :io_ptw_pmp_4_cfg_w => [:tlb, :io_ptw_pmp_4_cfg_w]
  port :io_ptw_pmp_4_cfg_r => [:tlb, :io_ptw_pmp_4_cfg_r]
  port :io_ptw_pmp_4_addr => [:tlb, :io_ptw_pmp_4_addr]
  port :io_ptw_pmp_4_mask => [:tlb, :io_ptw_pmp_4_mask]
  port :io_ptw_pmp_5_cfg_l => [:tlb, :io_ptw_pmp_5_cfg_l]
  port :io_ptw_pmp_5_cfg_a => [:tlb, :io_ptw_pmp_5_cfg_a]
  port :io_ptw_pmp_5_cfg_x => [:tlb, :io_ptw_pmp_5_cfg_x]
  port :io_ptw_pmp_5_cfg_w => [:tlb, :io_ptw_pmp_5_cfg_w]
  port :io_ptw_pmp_5_cfg_r => [:tlb, :io_ptw_pmp_5_cfg_r]
  port :io_ptw_pmp_5_addr => [:tlb, :io_ptw_pmp_5_addr]
  port :io_ptw_pmp_5_mask => [:tlb, :io_ptw_pmp_5_mask]
  port :io_ptw_pmp_6_cfg_l => [:tlb, :io_ptw_pmp_6_cfg_l]
  port :io_ptw_pmp_6_cfg_a => [:tlb, :io_ptw_pmp_6_cfg_a]
  port :io_ptw_pmp_6_cfg_x => [:tlb, :io_ptw_pmp_6_cfg_x]
  port :io_ptw_pmp_6_cfg_w => [:tlb, :io_ptw_pmp_6_cfg_w]
  port :io_ptw_pmp_6_cfg_r => [:tlb, :io_ptw_pmp_6_cfg_r]
  port :io_ptw_pmp_6_addr => [:tlb, :io_ptw_pmp_6_addr]
  port :io_ptw_pmp_6_mask => [:tlb, :io_ptw_pmp_6_mask]
  port :io_ptw_pmp_7_cfg_l => [:tlb, :io_ptw_pmp_7_cfg_l]
  port :io_ptw_pmp_7_cfg_a => [:tlb, :io_ptw_pmp_7_cfg_a]
  port :io_ptw_pmp_7_cfg_x => [:tlb, :io_ptw_pmp_7_cfg_x]
  port :io_ptw_pmp_7_cfg_w => [:tlb, :io_ptw_pmp_7_cfg_w]
  port :io_ptw_pmp_7_cfg_r => [:tlb, :io_ptw_pmp_7_cfg_r]
  port :io_ptw_pmp_7_addr => [:tlb, :io_ptw_pmp_7_addr]
  port :io_ptw_pmp_7_mask => [:tlb, :io_ptw_pmp_7_mask]

  instance :f3, Queue1FrontendResp
  port :clock => [:f3, :clock]
  port :_GEN_17 => [:f3, :reset]
  port [:f3, :io_enq_ready] => :_f3_io_enq_ready
  port :f3_io_enq_valid => [:f3, :io_enq_valid]
  port :s2_vpc => [:f3, :io_enq_bits_pc]
  port :f3_io_enq_bits_data => [:f3, :io_enq_bits_data]
  port :f3_io_enq_bits_mask => [:f3, :io_enq_bits_mask]
  port :s2_tlb_resp_pf_inst => [:f3, :io_enq_bits_xcpt_pf_inst]
  port :s2_tlb_resp_gf_inst => [:f3, :io_enq_bits_xcpt_gf_inst]
  port :s2_tlb_resp_ae_inst => [:f3, :io_enq_bits_xcpt_ae_inst]
  port :f3_io_enq_bits_ghist_old_history => [:f3, :io_enq_bits_ghist_old_history]
  port :f3_io_enq_bits_ghist_current_saw_branch_not_taken => [:f3, :io_enq_bits_ghist_current_saw_branch_not_taken]
  port :f3_io_enq_bits_ghist_new_saw_branch_not_taken => [:f3, :io_enq_bits_ghist_new_saw_branch_not_taken]
  port :f3_io_enq_bits_ghist_new_saw_branch_taken => [:f3, :io_enq_bits_ghist_new_saw_branch_taken]
  port :f3_io_enq_bits_ghist_ras_idx => [:f3, :io_enq_bits_ghist_ras_idx]
  port :f3_io_enq_bits_fsrc => [:f3, :io_enq_bits_fsrc]
  port :s2_tsrc => [:f3, :io_enq_bits_tsrc]
  port :_f4_io_enq_ready => [:f3, :io_deq_ready]
  port [:f3, :io_deq_valid] => :_f3_io_deq_valid
  port [:f3, :io_deq_bits_pc] => :_f3_io_deq_bits_pc
  port [:f3, :io_deq_bits_data] => :_f3_io_deq_bits_data
  port [:f3, :io_deq_bits_mask] => :_f3_io_deq_bits_mask
  port [:f3, :io_deq_bits_xcpt_pf_inst] => :_f3_io_deq_bits_xcpt_pf_inst
  port [:f3, :io_deq_bits_xcpt_ae_inst] => :_f3_io_deq_bits_xcpt_ae_inst
  port [:f3, :io_deq_bits_ghist_old_history] => :_f3_io_deq_bits_ghist_old_history
  port [:f3, :io_deq_bits_ghist_current_saw_branch_not_taken] => :_f3_io_deq_bits_ghist_current_saw_branch_not_taken
  port [:f3, :io_deq_bits_ghist_new_saw_branch_not_taken] => :_f3_io_deq_bits_ghist_new_saw_branch_not_taken
  port [:f3, :io_deq_bits_ghist_new_saw_branch_taken] => :_f3_io_deq_bits_ghist_new_saw_branch_taken
  port [:f3, :io_deq_bits_ghist_ras_idx] => :_f3_io_deq_bits_ghist_ras_idx
  port [:f3, :io_deq_bits_fsrc] => :_f3_io_deq_bits_fsrc
  port [:f3, :io_deq_bits_tsrc] => :_f3_io_deq_bits_tsrc

  instance :f3_bpd_resp, Queue1BranchPredictionBundle
  port :clock => [:f3_bpd_resp, :clock]
  port :_GEN_17 => [:f3_bpd_resp, :reset]
  port [:f3_bpd_resp, :io_enq_ready] => :_f3_bpd_resp_io_enq_ready
  port :f3_bpd_resp_io_enq_valid => [:f3_bpd_resp, :io_enq_valid]
  port :_bpd_io_resp_f3_pc => [:f3_bpd_resp, :io_enq_bits_pc]
  port :_bpd_io_resp_f3_preds_0_taken => [:f3_bpd_resp, :io_enq_bits_preds_0_taken]
  port :_bpd_io_resp_f3_preds_0_is_br => [:f3_bpd_resp, :io_enq_bits_preds_0_is_br]
  port :_bpd_io_resp_f3_preds_0_is_jal => [:f3_bpd_resp, :io_enq_bits_preds_0_is_jal]
  port :_bpd_io_resp_f3_preds_0_predicted_pc_valid => [:f3_bpd_resp, :io_enq_bits_preds_0_predicted_pc_valid]
  port :_bpd_io_resp_f3_preds_0_predicted_pc_bits => [:f3_bpd_resp, :io_enq_bits_preds_0_predicted_pc_bits]
  port :_bpd_io_resp_f3_preds_1_taken => [:f3_bpd_resp, :io_enq_bits_preds_1_taken]
  port :_bpd_io_resp_f3_preds_1_is_br => [:f3_bpd_resp, :io_enq_bits_preds_1_is_br]
  port :_bpd_io_resp_f3_preds_1_is_jal => [:f3_bpd_resp, :io_enq_bits_preds_1_is_jal]
  port :_bpd_io_resp_f3_preds_1_predicted_pc_valid => [:f3_bpd_resp, :io_enq_bits_preds_1_predicted_pc_valid]
  port :_bpd_io_resp_f3_preds_1_predicted_pc_bits => [:f3_bpd_resp, :io_enq_bits_preds_1_predicted_pc_bits]
  port :_bpd_io_resp_f3_preds_2_taken => [:f3_bpd_resp, :io_enq_bits_preds_2_taken]
  port :_bpd_io_resp_f3_preds_2_is_br => [:f3_bpd_resp, :io_enq_bits_preds_2_is_br]
  port :_bpd_io_resp_f3_preds_2_is_jal => [:f3_bpd_resp, :io_enq_bits_preds_2_is_jal]
  port :_bpd_io_resp_f3_preds_2_predicted_pc_valid => [:f3_bpd_resp, :io_enq_bits_preds_2_predicted_pc_valid]
  port :_bpd_io_resp_f3_preds_2_predicted_pc_bits => [:f3_bpd_resp, :io_enq_bits_preds_2_predicted_pc_bits]
  port :_bpd_io_resp_f3_preds_3_taken => [:f3_bpd_resp, :io_enq_bits_preds_3_taken]
  port :_bpd_io_resp_f3_preds_3_is_br => [:f3_bpd_resp, :io_enq_bits_preds_3_is_br]
  port :_bpd_io_resp_f3_preds_3_is_jal => [:f3_bpd_resp, :io_enq_bits_preds_3_is_jal]
  port :_bpd_io_resp_f3_preds_3_predicted_pc_valid => [:f3_bpd_resp, :io_enq_bits_preds_3_predicted_pc_valid]
  port :_bpd_io_resp_f3_preds_3_predicted_pc_bits => [:f3_bpd_resp, :io_enq_bits_preds_3_predicted_pc_bits]
  port :_bpd_io_resp_f3_meta_0 => [:f3_bpd_resp, :io_enq_bits_meta_0]
  port :_f4_io_enq_ready => [:f3_bpd_resp, :io_deq_ready]
  port [:f3_bpd_resp, :io_deq_bits_pc] => :_f3_bpd_resp_io_deq_bits_pc
  port [:f3_bpd_resp, :io_deq_bits_preds_0_taken] => :_f3_bpd_resp_io_deq_bits_preds_0_taken
  port [:f3_bpd_resp, :io_deq_bits_preds_0_predicted_pc_valid] => :_f3_bpd_resp_io_deq_bits_preds_0_predicted_pc_valid
  port [:f3_bpd_resp, :io_deq_bits_preds_0_predicted_pc_bits] => :_f3_bpd_resp_io_deq_bits_preds_0_predicted_pc_bits
  port [:f3_bpd_resp, :io_deq_bits_preds_1_taken] => :_f3_bpd_resp_io_deq_bits_preds_1_taken
  port [:f3_bpd_resp, :io_deq_bits_preds_1_predicted_pc_valid] => :_f3_bpd_resp_io_deq_bits_preds_1_predicted_pc_valid
  port [:f3_bpd_resp, :io_deq_bits_preds_1_predicted_pc_bits] => :_f3_bpd_resp_io_deq_bits_preds_1_predicted_pc_bits
  port [:f3_bpd_resp, :io_deq_bits_preds_2_taken] => :_f3_bpd_resp_io_deq_bits_preds_2_taken
  port [:f3_bpd_resp, :io_deq_bits_preds_2_predicted_pc_valid] => :_f3_bpd_resp_io_deq_bits_preds_2_predicted_pc_valid
  port [:f3_bpd_resp, :io_deq_bits_preds_2_predicted_pc_bits] => :_f3_bpd_resp_io_deq_bits_preds_2_predicted_pc_bits
  port [:f3_bpd_resp, :io_deq_bits_preds_3_taken] => :_f3_bpd_resp_io_deq_bits_preds_3_taken
  port [:f3_bpd_resp, :io_deq_bits_preds_3_predicted_pc_valid] => :_f3_bpd_resp_io_deq_bits_preds_3_predicted_pc_valid
  port [:f3_bpd_resp, :io_deq_bits_preds_3_predicted_pc_bits] => :_f3_bpd_resp_io_deq_bits_preds_3_predicted_pc_bits
  port [:f3_bpd_resp, :io_deq_bits_meta_0] => :_f3_bpd_resp_io_deq_bits_meta_0
  port [:f3_bpd_resp, :io_deq_bits_lhist_0] => :_f3_bpd_resp_io_deq_bits_lhist_0

  instance :exp_inst0_rvc_exp, RvcExpander
  port :inst0 => [:exp_inst0_rvc_exp, :io_in]
  port [:exp_inst0_rvc_exp, :io_out_bits] => :_exp_inst0_rvc_exp_io_out_bits
  port [:exp_inst0_rvc_exp, :io_rvc] => :_exp_inst0_rvc_exp_io_rvc

  instance :exp_inst1_rvc_exp, RvcExpander
  port :exp_inst1_rvc_exp_io_in => [:exp_inst1_rvc_exp, :io_in]
  port [:exp_inst1_rvc_exp, :io_out_bits] => :_exp_inst1_rvc_exp_io_out_bits
  port [:exp_inst1_rvc_exp, :io_rvc] => :_exp_inst1_rvc_exp_io_rvc

  instance :bpd_decoder0, BranchDecode
  port :exp_inst0 => [:bpd_decoder0, :io_inst]
  port :bpd_decoder0_io_pc => [:bpd_decoder0, :io_pc]
  port [:bpd_decoder0, :io_out_is_ret] => :_bpd_decoder0_io_out_is_ret
  port [:bpd_decoder0, :io_out_is_call] => :_bpd_decoder0_io_out_is_call
  port [:bpd_decoder0, :io_out_target] => :_bpd_decoder0_io_out_target
  port [:bpd_decoder0, :io_out_cfi_type] => :_bpd_decoder0_io_out_cfi_type
  port [:bpd_decoder0, :io_out_sfb_offset_valid] => :_bpd_decoder0_io_out_sfb_offset_valid
  port [:bpd_decoder0, :io_out_sfb_offset_bits] => :_bpd_decoder0_io_out_sfb_offset_bits
  port [:bpd_decoder0, :io_out_shadowable] => :_bpd_decoder0_io_out_shadowable

  instance :bpd_decoder1, BranchDecode
  port :exp_inst1 => [:bpd_decoder1, :io_inst]
  port :bpd_decoder1_io_pc => [:bpd_decoder1, :io_pc]
  port [:bpd_decoder1, :io_out_is_ret] => :_bpd_decoder1_io_out_is_ret
  port [:bpd_decoder1, :io_out_is_call] => :_bpd_decoder1_io_out_is_call
  port [:bpd_decoder1, :io_out_target] => :_bpd_decoder1_io_out_target
  port [:bpd_decoder1, :io_out_cfi_type] => :_bpd_decoder1_io_out_cfi_type
  port [:bpd_decoder1, :io_out_sfb_offset_valid] => :_bpd_decoder1_io_out_sfb_offset_valid
  port [:bpd_decoder1, :io_out_sfb_offset_bits] => :_bpd_decoder1_io_out_sfb_offset_bits
  port [:bpd_decoder1, :io_out_shadowable] => :_bpd_decoder1_io_out_shadowable

  instance :exp_inst_rvc_exp, RvcExpander
  port :inst => [:exp_inst_rvc_exp, :io_in]
  port [:exp_inst_rvc_exp, :io_out_bits] => :_exp_inst_rvc_exp_io_out_bits
  port [:exp_inst_rvc_exp, :io_rvc] => :_exp_inst_rvc_exp_io_rvc

  instance :bpd_decoder, BranchDecode
  port :exp_inst => [:bpd_decoder, :io_inst]
  port :bpd_decoder_io_pc => [:bpd_decoder, :io_pc]
  port [:bpd_decoder, :io_out_is_ret] => :_bpd_decoder_io_out_is_ret
  port [:bpd_decoder, :io_out_is_call] => :_bpd_decoder_io_out_is_call
  port [:bpd_decoder, :io_out_target] => :_bpd_decoder_io_out_target
  port [:bpd_decoder, :io_out_cfi_type] => :_bpd_decoder_io_out_cfi_type
  port [:bpd_decoder, :io_out_sfb_offset_valid] => :_bpd_decoder_io_out_sfb_offset_valid
  port [:bpd_decoder, :io_out_sfb_offset_bits] => :_bpd_decoder_io_out_sfb_offset_bits
  port [:bpd_decoder, :io_out_shadowable] => :_bpd_decoder_io_out_shadowable

  instance :exp_inst_rvc_exp_1, RvcExpander
  port :inst_1 => [:exp_inst_rvc_exp_1, :io_in]
  port [:exp_inst_rvc_exp_1, :io_out_bits] => :_exp_inst_rvc_exp_1_io_out_bits
  port [:exp_inst_rvc_exp_1, :io_rvc] => :_exp_inst_rvc_exp_1_io_rvc

  instance :bpd_decoder_1, BranchDecode
  port :exp_inst_1 => [:bpd_decoder_1, :io_inst]
  port :bpd_decoder_1_io_pc => [:bpd_decoder_1, :io_pc]
  port [:bpd_decoder_1, :io_out_is_ret] => :_bpd_decoder_1_io_out_is_ret
  port [:bpd_decoder_1, :io_out_is_call] => :_bpd_decoder_1_io_out_is_call
  port [:bpd_decoder_1, :io_out_target] => :_bpd_decoder_1_io_out_target
  port [:bpd_decoder_1, :io_out_cfi_type] => :_bpd_decoder_1_io_out_cfi_type
  port [:bpd_decoder_1, :io_out_sfb_offset_valid] => :_bpd_decoder_1_io_out_sfb_offset_valid
  port [:bpd_decoder_1, :io_out_sfb_offset_bits] => :_bpd_decoder_1_io_out_sfb_offset_bits
  port [:bpd_decoder_1, :io_out_shadowable] => :_bpd_decoder_1_io_out_shadowable

  instance :exp_inst_rvc_exp_2, RvcExpander
  port :inst_2 => [:exp_inst_rvc_exp_2, :io_in]
  port [:exp_inst_rvc_exp_2, :io_out_bits] => :_exp_inst_rvc_exp_2_io_out_bits
  port [:exp_inst_rvc_exp_2, :io_rvc] => :_exp_inst_rvc_exp_2_io_rvc

  instance :bpd_decoder_2, BranchDecode
  port :exp_inst_2 => [:bpd_decoder_2, :io_inst]
  port :bpd_decoder_2_io_pc => [:bpd_decoder_2, :io_pc]
  port [:bpd_decoder_2, :io_out_is_ret] => :_bpd_decoder_2_io_out_is_ret
  port [:bpd_decoder_2, :io_out_is_call] => :_bpd_decoder_2_io_out_is_call
  port [:bpd_decoder_2, :io_out_target] => :_bpd_decoder_2_io_out_target
  port [:bpd_decoder_2, :io_out_cfi_type] => :_bpd_decoder_2_io_out_cfi_type
  port [:bpd_decoder_2, :io_out_sfb_offset_valid] => :_bpd_decoder_2_io_out_sfb_offset_valid
  port [:bpd_decoder_2, :io_out_sfb_offset_bits] => :_bpd_decoder_2_io_out_sfb_offset_bits
  port [:bpd_decoder_2, :io_out_shadowable] => :_bpd_decoder_2_io_out_shadowable

  instance :f4_btb_corrections, Queue2BranchPredictionUpdate
  port :clock => [:f4_btb_corrections, :clock]
  port :reset => [:f4_btb_corrections, :reset]
  port :f4_btb_corrections_io_enq_valid => [:f4_btb_corrections, :io_enq_valid]
  port :f4_btb_corrections_io_enq_bits_btb_mispredicts => [:f4_btb_corrections, :io_enq_bits_btb_mispredicts]
  port :_f3_io_deq_bits_pc => [:f4_btb_corrections, :io_enq_bits_pc]
  port :_f3_io_deq_bits_ghist_old_history => [:f4_btb_corrections, :io_enq_bits_ghist_old_history]
  port :_f3_io_deq_bits_ghist_current_saw_branch_not_taken => [:f4_btb_corrections, :io_enq_bits_ghist_current_saw_branch_not_taken]
  port :_f3_io_deq_bits_ghist_new_saw_branch_not_taken => [:f4_btb_corrections, :io_enq_bits_ghist_new_saw_branch_not_taken]
  port :_f3_io_deq_bits_ghist_new_saw_branch_taken => [:f4_btb_corrections, :io_enq_bits_ghist_new_saw_branch_taken]
  port :_f3_io_deq_bits_ghist_ras_idx => [:f4_btb_corrections, :io_enq_bits_ghist_ras_idx]
  port :_f3_bpd_resp_io_deq_bits_lhist_0 => [:f4_btb_corrections, :io_enq_bits_lhist_0]
  port :_f3_bpd_resp_io_deq_bits_meta_0 => [:f4_btb_corrections, :io_enq_bits_meta_0]
  port :_bpd_update_arbiter_io_in_1_ready => [:f4_btb_corrections, :io_deq_ready]
  port [:f4_btb_corrections, :io_deq_valid] => :_f4_btb_corrections_io_deq_valid
  port [:f4_btb_corrections, :io_deq_bits_is_mispredict_update] => :_f4_btb_corrections_io_deq_bits_is_mispredict_update
  port [:f4_btb_corrections, :io_deq_bits_is_repair_update] => :_f4_btb_corrections_io_deq_bits_is_repair_update
  port [:f4_btb_corrections, :io_deq_bits_btb_mispredicts] => :_f4_btb_corrections_io_deq_bits_btb_mispredicts
  port [:f4_btb_corrections, :io_deq_bits_pc] => :_f4_btb_corrections_io_deq_bits_pc
  port [:f4_btb_corrections, :io_deq_bits_br_mask] => :_f4_btb_corrections_io_deq_bits_br_mask
  port [:f4_btb_corrections, :io_deq_bits_cfi_idx_valid] => :_f4_btb_corrections_io_deq_bits_cfi_idx_valid
  port [:f4_btb_corrections, :io_deq_bits_cfi_idx_bits] => :_f4_btb_corrections_io_deq_bits_cfi_idx_bits
  port [:f4_btb_corrections, :io_deq_bits_cfi_taken] => :_f4_btb_corrections_io_deq_bits_cfi_taken
  port [:f4_btb_corrections, :io_deq_bits_cfi_mispredicted] => :_f4_btb_corrections_io_deq_bits_cfi_mispredicted
  port [:f4_btb_corrections, :io_deq_bits_cfi_is_br] => :_f4_btb_corrections_io_deq_bits_cfi_is_br
  port [:f4_btb_corrections, :io_deq_bits_cfi_is_jal] => :_f4_btb_corrections_io_deq_bits_cfi_is_jal
  port [:f4_btb_corrections, :io_deq_bits_ghist_old_history] => :_f4_btb_corrections_io_deq_bits_ghist_old_history
  port [:f4_btb_corrections, :io_deq_bits_target] => :_f4_btb_corrections_io_deq_bits_target
  port [:f4_btb_corrections, :io_deq_bits_meta_0] => :_f4_btb_corrections_io_deq_bits_meta_0

  instance :f4, Queue1FetchBundle
  port :clock => [:f4, :clock]
  port :_GEN_17 => [:f4, :reset]
  port [:f4, :io_enq_ready] => :_f4_io_enq_ready
  port :f4_io_enq_valid => [:f4, :io_enq_valid]
  port :_f3_io_deq_bits_pc => [:f4, :io_enq_bits_pc]
  port :f3_predicted_target => [:f4, :io_enq_bits_next_pc]
  port :f3_prev_is_half => [:f4, :io_enq_bits_edge_inst_0]
  port :bank_insts_0 => [:f4, :io_enq_bits_insts_0]
  port :inst => [:f4, :io_enq_bits_insts_1]
  port :inst_1 => [:f4, :io_enq_bits_insts_2]
  port :inst_2 => [:f4, :io_enq_bits_insts_3]
  port :f4_io_enq_bits_exp_insts_0 => [:f4, :io_enq_bits_exp_insts_0]
  port :exp_inst => [:f4, :io_enq_bits_exp_insts_1]
  port :exp_inst_1 => [:f4, :io_enq_bits_exp_insts_2]
  port :exp_inst_2 => [:f4, :io_enq_bits_exp_insts_3]
  port :f4_io_enq_bits_sfbs_0 => [:f4, :io_enq_bits_sfbs_0]
  port :f4_io_enq_bits_sfbs_1 => [:f4, :io_enq_bits_sfbs_1]
  port :f4_io_enq_bits_sfbs_2 => [:f4, :io_enq_bits_sfbs_2]
  port :f4_io_enq_bits_sfbs_3 => [:f4, :io_enq_bits_sfbs_3]
  port :f4_io_enq_bits_sfb_masks_0 => [:f4, :io_enq_bits_sfb_masks_0]
  port :f4_io_enq_bits_sfb_masks_1 => [:f4, :io_enq_bits_sfb_masks_1]
  port :f4_io_enq_bits_sfb_masks_2 => [:f4, :io_enq_bits_sfb_masks_2]
  port :f4_io_enq_bits_sfb_masks_3 => [:f4, :io_enq_bits_sfb_masks_3]
  port :f4_io_enq_bits_sfb_dests_0 => [:f4, :io_enq_bits_sfb_dests_0]
  port :f4_io_enq_bits_sfb_dests_1 => [:f4, :io_enq_bits_sfb_dests_1]
  port :f4_io_enq_bits_sfb_dests_2 => [:f4, :io_enq_bits_sfb_dests_2]
  port :f4_io_enq_bits_sfb_dests_3 => [:f4, :io_enq_bits_sfb_dests_3]
  port :f4_io_enq_bits_shadowable_mask_0 => [:f4, :io_enq_bits_shadowable_mask_0]
  port :f4_io_enq_bits_shadowable_mask_1 => [:f4, :io_enq_bits_shadowable_mask_1]
  port :f4_io_enq_bits_shadowable_mask_2 => [:f4, :io_enq_bits_shadowable_mask_2]
  port :f4_io_enq_bits_shadowable_mask_3 => [:f4, :io_enq_bits_shadowable_mask_3]
  port :f4_io_enq_bits_cfi_idx_valid => [:f4, :io_enq_bits_cfi_idx_valid]
  port :f4_io_enq_bits_cfi_idx_bits => [:f4, :io_enq_bits_cfi_idx_bits]
  port :f4_io_enq_bits_cfi_type => [:f4, :io_enq_bits_cfi_type]
  port :f4_io_enq_bits_cfi_is_call => [:f4, :io_enq_bits_cfi_is_call]
  port :f4_io_enq_bits_cfi_is_ret => [:f4, :io_enq_bits_cfi_is_ret]
  port :f4_io_enq_bits_cfi_npc_plus4 => [:f4, :io_enq_bits_cfi_npc_plus4]
  port :_ras_io_read_addr => [:f4, :io_enq_bits_ras_top]
  port :f4_io_enq_bits_mask => [:f4, :io_enq_bits_mask]
  port :f4_io_enq_bits_br_mask => [:f4, :io_enq_bits_br_mask]
  port :_f3_io_deq_bits_ghist_old_history => [:f4, :io_enq_bits_ghist_old_history]
  port :_f3_io_deq_bits_ghist_current_saw_branch_not_taken => [:f4, :io_enq_bits_ghist_current_saw_branch_not_taken]
  port :_f3_io_deq_bits_ghist_new_saw_branch_not_taken => [:f4, :io_enq_bits_ghist_new_saw_branch_not_taken]
  port :_f3_io_deq_bits_ghist_new_saw_branch_taken => [:f4, :io_enq_bits_ghist_new_saw_branch_taken]
  port :_f3_io_deq_bits_ghist_ras_idx => [:f4, :io_enq_bits_ghist_ras_idx]
  port :_f3_bpd_resp_io_deq_bits_lhist_0 => [:f4, :io_enq_bits_lhist_0]
  port :_f3_io_deq_bits_xcpt_pf_inst => [:f4, :io_enq_bits_xcpt_pf_if]
  port :_f3_io_deq_bits_xcpt_ae_inst => [:f4, :io_enq_bits_xcpt_ae_if]
  port :f4_io_enq_bits_end_half_valid => [:f4, :io_enq_bits_end_half_valid]
  port :f4_io_enq_bits_end_half_bits => [:f4, :io_enq_bits_end_half_bits]
  port :_f3_bpd_resp_io_deq_bits_meta_0 => [:f4, :io_enq_bits_bpd_meta_0]
  port :f4_io_enq_bits_fsrc => [:f4, :io_enq_bits_fsrc]
  port :_f3_io_deq_bits_tsrc => [:f4, :io_enq_bits_tsrc]
  port :f4_io_deq_ready => [:f4, :io_deq_ready]
  port [:f4, :io_deq_valid] => :_f4_io_deq_valid
  port [:f4, :io_deq_bits_pc] => :_f4_io_deq_bits_pc
  port [:f4, :io_deq_bits_edge_inst_0] => :_f4_io_deq_bits_edge_inst_0
  port [:f4, :io_deq_bits_insts_0] => :_f4_io_deq_bits_insts_0
  port [:f4, :io_deq_bits_insts_1] => :_f4_io_deq_bits_insts_1
  port [:f4, :io_deq_bits_insts_2] => :_f4_io_deq_bits_insts_2
  port [:f4, :io_deq_bits_insts_3] => :_f4_io_deq_bits_insts_3
  port [:f4, :io_deq_bits_exp_insts_0] => :_f4_io_deq_bits_exp_insts_0
  port [:f4, :io_deq_bits_exp_insts_1] => :_f4_io_deq_bits_exp_insts_1
  port [:f4, :io_deq_bits_exp_insts_2] => :_f4_io_deq_bits_exp_insts_2
  port [:f4, :io_deq_bits_exp_insts_3] => :_f4_io_deq_bits_exp_insts_3
  port [:f4, :io_deq_bits_sfbs_0] => :_f4_io_deq_bits_sfbs_0
  port [:f4, :io_deq_bits_sfbs_1] => :_f4_io_deq_bits_sfbs_1
  port [:f4, :io_deq_bits_sfbs_2] => :_f4_io_deq_bits_sfbs_2
  port [:f4, :io_deq_bits_sfbs_3] => :_f4_io_deq_bits_sfbs_3
  port [:f4, :io_deq_bits_shadowed_mask_0] => :_f4_io_deq_bits_shadowed_mask_0
  port [:f4, :io_deq_bits_shadowed_mask_1] => :_f4_io_deq_bits_shadowed_mask_1
  port [:f4, :io_deq_bits_shadowed_mask_2] => :_f4_io_deq_bits_shadowed_mask_2
  port [:f4, :io_deq_bits_shadowed_mask_3] => :_f4_io_deq_bits_shadowed_mask_3
  port [:f4, :io_deq_bits_cfi_idx_valid] => :_f4_io_deq_bits_cfi_idx_valid
  port [:f4, :io_deq_bits_cfi_idx_bits] => :_f4_io_deq_bits_cfi_idx_bits
  port [:f4, :io_deq_bits_cfi_type] => :_f4_io_deq_bits_cfi_type
  port [:f4, :io_deq_bits_cfi_is_call] => :_f4_io_deq_bits_cfi_is_call
  port [:f4, :io_deq_bits_cfi_is_ret] => :_f4_io_deq_bits_cfi_is_ret
  port [:f4, :io_deq_bits_ras_top] => :_f4_io_deq_bits_ras_top
  port [:f4, :io_deq_bits_mask] => :_f4_io_deq_bits_mask
  port [:f4, :io_deq_bits_br_mask] => :_f4_io_deq_bits_br_mask
  port [:f4, :io_deq_bits_ghist_old_history] => :_f4_io_deq_bits_ghist_old_history
  port [:f4, :io_deq_bits_ghist_current_saw_branch_not_taken] => :_f4_io_deq_bits_ghist_current_saw_branch_not_taken
  port [:f4, :io_deq_bits_ghist_new_saw_branch_not_taken] => :_f4_io_deq_bits_ghist_new_saw_branch_not_taken
  port [:f4, :io_deq_bits_ghist_new_saw_branch_taken] => :_f4_io_deq_bits_ghist_new_saw_branch_taken
  port [:f4, :io_deq_bits_ghist_ras_idx] => :_f4_io_deq_bits_ghist_ras_idx
  port [:f4, :io_deq_bits_xcpt_pf_if] => :_f4_io_deq_bits_xcpt_pf_if
  port [:f4, :io_deq_bits_xcpt_ae_if] => :_f4_io_deq_bits_xcpt_ae_if
  port [:f4, :io_deq_bits_bp_debug_if_oh_0] => :_f4_io_deq_bits_bp_debug_if_oh_0
  port [:f4, :io_deq_bits_bp_debug_if_oh_1] => :_f4_io_deq_bits_bp_debug_if_oh_1
  port [:f4, :io_deq_bits_bp_debug_if_oh_2] => :_f4_io_deq_bits_bp_debug_if_oh_2
  port [:f4, :io_deq_bits_bp_debug_if_oh_3] => :_f4_io_deq_bits_bp_debug_if_oh_3
  port [:f4, :io_deq_bits_bp_xcpt_if_oh_0] => :_f4_io_deq_bits_bp_xcpt_if_oh_0
  port [:f4, :io_deq_bits_bp_xcpt_if_oh_1] => :_f4_io_deq_bits_bp_xcpt_if_oh_1
  port [:f4, :io_deq_bits_bp_xcpt_if_oh_2] => :_f4_io_deq_bits_bp_xcpt_if_oh_2
  port [:f4, :io_deq_bits_bp_xcpt_if_oh_3] => :_f4_io_deq_bits_bp_xcpt_if_oh_3
  port [:f4, :io_deq_bits_bpd_meta_0] => :_f4_io_deq_bits_bpd_meta_0
  port [:f4, :io_deq_bits_fsrc] => :_f4_io_deq_bits_fsrc

  instance :fb, FetchBuffer
  port :clock => [:fb, :clock]
  port :reset => [:fb, :reset]
  port [:fb, :io_enq_ready] => :_fb_io_enq_ready
  port :fb_io_enq_valid => [:fb, :io_enq_valid]
  port :_f4_io_deq_bits_pc => [:fb, :io_enq_bits_pc]
  port :_f4_io_deq_bits_edge_inst_0 => [:fb, :io_enq_bits_edge_inst_0]
  port :_f4_io_deq_bits_insts_0 => [:fb, :io_enq_bits_insts_0]
  port :_f4_io_deq_bits_insts_1 => [:fb, :io_enq_bits_insts_1]
  port :_f4_io_deq_bits_insts_2 => [:fb, :io_enq_bits_insts_2]
  port :_f4_io_deq_bits_insts_3 => [:fb, :io_enq_bits_insts_3]
  port :_f4_io_deq_bits_exp_insts_0 => [:fb, :io_enq_bits_exp_insts_0]
  port :_f4_io_deq_bits_exp_insts_1 => [:fb, :io_enq_bits_exp_insts_1]
  port :_f4_io_deq_bits_exp_insts_2 => [:fb, :io_enq_bits_exp_insts_2]
  port :_f4_io_deq_bits_exp_insts_3 => [:fb, :io_enq_bits_exp_insts_3]
  port :_f4_io_deq_bits_shadowed_mask_0 => [:fb, :io_enq_bits_shadowed_mask_0]
  port :_f4_io_deq_bits_shadowed_mask_1 => [:fb, :io_enq_bits_shadowed_mask_1]
  port :_f4_io_deq_bits_shadowed_mask_2 => [:fb, :io_enq_bits_shadowed_mask_2]
  port :_f4_io_deq_bits_shadowed_mask_3 => [:fb, :io_enq_bits_shadowed_mask_3]
  port :_f4_io_deq_bits_cfi_idx_valid => [:fb, :io_enq_bits_cfi_idx_valid]
  port :_f4_io_deq_bits_cfi_idx_bits => [:fb, :io_enq_bits_cfi_idx_bits]
  port :_ftq_io_enq_idx => [:fb, :io_enq_bits_ftq_idx]
  port :_f4_io_deq_bits_mask => [:fb, :io_enq_bits_mask]
  port :_f4_io_deq_bits_xcpt_pf_if => [:fb, :io_enq_bits_xcpt_pf_if]
  port :_f4_io_deq_bits_xcpt_ae_if => [:fb, :io_enq_bits_xcpt_ae_if]
  port :_f4_io_deq_bits_bp_debug_if_oh_0 => [:fb, :io_enq_bits_bp_debug_if_oh_0]
  port :_f4_io_deq_bits_bp_debug_if_oh_1 => [:fb, :io_enq_bits_bp_debug_if_oh_1]
  port :_f4_io_deq_bits_bp_debug_if_oh_2 => [:fb, :io_enq_bits_bp_debug_if_oh_2]
  port :_f4_io_deq_bits_bp_debug_if_oh_3 => [:fb, :io_enq_bits_bp_debug_if_oh_3]
  port :_f4_io_deq_bits_bp_xcpt_if_oh_0 => [:fb, :io_enq_bits_bp_xcpt_if_oh_0]
  port :_f4_io_deq_bits_bp_xcpt_if_oh_1 => [:fb, :io_enq_bits_bp_xcpt_if_oh_1]
  port :_f4_io_deq_bits_bp_xcpt_if_oh_2 => [:fb, :io_enq_bits_bp_xcpt_if_oh_2]
  port :_f4_io_deq_bits_bp_xcpt_if_oh_3 => [:fb, :io_enq_bits_bp_xcpt_if_oh_3]
  port :_f4_io_deq_bits_fsrc => [:fb, :io_enq_bits_fsrc]
  port :io_cpu_fetchpacket_ready => [:fb, :io_deq_ready]
  port [:fb, :io_deq_valid] => :io_cpu_fetchpacket_valid
  port [:fb, :io_deq_bits_uops_0_valid] => :io_cpu_fetchpacket_bits_uops_0_valid
  port [:fb, :io_deq_bits_uops_0_bits_inst] => :io_cpu_fetchpacket_bits_uops_0_bits_inst
  port [:fb, :io_deq_bits_uops_0_bits_debug_inst] => :io_cpu_fetchpacket_bits_uops_0_bits_debug_inst
  port [:fb, :io_deq_bits_uops_0_bits_is_rvc] => :io_cpu_fetchpacket_bits_uops_0_bits_is_rvc
  port [:fb, :io_deq_bits_uops_0_bits_debug_pc] => :io_cpu_fetchpacket_bits_uops_0_bits_debug_pc
  port [:fb, :io_deq_bits_uops_0_bits_is_sfb] => :io_cpu_fetchpacket_bits_uops_0_bits_is_sfb
  port [:fb, :io_deq_bits_uops_0_bits_ftq_idx] => :io_cpu_fetchpacket_bits_uops_0_bits_ftq_idx
  port [:fb, :io_deq_bits_uops_0_bits_edge_inst] => :io_cpu_fetchpacket_bits_uops_0_bits_edge_inst
  port [:fb, :io_deq_bits_uops_0_bits_pc_lob] => :io_cpu_fetchpacket_bits_uops_0_bits_pc_lob
  port [:fb, :io_deq_bits_uops_0_bits_taken] => :io_cpu_fetchpacket_bits_uops_0_bits_taken
  port [:fb, :io_deq_bits_uops_0_bits_xcpt_pf_if] => :io_cpu_fetchpacket_bits_uops_0_bits_xcpt_pf_if
  port [:fb, :io_deq_bits_uops_0_bits_xcpt_ae_if] => :io_cpu_fetchpacket_bits_uops_0_bits_xcpt_ae_if
  port [:fb, :io_deq_bits_uops_0_bits_bp_debug_if] => :io_cpu_fetchpacket_bits_uops_0_bits_bp_debug_if
  port [:fb, :io_deq_bits_uops_0_bits_bp_xcpt_if] => :io_cpu_fetchpacket_bits_uops_0_bits_bp_xcpt_if
  port [:fb, :io_deq_bits_uops_0_bits_debug_fsrc] => :io_cpu_fetchpacket_bits_uops_0_bits_debug_fsrc
  port :f4_clear => [:fb, :io_clear]

  instance :ftq, FetchTargetQueue
  port :clock => [:ftq, :clock]
  port :reset => [:ftq, :reset]
  port [:ftq, :io_enq_ready] => :_ftq_io_enq_ready
  port :ftq_io_enq_valid => [:ftq, :io_enq_valid]
  port :_f4_io_deq_bits_pc => [:ftq, :io_enq_bits_pc]
  port :_f4_io_deq_bits_cfi_idx_valid => [:ftq, :io_enq_bits_cfi_idx_valid]
  port :_f4_io_deq_bits_cfi_idx_bits => [:ftq, :io_enq_bits_cfi_idx_bits]
  port :_f4_io_deq_bits_cfi_type => [:ftq, :io_enq_bits_cfi_type]
  port :_f4_io_deq_bits_cfi_is_call => [:ftq, :io_enq_bits_cfi_is_call]
  port :_f4_io_deq_bits_cfi_is_ret => [:ftq, :io_enq_bits_cfi_is_ret]
  port :_f4_io_deq_bits_ras_top => [:ftq, :io_enq_bits_ras_top]
  port :_f4_io_deq_bits_mask => [:ftq, :io_enq_bits_mask]
  port :_f4_io_deq_bits_br_mask => [:ftq, :io_enq_bits_br_mask]
  port :_f4_io_deq_bits_ghist_old_history => [:ftq, :io_enq_bits_ghist_old_history]
  port :_f4_io_deq_bits_ghist_current_saw_branch_not_taken => [:ftq, :io_enq_bits_ghist_current_saw_branch_not_taken]
  port :_f4_io_deq_bits_ghist_new_saw_branch_not_taken => [:ftq, :io_enq_bits_ghist_new_saw_branch_not_taken]
  port :_f4_io_deq_bits_ghist_new_saw_branch_taken => [:ftq, :io_enq_bits_ghist_new_saw_branch_taken]
  port :_f4_io_deq_bits_ghist_ras_idx => [:ftq, :io_enq_bits_ghist_ras_idx]
  port :_f4_io_deq_bits_bpd_meta_0 => [:ftq, :io_enq_bits_bpd_meta_0]
  port [:ftq, :io_enq_idx] => :_ftq_io_enq_idx
  port :io_cpu_commit_valid => [:ftq, :io_deq_valid]
  port :ftq_io_deq_bits => [:ftq, :io_deq_bits]
  port :io_cpu_get_pc_0_ftq_idx => [:ftq, :io_get_ftq_pc_0_ftq_idx]
  port [:ftq, :io_get_ftq_pc_0_entry_cfi_idx_valid] => :io_cpu_get_pc_0_entry_cfi_idx_valid
  port [:ftq, :io_get_ftq_pc_0_entry_cfi_idx_bits] => :io_cpu_get_pc_0_entry_cfi_idx_bits
  port [:ftq, :io_get_ftq_pc_0_entry_ras_idx] => :io_cpu_get_pc_0_entry_ras_idx
  port [:ftq, :io_get_ftq_pc_0_entry_start_bank] => :io_cpu_get_pc_0_entry_start_bank
  port [:ftq, :io_get_ftq_pc_0_pc] => :io_cpu_get_pc_0_pc
  port [:ftq, :io_get_ftq_pc_0_com_pc] => :io_cpu_get_pc_0_com_pc
  port [:ftq, :io_get_ftq_pc_0_next_val] => :io_cpu_get_pc_0_next_val
  port [:ftq, :io_get_ftq_pc_0_next_pc] => :io_cpu_get_pc_0_next_pc
  port :io_cpu_get_pc_1_ftq_idx => [:ftq, :io_get_ftq_pc_1_ftq_idx]
  port [:ftq, :io_get_ftq_pc_1_entry_cfi_idx_bits] => :io_cpu_get_pc_1_entry_cfi_idx_bits
  port [:ftq, :io_get_ftq_pc_1_entry_br_mask] => :io_cpu_get_pc_1_entry_br_mask
  port [:ftq, :io_get_ftq_pc_1_entry_cfi_is_call] => :io_cpu_get_pc_1_entry_cfi_is_call
  port [:ftq, :io_get_ftq_pc_1_entry_cfi_is_ret] => :io_cpu_get_pc_1_entry_cfi_is_ret
  port [:ftq, :io_get_ftq_pc_1_entry_start_bank] => :io_cpu_get_pc_1_entry_start_bank
  port [:ftq, :io_get_ftq_pc_1_ghist_old_history] => :io_cpu_get_pc_1_ghist_old_history
  port [:ftq, :io_get_ftq_pc_1_ghist_current_saw_branch_not_taken] => :io_cpu_get_pc_1_ghist_current_saw_branch_not_taken
  port [:ftq, :io_get_ftq_pc_1_ghist_new_saw_branch_not_taken] => :io_cpu_get_pc_1_ghist_new_saw_branch_not_taken
  port [:ftq, :io_get_ftq_pc_1_ghist_new_saw_branch_taken] => :io_cpu_get_pc_1_ghist_new_saw_branch_taken
  port [:ftq, :io_get_ftq_pc_1_ghist_ras_idx] => :io_cpu_get_pc_1_ghist_ras_idx
  port [:ftq, :io_get_ftq_pc_1_pc] => :io_cpu_get_pc_1_pc
  port :io_cpu_redirect_val => [:ftq, :io_redirect_valid]
  port :io_cpu_redirect_ftq_idx => [:ftq, :io_redirect_bits]
  port :io_cpu_brupdate_b2_uop_ftq_idx => [:ftq, :io_brupdate_b2_uop_ftq_idx]
  port :io_cpu_brupdate_b2_uop_pc_lob => [:ftq, :io_brupdate_b2_uop_pc_lob]
  port :io_cpu_brupdate_b2_mispredict => [:ftq, :io_brupdate_b2_mispredict]
  port :io_cpu_brupdate_b2_taken => [:ftq, :io_brupdate_b2_taken]
  port [:ftq, :io_bpdupdate_valid] => :_ftq_io_bpdupdate_valid
  port [:ftq, :io_bpdupdate_bits_is_mispredict_update] => :_ftq_io_bpdupdate_bits_is_mispredict_update
  port [:ftq, :io_bpdupdate_bits_is_repair_update] => :_ftq_io_bpdupdate_bits_is_repair_update
  port [:ftq, :io_bpdupdate_bits_pc] => :_ftq_io_bpdupdate_bits_pc
  port [:ftq, :io_bpdupdate_bits_br_mask] => :_ftq_io_bpdupdate_bits_br_mask
  port [:ftq, :io_bpdupdate_bits_cfi_idx_valid] => :_ftq_io_bpdupdate_bits_cfi_idx_valid
  port [:ftq, :io_bpdupdate_bits_cfi_idx_bits] => :_ftq_io_bpdupdate_bits_cfi_idx_bits
  port [:ftq, :io_bpdupdate_bits_cfi_taken] => :_ftq_io_bpdupdate_bits_cfi_taken
  port [:ftq, :io_bpdupdate_bits_cfi_mispredicted] => :_ftq_io_bpdupdate_bits_cfi_mispredicted
  port [:ftq, :io_bpdupdate_bits_cfi_is_br] => :_ftq_io_bpdupdate_bits_cfi_is_br
  port [:ftq, :io_bpdupdate_bits_cfi_is_jal] => :_ftq_io_bpdupdate_bits_cfi_is_jal
  port [:ftq, :io_bpdupdate_bits_ghist_old_history] => :_ftq_io_bpdupdate_bits_ghist_old_history
  port [:ftq, :io_bpdupdate_bits_target] => :_ftq_io_bpdupdate_bits_target
  port [:ftq, :io_bpdupdate_bits_meta_0] => :_ftq_io_bpdupdate_bits_meta_0
  port [:ftq, :io_ras_update] => :_ftq_io_ras_update
  port [:ftq, :io_ras_update_idx] => :_ftq_io_ras_update_idx
  port [:ftq, :io_ras_update_pc] => :_ftq_io_ras_update_pc

  instance :bpd_update_arbiter, Arbiter2BranchPredictionUpdate
  port :_ftq_io_bpdupdate_valid => [:bpd_update_arbiter, :io_in_0_valid]
  port :_ftq_io_bpdupdate_bits_is_mispredict_update => [:bpd_update_arbiter, :io_in_0_bits_is_mispredict_update]
  port :_ftq_io_bpdupdate_bits_is_repair_update => [:bpd_update_arbiter, :io_in_0_bits_is_repair_update]
  port :_ftq_io_bpdupdate_bits_pc => [:bpd_update_arbiter, :io_in_0_bits_pc]
  port :_ftq_io_bpdupdate_bits_br_mask => [:bpd_update_arbiter, :io_in_0_bits_br_mask]
  port :_ftq_io_bpdupdate_bits_cfi_idx_valid => [:bpd_update_arbiter, :io_in_0_bits_cfi_idx_valid]
  port :_ftq_io_bpdupdate_bits_cfi_idx_bits => [:bpd_update_arbiter, :io_in_0_bits_cfi_idx_bits]
  port :_ftq_io_bpdupdate_bits_cfi_taken => [:bpd_update_arbiter, :io_in_0_bits_cfi_taken]
  port :_ftq_io_bpdupdate_bits_cfi_mispredicted => [:bpd_update_arbiter, :io_in_0_bits_cfi_mispredicted]
  port :_ftq_io_bpdupdate_bits_cfi_is_br => [:bpd_update_arbiter, :io_in_0_bits_cfi_is_br]
  port :_ftq_io_bpdupdate_bits_cfi_is_jal => [:bpd_update_arbiter, :io_in_0_bits_cfi_is_jal]
  port :_ftq_io_bpdupdate_bits_ghist_old_history => [:bpd_update_arbiter, :io_in_0_bits_ghist_old_history]
  port :_ftq_io_bpdupdate_bits_target => [:bpd_update_arbiter, :io_in_0_bits_target]
  port :_ftq_io_bpdupdate_bits_meta_0 => [:bpd_update_arbiter, :io_in_0_bits_meta_0]
  port [:bpd_update_arbiter, :io_in_1_ready] => :_bpd_update_arbiter_io_in_1_ready
  port :_f4_btb_corrections_io_deq_valid => [:bpd_update_arbiter, :io_in_1_valid]
  port :_f4_btb_corrections_io_deq_bits_is_mispredict_update => [:bpd_update_arbiter, :io_in_1_bits_is_mispredict_update]
  port :_f4_btb_corrections_io_deq_bits_is_repair_update => [:bpd_update_arbiter, :io_in_1_bits_is_repair_update]
  port :_f4_btb_corrections_io_deq_bits_btb_mispredicts => [:bpd_update_arbiter, :io_in_1_bits_btb_mispredicts]
  port :_f4_btb_corrections_io_deq_bits_pc => [:bpd_update_arbiter, :io_in_1_bits_pc]
  port :_f4_btb_corrections_io_deq_bits_br_mask => [:bpd_update_arbiter, :io_in_1_bits_br_mask]
  port :_f4_btb_corrections_io_deq_bits_cfi_idx_valid => [:bpd_update_arbiter, :io_in_1_bits_cfi_idx_valid]
  port :_f4_btb_corrections_io_deq_bits_cfi_idx_bits => [:bpd_update_arbiter, :io_in_1_bits_cfi_idx_bits]
  port :_f4_btb_corrections_io_deq_bits_cfi_taken => [:bpd_update_arbiter, :io_in_1_bits_cfi_taken]
  port :_f4_btb_corrections_io_deq_bits_cfi_mispredicted => [:bpd_update_arbiter, :io_in_1_bits_cfi_mispredicted]
  port :_f4_btb_corrections_io_deq_bits_cfi_is_br => [:bpd_update_arbiter, :io_in_1_bits_cfi_is_br]
  port :_f4_btb_corrections_io_deq_bits_cfi_is_jal => [:bpd_update_arbiter, :io_in_1_bits_cfi_is_jal]
  port :_f4_btb_corrections_io_deq_bits_ghist_old_history => [:bpd_update_arbiter, :io_in_1_bits_ghist_old_history]
  port :_f4_btb_corrections_io_deq_bits_target => [:bpd_update_arbiter, :io_in_1_bits_target]
  port :_f4_btb_corrections_io_deq_bits_meta_0 => [:bpd_update_arbiter, :io_in_1_bits_meta_0]
  port [:bpd_update_arbiter, :io_out_valid] => :_bpd_update_arbiter_io_out_valid
  port [:bpd_update_arbiter, :io_out_bits_is_mispredict_update] => :_bpd_update_arbiter_io_out_bits_is_mispredict_update
  port [:bpd_update_arbiter, :io_out_bits_is_repair_update] => :_bpd_update_arbiter_io_out_bits_is_repair_update
  port [:bpd_update_arbiter, :io_out_bits_btb_mispredicts] => :_bpd_update_arbiter_io_out_bits_btb_mispredicts
  port [:bpd_update_arbiter, :io_out_bits_pc] => :_bpd_update_arbiter_io_out_bits_pc
  port [:bpd_update_arbiter, :io_out_bits_br_mask] => :_bpd_update_arbiter_io_out_bits_br_mask
  port [:bpd_update_arbiter, :io_out_bits_cfi_idx_valid] => :_bpd_update_arbiter_io_out_bits_cfi_idx_valid
  port [:bpd_update_arbiter, :io_out_bits_cfi_idx_bits] => :_bpd_update_arbiter_io_out_bits_cfi_idx_bits
  port [:bpd_update_arbiter, :io_out_bits_cfi_taken] => :_bpd_update_arbiter_io_out_bits_cfi_taken
  port [:bpd_update_arbiter, :io_out_bits_cfi_mispredicted] => :_bpd_update_arbiter_io_out_bits_cfi_mispredicted
  port [:bpd_update_arbiter, :io_out_bits_cfi_is_br] => :_bpd_update_arbiter_io_out_bits_cfi_is_br
  port [:bpd_update_arbiter, :io_out_bits_cfi_is_jal] => :_bpd_update_arbiter_io_out_bits_cfi_is_jal
  port [:bpd_update_arbiter, :io_out_bits_ghist_old_history] => :_bpd_update_arbiter_io_out_bits_ghist_old_history
  port [:bpd_update_arbiter, :io_out_bits_target] => :_bpd_update_arbiter_io_out_bits_target
  port [:bpd_update_arbiter, :io_out_bits_meta_0] => :_bpd_update_arbiter_io_out_bits_meta_0

  sequential clock: :clock do
    self.REG <= reset
    s1_vpc <= s0_vpc
    _s1_ghist_old_history_1 = mux(_GEN_16, _f2_predicted_ghist_new_history_old_history_T_6, mux(_GEN_5, _f1_predicted_ghist_new_history_old_history_T_6, lit(0, width: 64)))
    _s1_ghist_old_history_2 = mux(_GEN_52, mux(_GEN_12, s2_ghist_old_history, _s1_ghist_old_history_1), _f3_predicted_ghist_new_history_old_history_T_6)
    s1_ghist_old_history <= mux(_GEN_54, _s1_ghist_old_history_2, io_cpu_redirect_ghist_old_history)
    s1_ghist_current_saw_branch_not_taken <= mux(_GEN_54, ((_GEN_52 & _GEN_12) & s2_ghist_current_saw_branch_not_taken), io_cpu_redirect_ghist_current_saw_branch_not_taken)
    s1_ghist_new_saw_branch_not_taken <= mux(_GEN_54, ((_GEN_52 & _GEN_12) & s2_ghist_new_saw_branch_not_taken), io_cpu_redirect_ghist_new_saw_branch_not_taken)
    s1_ghist_new_saw_branch_taken <= mux(_GEN_54, ((_GEN_52 & _GEN_12) & s2_ghist_new_saw_branch_taken), io_cpu_redirect_ghist_new_saw_branch_taken)
    _s1_ghist_ras_idx_3 = mux(_GEN_52, mux((_GEN_12 | _GEN_16), s2_ghist_ras_idx, mux((~_GEN_5), lit(0, width: 5), s1_ghist_ras_idx)), f3_predicted_ghist_ras_idx)
    s1_ghist_ras_idx <= mux(_GEN_54, _s1_ghist_ras_idx_3, io_cpu_redirect_ghist_ras_idx)
    s1_is_replay <= ((((~_GEN_53) & _GEN_52) & _GEN_12) & _s0_is_replay_T)
    s1_is_sfence <= io_cpu_sfence_valid
    _s1_tsrc_4 = mux(_GEN_12, s2_tsrc, mux(_GEN_16, lit(1, width: 2), mux(_GEN_5, lit(0, width: 2), _GEN.replicate(2))))
    s1_tsrc <= mux(_GEN_54, mux(_GEN_52, _s1_tsrc_4, lit(2, width: 2)), lit(3, width: 2))
    tlb_io_sfence_REG_valid <= io_cpu_sfence_valid
    tlb_io_sfence_REG_bits_rs1 <= io_cpu_sfence_bits_rs1
    tlb_io_sfence_REG_bits_rs2 <= io_cpu_sfence_bits_rs2
    tlb_io_sfence_REG_bits_addr <= io_cpu_sfence_bits_addr
    s1_tlb_resp_REG_pf_inst <= s2_tlb_resp_pf_inst
    s1_tlb_resp_REG_gf_inst <= s2_tlb_resp_gf_inst
    s1_tlb_resp_REG_ae_inst <= s2_tlb_resp_ae_inst
    s1_ppc_REG <= s2_ppc
    s2_vpc <= s1_vpc
    s2_ghist_old_history <= mux(_GEN_57, mux(_GEN_56, s1_ghist_old_history, _f2_predicted_ghist_new_history_old_history_T_6), _f3_predicted_ghist_new_history_old_history_T_6)
    s2_ghist_current_saw_branch_not_taken <= ((_GEN_57 & _GEN_56) & s1_ghist_current_saw_branch_not_taken)
    s2_ghist_new_saw_branch_not_taken <= ((_GEN_57 & _GEN_56) & s1_ghist_new_saw_branch_not_taken)
    s2_ghist_new_saw_branch_taken <= ((_GEN_57 & _GEN_56) & s1_ghist_new_saw_branch_taken)
    s2_ghist_ras_idx <= mux(_GEN_57, mux(_GEN_56, s1_ghist_ras_idx, s2_ghist_ras_idx), f3_predicted_ghist_ras_idx)
    s2_ppc <= s1_ppc
    s2_tsrc <= s1_tsrc
    s2_tlb_resp_pf_inst <= s1_tlb_resp_pf_inst
    s2_tlb_resp_gf_inst <= (s1_is_replay & s1_tlb_resp_REG_gf_inst)
    s2_tlb_resp_ae_inst <= s1_tlb_resp_ae_inst
    s2_tlb_miss <= s1_tlb_miss
    s2_is_replay_REG <= s1_is_replay
    f3_bpd_resp_io_enq_valid_REG <= _f3_io_enq_ready
    f3_prev_half <= mux(_f4_btb_corrections_io_enq_valid_T, _f3_io_deq_bits_data[63..48], f3_prev_half)
    s1_valid <= mux(reset, lit(0, width: 1), s0_valid)
    s2_valid <= mux(reset, lit(0, width: 1), (s1_valid & (~f1_clear)))
    ras_read_idx <= mux(reset, lit(0, width: 5), mux(_GEN_18, f3_io_enq_bits_ghist_ras_idx, ras_read_idx))
    _f3_prev_is_half_5 = mux(_GEN_45, ((~(((_f3_predicted_target_T | f3_redirects_2) | f3_redirects_3) | f4_clear)) & _GEN_55), ((~f4_clear) & _GEN_55))
    f3_prev_is_half <= mux(reset, lit(0, width: 1), (_GEN_54 & _f3_prev_is_half_5))
  end

  behavior do
    _GEN <= (self.REG & (~reset))
    s1_tlb_miss <= ((~s1_is_replay) & _tlb_io_resp_miss)
    s1_tlb_resp_pf_inst <= mux(s1_is_replay, s1_tlb_resp_REG_pf_inst, _tlb_io_resp_pf_inst)
    s1_tlb_resp_ae_inst <= mux(s1_is_replay, s1_tlb_resp_REG_ae_inst, _tlb_io_resp_ae_inst)
    s1_ppc <= mux(s1_is_replay, s1_ppc_REG, _tlb_io_resp_paddr)
    f1_mask <= (lit(15, width: 7) << s1_vpc[2..1])
    _f1_redirects_0_6 = (_bpd_io_resp_f1_preds_0_is_jal | (_bpd_io_resp_f1_preds_0_is_br & _bpd_io_resp_f1_preds_0_taken))
    f1_redirects_0 <= (((s1_valid & f1_mask[0]) & _bpd_io_resp_f1_preds_0_predicted_pc_valid) & _f1_redirects_0_6)
    _f1_redirects_1_7 = (_bpd_io_resp_f1_preds_1_is_jal | (_bpd_io_resp_f1_preds_1_is_br & _bpd_io_resp_f1_preds_1_taken))
    f1_redirects_1 <= (((s1_valid & f1_mask[1]) & _bpd_io_resp_f1_preds_1_predicted_pc_valid) & _f1_redirects_1_7)
    _f1_redirects_2_8 = (_bpd_io_resp_f1_preds_2_is_jal | (_bpd_io_resp_f1_preds_2_is_br & _bpd_io_resp_f1_preds_2_taken))
    f1_redirects_2 <= (((s1_valid & f1_mask[2]) & _bpd_io_resp_f1_preds_2_predicted_pc_valid) & _f1_redirects_2_8)
    f1_redirect_idx <= mux(f1_redirects_0, lit(0, width: 2), mux(f1_redirects_1, lit(1, width: 2), cat(lit(1, width: 1), (~f1_redirects_2))))
    _f1_do_redirect_9 = (_bpd_io_resp_f1_preds_3_is_jal | (_bpd_io_resp_f1_preds_3_is_br & _bpd_io_resp_f1_preds_3_taken))
    f1_do_redirect <= (((f1_redirects_0 | f1_redirects_1) | f1_redirects_2) | (((s1_valid & f1_mask[3]) & _bpd_io_resp_f1_preds_3_predicted_pc_valid) & _f1_do_redirect_9))
    _GEN_0 <= cat(
      _bpd_io_resp_f1_preds_3_predicted_pc_bits, _bpd_io_resp_f1_preds_2_predicted_pc_bits,
      _bpd_io_resp_f1_preds_1_predicted_pc_bits, _bpd_io_resp_f1_preds_0_predicted_pc_bits
    )
    _GEN_1 <= cat(
      _bpd_io_resp_f1_preds_3_taken, _bpd_io_resp_f1_preds_2_taken, _bpd_io_resp_f1_preds_1_taken,
      _bpd_io_resp_f1_preds_0_taken
    )
    _GEN_2 <= cat(
      _bpd_io_resp_f1_preds_3_is_br, _bpd_io_resp_f1_preds_2_is_br, _bpd_io_resp_f1_preds_1_is_br,
      _bpd_io_resp_f1_preds_0_is_br
    )
    f1_predicted_ghist_cfi_idx_oh <= (lit(1, width: 4) << f1_redirect_idx)
    _GEN_3 <= (f1_predicted_ghist_cfi_idx_oh[2..0] | f1_predicted_ghist_cfi_idx_oh[3..1])
    _GEN_4 <= (_GEN_3[1..0] | f1_predicted_ghist_cfi_idx_oh[3..2])
    _f1_predicted_ghist_new_history_old_history_T <= (((_GEN_2 >> f1_redirect_idx)[0] & (_GEN_1 >> f1_redirect_idx)[0]) & f1_do_redirect)
    __f1_predicted_ghist_new_history_old_history_t_6_10 = cat(
      (_bpd_io_resp_f1_preds_3_is_br & _bpd_io_resp_f1_preds_3_predicted_pc_valid),
      (_bpd_io_resp_f1_preds_2_is_br & _bpd_io_resp_f1_preds_2_predicted_pc_valid),
      (_bpd_io_resp_f1_preds_1_is_br & _bpd_io_resp_f1_preds_1_predicted_pc_valid),
      (_bpd_io_resp_f1_preds_0_is_br & _bpd_io_resp_f1_preds_0_predicted_pc_valid)
    )
    __f1_predicted_ghist_new_history_old_history_t_6_11 = cat(
      reduce_and(f1_redirect_idx), _GEN_3[2], _GEN_4[1], (_GEN_4[0] | reduce_and(f1_redirect_idx))
    )
    __f1_predicted_ghist_new_history_old_history_t_6_12 = mux(_f1_predicted_ghist_new_history_old_history_T, f1_predicted_ghist_cfi_idx_oh, lit(0, width: 4))
    __f1_predicted_ghist_new_history_old_history_t_6_13 = (__f1_predicted_ghist_new_history_old_history_t_6_11 & (~__f1_predicted_ghist_new_history_old_history_t_6_12))
    __f1_predicted_ghist_new_history_old_history_t_6_14 = ((f1_mask[3..0] & __f1_predicted_ghist_new_history_old_history_t_6_10) & mux(f1_do_redirect, __f1_predicted_ghist_new_history_old_history_t_6_13, lit(15, width: 4)))
    __f1_predicted_ghist_new_history_old_history_t_6_15 = (reduce_or(__f1_predicted_ghist_new_history_old_history_t_6_14) | s1_ghist_current_saw_branch_not_taken)
    __f1_predicted_ghist_new_history_old_history_t_6_16 = mux(__f1_predicted_ghist_new_history_old_history_t_6_15, cat(s1_ghist_old_history[62..0], lit(0, width: 1)), s1_ghist_old_history)
    _f1_predicted_ghist_new_history_old_history_T_6 <= mux(_f1_predicted_ghist_new_history_old_history_T, cat(s1_ghist_old_history[62..0], lit(1, width: 1)), __f1_predicted_ghist_new_history_old_history_t_6_16)
    _GEN_5 <= (s1_valid & (~s1_tlb_miss))
    s2_is_replay <= (s2_is_replay_REG & s2_valid)
    _f3_io_enq_valid_T_2 <= (s2_tlb_resp_ae_inst | s2_tlb_resp_pf_inst)
    s2_xcpt <= ((s2_valid & _f3_io_enq_valid_T_2) & (~s2_is_replay))
    _GEN_6 <= cat(lit(0, width: 5), s2_vpc[2..1])
    f2_mask <= (lit(15, width: 7) << _GEN_6)
    _f2_redirects_0_17 = (_bpd_io_resp_f2_preds_0_is_jal | (_bpd_io_resp_f2_preds_0_is_br & _bpd_io_resp_f2_preds_0_taken))
    f2_redirects_0 <= (((s2_valid & f2_mask[0]) & _bpd_io_resp_f2_preds_0_predicted_pc_valid) & _f2_redirects_0_17)
    _f2_redirects_1_18 = (_bpd_io_resp_f2_preds_1_is_jal | (_bpd_io_resp_f2_preds_1_is_br & _bpd_io_resp_f2_preds_1_taken))
    f2_redirects_1 <= (((s2_valid & f2_mask[1]) & _bpd_io_resp_f2_preds_1_predicted_pc_valid) & _f2_redirects_1_18)
    _f2_redirects_2_19 = (_bpd_io_resp_f2_preds_2_is_jal | (_bpd_io_resp_f2_preds_2_is_br & _bpd_io_resp_f2_preds_2_taken))
    f2_redirects_2 <= (((s2_valid & f2_mask[2]) & _bpd_io_resp_f2_preds_2_predicted_pc_valid) & _f2_redirects_2_19)
    f2_redirect_idx <= mux(f2_redirects_0, lit(0, width: 2), mux(f2_redirects_1, lit(1, width: 2), cat(lit(1, width: 1), (~f2_redirects_2))))
    _f2_do_redirect_20 = (_bpd_io_resp_f2_preds_3_is_jal | (_bpd_io_resp_f2_preds_3_is_br & _bpd_io_resp_f2_preds_3_taken))
    f2_do_redirect <= (((f2_redirects_0 | f2_redirects_1) | f2_redirects_2) | (((s2_valid & f2_mask[3]) & _bpd_io_resp_f2_preds_3_predicted_pc_valid) & _f2_do_redirect_20))
    _GEN_7 <= cat(
      _bpd_io_resp_f2_preds_3_predicted_pc_bits, _bpd_io_resp_f2_preds_2_predicted_pc_bits,
      _bpd_io_resp_f2_preds_1_predicted_pc_bits, _bpd_io_resp_f2_preds_0_predicted_pc_bits
    )
    f2_predicted_target <= mux(f2_do_redirect, (_GEN_7 >> (f2_redirect_idx.resize(9) * lit(40, width: 9)).resize(9))[39..0], (cat(s2_vpc[39..3], lit(0, width: 3)) + lit(8, width: 40)).resize(40))
    _GEN_8 <= cat(
      _bpd_io_resp_f2_preds_3_taken, _bpd_io_resp_f2_preds_2_taken, _bpd_io_resp_f2_preds_1_taken,
      _bpd_io_resp_f2_preds_0_taken
    )
    _GEN_9 <= cat(
      _bpd_io_resp_f2_preds_3_is_br, _bpd_io_resp_f2_preds_2_is_br, _bpd_io_resp_f2_preds_1_is_br,
      _bpd_io_resp_f2_preds_0_is_br
    )
    f2_predicted_ghist_cfi_idx_oh <= (lit(1, width: 4) << f2_redirect_idx)
    _GEN_10 <= (f2_predicted_ghist_cfi_idx_oh[2..0] | f2_predicted_ghist_cfi_idx_oh[3..1])
    _GEN_11 <= (_GEN_10[1..0] | f2_predicted_ghist_cfi_idx_oh[3..2])
    _f2_predicted_ghist_new_history_old_history_T <= (((_GEN_9 >> f2_redirect_idx)[0] & (_GEN_8 >> f2_redirect_idx)[0]) & f2_do_redirect)
    __f2_predicted_ghist_new_history_old_history_t_6_21 = cat(
      (_bpd_io_resp_f2_preds_3_is_br & _bpd_io_resp_f2_preds_3_predicted_pc_valid),
      (_bpd_io_resp_f2_preds_2_is_br & _bpd_io_resp_f2_preds_2_predicted_pc_valid),
      (_bpd_io_resp_f2_preds_1_is_br & _bpd_io_resp_f2_preds_1_predicted_pc_valid),
      (_bpd_io_resp_f2_preds_0_is_br & _bpd_io_resp_f2_preds_0_predicted_pc_valid)
    )
    __f2_predicted_ghist_new_history_old_history_t_6_22 = cat(
      reduce_and(f2_redirect_idx), _GEN_10[2], _GEN_11[1], (_GEN_11[0] | reduce_and(f2_redirect_idx))
    )
    __f2_predicted_ghist_new_history_old_history_t_6_23 = mux(_f2_predicted_ghist_new_history_old_history_T, f2_predicted_ghist_cfi_idx_oh, lit(0, width: 4))
    __f2_predicted_ghist_new_history_old_history_t_6_24 = (__f2_predicted_ghist_new_history_old_history_t_6_22 & (~__f2_predicted_ghist_new_history_old_history_t_6_23))
    __f2_predicted_ghist_new_history_old_history_t_6_25 = ((f2_mask[3..0] & __f2_predicted_ghist_new_history_old_history_t_6_21) & mux(f2_do_redirect, __f2_predicted_ghist_new_history_old_history_t_6_24, lit(15, width: 4)))
    __f2_predicted_ghist_new_history_old_history_t_6_26 = (reduce_or(__f2_predicted_ghist_new_history_old_history_t_6_25) | s2_ghist_current_saw_branch_not_taken)
    __f2_predicted_ghist_new_history_old_history_t_6_27 = mux(__f2_predicted_ghist_new_history_old_history_t_6_26, cat(s2_ghist_old_history[62..0], lit(0, width: 1)), s2_ghist_old_history)
    _f2_predicted_ghist_new_history_old_history_T_6 <= mux(_f2_predicted_ghist_new_history_old_history_T, cat(s2_ghist_old_history[62..0], lit(1, width: 1)), __f2_predicted_ghist_new_history_old_history_t_6_27)
    __f2_correct_f1_ghist_t_4_28 = ((s1_ghist_old_history == _f2_predicted_ghist_new_history_old_history_T_6) & (~s1_ghist_new_saw_branch_not_taken))
    _f2_correct_f1_ghist_T_4 <= (__f2_correct_f1_ghist_t_4_28 & (~s1_ghist_new_saw_branch_taken))
    _s0_is_replay_T <= (s2_valid & _icache_io_resp_valid)
    _GEN_12 <= ((s2_valid & (~_icache_io_resp_valid)) | (_s0_is_replay_T & (~_f3_io_enq_ready)))
    _GEN_13 <= (s2_valid & _f3_io_enq_ready)
    _GEN_14 <= ((s1_valid & ((s1_vpc != f2_predicted_target) | (~_f2_correct_f1_ghist_T_4))) | (~s1_valid))
    _GEN_15 <= (_GEN_13 & _GEN_14)
    _GEN_16 <= (_GEN_13 & _GEN_14)
    _GEN_17 <= (reset | f4_clear)
    f3_io_enq_valid <= ((s2_valid & (~f2_clear)) & (_icache_io_resp_valid | (_f3_io_enq_valid_T_2 & (~s2_tlb_miss))))
    _f3_io_enq_bits_mask_T <= (lit(15, width: 7) << _GEN_6)
    _GEN_18 <= (_f3_io_enq_ready & f3_io_enq_valid)
    f3_bpd_resp_io_enq_valid <= (_f3_io_deq_valid & f3_bpd_resp_io_enq_valid_REG)
    f4_io_enq_bits_br_mask <= cat(f3_br_mask_3, f3_br_mask_2, f3_br_mask_1, f3_br_mask_0)
    inst0 <= cat(_f3_io_deq_bits_data[15..0], f3_prev_half)
    exp_inst0 <= mux(_exp_inst0_rvc_exp_io_rvc, _exp_inst0_rvc_exp_io_out_bits, inst0)
    exp_inst1 <= mux(_exp_inst1_rvc_exp_io_rvc, _exp_inst1_rvc_exp_io_out_bits, _f3_io_deq_bits_data[31..0])
    _GEN_19 <= cat(_f3_io_deq_bits_pc[39..3], lit(0, width: 3))
    bank_insts_0 <= mux(f3_prev_is_half, inst0, _f3_io_deq_bits_data[31..0])
    brsigs_cfi_type <= mux(f3_prev_is_half, _bpd_decoder0_io_out_cfi_type, _bpd_decoder1_io_out_cfi_type)
    brsigs_target <= mux(f3_prev_is_half, _bpd_decoder0_io_out_target, _bpd_decoder1_io_out_target)
    f3_mask_0 <= (_f3_io_deq_valid & _f3_io_deq_bits_mask[0])
    _f3_redirects_0_T_1 <= (brsigs_cfi_type == lit(3, width: 3))
    _f3_redirects_0_T <= (brsigs_cfi_type == lit(2, width: 3))
    f3_btb_mispredicts_0 <= ((_f3_redirects_0_T & _f3_bpd_resp_io_deq_bits_preds_0_predicted_pc_valid) & (_f3_bpd_resp_io_deq_bits_preds_0_predicted_pc_bits != brsigs_target))
    __offset_from_aligned_pc_t_4_29 = mux(f3_prev_is_half, _bpd_decoder0_io_out_sfb_offset_bits, _bpd_decoder1_io_out_sfb_offset_bits)
    _offset_from_aligned_pc_T_4 <= (cat(lit(0, width: 1), __offset_from_aligned_pc_t_4_29) - cat(lit(0, width: 5), f3_prev_is_half, lit(0, width: 1)))
    _upper_mask_T_1 <= (lit(1, width: 16) << _offset_from_aligned_pc_T_4[4..1])
    _GEN_20 <= (_offset_from_aligned_pc_T_4[4..1] == lit(0, width: 4))
    _GEN_21 <= (_upper_mask_T_1[6..1] | _upper_mask_T_1[5..0])
    _GEN_22 <= (_upper_mask_T_1[4..1] | _upper_mask_T_1[3..0])
    _GEN_23 <= ((_GEN_22[3..2] | _upper_mask_T_1[2..1]) | _upper_mask_T_1[1..0])
    _s0_valid_T_11 <= (_f3_io_deq_bits_xcpt_pf_inst | _f3_io_deq_bits_xcpt_ae_inst)
    _f3_br_mask_0_T <= (brsigs_cfi_type == lit(1, width: 3))
    _f3_redirects_0_30 = ((_f3_redirects_0_T | _f3_redirects_0_T_1) | (_f3_br_mask_0_T & _f3_bpd_resp_io_deq_bits_preds_0_taken))
    f3_redirects_0 <= (f3_mask_0 & _f3_redirects_0_30)
    f3_br_mask_0 <= (f3_mask_0 & _f3_br_mask_0_T)
    exp_inst <= mux(_exp_inst_rvc_exp_io_rvc, _exp_inst_rvc_exp_io_out_bits, inst)
    inst <= _f3_io_deq_bits_data[47..16]
    valid_1 <= (f3_prev_is_half | (~((_f3_io_deq_valid & _f3_io_deq_bits_mask[0]) & reduce_and(bank_insts_0[1..0]))))
    f3_mask_1 <= (((_f3_io_deq_valid & _f3_io_deq_bits_mask[1]) & valid_1) & (~f3_redirects_0))
    _f3_redirects_1_T_1 <= (_bpd_decoder_io_out_cfi_type == lit(3, width: 3))
    _f3_redirects_1_T <= (_bpd_decoder_io_out_cfi_type == lit(2, width: 3))
    f3_btb_mispredicts_1 <= (((_f3_redirects_1_T & valid_1) & _f3_bpd_resp_io_deq_bits_preds_1_predicted_pc_valid) & (_f3_bpd_resp_io_deq_bits_preds_1_predicted_pc_bits != _bpd_decoder_io_out_target))
    _offset_from_aligned_pc_T_5 <= (cat(lit(0, width: 1), _bpd_decoder_io_out_sfb_offset_bits) + lit(2, width: 7)).resize(7)
    _upper_mask_T_5 <= (lit(1, width: 16) << _offset_from_aligned_pc_T_5[4..1])
    _GEN_24 <= (_offset_from_aligned_pc_T_5[4..1] == lit(0, width: 4))
    _GEN_25 <= (_upper_mask_T_5[6..1] | _upper_mask_T_5[5..0])
    _GEN_26 <= (_upper_mask_T_5[4..1] | _upper_mask_T_5[3..0])
    _GEN_27 <= ((_GEN_26[3..2] | _upper_mask_T_5[2..1]) | _upper_mask_T_5[1..0])
    _f3_br_mask_1_T <= (_bpd_decoder_io_out_cfi_type == lit(1, width: 3))
    _f3_redirects_1_31 = ((_f3_redirects_1_T | _f3_redirects_1_T_1) | (_f3_br_mask_1_T & _f3_bpd_resp_io_deq_bits_preds_1_taken))
    f3_redirects_1 <= (f3_mask_1 & _f3_redirects_1_31)
    f3_br_mask_1 <= (f3_mask_1 & _f3_br_mask_1_T)
    _GEN_28 <= (f3_redirects_0 | f3_redirects_1)
    exp_inst_1 <= mux(_exp_inst_rvc_exp_1_io_rvc, _exp_inst_rvc_exp_1_io_out_bits, inst_1)
    inst_1 <= _f3_io_deq_bits_data[63..32]
    _valid_T_9 <= ((((_f3_io_deq_valid & _f3_io_deq_bits_mask[1]) & valid_1) & (~f3_redirects_0)) & reduce_and(_f3_io_deq_bits_data[17..16]))
    bank_mask_2 <= (((_f3_io_deq_valid & _f3_io_deq_bits_mask[2]) & (~_valid_T_9)) & (~_GEN_28))
    f3_mask_2 <= (((_f3_io_deq_valid & _f3_io_deq_bits_mask[2]) & (~_valid_T_9)) & (~_GEN_28))
    _f3_redirects_2_T_1 <= (_bpd_decoder_1_io_out_cfi_type == lit(3, width: 3))
    _f3_redirects_2_T <= (_bpd_decoder_1_io_out_cfi_type == lit(2, width: 3))
    f3_btb_mispredicts_2 <= (((_f3_redirects_2_T & (~_valid_T_9)) & _f3_bpd_resp_io_deq_bits_preds_2_predicted_pc_valid) & (_f3_bpd_resp_io_deq_bits_preds_2_predicted_pc_bits != _bpd_decoder_1_io_out_target))
    _offset_from_aligned_pc_T_10 <= (cat(lit(0, width: 1), _bpd_decoder_1_io_out_sfb_offset_bits) + lit(4, width: 7)).resize(7)
    _upper_mask_T_9 <= (lit(1, width: 16) << _offset_from_aligned_pc_T_10[4..1])
    _GEN_29 <= (_offset_from_aligned_pc_T_10[4..1] == lit(0, width: 4))
    _GEN_30 <= (_upper_mask_T_9[6..1] | _upper_mask_T_9[5..0])
    _GEN_31 <= (_upper_mask_T_9[4..1] | _upper_mask_T_9[3..0])
    _GEN_32 <= ((_GEN_31[3..2] | _upper_mask_T_9[2..1]) | _upper_mask_T_9[1..0])
    _f3_br_mask_2_T <= (_bpd_decoder_1_io_out_cfi_type == lit(1, width: 3))
    _f3_redirects_2_32 = ((_f3_redirects_2_T | _f3_redirects_2_T_1) | (_f3_br_mask_2_T & _f3_bpd_resp_io_deq_bits_preds_2_taken))
    f3_redirects_2 <= (f3_mask_2 & _f3_redirects_2_32)
    f3_br_mask_2 <= (f3_mask_2 & _f3_br_mask_2_T)
    exp_inst_2 <= mux(_exp_inst_rvc_exp_2_io_rvc, _exp_inst_rvc_exp_2_io_out_bits, inst_2)
    inst_2 <= cat(lit(0, width: 16), _f3_io_deq_bits_data[63..48])
    _valid_T_18 <= ((bank_mask_2 & reduce_and(_f3_io_deq_bits_data[33..32])) | reduce_and(_f3_io_deq_bits_data[49..48]))
    f3_mask_3 <= (((_f3_io_deq_valid & _f3_io_deq_bits_mask[3]) & (~_valid_T_18)) & (~(_GEN_28 | f3_redirects_2)))
    _f3_redirects_3_T_1 <= (_bpd_decoder_2_io_out_cfi_type == lit(3, width: 3))
    _f3_redirects_3_T <= (_bpd_decoder_2_io_out_cfi_type == lit(2, width: 3))
    f3_btb_mispredicts_3 <= (((_f3_redirects_3_T & (~_valid_T_18)) & _f3_bpd_resp_io_deq_bits_preds_3_predicted_pc_valid) & (_f3_bpd_resp_io_deq_bits_preds_3_predicted_pc_bits != _bpd_decoder_2_io_out_target))
    _offset_from_aligned_pc_T_15 <= (cat(lit(0, width: 1), _bpd_decoder_2_io_out_sfb_offset_bits) + lit(6, width: 7)).resize(7)
    _upper_mask_T_13 <= (lit(1, width: 16) << _offset_from_aligned_pc_T_15[4..1])
    _GEN_33 <= (_offset_from_aligned_pc_T_15[4..1] == lit(0, width: 4))
    _GEN_34 <= (_upper_mask_T_13[6..1] | _upper_mask_T_13[5..0])
    _GEN_35 <= (_upper_mask_T_13[4..1] | _upper_mask_T_13[3..0])
    _GEN_36 <= ((_GEN_35[3..2] | _upper_mask_T_13[2..1]) | _upper_mask_T_13[1..0])
    _f3_br_mask_3_T <= (_bpd_decoder_2_io_out_cfi_type == lit(1, width: 3))
    _f3_redirects_3_33 = ((_f3_redirects_3_T | _f3_redirects_3_T_1) | (_f3_br_mask_3_T & _f3_bpd_resp_io_deq_bits_preds_3_taken))
    f3_redirects_3 <= (f3_mask_3 & _f3_redirects_3_33)
    f3_br_mask_3 <= (f3_mask_3 & _f3_br_mask_3_T)
    f4_io_enq_bits_end_half_valid <= ((~(bank_mask_2 & reduce_and(_f3_io_deq_bits_data[33..32]))) & reduce_and(_f3_io_deq_bits_data[49..48]))
    _GEN_37 <= cat(
      _bpd_decoder_2_io_out_cfi_type, _bpd_decoder_1_io_out_cfi_type, _bpd_decoder_io_out_cfi_type,
      brsigs_cfi_type
    )
    _GEN_38 <= cat(
      _bpd_decoder_2_io_out_is_call, _bpd_decoder_1_io_out_is_call, _bpd_decoder_io_out_is_call,
      mux(f3_prev_is_half, _bpd_decoder0_io_out_is_call, _bpd_decoder1_io_out_is_call)
    )
    f4_io_enq_bits_cfi_is_call <= (_GEN_38 >> f4_io_enq_bits_cfi_idx_bits)[0]
    _GEN_39 <= cat(
      _bpd_decoder_2_io_out_is_ret, _bpd_decoder_1_io_out_is_ret, _bpd_decoder_io_out_is_ret,
      mux(f3_prev_is_half, _bpd_decoder0_io_out_is_ret, _bpd_decoder1_io_out_is_ret)
    )
    f4_io_enq_bits_cfi_is_ret <= (_GEN_39 >> f4_io_enq_bits_cfi_idx_bits)[0]
    _GEN_40 <= cat(
      reduce_and(_f3_io_deq_bits_data[49..48]), reduce_and(_f3_io_deq_bits_data[33..32]),
      reduce_and(_f3_io_deq_bits_data[17..16]), (reduce_and(bank_insts_0[1..0]) & (~f3_prev_is_half))
    )
    f4_io_enq_bits_cfi_npc_plus4 <= (_GEN_40 >> f4_io_enq_bits_cfi_idx_bits)[0]
    _f4_btb_corrections_io_enq_valid_T <= (_f4_io_enq_ready & _f3_io_deq_valid)
    _f3_predicted_target_T <= (f3_redirects_0 | f3_redirects_1)
    f4_io_enq_bits_cfi_idx_valid <= ((_f3_predicted_target_T | f3_redirects_2) | f3_redirects_3)
    _f3_predicted_target_T_5 <= cat(lit(1, width: 1), (~f3_redirects_2))
    f4_io_enq_bits_cfi_idx_bits <= mux(f3_redirects_0, lit(0, width: 2), mux(f3_redirects_1, lit(1, width: 2), _f3_predicted_target_T_5))
    __gen_41_34 = mux(_f3_redirects_3_T_1, _f3_bpd_resp_io_deq_bits_preds_3_predicted_pc_bits, _bpd_decoder_2_io_out_target)
    __gen_41_35 = mux(_f3_redirects_2_T_1, _f3_bpd_resp_io_deq_bits_preds_2_predicted_pc_bits, _bpd_decoder_1_io_out_target)
    __gen_41_36 = mux(_f3_redirects_1_T_1, _f3_bpd_resp_io_deq_bits_preds_1_predicted_pc_bits, _bpd_decoder_io_out_target)
    _GEN_41 <= cat(
      __gen_41_34, __gen_41_35, __gen_41_36,
      mux(_f3_redirects_0_T_1, _f3_bpd_resp_io_deq_bits_preds_0_predicted_pc_bits, brsigs_target)
    )
    _f3_predicted_target_37 = mux(f3_redirects_0, lit(0, width: 2), mux(f3_redirects_1, lit(1, width: 2), _f3_predicted_target_T_5))
    _f3_predicted_target_38 = mux(f4_io_enq_bits_cfi_is_ret, _ras_io_read_addr, (_GEN_41 >> (_f3_predicted_target_37.resize(9) * lit(40, width: 9)).resize(9))[39..0])
    f3_predicted_target <= mux(((_f3_predicted_target_T | f3_redirects_2) | f3_redirects_3), _f3_predicted_target_38, (_GEN_19 + lit(8, width: 40)).resize(40))
    _GEN_42 <= cat(lit(0, width: 2), f4_io_enq_bits_cfi_idx_bits)
    _f3_predicted_ghist_T <= (f4_io_enq_bits_br_mask >> _GEN_42)
    f3_predicted_ghist_cfi_idx_oh <= (lit(1, width: 4) << _GEN_42)
    _GEN_43 <= (f3_predicted_ghist_cfi_idx_oh[2..0] | f3_predicted_ghist_cfi_idx_oh[3..1])
    _GEN_44 <= (_GEN_43[1..0] | f3_predicted_ghist_cfi_idx_oh[3..2])
    _f3_predicted_ghist_new_history_old_history_T <= (_f3_predicted_ghist_T[0] & f4_io_enq_bits_cfi_idx_valid)
    __f3_predicted_ghist_new_history_old_history_t_6_39 = cat(
      reduce_and(f4_io_enq_bits_cfi_idx_bits), _GEN_43[2], _GEN_44[1],
      (_GEN_44[0] | reduce_and(f4_io_enq_bits_cfi_idx_bits))
    )
    __f3_predicted_ghist_new_history_old_history_t_6_40 = mux(_f3_predicted_ghist_new_history_old_history_T, f3_predicted_ghist_cfi_idx_oh, lit(0, width: 4))
    __f3_predicted_ghist_new_history_old_history_t_6_41 = (__f3_predicted_ghist_new_history_old_history_t_6_39 & (~__f3_predicted_ghist_new_history_old_history_t_6_40))
    __f3_predicted_ghist_new_history_old_history_t_6_42 = mux(f4_io_enq_bits_cfi_idx_valid, __f3_predicted_ghist_new_history_old_history_t_6_41, lit(15, width: 4))
    __f3_predicted_ghist_new_history_old_history_t_6_43 = (reduce_or((f4_io_enq_bits_br_mask & __f3_predicted_ghist_new_history_old_history_t_6_42)) | _f3_io_deq_bits_ghist_current_saw_branch_not_taken)
    __f3_predicted_ghist_new_history_old_history_t_6_44 = mux(__f3_predicted_ghist_new_history_old_history_t_6_43, cat(_f3_io_deq_bits_ghist_old_history[62..0], lit(0, width: 1)), _f3_io_deq_bits_ghist_old_history)
    _f3_predicted_ghist_new_history_old_history_T_6 <= mux(_f3_predicted_ghist_new_history_old_history_T, cat(_f3_io_deq_bits_ghist_old_history[62..0], lit(1, width: 1)), __f3_predicted_ghist_new_history_old_history_t_6_44)
    _f3_predicted_ghist_new_history_ras_idx_T <= (f4_io_enq_bits_cfi_idx_valid & f4_io_enq_bits_cfi_is_call)
    _ras_io_write_idx_T <= (_f3_io_deq_bits_ghist_ras_idx + lit(1, width: 5)).resize(5)
    _f3_predicted_ghist_ras_idx_45 = mux((f4_io_enq_bits_cfi_idx_valid & f4_io_enq_bits_cfi_is_ret), (_f3_io_deq_bits_ghist_ras_idx - lit(1, width: 5)), _f3_io_deq_bits_ghist_ras_idx)
    f3_predicted_ghist_ras_idx <= mux(_f3_predicted_ghist_new_history_ras_idx_T, _ras_io_write_idx_T, _f3_predicted_ghist_ras_idx_45)
    __f3_correct_f1_ghist_t_4_46 = ((s1_ghist_old_history == _f3_predicted_ghist_new_history_old_history_T_6) & (~s1_ghist_new_saw_branch_not_taken))
    _f3_correct_f1_ghist_T_4 <= (__f3_correct_f1_ghist_t_4_46 & (~s1_ghist_new_saw_branch_taken))
    __f3_correct_f2_ghist_t_4_47 = ((s2_ghist_old_history == _f3_predicted_ghist_new_history_old_history_T_6) & (~s2_ghist_new_saw_branch_not_taken))
    _f3_correct_f2_ghist_T_4 <= (__f3_correct_f2_ghist_t_4_47 & (~s2_ghist_new_saw_branch_taken))
    _GEN_45 <= (_f3_io_deq_valid & _f4_io_enq_ready)
    _GEN_46 <= ((s2_valid & (s2_vpc == f3_predicted_target)) & _f3_correct_f2_ghist_T_4)
    _GEN_47 <= (_GEN_45 & _GEN_46)
    f3_io_enq_bits_ghist_ras_idx <= mux(_GEN_47, f3_predicted_ghist_ras_idx, s2_ghist_ras_idx)
    _GEN_48 <= ((~s2_valid) & s1_valid)
    _GEN_49 <= ((_GEN_48 & (s1_vpc == f3_predicted_target)) & _f3_correct_f1_ghist_T_4)
    __gen_50_48 = ((s2_valid & ((s2_vpc != f3_predicted_target) | (~_f3_correct_f2_ghist_T_4))) | (_GEN_48 & ((s1_vpc != f3_predicted_target) | (~_f3_correct_f1_ghist_T_4))))
    _GEN_50 <= (__gen_50_48 | ((~s2_valid) & (~s1_valid)))
    _GEN_51 <= (_GEN_46 | _GEN_49)
    _GEN_52 <= (((~_GEN_45) | _GEN_51) | (~_GEN_50))
    _f4_delay_49 = (((_f4_io_deq_bits_sfbs_0 | _f4_io_deq_bits_sfbs_1) | _f4_io_deq_bits_sfbs_2) | _f4_io_deq_bits_sfbs_3)
    _f4_delay_50 = (((_f4_delay_49 & (~_f4_io_deq_bits_cfi_idx_valid)) & (~f4_io_enq_valid)) & (~_f4_io_deq_bits_xcpt_pf_if))
    f4_delay <= (_f4_delay_50 & (~_f4_io_deq_bits_xcpt_ae_if))
    f4_io_enq_valid <= (_f3_io_deq_valid & (~f4_clear))
    f4_clear <= (io_cpu_sfence_valid | io_cpu_redirect_flush)
    _GEN_53 <= (io_cpu_sfence_valid | io_cpu_redirect_flush)
    f2_clear <= (_GEN_53 | ((_GEN_45 & (~_GEN_51)) & _GEN_50))
    f1_clear <= (_GEN_53 | mux(((~_GEN_45) | _GEN_51), (_GEN_12 | _GEN_15), ((_GEN_50 | _GEN_12) | _GEN_15)))
    _GEN_54 <= (io_cpu_sfence_valid | (~io_cpu_redirect_flush))
    _s0_valid_51 = mux(_GEN_16, (~(_f3_io_enq_valid_T_2 & (~s2_is_replay))), mux(_GEN_5, (~(s1_tlb_resp_ae_inst | s1_tlb_resp_pf_inst)), _GEN))
    _s0_valid_52 = mux(_GEN_12, ((((~s2_tlb_resp_ae_inst) & (~s2_tlb_resp_pf_inst)) | s2_is_replay) | s2_tlb_miss), _s0_valid_51)
    s0_valid <= ((~io_cpu_sfence_valid) & mux(io_cpu_redirect_flush, io_cpu_redirect_val, mux(_GEN_52, _s0_valid_52, (~_s0_valid_T_11))))
    _s0_vpc_53 = mux(f1_do_redirect, (_GEN_0 >> (f1_redirect_idx.resize(9) * lit(40, width: 9)).resize(9))[39..0], (cat(s1_vpc[39..3], lit(0, width: 3)) + lit(8, width: 40)).resize(40))
    _s0_vpc_54 = mux(_GEN_16, f2_predicted_target, mux(_GEN_5, _s0_vpc_53, cat(lit(0, width: 23), _GEN, lit(0, width: 16))))
    _s0_vpc_55 = mux(io_cpu_redirect_flush, io_cpu_redirect_pc, mux(_GEN_52, mux(_GEN_12, s2_vpc, _s0_vpc_54), f3_predicted_target))
    s0_vpc <= mux(io_cpu_sfence_valid, cat(lit(0, width: 1), io_cpu_sfence_bits_addr), _s0_vpc_55)
    _GEN_55 <= mux(_f4_btb_corrections_io_enq_valid_T, f4_io_enq_bits_end_half_valid, f3_prev_is_half)
    _GEN_56 <= (_GEN_12 | (~(((_GEN_13 & s1_valid) & (s1_vpc == f2_predicted_target)) & _f2_correct_f1_ghist_T_4)))
    _GEN_57 <= (((~_GEN_45) | _GEN_46) | (~_GEN_49))
    io_cpu_perf_tlbMiss <= (io_ptw_req_ready & _tlb_io_ptw_req_valid)
    io_ptw_req_valid <= _tlb_io_ptw_req_valid
    icache_io_req_bits_addr <= s0_vpc[38..0]
    icache_io_s1_kill <= (_tlb_io_resp_miss | f1_clear)
    _bpd_io_f0_req_bits_ghist_old_history_56 = mux(_GEN_16, _f2_predicted_ghist_new_history_old_history_T_6, mux(_GEN_5, _f1_predicted_ghist_new_history_old_history_T_6, lit(0, width: 64)))
    _bpd_io_f0_req_bits_ghist_old_history_57 = mux(_GEN_52, mux(_GEN_12, s2_ghist_old_history, _bpd_io_f0_req_bits_ghist_old_history_56), _f3_predicted_ghist_new_history_old_history_T_6)
    bpd_io_f0_req_bits_ghist_old_history <= mux(_GEN_54, _bpd_io_f0_req_bits_ghist_old_history_57, io_cpu_redirect_ghist_old_history)
    bpd_io_f3_fire <= (_f3_bpd_resp_io_enq_ready & f3_bpd_resp_io_enq_valid)
    ras_io_read_idx <= mux(_GEN_18, f3_io_enq_bits_ghist_ras_idx, ras_read_idx)
    ras_io_write_valid <= (_ftq_io_ras_update | (_GEN_45 & _f3_predicted_ghist_new_history_ras_idx_T))
    ras_io_write_idx <= mux(_ftq_io_ras_update, _ftq_io_ras_update_idx, _ras_io_write_idx_T)
    _ras_io_write_addr_58 = ((_GEN_19 + cat(lit(0, width: 37), f4_io_enq_bits_cfi_idx_bits, lit(0, width: 1))).resize(40) + cat(lit(0, width: 37), mux(f4_io_enq_bits_cfi_npc_plus4, lit(4, width: 3), lit(2, width: 3)))).resize(40)
    ras_io_write_addr <= mux(_ftq_io_ras_update, _ftq_io_ras_update_pc, _ras_io_write_addr_58)
    tlb_io_req_valid <= (((s1_valid & (~s1_is_replay)) & (~f1_clear)) | s1_is_sfence)
    f3_io_enq_bits_data <= mux(s2_xcpt, lit(0, width: 64), _icache_io_resp_bits_data)
    f3_io_enq_bits_mask <= _f3_io_enq_bits_mask_T[3..0]
    f3_io_enq_bits_ghist_old_history <= mux(_GEN_47, _f3_predicted_ghist_new_history_old_history_T_6, s2_ghist_old_history)
    f3_io_enq_bits_ghist_current_saw_branch_not_taken <= ((~_GEN_47) & s2_ghist_current_saw_branch_not_taken)
    f3_io_enq_bits_ghist_new_saw_branch_not_taken <= ((~_GEN_47) & s2_ghist_new_saw_branch_not_taken)
    f3_io_enq_bits_ghist_new_saw_branch_taken <= ((~_GEN_47) & s2_ghist_new_saw_branch_taken)
    f3_io_enq_bits_fsrc <= mux(_GEN_12, lit(0, width: 2), cat(lit(0, width: 1), _GEN_16))
    exp_inst1_rvc_exp_io_in <= _f3_io_deq_bits_data[31..0]
    bpd_decoder0_io_pc <= (_GEN_19 - lit(2, width: 40))
    bpd_decoder1_io_pc <= cat(_f3_io_deq_bits_pc[39..3], lit(0, width: 3))
    bpd_decoder_io_pc <= (_GEN_19 + lit(2, width: 40)).resize(40)
    bpd_decoder_1_io_pc <= (_GEN_19 + lit(4, width: 40)).resize(40)
    bpd_decoder_2_io_pc <= (_GEN_19 + lit(6, width: 40)).resize(40)
    f4_btb_corrections_io_enq_valid <= (_f4_btb_corrections_io_enq_valid_T & (((f3_btb_mispredicts_0 | f3_btb_mispredicts_1) | f3_btb_mispredicts_2) | f3_btb_mispredicts_3))
    f4_btb_corrections_io_enq_bits_btb_mispredicts <= cat(f3_btb_mispredicts_3, f3_btb_mispredicts_2, f3_btb_mispredicts_1, f3_btb_mispredicts_0)
    f4_io_enq_bits_exp_insts_0 <= mux(f3_prev_is_half, exp_inst0, exp_inst1)
    _f4_io_enq_bits_sfbs_0_59 = mux(f3_prev_is_half, _bpd_decoder0_io_out_sfb_offset_valid, _bpd_decoder1_io_out_sfb_offset_valid)
    f4_io_enq_bits_sfbs_0 <= ((f3_mask_0 & _f4_io_enq_bits_sfbs_0_59) & (_offset_from_aligned_pc_T_4 < lit(17, width: 7)))
    f4_io_enq_bits_sfbs_1 <= ((f3_mask_1 & _bpd_decoder_io_out_sfb_offset_valid) & (_offset_from_aligned_pc_T_5 < lit(17, width: 7)))
    f4_io_enq_bits_sfbs_2 <= ((f3_mask_2 & _bpd_decoder_1_io_out_sfb_offset_valid) & (_offset_from_aligned_pc_T_10 < lit(17, width: 7)))
    f4_io_enq_bits_sfbs_3 <= ((f3_mask_3 & _bpd_decoder_2_io_out_sfb_offset_valid) & (_offset_from_aligned_pc_T_15 < lit(17, width: 7)))
    _f4_io_enq_bits_sfb_masks_0_60 = cat(
      ((_GEN_20 | _GEN_21[5]) | _GEN_23[1]), (_GEN_21[4] | _GEN_23[0]),
      ((_GEN_21[3] | _GEN_22[1]) | _GEN_20), (_GEN_21[2] | _GEN_22[0]), (_GEN_21[1] | _GEN_20),
      _GEN_21[0], _GEN_20, lit(0, width: 1)
    )
    f4_io_enq_bits_sfb_masks_0 <= ((~(_upper_mask_T_1[7..0] | _f4_io_enq_bits_sfb_masks_0_60)) & lit(254, width: 8))
    _f4_io_enq_bits_sfb_masks_1_61 = cat(
      ((_GEN_24 | _GEN_25[5]) | _GEN_27[1]), (_GEN_25[4] | _GEN_27[0]),
      ((_GEN_25[3] | _GEN_26[1]) | _GEN_24), (_GEN_25[2] | _GEN_26[0]), (_GEN_25[1] | _GEN_24),
      _GEN_25[0], _GEN_24, lit(0, width: 1)
    )
    f4_io_enq_bits_sfb_masks_1 <= ((~(_upper_mask_T_5[7..0] | _f4_io_enq_bits_sfb_masks_1_61)) & lit(252, width: 8))
    _f4_io_enq_bits_sfb_masks_2_62 = cat(
      ((_GEN_29 | _GEN_30[5]) | _GEN_32[1]), (_GEN_30[4] | _GEN_32[0]),
      ((_GEN_30[3] | _GEN_31[1]) | _GEN_29), (_GEN_30[2] | _GEN_31[0]), (_GEN_30[1] | _GEN_29),
      _GEN_30[0], _GEN_29, lit(0, width: 1)
    )
    f4_io_enq_bits_sfb_masks_2 <= ((~(_upper_mask_T_9[7..0] | _f4_io_enq_bits_sfb_masks_2_62)) & lit(248, width: 8))
    _f4_io_enq_bits_sfb_masks_3_63 = cat(
      ((_GEN_33 | _GEN_34[5]) | _GEN_36[1]), (_GEN_34[4] | _GEN_36[0]),
      ((_GEN_34[3] | _GEN_35[1]) | _GEN_33), (_GEN_34[2] | _GEN_35[0]), (_GEN_34[1] | _GEN_33),
      _GEN_34[0], _GEN_33, lit(0, width: 1)
    )
    f4_io_enq_bits_sfb_masks_3 <= ((~(_upper_mask_T_13[7..0] | _f4_io_enq_bits_sfb_masks_3_63)) & lit(240, width: 8))
    f4_io_enq_bits_sfb_dests_0 <= _offset_from_aligned_pc_T_4[3..0]
    f4_io_enq_bits_sfb_dests_1 <= _offset_from_aligned_pc_T_5[3..0]
    f4_io_enq_bits_sfb_dests_2 <= _offset_from_aligned_pc_T_10[3..0]
    f4_io_enq_bits_sfb_dests_3 <= _offset_from_aligned_pc_T_15[3..0]
    _f4_io_enq_bits_shadowable_mask_0_64 = (mux(f3_prev_is_half, _bpd_decoder0_io_out_shadowable, _bpd_decoder1_io_out_shadowable) | (~f3_mask_0))
    f4_io_enq_bits_shadowable_mask_0 <= ((~_s0_valid_T_11) & _f4_io_enq_bits_shadowable_mask_0_64)
    f4_io_enq_bits_shadowable_mask_1 <= ((~_s0_valid_T_11) & (_bpd_decoder_io_out_shadowable | (~f3_mask_1)))
    f4_io_enq_bits_shadowable_mask_2 <= ((~_s0_valid_T_11) & (_bpd_decoder_1_io_out_shadowable | (~f3_mask_2)))
    f4_io_enq_bits_shadowable_mask_3 <= ((~_s0_valid_T_11) & (_bpd_decoder_2_io_out_shadowable | (~f3_mask_3)))
    f4_io_enq_bits_cfi_type <= (_GEN_37 >> (f4_io_enq_bits_cfi_idx_bits.resize(5) * lit(3, width: 5)).resize(5))[2..0]
    f4_io_enq_bits_mask <= cat(f3_mask_3, f3_mask_2, f3_mask_1, f3_mask_0)
    f4_io_enq_bits_end_half_bits <= _f3_io_deq_bits_data[63..48]
    f4_io_enq_bits_fsrc <= mux(_GEN_52, _f3_io_deq_bits_fsrc, lit(2, width: 2))
    f4_io_deq_ready <= ((_fb_io_enq_ready & _ftq_io_enq_ready) & (~f4_delay))
    fb_io_enq_valid <= ((_f4_io_deq_valid & _ftq_io_enq_ready) & (~f4_delay))
    ftq_io_enq_valid <= ((_f4_io_deq_valid & _fb_io_enq_ready) & (~f4_delay))
    ftq_io_deq_bits <= io_cpu_commit_bits[3..0]
  end
end
