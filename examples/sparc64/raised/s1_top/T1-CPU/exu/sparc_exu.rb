# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# T1-CPU/exu/sparc_exu.v:27 (fixed configuration)
class SparcExu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu"
  end

  output :exu_tlu_wsr_data_m, width: 64
  output :exu_tlu_va_oor_m
  output :exu_tlu_va_oor_jl_ret_m
  output :exu_tlu_ue_trap_m
  output :exu_tlu_ttype_vld_m
  output :exu_tlu_ttype_m, width: 9
  output :exu_tlu_spill_wtype, width: 3
  output :exu_tlu_spill_tid, width: 2
  output :exu_tlu_spill_other
  output :exu_tlu_spill
  output :exu_tlu_misalign_addr_jmpl_rtn_m
  output :exu_tlu_cwp_retry
  output :exu_tlu_cwp_cmplt_tid, width: 2
  output :exu_tlu_cwp_cmplt
  output :exu_tlu_cwp3_w, width: 3
  output :exu_tlu_cwp2_w, width: 3
  output :exu_tlu_cwp1_w, width: 3
  output :exu_tlu_cwp0_w, width: 3
  output :exu_tlu_ccr3_w, width: 8
  output :exu_tlu_ccr2_w, width: 8
  output :exu_tlu_ccr1_w, width: 8
  output :exu_tlu_ccr0_w, width: 8
  output :exu_spu_rs3_data_e, width: 64
  output :exu_mul_rs2_data, width: 64
  output :exu_mul_rs1_data, width: 64
  output :exu_mul_input_vld
  output :exu_mmu_early_va_e, width: 8
  output :exu_lsu_rs3_data_e, width: 64
  output :exu_lsu_rs2_data_e, width: 64
  output :exu_lsu_priority_trap_m
  output :exu_lsu_ldst_va_e, width: 48
  output :exu_lsu_early_va_e, width: 8
  output :exu_ifu_va_oor_m
  output :exu_ifu_spill_e
  output :exu_ifu_regz_e
  output :exu_ifu_regn_e
  output :exu_ifu_oddwin_s, width: 4
  output :exu_ifu_longop_done_g, width: 4
  output :exu_ifu_inj_ack
  output :exu_ifu_err_reg_m, width: 8
  output :exu_ifu_ecc_ue_m
  output :exu_ifu_ecc_ce_m
  output :exu_ifu_cc_d, width: 8
  output :exu_ifu_brpc_e, width: 48
  output :exu_ffu_wsr_inst_e
  output :short_so0
  output :short_so1
  output :so0
  output :exu_ifu_err_synd_m, width: 8
  input :tlu_exu_rsr_data_m, width: 64
  input :tlu_exu_priv_trap_m
  input :tlu_exu_pic_twobelow_m
  input :tlu_exu_pic_onebelow_m
  input :tlu_exu_cwpccr_update_m
  input :tlu_exu_cwp_retry_m
  input :tlu_exu_cwp_m, width: 3
  input :tlu_exu_ccr_m, width: 8
  input :tlu_exu_agp_tid, width: 2
  input :tlu_exu_agp_swap
  input :tlu_exu_agp, width: 2
  input :sehold
  input :se
  input :rclk
  input :mul_exu_data_g, width: 64
  input :mul_exu_ack
  input :lsu_exu_thr_m, width: 2
  input :lsu_exu_st_dtlb_perr_g
  input :lsu_exu_rd_m, width: 5
  input :lsu_exu_ldxa_m
  input :lsu_exu_ldxa_data_g, width: 64
  input :lsu_exu_ldst_miss_g2
  input :lsu_exu_flush_pipe_w
  input :lsu_exu_dfill_vld_g
  input :lsu_exu_dfill_data_g, width: 64
  input :ifu_tlu_wsr_inst_d
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_tlu_flush_m
  input :ifu_exu_wen_d
  input :ifu_exu_useimm_d
  input :ifu_exu_usecin_d
  input :ifu_exu_use_rsr_e_l
  input :ifu_exu_tv_d
  input :ifu_exu_ttype_vld_m
  input :ifu_exu_tid_s2, width: 2
  input :ifu_exu_tcc_e
  input :ifu_exu_tagop_d
  input :ifu_exu_shiftop_d, width: 3
  input :ifu_exu_sethi_inst_d
  input :ifu_exu_setcc_d
  input :ifu_exu_saved_e
  input :ifu_exu_save_d
  input :ifu_exu_rs3o_vld_d
  input :ifu_exu_rs3e_vld_d
  input :ifu_exu_rs3_s, width: 5
  input :ifu_exu_rs2_vld_d
  input :ifu_exu_rs2_s, width: 5
  input :ifu_exu_rs1_vld_d
  input :ifu_exu_rs1_s, width: 5
  input :ifu_exu_return_d
  input :ifu_exu_restored_e
  input :ifu_exu_restore_d
  input :ifu_exu_ren3_s
  input :ifu_exu_ren2_s
  input :ifu_exu_ren1_s
  input :ifu_exu_rd_ifusr_e
  input :ifu_exu_rd_ffusr_e
  input :ifu_exu_rd_exusr_e
  input :ifu_exu_rd_d, width: 5
  input :ifu_exu_range_check_other_d
  input :ifu_exu_range_check_jlret_d
  input :ifu_exu_pcver_e, width: 64
  input :ifu_exu_pc_d, width: 48
  input :ifu_exu_nceen_e
  input :ifu_exu_muls_d
  input :ifu_exu_muldivop_d, width: 5
  input :ifu_exu_kill_e
  input :ifu_exu_invert_d
  input :ifu_exu_inst_vld_w
  input :ifu_exu_inst_vld_e
  input :ifu_exu_inj_irferr
  input :ifu_exu_imm_data_d, width: 32
  input :ifu_exu_ialign_d
  input :ifu_exu_flushw_e
  input :ifu_exu_enshift_d
  input :ifu_exu_ecc_mask, width: 8
  input :ifu_exu_dontmv_regz1_e
  input :ifu_exu_dontmv_regz0_e
  input :ifu_exu_disable_ce_e
  input :ifu_exu_dbrinst_d
  input :ifu_exu_casa_d
  input :ifu_exu_aluop_d, width: 3
  input :ifu_exu_addr_mask_d
  input :grst_l
  input :ffu_exu_rsr_data_m, width: 64
  input :arst_l
  input :mux_drive_disable
  input :mem_write_disable
  input :short_si0
  input :short_si1
  input :si0

  wire :alu_byp_rd_data_e, width: 64
  wire :alu_ecl_add_n32_e
  wire :alu_ecl_add_n64_e
  wire :alu_ecl_adder_out_63_e
  wire :alu_ecl_adderin2_31_e
  wire :alu_ecl_adderin2_63_e
  wire :alu_ecl_cout32_e
  wire :alu_ecl_cout64_e_l
  wire :alu_ecl_log_n32_e
  wire :alu_ecl_log_n64_e
  wire :alu_ecl_mem_addr_invalid_e_l
  wire :alu_ecl_zhigh_e
  wire :alu_ecl_zlow_e
  wire :byp_alu_rcc_data_e, width: 64
  wire :byp_alu_rs1_data_e, width: 64
  wire :byp_alu_rs2_data_e_l, width: 64
  wire :byp_ecc_rcc_data_e, width: 64
  wire :byp_ecc_rs1_synd_d, width: 8
  wire :byp_ecc_rs2_synd_d, width: 8
  wire :byp_ecc_rs3_data_e, width: 64
  wire :byp_ecc_rs3_synd_d, width: 8
  wire :byp_ecl_rs1_2_0_e, width: 3
  wire :byp_ecl_rs1_31_e
  wire :byp_ecl_rs1_63_e
  wire :byp_ecl_rs2_31_e
  wire :byp_ecl_rs2_3_0_e, width: 4
  wire :byp_irf_rd_data_w, width: 72
  wire :byp_irf_rd_data_w2, width: 72
  wire :div_byp_muldivout_g, width: 64
  wire :div_byp_yreg_e, width: 32
  wire :div_ecl_adder_out_31
  wire :div_ecl_cout32
  wire :div_ecl_cout64
  wire :div_ecl_d_62
  wire :div_ecl_d_msb
  wire :div_ecl_detect_zero_high
  wire :div_ecl_detect_zero_low
  wire :div_ecl_dividend_msb
  wire :div_ecl_gencc_in_31
  wire :div_ecl_gencc_in_msb_l
  wire :div_ecl_low32_nonzero
  wire :div_ecl_upper32_equal
  wire :div_ecl_x_msb
  wire :div_ecl_xin_msb_l
  wire :div_ecl_yreg_0_l, width: 4
  wire :ecc_byp_ecc_result_m, width: 64
  wire :ecc_ecl_rs1_ce
  wire :ecc_ecl_rs1_ue
  wire :ecc_ecl_rs2_ce
  wire :ecc_ecl_rs2_ue
  wire :ecc_ecl_rs3_ce
  wire :ecc_ecl_rs3_ue
  wire :ecl_alu_cin_e
  wire :ecl_alu_log_sel_and_e
  wire :ecl_alu_log_sel_move_e
  wire :ecl_alu_log_sel_or_e
  wire :ecl_alu_log_sel_xor_e
  wire :ecl_alu_out_sel_logic_e_l
  wire :ecl_alu_out_sel_rs3_e_l
  wire :ecl_alu_out_sel_shift_e_l
  wire :ecl_alu_out_sel_sum_e_l
  wire :ecl_alu_sethi_inst_e
  wire :ecl_byp_3lsb_m, width: 3
  wire :ecl_byp_ecc_mask_m_l, width: 8
  wire :ecl_byp_eclpr_e, width: 8
  wire :ecl_byp_ldxa_g
  wire :ecl_byp_rcc_mux1_sel_m
  wire :ecl_byp_rcc_mux1_sel_other
  wire :ecl_byp_rcc_mux1_sel_w
  wire :ecl_byp_rcc_mux1_sel_w2
  wire :ecl_byp_rcc_mux2_sel_e
  wire :ecl_byp_rcc_mux2_sel_ld
  wire :ecl_byp_rcc_mux2_sel_rf
  wire :ecl_byp_rcc_mux2_sel_usemux1
  wire :ecl_byp_restore_m
  wire :ecl_byp_rs1_longmux_sel_g2
  wire :ecl_byp_rs1_longmux_sel_ldxa
  wire :ecl_byp_rs1_longmux_sel_w2
  wire :ecl_byp_rs1_mux1_sel_m
  wire :ecl_byp_rs1_mux1_sel_other
  wire :ecl_byp_rs1_mux1_sel_w
  wire :ecl_byp_rs1_mux1_sel_w2
  wire :ecl_byp_rs1_mux2_sel_e
  wire :ecl_byp_rs1_mux2_sel_ld
  wire :ecl_byp_rs1_mux2_sel_rf
  wire :ecl_byp_rs1_mux2_sel_usemux1
  wire :ecl_byp_rs2_longmux_sel_g2
  wire :ecl_byp_rs2_longmux_sel_ldxa
  wire :ecl_byp_rs2_longmux_sel_w2
  wire :ecl_byp_rs2_mux1_sel_m
  wire :ecl_byp_rs2_mux1_sel_other
  wire :ecl_byp_rs2_mux1_sel_w
  wire :ecl_byp_rs2_mux1_sel_w2
  wire :ecl_byp_rs2_mux2_sel_e
  wire :ecl_byp_rs2_mux2_sel_ld
  wire :ecl_byp_rs2_mux2_sel_rf
  wire :ecl_byp_rs2_mux2_sel_usemux1
  wire :ecl_byp_rs3_longmux_sel_g2
  wire :ecl_byp_rs3_longmux_sel_ldxa
  wire :ecl_byp_rs3_longmux_sel_w2
  wire :ecl_byp_rs3_mux1_sel_m
  wire :ecl_byp_rs3_mux1_sel_other
  wire :ecl_byp_rs3_mux1_sel_w
  wire :ecl_byp_rs3_mux1_sel_w2
  wire :ecl_byp_rs3_mux2_sel_e
  wire :ecl_byp_rs3_mux2_sel_ld
  wire :ecl_byp_rs3_mux2_sel_rf
  wire :ecl_byp_rs3_mux2_sel_usemux1
  wire :ecl_byp_rs3h_longmux_sel_g2
  wire :ecl_byp_rs3h_longmux_sel_ldxa
  wire :ecl_byp_rs3h_longmux_sel_w2
  wire :ecl_byp_rs3h_mux1_sel_m
  wire :ecl_byp_rs3h_mux1_sel_other
  wire :ecl_byp_rs3h_mux1_sel_w
  wire :ecl_byp_rs3h_mux1_sel_w2
  wire :ecl_byp_rs3h_mux2_sel_e
  wire :ecl_byp_rs3h_mux2_sel_ld
  wire :ecl_byp_rs3h_mux2_sel_rf
  wire :ecl_byp_rs3h_mux2_sel_usemux1
  wire :ecl_byp_sel_alu_e
  wire :ecl_byp_sel_ecc_m
  wire :ecl_byp_sel_eclpr_e
  wire :ecl_byp_sel_ffusr_m
  wire :ecl_byp_sel_ifex_m
  wire :ecl_byp_sel_ifusr_e
  wire :ecl_byp_sel_load_g
  wire :ecl_byp_sel_load_m
  wire :ecl_byp_sel_muldiv_g
  wire :ecl_byp_sel_pipe_m
  wire :ecl_byp_sel_restore_g
  wire :ecl_byp_sel_restore_m
  wire :ecl_byp_sel_tlusr_m
  wire :ecl_byp_sel_yreg_e
  wire :ecl_byp_std_e_l
  wire :ecl_div_almostlast_cycle
  wire :ecl_div_cin
  wire :ecl_div_div64
  wire :ecl_div_dividend_sign
  wire :ecl_div_keep_d
  wire :ecl_div_keepx
  wire :ecl_div_last_cycle
  wire :ecl_div_ld_inputs
  wire :ecl_div_mul_get_32bit_data
  wire :ecl_div_mul_get_new_data
  wire :ecl_div_mul_keep_data
  wire :ecl_div_mul_sext_rs1_e
  wire :ecl_div_mul_sext_rs2_e
  wire :ecl_div_mul_wen
  wire :ecl_div_muls
  wire :ecl_div_muls_rs1_31_e_l
  wire :ecl_div_newq
  wire :ecl_div_sel_64b
  wire :ecl_div_sel_adder
  wire :ecl_div_sel_div
  wire :ecl_div_sel_neg32
  wire :ecl_div_sel_pos32
  wire :ecl_div_sel_u32
  wire :ecl_div_subtract_l
  wire :ecl_div_thr_e, width: 4
  wire :ecl_div_upper32_zero
  wire :ecl_div_upper33_one
  wire :ecl_div_upper33_zero
  wire :ecl_div_xinmask
  wire :ecl_div_yreg_data_31_g
  wire :ecl_div_yreg_shift_g, width: 4
  wire :ecl_div_yreg_wen_g, width: 4
  wire :ecl_div_yreg_wen_l, width: 4
  wire :ecl_div_yreg_wen_w, width: 4
  wire :ecl_div_zero_rs2_e
  wire :ecl_ecc_log_rs1_m
  wire :ecl_ecc_log_rs2_m
  wire :ecl_ecc_log_rs3_m
  wire :ecl_ecc_rs1_use_rf_e
  wire :ecl_ecc_rs2_use_rf_e
  wire :ecl_ecc_rs3_use_rf_e
  wire :ecl_ecc_sel_rs1_m_l
  wire :ecl_ecc_sel_rs2_m_l
  wire :ecl_ecc_sel_rs3_m_l
  wire :ecl_irf_rd_g, width: 5
  wire :ecl_irf_rd_m, width: 5
  wire :ecl_irf_tid_g, width: 2
  wire :ecl_irf_tid_m, width: 2
  wire :ecl_irf_wen_w
  wire :ecl_irf_wen_w2
  wire :ecl_rml_canrestore_wen_w
  wire :ecl_rml_cansave_wen_w
  wire :ecl_rml_cleanwin_wen_w
  wire :ecl_rml_cwp_wen_e
  wire :ecl_rml_early_flush_w
  wire :ecl_rml_inst_vld_w
  wire :ecl_rml_kill_e
  wire :ecl_rml_kill_w
  wire :ecl_rml_otherwin_wen_w
  wire :ecl_rml_thr_m, width: 4
  wire :ecl_rml_thr_w, width: 4
  wire :ecl_rml_wstate_wen_w
  wire :ecl_rml_xor_data_e, width: 3
  wire :ecl_shft_enshift_e_l
  wire :ecl_shft_extend32bit_e_l
  wire :ecl_shft_extendbit_e
  wire :ecl_shft_lshift_e_l
  wire :ecl_shft_op32_e
  wire :ecl_shft_shift1_e, width: 4
  wire :ecl_shft_shift4_e, width: 4
  wire :irf_byp_rs1_data_d_l, width: 72
  wire :irf_byp_rs2_data_d_l, width: 72
  wire :irf_byp_rs3_data_d_l, width: 72
  wire :irf_byp_rs3h_data_d_l, width: 32
  wire :rml_ecl_canrestore_d, width: 3
  wire :rml_ecl_cansave_d, width: 3
  wire :rml_ecl_clean_window_e
  wire :rml_ecl_cleanwin_d, width: 3
  wire :rml_ecl_cwp_d, width: 3
  wire :rml_ecl_fill_e
  wire :rml_ecl_gl_e, width: 2
  wire :rml_ecl_kill_m
  wire :rml_ecl_other_e
  wire :rml_ecl_otherwin_d, width: 3
  wire :rml_ecl_rmlop_done_e
  wire :rml_ecl_swap_done, width: 4
  wire :rml_ecl_wstate_d, width: 6
  wire :rml_ecl_wtype_e, width: 3
  wire :rml_irf_cwpswap_tid_e, width: 2
  wire :rml_irf_global_tid, width: 2
  wire :rml_irf_kill_restore_w
  wire :rml_irf_new_agp, width: 2
  wire :rml_irf_new_lo_cwp_e, width: 3
  wire :rml_irf_old_agp, width: 2
  wire :rml_irf_old_lo_cwp_e, width: 3
  wire :rml_irf_swap_even_e
  wire :rml_irf_swap_global
  wire :rml_irf_swap_local_e
  wire :rml_irf_swap_odd_e
  wire :shft_alu_shift_out_e, width: 64
  wire :short_scan0_1
  wire :scan0_1
  wire :scan0_2
  wire :scan0_3
  wire :ecl_alu_casa_e
  wire :byp_alu_rs2_data_e, width: 64
  wire :rml_irf_old_e_cwp_e, width: 2
  wire :rml_irf_new_e_cwp_e, width: 2
  wire :current_cwp
  wire :irf_irf_byp_rs1_data_d_l, width: 72
  wire :irf_irf_byp_rs2_data_d_l, width: 72
  wire :irf_irf_byp_rs3_data_d_l, width: 72
  wire :irf_irf_byp_rs3h_data_d_l, width: 32
  wire :bypass_byp_alu_rs1_data_e, width: 64
  wire :bypass_byp_alu_rs2_data_e_l, width: 64
  wire :bypass_byp_alu_rs2_data_e, width: 64
  wire :bypass_exu_lsu_rs3_data_e, width: 64
  wire :bypass_exu_spu_rs3_data_e, width: 64
  wire :bypass_exu_lsu_rs2_data_e, width: 64
  wire :bypass_byp_alu_rcc_data_e, width: 64
  wire :bypass_byp_irf_rd_data_w, width: 72
  wire :bypass_exu_tlu_wsr_data_m, width: 64
  wire :bypass_byp_irf_rd_data_w2, width: 72
  wire :bypass_byp_ecc_rs3_data_e, width: 64
  wire :bypass_byp_ecc_rcc_data_e, width: 64
  wire :bypass_byp_ecl_rs1_2_0_e, width: 3
  wire :bypass_byp_ecl_rs2_3_0_e, width: 4
  wire :bypass_byp_ecc_rs1_synd_d, width: 8
  wire :bypass_byp_ecc_rs2_synd_d, width: 8
  wire :bypass_byp_ecc_rs3_synd_d, width: 8
  wire :ecc_ecc_byp_ecc_result_m, width: 64
  wire :ecc_exu_ifu_err_synd_m, width: 7
  wire :ecl_exu_tlu_ccr3_w, width: 8
  wire :ecl_exu_tlu_ccr2_w, width: 8
  wire :ecl_exu_tlu_ccr1_w, width: 8
  wire :ecl_exu_tlu_ccr0_w, width: 8
  wire :ecl_exu_ifu_longop_done_g, width: 4
  wire :ecl_exu_ifu_err_synd_7_m
  wire :ecl_exu_ifu_err_reg_m, width: 8
  wire :ecl_ecl_div_yreg_wen_w, width: 4
  wire :ecl_ecl_div_yreg_wen_l, width: 4
  wire :ecl_ecl_div_yreg_wen_g, width: 4
  wire :ecl_ecl_div_yreg_shift_g, width: 4
  wire :ecl_ecl_byp_eclpr_e, width: 8
  wire :ecl_ecl_byp_ecc_mask_m_l, width: 8
  wire :ecl_ecl_shft_shift4_e, width: 4
  wire :ecl_ecl_shft_shift1_e, width: 4
  wire :ecl_ecl_byp_3lsb_m, width: 3
  wire :ecl_ecl_irf_rd_m, width: 5
  wire :ecl_ecl_irf_tid_m, width: 2
  wire :ecl_ecl_irf_rd_g, width: 5
  wire :ecl_ecl_irf_tid_g, width: 2
  wire :ecl_ecl_div_thr_e, width: 4
  wire :ecl_ecl_rml_thr_m, width: 4
  wire :ecl_ecl_rml_thr_w, width: 4
  wire :ecl_ecl_rml_xor_data_e, width: 3
  wire :ecl_exu_ifu_cc_d, width: 8
  wire :ecl_exu_tlu_ttype_m, width: 9
  wire :ecl_byp_ecl_wrccr_data_w, width: 8
  wire :ecl_byp_ecl_rd_data_3lsb_m, width: 3
  wire :ecl_alu_ecl_adder_out_31_e
  wire :ecl_alu_ecl_adder_out_7_0_e, width: 8
  wire :alu_alu_byp_rd_data_e, width: 64
  wire :alu_exu_ifu_brpc_e, width: 48
  wire :alu_exu_lsu_ldst_va_e, width: 48
  wire :alu_exu_lsu_early_va_e, width: 8
  wire :alu_exu_mmu_early_va_e, width: 8
  wire :shft_shft_alu_shift_out_e, width: 64
  wire :shft_byp_alu_rs2_data_e, width: 2
  wire :div_div_byp_muldivout_g, width: 64
  wire :div_div_byp_yreg_e, width: 32
  wire :div_div_ecl_yreg_0_l, width: 4
  wire :div_exu_mul_rs1_data, width: 64
  wire :div_exu_mul_rs2_data, width: 64
  wire :div_byp_div_yreg_data_w, width: 32
  wire :rml_exu_tlu_spill_wtype, width: 3
  wire :rml_exu_tlu_cwp3_w, width: 3
  wire :rml_exu_tlu_cwp2_w, width: 3
  wire :rml_exu_tlu_cwp1_w, width: 3
  wire :rml_exu_tlu_cwp0_w, width: 3
  wire :rml_exu_tlu_cwp_cmplt_tid, width: 2
  wire :rml_rml_ecl_cwp_d, width: 3
  wire :rml_rml_ecl_cansave_d, width: 3
  wire :rml_rml_ecl_canrestore_d, width: 3
  wire :rml_rml_ecl_otherwin_d, width: 3
  wire :rml_rml_ecl_wstate_d, width: 6
  wire :rml_rml_ecl_cleanwin_d, width: 3
  wire :rml_rml_ecl_wtype_e, width: 3
  wire :rml_rml_ecl_gl_e, width: 2
  wire :rml_rml_irf_old_lo_cwp_e, width: 3
  wire :rml_rml_irf_new_lo_cwp_e, width: 3
  wire :rml_rml_irf_old_e_cwp_e, width: 2
  wire :rml_rml_irf_new_e_cwp_e, width: 2
  wire :rml_rml_irf_cwpswap_tid_e, width: 2
  wire :rml_rml_ecl_swap_done, width: 4
  wire :rml_exu_ifu_oddwin_s, width: 4
  wire :rml_exu_tlu_spill_tid, width: 2
  wire :rml_rml_irf_old_agp, width: 2
  wire :rml_rml_irf_new_agp, width: 2
  wire :rml_rml_irf_global_tid, width: 2
  wire :rml_exu_tlu_wsr_data_w, width: 6
  wire :rml_current_cwp, width: 12

  instance :irf, BwRIrf
  port [:irf, :so] => :short_scan0_1
  port [:irf, :irf_byp_rs1_data_d_l] => :irf_irf_byp_rs1_data_d_l
  port [:irf, :irf_byp_rs2_data_d_l] => :irf_irf_byp_rs2_data_d_l
  port [:irf, :irf_byp_rs3_data_d_l] => :irf_irf_byp_rs3_data_d_l
  port [:irf, :irf_byp_rs3h_data_d_l] => :irf_irf_byp_rs3h_data_d_l
  port :rclk => [:irf, :rclk]
  port :arst_l => [:irf, :reset_l]
  port :short_si0 => [:irf, :si]
  port :se => [:irf, :se]
  port :sehold => [:irf, :sehold]
  port :mem_write_disable => [:irf, :rst_tri_en]
  port :ifu_exu_tid_s2 => [:irf, :ifu_exu_tid_s2]
  port :ifu_exu_rs1_s => [:irf, :ifu_exu_rs1_s]
  port :ifu_exu_rs2_s => [:irf, :ifu_exu_rs2_s]
  port :ifu_exu_rs3_s => [:irf, :ifu_exu_rs3_s]
  port :ifu_exu_ren1_s => [:irf, :ifu_exu_ren1_s]
  port :ifu_exu_ren2_s => [:irf, :ifu_exu_ren2_s]
  port :ifu_exu_ren3_s => [:irf, :ifu_exu_ren3_s]
  port :ecl_irf_wen_w => [:irf, :ecl_irf_wen_w]
  port :ecl_irf_wen_w2 => [:irf, :ecl_irf_wen_w2]
  port :ecl_irf_rd_m => [:irf, :ecl_irf_rd_m]
  port :ecl_irf_rd_g => [:irf, :ecl_irf_rd_g]
  port :byp_irf_rd_data_w => [:irf, :byp_irf_rd_data_w]
  port :byp_irf_rd_data_w2 => [:irf, :byp_irf_rd_data_w2]
  port :ecl_irf_tid_m => [:irf, :ecl_irf_tid_m]
  port :ecl_irf_tid_g => [:irf, :ecl_irf_tid_g]
  port :rml_irf_old_lo_cwp_e => [:irf, :rml_irf_old_lo_cwp_e]
  port :rml_irf_new_lo_cwp_e => [:irf, :rml_irf_new_lo_cwp_e]
  port :rml_irf_old_e_cwp_e => [:irf, :rml_irf_old_e_cwp_e]
  port :rml_irf_new_e_cwp_e => [:irf, :rml_irf_new_e_cwp_e]
  port :rml_irf_swap_even_e => [:irf, :rml_irf_swap_even_e]
  port :rml_irf_swap_odd_e => [:irf, :rml_irf_swap_odd_e]
  port :rml_irf_swap_local_e => [:irf, :rml_irf_swap_local_e]
  port :rml_irf_kill_restore_w => [:irf, :rml_irf_kill_restore_w]
  port :rml_irf_cwpswap_tid_e => [:irf, :rml_irf_cwpswap_tid_e]
  port :rml_irf_old_agp => [:irf, :rml_irf_old_agp]
  port :rml_irf_new_agp => [:irf, :rml_irf_new_agp]
  port :rml_irf_swap_global => [:irf, :rml_irf_swap_global]
  port :rml_irf_global_tid => [:irf, :rml_irf_global_tid]

  instance :bypass, SparcExuByp
  port [:bypass, :so] => :short_so1
  port [:bypass, :byp_alu_rs1_data_e] => :bypass_byp_alu_rs1_data_e
  port [:bypass, :byp_alu_rs2_data_e_l] => :bypass_byp_alu_rs2_data_e_l
  port [:bypass, :byp_alu_rs2_data_e] => :bypass_byp_alu_rs2_data_e
  port [:bypass, :exu_lsu_rs3_data_e] => :bypass_exu_lsu_rs3_data_e
  port [:bypass, :exu_spu_rs3_data_e] => :bypass_exu_spu_rs3_data_e
  port [:bypass, :exu_lsu_rs2_data_e] => :bypass_exu_lsu_rs2_data_e
  port [:bypass, :byp_alu_rcc_data_e] => :bypass_byp_alu_rcc_data_e
  port [:bypass, :byp_irf_rd_data_w] => :bypass_byp_irf_rd_data_w
  port [:bypass, :exu_tlu_wsr_data_m] => :bypass_exu_tlu_wsr_data_m
  port [:bypass, :byp_irf_rd_data_w2] => :bypass_byp_irf_rd_data_w2
  port [:bypass, :byp_ecc_rs3_data_e] => :bypass_byp_ecc_rs3_data_e
  port [:bypass, :byp_ecc_rcc_data_e] => :bypass_byp_ecc_rcc_data_e
  port [:bypass, :byp_ecl_rs2_31_e] => :byp_ecl_rs2_31_e
  port [:bypass, :byp_ecl_rs1_31_e] => :byp_ecl_rs1_31_e
  port [:bypass, :byp_ecl_rs1_63_e] => :byp_ecl_rs1_63_e
  port [:bypass, :byp_ecl_rs1_2_0_e] => :bypass_byp_ecl_rs1_2_0_e
  port [:bypass, :byp_ecl_rs2_3_0_e] => :bypass_byp_ecl_rs2_3_0_e
  port [:bypass, :byp_ecc_rs1_synd_d] => :bypass_byp_ecc_rs1_synd_d
  port [:bypass, :byp_ecc_rs2_synd_d] => :bypass_byp_ecc_rs2_synd_d
  port [:bypass, :byp_ecc_rs3_synd_d] => :bypass_byp_ecc_rs3_synd_d
  port :rclk => [:bypass, :rclk]
  port :se => [:bypass, :se]
  port :short_si1 => [:bypass, :si]
  port :sehold => [:bypass, :sehold]
  port :ecl_byp_rs1_mux2_sel_e => [:bypass, :ecl_byp_rs1_mux2_sel_e]
  port :ecl_byp_rs1_mux2_sel_rf => [:bypass, :ecl_byp_rs1_mux2_sel_rf]
  port :ecl_byp_rs1_mux2_sel_ld => [:bypass, :ecl_byp_rs1_mux2_sel_ld]
  port :ecl_byp_rs1_mux2_sel_usemux1 => [:bypass, :ecl_byp_rs1_mux2_sel_usemux1]
  port :ecl_byp_rs1_mux1_sel_m => [:bypass, :ecl_byp_rs1_mux1_sel_m]
  port :ecl_byp_rs1_mux1_sel_w => [:bypass, :ecl_byp_rs1_mux1_sel_w]
  port :ecl_byp_rs1_mux1_sel_w2 => [:bypass, :ecl_byp_rs1_mux1_sel_w2]
  port :ecl_byp_rs1_mux1_sel_other => [:bypass, :ecl_byp_rs1_mux1_sel_other]
  port :ecl_byp_rcc_mux2_sel_e => [:bypass, :ecl_byp_rcc_mux2_sel_e]
  port :ecl_byp_rcc_mux2_sel_rf => [:bypass, :ecl_byp_rcc_mux2_sel_rf]
  port :ecl_byp_rcc_mux2_sel_ld => [:bypass, :ecl_byp_rcc_mux2_sel_ld]
  port :ecl_byp_rcc_mux2_sel_usemux1 => [:bypass, :ecl_byp_rcc_mux2_sel_usemux1]
  port :ecl_byp_rcc_mux1_sel_m => [:bypass, :ecl_byp_rcc_mux1_sel_m]
  port :ecl_byp_rcc_mux1_sel_w => [:bypass, :ecl_byp_rcc_mux1_sel_w]
  port :ecl_byp_rcc_mux1_sel_w2 => [:bypass, :ecl_byp_rcc_mux1_sel_w2]
  port :ecl_byp_rcc_mux1_sel_other => [:bypass, :ecl_byp_rcc_mux1_sel_other]
  port :ecl_byp_rs2_mux2_sel_e => [:bypass, :ecl_byp_rs2_mux2_sel_e]
  port :ecl_byp_rs2_mux2_sel_rf => [:bypass, :ecl_byp_rs2_mux2_sel_rf]
  port :ecl_byp_rs2_mux2_sel_ld => [:bypass, :ecl_byp_rs2_mux2_sel_ld]
  port :ecl_byp_rs2_mux2_sel_usemux1 => [:bypass, :ecl_byp_rs2_mux2_sel_usemux1]
  port :ecl_byp_rs2_mux1_sel_m => [:bypass, :ecl_byp_rs2_mux1_sel_m]
  port :ecl_byp_rs2_mux1_sel_w => [:bypass, :ecl_byp_rs2_mux1_sel_w]
  port :ecl_byp_rs2_mux1_sel_w2 => [:bypass, :ecl_byp_rs2_mux1_sel_w2]
  port :ecl_byp_rs2_mux1_sel_other => [:bypass, :ecl_byp_rs2_mux1_sel_other]
  port :ecl_byp_rs3_mux2_sel_e => [:bypass, :ecl_byp_rs3_mux2_sel_e]
  port :ecl_byp_rs3_mux2_sel_rf => [:bypass, :ecl_byp_rs3_mux2_sel_rf]
  port :ecl_byp_rs3_mux2_sel_ld => [:bypass, :ecl_byp_rs3_mux2_sel_ld]
  port :ecl_byp_rs3_mux2_sel_usemux1 => [:bypass, :ecl_byp_rs3_mux2_sel_usemux1]
  port :ecl_byp_rs3_mux1_sel_m => [:bypass, :ecl_byp_rs3_mux1_sel_m]
  port :ecl_byp_rs3_mux1_sel_w => [:bypass, :ecl_byp_rs3_mux1_sel_w]
  port :ecl_byp_rs3_mux1_sel_w2 => [:bypass, :ecl_byp_rs3_mux1_sel_w2]
  port :ecl_byp_rs3_mux1_sel_other => [:bypass, :ecl_byp_rs3_mux1_sel_other]
  port :ecl_byp_rs3h_mux2_sel_e => [:bypass, :ecl_byp_rs3h_mux2_sel_e]
  port :ecl_byp_rs3h_mux2_sel_rf => [:bypass, :ecl_byp_rs3h_mux2_sel_rf]
  port :ecl_byp_rs3h_mux2_sel_ld => [:bypass, :ecl_byp_rs3h_mux2_sel_ld]
  port :ecl_byp_rs3h_mux2_sel_usemux1 => [:bypass, :ecl_byp_rs3h_mux2_sel_usemux1]
  port :ecl_byp_rs3h_mux1_sel_m => [:bypass, :ecl_byp_rs3h_mux1_sel_m]
  port :ecl_byp_rs3h_mux1_sel_w => [:bypass, :ecl_byp_rs3h_mux1_sel_w]
  port :ecl_byp_rs3h_mux1_sel_w2 => [:bypass, :ecl_byp_rs3h_mux1_sel_w2]
  port :ecl_byp_rs3h_mux1_sel_other => [:bypass, :ecl_byp_rs3h_mux1_sel_other]
  port :ecl_byp_rs1_longmux_sel_g2 => [:bypass, :ecl_byp_rs1_longmux_sel_g2]
  port :ecl_byp_rs1_longmux_sel_w2 => [:bypass, :ecl_byp_rs1_longmux_sel_w2]
  port :ecl_byp_rs1_longmux_sel_ldxa => [:bypass, :ecl_byp_rs1_longmux_sel_ldxa]
  port :ecl_byp_rs2_longmux_sel_g2 => [:bypass, :ecl_byp_rs2_longmux_sel_g2]
  port :ecl_byp_rs2_longmux_sel_w2 => [:bypass, :ecl_byp_rs2_longmux_sel_w2]
  port :ecl_byp_rs2_longmux_sel_ldxa => [:bypass, :ecl_byp_rs2_longmux_sel_ldxa]
  port :ecl_byp_rs3_longmux_sel_g2 => [:bypass, :ecl_byp_rs3_longmux_sel_g2]
  port :ecl_byp_rs3_longmux_sel_w2 => [:bypass, :ecl_byp_rs3_longmux_sel_w2]
  port :ecl_byp_rs3_longmux_sel_ldxa => [:bypass, :ecl_byp_rs3_longmux_sel_ldxa]
  port :ecl_byp_rs3h_longmux_sel_g2 => [:bypass, :ecl_byp_rs3h_longmux_sel_g2]
  port :ecl_byp_rs3h_longmux_sel_w2 => [:bypass, :ecl_byp_rs3h_longmux_sel_w2]
  port :ecl_byp_rs3h_longmux_sel_ldxa => [:bypass, :ecl_byp_rs3h_longmux_sel_ldxa]
  port :ecl_byp_sel_load_m => [:bypass, :ecl_byp_sel_load_m]
  port :ecl_byp_sel_pipe_m => [:bypass, :ecl_byp_sel_pipe_m]
  port :ecl_byp_sel_ecc_m => [:bypass, :ecl_byp_sel_ecc_m]
  port :ecl_byp_sel_muldiv_g => [:bypass, :ecl_byp_sel_muldiv_g]
  port :ecl_byp_sel_load_g => [:bypass, :ecl_byp_sel_load_g]
  port :ecl_byp_sel_restore_g => [:bypass, :ecl_byp_sel_restore_g]
  port :ecl_byp_std_e_l => [:bypass, :ecl_byp_std_e_l]
  port :ecl_byp_ldxa_g => [:bypass, :ecl_byp_ldxa_g]
  port :alu_byp_rd_data_e => [:bypass, :alu_byp_rd_data_e]
  port :ifu_exu_imm_data_d => [:bypass, :ifu_exu_imm_data_d]
  port :irf_byp_rs1_data_d_l => [:bypass, :irf_byp_rs1_data_d_l]
  port :irf_byp_rs2_data_d_l => [:bypass, :irf_byp_rs2_data_d_l]
  port :irf_byp_rs3_data_d_l => [:bypass, :irf_byp_rs3_data_d_l]
  port :irf_byp_rs3h_data_d_l => [:bypass, :irf_byp_rs3h_data_d_l]
  port :lsu_exu_dfill_data_g => [:bypass, :lsu_exu_dfill_data_g]
  port :lsu_exu_ldxa_data_g => [:bypass, :lsu_exu_ldxa_data_g]
  port :div_byp_muldivout_g => [:bypass, :div_byp_muldivout_g]
  port :ecc_byp_ecc_result_m => [:bypass, :ecc_byp_ecc_result_m]
  port :ecl_byp_ecc_mask_m_l => [:bypass, :ecl_byp_ecc_mask_m_l]
  port :ifu_exu_pc_d => [:bypass, :ifu_exu_pc_d]
  port :ecl_byp_3lsb_m => [:bypass, :ecl_byp_3lsb_m]
  port :ecl_byp_restore_m => [:bypass, :ecl_byp_restore_m]
  port :ecl_byp_sel_restore_m => [:bypass, :ecl_byp_sel_restore_m]
  port :ecl_byp_eclpr_e => [:bypass, :ecl_byp_eclpr_e]
  port :div_byp_yreg_e => [:bypass, :div_byp_yreg_e]
  port :ifu_exu_pcver_e => [:bypass, :ifu_exu_pcver_e]
  port :tlu_exu_rsr_data_m => [:bypass, :tlu_exu_rsr_data_m]
  port :ffu_exu_rsr_data_m => [:bypass, :ffu_exu_rsr_data_m]
  port :ecl_byp_sel_yreg_e => [:bypass, :ecl_byp_sel_yreg_e]
  port :ecl_byp_sel_eclpr_e => [:bypass, :ecl_byp_sel_eclpr_e]
  port :ecl_byp_sel_ifusr_e => [:bypass, :ecl_byp_sel_ifusr_e]
  port :ecl_byp_sel_alu_e => [:bypass, :ecl_byp_sel_alu_e]
  port :ecl_byp_sel_ifex_m => [:bypass, :ecl_byp_sel_ifex_m]
  port :ecl_byp_sel_ffusr_m => [:bypass, :ecl_byp_sel_ffusr_m]
  port :ecl_byp_sel_tlusr_m => [:bypass, :ecl_byp_sel_tlusr_m]

  instance :ecc, SparcExuEcc
  port [:ecc, :so] => :scan0_1
  port [:ecc, :ecc_ecl_rs1_ce] => :ecc_ecl_rs1_ce
  port [:ecc, :ecc_ecl_rs1_ue] => :ecc_ecl_rs1_ue
  port [:ecc, :ecc_ecl_rs2_ce] => :ecc_ecl_rs2_ce
  port [:ecc, :ecc_ecl_rs2_ue] => :ecc_ecl_rs2_ue
  port [:ecc, :ecc_ecl_rs3_ce] => :ecc_ecl_rs3_ce
  port [:ecc, :ecc_ecl_rs3_ue] => :ecc_ecl_rs3_ue
  port [:ecc, :ecc_byp_ecc_result_m] => :ecc_ecc_byp_ecc_result_m
  port [:ecc, :exu_ifu_err_synd_m] => :ecc_exu_ifu_err_synd_m
  port :rclk => [:ecc, :rclk]
  port :se => [:ecc, :se]
  port :si0 => [:ecc, :si]
  port :byp_ecc_rcc_data_e => [:ecc, :byp_ecc_rcc_data_e]
  port :ecl_ecc_rs1_use_rf_e => [:ecc, :ecl_ecc_rs1_use_rf_e]
  port :byp_ecc_rs1_synd_d => [:ecc, :byp_ecc_rs1_synd_d]
  port :byp_alu_rs2_data_e => [:ecc, :byp_alu_rs2_data_e]
  port :ecl_ecc_rs2_use_rf_e => [:ecc, :ecl_ecc_rs2_use_rf_e]
  port :byp_ecc_rs2_synd_d => [:ecc, :byp_ecc_rs2_synd_d]
  port :byp_ecc_rs3_data_e => [:ecc, :byp_ecc_rs3_data_e]
  port :ecl_ecc_rs3_use_rf_e => [:ecc, :ecl_ecc_rs3_use_rf_e]
  port :byp_ecc_rs3_synd_d => [:ecc, :byp_ecc_rs3_synd_d]
  port :ecl_ecc_sel_rs1_m_l => [:ecc, :ecl_ecc_sel_rs1_m_l]
  port :ecl_ecc_sel_rs2_m_l => [:ecc, :ecl_ecc_sel_rs2_m_l]
  port :ecl_ecc_sel_rs3_m_l => [:ecc, :ecl_ecc_sel_rs3_m_l]
  port :ecl_ecc_log_rs1_m => [:ecc, :ecl_ecc_log_rs1_m]
  port :ecl_ecc_log_rs2_m => [:ecc, :ecl_ecc_log_rs2_m]
  port :ecl_ecc_log_rs3_m => [:ecc, :ecl_ecc_log_rs3_m]

  instance :ecl, SparcExuEcl
  port [:ecl, :exu_tlu_ccr3_w] => :ecl_exu_tlu_ccr3_w
  port [:ecl, :exu_tlu_ccr2_w] => :ecl_exu_tlu_ccr2_w
  port [:ecl, :exu_tlu_ccr1_w] => :ecl_exu_tlu_ccr1_w
  port [:ecl, :exu_tlu_ccr0_w] => :ecl_exu_tlu_ccr0_w
  port [:ecl, :exu_mul_input_vld] => :exu_mul_input_vld
  port [:ecl, :exu_ifu_longop_done_g] => :ecl_exu_ifu_longop_done_g
  port [:ecl, :exu_ifu_inj_ack] => :exu_ifu_inj_ack
  port [:ecl, :exu_ifu_err_synd_7_m] => :ecl_exu_ifu_err_synd_7_m
  port [:ecl, :exu_ifu_err_reg_m] => :ecl_exu_ifu_err_reg_m
  port [:ecl, :exu_ifu_ecc_ue_m] => :exu_ifu_ecc_ue_m
  port [:ecl, :exu_ifu_ecc_ce_m] => :exu_ifu_ecc_ce_m
  port [:ecl, :exu_ffu_wsr_inst_e] => :exu_ffu_wsr_inst_e
  port [:ecl, :ecl_rml_wstate_wen_w] => :ecl_rml_wstate_wen_w
  port [:ecl, :ecl_rml_otherwin_wen_w] => :ecl_rml_otherwin_wen_w
  port [:ecl, :ecl_rml_cwp_wen_e] => :ecl_rml_cwp_wen_e
  port [:ecl, :ecl_rml_cleanwin_wen_w] => :ecl_rml_cleanwin_wen_w
  port [:ecl, :ecl_rml_cansave_wen_w] => :ecl_rml_cansave_wen_w
  port [:ecl, :ecl_rml_canrestore_wen_w] => :ecl_rml_canrestore_wen_w
  port [:ecl, :ecl_ecc_sel_rs3_m_l] => :ecl_ecc_sel_rs3_m_l
  port [:ecl, :ecl_ecc_sel_rs2_m_l] => :ecl_ecc_sel_rs2_m_l
  port [:ecl, :ecl_ecc_sel_rs1_m_l] => :ecl_ecc_sel_rs1_m_l
  port [:ecl, :ecl_ecc_log_rs3_m] => :ecl_ecc_log_rs3_m
  port [:ecl, :ecl_ecc_log_rs2_m] => :ecl_ecc_log_rs2_m
  port [:ecl, :ecl_ecc_log_rs1_m] => :ecl_ecc_log_rs1_m
  port [:ecl, :ecl_div_yreg_wen_w] => :ecl_ecl_div_yreg_wen_w
  port [:ecl, :ecl_div_yreg_wen_l] => :ecl_ecl_div_yreg_wen_l
  port [:ecl, :ecl_div_yreg_wen_g] => :ecl_ecl_div_yreg_wen_g
  port [:ecl, :ecl_div_yreg_shift_g] => :ecl_ecl_div_yreg_shift_g
  port [:ecl, :ecl_div_xinmask] => :ecl_div_xinmask
  port [:ecl, :ecl_div_upper33_zero] => :ecl_div_upper33_zero
  port [:ecl, :ecl_div_upper33_one] => :ecl_div_upper33_one
  port [:ecl, :ecl_div_upper32_zero] => :ecl_div_upper32_zero
  port [:ecl, :ecl_div_subtract_l] => :ecl_div_subtract_l
  port [:ecl, :ecl_div_sel_u32] => :ecl_div_sel_u32
  port [:ecl, :ecl_div_sel_pos32] => :ecl_div_sel_pos32
  port [:ecl, :ecl_div_sel_neg32] => :ecl_div_sel_neg32
  port [:ecl, :ecl_div_sel_adder] => :ecl_div_sel_adder
  port [:ecl, :ecl_div_sel_64b] => :ecl_div_sel_64b
  port [:ecl, :ecl_div_newq] => :ecl_div_newq
  port [:ecl, :ecl_div_mul_sext_rs2_e] => :ecl_div_mul_sext_rs2_e
  port [:ecl, :ecl_div_mul_sext_rs1_e] => :ecl_div_mul_sext_rs1_e
  port [:ecl, :ecl_div_mul_keep_data] => :ecl_div_mul_keep_data
  port [:ecl, :ecl_div_mul_get_new_data] => :ecl_div_mul_get_new_data
  port [:ecl, :ecl_div_mul_get_32bit_data] => :ecl_div_mul_get_32bit_data
  port [:ecl, :ecl_div_last_cycle] => :ecl_div_last_cycle
  port [:ecl, :ecl_div_keepx] => :ecl_div_keepx
  port [:ecl, :ecl_div_keep_d] => :ecl_div_keep_d
  port [:ecl, :ecl_div_dividend_sign] => :ecl_div_dividend_sign
  port [:ecl, :ecl_div_cin] => :ecl_div_cin
  port [:ecl, :ecl_div_almostlast_cycle] => :ecl_div_almostlast_cycle
  port [:ecl, :ecl_byp_sel_restore_m] => :ecl_byp_sel_restore_m
  port [:ecl, :ecl_byp_sel_restore_g] => :ecl_byp_sel_restore_g
  port [:ecl, :ecl_byp_sel_pipe_m] => :ecl_byp_sel_pipe_m
  port [:ecl, :ecl_byp_sel_muldiv_g] => :ecl_byp_sel_muldiv_g
  port [:ecl, :ecl_byp_sel_load_m] => :ecl_byp_sel_load_m
  port [:ecl, :ecl_byp_sel_load_g] => :ecl_byp_sel_load_g
  port [:ecl, :ecl_byp_eclpr_e] => :ecl_ecl_byp_eclpr_e
  port [:ecl, :ecl_byp_ecc_mask_m_l] => :ecl_ecl_byp_ecc_mask_m_l
  port [:ecl, :so] => :short_so0
  port [:ecl, :ecl_byp_sel_alu_e] => :ecl_byp_sel_alu_e
  port [:ecl, :ecl_byp_sel_eclpr_e] => :ecl_byp_sel_eclpr_e
  port [:ecl, :ecl_byp_sel_yreg_e] => :ecl_byp_sel_yreg_e
  port [:ecl, :ecl_byp_sel_ifusr_e] => :ecl_byp_sel_ifusr_e
  port [:ecl, :ecl_byp_sel_ffusr_m] => :ecl_byp_sel_ffusr_m
  port [:ecl, :ecl_byp_sel_ifex_m] => :ecl_byp_sel_ifex_m
  port [:ecl, :ecl_byp_sel_tlusr_m] => :ecl_byp_sel_tlusr_m
  port [:ecl, :exu_ifu_va_oor_m] => :exu_ifu_va_oor_m
  port [:ecl, :ecl_alu_out_sel_sum_e_l] => :ecl_alu_out_sel_sum_e_l
  port [:ecl, :ecl_alu_out_sel_rs3_e_l] => :ecl_alu_out_sel_rs3_e_l
  port [:ecl, :ecl_alu_out_sel_shift_e_l] => :ecl_alu_out_sel_shift_e_l
  port [:ecl, :ecl_alu_out_sel_logic_e_l] => :ecl_alu_out_sel_logic_e_l
  port [:ecl, :ecl_alu_log_sel_and_e] => :ecl_alu_log_sel_and_e
  port [:ecl, :ecl_alu_log_sel_or_e] => :ecl_alu_log_sel_or_e
  port [:ecl, :ecl_alu_log_sel_xor_e] => :ecl_alu_log_sel_xor_e
  port [:ecl, :ecl_alu_log_sel_move_e] => :ecl_alu_log_sel_move_e
  port [:ecl, :ecl_alu_sethi_inst_e] => :ecl_alu_sethi_inst_e
  port [:ecl, :ecl_alu_cin_e] => :ecl_alu_cin_e
  port [:ecl, :ecl_shft_lshift_e_l] => :ecl_shft_lshift_e_l
  port [:ecl, :ecl_shft_op32_e] => :ecl_shft_op32_e
  port [:ecl, :ecl_shft_shift4_e] => :ecl_ecl_shft_shift4_e
  port [:ecl, :ecl_shft_shift1_e] => :ecl_ecl_shft_shift1_e
  port [:ecl, :ecl_shft_enshift_e_l] => :ecl_shft_enshift_e_l
  port [:ecl, :ecl_byp_restore_m] => :ecl_byp_restore_m
  port [:ecl, :ecl_byp_rs1_mux2_sel_e] => :ecl_byp_rs1_mux2_sel_e
  port [:ecl, :ecl_byp_rs1_mux2_sel_rf] => :ecl_byp_rs1_mux2_sel_rf
  port [:ecl, :ecl_byp_rs1_mux2_sel_ld] => :ecl_byp_rs1_mux2_sel_ld
  port [:ecl, :ecl_byp_rs1_mux2_sel_usemux1] => :ecl_byp_rs1_mux2_sel_usemux1
  port [:ecl, :ecl_byp_rs1_mux1_sel_m] => :ecl_byp_rs1_mux1_sel_m
  port [:ecl, :ecl_byp_rs1_mux1_sel_w] => :ecl_byp_rs1_mux1_sel_w
  port [:ecl, :ecl_byp_rs1_mux1_sel_w2] => :ecl_byp_rs1_mux1_sel_w2
  port [:ecl, :ecl_byp_rs1_mux1_sel_other] => :ecl_byp_rs1_mux1_sel_other
  port [:ecl, :ecl_byp_rcc_mux2_sel_e] => :ecl_byp_rcc_mux2_sel_e
  port [:ecl, :ecl_byp_rcc_mux2_sel_rf] => :ecl_byp_rcc_mux2_sel_rf
  port [:ecl, :ecl_byp_rcc_mux2_sel_ld] => :ecl_byp_rcc_mux2_sel_ld
  port [:ecl, :ecl_byp_rcc_mux2_sel_usemux1] => :ecl_byp_rcc_mux2_sel_usemux1
  port [:ecl, :ecl_byp_rcc_mux1_sel_m] => :ecl_byp_rcc_mux1_sel_m
  port [:ecl, :ecl_byp_rcc_mux1_sel_w] => :ecl_byp_rcc_mux1_sel_w
  port [:ecl, :ecl_byp_rcc_mux1_sel_w2] => :ecl_byp_rcc_mux1_sel_w2
  port [:ecl, :ecl_byp_rcc_mux1_sel_other] => :ecl_byp_rcc_mux1_sel_other
  port [:ecl, :ecl_byp_rs2_mux2_sel_e] => :ecl_byp_rs2_mux2_sel_e
  port [:ecl, :ecl_byp_rs2_mux2_sel_rf] => :ecl_byp_rs2_mux2_sel_rf
  port [:ecl, :ecl_byp_rs2_mux2_sel_ld] => :ecl_byp_rs2_mux2_sel_ld
  port [:ecl, :ecl_byp_rs2_mux2_sel_usemux1] => :ecl_byp_rs2_mux2_sel_usemux1
  port [:ecl, :ecl_byp_rs2_mux1_sel_m] => :ecl_byp_rs2_mux1_sel_m
  port [:ecl, :ecl_byp_rs2_mux1_sel_w] => :ecl_byp_rs2_mux1_sel_w
  port [:ecl, :ecl_byp_rs2_mux1_sel_w2] => :ecl_byp_rs2_mux1_sel_w2
  port [:ecl, :ecl_byp_rs2_mux1_sel_other] => :ecl_byp_rs2_mux1_sel_other
  port [:ecl, :ecl_byp_rs3_mux2_sel_e] => :ecl_byp_rs3_mux2_sel_e
  port [:ecl, :ecl_byp_rs3_mux2_sel_rf] => :ecl_byp_rs3_mux2_sel_rf
  port [:ecl, :ecl_byp_rs3_mux2_sel_ld] => :ecl_byp_rs3_mux2_sel_ld
  port [:ecl, :ecl_byp_rs3_mux2_sel_usemux1] => :ecl_byp_rs3_mux2_sel_usemux1
  port [:ecl, :ecl_byp_rs3_mux1_sel_m] => :ecl_byp_rs3_mux1_sel_m
  port [:ecl, :ecl_byp_rs3_mux1_sel_w] => :ecl_byp_rs3_mux1_sel_w
  port [:ecl, :ecl_byp_rs3_mux1_sel_w2] => :ecl_byp_rs3_mux1_sel_w2
  port [:ecl, :ecl_byp_rs3_mux1_sel_other] => :ecl_byp_rs3_mux1_sel_other
  port [:ecl, :ecl_byp_rs3h_mux2_sel_e] => :ecl_byp_rs3h_mux2_sel_e
  port [:ecl, :ecl_byp_rs3h_mux2_sel_rf] => :ecl_byp_rs3h_mux2_sel_rf
  port [:ecl, :ecl_byp_rs3h_mux2_sel_ld] => :ecl_byp_rs3h_mux2_sel_ld
  port [:ecl, :ecl_byp_rs3h_mux2_sel_usemux1] => :ecl_byp_rs3h_mux2_sel_usemux1
  port [:ecl, :ecl_byp_rs3h_mux1_sel_m] => :ecl_byp_rs3h_mux1_sel_m
  port [:ecl, :ecl_byp_rs3h_mux1_sel_w] => :ecl_byp_rs3h_mux1_sel_w
  port [:ecl, :ecl_byp_rs3h_mux1_sel_w2] => :ecl_byp_rs3h_mux1_sel_w2
  port [:ecl, :ecl_byp_rs3h_mux1_sel_other] => :ecl_byp_rs3h_mux1_sel_other
  port [:ecl, :ecl_byp_rs1_longmux_sel_g2] => :ecl_byp_rs1_longmux_sel_g2
  port [:ecl, :ecl_byp_rs1_longmux_sel_w2] => :ecl_byp_rs1_longmux_sel_w2
  port [:ecl, :ecl_byp_rs1_longmux_sel_ldxa] => :ecl_byp_rs1_longmux_sel_ldxa
  port [:ecl, :ecl_byp_rs2_longmux_sel_g2] => :ecl_byp_rs2_longmux_sel_g2
  port [:ecl, :ecl_byp_rs2_longmux_sel_w2] => :ecl_byp_rs2_longmux_sel_w2
  port [:ecl, :ecl_byp_rs2_longmux_sel_ldxa] => :ecl_byp_rs2_longmux_sel_ldxa
  port [:ecl, :ecl_byp_rs3_longmux_sel_g2] => :ecl_byp_rs3_longmux_sel_g2
  port [:ecl, :ecl_byp_rs3_longmux_sel_w2] => :ecl_byp_rs3_longmux_sel_w2
  port [:ecl, :ecl_byp_rs3_longmux_sel_ldxa] => :ecl_byp_rs3_longmux_sel_ldxa
  port [:ecl, :ecl_byp_rs3h_longmux_sel_g2] => :ecl_byp_rs3h_longmux_sel_g2
  port [:ecl, :ecl_byp_rs3h_longmux_sel_w2] => :ecl_byp_rs3h_longmux_sel_w2
  port [:ecl, :ecl_byp_rs3h_longmux_sel_ldxa] => :ecl_byp_rs3h_longmux_sel_ldxa
  port [:ecl, :ecl_byp_std_e_l] => :ecl_byp_std_e_l
  port [:ecl, :ecl_byp_ldxa_g] => :ecl_byp_ldxa_g
  port [:ecl, :ecl_byp_3lsb_m] => :ecl_ecl_byp_3lsb_m
  port [:ecl, :ecl_ecc_rs1_use_rf_e] => :ecl_ecc_rs1_use_rf_e
  port [:ecl, :ecl_ecc_rs2_use_rf_e] => :ecl_ecc_rs2_use_rf_e
  port [:ecl, :ecl_ecc_rs3_use_rf_e] => :ecl_ecc_rs3_use_rf_e
  port [:ecl, :ecl_irf_rd_m] => :ecl_ecl_irf_rd_m
  port [:ecl, :ecl_irf_tid_m] => :ecl_ecl_irf_tid_m
  port [:ecl, :ecl_irf_wen_w] => :ecl_irf_wen_w
  port [:ecl, :ecl_irf_wen_w2] => :ecl_irf_wen_w2
  port [:ecl, :ecl_irf_rd_g] => :ecl_ecl_irf_rd_g
  port [:ecl, :ecl_irf_tid_g] => :ecl_ecl_irf_tid_g
  port [:ecl, :ecl_div_thr_e] => :ecl_ecl_div_thr_e
  port [:ecl, :ecl_rml_thr_m] => :ecl_ecl_rml_thr_m
  port [:ecl, :ecl_rml_thr_w] => :ecl_ecl_rml_thr_w
  port [:ecl, :ecl_rml_xor_data_e] => :ecl_ecl_rml_xor_data_e
  port [:ecl, :ecl_div_ld_inputs] => :ecl_div_ld_inputs
  port [:ecl, :ecl_div_sel_div] => :ecl_div_sel_div
  port [:ecl, :ecl_div_div64] => :ecl_div_div64
  port [:ecl, :exu_ifu_cc_d] => :ecl_exu_ifu_cc_d
  port [:ecl, :ecl_shft_extendbit_e] => :ecl_shft_extendbit_e
  port [:ecl, :ecl_shft_extend32bit_e_l] => :ecl_shft_extend32bit_e_l
  port [:ecl, :ecl_div_zero_rs2_e] => :ecl_div_zero_rs2_e
  port [:ecl, :ecl_div_muls_rs1_31_e_l] => :ecl_div_muls_rs1_31_e_l
  port [:ecl, :ecl_div_yreg_data_31_g] => :ecl_div_yreg_data_31_g
  port [:ecl, :exu_tlu_va_oor_m] => :exu_tlu_va_oor_m
  port [:ecl, :exu_tlu_va_oor_jl_ret_m] => :exu_tlu_va_oor_jl_ret_m
  port [:ecl, :ecl_rml_kill_e] => :ecl_rml_kill_e
  port [:ecl, :ecl_rml_kill_w] => :ecl_rml_kill_w
  port [:ecl, :ecl_byp_sel_ecc_m] => :ecl_byp_sel_ecc_m
  port [:ecl, :exu_tlu_ttype_m] => :ecl_exu_tlu_ttype_m
  port [:ecl, :exu_tlu_ttype_vld_m] => :exu_tlu_ttype_vld_m
  port [:ecl, :exu_tlu_ue_trap_m] => :exu_tlu_ue_trap_m
  port [:ecl, :exu_tlu_misalign_addr_jmpl_rtn_m] => :exu_tlu_misalign_addr_jmpl_rtn_m
  port [:ecl, :exu_lsu_priority_trap_m] => :exu_lsu_priority_trap_m
  port [:ecl, :ecl_div_mul_wen] => :ecl_div_mul_wen
  port [:ecl, :ecl_div_muls] => :ecl_div_muls
  port [:ecl, :ecl_rml_early_flush_w] => :ecl_rml_early_flush_w
  port [:ecl, :ecl_rml_inst_vld_w] => :ecl_rml_inst_vld_w
  port [:ecl, :ecl_alu_casa_e] => :ecl_alu_casa_e
  port :tlu_exu_cwpccr_update_m => [:ecl, :tlu_exu_cwpccr_update_m]
  port :tlu_exu_ccr_m => [:ecl, :tlu_exu_ccr_m]
  port :sehold => [:ecl, :sehold]
  port :mux_drive_disable => [:ecl, :rst_tri_en]
  port :rml_ecl_wstate_d => [:ecl, :rml_ecl_wstate_d]
  port :rml_ecl_swap_done => [:ecl, :rml_ecl_swap_done]
  port :rml_ecl_rmlop_done_e => [:ecl, :rml_ecl_rmlop_done_e]
  port :rml_ecl_otherwin_d => [:ecl, :rml_ecl_otherwin_d]
  port :rml_ecl_kill_m => [:ecl, :rml_ecl_kill_m]
  port :rml_ecl_gl_e => [:ecl, :rml_ecl_gl_e]
  port :rml_ecl_cwp_d => [:ecl, :rml_ecl_cwp_d]
  port :rml_ecl_cleanwin_d => [:ecl, :rml_ecl_cleanwin_d]
  port :rml_ecl_cansave_d => [:ecl, :rml_ecl_cansave_d]
  port :rml_ecl_canrestore_d => [:ecl, :rml_ecl_canrestore_d]
  port :mul_exu_ack => [:ecl, :mul_exu_ack]
  port :lsu_exu_ldst_miss_g2 => [:ecl, :lsu_exu_ldst_miss_g2]
  port :ifu_tlu_wsr_inst_d => [:ecl, :ifu_tlu_wsr_inst_d]
  port :ifu_tlu_sraddr_d => [:ecl, :ifu_tlu_sraddr_d]
  port :ifu_exu_return_d => [:ecl, :ifu_exu_return_d]
  port :ifu_exu_muldivop_d => [:ecl, :ifu_exu_muldivop_d]
  port :ifu_exu_inst_vld_w => [:ecl, :ifu_exu_inst_vld_w]
  port :ifu_exu_inst_vld_e => [:ecl, :ifu_exu_inst_vld_e]
  port :ifu_exu_inj_irferr => [:ecl, :ifu_exu_inj_irferr]
  port :ifu_exu_ecc_mask => [:ecl, :ifu_exu_ecc_mask]
  port :ifu_exu_disable_ce_e => [:ecl, :ifu_exu_disable_ce_e]
  port :ecc_ecl_rs3_ue => [:ecl, :ecc_ecl_rs3_ue]
  port :ecc_ecl_rs3_ce => [:ecl, :ecc_ecl_rs3_ce]
  port :ecc_ecl_rs2_ue => [:ecl, :ecc_ecl_rs2_ue]
  port :ecc_ecl_rs2_ce => [:ecl, :ecc_ecl_rs2_ce]
  port :ecc_ecl_rs1_ue => [:ecl, :ecc_ecl_rs1_ue]
  port :ecc_ecl_rs1_ce => [:ecl, :ecc_ecl_rs1_ce]
  port :div_ecl_xin_msb_l => [:ecl, :div_ecl_xin_msb_l]
  port :div_ecl_x_msb => [:ecl, :div_ecl_x_msb]
  port :div_ecl_upper32_equal => [:ecl, :div_ecl_upper32_equal]
  port :div_ecl_low32_nonzero => [:ecl, :div_ecl_low32_nonzero]
  port :div_ecl_gencc_in_msb_l => [:ecl, :div_ecl_gencc_in_msb_l]
  port :div_ecl_gencc_in_31 => [:ecl, :div_ecl_gencc_in_31]
  port :div_ecl_dividend_msb => [:ecl, :div_ecl_dividend_msb]
  port :div_ecl_detect_zero_low => [:ecl, :div_ecl_detect_zero_low]
  port :div_ecl_detect_zero_high => [:ecl, :div_ecl_detect_zero_high]
  port :div_ecl_d_msb => [:ecl, :div_ecl_d_msb]
  port :div_ecl_d_62 => [:ecl, :div_ecl_d_62]
  port :div_ecl_cout64 => [:ecl, :div_ecl_cout64]
  port :div_ecl_cout32 => [:ecl, :div_ecl_cout32]
  port :div_ecl_adder_out_31 => [:ecl, :div_ecl_adder_out_31]
  port :ecl_byp_ecl_wrccr_data_w => [:ecl, :byp_ecl_wrccr_data_w]
  port :rclk => [:ecl, :rclk]
  port :se => [:ecl, :se]
  port :short_scan0_1 => [:ecl, :si]
  port :grst_l => [:ecl, :grst_l]
  port :arst_l => [:ecl, :arst_l]
  port :ifu_exu_dbrinst_d => [:ecl, :ifu_exu_dbrinst_d]
  port :ifu_exu_aluop_d => [:ecl, :ifu_exu_aluop_d]
  port :ifu_exu_shiftop_d => [:ecl, :ifu_exu_shiftop_d]
  port :ifu_exu_invert_d => [:ecl, :ifu_exu_invert_d]
  port :ifu_exu_usecin_d => [:ecl, :ifu_exu_usecin_d]
  port :ifu_exu_enshift_d => [:ecl, :ifu_exu_enshift_d]
  port :byp_ecl_rs2_3_0_e => [:ecl, :byp_ecl_rs2_3_0_e]
  port :byp_ecl_rs1_2_0_e => [:ecl, :byp_ecl_rs1_2_0_e]
  port :ecl_byp_ecl_rd_data_3lsb_m => [:ecl, :byp_ecl_rd_data_3lsb_m]
  port :ifu_exu_use_rsr_e_l => [:ecl, :ifu_exu_use_rsr_e_l]
  port :ifu_exu_rd_exusr_e => [:ecl, :ifu_exu_rd_exusr_e]
  port :ifu_exu_rd_ifusr_e => [:ecl, :ifu_exu_rd_ifusr_e]
  port :ifu_exu_rd_ffusr_e => [:ecl, :ifu_exu_rd_ffusr_e]
  port :ifu_exu_rs1_vld_d => [:ecl, :ifu_exu_rs1_vld_d]
  port :ifu_exu_rs2_vld_d => [:ecl, :ifu_exu_rs2_vld_d]
  port :ifu_exu_rs3e_vld_d => [:ecl, :ifu_exu_rs3e_vld_d]
  port :ifu_exu_rs3o_vld_d => [:ecl, :ifu_exu_rs3o_vld_d]
  port :ifu_exu_dontmv_regz0_e => [:ecl, :ifu_exu_dontmv_regz0_e]
  port :ifu_exu_dontmv_regz1_e => [:ecl, :ifu_exu_dontmv_regz1_e]
  port :ifu_exu_rd_d => [:ecl, :ifu_exu_rd_d]
  port :ifu_exu_tid_s2 => [:ecl, :ifu_exu_tid_s2]
  port :ifu_exu_kill_e => [:ecl, :ifu_exu_kill_e]
  port :ifu_exu_wen_d => [:ecl, :ifu_exu_wen_d]
  port :ifu_exu_ialign_d => [:ecl, :ifu_exu_ialign_d]
  port :exu_ifu_regz_e => [:ecl, :exu_ifu_regz_e]
  port :alu_ecl_add_n64_e => [:ecl, :alu_ecl_add_n64_e]
  port :alu_ecl_add_n32_e => [:ecl, :alu_ecl_add_n32_e]
  port :alu_ecl_log_n64_e => [:ecl, :alu_ecl_log_n64_e]
  port :alu_ecl_log_n32_e => [:ecl, :alu_ecl_log_n32_e]
  port :alu_ecl_zhigh_e => [:ecl, :alu_ecl_zhigh_e]
  port :alu_ecl_zlow_e => [:ecl, :alu_ecl_zlow_e]
  port :ifu_exu_setcc_d => [:ecl, :ifu_exu_setcc_d]
  port :lsu_exu_dfill_vld_g => [:ecl, :lsu_exu_dfill_vld_g]
  port :lsu_exu_rd_m => [:ecl, :lsu_exu_rd_m]
  port :lsu_exu_thr_m => [:ecl, :lsu_exu_thr_m]
  port :lsu_exu_ldxa_m => [:ecl, :lsu_exu_ldxa_m]
  port :byp_ecl_rs1_31_e => [:ecl, :byp_ecl_rs1_31_e]
  port :byp_ecl_rs2_31_e => [:ecl, :byp_ecl_rs2_31_e]
  port :byp_ecl_rs1_63_e => [:ecl, :byp_ecl_rs1_63_e]
  port :alu_ecl_cout64_e_l => [:ecl, :alu_ecl_cout64_e_l]
  port :alu_ecl_cout32_e => [:ecl, :alu_ecl_cout32_e]
  port :alu_ecl_adder_out_63_e => [:ecl, :alu_ecl_adder_out_63_e]
  port :ecl_alu_ecl_adder_out_31_e => [:ecl, :alu_ecl_adder_out_31_e]
  port :alu_ecl_adderin2_63_e => [:ecl, :alu_ecl_adderin2_63_e]
  port :alu_ecl_adderin2_31_e => [:ecl, :alu_ecl_adderin2_31_e]
  port :ifu_exu_rs1_s => [:ecl, :ifu_exu_rs1_s]
  port :ifu_exu_rs2_s => [:ecl, :ifu_exu_rs2_s]
  port :ifu_exu_rs3_s => [:ecl, :ifu_exu_rs3_s]
  port :ifu_exu_tagop_d => [:ecl, :ifu_exu_tagop_d]
  port :ifu_exu_tv_d => [:ecl, :ifu_exu_tv_d]
  port :ifu_exu_muls_d => [:ecl, :ifu_exu_muls_d]
  port :div_ecl_yreg_0_l => [:ecl, :div_ecl_yreg_0_l]
  port :alu_ecl_mem_addr_invalid_e_l => [:ecl, :alu_ecl_mem_addr_invalid_e_l]
  port :ifu_exu_range_check_jlret_d => [:ecl, :ifu_exu_range_check_jlret_d]
  port :ifu_exu_range_check_other_d => [:ecl, :ifu_exu_range_check_other_d]
  port :ifu_exu_addr_mask_d => [:ecl, :ifu_exu_addr_mask_d]
  port :ifu_exu_save_d => [:ecl, :ifu_exu_save_d]
  port :ifu_exu_restore_d => [:ecl, :ifu_exu_restore_d]
  port :ifu_exu_casa_d => [:ecl, :ifu_exu_casa_d]
  port :rml_ecl_clean_window_e => [:ecl, :rml_ecl_clean_window_e]
  port :rml_ecl_fill_e => [:ecl, :rml_ecl_fill_e]
  port :rml_ecl_other_e => [:ecl, :rml_ecl_other_e]
  port :rml_ecl_wtype_e => [:ecl, :rml_ecl_wtype_e]
  port :ifu_exu_tcc_e => [:ecl, :ifu_exu_tcc_e]
  port :ecl_alu_ecl_adder_out_7_0_e => [:ecl, :alu_ecl_adder_out_7_0_e]
  port :ifu_exu_useimm_d => [:ecl, :ifu_exu_useimm_d]
  port :ifu_exu_nceen_e => [:ecl, :ifu_exu_nceen_e]
  port :ifu_tlu_flush_m => [:ecl, :ifu_tlu_flush_m]
  port :ifu_exu_ttype_vld_m => [:ecl, :ifu_exu_ttype_vld_m]
  port :tlu_exu_priv_trap_m => [:ecl, :tlu_exu_priv_trap_m]
  port :tlu_exu_pic_onebelow_m => [:ecl, :tlu_exu_pic_onebelow_m]
  port :tlu_exu_pic_twobelow_m => [:ecl, :tlu_exu_pic_twobelow_m]
  port :lsu_exu_flush_pipe_w => [:ecl, :lsu_exu_flush_pipe_w]
  port :ifu_exu_sethi_inst_d => [:ecl, :ifu_exu_sethi_inst_d]
  port :lsu_exu_st_dtlb_perr_g => [:ecl, :lsu_exu_st_dtlb_perr_g]

  instance :alu, SparcExuAlu
  port [:alu, :so] => :scan0_2
  port [:alu, :alu_byp_rd_data_e] => :alu_alu_byp_rd_data_e
  port [:alu, :exu_ifu_brpc_e] => :alu_exu_ifu_brpc_e
  port [:alu, :exu_lsu_ldst_va_e] => :alu_exu_lsu_ldst_va_e
  port [:alu, :exu_lsu_early_va_e] => :alu_exu_lsu_early_va_e
  port [:alu, :exu_mmu_early_va_e] => :alu_exu_mmu_early_va_e
  port [:alu, :alu_ecl_add_n64_e] => :alu_ecl_add_n64_e
  port [:alu, :alu_ecl_add_n32_e] => :alu_ecl_add_n32_e
  port [:alu, :alu_ecl_log_n64_e] => :alu_ecl_log_n64_e
  port [:alu, :alu_ecl_log_n32_e] => :alu_ecl_log_n32_e
  port [:alu, :alu_ecl_zhigh_e] => :alu_ecl_zhigh_e
  port [:alu, :alu_ecl_zlow_e] => :alu_ecl_zlow_e
  port [:alu, :exu_ifu_regz_e] => :exu_ifu_regz_e
  port [:alu, :exu_ifu_regn_e] => :exu_ifu_regn_e
  port [:alu, :alu_ecl_adderin2_63_e] => :alu_ecl_adderin2_63_e
  port [:alu, :alu_ecl_adderin2_31_e] => :alu_ecl_adderin2_31_e
  port [:alu, :alu_ecl_adder_out_63_e] => :alu_ecl_adder_out_63_e
  port [:alu, :alu_ecl_cout32_e] => :alu_ecl_cout32_e
  port [:alu, :alu_ecl_cout64_e_l] => :alu_ecl_cout64_e_l
  port [:alu, :alu_ecl_mem_addr_invalid_e_l] => :alu_ecl_mem_addr_invalid_e_l
  port :rclk => [:alu, :rclk]
  port :se => [:alu, :se]
  port :scan0_1 => [:alu, :si]
  port :byp_alu_rs1_data_e => [:alu, :byp_alu_rs1_data_e]
  port :byp_alu_rs2_data_e_l => [:alu, :byp_alu_rs2_data_e_l]
  port :exu_lsu_rs3_data_e => [:alu, :byp_alu_rs3_data_e]
  port :byp_alu_rcc_data_e => [:alu, :byp_alu_rcc_data_e]
  port :ecl_alu_cin_e => [:alu, :ecl_alu_cin_e]
  port :ifu_exu_invert_d => [:alu, :ifu_exu_invert_d]
  port :ecl_alu_log_sel_and_e => [:alu, :ecl_alu_log_sel_and_e]
  port :ecl_alu_log_sel_or_e => [:alu, :ecl_alu_log_sel_or_e]
  port :ecl_alu_log_sel_xor_e => [:alu, :ecl_alu_log_sel_xor_e]
  port :ecl_alu_log_sel_move_e => [:alu, :ecl_alu_log_sel_move_e]
  port :ecl_alu_out_sel_sum_e_l => [:alu, :ecl_alu_out_sel_sum_e_l]
  port :ecl_alu_out_sel_rs3_e_l => [:alu, :ecl_alu_out_sel_rs3_e_l]
  port :ecl_alu_out_sel_shift_e_l => [:alu, :ecl_alu_out_sel_shift_e_l]
  port :ecl_alu_out_sel_logic_e_l => [:alu, :ecl_alu_out_sel_logic_e_l]
  port :shft_alu_shift_out_e => [:alu, :shft_alu_shift_out_e]
  port :ecl_alu_sethi_inst_e => [:alu, :ecl_alu_sethi_inst_e]
  port :ecl_alu_casa_e => [:alu, :ifu_lsu_casa_e]

  instance :shft, SparcExuShft
  port [:shft, :shft_alu_shift_out_e] => :shft_shft_alu_shift_out_e
  port :ecl_shft_lshift_e_l => [:shft, :ecl_shft_lshift_e_l]
  port :ecl_shft_op32_e => [:shft, :ecl_shft_op32_e]
  port :ecl_shft_shift4_e => [:shft, :ecl_shft_shift4_e]
  port :ecl_shft_shift1_e => [:shft, :ecl_shft_shift1_e]
  port :byp_alu_rs1_data_e => [:shft, :byp_alu_rs1_data_e]
  port :shft_byp_alu_rs2_data_e => [:shft, :byp_alu_rs2_data_e]
  port :ecl_shft_enshift_e_l => [:shft, :ecl_shft_enshift_e_l]
  port :ecl_shft_extendbit_e => [:shft, :ecl_shft_extendbit_e]
  port :ecl_shft_extend32bit_e_l => [:shft, :ecl_shft_extend32bit_e_l]

  instance :div, SparcExuDiv
  port [:div, :so] => :scan0_3
  port [:div, :div_ecl_xin_msb_l] => :div_ecl_xin_msb_l
  port [:div, :div_ecl_x_msb] => :div_ecl_x_msb
  port [:div, :div_ecl_d_msb] => :div_ecl_d_msb
  port [:div, :div_ecl_cout64] => :div_ecl_cout64
  port [:div, :div_ecl_cout32] => :div_ecl_cout32
  port [:div, :div_ecl_gencc_in_msb_l] => :div_ecl_gencc_in_msb_l
  port [:div, :div_ecl_gencc_in_31] => :div_ecl_gencc_in_31
  port [:div, :div_ecl_upper32_equal] => :div_ecl_upper32_equal
  port [:div, :div_ecl_low32_nonzero] => :div_ecl_low32_nonzero
  port [:div, :div_ecl_dividend_msb] => :div_ecl_dividend_msb
  port [:div, :div_byp_muldivout_g] => :div_div_byp_muldivout_g
  port [:div, :div_byp_yreg_e] => :div_div_byp_yreg_e
  port [:div, :div_ecl_yreg_0_l] => :div_div_ecl_yreg_0_l
  port [:div, :exu_mul_rs1_data] => :div_exu_mul_rs1_data
  port [:div, :exu_mul_rs2_data] => :div_exu_mul_rs2_data
  port [:div, :div_ecl_adder_out_31] => :div_ecl_adder_out_31
  port [:div, :div_ecl_detect_zero_low] => :div_ecl_detect_zero_low
  port [:div, :div_ecl_detect_zero_high] => :div_ecl_detect_zero_high
  port [:div, :div_ecl_d_62] => :div_ecl_d_62
  port :ecl_div_yreg_wen_w => [:div, :ecl_div_yreg_wen_w]
  port :ecl_div_yreg_wen_l => [:div, :ecl_div_yreg_wen_l]
  port :ecl_div_yreg_wen_g => [:div, :ecl_div_yreg_wen_g]
  port :ecl_div_yreg_shift_g => [:div, :ecl_div_yreg_shift_g]
  port :ecl_div_yreg_data_31_g => [:div, :ecl_div_yreg_data_31_g]
  port :ecl_div_thr_e => [:div, :ecl_div_thr_e]
  port :div_byp_div_yreg_data_w => [:div, :byp_div_yreg_data_w]
  port :rclk => [:div, :rclk]
  port :se => [:div, :se]
  port :scan0_2 => [:div, :si]
  port :ecl_div_keep_d => [:div, :ecl_div_keep_d]
  port :ecl_div_ld_inputs => [:div, :ecl_div_ld_inputs]
  port :ecl_div_sel_adder => [:div, :ecl_div_sel_adder]
  port :ecl_div_last_cycle => [:div, :ecl_div_last_cycle]
  port :ecl_div_almostlast_cycle => [:div, :ecl_div_almostlast_cycle]
  port :ecl_div_div64 => [:div, :ecl_div_div64]
  port :ecl_div_sel_u32 => [:div, :ecl_div_sel_u32]
  port :ecl_div_sel_pos32 => [:div, :ecl_div_sel_pos32]
  port :ecl_div_sel_neg32 => [:div, :ecl_div_sel_neg32]
  port :ecl_div_sel_64b => [:div, :ecl_div_sel_64b]
  port :ecl_div_upper32_zero => [:div, :ecl_div_upper32_zero]
  port :ecl_div_upper33_one => [:div, :ecl_div_upper33_one]
  port :ecl_div_upper33_zero => [:div, :ecl_div_upper33_zero]
  port :mul_exu_data_g => [:div, :mul_exu_data_g]
  port :ecl_div_sel_div => [:div, :ecl_div_sel_div]
  port :ecl_div_mul_wen => [:div, :ecl_div_mul_wen]
  port :ecl_div_dividend_sign => [:div, :ecl_div_dividend_sign]
  port :ecl_div_subtract_l => [:div, :ecl_div_subtract_l]
  port :ecl_div_cin => [:div, :ecl_div_cin]
  port :ecl_div_newq => [:div, :ecl_div_newq]
  port :ecl_div_xinmask => [:div, :ecl_div_xinmask]
  port :ecl_div_keepx => [:div, :ecl_div_keepx]
  port :ecl_div_mul_get_new_data => [:div, :ecl_div_mul_get_new_data]
  port :ecl_div_mul_keep_data => [:div, :ecl_div_mul_keep_data]
  port :ecl_div_mul_get_32bit_data => [:div, :ecl_div_mul_get_32bit_data]
  port :ecl_div_mul_sext_rs2_e => [:div, :ecl_div_mul_sext_rs2_e]
  port :ecl_div_mul_sext_rs1_e => [:div, :ecl_div_mul_sext_rs1_e]
  port :byp_alu_rs1_data_e => [:div, :byp_div_rs1_data_e]
  port :byp_alu_rs2_data_e => [:div, :byp_div_rs2_data_e]
  port :ecl_div_muls_rs1_31_e_l => [:div, :ecl_div_muls_rs1_31_e_l]
  port :ecl_div_muls => [:div, :ecl_div_muls]
  port :ecl_div_zero_rs2_e => [:div, :ecl_div_zero_rs2_e]

  instance :rml, SparcExuRml
  port [:rml, :exu_tlu_spill_wtype] => :rml_exu_tlu_spill_wtype
  port [:rml, :exu_tlu_spill_other] => :exu_tlu_spill_other
  port [:rml, :exu_tlu_cwp_retry] => :exu_tlu_cwp_retry
  port [:rml, :exu_tlu_cwp3_w] => :rml_exu_tlu_cwp3_w
  port [:rml, :exu_tlu_cwp2_w] => :rml_exu_tlu_cwp2_w
  port [:rml, :exu_tlu_cwp1_w] => :rml_exu_tlu_cwp1_w
  port [:rml, :exu_tlu_cwp0_w] => :rml_exu_tlu_cwp0_w
  port [:rml, :so] => :so0
  port [:rml, :exu_tlu_cwp_cmplt] => :exu_tlu_cwp_cmplt
  port [:rml, :exu_tlu_cwp_cmplt_tid] => :rml_exu_tlu_cwp_cmplt_tid
  port [:rml, :rml_ecl_cwp_d] => :rml_rml_ecl_cwp_d
  port [:rml, :rml_ecl_cansave_d] => :rml_rml_ecl_cansave_d
  port [:rml, :rml_ecl_canrestore_d] => :rml_rml_ecl_canrestore_d
  port [:rml, :rml_ecl_otherwin_d] => :rml_rml_ecl_otherwin_d
  port [:rml, :rml_ecl_wstate_d] => :rml_rml_ecl_wstate_d
  port [:rml, :rml_ecl_cleanwin_d] => :rml_rml_ecl_cleanwin_d
  port [:rml, :rml_ecl_fill_e] => :rml_ecl_fill_e
  port [:rml, :rml_ecl_clean_window_e] => :rml_ecl_clean_window_e
  port [:rml, :rml_ecl_other_e] => :rml_ecl_other_e
  port [:rml, :rml_ecl_wtype_e] => :rml_rml_ecl_wtype_e
  port [:rml, :exu_ifu_spill_e] => :exu_ifu_spill_e
  port [:rml, :rml_ecl_gl_e] => :rml_rml_ecl_gl_e
  port [:rml, :rml_irf_old_lo_cwp_e] => :rml_rml_irf_old_lo_cwp_e
  port [:rml, :rml_irf_new_lo_cwp_e] => :rml_rml_irf_new_lo_cwp_e
  port [:rml, :rml_irf_old_e_cwp_e] => :rml_rml_irf_old_e_cwp_e
  port [:rml, :rml_irf_new_e_cwp_e] => :rml_rml_irf_new_e_cwp_e
  port [:rml, :rml_irf_swap_even_e] => :rml_irf_swap_even_e
  port [:rml, :rml_irf_swap_odd_e] => :rml_irf_swap_odd_e
  port [:rml, :rml_irf_swap_local_e] => :rml_irf_swap_local_e
  port [:rml, :rml_irf_kill_restore_w] => :rml_irf_kill_restore_w
  port [:rml, :rml_irf_cwpswap_tid_e] => :rml_rml_irf_cwpswap_tid_e
  port [:rml, :rml_ecl_swap_done] => :rml_rml_ecl_swap_done
  port [:rml, :rml_ecl_rmlop_done_e] => :rml_ecl_rmlop_done_e
  port [:rml, :exu_ifu_oddwin_s] => :rml_exu_ifu_oddwin_s
  port [:rml, :exu_tlu_spill] => :exu_tlu_spill
  port [:rml, :exu_tlu_spill_tid] => :rml_exu_tlu_spill_tid
  port [:rml, :rml_ecl_kill_m] => :rml_ecl_kill_m
  port [:rml, :rml_irf_old_agp] => :rml_rml_irf_old_agp
  port [:rml, :rml_irf_new_agp] => :rml_rml_irf_new_agp
  port [:rml, :rml_irf_swap_global] => :rml_irf_swap_global
  port [:rml, :rml_irf_global_tid] => :rml_rml_irf_global_tid
  port :tlu_exu_cwp_retry_m => [:rml, :tlu_exu_cwp_retry_m]
  port :mux_drive_disable => [:rml, :rst_tri_en]
  port :rclk => [:rml, :rclk]
  port :se => [:rml, :se]
  port :scan0_3 => [:rml, :si]
  port :grst_l => [:rml, :grst_l]
  port :arst_l => [:rml, :arst_l]
  port :ifu_exu_tid_s2 => [:rml, :ifu_exu_tid_s2]
  port :ifu_exu_save_d => [:rml, :ifu_exu_save_d]
  port :ifu_exu_restore_d => [:rml, :ifu_exu_restore_d]
  port :ifu_exu_saved_e => [:rml, :ifu_exu_saved_e]
  port :ifu_exu_restored_e => [:rml, :ifu_exu_restored_e]
  port :ifu_exu_flushw_e => [:rml, :ifu_exu_flushw_e]
  port :ecl_rml_thr_m => [:rml, :ecl_rml_thr_m]
  port :ecl_rml_thr_w => [:rml, :ecl_rml_thr_w]
  port :ecl_rml_cwp_wen_e => [:rml, :ecl_rml_cwp_wen_e]
  port :ecl_rml_cansave_wen_w => [:rml, :ecl_rml_cansave_wen_w]
  port :ecl_rml_canrestore_wen_w => [:rml, :ecl_rml_canrestore_wen_w]
  port :ecl_rml_otherwin_wen_w => [:rml, :ecl_rml_otherwin_wen_w]
  port :ecl_rml_wstate_wen_w => [:rml, :ecl_rml_wstate_wen_w]
  port :ecl_rml_cleanwin_wen_w => [:rml, :ecl_rml_cleanwin_wen_w]
  port :ecl_rml_xor_data_e => [:rml, :ecl_rml_xor_data_e]
  port :ecl_rml_kill_e => [:rml, :ecl_rml_kill_e]
  port :ecl_rml_kill_w => [:rml, :ecl_rml_kill_w]
  port :ecl_rml_early_flush_w => [:rml, :ecl_rml_early_flush_w]
  port :rml_exu_tlu_wsr_data_w => [:rml, :exu_tlu_wsr_data_w]
  port :tlu_exu_agp => [:rml, :tlu_exu_agp]
  port :tlu_exu_agp_swap => [:rml, :tlu_exu_agp_swap]
  port :tlu_exu_agp_tid => [:rml, :tlu_exu_agp_tid]
  port :tlu_exu_cwp_m => [:rml, :tlu_exu_cwp_m]
  port :tlu_exu_cwpccr_update_m => [:rml, :tlu_exu_cwpccr_update_m]
  port :ecl_rml_inst_vld_w => [:rml, :ecl_rml_inst_vld_w]
  port [:rml, :current_cwp] => :rml_current_cwp

  behavior do
    irf_byp_rs1_data_d_l <= irf_irf_byp_rs1_data_d_l
    irf_byp_rs2_data_d_l <= irf_irf_byp_rs2_data_d_l
    irf_byp_rs3_data_d_l <= irf_irf_byp_rs3_data_d_l
    irf_byp_rs3h_data_d_l <= irf_irf_byp_rs3h_data_d_l
    byp_alu_rs1_data_e <= bypass_byp_alu_rs1_data_e
    byp_alu_rs2_data_e_l <= bypass_byp_alu_rs2_data_e_l
    byp_alu_rs2_data_e <= bypass_byp_alu_rs2_data_e
    exu_lsu_rs3_data_e <= bypass_exu_lsu_rs3_data_e
    exu_spu_rs3_data_e <= bypass_exu_spu_rs3_data_e
    exu_lsu_rs2_data_e <= bypass_exu_lsu_rs2_data_e
    byp_alu_rcc_data_e <= bypass_byp_alu_rcc_data_e
    byp_irf_rd_data_w <= bypass_byp_irf_rd_data_w
    exu_tlu_wsr_data_m <= bypass_exu_tlu_wsr_data_m
    byp_irf_rd_data_w2 <= bypass_byp_irf_rd_data_w2
    byp_ecc_rs3_data_e <= bypass_byp_ecc_rs3_data_e
    byp_ecc_rcc_data_e <= bypass_byp_ecc_rcc_data_e
    byp_ecl_rs1_2_0_e <= bypass_byp_ecl_rs1_2_0_e
    byp_ecl_rs2_3_0_e <= bypass_byp_ecl_rs2_3_0_e
    byp_ecc_rs1_synd_d <= bypass_byp_ecc_rs1_synd_d
    byp_ecc_rs2_synd_d <= bypass_byp_ecc_rs2_synd_d
    byp_ecc_rs3_synd_d <= bypass_byp_ecc_rs3_synd_d
    ecc_byp_ecc_result_m <= ecc_ecc_byp_ecc_result_m
    exu_tlu_ccr3_w <= ecl_exu_tlu_ccr3_w
    exu_tlu_ccr2_w <= ecl_exu_tlu_ccr2_w
    exu_tlu_ccr1_w <= ecl_exu_tlu_ccr1_w
    exu_tlu_ccr0_w <= ecl_exu_tlu_ccr0_w
    exu_ifu_longop_done_g <= ecl_exu_ifu_longop_done_g
    exu_ifu_err_reg_m <= ecl_exu_ifu_err_reg_m
    ecl_div_yreg_wen_w <= ecl_ecl_div_yreg_wen_w
    ecl_div_yreg_wen_l <= ecl_ecl_div_yreg_wen_l
    ecl_div_yreg_wen_g <= ecl_ecl_div_yreg_wen_g
    ecl_div_yreg_shift_g <= ecl_ecl_div_yreg_shift_g
    ecl_byp_eclpr_e <= ecl_ecl_byp_eclpr_e
    ecl_byp_ecc_mask_m_l <= ecl_ecl_byp_ecc_mask_m_l
    ecl_shft_shift4_e <= ecl_ecl_shft_shift4_e
    ecl_shft_shift1_e <= ecl_ecl_shft_shift1_e
    ecl_byp_3lsb_m <= ecl_ecl_byp_3lsb_m
    ecl_irf_rd_m <= ecl_ecl_irf_rd_m
    ecl_irf_tid_m <= ecl_ecl_irf_tid_m
    ecl_irf_rd_g <= ecl_ecl_irf_rd_g
    ecl_irf_tid_g <= ecl_ecl_irf_tid_g
    ecl_div_thr_e <= ecl_ecl_div_thr_e
    ecl_rml_thr_m <= ecl_ecl_rml_thr_m
    ecl_rml_thr_w <= ecl_ecl_rml_thr_w
    ecl_rml_xor_data_e <= ecl_ecl_rml_xor_data_e
    exu_ifu_cc_d <= ecl_exu_ifu_cc_d
    exu_tlu_ttype_m <= ecl_exu_tlu_ttype_m
    ecl_byp_ecl_wrccr_data_w <= byp_irf_rd_data_w[7..0]
    ecl_byp_ecl_rd_data_3lsb_m <= exu_tlu_wsr_data_m[2..0]
    ecl_alu_ecl_adder_out_31_e <= exu_ifu_brpc_e[31]
    ecl_alu_ecl_adder_out_7_0_e <= exu_ifu_brpc_e[7..0]
    alu_byp_rd_data_e <= alu_alu_byp_rd_data_e
    exu_ifu_brpc_e <= alu_exu_ifu_brpc_e
    exu_lsu_ldst_va_e <= alu_exu_lsu_ldst_va_e
    exu_lsu_early_va_e <= alu_exu_lsu_early_va_e
    exu_mmu_early_va_e <= alu_exu_mmu_early_va_e
    shft_alu_shift_out_e <= shft_shft_alu_shift_out_e
    shft_byp_alu_rs2_data_e <= byp_alu_rs2_data_e[5..4]
    div_byp_muldivout_g <= div_div_byp_muldivout_g
    div_byp_yreg_e <= div_div_byp_yreg_e
    div_ecl_yreg_0_l <= div_div_ecl_yreg_0_l
    exu_mul_rs1_data <= div_exu_mul_rs1_data
    exu_mul_rs2_data <= div_exu_mul_rs2_data
    div_byp_div_yreg_data_w <= byp_irf_rd_data_w[31..0]
    exu_tlu_spill_wtype <= rml_exu_tlu_spill_wtype
    exu_tlu_cwp3_w <= rml_exu_tlu_cwp3_w
    exu_tlu_cwp2_w <= rml_exu_tlu_cwp2_w
    exu_tlu_cwp1_w <= rml_exu_tlu_cwp1_w
    exu_tlu_cwp0_w <= rml_exu_tlu_cwp0_w
    exu_tlu_cwp_cmplt_tid <= rml_exu_tlu_cwp_cmplt_tid
    rml_ecl_cwp_d <= rml_rml_ecl_cwp_d
    rml_ecl_cansave_d <= rml_rml_ecl_cansave_d
    rml_ecl_canrestore_d <= rml_rml_ecl_canrestore_d
    rml_ecl_otherwin_d <= rml_rml_ecl_otherwin_d
    rml_ecl_wstate_d <= rml_rml_ecl_wstate_d
    rml_ecl_cleanwin_d <= rml_rml_ecl_cleanwin_d
    rml_ecl_wtype_e <= rml_rml_ecl_wtype_e
    rml_ecl_gl_e <= rml_rml_ecl_gl_e
    rml_irf_old_lo_cwp_e <= rml_rml_irf_old_lo_cwp_e
    rml_irf_new_lo_cwp_e <= rml_rml_irf_new_lo_cwp_e
    rml_irf_old_e_cwp_e <= rml_rml_irf_old_e_cwp_e
    rml_irf_new_e_cwp_e <= rml_rml_irf_new_e_cwp_e
    rml_irf_cwpswap_tid_e <= rml_rml_irf_cwpswap_tid_e
    rml_ecl_swap_done <= rml_rml_ecl_swap_done
    exu_ifu_oddwin_s <= rml_exu_ifu_oddwin_s
    exu_tlu_spill_tid <= rml_exu_tlu_spill_tid
    rml_irf_old_agp <= rml_rml_irf_old_agp
    rml_irf_new_agp <= rml_rml_irf_new_agp
    rml_irf_global_tid <= rml_rml_irf_global_tid
    rml_exu_tlu_wsr_data_w <= byp_irf_rd_data_w[5..0]
    current_cwp <= rml_current_cwp.resize(1)
    exu_ifu_err_synd_m <= cat(ecl_exu_ifu_err_synd_7_m, ecc_exu_ifu_err_synd_m)
  end
end
