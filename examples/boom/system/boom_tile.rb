# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomTile.sv:2 (fixed configuration)
class BoomTile < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "BoomTile"
  end

  input :clock
  input :reset
  input :auto_buffer_out_a_ready
  output :auto_buffer_out_a_valid
  output :auto_buffer_out_a_bits_opcode, width: 3
  output :auto_buffer_out_a_bits_param, width: 3
  output :auto_buffer_out_a_bits_size, width: 4
  output :auto_buffer_out_a_bits_source, width: 3
  output :auto_buffer_out_a_bits_address, width: 32
  output :auto_buffer_out_a_bits_mask, width: 8
  output :auto_buffer_out_a_bits_data, width: 64
  output :auto_buffer_out_b_ready
  input :auto_buffer_out_b_valid
  input :auto_buffer_out_b_bits_opcode, width: 3
  input :auto_buffer_out_b_bits_param, width: 2
  input :auto_buffer_out_b_bits_size, width: 4
  input :auto_buffer_out_b_bits_source, width: 3
  input :auto_buffer_out_b_bits_address, width: 32
  input :auto_buffer_out_b_bits_mask, width: 8
  input :auto_buffer_out_b_bits_corrupt
  input :auto_buffer_out_c_ready
  output :auto_buffer_out_c_valid
  output :auto_buffer_out_c_bits_opcode, width: 3
  output :auto_buffer_out_c_bits_param, width: 3
  output :auto_buffer_out_c_bits_size, width: 4
  output :auto_buffer_out_c_bits_source, width: 3
  output :auto_buffer_out_c_bits_address, width: 32
  output :auto_buffer_out_c_bits_data, width: 64
  output :auto_buffer_out_d_ready
  input :auto_buffer_out_d_valid
  input :auto_buffer_out_d_bits_opcode, width: 3
  input :auto_buffer_out_d_bits_param, width: 2
  input :auto_buffer_out_d_bits_size, width: 4
  input :auto_buffer_out_d_bits_source, width: 3
  input :auto_buffer_out_d_bits_sink, width: 3
  input :auto_buffer_out_d_bits_denied
  input :auto_buffer_out_d_bits_data, width: 64
  input :auto_buffer_out_d_bits_corrupt
  input :auto_buffer_out_e_ready
  output :auto_buffer_out_e_valid
  output :auto_buffer_out_e_bits_sink, width: 3
  input :auto_int_local_in_3_0
  input :auto_int_local_in_2_0
  input :auto_int_local_in_1_0
  input :auto_int_local_in_1_1
  input :auto_int_local_in_0_0
  input :auto_hartid_in

  wire :_hellaCacheArb_io_requestor_0_req_ready
  wire :_hellaCacheArb_io_requestor_0_s2_nack
  wire :_hellaCacheArb_io_requestor_0_resp_valid
  wire :_hellaCacheArb_io_requestor_0_resp_bits_data, width: 64
  wire :_hellaCacheArb_io_requestor_0_s2_xcpt_ae_ld
  wire :_hellaCacheArb_io_mem_req_valid
  wire :_hellaCacheArb_io_mem_req_bits_addr, width: 40
  wire :_hellaCacheArb_io_mem_s1_kill
  wire :_ptw_io_requestor_0_req_ready
  wire :_ptw_io_requestor_0_resp_valid
  wire :_ptw_io_requestor_0_resp_bits_ae_final
  wire :_ptw_io_requestor_0_resp_bits_pte_ppn, width: 44
  wire :_ptw_io_requestor_0_resp_bits_pte_d
  wire :_ptw_io_requestor_0_resp_bits_pte_a
  wire :_ptw_io_requestor_0_resp_bits_pte_g
  wire :_ptw_io_requestor_0_resp_bits_pte_u
  wire :_ptw_io_requestor_0_resp_bits_pte_x
  wire :_ptw_io_requestor_0_resp_bits_pte_w
  wire :_ptw_io_requestor_0_resp_bits_pte_r
  wire :_ptw_io_requestor_0_resp_bits_pte_v
  wire :_ptw_io_requestor_0_resp_bits_level, width: 2
  wire :_ptw_io_requestor_0_resp_bits_homogeneous
  wire :_ptw_io_requestor_0_ptbr_mode, width: 4
  wire :_ptw_io_requestor_0_status_debug
  wire :_ptw_io_requestor_0_status_dprv, width: 2
  wire :_ptw_io_requestor_0_status_mxr
  wire :_ptw_io_requestor_0_status_sum
  wire :_ptw_io_requestor_0_pmp_0_cfg_l
  wire :_ptw_io_requestor_0_pmp_0_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_0_cfg_x
  wire :_ptw_io_requestor_0_pmp_0_cfg_w
  wire :_ptw_io_requestor_0_pmp_0_cfg_r
  wire :_ptw_io_requestor_0_pmp_0_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_0_mask, width: 32
  wire :_ptw_io_requestor_0_pmp_1_cfg_l
  wire :_ptw_io_requestor_0_pmp_1_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_1_cfg_x
  wire :_ptw_io_requestor_0_pmp_1_cfg_w
  wire :_ptw_io_requestor_0_pmp_1_cfg_r
  wire :_ptw_io_requestor_0_pmp_1_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_1_mask, width: 32
  wire :_ptw_io_requestor_0_pmp_2_cfg_l
  wire :_ptw_io_requestor_0_pmp_2_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_2_cfg_x
  wire :_ptw_io_requestor_0_pmp_2_cfg_w
  wire :_ptw_io_requestor_0_pmp_2_cfg_r
  wire :_ptw_io_requestor_0_pmp_2_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_2_mask, width: 32
  wire :_ptw_io_requestor_0_pmp_3_cfg_l
  wire :_ptw_io_requestor_0_pmp_3_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_3_cfg_x
  wire :_ptw_io_requestor_0_pmp_3_cfg_w
  wire :_ptw_io_requestor_0_pmp_3_cfg_r
  wire :_ptw_io_requestor_0_pmp_3_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_3_mask, width: 32
  wire :_ptw_io_requestor_0_pmp_4_cfg_l
  wire :_ptw_io_requestor_0_pmp_4_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_4_cfg_x
  wire :_ptw_io_requestor_0_pmp_4_cfg_w
  wire :_ptw_io_requestor_0_pmp_4_cfg_r
  wire :_ptw_io_requestor_0_pmp_4_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_4_mask, width: 32
  wire :_ptw_io_requestor_0_pmp_5_cfg_l
  wire :_ptw_io_requestor_0_pmp_5_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_5_cfg_x
  wire :_ptw_io_requestor_0_pmp_5_cfg_w
  wire :_ptw_io_requestor_0_pmp_5_cfg_r
  wire :_ptw_io_requestor_0_pmp_5_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_5_mask, width: 32
  wire :_ptw_io_requestor_0_pmp_6_cfg_l
  wire :_ptw_io_requestor_0_pmp_6_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_6_cfg_x
  wire :_ptw_io_requestor_0_pmp_6_cfg_w
  wire :_ptw_io_requestor_0_pmp_6_cfg_r
  wire :_ptw_io_requestor_0_pmp_6_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_6_mask, width: 32
  wire :_ptw_io_requestor_0_pmp_7_cfg_l
  wire :_ptw_io_requestor_0_pmp_7_cfg_a, width: 2
  wire :_ptw_io_requestor_0_pmp_7_cfg_x
  wire :_ptw_io_requestor_0_pmp_7_cfg_w
  wire :_ptw_io_requestor_0_pmp_7_cfg_r
  wire :_ptw_io_requestor_0_pmp_7_addr, width: 30
  wire :_ptw_io_requestor_0_pmp_7_mask, width: 32
  wire :_ptw_io_requestor_1_req_ready
  wire :_ptw_io_requestor_1_resp_valid
  wire :_ptw_io_requestor_1_resp_bits_ae_ptw
  wire :_ptw_io_requestor_1_resp_bits_ae_final
  wire :_ptw_io_requestor_1_resp_bits_pf
  wire :_ptw_io_requestor_1_resp_bits_gf
  wire :_ptw_io_requestor_1_resp_bits_hr
  wire :_ptw_io_requestor_1_resp_bits_hw
  wire :_ptw_io_requestor_1_resp_bits_hx
  wire :_ptw_io_requestor_1_resp_bits_pte_ppn, width: 44
  wire :_ptw_io_requestor_1_resp_bits_pte_d
  wire :_ptw_io_requestor_1_resp_bits_pte_a
  wire :_ptw_io_requestor_1_resp_bits_pte_g
  wire :_ptw_io_requestor_1_resp_bits_pte_u
  wire :_ptw_io_requestor_1_resp_bits_pte_x
  wire :_ptw_io_requestor_1_resp_bits_pte_w
  wire :_ptw_io_requestor_1_resp_bits_pte_r
  wire :_ptw_io_requestor_1_resp_bits_pte_v
  wire :_ptw_io_requestor_1_resp_bits_level, width: 2
  wire :_ptw_io_requestor_1_resp_bits_homogeneous
  wire :_ptw_io_requestor_1_ptbr_mode, width: 4
  wire :_ptw_io_requestor_1_status_debug
  wire :_ptw_io_requestor_1_status_prv, width: 2
  wire :_ptw_io_requestor_1_pmp_0_cfg_l
  wire :_ptw_io_requestor_1_pmp_0_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_0_cfg_x
  wire :_ptw_io_requestor_1_pmp_0_cfg_w
  wire :_ptw_io_requestor_1_pmp_0_cfg_r
  wire :_ptw_io_requestor_1_pmp_0_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_0_mask, width: 32
  wire :_ptw_io_requestor_1_pmp_1_cfg_l
  wire :_ptw_io_requestor_1_pmp_1_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_1_cfg_x
  wire :_ptw_io_requestor_1_pmp_1_cfg_w
  wire :_ptw_io_requestor_1_pmp_1_cfg_r
  wire :_ptw_io_requestor_1_pmp_1_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_1_mask, width: 32
  wire :_ptw_io_requestor_1_pmp_2_cfg_l
  wire :_ptw_io_requestor_1_pmp_2_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_2_cfg_x
  wire :_ptw_io_requestor_1_pmp_2_cfg_w
  wire :_ptw_io_requestor_1_pmp_2_cfg_r
  wire :_ptw_io_requestor_1_pmp_2_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_2_mask, width: 32
  wire :_ptw_io_requestor_1_pmp_3_cfg_l
  wire :_ptw_io_requestor_1_pmp_3_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_3_cfg_x
  wire :_ptw_io_requestor_1_pmp_3_cfg_w
  wire :_ptw_io_requestor_1_pmp_3_cfg_r
  wire :_ptw_io_requestor_1_pmp_3_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_3_mask, width: 32
  wire :_ptw_io_requestor_1_pmp_4_cfg_l
  wire :_ptw_io_requestor_1_pmp_4_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_4_cfg_x
  wire :_ptw_io_requestor_1_pmp_4_cfg_w
  wire :_ptw_io_requestor_1_pmp_4_cfg_r
  wire :_ptw_io_requestor_1_pmp_4_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_4_mask, width: 32
  wire :_ptw_io_requestor_1_pmp_5_cfg_l
  wire :_ptw_io_requestor_1_pmp_5_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_5_cfg_x
  wire :_ptw_io_requestor_1_pmp_5_cfg_w
  wire :_ptw_io_requestor_1_pmp_5_cfg_r
  wire :_ptw_io_requestor_1_pmp_5_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_5_mask, width: 32
  wire :_ptw_io_requestor_1_pmp_6_cfg_l
  wire :_ptw_io_requestor_1_pmp_6_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_6_cfg_x
  wire :_ptw_io_requestor_1_pmp_6_cfg_w
  wire :_ptw_io_requestor_1_pmp_6_cfg_r
  wire :_ptw_io_requestor_1_pmp_6_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_6_mask, width: 32
  wire :_ptw_io_requestor_1_pmp_7_cfg_l
  wire :_ptw_io_requestor_1_pmp_7_cfg_a, width: 2
  wire :_ptw_io_requestor_1_pmp_7_cfg_x
  wire :_ptw_io_requestor_1_pmp_7_cfg_w
  wire :_ptw_io_requestor_1_pmp_7_cfg_r
  wire :_ptw_io_requestor_1_pmp_7_addr, width: 30
  wire :_ptw_io_requestor_1_pmp_7_mask, width: 32
  wire :_ptw_io_mem_req_valid
  wire :_ptw_io_mem_req_bits_addr, width: 40
  wire :_ptw_io_mem_s1_kill
  wire :_ptw_io_dpath_perf_l2miss
  wire :_lsu_io_ptw_req_valid
  wire :_lsu_io_ptw_req_bits_valid
  wire :_lsu_io_ptw_req_bits_bits_addr, width: 27
  wire :_lsu_io_core_exe_0_iresp_valid
  wire :_lsu_io_core_exe_0_iresp_bits_uop_rob_idx, width: 5
  wire :_lsu_io_core_exe_0_iresp_bits_uop_pdst, width: 6
  wire :_lsu_io_core_exe_0_iresp_bits_uop_is_amo
  wire :_lsu_io_core_exe_0_iresp_bits_uop_uses_stq
  wire :_lsu_io_core_exe_0_iresp_bits_uop_dst_rtype, width: 2
  wire :_lsu_io_core_exe_0_iresp_bits_data, width: 64
  wire :_lsu_io_core_exe_0_fresp_valid
  wire :_lsu_io_core_exe_0_fresp_bits_uop_uopc, width: 7
  wire :_lsu_io_core_exe_0_fresp_bits_uop_br_mask, width: 8
  wire :_lsu_io_core_exe_0_fresp_bits_uop_rob_idx, width: 5
  wire :_lsu_io_core_exe_0_fresp_bits_uop_stq_idx, width: 3
  wire :_lsu_io_core_exe_0_fresp_bits_uop_pdst, width: 6
  wire :_lsu_io_core_exe_0_fresp_bits_uop_mem_size, width: 2
  wire :_lsu_io_core_exe_0_fresp_bits_uop_is_amo
  wire :_lsu_io_core_exe_0_fresp_bits_uop_uses_stq
  wire :_lsu_io_core_exe_0_fresp_bits_uop_dst_rtype, width: 2
  wire :_lsu_io_core_exe_0_fresp_bits_uop_fp_val
  wire :_lsu_io_core_exe_0_fresp_bits_data, width: 65
  wire :_lsu_io_core_dis_ldq_idx_0, width: 3
  wire :_lsu_io_core_dis_stq_idx_0, width: 3
  wire :_lsu_io_core_ldq_full_0
  wire :_lsu_io_core_stq_full_0
  wire :_lsu_io_core_fp_stdata_ready
  wire :_lsu_io_core_clr_bsy_0_valid
  wire :_lsu_io_core_clr_bsy_0_bits, width: 5
  wire :_lsu_io_core_clr_bsy_1_valid
  wire :_lsu_io_core_clr_bsy_1_bits, width: 5
  wire :_lsu_io_core_spec_ld_wakeup_0_valid
  wire :_lsu_io_core_spec_ld_wakeup_0_bits, width: 6
  wire :_lsu_io_core_ld_miss
  wire :_lsu_io_core_fencei_rdy
  wire :_lsu_io_core_lxcpt_valid
  wire :_lsu_io_core_lxcpt_bits_uop_br_mask, width: 8
  wire :_lsu_io_core_lxcpt_bits_uop_rob_idx, width: 5
  wire :_lsu_io_core_lxcpt_bits_cause, width: 5
  wire :_lsu_io_core_lxcpt_bits_badvaddr, width: 40
  wire :_lsu_io_core_perf_acquire
  wire :_lsu_io_core_perf_release
  wire :_lsu_io_core_perf_tlbMiss
  wire :_lsu_io_dmem_req_valid
  wire :_lsu_io_dmem_req_bits_0_valid
  wire :_lsu_io_dmem_req_bits_0_bits_uop_uopc, width: 7
  wire :_lsu_io_dmem_req_bits_0_bits_uop_inst, width: 32
  wire :_lsu_io_dmem_req_bits_0_bits_uop_debug_inst, width: 32
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_rvc
  wire :_lsu_io_dmem_req_bits_0_bits_uop_debug_pc, width: 40
  wire :_lsu_io_dmem_req_bits_0_bits_uop_iq_type, width: 3
  wire :_lsu_io_dmem_req_bits_0_bits_uop_fu_code, width: 10
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_br_type, width: 4
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op1_sel, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op2_sel, width: 3
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_imm_sel, width: 3
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op_fcn, width: 5
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd, width: 3
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_load
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_sta
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_std
  wire :_lsu_io_dmem_req_bits_0_bits_uop_iw_state, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_iw_p1_poisoned
  wire :_lsu_io_dmem_req_bits_0_bits_uop_iw_p2_poisoned
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_br
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_jalr
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_jal
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_sfb
  wire :_lsu_io_dmem_req_bits_0_bits_uop_br_mask, width: 8
  wire :_lsu_io_dmem_req_bits_0_bits_uop_br_tag, width: 3
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ftq_idx, width: 4
  wire :_lsu_io_dmem_req_bits_0_bits_uop_edge_inst
  wire :_lsu_io_dmem_req_bits_0_bits_uop_pc_lob, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_taken
  wire :_lsu_io_dmem_req_bits_0_bits_uop_imm_packed, width: 20
  wire :_lsu_io_dmem_req_bits_0_bits_uop_csr_addr, width: 12
  wire :_lsu_io_dmem_req_bits_0_bits_uop_rob_idx, width: 5
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ldq_idx, width: 3
  wire :_lsu_io_dmem_req_bits_0_bits_uop_stq_idx, width: 3
  wire :_lsu_io_dmem_req_bits_0_bits_uop_rxq_idx, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_pdst, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_prs1, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_prs2, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_prs3, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ppred, width: 4
  wire :_lsu_io_dmem_req_bits_0_bits_uop_prs1_busy
  wire :_lsu_io_dmem_req_bits_0_bits_uop_prs2_busy
  wire :_lsu_io_dmem_req_bits_0_bits_uop_prs3_busy
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ppred_busy
  wire :_lsu_io_dmem_req_bits_0_bits_uop_stale_pdst, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_exception
  wire :_lsu_io_dmem_req_bits_0_bits_uop_exc_cause, width: 64
  wire :_lsu_io_dmem_req_bits_0_bits_uop_bypassable
  wire :_lsu_io_dmem_req_bits_0_bits_uop_mem_cmd, width: 5
  wire :_lsu_io_dmem_req_bits_0_bits_uop_mem_size, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_mem_signed
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_fence
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_fencei
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_amo
  wire :_lsu_io_dmem_req_bits_0_bits_uop_uses_ldq
  wire :_lsu_io_dmem_req_bits_0_bits_uop_uses_stq
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_sys_pc2epc
  wire :_lsu_io_dmem_req_bits_0_bits_uop_is_unique
  wire :_lsu_io_dmem_req_bits_0_bits_uop_flush_on_commit
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ldst_is_rs1
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ldst, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_lrs1, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_lrs2, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_lrs3, width: 6
  wire :_lsu_io_dmem_req_bits_0_bits_uop_ldst_val
  wire :_lsu_io_dmem_req_bits_0_bits_uop_dst_rtype, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_lrs1_rtype, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_lrs2_rtype, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_frs3_en
  wire :_lsu_io_dmem_req_bits_0_bits_uop_fp_val
  wire :_lsu_io_dmem_req_bits_0_bits_uop_fp_single
  wire :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_pf_if
  wire :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_ae_if
  wire :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_ma_if
  wire :_lsu_io_dmem_req_bits_0_bits_uop_bp_debug_if
  wire :_lsu_io_dmem_req_bits_0_bits_uop_bp_xcpt_if
  wire :_lsu_io_dmem_req_bits_0_bits_uop_debug_fsrc, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_uop_debug_tsrc, width: 2
  wire :_lsu_io_dmem_req_bits_0_bits_addr, width: 40
  wire :_lsu_io_dmem_req_bits_0_bits_data, width: 64
  wire :_lsu_io_dmem_req_bits_0_bits_is_hella
  wire :_lsu_io_dmem_s1_kill_0
  wire :_lsu_io_dmem_brupdate_b1_resolve_mask, width: 8
  wire :_lsu_io_dmem_brupdate_b1_mispredict_mask, width: 8
  wire :_lsu_io_dmem_exception
  wire :_lsu_io_dmem_release_ready
  wire :_lsu_io_dmem_force_order
  wire :_lsu_io_hellacache_req_ready
  wire :_lsu_io_hellacache_s2_nack
  wire :_lsu_io_hellacache_resp_valid
  wire :_lsu_io_hellacache_resp_bits_data, width: 64
  wire :_lsu_io_hellacache_s2_xcpt_ae_ld
  wire :_core_io_ifu_fetchpacket_ready
  wire :_core_io_ifu_get_pc_0_ftq_idx, width: 4
  wire :_core_io_ifu_get_pc_1_ftq_idx, width: 4
  wire :_core_io_ifu_sfence_valid
  wire :_core_io_ifu_sfence_bits_rs1
  wire :_core_io_ifu_sfence_bits_rs2
  wire :_core_io_ifu_sfence_bits_addr, width: 39
  wire :_core_io_ifu_brupdate_b2_uop_ftq_idx, width: 4
  wire :_core_io_ifu_brupdate_b2_uop_pc_lob, width: 6
  wire :_core_io_ifu_brupdate_b2_mispredict
  wire :_core_io_ifu_brupdate_b2_taken
  wire :_core_io_ifu_redirect_flush
  wire :_core_io_ifu_redirect_val
  wire :_core_io_ifu_redirect_pc, width: 40
  wire :_core_io_ifu_redirect_ftq_idx, width: 4
  wire :_core_io_ifu_redirect_ghist_old_history, width: 64
  wire :_core_io_ifu_redirect_ghist_current_saw_branch_not_taken
  wire :_core_io_ifu_redirect_ghist_new_saw_branch_not_taken
  wire :_core_io_ifu_redirect_ghist_new_saw_branch_taken
  wire :_core_io_ifu_redirect_ghist_ras_idx, width: 5
  wire :_core_io_ifu_commit_valid
  wire :_core_io_ifu_commit_bits, width: 16
  wire :_core_io_ifu_flush_icache
  wire :_core_io_ptw_ptbr_mode, width: 4
  wire :_core_io_ptw_ptbr_ppn, width: 44
  wire :_core_io_ptw_sfence_valid
  wire :_core_io_ptw_sfence_bits_rs1
  wire :_core_io_ptw_sfence_bits_rs2
  wire :_core_io_ptw_sfence_bits_addr, width: 39
  wire :_core_io_ptw_status_debug
  wire :_core_io_ptw_status_dprv, width: 2
  wire :_core_io_ptw_status_prv, width: 2
  wire :_core_io_ptw_status_mxr
  wire :_core_io_ptw_status_sum
  wire :_core_io_ptw_pmp_0_cfg_l
  wire :_core_io_ptw_pmp_0_cfg_a, width: 2
  wire :_core_io_ptw_pmp_0_cfg_x
  wire :_core_io_ptw_pmp_0_cfg_w
  wire :_core_io_ptw_pmp_0_cfg_r
  wire :_core_io_ptw_pmp_0_addr, width: 30
  wire :_core_io_ptw_pmp_0_mask, width: 32
  wire :_core_io_ptw_pmp_1_cfg_l
  wire :_core_io_ptw_pmp_1_cfg_a, width: 2
  wire :_core_io_ptw_pmp_1_cfg_x
  wire :_core_io_ptw_pmp_1_cfg_w
  wire :_core_io_ptw_pmp_1_cfg_r
  wire :_core_io_ptw_pmp_1_addr, width: 30
  wire :_core_io_ptw_pmp_1_mask, width: 32
  wire :_core_io_ptw_pmp_2_cfg_l
  wire :_core_io_ptw_pmp_2_cfg_a, width: 2
  wire :_core_io_ptw_pmp_2_cfg_x
  wire :_core_io_ptw_pmp_2_cfg_w
  wire :_core_io_ptw_pmp_2_cfg_r
  wire :_core_io_ptw_pmp_2_addr, width: 30
  wire :_core_io_ptw_pmp_2_mask, width: 32
  wire :_core_io_ptw_pmp_3_cfg_l
  wire :_core_io_ptw_pmp_3_cfg_a, width: 2
  wire :_core_io_ptw_pmp_3_cfg_x
  wire :_core_io_ptw_pmp_3_cfg_w
  wire :_core_io_ptw_pmp_3_cfg_r
  wire :_core_io_ptw_pmp_3_addr, width: 30
  wire :_core_io_ptw_pmp_3_mask, width: 32
  wire :_core_io_ptw_pmp_4_cfg_l
  wire :_core_io_ptw_pmp_4_cfg_a, width: 2
  wire :_core_io_ptw_pmp_4_cfg_x
  wire :_core_io_ptw_pmp_4_cfg_w
  wire :_core_io_ptw_pmp_4_cfg_r
  wire :_core_io_ptw_pmp_4_addr, width: 30
  wire :_core_io_ptw_pmp_4_mask, width: 32
  wire :_core_io_ptw_pmp_5_cfg_l
  wire :_core_io_ptw_pmp_5_cfg_a, width: 2
  wire :_core_io_ptw_pmp_5_cfg_x
  wire :_core_io_ptw_pmp_5_cfg_w
  wire :_core_io_ptw_pmp_5_cfg_r
  wire :_core_io_ptw_pmp_5_addr, width: 30
  wire :_core_io_ptw_pmp_5_mask, width: 32
  wire :_core_io_ptw_pmp_6_cfg_l
  wire :_core_io_ptw_pmp_6_cfg_a, width: 2
  wire :_core_io_ptw_pmp_6_cfg_x
  wire :_core_io_ptw_pmp_6_cfg_w
  wire :_core_io_ptw_pmp_6_cfg_r
  wire :_core_io_ptw_pmp_6_addr, width: 30
  wire :_core_io_ptw_pmp_6_mask, width: 32
  wire :_core_io_ptw_pmp_7_cfg_l
  wire :_core_io_ptw_pmp_7_cfg_a, width: 2
  wire :_core_io_ptw_pmp_7_cfg_x
  wire :_core_io_ptw_pmp_7_cfg_w
  wire :_core_io_ptw_pmp_7_cfg_r
  wire :_core_io_ptw_pmp_7_addr, width: 30
  wire :_core_io_ptw_pmp_7_mask, width: 32
  wire :_core_io_lsu_exe_0_req_valid
  wire :_core_io_lsu_exe_0_req_bits_uop_uopc, width: 7
  wire :_core_io_lsu_exe_0_req_bits_uop_inst, width: 32
  wire :_core_io_lsu_exe_0_req_bits_uop_debug_inst, width: 32
  wire :_core_io_lsu_exe_0_req_bits_uop_is_rvc
  wire :_core_io_lsu_exe_0_req_bits_uop_debug_pc, width: 40
  wire :_core_io_lsu_exe_0_req_bits_uop_iq_type, width: 3
  wire :_core_io_lsu_exe_0_req_bits_uop_fu_code, width: 10
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_br_type, width: 4
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_op1_sel, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_op2_sel, width: 3
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_imm_sel, width: 3
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_op_fcn, width: 5
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_fcn_dw
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_csr_cmd, width: 3
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_load
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_sta
  wire :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_std
  wire :_core_io_lsu_exe_0_req_bits_uop_iw_state, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_is_br
  wire :_core_io_lsu_exe_0_req_bits_uop_is_jalr
  wire :_core_io_lsu_exe_0_req_bits_uop_is_jal
  wire :_core_io_lsu_exe_0_req_bits_uop_is_sfb
  wire :_core_io_lsu_exe_0_req_bits_uop_br_mask, width: 8
  wire :_core_io_lsu_exe_0_req_bits_uop_br_tag, width: 3
  wire :_core_io_lsu_exe_0_req_bits_uop_ftq_idx, width: 4
  wire :_core_io_lsu_exe_0_req_bits_uop_edge_inst
  wire :_core_io_lsu_exe_0_req_bits_uop_pc_lob, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_taken
  wire :_core_io_lsu_exe_0_req_bits_uop_imm_packed, width: 20
  wire :_core_io_lsu_exe_0_req_bits_uop_csr_addr, width: 12
  wire :_core_io_lsu_exe_0_req_bits_uop_rob_idx, width: 5
  wire :_core_io_lsu_exe_0_req_bits_uop_ldq_idx, width: 3
  wire :_core_io_lsu_exe_0_req_bits_uop_stq_idx, width: 3
  wire :_core_io_lsu_exe_0_req_bits_uop_rxq_idx, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_pdst, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_prs1, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_prs2, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_prs3, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_ppred, width: 4
  wire :_core_io_lsu_exe_0_req_bits_uop_prs1_busy
  wire :_core_io_lsu_exe_0_req_bits_uop_prs2_busy
  wire :_core_io_lsu_exe_0_req_bits_uop_prs3_busy
  wire :_core_io_lsu_exe_0_req_bits_uop_ppred_busy
  wire :_core_io_lsu_exe_0_req_bits_uop_stale_pdst, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_exception
  wire :_core_io_lsu_exe_0_req_bits_uop_exc_cause, width: 64
  wire :_core_io_lsu_exe_0_req_bits_uop_bypassable
  wire :_core_io_lsu_exe_0_req_bits_uop_mem_cmd, width: 5
  wire :_core_io_lsu_exe_0_req_bits_uop_mem_size, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_mem_signed
  wire :_core_io_lsu_exe_0_req_bits_uop_is_fence
  wire :_core_io_lsu_exe_0_req_bits_uop_is_fencei
  wire :_core_io_lsu_exe_0_req_bits_uop_is_amo
  wire :_core_io_lsu_exe_0_req_bits_uop_uses_ldq
  wire :_core_io_lsu_exe_0_req_bits_uop_uses_stq
  wire :_core_io_lsu_exe_0_req_bits_uop_is_sys_pc2epc
  wire :_core_io_lsu_exe_0_req_bits_uop_is_unique
  wire :_core_io_lsu_exe_0_req_bits_uop_flush_on_commit
  wire :_core_io_lsu_exe_0_req_bits_uop_ldst_is_rs1
  wire :_core_io_lsu_exe_0_req_bits_uop_ldst, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_lrs1, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_lrs2, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_lrs3, width: 6
  wire :_core_io_lsu_exe_0_req_bits_uop_ldst_val
  wire :_core_io_lsu_exe_0_req_bits_uop_dst_rtype, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_lrs1_rtype, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_lrs2_rtype, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_frs3_en
  wire :_core_io_lsu_exe_0_req_bits_uop_fp_val
  wire :_core_io_lsu_exe_0_req_bits_uop_fp_single
  wire :_core_io_lsu_exe_0_req_bits_uop_xcpt_pf_if
  wire :_core_io_lsu_exe_0_req_bits_uop_xcpt_ae_if
  wire :_core_io_lsu_exe_0_req_bits_uop_xcpt_ma_if
  wire :_core_io_lsu_exe_0_req_bits_uop_bp_debug_if
  wire :_core_io_lsu_exe_0_req_bits_uop_bp_xcpt_if
  wire :_core_io_lsu_exe_0_req_bits_uop_debug_fsrc, width: 2
  wire :_core_io_lsu_exe_0_req_bits_uop_debug_tsrc, width: 2
  wire :_core_io_lsu_exe_0_req_bits_data, width: 64
  wire :_core_io_lsu_exe_0_req_bits_addr, width: 40
  wire :_core_io_lsu_exe_0_req_bits_mxcpt_valid
  wire :_core_io_lsu_exe_0_req_bits_sfence_valid
  wire :_core_io_lsu_exe_0_req_bits_sfence_bits_rs1
  wire :_core_io_lsu_exe_0_req_bits_sfence_bits_rs2
  wire :_core_io_lsu_exe_0_req_bits_sfence_bits_addr, width: 39
  wire :_core_io_lsu_dis_uops_0_valid
  wire :_core_io_lsu_dis_uops_0_bits_uopc, width: 7
  wire :_core_io_lsu_dis_uops_0_bits_inst, width: 32
  wire :_core_io_lsu_dis_uops_0_bits_debug_inst, width: 32
  wire :_core_io_lsu_dis_uops_0_bits_is_rvc
  wire :_core_io_lsu_dis_uops_0_bits_debug_pc, width: 40
  wire :_core_io_lsu_dis_uops_0_bits_iq_type, width: 3
  wire :_core_io_lsu_dis_uops_0_bits_fu_code, width: 10
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_br_type, width: 4
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_op1_sel, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_op2_sel, width: 3
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_imm_sel, width: 3
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_op_fcn, width: 5
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_fcn_dw
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_csr_cmd, width: 3
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_is_load
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_is_sta
  wire :_core_io_lsu_dis_uops_0_bits_ctrl_is_std
  wire :_core_io_lsu_dis_uops_0_bits_iw_state, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_iw_p1_poisoned
  wire :_core_io_lsu_dis_uops_0_bits_iw_p2_poisoned
  wire :_core_io_lsu_dis_uops_0_bits_is_br
  wire :_core_io_lsu_dis_uops_0_bits_is_jalr
  wire :_core_io_lsu_dis_uops_0_bits_is_jal
  wire :_core_io_lsu_dis_uops_0_bits_is_sfb
  wire :_core_io_lsu_dis_uops_0_bits_br_mask, width: 8
  wire :_core_io_lsu_dis_uops_0_bits_br_tag, width: 3
  wire :_core_io_lsu_dis_uops_0_bits_ftq_idx, width: 4
  wire :_core_io_lsu_dis_uops_0_bits_edge_inst
  wire :_core_io_lsu_dis_uops_0_bits_pc_lob, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_taken
  wire :_core_io_lsu_dis_uops_0_bits_imm_packed, width: 20
  wire :_core_io_lsu_dis_uops_0_bits_csr_addr, width: 12
  wire :_core_io_lsu_dis_uops_0_bits_rob_idx, width: 5
  wire :_core_io_lsu_dis_uops_0_bits_ldq_idx, width: 3
  wire :_core_io_lsu_dis_uops_0_bits_stq_idx, width: 3
  wire :_core_io_lsu_dis_uops_0_bits_rxq_idx, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_pdst, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_prs1, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_prs2, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_prs3, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_prs1_busy
  wire :_core_io_lsu_dis_uops_0_bits_prs2_busy
  wire :_core_io_lsu_dis_uops_0_bits_prs3_busy
  wire :_core_io_lsu_dis_uops_0_bits_stale_pdst, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_exception
  wire :_core_io_lsu_dis_uops_0_bits_exc_cause, width: 64
  wire :_core_io_lsu_dis_uops_0_bits_bypassable
  wire :_core_io_lsu_dis_uops_0_bits_mem_cmd, width: 5
  wire :_core_io_lsu_dis_uops_0_bits_mem_size, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_mem_signed
  wire :_core_io_lsu_dis_uops_0_bits_is_fence
  wire :_core_io_lsu_dis_uops_0_bits_is_fencei
  wire :_core_io_lsu_dis_uops_0_bits_is_amo
  wire :_core_io_lsu_dis_uops_0_bits_uses_ldq
  wire :_core_io_lsu_dis_uops_0_bits_uses_stq
  wire :_core_io_lsu_dis_uops_0_bits_is_sys_pc2epc
  wire :_core_io_lsu_dis_uops_0_bits_is_unique
  wire :_core_io_lsu_dis_uops_0_bits_flush_on_commit
  wire :_core_io_lsu_dis_uops_0_bits_ldst_is_rs1
  wire :_core_io_lsu_dis_uops_0_bits_ldst, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_lrs1, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_lrs2, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_lrs3, width: 6
  wire :_core_io_lsu_dis_uops_0_bits_ldst_val
  wire :_core_io_lsu_dis_uops_0_bits_dst_rtype, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_lrs1_rtype, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_lrs2_rtype, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_frs3_en
  wire :_core_io_lsu_dis_uops_0_bits_fp_val
  wire :_core_io_lsu_dis_uops_0_bits_fp_single
  wire :_core_io_lsu_dis_uops_0_bits_xcpt_pf_if
  wire :_core_io_lsu_dis_uops_0_bits_xcpt_ae_if
  wire :_core_io_lsu_dis_uops_0_bits_xcpt_ma_if
  wire :_core_io_lsu_dis_uops_0_bits_bp_debug_if
  wire :_core_io_lsu_dis_uops_0_bits_bp_xcpt_if
  wire :_core_io_lsu_dis_uops_0_bits_debug_fsrc, width: 2
  wire :_core_io_lsu_dis_uops_0_bits_debug_tsrc, width: 2
  wire :_core_io_lsu_fp_stdata_valid
  wire :_core_io_lsu_fp_stdata_bits_uop_br_mask, width: 8
  wire :_core_io_lsu_fp_stdata_bits_uop_rob_idx, width: 5
  wire :_core_io_lsu_fp_stdata_bits_uop_stq_idx, width: 3
  wire :_core_io_lsu_fp_stdata_bits_data, width: 64
  wire :_core_io_lsu_commit_valids_0
  wire :_core_io_lsu_commit_uops_0_uses_ldq
  wire :_core_io_lsu_commit_uops_0_uses_stq
  wire :_core_io_lsu_commit_load_at_rob_head
  wire :_core_io_lsu_fence_dmem
  wire :_core_io_lsu_brupdate_b1_resolve_mask, width: 8
  wire :_core_io_lsu_brupdate_b1_mispredict_mask, width: 8
  wire :_core_io_lsu_brupdate_b2_uop_ldq_idx, width: 3
  wire :_core_io_lsu_brupdate_b2_uop_stq_idx, width: 3
  wire :_core_io_lsu_brupdate_b2_mispredict
  wire :_core_io_lsu_rob_head_idx, width: 5
  wire :_core_io_lsu_exception
  wire :_frontend_auto_icache_master_out_a_valid
  wire :_frontend_auto_icache_master_out_a_bits_address, width: 32
  wire :_frontend_io_cpu_fetchpacket_valid
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_valid
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_inst, width: 32
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_inst, width: 32
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_is_rvc
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_pc, width: 40
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_is_sfb
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_ftq_idx, width: 4
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_edge_inst
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_pc_lob, width: 6
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_taken
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_xcpt_pf_if
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_xcpt_ae_if
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_bp_debug_if
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_bp_xcpt_if
  wire :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_fsrc, width: 2
  wire :_frontend_io_cpu_get_pc_0_entry_cfi_idx_valid
  wire :_frontend_io_cpu_get_pc_0_entry_cfi_idx_bits, width: 2
  wire :_frontend_io_cpu_get_pc_0_entry_ras_idx, width: 5
  wire :_frontend_io_cpu_get_pc_0_entry_start_bank
  wire :_frontend_io_cpu_get_pc_0_pc, width: 40
  wire :_frontend_io_cpu_get_pc_0_com_pc, width: 40
  wire :_frontend_io_cpu_get_pc_0_next_val
  wire :_frontend_io_cpu_get_pc_0_next_pc, width: 40
  wire :_frontend_io_cpu_get_pc_1_entry_cfi_idx_bits, width: 2
  wire :_frontend_io_cpu_get_pc_1_entry_br_mask, width: 4
  wire :_frontend_io_cpu_get_pc_1_entry_cfi_is_call
  wire :_frontend_io_cpu_get_pc_1_entry_cfi_is_ret
  wire :_frontend_io_cpu_get_pc_1_entry_start_bank
  wire :_frontend_io_cpu_get_pc_1_ghist_old_history, width: 64
  wire :_frontend_io_cpu_get_pc_1_ghist_current_saw_branch_not_taken
  wire :_frontend_io_cpu_get_pc_1_ghist_new_saw_branch_not_taken
  wire :_frontend_io_cpu_get_pc_1_ghist_new_saw_branch_taken
  wire :_frontend_io_cpu_get_pc_1_ghist_ras_idx, width: 5
  wire :_frontend_io_cpu_get_pc_1_pc, width: 40
  wire :_frontend_io_cpu_perf_acquire
  wire :_frontend_io_cpu_perf_tlbMiss
  wire :_frontend_io_ptw_req_valid
  wire :_frontend_io_ptw_req_bits_bits_addr, width: 27
  wire :_frontend_io_ptw_req_bits_bits_need_gpa
  wire :_dcache_auto_out_a_valid
  wire :_dcache_auto_out_a_bits_opcode, width: 3
  wire :_dcache_auto_out_a_bits_param, width: 3
  wire :_dcache_auto_out_a_bits_size, width: 4
  wire :_dcache_auto_out_a_bits_source, width: 2
  wire :_dcache_auto_out_a_bits_address, width: 32
  wire :_dcache_auto_out_a_bits_mask, width: 8
  wire :_dcache_auto_out_a_bits_data, width: 64
  wire :_dcache_auto_out_b_ready
  wire :_dcache_auto_out_c_valid
  wire :_dcache_auto_out_c_bits_opcode, width: 3
  wire :_dcache_auto_out_c_bits_param, width: 3
  wire :_dcache_auto_out_c_bits_size, width: 4
  wire :_dcache_auto_out_c_bits_source, width: 2
  wire :_dcache_auto_out_c_bits_address, width: 32
  wire :_dcache_auto_out_c_bits_data, width: 64
  wire :_dcache_auto_out_d_ready
  wire :_dcache_auto_out_e_valid
  wire :_dcache_auto_out_e_bits_sink, width: 3
  wire :_dcache_io_lsu_req_ready
  wire :_dcache_io_lsu_resp_0_valid
  wire :_dcache_io_lsu_resp_0_bits_uop_ldq_idx, width: 3
  wire :_dcache_io_lsu_resp_0_bits_uop_stq_idx, width: 3
  wire :_dcache_io_lsu_resp_0_bits_uop_is_amo
  wire :_dcache_io_lsu_resp_0_bits_uop_uses_ldq
  wire :_dcache_io_lsu_resp_0_bits_uop_uses_stq
  wire :_dcache_io_lsu_resp_0_bits_data, width: 64
  wire :_dcache_io_lsu_resp_0_bits_is_hella
  wire :_dcache_io_lsu_nack_0_valid
  wire :_dcache_io_lsu_nack_0_bits_uop_ldq_idx, width: 3
  wire :_dcache_io_lsu_nack_0_bits_uop_stq_idx, width: 3
  wire :_dcache_io_lsu_nack_0_bits_uop_uses_ldq
  wire :_dcache_io_lsu_nack_0_bits_uop_uses_stq
  wire :_dcache_io_lsu_nack_0_bits_is_hella
  wire :_dcache_io_lsu_release_valid
  wire :_dcache_io_lsu_release_bits_address, width: 32
  wire :_dcache_io_lsu_ordered
  wire :_dcache_io_lsu_perf_acquire
  wire :_dcache_io_lsu_perf_release
  wire :_intXbar_auto_anon_out_0
  wire :_intXbar_auto_anon_out_1
  wire :_intXbar_auto_anon_out_2
  wire :_intXbar_auto_anon_out_3
  wire :_intXbar_auto_anon_out_4
  wire :_tlMasterXbar_auto_anon_in_1_a_ready
  wire :_tlMasterXbar_auto_anon_in_1_d_valid
  wire :_tlMasterXbar_auto_anon_in_1_d_bits_opcode, width: 3
  wire :_tlMasterXbar_auto_anon_in_1_d_bits_size, width: 4
  wire :_tlMasterXbar_auto_anon_in_1_d_bits_data, width: 64
  wire :_tlMasterXbar_auto_anon_in_0_a_ready
  wire :_tlMasterXbar_auto_anon_in_0_b_valid
  wire :_tlMasterXbar_auto_anon_in_0_b_bits_param, width: 2
  wire :_tlMasterXbar_auto_anon_in_0_b_bits_size, width: 4
  wire :_tlMasterXbar_auto_anon_in_0_b_bits_source, width: 2
  wire :_tlMasterXbar_auto_anon_in_0_b_bits_address, width: 32
  wire :_tlMasterXbar_auto_anon_in_0_c_ready
  wire :_tlMasterXbar_auto_anon_in_0_d_valid
  wire :_tlMasterXbar_auto_anon_in_0_d_bits_opcode, width: 3
  wire :_tlMasterXbar_auto_anon_in_0_d_bits_param, width: 2
  wire :_tlMasterXbar_auto_anon_in_0_d_bits_size, width: 4
  wire :_tlMasterXbar_auto_anon_in_0_d_bits_source, width: 2
  wire :_tlMasterXbar_auto_anon_in_0_d_bits_sink, width: 3
  wire :_tlMasterXbar_auto_anon_in_0_d_bits_data, width: 64
  wire :_tlMasterXbar_auto_anon_in_0_e_ready

  instance :tlMasterXbar, TlXbarMasterXbarBoomTileI2O1A32d64s3k3z4c
  port :clock => [:tlMasterXbar, :clock]
  port :reset => [:tlMasterXbar, :reset]
  port [:tlMasterXbar, :auto_anon_in_1_a_ready] => :_tlMasterXbar_auto_anon_in_1_a_ready
  port :_frontend_auto_icache_master_out_a_valid => [:tlMasterXbar, :auto_anon_in_1_a_valid]
  port :_frontend_auto_icache_master_out_a_bits_address => [:tlMasterXbar, :auto_anon_in_1_a_bits_address]
  port [:tlMasterXbar, :auto_anon_in_1_d_valid] => :_tlMasterXbar_auto_anon_in_1_d_valid
  port [:tlMasterXbar, :auto_anon_in_1_d_bits_opcode] => :_tlMasterXbar_auto_anon_in_1_d_bits_opcode
  port [:tlMasterXbar, :auto_anon_in_1_d_bits_size] => :_tlMasterXbar_auto_anon_in_1_d_bits_size
  port [:tlMasterXbar, :auto_anon_in_1_d_bits_data] => :_tlMasterXbar_auto_anon_in_1_d_bits_data
  port [:tlMasterXbar, :auto_anon_in_0_a_ready] => :_tlMasterXbar_auto_anon_in_0_a_ready
  port :_dcache_auto_out_a_valid => [:tlMasterXbar, :auto_anon_in_0_a_valid]
  port :_dcache_auto_out_a_bits_opcode => [:tlMasterXbar, :auto_anon_in_0_a_bits_opcode]
  port :_dcache_auto_out_a_bits_param => [:tlMasterXbar, :auto_anon_in_0_a_bits_param]
  port :_dcache_auto_out_a_bits_size => [:tlMasterXbar, :auto_anon_in_0_a_bits_size]
  port :_dcache_auto_out_a_bits_source => [:tlMasterXbar, :auto_anon_in_0_a_bits_source]
  port :_dcache_auto_out_a_bits_address => [:tlMasterXbar, :auto_anon_in_0_a_bits_address]
  port :_dcache_auto_out_a_bits_mask => [:tlMasterXbar, :auto_anon_in_0_a_bits_mask]
  port :_dcache_auto_out_a_bits_data => [:tlMasterXbar, :auto_anon_in_0_a_bits_data]
  port :_dcache_auto_out_b_ready => [:tlMasterXbar, :auto_anon_in_0_b_ready]
  port [:tlMasterXbar, :auto_anon_in_0_b_valid] => :_tlMasterXbar_auto_anon_in_0_b_valid
  port [:tlMasterXbar, :auto_anon_in_0_b_bits_param] => :_tlMasterXbar_auto_anon_in_0_b_bits_param
  port [:tlMasterXbar, :auto_anon_in_0_b_bits_size] => :_tlMasterXbar_auto_anon_in_0_b_bits_size
  port [:tlMasterXbar, :auto_anon_in_0_b_bits_source] => :_tlMasterXbar_auto_anon_in_0_b_bits_source
  port [:tlMasterXbar, :auto_anon_in_0_b_bits_address] => :_tlMasterXbar_auto_anon_in_0_b_bits_address
  port [:tlMasterXbar, :auto_anon_in_0_c_ready] => :_tlMasterXbar_auto_anon_in_0_c_ready
  port :_dcache_auto_out_c_valid => [:tlMasterXbar, :auto_anon_in_0_c_valid]
  port :_dcache_auto_out_c_bits_opcode => [:tlMasterXbar, :auto_anon_in_0_c_bits_opcode]
  port :_dcache_auto_out_c_bits_param => [:tlMasterXbar, :auto_anon_in_0_c_bits_param]
  port :_dcache_auto_out_c_bits_size => [:tlMasterXbar, :auto_anon_in_0_c_bits_size]
  port :_dcache_auto_out_c_bits_source => [:tlMasterXbar, :auto_anon_in_0_c_bits_source]
  port :_dcache_auto_out_c_bits_address => [:tlMasterXbar, :auto_anon_in_0_c_bits_address]
  port :_dcache_auto_out_c_bits_data => [:tlMasterXbar, :auto_anon_in_0_c_bits_data]
  port :_dcache_auto_out_d_ready => [:tlMasterXbar, :auto_anon_in_0_d_ready]
  port [:tlMasterXbar, :auto_anon_in_0_d_valid] => :_tlMasterXbar_auto_anon_in_0_d_valid
  port [:tlMasterXbar, :auto_anon_in_0_d_bits_opcode] => :_tlMasterXbar_auto_anon_in_0_d_bits_opcode
  port [:tlMasterXbar, :auto_anon_in_0_d_bits_param] => :_tlMasterXbar_auto_anon_in_0_d_bits_param
  port [:tlMasterXbar, :auto_anon_in_0_d_bits_size] => :_tlMasterXbar_auto_anon_in_0_d_bits_size
  port [:tlMasterXbar, :auto_anon_in_0_d_bits_source] => :_tlMasterXbar_auto_anon_in_0_d_bits_source
  port [:tlMasterXbar, :auto_anon_in_0_d_bits_sink] => :_tlMasterXbar_auto_anon_in_0_d_bits_sink
  port [:tlMasterXbar, :auto_anon_in_0_d_bits_data] => :_tlMasterXbar_auto_anon_in_0_d_bits_data
  port [:tlMasterXbar, :auto_anon_in_0_e_ready] => :_tlMasterXbar_auto_anon_in_0_e_ready
  port :_dcache_auto_out_e_valid => [:tlMasterXbar, :auto_anon_in_0_e_valid]
  port :_dcache_auto_out_e_bits_sink => [:tlMasterXbar, :auto_anon_in_0_e_bits_sink]
  port :auto_buffer_out_a_ready => [:tlMasterXbar, :auto_anon_out_a_ready]
  port [:tlMasterXbar, :auto_anon_out_a_valid] => :auto_buffer_out_a_valid
  port [:tlMasterXbar, :auto_anon_out_a_bits_opcode] => :auto_buffer_out_a_bits_opcode
  port [:tlMasterXbar, :auto_anon_out_a_bits_param] => :auto_buffer_out_a_bits_param
  port [:tlMasterXbar, :auto_anon_out_a_bits_size] => :auto_buffer_out_a_bits_size
  port [:tlMasterXbar, :auto_anon_out_a_bits_source] => :auto_buffer_out_a_bits_source
  port [:tlMasterXbar, :auto_anon_out_a_bits_address] => :auto_buffer_out_a_bits_address
  port [:tlMasterXbar, :auto_anon_out_a_bits_mask] => :auto_buffer_out_a_bits_mask
  port [:tlMasterXbar, :auto_anon_out_a_bits_data] => :auto_buffer_out_a_bits_data
  port [:tlMasterXbar, :auto_anon_out_b_ready] => :auto_buffer_out_b_ready
  port :auto_buffer_out_b_valid => [:tlMasterXbar, :auto_anon_out_b_valid]
  port :auto_buffer_out_b_bits_opcode => [:tlMasterXbar, :auto_anon_out_b_bits_opcode]
  port :auto_buffer_out_b_bits_param => [:tlMasterXbar, :auto_anon_out_b_bits_param]
  port :auto_buffer_out_b_bits_size => [:tlMasterXbar, :auto_anon_out_b_bits_size]
  port :auto_buffer_out_b_bits_source => [:tlMasterXbar, :auto_anon_out_b_bits_source]
  port :auto_buffer_out_b_bits_address => [:tlMasterXbar, :auto_anon_out_b_bits_address]
  port :auto_buffer_out_b_bits_mask => [:tlMasterXbar, :auto_anon_out_b_bits_mask]
  port :auto_buffer_out_b_bits_corrupt => [:tlMasterXbar, :auto_anon_out_b_bits_corrupt]
  port :auto_buffer_out_c_ready => [:tlMasterXbar, :auto_anon_out_c_ready]
  port [:tlMasterXbar, :auto_anon_out_c_valid] => :auto_buffer_out_c_valid
  port [:tlMasterXbar, :auto_anon_out_c_bits_opcode] => :auto_buffer_out_c_bits_opcode
  port [:tlMasterXbar, :auto_anon_out_c_bits_param] => :auto_buffer_out_c_bits_param
  port [:tlMasterXbar, :auto_anon_out_c_bits_size] => :auto_buffer_out_c_bits_size
  port [:tlMasterXbar, :auto_anon_out_c_bits_source] => :auto_buffer_out_c_bits_source
  port [:tlMasterXbar, :auto_anon_out_c_bits_address] => :auto_buffer_out_c_bits_address
  port [:tlMasterXbar, :auto_anon_out_c_bits_data] => :auto_buffer_out_c_bits_data
  port [:tlMasterXbar, :auto_anon_out_d_ready] => :auto_buffer_out_d_ready
  port :auto_buffer_out_d_valid => [:tlMasterXbar, :auto_anon_out_d_valid]
  port :auto_buffer_out_d_bits_opcode => [:tlMasterXbar, :auto_anon_out_d_bits_opcode]
  port :auto_buffer_out_d_bits_param => [:tlMasterXbar, :auto_anon_out_d_bits_param]
  port :auto_buffer_out_d_bits_size => [:tlMasterXbar, :auto_anon_out_d_bits_size]
  port :auto_buffer_out_d_bits_source => [:tlMasterXbar, :auto_anon_out_d_bits_source]
  port :auto_buffer_out_d_bits_sink => [:tlMasterXbar, :auto_anon_out_d_bits_sink]
  port :auto_buffer_out_d_bits_denied => [:tlMasterXbar, :auto_anon_out_d_bits_denied]
  port :auto_buffer_out_d_bits_data => [:tlMasterXbar, :auto_anon_out_d_bits_data]
  port :auto_buffer_out_d_bits_corrupt => [:tlMasterXbar, :auto_anon_out_d_bits_corrupt]
  port :auto_buffer_out_e_ready => [:tlMasterXbar, :auto_anon_out_e_ready]
  port [:tlMasterXbar, :auto_anon_out_e_valid] => :auto_buffer_out_e_valid
  port [:tlMasterXbar, :auto_anon_out_e_bits_sink] => :auto_buffer_out_e_bits_sink

  instance :intXbar, IntXbarI4O1
  port :auto_int_local_in_3_0 => [:intXbar, :auto_anon_in_3_0]
  port :auto_int_local_in_2_0 => [:intXbar, :auto_anon_in_2_0]
  port :auto_int_local_in_1_0 => [:intXbar, :auto_anon_in_1_0]
  port :auto_int_local_in_1_1 => [:intXbar, :auto_anon_in_1_1]
  port :auto_int_local_in_0_0 => [:intXbar, :auto_anon_in_0_0]
  port [:intXbar, :auto_anon_out_0] => :_intXbar_auto_anon_out_0
  port [:intXbar, :auto_anon_out_1] => :_intXbar_auto_anon_out_1
  port [:intXbar, :auto_anon_out_2] => :_intXbar_auto_anon_out_2
  port [:intXbar, :auto_anon_out_3] => :_intXbar_auto_anon_out_3
  port [:intXbar, :auto_anon_out_4] => :_intXbar_auto_anon_out_4

  instance :dcache, BoomNonBlockingDCache
  port :clock => [:dcache, :clock]
  port :reset => [:dcache, :reset]
  port :_tlMasterXbar_auto_anon_in_0_a_ready => [:dcache, :auto_out_a_ready]
  port [:dcache, :auto_out_a_valid] => :_dcache_auto_out_a_valid
  port [:dcache, :auto_out_a_bits_opcode] => :_dcache_auto_out_a_bits_opcode
  port [:dcache, :auto_out_a_bits_param] => :_dcache_auto_out_a_bits_param
  port [:dcache, :auto_out_a_bits_size] => :_dcache_auto_out_a_bits_size
  port [:dcache, :auto_out_a_bits_source] => :_dcache_auto_out_a_bits_source
  port [:dcache, :auto_out_a_bits_address] => :_dcache_auto_out_a_bits_address
  port [:dcache, :auto_out_a_bits_mask] => :_dcache_auto_out_a_bits_mask
  port [:dcache, :auto_out_a_bits_data] => :_dcache_auto_out_a_bits_data
  port [:dcache, :auto_out_b_ready] => :_dcache_auto_out_b_ready
  port :_tlMasterXbar_auto_anon_in_0_b_valid => [:dcache, :auto_out_b_valid]
  port :_tlMasterXbar_auto_anon_in_0_b_bits_param => [:dcache, :auto_out_b_bits_param]
  port :_tlMasterXbar_auto_anon_in_0_b_bits_size => [:dcache, :auto_out_b_bits_size]
  port :_tlMasterXbar_auto_anon_in_0_b_bits_source => [:dcache, :auto_out_b_bits_source]
  port :_tlMasterXbar_auto_anon_in_0_b_bits_address => [:dcache, :auto_out_b_bits_address]
  port :_tlMasterXbar_auto_anon_in_0_c_ready => [:dcache, :auto_out_c_ready]
  port [:dcache, :auto_out_c_valid] => :_dcache_auto_out_c_valid
  port [:dcache, :auto_out_c_bits_opcode] => :_dcache_auto_out_c_bits_opcode
  port [:dcache, :auto_out_c_bits_param] => :_dcache_auto_out_c_bits_param
  port [:dcache, :auto_out_c_bits_size] => :_dcache_auto_out_c_bits_size
  port [:dcache, :auto_out_c_bits_source] => :_dcache_auto_out_c_bits_source
  port [:dcache, :auto_out_c_bits_address] => :_dcache_auto_out_c_bits_address
  port [:dcache, :auto_out_c_bits_data] => :_dcache_auto_out_c_bits_data
  port [:dcache, :auto_out_d_ready] => :_dcache_auto_out_d_ready
  port :_tlMasterXbar_auto_anon_in_0_d_valid => [:dcache, :auto_out_d_valid]
  port :_tlMasterXbar_auto_anon_in_0_d_bits_opcode => [:dcache, :auto_out_d_bits_opcode]
  port :_tlMasterXbar_auto_anon_in_0_d_bits_param => [:dcache, :auto_out_d_bits_param]
  port :_tlMasterXbar_auto_anon_in_0_d_bits_size => [:dcache, :auto_out_d_bits_size]
  port :_tlMasterXbar_auto_anon_in_0_d_bits_source => [:dcache, :auto_out_d_bits_source]
  port :_tlMasterXbar_auto_anon_in_0_d_bits_sink => [:dcache, :auto_out_d_bits_sink]
  port :_tlMasterXbar_auto_anon_in_0_d_bits_data => [:dcache, :auto_out_d_bits_data]
  port :_tlMasterXbar_auto_anon_in_0_e_ready => [:dcache, :auto_out_e_ready]
  port [:dcache, :auto_out_e_valid] => :_dcache_auto_out_e_valid
  port [:dcache, :auto_out_e_bits_sink] => :_dcache_auto_out_e_bits_sink
  port [:dcache, :io_lsu_req_ready] => :_dcache_io_lsu_req_ready
  port :_lsu_io_dmem_req_valid => [:dcache, :io_lsu_req_valid]
  port :_lsu_io_dmem_req_bits_0_valid => [:dcache, :io_lsu_req_bits_0_valid]
  port :_lsu_io_dmem_req_bits_0_bits_uop_uopc => [:dcache, :io_lsu_req_bits_0_bits_uop_uopc]
  port :_lsu_io_dmem_req_bits_0_bits_uop_inst => [:dcache, :io_lsu_req_bits_0_bits_uop_inst]
  port :_lsu_io_dmem_req_bits_0_bits_uop_debug_inst => [:dcache, :io_lsu_req_bits_0_bits_uop_debug_inst]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_rvc => [:dcache, :io_lsu_req_bits_0_bits_uop_is_rvc]
  port :_lsu_io_dmem_req_bits_0_bits_uop_debug_pc => [:dcache, :io_lsu_req_bits_0_bits_uop_debug_pc]
  port :_lsu_io_dmem_req_bits_0_bits_uop_iq_type => [:dcache, :io_lsu_req_bits_0_bits_uop_iq_type]
  port :_lsu_io_dmem_req_bits_0_bits_uop_fu_code => [:dcache, :io_lsu_req_bits_0_bits_uop_fu_code]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_br_type => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_br_type]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op1_sel => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_op1_sel]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op2_sel => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_op2_sel]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_imm_sel => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_imm_sel]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op_fcn => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_op_fcn]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_fcn_dw]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_csr_cmd]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_load => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_is_load]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_sta => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_is_sta]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_std => [:dcache, :io_lsu_req_bits_0_bits_uop_ctrl_is_std]
  port :_lsu_io_dmem_req_bits_0_bits_uop_iw_state => [:dcache, :io_lsu_req_bits_0_bits_uop_iw_state]
  port :_lsu_io_dmem_req_bits_0_bits_uop_iw_p1_poisoned => [:dcache, :io_lsu_req_bits_0_bits_uop_iw_p1_poisoned]
  port :_lsu_io_dmem_req_bits_0_bits_uop_iw_p2_poisoned => [:dcache, :io_lsu_req_bits_0_bits_uop_iw_p2_poisoned]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_br => [:dcache, :io_lsu_req_bits_0_bits_uop_is_br]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_jalr => [:dcache, :io_lsu_req_bits_0_bits_uop_is_jalr]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_jal => [:dcache, :io_lsu_req_bits_0_bits_uop_is_jal]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_sfb => [:dcache, :io_lsu_req_bits_0_bits_uop_is_sfb]
  port :_lsu_io_dmem_req_bits_0_bits_uop_br_mask => [:dcache, :io_lsu_req_bits_0_bits_uop_br_mask]
  port :_lsu_io_dmem_req_bits_0_bits_uop_br_tag => [:dcache, :io_lsu_req_bits_0_bits_uop_br_tag]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ftq_idx => [:dcache, :io_lsu_req_bits_0_bits_uop_ftq_idx]
  port :_lsu_io_dmem_req_bits_0_bits_uop_edge_inst => [:dcache, :io_lsu_req_bits_0_bits_uop_edge_inst]
  port :_lsu_io_dmem_req_bits_0_bits_uop_pc_lob => [:dcache, :io_lsu_req_bits_0_bits_uop_pc_lob]
  port :_lsu_io_dmem_req_bits_0_bits_uop_taken => [:dcache, :io_lsu_req_bits_0_bits_uop_taken]
  port :_lsu_io_dmem_req_bits_0_bits_uop_imm_packed => [:dcache, :io_lsu_req_bits_0_bits_uop_imm_packed]
  port :_lsu_io_dmem_req_bits_0_bits_uop_csr_addr => [:dcache, :io_lsu_req_bits_0_bits_uop_csr_addr]
  port :_lsu_io_dmem_req_bits_0_bits_uop_rob_idx => [:dcache, :io_lsu_req_bits_0_bits_uop_rob_idx]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ldq_idx => [:dcache, :io_lsu_req_bits_0_bits_uop_ldq_idx]
  port :_lsu_io_dmem_req_bits_0_bits_uop_stq_idx => [:dcache, :io_lsu_req_bits_0_bits_uop_stq_idx]
  port :_lsu_io_dmem_req_bits_0_bits_uop_rxq_idx => [:dcache, :io_lsu_req_bits_0_bits_uop_rxq_idx]
  port :_lsu_io_dmem_req_bits_0_bits_uop_pdst => [:dcache, :io_lsu_req_bits_0_bits_uop_pdst]
  port :_lsu_io_dmem_req_bits_0_bits_uop_prs1 => [:dcache, :io_lsu_req_bits_0_bits_uop_prs1]
  port :_lsu_io_dmem_req_bits_0_bits_uop_prs2 => [:dcache, :io_lsu_req_bits_0_bits_uop_prs2]
  port :_lsu_io_dmem_req_bits_0_bits_uop_prs3 => [:dcache, :io_lsu_req_bits_0_bits_uop_prs3]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ppred => [:dcache, :io_lsu_req_bits_0_bits_uop_ppred]
  port :_lsu_io_dmem_req_bits_0_bits_uop_prs1_busy => [:dcache, :io_lsu_req_bits_0_bits_uop_prs1_busy]
  port :_lsu_io_dmem_req_bits_0_bits_uop_prs2_busy => [:dcache, :io_lsu_req_bits_0_bits_uop_prs2_busy]
  port :_lsu_io_dmem_req_bits_0_bits_uop_prs3_busy => [:dcache, :io_lsu_req_bits_0_bits_uop_prs3_busy]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ppred_busy => [:dcache, :io_lsu_req_bits_0_bits_uop_ppred_busy]
  port :_lsu_io_dmem_req_bits_0_bits_uop_stale_pdst => [:dcache, :io_lsu_req_bits_0_bits_uop_stale_pdst]
  port :_lsu_io_dmem_req_bits_0_bits_uop_exception => [:dcache, :io_lsu_req_bits_0_bits_uop_exception]
  port :_lsu_io_dmem_req_bits_0_bits_uop_exc_cause => [:dcache, :io_lsu_req_bits_0_bits_uop_exc_cause]
  port :_lsu_io_dmem_req_bits_0_bits_uop_bypassable => [:dcache, :io_lsu_req_bits_0_bits_uop_bypassable]
  port :_lsu_io_dmem_req_bits_0_bits_uop_mem_cmd => [:dcache, :io_lsu_req_bits_0_bits_uop_mem_cmd]
  port :_lsu_io_dmem_req_bits_0_bits_uop_mem_size => [:dcache, :io_lsu_req_bits_0_bits_uop_mem_size]
  port :_lsu_io_dmem_req_bits_0_bits_uop_mem_signed => [:dcache, :io_lsu_req_bits_0_bits_uop_mem_signed]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_fence => [:dcache, :io_lsu_req_bits_0_bits_uop_is_fence]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_fencei => [:dcache, :io_lsu_req_bits_0_bits_uop_is_fencei]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_amo => [:dcache, :io_lsu_req_bits_0_bits_uop_is_amo]
  port :_lsu_io_dmem_req_bits_0_bits_uop_uses_ldq => [:dcache, :io_lsu_req_bits_0_bits_uop_uses_ldq]
  port :_lsu_io_dmem_req_bits_0_bits_uop_uses_stq => [:dcache, :io_lsu_req_bits_0_bits_uop_uses_stq]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_sys_pc2epc => [:dcache, :io_lsu_req_bits_0_bits_uop_is_sys_pc2epc]
  port :_lsu_io_dmem_req_bits_0_bits_uop_is_unique => [:dcache, :io_lsu_req_bits_0_bits_uop_is_unique]
  port :_lsu_io_dmem_req_bits_0_bits_uop_flush_on_commit => [:dcache, :io_lsu_req_bits_0_bits_uop_flush_on_commit]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ldst_is_rs1 => [:dcache, :io_lsu_req_bits_0_bits_uop_ldst_is_rs1]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ldst => [:dcache, :io_lsu_req_bits_0_bits_uop_ldst]
  port :_lsu_io_dmem_req_bits_0_bits_uop_lrs1 => [:dcache, :io_lsu_req_bits_0_bits_uop_lrs1]
  port :_lsu_io_dmem_req_bits_0_bits_uop_lrs2 => [:dcache, :io_lsu_req_bits_0_bits_uop_lrs2]
  port :_lsu_io_dmem_req_bits_0_bits_uop_lrs3 => [:dcache, :io_lsu_req_bits_0_bits_uop_lrs3]
  port :_lsu_io_dmem_req_bits_0_bits_uop_ldst_val => [:dcache, :io_lsu_req_bits_0_bits_uop_ldst_val]
  port :_lsu_io_dmem_req_bits_0_bits_uop_dst_rtype => [:dcache, :io_lsu_req_bits_0_bits_uop_dst_rtype]
  port :_lsu_io_dmem_req_bits_0_bits_uop_lrs1_rtype => [:dcache, :io_lsu_req_bits_0_bits_uop_lrs1_rtype]
  port :_lsu_io_dmem_req_bits_0_bits_uop_lrs2_rtype => [:dcache, :io_lsu_req_bits_0_bits_uop_lrs2_rtype]
  port :_lsu_io_dmem_req_bits_0_bits_uop_frs3_en => [:dcache, :io_lsu_req_bits_0_bits_uop_frs3_en]
  port :_lsu_io_dmem_req_bits_0_bits_uop_fp_val => [:dcache, :io_lsu_req_bits_0_bits_uop_fp_val]
  port :_lsu_io_dmem_req_bits_0_bits_uop_fp_single => [:dcache, :io_lsu_req_bits_0_bits_uop_fp_single]
  port :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_pf_if => [:dcache, :io_lsu_req_bits_0_bits_uop_xcpt_pf_if]
  port :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_ae_if => [:dcache, :io_lsu_req_bits_0_bits_uop_xcpt_ae_if]
  port :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_ma_if => [:dcache, :io_lsu_req_bits_0_bits_uop_xcpt_ma_if]
  port :_lsu_io_dmem_req_bits_0_bits_uop_bp_debug_if => [:dcache, :io_lsu_req_bits_0_bits_uop_bp_debug_if]
  port :_lsu_io_dmem_req_bits_0_bits_uop_bp_xcpt_if => [:dcache, :io_lsu_req_bits_0_bits_uop_bp_xcpt_if]
  port :_lsu_io_dmem_req_bits_0_bits_uop_debug_fsrc => [:dcache, :io_lsu_req_bits_0_bits_uop_debug_fsrc]
  port :_lsu_io_dmem_req_bits_0_bits_uop_debug_tsrc => [:dcache, :io_lsu_req_bits_0_bits_uop_debug_tsrc]
  port :_lsu_io_dmem_req_bits_0_bits_addr => [:dcache, :io_lsu_req_bits_0_bits_addr]
  port :_lsu_io_dmem_req_bits_0_bits_data => [:dcache, :io_lsu_req_bits_0_bits_data]
  port :_lsu_io_dmem_req_bits_0_bits_is_hella => [:dcache, :io_lsu_req_bits_0_bits_is_hella]
  port :_lsu_io_dmem_s1_kill_0 => [:dcache, :io_lsu_s1_kill_0]
  port [:dcache, :io_lsu_resp_0_valid] => :_dcache_io_lsu_resp_0_valid
  port [:dcache, :io_lsu_resp_0_bits_uop_ldq_idx] => :_dcache_io_lsu_resp_0_bits_uop_ldq_idx
  port [:dcache, :io_lsu_resp_0_bits_uop_stq_idx] => :_dcache_io_lsu_resp_0_bits_uop_stq_idx
  port [:dcache, :io_lsu_resp_0_bits_uop_is_amo] => :_dcache_io_lsu_resp_0_bits_uop_is_amo
  port [:dcache, :io_lsu_resp_0_bits_uop_uses_ldq] => :_dcache_io_lsu_resp_0_bits_uop_uses_ldq
  port [:dcache, :io_lsu_resp_0_bits_uop_uses_stq] => :_dcache_io_lsu_resp_0_bits_uop_uses_stq
  port [:dcache, :io_lsu_resp_0_bits_data] => :_dcache_io_lsu_resp_0_bits_data
  port [:dcache, :io_lsu_resp_0_bits_is_hella] => :_dcache_io_lsu_resp_0_bits_is_hella
  port [:dcache, :io_lsu_nack_0_valid] => :_dcache_io_lsu_nack_0_valid
  port [:dcache, :io_lsu_nack_0_bits_uop_ldq_idx] => :_dcache_io_lsu_nack_0_bits_uop_ldq_idx
  port [:dcache, :io_lsu_nack_0_bits_uop_stq_idx] => :_dcache_io_lsu_nack_0_bits_uop_stq_idx
  port [:dcache, :io_lsu_nack_0_bits_uop_uses_ldq] => :_dcache_io_lsu_nack_0_bits_uop_uses_ldq
  port [:dcache, :io_lsu_nack_0_bits_uop_uses_stq] => :_dcache_io_lsu_nack_0_bits_uop_uses_stq
  port [:dcache, :io_lsu_nack_0_bits_is_hella] => :_dcache_io_lsu_nack_0_bits_is_hella
  port :_lsu_io_dmem_brupdate_b1_resolve_mask => [:dcache, :io_lsu_brupdate_b1_resolve_mask]
  port :_lsu_io_dmem_brupdate_b1_mispredict_mask => [:dcache, :io_lsu_brupdate_b1_mispredict_mask]
  port :_lsu_io_dmem_exception => [:dcache, :io_lsu_exception]
  port :_lsu_io_dmem_release_ready => [:dcache, :io_lsu_release_ready]
  port [:dcache, :io_lsu_release_valid] => :_dcache_io_lsu_release_valid
  port [:dcache, :io_lsu_release_bits_address] => :_dcache_io_lsu_release_bits_address
  port :_lsu_io_dmem_force_order => [:dcache, :io_lsu_force_order]
  port [:dcache, :io_lsu_ordered] => :_dcache_io_lsu_ordered
  port [:dcache, :io_lsu_perf_acquire] => :_dcache_io_lsu_perf_acquire
  port [:dcache, :io_lsu_perf_release] => :_dcache_io_lsu_perf_release

  instance :frontend, BoomFrontend
  port :clock => [:frontend, :clock]
  port :reset => [:frontend, :reset]
  port :_tlMasterXbar_auto_anon_in_1_a_ready => [:frontend, :auto_icache_master_out_a_ready]
  port [:frontend, :auto_icache_master_out_a_valid] => :_frontend_auto_icache_master_out_a_valid
  port [:frontend, :auto_icache_master_out_a_bits_address] => :_frontend_auto_icache_master_out_a_bits_address
  port :_tlMasterXbar_auto_anon_in_1_d_valid => [:frontend, :auto_icache_master_out_d_valid]
  port :_tlMasterXbar_auto_anon_in_1_d_bits_opcode => [:frontend, :auto_icache_master_out_d_bits_opcode]
  port :_tlMasterXbar_auto_anon_in_1_d_bits_size => [:frontend, :auto_icache_master_out_d_bits_size]
  port :_tlMasterXbar_auto_anon_in_1_d_bits_data => [:frontend, :auto_icache_master_out_d_bits_data]
  port :_core_io_ifu_fetchpacket_ready => [:frontend, :io_cpu_fetchpacket_ready]
  port [:frontend, :io_cpu_fetchpacket_valid] => :_frontend_io_cpu_fetchpacket_valid
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_valid] => :_frontend_io_cpu_fetchpacket_bits_uops_0_valid
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_inst] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_inst
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_debug_inst] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_inst
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_is_rvc] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_is_rvc
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_debug_pc] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_pc
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_is_sfb] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_is_sfb
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_ftq_idx] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_ftq_idx
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_edge_inst] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_edge_inst
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_pc_lob] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_pc_lob
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_taken] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_taken
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_xcpt_pf_if] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_xcpt_pf_if
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_xcpt_ae_if] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_xcpt_ae_if
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_bp_debug_if] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_bp_debug_if
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_bp_xcpt_if] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_bp_xcpt_if
  port [:frontend, :io_cpu_fetchpacket_bits_uops_0_bits_debug_fsrc] => :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_fsrc
  port :_core_io_ifu_get_pc_0_ftq_idx => [:frontend, :io_cpu_get_pc_0_ftq_idx]
  port [:frontend, :io_cpu_get_pc_0_entry_cfi_idx_valid] => :_frontend_io_cpu_get_pc_0_entry_cfi_idx_valid
  port [:frontend, :io_cpu_get_pc_0_entry_cfi_idx_bits] => :_frontend_io_cpu_get_pc_0_entry_cfi_idx_bits
  port [:frontend, :io_cpu_get_pc_0_entry_ras_idx] => :_frontend_io_cpu_get_pc_0_entry_ras_idx
  port [:frontend, :io_cpu_get_pc_0_entry_start_bank] => :_frontend_io_cpu_get_pc_0_entry_start_bank
  port [:frontend, :io_cpu_get_pc_0_pc] => :_frontend_io_cpu_get_pc_0_pc
  port [:frontend, :io_cpu_get_pc_0_com_pc] => :_frontend_io_cpu_get_pc_0_com_pc
  port [:frontend, :io_cpu_get_pc_0_next_val] => :_frontend_io_cpu_get_pc_0_next_val
  port [:frontend, :io_cpu_get_pc_0_next_pc] => :_frontend_io_cpu_get_pc_0_next_pc
  port :_core_io_ifu_get_pc_1_ftq_idx => [:frontend, :io_cpu_get_pc_1_ftq_idx]
  port [:frontend, :io_cpu_get_pc_1_entry_cfi_idx_bits] => :_frontend_io_cpu_get_pc_1_entry_cfi_idx_bits
  port [:frontend, :io_cpu_get_pc_1_entry_br_mask] => :_frontend_io_cpu_get_pc_1_entry_br_mask
  port [:frontend, :io_cpu_get_pc_1_entry_cfi_is_call] => :_frontend_io_cpu_get_pc_1_entry_cfi_is_call
  port [:frontend, :io_cpu_get_pc_1_entry_cfi_is_ret] => :_frontend_io_cpu_get_pc_1_entry_cfi_is_ret
  port [:frontend, :io_cpu_get_pc_1_entry_start_bank] => :_frontend_io_cpu_get_pc_1_entry_start_bank
  port [:frontend, :io_cpu_get_pc_1_ghist_old_history] => :_frontend_io_cpu_get_pc_1_ghist_old_history
  port [:frontend, :io_cpu_get_pc_1_ghist_current_saw_branch_not_taken] => :_frontend_io_cpu_get_pc_1_ghist_current_saw_branch_not_taken
  port [:frontend, :io_cpu_get_pc_1_ghist_new_saw_branch_not_taken] => :_frontend_io_cpu_get_pc_1_ghist_new_saw_branch_not_taken
  port [:frontend, :io_cpu_get_pc_1_ghist_new_saw_branch_taken] => :_frontend_io_cpu_get_pc_1_ghist_new_saw_branch_taken
  port [:frontend, :io_cpu_get_pc_1_ghist_ras_idx] => :_frontend_io_cpu_get_pc_1_ghist_ras_idx
  port [:frontend, :io_cpu_get_pc_1_pc] => :_frontend_io_cpu_get_pc_1_pc
  port :_core_io_ifu_sfence_valid => [:frontend, :io_cpu_sfence_valid]
  port :_core_io_ifu_sfence_bits_rs1 => [:frontend, :io_cpu_sfence_bits_rs1]
  port :_core_io_ifu_sfence_bits_rs2 => [:frontend, :io_cpu_sfence_bits_rs2]
  port :_core_io_ifu_sfence_bits_addr => [:frontend, :io_cpu_sfence_bits_addr]
  port :_core_io_ifu_brupdate_b2_uop_ftq_idx => [:frontend, :io_cpu_brupdate_b2_uop_ftq_idx]
  port :_core_io_ifu_brupdate_b2_uop_pc_lob => [:frontend, :io_cpu_brupdate_b2_uop_pc_lob]
  port :_core_io_ifu_brupdate_b2_mispredict => [:frontend, :io_cpu_brupdate_b2_mispredict]
  port :_core_io_ifu_brupdate_b2_taken => [:frontend, :io_cpu_brupdate_b2_taken]
  port :_core_io_ifu_redirect_flush => [:frontend, :io_cpu_redirect_flush]
  port :_core_io_ifu_redirect_val => [:frontend, :io_cpu_redirect_val]
  port :_core_io_ifu_redirect_pc => [:frontend, :io_cpu_redirect_pc]
  port :_core_io_ifu_redirect_ftq_idx => [:frontend, :io_cpu_redirect_ftq_idx]
  port :_core_io_ifu_redirect_ghist_old_history => [:frontend, :io_cpu_redirect_ghist_old_history]
  port :_core_io_ifu_redirect_ghist_current_saw_branch_not_taken => [:frontend, :io_cpu_redirect_ghist_current_saw_branch_not_taken]
  port :_core_io_ifu_redirect_ghist_new_saw_branch_not_taken => [:frontend, :io_cpu_redirect_ghist_new_saw_branch_not_taken]
  port :_core_io_ifu_redirect_ghist_new_saw_branch_taken => [:frontend, :io_cpu_redirect_ghist_new_saw_branch_taken]
  port :_core_io_ifu_redirect_ghist_ras_idx => [:frontend, :io_cpu_redirect_ghist_ras_idx]
  port :_core_io_ifu_commit_valid => [:frontend, :io_cpu_commit_valid]
  port :_core_io_ifu_commit_bits => [:frontend, :io_cpu_commit_bits]
  port :_core_io_ifu_flush_icache => [:frontend, :io_cpu_flush_icache]
  port [:frontend, :io_cpu_perf_acquire] => :_frontend_io_cpu_perf_acquire
  port [:frontend, :io_cpu_perf_tlbMiss] => :_frontend_io_cpu_perf_tlbMiss
  port :_ptw_io_requestor_1_req_ready => [:frontend, :io_ptw_req_ready]
  port [:frontend, :io_ptw_req_valid] => :_frontend_io_ptw_req_valid
  port [:frontend, :io_ptw_req_bits_bits_addr] => :_frontend_io_ptw_req_bits_bits_addr
  port [:frontend, :io_ptw_req_bits_bits_need_gpa] => :_frontend_io_ptw_req_bits_bits_need_gpa
  port :_ptw_io_requestor_1_resp_valid => [:frontend, :io_ptw_resp_valid]
  port :_ptw_io_requestor_1_resp_bits_ae_ptw => [:frontend, :io_ptw_resp_bits_ae_ptw]
  port :_ptw_io_requestor_1_resp_bits_ae_final => [:frontend, :io_ptw_resp_bits_ae_final]
  port :_ptw_io_requestor_1_resp_bits_pf => [:frontend, :io_ptw_resp_bits_pf]
  port :_ptw_io_requestor_1_resp_bits_gf => [:frontend, :io_ptw_resp_bits_gf]
  port :_ptw_io_requestor_1_resp_bits_hr => [:frontend, :io_ptw_resp_bits_hr]
  port :_ptw_io_requestor_1_resp_bits_hw => [:frontend, :io_ptw_resp_bits_hw]
  port :_ptw_io_requestor_1_resp_bits_hx => [:frontend, :io_ptw_resp_bits_hx]
  port :_ptw_io_requestor_1_resp_bits_pte_ppn => [:frontend, :io_ptw_resp_bits_pte_ppn]
  port :_ptw_io_requestor_1_resp_bits_pte_d => [:frontend, :io_ptw_resp_bits_pte_d]
  port :_ptw_io_requestor_1_resp_bits_pte_a => [:frontend, :io_ptw_resp_bits_pte_a]
  port :_ptw_io_requestor_1_resp_bits_pte_g => [:frontend, :io_ptw_resp_bits_pte_g]
  port :_ptw_io_requestor_1_resp_bits_pte_u => [:frontend, :io_ptw_resp_bits_pte_u]
  port :_ptw_io_requestor_1_resp_bits_pte_x => [:frontend, :io_ptw_resp_bits_pte_x]
  port :_ptw_io_requestor_1_resp_bits_pte_w => [:frontend, :io_ptw_resp_bits_pte_w]
  port :_ptw_io_requestor_1_resp_bits_pte_r => [:frontend, :io_ptw_resp_bits_pte_r]
  port :_ptw_io_requestor_1_resp_bits_pte_v => [:frontend, :io_ptw_resp_bits_pte_v]
  port :_ptw_io_requestor_1_resp_bits_level => [:frontend, :io_ptw_resp_bits_level]
  port :_ptw_io_requestor_1_resp_bits_homogeneous => [:frontend, :io_ptw_resp_bits_homogeneous]
  port :_ptw_io_requestor_1_ptbr_mode => [:frontend, :io_ptw_ptbr_mode]
  port :_ptw_io_requestor_1_status_debug => [:frontend, :io_ptw_status_debug]
  port :_ptw_io_requestor_1_status_prv => [:frontend, :io_ptw_status_prv]
  port :_ptw_io_requestor_1_pmp_0_cfg_l => [:frontend, :io_ptw_pmp_0_cfg_l]
  port :_ptw_io_requestor_1_pmp_0_cfg_a => [:frontend, :io_ptw_pmp_0_cfg_a]
  port :_ptw_io_requestor_1_pmp_0_cfg_x => [:frontend, :io_ptw_pmp_0_cfg_x]
  port :_ptw_io_requestor_1_pmp_0_cfg_w => [:frontend, :io_ptw_pmp_0_cfg_w]
  port :_ptw_io_requestor_1_pmp_0_cfg_r => [:frontend, :io_ptw_pmp_0_cfg_r]
  port :_ptw_io_requestor_1_pmp_0_addr => [:frontend, :io_ptw_pmp_0_addr]
  port :_ptw_io_requestor_1_pmp_0_mask => [:frontend, :io_ptw_pmp_0_mask]
  port :_ptw_io_requestor_1_pmp_1_cfg_l => [:frontend, :io_ptw_pmp_1_cfg_l]
  port :_ptw_io_requestor_1_pmp_1_cfg_a => [:frontend, :io_ptw_pmp_1_cfg_a]
  port :_ptw_io_requestor_1_pmp_1_cfg_x => [:frontend, :io_ptw_pmp_1_cfg_x]
  port :_ptw_io_requestor_1_pmp_1_cfg_w => [:frontend, :io_ptw_pmp_1_cfg_w]
  port :_ptw_io_requestor_1_pmp_1_cfg_r => [:frontend, :io_ptw_pmp_1_cfg_r]
  port :_ptw_io_requestor_1_pmp_1_addr => [:frontend, :io_ptw_pmp_1_addr]
  port :_ptw_io_requestor_1_pmp_1_mask => [:frontend, :io_ptw_pmp_1_mask]
  port :_ptw_io_requestor_1_pmp_2_cfg_l => [:frontend, :io_ptw_pmp_2_cfg_l]
  port :_ptw_io_requestor_1_pmp_2_cfg_a => [:frontend, :io_ptw_pmp_2_cfg_a]
  port :_ptw_io_requestor_1_pmp_2_cfg_x => [:frontend, :io_ptw_pmp_2_cfg_x]
  port :_ptw_io_requestor_1_pmp_2_cfg_w => [:frontend, :io_ptw_pmp_2_cfg_w]
  port :_ptw_io_requestor_1_pmp_2_cfg_r => [:frontend, :io_ptw_pmp_2_cfg_r]
  port :_ptw_io_requestor_1_pmp_2_addr => [:frontend, :io_ptw_pmp_2_addr]
  port :_ptw_io_requestor_1_pmp_2_mask => [:frontend, :io_ptw_pmp_2_mask]
  port :_ptw_io_requestor_1_pmp_3_cfg_l => [:frontend, :io_ptw_pmp_3_cfg_l]
  port :_ptw_io_requestor_1_pmp_3_cfg_a => [:frontend, :io_ptw_pmp_3_cfg_a]
  port :_ptw_io_requestor_1_pmp_3_cfg_x => [:frontend, :io_ptw_pmp_3_cfg_x]
  port :_ptw_io_requestor_1_pmp_3_cfg_w => [:frontend, :io_ptw_pmp_3_cfg_w]
  port :_ptw_io_requestor_1_pmp_3_cfg_r => [:frontend, :io_ptw_pmp_3_cfg_r]
  port :_ptw_io_requestor_1_pmp_3_addr => [:frontend, :io_ptw_pmp_3_addr]
  port :_ptw_io_requestor_1_pmp_3_mask => [:frontend, :io_ptw_pmp_3_mask]
  port :_ptw_io_requestor_1_pmp_4_cfg_l => [:frontend, :io_ptw_pmp_4_cfg_l]
  port :_ptw_io_requestor_1_pmp_4_cfg_a => [:frontend, :io_ptw_pmp_4_cfg_a]
  port :_ptw_io_requestor_1_pmp_4_cfg_x => [:frontend, :io_ptw_pmp_4_cfg_x]
  port :_ptw_io_requestor_1_pmp_4_cfg_w => [:frontend, :io_ptw_pmp_4_cfg_w]
  port :_ptw_io_requestor_1_pmp_4_cfg_r => [:frontend, :io_ptw_pmp_4_cfg_r]
  port :_ptw_io_requestor_1_pmp_4_addr => [:frontend, :io_ptw_pmp_4_addr]
  port :_ptw_io_requestor_1_pmp_4_mask => [:frontend, :io_ptw_pmp_4_mask]
  port :_ptw_io_requestor_1_pmp_5_cfg_l => [:frontend, :io_ptw_pmp_5_cfg_l]
  port :_ptw_io_requestor_1_pmp_5_cfg_a => [:frontend, :io_ptw_pmp_5_cfg_a]
  port :_ptw_io_requestor_1_pmp_5_cfg_x => [:frontend, :io_ptw_pmp_5_cfg_x]
  port :_ptw_io_requestor_1_pmp_5_cfg_w => [:frontend, :io_ptw_pmp_5_cfg_w]
  port :_ptw_io_requestor_1_pmp_5_cfg_r => [:frontend, :io_ptw_pmp_5_cfg_r]
  port :_ptw_io_requestor_1_pmp_5_addr => [:frontend, :io_ptw_pmp_5_addr]
  port :_ptw_io_requestor_1_pmp_5_mask => [:frontend, :io_ptw_pmp_5_mask]
  port :_ptw_io_requestor_1_pmp_6_cfg_l => [:frontend, :io_ptw_pmp_6_cfg_l]
  port :_ptw_io_requestor_1_pmp_6_cfg_a => [:frontend, :io_ptw_pmp_6_cfg_a]
  port :_ptw_io_requestor_1_pmp_6_cfg_x => [:frontend, :io_ptw_pmp_6_cfg_x]
  port :_ptw_io_requestor_1_pmp_6_cfg_w => [:frontend, :io_ptw_pmp_6_cfg_w]
  port :_ptw_io_requestor_1_pmp_6_cfg_r => [:frontend, :io_ptw_pmp_6_cfg_r]
  port :_ptw_io_requestor_1_pmp_6_addr => [:frontend, :io_ptw_pmp_6_addr]
  port :_ptw_io_requestor_1_pmp_6_mask => [:frontend, :io_ptw_pmp_6_mask]
  port :_ptw_io_requestor_1_pmp_7_cfg_l => [:frontend, :io_ptw_pmp_7_cfg_l]
  port :_ptw_io_requestor_1_pmp_7_cfg_a => [:frontend, :io_ptw_pmp_7_cfg_a]
  port :_ptw_io_requestor_1_pmp_7_cfg_x => [:frontend, :io_ptw_pmp_7_cfg_x]
  port :_ptw_io_requestor_1_pmp_7_cfg_w => [:frontend, :io_ptw_pmp_7_cfg_w]
  port :_ptw_io_requestor_1_pmp_7_cfg_r => [:frontend, :io_ptw_pmp_7_cfg_r]
  port :_ptw_io_requestor_1_pmp_7_addr => [:frontend, :io_ptw_pmp_7_addr]
  port :_ptw_io_requestor_1_pmp_7_mask => [:frontend, :io_ptw_pmp_7_mask]

  instance :core, BoomCore
  port :clock => [:core, :clock]
  port :reset => [:core, :reset]
  port :auto_hartid_in => [:core, :io_hartid]
  port :_intXbar_auto_anon_out_0 => [:core, :io_interrupts_debug]
  port :_intXbar_auto_anon_out_2 => [:core, :io_interrupts_mtip]
  port :_intXbar_auto_anon_out_1 => [:core, :io_interrupts_msip]
  port :_intXbar_auto_anon_out_3 => [:core, :io_interrupts_meip]
  port :_intXbar_auto_anon_out_4 => [:core, :io_interrupts_seip]
  port [:core, :io_ifu_fetchpacket_ready] => :_core_io_ifu_fetchpacket_ready
  port :_frontend_io_cpu_fetchpacket_valid => [:core, :io_ifu_fetchpacket_valid]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_valid => [:core, :io_ifu_fetchpacket_bits_uops_0_valid]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_inst => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_inst]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_inst => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_debug_inst]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_is_rvc => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_is_rvc]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_pc => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_debug_pc]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_is_sfb => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_is_sfb]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_ftq_idx => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_ftq_idx]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_edge_inst => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_edge_inst]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_pc_lob => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_pc_lob]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_taken => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_taken]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_xcpt_pf_if => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_xcpt_pf_if]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_xcpt_ae_if => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_xcpt_ae_if]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_bp_debug_if => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_bp_debug_if]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_bp_xcpt_if => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_bp_xcpt_if]
  port :_frontend_io_cpu_fetchpacket_bits_uops_0_bits_debug_fsrc => [:core, :io_ifu_fetchpacket_bits_uops_0_bits_debug_fsrc]
  port [:core, :io_ifu_get_pc_0_ftq_idx] => :_core_io_ifu_get_pc_0_ftq_idx
  port :_frontend_io_cpu_get_pc_0_entry_cfi_idx_valid => [:core, :io_ifu_get_pc_0_entry_cfi_idx_valid]
  port :_frontend_io_cpu_get_pc_0_entry_cfi_idx_bits => [:core, :io_ifu_get_pc_0_entry_cfi_idx_bits]
  port :_frontend_io_cpu_get_pc_0_entry_ras_idx => [:core, :io_ifu_get_pc_0_entry_ras_idx]
  port :_frontend_io_cpu_get_pc_0_entry_start_bank => [:core, :io_ifu_get_pc_0_entry_start_bank]
  port :_frontend_io_cpu_get_pc_0_pc => [:core, :io_ifu_get_pc_0_pc]
  port :_frontend_io_cpu_get_pc_0_com_pc => [:core, :io_ifu_get_pc_0_com_pc]
  port :_frontend_io_cpu_get_pc_0_next_val => [:core, :io_ifu_get_pc_0_next_val]
  port :_frontend_io_cpu_get_pc_0_next_pc => [:core, :io_ifu_get_pc_0_next_pc]
  port [:core, :io_ifu_get_pc_1_ftq_idx] => :_core_io_ifu_get_pc_1_ftq_idx
  port :_frontend_io_cpu_get_pc_1_entry_cfi_idx_bits => [:core, :io_ifu_get_pc_1_entry_cfi_idx_bits]
  port :_frontend_io_cpu_get_pc_1_entry_br_mask => [:core, :io_ifu_get_pc_1_entry_br_mask]
  port :_frontend_io_cpu_get_pc_1_entry_cfi_is_call => [:core, :io_ifu_get_pc_1_entry_cfi_is_call]
  port :_frontend_io_cpu_get_pc_1_entry_cfi_is_ret => [:core, :io_ifu_get_pc_1_entry_cfi_is_ret]
  port :_frontend_io_cpu_get_pc_1_entry_start_bank => [:core, :io_ifu_get_pc_1_entry_start_bank]
  port :_frontend_io_cpu_get_pc_1_ghist_old_history => [:core, :io_ifu_get_pc_1_ghist_old_history]
  port :_frontend_io_cpu_get_pc_1_ghist_current_saw_branch_not_taken => [:core, :io_ifu_get_pc_1_ghist_current_saw_branch_not_taken]
  port :_frontend_io_cpu_get_pc_1_ghist_new_saw_branch_not_taken => [:core, :io_ifu_get_pc_1_ghist_new_saw_branch_not_taken]
  port :_frontend_io_cpu_get_pc_1_ghist_new_saw_branch_taken => [:core, :io_ifu_get_pc_1_ghist_new_saw_branch_taken]
  port :_frontend_io_cpu_get_pc_1_ghist_ras_idx => [:core, :io_ifu_get_pc_1_ghist_ras_idx]
  port :_frontend_io_cpu_get_pc_1_pc => [:core, :io_ifu_get_pc_1_pc]
  port [:core, :io_ifu_sfence_valid] => :_core_io_ifu_sfence_valid
  port [:core, :io_ifu_sfence_bits_rs1] => :_core_io_ifu_sfence_bits_rs1
  port [:core, :io_ifu_sfence_bits_rs2] => :_core_io_ifu_sfence_bits_rs2
  port [:core, :io_ifu_sfence_bits_addr] => :_core_io_ifu_sfence_bits_addr
  port [:core, :io_ifu_brupdate_b2_uop_ftq_idx] => :_core_io_ifu_brupdate_b2_uop_ftq_idx
  port [:core, :io_ifu_brupdate_b2_uop_pc_lob] => :_core_io_ifu_brupdate_b2_uop_pc_lob
  port [:core, :io_ifu_brupdate_b2_mispredict] => :_core_io_ifu_brupdate_b2_mispredict
  port [:core, :io_ifu_brupdate_b2_taken] => :_core_io_ifu_brupdate_b2_taken
  port [:core, :io_ifu_redirect_flush] => :_core_io_ifu_redirect_flush
  port [:core, :io_ifu_redirect_val] => :_core_io_ifu_redirect_val
  port [:core, :io_ifu_redirect_pc] => :_core_io_ifu_redirect_pc
  port [:core, :io_ifu_redirect_ftq_idx] => :_core_io_ifu_redirect_ftq_idx
  port [:core, :io_ifu_redirect_ghist_old_history] => :_core_io_ifu_redirect_ghist_old_history
  port [:core, :io_ifu_redirect_ghist_current_saw_branch_not_taken] => :_core_io_ifu_redirect_ghist_current_saw_branch_not_taken
  port [:core, :io_ifu_redirect_ghist_new_saw_branch_not_taken] => :_core_io_ifu_redirect_ghist_new_saw_branch_not_taken
  port [:core, :io_ifu_redirect_ghist_new_saw_branch_taken] => :_core_io_ifu_redirect_ghist_new_saw_branch_taken
  port [:core, :io_ifu_redirect_ghist_ras_idx] => :_core_io_ifu_redirect_ghist_ras_idx
  port [:core, :io_ifu_commit_valid] => :_core_io_ifu_commit_valid
  port [:core, :io_ifu_commit_bits] => :_core_io_ifu_commit_bits
  port [:core, :io_ifu_flush_icache] => :_core_io_ifu_flush_icache
  port :_frontend_io_cpu_perf_acquire => [:core, :io_ifu_perf_acquire]
  port :_frontend_io_cpu_perf_tlbMiss => [:core, :io_ifu_perf_tlbMiss]
  port [:core, :io_ptw_ptbr_mode] => :_core_io_ptw_ptbr_mode
  port [:core, :io_ptw_ptbr_ppn] => :_core_io_ptw_ptbr_ppn
  port [:core, :io_ptw_sfence_valid] => :_core_io_ptw_sfence_valid
  port [:core, :io_ptw_sfence_bits_rs1] => :_core_io_ptw_sfence_bits_rs1
  port [:core, :io_ptw_sfence_bits_rs2] => :_core_io_ptw_sfence_bits_rs2
  port [:core, :io_ptw_sfence_bits_addr] => :_core_io_ptw_sfence_bits_addr
  port [:core, :io_ptw_status_debug] => :_core_io_ptw_status_debug
  port [:core, :io_ptw_status_dprv] => :_core_io_ptw_status_dprv
  port [:core, :io_ptw_status_prv] => :_core_io_ptw_status_prv
  port [:core, :io_ptw_status_mxr] => :_core_io_ptw_status_mxr
  port [:core, :io_ptw_status_sum] => :_core_io_ptw_status_sum
  port [:core, :io_ptw_pmp_0_cfg_l] => :_core_io_ptw_pmp_0_cfg_l
  port [:core, :io_ptw_pmp_0_cfg_a] => :_core_io_ptw_pmp_0_cfg_a
  port [:core, :io_ptw_pmp_0_cfg_x] => :_core_io_ptw_pmp_0_cfg_x
  port [:core, :io_ptw_pmp_0_cfg_w] => :_core_io_ptw_pmp_0_cfg_w
  port [:core, :io_ptw_pmp_0_cfg_r] => :_core_io_ptw_pmp_0_cfg_r
  port [:core, :io_ptw_pmp_0_addr] => :_core_io_ptw_pmp_0_addr
  port [:core, :io_ptw_pmp_0_mask] => :_core_io_ptw_pmp_0_mask
  port [:core, :io_ptw_pmp_1_cfg_l] => :_core_io_ptw_pmp_1_cfg_l
  port [:core, :io_ptw_pmp_1_cfg_a] => :_core_io_ptw_pmp_1_cfg_a
  port [:core, :io_ptw_pmp_1_cfg_x] => :_core_io_ptw_pmp_1_cfg_x
  port [:core, :io_ptw_pmp_1_cfg_w] => :_core_io_ptw_pmp_1_cfg_w
  port [:core, :io_ptw_pmp_1_cfg_r] => :_core_io_ptw_pmp_1_cfg_r
  port [:core, :io_ptw_pmp_1_addr] => :_core_io_ptw_pmp_1_addr
  port [:core, :io_ptw_pmp_1_mask] => :_core_io_ptw_pmp_1_mask
  port [:core, :io_ptw_pmp_2_cfg_l] => :_core_io_ptw_pmp_2_cfg_l
  port [:core, :io_ptw_pmp_2_cfg_a] => :_core_io_ptw_pmp_2_cfg_a
  port [:core, :io_ptw_pmp_2_cfg_x] => :_core_io_ptw_pmp_2_cfg_x
  port [:core, :io_ptw_pmp_2_cfg_w] => :_core_io_ptw_pmp_2_cfg_w
  port [:core, :io_ptw_pmp_2_cfg_r] => :_core_io_ptw_pmp_2_cfg_r
  port [:core, :io_ptw_pmp_2_addr] => :_core_io_ptw_pmp_2_addr
  port [:core, :io_ptw_pmp_2_mask] => :_core_io_ptw_pmp_2_mask
  port [:core, :io_ptw_pmp_3_cfg_l] => :_core_io_ptw_pmp_3_cfg_l
  port [:core, :io_ptw_pmp_3_cfg_a] => :_core_io_ptw_pmp_3_cfg_a
  port [:core, :io_ptw_pmp_3_cfg_x] => :_core_io_ptw_pmp_3_cfg_x
  port [:core, :io_ptw_pmp_3_cfg_w] => :_core_io_ptw_pmp_3_cfg_w
  port [:core, :io_ptw_pmp_3_cfg_r] => :_core_io_ptw_pmp_3_cfg_r
  port [:core, :io_ptw_pmp_3_addr] => :_core_io_ptw_pmp_3_addr
  port [:core, :io_ptw_pmp_3_mask] => :_core_io_ptw_pmp_3_mask
  port [:core, :io_ptw_pmp_4_cfg_l] => :_core_io_ptw_pmp_4_cfg_l
  port [:core, :io_ptw_pmp_4_cfg_a] => :_core_io_ptw_pmp_4_cfg_a
  port [:core, :io_ptw_pmp_4_cfg_x] => :_core_io_ptw_pmp_4_cfg_x
  port [:core, :io_ptw_pmp_4_cfg_w] => :_core_io_ptw_pmp_4_cfg_w
  port [:core, :io_ptw_pmp_4_cfg_r] => :_core_io_ptw_pmp_4_cfg_r
  port [:core, :io_ptw_pmp_4_addr] => :_core_io_ptw_pmp_4_addr
  port [:core, :io_ptw_pmp_4_mask] => :_core_io_ptw_pmp_4_mask
  port [:core, :io_ptw_pmp_5_cfg_l] => :_core_io_ptw_pmp_5_cfg_l
  port [:core, :io_ptw_pmp_5_cfg_a] => :_core_io_ptw_pmp_5_cfg_a
  port [:core, :io_ptw_pmp_5_cfg_x] => :_core_io_ptw_pmp_5_cfg_x
  port [:core, :io_ptw_pmp_5_cfg_w] => :_core_io_ptw_pmp_5_cfg_w
  port [:core, :io_ptw_pmp_5_cfg_r] => :_core_io_ptw_pmp_5_cfg_r
  port [:core, :io_ptw_pmp_5_addr] => :_core_io_ptw_pmp_5_addr
  port [:core, :io_ptw_pmp_5_mask] => :_core_io_ptw_pmp_5_mask
  port [:core, :io_ptw_pmp_6_cfg_l] => :_core_io_ptw_pmp_6_cfg_l
  port [:core, :io_ptw_pmp_6_cfg_a] => :_core_io_ptw_pmp_6_cfg_a
  port [:core, :io_ptw_pmp_6_cfg_x] => :_core_io_ptw_pmp_6_cfg_x
  port [:core, :io_ptw_pmp_6_cfg_w] => :_core_io_ptw_pmp_6_cfg_w
  port [:core, :io_ptw_pmp_6_cfg_r] => :_core_io_ptw_pmp_6_cfg_r
  port [:core, :io_ptw_pmp_6_addr] => :_core_io_ptw_pmp_6_addr
  port [:core, :io_ptw_pmp_6_mask] => :_core_io_ptw_pmp_6_mask
  port [:core, :io_ptw_pmp_7_cfg_l] => :_core_io_ptw_pmp_7_cfg_l
  port [:core, :io_ptw_pmp_7_cfg_a] => :_core_io_ptw_pmp_7_cfg_a
  port [:core, :io_ptw_pmp_7_cfg_x] => :_core_io_ptw_pmp_7_cfg_x
  port [:core, :io_ptw_pmp_7_cfg_w] => :_core_io_ptw_pmp_7_cfg_w
  port [:core, :io_ptw_pmp_7_cfg_r] => :_core_io_ptw_pmp_7_cfg_r
  port [:core, :io_ptw_pmp_7_addr] => :_core_io_ptw_pmp_7_addr
  port [:core, :io_ptw_pmp_7_mask] => :_core_io_ptw_pmp_7_mask
  port :_ptw_io_dpath_perf_l2miss => [:core, :io_ptw_perf_l2miss]
  port [:core, :io_lsu_exe_0_req_valid] => :_core_io_lsu_exe_0_req_valid
  port [:core, :io_lsu_exe_0_req_bits_uop_uopc] => :_core_io_lsu_exe_0_req_bits_uop_uopc
  port [:core, :io_lsu_exe_0_req_bits_uop_inst] => :_core_io_lsu_exe_0_req_bits_uop_inst
  port [:core, :io_lsu_exe_0_req_bits_uop_debug_inst] => :_core_io_lsu_exe_0_req_bits_uop_debug_inst
  port [:core, :io_lsu_exe_0_req_bits_uop_is_rvc] => :_core_io_lsu_exe_0_req_bits_uop_is_rvc
  port [:core, :io_lsu_exe_0_req_bits_uop_debug_pc] => :_core_io_lsu_exe_0_req_bits_uop_debug_pc
  port [:core, :io_lsu_exe_0_req_bits_uop_iq_type] => :_core_io_lsu_exe_0_req_bits_uop_iq_type
  port [:core, :io_lsu_exe_0_req_bits_uop_fu_code] => :_core_io_lsu_exe_0_req_bits_uop_fu_code
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_br_type] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_br_type
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_op1_sel] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_op1_sel
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_op2_sel] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_op2_sel
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_imm_sel] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_imm_sel
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_op_fcn] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_op_fcn
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_fcn_dw] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_fcn_dw
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_csr_cmd] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_csr_cmd
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_is_load] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_load
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_is_sta] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_sta
  port [:core, :io_lsu_exe_0_req_bits_uop_ctrl_is_std] => :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_std
  port [:core, :io_lsu_exe_0_req_bits_uop_iw_state] => :_core_io_lsu_exe_0_req_bits_uop_iw_state
  port [:core, :io_lsu_exe_0_req_bits_uop_is_br] => :_core_io_lsu_exe_0_req_bits_uop_is_br
  port [:core, :io_lsu_exe_0_req_bits_uop_is_jalr] => :_core_io_lsu_exe_0_req_bits_uop_is_jalr
  port [:core, :io_lsu_exe_0_req_bits_uop_is_jal] => :_core_io_lsu_exe_0_req_bits_uop_is_jal
  port [:core, :io_lsu_exe_0_req_bits_uop_is_sfb] => :_core_io_lsu_exe_0_req_bits_uop_is_sfb
  port [:core, :io_lsu_exe_0_req_bits_uop_br_mask] => :_core_io_lsu_exe_0_req_bits_uop_br_mask
  port [:core, :io_lsu_exe_0_req_bits_uop_br_tag] => :_core_io_lsu_exe_0_req_bits_uop_br_tag
  port [:core, :io_lsu_exe_0_req_bits_uop_ftq_idx] => :_core_io_lsu_exe_0_req_bits_uop_ftq_idx
  port [:core, :io_lsu_exe_0_req_bits_uop_edge_inst] => :_core_io_lsu_exe_0_req_bits_uop_edge_inst
  port [:core, :io_lsu_exe_0_req_bits_uop_pc_lob] => :_core_io_lsu_exe_0_req_bits_uop_pc_lob
  port [:core, :io_lsu_exe_0_req_bits_uop_taken] => :_core_io_lsu_exe_0_req_bits_uop_taken
  port [:core, :io_lsu_exe_0_req_bits_uop_imm_packed] => :_core_io_lsu_exe_0_req_bits_uop_imm_packed
  port [:core, :io_lsu_exe_0_req_bits_uop_csr_addr] => :_core_io_lsu_exe_0_req_bits_uop_csr_addr
  port [:core, :io_lsu_exe_0_req_bits_uop_rob_idx] => :_core_io_lsu_exe_0_req_bits_uop_rob_idx
  port [:core, :io_lsu_exe_0_req_bits_uop_ldq_idx] => :_core_io_lsu_exe_0_req_bits_uop_ldq_idx
  port [:core, :io_lsu_exe_0_req_bits_uop_stq_idx] => :_core_io_lsu_exe_0_req_bits_uop_stq_idx
  port [:core, :io_lsu_exe_0_req_bits_uop_rxq_idx] => :_core_io_lsu_exe_0_req_bits_uop_rxq_idx
  port [:core, :io_lsu_exe_0_req_bits_uop_pdst] => :_core_io_lsu_exe_0_req_bits_uop_pdst
  port [:core, :io_lsu_exe_0_req_bits_uop_prs1] => :_core_io_lsu_exe_0_req_bits_uop_prs1
  port [:core, :io_lsu_exe_0_req_bits_uop_prs2] => :_core_io_lsu_exe_0_req_bits_uop_prs2
  port [:core, :io_lsu_exe_0_req_bits_uop_prs3] => :_core_io_lsu_exe_0_req_bits_uop_prs3
  port [:core, :io_lsu_exe_0_req_bits_uop_ppred] => :_core_io_lsu_exe_0_req_bits_uop_ppred
  port [:core, :io_lsu_exe_0_req_bits_uop_prs1_busy] => :_core_io_lsu_exe_0_req_bits_uop_prs1_busy
  port [:core, :io_lsu_exe_0_req_bits_uop_prs2_busy] => :_core_io_lsu_exe_0_req_bits_uop_prs2_busy
  port [:core, :io_lsu_exe_0_req_bits_uop_prs3_busy] => :_core_io_lsu_exe_0_req_bits_uop_prs3_busy
  port [:core, :io_lsu_exe_0_req_bits_uop_ppred_busy] => :_core_io_lsu_exe_0_req_bits_uop_ppred_busy
  port [:core, :io_lsu_exe_0_req_bits_uop_stale_pdst] => :_core_io_lsu_exe_0_req_bits_uop_stale_pdst
  port [:core, :io_lsu_exe_0_req_bits_uop_exception] => :_core_io_lsu_exe_0_req_bits_uop_exception
  port [:core, :io_lsu_exe_0_req_bits_uop_exc_cause] => :_core_io_lsu_exe_0_req_bits_uop_exc_cause
  port [:core, :io_lsu_exe_0_req_bits_uop_bypassable] => :_core_io_lsu_exe_0_req_bits_uop_bypassable
  port [:core, :io_lsu_exe_0_req_bits_uop_mem_cmd] => :_core_io_lsu_exe_0_req_bits_uop_mem_cmd
  port [:core, :io_lsu_exe_0_req_bits_uop_mem_size] => :_core_io_lsu_exe_0_req_bits_uop_mem_size
  port [:core, :io_lsu_exe_0_req_bits_uop_mem_signed] => :_core_io_lsu_exe_0_req_bits_uop_mem_signed
  port [:core, :io_lsu_exe_0_req_bits_uop_is_fence] => :_core_io_lsu_exe_0_req_bits_uop_is_fence
  port [:core, :io_lsu_exe_0_req_bits_uop_is_fencei] => :_core_io_lsu_exe_0_req_bits_uop_is_fencei
  port [:core, :io_lsu_exe_0_req_bits_uop_is_amo] => :_core_io_lsu_exe_0_req_bits_uop_is_amo
  port [:core, :io_lsu_exe_0_req_bits_uop_uses_ldq] => :_core_io_lsu_exe_0_req_bits_uop_uses_ldq
  port [:core, :io_lsu_exe_0_req_bits_uop_uses_stq] => :_core_io_lsu_exe_0_req_bits_uop_uses_stq
  port [:core, :io_lsu_exe_0_req_bits_uop_is_sys_pc2epc] => :_core_io_lsu_exe_0_req_bits_uop_is_sys_pc2epc
  port [:core, :io_lsu_exe_0_req_bits_uop_is_unique] => :_core_io_lsu_exe_0_req_bits_uop_is_unique
  port [:core, :io_lsu_exe_0_req_bits_uop_flush_on_commit] => :_core_io_lsu_exe_0_req_bits_uop_flush_on_commit
  port [:core, :io_lsu_exe_0_req_bits_uop_ldst_is_rs1] => :_core_io_lsu_exe_0_req_bits_uop_ldst_is_rs1
  port [:core, :io_lsu_exe_0_req_bits_uop_ldst] => :_core_io_lsu_exe_0_req_bits_uop_ldst
  port [:core, :io_lsu_exe_0_req_bits_uop_lrs1] => :_core_io_lsu_exe_0_req_bits_uop_lrs1
  port [:core, :io_lsu_exe_0_req_bits_uop_lrs2] => :_core_io_lsu_exe_0_req_bits_uop_lrs2
  port [:core, :io_lsu_exe_0_req_bits_uop_lrs3] => :_core_io_lsu_exe_0_req_bits_uop_lrs3
  port [:core, :io_lsu_exe_0_req_bits_uop_ldst_val] => :_core_io_lsu_exe_0_req_bits_uop_ldst_val
  port [:core, :io_lsu_exe_0_req_bits_uop_dst_rtype] => :_core_io_lsu_exe_0_req_bits_uop_dst_rtype
  port [:core, :io_lsu_exe_0_req_bits_uop_lrs1_rtype] => :_core_io_lsu_exe_0_req_bits_uop_lrs1_rtype
  port [:core, :io_lsu_exe_0_req_bits_uop_lrs2_rtype] => :_core_io_lsu_exe_0_req_bits_uop_lrs2_rtype
  port [:core, :io_lsu_exe_0_req_bits_uop_frs3_en] => :_core_io_lsu_exe_0_req_bits_uop_frs3_en
  port [:core, :io_lsu_exe_0_req_bits_uop_fp_val] => :_core_io_lsu_exe_0_req_bits_uop_fp_val
  port [:core, :io_lsu_exe_0_req_bits_uop_fp_single] => :_core_io_lsu_exe_0_req_bits_uop_fp_single
  port [:core, :io_lsu_exe_0_req_bits_uop_xcpt_pf_if] => :_core_io_lsu_exe_0_req_bits_uop_xcpt_pf_if
  port [:core, :io_lsu_exe_0_req_bits_uop_xcpt_ae_if] => :_core_io_lsu_exe_0_req_bits_uop_xcpt_ae_if
  port [:core, :io_lsu_exe_0_req_bits_uop_xcpt_ma_if] => :_core_io_lsu_exe_0_req_bits_uop_xcpt_ma_if
  port [:core, :io_lsu_exe_0_req_bits_uop_bp_debug_if] => :_core_io_lsu_exe_0_req_bits_uop_bp_debug_if
  port [:core, :io_lsu_exe_0_req_bits_uop_bp_xcpt_if] => :_core_io_lsu_exe_0_req_bits_uop_bp_xcpt_if
  port [:core, :io_lsu_exe_0_req_bits_uop_debug_fsrc] => :_core_io_lsu_exe_0_req_bits_uop_debug_fsrc
  port [:core, :io_lsu_exe_0_req_bits_uop_debug_tsrc] => :_core_io_lsu_exe_0_req_bits_uop_debug_tsrc
  port [:core, :io_lsu_exe_0_req_bits_data] => :_core_io_lsu_exe_0_req_bits_data
  port [:core, :io_lsu_exe_0_req_bits_addr] => :_core_io_lsu_exe_0_req_bits_addr
  port [:core, :io_lsu_exe_0_req_bits_mxcpt_valid] => :_core_io_lsu_exe_0_req_bits_mxcpt_valid
  port [:core, :io_lsu_exe_0_req_bits_sfence_valid] => :_core_io_lsu_exe_0_req_bits_sfence_valid
  port [:core, :io_lsu_exe_0_req_bits_sfence_bits_rs1] => :_core_io_lsu_exe_0_req_bits_sfence_bits_rs1
  port [:core, :io_lsu_exe_0_req_bits_sfence_bits_rs2] => :_core_io_lsu_exe_0_req_bits_sfence_bits_rs2
  port [:core, :io_lsu_exe_0_req_bits_sfence_bits_addr] => :_core_io_lsu_exe_0_req_bits_sfence_bits_addr
  port :_lsu_io_core_exe_0_iresp_valid => [:core, :io_lsu_exe_0_iresp_valid]
  port :_lsu_io_core_exe_0_iresp_bits_uop_rob_idx => [:core, :io_lsu_exe_0_iresp_bits_uop_rob_idx]
  port :_lsu_io_core_exe_0_iresp_bits_uop_pdst => [:core, :io_lsu_exe_0_iresp_bits_uop_pdst]
  port :_lsu_io_core_exe_0_iresp_bits_uop_is_amo => [:core, :io_lsu_exe_0_iresp_bits_uop_is_amo]
  port :_lsu_io_core_exe_0_iresp_bits_uop_uses_stq => [:core, :io_lsu_exe_0_iresp_bits_uop_uses_stq]
  port :_lsu_io_core_exe_0_iresp_bits_uop_dst_rtype => [:core, :io_lsu_exe_0_iresp_bits_uop_dst_rtype]
  port :_lsu_io_core_exe_0_iresp_bits_data => [:core, :io_lsu_exe_0_iresp_bits_data]
  port :_lsu_io_core_exe_0_fresp_valid => [:core, :io_lsu_exe_0_fresp_valid]
  port :_lsu_io_core_exe_0_fresp_bits_uop_uopc => [:core, :io_lsu_exe_0_fresp_bits_uop_uopc]
  port :_lsu_io_core_exe_0_fresp_bits_uop_br_mask => [:core, :io_lsu_exe_0_fresp_bits_uop_br_mask]
  port :_lsu_io_core_exe_0_fresp_bits_uop_rob_idx => [:core, :io_lsu_exe_0_fresp_bits_uop_rob_idx]
  port :_lsu_io_core_exe_0_fresp_bits_uop_stq_idx => [:core, :io_lsu_exe_0_fresp_bits_uop_stq_idx]
  port :_lsu_io_core_exe_0_fresp_bits_uop_pdst => [:core, :io_lsu_exe_0_fresp_bits_uop_pdst]
  port :_lsu_io_core_exe_0_fresp_bits_uop_mem_size => [:core, :io_lsu_exe_0_fresp_bits_uop_mem_size]
  port :_lsu_io_core_exe_0_fresp_bits_uop_is_amo => [:core, :io_lsu_exe_0_fresp_bits_uop_is_amo]
  port :_lsu_io_core_exe_0_fresp_bits_uop_uses_stq => [:core, :io_lsu_exe_0_fresp_bits_uop_uses_stq]
  port :_lsu_io_core_exe_0_fresp_bits_uop_dst_rtype => [:core, :io_lsu_exe_0_fresp_bits_uop_dst_rtype]
  port :_lsu_io_core_exe_0_fresp_bits_uop_fp_val => [:core, :io_lsu_exe_0_fresp_bits_uop_fp_val]
  port :_lsu_io_core_exe_0_fresp_bits_data => [:core, :io_lsu_exe_0_fresp_bits_data]
  port [:core, :io_lsu_dis_uops_0_valid] => :_core_io_lsu_dis_uops_0_valid
  port [:core, :io_lsu_dis_uops_0_bits_uopc] => :_core_io_lsu_dis_uops_0_bits_uopc
  port [:core, :io_lsu_dis_uops_0_bits_inst] => :_core_io_lsu_dis_uops_0_bits_inst
  port [:core, :io_lsu_dis_uops_0_bits_debug_inst] => :_core_io_lsu_dis_uops_0_bits_debug_inst
  port [:core, :io_lsu_dis_uops_0_bits_is_rvc] => :_core_io_lsu_dis_uops_0_bits_is_rvc
  port [:core, :io_lsu_dis_uops_0_bits_debug_pc] => :_core_io_lsu_dis_uops_0_bits_debug_pc
  port [:core, :io_lsu_dis_uops_0_bits_iq_type] => :_core_io_lsu_dis_uops_0_bits_iq_type
  port [:core, :io_lsu_dis_uops_0_bits_fu_code] => :_core_io_lsu_dis_uops_0_bits_fu_code
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_br_type] => :_core_io_lsu_dis_uops_0_bits_ctrl_br_type
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_op1_sel] => :_core_io_lsu_dis_uops_0_bits_ctrl_op1_sel
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_op2_sel] => :_core_io_lsu_dis_uops_0_bits_ctrl_op2_sel
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_imm_sel] => :_core_io_lsu_dis_uops_0_bits_ctrl_imm_sel
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_op_fcn] => :_core_io_lsu_dis_uops_0_bits_ctrl_op_fcn
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_fcn_dw] => :_core_io_lsu_dis_uops_0_bits_ctrl_fcn_dw
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_csr_cmd] => :_core_io_lsu_dis_uops_0_bits_ctrl_csr_cmd
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_is_load] => :_core_io_lsu_dis_uops_0_bits_ctrl_is_load
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_is_sta] => :_core_io_lsu_dis_uops_0_bits_ctrl_is_sta
  port [:core, :io_lsu_dis_uops_0_bits_ctrl_is_std] => :_core_io_lsu_dis_uops_0_bits_ctrl_is_std
  port [:core, :io_lsu_dis_uops_0_bits_iw_state] => :_core_io_lsu_dis_uops_0_bits_iw_state
  port [:core, :io_lsu_dis_uops_0_bits_iw_p1_poisoned] => :_core_io_lsu_dis_uops_0_bits_iw_p1_poisoned
  port [:core, :io_lsu_dis_uops_0_bits_iw_p2_poisoned] => :_core_io_lsu_dis_uops_0_bits_iw_p2_poisoned
  port [:core, :io_lsu_dis_uops_0_bits_is_br] => :_core_io_lsu_dis_uops_0_bits_is_br
  port [:core, :io_lsu_dis_uops_0_bits_is_jalr] => :_core_io_lsu_dis_uops_0_bits_is_jalr
  port [:core, :io_lsu_dis_uops_0_bits_is_jal] => :_core_io_lsu_dis_uops_0_bits_is_jal
  port [:core, :io_lsu_dis_uops_0_bits_is_sfb] => :_core_io_lsu_dis_uops_0_bits_is_sfb
  port [:core, :io_lsu_dis_uops_0_bits_br_mask] => :_core_io_lsu_dis_uops_0_bits_br_mask
  port [:core, :io_lsu_dis_uops_0_bits_br_tag] => :_core_io_lsu_dis_uops_0_bits_br_tag
  port [:core, :io_lsu_dis_uops_0_bits_ftq_idx] => :_core_io_lsu_dis_uops_0_bits_ftq_idx
  port [:core, :io_lsu_dis_uops_0_bits_edge_inst] => :_core_io_lsu_dis_uops_0_bits_edge_inst
  port [:core, :io_lsu_dis_uops_0_bits_pc_lob] => :_core_io_lsu_dis_uops_0_bits_pc_lob
  port [:core, :io_lsu_dis_uops_0_bits_taken] => :_core_io_lsu_dis_uops_0_bits_taken
  port [:core, :io_lsu_dis_uops_0_bits_imm_packed] => :_core_io_lsu_dis_uops_0_bits_imm_packed
  port [:core, :io_lsu_dis_uops_0_bits_csr_addr] => :_core_io_lsu_dis_uops_0_bits_csr_addr
  port [:core, :io_lsu_dis_uops_0_bits_rob_idx] => :_core_io_lsu_dis_uops_0_bits_rob_idx
  port [:core, :io_lsu_dis_uops_0_bits_ldq_idx] => :_core_io_lsu_dis_uops_0_bits_ldq_idx
  port [:core, :io_lsu_dis_uops_0_bits_stq_idx] => :_core_io_lsu_dis_uops_0_bits_stq_idx
  port [:core, :io_lsu_dis_uops_0_bits_rxq_idx] => :_core_io_lsu_dis_uops_0_bits_rxq_idx
  port [:core, :io_lsu_dis_uops_0_bits_pdst] => :_core_io_lsu_dis_uops_0_bits_pdst
  port [:core, :io_lsu_dis_uops_0_bits_prs1] => :_core_io_lsu_dis_uops_0_bits_prs1
  port [:core, :io_lsu_dis_uops_0_bits_prs2] => :_core_io_lsu_dis_uops_0_bits_prs2
  port [:core, :io_lsu_dis_uops_0_bits_prs3] => :_core_io_lsu_dis_uops_0_bits_prs3
  port [:core, :io_lsu_dis_uops_0_bits_prs1_busy] => :_core_io_lsu_dis_uops_0_bits_prs1_busy
  port [:core, :io_lsu_dis_uops_0_bits_prs2_busy] => :_core_io_lsu_dis_uops_0_bits_prs2_busy
  port [:core, :io_lsu_dis_uops_0_bits_prs3_busy] => :_core_io_lsu_dis_uops_0_bits_prs3_busy
  port [:core, :io_lsu_dis_uops_0_bits_stale_pdst] => :_core_io_lsu_dis_uops_0_bits_stale_pdst
  port [:core, :io_lsu_dis_uops_0_bits_exception] => :_core_io_lsu_dis_uops_0_bits_exception
  port [:core, :io_lsu_dis_uops_0_bits_exc_cause] => :_core_io_lsu_dis_uops_0_bits_exc_cause
  port [:core, :io_lsu_dis_uops_0_bits_bypassable] => :_core_io_lsu_dis_uops_0_bits_bypassable
  port [:core, :io_lsu_dis_uops_0_bits_mem_cmd] => :_core_io_lsu_dis_uops_0_bits_mem_cmd
  port [:core, :io_lsu_dis_uops_0_bits_mem_size] => :_core_io_lsu_dis_uops_0_bits_mem_size
  port [:core, :io_lsu_dis_uops_0_bits_mem_signed] => :_core_io_lsu_dis_uops_0_bits_mem_signed
  port [:core, :io_lsu_dis_uops_0_bits_is_fence] => :_core_io_lsu_dis_uops_0_bits_is_fence
  port [:core, :io_lsu_dis_uops_0_bits_is_fencei] => :_core_io_lsu_dis_uops_0_bits_is_fencei
  port [:core, :io_lsu_dis_uops_0_bits_is_amo] => :_core_io_lsu_dis_uops_0_bits_is_amo
  port [:core, :io_lsu_dis_uops_0_bits_uses_ldq] => :_core_io_lsu_dis_uops_0_bits_uses_ldq
  port [:core, :io_lsu_dis_uops_0_bits_uses_stq] => :_core_io_lsu_dis_uops_0_bits_uses_stq
  port [:core, :io_lsu_dis_uops_0_bits_is_sys_pc2epc] => :_core_io_lsu_dis_uops_0_bits_is_sys_pc2epc
  port [:core, :io_lsu_dis_uops_0_bits_is_unique] => :_core_io_lsu_dis_uops_0_bits_is_unique
  port [:core, :io_lsu_dis_uops_0_bits_flush_on_commit] => :_core_io_lsu_dis_uops_0_bits_flush_on_commit
  port [:core, :io_lsu_dis_uops_0_bits_ldst_is_rs1] => :_core_io_lsu_dis_uops_0_bits_ldst_is_rs1
  port [:core, :io_lsu_dis_uops_0_bits_ldst] => :_core_io_lsu_dis_uops_0_bits_ldst
  port [:core, :io_lsu_dis_uops_0_bits_lrs1] => :_core_io_lsu_dis_uops_0_bits_lrs1
  port [:core, :io_lsu_dis_uops_0_bits_lrs2] => :_core_io_lsu_dis_uops_0_bits_lrs2
  port [:core, :io_lsu_dis_uops_0_bits_lrs3] => :_core_io_lsu_dis_uops_0_bits_lrs3
  port [:core, :io_lsu_dis_uops_0_bits_ldst_val] => :_core_io_lsu_dis_uops_0_bits_ldst_val
  port [:core, :io_lsu_dis_uops_0_bits_dst_rtype] => :_core_io_lsu_dis_uops_0_bits_dst_rtype
  port [:core, :io_lsu_dis_uops_0_bits_lrs1_rtype] => :_core_io_lsu_dis_uops_0_bits_lrs1_rtype
  port [:core, :io_lsu_dis_uops_0_bits_lrs2_rtype] => :_core_io_lsu_dis_uops_0_bits_lrs2_rtype
  port [:core, :io_lsu_dis_uops_0_bits_frs3_en] => :_core_io_lsu_dis_uops_0_bits_frs3_en
  port [:core, :io_lsu_dis_uops_0_bits_fp_val] => :_core_io_lsu_dis_uops_0_bits_fp_val
  port [:core, :io_lsu_dis_uops_0_bits_fp_single] => :_core_io_lsu_dis_uops_0_bits_fp_single
  port [:core, :io_lsu_dis_uops_0_bits_xcpt_pf_if] => :_core_io_lsu_dis_uops_0_bits_xcpt_pf_if
  port [:core, :io_lsu_dis_uops_0_bits_xcpt_ae_if] => :_core_io_lsu_dis_uops_0_bits_xcpt_ae_if
  port [:core, :io_lsu_dis_uops_0_bits_xcpt_ma_if] => :_core_io_lsu_dis_uops_0_bits_xcpt_ma_if
  port [:core, :io_lsu_dis_uops_0_bits_bp_debug_if] => :_core_io_lsu_dis_uops_0_bits_bp_debug_if
  port [:core, :io_lsu_dis_uops_0_bits_bp_xcpt_if] => :_core_io_lsu_dis_uops_0_bits_bp_xcpt_if
  port [:core, :io_lsu_dis_uops_0_bits_debug_fsrc] => :_core_io_lsu_dis_uops_0_bits_debug_fsrc
  port [:core, :io_lsu_dis_uops_0_bits_debug_tsrc] => :_core_io_lsu_dis_uops_0_bits_debug_tsrc
  port :_lsu_io_core_dis_ldq_idx_0 => [:core, :io_lsu_dis_ldq_idx_0]
  port :_lsu_io_core_dis_stq_idx_0 => [:core, :io_lsu_dis_stq_idx_0]
  port :_lsu_io_core_ldq_full_0 => [:core, :io_lsu_ldq_full_0]
  port :_lsu_io_core_stq_full_0 => [:core, :io_lsu_stq_full_0]
  port :_lsu_io_core_fp_stdata_ready => [:core, :io_lsu_fp_stdata_ready]
  port [:core, :io_lsu_fp_stdata_valid] => :_core_io_lsu_fp_stdata_valid
  port [:core, :io_lsu_fp_stdata_bits_uop_br_mask] => :_core_io_lsu_fp_stdata_bits_uop_br_mask
  port [:core, :io_lsu_fp_stdata_bits_uop_rob_idx] => :_core_io_lsu_fp_stdata_bits_uop_rob_idx
  port [:core, :io_lsu_fp_stdata_bits_uop_stq_idx] => :_core_io_lsu_fp_stdata_bits_uop_stq_idx
  port [:core, :io_lsu_fp_stdata_bits_data] => :_core_io_lsu_fp_stdata_bits_data
  port [:core, :io_lsu_commit_valids_0] => :_core_io_lsu_commit_valids_0
  port [:core, :io_lsu_commit_uops_0_uses_ldq] => :_core_io_lsu_commit_uops_0_uses_ldq
  port [:core, :io_lsu_commit_uops_0_uses_stq] => :_core_io_lsu_commit_uops_0_uses_stq
  port [:core, :io_lsu_commit_load_at_rob_head] => :_core_io_lsu_commit_load_at_rob_head
  port :_lsu_io_core_clr_bsy_0_valid => [:core, :io_lsu_clr_bsy_0_valid]
  port :_lsu_io_core_clr_bsy_0_bits => [:core, :io_lsu_clr_bsy_0_bits]
  port :_lsu_io_core_clr_bsy_1_valid => [:core, :io_lsu_clr_bsy_1_valid]
  port :_lsu_io_core_clr_bsy_1_bits => [:core, :io_lsu_clr_bsy_1_bits]
  port [:core, :io_lsu_fence_dmem] => :_core_io_lsu_fence_dmem
  port :_lsu_io_core_spec_ld_wakeup_0_valid => [:core, :io_lsu_spec_ld_wakeup_0_valid]
  port :_lsu_io_core_spec_ld_wakeup_0_bits => [:core, :io_lsu_spec_ld_wakeup_0_bits]
  port :_lsu_io_core_ld_miss => [:core, :io_lsu_ld_miss]
  port [:core, :io_lsu_brupdate_b1_resolve_mask] => :_core_io_lsu_brupdate_b1_resolve_mask
  port [:core, :io_lsu_brupdate_b1_mispredict_mask] => :_core_io_lsu_brupdate_b1_mispredict_mask
  port [:core, :io_lsu_brupdate_b2_uop_ldq_idx] => :_core_io_lsu_brupdate_b2_uop_ldq_idx
  port [:core, :io_lsu_brupdate_b2_uop_stq_idx] => :_core_io_lsu_brupdate_b2_uop_stq_idx
  port [:core, :io_lsu_brupdate_b2_mispredict] => :_core_io_lsu_brupdate_b2_mispredict
  port [:core, :io_lsu_rob_head_idx] => :_core_io_lsu_rob_head_idx
  port [:core, :io_lsu_exception] => :_core_io_lsu_exception
  port :_lsu_io_core_fencei_rdy => [:core, :io_lsu_fencei_rdy]
  port :_lsu_io_core_lxcpt_valid => [:core, :io_lsu_lxcpt_valid]
  port :_lsu_io_core_lxcpt_bits_uop_br_mask => [:core, :io_lsu_lxcpt_bits_uop_br_mask]
  port :_lsu_io_core_lxcpt_bits_uop_rob_idx => [:core, :io_lsu_lxcpt_bits_uop_rob_idx]
  port :_lsu_io_core_lxcpt_bits_cause => [:core, :io_lsu_lxcpt_bits_cause]
  port :_lsu_io_core_lxcpt_bits_badvaddr => [:core, :io_lsu_lxcpt_bits_badvaddr]
  port :_lsu_io_core_perf_acquire => [:core, :io_lsu_perf_acquire]
  port :_lsu_io_core_perf_release => [:core, :io_lsu_perf_release]
  port :_lsu_io_core_perf_tlbMiss => [:core, :io_lsu_perf_tlbMiss]

  instance :lsu, Lsu
  port :clock => [:lsu, :clock]
  port :reset => [:lsu, :reset]
  port :_ptw_io_requestor_0_req_ready => [:lsu, :io_ptw_req_ready]
  port [:lsu, :io_ptw_req_valid] => :_lsu_io_ptw_req_valid
  port [:lsu, :io_ptw_req_bits_valid] => :_lsu_io_ptw_req_bits_valid
  port [:lsu, :io_ptw_req_bits_bits_addr] => :_lsu_io_ptw_req_bits_bits_addr
  port :_ptw_io_requestor_0_resp_valid => [:lsu, :io_ptw_resp_valid]
  port :_ptw_io_requestor_0_resp_bits_ae_final => [:lsu, :io_ptw_resp_bits_ae_final]
  port :_ptw_io_requestor_0_resp_bits_pte_ppn => [:lsu, :io_ptw_resp_bits_pte_ppn]
  port :_ptw_io_requestor_0_resp_bits_pte_d => [:lsu, :io_ptw_resp_bits_pte_d]
  port :_ptw_io_requestor_0_resp_bits_pte_a => [:lsu, :io_ptw_resp_bits_pte_a]
  port :_ptw_io_requestor_0_resp_bits_pte_g => [:lsu, :io_ptw_resp_bits_pte_g]
  port :_ptw_io_requestor_0_resp_bits_pte_u => [:lsu, :io_ptw_resp_bits_pte_u]
  port :_ptw_io_requestor_0_resp_bits_pte_x => [:lsu, :io_ptw_resp_bits_pte_x]
  port :_ptw_io_requestor_0_resp_bits_pte_w => [:lsu, :io_ptw_resp_bits_pte_w]
  port :_ptw_io_requestor_0_resp_bits_pte_r => [:lsu, :io_ptw_resp_bits_pte_r]
  port :_ptw_io_requestor_0_resp_bits_pte_v => [:lsu, :io_ptw_resp_bits_pte_v]
  port :_ptw_io_requestor_0_resp_bits_level => [:lsu, :io_ptw_resp_bits_level]
  port :_ptw_io_requestor_0_resp_bits_homogeneous => [:lsu, :io_ptw_resp_bits_homogeneous]
  port :_ptw_io_requestor_0_ptbr_mode => [:lsu, :io_ptw_ptbr_mode]
  port :_ptw_io_requestor_0_status_debug => [:lsu, :io_ptw_status_debug]
  port :_ptw_io_requestor_0_status_dprv => [:lsu, :io_ptw_status_dprv]
  port :_ptw_io_requestor_0_status_mxr => [:lsu, :io_ptw_status_mxr]
  port :_ptw_io_requestor_0_status_sum => [:lsu, :io_ptw_status_sum]
  port :_ptw_io_requestor_0_pmp_0_cfg_l => [:lsu, :io_ptw_pmp_0_cfg_l]
  port :_ptw_io_requestor_0_pmp_0_cfg_a => [:lsu, :io_ptw_pmp_0_cfg_a]
  port :_ptw_io_requestor_0_pmp_0_cfg_x => [:lsu, :io_ptw_pmp_0_cfg_x]
  port :_ptw_io_requestor_0_pmp_0_cfg_w => [:lsu, :io_ptw_pmp_0_cfg_w]
  port :_ptw_io_requestor_0_pmp_0_cfg_r => [:lsu, :io_ptw_pmp_0_cfg_r]
  port :_ptw_io_requestor_0_pmp_0_addr => [:lsu, :io_ptw_pmp_0_addr]
  port :_ptw_io_requestor_0_pmp_0_mask => [:lsu, :io_ptw_pmp_0_mask]
  port :_ptw_io_requestor_0_pmp_1_cfg_l => [:lsu, :io_ptw_pmp_1_cfg_l]
  port :_ptw_io_requestor_0_pmp_1_cfg_a => [:lsu, :io_ptw_pmp_1_cfg_a]
  port :_ptw_io_requestor_0_pmp_1_cfg_x => [:lsu, :io_ptw_pmp_1_cfg_x]
  port :_ptw_io_requestor_0_pmp_1_cfg_w => [:lsu, :io_ptw_pmp_1_cfg_w]
  port :_ptw_io_requestor_0_pmp_1_cfg_r => [:lsu, :io_ptw_pmp_1_cfg_r]
  port :_ptw_io_requestor_0_pmp_1_addr => [:lsu, :io_ptw_pmp_1_addr]
  port :_ptw_io_requestor_0_pmp_1_mask => [:lsu, :io_ptw_pmp_1_mask]
  port :_ptw_io_requestor_0_pmp_2_cfg_l => [:lsu, :io_ptw_pmp_2_cfg_l]
  port :_ptw_io_requestor_0_pmp_2_cfg_a => [:lsu, :io_ptw_pmp_2_cfg_a]
  port :_ptw_io_requestor_0_pmp_2_cfg_x => [:lsu, :io_ptw_pmp_2_cfg_x]
  port :_ptw_io_requestor_0_pmp_2_cfg_w => [:lsu, :io_ptw_pmp_2_cfg_w]
  port :_ptw_io_requestor_0_pmp_2_cfg_r => [:lsu, :io_ptw_pmp_2_cfg_r]
  port :_ptw_io_requestor_0_pmp_2_addr => [:lsu, :io_ptw_pmp_2_addr]
  port :_ptw_io_requestor_0_pmp_2_mask => [:lsu, :io_ptw_pmp_2_mask]
  port :_ptw_io_requestor_0_pmp_3_cfg_l => [:lsu, :io_ptw_pmp_3_cfg_l]
  port :_ptw_io_requestor_0_pmp_3_cfg_a => [:lsu, :io_ptw_pmp_3_cfg_a]
  port :_ptw_io_requestor_0_pmp_3_cfg_x => [:lsu, :io_ptw_pmp_3_cfg_x]
  port :_ptw_io_requestor_0_pmp_3_cfg_w => [:lsu, :io_ptw_pmp_3_cfg_w]
  port :_ptw_io_requestor_0_pmp_3_cfg_r => [:lsu, :io_ptw_pmp_3_cfg_r]
  port :_ptw_io_requestor_0_pmp_3_addr => [:lsu, :io_ptw_pmp_3_addr]
  port :_ptw_io_requestor_0_pmp_3_mask => [:lsu, :io_ptw_pmp_3_mask]
  port :_ptw_io_requestor_0_pmp_4_cfg_l => [:lsu, :io_ptw_pmp_4_cfg_l]
  port :_ptw_io_requestor_0_pmp_4_cfg_a => [:lsu, :io_ptw_pmp_4_cfg_a]
  port :_ptw_io_requestor_0_pmp_4_cfg_x => [:lsu, :io_ptw_pmp_4_cfg_x]
  port :_ptw_io_requestor_0_pmp_4_cfg_w => [:lsu, :io_ptw_pmp_4_cfg_w]
  port :_ptw_io_requestor_0_pmp_4_cfg_r => [:lsu, :io_ptw_pmp_4_cfg_r]
  port :_ptw_io_requestor_0_pmp_4_addr => [:lsu, :io_ptw_pmp_4_addr]
  port :_ptw_io_requestor_0_pmp_4_mask => [:lsu, :io_ptw_pmp_4_mask]
  port :_ptw_io_requestor_0_pmp_5_cfg_l => [:lsu, :io_ptw_pmp_5_cfg_l]
  port :_ptw_io_requestor_0_pmp_5_cfg_a => [:lsu, :io_ptw_pmp_5_cfg_a]
  port :_ptw_io_requestor_0_pmp_5_cfg_x => [:lsu, :io_ptw_pmp_5_cfg_x]
  port :_ptw_io_requestor_0_pmp_5_cfg_w => [:lsu, :io_ptw_pmp_5_cfg_w]
  port :_ptw_io_requestor_0_pmp_5_cfg_r => [:lsu, :io_ptw_pmp_5_cfg_r]
  port :_ptw_io_requestor_0_pmp_5_addr => [:lsu, :io_ptw_pmp_5_addr]
  port :_ptw_io_requestor_0_pmp_5_mask => [:lsu, :io_ptw_pmp_5_mask]
  port :_ptw_io_requestor_0_pmp_6_cfg_l => [:lsu, :io_ptw_pmp_6_cfg_l]
  port :_ptw_io_requestor_0_pmp_6_cfg_a => [:lsu, :io_ptw_pmp_6_cfg_a]
  port :_ptw_io_requestor_0_pmp_6_cfg_x => [:lsu, :io_ptw_pmp_6_cfg_x]
  port :_ptw_io_requestor_0_pmp_6_cfg_w => [:lsu, :io_ptw_pmp_6_cfg_w]
  port :_ptw_io_requestor_0_pmp_6_cfg_r => [:lsu, :io_ptw_pmp_6_cfg_r]
  port :_ptw_io_requestor_0_pmp_6_addr => [:lsu, :io_ptw_pmp_6_addr]
  port :_ptw_io_requestor_0_pmp_6_mask => [:lsu, :io_ptw_pmp_6_mask]
  port :_ptw_io_requestor_0_pmp_7_cfg_l => [:lsu, :io_ptw_pmp_7_cfg_l]
  port :_ptw_io_requestor_0_pmp_7_cfg_a => [:lsu, :io_ptw_pmp_7_cfg_a]
  port :_ptw_io_requestor_0_pmp_7_cfg_x => [:lsu, :io_ptw_pmp_7_cfg_x]
  port :_ptw_io_requestor_0_pmp_7_cfg_w => [:lsu, :io_ptw_pmp_7_cfg_w]
  port :_ptw_io_requestor_0_pmp_7_cfg_r => [:lsu, :io_ptw_pmp_7_cfg_r]
  port :_ptw_io_requestor_0_pmp_7_addr => [:lsu, :io_ptw_pmp_7_addr]
  port :_ptw_io_requestor_0_pmp_7_mask => [:lsu, :io_ptw_pmp_7_mask]
  port :_core_io_lsu_exe_0_req_valid => [:lsu, :io_core_exe_0_req_valid]
  port :_core_io_lsu_exe_0_req_bits_uop_uopc => [:lsu, :io_core_exe_0_req_bits_uop_uopc]
  port :_core_io_lsu_exe_0_req_bits_uop_inst => [:lsu, :io_core_exe_0_req_bits_uop_inst]
  port :_core_io_lsu_exe_0_req_bits_uop_debug_inst => [:lsu, :io_core_exe_0_req_bits_uop_debug_inst]
  port :_core_io_lsu_exe_0_req_bits_uop_is_rvc => [:lsu, :io_core_exe_0_req_bits_uop_is_rvc]
  port :_core_io_lsu_exe_0_req_bits_uop_debug_pc => [:lsu, :io_core_exe_0_req_bits_uop_debug_pc]
  port :_core_io_lsu_exe_0_req_bits_uop_iq_type => [:lsu, :io_core_exe_0_req_bits_uop_iq_type]
  port :_core_io_lsu_exe_0_req_bits_uop_fu_code => [:lsu, :io_core_exe_0_req_bits_uop_fu_code]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_br_type => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_br_type]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_op1_sel => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_op1_sel]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_op2_sel => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_op2_sel]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_imm_sel => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_imm_sel]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_op_fcn => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_op_fcn]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_fcn_dw => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_fcn_dw]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_csr_cmd => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_csr_cmd]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_load => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_is_load]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_sta => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_is_sta]
  port :_core_io_lsu_exe_0_req_bits_uop_ctrl_is_std => [:lsu, :io_core_exe_0_req_bits_uop_ctrl_is_std]
  port :_core_io_lsu_exe_0_req_bits_uop_iw_state => [:lsu, :io_core_exe_0_req_bits_uop_iw_state]
  port :_core_io_lsu_exe_0_req_bits_uop_is_br => [:lsu, :io_core_exe_0_req_bits_uop_is_br]
  port :_core_io_lsu_exe_0_req_bits_uop_is_jalr => [:lsu, :io_core_exe_0_req_bits_uop_is_jalr]
  port :_core_io_lsu_exe_0_req_bits_uop_is_jal => [:lsu, :io_core_exe_0_req_bits_uop_is_jal]
  port :_core_io_lsu_exe_0_req_bits_uop_is_sfb => [:lsu, :io_core_exe_0_req_bits_uop_is_sfb]
  port :_core_io_lsu_exe_0_req_bits_uop_br_mask => [:lsu, :io_core_exe_0_req_bits_uop_br_mask]
  port :_core_io_lsu_exe_0_req_bits_uop_br_tag => [:lsu, :io_core_exe_0_req_bits_uop_br_tag]
  port :_core_io_lsu_exe_0_req_bits_uop_ftq_idx => [:lsu, :io_core_exe_0_req_bits_uop_ftq_idx]
  port :_core_io_lsu_exe_0_req_bits_uop_edge_inst => [:lsu, :io_core_exe_0_req_bits_uop_edge_inst]
  port :_core_io_lsu_exe_0_req_bits_uop_pc_lob => [:lsu, :io_core_exe_0_req_bits_uop_pc_lob]
  port :_core_io_lsu_exe_0_req_bits_uop_taken => [:lsu, :io_core_exe_0_req_bits_uop_taken]
  port :_core_io_lsu_exe_0_req_bits_uop_imm_packed => [:lsu, :io_core_exe_0_req_bits_uop_imm_packed]
  port :_core_io_lsu_exe_0_req_bits_uop_csr_addr => [:lsu, :io_core_exe_0_req_bits_uop_csr_addr]
  port :_core_io_lsu_exe_0_req_bits_uop_rob_idx => [:lsu, :io_core_exe_0_req_bits_uop_rob_idx]
  port :_core_io_lsu_exe_0_req_bits_uop_ldq_idx => [:lsu, :io_core_exe_0_req_bits_uop_ldq_idx]
  port :_core_io_lsu_exe_0_req_bits_uop_stq_idx => [:lsu, :io_core_exe_0_req_bits_uop_stq_idx]
  port :_core_io_lsu_exe_0_req_bits_uop_rxq_idx => [:lsu, :io_core_exe_0_req_bits_uop_rxq_idx]
  port :_core_io_lsu_exe_0_req_bits_uop_pdst => [:lsu, :io_core_exe_0_req_bits_uop_pdst]
  port :_core_io_lsu_exe_0_req_bits_uop_prs1 => [:lsu, :io_core_exe_0_req_bits_uop_prs1]
  port :_core_io_lsu_exe_0_req_bits_uop_prs2 => [:lsu, :io_core_exe_0_req_bits_uop_prs2]
  port :_core_io_lsu_exe_0_req_bits_uop_prs3 => [:lsu, :io_core_exe_0_req_bits_uop_prs3]
  port :_core_io_lsu_exe_0_req_bits_uop_ppred => [:lsu, :io_core_exe_0_req_bits_uop_ppred]
  port :_core_io_lsu_exe_0_req_bits_uop_prs1_busy => [:lsu, :io_core_exe_0_req_bits_uop_prs1_busy]
  port :_core_io_lsu_exe_0_req_bits_uop_prs2_busy => [:lsu, :io_core_exe_0_req_bits_uop_prs2_busy]
  port :_core_io_lsu_exe_0_req_bits_uop_prs3_busy => [:lsu, :io_core_exe_0_req_bits_uop_prs3_busy]
  port :_core_io_lsu_exe_0_req_bits_uop_ppred_busy => [:lsu, :io_core_exe_0_req_bits_uop_ppred_busy]
  port :_core_io_lsu_exe_0_req_bits_uop_stale_pdst => [:lsu, :io_core_exe_0_req_bits_uop_stale_pdst]
  port :_core_io_lsu_exe_0_req_bits_uop_exception => [:lsu, :io_core_exe_0_req_bits_uop_exception]
  port :_core_io_lsu_exe_0_req_bits_uop_exc_cause => [:lsu, :io_core_exe_0_req_bits_uop_exc_cause]
  port :_core_io_lsu_exe_0_req_bits_uop_bypassable => [:lsu, :io_core_exe_0_req_bits_uop_bypassable]
  port :_core_io_lsu_exe_0_req_bits_uop_mem_cmd => [:lsu, :io_core_exe_0_req_bits_uop_mem_cmd]
  port :_core_io_lsu_exe_0_req_bits_uop_mem_size => [:lsu, :io_core_exe_0_req_bits_uop_mem_size]
  port :_core_io_lsu_exe_0_req_bits_uop_mem_signed => [:lsu, :io_core_exe_0_req_bits_uop_mem_signed]
  port :_core_io_lsu_exe_0_req_bits_uop_is_fence => [:lsu, :io_core_exe_0_req_bits_uop_is_fence]
  port :_core_io_lsu_exe_0_req_bits_uop_is_fencei => [:lsu, :io_core_exe_0_req_bits_uop_is_fencei]
  port :_core_io_lsu_exe_0_req_bits_uop_is_amo => [:lsu, :io_core_exe_0_req_bits_uop_is_amo]
  port :_core_io_lsu_exe_0_req_bits_uop_uses_ldq => [:lsu, :io_core_exe_0_req_bits_uop_uses_ldq]
  port :_core_io_lsu_exe_0_req_bits_uop_uses_stq => [:lsu, :io_core_exe_0_req_bits_uop_uses_stq]
  port :_core_io_lsu_exe_0_req_bits_uop_is_sys_pc2epc => [:lsu, :io_core_exe_0_req_bits_uop_is_sys_pc2epc]
  port :_core_io_lsu_exe_0_req_bits_uop_is_unique => [:lsu, :io_core_exe_0_req_bits_uop_is_unique]
  port :_core_io_lsu_exe_0_req_bits_uop_flush_on_commit => [:lsu, :io_core_exe_0_req_bits_uop_flush_on_commit]
  port :_core_io_lsu_exe_0_req_bits_uop_ldst_is_rs1 => [:lsu, :io_core_exe_0_req_bits_uop_ldst_is_rs1]
  port :_core_io_lsu_exe_0_req_bits_uop_ldst => [:lsu, :io_core_exe_0_req_bits_uop_ldst]
  port :_core_io_lsu_exe_0_req_bits_uop_lrs1 => [:lsu, :io_core_exe_0_req_bits_uop_lrs1]
  port :_core_io_lsu_exe_0_req_bits_uop_lrs2 => [:lsu, :io_core_exe_0_req_bits_uop_lrs2]
  port :_core_io_lsu_exe_0_req_bits_uop_lrs3 => [:lsu, :io_core_exe_0_req_bits_uop_lrs3]
  port :_core_io_lsu_exe_0_req_bits_uop_ldst_val => [:lsu, :io_core_exe_0_req_bits_uop_ldst_val]
  port :_core_io_lsu_exe_0_req_bits_uop_dst_rtype => [:lsu, :io_core_exe_0_req_bits_uop_dst_rtype]
  port :_core_io_lsu_exe_0_req_bits_uop_lrs1_rtype => [:lsu, :io_core_exe_0_req_bits_uop_lrs1_rtype]
  port :_core_io_lsu_exe_0_req_bits_uop_lrs2_rtype => [:lsu, :io_core_exe_0_req_bits_uop_lrs2_rtype]
  port :_core_io_lsu_exe_0_req_bits_uop_frs3_en => [:lsu, :io_core_exe_0_req_bits_uop_frs3_en]
  port :_core_io_lsu_exe_0_req_bits_uop_fp_val => [:lsu, :io_core_exe_0_req_bits_uop_fp_val]
  port :_core_io_lsu_exe_0_req_bits_uop_fp_single => [:lsu, :io_core_exe_0_req_bits_uop_fp_single]
  port :_core_io_lsu_exe_0_req_bits_uop_xcpt_pf_if => [:lsu, :io_core_exe_0_req_bits_uop_xcpt_pf_if]
  port :_core_io_lsu_exe_0_req_bits_uop_xcpt_ae_if => [:lsu, :io_core_exe_0_req_bits_uop_xcpt_ae_if]
  port :_core_io_lsu_exe_0_req_bits_uop_xcpt_ma_if => [:lsu, :io_core_exe_0_req_bits_uop_xcpt_ma_if]
  port :_core_io_lsu_exe_0_req_bits_uop_bp_debug_if => [:lsu, :io_core_exe_0_req_bits_uop_bp_debug_if]
  port :_core_io_lsu_exe_0_req_bits_uop_bp_xcpt_if => [:lsu, :io_core_exe_0_req_bits_uop_bp_xcpt_if]
  port :_core_io_lsu_exe_0_req_bits_uop_debug_fsrc => [:lsu, :io_core_exe_0_req_bits_uop_debug_fsrc]
  port :_core_io_lsu_exe_0_req_bits_uop_debug_tsrc => [:lsu, :io_core_exe_0_req_bits_uop_debug_tsrc]
  port :_core_io_lsu_exe_0_req_bits_data => [:lsu, :io_core_exe_0_req_bits_data]
  port :_core_io_lsu_exe_0_req_bits_addr => [:lsu, :io_core_exe_0_req_bits_addr]
  port :_core_io_lsu_exe_0_req_bits_mxcpt_valid => [:lsu, :io_core_exe_0_req_bits_mxcpt_valid]
  port :_core_io_lsu_exe_0_req_bits_sfence_valid => [:lsu, :io_core_exe_0_req_bits_sfence_valid]
  port :_core_io_lsu_exe_0_req_bits_sfence_bits_rs1 => [:lsu, :io_core_exe_0_req_bits_sfence_bits_rs1]
  port :_core_io_lsu_exe_0_req_bits_sfence_bits_rs2 => [:lsu, :io_core_exe_0_req_bits_sfence_bits_rs2]
  port :_core_io_lsu_exe_0_req_bits_sfence_bits_addr => [:lsu, :io_core_exe_0_req_bits_sfence_bits_addr]
  port [:lsu, :io_core_exe_0_iresp_valid] => :_lsu_io_core_exe_0_iresp_valid
  port [:lsu, :io_core_exe_0_iresp_bits_uop_rob_idx] => :_lsu_io_core_exe_0_iresp_bits_uop_rob_idx
  port [:lsu, :io_core_exe_0_iresp_bits_uop_pdst] => :_lsu_io_core_exe_0_iresp_bits_uop_pdst
  port [:lsu, :io_core_exe_0_iresp_bits_uop_is_amo] => :_lsu_io_core_exe_0_iresp_bits_uop_is_amo
  port [:lsu, :io_core_exe_0_iresp_bits_uop_uses_stq] => :_lsu_io_core_exe_0_iresp_bits_uop_uses_stq
  port [:lsu, :io_core_exe_0_iresp_bits_uop_dst_rtype] => :_lsu_io_core_exe_0_iresp_bits_uop_dst_rtype
  port [:lsu, :io_core_exe_0_iresp_bits_data] => :_lsu_io_core_exe_0_iresp_bits_data
  port [:lsu, :io_core_exe_0_fresp_valid] => :_lsu_io_core_exe_0_fresp_valid
  port [:lsu, :io_core_exe_0_fresp_bits_uop_uopc] => :_lsu_io_core_exe_0_fresp_bits_uop_uopc
  port [:lsu, :io_core_exe_0_fresp_bits_uop_br_mask] => :_lsu_io_core_exe_0_fresp_bits_uop_br_mask
  port [:lsu, :io_core_exe_0_fresp_bits_uop_rob_idx] => :_lsu_io_core_exe_0_fresp_bits_uop_rob_idx
  port [:lsu, :io_core_exe_0_fresp_bits_uop_stq_idx] => :_lsu_io_core_exe_0_fresp_bits_uop_stq_idx
  port [:lsu, :io_core_exe_0_fresp_bits_uop_pdst] => :_lsu_io_core_exe_0_fresp_bits_uop_pdst
  port [:lsu, :io_core_exe_0_fresp_bits_uop_mem_size] => :_lsu_io_core_exe_0_fresp_bits_uop_mem_size
  port [:lsu, :io_core_exe_0_fresp_bits_uop_is_amo] => :_lsu_io_core_exe_0_fresp_bits_uop_is_amo
  port [:lsu, :io_core_exe_0_fresp_bits_uop_uses_stq] => :_lsu_io_core_exe_0_fresp_bits_uop_uses_stq
  port [:lsu, :io_core_exe_0_fresp_bits_uop_dst_rtype] => :_lsu_io_core_exe_0_fresp_bits_uop_dst_rtype
  port [:lsu, :io_core_exe_0_fresp_bits_uop_fp_val] => :_lsu_io_core_exe_0_fresp_bits_uop_fp_val
  port [:lsu, :io_core_exe_0_fresp_bits_data] => :_lsu_io_core_exe_0_fresp_bits_data
  port :_core_io_lsu_dis_uops_0_valid => [:lsu, :io_core_dis_uops_0_valid]
  port :_core_io_lsu_dis_uops_0_bits_uopc => [:lsu, :io_core_dis_uops_0_bits_uopc]
  port :_core_io_lsu_dis_uops_0_bits_inst => [:lsu, :io_core_dis_uops_0_bits_inst]
  port :_core_io_lsu_dis_uops_0_bits_debug_inst => [:lsu, :io_core_dis_uops_0_bits_debug_inst]
  port :_core_io_lsu_dis_uops_0_bits_is_rvc => [:lsu, :io_core_dis_uops_0_bits_is_rvc]
  port :_core_io_lsu_dis_uops_0_bits_debug_pc => [:lsu, :io_core_dis_uops_0_bits_debug_pc]
  port :_core_io_lsu_dis_uops_0_bits_iq_type => [:lsu, :io_core_dis_uops_0_bits_iq_type]
  port :_core_io_lsu_dis_uops_0_bits_fu_code => [:lsu, :io_core_dis_uops_0_bits_fu_code]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_br_type => [:lsu, :io_core_dis_uops_0_bits_ctrl_br_type]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_op1_sel => [:lsu, :io_core_dis_uops_0_bits_ctrl_op1_sel]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_op2_sel => [:lsu, :io_core_dis_uops_0_bits_ctrl_op2_sel]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_imm_sel => [:lsu, :io_core_dis_uops_0_bits_ctrl_imm_sel]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_op_fcn => [:lsu, :io_core_dis_uops_0_bits_ctrl_op_fcn]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_fcn_dw => [:lsu, :io_core_dis_uops_0_bits_ctrl_fcn_dw]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_csr_cmd => [:lsu, :io_core_dis_uops_0_bits_ctrl_csr_cmd]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_is_load => [:lsu, :io_core_dis_uops_0_bits_ctrl_is_load]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_is_sta => [:lsu, :io_core_dis_uops_0_bits_ctrl_is_sta]
  port :_core_io_lsu_dis_uops_0_bits_ctrl_is_std => [:lsu, :io_core_dis_uops_0_bits_ctrl_is_std]
  port :_core_io_lsu_dis_uops_0_bits_iw_state => [:lsu, :io_core_dis_uops_0_bits_iw_state]
  port :_core_io_lsu_dis_uops_0_bits_iw_p1_poisoned => [:lsu, :io_core_dis_uops_0_bits_iw_p1_poisoned]
  port :_core_io_lsu_dis_uops_0_bits_iw_p2_poisoned => [:lsu, :io_core_dis_uops_0_bits_iw_p2_poisoned]
  port :_core_io_lsu_dis_uops_0_bits_is_br => [:lsu, :io_core_dis_uops_0_bits_is_br]
  port :_core_io_lsu_dis_uops_0_bits_is_jalr => [:lsu, :io_core_dis_uops_0_bits_is_jalr]
  port :_core_io_lsu_dis_uops_0_bits_is_jal => [:lsu, :io_core_dis_uops_0_bits_is_jal]
  port :_core_io_lsu_dis_uops_0_bits_is_sfb => [:lsu, :io_core_dis_uops_0_bits_is_sfb]
  port :_core_io_lsu_dis_uops_0_bits_br_mask => [:lsu, :io_core_dis_uops_0_bits_br_mask]
  port :_core_io_lsu_dis_uops_0_bits_br_tag => [:lsu, :io_core_dis_uops_0_bits_br_tag]
  port :_core_io_lsu_dis_uops_0_bits_ftq_idx => [:lsu, :io_core_dis_uops_0_bits_ftq_idx]
  port :_core_io_lsu_dis_uops_0_bits_edge_inst => [:lsu, :io_core_dis_uops_0_bits_edge_inst]
  port :_core_io_lsu_dis_uops_0_bits_pc_lob => [:lsu, :io_core_dis_uops_0_bits_pc_lob]
  port :_core_io_lsu_dis_uops_0_bits_taken => [:lsu, :io_core_dis_uops_0_bits_taken]
  port :_core_io_lsu_dis_uops_0_bits_imm_packed => [:lsu, :io_core_dis_uops_0_bits_imm_packed]
  port :_core_io_lsu_dis_uops_0_bits_csr_addr => [:lsu, :io_core_dis_uops_0_bits_csr_addr]
  port :_core_io_lsu_dis_uops_0_bits_rob_idx => [:lsu, :io_core_dis_uops_0_bits_rob_idx]
  port :_core_io_lsu_dis_uops_0_bits_ldq_idx => [:lsu, :io_core_dis_uops_0_bits_ldq_idx]
  port :_core_io_lsu_dis_uops_0_bits_stq_idx => [:lsu, :io_core_dis_uops_0_bits_stq_idx]
  port :_core_io_lsu_dis_uops_0_bits_rxq_idx => [:lsu, :io_core_dis_uops_0_bits_rxq_idx]
  port :_core_io_lsu_dis_uops_0_bits_pdst => [:lsu, :io_core_dis_uops_0_bits_pdst]
  port :_core_io_lsu_dis_uops_0_bits_prs1 => [:lsu, :io_core_dis_uops_0_bits_prs1]
  port :_core_io_lsu_dis_uops_0_bits_prs2 => [:lsu, :io_core_dis_uops_0_bits_prs2]
  port :_core_io_lsu_dis_uops_0_bits_prs3 => [:lsu, :io_core_dis_uops_0_bits_prs3]
  port :_core_io_lsu_dis_uops_0_bits_prs1_busy => [:lsu, :io_core_dis_uops_0_bits_prs1_busy]
  port :_core_io_lsu_dis_uops_0_bits_prs2_busy => [:lsu, :io_core_dis_uops_0_bits_prs2_busy]
  port :_core_io_lsu_dis_uops_0_bits_prs3_busy => [:lsu, :io_core_dis_uops_0_bits_prs3_busy]
  port :_core_io_lsu_dis_uops_0_bits_stale_pdst => [:lsu, :io_core_dis_uops_0_bits_stale_pdst]
  port :_core_io_lsu_dis_uops_0_bits_exception => [:lsu, :io_core_dis_uops_0_bits_exception]
  port :_core_io_lsu_dis_uops_0_bits_exc_cause => [:lsu, :io_core_dis_uops_0_bits_exc_cause]
  port :_core_io_lsu_dis_uops_0_bits_bypassable => [:lsu, :io_core_dis_uops_0_bits_bypassable]
  port :_core_io_lsu_dis_uops_0_bits_mem_cmd => [:lsu, :io_core_dis_uops_0_bits_mem_cmd]
  port :_core_io_lsu_dis_uops_0_bits_mem_size => [:lsu, :io_core_dis_uops_0_bits_mem_size]
  port :_core_io_lsu_dis_uops_0_bits_mem_signed => [:lsu, :io_core_dis_uops_0_bits_mem_signed]
  port :_core_io_lsu_dis_uops_0_bits_is_fence => [:lsu, :io_core_dis_uops_0_bits_is_fence]
  port :_core_io_lsu_dis_uops_0_bits_is_fencei => [:lsu, :io_core_dis_uops_0_bits_is_fencei]
  port :_core_io_lsu_dis_uops_0_bits_is_amo => [:lsu, :io_core_dis_uops_0_bits_is_amo]
  port :_core_io_lsu_dis_uops_0_bits_uses_ldq => [:lsu, :io_core_dis_uops_0_bits_uses_ldq]
  port :_core_io_lsu_dis_uops_0_bits_uses_stq => [:lsu, :io_core_dis_uops_0_bits_uses_stq]
  port :_core_io_lsu_dis_uops_0_bits_is_sys_pc2epc => [:lsu, :io_core_dis_uops_0_bits_is_sys_pc2epc]
  port :_core_io_lsu_dis_uops_0_bits_is_unique => [:lsu, :io_core_dis_uops_0_bits_is_unique]
  port :_core_io_lsu_dis_uops_0_bits_flush_on_commit => [:lsu, :io_core_dis_uops_0_bits_flush_on_commit]
  port :_core_io_lsu_dis_uops_0_bits_ldst_is_rs1 => [:lsu, :io_core_dis_uops_0_bits_ldst_is_rs1]
  port :_core_io_lsu_dis_uops_0_bits_ldst => [:lsu, :io_core_dis_uops_0_bits_ldst]
  port :_core_io_lsu_dis_uops_0_bits_lrs1 => [:lsu, :io_core_dis_uops_0_bits_lrs1]
  port :_core_io_lsu_dis_uops_0_bits_lrs2 => [:lsu, :io_core_dis_uops_0_bits_lrs2]
  port :_core_io_lsu_dis_uops_0_bits_lrs3 => [:lsu, :io_core_dis_uops_0_bits_lrs3]
  port :_core_io_lsu_dis_uops_0_bits_ldst_val => [:lsu, :io_core_dis_uops_0_bits_ldst_val]
  port :_core_io_lsu_dis_uops_0_bits_dst_rtype => [:lsu, :io_core_dis_uops_0_bits_dst_rtype]
  port :_core_io_lsu_dis_uops_0_bits_lrs1_rtype => [:lsu, :io_core_dis_uops_0_bits_lrs1_rtype]
  port :_core_io_lsu_dis_uops_0_bits_lrs2_rtype => [:lsu, :io_core_dis_uops_0_bits_lrs2_rtype]
  port :_core_io_lsu_dis_uops_0_bits_frs3_en => [:lsu, :io_core_dis_uops_0_bits_frs3_en]
  port :_core_io_lsu_dis_uops_0_bits_fp_val => [:lsu, :io_core_dis_uops_0_bits_fp_val]
  port :_core_io_lsu_dis_uops_0_bits_fp_single => [:lsu, :io_core_dis_uops_0_bits_fp_single]
  port :_core_io_lsu_dis_uops_0_bits_xcpt_pf_if => [:lsu, :io_core_dis_uops_0_bits_xcpt_pf_if]
  port :_core_io_lsu_dis_uops_0_bits_xcpt_ae_if => [:lsu, :io_core_dis_uops_0_bits_xcpt_ae_if]
  port :_core_io_lsu_dis_uops_0_bits_xcpt_ma_if => [:lsu, :io_core_dis_uops_0_bits_xcpt_ma_if]
  port :_core_io_lsu_dis_uops_0_bits_bp_debug_if => [:lsu, :io_core_dis_uops_0_bits_bp_debug_if]
  port :_core_io_lsu_dis_uops_0_bits_bp_xcpt_if => [:lsu, :io_core_dis_uops_0_bits_bp_xcpt_if]
  port :_core_io_lsu_dis_uops_0_bits_debug_fsrc => [:lsu, :io_core_dis_uops_0_bits_debug_fsrc]
  port :_core_io_lsu_dis_uops_0_bits_debug_tsrc => [:lsu, :io_core_dis_uops_0_bits_debug_tsrc]
  port [:lsu, :io_core_dis_ldq_idx_0] => :_lsu_io_core_dis_ldq_idx_0
  port [:lsu, :io_core_dis_stq_idx_0] => :_lsu_io_core_dis_stq_idx_0
  port [:lsu, :io_core_ldq_full_0] => :_lsu_io_core_ldq_full_0
  port [:lsu, :io_core_stq_full_0] => :_lsu_io_core_stq_full_0
  port [:lsu, :io_core_fp_stdata_ready] => :_lsu_io_core_fp_stdata_ready
  port :_core_io_lsu_fp_stdata_valid => [:lsu, :io_core_fp_stdata_valid]
  port :_core_io_lsu_fp_stdata_bits_uop_br_mask => [:lsu, :io_core_fp_stdata_bits_uop_br_mask]
  port :_core_io_lsu_fp_stdata_bits_uop_rob_idx => [:lsu, :io_core_fp_stdata_bits_uop_rob_idx]
  port :_core_io_lsu_fp_stdata_bits_uop_stq_idx => [:lsu, :io_core_fp_stdata_bits_uop_stq_idx]
  port :_core_io_lsu_fp_stdata_bits_data => [:lsu, :io_core_fp_stdata_bits_data]
  port :_core_io_lsu_commit_valids_0 => [:lsu, :io_core_commit_valids_0]
  port :_core_io_lsu_commit_uops_0_uses_ldq => [:lsu, :io_core_commit_uops_0_uses_ldq]
  port :_core_io_lsu_commit_uops_0_uses_stq => [:lsu, :io_core_commit_uops_0_uses_stq]
  port :_core_io_lsu_commit_load_at_rob_head => [:lsu, :io_core_commit_load_at_rob_head]
  port [:lsu, :io_core_clr_bsy_0_valid] => :_lsu_io_core_clr_bsy_0_valid
  port [:lsu, :io_core_clr_bsy_0_bits] => :_lsu_io_core_clr_bsy_0_bits
  port [:lsu, :io_core_clr_bsy_1_valid] => :_lsu_io_core_clr_bsy_1_valid
  port [:lsu, :io_core_clr_bsy_1_bits] => :_lsu_io_core_clr_bsy_1_bits
  port :_core_io_lsu_fence_dmem => [:lsu, :io_core_fence_dmem]
  port [:lsu, :io_core_spec_ld_wakeup_0_valid] => :_lsu_io_core_spec_ld_wakeup_0_valid
  port [:lsu, :io_core_spec_ld_wakeup_0_bits] => :_lsu_io_core_spec_ld_wakeup_0_bits
  port [:lsu, :io_core_ld_miss] => :_lsu_io_core_ld_miss
  port :_core_io_lsu_brupdate_b1_resolve_mask => [:lsu, :io_core_brupdate_b1_resolve_mask]
  port :_core_io_lsu_brupdate_b1_mispredict_mask => [:lsu, :io_core_brupdate_b1_mispredict_mask]
  port :_core_io_lsu_brupdate_b2_uop_ldq_idx => [:lsu, :io_core_brupdate_b2_uop_ldq_idx]
  port :_core_io_lsu_brupdate_b2_uop_stq_idx => [:lsu, :io_core_brupdate_b2_uop_stq_idx]
  port :_core_io_lsu_brupdate_b2_mispredict => [:lsu, :io_core_brupdate_b2_mispredict]
  port :_core_io_lsu_rob_head_idx => [:lsu, :io_core_rob_head_idx]
  port :_core_io_lsu_exception => [:lsu, :io_core_exception]
  port [:lsu, :io_core_fencei_rdy] => :_lsu_io_core_fencei_rdy
  port [:lsu, :io_core_lxcpt_valid] => :_lsu_io_core_lxcpt_valid
  port [:lsu, :io_core_lxcpt_bits_uop_br_mask] => :_lsu_io_core_lxcpt_bits_uop_br_mask
  port [:lsu, :io_core_lxcpt_bits_uop_rob_idx] => :_lsu_io_core_lxcpt_bits_uop_rob_idx
  port [:lsu, :io_core_lxcpt_bits_cause] => :_lsu_io_core_lxcpt_bits_cause
  port [:lsu, :io_core_lxcpt_bits_badvaddr] => :_lsu_io_core_lxcpt_bits_badvaddr
  port [:lsu, :io_core_perf_acquire] => :_lsu_io_core_perf_acquire
  port [:lsu, :io_core_perf_release] => :_lsu_io_core_perf_release
  port [:lsu, :io_core_perf_tlbMiss] => :_lsu_io_core_perf_tlbMiss
  port :_dcache_io_lsu_req_ready => [:lsu, :io_dmem_req_ready]
  port [:lsu, :io_dmem_req_valid] => :_lsu_io_dmem_req_valid
  port [:lsu, :io_dmem_req_bits_0_valid] => :_lsu_io_dmem_req_bits_0_valid
  port [:lsu, :io_dmem_req_bits_0_bits_uop_uopc] => :_lsu_io_dmem_req_bits_0_bits_uop_uopc
  port [:lsu, :io_dmem_req_bits_0_bits_uop_inst] => :_lsu_io_dmem_req_bits_0_bits_uop_inst
  port [:lsu, :io_dmem_req_bits_0_bits_uop_debug_inst] => :_lsu_io_dmem_req_bits_0_bits_uop_debug_inst
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_rvc] => :_lsu_io_dmem_req_bits_0_bits_uop_is_rvc
  port [:lsu, :io_dmem_req_bits_0_bits_uop_debug_pc] => :_lsu_io_dmem_req_bits_0_bits_uop_debug_pc
  port [:lsu, :io_dmem_req_bits_0_bits_uop_iq_type] => :_lsu_io_dmem_req_bits_0_bits_uop_iq_type
  port [:lsu, :io_dmem_req_bits_0_bits_uop_fu_code] => :_lsu_io_dmem_req_bits_0_bits_uop_fu_code
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_br_type] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_br_type
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_op1_sel] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op1_sel
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_op2_sel] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op2_sel
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_imm_sel] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_imm_sel
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_op_fcn] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_op_fcn
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_fcn_dw
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_csr_cmd
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_is_load] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_load
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_is_sta] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_sta
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ctrl_is_std] => :_lsu_io_dmem_req_bits_0_bits_uop_ctrl_is_std
  port [:lsu, :io_dmem_req_bits_0_bits_uop_iw_state] => :_lsu_io_dmem_req_bits_0_bits_uop_iw_state
  port [:lsu, :io_dmem_req_bits_0_bits_uop_iw_p1_poisoned] => :_lsu_io_dmem_req_bits_0_bits_uop_iw_p1_poisoned
  port [:lsu, :io_dmem_req_bits_0_bits_uop_iw_p2_poisoned] => :_lsu_io_dmem_req_bits_0_bits_uop_iw_p2_poisoned
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_br] => :_lsu_io_dmem_req_bits_0_bits_uop_is_br
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_jalr] => :_lsu_io_dmem_req_bits_0_bits_uop_is_jalr
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_jal] => :_lsu_io_dmem_req_bits_0_bits_uop_is_jal
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_sfb] => :_lsu_io_dmem_req_bits_0_bits_uop_is_sfb
  port [:lsu, :io_dmem_req_bits_0_bits_uop_br_mask] => :_lsu_io_dmem_req_bits_0_bits_uop_br_mask
  port [:lsu, :io_dmem_req_bits_0_bits_uop_br_tag] => :_lsu_io_dmem_req_bits_0_bits_uop_br_tag
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ftq_idx] => :_lsu_io_dmem_req_bits_0_bits_uop_ftq_idx
  port [:lsu, :io_dmem_req_bits_0_bits_uop_edge_inst] => :_lsu_io_dmem_req_bits_0_bits_uop_edge_inst
  port [:lsu, :io_dmem_req_bits_0_bits_uop_pc_lob] => :_lsu_io_dmem_req_bits_0_bits_uop_pc_lob
  port [:lsu, :io_dmem_req_bits_0_bits_uop_taken] => :_lsu_io_dmem_req_bits_0_bits_uop_taken
  port [:lsu, :io_dmem_req_bits_0_bits_uop_imm_packed] => :_lsu_io_dmem_req_bits_0_bits_uop_imm_packed
  port [:lsu, :io_dmem_req_bits_0_bits_uop_csr_addr] => :_lsu_io_dmem_req_bits_0_bits_uop_csr_addr
  port [:lsu, :io_dmem_req_bits_0_bits_uop_rob_idx] => :_lsu_io_dmem_req_bits_0_bits_uop_rob_idx
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ldq_idx] => :_lsu_io_dmem_req_bits_0_bits_uop_ldq_idx
  port [:lsu, :io_dmem_req_bits_0_bits_uop_stq_idx] => :_lsu_io_dmem_req_bits_0_bits_uop_stq_idx
  port [:lsu, :io_dmem_req_bits_0_bits_uop_rxq_idx] => :_lsu_io_dmem_req_bits_0_bits_uop_rxq_idx
  port [:lsu, :io_dmem_req_bits_0_bits_uop_pdst] => :_lsu_io_dmem_req_bits_0_bits_uop_pdst
  port [:lsu, :io_dmem_req_bits_0_bits_uop_prs1] => :_lsu_io_dmem_req_bits_0_bits_uop_prs1
  port [:lsu, :io_dmem_req_bits_0_bits_uop_prs2] => :_lsu_io_dmem_req_bits_0_bits_uop_prs2
  port [:lsu, :io_dmem_req_bits_0_bits_uop_prs3] => :_lsu_io_dmem_req_bits_0_bits_uop_prs3
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ppred] => :_lsu_io_dmem_req_bits_0_bits_uop_ppred
  port [:lsu, :io_dmem_req_bits_0_bits_uop_prs1_busy] => :_lsu_io_dmem_req_bits_0_bits_uop_prs1_busy
  port [:lsu, :io_dmem_req_bits_0_bits_uop_prs2_busy] => :_lsu_io_dmem_req_bits_0_bits_uop_prs2_busy
  port [:lsu, :io_dmem_req_bits_0_bits_uop_prs3_busy] => :_lsu_io_dmem_req_bits_0_bits_uop_prs3_busy
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ppred_busy] => :_lsu_io_dmem_req_bits_0_bits_uop_ppred_busy
  port [:lsu, :io_dmem_req_bits_0_bits_uop_stale_pdst] => :_lsu_io_dmem_req_bits_0_bits_uop_stale_pdst
  port [:lsu, :io_dmem_req_bits_0_bits_uop_exception] => :_lsu_io_dmem_req_bits_0_bits_uop_exception
  port [:lsu, :io_dmem_req_bits_0_bits_uop_exc_cause] => :_lsu_io_dmem_req_bits_0_bits_uop_exc_cause
  port [:lsu, :io_dmem_req_bits_0_bits_uop_bypassable] => :_lsu_io_dmem_req_bits_0_bits_uop_bypassable
  port [:lsu, :io_dmem_req_bits_0_bits_uop_mem_cmd] => :_lsu_io_dmem_req_bits_0_bits_uop_mem_cmd
  port [:lsu, :io_dmem_req_bits_0_bits_uop_mem_size] => :_lsu_io_dmem_req_bits_0_bits_uop_mem_size
  port [:lsu, :io_dmem_req_bits_0_bits_uop_mem_signed] => :_lsu_io_dmem_req_bits_0_bits_uop_mem_signed
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_fence] => :_lsu_io_dmem_req_bits_0_bits_uop_is_fence
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_fencei] => :_lsu_io_dmem_req_bits_0_bits_uop_is_fencei
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_amo] => :_lsu_io_dmem_req_bits_0_bits_uop_is_amo
  port [:lsu, :io_dmem_req_bits_0_bits_uop_uses_ldq] => :_lsu_io_dmem_req_bits_0_bits_uop_uses_ldq
  port [:lsu, :io_dmem_req_bits_0_bits_uop_uses_stq] => :_lsu_io_dmem_req_bits_0_bits_uop_uses_stq
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_sys_pc2epc] => :_lsu_io_dmem_req_bits_0_bits_uop_is_sys_pc2epc
  port [:lsu, :io_dmem_req_bits_0_bits_uop_is_unique] => :_lsu_io_dmem_req_bits_0_bits_uop_is_unique
  port [:lsu, :io_dmem_req_bits_0_bits_uop_flush_on_commit] => :_lsu_io_dmem_req_bits_0_bits_uop_flush_on_commit
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ldst_is_rs1] => :_lsu_io_dmem_req_bits_0_bits_uop_ldst_is_rs1
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ldst] => :_lsu_io_dmem_req_bits_0_bits_uop_ldst
  port [:lsu, :io_dmem_req_bits_0_bits_uop_lrs1] => :_lsu_io_dmem_req_bits_0_bits_uop_lrs1
  port [:lsu, :io_dmem_req_bits_0_bits_uop_lrs2] => :_lsu_io_dmem_req_bits_0_bits_uop_lrs2
  port [:lsu, :io_dmem_req_bits_0_bits_uop_lrs3] => :_lsu_io_dmem_req_bits_0_bits_uop_lrs3
  port [:lsu, :io_dmem_req_bits_0_bits_uop_ldst_val] => :_lsu_io_dmem_req_bits_0_bits_uop_ldst_val
  port [:lsu, :io_dmem_req_bits_0_bits_uop_dst_rtype] => :_lsu_io_dmem_req_bits_0_bits_uop_dst_rtype
  port [:lsu, :io_dmem_req_bits_0_bits_uop_lrs1_rtype] => :_lsu_io_dmem_req_bits_0_bits_uop_lrs1_rtype
  port [:lsu, :io_dmem_req_bits_0_bits_uop_lrs2_rtype] => :_lsu_io_dmem_req_bits_0_bits_uop_lrs2_rtype
  port [:lsu, :io_dmem_req_bits_0_bits_uop_frs3_en] => :_lsu_io_dmem_req_bits_0_bits_uop_frs3_en
  port [:lsu, :io_dmem_req_bits_0_bits_uop_fp_val] => :_lsu_io_dmem_req_bits_0_bits_uop_fp_val
  port [:lsu, :io_dmem_req_bits_0_bits_uop_fp_single] => :_lsu_io_dmem_req_bits_0_bits_uop_fp_single
  port [:lsu, :io_dmem_req_bits_0_bits_uop_xcpt_pf_if] => :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_pf_if
  port [:lsu, :io_dmem_req_bits_0_bits_uop_xcpt_ae_if] => :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_ae_if
  port [:lsu, :io_dmem_req_bits_0_bits_uop_xcpt_ma_if] => :_lsu_io_dmem_req_bits_0_bits_uop_xcpt_ma_if
  port [:lsu, :io_dmem_req_bits_0_bits_uop_bp_debug_if] => :_lsu_io_dmem_req_bits_0_bits_uop_bp_debug_if
  port [:lsu, :io_dmem_req_bits_0_bits_uop_bp_xcpt_if] => :_lsu_io_dmem_req_bits_0_bits_uop_bp_xcpt_if
  port [:lsu, :io_dmem_req_bits_0_bits_uop_debug_fsrc] => :_lsu_io_dmem_req_bits_0_bits_uop_debug_fsrc
  port [:lsu, :io_dmem_req_bits_0_bits_uop_debug_tsrc] => :_lsu_io_dmem_req_bits_0_bits_uop_debug_tsrc
  port [:lsu, :io_dmem_req_bits_0_bits_addr] => :_lsu_io_dmem_req_bits_0_bits_addr
  port [:lsu, :io_dmem_req_bits_0_bits_data] => :_lsu_io_dmem_req_bits_0_bits_data
  port [:lsu, :io_dmem_req_bits_0_bits_is_hella] => :_lsu_io_dmem_req_bits_0_bits_is_hella
  port [:lsu, :io_dmem_s1_kill_0] => :_lsu_io_dmem_s1_kill_0
  port :_dcache_io_lsu_resp_0_valid => [:lsu, :io_dmem_resp_0_valid]
  port :_dcache_io_lsu_resp_0_bits_uop_ldq_idx => [:lsu, :io_dmem_resp_0_bits_uop_ldq_idx]
  port :_dcache_io_lsu_resp_0_bits_uop_stq_idx => [:lsu, :io_dmem_resp_0_bits_uop_stq_idx]
  port :_dcache_io_lsu_resp_0_bits_uop_is_amo => [:lsu, :io_dmem_resp_0_bits_uop_is_amo]
  port :_dcache_io_lsu_resp_0_bits_uop_uses_ldq => [:lsu, :io_dmem_resp_0_bits_uop_uses_ldq]
  port :_dcache_io_lsu_resp_0_bits_uop_uses_stq => [:lsu, :io_dmem_resp_0_bits_uop_uses_stq]
  port :_dcache_io_lsu_resp_0_bits_data => [:lsu, :io_dmem_resp_0_bits_data]
  port :_dcache_io_lsu_resp_0_bits_is_hella => [:lsu, :io_dmem_resp_0_bits_is_hella]
  port :_dcache_io_lsu_nack_0_valid => [:lsu, :io_dmem_nack_0_valid]
  port :_dcache_io_lsu_nack_0_bits_uop_ldq_idx => [:lsu, :io_dmem_nack_0_bits_uop_ldq_idx]
  port :_dcache_io_lsu_nack_0_bits_uop_stq_idx => [:lsu, :io_dmem_nack_0_bits_uop_stq_idx]
  port :_dcache_io_lsu_nack_0_bits_uop_uses_ldq => [:lsu, :io_dmem_nack_0_bits_uop_uses_ldq]
  port :_dcache_io_lsu_nack_0_bits_uop_uses_stq => [:lsu, :io_dmem_nack_0_bits_uop_uses_stq]
  port :_dcache_io_lsu_nack_0_bits_is_hella => [:lsu, :io_dmem_nack_0_bits_is_hella]
  port [:lsu, :io_dmem_brupdate_b1_resolve_mask] => :_lsu_io_dmem_brupdate_b1_resolve_mask
  port [:lsu, :io_dmem_brupdate_b1_mispredict_mask] => :_lsu_io_dmem_brupdate_b1_mispredict_mask
  port [:lsu, :io_dmem_exception] => :_lsu_io_dmem_exception
  port [:lsu, :io_dmem_release_ready] => :_lsu_io_dmem_release_ready
  port :_dcache_io_lsu_release_valid => [:lsu, :io_dmem_release_valid]
  port :_dcache_io_lsu_release_bits_address => [:lsu, :io_dmem_release_bits_address]
  port [:lsu, :io_dmem_force_order] => :_lsu_io_dmem_force_order
  port :_dcache_io_lsu_ordered => [:lsu, :io_dmem_ordered]
  port :_dcache_io_lsu_perf_acquire => [:lsu, :io_dmem_perf_acquire]
  port :_dcache_io_lsu_perf_release => [:lsu, :io_dmem_perf_release]
  port [:lsu, :io_hellacache_req_ready] => :_lsu_io_hellacache_req_ready
  port :_hellaCacheArb_io_mem_req_valid => [:lsu, :io_hellacache_req_valid]
  port :_hellaCacheArb_io_mem_req_bits_addr => [:lsu, :io_hellacache_req_bits_addr]
  port :_hellaCacheArb_io_mem_s1_kill => [:lsu, :io_hellacache_s1_kill]
  port [:lsu, :io_hellacache_s2_nack] => :_lsu_io_hellacache_s2_nack
  port [:lsu, :io_hellacache_resp_valid] => :_lsu_io_hellacache_resp_valid
  port [:lsu, :io_hellacache_resp_bits_data] => :_lsu_io_hellacache_resp_bits_data
  port [:lsu, :io_hellacache_s2_xcpt_ae_ld] => :_lsu_io_hellacache_s2_xcpt_ae_ld

  instance :ptw, Ptw
  port :clock => [:ptw, :clock]
  port :reset => [:ptw, :reset]
  port [:ptw, :io_requestor_0_req_ready] => :_ptw_io_requestor_0_req_ready
  port :_lsu_io_ptw_req_valid => [:ptw, :io_requestor_0_req_valid]
  port :_lsu_io_ptw_req_bits_valid => [:ptw, :io_requestor_0_req_bits_valid]
  port :_lsu_io_ptw_req_bits_bits_addr => [:ptw, :io_requestor_0_req_bits_bits_addr]
  port [:ptw, :io_requestor_0_resp_valid] => :_ptw_io_requestor_0_resp_valid
  port [:ptw, :io_requestor_0_resp_bits_ae_final] => :_ptw_io_requestor_0_resp_bits_ae_final
  port [:ptw, :io_requestor_0_resp_bits_pte_ppn] => :_ptw_io_requestor_0_resp_bits_pte_ppn
  port [:ptw, :io_requestor_0_resp_bits_pte_d] => :_ptw_io_requestor_0_resp_bits_pte_d
  port [:ptw, :io_requestor_0_resp_bits_pte_a] => :_ptw_io_requestor_0_resp_bits_pte_a
  port [:ptw, :io_requestor_0_resp_bits_pte_g] => :_ptw_io_requestor_0_resp_bits_pte_g
  port [:ptw, :io_requestor_0_resp_bits_pte_u] => :_ptw_io_requestor_0_resp_bits_pte_u
  port [:ptw, :io_requestor_0_resp_bits_pte_x] => :_ptw_io_requestor_0_resp_bits_pte_x
  port [:ptw, :io_requestor_0_resp_bits_pte_w] => :_ptw_io_requestor_0_resp_bits_pte_w
  port [:ptw, :io_requestor_0_resp_bits_pte_r] => :_ptw_io_requestor_0_resp_bits_pte_r
  port [:ptw, :io_requestor_0_resp_bits_pte_v] => :_ptw_io_requestor_0_resp_bits_pte_v
  port [:ptw, :io_requestor_0_resp_bits_level] => :_ptw_io_requestor_0_resp_bits_level
  port [:ptw, :io_requestor_0_resp_bits_homogeneous] => :_ptw_io_requestor_0_resp_bits_homogeneous
  port [:ptw, :io_requestor_0_ptbr_mode] => :_ptw_io_requestor_0_ptbr_mode
  port [:ptw, :io_requestor_0_status_debug] => :_ptw_io_requestor_0_status_debug
  port [:ptw, :io_requestor_0_status_dprv] => :_ptw_io_requestor_0_status_dprv
  port [:ptw, :io_requestor_0_status_mxr] => :_ptw_io_requestor_0_status_mxr
  port [:ptw, :io_requestor_0_status_sum] => :_ptw_io_requestor_0_status_sum
  port [:ptw, :io_requestor_0_pmp_0_cfg_l] => :_ptw_io_requestor_0_pmp_0_cfg_l
  port [:ptw, :io_requestor_0_pmp_0_cfg_a] => :_ptw_io_requestor_0_pmp_0_cfg_a
  port [:ptw, :io_requestor_0_pmp_0_cfg_x] => :_ptw_io_requestor_0_pmp_0_cfg_x
  port [:ptw, :io_requestor_0_pmp_0_cfg_w] => :_ptw_io_requestor_0_pmp_0_cfg_w
  port [:ptw, :io_requestor_0_pmp_0_cfg_r] => :_ptw_io_requestor_0_pmp_0_cfg_r
  port [:ptw, :io_requestor_0_pmp_0_addr] => :_ptw_io_requestor_0_pmp_0_addr
  port [:ptw, :io_requestor_0_pmp_0_mask] => :_ptw_io_requestor_0_pmp_0_mask
  port [:ptw, :io_requestor_0_pmp_1_cfg_l] => :_ptw_io_requestor_0_pmp_1_cfg_l
  port [:ptw, :io_requestor_0_pmp_1_cfg_a] => :_ptw_io_requestor_0_pmp_1_cfg_a
  port [:ptw, :io_requestor_0_pmp_1_cfg_x] => :_ptw_io_requestor_0_pmp_1_cfg_x
  port [:ptw, :io_requestor_0_pmp_1_cfg_w] => :_ptw_io_requestor_0_pmp_1_cfg_w
  port [:ptw, :io_requestor_0_pmp_1_cfg_r] => :_ptw_io_requestor_0_pmp_1_cfg_r
  port [:ptw, :io_requestor_0_pmp_1_addr] => :_ptw_io_requestor_0_pmp_1_addr
  port [:ptw, :io_requestor_0_pmp_1_mask] => :_ptw_io_requestor_0_pmp_1_mask
  port [:ptw, :io_requestor_0_pmp_2_cfg_l] => :_ptw_io_requestor_0_pmp_2_cfg_l
  port [:ptw, :io_requestor_0_pmp_2_cfg_a] => :_ptw_io_requestor_0_pmp_2_cfg_a
  port [:ptw, :io_requestor_0_pmp_2_cfg_x] => :_ptw_io_requestor_0_pmp_2_cfg_x
  port [:ptw, :io_requestor_0_pmp_2_cfg_w] => :_ptw_io_requestor_0_pmp_2_cfg_w
  port [:ptw, :io_requestor_0_pmp_2_cfg_r] => :_ptw_io_requestor_0_pmp_2_cfg_r
  port [:ptw, :io_requestor_0_pmp_2_addr] => :_ptw_io_requestor_0_pmp_2_addr
  port [:ptw, :io_requestor_0_pmp_2_mask] => :_ptw_io_requestor_0_pmp_2_mask
  port [:ptw, :io_requestor_0_pmp_3_cfg_l] => :_ptw_io_requestor_0_pmp_3_cfg_l
  port [:ptw, :io_requestor_0_pmp_3_cfg_a] => :_ptw_io_requestor_0_pmp_3_cfg_a
  port [:ptw, :io_requestor_0_pmp_3_cfg_x] => :_ptw_io_requestor_0_pmp_3_cfg_x
  port [:ptw, :io_requestor_0_pmp_3_cfg_w] => :_ptw_io_requestor_0_pmp_3_cfg_w
  port [:ptw, :io_requestor_0_pmp_3_cfg_r] => :_ptw_io_requestor_0_pmp_3_cfg_r
  port [:ptw, :io_requestor_0_pmp_3_addr] => :_ptw_io_requestor_0_pmp_3_addr
  port [:ptw, :io_requestor_0_pmp_3_mask] => :_ptw_io_requestor_0_pmp_3_mask
  port [:ptw, :io_requestor_0_pmp_4_cfg_l] => :_ptw_io_requestor_0_pmp_4_cfg_l
  port [:ptw, :io_requestor_0_pmp_4_cfg_a] => :_ptw_io_requestor_0_pmp_4_cfg_a
  port [:ptw, :io_requestor_0_pmp_4_cfg_x] => :_ptw_io_requestor_0_pmp_4_cfg_x
  port [:ptw, :io_requestor_0_pmp_4_cfg_w] => :_ptw_io_requestor_0_pmp_4_cfg_w
  port [:ptw, :io_requestor_0_pmp_4_cfg_r] => :_ptw_io_requestor_0_pmp_4_cfg_r
  port [:ptw, :io_requestor_0_pmp_4_addr] => :_ptw_io_requestor_0_pmp_4_addr
  port [:ptw, :io_requestor_0_pmp_4_mask] => :_ptw_io_requestor_0_pmp_4_mask
  port [:ptw, :io_requestor_0_pmp_5_cfg_l] => :_ptw_io_requestor_0_pmp_5_cfg_l
  port [:ptw, :io_requestor_0_pmp_5_cfg_a] => :_ptw_io_requestor_0_pmp_5_cfg_a
  port [:ptw, :io_requestor_0_pmp_5_cfg_x] => :_ptw_io_requestor_0_pmp_5_cfg_x
  port [:ptw, :io_requestor_0_pmp_5_cfg_w] => :_ptw_io_requestor_0_pmp_5_cfg_w
  port [:ptw, :io_requestor_0_pmp_5_cfg_r] => :_ptw_io_requestor_0_pmp_5_cfg_r
  port [:ptw, :io_requestor_0_pmp_5_addr] => :_ptw_io_requestor_0_pmp_5_addr
  port [:ptw, :io_requestor_0_pmp_5_mask] => :_ptw_io_requestor_0_pmp_5_mask
  port [:ptw, :io_requestor_0_pmp_6_cfg_l] => :_ptw_io_requestor_0_pmp_6_cfg_l
  port [:ptw, :io_requestor_0_pmp_6_cfg_a] => :_ptw_io_requestor_0_pmp_6_cfg_a
  port [:ptw, :io_requestor_0_pmp_6_cfg_x] => :_ptw_io_requestor_0_pmp_6_cfg_x
  port [:ptw, :io_requestor_0_pmp_6_cfg_w] => :_ptw_io_requestor_0_pmp_6_cfg_w
  port [:ptw, :io_requestor_0_pmp_6_cfg_r] => :_ptw_io_requestor_0_pmp_6_cfg_r
  port [:ptw, :io_requestor_0_pmp_6_addr] => :_ptw_io_requestor_0_pmp_6_addr
  port [:ptw, :io_requestor_0_pmp_6_mask] => :_ptw_io_requestor_0_pmp_6_mask
  port [:ptw, :io_requestor_0_pmp_7_cfg_l] => :_ptw_io_requestor_0_pmp_7_cfg_l
  port [:ptw, :io_requestor_0_pmp_7_cfg_a] => :_ptw_io_requestor_0_pmp_7_cfg_a
  port [:ptw, :io_requestor_0_pmp_7_cfg_x] => :_ptw_io_requestor_0_pmp_7_cfg_x
  port [:ptw, :io_requestor_0_pmp_7_cfg_w] => :_ptw_io_requestor_0_pmp_7_cfg_w
  port [:ptw, :io_requestor_0_pmp_7_cfg_r] => :_ptw_io_requestor_0_pmp_7_cfg_r
  port [:ptw, :io_requestor_0_pmp_7_addr] => :_ptw_io_requestor_0_pmp_7_addr
  port [:ptw, :io_requestor_0_pmp_7_mask] => :_ptw_io_requestor_0_pmp_7_mask
  port [:ptw, :io_requestor_1_req_ready] => :_ptw_io_requestor_1_req_ready
  port :_frontend_io_ptw_req_valid => [:ptw, :io_requestor_1_req_valid]
  port :_frontend_io_ptw_req_bits_bits_addr => [:ptw, :io_requestor_1_req_bits_bits_addr]
  port :_frontend_io_ptw_req_bits_bits_need_gpa => [:ptw, :io_requestor_1_req_bits_bits_need_gpa]
  port [:ptw, :io_requestor_1_resp_valid] => :_ptw_io_requestor_1_resp_valid
  port [:ptw, :io_requestor_1_resp_bits_ae_ptw] => :_ptw_io_requestor_1_resp_bits_ae_ptw
  port [:ptw, :io_requestor_1_resp_bits_ae_final] => :_ptw_io_requestor_1_resp_bits_ae_final
  port [:ptw, :io_requestor_1_resp_bits_pf] => :_ptw_io_requestor_1_resp_bits_pf
  port [:ptw, :io_requestor_1_resp_bits_gf] => :_ptw_io_requestor_1_resp_bits_gf
  port [:ptw, :io_requestor_1_resp_bits_hr] => :_ptw_io_requestor_1_resp_bits_hr
  port [:ptw, :io_requestor_1_resp_bits_hw] => :_ptw_io_requestor_1_resp_bits_hw
  port [:ptw, :io_requestor_1_resp_bits_hx] => :_ptw_io_requestor_1_resp_bits_hx
  port [:ptw, :io_requestor_1_resp_bits_pte_ppn] => :_ptw_io_requestor_1_resp_bits_pte_ppn
  port [:ptw, :io_requestor_1_resp_bits_pte_d] => :_ptw_io_requestor_1_resp_bits_pte_d
  port [:ptw, :io_requestor_1_resp_bits_pte_a] => :_ptw_io_requestor_1_resp_bits_pte_a
  port [:ptw, :io_requestor_1_resp_bits_pte_g] => :_ptw_io_requestor_1_resp_bits_pte_g
  port [:ptw, :io_requestor_1_resp_bits_pte_u] => :_ptw_io_requestor_1_resp_bits_pte_u
  port [:ptw, :io_requestor_1_resp_bits_pte_x] => :_ptw_io_requestor_1_resp_bits_pte_x
  port [:ptw, :io_requestor_1_resp_bits_pte_w] => :_ptw_io_requestor_1_resp_bits_pte_w
  port [:ptw, :io_requestor_1_resp_bits_pte_r] => :_ptw_io_requestor_1_resp_bits_pte_r
  port [:ptw, :io_requestor_1_resp_bits_pte_v] => :_ptw_io_requestor_1_resp_bits_pte_v
  port [:ptw, :io_requestor_1_resp_bits_level] => :_ptw_io_requestor_1_resp_bits_level
  port [:ptw, :io_requestor_1_resp_bits_homogeneous] => :_ptw_io_requestor_1_resp_bits_homogeneous
  port [:ptw, :io_requestor_1_ptbr_mode] => :_ptw_io_requestor_1_ptbr_mode
  port [:ptw, :io_requestor_1_status_debug] => :_ptw_io_requestor_1_status_debug
  port [:ptw, :io_requestor_1_status_prv] => :_ptw_io_requestor_1_status_prv
  port [:ptw, :io_requestor_1_pmp_0_cfg_l] => :_ptw_io_requestor_1_pmp_0_cfg_l
  port [:ptw, :io_requestor_1_pmp_0_cfg_a] => :_ptw_io_requestor_1_pmp_0_cfg_a
  port [:ptw, :io_requestor_1_pmp_0_cfg_x] => :_ptw_io_requestor_1_pmp_0_cfg_x
  port [:ptw, :io_requestor_1_pmp_0_cfg_w] => :_ptw_io_requestor_1_pmp_0_cfg_w
  port [:ptw, :io_requestor_1_pmp_0_cfg_r] => :_ptw_io_requestor_1_pmp_0_cfg_r
  port [:ptw, :io_requestor_1_pmp_0_addr] => :_ptw_io_requestor_1_pmp_0_addr
  port [:ptw, :io_requestor_1_pmp_0_mask] => :_ptw_io_requestor_1_pmp_0_mask
  port [:ptw, :io_requestor_1_pmp_1_cfg_l] => :_ptw_io_requestor_1_pmp_1_cfg_l
  port [:ptw, :io_requestor_1_pmp_1_cfg_a] => :_ptw_io_requestor_1_pmp_1_cfg_a
  port [:ptw, :io_requestor_1_pmp_1_cfg_x] => :_ptw_io_requestor_1_pmp_1_cfg_x
  port [:ptw, :io_requestor_1_pmp_1_cfg_w] => :_ptw_io_requestor_1_pmp_1_cfg_w
  port [:ptw, :io_requestor_1_pmp_1_cfg_r] => :_ptw_io_requestor_1_pmp_1_cfg_r
  port [:ptw, :io_requestor_1_pmp_1_addr] => :_ptw_io_requestor_1_pmp_1_addr
  port [:ptw, :io_requestor_1_pmp_1_mask] => :_ptw_io_requestor_1_pmp_1_mask
  port [:ptw, :io_requestor_1_pmp_2_cfg_l] => :_ptw_io_requestor_1_pmp_2_cfg_l
  port [:ptw, :io_requestor_1_pmp_2_cfg_a] => :_ptw_io_requestor_1_pmp_2_cfg_a
  port [:ptw, :io_requestor_1_pmp_2_cfg_x] => :_ptw_io_requestor_1_pmp_2_cfg_x
  port [:ptw, :io_requestor_1_pmp_2_cfg_w] => :_ptw_io_requestor_1_pmp_2_cfg_w
  port [:ptw, :io_requestor_1_pmp_2_cfg_r] => :_ptw_io_requestor_1_pmp_2_cfg_r
  port [:ptw, :io_requestor_1_pmp_2_addr] => :_ptw_io_requestor_1_pmp_2_addr
  port [:ptw, :io_requestor_1_pmp_2_mask] => :_ptw_io_requestor_1_pmp_2_mask
  port [:ptw, :io_requestor_1_pmp_3_cfg_l] => :_ptw_io_requestor_1_pmp_3_cfg_l
  port [:ptw, :io_requestor_1_pmp_3_cfg_a] => :_ptw_io_requestor_1_pmp_3_cfg_a
  port [:ptw, :io_requestor_1_pmp_3_cfg_x] => :_ptw_io_requestor_1_pmp_3_cfg_x
  port [:ptw, :io_requestor_1_pmp_3_cfg_w] => :_ptw_io_requestor_1_pmp_3_cfg_w
  port [:ptw, :io_requestor_1_pmp_3_cfg_r] => :_ptw_io_requestor_1_pmp_3_cfg_r
  port [:ptw, :io_requestor_1_pmp_3_addr] => :_ptw_io_requestor_1_pmp_3_addr
  port [:ptw, :io_requestor_1_pmp_3_mask] => :_ptw_io_requestor_1_pmp_3_mask
  port [:ptw, :io_requestor_1_pmp_4_cfg_l] => :_ptw_io_requestor_1_pmp_4_cfg_l
  port [:ptw, :io_requestor_1_pmp_4_cfg_a] => :_ptw_io_requestor_1_pmp_4_cfg_a
  port [:ptw, :io_requestor_1_pmp_4_cfg_x] => :_ptw_io_requestor_1_pmp_4_cfg_x
  port [:ptw, :io_requestor_1_pmp_4_cfg_w] => :_ptw_io_requestor_1_pmp_4_cfg_w
  port [:ptw, :io_requestor_1_pmp_4_cfg_r] => :_ptw_io_requestor_1_pmp_4_cfg_r
  port [:ptw, :io_requestor_1_pmp_4_addr] => :_ptw_io_requestor_1_pmp_4_addr
  port [:ptw, :io_requestor_1_pmp_4_mask] => :_ptw_io_requestor_1_pmp_4_mask
  port [:ptw, :io_requestor_1_pmp_5_cfg_l] => :_ptw_io_requestor_1_pmp_5_cfg_l
  port [:ptw, :io_requestor_1_pmp_5_cfg_a] => :_ptw_io_requestor_1_pmp_5_cfg_a
  port [:ptw, :io_requestor_1_pmp_5_cfg_x] => :_ptw_io_requestor_1_pmp_5_cfg_x
  port [:ptw, :io_requestor_1_pmp_5_cfg_w] => :_ptw_io_requestor_1_pmp_5_cfg_w
  port [:ptw, :io_requestor_1_pmp_5_cfg_r] => :_ptw_io_requestor_1_pmp_5_cfg_r
  port [:ptw, :io_requestor_1_pmp_5_addr] => :_ptw_io_requestor_1_pmp_5_addr
  port [:ptw, :io_requestor_1_pmp_5_mask] => :_ptw_io_requestor_1_pmp_5_mask
  port [:ptw, :io_requestor_1_pmp_6_cfg_l] => :_ptw_io_requestor_1_pmp_6_cfg_l
  port [:ptw, :io_requestor_1_pmp_6_cfg_a] => :_ptw_io_requestor_1_pmp_6_cfg_a
  port [:ptw, :io_requestor_1_pmp_6_cfg_x] => :_ptw_io_requestor_1_pmp_6_cfg_x
  port [:ptw, :io_requestor_1_pmp_6_cfg_w] => :_ptw_io_requestor_1_pmp_6_cfg_w
  port [:ptw, :io_requestor_1_pmp_6_cfg_r] => :_ptw_io_requestor_1_pmp_6_cfg_r
  port [:ptw, :io_requestor_1_pmp_6_addr] => :_ptw_io_requestor_1_pmp_6_addr
  port [:ptw, :io_requestor_1_pmp_6_mask] => :_ptw_io_requestor_1_pmp_6_mask
  port [:ptw, :io_requestor_1_pmp_7_cfg_l] => :_ptw_io_requestor_1_pmp_7_cfg_l
  port [:ptw, :io_requestor_1_pmp_7_cfg_a] => :_ptw_io_requestor_1_pmp_7_cfg_a
  port [:ptw, :io_requestor_1_pmp_7_cfg_x] => :_ptw_io_requestor_1_pmp_7_cfg_x
  port [:ptw, :io_requestor_1_pmp_7_cfg_w] => :_ptw_io_requestor_1_pmp_7_cfg_w
  port [:ptw, :io_requestor_1_pmp_7_cfg_r] => :_ptw_io_requestor_1_pmp_7_cfg_r
  port [:ptw, :io_requestor_1_pmp_7_addr] => :_ptw_io_requestor_1_pmp_7_addr
  port [:ptw, :io_requestor_1_pmp_7_mask] => :_ptw_io_requestor_1_pmp_7_mask
  port :_hellaCacheArb_io_requestor_0_req_ready => [:ptw, :io_mem_req_ready]
  port [:ptw, :io_mem_req_valid] => :_ptw_io_mem_req_valid
  port [:ptw, :io_mem_req_bits_addr] => :_ptw_io_mem_req_bits_addr
  port [:ptw, :io_mem_s1_kill] => :_ptw_io_mem_s1_kill
  port :_hellaCacheArb_io_requestor_0_s2_nack => [:ptw, :io_mem_s2_nack]
  port :_hellaCacheArb_io_requestor_0_resp_valid => [:ptw, :io_mem_resp_valid]
  port :_hellaCacheArb_io_requestor_0_resp_bits_data => [:ptw, :io_mem_resp_bits_data]
  port :_hellaCacheArb_io_requestor_0_s2_xcpt_ae_ld => [:ptw, :io_mem_s2_xcpt_ae_ld]
  port :_core_io_ptw_ptbr_mode => [:ptw, :io_dpath_ptbr_mode]
  port :_core_io_ptw_ptbr_ppn => [:ptw, :io_dpath_ptbr_ppn]
  port :_core_io_ptw_sfence_valid => [:ptw, :io_dpath_sfence_valid]
  port :_core_io_ptw_sfence_bits_rs1 => [:ptw, :io_dpath_sfence_bits_rs1]
  port :_core_io_ptw_sfence_bits_rs2 => [:ptw, :io_dpath_sfence_bits_rs2]
  port :_core_io_ptw_sfence_bits_addr => [:ptw, :io_dpath_sfence_bits_addr]
  port :_core_io_ptw_status_debug => [:ptw, :io_dpath_status_debug]
  port :_core_io_ptw_status_dprv => [:ptw, :io_dpath_status_dprv]
  port :_core_io_ptw_status_prv => [:ptw, :io_dpath_status_prv]
  port :_core_io_ptw_status_mxr => [:ptw, :io_dpath_status_mxr]
  port :_core_io_ptw_status_sum => [:ptw, :io_dpath_status_sum]
  port :_core_io_ptw_pmp_0_cfg_l => [:ptw, :io_dpath_pmp_0_cfg_l]
  port :_core_io_ptw_pmp_0_cfg_a => [:ptw, :io_dpath_pmp_0_cfg_a]
  port :_core_io_ptw_pmp_0_cfg_x => [:ptw, :io_dpath_pmp_0_cfg_x]
  port :_core_io_ptw_pmp_0_cfg_w => [:ptw, :io_dpath_pmp_0_cfg_w]
  port :_core_io_ptw_pmp_0_cfg_r => [:ptw, :io_dpath_pmp_0_cfg_r]
  port :_core_io_ptw_pmp_0_addr => [:ptw, :io_dpath_pmp_0_addr]
  port :_core_io_ptw_pmp_0_mask => [:ptw, :io_dpath_pmp_0_mask]
  port :_core_io_ptw_pmp_1_cfg_l => [:ptw, :io_dpath_pmp_1_cfg_l]
  port :_core_io_ptw_pmp_1_cfg_a => [:ptw, :io_dpath_pmp_1_cfg_a]
  port :_core_io_ptw_pmp_1_cfg_x => [:ptw, :io_dpath_pmp_1_cfg_x]
  port :_core_io_ptw_pmp_1_cfg_w => [:ptw, :io_dpath_pmp_1_cfg_w]
  port :_core_io_ptw_pmp_1_cfg_r => [:ptw, :io_dpath_pmp_1_cfg_r]
  port :_core_io_ptw_pmp_1_addr => [:ptw, :io_dpath_pmp_1_addr]
  port :_core_io_ptw_pmp_1_mask => [:ptw, :io_dpath_pmp_1_mask]
  port :_core_io_ptw_pmp_2_cfg_l => [:ptw, :io_dpath_pmp_2_cfg_l]
  port :_core_io_ptw_pmp_2_cfg_a => [:ptw, :io_dpath_pmp_2_cfg_a]
  port :_core_io_ptw_pmp_2_cfg_x => [:ptw, :io_dpath_pmp_2_cfg_x]
  port :_core_io_ptw_pmp_2_cfg_w => [:ptw, :io_dpath_pmp_2_cfg_w]
  port :_core_io_ptw_pmp_2_cfg_r => [:ptw, :io_dpath_pmp_2_cfg_r]
  port :_core_io_ptw_pmp_2_addr => [:ptw, :io_dpath_pmp_2_addr]
  port :_core_io_ptw_pmp_2_mask => [:ptw, :io_dpath_pmp_2_mask]
  port :_core_io_ptw_pmp_3_cfg_l => [:ptw, :io_dpath_pmp_3_cfg_l]
  port :_core_io_ptw_pmp_3_cfg_a => [:ptw, :io_dpath_pmp_3_cfg_a]
  port :_core_io_ptw_pmp_3_cfg_x => [:ptw, :io_dpath_pmp_3_cfg_x]
  port :_core_io_ptw_pmp_3_cfg_w => [:ptw, :io_dpath_pmp_3_cfg_w]
  port :_core_io_ptw_pmp_3_cfg_r => [:ptw, :io_dpath_pmp_3_cfg_r]
  port :_core_io_ptw_pmp_3_addr => [:ptw, :io_dpath_pmp_3_addr]
  port :_core_io_ptw_pmp_3_mask => [:ptw, :io_dpath_pmp_3_mask]
  port :_core_io_ptw_pmp_4_cfg_l => [:ptw, :io_dpath_pmp_4_cfg_l]
  port :_core_io_ptw_pmp_4_cfg_a => [:ptw, :io_dpath_pmp_4_cfg_a]
  port :_core_io_ptw_pmp_4_cfg_x => [:ptw, :io_dpath_pmp_4_cfg_x]
  port :_core_io_ptw_pmp_4_cfg_w => [:ptw, :io_dpath_pmp_4_cfg_w]
  port :_core_io_ptw_pmp_4_cfg_r => [:ptw, :io_dpath_pmp_4_cfg_r]
  port :_core_io_ptw_pmp_4_addr => [:ptw, :io_dpath_pmp_4_addr]
  port :_core_io_ptw_pmp_4_mask => [:ptw, :io_dpath_pmp_4_mask]
  port :_core_io_ptw_pmp_5_cfg_l => [:ptw, :io_dpath_pmp_5_cfg_l]
  port :_core_io_ptw_pmp_5_cfg_a => [:ptw, :io_dpath_pmp_5_cfg_a]
  port :_core_io_ptw_pmp_5_cfg_x => [:ptw, :io_dpath_pmp_5_cfg_x]
  port :_core_io_ptw_pmp_5_cfg_w => [:ptw, :io_dpath_pmp_5_cfg_w]
  port :_core_io_ptw_pmp_5_cfg_r => [:ptw, :io_dpath_pmp_5_cfg_r]
  port :_core_io_ptw_pmp_5_addr => [:ptw, :io_dpath_pmp_5_addr]
  port :_core_io_ptw_pmp_5_mask => [:ptw, :io_dpath_pmp_5_mask]
  port :_core_io_ptw_pmp_6_cfg_l => [:ptw, :io_dpath_pmp_6_cfg_l]
  port :_core_io_ptw_pmp_6_cfg_a => [:ptw, :io_dpath_pmp_6_cfg_a]
  port :_core_io_ptw_pmp_6_cfg_x => [:ptw, :io_dpath_pmp_6_cfg_x]
  port :_core_io_ptw_pmp_6_cfg_w => [:ptw, :io_dpath_pmp_6_cfg_w]
  port :_core_io_ptw_pmp_6_cfg_r => [:ptw, :io_dpath_pmp_6_cfg_r]
  port :_core_io_ptw_pmp_6_addr => [:ptw, :io_dpath_pmp_6_addr]
  port :_core_io_ptw_pmp_6_mask => [:ptw, :io_dpath_pmp_6_mask]
  port :_core_io_ptw_pmp_7_cfg_l => [:ptw, :io_dpath_pmp_7_cfg_l]
  port :_core_io_ptw_pmp_7_cfg_a => [:ptw, :io_dpath_pmp_7_cfg_a]
  port :_core_io_ptw_pmp_7_cfg_x => [:ptw, :io_dpath_pmp_7_cfg_x]
  port :_core_io_ptw_pmp_7_cfg_w => [:ptw, :io_dpath_pmp_7_cfg_w]
  port :_core_io_ptw_pmp_7_cfg_r => [:ptw, :io_dpath_pmp_7_cfg_r]
  port :_core_io_ptw_pmp_7_addr => [:ptw, :io_dpath_pmp_7_addr]
  port :_core_io_ptw_pmp_7_mask => [:ptw, :io_dpath_pmp_7_mask]
  port [:ptw, :io_dpath_perf_l2miss] => :_ptw_io_dpath_perf_l2miss

  instance :hellaCacheArb, HellaCacheArbiter
  port [:hellaCacheArb, :io_requestor_0_req_ready] => :_hellaCacheArb_io_requestor_0_req_ready
  port :_ptw_io_mem_req_valid => [:hellaCacheArb, :io_requestor_0_req_valid]
  port :_ptw_io_mem_req_bits_addr => [:hellaCacheArb, :io_requestor_0_req_bits_addr]
  port :_ptw_io_mem_s1_kill => [:hellaCacheArb, :io_requestor_0_s1_kill]
  port [:hellaCacheArb, :io_requestor_0_s2_nack] => :_hellaCacheArb_io_requestor_0_s2_nack
  port [:hellaCacheArb, :io_requestor_0_resp_valid] => :_hellaCacheArb_io_requestor_0_resp_valid
  port [:hellaCacheArb, :io_requestor_0_resp_bits_data] => :_hellaCacheArb_io_requestor_0_resp_bits_data
  port [:hellaCacheArb, :io_requestor_0_s2_xcpt_ae_ld] => :_hellaCacheArb_io_requestor_0_s2_xcpt_ae_ld
  port :_lsu_io_hellacache_req_ready => [:hellaCacheArb, :io_mem_req_ready]
  port [:hellaCacheArb, :io_mem_req_valid] => :_hellaCacheArb_io_mem_req_valid
  port [:hellaCacheArb, :io_mem_req_bits_addr] => :_hellaCacheArb_io_mem_req_bits_addr
  port [:hellaCacheArb, :io_mem_s1_kill] => :_hellaCacheArb_io_mem_s1_kill
  port :_lsu_io_hellacache_s2_nack => [:hellaCacheArb, :io_mem_s2_nack]
  port :_lsu_io_hellacache_resp_valid => [:hellaCacheArb, :io_mem_resp_valid]
  port :_lsu_io_hellacache_resp_bits_data => [:hellaCacheArb, :io_mem_resp_bits_data]
  port :_lsu_io_hellacache_s2_xcpt_ae_ld => [:hellaCacheArb, :io_mem_s2_xcpt_ae_ld]
end
