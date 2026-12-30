# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ffu.v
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

# design/sys/iop/sparc/ffu/rtl/sparc_ffu.v:37 (fixed configuration)
class SparcFfu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ffu"
  end

  output :so
  output :ffu_tlu_trap_ue
  output :ffu_tlu_trap_other
  output :ffu_tlu_trap_ieee754
  output :ffu_tlu_ill_inst_m
  output :ffu_tlu_fpu_tid, width: 2
  output :ffu_tlu_fpu_cmplt
  output :ffu_lsu_kill_fst_w
  output :ffu_lsu_fpop_rq_vld
  output :ffu_lsu_blk_st_va_e, width: 3
  output :ffu_lsu_blk_st_e
  output :ffu_ifu_tid_w2, width: 2
  output :ffu_ifu_stallreq
  output :ffu_ifu_inj_ack
  output :ffu_ifu_fst_ce_w
  output :ffu_ifu_fpop_done_w2
  output :ffu_ifu_err_synd_w2, width: 14
  output :ffu_ifu_err_reg_w2, width: 6
  output :ffu_ifu_ecc_ue_w2
  output :ffu_ifu_ecc_ce_w2
  output :ffu_ifu_cc_w2, width: 8
  output :ffu_ifu_cc_vld_w2, width: 4
  output :ffu_lsu_data, width: 81
  output :short_so0
  output :ffu_exu_rsr_data_m, width: 64
  input :si
  input :sehold
  input :se
  input :rclk
  input :lsu_ffu_stb_full3
  input :lsu_ffu_stb_full2
  input :lsu_ffu_stb_full1
  input :lsu_ffu_stb_full0
  input :lsu_ffu_ld_vld
  input :lsu_ffu_ld_data, width: 64
  input :lsu_ffu_flush_pipe_w
  input :lsu_ffu_blk_asi_e
  input :lsu_ffu_bld_cnt_w, width: 3
  input :lsu_ffu_ack
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_tlu_inst_vld_w
  input :ifu_tlu_flush_w
  input :ifu_tlu_flsh_inst_e
  input :ifu_lsu_ld_inst_e
  input :ifu_ffu_visop_d
  input :ifu_ffu_tid_d, width: 2
  input :ifu_ffu_stfsr_d
  input :ifu_ffu_quad_op_e
  input :ifu_ffu_mvcnd_m
  input :ifu_ffu_ldxfsr_d
  input :ifu_ffu_ldst_single_d
  input :ifu_ffu_ldfsr_d
  input :ifu_ffu_inj_frferr
  input :ifu_ffu_fst_d
  input :ifu_ffu_frs2_d, width: 5
  input :ifu_ffu_frs1_d, width: 5
  input :ifu_ffu_frd_d, width: 5
  input :ifu_ffu_fpopcode_d, width: 9
  input :ifu_ffu_fpop2_d
  input :ifu_ffu_fpop1_d
  input :ifu_ffu_fld_d
  input :ifu_ffu_fcc_num_d, width: 2
  input :ifu_exu_nceen_e
  input :ifu_exu_ecc_mask, width: 7
  input :ifu_exu_disable_ce_e
  input :grst_l
  input :exu_ffu_wsr_inst_e
  input :exu_ffu_ist_e
  input :exu_ffu_gsr_scale_m, width: 5
  input :exu_ffu_gsr_rnd_m, width: 3
  input :exu_ffu_gsr_mask_m, width: 32
  input :exu_ffu_gsr_align_m, width: 3
  input :cpx_vld
  input :cpx_req, width: 4
  input :cpx_fpu_data, width: 64
  input :cpx_fpexc, width: 5
  input :cpx_fcmp
  input :cpx_fccval, width: 2
  input :arst_l
  input :mux_drive_disable
  input :mem_write_disable
  input :short_si0
  input :lsu_ffu_st_dtlb_perr_g

  wire :ctl_dp_ecc_sel_frf
  wire :ctl_dp_exc_w2, width: 10
  wire :ctl_dp_fcc_w2, width: 8
  wire :ctl_dp_flip_fpu
  wire :ctl_dp_flip_lsu
  wire :ctl_dp_fp_thr, width: 4
  wire :ctl_dp_fsr_sel_fpu, width: 4
  wire :ctl_dp_fsr_sel_ld, width: 4
  wire :ctl_dp_fsr_sel_old, width: 4
  wire :ctl_dp_ftt_w2, width: 3
  wire :ctl_dp_gsr_wsr_w2, width: 4
  wire :ctl_dp_new_rs1
  wire :ctl_dp_noflip_fpu
  wire :ctl_dp_noflip_lsu
  wire :ctl_dp_noshift64_frf
  wire :ctl_dp_output_sel_frf
  wire :ctl_dp_output_sel_fsr
  wire :ctl_dp_output_sel_rs1
  wire :ctl_dp_output_sel_rs2
  wire :ctl_dp_rd_ecc
  wire :ctl_dp_rs2_frf_read
  wire :ctl_dp_rs2_keep_data
  wire :ctl_dp_rs2_sel_fpu_lsu
  wire :ctl_dp_rs2_sel_vis
  wire :ctl_dp_rst_l
  wire :ctl_dp_shift_frf_left
  wire :ctl_dp_shift_frf_right
  wire :ctl_dp_sign, width: 2
  wire :ctl_dp_thr_e, width: 4
  wire :ctl_dp_wsr_data_w2, width: 37
  wire :ctl_dp_zero_low32_frf
  wire :ctl_frf_addr, width: 7
  wire :ctl_frf_ren
  wire :ctl_frf_wen, width: 2
  wire :ctl_vis_add32
  wire :ctl_vis_align0
  wire :ctl_vis_align2
  wire :ctl_vis_align4
  wire :ctl_vis_align6
  wire :ctl_vis_align_odd
  wire :ctl_vis_cin
  wire :ctl_vis_log_constant
  wire :ctl_vis_log_invert_rs1
  wire :ctl_vis_log_invert_rs2
  wire :ctl_vis_log_pass_const
  wire :ctl_vis_log_pass_rs1
  wire :ctl_vis_log_pass_rs2
  wire :ctl_vis_log_sel_nand
  wire :ctl_vis_log_sel_nor
  wire :ctl_vis_log_sel_pass
  wire :ctl_vis_log_sel_xor
  wire :ctl_vis_sel_add
  wire :ctl_vis_sel_align
  wire :ctl_vis_sel_log
  wire :ctl_vis_subtract
  wire :dp_ctl_fsr_aexc, width: 5
  wire :dp_ctl_fsr_cexc, width: 5
  wire :dp_ctl_fsr_fcc, width: 8
  wire :dp_ctl_fsr_rnd, width: 2
  wire :dp_ctl_fsr_tem, width: 5
  wire :dp_ctl_gsr_mask_e, width: 32
  wire :dp_ctl_gsr_scale_e, width: 5
  wire :dp_ctl_ld_fcc, width: 8
  wire :dp_ctl_rs2_sign, width: 2
  wire :dp_ctl_synd_out_high, width: 7
  wire :dp_ctl_synd_out_low, width: 7
  wire :dp_vis_rs1_data, width: 64
  wire :dp_vis_rs2_data, width: 64
  wire :frf_dp_data, width: 78
  wire :vis_dp_rd_data, width: 64
  wire :dp_frf_data, width: 78
  wire :ffu_exu_rsr_data_hi_m, width: 32
  wire :ffu_exu_rsr_data_mid_m, width: 3
  wire :ffu_exu_rsr_data_lo_m, width: 8
  wire :short_scan_1
  wire :frf_frf_dp_data, width: 78
  wire :dp_dp_frf_data, width: 64
  wire :dp_ffu_lsu_data, width: 64
  wire :dp_dp_vis_rs1_data, width: 64
  wire :dp_dp_vis_rs2_data, width: 64
  wire :dp_dp_ctl_rs2_sign, width: 2
  wire :dp_dp_ctl_fsr_fcc, width: 8
  wire :dp_dp_ctl_fsr_rnd, width: 2
  wire :dp_dp_ctl_fsr_tem, width: 5
  wire :dp_dp_ctl_fsr_aexc, width: 5
  wire :dp_dp_ctl_fsr_cexc, width: 5
  wire :dp_dp_ctl_ld_fcc, width: 8
  wire :dp_dp_ctl_gsr_mask_e, width: 32
  wire :dp_dp_ctl_gsr_scale_e, width: 5
  wire :dp_dp_ctl_synd_out_low, width: 7
  wire :dp_dp_ctl_synd_out_high, width: 7
  wire :ctl_ffu_exu_rsr_data_mid_m, width: 3
  wire :ctl_ffu_exu_rsr_data_lo_m, width: 8
  wire :ctl_ffu_exu_rsr_data_hi_m, width: 32
  wire :ctl_ctl_dp_wsr_data_w2, width: 37
  wire :ctl_ctl_dp_thr_e, width: 4
  wire :ctl_ctl_dp_gsr_wsr_w2, width: 4
  wire :ctl_ffu_ifu_cc_vld_w2, width: 4
  wire :ctl_ffu_ifu_cc_w2, width: 8
  wire :ctl_ffu_ifu_tid_w2, width: 2
  wire :ctl_ffu_ifu_err_reg_w2, width: 6
  wire :ctl_ffu_ifu_err_synd_w2, width: 14
  wire :ctl_ffu_lsu_data, width: 17
  wire :ctl_ffu_lsu_blk_st_va_e, width: 3
  wire :ctl_ffu_tlu_fpu_tid, width: 2
  wire :ctl_ctl_frf_wen, width: 2
  wire :ctl_ctl_frf_addr, width: 7
  wire :ctl_ctl_dp_fp_thr, width: 4
  wire :ctl_ctl_dp_fcc_w2, width: 8
  wire :ctl_ctl_dp_ftt_w2, width: 3
  wire :ctl_ctl_dp_exc_w2, width: 10
  wire :ctl_ctl_dp_fsr_sel_ld, width: 4
  wire :ctl_ctl_dp_fsr_sel_fpu, width: 4
  wire :ctl_ctl_dp_fsr_sel_old, width: 4
  wire :ctl_ctl_dp_sign, width: 2
  wire :ctl_ctl_frf_write_synd, width: 14
  wire :vis_vis_dp_rd_data, width: 64
  wire :dp_frf_data_31_0, width: 32
  wire :dp_frf_data_38_32, width: 7
  wire :dp_frf_data_70_39, width: 32
  wire :dp_frf_data_77_71, width: 7

  instance :frf, BwRFrf
  port [:frf, :so] => :short_scan_1
  port [:frf, :frf_dp_data] => :frf_frf_dp_data
  port :rclk => [:frf, :rclk]
  port :short_si0 => [:frf, :si]
  port :se => [:frf, :se]
  port :sehold => [:frf, :sehold]
  port :mem_write_disable => [:frf, :rst_tri_en]
  port :ctl_frf_wen => [:frf, :ctl_frf_wen]
  port :ctl_frf_ren => [:frf, :ctl_frf_ren]
  port :dp_frf_data => [:frf, :dp_frf_data]
  port :ctl_frf_addr => [:frf, :ctl_frf_addr]

  instance :dp, SparcFfuDp
  port [:dp, :so] => :so
  port [:dp, :dp_frf_data] => :dp_dp_frf_data
  port [:dp, :ffu_lsu_data] => :dp_ffu_lsu_data
  port [:dp, :dp_vis_rs1_data] => :dp_dp_vis_rs1_data
  port [:dp, :dp_vis_rs2_data] => :dp_dp_vis_rs2_data
  port [:dp, :dp_ctl_rs2_sign] => :dp_dp_ctl_rs2_sign
  port [:dp, :dp_ctl_fsr_fcc] => :dp_dp_ctl_fsr_fcc
  port [:dp, :dp_ctl_fsr_rnd] => :dp_dp_ctl_fsr_rnd
  port [:dp, :dp_ctl_fsr_tem] => :dp_dp_ctl_fsr_tem
  port [:dp, :dp_ctl_fsr_aexc] => :dp_dp_ctl_fsr_aexc
  port [:dp, :dp_ctl_fsr_cexc] => :dp_dp_ctl_fsr_cexc
  port [:dp, :dp_ctl_ld_fcc] => :dp_dp_ctl_ld_fcc
  port [:dp, :dp_ctl_gsr_mask_e] => :dp_dp_ctl_gsr_mask_e
  port [:dp, :dp_ctl_gsr_scale_e] => :dp_dp_ctl_gsr_scale_e
  port [:dp, :dp_ctl_synd_out_low] => :dp_dp_ctl_synd_out_low
  port [:dp, :dp_ctl_synd_out_high] => :dp_dp_ctl_synd_out_high
  port :rclk => [:dp, :rclk]
  port :se => [:dp, :se]
  port :si => [:dp, :si]
  port :ctl_dp_rst_l => [:dp, :ctl_dp_rst_l]
  port :frf_dp_data => [:dp, :frf_dp_data]
  port :cpx_fpu_data => [:dp, :cpx_fpu_data]
  port :lsu_ffu_ld_data => [:dp, :lsu_ffu_ld_data]
  port :vis_dp_rd_data => [:dp, :vis_dp_rd_data]
  port :ctl_dp_wsr_data_w2 => [:dp, :ctl_dp_wsr_data_w2]
  port :ctl_dp_sign => [:dp, :ctl_dp_sign]
  port :ctl_dp_exc_w2 => [:dp, :ctl_dp_exc_w2]
  port :ctl_dp_fcc_w2 => [:dp, :ctl_dp_fcc_w2]
  port :ctl_dp_ftt_w2 => [:dp, :ctl_dp_ftt_w2]
  port :ctl_dp_noshift64_frf => [:dp, :ctl_dp_noshift64_frf]
  port :ctl_dp_shift_frf_right => [:dp, :ctl_dp_shift_frf_right]
  port :ctl_dp_shift_frf_left => [:dp, :ctl_dp_shift_frf_left]
  port :ctl_dp_zero_low32_frf => [:dp, :ctl_dp_zero_low32_frf]
  port :ctl_dp_output_sel_rs1 => [:dp, :ctl_dp_output_sel_rs1]
  port :ctl_dp_output_sel_rs2 => [:dp, :ctl_dp_output_sel_rs2]
  port :ctl_dp_output_sel_frf => [:dp, :ctl_dp_output_sel_frf]
  port :ctl_dp_output_sel_fsr => [:dp, :ctl_dp_output_sel_fsr]
  port :ctl_dp_noflip_lsu => [:dp, :ctl_dp_noflip_lsu]
  port :ctl_dp_flip_lsu => [:dp, :ctl_dp_flip_lsu]
  port :ctl_dp_noflip_fpu => [:dp, :ctl_dp_noflip_fpu]
  port :ctl_dp_flip_fpu => [:dp, :ctl_dp_flip_fpu]
  port :ctl_dp_rs2_frf_read => [:dp, :ctl_dp_rs2_frf_read]
  port :ctl_dp_rs2_sel_vis => [:dp, :ctl_dp_rs2_sel_vis]
  port :ctl_dp_rs2_sel_fpu_lsu => [:dp, :ctl_dp_rs2_sel_fpu_lsu]
  port :ctl_dp_rs2_keep_data => [:dp, :ctl_dp_rs2_keep_data]
  port :ctl_dp_rd_ecc => [:dp, :ctl_dp_rd_ecc]
  port :ctl_dp_fp_thr => [:dp, :ctl_dp_fp_thr]
  port :ctl_dp_fsr_sel_old => [:dp, :ctl_dp_fsr_sel_old]
  port :ctl_dp_fsr_sel_ld => [:dp, :ctl_dp_fsr_sel_ld]
  port :ctl_dp_fsr_sel_fpu => [:dp, :ctl_dp_fsr_sel_fpu]
  port :ctl_dp_gsr_wsr_w2 => [:dp, :ctl_dp_gsr_wsr_w2]
  port :ctl_dp_thr_e => [:dp, :ctl_dp_thr_e]
  port :ctl_dp_new_rs1 => [:dp, :ctl_dp_new_rs1]
  port :ctl_dp_ecc_sel_frf => [:dp, :ctl_dp_ecc_sel_frf]

  instance :ctl, SparcFfuCtl
  port [:ctl, :ffu_exu_rsr_data_mid_m] => :ctl_ffu_exu_rsr_data_mid_m
  port [:ctl, :ffu_exu_rsr_data_lo_m] => :ctl_ffu_exu_rsr_data_lo_m
  port [:ctl, :ffu_exu_rsr_data_hi_m] => :ctl_ffu_exu_rsr_data_hi_m
  port [:ctl, :ctl_vis_subtract] => :ctl_vis_subtract
  port [:ctl, :ctl_vis_sel_log] => :ctl_vis_sel_log
  port [:ctl, :ctl_vis_sel_align] => :ctl_vis_sel_align
  port [:ctl, :ctl_vis_sel_add] => :ctl_vis_sel_add
  port [:ctl, :ctl_vis_log_sel_xor] => :ctl_vis_log_sel_xor
  port [:ctl, :ctl_vis_log_sel_pass] => :ctl_vis_log_sel_pass
  port [:ctl, :ctl_vis_log_sel_nor] => :ctl_vis_log_sel_nor
  port [:ctl, :ctl_vis_log_sel_nand] => :ctl_vis_log_sel_nand
  port [:ctl, :ctl_vis_log_pass_rs2] => :ctl_vis_log_pass_rs2
  port [:ctl, :ctl_vis_log_pass_rs1] => :ctl_vis_log_pass_rs1
  port [:ctl, :ctl_vis_log_pass_const] => :ctl_vis_log_pass_const
  port [:ctl, :ctl_vis_log_invert_rs2] => :ctl_vis_log_invert_rs2
  port [:ctl, :ctl_vis_log_invert_rs1] => :ctl_vis_log_invert_rs1
  port [:ctl, :ctl_vis_log_constant] => :ctl_vis_log_constant
  port [:ctl, :ctl_vis_cin] => :ctl_vis_cin
  port [:ctl, :ctl_vis_align_odd] => :ctl_vis_align_odd
  port [:ctl, :ctl_vis_align6] => :ctl_vis_align6
  port [:ctl, :ctl_vis_align4] => :ctl_vis_align4
  port [:ctl, :ctl_vis_align2] => :ctl_vis_align2
  port [:ctl, :ctl_vis_align0] => :ctl_vis_align0
  port [:ctl, :ctl_vis_add32] => :ctl_vis_add32
  port [:ctl, :ctl_dp_wsr_data_w2] => :ctl_ctl_dp_wsr_data_w2
  port [:ctl, :ctl_dp_thr_e] => :ctl_ctl_dp_thr_e
  port [:ctl, :ctl_dp_gsr_wsr_w2] => :ctl_ctl_dp_gsr_wsr_w2
  port [:ctl, :so] => :short_so0
  port [:ctl, :ctl_dp_rst_l] => :ctl_dp_rst_l
  port [:ctl, :ffu_ifu_fpop_done_w2] => :ffu_ifu_fpop_done_w2
  port [:ctl, :ffu_ifu_cc_vld_w2] => :ctl_ffu_ifu_cc_vld_w2
  port [:ctl, :ffu_ifu_cc_w2] => :ctl_ffu_ifu_cc_w2
  port [:ctl, :ffu_ifu_tid_w2] => :ctl_ffu_ifu_tid_w2
  port [:ctl, :ffu_ifu_stallreq] => :ffu_ifu_stallreq
  port [:ctl, :ffu_ifu_ecc_ce_w2] => :ffu_ifu_ecc_ce_w2
  port [:ctl, :ffu_ifu_ecc_ue_w2] => :ffu_ifu_ecc_ue_w2
  port [:ctl, :ffu_ifu_err_reg_w2] => :ctl_ffu_ifu_err_reg_w2
  port [:ctl, :ffu_ifu_err_synd_w2] => :ctl_ffu_ifu_err_synd_w2
  port [:ctl, :ffu_ifu_fst_ce_w] => :ffu_ifu_fst_ce_w
  port [:ctl, :ffu_lsu_kill_fst_w] => :ffu_lsu_kill_fst_w
  port [:ctl, :ffu_ifu_inj_ack] => :ffu_ifu_inj_ack
  port [:ctl, :ffu_lsu_data] => :ctl_ffu_lsu_data
  port [:ctl, :ffu_lsu_fpop_rq_vld] => :ffu_lsu_fpop_rq_vld
  port [:ctl, :ffu_lsu_blk_st_va_e] => :ctl_ffu_lsu_blk_st_va_e
  port [:ctl, :ffu_lsu_blk_st_e] => :ffu_lsu_blk_st_e
  port [:ctl, :ffu_tlu_trap_ieee754] => :ffu_tlu_trap_ieee754
  port [:ctl, :ffu_tlu_trap_other] => :ffu_tlu_trap_other
  port [:ctl, :ffu_tlu_trap_ue] => :ffu_tlu_trap_ue
  port [:ctl, :ffu_tlu_ill_inst_m] => :ffu_tlu_ill_inst_m
  port [:ctl, :ffu_tlu_fpu_tid] => :ctl_ffu_tlu_fpu_tid
  port [:ctl, :ffu_tlu_fpu_cmplt] => :ffu_tlu_fpu_cmplt
  port [:ctl, :ctl_frf_ren] => :ctl_frf_ren
  port [:ctl, :ctl_frf_wen] => :ctl_ctl_frf_wen
  port [:ctl, :ctl_frf_addr] => :ctl_ctl_frf_addr
  port [:ctl, :ctl_dp_fp_thr] => :ctl_ctl_dp_fp_thr
  port [:ctl, :ctl_dp_fcc_w2] => :ctl_ctl_dp_fcc_w2
  port [:ctl, :ctl_dp_ftt_w2] => :ctl_ctl_dp_ftt_w2
  port [:ctl, :ctl_dp_exc_w2] => :ctl_ctl_dp_exc_w2
  port [:ctl, :ctl_dp_ecc_sel_frf] => :ctl_dp_ecc_sel_frf
  port [:ctl, :ctl_dp_output_sel_rs1] => :ctl_dp_output_sel_rs1
  port [:ctl, :ctl_dp_output_sel_rs2] => :ctl_dp_output_sel_rs2
  port [:ctl, :ctl_dp_output_sel_frf] => :ctl_dp_output_sel_frf
  port [:ctl, :ctl_dp_output_sel_fsr] => :ctl_dp_output_sel_fsr
  port [:ctl, :ctl_dp_rs2_frf_read] => :ctl_dp_rs2_frf_read
  port [:ctl, :ctl_dp_rs2_sel_vis] => :ctl_dp_rs2_sel_vis
  port [:ctl, :ctl_dp_rs2_sel_fpu_lsu] => :ctl_dp_rs2_sel_fpu_lsu
  port [:ctl, :ctl_dp_rs2_keep_data] => :ctl_dp_rs2_keep_data
  port [:ctl, :ctl_dp_rd_ecc] => :ctl_dp_rd_ecc
  port [:ctl, :ctl_dp_fsr_sel_ld] => :ctl_ctl_dp_fsr_sel_ld
  port [:ctl, :ctl_dp_fsr_sel_fpu] => :ctl_ctl_dp_fsr_sel_fpu
  port [:ctl, :ctl_dp_fsr_sel_old] => :ctl_ctl_dp_fsr_sel_old
  port [:ctl, :ctl_dp_noshift64_frf] => :ctl_dp_noshift64_frf
  port [:ctl, :ctl_dp_shift_frf_right] => :ctl_dp_shift_frf_right
  port [:ctl, :ctl_dp_shift_frf_left] => :ctl_dp_shift_frf_left
  port [:ctl, :ctl_dp_zero_low32_frf] => :ctl_dp_zero_low32_frf
  port [:ctl, :ctl_dp_new_rs1] => :ctl_dp_new_rs1
  port [:ctl, :ctl_dp_sign] => :ctl_ctl_dp_sign
  port [:ctl, :ctl_dp_flip_fpu] => :ctl_dp_flip_fpu
  port [:ctl, :ctl_dp_flip_lsu] => :ctl_dp_flip_lsu
  port [:ctl, :ctl_dp_noflip_fpu] => :ctl_dp_noflip_fpu
  port [:ctl, :ctl_dp_noflip_lsu] => :ctl_dp_noflip_lsu
  port [:ctl, :ctl_frf_write_synd] => :ctl_ctl_frf_write_synd
  port :ifu_tlu_sraddr_d => [:ctl, :ifu_tlu_sraddr_d]
  port :exu_ffu_wsr_inst_e => [:ctl, :exu_ffu_wsr_inst_e]
  port :exu_ffu_gsr_scale_m => [:ctl, :exu_ffu_gsr_scale_m]
  port :exu_ffu_gsr_rnd_m => [:ctl, :exu_ffu_gsr_rnd_m]
  port :exu_ffu_gsr_mask_m => [:ctl, :exu_ffu_gsr_mask_m]
  port :exu_ffu_gsr_align_m => [:ctl, :exu_ffu_gsr_align_m]
  port :dp_ctl_gsr_scale_e => [:ctl, :dp_ctl_gsr_scale_e]
  port :dp_ctl_gsr_mask_e => [:ctl, :dp_ctl_gsr_mask_e]
  port :rclk => [:ctl, :rclk]
  port :short_scan_1 => [:ctl, :si]
  port :se => [:ctl, :se]
  port :grst_l => [:ctl, :grst_l]
  port :arst_l => [:ctl, :arst_l]
  port :mux_drive_disable => [:ctl, :rst_tri_en]
  port :dp_ctl_rs2_sign => [:ctl, :dp_ctl_rs2_sign]
  port :cpx_vld => [:ctl, :cpx_vld]
  port :cpx_fcmp => [:ctl, :cpx_fcmp]
  port :cpx_req => [:ctl, :cpx_req]
  port :cpx_fccval => [:ctl, :cpx_fccval]
  port :cpx_fpexc => [:ctl, :cpx_fpexc]
  port :dp_ctl_fsr_fcc => [:ctl, :dp_ctl_fsr_fcc]
  port :dp_ctl_fsr_rnd => [:ctl, :dp_ctl_fsr_rnd]
  port :dp_ctl_fsr_tem => [:ctl, :dp_ctl_fsr_tem]
  port :dp_ctl_fsr_aexc => [:ctl, :dp_ctl_fsr_aexc]
  port :dp_ctl_fsr_cexc => [:ctl, :dp_ctl_fsr_cexc]
  port :dp_ctl_synd_out_low => [:ctl, :dp_ctl_synd_out_low]
  port :dp_ctl_synd_out_high => [:ctl, :dp_ctl_synd_out_high]
  port :ifu_ffu_fpop1_d => [:ctl, :ifu_ffu_fpop1_d]
  port :ifu_ffu_fpop2_d => [:ctl, :ifu_ffu_fpop2_d]
  port :ifu_ffu_visop_d => [:ctl, :ifu_ffu_visop_d]
  port :ifu_ffu_fpopcode_d => [:ctl, :ifu_ffu_fpopcode_d]
  port :ifu_ffu_frs1_d => [:ctl, :ifu_ffu_frs1_d]
  port :ifu_ffu_frs2_d => [:ctl, :ifu_ffu_frs2_d]
  port :ifu_ffu_frd_d => [:ctl, :ifu_ffu_frd_d]
  port :ifu_ffu_fld_d => [:ctl, :ifu_ffu_fld_d]
  port :ifu_ffu_fst_d => [:ctl, :ifu_ffu_fst_d]
  port :ifu_ffu_ldst_single_d => [:ctl, :ifu_ffu_ldst_single_d]
  port :ifu_ffu_tid_d => [:ctl, :ifu_ffu_tid_d]
  port :ifu_ffu_fcc_num_d => [:ctl, :ifu_ffu_fcc_num_d]
  port :ifu_ffu_mvcnd_m => [:ctl, :ifu_ffu_mvcnd_m]
  port :ifu_ffu_inj_frferr => [:ctl, :ifu_ffu_inj_frferr]
  port :ifu_exu_ecc_mask => [:ctl, :ifu_exu_ecc_mask]
  port :ifu_ffu_ldfsr_d => [:ctl, :ifu_ffu_ldfsr_d]
  port :ifu_ffu_ldxfsr_d => [:ctl, :ifu_ffu_ldxfsr_d]
  port :ifu_ffu_stfsr_d => [:ctl, :ifu_ffu_stfsr_d]
  port :ifu_ffu_quad_op_e => [:ctl, :ifu_ffu_quad_op_e]
  port :ifu_tlu_inst_vld_w => [:ctl, :ifu_tlu_inst_vld_w]
  port :lsu_ffu_flush_pipe_w => [:ctl, :lsu_ffu_flush_pipe_w]
  port :ifu_tlu_flush_w => [:ctl, :ifu_tlu_flush_w]
  port :lsu_ffu_ack => [:ctl, :lsu_ffu_ack]
  port :lsu_ffu_ld_vld => [:ctl, :lsu_ffu_ld_vld]
  port :lsu_ffu_bld_cnt_w => [:ctl, :lsu_ffu_bld_cnt_w]
  port :dp_ctl_ld_fcc => [:ctl, :dp_ctl_ld_fcc]
  port :ifu_exu_nceen_e => [:ctl, :ifu_exu_nceen_e]
  port :ifu_exu_disable_ce_e => [:ctl, :ifu_exu_disable_ce_e]
  port :lsu_ffu_blk_asi_e => [:ctl, :lsu_ffu_blk_asi_e]
  port :exu_ffu_ist_e => [:ctl, :exu_ffu_ist_e]
  port :ifu_tlu_flsh_inst_e => [:ctl, :ifu_tlu_flsh_inst_e]
  port :ifu_lsu_ld_inst_e => [:ctl, :ifu_lsu_ld_inst_e]
  port :lsu_ffu_stb_full0 => [:ctl, :lsu_ffu_stb_full0]
  port :lsu_ffu_stb_full1 => [:ctl, :lsu_ffu_stb_full1]
  port :lsu_ffu_stb_full2 => [:ctl, :lsu_ffu_stb_full2]
  port :lsu_ffu_stb_full3 => [:ctl, :lsu_ffu_stb_full3]
  port :lsu_ffu_st_dtlb_perr_g => [:ctl, :lsu_ffu_st_dtlb_perr_g]

  instance :vis, SparcFfuVis
  port [:vis, :vis_dp_rd_data] => :vis_vis_dp_rd_data
  port :dp_vis_rs1_data => [:vis, :dp_vis_rs1_data]
  port :dp_vis_rs2_data => [:vis, :dp_vis_rs2_data]
  port :ctl_vis_sel_add => [:vis, :ctl_vis_sel_add]
  port :ctl_vis_sel_log => [:vis, :ctl_vis_sel_log]
  port :ctl_vis_sel_align => [:vis, :ctl_vis_sel_align]
  port :ctl_vis_add32 => [:vis, :ctl_vis_add32]
  port :ctl_vis_subtract => [:vis, :ctl_vis_subtract]
  port :ctl_vis_cin => [:vis, :ctl_vis_cin]
  port :ctl_vis_align0 => [:vis, :ctl_vis_align0]
  port :ctl_vis_align2 => [:vis, :ctl_vis_align2]
  port :ctl_vis_align4 => [:vis, :ctl_vis_align4]
  port :ctl_vis_align6 => [:vis, :ctl_vis_align6]
  port :ctl_vis_align_odd => [:vis, :ctl_vis_align_odd]
  port :ctl_vis_log_sel_pass => [:vis, :ctl_vis_log_sel_pass]
  port :ctl_vis_log_sel_nand => [:vis, :ctl_vis_log_sel_nand]
  port :ctl_vis_log_sel_nor => [:vis, :ctl_vis_log_sel_nor]
  port :ctl_vis_log_sel_xor => [:vis, :ctl_vis_log_sel_xor]
  port :ctl_vis_log_invert_rs1 => [:vis, :ctl_vis_log_invert_rs1]
  port :ctl_vis_log_invert_rs2 => [:vis, :ctl_vis_log_invert_rs2]
  port :ctl_vis_log_constant => [:vis, :ctl_vis_log_constant]
  port :ctl_vis_log_pass_const => [:vis, :ctl_vis_log_pass_const]
  port :ctl_vis_log_pass_rs1 => [:vis, :ctl_vis_log_pass_rs1]
  port :ctl_vis_log_pass_rs2 => [:vis, :ctl_vis_log_pass_rs2]

  behavior do
    ffu_exu_rsr_data_m <= cat(
      ffu_exu_rsr_data_hi_m, lit(0, width: 4), ffu_exu_rsr_data_mid_m, lit(0, width: 17),
      ffu_exu_rsr_data_lo_m
    )
    frf_dp_data <= frf_frf_dp_data
    dp_vis_rs1_data <= dp_dp_vis_rs1_data
    dp_vis_rs2_data <= dp_dp_vis_rs2_data
    dp_ctl_rs2_sign <= dp_dp_ctl_rs2_sign
    dp_ctl_fsr_fcc <= dp_dp_ctl_fsr_fcc
    dp_ctl_fsr_rnd <= dp_dp_ctl_fsr_rnd
    dp_ctl_fsr_tem <= dp_dp_ctl_fsr_tem
    dp_ctl_fsr_aexc <= dp_dp_ctl_fsr_aexc
    dp_ctl_fsr_cexc <= dp_dp_ctl_fsr_cexc
    dp_ctl_ld_fcc <= dp_dp_ctl_ld_fcc
    dp_ctl_gsr_mask_e <= dp_dp_ctl_gsr_mask_e
    dp_ctl_gsr_scale_e <= dp_dp_ctl_gsr_scale_e
    dp_ctl_synd_out_low <= dp_dp_ctl_synd_out_low
    dp_ctl_synd_out_high <= dp_dp_ctl_synd_out_high
    ffu_exu_rsr_data_mid_m <= ctl_ffu_exu_rsr_data_mid_m
    ffu_exu_rsr_data_lo_m <= ctl_ffu_exu_rsr_data_lo_m
    ffu_exu_rsr_data_hi_m <= ctl_ffu_exu_rsr_data_hi_m
    ctl_dp_wsr_data_w2 <= ctl_ctl_dp_wsr_data_w2
    ctl_dp_thr_e <= ctl_ctl_dp_thr_e
    ctl_dp_gsr_wsr_w2 <= ctl_ctl_dp_gsr_wsr_w2
    ffu_ifu_cc_vld_w2 <= ctl_ffu_ifu_cc_vld_w2
    ffu_ifu_cc_w2 <= ctl_ffu_ifu_cc_w2
    ffu_ifu_tid_w2 <= ctl_ffu_ifu_tid_w2
    ffu_ifu_err_reg_w2 <= ctl_ffu_ifu_err_reg_w2
    ffu_ifu_err_synd_w2 <= ctl_ffu_ifu_err_synd_w2
    ffu_lsu_blk_st_va_e <= ctl_ffu_lsu_blk_st_va_e
    ffu_tlu_fpu_tid <= ctl_ffu_tlu_fpu_tid
    ctl_frf_wen <= ctl_ctl_frf_wen
    ctl_frf_addr <= ctl_ctl_frf_addr
    ctl_dp_fp_thr <= ctl_ctl_dp_fp_thr
    ctl_dp_fcc_w2 <= ctl_ctl_dp_fcc_w2
    ctl_dp_ftt_w2 <= ctl_ctl_dp_ftt_w2
    ctl_dp_exc_w2 <= ctl_ctl_dp_exc_w2
    ctl_dp_fsr_sel_ld <= ctl_ctl_dp_fsr_sel_ld
    ctl_dp_fsr_sel_fpu <= ctl_ctl_dp_fsr_sel_fpu
    ctl_dp_fsr_sel_old <= ctl_ctl_dp_fsr_sel_old
    ctl_dp_sign <= ctl_ctl_dp_sign
    vis_dp_rd_data <= vis_vis_dp_rd_data
    dp_frf_data_31_0 <= dp_dp_frf_data[31..0]
    dp_frf_data_38_32 <= ctl_ctl_frf_write_synd[6..0]
    dp_frf_data_70_39 <= dp_dp_frf_data[63..32]
    dp_frf_data_77_71 <= ctl_ctl_frf_write_synd[13..7]
    dp_frf_data <= cat(dp_frf_data_77_71, dp_frf_data_70_39, dp_frf_data_38_32, dp_frf_data_31_0)
    ffu_lsu_data <= cat(ctl_ffu_lsu_data, dp_ffu_lsu_data)
  end
end
