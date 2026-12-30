# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_ecl.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_ecl.v:30 (fixed configuration)
class SparcExuEcl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_ecl"
  end

  output :exu_tlu_ccr3_w, width: 8
  output :exu_tlu_ccr2_w, width: 8
  output :exu_tlu_ccr1_w, width: 8
  output :exu_tlu_ccr0_w, width: 8
  output :exu_mul_input_vld
  output :exu_ifu_longop_done_g, width: 4
  output :exu_ifu_inj_ack
  output :exu_ifu_err_synd_7_m
  output :exu_ifu_err_reg_m, width: 8
  output :exu_ifu_ecc_ue_m
  output :exu_ifu_ecc_ce_m
  output :exu_ffu_wsr_inst_e
  output :ecl_rml_wstate_wen_w
  output :ecl_rml_otherwin_wen_w
  output :ecl_rml_cwp_wen_e
  output :ecl_rml_cleanwin_wen_w
  output :ecl_rml_cansave_wen_w
  output :ecl_rml_canrestore_wen_w
  output :ecl_ecc_sel_rs3_m_l
  output :ecl_ecc_sel_rs2_m_l
  output :ecl_ecc_sel_rs1_m_l
  output :ecl_ecc_log_rs3_m
  output :ecl_ecc_log_rs2_m
  output :ecl_ecc_log_rs1_m
  output :ecl_div_yreg_wen_w, width: 4
  output :ecl_div_yreg_wen_l, width: 4
  output :ecl_div_yreg_wen_g, width: 4
  output :ecl_div_yreg_shift_g, width: 4
  output :ecl_div_xinmask
  output :ecl_div_upper33_zero
  output :ecl_div_upper33_one
  output :ecl_div_upper32_zero
  output :ecl_div_subtract_l
  output :ecl_div_sel_u32
  output :ecl_div_sel_pos32
  output :ecl_div_sel_neg32
  output :ecl_div_sel_adder
  output :ecl_div_sel_64b
  output :ecl_div_newq
  output :ecl_div_mul_sext_rs2_e
  output :ecl_div_mul_sext_rs1_e
  output :ecl_div_mul_keep_data
  output :ecl_div_mul_get_new_data
  output :ecl_div_mul_get_32bit_data
  output :ecl_div_last_cycle
  output :ecl_div_keepx
  output :ecl_div_keep_d
  output :ecl_div_dividend_sign
  output :ecl_div_cin
  output :ecl_div_almostlast_cycle
  output :ecl_byp_sel_restore_m
  output :ecl_byp_sel_restore_g
  output :ecl_byp_sel_pipe_m
  output :ecl_byp_sel_muldiv_g
  output :ecl_byp_sel_load_m
  output :ecl_byp_sel_load_g
  output :ecl_byp_eclpr_e, width: 8
  output :ecl_byp_ecc_mask_m_l, width: 8
  output :so
  output :ecl_byp_sel_alu_e
  output :ecl_byp_sel_eclpr_e
  output :ecl_byp_sel_yreg_e
  output :ecl_byp_sel_ifusr_e
  output :ecl_byp_sel_ffusr_m
  output :ecl_byp_sel_ifex_m
  output :ecl_byp_sel_tlusr_m
  output :exu_ifu_va_oor_m
  output :ecl_alu_out_sel_sum_e_l
  output :ecl_alu_out_sel_rs3_e_l
  output :ecl_alu_out_sel_shift_e_l
  output :ecl_alu_out_sel_logic_e_l
  output :ecl_alu_log_sel_and_e
  output :ecl_alu_log_sel_or_e
  output :ecl_alu_log_sel_xor_e
  output :ecl_alu_log_sel_move_e
  output :ecl_alu_sethi_inst_e
  output :ecl_alu_cin_e
  output :ecl_shft_lshift_e_l
  output :ecl_shft_op32_e
  output :ecl_shft_shift4_e, width: 4
  output :ecl_shft_shift1_e, width: 4
  output :ecl_shft_enshift_e_l
  output :ecl_byp_restore_m
  output :ecl_byp_rs1_mux2_sel_e
  output :ecl_byp_rs1_mux2_sel_rf
  output :ecl_byp_rs1_mux2_sel_ld
  output :ecl_byp_rs1_mux2_sel_usemux1
  output :ecl_byp_rs1_mux1_sel_m
  output :ecl_byp_rs1_mux1_sel_w
  output :ecl_byp_rs1_mux1_sel_w2
  output :ecl_byp_rs1_mux1_sel_other
  output :ecl_byp_rcc_mux2_sel_e
  output :ecl_byp_rcc_mux2_sel_rf
  output :ecl_byp_rcc_mux2_sel_ld
  output :ecl_byp_rcc_mux2_sel_usemux1
  output :ecl_byp_rcc_mux1_sel_m
  output :ecl_byp_rcc_mux1_sel_w
  output :ecl_byp_rcc_mux1_sel_w2
  output :ecl_byp_rcc_mux1_sel_other
  output :ecl_byp_rs2_mux2_sel_e
  output :ecl_byp_rs2_mux2_sel_rf
  output :ecl_byp_rs2_mux2_sel_ld
  output :ecl_byp_rs2_mux2_sel_usemux1
  output :ecl_byp_rs2_mux1_sel_m
  output :ecl_byp_rs2_mux1_sel_w
  output :ecl_byp_rs2_mux1_sel_w2
  output :ecl_byp_rs2_mux1_sel_other
  output :ecl_byp_rs3_mux2_sel_e
  output :ecl_byp_rs3_mux2_sel_rf
  output :ecl_byp_rs3_mux2_sel_ld
  output :ecl_byp_rs3_mux2_sel_usemux1
  output :ecl_byp_rs3_mux1_sel_m
  output :ecl_byp_rs3_mux1_sel_w
  output :ecl_byp_rs3_mux1_sel_w2
  output :ecl_byp_rs3_mux1_sel_other
  output :ecl_byp_rs3h_mux2_sel_e
  output :ecl_byp_rs3h_mux2_sel_rf
  output :ecl_byp_rs3h_mux2_sel_ld
  output :ecl_byp_rs3h_mux2_sel_usemux1
  output :ecl_byp_rs3h_mux1_sel_m
  output :ecl_byp_rs3h_mux1_sel_w
  output :ecl_byp_rs3h_mux1_sel_w2
  output :ecl_byp_rs3h_mux1_sel_other
  output :ecl_byp_rs1_longmux_sel_g2
  output :ecl_byp_rs1_longmux_sel_w2
  output :ecl_byp_rs1_longmux_sel_ldxa
  output :ecl_byp_rs2_longmux_sel_g2
  output :ecl_byp_rs2_longmux_sel_w2
  output :ecl_byp_rs2_longmux_sel_ldxa
  output :ecl_byp_rs3_longmux_sel_g2
  output :ecl_byp_rs3_longmux_sel_w2
  output :ecl_byp_rs3_longmux_sel_ldxa
  output :ecl_byp_rs3h_longmux_sel_g2
  output :ecl_byp_rs3h_longmux_sel_w2
  output :ecl_byp_rs3h_longmux_sel_ldxa
  output :ecl_byp_std_e_l
  output :ecl_byp_ldxa_g
  output :ecl_byp_3lsb_m, width: 3
  output :ecl_ecc_rs1_use_rf_e
  output :ecl_ecc_rs2_use_rf_e
  output :ecl_ecc_rs3_use_rf_e
  output :ecl_irf_rd_m, width: 5
  output :ecl_irf_tid_m, width: 2
  output :ecl_irf_wen_w
  output :ecl_irf_wen_w2
  output :ecl_irf_rd_g, width: 5
  output :ecl_irf_tid_g, width: 2
  output :ecl_div_thr_e, width: 4
  output :ecl_rml_thr_m, width: 4
  output :ecl_rml_thr_w, width: 4
  output :ecl_rml_xor_data_e, width: 3
  output :ecl_div_ld_inputs
  output :ecl_div_sel_div
  output :ecl_div_div64
  output :exu_ifu_cc_d, width: 8
  output :ecl_shft_extendbit_e
  output :ecl_shft_extend32bit_e_l
  output :ecl_div_zero_rs2_e
  output :ecl_div_muls_rs1_31_e_l
  output :ecl_div_yreg_data_31_g
  output :exu_tlu_va_oor_m
  output :exu_tlu_va_oor_jl_ret_m
  output :ecl_rml_kill_e
  output :ecl_rml_kill_w
  output :ecl_byp_sel_ecc_m
  output :exu_tlu_ttype_m, width: 9
  output :exu_tlu_ttype_vld_m
  output :exu_tlu_ue_trap_m
  output :exu_tlu_misalign_addr_jmpl_rtn_m
  output :exu_lsu_priority_trap_m
  output :ecl_div_mul_wen
  output :ecl_div_muls
  output :ecl_rml_early_flush_w
  output :ecl_rml_inst_vld_w
  output :ecl_alu_casa_e
  input :tlu_exu_cwpccr_update_m
  input :tlu_exu_ccr_m, width: 8
  input :sehold
  input :rst_tri_en
  input :rml_ecl_wstate_d, width: 6
  input :rml_ecl_swap_done, width: 4
  input :rml_ecl_rmlop_done_e
  input :rml_ecl_otherwin_d, width: 3
  input :rml_ecl_kill_m
  input :rml_ecl_gl_e, width: 2
  input :rml_ecl_cwp_d, width: 3
  input :rml_ecl_cleanwin_d, width: 3
  input :rml_ecl_cansave_d, width: 3
  input :rml_ecl_canrestore_d, width: 3
  input :mul_exu_ack
  input :lsu_exu_ldst_miss_g2
  input :ifu_tlu_wsr_inst_d
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_exu_return_d
  input :ifu_exu_muldivop_d, width: 5
  input :ifu_exu_inst_vld_w
  input :ifu_exu_inst_vld_e
  input :ifu_exu_inj_irferr
  input :ifu_exu_ecc_mask, width: 8
  input :ifu_exu_disable_ce_e
  input :ecc_ecl_rs3_ue
  input :ecc_ecl_rs3_ce
  input :ecc_ecl_rs2_ue
  input :ecc_ecl_rs2_ce
  input :ecc_ecl_rs1_ue
  input :ecc_ecl_rs1_ce
  input :div_ecl_xin_msb_l
  input :div_ecl_x_msb
  input :div_ecl_upper32_equal
  input :div_ecl_low32_nonzero
  input :div_ecl_gencc_in_msb_l
  input :div_ecl_gencc_in_31
  input :div_ecl_dividend_msb
  input :div_ecl_detect_zero_low
  input :div_ecl_detect_zero_high
  input :div_ecl_d_msb
  input :div_ecl_d_62
  input :div_ecl_cout64
  input :div_ecl_cout32
  input :div_ecl_adder_out_31
  input :byp_ecl_wrccr_data_w, width: 8
  input :rclk
  input :se
  input :si
  input :grst_l
  input :arst_l
  input :ifu_exu_dbrinst_d
  input :ifu_exu_aluop_d, width: 3
  input :ifu_exu_shiftop_d, width: 3
  input :ifu_exu_invert_d
  input :ifu_exu_usecin_d
  input :ifu_exu_enshift_d
  input :byp_ecl_rs2_3_0_e, width: 4
  input :byp_ecl_rs1_2_0_e, width: 3
  input :byp_ecl_rd_data_3lsb_m, width: 3
  input :ifu_exu_use_rsr_e_l
  input :ifu_exu_rd_exusr_e
  input :ifu_exu_rd_ifusr_e
  input :ifu_exu_rd_ffusr_e
  input :ifu_exu_rs1_vld_d
  input :ifu_exu_rs2_vld_d
  input :ifu_exu_rs3e_vld_d
  input :ifu_exu_rs3o_vld_d
  input :ifu_exu_dontmv_regz0_e
  input :ifu_exu_dontmv_regz1_e
  input :ifu_exu_rd_d, width: 5
  input :ifu_exu_tid_s2, width: 2
  input :ifu_exu_kill_e
  input :ifu_exu_wen_d
  input :ifu_exu_ialign_d
  input :exu_ifu_regz_e
  input :alu_ecl_add_n64_e
  input :alu_ecl_add_n32_e
  input :alu_ecl_log_n64_e
  input :alu_ecl_log_n32_e
  input :alu_ecl_zhigh_e
  input :alu_ecl_zlow_e
  input :ifu_exu_setcc_d
  input :lsu_exu_dfill_vld_g
  input :lsu_exu_rd_m, width: 5
  input :lsu_exu_thr_m, width: 2
  input :lsu_exu_ldxa_m
  input :byp_ecl_rs1_31_e
  input :byp_ecl_rs2_31_e
  input :byp_ecl_rs1_63_e
  input :alu_ecl_cout64_e_l
  input :alu_ecl_cout32_e
  input :alu_ecl_adder_out_63_e
  input :alu_ecl_adder_out_31_e
  input :alu_ecl_adderin2_63_e
  input :alu_ecl_adderin2_31_e
  input :ifu_exu_rs1_s, width: 5
  input :ifu_exu_rs2_s, width: 5
  input :ifu_exu_rs3_s, width: 5
  input :ifu_exu_tagop_d
  input :ifu_exu_tv_d
  input :ifu_exu_muls_d
  input :div_ecl_yreg_0_l, width: 4
  input :alu_ecl_mem_addr_invalid_e_l
  input :ifu_exu_range_check_jlret_d
  input :ifu_exu_range_check_other_d
  input :ifu_exu_addr_mask_d
  input :ifu_exu_save_d
  input :ifu_exu_restore_d
  input :ifu_exu_casa_d
  input :rml_ecl_clean_window_e
  input :rml_ecl_fill_e
  input :rml_ecl_other_e
  input :rml_ecl_wtype_e, width: 3
  input :ifu_exu_tcc_e
  input :alu_ecl_adder_out_7_0_e, width: 8
  input :ifu_exu_useimm_d
  input :ifu_exu_nceen_e
  input :ifu_tlu_flush_m
  input :ifu_exu_ttype_vld_m
  input :tlu_exu_priv_trap_m
  input :tlu_exu_pic_onebelow_m
  input :tlu_exu_pic_twobelow_m
  input :lsu_exu_flush_pipe_w
  input :ifu_exu_sethi_inst_d
  input :lsu_exu_st_dtlb_perr_g

  wire :bypass_m
  wire :bypass_w
  wire :divcntl_ccr_cc_w2, width: 8
  wire :divcntl_wb_req_g
  wire :eccctl_wb_rd_m, width: 5
  wire :ecl_div_signed_div
  wire :mdqctl_divcntl_input_vld
  wire :mdqctl_divcntl_muldone
  wire :mdqctl_divcntl_reset_div
  wire :mdqctl_wb_divrd_g, width: 5
  wire :mdqctl_wb_divsetcc_g
  wire :mdqctl_wb_divthr_g, width: 2
  wire :mdqctl_wb_mulrd_g, width: 5
  wire :mdqctl_wb_mulsetcc_g
  wire :mdqctl_wb_multhr_g, width: 2
  wire :mdqctl_wb_yreg_shift_g
  wire :mdqctl_wb_yreg_wen_g
  wire :wb_byplog_rd_g2, width: 5
  wire :wb_byplog_rd_w2, width: 5
  wire :wb_byplog_tid_w2, width: 2
  wire :wb_byplog_wen_g2
  wire :wb_byplog_wen_w2
  wire :wb_ccr_setcc_g
  wire :wb_ccr_wrccr_w
  wire :wb_divcntl_ack_g
  wire :wb_e
  wire :wb_eccctl_spec_wen_next
  wire :clk
  wire :reset
  wire :ecl_reset_l
  wire :ldxa_g
  wire :rs1_vld_e
  wire :rs2_vld_e
  wire :std_d
  wire :std_e
  wire :rs3_vld_d
  wire :rs3_vld_e
  wire :cancel_rs3_ecc_e
  wire :ifu_exu_rs1_d, width: 5
  wire :ifu_exu_rs2_d, width: 5
  wire :ifu_exu_rs3_d, width: 5
  wire :ifu_exu_aluop_e, width: 3
  wire :shiftop_d, width: 3
  wire :shiftop_e, width: 3
  wire :enshift_e
  wire :sel_sum_d
  wire :sel_sum_e
  wire :sub_e
  wire :shft_sext_e
  wire :is_logic_e
  wire :dont_move_e
  wire :sethi_e
  wire :rd_e, width: 5
  wire :rd_m, width: 5
  wire :ecl_irf_rd_w, width: 5
  wire :tid_d, width: 2
  wire :thr_d, width: 4
  wire :tid_e, width: 2
  wire :tid_m, width: 2
  wire :tid_w, width: 2
  wire :tid_w1, width: 2
  wire :ecl_irf_tid_w, width: 2
  wire :thr_m, width: 4
  wire :extend64bit
  wire :c_used_d
  wire :adder_xcc, width: 2
  wire :adder_icc, width: 2
  wire :cc_e_3
  wire :cc_e_1
  wire :alu_xcc_e, width: 4
  wire :alu_icc_e, width: 4
  wire :ialign_e
  wire :ialign_m
  wire :ifu_exu_tv_e
  wire :ifu_exu_tagop_e
  wire :tag_overflow
  wire :tag_overflow_trap_e
  wire :ifu_exu_range_check_jlret_e
  wire :ifu_exu_range_check_other_e
  wire :addr_mask_e
  wire :valid_range_check_jlret_e
  wire :ifu_exu_range_check_jlret_m
  wire :ifu_exu_range_check_other_m
  wire :alu_ecl_mem_addr_invalid_m_l
  wire :misalign_addr_e
  wire :muls_rs1_31_m_l
  wire :rs2_data_31_m
  wire :save_e
  wire :restore_e
  wire :real_rd_e, width: 5
  wire :ifu_tlu_flush_w
  wire :flush_w
  wire :flush_w1
  wire :part_early_flush_m
  wire :part_early_flush_w
  wire :pic_trap_m
  wire :inst_vld_w1
  wire :tlu_priv_trap_w
  wire :early_flush_w
  wire :thr_match_ew
  wire :thr_match_mw1
  wire :thr_match_mw
  wire :thr_match_sd
  wire :thr_match_de
  wire :thr_match_se
  wire :thr_match_dm
  wire :ld_thr_match_sm
  wire :ld_thr_match_dg
  wire :ld_thr_match_sg
  wire :ld_thr_match_dg2
  wire :ecl_exu_kill_m
  wire :kill_rml_m
  wire :kill_rml_w
  wire :perr_store_next, width: 4
  wire :perr_store, width: 4
  wire :perr_kill, width: 4
  wire :ld_rd_g, width: 5
  wire :ld_tid_g, width: 2
  wire :read_yreg_e
  wire :read_ffusr_e
  wire :read_tlusr_e
  wire :read_ffusr_m
  wire :read_tlusr_m
  wire :ue_trap_m
  wire :early1_ttype_e, width: 9
  wire :early2_ttype_e, width: 9
  wire :early_ttype_m, width: 9
  wire :early_ttype_vld_e
  wire :early_ttype_vld_m
  wire :pick_not_aligned
  wire :pick_tcc
  wire :pick_normal_ttype
  wire :fill_trap_e
  wire :fill_trap_m
  wire :next_yreg_data_31
  wire :muls_e
  wire :zero_rs2_d
  wire :div_e
  wire :div_zero_m
  wire :ifu_exu_rs1_e, width: 5
  wire :ifu_exu_rs1_m, width: 5
  wire :ifu_exu_rs2_e, width: 5
  wire :ifu_exu_rs2_m, width: 5
  wire :ifu_exu_rs3_e, width: 5
  wire :ifu_exu_rs3_m, width: 5
  wire :div_ecl_yreg_0, width: 4
  wire :div_ecl_yreg_0_d
  wire :perr_store_w, width: 4
  wire :perr_clear_w, width: 4
  wire :perr_kill_m
  wire :rstff_si
  wire :dff_rs1_s2d_q, width: 5
  wire :dff_rs1_s2d_si, width: 5
  wire :dff_rs2_s2d_q, width: 5
  wire :dff_rs2_s2d_si, width: 5
  wire :dff_rs3_s2d_q, width: 5
  wire :dff_rs3_s2d_si, width: 5
  wire :dff_rs1_d2e_q, width: 5
  wire :dff_rs1_d2e_si, width: 5
  wire :dff_rs2_d2e_q, width: 5
  wire :dff_rs2_d2e_si, width: 5
  wire :dff_rs3_d2e_q, width: 5
  wire :dff_rs3_d2e_si, width: 5
  wire :dff_rs1_e2m_q, width: 5
  wire :dff_rs1_e2m_si, width: 5
  wire :dff_rs2_e2m_q, width: 5
  wire :dff_rs2_e2m_si, width: 5
  wire :dff_rs3_e2m_q, width: 5
  wire :dff_rs3_e2m_si, width: 5
  wire :dff_ld_rd_m2g_q, width: 5
  wire :dff_ld_rd_m2g_si, width: 5
  wire :dff_ld_tid_m2g_q, width: 2
  wire :dff_ld_tid_m2g_si, width: 2
  wire :dff_aluop_d2e_q, width: 3
  wire :dff_aluop_d2e_si, width: 3
  wire :dff_shiftop_d2e_q, width: 3
  wire :dff_shiftop_d2e_si, width: 3
  wire :dff_enshift_d2e_si
  wire :dff_sel_sum_d2e_si
  wire :dff_tv_d2e_si
  wire :dff_tagop_d2e_si
  wire :dff_ialign_d2e_si
  wire :dff_ialign_e2m_si
  wire :ldxa_dff_si
  wire :sethi_d2e_si
  wire :rs1_vld_d2e_si
  wire :rs2_vld_d2e_si
  wire :rs3_vld_d2e_si
  wire :casa_d2e_si
  wire :rsr_e2m_din, width: 2
  wire :rsr_e2m_q, width: 2
  wire :rsr_e2m_si, width: 2
  wire :yreg0_mux_in0
  wire :yreg0_mux_in1
  wire :yreg0_mux_in2
  wire :yreg0_mux_in3
  wire :yreg0_mux_sel0
  wire :yreg0_mux_sel1
  wire :yreg0_mux_sel2
  wire :yreg0_mux_sel3
  wire :dff_rs1_b0_m2w_si
  wire :sub_dff_si
  wire :c_used_dff_si
  wire :dff_muls_d2e_si
  wire :zero_rs2_dff_si
  wire :cc_d2e_din, width: 2
  wire :cc_d2e_q, width: 2
  wire :cc_d2e_si, width: 2
  wire :mulsrs131_e2m_si
  wire :rs2_31_e2m_si
  wire :save_dff_si
  wire :restore_dff_si
  wire :dff_addr_mask_d2e_si
  wire :dff_mem_invalid_e2m_si
  wire :dff_misalign_addr_e2m_si
  wire :dff_range_check_jlret_d2e_si
  wire :dff_range_check_jlret_e2m_si
  wire :dff_range_check_other_d2e_si
  wire :dff_range_check_other_e2m_si
  wire :dff_rd_d2e_q, width: 5
  wire :dff_rd_d2e_si, width: 5
  wire :dff_rd_e2m_q, width: 5
  wire :dff_rd_e2m_si, width: 5
  wire :dff_rd_m2w_q, width: 5
  wire :dff_rd_m2w_si, width: 5
  wire :dff_thr_s2d_q, width: 2
  wire :dff_thr_s2d_si, width: 2
  wire :dff_tid_d2e_q, width: 2
  wire :dff_tid_d2e_si, width: 2
  wire :dff_thr_e2m_q, width: 2
  wire :dff_thr_e2m_si, width: 2
  wire :dff_tid_m2w_q, width: 2
  wire :dff_tid_m2w_si, width: 2
  wire :dff_tid_w2w1_q, width: 2
  wire :dff_tid_w2w1_si, width: 2
  wire :dff_irf_thr_m2w_q, width: 2
  wire :dff_irf_thr_m2w_si, width: 2
  wire :perr_dff_q, width: 4
  wire :perr_dff_si, width: 4
  wire :inst_vld_ww1_si
  wire :priv_trap_dff_si
  wire :early_flush_dff_si
  wire :flush_m2w_si
  wire :flush_w_dff_si
  wire :kill_rml_mw_si
  wire :thr_match_ew_dff_si
  wire :std_d2e_si
  wire :ttype_mux_dout, width: 9
  wire :ttype_mux_in1, width: 9
  wire :ttype_mux_in2, width: 9
  wire :ttype_vld_e2m_si
  wire :ttype_e2m_q, width: 9
  wire :ttype_e2m_si, width: 9
  wire :fill_e2m_si
  wire :ccr_exu_ifu_cc_d, width: 8
  wire :ccr_exu_tlu_ccr0_w, width: 8
  wire :ccr_exu_tlu_ccr1_w, width: 8
  wire :ccr_exu_tlu_ccr2_w, width: 8
  wire :ccr_exu_tlu_ccr3_w, width: 8
  wire :writeback_ecl_irf_tid_m, width: 2
  wire :writeback_ecl_irf_rd_m, width: 5
  wire :writeback_ecl_irf_rd_g, width: 5
  wire :writeback_ecl_irf_tid_g, width: 2
  wire :writeback_ecl_byp_eclpr_e, width: 8
  wire :writeback_exu_ifu_longop_done_g, width: 4
  wire :writeback_ecl_div_yreg_wen_w, width: 4
  wire :writeback_ecl_div_yreg_wen_g, width: 4
  wire :writeback_ecl_div_yreg_shift_g, width: 4
  wire :writeback_ecl_div_yreg_wen_l, width: 4
  wire :writeback_wb_byplog_rd_w2, width: 5
  wire :writeback_wb_byplog_tid_w2, width: 2
  wire :writeback_wb_byplog_rd_g2, width: 5
  wire :eccctl_eccctl_wb_rd_m, width: 5
  wire :eccctl_exu_ifu_err_reg_m, width: 8
  wire :eccctl_ecl_byp_ecc_mask_m_l, width: 8
  wire :thr_match_sd_dff_si
  wire :thr_match_se_dff_si
  wire :ld_thr_match_sm_dff_si
  wire :ld_thr_match_sg_dff_si
  wire :byplog_rs3_use_other
  wire :byplog_rs3h_use_other
  wire :byplog_rs3h_rs, width: 5
  wire :divcntl_divcntl_ccr_cc_w2, width: 8
  wire :mdqctl_mdqctl_wb_divthr_g, width: 2
  wire :mdqctl_mdqctl_wb_divrd_g, width: 5
  wire :mdqctl_mdqctl_wb_multhr_g, width: 2
  wire :mdqctl_mdqctl_wb_mulrd_g, width: 5
  wire :adder_xcc_0_0
  wire :adder_xcc_1_1
  wire :adder_icc_0_0
  wire :adder_icc_1_1
  wire :alu_xcc_e_2_2
  wire :alu_xcc_e_3_3
  wire :alu_icc_e_3_3
  wire :ecl_shft_shift4_e_0_0
  wire :ecl_shft_shift4_e_1_1
  wire :ecl_shft_shift4_e_2_2
  wire :ecl_shft_shift4_e_3_3
  wire :ecl_shft_shift1_e_0_0
  wire :ecl_shft_shift1_e_1_1
  wire :ecl_shft_shift1_e_2_2
  wire :ecl_shft_shift1_e_3_3
  wire :real_rd_e_3_0, width: 4
  wire :real_rd_e_4_4
  wire :thr_d_0_0
  wire :thr_d_1_1
  wire :thr_d_2_2
  wire :thr_d_3_3
  wire :ecl_div_thr_e_0_0
  wire :ecl_div_thr_e_1_1
  wire :ecl_div_thr_e_2_2
  wire :ecl_div_thr_e_3_3
  wire :thr_m_0_0
  wire :thr_m_1_1
  wire :thr_m_2_2
  wire :thr_m_3_3
  wire :ecl_rml_thr_w_0_0
  wire :ecl_rml_thr_w_1_1
  wire :ecl_rml_thr_w_2_2
  wire :ecl_rml_thr_w_3_3
  wire :perr_store_w_0_0
  wire :perr_store_w_1_1
  wire :perr_store_w_2_2
  wire :perr_store_w_3_3
  wire :perr_store_next_0_0
  wire :perr_store_next_1_1
  wire :perr_store_next_2_2
  wire :perr_store_next_3_3
  wire :perr_kill_0_0
  wire :perr_kill_1_1
  wire :perr_kill_2_2
  wire :perr_kill_3_3
  wire :perr_clear_w_0_0
  wire :perr_clear_w_1_1
  wire :perr_clear_w_2_2
  wire :perr_clear_w_3_3
  wire :early1_ttype_e_0_0
  wire :early1_ttype_e_1_1
  wire :early1_ttype_e_2_2
  wire :early1_ttype_e_3_3
  wire :early1_ttype_e_4_4
  wire :early1_ttype_e_5_5

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :ecl_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :dff_rs1_s2d, DffS101, SIZE: 5
  port :ifu_exu_rs1_s => [:dff_rs1_s2d, :din]
  port :clk => [:dff_rs1_s2d, :clk]
  port [:dff_rs1_s2d, :q] => :dff_rs1_s2d_q
  port :se => [:dff_rs1_s2d, :se]
  port :dff_rs1_s2d_si => [:dff_rs1_s2d, :si]

  instance :dff_rs2_s2d, DffS101, SIZE: 5
  port :ifu_exu_rs2_s => [:dff_rs2_s2d, :din]
  port :clk => [:dff_rs2_s2d, :clk]
  port [:dff_rs2_s2d, :q] => :dff_rs2_s2d_q
  port :se => [:dff_rs2_s2d, :se]
  port :dff_rs2_s2d_si => [:dff_rs2_s2d, :si]

  instance :dff_rs3_s2d, DffS101, SIZE: 5
  port :ifu_exu_rs3_s => [:dff_rs3_s2d, :din]
  port :clk => [:dff_rs3_s2d, :clk]
  port [:dff_rs3_s2d, :q] => :dff_rs3_s2d_q
  port :se => [:dff_rs3_s2d, :se]
  port :dff_rs3_s2d_si => [:dff_rs3_s2d, :si]

  instance :dff_rs1_d2e, DffS101, SIZE: 5
  port :ifu_exu_rs1_d => [:dff_rs1_d2e, :din]
  port :clk => [:dff_rs1_d2e, :clk]
  port [:dff_rs1_d2e, :q] => :dff_rs1_d2e_q
  port :se => [:dff_rs1_d2e, :se]
  port :dff_rs1_d2e_si => [:dff_rs1_d2e, :si]

  instance :dff_rs2_d2e, DffS101, SIZE: 5
  port :ifu_exu_rs2_d => [:dff_rs2_d2e, :din]
  port :clk => [:dff_rs2_d2e, :clk]
  port [:dff_rs2_d2e, :q] => :dff_rs2_d2e_q
  port :se => [:dff_rs2_d2e, :se]
  port :dff_rs2_d2e_si => [:dff_rs2_d2e, :si]

  instance :dff_rs3_d2e, DffS101, SIZE: 5
  port :ifu_exu_rs3_d => [:dff_rs3_d2e, :din]
  port :clk => [:dff_rs3_d2e, :clk]
  port [:dff_rs3_d2e, :q] => :dff_rs3_d2e_q
  port :se => [:dff_rs3_d2e, :se]
  port :dff_rs3_d2e_si => [:dff_rs3_d2e, :si]

  instance :dff_rs1_e2m, DffS101, SIZE: 5
  port :ifu_exu_rs1_e => [:dff_rs1_e2m, :din]
  port :clk => [:dff_rs1_e2m, :clk]
  port [:dff_rs1_e2m, :q] => :dff_rs1_e2m_q
  port :se => [:dff_rs1_e2m, :se]
  port :dff_rs1_e2m_si => [:dff_rs1_e2m, :si]

  instance :dff_rs2_e2m, DffS101, SIZE: 5
  port :ifu_exu_rs2_e => [:dff_rs2_e2m, :din]
  port :clk => [:dff_rs2_e2m, :clk]
  port [:dff_rs2_e2m, :q] => :dff_rs2_e2m_q
  port :se => [:dff_rs2_e2m, :se]
  port :dff_rs2_e2m_si => [:dff_rs2_e2m, :si]

  instance :dff_rs3_e2m, DffS101, SIZE: 5
  port :ifu_exu_rs3_e => [:dff_rs3_e2m, :din]
  port :clk => [:dff_rs3_e2m, :clk]
  port [:dff_rs3_e2m, :q] => :dff_rs3_e2m_q
  port :se => [:dff_rs3_e2m, :se]
  port :dff_rs3_e2m_si => [:dff_rs3_e2m, :si]

  instance :dff_ld_rd_m2g, DffS101, SIZE: 5
  port :lsu_exu_rd_m => [:dff_ld_rd_m2g, :din]
  port :clk => [:dff_ld_rd_m2g, :clk]
  port [:dff_ld_rd_m2g, :q] => :dff_ld_rd_m2g_q
  port :se => [:dff_ld_rd_m2g, :se]
  port :dff_ld_rd_m2g_si => [:dff_ld_rd_m2g, :si]

  instance :dff_ld_tid_m2g, DffS76, SIZE: 2
  port :lsu_exu_thr_m => [:dff_ld_tid_m2g, :din]
  port :clk => [:dff_ld_tid_m2g, :clk]
  port [:dff_ld_tid_m2g, :q] => :dff_ld_tid_m2g_q
  port :se => [:dff_ld_tid_m2g, :se]
  port :dff_ld_tid_m2g_si => [:dff_ld_tid_m2g, :si]

  instance :dff_aluop_d2e, DffS67, SIZE: 3
  port :ifu_exu_aluop_d => [:dff_aluop_d2e, :din]
  port :clk => [:dff_aluop_d2e, :clk]
  port [:dff_aluop_d2e, :q] => :dff_aluop_d2e_q
  port :se => [:dff_aluop_d2e, :se]
  port :dff_aluop_d2e_si => [:dff_aluop_d2e, :si]

  instance :dff_shiftop_d2e, DffS67, SIZE: 3
  port :shiftop_d => [:dff_shiftop_d2e, :din]
  port :clk => [:dff_shiftop_d2e, :clk]
  port [:dff_shiftop_d2e, :q] => :dff_shiftop_d2e_q
  port :se => [:dff_shiftop_d2e, :se]
  port :dff_shiftop_d2e_si => [:dff_shiftop_d2e, :si]

  instance :dff_enshift_d2e, DffS0, SIZE: 1
  port :ifu_exu_enshift_d => [:dff_enshift_d2e, :din]
  port :clk => [:dff_enshift_d2e, :clk]
  port [:dff_enshift_d2e, :q] => :enshift_e
  port :se => [:dff_enshift_d2e, :se]
  port :dff_enshift_d2e_si => [:dff_enshift_d2e, :si]

  instance :dff_sel_sum_d2e, DffS0, SIZE: 1
  port :sel_sum_d => [:dff_sel_sum_d2e, :din]
  port :clk => [:dff_sel_sum_d2e, :clk]
  port [:dff_sel_sum_d2e, :q] => :sel_sum_e
  port :se => [:dff_sel_sum_d2e, :se]
  port :dff_sel_sum_d2e_si => [:dff_sel_sum_d2e, :si]

  instance :dff_tv_d2e, DffS0, SIZE: 1
  port :ifu_exu_tv_d => [:dff_tv_d2e, :din]
  port :clk => [:dff_tv_d2e, :clk]
  port [:dff_tv_d2e, :q] => :ifu_exu_tv_e
  port :se => [:dff_tv_d2e, :se]
  port :dff_tv_d2e_si => [:dff_tv_d2e, :si]

  instance :dff_tagop_d2e, DffS0, SIZE: 1
  port :ifu_exu_tagop_d => [:dff_tagop_d2e, :din]
  port :clk => [:dff_tagop_d2e, :clk]
  port [:dff_tagop_d2e, :q] => :ifu_exu_tagop_e
  port :se => [:dff_tagop_d2e, :se]
  port :dff_tagop_d2e_si => [:dff_tagop_d2e, :si]

  instance :dff_ialign_d2e, DffS0, SIZE: 1
  port :ifu_exu_ialign_d => [:dff_ialign_d2e, :din]
  port :clk => [:dff_ialign_d2e, :clk]
  port [:dff_ialign_d2e, :q] => :ialign_e
  port :se => [:dff_ialign_d2e, :se]
  port :dff_ialign_d2e_si => [:dff_ialign_d2e, :si]

  instance :dff_ialign_e2m, DffS0, SIZE: 1
  port :ialign_e => [:dff_ialign_e2m, :din]
  port :clk => [:dff_ialign_e2m, :clk]
  port [:dff_ialign_e2m, :q] => :ialign_m
  port :se => [:dff_ialign_e2m, :se]
  port :dff_ialign_e2m_si => [:dff_ialign_e2m, :si]

  instance :ldxa_dff, DffS0, SIZE: 1
  port :lsu_exu_ldxa_m => [:ldxa_dff, :din]
  port :clk => [:ldxa_dff, :clk]
  port [:ldxa_dff, :q] => :ldxa_g
  port :se => [:ldxa_dff, :se]
  port :ldxa_dff_si => [:ldxa_dff, :si]

  instance :sethi_d2e, DffS0, SIZE: 1
  port :ifu_exu_sethi_inst_d => [:sethi_d2e, :din]
  port :clk => [:sethi_d2e, :clk]
  port [:sethi_d2e, :q] => :sethi_e
  port :se => [:sethi_d2e, :se]
  port :sethi_d2e_si => [:sethi_d2e, :si]

  instance :rs1_vld_d2e, DffS0, SIZE: 1
  port :ifu_exu_rs1_vld_d => [:rs1_vld_d2e, :din]
  port :clk => [:rs1_vld_d2e, :clk]
  port [:rs1_vld_d2e, :q] => :rs1_vld_e
  port :se => [:rs1_vld_d2e, :se]
  port :rs1_vld_d2e_si => [:rs1_vld_d2e, :si]

  instance :rs2_vld_d2e, DffS0, SIZE: 1
  port :ifu_exu_rs2_vld_d => [:rs2_vld_d2e, :din]
  port :clk => [:rs2_vld_d2e, :clk]
  port [:rs2_vld_d2e, :q] => :rs2_vld_e
  port :se => [:rs2_vld_d2e, :se]
  port :rs2_vld_d2e_si => [:rs2_vld_d2e, :si]

  instance :rs3_vld_d2e, DffS0, SIZE: 1
  port :rs3_vld_d => [:rs3_vld_d2e, :din]
  port :clk => [:rs3_vld_d2e, :clk]
  port [:rs3_vld_d2e, :q] => :rs3_vld_e
  port :se => [:rs3_vld_d2e, :se]
  port :rs3_vld_d2e_si => [:rs3_vld_d2e, :si]

  instance :casa_d2e, DffS0, SIZE: 1
  port :ifu_exu_casa_d => [:casa_d2e, :din]
  port :clk => [:casa_d2e, :clk]
  port [:casa_d2e, :q] => :ecl_alu_casa_e
  port :se => [:casa_d2e, :se]
  port :casa_d2e_si => [:casa_d2e, :si]

  instance :rsr_e2m, DffS76, SIZE: 2
  port :rsr_e2m_din => [:rsr_e2m, :din]
  port :clk => [:rsr_e2m, :clk]
  port [:rsr_e2m, :q] => :rsr_e2m_q
  port :se => [:rsr_e2m, :se]
  port :rsr_e2m_si => [:rsr_e2m, :si]

  instance :yreg0_mux, Mux4ds272, SIZE: 1
  port [:yreg0_mux, :dout] => :div_ecl_yreg_0_d
  port :yreg0_mux_in0 => [:yreg0_mux, :in0]
  port :yreg0_mux_in1 => [:yreg0_mux, :in1]
  port :yreg0_mux_in2 => [:yreg0_mux, :in2]
  port :yreg0_mux_in3 => [:yreg0_mux, :in3]
  port :yreg0_mux_sel0 => [:yreg0_mux, :sel0]
  port :yreg0_mux_sel1 => [:yreg0_mux, :sel1]
  port :yreg0_mux_sel2 => [:yreg0_mux, :sel2]
  port :yreg0_mux_sel3 => [:yreg0_mux, :sel3]

  instance :dff_rs1_b0_m2w, DffS0, SIZE: 1
  port :next_yreg_data_31 => [:dff_rs1_b0_m2w, :din]
  port :clk => [:dff_rs1_b0_m2w, :clk]
  port [:dff_rs1_b0_m2w, :q] => :ecl_div_yreg_data_31_g
  port :se => [:dff_rs1_b0_m2w, :se]
  port :dff_rs1_b0_m2w_si => [:dff_rs1_b0_m2w, :si]

  instance :sub_dff, DffS0, SIZE: 1
  port :ifu_exu_invert_d => [:sub_dff, :din]
  port :clk => [:sub_dff, :clk]
  port [:sub_dff, :q] => :sub_e
  port :se => [:sub_dff, :se]
  port :sub_dff_si => [:sub_dff, :si]

  instance :c_used_dff, DffS0, SIZE: 1
  port :c_used_d => [:c_used_dff, :din]
  port :clk => [:c_used_dff, :clk]
  port [:c_used_dff, :q] => :ecl_alu_cin_e
  port :se => [:c_used_dff, :se]
  port :c_used_dff_si => [:c_used_dff, :si]

  instance :dff_muls_d2e, DffS0, SIZE: 1
  port :ifu_exu_muls_d => [:dff_muls_d2e, :din]
  port :clk => [:dff_muls_d2e, :clk]
  port [:dff_muls_d2e, :q] => :muls_e
  port :se => [:dff_muls_d2e, :se]
  port :dff_muls_d2e_si => [:dff_muls_d2e, :si]

  instance :zero_rs2_dff, DffS0, SIZE: 1
  port :zero_rs2_d => [:zero_rs2_dff, :din]
  port :clk => [:zero_rs2_dff, :clk]
  port [:zero_rs2_dff, :q] => :ecl_div_zero_rs2_e
  port :se => [:zero_rs2_dff, :se]
  port :zero_rs2_dff_si => [:zero_rs2_dff, :si]

  instance :cc_d2e, DffS76, SIZE: 2
  port :cc_d2e_din => [:cc_d2e, :din]
  port :clk => [:cc_d2e, :clk]
  port [:cc_d2e, :q] => :cc_d2e_q
  port :se => [:cc_d2e, :se]
  port :cc_d2e_si => [:cc_d2e, :si]

  instance :mulsrs131_e2m, DffS0, SIZE: 1
  port :ecl_div_muls_rs1_31_e_l => [:mulsrs131_e2m, :din]
  port :clk => [:mulsrs131_e2m, :clk]
  port [:mulsrs131_e2m, :q] => :muls_rs1_31_m_l
  port :se => [:mulsrs131_e2m, :se]
  port :mulsrs131_e2m_si => [:mulsrs131_e2m, :si]

  instance :rs2_31_e2m, DffS0, SIZE: 1
  port :byp_ecl_rs2_31_e => [:rs2_31_e2m, :din]
  port :clk => [:rs2_31_e2m, :clk]
  port [:rs2_31_e2m, :q] => :rs2_data_31_m
  port :se => [:rs2_31_e2m, :se]
  port :rs2_31_e2m_si => [:rs2_31_e2m, :si]

  instance :save_dff, DffS0, SIZE: 1
  port :ifu_exu_save_d => [:save_dff, :din]
  port :clk => [:save_dff, :clk]
  port [:save_dff, :q] => :save_e
  port :se => [:save_dff, :se]
  port :save_dff_si => [:save_dff, :si]

  instance :restore_dff, DffS0, SIZE: 1
  port :ifu_exu_restore_d => [:restore_dff, :din]
  port :clk => [:restore_dff, :clk]
  port [:restore_dff, :q] => :restore_e
  port :se => [:restore_dff, :se]
  port :restore_dff_si => [:restore_dff, :si]

  instance :dff_addr_mask_d2e, DffS0, SIZE: 1
  port :ifu_exu_addr_mask_d => [:dff_addr_mask_d2e, :din]
  port :clk => [:dff_addr_mask_d2e, :clk]
  port [:dff_addr_mask_d2e, :q] => :addr_mask_e
  port :se => [:dff_addr_mask_d2e, :se]
  port :dff_addr_mask_d2e_si => [:dff_addr_mask_d2e, :si]

  instance :dff_mem_invalid_e2m, DffS0, SIZE: 1
  port :alu_ecl_mem_addr_invalid_e_l => [:dff_mem_invalid_e2m, :din]
  port :clk => [:dff_mem_invalid_e2m, :clk]
  port [:dff_mem_invalid_e2m, :q] => :alu_ecl_mem_addr_invalid_m_l
  port :se => [:dff_mem_invalid_e2m, :se]
  port :dff_mem_invalid_e2m_si => [:dff_mem_invalid_e2m, :si]

  instance :dff_misalign_addr_e2m, DffS0, SIZE: 1
  port :misalign_addr_e => [:dff_misalign_addr_e2m, :din]
  port :clk => [:dff_misalign_addr_e2m, :clk]
  port [:dff_misalign_addr_e2m, :q] => :exu_tlu_misalign_addr_jmpl_rtn_m
  port :se => [:dff_misalign_addr_e2m, :se]
  port :dff_misalign_addr_e2m_si => [:dff_misalign_addr_e2m, :si]

  instance :dff_range_check_jlret_d2e, DffS0, SIZE: 1
  port :ifu_exu_range_check_jlret_d => [:dff_range_check_jlret_d2e, :din]
  port :clk => [:dff_range_check_jlret_d2e, :clk]
  port [:dff_range_check_jlret_d2e, :q] => :ifu_exu_range_check_jlret_e
  port :se => [:dff_range_check_jlret_d2e, :se]
  port :dff_range_check_jlret_d2e_si => [:dff_range_check_jlret_d2e, :si]

  instance :dff_range_check_jlret_e2m, DffS0, SIZE: 1
  port :valid_range_check_jlret_e => [:dff_range_check_jlret_e2m, :din]
  port :clk => [:dff_range_check_jlret_e2m, :clk]
  port [:dff_range_check_jlret_e2m, :q] => :ifu_exu_range_check_jlret_m
  port :se => [:dff_range_check_jlret_e2m, :se]
  port :dff_range_check_jlret_e2m_si => [:dff_range_check_jlret_e2m, :si]

  instance :dff_range_check_other_d2e, DffS0, SIZE: 1
  port :ifu_exu_range_check_other_d => [:dff_range_check_other_d2e, :din]
  port :clk => [:dff_range_check_other_d2e, :clk]
  port [:dff_range_check_other_d2e, :q] => :ifu_exu_range_check_other_e
  port :se => [:dff_range_check_other_d2e, :se]
  port :dff_range_check_other_d2e_si => [:dff_range_check_other_d2e, :si]

  instance :dff_range_check_other_e2m, DffS0, SIZE: 1
  port :ifu_exu_range_check_other_e => [:dff_range_check_other_e2m, :din]
  port :clk => [:dff_range_check_other_e2m, :clk]
  port [:dff_range_check_other_e2m, :q] => :ifu_exu_range_check_other_m
  port :se => [:dff_range_check_other_e2m, :se]
  port :dff_range_check_other_e2m_si => [:dff_range_check_other_e2m, :si]

  instance :dff_rd_d2e, DffS101, SIZE: 5
  port :ifu_exu_rd_d => [:dff_rd_d2e, :din]
  port :clk => [:dff_rd_d2e, :clk]
  port [:dff_rd_d2e, :q] => :dff_rd_d2e_q
  port :se => [:dff_rd_d2e, :se]
  port :dff_rd_d2e_si => [:dff_rd_d2e, :si]

  instance :dff_rd_e2m, DffS101, SIZE: 5
  port :real_rd_e => [:dff_rd_e2m, :din]
  port :clk => [:dff_rd_e2m, :clk]
  port [:dff_rd_e2m, :q] => :dff_rd_e2m_q
  port :se => [:dff_rd_e2m, :se]
  port :dff_rd_e2m_si => [:dff_rd_e2m, :si]

  instance :dff_rd_m2w, DffS101, SIZE: 5
  port :ecl_irf_rd_m => [:dff_rd_m2w, :din]
  port :clk => [:dff_rd_m2w, :clk]
  port [:dff_rd_m2w, :q] => :dff_rd_m2w_q
  port :se => [:dff_rd_m2w, :se]
  port :dff_rd_m2w_si => [:dff_rd_m2w, :si]

  instance :dff_thr_s2d, DffS76, SIZE: 2
  port :ifu_exu_tid_s2 => [:dff_thr_s2d, :din]
  port :clk => [:dff_thr_s2d, :clk]
  port [:dff_thr_s2d, :q] => :dff_thr_s2d_q
  port :se => [:dff_thr_s2d, :se]
  port :dff_thr_s2d_si => [:dff_thr_s2d, :si]

  instance :dff_tid_d2e, DffS76, SIZE: 2
  port :tid_d => [:dff_tid_d2e, :din]
  port :clk => [:dff_tid_d2e, :clk]
  port [:dff_tid_d2e, :q] => :dff_tid_d2e_q
  port :se => [:dff_tid_d2e, :se]
  port :dff_tid_d2e_si => [:dff_tid_d2e, :si]

  instance :dff_thr_e2m, DffS76, SIZE: 2
  port :tid_e => [:dff_thr_e2m, :din]
  port :clk => [:dff_thr_e2m, :clk]
  port [:dff_thr_e2m, :q] => :dff_thr_e2m_q
  port :se => [:dff_thr_e2m, :se]
  port :dff_thr_e2m_si => [:dff_thr_e2m, :si]

  instance :dff_tid_m2w, DffS76, SIZE: 2
  port :tid_m => [:dff_tid_m2w, :din]
  port :clk => [:dff_tid_m2w, :clk]
  port [:dff_tid_m2w, :q] => :dff_tid_m2w_q
  port :se => [:dff_tid_m2w, :se]
  port :dff_tid_m2w_si => [:dff_tid_m2w, :si]

  instance :dff_tid_w2w1, DffS76, SIZE: 2
  port :tid_w => [:dff_tid_w2w1, :din]
  port :clk => [:dff_tid_w2w1, :clk]
  port [:dff_tid_w2w1, :q] => :dff_tid_w2w1_q
  port :se => [:dff_tid_w2w1, :se]
  port :dff_tid_w2w1_si => [:dff_tid_w2w1, :si]

  instance :dff_irf_thr_m2w, DffS76, SIZE: 2
  port :ecl_irf_tid_m => [:dff_irf_thr_m2w, :din]
  port :clk => [:dff_irf_thr_m2w, :clk]
  port [:dff_irf_thr_m2w, :q] => :dff_irf_thr_m2w_q
  port :se => [:dff_irf_thr_m2w, :se]
  port :dff_irf_thr_m2w_si => [:dff_irf_thr_m2w, :si]

  instance :perr_dff, DffrS247, SIZE: 4
  port :perr_store_next => [:perr_dff, :din]
  port :clk => [:perr_dff, :clk]
  port :reset => [:perr_dff, :rst]
  port [:perr_dff, :q] => :perr_dff_q
  port :se => [:perr_dff, :se]
  port :perr_dff_si => [:perr_dff, :si]

  instance :inst_vld_ww1, DffS0, SIZE: 1
  port :ifu_exu_inst_vld_w => [:inst_vld_ww1, :din]
  port :clk => [:inst_vld_ww1, :clk]
  port [:inst_vld_ww1, :q] => :inst_vld_w1
  port :se => [:inst_vld_ww1, :se]
  port :inst_vld_ww1_si => [:inst_vld_ww1, :si]

  instance :priv_trap_dff, DffS0, SIZE: 1
  port :tlu_exu_priv_trap_m => [:priv_trap_dff, :din]
  port :clk => [:priv_trap_dff, :clk]
  port [:priv_trap_dff, :q] => :tlu_priv_trap_w
  port :se => [:priv_trap_dff, :se]
  port :priv_trap_dff_si => [:priv_trap_dff, :si]

  instance :early_flush_dff, DffS0, SIZE: 1
  port :part_early_flush_m => [:early_flush_dff, :din]
  port :clk => [:early_flush_dff, :clk]
  port [:early_flush_dff, :q] => :part_early_flush_w
  port :se => [:early_flush_dff, :se]
  port :early_flush_dff_si => [:early_flush_dff, :si]

  instance :flush_m2w, DffS0, SIZE: 1
  port :ifu_tlu_flush_m => [:flush_m2w, :din]
  port :clk => [:flush_m2w, :clk]
  port [:flush_m2w, :q] => :ifu_tlu_flush_w
  port :se => [:flush_m2w, :se]
  port :flush_m2w_si => [:flush_m2w, :si]

  instance :flush_w_dff, DffS0, SIZE: 1
  port :flush_w => [:flush_w_dff, :din]
  port :clk => [:flush_w_dff, :clk]
  port [:flush_w_dff, :q] => :flush_w1
  port :se => [:flush_w_dff, :se]
  port :flush_w_dff_si => [:flush_w_dff, :si]

  instance :kill_rml_mw, DffS0, SIZE: 1
  port :kill_rml_m => [:kill_rml_mw, :din]
  port :clk => [:kill_rml_mw, :clk]
  port [:kill_rml_mw, :q] => :kill_rml_w
  port :se => [:kill_rml_mw, :se]
  port :kill_rml_mw_si => [:kill_rml_mw, :si]

  instance :thr_match_ew_dff, DffS0, SIZE: 1
  port :thr_match_ew => [:thr_match_ew_dff, :din]
  port :clk => [:thr_match_ew_dff, :clk]
  port [:thr_match_ew_dff, :q] => :thr_match_mw1
  port :se => [:thr_match_ew_dff, :se]
  port :thr_match_ew_dff_si => [:thr_match_ew_dff, :si]

  instance :std_d2e, DffS0, SIZE: 1
  port :std_d => [:std_d2e, :din]
  port :clk => [:std_d2e, :clk]
  port [:std_d2e, :q] => :std_e
  port :se => [:std_d2e, :se]
  port :std_d2e_si => [:std_d2e, :si]

  instance :ttype_mux, Mux3ds341, SIZE: 9
  port [:ttype_mux, :dout] => :ttype_mux_dout
  port :early1_ttype_e => [:ttype_mux, :in0]
  port :ttype_mux_in1 => [:ttype_mux, :in1]
  port :ttype_mux_in2 => [:ttype_mux, :in2]
  port :pick_normal_ttype => [:ttype_mux, :sel0]
  port :pick_tcc => [:ttype_mux, :sel1]
  port :pick_not_aligned => [:ttype_mux, :sel2]

  instance :ttype_vld_e2m, DffS0, SIZE: 1
  port :early_ttype_vld_e => [:ttype_vld_e2m, :din]
  port :clk => [:ttype_vld_e2m, :clk]
  port [:ttype_vld_e2m, :q] => :early_ttype_vld_m
  port :se => [:ttype_vld_e2m, :se]
  port :ttype_vld_e2m_si => [:ttype_vld_e2m, :si]

  instance :ttype_e2m, DffS82, SIZE: 9
  port :early2_ttype_e => [:ttype_e2m, :din]
  port :clk => [:ttype_e2m, :clk]
  port [:ttype_e2m, :q] => :ttype_e2m_q
  port :se => [:ttype_e2m, :se]
  port :ttype_e2m_si => [:ttype_e2m, :si]

  instance :fill_e2m, DffS0, SIZE: 1
  port :fill_trap_e => [:fill_e2m, :din]
  port :clk => [:fill_e2m, :clk]
  port [:fill_e2m, :q] => :fill_trap_m
  port :se => [:fill_e2m, :se]
  port :fill_e2m_si => [:fill_e2m, :si]

  instance :ccr, SparcExuEclccr
  port [:ccr, :exu_ifu_cc_d] => :ccr_exu_ifu_cc_d
  port [:ccr, :exu_tlu_ccr0_w] => :ccr_exu_tlu_ccr0_w
  port [:ccr, :exu_tlu_ccr1_w] => :ccr_exu_tlu_ccr1_w
  port [:ccr, :exu_tlu_ccr2_w] => :ccr_exu_tlu_ccr2_w
  port [:ccr, :exu_tlu_ccr3_w] => :ccr_exu_tlu_ccr3_w
  port :clk => [:ccr, :clk]
  port :se => [:ccr, :se]
  port :alu_xcc_e => [:ccr, :alu_xcc_e]
  port :alu_icc_e => [:ccr, :alu_icc_e]
  port :tid_d => [:ccr, :tid_d]
  port :thr_d => [:ccr, :thrdec_d]
  port :thr_match_dm => [:ccr, :thr_match_dm]
  port :thr_match_de => [:ccr, :thr_match_de]
  port :tid_w => [:ccr, :tid_w]
  port :ecl_rml_thr_w => [:ccr, :thr_w]
  port :ifu_exu_kill_e => [:ccr, :ifu_exu_kill_e]
  port :ifu_exu_setcc_d => [:ccr, :ifu_exu_setcc_d]
  port :byp_ecl_wrccr_data_w => [:ccr, :byp_ecl_wrccr_data_w]
  port :wb_ccr_wrccr_w => [:ccr, :wb_ccr_wrccr_w]
  port :wb_ccr_setcc_g => [:ccr, :wb_ccr_setcc_g]
  port :divcntl_ccr_cc_w2 => [:ccr, :divcntl_ccr_cc_w2]
  port :ecl_irf_tid_g => [:ccr, :wb_ccr_thr_g]
  port :tlu_exu_cwpccr_update_m => [:ccr, :tlu_exu_cwpccr_update_m]
  port :tlu_exu_ccr_m => [:ccr, :tlu_exu_ccr_m]
  port :ifu_exu_inst_vld_w => [:ccr, :ifu_exu_inst_vld_w]
  port :ifu_tlu_flush_w => [:ccr, :ifu_tlu_flush_w]
  port :early_flush_w => [:ccr, :early_flush_w]

  instance :writeback, SparcExuEclWb
  port [:writeback, :wb_ccr_wrccr_w] => :wb_ccr_wrccr_w
  port [:writeback, :ecl_rml_cwp_wen_e] => :ecl_rml_cwp_wen_e
  port [:writeback, :ecl_rml_cansave_wen_w] => :ecl_rml_cansave_wen_w
  port [:writeback, :ecl_rml_canrestore_wen_w] => :ecl_rml_canrestore_wen_w
  port [:writeback, :ecl_rml_otherwin_wen_w] => :ecl_rml_otherwin_wen_w
  port [:writeback, :ecl_rml_wstate_wen_w] => :ecl_rml_wstate_wen_w
  port [:writeback, :ecl_rml_cleanwin_wen_w] => :ecl_rml_cleanwin_wen_w
  port [:writeback, :ecl_byp_sel_load_m] => :ecl_byp_sel_load_m
  port [:writeback, :ecl_byp_sel_restore_m] => :ecl_byp_sel_restore_m
  port [:writeback, :ecl_byp_sel_pipe_m] => :ecl_byp_sel_pipe_m
  port [:writeback, :ecl_byp_restore_m] => :ecl_byp_restore_m
  port [:writeback, :ecl_irf_tid_m] => :writeback_ecl_irf_tid_m
  port [:writeback, :ecl_irf_rd_m] => :writeback_ecl_irf_rd_m
  port [:writeback, :ecl_irf_rd_g] => :writeback_ecl_irf_rd_g
  port [:writeback, :ecl_irf_wen_w2] => :ecl_irf_wen_w2
  port [:writeback, :ecl_irf_tid_g] => :writeback_ecl_irf_tid_g
  port [:writeback, :wb_e] => :wb_e
  port [:writeback, :bypass_m] => :bypass_m
  port [:writeback, :ecl_irf_wen_w] => :ecl_irf_wen_w
  port [:writeback, :ecl_byp_sel_load_g] => :ecl_byp_sel_load_g
  port [:writeback, :ecl_byp_sel_muldiv_g] => :ecl_byp_sel_muldiv_g
  port [:writeback, :ecl_byp_sel_restore_g] => :ecl_byp_sel_restore_g
  port [:writeback, :wb_divcntl_ack_g] => :wb_divcntl_ack_g
  port [:writeback, :wb_ccr_setcc_g] => :wb_ccr_setcc_g
  port [:writeback, :ecl_byp_eclpr_e] => :writeback_ecl_byp_eclpr_e
  port [:writeback, :exu_ifu_longop_done_g] => :writeback_exu_ifu_longop_done_g
  port [:writeback, :ecl_div_yreg_wen_w] => :writeback_ecl_div_yreg_wen_w
  port [:writeback, :ecl_div_yreg_wen_g] => :writeback_ecl_div_yreg_wen_g
  port [:writeback, :ecl_div_yreg_shift_g] => :writeback_ecl_div_yreg_shift_g
  port [:writeback, :ecl_div_yreg_wen_l] => :writeback_ecl_div_yreg_wen_l
  port [:writeback, :wb_eccctl_spec_wen_next] => :wb_eccctl_spec_wen_next
  port [:writeback, :bypass_w] => :bypass_w
  port [:writeback, :wb_byplog_rd_w2] => :writeback_wb_byplog_rd_w2
  port [:writeback, :wb_byplog_tid_w2] => :writeback_wb_byplog_tid_w2
  port [:writeback, :wb_byplog_wen_w2] => :wb_byplog_wen_w2
  port [:writeback, :wb_byplog_rd_g2] => :writeback_wb_byplog_rd_g2
  port [:writeback, :wb_byplog_wen_g2] => :wb_byplog_wen_g2
  port [:writeback, :read_yreg_e] => :read_yreg_e
  port [:writeback, :exu_ffu_wsr_inst_e] => :exu_ffu_wsr_inst_e
  port :clk => [:writeback, :clk]
  port :se => [:writeback, :se]
  port :reset => [:writeback, :reset]
  port :sehold => [:writeback, :sehold]
  port :ld_rd_g => [:writeback, :ld_rd_g]
  port :ld_tid_g => [:writeback, :ld_tid_g]
  port :lsu_exu_dfill_vld_g => [:writeback, :lsu_exu_dfill_vld_g]
  port :lsu_exu_ldst_miss_g2 => [:writeback, :lsu_exu_ldst_miss_g2]
  port :rd_m => [:writeback, :rd_m]
  port :tid_m => [:writeback, :tid_m]
  port :thr_m => [:writeback, :thr_m]
  port :tid_w1 => [:writeback, :tid_w1]
  port :ifu_exu_wen_d => [:writeback, :ifu_exu_wen_d]
  port :ifu_exu_kill_e => [:writeback, :ifu_exu_kill_e]
  port :ecl_exu_kill_m => [:writeback, :ecl_exu_kill_m]
  port :rml_ecl_kill_m => [:writeback, :rml_ecl_kill_m]
  port :ifu_tlu_flush_w => [:writeback, :ifu_tlu_flush_w]
  port :flush_w1 => [:writeback, :flush_w1]
  port :divcntl_wb_req_g => [:writeback, :divcntl_wb_req_g]
  port :mdqctl_wb_divrd_g => [:writeback, :mdqctl_wb_divrd_g]
  port :mdqctl_wb_divthr_g => [:writeback, :mdqctl_wb_divthr_g]
  port :mdqctl_wb_mulrd_g => [:writeback, :mdqctl_wb_mulrd_g]
  port :mdqctl_wb_multhr_g => [:writeback, :mdqctl_wb_multhr_g]
  port :mdqctl_wb_divsetcc_g => [:writeback, :mdqctl_wb_divsetcc_g]
  port :mdqctl_wb_mulsetcc_g => [:writeback, :mdqctl_wb_mulsetcc_g]
  port :ecl_div_sel_div => [:writeback, :ecl_div_sel_div]
  port :ifu_tlu_wsr_inst_d => [:writeback, :ifu_tlu_wsr_inst_d]
  port :ifu_tlu_sraddr_d => [:writeback, :ifu_tlu_sraddr_d]
  port :rml_ecl_cwp_d => [:writeback, :rml_ecl_cwp_d]
  port :rml_ecl_cansave_d => [:writeback, :rml_ecl_cansave_d]
  port :rml_ecl_canrestore_d => [:writeback, :rml_ecl_canrestore_d]
  port :rml_ecl_otherwin_d => [:writeback, :rml_ecl_otherwin_d]
  port :rml_ecl_wstate_d => [:writeback, :rml_ecl_wstate_d]
  port :rml_ecl_cleanwin_d => [:writeback, :rml_ecl_cleanwin_d]
  port :exu_ifu_cc_d => [:writeback, :exu_ifu_cc_d]
  port :rml_ecl_swap_done => [:writeback, :rml_ecl_swap_done]
  port :rml_ecl_rmlop_done_e => [:writeback, :rml_ecl_rmlop_done_e]
  port :mdqctl_wb_yreg_wen_g => [:writeback, :mdqctl_wb_yreg_wen_g]
  port :mdqctl_wb_yreg_shift_g => [:writeback, :mdqctl_wb_yreg_shift_g]
  port :ecl_byp_sel_ecc_m => [:writeback, :ecl_byp_sel_ecc_m]
  port :eccctl_wb_rd_m => [:writeback, :eccctl_wb_rd_m]
  port :ifu_exu_inst_vld_e => [:writeback, :ifu_exu_inst_vld_e]
  port :ifu_exu_inst_vld_w => [:writeback, :ifu_exu_inst_vld_w]
  port :ifu_exu_return_d => [:writeback, :ifu_exu_return_d]
  port :restore_e => [:writeback, :restore_e]
  port :rml_ecl_fill_e => [:writeback, :rml_ecl_fill_e]
  port :early_flush_w => [:writeback, :early_flush_w]
  port :ecl_byp_ldxa_g => [:writeback, :ecl_byp_ldxa_g]

  instance :eccctl, SparcExuEclEccctl
  port [:eccctl, :ue_trap_m] => :ue_trap_m
  port [:eccctl, :ecl_ecc_sel_rs1_m_l] => :ecl_ecc_sel_rs1_m_l
  port [:eccctl, :ecl_ecc_sel_rs2_m_l] => :ecl_ecc_sel_rs2_m_l
  port [:eccctl, :ecl_ecc_sel_rs3_m_l] => :ecl_ecc_sel_rs3_m_l
  port [:eccctl, :ecl_ecc_log_rs1_m] => :ecl_ecc_log_rs1_m
  port [:eccctl, :ecl_ecc_log_rs2_m] => :ecl_ecc_log_rs2_m
  port [:eccctl, :ecl_ecc_log_rs3_m] => :ecl_ecc_log_rs3_m
  port [:eccctl, :ecl_byp_sel_ecc_m] => :ecl_byp_sel_ecc_m
  port [:eccctl, :ecl_ecc_rs1_use_rf_e] => :ecl_ecc_rs1_use_rf_e
  port [:eccctl, :ecl_ecc_rs2_use_rf_e] => :ecl_ecc_rs2_use_rf_e
  port [:eccctl, :ecl_ecc_rs3_use_rf_e] => :ecl_ecc_rs3_use_rf_e
  port [:eccctl, :eccctl_wb_rd_m] => :eccctl_eccctl_wb_rd_m
  port [:eccctl, :exu_ifu_ecc_ce_m] => :exu_ifu_ecc_ce_m
  port [:eccctl, :exu_ifu_ecc_ue_m] => :exu_ifu_ecc_ue_m
  port [:eccctl, :exu_ifu_err_reg_m] => :eccctl_exu_ifu_err_reg_m
  port [:eccctl, :ecl_byp_ecc_mask_m_l] => :eccctl_ecl_byp_ecc_mask_m_l
  port [:eccctl, :exu_ifu_inj_ack] => :exu_ifu_inj_ack
  port [:eccctl, :exu_ifu_err_synd_7_m] => :exu_ifu_err_synd_7_m
  port :clk => [:eccctl, :clk]
  port :se => [:eccctl, :se]
  port :rst_tri_en => [:eccctl, :rst_tri_en]
  port :ecc_ecl_rs1_ce => [:eccctl, :ecc_ecl_rs1_ce]
  port :ecc_ecl_rs1_ue => [:eccctl, :ecc_ecl_rs1_ue]
  port :ecc_ecl_rs2_ce => [:eccctl, :ecc_ecl_rs2_ce]
  port :ecc_ecl_rs2_ue => [:eccctl, :ecc_ecl_rs2_ue]
  port :ecc_ecl_rs3_ce => [:eccctl, :ecc_ecl_rs3_ce]
  port :ecc_ecl_rs3_ue => [:eccctl, :ecc_ecl_rs3_ue]
  port :ecl_byp_rcc_mux2_sel_rf => [:eccctl, :ecl_byp_rcc_mux2_sel_rf]
  port :ecl_byp_rs2_mux2_sel_rf => [:eccctl, :ecl_byp_rs2_mux2_sel_rf]
  port :ecl_byp_rs3_mux2_sel_rf => [:eccctl, :ecl_byp_rs3_mux2_sel_rf]
  port :rs1_vld_e => [:eccctl, :rs1_vld_e]
  port :rs2_vld_e => [:eccctl, :rs2_vld_e]
  port :rs3_vld_e => [:eccctl, :rs3_vld_e]
  port :ifu_exu_rs1_m => [:eccctl, :ifu_exu_rs1_m]
  port :ifu_exu_rs2_m => [:eccctl, :ifu_exu_rs2_m]
  port :ifu_exu_rs3_m => [:eccctl, :ifu_exu_rs3_m]
  port :rml_ecl_cwp_d => [:eccctl, :rml_ecl_cwp_d]
  port :ifu_exu_ecc_mask => [:eccctl, :ifu_exu_ecc_mask]
  port :ifu_exu_inj_irferr => [:eccctl, :ifu_exu_inj_irferr]
  port :ifu_exu_disable_ce_e => [:eccctl, :ifu_exu_disable_ce_e]
  port :wb_eccctl_spec_wen_next => [:eccctl, :wb_eccctl_spec_wen_next]
  port :ifu_exu_nceen_e => [:eccctl, :ifu_exu_nceen_e]
  port :ifu_exu_inst_vld_e => [:eccctl, :ifu_exu_inst_vld_e]
  port :rml_ecl_gl_e => [:eccctl, :rml_ecl_gl_e]
  port :cancel_rs3_ecc_e => [:eccctl, :cancel_rs3_ecc_e]

  instance :thr_match_sd_dff, DffS0, SIZE: 1
  port :thr_match_sd => [:thr_match_sd_dff, :din]
  port :clk => [:thr_match_sd_dff, :clk]
  port [:thr_match_sd_dff, :q] => :thr_match_de
  port :se => [:thr_match_sd_dff, :se]
  port :thr_match_sd_dff_si => [:thr_match_sd_dff, :si]

  instance :thr_match_se_dff, DffS0, SIZE: 1
  port :thr_match_se => [:thr_match_se_dff, :din]
  port :clk => [:thr_match_se_dff, :clk]
  port [:thr_match_se_dff, :q] => :thr_match_dm
  port :se => [:thr_match_se_dff, :se]
  port :thr_match_se_dff_si => [:thr_match_se_dff, :si]

  instance :ld_thr_match_sm_dff, DffS0, SIZE: 1
  port :ld_thr_match_sm => [:ld_thr_match_sm_dff, :din]
  port :clk => [:ld_thr_match_sm_dff, :clk]
  port [:ld_thr_match_sm_dff, :q] => :ld_thr_match_dg
  port :se => [:ld_thr_match_sm_dff, :se]
  port :ld_thr_match_sm_dff_si => [:ld_thr_match_sm_dff, :si]

  instance :ld_thr_match_sg_dff, DffS0, SIZE: 1
  port :ld_thr_match_sg => [:ld_thr_match_sg_dff, :din]
  port :clk => [:ld_thr_match_sg_dff, :clk]
  port [:ld_thr_match_sg_dff, :q] => :ld_thr_match_dg2
  port :se => [:ld_thr_match_sg_dff, :se]
  port :ld_thr_match_sg_dff_si => [:ld_thr_match_sg_dff, :si]

  instance :byplog_rs1, SparcExuEclbyplogRs1
  port [:byplog_rs1, :rs_sel_mux1_m] => :ecl_byp_rs1_mux1_sel_m
  port [:byplog_rs1, :rs_sel_mux1_w] => :ecl_byp_rs1_mux1_sel_w
  port [:byplog_rs1, :rs_sel_mux1_w2] => :ecl_byp_rs1_mux1_sel_w2
  port [:byplog_rs1, :rs_sel_mux1_other] => :ecl_byp_rs1_mux1_sel_other
  port [:byplog_rs1, :rs_sel_mux2_usemux1] => :ecl_byp_rs1_mux2_sel_usemux1
  port [:byplog_rs1, :rs_sel_mux2_rf] => :ecl_byp_rs1_mux2_sel_rf
  port [:byplog_rs1, :rs_sel_mux2_e] => :ecl_byp_rs1_mux2_sel_e
  port [:byplog_rs1, :rs_sel_mux2_ld] => :ecl_byp_rs1_mux2_sel_ld
  port [:byplog_rs1, :rs_sel_longmux_g2] => :ecl_byp_rs1_longmux_sel_g2
  port [:byplog_rs1, :rs_sel_longmux_w2] => :ecl_byp_rs1_longmux_sel_w2
  port [:byplog_rs1, :rs_sel_longmux_ldxa] => :ecl_byp_rs1_longmux_sel_ldxa
  port [:byplog_rs1, :ecl_byp_rcc_mux1_sel_m] => :ecl_byp_rcc_mux1_sel_m
  port [:byplog_rs1, :ecl_byp_rcc_mux1_sel_w] => :ecl_byp_rcc_mux1_sel_w
  port [:byplog_rs1, :ecl_byp_rcc_mux1_sel_w2] => :ecl_byp_rcc_mux1_sel_w2
  port [:byplog_rs1, :ecl_byp_rcc_mux1_sel_other] => :ecl_byp_rcc_mux1_sel_other
  port [:byplog_rs1, :ecl_byp_rcc_mux2_sel_usemux1] => :ecl_byp_rcc_mux2_sel_usemux1
  port [:byplog_rs1, :ecl_byp_rcc_mux2_sel_rf] => :ecl_byp_rcc_mux2_sel_rf
  port [:byplog_rs1, :ecl_byp_rcc_mux2_sel_e] => :ecl_byp_rcc_mux2_sel_e
  port [:byplog_rs1, :ecl_byp_rcc_mux2_sel_ld] => :ecl_byp_rcc_mux2_sel_ld
  port :sehold => [:byplog_rs1, :sehold]
  port :ifu_exu_dbrinst_d => [:byplog_rs1, :use_other]
  port :ifu_exu_rs1_d => [:byplog_rs1, :rs]
  port :rd_e => [:byplog_rs1, :rd_e]
  port :rd_m => [:byplog_rs1, :rd_m]
  port :ecl_irf_rd_w => [:byplog_rs1, :ecl_irf_rd_w]
  port :ld_rd_g => [:byplog_rs1, :ld_rd_g]
  port :wb_byplog_rd_w2 => [:byplog_rs1, :wb_byplog_rd_w2]
  port :wb_byplog_rd_g2 => [:byplog_rs1, :wb_byplog_rd_g2]
  port :tid_d => [:byplog_rs1, :tid_d]
  port :thr_match_de => [:byplog_rs1, :thr_match_de]
  port :thr_match_dm => [:byplog_rs1, :thr_match_dm]
  port :ecl_irf_tid_w => [:byplog_rs1, :ecl_irf_tid_w]
  port :ld_thr_match_dg => [:byplog_rs1, :ld_thr_match_dg]
  port :wb_byplog_tid_w2 => [:byplog_rs1, :wb_byplog_tid_w2]
  port :ld_thr_match_dg2 => [:byplog_rs1, :ld_thr_match_dg2]
  port :ifu_exu_kill_e => [:byplog_rs1, :ifu_exu_kill_e]
  port :wb_e => [:byplog_rs1, :wb_e]
  port :bypass_m => [:byplog_rs1, :bypass_m]
  port :lsu_exu_dfill_vld_g => [:byplog_rs1, :lsu_exu_dfill_vld_g]
  port :bypass_w => [:byplog_rs1, :bypass_w]
  port :wb_byplog_wen_w2 => [:byplog_rs1, :wb_byplog_wen_w2]
  port :wb_byplog_wen_g2 => [:byplog_rs1, :wb_byplog_wen_g2]
  port :ecl_byp_ldxa_g => [:byplog_rs1, :ecl_byp_ldxa_g]

  instance :byplog_rs2, SparcExuEclbyplog
  port [:byplog_rs2, :rs_sel_mux1_m] => :ecl_byp_rs2_mux1_sel_m
  port [:byplog_rs2, :rs_sel_mux1_w] => :ecl_byp_rs2_mux1_sel_w
  port [:byplog_rs2, :rs_sel_mux1_w2] => :ecl_byp_rs2_mux1_sel_w2
  port [:byplog_rs2, :rs_sel_mux1_other] => :ecl_byp_rs2_mux1_sel_other
  port [:byplog_rs2, :rs_sel_mux2_usemux1] => :ecl_byp_rs2_mux2_sel_usemux1
  port [:byplog_rs2, :rs_sel_mux2_rf] => :ecl_byp_rs2_mux2_sel_rf
  port [:byplog_rs2, :rs_sel_mux2_e] => :ecl_byp_rs2_mux2_sel_e
  port [:byplog_rs2, :rs_sel_mux2_ld] => :ecl_byp_rs2_mux2_sel_ld
  port [:byplog_rs2, :rs_sel_longmux_g2] => :ecl_byp_rs2_longmux_sel_g2
  port [:byplog_rs2, :rs_sel_longmux_w2] => :ecl_byp_rs2_longmux_sel_w2
  port [:byplog_rs2, :rs_sel_longmux_ldxa] => :ecl_byp_rs2_longmux_sel_ldxa
  port :sehold => [:byplog_rs2, :sehold]
  port :ifu_exu_useimm_d => [:byplog_rs2, :use_other]
  port :ifu_exu_rs2_d => [:byplog_rs2, :rs]
  port :rd_e => [:byplog_rs2, :rd_e]
  port :rd_m => [:byplog_rs2, :rd_m]
  port :ecl_irf_rd_w => [:byplog_rs2, :ecl_irf_rd_w]
  port :ld_rd_g => [:byplog_rs2, :ld_rd_g]
  port :wb_byplog_rd_w2 => [:byplog_rs2, :wb_byplog_rd_w2]
  port :wb_byplog_rd_g2 => [:byplog_rs2, :wb_byplog_rd_g2]
  port :tid_d => [:byplog_rs2, :tid_d]
  port :thr_match_de => [:byplog_rs2, :thr_match_de]
  port :thr_match_dm => [:byplog_rs2, :thr_match_dm]
  port :ecl_irf_tid_w => [:byplog_rs2, :ecl_irf_tid_w]
  port :ld_thr_match_dg => [:byplog_rs2, :ld_thr_match_dg]
  port :wb_byplog_tid_w2 => [:byplog_rs2, :wb_byplog_tid_w2]
  port :ld_thr_match_dg2 => [:byplog_rs2, :ld_thr_match_dg2]
  port :ifu_exu_kill_e => [:byplog_rs2, :ifu_exu_kill_e]
  port :wb_e => [:byplog_rs2, :wb_e]
  port :bypass_m => [:byplog_rs2, :bypass_m]
  port :lsu_exu_dfill_vld_g => [:byplog_rs2, :lsu_exu_dfill_vld_g]
  port :bypass_w => [:byplog_rs2, :bypass_w]
  port :wb_byplog_wen_w2 => [:byplog_rs2, :wb_byplog_wen_w2]
  port :wb_byplog_wen_g2 => [:byplog_rs2, :wb_byplog_wen_g2]
  port :ecl_byp_ldxa_g => [:byplog_rs2, :ecl_byp_ldxa_g]

  instance :byplog_rs3, SparcExuEclbyplog
  port [:byplog_rs3, :rs_sel_mux1_m] => :ecl_byp_rs3_mux1_sel_m
  port [:byplog_rs3, :rs_sel_mux1_w] => :ecl_byp_rs3_mux1_sel_w
  port [:byplog_rs3, :rs_sel_mux1_w2] => :ecl_byp_rs3_mux1_sel_w2
  port [:byplog_rs3, :rs_sel_mux1_other] => :ecl_byp_rs3_mux1_sel_other
  port [:byplog_rs3, :rs_sel_mux2_usemux1] => :ecl_byp_rs3_mux2_sel_usemux1
  port [:byplog_rs3, :rs_sel_mux2_rf] => :ecl_byp_rs3_mux2_sel_rf
  port [:byplog_rs3, :rs_sel_mux2_e] => :ecl_byp_rs3_mux2_sel_e
  port [:byplog_rs3, :rs_sel_mux2_ld] => :ecl_byp_rs3_mux2_sel_ld
  port [:byplog_rs3, :rs_sel_longmux_g2] => :ecl_byp_rs3_longmux_sel_g2
  port [:byplog_rs3, :rs_sel_longmux_w2] => :ecl_byp_rs3_longmux_sel_w2
  port [:byplog_rs3, :rs_sel_longmux_ldxa] => :ecl_byp_rs3_longmux_sel_ldxa
  port :sehold => [:byplog_rs3, :sehold]
  port :byplog_rs3_use_other => [:byplog_rs3, :use_other]
  port :ifu_exu_rs3_d => [:byplog_rs3, :rs]
  port :rd_e => [:byplog_rs3, :rd_e]
  port :rd_m => [:byplog_rs3, :rd_m]
  port :ecl_irf_rd_w => [:byplog_rs3, :ecl_irf_rd_w]
  port :ld_rd_g => [:byplog_rs3, :ld_rd_g]
  port :wb_byplog_rd_w2 => [:byplog_rs3, :wb_byplog_rd_w2]
  port :wb_byplog_rd_g2 => [:byplog_rs3, :wb_byplog_rd_g2]
  port :tid_d => [:byplog_rs3, :tid_d]
  port :thr_match_de => [:byplog_rs3, :thr_match_de]
  port :thr_match_dm => [:byplog_rs3, :thr_match_dm]
  port :ecl_irf_tid_w => [:byplog_rs3, :ecl_irf_tid_w]
  port :ld_thr_match_dg => [:byplog_rs3, :ld_thr_match_dg]
  port :wb_byplog_tid_w2 => [:byplog_rs3, :wb_byplog_tid_w2]
  port :ld_thr_match_dg2 => [:byplog_rs3, :ld_thr_match_dg2]
  port :ifu_exu_kill_e => [:byplog_rs3, :ifu_exu_kill_e]
  port :wb_e => [:byplog_rs3, :wb_e]
  port :bypass_m => [:byplog_rs3, :bypass_m]
  port :lsu_exu_dfill_vld_g => [:byplog_rs3, :lsu_exu_dfill_vld_g]
  port :bypass_w => [:byplog_rs3, :bypass_w]
  port :wb_byplog_wen_w2 => [:byplog_rs3, :wb_byplog_wen_w2]
  port :wb_byplog_wen_g2 => [:byplog_rs3, :wb_byplog_wen_g2]
  port :ecl_byp_ldxa_g => [:byplog_rs3, :ecl_byp_ldxa_g]

  instance :byplog_rs3h, SparcExuEclbyplog
  port [:byplog_rs3h, :rs_sel_mux1_m] => :ecl_byp_rs3h_mux1_sel_m
  port [:byplog_rs3h, :rs_sel_mux1_w] => :ecl_byp_rs3h_mux1_sel_w
  port [:byplog_rs3h, :rs_sel_mux1_w2] => :ecl_byp_rs3h_mux1_sel_w2
  port [:byplog_rs3h, :rs_sel_mux1_other] => :ecl_byp_rs3h_mux1_sel_other
  port [:byplog_rs3h, :rs_sel_mux2_usemux1] => :ecl_byp_rs3h_mux2_sel_usemux1
  port [:byplog_rs3h, :rs_sel_mux2_rf] => :ecl_byp_rs3h_mux2_sel_rf
  port [:byplog_rs3h, :rs_sel_mux2_e] => :ecl_byp_rs3h_mux2_sel_e
  port [:byplog_rs3h, :rs_sel_mux2_ld] => :ecl_byp_rs3h_mux2_sel_ld
  port [:byplog_rs3h, :rs_sel_longmux_g2] => :ecl_byp_rs3h_longmux_sel_g2
  port [:byplog_rs3h, :rs_sel_longmux_w2] => :ecl_byp_rs3h_longmux_sel_w2
  port [:byplog_rs3h, :rs_sel_longmux_ldxa] => :ecl_byp_rs3h_longmux_sel_ldxa
  port :sehold => [:byplog_rs3h, :sehold]
  port :byplog_rs3h_use_other => [:byplog_rs3h, :use_other]
  port :byplog_rs3h_rs => [:byplog_rs3h, :rs]
  port :rd_e => [:byplog_rs3h, :rd_e]
  port :rd_m => [:byplog_rs3h, :rd_m]
  port :ecl_irf_rd_w => [:byplog_rs3h, :ecl_irf_rd_w]
  port :ld_rd_g => [:byplog_rs3h, :ld_rd_g]
  port :wb_byplog_rd_w2 => [:byplog_rs3h, :wb_byplog_rd_w2]
  port :wb_byplog_rd_g2 => [:byplog_rs3h, :wb_byplog_rd_g2]
  port :tid_d => [:byplog_rs3h, :tid_d]
  port :thr_match_de => [:byplog_rs3h, :thr_match_de]
  port :thr_match_dm => [:byplog_rs3h, :thr_match_dm]
  port :ecl_irf_tid_w => [:byplog_rs3h, :ecl_irf_tid_w]
  port :ld_thr_match_dg => [:byplog_rs3h, :ld_thr_match_dg]
  port :wb_byplog_tid_w2 => [:byplog_rs3h, :wb_byplog_tid_w2]
  port :ld_thr_match_dg2 => [:byplog_rs3h, :ld_thr_match_dg2]
  port :ifu_exu_kill_e => [:byplog_rs3h, :ifu_exu_kill_e]
  port :wb_e => [:byplog_rs3h, :wb_e]
  port :bypass_m => [:byplog_rs3h, :bypass_m]
  port :lsu_exu_dfill_vld_g => [:byplog_rs3h, :lsu_exu_dfill_vld_g]
  port :bypass_w => [:byplog_rs3h, :bypass_w]
  port :wb_byplog_wen_w2 => [:byplog_rs3h, :wb_byplog_wen_w2]
  port :wb_byplog_wen_g2 => [:byplog_rs3h, :wb_byplog_wen_g2]
  port :ecl_byp_ldxa_g => [:byplog_rs3h, :ecl_byp_ldxa_g]

  instance :divcntl, SparcExuEclDivcntl
  port [:divcntl, :ecl_div_xinmask] => :ecl_div_xinmask
  port [:divcntl, :ecl_div_keep_d] => :ecl_div_keep_d
  port [:divcntl, :ecl_div_ld_inputs] => :ecl_div_ld_inputs
  port [:divcntl, :ecl_div_sel_adder] => :ecl_div_sel_adder
  port [:divcntl, :ecl_div_last_cycle] => :ecl_div_last_cycle
  port [:divcntl, :ecl_div_almostlast_cycle] => :ecl_div_almostlast_cycle
  port [:divcntl, :ecl_div_sel_div] => :ecl_div_sel_div
  port [:divcntl, :divcntl_wb_req_g] => :divcntl_wb_req_g
  port [:divcntl, :divcntl_ccr_cc_w2] => :divcntl_divcntl_ccr_cc_w2
  port [:divcntl, :ecl_div_sel_64b] => :ecl_div_sel_64b
  port [:divcntl, :ecl_div_sel_u32] => :ecl_div_sel_u32
  port [:divcntl, :ecl_div_sel_pos32] => :ecl_div_sel_pos32
  port [:divcntl, :ecl_div_sel_neg32] => :ecl_div_sel_neg32
  port [:divcntl, :ecl_div_upper32_zero] => :ecl_div_upper32_zero
  port [:divcntl, :ecl_div_upper33_one] => :ecl_div_upper33_one
  port [:divcntl, :ecl_div_upper33_zero] => :ecl_div_upper33_zero
  port [:divcntl, :ecl_div_dividend_sign] => :ecl_div_dividend_sign
  port [:divcntl, :ecl_div_newq] => :ecl_div_newq
  port [:divcntl, :ecl_div_subtract_l] => :ecl_div_subtract_l
  port [:divcntl, :ecl_div_keepx] => :ecl_div_keepx
  port [:divcntl, :ecl_div_cin] => :ecl_div_cin
  port :clk => [:divcntl, :clk]
  port :se => [:divcntl, :se]
  port :reset => [:divcntl, :reset]
  port :mdqctl_divcntl_input_vld => [:divcntl, :mdqctl_divcntl_input_vld]
  port :wb_divcntl_ack_g => [:divcntl, :wb_divcntl_ack_g]
  port :mdqctl_divcntl_reset_div => [:divcntl, :mdqctl_divcntl_reset_div]
  port :div_ecl_gencc_in_msb_l => [:divcntl, :div_ecl_gencc_in_msb_l]
  port :div_ecl_gencc_in_31 => [:divcntl, :div_ecl_gencc_in_31]
  port :div_ecl_upper32_equal => [:divcntl, :div_ecl_upper32_equal]
  port :div_ecl_low32_nonzero => [:divcntl, :div_ecl_low32_nonzero]
  port :ecl_div_signed_div => [:divcntl, :ecl_div_signed_div]
  port :div_ecl_dividend_msb => [:divcntl, :div_ecl_dividend_msb]
  port :div_ecl_xin_msb_l => [:divcntl, :div_ecl_xin_msb_l]
  port :div_ecl_x_msb => [:divcntl, :div_ecl_x_msb]
  port :div_ecl_d_msb => [:divcntl, :div_ecl_d_msb]
  port :div_ecl_cout64 => [:divcntl, :div_ecl_cout64]
  port :byp_ecl_rs2_31_e => [:divcntl, :div_ecl_divisorin_31]
  port :ecl_div_div64 => [:divcntl, :ecl_div_div64]
  port :mdqctl_divcntl_muldone => [:divcntl, :mdqctl_divcntl_muldone]
  port :ecl_div_muls => [:divcntl, :ecl_div_muls]
  port :div_ecl_adder_out_31 => [:divcntl, :div_ecl_adder_out_31]
  port :muls_rs1_31_m_l => [:divcntl, :muls_rs1_31_m_l]
  port :div_ecl_cout32 => [:divcntl, :div_ecl_cout32]
  port :rs2_data_31_m => [:divcntl, :rs2_data_31_m]
  port :div_ecl_detect_zero_high => [:divcntl, :div_ecl_detect_zero_high]
  port :div_ecl_detect_zero_low => [:divcntl, :div_ecl_detect_zero_low]
  port :div_ecl_d_62 => [:divcntl, :div_ecl_d_62]

  instance :mdqctl, SparcExuEclMdqctl
  port [:mdqctl, :mdqctl_divcntl_input_vld] => :mdqctl_divcntl_input_vld
  port [:mdqctl, :mdqctl_divcntl_reset_div] => :mdqctl_divcntl_reset_div
  port [:mdqctl, :mdqctl_divcntl_muldone] => :mdqctl_divcntl_muldone
  port [:mdqctl, :ecl_div_div64] => :ecl_div_div64
  port [:mdqctl, :ecl_div_signed_div] => :ecl_div_signed_div
  port [:mdqctl, :ecl_div_muls] => :ecl_div_muls
  port [:mdqctl, :mdqctl_wb_divthr_g] => :mdqctl_mdqctl_wb_divthr_g
  port [:mdqctl, :mdqctl_wb_divrd_g] => :mdqctl_mdqctl_wb_divrd_g
  port [:mdqctl, :mdqctl_wb_multhr_g] => :mdqctl_mdqctl_wb_multhr_g
  port [:mdqctl, :mdqctl_wb_mulrd_g] => :mdqctl_mdqctl_wb_mulrd_g
  port [:mdqctl, :mdqctl_wb_divsetcc_g] => :mdqctl_wb_divsetcc_g
  port [:mdqctl, :mdqctl_wb_mulsetcc_g] => :mdqctl_wb_mulsetcc_g
  port [:mdqctl, :mdqctl_wb_yreg_shift_g] => :mdqctl_wb_yreg_shift_g
  port [:mdqctl, :exu_mul_input_vld] => :exu_mul_input_vld
  port [:mdqctl, :mdqctl_wb_yreg_wen_g] => :mdqctl_wb_yreg_wen_g
  port [:mdqctl, :ecl_div_mul_sext_rs1_e] => :ecl_div_mul_sext_rs1_e
  port [:mdqctl, :ecl_div_mul_sext_rs2_e] => :ecl_div_mul_sext_rs2_e
  port [:mdqctl, :ecl_div_mul_get_new_data] => :ecl_div_mul_get_new_data
  port [:mdqctl, :ecl_div_mul_keep_data] => :ecl_div_mul_keep_data
  port [:mdqctl, :ecl_div_mul_get_32bit_data] => :ecl_div_mul_get_32bit_data
  port [:mdqctl, :ecl_div_mul_wen] => :ecl_div_mul_wen
  port [:mdqctl, :div_zero_m] => :div_zero_m
  port :clk => [:mdqctl, :clk]
  port :se => [:mdqctl, :se]
  port :reset => [:mdqctl, :reset]
  port :ifu_exu_muldivop_d => [:mdqctl, :ifu_exu_muldivop_d]
  port :tid_d => [:mdqctl, :tid_d]
  port :ifu_exu_rd_d => [:mdqctl, :ifu_exu_rd_d]
  port :tid_w1 => [:mdqctl, :tid_w1]
  port :flush_w1 => [:mdqctl, :flush_w1]
  port :ifu_exu_inst_vld_w => [:mdqctl, :ifu_exu_inst_vld_w]
  port :wb_divcntl_ack_g => [:mdqctl, :wb_divcntl_ack_g]
  port :divcntl_wb_req_g => [:mdqctl, :divcntl_wb_req_g]
  port :byp_ecl_rs1_31_e => [:mdqctl, :byp_alu_rs1_data_31_e]
  port :byp_ecl_rs2_31_e => [:mdqctl, :byp_alu_rs2_data_31_e]
  port :mul_exu_ack => [:mdqctl, :mul_exu_ack]
  port :ecl_div_sel_div => [:mdqctl, :ecl_div_sel_div]
  port :ifu_exu_muls_d => [:mdqctl, :ifu_exu_muls_d]
  port :div_ecl_detect_zero_high => [:mdqctl, :div_ecl_detect_zero_high]
  port :div_ecl_detect_zero_low => [:mdqctl, :div_ecl_detect_zero_low]
  port :ifu_tlu_flush_w => [:mdqctl, :ifu_tlu_flush_w]
  port :early_flush_w => [:mdqctl, :early_flush_w]

  behavior do
    clk <= rclk
    reset <= (~ecl_reset_l)
    rs3_vld_d <= (ifu_exu_rs3e_vld_d | ifu_exu_rs3o_vld_d)
    ecl_alu_log_sel_and_e <= (((~ifu_exu_aluop_e[2]) & (~ifu_exu_aluop_e[1])) & ifu_exu_aluop_e[0])
    ecl_alu_log_sel_or_e <= (((~ifu_exu_aluop_e[2]) & ifu_exu_aluop_e[1]) & (~ifu_exu_aluop_e[0]))
    ecl_alu_log_sel_xor_e <= (((~ifu_exu_aluop_e[2]) & ifu_exu_aluop_e[1]) & ifu_exu_aluop_e[0])
    ecl_alu_log_sel_move_e <= (ifu_exu_aluop_e[2] | (~(ifu_exu_aluop_e[1] | ifu_exu_aluop_e[0])))
    is_logic_e <= ((ifu_exu_aluop_e[2] | ifu_exu_aluop_e[1]) | ifu_exu_aluop_e[0])
    ecl_alu_sethi_inst_e <= sethi_e
    dont_move_e <= mux(exu_ifu_regz_e, ifu_exu_dontmv_regz1_e, ifu_exu_dontmv_regz0_e)
    sel_sum_d <= (~(((ifu_exu_enshift_d | ifu_exu_aluop_d[2]) | ifu_exu_aluop_d[1]) | ifu_exu_aluop_d[0]))
    ecl_alu_out_sel_sum_e_l <= (~sel_sum_e)
    ecl_alu_out_sel_shift_e_l <= (~((~is_logic_e) & (~sel_sum_e)))
    ecl_alu_out_sel_logic_e_l <= (~((is_logic_e & (~dont_move_e)) & (~sel_sum_e)))
    ecl_alu_out_sel_rs3_e_l <= (~((is_logic_e & dont_move_e) & (~sel_sum_e)))
    ecl_byp_sel_alu_e <= ifu_exu_use_rsr_e_l
    ecl_byp_sel_ifusr_e <= ((~ifu_exu_use_rsr_e_l) & ifu_exu_rd_ifusr_e)
    ecl_byp_sel_yreg_e <= (((~ifu_exu_use_rsr_e_l) & (~ifu_exu_rd_ifusr_e)) & read_yreg_e)
    ecl_byp_sel_eclpr_e <= (((~ifu_exu_use_rsr_e_l) & (~ifu_exu_rd_ifusr_e)) & (~read_yreg_e))
    read_ffusr_e <= ((~ifu_exu_use_rsr_e_l) & ifu_exu_rd_ffusr_e)
    read_tlusr_e <= ((((~ifu_exu_use_rsr_e_l) & (~ifu_exu_rd_ffusr_e)) & (~ifu_exu_rd_ifusr_e)) & (~ifu_exu_rd_exusr_e))
    ecl_byp_sel_ffusr_m <= read_ffusr_m
    ecl_byp_sel_tlusr_m <= (read_tlusr_m & (~read_ffusr_m))
    ecl_byp_sel_ifex_m <= ((~read_tlusr_m) & (~read_ffusr_m))
    cancel_rs3_ecc_e <= ((~dont_move_e) & is_logic_e)
    ecl_rml_xor_data_e <= (byp_ecl_rs1_2_0_e ^ byp_ecl_rs2_3_0_e[2..0])
    ecl_div_muls_rs1_31_e_l <= (~(cc_e_3 ^ cc_e_1))
    div_ecl_yreg_0 <= (~div_ecl_yreg_0_l)
    zero_rs2_d <= (ifu_exu_muls_d & (~div_ecl_yreg_0_d))
    next_yreg_data_31 <= mux(muls_e, byp_ecl_rs1_2_0_e[0], ecl_div_yreg_data_31_g)
    c_used_d <= (~(ifu_exu_invert_d ^ (~(exu_ifu_cc_d[0] & ifu_exu_usecin_d))))
    tag_overflow <= ((((byp_ecl_rs1_2_0_e[0] | byp_ecl_rs1_2_0_e[1]) | byp_ecl_rs2_3_0_e[0]) | byp_ecl_rs2_3_0_e[1]) & ifu_exu_tagop_e)
    tag_overflow_trap_e <= (ifu_exu_tv_e & adder_icc_1_1)
    misalign_addr_e <= ((alu_ecl_adder_out_7_0_e[1] | alu_ecl_adder_out_7_0_e[0]) & ifu_exu_range_check_jlret_e)
    valid_range_check_jlret_e <= (ifu_exu_range_check_jlret_e & (~addr_mask_e))
    exu_ifu_va_oor_m <= (~alu_ecl_mem_addr_invalid_m_l)
    exu_tlu_va_oor_m <= ((~alu_ecl_mem_addr_invalid_m_l) & ifu_exu_range_check_other_m)
    exu_tlu_va_oor_jl_ret_m <= ((~alu_ecl_mem_addr_invalid_m_l) & ifu_exu_range_check_jlret_m)
    ecl_byp_3lsb_m <= mux(ialign_m, lit(0, width: 3), byp_ecl_rd_data_3lsb_m)
    shiftop_d <= (ifu_exu_shiftop_d & ifu_exu_enshift_d.replicate(3))
    ecl_shft_lshift_e_l <= shiftop_e[1]
    shft_sext_e <= shiftop_e[0]
    ecl_shft_op32_e <= (~shiftop_e[2])
    ecl_shft_enshift_e_l <= (~enshift_e)
    ecl_shft_extend32bit_e_l <= (~((ecl_shft_op32_e & byp_ecl_rs1_31_e) & shft_sext_e))
    extend64bit <= ((shft_sext_e & byp_ecl_rs1_63_e) & (~ecl_shft_op32_e))
    ecl_shft_extendbit_e <= (extend64bit | (~ecl_shft_extend32bit_e_l))
    ecl_rml_thr_m <= thr_m
    perr_kill_m <= (reduce_or(perr_kill) | (lsu_exu_st_dtlb_perr_g & thr_match_mw))
    _pic_trap_m_1 = (tlu_exu_pic_onebelow_m & ((thr_match_mw & ifu_exu_inst_vld_w) | (thr_match_mw1 & inst_vld_w1)))
    _pic_trap_m_2 = ((((tlu_exu_pic_twobelow_m & thr_match_mw) & ifu_exu_inst_vld_w) & thr_match_mw1) & inst_vld_w1)
    pic_trap_m <= (_pic_trap_m_1 | _pic_trap_m_2)
    part_early_flush_m <= ((((exu_tlu_ttype_vld_m | ifu_exu_ttype_vld_m) | exu_tlu_va_oor_jl_ret_m) | perr_kill_m) | pic_trap_m)
    early_flush_w <= (part_early_flush_w | tlu_priv_trap_w)
    ecl_rml_early_flush_w <= early_flush_w
    ecl_rml_inst_vld_w <= (ifu_exu_inst_vld_w & (~ifu_tlu_flush_w))
    flush_w <= (ifu_tlu_flush_w | lsu_exu_flush_pipe_w)
    kill_rml_m <= ((((ue_trap_m | ifu_exu_ttype_vld_m) | perr_kill_m) | pic_trap_m) | (exu_tlu_misalign_addr_jmpl_rtn_m & (~exu_tlu_ttype_m[7])))
    ecl_rml_kill_w <= (tlu_priv_trap_w | kill_rml_w)
    ecl_rml_kill_e <= ifu_exu_kill_e
    ecl_exu_kill_m <= (thr_match_mw1 & flush_w1)
    thr_match_mw <= (~((tid_w[1] ^ tid_m[1]) | (tid_w[0] ^ tid_m[0])))
    thr_match_ew <= (~((tid_e[1] ^ tid_w[1]) | (tid_e[0] ^ tid_w[0])))
    ecl_byp_ldxa_g <= (ldxa_g & ifu_exu_inst_vld_w)
    std_d <= (ifu_exu_rs3e_vld_d & ifu_exu_rs3o_vld_d)
    ecl_byp_std_e_l <= (~std_e)
    fill_trap_e <= rml_ecl_fill_e
    early_ttype_vld_e <= ((((rml_ecl_clean_window_e | rml_ecl_fill_e) | tag_overflow_trap_e) | ifu_exu_tcc_e) | misalign_addr_e)
    pick_normal_ttype <= ((~pick_not_aligned) & (~ifu_exu_tcc_e))
    pick_tcc <= ifu_exu_tcc_e
    pick_not_aligned <= (((~(rml_ecl_fill_e | rml_ecl_clean_window_e)) & misalign_addr_e) & (~ifu_exu_tcc_e))
    exu_tlu_ttype_m <= mux(ue_trap_m, lit(41, width: 9), early_ttype_m)
    exu_tlu_ttype_vld_m <= ((early_ttype_vld_m | ue_trap_m) | div_zero_m)
    exu_tlu_ue_trap_m <= ue_trap_m
    exu_lsu_priority_trap_m <= (fill_trap_m | ue_trap_m)
    thr_match_sd <= (~((ifu_exu_tid_s2[1] ^ tid_d[1]) | (ifu_exu_tid_s2[0] ^ tid_d[0])))
    thr_match_se <= (~((ifu_exu_tid_s2[1] ^ tid_e[1]) | (ifu_exu_tid_s2[0] ^ tid_e[0])))
    ld_thr_match_sm <= (~((ifu_exu_tid_s2[1] ^ lsu_exu_thr_m[1]) | (ifu_exu_tid_s2[0] ^ lsu_exu_thr_m[0])))
    ld_thr_match_sg <= (~((ifu_exu_tid_s2[1] ^ ld_tid_g[1]) | (ifu_exu_tid_s2[0] ^ ld_tid_g[0])))
    div_e <= mdqctl_divcntl_input_vld
    rstff_si <= lit(0, width: 1)
    ifu_exu_rs1_d <= dff_rs1_s2d_q
    dff_rs1_s2d_si <= lit(0, width: 5)
    ifu_exu_rs2_d <= dff_rs2_s2d_q
    dff_rs2_s2d_si <= lit(0, width: 5)
    ifu_exu_rs3_d <= dff_rs3_s2d_q
    dff_rs3_s2d_si <= lit(0, width: 5)
    ifu_exu_rs1_e <= dff_rs1_d2e_q
    dff_rs1_d2e_si <= lit(0, width: 5)
    ifu_exu_rs2_e <= dff_rs2_d2e_q
    dff_rs2_d2e_si <= lit(0, width: 5)
    ifu_exu_rs3_e <= dff_rs3_d2e_q
    dff_rs3_d2e_si <= lit(0, width: 5)
    ifu_exu_rs1_m <= dff_rs1_e2m_q
    dff_rs1_e2m_si <= lit(0, width: 5)
    ifu_exu_rs2_m <= dff_rs2_e2m_q
    dff_rs2_e2m_si <= lit(0, width: 5)
    ifu_exu_rs3_m <= dff_rs3_e2m_q
    dff_rs3_e2m_si <= lit(0, width: 5)
    ld_rd_g <= dff_ld_rd_m2g_q
    dff_ld_rd_m2g_si <= lit(0, width: 5)
    ld_tid_g <= dff_ld_tid_m2g_q
    dff_ld_tid_m2g_si <= lit(0, width: 2)
    ifu_exu_aluop_e <= dff_aluop_d2e_q
    dff_aluop_d2e_si <= lit(0, width: 3)
    shiftop_e <= dff_shiftop_d2e_q
    dff_shiftop_d2e_si <= lit(0, width: 3)
    dff_enshift_d2e_si <= lit(0, width: 1)
    dff_sel_sum_d2e_si <= lit(0, width: 1)
    dff_tv_d2e_si <= lit(0, width: 1)
    dff_tagop_d2e_si <= lit(0, width: 1)
    dff_ialign_d2e_si <= lit(0, width: 1)
    dff_ialign_e2m_si <= lit(0, width: 1)
    ldxa_dff_si <= lit(0, width: 1)
    sethi_d2e_si <= lit(0, width: 1)
    rs1_vld_d2e_si <= lit(0, width: 1)
    rs2_vld_d2e_si <= lit(0, width: 1)
    rs3_vld_d2e_si <= lit(0, width: 1)
    casa_d2e_si <= lit(0, width: 1)
    rsr_e2m_din <= cat(read_ffusr_e, read_tlusr_e)
    read_tlusr_m <= rsr_e2m_q[0]
    read_ffusr_m <= rsr_e2m_q[1]
    rsr_e2m_si <= lit(0, width: 2)
    yreg0_mux_in0 <= div_ecl_yreg_0[0]
    yreg0_mux_in1 <= div_ecl_yreg_0[1]
    yreg0_mux_in2 <= div_ecl_yreg_0[2]
    yreg0_mux_in3 <= div_ecl_yreg_0[3]
    yreg0_mux_sel0 <= thr_d_0_0
    yreg0_mux_sel1 <= thr_d_1_1
    yreg0_mux_sel2 <= thr_d_2_2
    yreg0_mux_sel3 <= thr_d_3_3
    dff_rs1_b0_m2w_si <= lit(0, width: 1)
    sub_dff_si <= lit(0, width: 1)
    c_used_dff_si <= lit(0, width: 1)
    dff_muls_d2e_si <= lit(0, width: 1)
    zero_rs2_dff_si <= lit(0, width: 1)
    cc_d2e_din <= cat(exu_ifu_cc_d[3], exu_ifu_cc_d[1])
    cc_e_1 <= cc_d2e_q[0]
    cc_e_3 <= cc_d2e_q[1]
    cc_d2e_si <= lit(0, width: 2)
    mulsrs131_e2m_si <= lit(0, width: 1)
    rs2_31_e2m_si <= lit(0, width: 1)
    save_dff_si <= lit(0, width: 1)
    restore_dff_si <= lit(0, width: 1)
    dff_addr_mask_d2e_si <= lit(0, width: 1)
    dff_mem_invalid_e2m_si <= lit(0, width: 1)
    dff_misalign_addr_e2m_si <= lit(0, width: 1)
    dff_range_check_jlret_d2e_si <= lit(0, width: 1)
    dff_range_check_jlret_e2m_si <= lit(0, width: 1)
    dff_range_check_other_d2e_si <= lit(0, width: 1)
    dff_range_check_other_e2m_si <= lit(0, width: 1)
    rd_e <= dff_rd_d2e_q
    dff_rd_d2e_si <= lit(0, width: 5)
    rd_m <= dff_rd_e2m_q
    dff_rd_e2m_si <= lit(0, width: 5)
    ecl_irf_rd_w <= dff_rd_m2w_q
    dff_rd_m2w_si <= lit(0, width: 5)
    tid_d <= dff_thr_s2d_q
    dff_thr_s2d_si <= lit(0, width: 2)
    tid_e <= dff_tid_d2e_q
    dff_tid_d2e_si <= lit(0, width: 2)
    tid_m <= dff_thr_e2m_q
    dff_thr_e2m_si <= lit(0, width: 2)
    tid_w <= dff_tid_m2w_q
    dff_tid_m2w_si <= lit(0, width: 2)
    tid_w1 <= dff_tid_w2w1_q
    dff_tid_w2w1_si <= lit(0, width: 2)
    ecl_irf_tid_w <= dff_irf_thr_m2w_q
    dff_irf_thr_m2w_si <= lit(0, width: 2)
    perr_store <= perr_dff_q
    perr_dff_si <= lit(0, width: 4)
    inst_vld_ww1_si <= lit(0, width: 1)
    priv_trap_dff_si <= lit(0, width: 1)
    early_flush_dff_si <= lit(0, width: 1)
    flush_m2w_si <= lit(0, width: 1)
    flush_w_dff_si <= lit(0, width: 1)
    kill_rml_mw_si <= lit(0, width: 1)
    thr_match_ew_dff_si <= lit(0, width: 1)
    std_d2e_si <= lit(0, width: 1)
    early2_ttype_e <= ttype_mux_dout
    ttype_mux_in1 <= cat(lit(1, width: 1), alu_ecl_adder_out_7_0_e)
    ttype_mux_in2 <= lit(52, width: 9)
    ttype_vld_e2m_si <= lit(0, width: 1)
    early_ttype_m <= ttype_e2m_q
    ttype_e2m_si <= lit(0, width: 9)
    fill_e2m_si <= lit(0, width: 1)
    exu_ifu_cc_d <= ccr_exu_ifu_cc_d
    exu_tlu_ccr0_w <= ccr_exu_tlu_ccr0_w
    exu_tlu_ccr1_w <= ccr_exu_tlu_ccr1_w
    exu_tlu_ccr2_w <= ccr_exu_tlu_ccr2_w
    exu_tlu_ccr3_w <= ccr_exu_tlu_ccr3_w
    ecl_irf_tid_m <= writeback_ecl_irf_tid_m
    ecl_irf_rd_m <= writeback_ecl_irf_rd_m
    ecl_irf_rd_g <= writeback_ecl_irf_rd_g
    ecl_irf_tid_g <= writeback_ecl_irf_tid_g
    ecl_byp_eclpr_e <= writeback_ecl_byp_eclpr_e
    exu_ifu_longop_done_g <= writeback_exu_ifu_longop_done_g
    ecl_div_yreg_wen_w <= writeback_ecl_div_yreg_wen_w
    ecl_div_yreg_wen_g <= writeback_ecl_div_yreg_wen_g
    ecl_div_yreg_shift_g <= writeback_ecl_div_yreg_shift_g
    ecl_div_yreg_wen_l <= writeback_ecl_div_yreg_wen_l
    wb_byplog_rd_w2 <= writeback_wb_byplog_rd_w2
    wb_byplog_tid_w2 <= writeback_wb_byplog_tid_w2
    wb_byplog_rd_g2 <= writeback_wb_byplog_rd_g2
    eccctl_wb_rd_m <= eccctl_eccctl_wb_rd_m
    exu_ifu_err_reg_m <= eccctl_exu_ifu_err_reg_m
    ecl_byp_ecc_mask_m_l <= eccctl_ecl_byp_ecc_mask_m_l
    thr_match_sd_dff_si <= lit(0, width: 1)
    thr_match_se_dff_si <= lit(0, width: 1)
    ld_thr_match_sm_dff_si <= lit(0, width: 1)
    ld_thr_match_sg_dff_si <= lit(0, width: 1)
    byplog_rs3_use_other <= lit(0, width: 1)
    byplog_rs3h_use_other <= lit(0, width: 1)
    byplog_rs3h_rs <= cat(ifu_exu_rs3_d[4..1], lit(1, width: 1))
    divcntl_ccr_cc_w2 <= divcntl_divcntl_ccr_cc_w2
    mdqctl_wb_divthr_g <= mdqctl_mdqctl_wb_divthr_g
    mdqctl_wb_divrd_g <= mdqctl_mdqctl_wb_divrd_g
    mdqctl_wb_multhr_g <= mdqctl_mdqctl_wb_multhr_g
    mdqctl_wb_mulrd_g <= mdqctl_mdqctl_wb_mulrd_g
    adder_xcc_0_0 <= (((~alu_ecl_cout64_e_l) ^ sub_e) & sel_sum_e)
    adder_xcc_1_1 <= mux(alu_ecl_adder_out_63_e, (((~byp_ecl_rs1_63_e) & (~alu_ecl_adderin2_63_e)) & sel_sum_e), ((byp_ecl_rs1_63_e & alu_ecl_adderin2_63_e) & sel_sum_e))
    adder_xcc <= cat(adder_xcc_1_1, adder_xcc_0_0)
    adder_icc_0_0 <= ((alu_ecl_cout32_e ^ sub_e) & sel_sum_e)
    adder_icc_1_1 <= mux(alu_ecl_adder_out_31_e, ((((~byp_ecl_rs1_31_e) & (~alu_ecl_adderin2_31_e)) | tag_overflow) & sel_sum_e), (((byp_ecl_rs1_31_e & alu_ecl_adderin2_31_e) | tag_overflow) & sel_sum_e))
    adder_icc <= cat(adder_icc_1_1, adder_icc_0_0)
    alu_xcc_e_2_2 <= (alu_ecl_zlow_e & alu_ecl_zhigh_e)
    alu_xcc_e_3_3 <= mux(sel_sum_e, alu_ecl_add_n64_e, alu_ecl_log_n64_e)
    alu_xcc_e <= cat(alu_xcc_e_3_3, alu_xcc_e_2_2, adder_xcc)
    alu_icc_e_3_3 <= mux(sel_sum_e, alu_ecl_add_n32_e, alu_ecl_log_n32_e)
    alu_icc_e <= cat(alu_icc_e_3_3, alu_ecl_zlow_e, adder_icc)
    ecl_shft_shift4_e_0_0 <= ((~byp_ecl_rs2_3_0_e[3]) & (~byp_ecl_rs2_3_0_e[2]))
    ecl_shft_shift4_e_1_1 <= ((~byp_ecl_rs2_3_0_e[3]) & byp_ecl_rs2_3_0_e[2])
    ecl_shft_shift4_e_2_2 <= (byp_ecl_rs2_3_0_e[3] & (~byp_ecl_rs2_3_0_e[2]))
    ecl_shft_shift4_e_3_3 <= (byp_ecl_rs2_3_0_e[3] & byp_ecl_rs2_3_0_e[2])
    ecl_shft_shift4_e <= cat(ecl_shft_shift4_e_3_3, ecl_shft_shift4_e_2_2, ecl_shft_shift4_e_1_1, ecl_shft_shift4_e_0_0)
    ecl_shft_shift1_e_0_0 <= ((~byp_ecl_rs2_3_0_e[1]) & (~byp_ecl_rs2_3_0_e[0]))
    ecl_shft_shift1_e_1_1 <= ((~byp_ecl_rs2_3_0_e[1]) & byp_ecl_rs2_3_0_e[0])
    ecl_shft_shift1_e_2_2 <= (byp_ecl_rs2_3_0_e[1] & (~byp_ecl_rs2_3_0_e[0]))
    ecl_shft_shift1_e_3_3 <= (byp_ecl_rs2_3_0_e[1] & byp_ecl_rs2_3_0_e[0])
    ecl_shft_shift1_e <= cat(ecl_shft_shift1_e_3_3, ecl_shft_shift1_e_2_2, ecl_shft_shift1_e_1_1, ecl_shft_shift1_e_0_0)
    real_rd_e_3_0 <= rd_e[3..0]
    real_rd_e_4_4 <= (rd_e[4] ^ (rd_e[3] & (save_e | restore_e)))
    real_rd_e <= cat(real_rd_e_4_4, real_rd_e_3_0)
    thr_d_0_0 <= ((~tid_d[1]) & (~tid_d[0]))
    thr_d_1_1 <= ((~tid_d[1]) & tid_d[0])
    thr_d_2_2 <= (tid_d[1] & (~tid_d[0]))
    thr_d_3_3 <= (tid_d[1] & tid_d[0])
    thr_d <= cat(thr_d_3_3, thr_d_2_2, thr_d_1_1, thr_d_0_0)
    ecl_div_thr_e_0_0 <= ((~tid_e[1]) & (~tid_e[0]))
    ecl_div_thr_e_1_1 <= ((~tid_e[1]) & tid_e[0])
    ecl_div_thr_e_2_2 <= (tid_e[1] & (~tid_e[0]))
    ecl_div_thr_e_3_3 <= (tid_e[1] & tid_e[0])
    ecl_div_thr_e <= cat(ecl_div_thr_e_3_3, ecl_div_thr_e_2_2, ecl_div_thr_e_1_1, ecl_div_thr_e_0_0)
    thr_m_0_0 <= ((~tid_m[1]) & (~tid_m[0]))
    thr_m_1_1 <= ((~tid_m[1]) & tid_m[0])
    thr_m_2_2 <= (tid_m[1] & (~tid_m[0]))
    thr_m_3_3 <= (tid_m[1] & tid_m[0])
    thr_m <= cat(thr_m_3_3, thr_m_2_2, thr_m_1_1, thr_m_0_0)
    ecl_rml_thr_w_0_0 <= ((~tid_w[1]) & (~tid_w[0]))
    ecl_rml_thr_w_1_1 <= ((~tid_w[1]) & tid_w[0])
    ecl_rml_thr_w_2_2 <= (tid_w[1] & (~tid_w[0]))
    ecl_rml_thr_w_3_3 <= (tid_w[1] & tid_w[0])
    ecl_rml_thr_w <= cat(ecl_rml_thr_w_3_3, ecl_rml_thr_w_2_2, ecl_rml_thr_w_1_1, ecl_rml_thr_w_0_0)
    perr_store_w_0_0 <= (((~tid_w[1]) & (~tid_w[0])) & lsu_exu_st_dtlb_perr_g)
    perr_store_w_1_1 <= (((~tid_w[1]) & tid_w[0]) & lsu_exu_st_dtlb_perr_g)
    perr_store_w_2_2 <= ((tid_w[1] & (~tid_w[0])) & lsu_exu_st_dtlb_perr_g)
    perr_store_w_3_3 <= ((tid_w[1] & tid_w[0]) & lsu_exu_st_dtlb_perr_g)
    perr_store_w <= cat(perr_store_w_3_3, perr_store_w_2_2, perr_store_w_1_1, perr_store_w_0_0)
    perr_store_next_0_0 <= (perr_store_w_0_0 | (perr_store[0] & (~perr_clear_w_0_0)))
    perr_store_next_1_1 <= (perr_store_w_1_1 | (perr_store[1] & (~perr_clear_w_1_1)))
    perr_store_next_2_2 <= (perr_store_w_2_2 | (perr_store[2] & (~perr_clear_w_2_2)))
    perr_store_next_3_3 <= (perr_store_w_3_3 | (perr_store[3] & (~perr_clear_w_3_3)))
    perr_store_next <= cat(perr_store_next_3_3, perr_store_next_2_2, perr_store_next_1_1, perr_store_next_0_0)
    perr_kill_0_0 <= (((~tid_m[1]) & (~tid_m[0])) & perr_store[0])
    perr_kill_1_1 <= (((~tid_m[1]) & tid_m[0]) & perr_store[1])
    perr_kill_2_2 <= ((tid_m[1] & (~tid_m[0])) & perr_store[2])
    perr_kill_3_3 <= ((tid_m[1] & tid_m[0]) & perr_store[3])
    perr_kill <= cat(perr_kill_3_3, perr_kill_2_2, perr_kill_1_1, perr_kill_0_0)
    perr_clear_w_0_0 <= (((((~tid_w[1]) & (~tid_w[0])) & perr_store[0]) & ifu_exu_inst_vld_w) & (~ifu_tlu_flush_w))
    perr_clear_w_1_1 <= (((((~tid_w[1]) & tid_w[0]) & perr_store[1]) & ifu_exu_inst_vld_w) & (~ifu_tlu_flush_w))
    perr_clear_w_2_2 <= ((((tid_w[1] & (~tid_w[0])) & perr_store[2]) & ifu_exu_inst_vld_w) & (~ifu_tlu_flush_w))
    perr_clear_w_3_3 <= ((((tid_w[1] & tid_w[0]) & perr_store[3]) & ifu_exu_inst_vld_w) & (~ifu_tlu_flush_w))
    perr_clear_w <= cat(perr_clear_w_3_3, perr_clear_w_2_2, perr_clear_w_1_1, perr_clear_w_0_0)
    early1_ttype_e_0_0 <= (((~rml_ecl_fill_e) & (~rml_ecl_clean_window_e)) & tag_overflow_trap_e)
    early1_ttype_e_1_1 <= (((~rml_ecl_fill_e) & (~rml_ecl_clean_window_e)) & tag_overflow_trap_e)
    early1_ttype_e_2_2 <= ((fill_trap_e & rml_ecl_wtype_e[0]) | ((~rml_ecl_fill_e) & rml_ecl_clean_window_e))
    early1_ttype_e_3_3 <= ((rml_ecl_fill_e & rml_ecl_wtype_e[1]) | ((((~rml_ecl_fill_e) & (~rml_ecl_clean_window_e)) & (~tag_overflow_trap_e)) & div_e))
    early1_ttype_e_4_4 <= (fill_trap_e & rml_ecl_wtype_e[2])
    early1_ttype_e_5_5 <= ((rml_ecl_fill_e & rml_ecl_other_e) | ((~rml_ecl_fill_e) & ((rml_ecl_clean_window_e | tag_overflow_trap_e) | div_e)))
    early1_ttype_e <= cat(
      lit(0, width: 1), fill_trap_e, fill_trap_e, early1_ttype_e_5_5, early1_ttype_e_4_4,
      early1_ttype_e_3_3, early1_ttype_e_2_2, early1_ttype_e_1_1, early1_ttype_e_0_0
    )
    so <= lit(0, width: 1)
  end
end
