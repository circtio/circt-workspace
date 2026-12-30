# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_mactl.v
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

# design/sys/iop/sparc/spu/rtl/spu_mactl.v:31 (fixed configuration)
class SpuMactl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_mactl"
  end

  output :spu_mactl_iss_pulse
  output :spu_mactl_mpa_wen
  output :spu_mactl_maaddr_wen
  output :spu_mactl_manp_wen
  output :spu_mactl_ldop
  output :spu_mactl_stop
  output :spu_mactl_mulop
  output :spu_mactl_redop
  output :spu_mactl_expop
  output :spu_mactl_memmxsel_l, width: 3
  output :spu_mactl_memeve_wen
  output :spu_mactl_memodd_wen
  output :spu_mactl_mamem_ren
  output :spu_mactl_mamem_wen
  output :spu_mactl_iss_pulse_dly
  output :spu_mactl_ldxa_data_w_sel_l, width: 4
  output :spu_mactl_ldxa_data_w_select
  output :spu_mactl_mpa_sel
  output :spu_mactl_madp_parflop_wen
  output :spu_lsu_ldxa_data_vld_w2
  output :spu_lsu_ldxa_tid_w2, width: 2
  output :spu_lsu_stxa_ack
  output :spu_lsu_stxa_ack_tid, width: 2
  output :spu_mactl_ldxa_mactl_reg, width: 14
  output :spu_mactl_force_perr
  output :spu_ifu_ttype_w2
  output :spu_ifu_ttype_vld_w2
  output :spu_ifu_ttype_tid_w, width: 2
  output :spu_tlu_rsrv_illgl_m
  output :spu_ifu_corr_err_w2
  output :spu_ifu_unc_err_w
  output :spu_lsu_unc_error_w
  output :spu_ifu_mamem_err_w
  output :spu_ifu_int_w2
  output :spu_lsu_ldxa_illgl_va_w2
  output :spu_mactl_streq
  output :spu_mactl_ctl_reset
  output :spu_mactl_mem_reset_l
  output :spu_mactl_ma_kill_op
  output :spu_mactl_stxa_force_abort
  output :spu_mactl_mactl_len, width: 6
  output :spu_mactl_uncerr_rst
  output :spu_mactl_iss_pulse_pre
  output :spu_mactl_pcx_wen
  output :spu_mactl_pcx_7170_sel
  output :spu_mactl_perr_set
  input :spu_mast_streq
  input :lsu_spu_stb_empty, width: 4
  input :spu_maaddr_maaddr_0
  input :spu_maaddr_mpa_3
  input :spu_mald_memwen
  input :spu_mamul_memwen
  input :spu_mamul_memren
  input :spu_maaeqb_memwen
  input :spu_maaeqb_memren
  input :spu_mared_memren
  input :spu_mared_memwen
  input :spu_mast_memren
  input :lsu_spu_early_flush_g
  input :tlu_spu_flush_w
  input :ifu_spu_flush_w
  input :ifu_spu_inst_vld_w
  input :lsu_spu_asi_state_e, width: 8
  input :ifu_lsu_ld_inst_e
  input :ifu_lsu_st_inst_e
  input :ifu_lsu_alt_space_e
  input :ifu_tlu_thrid_e, width: 2
  input :exu_lsu_ldst_va_e, width: 8
  input :spu_mald_done_set
  input :spu_mast_done_set
  input :spu_mared_done_set
  input :spu_maexp_done_set
  input :spu_maexp_memren
  input :spu_maaddr_nooddwr_on_leneq1
  input :spu_mared_not_idle
  input :spu_mamul_oprnd2_bypass
  input :spu_madp_perr
  input :ma_ctl_reg_data, width: 14
  input :ifu_spu_trap_ack
  input :spu_mactl_rsrv_data_e, width: 3
  input :spu_maaddr_len_cntr, width: 6
  input :spu_wen_ma_unc_err
  input :spu_wen_ma_cor_err
  input :ifu_spu_nceen, width: 4
  input :lsu_spu_ldst_ack
  input :mux_drive_disable
  input :se
  input :grst_l
  input :arst_l
  input :rclk

  wire :spu_mactl_ldxa_tid_g2, width: 2
  wire :spu_mactl_ldxa_tid_w, width: 2
  wire :spu_mactl_clr_busy_bit
  wire :spu_mactl_busy_bit_wen
  wire :spu_mactl_busy_bit_wrdata
  wire :clr_busy_bit_when_masync
  wire :spu_mactl_mactl_wen
  wire :ma_op_done
  wire :spu_mactl_rsrv_done_set
  wire :spu_mactl_rsrv_wrdetect_m
  wire :spu_mactl_perr_set_int
  wire :spu_mactl_disable_stxa_ack_g2
  wire :wait_4stb_tobecome_empty
  wire :waiting_4stb_tobecome_empty
  wire :spu_lsu_stxa_ack_q_buf
  wire :wait4_trap_ack_set
  wire :spu_mactl_nceen_4int
  wire :spu_ifu_mamem_unc_w2
  wire :spu_mactl_ctl_rst_l
  wire :spu_mactl_ctl_rst_local
  wire :spu_mactl_stxa_2ctl_reg
  wire :stxa_2ctl_reg
  wire :ma_op_complete
  wire :spu_mactl_done
  wire :ma_op_complete_mask
  wire :spu_thrid_m, width: 2
  wire :spu_thrid_g, width: 2
  wire :spu_thrid_g2, width: 2
  wire :wait4_trap_ack_stxa2ctl
  wire :state_reset
  wire :nxt_state_00
  wire :cur_state_00
  wire :nxt_state_01
  wire :cur_state_01
  wire :nxt_state_10
  wire :cur_state_10
  wire :nxt_state_11
  wire :cur_state_11
  wire :tr2state01_frm_state00
  wire :tr2state01_frm_state10
  wire :tr2state10_frm_state11
  wire :tr2state10_frm_state10
  wire :tr2state10_frm_state00
  wire :tr2state11_frm_state01
  wire :tr2state11_frm_state11
  wire :spu_mactl_mactl_iss_mxsel
  wire :spu_mactl_mactl_wen_a_reg
  wire :tr2state01_frm_state00_q
  wire :tr2state01_frm_state00_qq
  wire :tr2state01_frm_state10_q
  wire :tr2state01_frm_state10_qq
  wire :spu_mactl_mactl_reg, width: 14
  wire :spu_mactl_young_ctlreg_data, width: 14
  wire :spu_mactl_ctlreg_data_mxout, width: 14
  wire :young_ctlreg_issue_tid, width: 2
  wire :ctlreg_tid_4cmp_2ldxa_tid, width: 2
  wire :ldxa_tid_match_ctlreg_tid_g2
  wire :spu_mactl_busy_bit
  wire :spu_mactl_int_set
  wire :spu_mactl_len_cntr_mx, width: 6
  wire :allow_stxaack_waiting4trapack_pulse
  wire :spu_thrid_decode_tid0
  wire :spu_thrid_decode_tid1
  wire :spu_thrid_decode_tid2
  wire :spu_thrid_decode_tid3
  wire :stb_isempty
  wire :wait_4stb_empty_wen
  wire :wait_4stb_empty_rst
  wire :waiting_4stb_empty_set
  wire :young_thrid_decode_tid0
  wire :young_thrid_decode_tid1
  wire :young_thrid_decode_tid2
  wire :young_thrid_decode_tid3
  wire :stb_hasbecome_empty_while_instate10
  wire :allow_stxa_ack_while_instate10
  wire :delayed_allow_stxa_ack
  wire :delayed_allow_stxa_ack_pre
  wire :waiting_4stb_empty_set_dly
  wire :waiting_4stb_empty_set_dly2
  wire :delayed_allow_stxa_ack_pre_qual
  wire :allow_stxaack_waiting4trapack
  wire :allow_stxaack_waiting4trapack_q
  wire :spu_mactl_streq_set
  wire :spu_mactl_pcx_7170_sel_pre
  wire :clr_busy_bit_when_maint
  wire :done_set_pulse_q
  wire :spu_mactl_ttype_vld
  wire :spu_mactl_ttype_vld_dly
  wire :spu_mactl_ttype
  wire :ctl_tid_decode0
  wire :ctl_tid_decode1
  wire :ctl_tid_decode2
  wire :ctl_tid_decode3
  wire :wait4_trap_ack_rst
  wire :spu_ldst_va_m, width: 8
  wire :spu_ldst_va_m_buf, width: 8
  wire :spu_ldst_va_g, width: 8
  wire :spu_mactl_mactl_va_vld_g
  wire :spu_mactl_masync_va_vld_g
  wire :spu_mactl_mpa_va_vld_g
  wire :spu_mactl_maaddr_va_vld_g
  wire :spu_mactl_manp_va_vld_g
  wire :spu_mactl_mactl_va_vld_m
  wire :spu_mactl_ma_va_vld_g
  wire :spu_mactl_illgl_va_g
  wire :spu_mactl_masync_va_vld_g2
  wire :spu_mactl_mpa_va_vld_g2
  wire :spu_mactl_maaddr_va_vld_g2
  wire :spu_mactl_manp_va_vld_g2
  wire :spu_mactl_mactl_va_vld_g2
  wire :spu_mactl_illgl_va_g2
  wire :spu_ld_inst_m
  wire :spu_st_inst_m
  wire :spu_alt_space_m
  wire :spu_mactl_asi_is_40_m
  wire :spu_mactl_asi_is_40_m_buf
  wire :spu_mactl_asi_is_40_e
  wire :spu_mactl_mactl_wen_m_prequal
  wire :spu_mactl_mactl_wen_m
  wire :spu_mactl_mactl_wen_g
  wire :spu_mactl_mactl_wen_vld_g
  wire :spu_mactl_mactl_wen_vld_g2
  wire :spu_mactl_asi40_alt_st_m
  wire :spu_mactl_asi40_alt_ld_m
  wire :spu_mactl_asi40_alt_st_g
  wire :spu_mactl_asi40_alt_ld_g
  wire :spu_mactl_asi40_alt_st_vld_g
  wire :spu_mactl_asi40_alt_ld_vld_g
  wire :spu_mactl_asi40_alt_st_vld_g2
  wire :spu_mactl_asi40_alt_ld_vld_g2
  wire :all_flush
  wire :spu_mactl_flush_g2
  wire :spu_mactl_st_asi_vld
  wire :spu_mactl_ld_asi_vld
  wire :spu_mactl_st_asi_vld_local
  wire :spu_mactl_ld_asi_vld_local
  wire :spu_mactl_illgl_va_vld_g2
  wire :spu_lsu_stxa_ack_g2
  wire :disable_stxa_ack_4b2b_same_tid
  wire :spu_lsu_stxa_ack_g2_prequal
  wire :spu_lsu_stxa_ack_tid_g3, width: 2
  wire :g2_g3_tids_match
  wire :masync_set
  wire :spu_mactl_masync_ldxa
  wire :spu_mactl_masync_ldxa_sel
  wire :spu_mactl_masync_ldxa_sel_pre
  wire :spu_mactl_masync_ldxa_qual
  wire :spu_mactl_masync_ldxa_rst
  wire :masync_tid, width: 2
  wire :ldxa_2masync_tid_notmatch_ctlreg_tid
  wire :spu_mactl_rst_done_set
  wire :spu_mactl_mask_done_set_4abort
  wire :spu_mactl_ldxa_mpa_maaddr_manp_mactl
  wire :spu_mactl_masync_ldxa_set
  wire :masync_pulse_q
  wire :spu_mactl_mpa_ldxa_g2
  wire :spu_mactl_maaddr_ldxa_g2
  wire :spu_mactl_manp_ldxa_g2
  wire :spu_mactl_mactl_ldxa_g2
  wire :spu_mactl_ldxa_data_vld_g2
  wire :illgl_va_vld_or_drop_ldxa2masync
  wire :spu_mactl_ldxa_data_vld_qual
  wire :spu_mactl_illgl_va_vld_w
  wire :spu_mactl_ldxa_data_vld_qual_w
  wire :spu_mactl_ldxa_data_vld_w
  wire :spu_mactl_perr_rst
  wire :spu_mactl_ldxa_data_g2_sel, width: 4
  wire :spu_mactl_ldxa_data_g2_select
  wire :spu_mactl_ldxa_data_w_sel, width: 4
  wire :spu_mactl_ldxa_data_w_sel_s, width: 4
  wire :spu_mactl_op_field_e, width: 3
  wire :spu_mactl_rsrv_wrdetect_e
  wire :spu_mactl_rsrv_wrdetect_noqual_m
  wire :spu_mactl_rsrv_done_wen
  wire :spu_mactl_rsrv_done_rst
  wire :spu_mactl_rsrv_wrdetect_m2
  wire :spu_mactl_rsrv_wrdetect_m3
  wire :ifu_spu_inst_vld_w2
  wire :maop_vld_set
  wire :maop_vld_rst
  wire :maop_vld_wen
  wire :maop_vld_set_q
  wire :spu_madp_mactl_op, width: 3
  wire :spu_mactl_ldop_pre
  wire :spu_mactl_stop_pre
  wire :spu_mactl_mulop_pre
  wire :spu_mactl_redop_pre
  wire :spu_mactl_expop_pre
  wire :spu_mactl_memwen
  wire :spu_mactl_memren
  wire :mem_swap
  wire :spu_mactl_memmxsel, width: 3
  wire :spu_mactl_mamem_ren_dly1
  wire :spu_mactl_mamem_ren_dly2
  wire :spu_mactl_perr_wen
  wire :spu_mactl_perr_kill_op
  wire :ldxa_tid_decode0
  wire :ldxa_tid_decode1
  wire :ldxa_tid_decode2
  wire :ldxa_tid_decode3
  wire :spu_mactl_nceen_w
  wire :spu_ifu_corr_err_w
  wire :spu_ifu_int_set
  wire :spu_ifu_mamem_unc_w
  wire :ma_enc_rst_si
  wire :state_00_ff_si
  wire :state_01_ff_si
  wire :state_10_ff_si
  wire :state_11_ff_si
  wire :tr2state01_frm_state00_dly_ff_din, width: 2
  wire :tr2state01_frm_state00_dly_ff_q, width: 2
  wire :tr2state01_frm_state00_dly_ff_si, width: 2
  wire :tr2state01_frm_state10_dly_ff_din, width: 2
  wire :tr2state01_frm_state10_dly_ff_q, width: 2
  wire :tr2state01_frm_state10_dly_ff_si, width: 2
  wire :young_ctl_reg_ff_din, width: 16
  wire :young_ctl_reg_ff_q, width: 16
  wire :young_ctl_reg_ff_si, width: 16
  wire :busy_bit_mx_in1
  wire :busy_bit_mx_sel1
  wire :ctl_reg_busybit_ff_rst
  wire :ctl_reg_busybit_ff_q
  wire :ctl_reg_busybit_ff_si
  wire :mactl_reg_ff_din, width: 7
  wire :mactl_reg_ff_q, width: 7
  wire :mactl_reg_ff_si, width: 7
  wire :mactl_reg_len_ff_en
  wire :mactl_reg_len_ff_q, width: 6
  wire :mactl_reg_len_ff_si, width: 6
  wire :wait_4stb_empty_ff_din
  wire :wait_4stb_empty_ff_rst
  wire :wait_4stb_empty_ff_si
  wire :waiting_4stb_empty_set_dly_ff_si
  wire :waiting_4stb_empty_set_dly2_ff_si
  wire :delayed_allow_stxa_ack_pre_ff_si
  wire :allow_stxaack_waiting4trapack_ff_si
  wire :spu_mactl_streq_ff_din
  wire :spu_mactl_streq_ff_rst
  wire :spu_mactl_streq_ff_si
  wire :spu_mactl_pcx_7170_sel_ff_si
  wire :spu_mactl_pcx_wen_ff_si
  wire :doneset_pulse_ff_si
  wire :ma_ttype_vld_ff_si
  wire :spu_ifu_ttype_ff_din, width: 2
  wire :spu_ifu_ttype_ff_q, width: 2
  wire :spu_ifu_ttype_ff_si, width: 2
  wire :wait4_trap_ack_ff_din
  wire :wait4_trap_ack_ff_rst
  wire :wait4_trap_ack_ff_si
  wire :spu_mactl_mactl_va_vld_m_ff_si
  wire :mactl_va_vld_g2_ff_din, width: 6
  wire :mactl_va_vld_g2_ff_q, width: 6
  wire :mactl_va_vld_g2_ff_si, width: 6
  wire :ifu_spu_pipe_ff_din, width: 13
  wire :ifu_spu_pipe_ff_q, width: 13
  wire :ifu_spu_pipe_ff_si, width: 13
  wire :spu_mactl_mactl_ack_ff_si
  wire :spu_mactl_mactl_wen_vld_g_ff_si
  wire :spu_pipe_ff_din, width: 10
  wire :spu_pipe_ff_q, width: 10
  wire :spu_pipe_ff_si, width: 10
  wire :tid_g2_ff_q, width: 2
  wire :tid_g2_ff_si, width: 2
  wire :spu_mactl_asi_is_40_e_ff_din, width: 2
  wire :spu_mactl_asi_is_40_e_ff_q, width: 2
  wire :spu_mactl_asi_is_40_e_ff_si, width: 2
  wire :vld_ldst_alt_asi40_ff_din, width: 2
  wire :vld_ldst_alt_asi40_ff_q, width: 2
  wire :vld_ldst_alt_asi40_ff_si, width: 2
  wire :vld_ldst_alt_asi40_g2_ff_din, width: 2
  wire :vld_ldst_alt_asi40_g2_ff_q, width: 2
  wire :vld_ldst_alt_asi40_g2_ff_si, width: 2
  wire :flush_ff_si
  wire :stxa_ack_g2_ff_si
  wire :stxa_ack_tid_g2_ff_q, width: 2
  wire :stxa_ack_tid_g2_ff_si, width: 2
  wire :masync_ff_din, width: 3
  wire :masync_ff_q, width: 3
  wire :masync_ff_si, width: 3
  wire :spu_mactl_rst_done_ff_din
  wire :spu_mactl_rst_done_ff_si
  wire :masync_pulse_ff_si
  wire :spu_mactl_ldxa_data_vld_qual_ff_si
  wire :ldxa_tid_vld_ff_din, width: 4
  wire :ldxa_tid_vld_ff_q, width: 4
  wire :ldxa_tid_vld_ff_si, width: 4
  wire :ldxa_data_sel_ff_din, width: 5
  wire :ldxa_data_sel_ff_q, width: 5
  wire :ldxa_data_sel_ff_si, width: 5
  wire :spu_mactl_rsrv_wrdetect_e_ff_si
  wire :spu_mactl_rsrv_done_ff_din
  wire :spu_mactl_rsrv_done_ff_si
  wire :spu_mactl_rsrv_wrdetect_m_ff_si
  wire :spu_mactl_rsrv_wrdetect_m2_ff_si
  wire :ifu_spu_inst_vld_w_dff_si
  wire :maop_vld_ff_din
  wire :maop_vld_ff_si
  wire :iss_pulse_ff_si
  wire :iss_pulse_dly_ff_si
  wire :ldop_ff_si
  wire :stop_ff_si
  wire :mulop_ff_si
  wire :redop_ff_si
  wire :expop_ff_si
  wire :dly_ren_ff_din, width: 2
  wire :dly_ren_ff_q, width: 2
  wire :dly_ren_ff_si, width: 2
  wire :perr_ff_din
  wire :perr_ff_rst
  wire :perr_ff_si
  wire :perr_dly_ff_si
  wire :spu_ifu_corr_err_w2_ff_si
  wire :spu_ifu_int_w2_ff_si
  wire :spu_ifu_mamem_unc_ff_si
  wire :spu_mactl_ldxa_data_g2_sel_1_1
  wire :spu_mactl_ldxa_data_g2_sel_2_2
  wire :spu_mactl_ldxa_data_g2_sel_3_3
  wire :spu_mactl_ldxa_data_w_sel_s_0_0
  wire :spu_mactl_ldxa_data_w_sel_s_1_1
  wire :spu_mactl_ldxa_data_w_sel_s_2_2
  wire :spu_mactl_ldxa_data_w_sel_s_3_3
  wire :spu_mactl_memmxsel_0_0
  wire :spu_mactl_memmxsel_1_1
  wire :spu_mactl_memmxsel_2_2
  wire :spu_mactl_mactl_reg_9_6, width: 4
  wire :spu_mactl_mactl_reg_13_11, width: 3

  instance :ma_enc_rst, DffrlAsync, SIZE: 1
  port :grst_l => [:ma_enc_rst, :din]
  port :rclk => [:ma_enc_rst, :clk]
  port :arst_l => [:ma_enc_rst, :rst_l]
  port [:ma_enc_rst, :q] => :spu_mactl_ctl_rst_l
  port :se => [:ma_enc_rst, :se]
  port :ma_enc_rst_si => [:ma_enc_rst, :si]

  instance :state_00_ff, DffS0, SIZE: 1
  port :nxt_state_00 => [:state_00_ff, :din]
  port :rclk => [:state_00_ff, :clk]
  port [:state_00_ff, :q] => :cur_state_00
  port :se => [:state_00_ff, :se]
  port :state_00_ff_si => [:state_00_ff, :si]

  instance :state_01_ff, DffrS246, SIZE: 1
  port :nxt_state_01 => [:state_01_ff, :din]
  port :rclk => [:state_01_ff, :clk]
  port :state_reset => [:state_01_ff, :rst]
  port [:state_01_ff, :q] => :cur_state_01
  port :se => [:state_01_ff, :se]
  port :state_01_ff_si => [:state_01_ff, :si]

  instance :state_10_ff, DffrS246, SIZE: 1
  port :nxt_state_10 => [:state_10_ff, :din]
  port :rclk => [:state_10_ff, :clk]
  port :state_reset => [:state_10_ff, :rst]
  port [:state_10_ff, :q] => :cur_state_10
  port :se => [:state_10_ff, :se]
  port :state_10_ff_si => [:state_10_ff, :si]

  instance :state_11_ff, DffrS246, SIZE: 1
  port :nxt_state_11 => [:state_11_ff, :din]
  port :rclk => [:state_11_ff, :clk]
  port :state_reset => [:state_11_ff, :rst]
  port [:state_11_ff, :q] => :cur_state_11
  port :se => [:state_11_ff, :se]
  port :state_11_ff_si => [:state_11_ff, :si]

  instance :tr2state01_frm_state00_dly_ff, DffS76, SIZE: 2
  port :tr2state01_frm_state00_dly_ff_din => [:tr2state01_frm_state00_dly_ff, :din]
  port :rclk => [:tr2state01_frm_state00_dly_ff, :clk]
  port [:tr2state01_frm_state00_dly_ff, :q] => :tr2state01_frm_state00_dly_ff_q
  port :se => [:tr2state01_frm_state00_dly_ff, :se]
  port :tr2state01_frm_state00_dly_ff_si => [:tr2state01_frm_state00_dly_ff, :si]

  instance :tr2state01_frm_state10_dly_ff, DffS76, SIZE: 2
  port :tr2state01_frm_state10_dly_ff_din => [:tr2state01_frm_state10_dly_ff, :din]
  port :rclk => [:tr2state01_frm_state10_dly_ff, :clk]
  port [:tr2state01_frm_state10_dly_ff, :q] => :tr2state01_frm_state10_dly_ff_q
  port :se => [:tr2state01_frm_state10_dly_ff, :se]
  port :tr2state01_frm_state10_dly_ff_si => [:tr2state01_frm_state10_dly_ff, :si]

  instance :young_ctl_reg_ff, DffreS448, SIZE: 16
  port :young_ctl_reg_ff_din => [:young_ctl_reg_ff, :din]
  port :spu_mactl_ctl_rst_local => [:young_ctl_reg_ff, :rst]
  port :spu_mactl_mactl_wen_a_reg => [:young_ctl_reg_ff, :en]
  port :rclk => [:young_ctl_reg_ff, :clk]
  port [:young_ctl_reg_ff, :q] => :young_ctl_reg_ff_q
  port :se => [:young_ctl_reg_ff, :se]
  port :young_ctl_reg_ff_si => [:young_ctl_reg_ff, :si]

  instance :busy_bit_mx, Mux2ds77, SIZE: 1
  port [:busy_bit_mx, :dout] => :spu_mactl_busy_bit
  port :spu_mactl_busy_bit_wrdata => [:busy_bit_mx, :in0]
  port :busy_bit_mx_in1 => [:busy_bit_mx, :in1]
  port :spu_mactl_busy_bit_wen => [:busy_bit_mx, :sel0]
  port :busy_bit_mx_sel1 => [:busy_bit_mx, :sel1]

  instance :ctl_reg_busybit_ff, DffreS107, SIZE: 1
  port :spu_mactl_busy_bit => [:ctl_reg_busybit_ff, :din]
  port :ctl_reg_busybit_ff_rst => [:ctl_reg_busybit_ff, :rst]
  port :spu_mactl_busy_bit_wen => [:ctl_reg_busybit_ff, :en]
  port :rclk => [:ctl_reg_busybit_ff, :clk]
  port [:ctl_reg_busybit_ff, :q] => :ctl_reg_busybit_ff_q
  port :se => [:ctl_reg_busybit_ff, :se]
  port :ctl_reg_busybit_ff_si => [:ctl_reg_busybit_ff, :si]

  instance :mactl_reg_ff, DffreS106, SIZE: 7
  port :mactl_reg_ff_din => [:mactl_reg_ff, :din]
  port :spu_mactl_ctl_rst_local => [:mactl_reg_ff, :rst]
  port :spu_mactl_mactl_wen => [:mactl_reg_ff, :en]
  port :rclk => [:mactl_reg_ff, :clk]
  port [:mactl_reg_ff, :q] => :mactl_reg_ff_q
  port :se => [:mactl_reg_ff, :se]
  port :mactl_reg_ff_si => [:mactl_reg_ff, :si]

  instance :mactl_reg_len_ff, DffreS295, SIZE: 6
  port :spu_mactl_len_cntr_mx => [:mactl_reg_len_ff, :din]
  port :spu_mactl_ctl_rst_local => [:mactl_reg_len_ff, :rst]
  port :mactl_reg_len_ff_en => [:mactl_reg_len_ff, :en]
  port :rclk => [:mactl_reg_len_ff, :clk]
  port [:mactl_reg_len_ff, :q] => :mactl_reg_len_ff_q
  port :se => [:mactl_reg_len_ff, :se]
  port :mactl_reg_len_ff_si => [:mactl_reg_len_ff, :si]

  instance :wait_4stb_empty_ff, DffreS107, SIZE: 1
  port :wait_4stb_empty_ff_din => [:wait_4stb_empty_ff, :din]
  port :wait_4stb_empty_ff_rst => [:wait_4stb_empty_ff, :rst]
  port :wait_4stb_empty_wen => [:wait_4stb_empty_ff, :en]
  port :rclk => [:wait_4stb_empty_ff, :clk]
  port [:wait_4stb_empty_ff, :q] => :waiting_4stb_empty_set
  port :se => [:wait_4stb_empty_ff, :se]
  port :wait_4stb_empty_ff_si => [:wait_4stb_empty_ff, :si]

  instance :waiting_4stb_empty_set_dly_ff, DffS0, SIZE: 1
  port :waiting_4stb_empty_set => [:waiting_4stb_empty_set_dly_ff, :din]
  port :rclk => [:waiting_4stb_empty_set_dly_ff, :clk]
  port [:waiting_4stb_empty_set_dly_ff, :q] => :waiting_4stb_empty_set_dly
  port :se => [:waiting_4stb_empty_set_dly_ff, :se]
  port :waiting_4stb_empty_set_dly_ff_si => [:waiting_4stb_empty_set_dly_ff, :si]

  instance :waiting_4stb_empty_set_dly2_ff, DffS0, SIZE: 1
  port :waiting_4stb_empty_set_dly => [:waiting_4stb_empty_set_dly2_ff, :din]
  port :rclk => [:waiting_4stb_empty_set_dly2_ff, :clk]
  port [:waiting_4stb_empty_set_dly2_ff, :q] => :waiting_4stb_empty_set_dly2
  port :se => [:waiting_4stb_empty_set_dly2_ff, :se]
  port :waiting_4stb_empty_set_dly2_ff_si => [:waiting_4stb_empty_set_dly2_ff, :si]

  instance :delayed_allow_stxa_ack_pre_ff, DffrS246, SIZE: 1
  port :delayed_allow_stxa_ack_pre_qual => [:delayed_allow_stxa_ack_pre_ff, :din]
  port :rclk => [:delayed_allow_stxa_ack_pre_ff, :clk]
  port :spu_mactl_ctl_rst_local => [:delayed_allow_stxa_ack_pre_ff, :rst]
  port [:delayed_allow_stxa_ack_pre_ff, :q] => :delayed_allow_stxa_ack
  port :se => [:delayed_allow_stxa_ack_pre_ff, :se]
  port :delayed_allow_stxa_ack_pre_ff_si => [:delayed_allow_stxa_ack_pre_ff, :si]

  instance :allow_stxaack_waiting4trapack_ff, DffS0, SIZE: 1
  port :allow_stxaack_waiting4trapack => [:allow_stxaack_waiting4trapack_ff, :din]
  port :rclk => [:allow_stxaack_waiting4trapack_ff, :clk]
  port [:allow_stxaack_waiting4trapack_ff, :q] => :allow_stxaack_waiting4trapack_q
  port :se => [:allow_stxaack_waiting4trapack_ff, :se]
  port :allow_stxaack_waiting4trapack_ff_si => [:allow_stxaack_waiting4trapack_ff, :si]

  instance :spu_mactl_streq_ff, DffreS107, SIZE: 1
  port :spu_mactl_streq_ff_din => [:spu_mactl_streq_ff, :din]
  port :spu_mactl_streq_ff_rst => [:spu_mactl_streq_ff, :rst]
  port :spu_mast_streq => [:spu_mactl_streq_ff, :en]
  port :rclk => [:spu_mactl_streq_ff, :clk]
  port [:spu_mactl_streq_ff, :q] => :spu_mactl_streq_set
  port :se => [:spu_mactl_streq_ff, :se]
  port :spu_mactl_streq_ff_si => [:spu_mactl_streq_ff, :si]

  instance :spu_mactl_pcx_7170_sel_ff, DffS0, SIZE: 1
  port :spu_mactl_pcx_7170_sel_pre => [:spu_mactl_pcx_7170_sel_ff, :din]
  port :rclk => [:spu_mactl_pcx_7170_sel_ff, :clk]
  port [:spu_mactl_pcx_7170_sel_ff, :q] => :spu_mactl_pcx_7170_sel
  port :se => [:spu_mactl_pcx_7170_sel_ff, :se]
  port :spu_mactl_pcx_7170_sel_ff_si => [:spu_mactl_pcx_7170_sel_ff, :si]

  instance :spu_mactl_pcx_wen_ff, DffS0, SIZE: 1
  port :spu_mactl_pcx_7170_sel_pre => [:spu_mactl_pcx_wen_ff, :din]
  port :rclk => [:spu_mactl_pcx_wen_ff, :clk]
  port [:spu_mactl_pcx_wen_ff, :q] => :spu_mactl_pcx_wen
  port :se => [:spu_mactl_pcx_wen_ff, :se]
  port :spu_mactl_pcx_wen_ff_si => [:spu_mactl_pcx_wen_ff, :si]

  instance :doneset_pulse_ff, DffS0, SIZE: 1
  port :ma_op_done => [:doneset_pulse_ff, :din]
  port :rclk => [:doneset_pulse_ff, :clk]
  port [:doneset_pulse_ff, :q] => :done_set_pulse_q
  port :se => [:doneset_pulse_ff, :se]
  port :doneset_pulse_ff_si => [:doneset_pulse_ff, :si]

  instance :ma_ttype_vld_ff, DffS0, SIZE: 1
  port :spu_mactl_ttype_vld => [:ma_ttype_vld_ff, :din]
  port :rclk => [:ma_ttype_vld_ff, :clk]
  port [:ma_ttype_vld_ff, :q] => :spu_mactl_ttype_vld_dly
  port :se => [:ma_ttype_vld_ff, :se]
  port :ma_ttype_vld_ff_si => [:ma_ttype_vld_ff, :si]

  instance :spu_ifu_ttype_ff, DffS76, SIZE: 2
  port :spu_ifu_ttype_ff_din => [:spu_ifu_ttype_ff, :din]
  port :rclk => [:spu_ifu_ttype_ff, :clk]
  port [:spu_ifu_ttype_ff, :q] => :spu_ifu_ttype_ff_q
  port :se => [:spu_ifu_ttype_ff, :se]
  port :spu_ifu_ttype_ff_si => [:spu_ifu_ttype_ff, :si]

  instance :wait4_trap_ack_ff, DffreS107, SIZE: 1
  port :wait4_trap_ack_ff_din => [:wait4_trap_ack_ff, :din]
  port :wait4_trap_ack_ff_rst => [:wait4_trap_ack_ff, :rst]
  port :spu_mactl_ttype_vld => [:wait4_trap_ack_ff, :en]
  port :rclk => [:wait4_trap_ack_ff, :clk]
  port [:wait4_trap_ack_ff, :q] => :wait4_trap_ack_set
  port :se => [:wait4_trap_ack_ff, :se]
  port :wait4_trap_ack_ff_si => [:wait4_trap_ack_ff, :si]

  instance :spu_mactl_mactl_va_vld_m_ff, DffS0, SIZE: 1
  port :spu_mactl_mactl_va_vld_m => [:spu_mactl_mactl_va_vld_m_ff, :din]
  port :rclk => [:spu_mactl_mactl_va_vld_m_ff, :clk]
  port [:spu_mactl_mactl_va_vld_m_ff, :q] => :spu_mactl_mactl_va_vld_g
  port :se => [:spu_mactl_mactl_va_vld_m_ff, :se]
  port :spu_mactl_mactl_va_vld_m_ff_si => [:spu_mactl_mactl_va_vld_m_ff, :si]

  instance :mactl_va_vld_g2_ff, DffS98, SIZE: 6
  port :mactl_va_vld_g2_ff_din => [:mactl_va_vld_g2_ff, :din]
  port :rclk => [:mactl_va_vld_g2_ff, :clk]
  port [:mactl_va_vld_g2_ff, :q] => :mactl_va_vld_g2_ff_q
  port :se => [:mactl_va_vld_g2_ff, :se]
  port :mactl_va_vld_g2_ff_si => [:mactl_va_vld_g2_ff, :si]

  instance :ifu_spu_pipe_ff, DffS7, SIZE: 13
  port :ifu_spu_pipe_ff_din => [:ifu_spu_pipe_ff, :din]
  port :rclk => [:ifu_spu_pipe_ff, :clk]
  port [:ifu_spu_pipe_ff, :q] => :ifu_spu_pipe_ff_q
  port :se => [:ifu_spu_pipe_ff, :se]
  port :ifu_spu_pipe_ff_si => [:ifu_spu_pipe_ff, :si]

  instance :spu_mactl_mactl_ack_ff, DffS0, SIZE: 1
  port :spu_mactl_mactl_wen_m => [:spu_mactl_mactl_ack_ff, :din]
  port :rclk => [:spu_mactl_mactl_ack_ff, :clk]
  port [:spu_mactl_mactl_ack_ff, :q] => :spu_mactl_mactl_wen_g
  port :se => [:spu_mactl_mactl_ack_ff, :se]
  port :spu_mactl_mactl_ack_ff_si => [:spu_mactl_mactl_ack_ff, :si]

  instance :spu_mactl_mactl_wen_vld_g_ff, DffS0, SIZE: 1
  port :spu_mactl_mactl_wen_vld_g => [:spu_mactl_mactl_wen_vld_g_ff, :din]
  port :rclk => [:spu_mactl_mactl_wen_vld_g_ff, :clk]
  port [:spu_mactl_mactl_wen_vld_g_ff, :q] => :spu_mactl_mactl_wen_vld_g2
  port :se => [:spu_mactl_mactl_wen_vld_g_ff, :se]
  port :spu_mactl_mactl_wen_vld_g_ff_si => [:spu_mactl_mactl_wen_vld_g_ff, :si]

  instance :spu_pipe_ff, DffS80, SIZE: 10
  port :spu_pipe_ff_din => [:spu_pipe_ff, :din]
  port :rclk => [:spu_pipe_ff, :clk]
  port [:spu_pipe_ff, :q] => :spu_pipe_ff_q
  port :se => [:spu_pipe_ff, :se]
  port :spu_pipe_ff_si => [:spu_pipe_ff, :si]

  instance :tid_g2_ff, DffS76, SIZE: 2
  port :spu_thrid_g => [:tid_g2_ff, :din]
  port :rclk => [:tid_g2_ff, :clk]
  port [:tid_g2_ff, :q] => :tid_g2_ff_q
  port :se => [:tid_g2_ff, :se]
  port :tid_g2_ff_si => [:tid_g2_ff, :si]

  instance :spu_mactl_asi_is_40_e_ff, DffS76, SIZE: 2
  port :spu_mactl_asi_is_40_e_ff_din => [:spu_mactl_asi_is_40_e_ff, :din]
  port :rclk => [:spu_mactl_asi_is_40_e_ff, :clk]
  port [:spu_mactl_asi_is_40_e_ff, :q] => :spu_mactl_asi_is_40_e_ff_q
  port :se => [:spu_mactl_asi_is_40_e_ff, :se]
  port :spu_mactl_asi_is_40_e_ff_si => [:spu_mactl_asi_is_40_e_ff, :si]

  instance :vld_ldst_alt_asi40_ff, DffS76, SIZE: 2
  port :vld_ldst_alt_asi40_ff_din => [:vld_ldst_alt_asi40_ff, :din]
  port :rclk => [:vld_ldst_alt_asi40_ff, :clk]
  port [:vld_ldst_alt_asi40_ff, :q] => :vld_ldst_alt_asi40_ff_q
  port :se => [:vld_ldst_alt_asi40_ff, :se]
  port :vld_ldst_alt_asi40_ff_si => [:vld_ldst_alt_asi40_ff, :si]

  instance :vld_ldst_alt_asi40_g2_ff, DffS76, SIZE: 2
  port :vld_ldst_alt_asi40_g2_ff_din => [:vld_ldst_alt_asi40_g2_ff, :din]
  port :rclk => [:vld_ldst_alt_asi40_g2_ff, :clk]
  port [:vld_ldst_alt_asi40_g2_ff, :q] => :vld_ldst_alt_asi40_g2_ff_q
  port :se => [:vld_ldst_alt_asi40_g2_ff, :se]
  port :vld_ldst_alt_asi40_g2_ff_si => [:vld_ldst_alt_asi40_g2_ff, :si]

  instance :flush_ff, DffS0, SIZE: 1
  port :all_flush => [:flush_ff, :din]
  port :rclk => [:flush_ff, :clk]
  port [:flush_ff, :q] => :spu_mactl_flush_g2
  port :se => [:flush_ff, :se]
  port :flush_ff_si => [:flush_ff, :si]

  instance :stxa_ack_g2_ff, DffS0, SIZE: 1
  port :spu_lsu_stxa_ack_g2 => [:stxa_ack_g2_ff, :din]
  port :rclk => [:stxa_ack_g2_ff, :clk]
  port [:stxa_ack_g2_ff, :q] => :spu_lsu_stxa_ack
  port :se => [:stxa_ack_g2_ff, :se]
  port :stxa_ack_g2_ff_si => [:stxa_ack_g2_ff, :si]

  instance :stxa_ack_tid_g2_ff, DffS76, SIZE: 2
  port :spu_lsu_stxa_ack_tid => [:stxa_ack_tid_g2_ff, :din]
  port :rclk => [:stxa_ack_tid_g2_ff, :clk]
  port [:stxa_ack_tid_g2_ff, :q] => :stxa_ack_tid_g2_ff_q
  port :se => [:stxa_ack_tid_g2_ff, :se]
  port :stxa_ack_tid_g2_ff_si => [:stxa_ack_tid_g2_ff, :si]

  instance :masync_ff, DffreS153, SIZE: 3
  port :masync_ff_din => [:masync_ff, :din]
  port :spu_mactl_masync_ldxa_rst => [:masync_ff, :rst]
  port :spu_mactl_masync_ldxa_qual => [:masync_ff, :en]
  port :rclk => [:masync_ff, :clk]
  port [:masync_ff, :q] => :masync_ff_q
  port :se => [:masync_ff, :se]
  port :masync_ff_si => [:masync_ff, :si]

  instance :spu_mactl_rst_done_ff, DffreS107, SIZE: 1
  port :spu_mactl_rst_done_ff_din => [:spu_mactl_rst_done_ff, :din]
  port :spu_mactl_iss_pulse_dly => [:spu_mactl_rst_done_ff, :rst]
  port :spu_mactl_ctl_rst_local => [:spu_mactl_rst_done_ff, :en]
  port :rclk => [:spu_mactl_rst_done_ff, :clk]
  port [:spu_mactl_rst_done_ff, :q] => :spu_mactl_rst_done_set
  port :se => [:spu_mactl_rst_done_ff, :se]
  port :spu_mactl_rst_done_ff_si => [:spu_mactl_rst_done_ff, :si]

  instance :masync_pulse_ff, DffS0, SIZE: 1
  port :spu_mactl_masync_ldxa_set => [:masync_pulse_ff, :din]
  port :rclk => [:masync_pulse_ff, :clk]
  port [:masync_pulse_ff, :q] => :masync_pulse_q
  port :se => [:masync_pulse_ff, :se]
  port :masync_pulse_ff_si => [:masync_pulse_ff, :si]

  instance :spu_mactl_ldxa_data_vld_qual_ff, DffS0, SIZE: 1
  port :spu_mactl_ldxa_data_vld_qual => [:spu_mactl_ldxa_data_vld_qual_ff, :din]
  port :rclk => [:spu_mactl_ldxa_data_vld_qual_ff, :clk]
  port [:spu_mactl_ldxa_data_vld_qual_ff, :q] => :spu_mactl_ldxa_data_vld_qual_w
  port :se => [:spu_mactl_ldxa_data_vld_qual_ff, :se]
  port :spu_mactl_ldxa_data_vld_qual_ff_si => [:spu_mactl_ldxa_data_vld_qual_ff, :si]

  instance :ldxa_tid_vld_ff, DffS73, SIZE: 4
  port :ldxa_tid_vld_ff_din => [:ldxa_tid_vld_ff, :din]
  port :rclk => [:ldxa_tid_vld_ff, :clk]
  port [:ldxa_tid_vld_ff, :q] => :ldxa_tid_vld_ff_q
  port :se => [:ldxa_tid_vld_ff, :se]
  port :ldxa_tid_vld_ff_si => [:ldxa_tid_vld_ff, :si]

  instance :ldxa_data_sel_ff, DffS101, SIZE: 5
  port :ldxa_data_sel_ff_din => [:ldxa_data_sel_ff, :din]
  port :rclk => [:ldxa_data_sel_ff, :clk]
  port [:ldxa_data_sel_ff, :q] => :ldxa_data_sel_ff_q
  port :se => [:ldxa_data_sel_ff, :se]
  port :ldxa_data_sel_ff_si => [:ldxa_data_sel_ff, :si]

  instance :spu_mactl_rsrv_wrdetect_e_ff, DffS0, SIZE: 1
  port :spu_mactl_rsrv_wrdetect_e => [:spu_mactl_rsrv_wrdetect_e_ff, :din]
  port :rclk => [:spu_mactl_rsrv_wrdetect_e_ff, :clk]
  port [:spu_mactl_rsrv_wrdetect_e_ff, :q] => :spu_mactl_rsrv_wrdetect_noqual_m
  port :se => [:spu_mactl_rsrv_wrdetect_e_ff, :se]
  port :spu_mactl_rsrv_wrdetect_e_ff_si => [:spu_mactl_rsrv_wrdetect_e_ff, :si]

  instance :spu_mactl_rsrv_done_ff, DffreS107, SIZE: 1
  port :spu_mactl_rsrv_done_ff_din => [:spu_mactl_rsrv_done_ff, :din]
  port :spu_mactl_rsrv_done_rst => [:spu_mactl_rsrv_done_ff, :rst]
  port :spu_mactl_rsrv_done_wen => [:spu_mactl_rsrv_done_ff, :en]
  port :rclk => [:spu_mactl_rsrv_done_ff, :clk]
  port [:spu_mactl_rsrv_done_ff, :q] => :spu_mactl_rsrv_done_set
  port :se => [:spu_mactl_rsrv_done_ff, :se]
  port :spu_mactl_rsrv_done_ff_si => [:spu_mactl_rsrv_done_ff, :si]

  instance :spu_mactl_rsrv_wrdetect_m_ff, DffS0, SIZE: 1
  port :spu_mactl_rsrv_wrdetect_m => [:spu_mactl_rsrv_wrdetect_m_ff, :din]
  port :rclk => [:spu_mactl_rsrv_wrdetect_m_ff, :clk]
  port [:spu_mactl_rsrv_wrdetect_m_ff, :q] => :spu_mactl_rsrv_wrdetect_m2
  port :se => [:spu_mactl_rsrv_wrdetect_m_ff, :se]
  port :spu_mactl_rsrv_wrdetect_m_ff_si => [:spu_mactl_rsrv_wrdetect_m_ff, :si]

  instance :spu_mactl_rsrv_wrdetect_m2_ff, DffS0, SIZE: 1
  port :spu_mactl_rsrv_wrdetect_m2 => [:spu_mactl_rsrv_wrdetect_m2_ff, :din]
  port :rclk => [:spu_mactl_rsrv_wrdetect_m2_ff, :clk]
  port [:spu_mactl_rsrv_wrdetect_m2_ff, :q] => :spu_mactl_rsrv_wrdetect_m3
  port :se => [:spu_mactl_rsrv_wrdetect_m2_ff, :se]
  port :spu_mactl_rsrv_wrdetect_m2_ff_si => [:spu_mactl_rsrv_wrdetect_m2_ff, :si]

  instance :ifu_spu_inst_vld_w_dff, DffS0, SIZE: 1
  port :ifu_spu_inst_vld_w => [:ifu_spu_inst_vld_w_dff, :din]
  port :rclk => [:ifu_spu_inst_vld_w_dff, :clk]
  port [:ifu_spu_inst_vld_w_dff, :q] => :ifu_spu_inst_vld_w2
  port :se => [:ifu_spu_inst_vld_w_dff, :se]
  port :ifu_spu_inst_vld_w_dff_si => [:ifu_spu_inst_vld_w_dff, :si]

  instance :maop_vld_ff, DffreS107, SIZE: 1
  port :maop_vld_ff_din => [:maop_vld_ff, :din]
  port :maop_vld_rst => [:maop_vld_ff, :rst]
  port :maop_vld_wen => [:maop_vld_ff, :en]
  port :rclk => [:maop_vld_ff, :clk]
  port [:maop_vld_ff, :q] => :maop_vld_set
  port :se => [:maop_vld_ff, :se]
  port :maop_vld_ff_si => [:maop_vld_ff, :si]

  instance :iss_pulse_ff, DffS0, SIZE: 1
  port :maop_vld_set => [:iss_pulse_ff, :din]
  port :rclk => [:iss_pulse_ff, :clk]
  port [:iss_pulse_ff, :q] => :maop_vld_set_q
  port :se => [:iss_pulse_ff, :se]
  port :iss_pulse_ff_si => [:iss_pulse_ff, :si]

  instance :iss_pulse_dly_ff, DffS0, SIZE: 1
  port :spu_mactl_iss_pulse => [:iss_pulse_dly_ff, :din]
  port :rclk => [:iss_pulse_dly_ff, :clk]
  port [:iss_pulse_dly_ff, :q] => :spu_mactl_iss_pulse_dly
  port :se => [:iss_pulse_dly_ff, :se]
  port :iss_pulse_dly_ff_si => [:iss_pulse_dly_ff, :si]

  instance :ldop_ff, DffS0, SIZE: 1
  port :spu_mactl_ldop_pre => [:ldop_ff, :din]
  port :rclk => [:ldop_ff, :clk]
  port [:ldop_ff, :q] => :spu_mactl_ldop
  port :se => [:ldop_ff, :se]
  port :ldop_ff_si => [:ldop_ff, :si]

  instance :stop_ff, DffS0, SIZE: 1
  port :spu_mactl_stop_pre => [:stop_ff, :din]
  port :rclk => [:stop_ff, :clk]
  port [:stop_ff, :q] => :spu_mactl_stop
  port :se => [:stop_ff, :se]
  port :stop_ff_si => [:stop_ff, :si]

  instance :mulop_ff, DffS0, SIZE: 1
  port :spu_mactl_mulop_pre => [:mulop_ff, :din]
  port :rclk => [:mulop_ff, :clk]
  port [:mulop_ff, :q] => :spu_mactl_mulop
  port :se => [:mulop_ff, :se]
  port :mulop_ff_si => [:mulop_ff, :si]

  instance :redop_ff, DffS0, SIZE: 1
  port :spu_mactl_redop_pre => [:redop_ff, :din]
  port :rclk => [:redop_ff, :clk]
  port [:redop_ff, :q] => :spu_mactl_redop
  port :se => [:redop_ff, :se]
  port :redop_ff_si => [:redop_ff, :si]

  instance :expop_ff, DffS0, SIZE: 1
  port :spu_mactl_expop_pre => [:expop_ff, :din]
  port :rclk => [:expop_ff, :clk]
  port [:expop_ff, :q] => :spu_mactl_expop
  port :se => [:expop_ff, :se]
  port :expop_ff_si => [:expop_ff, :si]

  instance :dly_ren_ff, DffS76, SIZE: 2
  port :dly_ren_ff_din => [:dly_ren_ff, :din]
  port :rclk => [:dly_ren_ff, :clk]
  port [:dly_ren_ff, :q] => :dly_ren_ff_q
  port :se => [:dly_ren_ff, :se]
  port :dly_ren_ff_si => [:dly_ren_ff, :si]

  instance :perr_ff, DffreS107, SIZE: 1
  port :perr_ff_din => [:perr_ff, :din]
  port :perr_ff_rst => [:perr_ff, :rst]
  port :spu_mactl_perr_wen => [:perr_ff, :en]
  port :rclk => [:perr_ff, :clk]
  port [:perr_ff, :q] => :spu_mactl_perr_set_int
  port :se => [:perr_ff, :se]
  port :perr_ff_si => [:perr_ff, :si]

  instance :perr_dly_ff, DffS0, SIZE: 1
  port :spu_mactl_perr_wen => [:perr_dly_ff, :din]
  port :rclk => [:perr_dly_ff, :clk]
  port [:perr_dly_ff, :q] => :spu_mactl_perr_kill_op
  port :se => [:perr_dly_ff, :se]
  port :perr_dly_ff_si => [:perr_dly_ff, :si]

  instance :spu_ifu_corr_err_w2_ff, DffS0, SIZE: 1
  port :spu_ifu_corr_err_w => [:spu_ifu_corr_err_w2_ff, :din]
  port :rclk => [:spu_ifu_corr_err_w2_ff, :clk]
  port [:spu_ifu_corr_err_w2_ff, :q] => :spu_ifu_corr_err_w2
  port :se => [:spu_ifu_corr_err_w2_ff, :se]
  port :spu_ifu_corr_err_w2_ff_si => [:spu_ifu_corr_err_w2_ff, :si]

  instance :spu_ifu_int_w2_ff, DffS0, SIZE: 1
  port :spu_ifu_int_set => [:spu_ifu_int_w2_ff, :din]
  port :rclk => [:spu_ifu_int_w2_ff, :clk]
  port [:spu_ifu_int_w2_ff, :q] => :spu_ifu_int_w2
  port :se => [:spu_ifu_int_w2_ff, :se]
  port :spu_ifu_int_w2_ff_si => [:spu_ifu_int_w2_ff, :si]

  instance :spu_ifu_mamem_unc_ff, DffS0, SIZE: 1
  port :spu_ifu_mamem_unc_w => [:spu_ifu_mamem_unc_ff, :din]
  port :rclk => [:spu_ifu_mamem_unc_ff, :clk]
  port [:spu_ifu_mamem_unc_ff, :q] => :spu_ifu_mamem_unc_w2
  port :se => [:spu_ifu_mamem_unc_ff, :se]
  port :spu_ifu_mamem_unc_ff_si => [:spu_ifu_mamem_unc_ff, :si]

  behavior do
    spu_mactl_ctl_rst_local <= (~spu_mactl_ctl_rst_l)
    spu_mactl_ctl_reset <= (~spu_mactl_ctl_rst_l)
    spu_mactl_mem_reset_l <= (~spu_mactl_ctl_rst_local)
    stxa_2ctl_reg <= spu_mactl_stxa_2ctl_reg
    wait4_trap_ack_stxa2ctl <= (wait4_trap_ack_set & stxa_2ctl_reg)
    state_reset <= (spu_mactl_ctl_rst_local | spu_mactl_done)
    spu_mactl_done <= ((cur_state_01 & (~stxa_2ctl_reg)) & ma_op_complete_mask)
    nxt_state_00 <= ((state_reset | spu_mactl_done) | (cur_state_00 & (~stxa_2ctl_reg)))
    tr2state01_frm_state00 <= (((cur_state_00 & stxa_2ctl_reg) & (~wait_4stb_tobecome_empty)) & (~wait4_trap_ack_stxa2ctl))
    tr2state01_frm_state10 <= (cur_state_10 & (~((stxa_2ctl_reg | waiting_4stb_tobecome_empty) | wait4_trap_ack_set)))
    nxt_state_01 <= ((tr2state01_frm_state00 | tr2state01_frm_state10) | ((cur_state_01 & (~stxa_2ctl_reg)) & (~ma_op_complete_mask)))
    tr2state10_frm_state11 <= ((cur_state_11 & (~stxa_2ctl_reg)) & ma_op_complete_mask)
    tr2state10_frm_state10 <= (cur_state_10 & ((stxa_2ctl_reg | waiting_4stb_tobecome_empty) | wait4_trap_ack_set))
    tr2state10_frm_state00 <= (cur_state_00 & (wait_4stb_tobecome_empty | wait4_trap_ack_stxa2ctl))
    nxt_state_10 <= ((tr2state10_frm_state00 | tr2state10_frm_state11) | tr2state10_frm_state10)
    tr2state11_frm_state01 <= (cur_state_01 & stxa_2ctl_reg)
    tr2state11_frm_state11 <= (cur_state_11 & (stxa_2ctl_reg | (~ma_op_complete_mask)))
    nxt_state_11 <= (tr2state11_frm_state11 | tr2state11_frm_state01)
    spu_mactl_mactl_wen <= (tr2state01_frm_state00 | tr2state01_frm_state10)
    spu_mactl_mactl_iss_mxsel <= tr2state01_frm_state00
    spu_mactl_mactl_wen_a_reg <= stxa_2ctl_reg
    ma_op_complete_mask <= ((ma_op_complete & (~(tr2state01_frm_state00_q | tr2state01_frm_state00_qq))) & (~(tr2state01_frm_state10_q | tr2state01_frm_state10_qq)))
    spu_mactl_stxa_force_abort <= cur_state_11
    spu_mactl_ctlreg_data_mxout <= mux(spu_mactl_mactl_iss_mxsel, ma_ctl_reg_data, spu_mactl_young_ctlreg_data)
    spu_mactl_ldxa_mactl_reg <= mux((cur_state_01 | cur_state_00), spu_mactl_mactl_reg, spu_mactl_young_ctlreg_data)
    ctlreg_tid_4cmp_2ldxa_tid <= mux((cur_state_01 | cur_state_00), mactl_reg_ff_q[5..4], spu_mactl_young_ctlreg_data[12..11])
    ldxa_tid_match_ctlreg_tid_g2 <= (ctlreg_tid_4cmp_2ldxa_tid == spu_thrid_g2)
    spu_mactl_int_set <= mactl_reg_ff_q[3]
    spu_mactl_mactl_len <= mactl_reg_len_ff_q
    spu_mactl_len_cntr_mx <= ((spu_maaddr_len_cntr & (~spu_mactl_mactl_wen).replicate(6)) | (spu_mactl_ctlreg_data_mxout[5..0] & spu_mactl_mactl_wen.replicate(6)))
    spu_thrid_decode_tid0 <= ((~spu_thrid_g2[1]) & (~spu_thrid_g2[0]))
    spu_thrid_decode_tid1 <= ((~spu_thrid_g2[1]) & spu_thrid_g2[0])
    spu_thrid_decode_tid2 <= (spu_thrid_g2[1] & (~spu_thrid_g2[0]))
    spu_thrid_decode_tid3 <= (spu_thrid_g2[1] & spu_thrid_g2[0])
    _stb_isempty_1 = ((lsu_spu_stb_empty[0] & spu_thrid_decode_tid0) | (lsu_spu_stb_empty[1] & spu_thrid_decode_tid1))
    stb_isempty <= ((_stb_isempty_1 | (lsu_spu_stb_empty[2] & spu_thrid_decode_tid2)) | (lsu_spu_stb_empty[3] & spu_thrid_decode_tid3))
    wait_4stb_empty_wen <= (stxa_2ctl_reg & (~stb_isempty))
    wait_4stb_empty_rst <= (((stxa_2ctl_reg & stb_isempty) | tr2state01_frm_state10) | (allow_stxaack_waiting4trapack_pulse & (~wait_4stb_empty_wen)))
    spu_mactl_disable_stxa_ack_g2 <= wait_4stb_empty_wen
    wait_4stb_tobecome_empty <= wait_4stb_empty_wen
    young_thrid_decode_tid0 <= ((~young_ctlreg_issue_tid[1]) & (~young_ctlreg_issue_tid[0]))
    young_thrid_decode_tid1 <= ((~young_ctlreg_issue_tid[1]) & young_ctlreg_issue_tid[0])
    young_thrid_decode_tid2 <= (young_ctlreg_issue_tid[1] & (~young_ctlreg_issue_tid[0]))
    young_thrid_decode_tid3 <= (young_ctlreg_issue_tid[1] & young_ctlreg_issue_tid[0])
    _stb_hasbecome_empty_while_instate10_2 = ((lsu_spu_stb_empty[0] & young_thrid_decode_tid0) | (lsu_spu_stb_empty[1] & young_thrid_decode_tid1))
    stb_hasbecome_empty_while_instate10 <= ((_stb_hasbecome_empty_while_instate10_2 | (lsu_spu_stb_empty[2] & young_thrid_decode_tid2)) | (lsu_spu_stb_empty[3] & young_thrid_decode_tid3))
    waiting_4stb_tobecome_empty <= (((~stb_hasbecome_empty_while_instate10) & waiting_4stb_empty_set) | wait_4stb_empty_wen)
    _allow_stxa_ack_while_instate10_3 = ((waiting_4stb_empty_set & stxa_2ctl_reg) | ((waiting_4stb_empty_set & tr2state01_frm_state10) & stb_hasbecome_empty_while_instate10))
    allow_stxa_ack_while_instate10 <= (_allow_stxa_ack_while_instate10_3 | allow_stxaack_waiting4trapack_pulse)
    delayed_allow_stxa_ack_pre <= (((stxa_2ctl_reg & stb_isempty) & waiting_4stb_empty_set) | ((spu_lsu_stxa_ack_q_buf & stxa_2ctl_reg) & stb_isempty))
    delayed_allow_stxa_ack_pre_qual <= (delayed_allow_stxa_ack_pre & ((waiting_4stb_empty_set | waiting_4stb_empty_set_dly) | waiting_4stb_empty_set_dly2))
    allow_stxaack_waiting4trapack <= (((waiting_4stb_empty_set & stb_hasbecome_empty_while_instate10) & cur_state_10) & wait4_trap_ack_set)
    allow_stxaack_waiting4trapack_pulse <= ((~allow_stxaack_waiting4trapack_q) & allow_stxaack_waiting4trapack)
    spu_mactl_streq <= spu_mactl_streq_set
    spu_mactl_pcx_7170_sel_pre <= (spu_mast_streq | spu_mactl_ldop)
    spu_mactl_busy_bit_wen <= (spu_mactl_iss_pulse_dly | spu_mactl_mactl_wen)
    spu_mactl_busy_bit_wrdata <= spu_mactl_iss_pulse_dly
    clr_busy_bit_when_maint <= (spu_mactl_int_set & ifu_spu_trap_ack)
    spu_mactl_clr_busy_bit <= (clr_busy_bit_when_masync | clr_busy_bit_when_maint)
    spu_mactl_ttype_vld <= (((((~done_set_pulse_q) & ma_op_done) & spu_mactl_int_set) & (cur_state_00 | cur_state_01)) & (~stxa_2ctl_reg))
    spu_mactl_ttype <= lit(1, width: 1)
    spu_ifu_ttype_tid_w <= mux(spu_mactl_int_set, mactl_reg_ff_q[5..4], spu_mactl_ldxa_tid_g2)
    ctl_tid_decode0 <= ((~mactl_reg_ff_q[5]) & (~mactl_reg_ff_q[4]))
    ctl_tid_decode1 <= ((~mactl_reg_ff_q[5]) & mactl_reg_ff_q[4])
    ctl_tid_decode2 <= (mactl_reg_ff_q[5] & (~mactl_reg_ff_q[4]))
    ctl_tid_decode3 <= (mactl_reg_ff_q[5] & mactl_reg_ff_q[4])
    _spu_mactl_nceen_4int_4 = (((ifu_spu_nceen[0] & ctl_tid_decode0) | (ifu_spu_nceen[1] & ctl_tid_decode1)) | (ifu_spu_nceen[2] & ctl_tid_decode2))
    spu_mactl_nceen_4int <= (_spu_mactl_nceen_4int_4 | (ifu_spu_nceen[3] & ctl_tid_decode3))
    wait4_trap_ack_rst <= (spu_ifu_mamem_unc_w2 & spu_mactl_nceen_4int)
    spu_mactl_masync_va_vld_g <= (spu_ldst_va_g == lit(160, width: 8))
    spu_mactl_mpa_va_vld_g <= (spu_ldst_va_g == lit(136, width: 8))
    spu_mactl_maaddr_va_vld_g <= (spu_ldst_va_g == lit(144, width: 8))
    spu_mactl_manp_va_vld_g <= (spu_ldst_va_g == lit(152, width: 8))
    spu_mactl_mactl_va_vld_m <= (spu_ldst_va_m == lit(128, width: 8))
    _spu_mactl_ma_va_vld_g_5 = (((spu_mactl_masync_va_vld_g | spu_mactl_mpa_va_vld_g) | spu_mactl_maaddr_va_vld_g) | spu_mactl_manp_va_vld_g)
    spu_mactl_ma_va_vld_g <= (_spu_mactl_ma_va_vld_g_5 | spu_mactl_mactl_va_vld_g)
    spu_mactl_illgl_va_g <= (~spu_mactl_ma_va_vld_g)
    spu_ldst_va_m_buf <= spu_ldst_va_m
    spu_mactl_mactl_wen_m_prequal <= ((spu_mactl_asi_is_40_m_buf & spu_alt_space_m) & spu_st_inst_m)
    spu_mactl_mactl_wen_m <= (spu_mactl_mactl_va_vld_m & spu_mactl_mactl_wen_m_prequal)
    spu_mactl_mactl_wen_vld_g <= (spu_mactl_mactl_wen_g & ifu_spu_inst_vld_w)
    spu_mactl_asi_is_40_e <= (lsu_spu_asi_state_e == lit(64, width: 8))
    spu_mactl_asi40_alt_st_m <= ((spu_mactl_asi_is_40_m & spu_alt_space_m) & spu_st_inst_m)
    spu_mactl_asi40_alt_ld_m <= ((spu_mactl_asi_is_40_m & spu_alt_space_m) & spu_ld_inst_m)
    spu_mactl_asi40_alt_st_vld_g <= (spu_mactl_asi40_alt_st_g & ifu_spu_inst_vld_w)
    spu_mactl_asi40_alt_ld_vld_g <= (spu_mactl_asi40_alt_ld_g & ifu_spu_inst_vld_w)
    all_flush <= ((lsu_spu_early_flush_g | tlu_spu_flush_w) | ifu_spu_flush_w)
    spu_mactl_st_asi_vld <= (spu_mactl_asi40_alt_st_vld_g2 & (~spu_mactl_flush_g2))
    spu_mactl_ld_asi_vld <= (spu_mactl_asi40_alt_ld_vld_g2 & (~spu_mactl_flush_g2))
    spu_mactl_st_asi_vld_local <= spu_mactl_st_asi_vld
    spu_mactl_ld_asi_vld_local <= spu_mactl_ld_asi_vld
    spu_mactl_illgl_va_vld_g2 <= (spu_mactl_illgl_va_g2 & spu_mactl_ld_asi_vld_local)
    spu_mactl_mpa_wen <= (spu_mactl_mpa_va_vld_g2 & spu_mactl_st_asi_vld_local)
    spu_mactl_maaddr_wen <= (spu_mactl_maaddr_va_vld_g2 & spu_mactl_st_asi_vld_local)
    spu_mactl_manp_wen <= (spu_mactl_manp_va_vld_g2 & spu_mactl_st_asi_vld_local)
    spu_mactl_stxa_2ctl_reg <= (spu_mactl_mactl_wen_vld_g2 & (~spu_mactl_flush_g2))
    spu_lsu_stxa_ack_g2_prequal <= (((spu_mactl_stxa_2ctl_reg & (~spu_mactl_disable_stxa_ack_g2)) | allow_stxa_ack_while_instate10) | delayed_allow_stxa_ack)
    spu_lsu_stxa_ack_g2 <= (spu_lsu_stxa_ack_g2_prequal & (~disable_stxa_ack_4b2b_same_tid))
    spu_lsu_stxa_ack_q_buf <= spu_lsu_stxa_ack
    spu_lsu_stxa_ack_tid <= mux((allow_stxa_ack_while_instate10 | delayed_allow_stxa_ack), young_ctlreg_issue_tid, spu_thrid_g2)
    g2_g3_tids_match <= (spu_lsu_stxa_ack_tid == spu_lsu_stxa_ack_tid_g3)
    disable_stxa_ack_4b2b_same_tid <= (spu_lsu_stxa_ack & g2_g3_tids_match)
    spu_mactl_masync_ldxa <= (spu_mactl_masync_va_vld_g2 & spu_mactl_ld_asi_vld_local)
    spu_mactl_masync_ldxa_qual <= (spu_mactl_masync_ldxa & ldxa_tid_match_ctlreg_tid_g2)
    spu_mactl_masync_ldxa_rst <= (spu_mactl_ctl_rst_local | spu_mactl_masync_ldxa_sel_pre)
    ldxa_2masync_tid_notmatch_ctlreg_tid <= ((~ldxa_tid_match_ctlreg_tid_g2) & spu_mactl_masync_ldxa)
    _ma_op_done_6 = ((((spu_mald_done_set | spu_mared_done_set) | spu_mast_done_set) | spu_maexp_done_set) | spu_mactl_rsrv_done_set)
    ma_op_done <= (_ma_op_done_6 | spu_mactl_rst_done_set)
    ma_op_complete <= (((spu_mald_done_set | spu_mared_done_set) | spu_mast_done_set) | spu_maexp_done_set)
    spu_mactl_mask_done_set_4abort <= (((cur_state_11 | cur_state_10) | tr2state01_frm_state10_q) | tr2state01_frm_state10_qq)
    _spu_mactl_masync_ldxa_set_7 = (((ma_op_done & masync_set) & (~spu_mactl_ldxa_mpa_maaddr_manp_mactl)) & (~spu_mactl_masync_ldxa))
    spu_mactl_masync_ldxa_set <= (_spu_mactl_masync_ldxa_set_7 & (~spu_mactl_mask_done_set_4abort))
    spu_mactl_masync_ldxa_sel_pre <= (((~masync_pulse_q) & spu_mactl_masync_ldxa_set) | (masync_set & stxa_2ctl_reg))
    spu_mactl_masync_ldxa_sel <= (spu_mactl_masync_ldxa_sel_pre | ldxa_2masync_tid_notmatch_ctlreg_tid)
    clr_busy_bit_when_masync <= (spu_mactl_masync_ldxa_sel_pre & (~(masync_set & stxa_2ctl_reg)))
    spu_mactl_mpa_ldxa_g2 <= (spu_mactl_mpa_va_vld_g2 & spu_mactl_ld_asi_vld_local)
    spu_mactl_maaddr_ldxa_g2 <= (spu_mactl_maaddr_va_vld_g2 & spu_mactl_ld_asi_vld_local)
    spu_mactl_manp_ldxa_g2 <= (spu_mactl_manp_va_vld_g2 & spu_mactl_ld_asi_vld_local)
    spu_mactl_mactl_ldxa_g2 <= (spu_mactl_mactl_va_vld_g2 & spu_mactl_ld_asi_vld_local)
    spu_mactl_ldxa_tid_g2 <= mux(spu_mactl_masync_ldxa_sel_pre, masync_tid, spu_thrid_g2)
    spu_mactl_ldxa_mpa_maaddr_manp_mactl <= (((spu_mactl_mpa_ldxa_g2 | spu_mactl_maaddr_ldxa_g2) | spu_mactl_manp_ldxa_g2) | spu_mactl_mactl_ldxa_g2)
    spu_mactl_ldxa_data_vld_g2 <= ((spu_mactl_ldxa_mpa_maaddr_manp_mactl | spu_mactl_illgl_va_vld_g2) | spu_mactl_masync_ldxa_sel)
    illgl_va_vld_or_drop_ldxa2masync <= ((spu_mactl_illgl_va_vld_g2 | ldxa_2masync_tid_notmatch_ctlreg_tid) | (masync_set & stxa_2ctl_reg))
    spu_mactl_ldxa_data_vld_qual <= (spu_mactl_masync_ldxa_sel | spu_mactl_ldxa_mpa_maaddr_manp_mactl)
    spu_lsu_ldxa_data_vld_w2 <= spu_mactl_ldxa_data_vld_w
    spu_lsu_ldxa_tid_w2 <= spu_mactl_ldxa_tid_w
    spu_lsu_ldxa_illgl_va_w2 <= (spu_mactl_illgl_va_vld_w & (~spu_lsu_unc_error_w))
    _spu_mactl_ldxa_data_g2_select_8 = (((spu_mactl_mactl_ldxa_g2 | spu_mactl_manp_ldxa_g2) | spu_mactl_maaddr_ldxa_g2) | spu_mactl_mpa_ldxa_g2)
    spu_mactl_ldxa_data_g2_select <= (~_spu_mactl_ldxa_data_g2_select_8)
    spu_mactl_ldxa_data_w_sel_l <= (~spu_mactl_ldxa_data_w_sel_s)
    spu_mactl_op_field_e <= spu_mactl_rsrv_data_e
    spu_mactl_rsrv_wrdetect_e <= (spu_mactl_op_field_e[2] & (spu_mactl_op_field_e[1] | spu_mactl_op_field_e[0]))
    spu_mactl_rsrv_wrdetect_m <= (spu_mactl_rsrv_wrdetect_noqual_m & spu_mactl_mactl_wen_m)
    spu_mactl_rsrv_done_rst <= (spu_mactl_ctl_rst_local | spu_mactl_iss_pulse_dly)
    spu_tlu_rsrv_illgl_m <= spu_mactl_rsrv_wrdetect_m
    spu_mactl_rsrv_done_wen <= (((~spu_mactl_flush_g2) & ifu_spu_inst_vld_w2) & spu_mactl_rsrv_wrdetect_m3)
    maop_vld_rst <= (spu_mactl_ctl_rst_local | spu_mactl_iss_pulse_dly)
    maop_vld_wen <= (spu_mactl_mactl_wen & (~spu_mactl_rsrv_wrdetect_m3))
    spu_mactl_iss_pulse_pre <= maop_vld_wen
    spu_mactl_iss_pulse <= ((~maop_vld_set_q) & maop_vld_set)
    spu_madp_mactl_op <= mactl_reg_ff_q[2..0]
    spu_mactl_ldop_pre <= (~reduce_or(spu_madp_mactl_op))
    spu_mactl_stop_pre <= (((~spu_madp_mactl_op[2]) & (~spu_madp_mactl_op[1])) & spu_madp_mactl_op[0])
    spu_mactl_mulop_pre <= (((~spu_madp_mactl_op[2]) & spu_madp_mactl_op[1]) & (~spu_madp_mactl_op[0]))
    spu_mactl_redop_pre <= (((~spu_madp_mactl_op[2]) & spu_madp_mactl_op[1]) & spu_madp_mactl_op[0])
    spu_mactl_expop_pre <= ((spu_madp_mactl_op[2] & (~spu_madp_mactl_op[1])) & (~spu_madp_mactl_op[0]))
    spu_mactl_mpa_sel <= (spu_mactl_ldop | spu_mactl_stop)
    spu_mactl_memwen <= (((spu_mamul_memwen | spu_maaeqb_memwen) | spu_mald_memwen) | spu_mared_memwen)
    spu_mactl_memren <= ((((spu_mamul_memren | spu_maaeqb_memren) | spu_mared_memren) | spu_mast_memren) | spu_maexp_memren)
    spu_mactl_memeve_wen <= ((~spu_maaddr_maaddr_0) & spu_mactl_memwen)
    _spu_mactl_memodd_wen_9 = (((spu_mald_memwen & (~spu_maaddr_maaddr_0)) & (~spu_maaddr_mpa_3)) & spu_maaddr_nooddwr_on_leneq1)
    spu_mactl_memodd_wen <= ((spu_maaddr_maaddr_0 & spu_mactl_memwen) | _spu_mactl_memodd_wen_9)
    mem_swap <= (((~spu_maaddr_mpa_3) & spu_maaddr_maaddr_0) | (spu_maaddr_mpa_3 & (~spu_maaddr_maaddr_0)))
    spu_mactl_memmxsel_l <= (~spu_mactl_memmxsel)
    spu_mactl_mamem_ren <= spu_mactl_memren
    spu_mactl_mamem_wen <= spu_mactl_memwen
    spu_mactl_madp_parflop_wen <= (spu_mared_not_idle | spu_mamul_oprnd2_bypass)
    spu_mactl_perr_wen <= (spu_madp_perr & spu_mactl_mamem_ren_dly2)
    spu_mactl_perr_set <= spu_mactl_perr_set_int
    spu_mactl_ma_kill_op <= spu_mactl_perr_kill_op
    spu_mactl_force_perr <= mactl_reg_ff_q[6]
    ldxa_tid_decode0 <= ((~spu_mactl_ldxa_tid_w[1]) & (~spu_mactl_ldxa_tid_w[0]))
    ldxa_tid_decode1 <= ((~spu_mactl_ldxa_tid_w[1]) & spu_mactl_ldxa_tid_w[0])
    ldxa_tid_decode2 <= (spu_mactl_ldxa_tid_w[1] & (~spu_mactl_ldxa_tid_w[0]))
    ldxa_tid_decode3 <= (spu_mactl_ldxa_tid_w[1] & spu_mactl_ldxa_tid_w[0])
    _spu_mactl_nceen_w_10 = (((ifu_spu_nceen[0] & ldxa_tid_decode0) | (ifu_spu_nceen[1] & ldxa_tid_decode1)) | (ifu_spu_nceen[2] & ldxa_tid_decode2))
    spu_mactl_nceen_w <= (_spu_mactl_nceen_w_10 | (ifu_spu_nceen[3] & ldxa_tid_decode3))
    spu_ifu_corr_err_w <= spu_wen_ma_cor_err
    spu_ifu_unc_err_w <= ((spu_mactl_ttype_vld_dly | spu_mactl_ldxa_data_vld_qual_w) & spu_wen_ma_unc_err)
    spu_mactl_uncerr_rst <= spu_ifu_unc_err_w
    spu_lsu_unc_error_w <= (((spu_mactl_ldxa_data_vld_qual_w & spu_mactl_nceen_w) & (~spu_mactl_int_set)) & (spu_mactl_perr_set_int | spu_wen_ma_unc_err))
    spu_ifu_mamem_err_w <= ((spu_mactl_ttype_vld_dly | spu_mactl_ldxa_data_vld_qual_w) & spu_mactl_perr_set_int)
    spu_mactl_perr_rst <= spu_ifu_mamem_err_w
    spu_ifu_int_set <= spu_mactl_int_set
    spu_ifu_mamem_unc_w <= (spu_ifu_unc_err_w | spu_ifu_mamem_err_w)
    ma_enc_rst_si <= lit(0, width: 1)
    state_00_ff_si <= lit(0, width: 1)
    state_01_ff_si <= lit(0, width: 1)
    state_10_ff_si <= lit(0, width: 1)
    state_11_ff_si <= lit(0, width: 1)
    tr2state01_frm_state00_dly_ff_din <= cat(tr2state01_frm_state00, tr2state01_frm_state00_q)
    tr2state01_frm_state00_qq <= tr2state01_frm_state00_dly_ff_q[0]
    tr2state01_frm_state00_q <= tr2state01_frm_state00_dly_ff_q[1]
    tr2state01_frm_state00_dly_ff_si <= lit(0, width: 2)
    tr2state01_frm_state10_dly_ff_din <= cat(tr2state01_frm_state10, tr2state01_frm_state10_q)
    tr2state01_frm_state10_qq <= tr2state01_frm_state10_dly_ff_q[0]
    tr2state01_frm_state10_q <= tr2state01_frm_state10_dly_ff_q[1]
    tr2state01_frm_state10_dly_ff_si <= lit(0, width: 2)
    young_ctl_reg_ff_din <= cat(spu_thrid_g2, ma_ctl_reg_data)
    spu_mactl_young_ctlreg_data <= young_ctl_reg_ff_q[13..0]
    young_ctlreg_issue_tid <= young_ctl_reg_ff_q[15..14]
    young_ctl_reg_ff_si <= lit(0, width: 16)
    busy_bit_mx_in1 <= spu_mactl_ctlreg_data_mxout[10]
    busy_bit_mx_sel1 <= (~spu_mactl_busy_bit_wen)
    ctl_reg_busybit_ff_rst <= (spu_mactl_ctl_rst_local | spu_mactl_clr_busy_bit)
    ctl_reg_busybit_ff_si <= lit(0, width: 1)
    mactl_reg_ff_din <= cat(spu_mactl_ctlreg_data_mxout[13..11], spu_mactl_ctlreg_data_mxout[9..6])
    mactl_reg_ff_si <= lit(0, width: 7)
    mactl_reg_len_ff_en <= (spu_mactl_mactl_wen | spu_mast_streq)
    mactl_reg_len_ff_si <= lit(0, width: 6)
    wait_4stb_empty_ff_din <= lit(1, width: 1)
    wait_4stb_empty_ff_rst <= (spu_mactl_ctl_rst_local | wait_4stb_empty_rst)
    wait_4stb_empty_ff_si <= lit(0, width: 1)
    waiting_4stb_empty_set_dly_ff_si <= lit(0, width: 1)
    waiting_4stb_empty_set_dly2_ff_si <= lit(0, width: 1)
    delayed_allow_stxa_ack_pre_ff_si <= lit(0, width: 1)
    allow_stxaack_waiting4trapack_ff_si <= lit(0, width: 1)
    spu_mactl_streq_ff_din <= lit(1, width: 1)
    spu_mactl_streq_ff_rst <= (spu_mactl_ctl_rst_local | lsu_spu_ldst_ack)
    spu_mactl_streq_ff_si <= lit(0, width: 1)
    spu_mactl_pcx_7170_sel_ff_si <= lit(0, width: 1)
    spu_mactl_pcx_wen_ff_si <= lit(0, width: 1)
    doneset_pulse_ff_si <= lit(0, width: 1)
    ma_ttype_vld_ff_si <= lit(0, width: 1)
    spu_ifu_ttype_ff_din <= cat(spu_mactl_ttype, spu_mactl_ttype_vld_dly)
    spu_ifu_ttype_vld_w2 <= spu_ifu_ttype_ff_q[0]
    spu_ifu_ttype_w2 <= spu_ifu_ttype_ff_q[1]
    spu_ifu_ttype_ff_si <= lit(0, width: 2)
    wait4_trap_ack_ff_din <= lit(1, width: 1)
    wait4_trap_ack_ff_rst <= ((spu_mactl_ctl_rst_local | ifu_spu_trap_ack) | wait4_trap_ack_rst)
    wait4_trap_ack_ff_si <= lit(0, width: 1)
    spu_mactl_mactl_va_vld_m_ff_si <= lit(0, width: 1)
    mactl_va_vld_g2_ff_din <= cat(
      spu_mactl_masync_va_vld_g, spu_mactl_mpa_va_vld_g, spu_mactl_maaddr_va_vld_g,
      spu_mactl_manp_va_vld_g, spu_mactl_mactl_va_vld_g, spu_mactl_illgl_va_g
    )
    spu_mactl_illgl_va_g2 <= mactl_va_vld_g2_ff_q[0]
    spu_mactl_mactl_va_vld_g2 <= mactl_va_vld_g2_ff_q[1]
    spu_mactl_manp_va_vld_g2 <= mactl_va_vld_g2_ff_q[2]
    spu_mactl_maaddr_va_vld_g2 <= mactl_va_vld_g2_ff_q[3]
    spu_mactl_mpa_va_vld_g2 <= mactl_va_vld_g2_ff_q[4]
    spu_mactl_masync_va_vld_g2 <= mactl_va_vld_g2_ff_q[5]
    mactl_va_vld_g2_ff_si <= lit(0, width: 6)
    ifu_spu_pipe_ff_din <= cat(
      ifu_lsu_ld_inst_e, ifu_lsu_st_inst_e, ifu_lsu_alt_space_e, ifu_tlu_thrid_e, exu_lsu_ldst_va_e
    )
    spu_ldst_va_m <= ifu_spu_pipe_ff_q[7..0]
    spu_thrid_m <= ifu_spu_pipe_ff_q[9..8]
    spu_alt_space_m <= ifu_spu_pipe_ff_q[10]
    spu_st_inst_m <= ifu_spu_pipe_ff_q[11]
    spu_ld_inst_m <= ifu_spu_pipe_ff_q[12]
    ifu_spu_pipe_ff_si <= lit(0, width: 13)
    spu_mactl_mactl_ack_ff_si <= lit(0, width: 1)
    spu_mactl_mactl_wen_vld_g_ff_si <= lit(0, width: 1)
    spu_pipe_ff_din <= cat(spu_thrid_m, spu_ldst_va_m_buf)
    spu_ldst_va_g <= spu_pipe_ff_q[7..0]
    spu_thrid_g <= spu_pipe_ff_q[9..8]
    spu_pipe_ff_si <= lit(0, width: 10)
    spu_thrid_g2 <= tid_g2_ff_q
    tid_g2_ff_si <= lit(0, width: 2)
    spu_mactl_asi_is_40_e_ff_din <= cat(spu_mactl_asi_is_40_e, spu_mactl_asi_is_40_e)
    spu_mactl_asi_is_40_m_buf <= spu_mactl_asi_is_40_e_ff_q[0]
    spu_mactl_asi_is_40_m <= spu_mactl_asi_is_40_e_ff_q[1]
    spu_mactl_asi_is_40_e_ff_si <= lit(0, width: 2)
    vld_ldst_alt_asi40_ff_din <= cat(spu_mactl_asi40_alt_st_m, spu_mactl_asi40_alt_ld_m)
    spu_mactl_asi40_alt_ld_g <= vld_ldst_alt_asi40_ff_q[0]
    spu_mactl_asi40_alt_st_g <= vld_ldst_alt_asi40_ff_q[1]
    vld_ldst_alt_asi40_ff_si <= lit(0, width: 2)
    vld_ldst_alt_asi40_g2_ff_din <= cat(spu_mactl_asi40_alt_st_vld_g, spu_mactl_asi40_alt_ld_vld_g)
    spu_mactl_asi40_alt_ld_vld_g2 <= vld_ldst_alt_asi40_g2_ff_q[0]
    spu_mactl_asi40_alt_st_vld_g2 <= vld_ldst_alt_asi40_g2_ff_q[1]
    vld_ldst_alt_asi40_g2_ff_si <= lit(0, width: 2)
    flush_ff_si <= lit(0, width: 1)
    stxa_ack_g2_ff_si <= lit(0, width: 1)
    spu_lsu_stxa_ack_tid_g3 <= stxa_ack_tid_g2_ff_q
    stxa_ack_tid_g2_ff_si <= lit(0, width: 2)
    masync_ff_din <= cat(lit(1, width: 1), spu_thrid_g2)
    masync_tid <= masync_ff_q[1..0]
    masync_set <= masync_ff_q[2]
    masync_ff_si <= lit(0, width: 3)
    spu_mactl_rst_done_ff_din <= lit(1, width: 1)
    spu_mactl_rst_done_ff_si <= lit(0, width: 1)
    masync_pulse_ff_si <= lit(0, width: 1)
    spu_mactl_ldxa_data_vld_qual_ff_si <= lit(0, width: 1)
    ldxa_tid_vld_ff_din <= cat(spu_mactl_ldxa_tid_g2, spu_mactl_ldxa_data_vld_g2, illgl_va_vld_or_drop_ldxa2masync)
    spu_mactl_illgl_va_vld_w <= ldxa_tid_vld_ff_q[0]
    spu_mactl_ldxa_data_vld_w <= ldxa_tid_vld_ff_q[1]
    spu_mactl_ldxa_tid_w <= ldxa_tid_vld_ff_q[3..2]
    ldxa_tid_vld_ff_si <= lit(0, width: 4)
    ldxa_data_sel_ff_din <= cat(spu_mactl_ldxa_data_g2_sel, spu_mactl_ldxa_data_g2_select)
    spu_mactl_ldxa_data_w_select <= ldxa_data_sel_ff_q[0]
    spu_mactl_ldxa_data_w_sel <= ldxa_data_sel_ff_q[4..1]
    ldxa_data_sel_ff_si <= lit(0, width: 5)
    spu_mactl_rsrv_wrdetect_e_ff_si <= lit(0, width: 1)
    spu_mactl_rsrv_done_ff_din <= lit(1, width: 1)
    spu_mactl_rsrv_done_ff_si <= lit(0, width: 1)
    spu_mactl_rsrv_wrdetect_m_ff_si <= lit(0, width: 1)
    spu_mactl_rsrv_wrdetect_m2_ff_si <= lit(0, width: 1)
    ifu_spu_inst_vld_w_dff_si <= lit(0, width: 1)
    maop_vld_ff_din <= lit(1, width: 1)
    maop_vld_ff_si <= lit(0, width: 1)
    iss_pulse_ff_si <= lit(0, width: 1)
    iss_pulse_dly_ff_si <= lit(0, width: 1)
    ldop_ff_si <= lit(0, width: 1)
    stop_ff_si <= lit(0, width: 1)
    mulop_ff_si <= lit(0, width: 1)
    redop_ff_si <= lit(0, width: 1)
    expop_ff_si <= lit(0, width: 1)
    dly_ren_ff_din <= cat(spu_mactl_mamem_ren, spu_mactl_mamem_ren_dly1)
    spu_mactl_mamem_ren_dly2 <= dly_ren_ff_q[0]
    spu_mactl_mamem_ren_dly1 <= dly_ren_ff_q[1]
    dly_ren_ff_si <= lit(0, width: 2)
    perr_ff_din <= lit(1, width: 1)
    perr_ff_rst <= (spu_mactl_ctl_rst_local | spu_mactl_perr_rst)
    perr_ff_si <= lit(0, width: 1)
    perr_dly_ff_si <= lit(0, width: 1)
    spu_ifu_corr_err_w2_ff_si <= lit(0, width: 1)
    spu_ifu_int_w2_ff_si <= lit(0, width: 1)
    spu_ifu_mamem_unc_ff_si <= lit(0, width: 1)
    spu_mactl_ldxa_data_g2_sel_1_1 <= ((~spu_mactl_mpa_ldxa_g2) & spu_mactl_maaddr_ldxa_g2)
    spu_mactl_ldxa_data_g2_sel_2_2 <= (((~spu_mactl_mpa_ldxa_g2) & (~spu_mactl_maaddr_ldxa_g2)) & spu_mactl_manp_ldxa_g2)
    spu_mactl_ldxa_data_g2_sel_3_3 <= (((~spu_mactl_mpa_ldxa_g2) & (~spu_mactl_maaddr_ldxa_g2)) & (~spu_mactl_manp_ldxa_g2))
    spu_mactl_ldxa_data_g2_sel <= cat(
      spu_mactl_ldxa_data_g2_sel_3_3, spu_mactl_ldxa_data_g2_sel_2_2, spu_mactl_ldxa_data_g2_sel_1_1,
      spu_mactl_mpa_ldxa_g2
    )
    spu_mactl_ldxa_data_w_sel_s_0_0 <= (spu_mactl_ldxa_data_w_sel[0] | mux_drive_disable)
    spu_mactl_ldxa_data_w_sel_s_1_1 <= (spu_mactl_ldxa_data_w_sel[1] & (~mux_drive_disable))
    spu_mactl_ldxa_data_w_sel_s_2_2 <= (spu_mactl_ldxa_data_w_sel[2] & (~mux_drive_disable))
    spu_mactl_ldxa_data_w_sel_s_3_3 <= (spu_mactl_ldxa_data_w_sel[3] & (~mux_drive_disable))
    spu_mactl_ldxa_data_w_sel_s <= cat(
      spu_mactl_ldxa_data_w_sel_s_3_3, spu_mactl_ldxa_data_w_sel_s_2_2,
      spu_mactl_ldxa_data_w_sel_s_1_1, spu_mactl_ldxa_data_w_sel_s_0_0
    )
    spu_mactl_memmxsel_0_0 <= (spu_mactl_ldop_pre & (~mem_swap))
    spu_mactl_memmxsel_1_1 <= (spu_mactl_ldop_pre & mem_swap)
    spu_mactl_memmxsel_2_2 <= (~spu_mactl_ldop_pre)
    spu_mactl_memmxsel <= cat(spu_mactl_memmxsel_2_2, spu_mactl_memmxsel_1_1, spu_mactl_memmxsel_0_0)
    spu_mactl_mactl_reg_9_6 <= mactl_reg_ff_q[3..0]
    spu_mactl_mactl_reg_13_11 <= mactl_reg_ff_q[6..4]
    spu_mactl_mactl_reg <= cat(
      spu_mactl_mactl_reg_13_11, ctl_reg_busybit_ff_q, spu_mactl_mactl_reg_9_6, mactl_reg_len_ff_q
    )
  end
end
