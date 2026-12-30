# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ffu_ctl.v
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

# design/sys/iop/sparc/ffu/rtl/sparc_ffu_ctl.v:41 (fixed configuration)
class SparcFfuCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ffu_ctl"
  end

  output :ffu_exu_rsr_data_mid_m, width: 3
  output :ffu_exu_rsr_data_lo_m, width: 8
  output :ffu_exu_rsr_data_hi_m, width: 32
  output :ctl_vis_subtract
  output :ctl_vis_sel_log
  output :ctl_vis_sel_align
  output :ctl_vis_sel_add
  output :ctl_vis_log_sel_xor
  output :ctl_vis_log_sel_pass
  output :ctl_vis_log_sel_nor
  output :ctl_vis_log_sel_nand
  output :ctl_vis_log_pass_rs2
  output :ctl_vis_log_pass_rs1
  output :ctl_vis_log_pass_const
  output :ctl_vis_log_invert_rs2
  output :ctl_vis_log_invert_rs1
  output :ctl_vis_log_constant
  output :ctl_vis_cin
  output :ctl_vis_align_odd
  output :ctl_vis_align6
  output :ctl_vis_align4
  output :ctl_vis_align2
  output :ctl_vis_align0
  output :ctl_vis_add32
  output :ctl_dp_wsr_data_w2, width: 37
  output :ctl_dp_thr_e, width: 4
  output :ctl_dp_gsr_wsr_w2, width: 4
  output :so
  output :ctl_dp_rst_l
  output :ffu_ifu_fpop_done_w2
  output :ffu_ifu_cc_vld_w2, width: 4
  output :ffu_ifu_cc_w2, width: 8
  output :ffu_ifu_tid_w2, width: 2
  output :ffu_ifu_stallreq
  output :ffu_ifu_ecc_ce_w2
  output :ffu_ifu_ecc_ue_w2
  output :ffu_ifu_err_reg_w2, width: 6
  output :ffu_ifu_err_synd_w2, width: 14
  output :ffu_ifu_fst_ce_w
  output :ffu_lsu_kill_fst_w
  output :ffu_ifu_inj_ack
  output :ffu_lsu_data, width: 17
  output :ffu_lsu_fpop_rq_vld
  output :ffu_lsu_blk_st_va_e, width: 3
  output :ffu_lsu_blk_st_e
  output :ffu_tlu_trap_ieee754
  output :ffu_tlu_trap_other
  output :ffu_tlu_trap_ue
  output :ffu_tlu_ill_inst_m
  output :ffu_tlu_fpu_tid, width: 2
  output :ffu_tlu_fpu_cmplt
  output :ctl_frf_ren
  output :ctl_frf_wen, width: 2
  output :ctl_frf_addr, width: 7
  output :ctl_dp_fp_thr, width: 4
  output :ctl_dp_fcc_w2, width: 8
  output :ctl_dp_ftt_w2, width: 3
  output :ctl_dp_exc_w2, width: 10
  output :ctl_dp_ecc_sel_frf
  output :ctl_dp_output_sel_rs1
  output :ctl_dp_output_sel_rs2
  output :ctl_dp_output_sel_frf
  output :ctl_dp_output_sel_fsr
  output :ctl_dp_rs2_frf_read
  output :ctl_dp_rs2_sel_vis
  output :ctl_dp_rs2_sel_fpu_lsu
  output :ctl_dp_rs2_keep_data
  output :ctl_dp_rd_ecc
  output :ctl_dp_fsr_sel_ld, width: 4
  output :ctl_dp_fsr_sel_fpu, width: 4
  output :ctl_dp_fsr_sel_old, width: 4
  output :ctl_dp_noshift64_frf
  output :ctl_dp_shift_frf_right
  output :ctl_dp_shift_frf_left
  output :ctl_dp_zero_low32_frf
  output :ctl_dp_new_rs1
  output :ctl_dp_sign, width: 2
  output :ctl_dp_flip_fpu
  output :ctl_dp_flip_lsu
  output :ctl_dp_noflip_fpu
  output :ctl_dp_noflip_lsu
  output :ctl_frf_write_synd, width: 14
  input :ifu_tlu_sraddr_d, width: 7
  input :exu_ffu_wsr_inst_e
  input :exu_ffu_gsr_scale_m, width: 5
  input :exu_ffu_gsr_rnd_m, width: 3
  input :exu_ffu_gsr_mask_m, width: 32
  input :exu_ffu_gsr_align_m, width: 3
  input :dp_ctl_gsr_scale_e, width: 5
  input :dp_ctl_gsr_mask_e, width: 32
  input :rclk
  input :si
  input :se
  input :grst_l
  input :arst_l
  input :rst_tri_en
  input :dp_ctl_rs2_sign, width: 2
  input :cpx_vld
  input :cpx_fcmp
  input :cpx_req, width: 4
  input :cpx_fccval, width: 2
  input :cpx_fpexc, width: 5
  input :dp_ctl_fsr_fcc, width: 8
  input :dp_ctl_fsr_rnd, width: 2
  input :dp_ctl_fsr_tem, width: 5
  input :dp_ctl_fsr_aexc, width: 5
  input :dp_ctl_fsr_cexc, width: 5
  input :dp_ctl_synd_out_low, width: 7
  input :dp_ctl_synd_out_high, width: 7
  input :ifu_ffu_fpop1_d
  input :ifu_ffu_fpop2_d
  input :ifu_ffu_visop_d
  input :ifu_ffu_fpopcode_d, width: 9
  input :ifu_ffu_frs1_d, width: 5
  input :ifu_ffu_frs2_d, width: 5
  input :ifu_ffu_frd_d, width: 5
  input :ifu_ffu_fld_d
  input :ifu_ffu_fst_d
  input :ifu_ffu_ldst_single_d
  input :ifu_ffu_tid_d, width: 2
  input :ifu_ffu_fcc_num_d, width: 2
  input :ifu_ffu_mvcnd_m
  input :ifu_ffu_inj_frferr
  input :ifu_exu_ecc_mask, width: 7
  input :ifu_ffu_ldfsr_d
  input :ifu_ffu_ldxfsr_d
  input :ifu_ffu_stfsr_d
  input :ifu_ffu_quad_op_e
  input :ifu_tlu_inst_vld_w
  input :lsu_ffu_flush_pipe_w
  input :ifu_tlu_flush_w
  input :lsu_ffu_ack
  input :lsu_ffu_ld_vld
  input :lsu_ffu_bld_cnt_w, width: 3
  input :dp_ctl_ld_fcc, width: 8
  input :ifu_exu_nceen_e
  input :ifu_exu_disable_ce_e
  input :lsu_ffu_blk_asi_e
  input :exu_ffu_ist_e
  input :ifu_tlu_flsh_inst_e
  input :ifu_lsu_ld_inst_e
  input :lsu_ffu_stb_full0
  input :lsu_ffu_stb_full1
  input :lsu_ffu_stb_full2
  input :lsu_ffu_stb_full3
  input :lsu_ffu_st_dtlb_perr_g

  wire :clk
  wire :reset
  wire :ffu_reset_l
  wire :fpop_size_0
  wire :fpop_size_1
  wire :fpop_high_0
  wire :fpop_high_2
  wire :fpop_high_4
  wire :fpop_high_5
  wire :fpop_high_6
  wire :fpop_high_8
  wire :fpop_high_a
  wire :fpop_high_c
  wire :fpop_high_d
  wire :fpop_high_e
  wire :fpop_high_10
  wire :fpop_high_18
  wire :fpop_low_1
  wire :fpop_low_2
  wire :fpop_low_4
  wire :fpop_low_5
  wire :fpop_low_6
  wire :fpop_low_8
  wire :fpop_low_9
  wire :fpop_low_a
  wire :fpop_low_d
  wire :fpop_low_e
  wire :source_single_e
  wire :source_single_next
  wire :source_single
  wire :dest_single_e
  wire :dest_single_next
  wire :dest_single
  wire :frs1_e, width: 5
  wire :rs1_e, width: 6
  wire :rs1_next, width: 6
  wire :rs1, width: 6
  wire :frs2_e, width: 5
  wire :rs2_e, width: 6
  wire :frd_e, width: 5
  wire :ldst_single_e
  wire :rd_e, width: 6
  wire :st_rd_d, width: 5
  wire :write_addr, width: 5
  wire :rs2_next, width: 6
  wire :rs2, width: 6
  wire :rd_next, width: 6
  wire :rd, width: 6
  wire :blk_rd, width: 5
  wire :is_fpop_d
  wire :shift_frf_rs2_m
  wire :shift_frf_rs1_w
  wire :shift_frf_right_next
  wire :shift_frf_right
  wire :shift_frf_left_next
  wire :shift_frf_left
  wire :noshift64_frf_next
  wire :noshift64_frf
  wire :abs_w
  wire :neg_w
  wire :cond_move_e
  wire :cond_move_m
  wire :move_e
  wire :move_m
  wire :move_m_valid
  wire :move_w
  wire :move_w_valid
  wire :move_w2
  wire :move_w2_vld
  wire :move_wen_m
  wire :move_wen_w
  wire :move_wen_w2
  wire :move_wen_w2_valid
  wire :vis_nofrf_e
  wire :ren_rs2_e
  wire :ren_rs2_e_vld
  wire :ren_rs2_m
  wire :ren_rs2_m_vld
  wire :ren_rs2_w
  wire :ren_rs2_w2
  wire :ren_rs2_w3
  wire :ren_rs2_w4
  wire :ren_rs1_e
  wire :ren_rs1_m
  wire :ren_rs1_w
  wire :ren_rs1_w_vld
  wire :ren_rs1_w2_vld
  wire :ren_rs1_w2
  wire :ren_rs1_w3
  wire :ren_rs1_w4
  wire :ren_rs1_w5
  wire :read_rs1
  wire :read_rs2
  wire :read_rd
  wire :read_bst
  wire :fpu_op_e
  wire :fpu_op_m
  wire :fpu_op_w_vld
  wire :fpu_op_w
  wire :fpu_op_w2
  wire :fpu_op_w2_vld
  wire :fpu_op_w3
  wire :fpu_op_w3_vld
  wire :any_op_e
  wire :any_op_m
  wire :any_op_w
  wire :any_op_w2
  wire :any_op_m_valid
  wire :visop_e
  wire :visop_m
  wire :visop_w_vld
  wire :fld_e
  wire :fld_m
  wire :fst_e
  wire :fst_m
  wire :fst_w
  wire :zero_lower_data_next
  wire :fpop1_e
  wire :fpop2_e
  wire :fpop1_next
  wire :fpop1
  wire :fpop2_next
  wire :fpop2
  wire :visop_next
  wire :visop
  wire :kill_m
  wire :killed_w
  wire :kill_w
  wire :kill_unimpl_w
  wire :kill_fp
  wire :kill_eccchk_w
  wire :flush_w
  wire :flush_w2
  wire :tid_next, width: 2
  wire :tid, width: 2
  wire :extra_tid, width: 2
  wire :opf_next, width: 9
  wire :opf, width: 9
  wire :early_frf_rnum, width: 5
  wire :frf_rnum, width: 5
  wire :frf_tid, width: 2
  wire :fpu_rnd, width: 2
  wire :thr_match_mw2
  wire :thr_match_ww2
  wire :thr_match_fpw2
  wire :tid_e, width: 2
  wire :tid_m, width: 2
  wire :tid_w, width: 2
  wire :tid_w2, width: 2
  wire :fpop1_ready_w2_next
  wire :fpop2_ready_w3_next
  wire :fpop1_ready_w2
  wire :fpop2_ready_w3
  wire :issue_fpop2
  wire :ldfsr
  wire :ldxfsr
  wire :stfsr_e
  wire :stfsr_w
  wire :stfsr_qual_w
  wire :ldfsr_vld
  wire :ldxfsr_vld
  wire :stfsr_w2
  wire :stfsr_w2_vld
  wire :clear_ftt
  wire :ldfsr_next, width: 2
  wire :is_fpu_result
  wire :output_sel_rs1_next
  wire :output_sel_frf_next
  wire :output_sel_fsr_next
  wire :output_sel_rs2_next
  wire :output_sel_rs1
  wire :output_sel_frf
  wire :output_sel_fsr
  wire :output_sel_rs2
  wire :ffu_op_done_next
  wire :ffu_op_done
  wire :ffu_op_done_vld
  wire :external_wen_next
  wire :lsu_pkt_vld
  wire :lsu_pkt_type, width: 2
  wire :store_ready
  wire :load_pending
  wire :load_pending_next
  wire :blk_ld_done
  wire :blk_ld_m
  wire :blk_load_pending
  wire :blk_load_pending_next
  wire :fp_pending
  wire :fp_pending_next
  wire :fcc_num_dec, width: 4
  wire :fcc_num, width: 2
  wire :fcc_num_next, width: 2
  wire :fpu_fcc, width: 8
  wire :fp_exc_w2, width: 10
  wire :fcc_sel_fpu
  wire :fcc_sel_ldx
  wire :fcc_sel_ld
  wire :fcc_sel_old
  wire :cc_changed
  wire :rf_wen
  wire :rf_wen_next
  wire :rf_ecc_gen_next
  wire :rf_ecc_gen
  wire :vis_wen_next
  wire :vis_result
  wire :fsr_tem_d1, width: 5
  wire :ieee_trap
  wire :take_ieee_trap
  wire :take_other_trap
  wire :ieee_trap_vec, width: 5
  wire :fpexc_nxc
  wire :fpexc_ofc
  wire :fpexc_ufc
  wire :error_detected, width: 2
  wire :possible_ue, width: 2
  wire :ce, width: 2
  wire :prev_err_detected, width: 2
  wire :prev_poss_ue, width: 2
  wire :rollback_fst_m
  wire :rollback_fst_w
  wire :rollback_rs2_w2
  wire :rollback_rs1_w3
  wire :rollback_c1_next
  wire :rollback_c1
  wire :rollback_c1_vld
  wire :rollback_c2
  wire :rollback_c3
  wire :rolled_back_next
  wire :rolled_back
  wire :chk_rs1_w2
  wire :check_ecc_next
  wire :chk_ecc_m, width: 2
  wire :chk_ecc_w, width: 2
  wire :chk_ecc_w2, width: 2
  wire :chk_ecc, width: 2
  wire :chk_ecc_prev, width: 2
  wire :disable_ce_m
  wire :disable_ce_w
  wire :fst_ce_w
  wire :fst_ue_w
  wire :fst_ce_w2
  wire :fst_ue_w2
  wire :rs2_ce_w2
  wire :rs2_ue_w2
  wire :rs2_fst_ce_w2_vld
  wire :rs2_fst_ue_w2_vld
  wire :rs2_fst_ce_w3
  wire :rs2_fst_ue_w3
  wire :rs1_ce_w3
  wire :ce_w3
  wire :ue_w3
  wire :nceen
  wire :nceen_next
  wire :ue_trap_w3
  wire :previous_ce, width: 2
  wire :previous_ue
  wire :ecc_wen_next, width: 2
  wire :ecc_wen_gen_next, width: 2
  wire :ecc_wen_gen, width: 2
  wire :ecc_wen, width: 2
  wire :inject_err_next
  wire :err_data, width: 7
  wire :inject_err
  wire :wen_rs1_ecc
  wire :wen_rs2_ecc
  wire :ecc_kill_rs2_w2
  wire :new_err_synd, width: 14
  wire :err_synd_d1, width: 14
  wire :err_synd_next, width: 14
  wire :new_err_reg, width: 6
  wire :err_reg_next, width: 6
  wire :err_reg_d1, width: 6
  wire :log_new_err
  wire :kill_st_ce_w
  wire :possible_kill_st_ue_m
  wire :possible_kill_st_ce_m
  wire :possible_kill_st_ue_w
  wire :possible_kill_st_ce_w
  wire :unimpl_op_e
  wire :unimpl_op_all_e
  wire :unimpl_op_m
  wire :unimpl_op_w
  wire :unimpl_qual_w
  wire :unimpl_qual_w2
  wire :unimpl_op_w2
  wire :illegal_vis_e
  wire :illegal_vis_m
  wire :illegal_blk_m
  wire :illegal_rs1_e
  wire :illegal_field_e
  wire :convert_op_e
  wire :cpx_vld_d1
  wire :cpx_fcmp_d1
  wire :cpx_req_d1, width: 4
  wire :cpx_fccval_d1, width: 2
  wire :cpx_fpexc_d1, width: 5
  wire :bst_m
  wire :bst_w
  wire :st_dtlb_perr_w2_l
  wire :can_issue_bst_c2
  wire :other_mem_op_e
  wire :bst_rs, width: 6
  wire :bst_cnt, width: 3
  wire :bst_cnt_next, width: 3
  wire :bst_read_req
  wire :bst_issue_c1
  wire :bst_issue_c2
  wire :bst_issue_c3
  wire :bst_issue_c4
  wire :bst_issue_c5
  wire :bst_issue_c6
  wire :bst_issue_c1_next
  wire :bst_issue_c2_next
  wire :bst_issue_c3_next
  wire :bst_issue_c4_next
  wire :bst_issue_c5_next
  wire :bst_issue_c6_next
  wire :bst_done
  wire :bld_cnt_d1, width: 3
  wire :bld_cnt_d2, width: 3
  wire :bld_cnt_d3, width: 3
  wire :stb_full0
  wire :stb_full1
  wire :stb_full2
  wire :stb_full3
  wire :stb_full_c2
  wire :bst_stall_cnt, width: 6
  wire :bst_stall_cnt_next, width: 6
  wire :bst_stall_req
  wire :bst_stall_req_next
  wire :fld_done
  wire :ld_ret
  wire :bst_ce_c4
  wire :bst_ue_c4
  wire :fixed_bst_ce
  wire :fixed_bst_ce_next
  wire :blk_asi_m
  wire :flip_fpu
  wire :flip_lsu
  wire :cc_changed_w2
  wire :update_cexc
  wire :gen_synd_d1, width: 14
  wire :gen_par_hi
  wire :gen_par_low
  wire :error_inj_data, width: 7
  wire :rstff_si
  wire :cpx_dff_din, width: 13
  wire :cpx_dff_q, width: 13
  wire :cpx_dff_si, width: 13
  wire :lsu_bld_cnt1_dff_q, width: 3
  wire :lsu_bld_cnt1_dff_si, width: 3
  wire :lsu_bld_cnt2_dff_q, width: 3
  wire :lsu_bld_cnt2_dff_si, width: 3
  wire :lsu_bld_cnt3_dff_q, width: 3
  wire :lsu_bld_cnt3_dff_si, width: 3
  wire :fpop_d2e_din, width: 3
  wire :fpop_d2e_q, width: 3
  wire :fpop_d2e_si, width: 3
  wire :fpop_dff_din, width: 3
  wire :fpop_dff_q, width: 3
  wire :fpop_dff_si, width: 3
  wire :qopm_ff_si
  wire :qopw_ff_si
  wire :qopw2_ff_si
  wire :ldpend_dff_si
  wire :blk_ldpend_dff_si
  wire :fppend_dff_si
  wire :rs1_d2e_q, width: 5
  wire :rs1_d2e_si, width: 5
  wire :rs1_mux_dout, width: 6
  wire :rs1_mux_sel0
  wire :rs1_dff_q, width: 6
  wire :rs1_dff_si, width: 6
  wire :rs2_d2e_q, width: 5
  wire :rs2_d2e_si, width: 5
  wire :rs2_mux_dout, width: 6
  wire :rs2_mux_sel0
  wire :rs2_dff_q, width: 6
  wire :rs2_dff_si, width: 6
  wire :rd_d2e_din, width: 6
  wire :rd_d2e_q, width: 6
  wire :rd_d2e_si, width: 6
  wire :rd_mux_dout, width: 6
  wire :rd_mux_sel0
  wire :rd_dff_q, width: 6
  wire :rd_dff_si, width: 6
  wire :source_single_mux_sel0
  wire :source_single_dff_si
  wire :dest_single_dff_si
  wire :tid_mux_dout, width: 2
  wire :tid_mux_sel0
  wire :tid_dff_q, width: 2
  wire :tid_dff_si, width: 2
  wire :extra_tid_dff_q, width: 2
  wire :extra_tid_dff_si, width: 2
  wire :fcc_mux_dout, width: 2
  wire :fcc_mux_sel0
  wire :fcc_dff_q, width: 2
  wire :fcc_dff_si, width: 2
  wire :ldfsr_mux_dout, width: 2
  wire :ldfsr_mux_in0, width: 2
  wire :ldfsr_mux_in1, width: 2
  wire :ldfsr_mux_sel0
  wire :ldfsr_dff_q, width: 2
  wire :ldfsr_dff_si, width: 2
  wire :opf_mux_dout, width: 9
  wire :opf_mux_sel0
  wire :opf_dff_q, width: 9
  wire :opf_dff_si, width: 9
  wire :fop_e2m_si
  wire :fop_m2w_si
  wire :fop_w2w2_si
  wire :fst_d2e_si
  wire :fst_e2m_si
  wire :fst_m2w_si
  wire :fld_d2e_si
  wire :fld_e2m_si
  wire :ren_rs2_e2m_si
  wire :ren_rs2_m2w_si
  wire :ren_rs2_w2w2_si
  wire :ren_rs2_w22w3_si
  wire :ren_rs2_w32w4_si
  wire :ren_rs1_e2m_si
  wire :ren_rs1_m2w_si
  wire :ren_rs1_w2w2_si
  wire :ren_rs1_w22w3_si
  wire :ren_rs1_w32w4_si
  wire :ren_rs1_w42w5_si
  wire :cond_move_e2m_si
  wire :move_e2m_si
  wire :move_m2w_si
  wire :move_wen_m2w_si
  wire :move_wen_w2w2_si
  wire :move_wdff_si
  wire :stfsr_d2e_si
  wire :fpu_op_e2m_si
  wire :fpu_op_m2w_si
  wire :fpu_op_w2w2_si
  wire :fpu_op_w22w3_si
  wire :tid_d2e_q, width: 2
  wire :tid_d2e_si, width: 2
  wire :tid_e2m_q, width: 2
  wire :tid_e2m_si, width: 2
  wire :tid_m2w_q, width: 2
  wire :tid_m2w_si, width: 2
  wire :tid_w2w2_q, width: 2
  wire :tid_w2w2_si, width: 2
  wire :dff_killed_w_si
  wire :dff_flush_w2_si
  wire :shift_frf_right_dff_si
  wire :shift_frf_left_dff_si
  wire :noshift64_dff_si
  wire :noshift32_dff_si
  wire :fpop1_w2_dff_si
  wire :fpop2_w22w3_si
  wire :output_sel_dff_din, width: 4
  wire :output_sel_dff_q, width: 4
  wire :output_sel_dff_si, width: 4
  wire :sfsrw_ff_si
  wire :stfsr_wdff_si
  wire :stb_full_mux_sel0
  wire :stb_full_mux_sel1
  wire :stb_full_mux_sel2
  wire :stb_full_mux_sel3
  wire :st_dtlbperr_ff_din
  wire :st_dtlbperr_ff_si
  wire :stb_full_dff_din, width: 4
  wire :stb_full_dff_q, width: 4
  wire :stb_full_dff_si, width: 4
  wire :blk_asi_dff_si
  wire :bst_fix_ce_dff_si
  wire :bst_cnt_dff_q, width: 3
  wire :bst_cnt_dff_si, width: 3
  wire :bst_m2w_si
  wire :bst_issue_c1_dff_si
  wire :bst_issue_c2_dff_si
  wire :bst_issue_c3_dff_si
  wire :bst_issue_c4_dff_si
  wire :bst_issue_c5_dff_si
  wire :bst_issue_c6_dff_si
  wire :bst_stall_cntdff_q, width: 6
  wire :bst_stall_cntdff_si, width: 6
  wire :bst_stall_reqdff_si
  wire :rf_eccgen_dff_si
  wire :rf_wen_dff_si
  wire :frf_rnum_mux_dout, width: 5
  wire :frf_rnum_mux_sel0
  wire :ffu_op_done_dff_si
  wire :ffu_op_done2_dff_si
  wire :fcc_ret_mux_dout, width: 8
  wire :fcc_ret_mux_in0, width: 8
  wire :fcc_ret_mux_in1, width: 8
  wire :fcc_ret_mux_in2, width: 8
  wire :fcc_ret_mux_in3, width: 8
  wire :fcc_ret_mux_sel0
  wire :fcc_ret_mux_sel1
  wire :fcc_ret_mux_sel2
  wire :fcc_ret_mux_sel3
  wire :fcc_set_mux_dout, width: 8
  wire :fcc_set_mux_in3, width: 8
  wire :cc_changed_dff_si
  wire :cc_next_q, width: 8
  wire :cc_next_si, width: 8
  wire :illegal_vis_e2m_si
  wire :tem_dff_si, width: 5
  wire :trap_ieee_dff_si
  wire :gen_synd_dff_din, width: 14
  wire :gen_synd_dff_q, width: 14
  wire :gen_synd_dff_si, width: 14
  wire :err_data_dff_q, width: 7
  wire :err_data_dff_si, width: 7
  wire :err_cntl_si
  wire :check_ecc_dff_si
  wire :chk_ecc_dff_q, width: 2
  wire :chk_ecc_dff_si, width: 2
  wire :rollback_m2w_si
  wire :possible_ue_dff_q, width: 2
  wire :possible_ue_dff_si, width: 2
  wire :ce_dff_q, width: 2
  wire :ce_dff_si, width: 2
  wire :err_det_dff_q, width: 2
  wire :err_det_dff_si, width: 2
  wire :ecc_wen1_dff_q, width: 2
  wire :ecc_wen1_dff_si, width: 2
  wire :ecc_wen2_dff_q, width: 2
  wire :ecc_wen2_dff_si, width: 2
  wire :disable_ce_e2m_si
  wire :disable_ce_m2w_si
  wire :ce_w2w2_si
  wire :ue_w2w2_si
  wire :ce_w22w3_si
  wire :ue_w22w3_si
  wire :err_reg_dff_q, width: 6
  wire :err_reg_dff_si, width: 6
  wire :err_synd_d1ff_q, width: 14
  wire :err_synd_d1ff_si, width: 14
  wire :nceen_dff_si
  wire :kill_fst_ce_dff_si
  wire :kill_fst_ue_dff_si
  wire :rollback_dff_din, width: 3
  wire :rollback_dff_q, width: 3
  wire :rollback_dff_si, width: 3
  wire :rollback_state_si
  wire :visctl_fpu_rnd, width: 2
  wire :visctl_ffu_exu_rsr_data_hi_m, width: 32
  wire :visctl_ffu_exu_rsr_data_mid_m, width: 3
  wire :visctl_ffu_exu_rsr_data_lo_m, width: 8
  wire :visctl_ctl_dp_wsr_data_w2, width: 37
  wire :visctl_ctl_dp_gsr_wsr_w2, width: 4
  wire :visctl_ctl_dp_thr_e, width: 4
  wire :visctl_ifu_ffu_rnd_e, width: 3
  wire :rs1_e_0_0
  wire :rs1_e_1_1
  wire :rs1_e_4_2, width: 3
  wire :rs1_e_5_5
  wire :rs2_e_0_0
  wire :rs2_e_1_1
  wire :rs2_e_4_2, width: 3
  wire :rs2_e_5_5
  wire :rd_e_0_0
  wire :rd_e_1_1
  wire :rd_e_4_2, width: 3
  wire :rd_e_5_5
  wire :ctl_dp_sign_0_0
  wire :ctl_dp_sign_1_1
  wire :ctl_frf_wen_0_0
  wire :ctl_frf_wen_1_1
  wire :ctl_dp_fp_thr_0_0
  wire :ctl_dp_fp_thr_1_1
  wire :ctl_dp_fp_thr_2_2
  wire :ctl_dp_fp_thr_3_3
  wire :fcc_num_dec_0_0
  wire :fcc_num_dec_1_1
  wire :fcc_num_dec_2_2
  wire :fcc_num_dec_3_3
  wire :fp_exc_w2_4_0, width: 5
  wire :fp_exc_w2_5_5
  wire :fp_exc_w2_6_6
  wire :fp_exc_w2_7_7
  wire :fp_exc_w2_8_8
  wire :fp_exc_w2_9_9
  wire :ctl_dp_exc_w2_4_0, width: 5
  wire :ctl_dp_exc_w2_9_5, width: 5
  wire :chk_ecc_m_0_0
  wire :chk_ecc_m_1_1
  wire :chk_ecc_w_0_0
  wire :chk_ecc_w_1_1
  wire :chk_ecc_w2_0_0
  wire :chk_ecc_w2_1_1
  wire :error_detected_0_0
  wire :error_detected_1_1
  wire :possible_ue_0_0
  wire :possible_ue_1_1
  wire :ce_0_0
  wire :ce_1_1
  wire :new_err_synd_6_0, width: 7
  wire :new_err_synd_13_7, width: 7

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :ffu_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :cpx_dff, DffS7, SIZE: 13
  port :cpx_dff_din => [:cpx_dff, :din]
  port :clk => [:cpx_dff, :clk]
  port [:cpx_dff, :q] => :cpx_dff_q
  port :se => [:cpx_dff, :se]
  port :cpx_dff_si => [:cpx_dff, :si]

  instance :lsu_bld_cnt1_dff, DffS67, SIZE: 3
  port :lsu_ffu_bld_cnt_w => [:lsu_bld_cnt1_dff, :din]
  port :clk => [:lsu_bld_cnt1_dff, :clk]
  port [:lsu_bld_cnt1_dff, :q] => :lsu_bld_cnt1_dff_q
  port :se => [:lsu_bld_cnt1_dff, :se]
  port :lsu_bld_cnt1_dff_si => [:lsu_bld_cnt1_dff, :si]

  instance :lsu_bld_cnt2_dff, DffS67, SIZE: 3
  port :bld_cnt_d1 => [:lsu_bld_cnt2_dff, :din]
  port :clk => [:lsu_bld_cnt2_dff, :clk]
  port [:lsu_bld_cnt2_dff, :q] => :lsu_bld_cnt2_dff_q
  port :se => [:lsu_bld_cnt2_dff, :se]
  port :lsu_bld_cnt2_dff_si => [:lsu_bld_cnt2_dff, :si]

  instance :lsu_bld_cnt3_dff, DffS67, SIZE: 3
  port :bld_cnt_d2 => [:lsu_bld_cnt3_dff, :din]
  port :clk => [:lsu_bld_cnt3_dff, :clk]
  port [:lsu_bld_cnt3_dff, :q] => :lsu_bld_cnt3_dff_q
  port :se => [:lsu_bld_cnt3_dff, :se]
  port :lsu_bld_cnt3_dff_si => [:lsu_bld_cnt3_dff, :si]

  instance :fpop_d2e, DffS67, SIZE: 3
  port :fpop_d2e_din => [:fpop_d2e, :din]
  port :clk => [:fpop_d2e, :clk]
  port [:fpop_d2e, :q] => :fpop_d2e_q
  port :se => [:fpop_d2e, :se]
  port :fpop_d2e_si => [:fpop_d2e, :si]

  instance :fpop_dff, DffS67, SIZE: 3
  port :fpop_dff_din => [:fpop_dff, :din]
  port :clk => [:fpop_dff, :clk]
  port [:fpop_dff, :q] => :fpop_dff_q
  port :se => [:fpop_dff, :se]
  port :fpop_dff_si => [:fpop_dff, :si]

  instance :qopm_ff, DffS0, SIZE: 1
  port :unimpl_op_all_e => [:qopm_ff, :din]
  port :clk => [:qopm_ff, :clk]
  port [:qopm_ff, :q] => :unimpl_op_m
  port :se => [:qopm_ff, :se]
  port :qopm_ff_si => [:qopm_ff, :si]

  instance :qopw_ff, DffS0, SIZE: 1
  port :unimpl_op_m => [:qopw_ff, :din]
  port :clk => [:qopw_ff, :clk]
  port [:qopw_ff, :q] => :unimpl_op_w
  port :se => [:qopw_ff, :se]
  port :qopw_ff_si => [:qopw_ff, :si]

  instance :qopw2_ff, DffS0, SIZE: 1
  port :unimpl_qual_w => [:qopw2_ff, :din]
  port :clk => [:qopw2_ff, :clk]
  port [:qopw2_ff, :q] => :unimpl_op_w2
  port :se => [:qopw2_ff, :se]
  port :qopw2_ff_si => [:qopw2_ff, :si]

  instance :ldpend_dff, DffrS246, SIZE: 1
  port :load_pending_next => [:ldpend_dff, :din]
  port :clk => [:ldpend_dff, :clk]
  port :reset => [:ldpend_dff, :rst]
  port [:ldpend_dff, :q] => :load_pending
  port :se => [:ldpend_dff, :se]
  port :ldpend_dff_si => [:ldpend_dff, :si]

  instance :blk_ldpend_dff, DffrS246, SIZE: 1
  port :blk_load_pending_next => [:blk_ldpend_dff, :din]
  port :clk => [:blk_ldpend_dff, :clk]
  port :reset => [:blk_ldpend_dff, :rst]
  port [:blk_ldpend_dff, :q] => :blk_load_pending
  port :se => [:blk_ldpend_dff, :se]
  port :blk_ldpend_dff_si => [:blk_ldpend_dff, :si]

  instance :fppend_dff, DffrS246, SIZE: 1
  port :fp_pending_next => [:fppend_dff, :din]
  port :clk => [:fppend_dff, :clk]
  port :reset => [:fppend_dff, :rst]
  port [:fppend_dff, :q] => :fp_pending
  port :se => [:fppend_dff, :se]
  port :fppend_dff_si => [:fppend_dff, :si]

  instance :rs1_d2e, DffS101, SIZE: 5
  port :ifu_ffu_frs1_d => [:rs1_d2e, :din]
  port :clk => [:rs1_d2e, :clk]
  port [:rs1_d2e, :q] => :rs1_d2e_q
  port :se => [:rs1_d2e, :se]
  port :rs1_d2e_si => [:rs1_d2e, :si]

  instance :rs1_mux, Mux2ds142, SIZE: 6
  port [:rs1_mux, :dout] => :rs1_mux_dout
  port :rs1 => [:rs1_mux, :in0]
  port :rs1_e => [:rs1_mux, :in1]
  port :rs1_mux_sel0 => [:rs1_mux, :sel0]
  port :any_op_e => [:rs1_mux, :sel1]

  instance :rs1_dff, DffS98, SIZE: 6
  port :rs1_next => [:rs1_dff, :din]
  port :clk => [:rs1_dff, :clk]
  port [:rs1_dff, :q] => :rs1_dff_q
  port :se => [:rs1_dff, :se]
  port :rs1_dff_si => [:rs1_dff, :si]

  instance :rs2_d2e, DffS101, SIZE: 5
  port :ifu_ffu_frs2_d => [:rs2_d2e, :din]
  port :clk => [:rs2_d2e, :clk]
  port [:rs2_d2e, :q] => :rs2_d2e_q
  port :se => [:rs2_d2e, :se]
  port :rs2_d2e_si => [:rs2_d2e, :si]

  instance :rs2_mux, Mux2ds142, SIZE: 6
  port [:rs2_mux, :dout] => :rs2_mux_dout
  port :rs2 => [:rs2_mux, :in0]
  port :rs2_e => [:rs2_mux, :in1]
  port :rs2_mux_sel0 => [:rs2_mux, :sel0]
  port :any_op_e => [:rs2_mux, :sel1]

  instance :rs2_dff, DffS98, SIZE: 6
  port :rs2_next => [:rs2_dff, :din]
  port :clk => [:rs2_dff, :clk]
  port [:rs2_dff, :q] => :rs2_dff_q
  port :se => [:rs2_dff, :se]
  port :rs2_dff_si => [:rs2_dff, :si]

  instance :rd_d2e, DffS98, SIZE: 6
  port :rd_d2e_din => [:rd_d2e, :din]
  port :clk => [:rd_d2e, :clk]
  port [:rd_d2e, :q] => :rd_d2e_q
  port :se => [:rd_d2e, :se]
  port :rd_d2e_si => [:rd_d2e, :si]

  instance :rd_mux, Mux2ds142, SIZE: 6
  port [:rd_mux, :dout] => :rd_mux_dout
  port :rd => [:rd_mux, :in0]
  port :rd_e => [:rd_mux, :in1]
  port :rd_mux_sel0 => [:rd_mux, :sel0]
  port :any_op_e => [:rd_mux, :sel1]

  instance :rd_dff, DffS98, SIZE: 6
  port :rd_next => [:rd_dff, :din]
  port :clk => [:rd_dff, :clk]
  port [:rd_dff, :q] => :rd_dff_q
  port :se => [:rd_dff, :se]
  port :rd_dff_si => [:rd_dff, :si]

  instance :source_single_mux, Mux2ds77, SIZE: 1
  port [:source_single_mux, :dout] => :source_single_next
  port :source_single => [:source_single_mux, :in0]
  port :source_single_e => [:source_single_mux, :in1]
  port :source_single_mux_sel0 => [:source_single_mux, :sel0]
  port :any_op_e => [:source_single_mux, :sel1]

  instance :source_single_dff, DffS0, SIZE: 1
  port :source_single_next => [:source_single_dff, :din]
  port :clk => [:source_single_dff, :clk]
  port [:source_single_dff, :q] => :source_single
  port :se => [:source_single_dff, :se]
  port :source_single_dff_si => [:source_single_dff, :si]

  instance :dest_single_dff, DffS0, SIZE: 1
  port :dest_single_next => [:dest_single_dff, :din]
  port :clk => [:dest_single_dff, :clk]
  port [:dest_single_dff, :q] => :dest_single
  port :se => [:dest_single_dff, :se]
  port :dest_single_dff_si => [:dest_single_dff, :si]

  instance :tid_mux, Mux2ds104, SIZE: 2
  port [:tid_mux, :dout] => :tid_mux_dout
  port :tid => [:tid_mux, :in0]
  port :tid_e => [:tid_mux, :in1]
  port :tid_mux_sel0 => [:tid_mux, :sel0]
  port :any_op_e => [:tid_mux, :sel1]

  instance :tid_dff, DffS76, SIZE: 2
  port :tid_next => [:tid_dff, :din]
  port :clk => [:tid_dff, :clk]
  port [:tid_dff, :q] => :tid_dff_q
  port :se => [:tid_dff, :se]
  port :tid_dff_si => [:tid_dff, :si]

  instance :extra_tid_dff, DffS76, SIZE: 2
  port :tid_next => [:extra_tid_dff, :din]
  port :clk => [:extra_tid_dff, :clk]
  port [:extra_tid_dff, :q] => :extra_tid_dff_q
  port :se => [:extra_tid_dff, :se]
  port :extra_tid_dff_si => [:extra_tid_dff, :si]

  instance :fcc_mux, Mux2ds104, SIZE: 2
  port [:fcc_mux, :dout] => :fcc_mux_dout
  port :fcc_num => [:fcc_mux, :in0]
  port :ifu_ffu_fcc_num_d => [:fcc_mux, :in1]
  port :fcc_mux_sel0 => [:fcc_mux, :sel0]
  port :is_fpop_d => [:fcc_mux, :sel1]

  instance :fcc_dff, DffS76, SIZE: 2
  port :fcc_num_next => [:fcc_dff, :din]
  port :clk => [:fcc_dff, :clk]
  port [:fcc_dff, :q] => :fcc_dff_q
  port :se => [:fcc_dff, :se]
  port :fcc_dff_si => [:fcc_dff, :si]

  instance :ldfsr_mux, Mux2ds104, SIZE: 2
  port [:ldfsr_mux, :dout] => :ldfsr_mux_dout
  port :ldfsr_mux_in0 => [:ldfsr_mux, :in0]
  port :ldfsr_mux_in1 => [:ldfsr_mux, :in1]
  port :ldfsr_mux_sel0 => [:ldfsr_mux, :sel0]
  port :ifu_ffu_fld_d => [:ldfsr_mux, :sel1]

  instance :ldfsr_dff, DffS76, SIZE: 2
  port :ldfsr_next => [:ldfsr_dff, :din]
  port :clk => [:ldfsr_dff, :clk]
  port [:ldfsr_dff, :q] => :ldfsr_dff_q
  port :se => [:ldfsr_dff, :se]
  port :ldfsr_dff_si => [:ldfsr_dff, :si]

  instance :opf_mux, Mux2ds352, SIZE: 9
  port [:opf_mux, :dout] => :opf_mux_dout
  port :opf => [:opf_mux, :in0]
  port :ifu_ffu_fpopcode_d => [:opf_mux, :in1]
  port :opf_mux_sel0 => [:opf_mux, :sel0]
  port :is_fpop_d => [:opf_mux, :sel1]

  instance :opf_dff, DffS82, SIZE: 9
  port :opf_next => [:opf_dff, :din]
  port :clk => [:opf_dff, :clk]
  port [:opf_dff, :q] => :opf_dff_q
  port :se => [:opf_dff, :se]
  port :opf_dff_si => [:opf_dff, :si]

  instance :fop_e2m, DffS0, SIZE: 1
  port :any_op_e => [:fop_e2m, :din]
  port :clk => [:fop_e2m, :clk]
  port [:fop_e2m, :q] => :any_op_m
  port :se => [:fop_e2m, :se]
  port :fop_e2m_si => [:fop_e2m, :si]

  instance :fop_m2w, DffS0, SIZE: 1
  port :any_op_m_valid => [:fop_m2w, :din]
  port :clk => [:fop_m2w, :clk]
  port [:fop_m2w, :q] => :any_op_w
  port :se => [:fop_m2w, :se]
  port :fop_m2w_si => [:fop_m2w, :si]

  instance :fop_w2w2, DffS0, SIZE: 1
  port :any_op_w => [:fop_w2w2, :din]
  port :clk => [:fop_w2w2, :clk]
  port [:fop_w2w2, :q] => :any_op_w2
  port :se => [:fop_w2w2, :se]
  port :fop_w2w2_si => [:fop_w2w2, :si]

  instance :fst_d2e, DffS0, SIZE: 1
  port :ifu_ffu_fst_d => [:fst_d2e, :din]
  port :clk => [:fst_d2e, :clk]
  port [:fst_d2e, :q] => :fst_e
  port :se => [:fst_d2e, :se]
  port :fst_d2e_si => [:fst_d2e, :si]

  instance :fst_e2m, DffS0, SIZE: 1
  port :fst_e => [:fst_e2m, :din]
  port :clk => [:fst_e2m, :clk]
  port [:fst_e2m, :q] => :fst_m
  port :se => [:fst_e2m, :se]
  port :fst_e2m_si => [:fst_e2m, :si]

  instance :fst_m2w, DffS0, SIZE: 1
  port :fst_m => [:fst_m2w, :din]
  port :clk => [:fst_m2w, :clk]
  port [:fst_m2w, :q] => :fst_w
  port :se => [:fst_m2w, :se]
  port :fst_m2w_si => [:fst_m2w, :si]

  instance :fld_d2e, DffS0, SIZE: 1
  port :ifu_ffu_fld_d => [:fld_d2e, :din]
  port :clk => [:fld_d2e, :clk]
  port [:fld_d2e, :q] => :fld_e
  port :se => [:fld_d2e, :se]
  port :fld_d2e_si => [:fld_d2e, :si]

  instance :fld_e2m, DffS0, SIZE: 1
  port :fld_e => [:fld_e2m, :din]
  port :clk => [:fld_e2m, :clk]
  port [:fld_e2m, :q] => :fld_m
  port :se => [:fld_e2m, :se]
  port :fld_e2m_si => [:fld_e2m, :si]

  instance :ren_rs2_e2m, DffS0, SIZE: 1
  port :ren_rs2_e_vld => [:ren_rs2_e2m, :din]
  port :clk => [:ren_rs2_e2m, :clk]
  port [:ren_rs2_e2m, :q] => :ren_rs2_m
  port :se => [:ren_rs2_e2m, :se]
  port :ren_rs2_e2m_si => [:ren_rs2_e2m, :si]

  instance :ren_rs2_m2w, DffS0, SIZE: 1
  port :ren_rs2_m_vld => [:ren_rs2_m2w, :din]
  port :clk => [:ren_rs2_m2w, :clk]
  port [:ren_rs2_m2w, :q] => :ren_rs2_w
  port :se => [:ren_rs2_m2w, :se]
  port :ren_rs2_m2w_si => [:ren_rs2_m2w, :si]

  instance :ren_rs2_w2w2, DffS0, SIZE: 1
  port :ren_rs2_w => [:ren_rs2_w2w2, :din]
  port :clk => [:ren_rs2_w2w2, :clk]
  port [:ren_rs2_w2w2, :q] => :ren_rs2_w2
  port :se => [:ren_rs2_w2w2, :se]
  port :ren_rs2_w2w2_si => [:ren_rs2_w2w2, :si]

  instance :ren_rs2_w22w3, DffS0, SIZE: 1
  port :ren_rs2_w2 => [:ren_rs2_w22w3, :din]
  port :clk => [:ren_rs2_w22w3, :clk]
  port [:ren_rs2_w22w3, :q] => :ren_rs2_w3
  port :se => [:ren_rs2_w22w3, :se]
  port :ren_rs2_w22w3_si => [:ren_rs2_w22w3, :si]

  instance :ren_rs2_w32w4, DffS0, SIZE: 1
  port :ren_rs2_w3 => [:ren_rs2_w32w4, :din]
  port :clk => [:ren_rs2_w32w4, :clk]
  port [:ren_rs2_w32w4, :q] => :ren_rs2_w4
  port :se => [:ren_rs2_w32w4, :se]
  port :ren_rs2_w32w4_si => [:ren_rs2_w32w4, :si]

  instance :ren_rs1_e2m, DffS0, SIZE: 1
  port :ren_rs1_e => [:ren_rs1_e2m, :din]
  port :clk => [:ren_rs1_e2m, :clk]
  port [:ren_rs1_e2m, :q] => :ren_rs1_m
  port :se => [:ren_rs1_e2m, :se]
  port :ren_rs1_e2m_si => [:ren_rs1_e2m, :si]

  instance :ren_rs1_m2w, DffS0, SIZE: 1
  port :ren_rs1_m => [:ren_rs1_m2w, :din]
  port :clk => [:ren_rs1_m2w, :clk]
  port [:ren_rs1_m2w, :q] => :ren_rs1_w
  port :se => [:ren_rs1_m2w, :se]
  port :ren_rs1_m2w_si => [:ren_rs1_m2w, :si]

  instance :ren_rs1_w2w2, DffS0, SIZE: 1
  port :ren_rs1_w_vld => [:ren_rs1_w2w2, :din]
  port :clk => [:ren_rs1_w2w2, :clk]
  port [:ren_rs1_w2w2, :q] => :ren_rs1_w2
  port :se => [:ren_rs1_w2w2, :se]
  port :ren_rs1_w2w2_si => [:ren_rs1_w2w2, :si]

  instance :ren_rs1_w22w3, DffS0, SIZE: 1
  port :ren_rs1_w2_vld => [:ren_rs1_w22w3, :din]
  port :clk => [:ren_rs1_w22w3, :clk]
  port [:ren_rs1_w22w3, :q] => :ren_rs1_w3
  port :se => [:ren_rs1_w22w3, :se]
  port :ren_rs1_w22w3_si => [:ren_rs1_w22w3, :si]

  instance :ren_rs1_w32w4, DffS0, SIZE: 1
  port :ren_rs1_w3 => [:ren_rs1_w32w4, :din]
  port :clk => [:ren_rs1_w32w4, :clk]
  port [:ren_rs1_w32w4, :q] => :ren_rs1_w4
  port :se => [:ren_rs1_w32w4, :se]
  port :ren_rs1_w32w4_si => [:ren_rs1_w32w4, :si]

  instance :ren_rs1_w42w5, DffS0, SIZE: 1
  port :ren_rs1_w4 => [:ren_rs1_w42w5, :din]
  port :clk => [:ren_rs1_w42w5, :clk]
  port [:ren_rs1_w42w5, :q] => :ren_rs1_w5
  port :se => [:ren_rs1_w42w5, :se]
  port :ren_rs1_w42w5_si => [:ren_rs1_w42w5, :si]

  instance :cond_move_e2m, DffS0, SIZE: 1
  port :cond_move_e => [:cond_move_e2m, :din]
  port :clk => [:cond_move_e2m, :clk]
  port [:cond_move_e2m, :q] => :cond_move_m
  port :se => [:cond_move_e2m, :se]
  port :cond_move_e2m_si => [:cond_move_e2m, :si]

  instance :move_e2m, DffS0, SIZE: 1
  port :move_e => [:move_e2m, :din]
  port :clk => [:move_e2m, :clk]
  port [:move_e2m, :q] => :move_m
  port :se => [:move_e2m, :se]
  port :move_e2m_si => [:move_e2m, :si]

  instance :move_m2w, DffS0, SIZE: 1
  port :move_m_valid => [:move_m2w, :din]
  port :clk => [:move_m2w, :clk]
  port [:move_m2w, :q] => :move_w
  port :se => [:move_m2w, :se]
  port :move_m2w_si => [:move_m2w, :si]

  instance :move_wen_m2w, DffS0, SIZE: 1
  port :move_wen_m => [:move_wen_m2w, :din]
  port :clk => [:move_wen_m2w, :clk]
  port [:move_wen_m2w, :q] => :move_wen_w
  port :se => [:move_wen_m2w, :se]
  port :move_wen_m2w_si => [:move_wen_m2w, :si]

  instance :move_wen_w2w2, DffS0, SIZE: 1
  port :move_wen_w => [:move_wen_w2w2, :din]
  port :clk => [:move_wen_w2w2, :clk]
  port [:move_wen_w2w2, :q] => :move_wen_w2
  port :se => [:move_wen_w2w2, :se]
  port :move_wen_w2w2_si => [:move_wen_w2w2, :si]

  instance :move_wdff, DffS0, SIZE: 1
  port :move_w_valid => [:move_wdff, :din]
  port :clk => [:move_wdff, :clk]
  port [:move_wdff, :q] => :move_w2
  port :se => [:move_wdff, :se]
  port :move_wdff_si => [:move_wdff, :si]

  instance :stfsr_d2e, DffS0, SIZE: 1
  port :ifu_ffu_stfsr_d => [:stfsr_d2e, :din]
  port :clk => [:stfsr_d2e, :clk]
  port [:stfsr_d2e, :q] => :stfsr_e
  port :se => [:stfsr_d2e, :se]
  port :stfsr_d2e_si => [:stfsr_d2e, :si]

  instance :fpu_op_e2m, DffS0, SIZE: 1
  port :fpu_op_e => [:fpu_op_e2m, :din]
  port :clk => [:fpu_op_e2m, :clk]
  port [:fpu_op_e2m, :q] => :fpu_op_m
  port :se => [:fpu_op_e2m, :se]
  port :fpu_op_e2m_si => [:fpu_op_e2m, :si]

  instance :fpu_op_m2w, DffS0, SIZE: 1
  port :fpu_op_m => [:fpu_op_m2w, :din]
  port :clk => [:fpu_op_m2w, :clk]
  port [:fpu_op_m2w, :q] => :fpu_op_w
  port :se => [:fpu_op_m2w, :se]
  port :fpu_op_m2w_si => [:fpu_op_m2w, :si]

  instance :fpu_op_w2w2, DffS0, SIZE: 1
  port :fpu_op_w_vld => [:fpu_op_w2w2, :din]
  port :clk => [:fpu_op_w2w2, :clk]
  port [:fpu_op_w2w2, :q] => :fpu_op_w2
  port :se => [:fpu_op_w2w2, :se]
  port :fpu_op_w2w2_si => [:fpu_op_w2w2, :si]

  instance :fpu_op_w22w3, DffS0, SIZE: 1
  port :fpu_op_w2_vld => [:fpu_op_w22w3, :din]
  port :clk => [:fpu_op_w22w3, :clk]
  port [:fpu_op_w22w3, :q] => :fpu_op_w3
  port :se => [:fpu_op_w22w3, :se]
  port :fpu_op_w22w3_si => [:fpu_op_w22w3, :si]

  instance :tid_d2e, DffS76, SIZE: 2
  port :ifu_ffu_tid_d => [:tid_d2e, :din]
  port :clk => [:tid_d2e, :clk]
  port [:tid_d2e, :q] => :tid_d2e_q
  port :se => [:tid_d2e, :se]
  port :tid_d2e_si => [:tid_d2e, :si]

  instance :tid_e2m, DffS76, SIZE: 2
  port :tid_e => [:tid_e2m, :din]
  port :clk => [:tid_e2m, :clk]
  port [:tid_e2m, :q] => :tid_e2m_q
  port :se => [:tid_e2m, :se]
  port :tid_e2m_si => [:tid_e2m, :si]

  instance :tid_m2w, DffS76, SIZE: 2
  port :tid_m => [:tid_m2w, :din]
  port :clk => [:tid_m2w, :clk]
  port [:tid_m2w, :q] => :tid_m2w_q
  port :se => [:tid_m2w, :se]
  port :tid_m2w_si => [:tid_m2w, :si]

  instance :tid_w2w2, DffS76, SIZE: 2
  port :tid_w => [:tid_w2w2, :din]
  port :clk => [:tid_w2w2, :clk]
  port [:tid_w2w2, :q] => :tid_w2w2_q
  port :se => [:tid_w2w2, :se]
  port :tid_w2w2_si => [:tid_w2w2, :si]

  instance :dff_killed_w, DffS0, SIZE: 1
  port :kill_m => [:dff_killed_w, :din]
  port :clk => [:dff_killed_w, :clk]
  port [:dff_killed_w, :q] => :killed_w
  port :se => [:dff_killed_w, :se]
  port :dff_killed_w_si => [:dff_killed_w, :si]

  instance :dff_flush_w2, DffS0, SIZE: 1
  port :flush_w => [:dff_flush_w2, :din]
  port :clk => [:dff_flush_w2, :clk]
  port [:dff_flush_w2, :q] => :flush_w2
  port :se => [:dff_flush_w2, :se]
  port :dff_flush_w2_si => [:dff_flush_w2, :si]

  instance :shift_frf_right_dff, DffS0, SIZE: 1
  port :shift_frf_right_next => [:shift_frf_right_dff, :din]
  port :clk => [:shift_frf_right_dff, :clk]
  port [:shift_frf_right_dff, :q] => :shift_frf_right
  port :se => [:shift_frf_right_dff, :se]
  port :shift_frf_right_dff_si => [:shift_frf_right_dff, :si]

  instance :shift_frf_left_dff, DffS0, SIZE: 1
  port :shift_frf_left_next => [:shift_frf_left_dff, :din]
  port :clk => [:shift_frf_left_dff, :clk]
  port [:shift_frf_left_dff, :q] => :shift_frf_left
  port :se => [:shift_frf_left_dff, :se]
  port :shift_frf_left_dff_si => [:shift_frf_left_dff, :si]

  instance :noshift64_dff, DffS0, SIZE: 1
  port :noshift64_frf_next => [:noshift64_dff, :din]
  port :clk => [:noshift64_dff, :clk]
  port [:noshift64_dff, :q] => :noshift64_frf
  port :se => [:noshift64_dff, :se]
  port :noshift64_dff_si => [:noshift64_dff, :si]

  instance :noshift32_dff, DffS0, SIZE: 1
  port :zero_lower_data_next => [:noshift32_dff, :din]
  port :clk => [:noshift32_dff, :clk]
  port [:noshift32_dff, :q] => :ctl_dp_zero_low32_frf
  port :se => [:noshift32_dff, :se]
  port :noshift32_dff_si => [:noshift32_dff, :si]

  instance :fpop1_w2_dff, DffrS246, SIZE: 1
  port :fpop1_ready_w2_next => [:fpop1_w2_dff, :din]
  port :clk => [:fpop1_w2_dff, :clk]
  port :reset => [:fpop1_w2_dff, :rst]
  port [:fpop1_w2_dff, :q] => :fpop1_ready_w2
  port :se => [:fpop1_w2_dff, :se]
  port :fpop1_w2_dff_si => [:fpop1_w2_dff, :si]

  instance :fpop2_w22w3, DffS0, SIZE: 1
  port :fpop2_ready_w3_next => [:fpop2_w22w3, :din]
  port :clk => [:fpop2_w22w3, :clk]
  port [:fpop2_w22w3, :q] => :fpop2_ready_w3
  port :se => [:fpop2_w22w3, :se]
  port :fpop2_w22w3_si => [:fpop2_w22w3, :si]

  instance :output_sel_dff, DffS73, SIZE: 4
  port :output_sel_dff_din => [:output_sel_dff, :din]
  port :clk => [:output_sel_dff, :clk]
  port [:output_sel_dff, :q] => :output_sel_dff_q
  port :se => [:output_sel_dff, :se]
  port :output_sel_dff_si => [:output_sel_dff, :si]

  instance :sfsrw_ff, DffS0, SIZE: 1
  port :ctl_dp_output_sel_fsr => [:sfsrw_ff, :din]
  port :clk => [:sfsrw_ff, :clk]
  port [:sfsrw_ff, :q] => :stfsr_w
  port :se => [:sfsrw_ff, :se]
  port :sfsrw_ff_si => [:sfsrw_ff, :si]

  instance :stfsr_wdff, DffS0, SIZE: 1
  port :stfsr_qual_w => [:stfsr_wdff, :din]
  port :clk => [:stfsr_wdff, :clk]
  port [:stfsr_wdff, :q] => :stfsr_w2
  port :se => [:stfsr_wdff, :se]
  port :stfsr_wdff_si => [:stfsr_wdff, :si]

  instance :stb_full_mux, Mux4ds272, SIZE: 1
  port [:stb_full_mux, :dout] => :stb_full_c2
  port :stb_full0 => [:stb_full_mux, :in0]
  port :stb_full1 => [:stb_full_mux, :in1]
  port :stb_full2 => [:stb_full_mux, :in2]
  port :stb_full3 => [:stb_full_mux, :in3]
  port :stb_full_mux_sel0 => [:stb_full_mux, :sel0]
  port :stb_full_mux_sel1 => [:stb_full_mux, :sel1]
  port :stb_full_mux_sel2 => [:stb_full_mux, :sel2]
  port :stb_full_mux_sel3 => [:stb_full_mux, :sel3]

  instance :st_dtlbperr_ff, DffS0, SIZE: 1
  port :st_dtlbperr_ff_din => [:st_dtlbperr_ff, :din]
  port :clk => [:st_dtlbperr_ff, :clk]
  port [:st_dtlbperr_ff, :q] => :st_dtlb_perr_w2_l
  port :se => [:st_dtlbperr_ff, :se]
  port :st_dtlbperr_ff_si => [:st_dtlbperr_ff, :si]

  instance :stb_full_dff, DffS73, SIZE: 4
  port :stb_full_dff_din => [:stb_full_dff, :din]
  port :clk => [:stb_full_dff, :clk]
  port [:stb_full_dff, :q] => :stb_full_dff_q
  port :se => [:stb_full_dff, :se]
  port :stb_full_dff_si => [:stb_full_dff, :si]

  instance :blk_asi_dff, DffS0, SIZE: 1
  port :lsu_ffu_blk_asi_e => [:blk_asi_dff, :din]
  port :clk => [:blk_asi_dff, :clk]
  port [:blk_asi_dff, :q] => :blk_asi_m
  port :se => [:blk_asi_dff, :se]
  port :blk_asi_dff_si => [:blk_asi_dff, :si]

  instance :bst_fix_ce_dff, DffrS246, SIZE: 1
  port :fixed_bst_ce_next => [:bst_fix_ce_dff, :din]
  port :clk => [:bst_fix_ce_dff, :clk]
  port :reset => [:bst_fix_ce_dff, :rst]
  port [:bst_fix_ce_dff, :q] => :fixed_bst_ce
  port :se => [:bst_fix_ce_dff, :se]
  port :bst_fix_ce_dff_si => [:bst_fix_ce_dff, :si]

  instance :bst_cnt_dff, DffS67, SIZE: 3
  port :bst_cnt_next => [:bst_cnt_dff, :din]
  port :clk => [:bst_cnt_dff, :clk]
  port [:bst_cnt_dff, :q] => :bst_cnt_dff_q
  port :se => [:bst_cnt_dff, :se]
  port :bst_cnt_dff_si => [:bst_cnt_dff, :si]

  instance :bst_m2w, DffS0, SIZE: 1
  port :bst_m => [:bst_m2w, :din]
  port :clk => [:bst_m2w, :clk]
  port [:bst_m2w, :q] => :bst_w
  port :se => [:bst_m2w, :se]
  port :bst_m2w_si => [:bst_m2w, :si]

  instance :bst_issue_c1_dff, DffS0, SIZE: 1
  port :bst_issue_c1_next => [:bst_issue_c1_dff, :din]
  port :clk => [:bst_issue_c1_dff, :clk]
  port [:bst_issue_c1_dff, :q] => :bst_issue_c1
  port :se => [:bst_issue_c1_dff, :se]
  port :bst_issue_c1_dff_si => [:bst_issue_c1_dff, :si]

  instance :bst_issue_c2_dff, DffS0, SIZE: 1
  port :bst_issue_c2_next => [:bst_issue_c2_dff, :din]
  port :clk => [:bst_issue_c2_dff, :clk]
  port [:bst_issue_c2_dff, :q] => :bst_issue_c2
  port :se => [:bst_issue_c2_dff, :se]
  port :bst_issue_c2_dff_si => [:bst_issue_c2_dff, :si]

  instance :bst_issue_c3_dff, DffS0, SIZE: 1
  port :bst_issue_c3_next => [:bst_issue_c3_dff, :din]
  port :clk => [:bst_issue_c3_dff, :clk]
  port [:bst_issue_c3_dff, :q] => :bst_issue_c3
  port :se => [:bst_issue_c3_dff, :se]
  port :bst_issue_c3_dff_si => [:bst_issue_c3_dff, :si]

  instance :bst_issue_c4_dff, DffS0, SIZE: 1
  port :bst_issue_c4_next => [:bst_issue_c4_dff, :din]
  port :clk => [:bst_issue_c4_dff, :clk]
  port [:bst_issue_c4_dff, :q] => :bst_issue_c4
  port :se => [:bst_issue_c4_dff, :se]
  port :bst_issue_c4_dff_si => [:bst_issue_c4_dff, :si]

  instance :bst_issue_c5_dff, DffS0, SIZE: 1
  port :bst_issue_c5_next => [:bst_issue_c5_dff, :din]
  port :clk => [:bst_issue_c5_dff, :clk]
  port [:bst_issue_c5_dff, :q] => :bst_issue_c5
  port :se => [:bst_issue_c5_dff, :se]
  port :bst_issue_c5_dff_si => [:bst_issue_c5_dff, :si]

  instance :bst_issue_c6_dff, DffS0, SIZE: 1
  port :bst_issue_c6_next => [:bst_issue_c6_dff, :din]
  port :clk => [:bst_issue_c6_dff, :clk]
  port [:bst_issue_c6_dff, :q] => :bst_issue_c6
  port :se => [:bst_issue_c6_dff, :se]
  port :bst_issue_c6_dff_si => [:bst_issue_c6_dff, :si]

  instance :bst_stall_cntdff, DffS98, SIZE: 6
  port :bst_stall_cnt_next => [:bst_stall_cntdff, :din]
  port :clk => [:bst_stall_cntdff, :clk]
  port [:bst_stall_cntdff, :q] => :bst_stall_cntdff_q
  port :se => [:bst_stall_cntdff, :se]
  port :bst_stall_cntdff_si => [:bst_stall_cntdff, :si]

  instance :bst_stall_reqdff, DffrS246, SIZE: 1
  port :bst_stall_req_next => [:bst_stall_reqdff, :din]
  port :clk => [:bst_stall_reqdff, :clk]
  port :reset => [:bst_stall_reqdff, :rst]
  port [:bst_stall_reqdff, :q] => :bst_stall_req
  port :se => [:bst_stall_reqdff, :se]
  port :bst_stall_reqdff_si => [:bst_stall_reqdff, :si]

  instance :rf_eccgen_dff, DffS0, SIZE: 1
  port :rf_ecc_gen_next => [:rf_eccgen_dff, :din]
  port :clk => [:rf_eccgen_dff, :clk]
  port [:rf_eccgen_dff, :q] => :rf_ecc_gen
  port :se => [:rf_eccgen_dff, :se]
  port :rf_eccgen_dff_si => [:rf_eccgen_dff, :si]

  instance :rf_wen_dff, DffS0, SIZE: 1
  port :rf_wen_next => [:rf_wen_dff, :din]
  port :clk => [:rf_wen_dff, :clk]
  port [:rf_wen_dff, :q] => :rf_wen
  port :se => [:rf_wen_dff, :se]
  port :rf_wen_dff_si => [:rf_wen_dff, :si]

  instance :frf_rnum_mux, Mux2ds109, SIZE: 5
  port [:frf_rnum_mux, :dout] => :frf_rnum_mux_dout
  port :early_frf_rnum => [:frf_rnum_mux, :in0]
  port :st_rd_d => [:frf_rnum_mux, :in1]
  port :frf_rnum_mux_sel0 => [:frf_rnum_mux, :sel0]
  port :read_rd => [:frf_rnum_mux, :sel1]

  instance :ffu_op_done_dff, DffS0, SIZE: 1
  port :ffu_op_done_next => [:ffu_op_done_dff, :din]
  port :clk => [:ffu_op_done_dff, :clk]
  port [:ffu_op_done_dff, :q] => :ffu_op_done
  port :se => [:ffu_op_done_dff, :se]
  port :ffu_op_done_dff_si => [:ffu_op_done_dff, :si]

  instance :ffu_op_done2_dff, DffS0, SIZE: 1
  port :ffu_op_done_vld => [:ffu_op_done2_dff, :din]
  port :clk => [:ffu_op_done2_dff, :clk]
  port [:ffu_op_done2_dff, :q] => :ffu_ifu_fpop_done_w2
  port :se => [:ffu_op_done2_dff, :se]
  port :ffu_op_done2_dff_si => [:ffu_op_done2_dff, :si]

  instance :fcc_ret_mux, Mux4ds139, SIZE: 8
  port [:fcc_ret_mux, :dout] => :fcc_ret_mux_dout
  port :fcc_ret_mux_in0 => [:fcc_ret_mux, :in0]
  port :fcc_ret_mux_in1 => [:fcc_ret_mux, :in1]
  port :fcc_ret_mux_in2 => [:fcc_ret_mux, :in2]
  port :fcc_ret_mux_in3 => [:fcc_ret_mux, :in3]
  port :fcc_ret_mux_sel0 => [:fcc_ret_mux, :sel0]
  port :fcc_ret_mux_sel1 => [:fcc_ret_mux, :sel1]
  port :fcc_ret_mux_sel2 => [:fcc_ret_mux, :sel2]
  port :fcc_ret_mux_sel3 => [:fcc_ret_mux, :sel3]

  instance :fcc_set_mux, Mux4ds139, SIZE: 8
  port [:fcc_set_mux, :dout] => :fcc_set_mux_dout
  port :dp_ctl_fsr_fcc => [:fcc_set_mux, :in0]
  port :fpu_fcc => [:fcc_set_mux, :in1]
  port :dp_ctl_ld_fcc => [:fcc_set_mux, :in2]
  port :fcc_set_mux_in3 => [:fcc_set_mux, :in3]
  port :fcc_sel_old => [:fcc_set_mux, :sel0]
  port :fcc_sel_fpu => [:fcc_set_mux, :sel1]
  port :fcc_sel_ldx => [:fcc_set_mux, :sel2]
  port :fcc_sel_ld => [:fcc_set_mux, :sel3]

  instance :cc_changed_dff, DffS0, SIZE: 1
  port :cc_changed => [:cc_changed_dff, :din]
  port :clk => [:cc_changed_dff, :clk]
  port [:cc_changed_dff, :q] => :cc_changed_w2
  port :se => [:cc_changed_dff, :se]
  port :cc_changed_dff_si => [:cc_changed_dff, :si]

  instance :cc_next, DffS99, SIZE: 8
  port :ctl_dp_fcc_w2 => [:cc_next, :din]
  port :clk => [:cc_next, :clk]
  port [:cc_next, :q] => :cc_next_q
  port :se => [:cc_next, :se]
  port :cc_next_si => [:cc_next, :si]

  instance :illegal_vis_e2m, DffS0, SIZE: 1
  port :illegal_vis_e => [:illegal_vis_e2m, :din]
  port :clk => [:illegal_vis_e2m, :clk]
  port [:illegal_vis_e2m, :q] => :illegal_vis_m
  port :se => [:illegal_vis_e2m, :se]
  port :illegal_vis_e2m_si => [:illegal_vis_e2m, :si]

  instance :tem_dff, DffS101, SIZE: 5
  port :dp_ctl_fsr_tem => [:tem_dff, :din]
  port :clk => [:tem_dff, :clk]
  port [:tem_dff, :q] => :fsr_tem_d1
  port :se => [:tem_dff, :se]
  port :tem_dff_si => [:tem_dff, :si]

  instance :trap_ieee_dff, DffS0, SIZE: 1
  port :take_ieee_trap => [:trap_ieee_dff, :din]
  port :clk => [:trap_ieee_dff, :clk]
  port [:trap_ieee_dff, :q] => :ffu_tlu_trap_ieee754
  port :se => [:trap_ieee_dff, :se]
  port :trap_ieee_dff_si => [:trap_ieee_dff, :si]

  instance :gen_synd_dff, DffS298, SIZE: 14
  port :gen_synd_dff_din => [:gen_synd_dff, :din]
  port :clk => [:gen_synd_dff, :clk]
  port [:gen_synd_dff, :q] => :gen_synd_dff_q
  port :se => [:gen_synd_dff, :se]
  port :gen_synd_dff_si => [:gen_synd_dff, :si]

  instance :err_data_dff, DffS120, SIZE: 7
  port :ifu_exu_ecc_mask => [:err_data_dff, :din]
  port :clk => [:err_data_dff, :clk]
  port [:err_data_dff, :q] => :err_data_dff_q
  port :se => [:err_data_dff, :se]
  port :err_data_dff_si => [:err_data_dff, :si]

  instance :err_cntl, DffS0, SIZE: 1
  port :inject_err_next => [:err_cntl, :din]
  port :clk => [:err_cntl, :clk]
  port [:err_cntl, :q] => :inject_err
  port :se => [:err_cntl, :se]
  port :err_cntl_si => [:err_cntl, :si]

  instance :check_ecc_dff, DffS0, SIZE: 1
  port :check_ecc_next => [:check_ecc_dff, :din]
  port :clk => [:check_ecc_dff, :clk]
  port [:check_ecc_dff, :q] => :ctl_dp_ecc_sel_frf
  port :se => [:check_ecc_dff, :se]
  port :check_ecc_dff_si => [:check_ecc_dff, :si]

  instance :chk_ecc_dff, DffS76, SIZE: 2
  port :chk_ecc => [:chk_ecc_dff, :din]
  port :clk => [:chk_ecc_dff, :clk]
  port [:chk_ecc_dff, :q] => :chk_ecc_dff_q
  port :se => [:chk_ecc_dff, :se]
  port :chk_ecc_dff_si => [:chk_ecc_dff, :si]

  instance :rollback_m2w, DffS0, SIZE: 1
  port :rollback_fst_m => [:rollback_m2w, :din]
  port :clk => [:rollback_m2w, :clk]
  port [:rollback_m2w, :q] => :rollback_fst_w
  port :se => [:rollback_m2w, :se]
  port :rollback_m2w_si => [:rollback_m2w, :si]

  instance :possible_ue_dff, DffS76, SIZE: 2
  port :possible_ue => [:possible_ue_dff, :din]
  port :clk => [:possible_ue_dff, :clk]
  port [:possible_ue_dff, :q] => :possible_ue_dff_q
  port :se => [:possible_ue_dff, :se]
  port :possible_ue_dff_si => [:possible_ue_dff, :si]

  instance :ce_dff, DffS76, SIZE: 2
  port :ce => [:ce_dff, :din]
  port :clk => [:ce_dff, :clk]
  port [:ce_dff, :q] => :ce_dff_q
  port :se => [:ce_dff, :se]
  port :ce_dff_si => [:ce_dff, :si]

  instance :err_det_dff, DffS76, SIZE: 2
  port :error_detected => [:err_det_dff, :din]
  port :clk => [:err_det_dff, :clk]
  port [:err_det_dff, :q] => :err_det_dff_q
  port :se => [:err_det_dff, :se]
  port :err_det_dff_si => [:err_det_dff, :si]

  instance :ecc_wen1_dff, DffS76, SIZE: 2
  port :ecc_wen_gen_next => [:ecc_wen1_dff, :din]
  port :clk => [:ecc_wen1_dff, :clk]
  port [:ecc_wen1_dff, :q] => :ecc_wen1_dff_q
  port :se => [:ecc_wen1_dff, :se]
  port :ecc_wen1_dff_si => [:ecc_wen1_dff, :si]

  instance :ecc_wen2_dff, DffS76, SIZE: 2
  port :ecc_wen_next => [:ecc_wen2_dff, :din]
  port :clk => [:ecc_wen2_dff, :clk]
  port [:ecc_wen2_dff, :q] => :ecc_wen2_dff_q
  port :se => [:ecc_wen2_dff, :se]
  port :ecc_wen2_dff_si => [:ecc_wen2_dff, :si]

  instance :disable_ce_e2m, DffS0, SIZE: 1
  port :ifu_exu_disable_ce_e => [:disable_ce_e2m, :din]
  port :clk => [:disable_ce_e2m, :clk]
  port [:disable_ce_e2m, :q] => :disable_ce_m
  port :se => [:disable_ce_e2m, :se]
  port :disable_ce_e2m_si => [:disable_ce_e2m, :si]

  instance :disable_ce_m2w, DffS0, SIZE: 1
  port :disable_ce_m => [:disable_ce_m2w, :din]
  port :clk => [:disable_ce_m2w, :clk]
  port [:disable_ce_m2w, :q] => :disable_ce_w
  port :se => [:disable_ce_m2w, :se]
  port :disable_ce_m2w_si => [:disable_ce_m2w, :si]

  instance :ce_w2w2, DffS0, SIZE: 1
  port :fst_ce_w => [:ce_w2w2, :din]
  port :clk => [:ce_w2w2, :clk]
  port [:ce_w2w2, :q] => :fst_ce_w2
  port :se => [:ce_w2w2, :se]
  port :ce_w2w2_si => [:ce_w2w2, :si]

  instance :ue_w2w2, DffS0, SIZE: 1
  port :fst_ue_w => [:ue_w2w2, :din]
  port :clk => [:ue_w2w2, :clk]
  port [:ue_w2w2, :q] => :fst_ue_w2
  port :se => [:ue_w2w2, :se]
  port :ue_w2w2_si => [:ue_w2w2, :si]

  instance :ce_w22w3, DffS0, SIZE: 1
  port :rs2_fst_ce_w2_vld => [:ce_w22w3, :din]
  port :clk => [:ce_w22w3, :clk]
  port [:ce_w22w3, :q] => :rs2_fst_ce_w3
  port :se => [:ce_w22w3, :se]
  port :ce_w22w3_si => [:ce_w22w3, :si]

  instance :ue_w22w3, DffS0, SIZE: 1
  port :rs2_fst_ue_w2_vld => [:ue_w22w3, :din]
  port :clk => [:ue_w22w3, :clk]
  port [:ue_w22w3, :q] => :rs2_fst_ue_w3
  port :se => [:ue_w22w3, :se]
  port :ue_w22w3_si => [:ue_w22w3, :si]

  instance :err_reg_dff, DffS98, SIZE: 6
  port :err_reg_next => [:err_reg_dff, :din]
  port :clk => [:err_reg_dff, :clk]
  port [:err_reg_dff, :q] => :err_reg_dff_q
  port :se => [:err_reg_dff, :se]
  port :err_reg_dff_si => [:err_reg_dff, :si]

  instance :err_synd_d1ff, DffS298, SIZE: 14
  port :err_synd_next => [:err_synd_d1ff, :din]
  port :clk => [:err_synd_d1ff, :clk]
  port [:err_synd_d1ff, :q] => :err_synd_d1ff_q
  port :se => [:err_synd_d1ff, :se]
  port :err_synd_d1ff_si => [:err_synd_d1ff, :si]

  instance :nceen_dff, DffS0, SIZE: 1
  port :nceen_next => [:nceen_dff, :din]
  port :clk => [:nceen_dff, :clk]
  port [:nceen_dff, :q] => :nceen
  port :se => [:nceen_dff, :se]
  port :nceen_dff_si => [:nceen_dff, :si]

  instance :kill_fst_ce_dff, DffS0, SIZE: 1
  port :possible_kill_st_ce_m => [:kill_fst_ce_dff, :din]
  port :clk => [:kill_fst_ce_dff, :clk]
  port [:kill_fst_ce_dff, :q] => :possible_kill_st_ce_w
  port :se => [:kill_fst_ce_dff, :se]
  port :kill_fst_ce_dff_si => [:kill_fst_ce_dff, :si]

  instance :kill_fst_ue_dff, DffS0, SIZE: 1
  port :possible_kill_st_ue_m => [:kill_fst_ue_dff, :din]
  port :clk => [:kill_fst_ue_dff, :clk]
  port [:kill_fst_ue_dff, :q] => :possible_kill_st_ue_w
  port :se => [:kill_fst_ue_dff, :se]
  port :kill_fst_ue_dff_si => [:kill_fst_ue_dff, :si]

  instance :rollback_dff, DffrS268, SIZE: 3
  port :rollback_dff_din => [:rollback_dff, :din]
  port :clk => [:rollback_dff, :clk]
  port :reset => [:rollback_dff, :rst]
  port [:rollback_dff, :q] => :rollback_dff_q
  port :se => [:rollback_dff, :se]
  port :rollback_dff_si => [:rollback_dff, :si]

  instance :rollback_state, DffrS246, SIZE: 1
  port :rolled_back_next => [:rollback_state, :din]
  port :clk => [:rollback_state, :clk]
  port :reset => [:rollback_state, :rst]
  port [:rollback_state, :q] => :rolled_back
  port :se => [:rollback_state, :se]
  port :rollback_state_si => [:rollback_state, :si]

  instance :visctl, SparcFfuCtlVisctl
  port [:visctl, :ctl_vis_sel_add] => :ctl_vis_sel_add
  port [:visctl, :ctl_vis_sel_log] => :ctl_vis_sel_log
  port [:visctl, :ctl_vis_sel_align] => :ctl_vis_sel_align
  port [:visctl, :ctl_vis_add32] => :ctl_vis_add32
  port [:visctl, :ctl_vis_subtract] => :ctl_vis_subtract
  port [:visctl, :ctl_vis_cin] => :ctl_vis_cin
  port [:visctl, :ctl_vis_align0] => :ctl_vis_align0
  port [:visctl, :ctl_vis_align2] => :ctl_vis_align2
  port [:visctl, :ctl_vis_align4] => :ctl_vis_align4
  port [:visctl, :ctl_vis_align6] => :ctl_vis_align6
  port [:visctl, :ctl_vis_align_odd] => :ctl_vis_align_odd
  port [:visctl, :ctl_vis_log_sel_pass] => :ctl_vis_log_sel_pass
  port [:visctl, :ctl_vis_log_sel_nand] => :ctl_vis_log_sel_nand
  port [:visctl, :ctl_vis_log_sel_nor] => :ctl_vis_log_sel_nor
  port [:visctl, :ctl_vis_log_sel_xor] => :ctl_vis_log_sel_xor
  port [:visctl, :ctl_vis_log_invert_rs1] => :ctl_vis_log_invert_rs1
  port [:visctl, :ctl_vis_log_invert_rs2] => :ctl_vis_log_invert_rs2
  port [:visctl, :ctl_vis_log_constant] => :ctl_vis_log_constant
  port [:visctl, :ctl_vis_log_pass_const] => :ctl_vis_log_pass_const
  port [:visctl, :ctl_vis_log_pass_rs1] => :ctl_vis_log_pass_rs1
  port [:visctl, :ctl_vis_log_pass_rs2] => :ctl_vis_log_pass_rs2
  port [:visctl, :vis_result] => :vis_result
  port [:visctl, :illegal_vis_e] => :illegal_vis_e
  port [:visctl, :vis_nofrf_e] => :vis_nofrf_e
  port [:visctl, :visop_m] => :visop_m
  port [:visctl, :visop_w_vld] => :visop_w_vld
  port [:visctl, :vis_wen_next] => :vis_wen_next
  port [:visctl, :fpu_rnd] => :visctl_fpu_rnd
  port [:visctl, :ffu_exu_rsr_data_hi_m] => :visctl_ffu_exu_rsr_data_hi_m
  port [:visctl, :ffu_exu_rsr_data_mid_m] => :visctl_ffu_exu_rsr_data_mid_m
  port [:visctl, :ffu_exu_rsr_data_lo_m] => :visctl_ffu_exu_rsr_data_lo_m
  port [:visctl, :ctl_dp_wsr_data_w2] => :visctl_ctl_dp_wsr_data_w2
  port [:visctl, :ctl_dp_gsr_wsr_w2] => :visctl_ctl_dp_gsr_wsr_w2
  port [:visctl, :ctl_dp_thr_e] => :visctl_ctl_dp_thr_e
  port :clk => [:visctl, :clk]
  port :se => [:visctl, :se]
  port :reset => [:visctl, :reset]
  port :opf => [:visctl, :opf]
  port :tid_w2 => [:visctl, :tid_w2]
  port :tid_e => [:visctl, :tid_e]
  port :tid => [:visctl, :tid]
  port :visop_e => [:visctl, :visop_e]
  port :kill_w => [:visctl, :kill_w]
  port :ifu_tlu_sraddr_d => [:visctl, :ifu_tlu_sraddr_d]
  port :exu_ffu_wsr_inst_e => [:visctl, :exu_ffu_wsr_inst_e]
  port :exu_ffu_gsr_align_m => [:visctl, :exu_ffu_gsr_align_m]
  port :exu_ffu_gsr_rnd_m => [:visctl, :exu_ffu_gsr_rnd_m]
  port :exu_ffu_gsr_mask_m => [:visctl, :exu_ffu_gsr_mask_m]
  port :exu_ffu_gsr_scale_m => [:visctl, :exu_ffu_gsr_scale_m]
  port :visctl_ifu_ffu_rnd_e => [:visctl, :ifu_ffu_rnd_e]
  port :dp_ctl_fsr_rnd => [:visctl, :dp_ctl_fsr_rnd]
  port :flush_w2 => [:visctl, :flush_w2]
  port :thr_match_mw2 => [:visctl, :thr_match_mw2]
  port :thr_match_ww2 => [:visctl, :thr_match_ww2]
  port :ifu_tlu_inst_vld_w => [:visctl, :ifu_tlu_inst_vld_w]
  port :ue_trap_w3 => [:visctl, :ue_trap_w3]
  port :frs1_e => [:visctl, :frs1_e]
  port :frs2_e => [:visctl, :frs2_e]
  port :frd_e => [:visctl, :frd_e]
  port :rollback_c3 => [:visctl, :rollback_c3]
  port :rollback_rs2_w2 => [:visctl, :rollback_rs2_w2]
  port :visop => [:visctl, :visop]
  port :rollback_rs1_w3 => [:visctl, :rollback_rs1_w3]
  port :dp_ctl_gsr_mask_e => [:visctl, :dp_ctl_gsr_mask_e]
  port :dp_ctl_gsr_scale_e => [:visctl, :dp_ctl_gsr_scale_e]

  behavior do
    clk <= rclk
    ctl_dp_rst_l <= ffu_reset_l
    reset <= (~ffu_reset_l)
    fpop1_next <= mux((any_op_e | reset), fpop1_e, fpop1)
    fpop2_next <= mux((any_op_e | reset), fpop2_e, fpop2)
    visop_next <= mux((any_op_e | reset), visop_e, visop)
    fpop_size_0 <= ((~opf[1]) & (~opf[0]))
    fpop_size_1 <= ((~opf[1]) & opf[0])
    fpop_low_1 <= ((((~opf[3]) & (~opf[2])) & (~opf[1])) & opf[0])
    fpop_low_2 <= ((((~opf[3]) & (~opf[2])) & opf[1]) & (~opf[0]))
    fpop_low_4 <= ((((~opf[3]) & opf[2]) & (~opf[1])) & (~opf[0]))
    fpop_low_5 <= ((((~opf[3]) & opf[2]) & (~opf[1])) & opf[0])
    fpop_low_6 <= ((((~opf[3]) & opf[2]) & opf[1]) & (~opf[0]))
    fpop_low_8 <= (((opf[3] & (~opf[2])) & (~opf[1])) & (~opf[0]))
    fpop_low_9 <= (((opf[3] & (~opf[2])) & (~opf[1])) & opf[0])
    fpop_low_a <= (((opf[3] & (~opf[2])) & opf[1]) & (~opf[0]))
    fpop_low_d <= (((opf[3] & opf[2]) & (~opf[1])) & opf[0])
    fpop_low_e <= (((opf[3] & opf[2]) & opf[1]) & (~opf[0]))
    fpop_high_0 <= (((((~opf[8]) & (~opf[7])) & (~opf[6])) & (~opf[5])) & (~opf[4]))
    fpop_high_2 <= (((((~opf[8]) & (~opf[7])) & (~opf[6])) & opf[5]) & (~opf[4]))
    fpop_high_4 <= (((((~opf[8]) & (~opf[7])) & opf[6]) & (~opf[5])) & (~opf[4]))
    fpop_high_5 <= (((((~opf[8]) & (~opf[7])) & opf[6]) & (~opf[5])) & opf[4])
    fpop_high_6 <= (((((~opf[8]) & (~opf[7])) & opf[6]) & opf[5]) & (~opf[4]))
    fpop_high_a <= (((((~opf[8]) & opf[7]) & (~opf[6])) & opf[5]) & (~opf[4]))
    fpop_high_8 <= (((((~opf[8]) & opf[7]) & (~opf[6])) & (~opf[5])) & (~opf[4]))
    fpop_high_c <= (((((~opf[8]) & opf[7]) & opf[6]) & (~opf[5])) & (~opf[4]))
    fpop_high_d <= (((((~opf[8]) & opf[7]) & opf[6]) & (~opf[5])) & opf[4])
    fpop_high_e <= (((((~opf[8]) & opf[7]) & opf[6]) & opf[5]) & (~opf[4]))
    fpop_high_10 <= ((((opf[8] & (~opf[7])) & (~opf[6])) & (~opf[5])) & (~opf[4]))
    fpop_high_18 <= ((((opf[8] & opf[7]) & (~opf[6])) & (~opf[5])) & (~opf[4]))
    _unimpl_op_e_1 = ((((fpop_high_0 | fpop_high_4) | fpop_high_8) | (fpop1_e & fpop_high_d)) | (fpop2_e & (((fpop_high_5 | fpop_high_c) | fpop_high_10) | fpop_high_18)))
    _unimpl_op_e_2 = (((fpop_low_1 | fpop_low_2) & _unimpl_op_e_1) | (((fpop_low_4 | fpop_low_8) & fpop1_e) & (fpop_high_8 | fpop_high_c)))
    _unimpl_op_e_3 = (fpop2_e & (((((fpop_high_2 | fpop_high_5) | fpop_high_6) | fpop_high_a) | fpop_high_c) | fpop_high_e))
    _unimpl_op_e_4 = (_unimpl_op_e_2 | ((fpop_low_5 | fpop_low_6) & ((fpop_high_4 | (fpop1_e & fpop_high_0)) | _unimpl_op_e_3)))
    _unimpl_op_e_5 = ((_unimpl_op_e_4 | ((fpop_low_6 & fpop1_e) & fpop_high_c)) | ((fpop_low_9 & fpop1_e) & (((fpop_high_0 | fpop_high_4) | fpop_high_6) | fpop_high_c)))
    _unimpl_op_e_6 = ((_unimpl_op_e_5 | ((fpop_low_a & fpop1_e) & (fpop_high_0 | fpop_high_4))) | (((fpop_low_d | fpop_low_e) & fpop1_e) & fpop_high_4))
    unimpl_op_e <= ((~_unimpl_op_e_6) & (fpop1_e | fpop2_e))
    illegal_field_e <= (fpop2_e & ((fpop_high_5 & reduce_or(rd_e_4_2)) | (((~opf[4]) & (~opf[2])) & frs1_e[4])))
    convert_op_e <= (fpop1_e & opf[7])
    illegal_rs1_e <= ((frs1_e != lit(0, width: 5)) & ((move_e & (~rollback_c3)) | convert_op_e))
    source_single_e <= ((fpop_high_c & fpop_size_0) | opf[0])
    _dest_single_e_7 = ((((~opf[1]) & opf[0]) & (~(opf[7] | fpop_high_6))) | ((opf[7] & (~opf[3])) & ((~fpop_high_8) | opf[2])))
    dest_single_e <= ((((fpop1_e & _dest_single_e_7) | (fpop2_e & fpop_size_1)) | (visop_e & opf[0])) | ((fst_e | fld_e) & ldst_single_e))
    unimpl_op_all_e <= (((unimpl_op_e | ifu_ffu_quad_op_e) | illegal_rs1_e) | illegal_field_e)
    unimpl_qual_w <= (unimpl_op_w & (~kill_unimpl_w))
    unimpl_qual_w2 <= (unimpl_op_w2 & (~flush_w2))
    is_fpop_d <= ((ifu_ffu_fpop1_d | ifu_ffu_fpop2_d) | ifu_ffu_visop_d)
    move_e <= ((fpop_high_0 & (fpop1_e | (fpop1 & rollback_c3))) | ((rollback_c3 & fpop2) & (~opf[4])))
    cond_move_e <= (fpop2_e & (~opf[4]))
    abs_w <= ((move_w & fpop_high_0) & opf[3])
    neg_w <= ((move_w & fpop_high_0) & opf[2])
    fpu_op_e <= ((((~fpop_high_0) & fpop1_next) | (fpop_high_5 & fpop2_next)) & (any_op_e | rollback_c3))
    ren_rs2_e <= (((fpop1_e | fpop2_e) | visop_e) | rollback_c3)
    ren_rs2_e_vld <= (ren_rs2_e & (~vis_nofrf_e))
    ren_rs2_m_vld <= (ren_rs2_m & ((cond_move_m & ifu_ffu_mvcnd_m) | (~cond_move_m)))
    _ren_rs1_e_8 = (((fpop2_next & opf[4]) | ((fpop1_next & (~opf[7])) & opf[6])) & (any_op_e | (rollback_c3 & (~reset))))
    ren_rs1_e <= ((((~vis_nofrf_e) & visop_e) | (rollback_c3 & visop)) | _ren_rs1_e_8)
    ren_rs1_w_vld <= (ren_rs1_w & (~kill_eccchk_w))
    ren_rs1_w2_vld <= (ren_rs1_w2 & (~flush_w2))
    load_pending_next <= (fld_e | (((load_pending & (~lsu_ffu_ld_vld)) & (~kill_fp)) & (~blk_ld_m)))
    fld_done <= ((lsu_ffu_ld_vld & (~kill_fp)) & load_pending)
    blk_ld_m <= (fld_m & blk_asi_m)
    blk_ld_done <= (((lsu_ffu_ld_vld & (~kill_fp)) & (bld_cnt_d1 == lit(7, width: 3))) & blk_load_pending)
    blk_load_pending_next <= ((blk_ld_m & (~kill_m)) | ((blk_load_pending & (~kill_fp)) & (~ffu_ifu_fpop_done_w2)))
    fp_pending_next <= (fpu_op_e | ((fp_pending & (~is_fpu_result)) & (~kill_fp)))
    dest_single_next <= mux(any_op_e, dest_single_e, dest_single)
    thr_match_mw2 <= (~((tid_m[1] ^ tid_w2[1]) | (tid_m[0] ^ tid_w2[0])))
    thr_match_ww2 <= (~((tid_w[1] ^ tid_w2[1]) | (tid_w[0] ^ tid_w2[0])))
    thr_match_fpw2 <= (~((tid[1] ^ tid_w2[1]) | (tid[0] ^ tid_w2[0])))
    flush_w <= ((lsu_ffu_flush_pipe_w | ifu_tlu_flush_w) & (~rolled_back))
    any_op_e <= ((((fpop1_e | fpop2_e) | fst_e) | fld_e) | visop_e)
    any_op_m_valid <= (any_op_m & (~any_op_e))
    kill_m <= ((thr_match_mw2 & flush_w2) | any_op_e)
    kill_eccchk_w <= ((((((~ifu_tlu_inst_vld_w) | killed_w) | unimpl_op_w) | any_op_e) | (thr_match_ww2 & flush_w2)) & (~rolled_back))
    kill_unimpl_w <= ((((~ifu_tlu_inst_vld_w) | killed_w) | any_op_e) | (thr_match_ww2 & flush_w2))
    _kill_w_9 = ((((((~ifu_tlu_inst_vld_w) | killed_w) | any_op_e) | unimpl_op_w) | ffu_lsu_kill_fst_w) | (thr_match_ww2 & flush_w2))
    kill_w <= (_kill_w_9 & (~rolled_back))
    kill_fp <= ((((thr_match_fpw2 & flush_w2) | any_op_e) | (any_op_w & ((~ifu_tlu_inst_vld_w) | unimpl_op_w))) & (~rolled_back))
    move_wen_m <= (move_m | (cond_move_m & ifu_ffu_mvcnd_m))
    move_wen_w2_valid <= (move_wen_w2 & move_w2_vld)
    move_m_valid <= (move_m | cond_move_m)
    move_w_valid <= (move_w & (~kill_w))
    move_w2_vld <= (((move_w2 & (~flush_w2)) & (~rollback_rs2_w2)) & (~(rs2_ue_w2 & nceen)))
    shift_frf_rs2_m <= (((rs2[0] ^ rd[0]) & ((move_m | cond_move_m) | visop_m)) & (~fst_e))
    shift_frf_rs1_w <= ((rs1[0] ^ rd[0]) & visop_w_vld)
    _shift_frf_right_next_10 = (((source_single & shift_frf_rs2_m) & (~rs2[0])) | ((source_single & shift_frf_rs1_w) & (~rs1[0])))
    shift_frf_right_next <= (_shift_frf_right_next_10 | ((dest_single_e & fst_e) & (~rd_e_0_0)))
    _shift_frf_left_next_11 = (((source_single & rs2[0]) & (shift_frf_rs2_m | (fpu_op_m & (~fst_e)))) | ((source_single & rs1[0]) & (shift_frf_rs1_w | fpu_op_w_vld)))
    shift_frf_left_next <= (_shift_frf_left_next_11 & (~shift_frf_right_next))
    noshift64_frf_next <= (~(shift_frf_right_next | shift_frf_left_next))
    ctl_dp_shift_frf_right <= (shift_frf_right & (~rst_tri_en))
    ctl_dp_shift_frf_left <= (shift_frf_left & (~rst_tri_en))
    ctl_dp_noshift64_frf <= (noshift64_frf | rst_tri_en)
    zero_lower_data_next <= (((source_single & (~rs1[0])) & fpu_op_w_vld) | ((source_single & (~rs2[0])) & fpu_op_m))
    flip_fpu <= (dest_single & rd[0])
    flip_lsu <= (dest_single & (~rd[0]))
    ctl_dp_noflip_lsu <= (ld_ret & (~flip_lsu))
    ctl_dp_flip_lsu <= (ld_ret & flip_lsu)
    ctl_dp_noflip_fpu <= ((((~ld_ret) & (~flip_fpu)) & is_fpu_result) & (~cpx_fcmp_d1))
    ctl_dp_flip_fpu <= ((~ld_ret) & (~ctl_dp_noflip_fpu))
    store_ready <= (fst_m | bst_issue_c3)
    fpu_op_w_vld <= (fpu_op_w & (~kill_w))
    fpu_op_w2_vld <= ((fpu_op_w2 & (~flush_w2)) & (~ecc_kill_rs2_w2))
    fpu_op_w3_vld <= ((fpu_op_w3 & (~ue_trap_w3)) & (~rollback_rs1_w3))
    fpop1_ready_w2_next <= (fpu_op_w3_vld | (fpop1_ready_w2 & (~lsu_ffu_ack)))
    fpop2_ready_w3_next <= (fpop1_ready_w2 & lsu_ffu_ack)
    ffu_lsu_fpop_rq_vld <= fpu_op_w3_vld
    issue_fpop2 <= (fpop2_ready_w3 & (~opf[7]))
    lsu_pkt_vld <= (((fpop1_ready_w2 | fpu_op_w3_vld) | issue_fpop2) | store_ready)
    lsu_pkt_type <= cat(store_ready, fpop2_ready_w3)
    ffu_lsu_data <= cat(lsu_pkt_vld, lsu_pkt_type, extra_tid, opf[7..0], fcc_num, fpu_rnd)
    output_sel_rs1_next <= ((fpop2_ready_w3_next & (~fst_e)) & (~bst_issue_c3_next))
    output_sel_frf_next <= ((fst_e & (~stfsr_e)) | bst_issue_c3_next)
    output_sel_fsr_next <= ((fst_e & stfsr_e) & (~bst_issue_c3_next))
    output_sel_rs2_next <= (~((fpop2_ready_w3_next | fst_e) | bst_issue_c3_next))
    ctl_dp_output_sel_rs1 <= (output_sel_rs1 & (~rst_tri_en))
    ctl_dp_output_sel_frf <= (output_sel_frf & (~rst_tri_en))
    ctl_dp_output_sel_fsr <= (output_sel_fsr & (~rst_tri_en))
    ctl_dp_output_sel_rs2 <= (output_sel_rs2 | rst_tri_en)
    stfsr_qual_w <= (stfsr_w & (~kill_w))
    stfsr_w2_vld <= (stfsr_w2 & (~flush_w2))
    ffu_lsu_blk_st_e <= (bst_issue_c2 & (~stb_full_c2))
    ffu_lsu_blk_st_va_e <= bst_cnt
    bst_done <= (((bst_issue_c4 & (bst_cnt == lit(7, width: 3))) & (~bst_ce_c4)) & (~(bst_ue_c4 & nceen)))
    other_mem_op_e <= ((exu_ffu_ist_e | ifu_tlu_flsh_inst_e) | ifu_lsu_ld_inst_e)
    can_issue_bst_c2 <= ((~other_mem_op_e) & (~stb_full_c2))
    bst_m <= (fst_m & blk_asi_m)
    bst_rs <= cat(rd[5..4], bst_cnt, lit(0, width: 1))
    _bst_issue_c1_next_12 = ((bst_w & (~kill_w)) | (((bst_issue_c4 & (~(bst_cnt == lit(7, width: 3)))) & (~bst_ce_c4)) & (~(bst_ue_c4 & nceen))))
    bst_issue_c1_next <= (_bst_issue_c1_next_12 | bst_issue_c6)
    _bst_issue_c2_next_13 = (((bst_issue_c1 & (~(any_op_w2 & flush_w2))) & st_dtlb_perr_w2_l) | (bst_issue_c2 & (~can_issue_bst_c2)))
    bst_issue_c2_next <= (_bst_issue_c2_next_13 & (~reset))
    bst_issue_c3_next <= ((bst_issue_c2 & can_issue_bst_c2) & (~reset))
    bst_issue_c4_next <= (bst_issue_c3 & (~reset))
    bst_issue_c5_next <= ((bst_issue_c4 & bst_ce_c4) & (~reset))
    bst_issue_c6_next <= (bst_issue_c5 & (~reset))
    bst_read_req <= (bst_issue_c1 | bst_issue_c2)
    bst_cnt_next <= mux(bst_w, lit(1, width: 3), mux((bst_issue_c4 & (~bst_ce_c4)), (bst_cnt + lit(1, width: 3)).resize(3), bst_cnt))
    ffu_ifu_stallreq <= bst_stall_req
    bst_stall_req_next <= ((((bst_stall_cnt == lit(63, width: 6)) & bst_issue_c2) & (~can_issue_bst_c2)) | (bst_stall_req & other_mem_op_e))
    bst_stall_cnt_next <= mux((~bst_issue_c2), lit(0, width: 6), (bst_stall_cnt + lit(1, width: 6)).resize(6))
    bst_ue_c4 <= (bst_issue_c4 & (previous_ue | (fixed_bst_ce & reduce_or(previous_ce))))
    bst_ce_c4 <= (((bst_issue_c4 & reduce_or(previous_ce)) & (~fixed_bst_ce)) & (~previous_ue))
    fixed_bst_ce_next <= (bst_ce_c4 | (fixed_bst_ce & (~bst_issue_c4)))
    is_fpu_result <= mux((cpx_req_d1 == lit(8, width: 4)), (cpx_vld_d1 & fp_pending), lit(0, width: 1))
    ld_ret <= ((lsu_ffu_ld_vld & (~(thr_match_fpw2 & flush_w2))) & (blk_load_pending | load_pending))
    ctl_dp_rs2_sel_fpu_lsu <= ((is_fpu_result & (~cpx_fcmp_d1)) | ld_ret)
    ctl_dp_rs2_sel_vis <= (vis_result & (~ctl_dp_rs2_sel_fpu_lsu))
    ctl_dp_rs2_frf_read <= (((ren_rs2_w | ctl_dp_rd_ecc) & (~ctl_dp_rs2_sel_fpu_lsu)) & (~vis_result))
    ctl_dp_rs2_keep_data <= (~(((ren_rs2_w | ctl_dp_rd_ecc) | vis_result) | ctl_dp_rs2_sel_fpu_lsu))
    ctl_dp_rd_ecc <= (((fst_ce_w | rollback_rs2_w2) | bst_ce_c4) | rollback_rs1_w3)
    ctl_dp_new_rs1 <= ren_rs1_w2
    external_wen_next <= ((ld_ret & (~(ldfsr | ldxfsr))) | ((is_fpu_result & (~cpx_fcmp_d1)) & (~take_ieee_trap)))
    rf_ecc_gen_next <= (external_wen_next | vis_wen_next)
    rf_wen_next <= ((rf_ecc_gen & (~(any_op_w2 & flush_w2))) | move_wen_w2_valid)
    read_rs2 <= ren_rs2_e
    read_rs1 <= ren_rs1_m
    read_rd <= ifu_ffu_fst_d
    read_bst <= bst_read_req
    ctl_frf_ren <= (((read_rs1 | read_rs2) | ifu_ffu_fst_d) | bst_read_req)
    early_frf_rnum <= mux(read_rs2, rs2_next[5..1], mux(read_rs1, rs1[5..1], mux(read_bst, bst_rs[5..1], write_addr)))
    st_rd_d <= cat((ifu_ffu_frd_d[0] & (~ifu_ffu_ldst_single_d)), ifu_ffu_frd_d[4..1])
    frf_tid <= mux(read_rd, ifu_ffu_tid_d, tid_next)
    wen_rs2_ecc <= (reduce_or(ecc_wen) & ren_rs2_w4)
    wen_rs1_ecc <= (reduce_or(ecc_wen) & ren_rs1_w5)
    blk_rd <= (rd[5..1] + cat(lit(0, width: 2), bld_cnt_d3)).resize(5)
    _write_addr_14 = mux(wen_rs1_ecc, rs1[5..1], mux(bst_issue_c6, bst_rs[5..1], mux(blk_load_pending, blk_rd, rd[5..1])))
    write_addr <= mux(wen_rs2_ecc, rs2[5..1], _write_addr_14)
    ctl_frf_addr <= cat(frf_tid, frf_rnum)
    ffu_ifu_tid_w2 <= tid
    ffu_op_done_next <= ((((((is_fpu_result & (~take_ieee_trap)) | fld_done) | blk_ld_done) | bst_done) | vis_result) | ((fst_w & (~bst_w)) & (~kill_w)))
    ffu_op_done_vld <= (((ffu_op_done | (bst_issue_c1 & (~st_dtlb_perr_w2_l))) & (~(any_op_w2 & flush_w2))) | move_w2_vld)
    clear_ftt <= ((stfsr_w2_vld | move_w2_vld) | is_fpu_result)
    ctl_dp_fsr_sel_fpu <= ((((is_fpu_result | move_w2_vld) | take_other_trap) | stfsr_w2_vld).replicate(4) & ctl_dp_fp_thr)
    ctl_dp_fsr_sel_ld <= (((ld_ret & (ldfsr | ldxfsr)).replicate(4) & (~ctl_dp_fsr_sel_fpu)) & ctl_dp_fp_thr)
    ctl_dp_fsr_sel_old <= ((~ctl_dp_fsr_sel_fpu) & (~ctl_dp_fsr_sel_ld))
    fcc_sel_fpu <= ((cpx_fcmp_d1 & (~ieee_trap)) & is_fpu_result)
    fcc_sel_ld <= ((~is_fpu_result) & ldfsr_vld)
    fcc_sel_ldx <= (((~is_fpu_result) & (~ldfsr_vld)) & ldxfsr_vld)
    fcc_sel_old <= (((~fcc_sel_fpu) & (~fcc_sel_ld)) & (~fcc_sel_ldx))
    ldfsr_vld <= (ldfsr & load_pending)
    ldxfsr_vld <= (ldxfsr & load_pending)
    cc_changed <= (fcc_sel_fpu | (fld_done & (ldfsr_vld | ldxfsr_vld)))
    ffu_ifu_cc_vld_w2 <= (ctl_dp_fp_thr & cc_changed_w2.replicate(4))
    illegal_blk_m <= (((blk_ld_m | bst_m) & (((rd[0] | rd[1]) | rd[2]) | rd[3])) & (~dest_single))
    ffu_tlu_ill_inst_m <= (illegal_blk_m | illegal_vis_m)
    ctl_dp_ftt_w2 <= mux(take_ieee_trap, lit(1, width: 3), mux(unimpl_qual_w2, lit(3, width: 3), lit(0, width: 3)))
    fpexc_nxc <= (cpx_fpexc_d1[0] & (~((fsr_tem_d1[3] & cpx_fpexc_d1[3]) | (fsr_tem_d1[2] & cpx_fpexc_d1[2]))))
    fpexc_ofc <= (cpx_fpexc_d1[3] & (~(((~fsr_tem_d1[3]) & fsr_tem_d1[0]) & cpx_fpexc_d1[0])))
    fpexc_ufc <= ((cpx_fpexc_d1[2] & (~((~fsr_tem_d1[2]) & (fsr_tem_d1[0] & cpx_fpexc_d1[0])))) & (~((~fsr_tem_d1[2]) & (~cpx_fpexc_d1[0]))))
    ieee_trap_vec <= (cat(cpx_fpexc_d1[4], fpexc_ofc, fpexc_ufc, cpx_fpexc_d1[1], fpexc_nxc) & fsr_tem_d1)
    ieee_trap <= reduce_or(ieee_trap_vec)
    take_ieee_trap <= (ieee_trap & is_fpu_result)
    take_other_trap <= unimpl_qual_w2
    ffu_tlu_trap_other <= take_other_trap
    ffu_tlu_trap_ue <= ue_trap_w3
    update_cexc <= (is_fpu_result | move_w2_vld)
    gen_par_hi <= reduce_xor(gen_synd_d1[13..7])
    gen_par_low <= reduce_xor(gen_synd_d1[6..0])
    ctl_frf_write_synd <= (cat(gen_par_hi, gen_synd_d1[12..7], gen_par_low, gen_synd_d1[5..0]) ^ cat(error_inj_data, error_inj_data))
    inject_err_next <= (ifu_ffu_inj_frferr & rf_wen_next)
    error_inj_data <= (inject_err.replicate(7) & err_data)
    ffu_ifu_inj_ack <= inject_err
    check_ecc_next <= (((ren_rs2_m | fst_e) | ren_rs1_w) | bst_issue_c3_next)
    chk_rs1_w2 <= ren_rs1_w2
    chk_ecc <= (((chk_ecc_m | chk_ecc_w) | chk_ecc_w2) | bst_issue_c3.replicate(2))
    rollback_fst_m <= (((dp_ctl_synd_out_high[6] & chk_ecc_m_1_1) & (~disable_ce_m)) | ((dp_ctl_synd_out_low[6] & chk_ecc_m_0_0) & (~disable_ce_m)))
    previous_ue <= reduce_or((prev_err_detected & prev_poss_ue))
    ecc_wen_gen_next <= (previous_ce & (((bst_issue_c4 | fst_ce_w) | rollback_rs2_w2) | rollback_rs1_w3).replicate(2))
    ecc_wen_next <= (ecc_wen_gen & (~(fst_ce_w2 & flush_w2)).replicate(2))
    fst_ce_w <= (rollback_fst_w & (~kill_eccchk_w))
    fst_ue_w <= ((fst_w & (previous_ue | (disable_ce_w & reduce_or(previous_ce)))) & (~kill_eccchk_w))
    rollback_rs2_w2 <= (((ren_rs2_w2 & (~flush_w2)) & reduce_or(previous_ce)) & (~rolled_back))
    rs2_ce_w2 <= (((ren_rs2_w2 & reduce_or(previous_ce)) & (~rolled_back)) & (~previous_ue))
    rs2_ue_w2 <= (ren_rs2_w2 & (previous_ue | (rolled_back & reduce_or(previous_ce))))
    rs2_fst_ce_w2_vld <= ((rs2_ce_w2 | fst_ce_w2) & (~flush_w2))
    rs2_fst_ue_w2_vld <= ((rs2_ue_w2 | fst_ue_w2) & (~flush_w2))
    rs1_ce_w3 <= (((ren_rs1_w3 & reduce_or(previous_ce)) & (~previous_ue)) & (~rolled_back))
    rollback_rs1_w3 <= (rs1_ce_w3 & (~ue_trap_w3))
    ce_w3 <= (rs1_ce_w3 | rs2_fst_ce_w3)
    ue_w3 <= ((ren_rs1_w3 & (previous_ue | (rolled_back & reduce_or(previous_ce)))) | rs2_fst_ue_w3)
    ffu_ifu_ecc_ce_w2 <= (ce_w3 | bst_ce_c4)
    ffu_ifu_ecc_ue_w2 <= (ue_w3 | bst_ue_c4)
    log_new_err <= ((((ren_rs2_w2 | bst_issue_c4) | fst_w) | (ren_rs1_w3 & previous_ue)) | (rs1_ce_w3 & (~rs2_fst_ue_w3)))
    new_err_reg <= mux(fst_w, rd, mux(bst_issue_c4, bst_rs, mux(ren_rs2_w2, rs2, rs1)))
    err_reg_next <= mux(log_new_err, new_err_reg, err_reg_d1)
    ffu_ifu_err_reg_w2 <= err_reg_d1
    err_synd_next <= mux(log_new_err, new_err_synd, err_synd_d1)
    ffu_ifu_err_synd_w2 <= err_synd_d1
    ecc_kill_rs2_w2 <= (rollback_rs2_w2 | (rs2_ue_w2 & nceen))
    nceen_next <= mux(any_op_e, ifu_exu_nceen_e, (nceen & (~rollback_fst_w)))
    ue_trap_w3 <= ((ue_w3 | bst_ue_c4) & nceen)
    ffu_ifu_fst_ce_w <= rollback_fst_w
    possible_kill_st_ce_m <= (((fst_m & (~output_sel_fsr)) & (~(disable_ce_m & (~nceen)))) | (bst_issue_c3 & (~(fixed_bst_ce & (~nceen)))))
    possible_kill_st_ue_m <= (((fst_m & (~output_sel_fsr)) & nceen) | (bst_issue_c3 & nceen))
    kill_st_ce_w <= (reduce_or(previous_ce) & possible_kill_st_ce_w)
    ffu_lsu_kill_fst_w <= mux(previous_ue, possible_kill_st_ue_w, kill_st_ce_w)
    rollback_c1_next <= (rollback_rs2_w2 | rollback_rs1_w3)
    rollback_c1_vld <= ((rollback_c1 & (~ue_trap_w3)) & (~rollback_rs1_w3))
    rolled_back_next <= (rollback_c1_vld | (rolled_back & (~any_op_e)))
    ffu_tlu_fpu_tid <= (tid & is_fpu_result.replicate(2))
    ffu_tlu_fpu_cmplt <= is_fpu_result
    rstff_si <= lit(0, width: 1)
    cpx_dff_din <= cat(cpx_vld, cpx_fcmp, cpx_req, cpx_fccval, cpx_fpexc)
    cpx_fpexc_d1 <= cpx_dff_q[4..0]
    cpx_fccval_d1 <= cpx_dff_q[6..5]
    cpx_req_d1 <= cpx_dff_q[10..7]
    cpx_fcmp_d1 <= cpx_dff_q[11]
    cpx_vld_d1 <= cpx_dff_q[12]
    cpx_dff_si <= lit(0, width: 13)
    bld_cnt_d1 <= lsu_bld_cnt1_dff_q
    lsu_bld_cnt1_dff_si <= lit(0, width: 3)
    bld_cnt_d2 <= lsu_bld_cnt2_dff_q
    lsu_bld_cnt2_dff_si <= lit(0, width: 3)
    bld_cnt_d3 <= lsu_bld_cnt3_dff_q
    lsu_bld_cnt3_dff_si <= lit(0, width: 3)
    fpop_d2e_din <= cat(ifu_ffu_fpop1_d, ifu_ffu_fpop2_d, ifu_ffu_visop_d)
    visop_e <= fpop_d2e_q[0]
    fpop2_e <= fpop_d2e_q[1]
    fpop1_e <= fpop_d2e_q[2]
    fpop_d2e_si <= lit(0, width: 3)
    fpop_dff_din <= cat(fpop1_next, fpop2_next, visop_next)
    visop <= fpop_dff_q[0]
    fpop2 <= fpop_dff_q[1]
    fpop1 <= fpop_dff_q[2]
    fpop_dff_si <= lit(0, width: 3)
    qopm_ff_si <= lit(0, width: 1)
    qopw_ff_si <= lit(0, width: 1)
    qopw2_ff_si <= lit(0, width: 1)
    ldpend_dff_si <= lit(0, width: 1)
    blk_ldpend_dff_si <= lit(0, width: 1)
    fppend_dff_si <= lit(0, width: 1)
    frs1_e <= rs1_d2e_q
    rs1_d2e_si <= lit(0, width: 5)
    rs1_next <= rs1_mux_dout
    rs1_mux_sel0 <= (~any_op_e)
    rs1 <= rs1_dff_q
    rs1_dff_si <= lit(0, width: 6)
    frs2_e <= rs2_d2e_q
    rs2_d2e_si <= lit(0, width: 5)
    rs2_next <= rs2_mux_dout
    rs2_mux_sel0 <= (~any_op_e)
    rs2 <= rs2_dff_q
    rs2_dff_si <= lit(0, width: 6)
    rd_d2e_din <= cat(ifu_ffu_ldst_single_d, ifu_ffu_frd_d)
    frd_e <= rd_d2e_q[4..0]
    ldst_single_e <= rd_d2e_q[5]
    rd_d2e_si <= lit(0, width: 6)
    rd_next <= rd_mux_dout
    rd_mux_sel0 <= (~any_op_e)
    rd <= rd_dff_q
    rd_dff_si <= lit(0, width: 6)
    source_single_mux_sel0 <= (~any_op_e)
    source_single_dff_si <= lit(0, width: 1)
    dest_single_dff_si <= lit(0, width: 1)
    tid_next <= tid_mux_dout
    tid_mux_sel0 <= (~any_op_e)
    tid <= tid_dff_q
    tid_dff_si <= lit(0, width: 2)
    extra_tid <= extra_tid_dff_q
    extra_tid_dff_si <= lit(0, width: 2)
    fcc_num_next <= fcc_mux_dout
    fcc_mux_sel0 <= (~is_fpop_d)
    fcc_num <= fcc_dff_q
    fcc_dff_si <= lit(0, width: 2)
    ldfsr_next <= ldfsr_mux_dout
    ldfsr_mux_in0 <= cat(ldfsr, ldxfsr)
    ldfsr_mux_in1 <= cat(ifu_ffu_ldfsr_d, ifu_ffu_ldxfsr_d)
    ldfsr_mux_sel0 <= (~ifu_ffu_fld_d)
    ldxfsr <= ldfsr_dff_q[0]
    ldfsr <= ldfsr_dff_q[1]
    ldfsr_dff_si <= lit(0, width: 2)
    opf_next <= opf_mux_dout
    opf_mux_sel0 <= (~is_fpop_d)
    opf <= opf_dff_q
    opf_dff_si <= lit(0, width: 9)
    fop_e2m_si <= lit(0, width: 1)
    fop_m2w_si <= lit(0, width: 1)
    fop_w2w2_si <= lit(0, width: 1)
    fst_d2e_si <= lit(0, width: 1)
    fst_e2m_si <= lit(0, width: 1)
    fst_m2w_si <= lit(0, width: 1)
    fld_d2e_si <= lit(0, width: 1)
    fld_e2m_si <= lit(0, width: 1)
    ren_rs2_e2m_si <= lit(0, width: 1)
    ren_rs2_m2w_si <= lit(0, width: 1)
    ren_rs2_w2w2_si <= lit(0, width: 1)
    ren_rs2_w22w3_si <= lit(0, width: 1)
    ren_rs2_w32w4_si <= lit(0, width: 1)
    ren_rs1_e2m_si <= lit(0, width: 1)
    ren_rs1_m2w_si <= lit(0, width: 1)
    ren_rs1_w2w2_si <= lit(0, width: 1)
    ren_rs1_w22w3_si <= lit(0, width: 1)
    ren_rs1_w32w4_si <= lit(0, width: 1)
    ren_rs1_w42w5_si <= lit(0, width: 1)
    cond_move_e2m_si <= lit(0, width: 1)
    move_e2m_si <= lit(0, width: 1)
    move_m2w_si <= lit(0, width: 1)
    move_wen_m2w_si <= lit(0, width: 1)
    move_wen_w2w2_si <= lit(0, width: 1)
    move_wdff_si <= lit(0, width: 1)
    stfsr_d2e_si <= lit(0, width: 1)
    fpu_op_e2m_si <= lit(0, width: 1)
    fpu_op_m2w_si <= lit(0, width: 1)
    fpu_op_w2w2_si <= lit(0, width: 1)
    fpu_op_w22w3_si <= lit(0, width: 1)
    tid_e <= tid_d2e_q
    tid_d2e_si <= lit(0, width: 2)
    tid_m <= tid_e2m_q
    tid_e2m_si <= lit(0, width: 2)
    tid_w <= tid_m2w_q
    tid_m2w_si <= lit(0, width: 2)
    tid_w2 <= tid_w2w2_q
    tid_w2w2_si <= lit(0, width: 2)
    dff_killed_w_si <= lit(0, width: 1)
    dff_flush_w2_si <= lit(0, width: 1)
    shift_frf_right_dff_si <= lit(0, width: 1)
    shift_frf_left_dff_si <= lit(0, width: 1)
    noshift64_dff_si <= lit(0, width: 1)
    noshift32_dff_si <= lit(0, width: 1)
    fpop1_w2_dff_si <= lit(0, width: 1)
    fpop2_w22w3_si <= lit(0, width: 1)
    output_sel_dff_din <= cat(output_sel_rs1_next, output_sel_rs2_next, output_sel_frf_next, output_sel_fsr_next)
    output_sel_fsr <= output_sel_dff_q[0]
    output_sel_frf <= output_sel_dff_q[1]
    output_sel_rs2 <= output_sel_dff_q[2]
    output_sel_rs1 <= output_sel_dff_q[3]
    output_sel_dff_si <= lit(0, width: 4)
    sfsrw_ff_si <= lit(0, width: 1)
    stfsr_wdff_si <= lit(0, width: 1)
    stb_full_mux_sel0 <= ctl_dp_fp_thr_0_0
    stb_full_mux_sel1 <= ctl_dp_fp_thr_1_1
    stb_full_mux_sel2 <= ctl_dp_fp_thr_2_2
    stb_full_mux_sel3 <= ctl_dp_fp_thr_3_3
    st_dtlbperr_ff_din <= (~lsu_ffu_st_dtlb_perr_g)
    st_dtlbperr_ff_si <= lit(0, width: 1)
    stb_full_dff_din <= cat(lsu_ffu_stb_full0, lsu_ffu_stb_full1, lsu_ffu_stb_full2, lsu_ffu_stb_full3)
    stb_full3 <= stb_full_dff_q[0]
    stb_full2 <= stb_full_dff_q[1]
    stb_full1 <= stb_full_dff_q[2]
    stb_full0 <= stb_full_dff_q[3]
    stb_full_dff_si <= lit(0, width: 4)
    blk_asi_dff_si <= lit(0, width: 1)
    bst_fix_ce_dff_si <= lit(0, width: 1)
    bst_cnt <= bst_cnt_dff_q
    bst_cnt_dff_si <= lit(0, width: 3)
    bst_m2w_si <= lit(0, width: 1)
    bst_issue_c1_dff_si <= lit(0, width: 1)
    bst_issue_c2_dff_si <= lit(0, width: 1)
    bst_issue_c3_dff_si <= lit(0, width: 1)
    bst_issue_c4_dff_si <= lit(0, width: 1)
    bst_issue_c5_dff_si <= lit(0, width: 1)
    bst_issue_c6_dff_si <= lit(0, width: 1)
    bst_stall_cnt <= bst_stall_cntdff_q
    bst_stall_cntdff_si <= lit(0, width: 6)
    bst_stall_reqdff_si <= lit(0, width: 1)
    rf_eccgen_dff_si <= lit(0, width: 1)
    rf_wen_dff_si <= lit(0, width: 1)
    frf_rnum <= frf_rnum_mux_dout
    frf_rnum_mux_sel0 <= (~read_rd)
    ffu_op_done_dff_si <= lit(0, width: 1)
    ffu_op_done2_dff_si <= lit(0, width: 1)
    fpu_fcc <= fcc_ret_mux_dout
    fcc_ret_mux_in0 <= cat(dp_ctl_fsr_fcc[7..2], cpx_fccval_d1)
    fcc_ret_mux_in1 <= cat(dp_ctl_fsr_fcc[7..4], cpx_fccval_d1, dp_ctl_fsr_fcc[1..0])
    fcc_ret_mux_in2 <= cat(dp_ctl_fsr_fcc[7..6], cpx_fccval_d1, dp_ctl_fsr_fcc[3..0])
    fcc_ret_mux_in3 <= cat(cpx_fccval_d1, dp_ctl_fsr_fcc[5..0])
    fcc_ret_mux_sel0 <= fcc_num_dec_0_0
    fcc_ret_mux_sel1 <= fcc_num_dec_1_1
    fcc_ret_mux_sel2 <= fcc_num_dec_2_2
    fcc_ret_mux_sel3 <= fcc_num_dec_3_3
    ctl_dp_fcc_w2 <= fcc_set_mux_dout
    fcc_set_mux_in3 <= cat(dp_ctl_fsr_fcc[7..2], dp_ctl_ld_fcc[1..0])
    cc_changed_dff_si <= lit(0, width: 1)
    ffu_ifu_cc_w2 <= cc_next_q
    cc_next_si <= lit(0, width: 8)
    illegal_vis_e2m_si <= lit(0, width: 1)
    tem_dff_si <= lit(0, width: 5)
    trap_ieee_dff_si <= lit(0, width: 1)
    gen_synd_dff_din <= cat(dp_ctl_synd_out_high, dp_ctl_synd_out_low)
    gen_synd_d1 <= gen_synd_dff_q
    gen_synd_dff_si <= lit(0, width: 14)
    err_data <= err_data_dff_q
    err_data_dff_si <= lit(0, width: 7)
    err_cntl_si <= lit(0, width: 1)
    check_ecc_dff_si <= lit(0, width: 1)
    chk_ecc_prev <= chk_ecc_dff_q
    chk_ecc_dff_si <= lit(0, width: 2)
    rollback_m2w_si <= lit(0, width: 1)
    prev_poss_ue <= possible_ue_dff_q
    possible_ue_dff_si <= lit(0, width: 2)
    previous_ce <= ce_dff_q
    ce_dff_si <= lit(0, width: 2)
    prev_err_detected <= err_det_dff_q
    err_det_dff_si <= lit(0, width: 2)
    ecc_wen_gen <= ecc_wen1_dff_q
    ecc_wen1_dff_si <= lit(0, width: 2)
    ecc_wen <= ecc_wen2_dff_q
    ecc_wen2_dff_si <= lit(0, width: 2)
    disable_ce_e2m_si <= lit(0, width: 1)
    disable_ce_m2w_si <= lit(0, width: 1)
    ce_w2w2_si <= lit(0, width: 1)
    ue_w2w2_si <= lit(0, width: 1)
    ce_w22w3_si <= lit(0, width: 1)
    ue_w22w3_si <= lit(0, width: 1)
    err_reg_d1 <= err_reg_dff_q
    err_reg_dff_si <= lit(0, width: 6)
    err_synd_d1 <= err_synd_d1ff_q
    err_synd_d1ff_si <= lit(0, width: 14)
    nceen_dff_si <= lit(0, width: 1)
    kill_fst_ce_dff_si <= lit(0, width: 1)
    kill_fst_ue_dff_si <= lit(0, width: 1)
    rollback_dff_din <= cat(rollback_c1_next, rollback_c1_vld, rollback_c2)
    rollback_c3 <= rollback_dff_q[0]
    rollback_c2 <= rollback_dff_q[1]
    rollback_c1 <= rollback_dff_q[2]
    rollback_dff_si <= lit(0, width: 3)
    rollback_state_si <= lit(0, width: 1)
    fpu_rnd <= visctl_fpu_rnd
    ffu_exu_rsr_data_hi_m <= visctl_ffu_exu_rsr_data_hi_m
    ffu_exu_rsr_data_mid_m <= visctl_ffu_exu_rsr_data_mid_m
    ffu_exu_rsr_data_lo_m <= visctl_ffu_exu_rsr_data_lo_m
    ctl_dp_wsr_data_w2 <= visctl_ctl_dp_wsr_data_w2
    ctl_dp_gsr_wsr_w2 <= visctl_ctl_dp_gsr_wsr_w2
    ctl_dp_thr_e <= visctl_ctl_dp_thr_e
    visctl_ifu_ffu_rnd_e <= frs2_e[2..0]
    rs1_e_0_0 <= (frs1_e[0] & source_single_e)
    rs1_e_1_1 <= frs1_e[1]
    rs1_e_4_2 <= frs1_e[4..2]
    rs1_e_5_5 <= (frs1_e[0] & (~source_single_e))
    rs1_e <= cat(rs1_e_5_5, rs1_e_4_2, rs1_e_1_1, rs1_e_0_0)
    rs2_e_0_0 <= (frs2_e[0] & source_single_e)
    rs2_e_1_1 <= frs2_e[1]
    rs2_e_4_2 <= frs2_e[4..2]
    rs2_e_5_5 <= (frs2_e[0] & (~source_single_e))
    rs2_e <= cat(rs2_e_5_5, rs2_e_4_2, rs2_e_1_1, rs2_e_0_0)
    rd_e_0_0 <= (frd_e[0] & dest_single_e)
    rd_e_1_1 <= frd_e[1]
    rd_e_4_2 <= frd_e[4..2]
    rd_e_5_5 <= (frd_e[0] & (~dest_single_e))
    rd_e <= cat(rd_e_5_5, rd_e_4_2, rd_e_1_1, rd_e_0_0)
    ctl_dp_sign_0_0 <= mux(source_single, ((dp_ctl_rs2_sign[0] ^ neg_w) & (~abs_w)), dp_ctl_rs2_sign[0])
    ctl_dp_sign_1_1 <= ((dp_ctl_rs2_sign[1] ^ neg_w) & (~abs_w))
    ctl_dp_sign <= cat(ctl_dp_sign_1_1, ctl_dp_sign_0_0)
    ctl_frf_wen_0_0 <= (((rf_wen & ((~dest_single) | rd[0])) | ecc_wen[0]) & (~ctl_frf_ren))
    ctl_frf_wen_1_1 <= (((rf_wen & (~rd[0])) | ecc_wen[1]) & (~ctl_frf_ren))
    ctl_frf_wen <= cat(ctl_frf_wen_1_1, ctl_frf_wen_0_0)
    ctl_dp_fp_thr_0_0 <= ((~extra_tid[1]) & (~extra_tid[0]))
    ctl_dp_fp_thr_1_1 <= ((~extra_tid[1]) & extra_tid[0])
    ctl_dp_fp_thr_2_2 <= (extra_tid[1] & (~extra_tid[0]))
    ctl_dp_fp_thr_3_3 <= (extra_tid[1] & extra_tid[0])
    ctl_dp_fp_thr <= cat(ctl_dp_fp_thr_3_3, ctl_dp_fp_thr_2_2, ctl_dp_fp_thr_1_1, ctl_dp_fp_thr_0_0)
    fcc_num_dec_0_0 <= ((~fcc_num[1]) & (~fcc_num[0]))
    fcc_num_dec_1_1 <= ((~fcc_num[1]) & fcc_num[0])
    fcc_num_dec_2_2 <= (fcc_num[1] & (~fcc_num[0]))
    fcc_num_dec_3_3 <= (fcc_num[1] & fcc_num[0])
    fcc_num_dec <= cat(fcc_num_dec_3_3, fcc_num_dec_2_2, fcc_num_dec_1_1, fcc_num_dec_0_0)
    fp_exc_w2_4_0 <= cat(cpx_fpexc_d1[4], fpexc_ofc, fpexc_ufc, cpx_fpexc_d1[1], fpexc_nxc)
    fp_exc_w2_5_5 <= (dp_ctl_fsr_aexc[0] | ((is_fpu_result & fpexc_nxc) & (~fsr_tem_d1[0])))
    fp_exc_w2_6_6 <= (dp_ctl_fsr_aexc[1] | ((is_fpu_result & cpx_fpexc_d1[1]) & (~fsr_tem_d1[1])))
    fp_exc_w2_7_7 <= (dp_ctl_fsr_aexc[2] | ((is_fpu_result & fpexc_ufc) & (~fsr_tem_d1[2])))
    fp_exc_w2_8_8 <= (dp_ctl_fsr_aexc[3] | ((is_fpu_result & fpexc_ofc) & (~fsr_tem_d1[3])))
    fp_exc_w2_9_9 <= (dp_ctl_fsr_aexc[4] | ((is_fpu_result & cpx_fpexc_d1[4]) & (~fsr_tem_d1[4])))
    fp_exc_w2 <= cat(fp_exc_w2_9_9, fp_exc_w2_8_8, fp_exc_w2_7_7, fp_exc_w2_6_6, fp_exc_w2_5_5, fp_exc_w2_4_0)
    ctl_dp_exc_w2_4_0 <= mux(update_cexc, (fp_exc_w2_4_0 & is_fpu_result.replicate(5)), dp_ctl_fsr_cexc)
    ctl_dp_exc_w2_9_5 <= cat(fp_exc_w2_9_9, fp_exc_w2_8_8, fp_exc_w2_7_7, fp_exc_w2_6_6, fp_exc_w2_5_5)
    ctl_dp_exc_w2 <= cat(ctl_dp_exc_w2_9_5, ctl_dp_exc_w2_4_0)
    chk_ecc_m_0_0 <= ((fst_m & ((~dest_single) | rd[0])) & (~output_sel_fsr))
    chk_ecc_m_1_1 <= ((fst_m & (~rd[0])) & (~output_sel_fsr))
    chk_ecc_m <= cat(chk_ecc_m_1_1, chk_ecc_m_0_0)
    chk_ecc_w_0_0 <= ((ren_rs2_w & (~kill_eccchk_w)) & ((~source_single) | rs2[0]))
    chk_ecc_w_1_1 <= ((ren_rs2_w & (~kill_eccchk_w)) & (~rs2[0]))
    chk_ecc_w <= cat(chk_ecc_w_1_1, chk_ecc_w_0_0)
    chk_ecc_w2_0_0 <= (chk_rs1_w2 & ((~source_single) | rs1[0]))
    chk_ecc_w2_1_1 <= (chk_rs1_w2 & (~rs1[0]))
    chk_ecc_w2 <= cat(chk_ecc_w2_1_1, chk_ecc_w2_0_0)
    error_detected_0_0 <= reduce_or(dp_ctl_synd_out_low[5..0])
    error_detected_1_1 <= reduce_or(dp_ctl_synd_out_high[5..0])
    error_detected <= cat(error_detected_1_1, error_detected_0_0)
    possible_ue_0_0 <= ((~dp_ctl_synd_out_low[6]) & chk_ecc[0])
    possible_ue_1_1 <= ((~dp_ctl_synd_out_high[6]) & chk_ecc[1])
    possible_ue <= cat(possible_ue_1_1, possible_ue_0_0)
    ce_0_0 <= (dp_ctl_synd_out_low[6] & chk_ecc[0])
    ce_1_1 <= (dp_ctl_synd_out_high[6] & chk_ecc[1])
    ce <= cat(ce_1_1, ce_0_0)
    new_err_synd_6_0 <= (gen_synd_d1[6..0] & chk_ecc_prev[0].replicate(7))
    new_err_synd_13_7 <= (gen_synd_d1[13..7] & chk_ecc_prev[1].replicate(7))
    new_err_synd <= cat(new_err_synd_13_7, new_err_synd_6_0)
    so <= lit(0, width: 1)
  end
end
