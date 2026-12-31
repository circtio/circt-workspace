# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: exu_rml_ctl.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/exu/rtl/exu_rml_ctl.v:50 (fixed configuration)
class ExuRmlCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "exu_rml_ctl"
  end

  input :l2clk
  input :scan_in
  input :wmr_scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :spc_aclk_wmr
  input :tcu_scan_en
  input :dec_tid_p, width: 2
  input :dec_inst_d, width: 19
  input :dec_valid_e
  input :dec_thread_group
  input :tlu_flush_exu_b
  input :dec_flush_m
  input :dec_flush_b
  input :tlu_gl_thr0, width: 2
  input :tlu_gl_thr1, width: 2
  input :tlu_gl_thr2, width: 2
  input :tlu_gl_thr3, width: 2
  input :tlu_ccr_cwp_valid
  input :tlu_ccr_cwp_tid, width: 2
  input :tlu_cwp, width: 3
  input :mbi_run
  input :mbi_addr, width: 10
  input :mbi_irf_read_en
  input :mbi_irf_save_en
  input :mbi_irf_restore_en
  input :edp_rng_in_ff, width: 65
  input :edp_rd_ff_w, width: 32
  input :ect_misaligned_error_m
  input :ect_yreg_wr_w
  input :ect_tid_lth_w, width: 2
  input :exu_lsu_va_error_m
  input :exu_ecc_m
  input :edp_rs3_ecc_e, width: 8
  input :ect_tg_clken
  output :exu_y_data_e, width: 32
  output :exu_fill_m
  output :exu_spill_b
  output :exu_normal_b
  output :exu_cleanwin_b
  output :exu_wstate_b, width: 3
  output :exu_cwp_thr0, width: 3
  output :exu_cwp_thr1, width: 3
  output :exu_cwp_thr2, width: 3
  output :exu_cwp_thr3, width: 3
  output :exu_oddwin_b, width: 4
  output :exu_window_block_m
  output :exu_tlu_window_block
  output :exu_ecc_winop_flush_m
  output :exu_test_valid
  output :exu_test_tid, width: 2
  output :exu_test_addr, width: 5
  output :rml_test_valid_d
  output :rml_rng_data_out, width: 6
  output :rml_rng_rd_ctl, width: 5
  output :rml_rng_ack_ctl, width: 2
  output :rml_rng_ack_cwp_tid, width: 2
  output :rml_rng_ack_ecc_tid, width: 2
  output :rml_rng_ack_det_vld
  output :rml_rng_wt_imask_ctl
  output :rml_rng_wt_ccr_ctl
  output :rml_irf_ecc_data, width: 8
  output :rml_rng_ack_sel_ctl
  output :rml_rng_y_data, width: 32
  output :rml_irf_cwpswap_tid_m, width: 2
  output :rml_irf_old_lo_cwp_m, width: 3
  output :rml_irf_old_e_cwp_m, width: 2
  output :rml_irf_cwpswap_tid_b, width: 2
  output :rml_irf_new_lo_cwp_b, width: 3
  output :rml_irf_new_e_cwp_b, width: 2
  output :rml_irf_save_even_m
  output :rml_irf_save_odd_m
  output :rml_irf_save_local_m
  output :rml_irf_restore_even_b
  output :rml_irf_restore_odd_b
  output :rml_irf_restore_local_b
  output :rml_irf_global_tid, width: 2
  output :rml_irf_global_tid_ff, width: 2
  output :rml_irf_old_agp, width: 2
  output :rml_irf_new_agp_ff, width: 2
  output :rml_irf_save_global
  output :rml_irf_restore_global
  output :scan_out
  output :wmr_scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk_pm1
  wire :mbist_scanin
  wire :mbist_scanout
  wire :mbi_irf_save_en_p1
  wire :mbi_irf_restore_en_p1
  wire :mbi_run_lth
  wire :mbi_irf_read_en_p1
  wire :mbi_addr_lth, width: 10
  wire :mbi_irf_save_en_p2
  wire :mbi_irf_restore_en_p2
  wire :cwp_trap_scanin
  wire :cwp_trap_scanout
  wire :trap_ccr_cwp_valid
  wire :trap_ccr_cwp_tid, width: 2
  wire :trap_cwp, width: 3
  wire :inst, width: 19
  wire :d_return
  wire :d_save
  wire :d_restore
  wire :d_flushw
  wire :d_saved
  wire :d_restored
  wire :d_allclean
  wire :d_otherw
  wire :d_normalw
  wire :d_invalw
  wire :decoded_inst_d2e_scanin
  wire :decoded_inst_d2e_scanout
  wire :return_e
  wire :save_e
  wire :restore_e
  wire :flushw_e
  wire :saved_e
  wire :restored_e
  wire :allclean_e
  wire :otherw_e
  wire :normalw_e
  wire :invalw_e
  wire :decoded_inst_e2m_scanin
  wire :decoded_inst_e2m_scanout
  wire :return_m
  wire :save_m
  wire :restore_m
  wire :flushw_m
  wire :saved_m
  wire :restored_m
  wire :allclean_m
  wire :otherw_m
  wire :normalw_m
  wire :invalw_m
  wire :decoded_inst_m2b_scanin
  wire :decoded_inst_m2b_scanout
  wire :return_b
  wire :save_b
  wire :restore_b
  wire :saved_b
  wire :restored_b
  wire :allclean_b
  wire :otherw_b
  wire :normalw_b
  wire :invalw_b
  wire :decoded_inst_b2w_scanin
  wire :decoded_inst_b2w_scanout
  wire :return_w
  wire :save_w
  wire :restore_w
  wire :saved_w
  wire :restored_w
  wire :allclean_w
  wire :otherw_w
  wire :normalw_w
  wire :invalw_w
  wire :tid4_d, width: 4
  wire :tid_d, width: 2
  wire :tid_p2d2e2m2b2w_scanin
  wire :tid_p2d2e2m2b2w_scanout
  wire :tid_e, width: 2
  wire :tid_m, width: 2
  wire :tid_b, width: 2
  wire :tid_w, width: 2
  wire :tid4_e, width: 4
  wire :inst_vld_e2m2b2w_scanin
  wire :inst_vld_e2m2b2w_scanout
  wire :inst_vld_e
  wire :inst_vld_m
  wire :inst_vld_b
  wire :inst_vld_noflush_m
  wire :inst_vld_noflush_b
  wire :inst_vld_w
  wire :exception_detected_m
  wire :spill_detected_m
  wire :cleanwin_detected_m
  wire :address_error_detected_m
  wire :exception_detected_m2b_scanin
  wire :exception_detected_m2b_scanout
  wire :exception_detected_b
  wire :flush_exu_b2w_scanin
  wire :flush_exu_b2w_scanout
  wire :flush_exu_w
  wire :dec_flush_w
  wire :cansave_is0_m
  wire :cansave_m, width: 3
  wire :canrestore_is0_m
  wire :canrestore_m, width: 3
  wire :otherwin_is0_m
  wire :otherwin_m, width: 3
  wire :cleanwin4save_is0_m
  wire :cleanwin_m, width: 3
  wire :noflushwin_m
  wire :spill_m
  wire :cleanwin_exception_m
  wire :return_consider_m
  wire :exception_report_m2b_scanin
  wire :exception_report_m2b_scanout
  wire :spill_b
  wire :cleanwin_exception_b
  wire :otherwin_is0_b
  wire :wstate_b, width: 6
  wire :block_wrcwp
  wire :wrcwp_in_play_in
  wire :detected_wrpr_cwp
  wire :wrcwp_in_play
  wire :wrcwp_in_playf_scanin
  wire :wrcwp_in_playf_scanout
  wire :actual_wrpr_cwp
  wire :pr_wt_ff_scanin
  wire :pr_wt_ff_scanout
  wire :actual_wrpr_cwp_d
  wire :actual_wrpr_cwp_e
  wire :pr_wt_m
  wire :trap_ccr_cwp_ff_scanin
  wire :trap_ccr_cwp_ff_scanout
  wire :trap_ccr_cwp_valid_d
  wire :trap_ccr_cwp_valid_e
  wire :trap_ccr_cwp_valid_m
  wire :make_2nd_window_slot
  wire :ack_wrpr_cwp_done
  wire :rd_irf_ecc_valid
  wire :rd_irf_ecc_valid_lth
  wire :cwp_dec1_m, width: 3
  wire :cwp_m, width: 3
  wire :cwp_inc1_m, width: 3
  wire :cwp_inc2_m, width: 2
  wire :cwp_inc2_cansave_m, width: 3
  wire :slot_tid_m, width: 2
  wire :wrpr_cwp_tid_hold, width: 2
  wire :winblock_slot_tid_m2d2e2m_scanin
  wire :winblock_slot_tid_m2d2e2m_scanout
  wire :slot_tid_d, width: 2
  wire :slot_tid_e, width: 2
  wire :old_lo_tid_m, width: 2
  wire :old_lo_fetch_m
  wire :cwp_thr0, width: 3
  wire :cwp_thr1, width: 3
  wire :cwp_thr2, width: 3
  wire :cwp_thr3, width: 3
  wire :old_lo_cwp_inc1_m, width: 3
  wire :old_lo_cwp_inc1_m_unused
  wire :slot_old_cwp_inc1_m, width: 3
  wire :slot_old_cwp_inc1_m_unused
  wire :slot_new_cwp_inc1_m, width: 3
  wire :rml_irf_new_lo_cwp_m, width: 3
  wire :slot_new_cwp_inc1_m_unused
  wire :pr_new_cwp_wt, width: 3
  wire :new_e_cwp_m, width: 2
  wire :i_rml_restore_en_ff_scanin
  wire :i_rml_restore_en_ff_scanout
  wire :rml_irf_new_agp, width: 2
  wire :rml_irf_restore_even_b_ff
  wire :rml_irf_restore_odd_b_ff
  wire :rml_irf_restore_local_b_ff
  wire :rml_irf_restore_global_ff
  wire :raw_irf_cwpswap_tid_b, width: 2
  wire :raw_irf_new_e_cwp_b, width: 2
  wire :raw_irf_new_lo_cwp_b, width: 3
  wire :cwp_update_m
  wire :cwp_tid_m, width: 2
  wire :cwp_new_m, width: 3
  wire :cwp_m2b_scanin
  wire :cwp_m2b_scanout
  wire :cwp_tid_b, width: 2
  wire :cwp_new_b, width: 3
  wire :cwp_update_b
  wire :cwp_update_no_flush_exu_b
  wire :cwp_b2w_scanin
  wire :cwp_b2w_scanout
  wire :cwp_tid_w, width: 2
  wire :cwp_new_w, width: 3
  wire :cwp_update_w
  wire :cwp_next_w, width: 3
  wire :cwp_we_w, width: 4
  wire :cwp_pr_we, width: 4
  wire :cwp_thr0_next, width: 3
  wire :cwp_thr1_next, width: 3
  wire :cwp_thr2_next, width: 3
  wire :cwp_thr3_next, width: 3
  wire :gl_changed_thr0
  wire :gl_thr0, width: 2
  wire :gl_changed_thr1
  wire :gl_thr1, width: 2
  wire :gl_changed_thr2
  wire :gl_thr2, width: 2
  wire :gl_changed_thr3
  wire :gl_thr3, width: 2
  wire :gl_we, width: 4
  wire :gl_tid, width: 2
  wire :gl_changed
  wire :gl_thr0_next, width: 2
  wire :gl_thr1_next, width: 2
  wire :gl_thr2_next, width: 2
  wire :gl_thr3_next, width: 2
  wire :old_gl_ptr_wmr_scanin
  wire :old_gl_ptr_wmr_scanout
  wire :cansave_dec1_w, width: 3
  wire :cansave_w, width: 3
  wire :cansave_inc1_w, width: 3
  wire :canrestore_dec1_w, width: 3
  wire :canrestore_w, width: 3
  wire :canrestore_inc1_w, width: 3
  wire :otherwin_dec1_w, width: 3
  wire :otherwin_w, width: 3
  wire :cleanwin_inc1_w, width: 3
  wire :cleanwin_w, width: 3
  wire :otherwin_is0_w
  wire :cleanwin_is111_w
  wire :cansave_inc_w
  wire :cansave_dec_w
  wire :cansave_reset_w
  wire :cansave_update_w
  wire :cansave_next_w, width: 3
  wire :cansave_we_w, width: 4
  wire :cansave_pr_we, width: 4
  wire :pr_tid_ctl, width: 2
  wire :pr_wt_cansave_ctl
  wire :canrestore_inc_w
  wire :canrestore_dec_w
  wire :canrestore_0_w
  wire :canrestore_otherwin_w
  wire :canrestore_update_w
  wire :canrestore_next_w, width: 3
  wire :canrestore_normalwin_data_w, width: 3
  wire :otherwin_thr0, width: 3
  wire :otherwin_thr1, width: 3
  wire :otherwin_thr2, width: 3
  wire :otherwin_thr3, width: 3
  wire :canrestore_we_w, width: 4
  wire :canrestore_pr_we, width: 4
  wire :pr_wt_canrestore_ctl
  wire :otherwin_dec_w
  wire :otherwin_0_w
  wire :otherwin_canrestore_w
  wire :otherwin_update_w
  wire :otherwin_next_w, width: 3
  wire :otherwin_otherw_data_w, width: 3
  wire :otherwin_we_w, width: 4
  wire :canrestore_thr0, width: 3
  wire :canrestore_thr1, width: 3
  wire :canrestore_thr2, width: 3
  wire :canrestore_thr3, width: 3
  wire :otherwin_pr_we, width: 4
  wire :pr_wt_otherwin_ctl
  wire :cleanwin_inc_w
  wire :cleanwin_reset_w
  wire :cleanwin_update_w
  wire :cleanwin_next_w, width: 3
  wire :cleanwin_we_w, width: 4
  wire :cleanwin_pr_we, width: 4
  wire :pr_wt_cleanwin_ctl
  wire :wstate_pr_we, width: 4
  wire :pr_wt_wstate_ctl
  wire :cwp_new_update, width: 4
  wire :cwp_flushed, width: 4
  wire :cwp_oddwin_next, width: 4
  wire :cwp_oddwin_b, width: 4
  wire :cwp_speculative_scanin
  wire :cwp_speculative_scanout
  wire :cansave_thr0_next, width: 3
  wire :data_1f, width: 64
  wire :cansave_thr0, width: 3
  wire :cansave_thr1_next, width: 3
  wire :cansave_thr1, width: 3
  wire :cansave_thr2_next, width: 3
  wire :cansave_thr2, width: 3
  wire :cansave_thr3_next, width: 3
  wire :cansave_thr3, width: 3
  wire :cansave_thr0_next_l, width: 2
  wire :cansave_thr1_next_l, width: 2
  wire :cansave_thr2_next_l, width: 2
  wire :cansave_thr3_next_l, width: 2
  wire :cansave_pr_wmr_scanin
  wire :cansave_pr_wmr_scanout
  wire :cansave_thr0_l, width: 2
  wire :cansave_thr1_l, width: 2
  wire :cansave_thr2_l, width: 2
  wire :cansave_thr3_l, width: 2
  wire :cansave_e, width: 3
  wire :cansave_pr_rd, width: 3
  wire :cansave_e2m2b2w_scanin
  wire :cansave_e2m2b2w_scanout
  wire :cansave_b, width: 3
  wire :canrestore_thr0_next, width: 3
  wire :canrestore_thr1_next, width: 3
  wire :canrestore_thr2_next, width: 3
  wire :canrestore_thr3_next, width: 3
  wire :canrestore_pr_wmr_scanin
  wire :canrestore_pr_wmr_scanout
  wire :canrestore_e, width: 3
  wire :canrestore_pr_rd, width: 3
  wire :canrestore_e2m2b2w_scanin
  wire :canrestore_e2m2b2w_scanout
  wire :canrestore_b, width: 3
  wire :otherwin_thr0_next, width: 3
  wire :otherwin_thr1_next, width: 3
  wire :otherwin_thr2_next, width: 3
  wire :otherwin_thr3_next, width: 3
  wire :otherwin_pr_wmr_scanin
  wire :otherwin_pr_wmr_scanout
  wire :otherwin_e, width: 3
  wire :otherwin_pr_rd, width: 3
  wire :otherwin_e2m2b2w_scanin
  wire :otherwin_e2m2b2w_scanout
  wire :otherwin_b, width: 3
  wire :cleanwin_thr0_next, width: 3
  wire :cleanwin_thr0, width: 3
  wire :cleanwin_thr1_next, width: 3
  wire :cleanwin_thr1, width: 3
  wire :cleanwin_thr2_next, width: 3
  wire :cleanwin_thr2, width: 3
  wire :cleanwin_thr3_next, width: 3
  wire :cleanwin_thr3, width: 3
  wire :cleanwin_thr0_next_l, width: 3
  wire :cleanwin_thr1_next_l, width: 3
  wire :cleanwin_thr2_next_l, width: 3
  wire :cleanwin_thr3_next_l, width: 3
  wire :cleanwin_pr_wmr_scanin
  wire :cleanwin_pr_wmr_scanout
  wire :cleanwin_thr0_l, width: 3
  wire :cleanwin_thr1_l, width: 3
  wire :cleanwin_thr2_l, width: 3
  wire :cleanwin_thr3_l, width: 3
  wire :cleanwin_e, width: 3
  wire :cleanwin_pr_rd, width: 3
  wire :cleanwin_e2m2b2w_scanin
  wire :cleanwin_e2m2b2w_scanout
  wire :cleanwin_b, width: 3
  wire :wstate_thr0_next, width: 6
  wire :wstate_thr0, width: 6
  wire :wstate_thr1_next, width: 6
  wire :wstate_thr1, width: 6
  wire :wstate_thr2_next, width: 6
  wire :wstate_thr2, width: 6
  wire :wstate_thr3_next, width: 6
  wire :wstate_thr3, width: 6
  wire :wstate_pr_wmr_scanin
  wire :wstate_pr_wmr_scanout
  wire :wstate_pr_rd, width: 6
  wire :cwp_pr_wmr_scanin
  wire :cwp_pr_wmr_scanout
  wire :cwp_e, width: 3
  wire :cwp_pr_rd, width: 3
  wire :cwp_e2m2b2w_scanin
  wire :cwp_e2m2b2w_scanout
  wire :ctl_1f
  wire :pr_relevent
  wire :asr_relevent
  wire :asi_relevent
  wire :detected_empty_pkt
  wire :pr_tid, width: 2
  wire :match_cwp
  wire :match_cansave
  wire :match_canrestore
  wire :match_cleanwin
  wire :match_otherwin
  wire :match_wstate
  wire :match_yreg
  wire :match_ccr
  wire :match_imask
  wire :match_irf_ecc
  wire :pr_rd
  wire :send_ack, width: 2
  wire :pr_rd_src, width: 6
  wire :pr_wt_src, width: 6
  wire :detected_rd_irf_ecc
  wire :rd_irf_ecc_addr, width: 5
  wire :pr_addr_ctl, width: 5
  wire :pipe_rd_irf_ecc_valid_pp2p2d2e_scanin
  wire :pipe_rd_irf_ecc_valid_pp2p2d2e_scanout
  wire :test_valid_p
  wire :ack_irf_ecc_done
  wire :wrpr_cwp_tid_next, width: 2
  wire :save_wrpr_cwp_tid_scanin
  wire :save_wrpr_cwp_tid_scanout
  wire :rd_irf_tid_next, width: 2
  wire :rd_irf_tid_hold, width: 2
  wire :save_rd_irf_tid_scanin
  wire :save_rd_irf_tid_scanout
  wire :pr_wt_cwp_ctl
  wire :pr_new_cwp_wt_hold, width: 3
  wire :save_wrpr_cwp_scanin
  wire :save_wrpr_cwp_scanout
  wire :send_ack_wrpr_cwp
  wire :done_wrpr_cwp_hold
  wire :done_wrpr_cwp
  wire :save_done_wrpr_cwp_scanin
  wire :save_done_wrpr_cwp_scanout
  wire :send_ack_irf_ecc
  wire :done_irf_ecc_hold
  wire :done_irf_ecc
  wire :save_done_irf_ecc_scanin
  wire :save_done_irf_ecc_scanout
  wire :irf_ecc_data, width: 8
  wire :irf_ecc_data_hold, width: 8
  wire :save_irf_ecc_data_scanin
  wire :save_irf_ecc_data_scanout
  wire :pipe_ack_irf_ecc_scanin
  wire :pipe_ack_irf_ecc_scanout
  wire :send_ack_irf_ecc_piped
  wire :asr_rd_src, width: 3
  wire :asr_wt_src, width: 3
  wire :asr_ctl_scanin
  wire :asr_ctl_scanout
  wire :pr_rd_ctl
  wire :pr_rd_src_ctl, width: 6
  wire :asi_rd_imask_ctl
  wire :asr_rd_ccr_ctl
  wire :asr_rd_yreg_ctl
  wire :asi_wt_imask_ctl
  wire :asr_wt_ccr_ctl
  wire :asr_wt_yreg_ctl
  wire :l1clk_pm2
  wire :yreg_rng_we, width: 4
  wire :yreg_w_we, width: 4
  wire :arch_yreg_tid0_in, width: 32
  wire :arch_yreg_tid0_ff, width: 32
  wire :arch_yreg_tid1_in, width: 32
  wire :arch_yreg_tid1_ff, width: 32
  wire :arch_yreg_tid2_in, width: 32
  wire :arch_yreg_tid2_ff, width: 32
  wire :arch_yreg_tid3_in, width: 32
  wire :arch_yreg_tid3_ff, width: 32
  wire :i_yreg0_ff_wmr_scanin
  wire :i_yreg0_ff_wmr_scanout
  wire :i_yreg1_ff_wmr_scanin
  wire :i_yreg1_ff_wmr_scanout
  wire :i_yreg2_ff_wmr_scanin
  wire :i_yreg2_ff_wmr_scanout
  wire :i_yreg3_ff_wmr_scanin
  wire :i_yreg3_ff_wmr_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :mbist_din, width: 16
  wire :mbist_dout, width: 16
  wire :cwp_trap_din, width: 6
  wire :cwp_trap_dout, width: 6
  wire :decoded_inst_d2e_din, width: 10
  wire :decoded_inst_d2e_dout, width: 10
  wire :decoded_inst_e2m_din, width: 10
  wire :decoded_inst_e2m_dout, width: 10
  wire :decoded_inst_m2b_din, width: 9
  wire :decoded_inst_m2b_dout, width: 9
  wire :decoded_inst_b2w_din, width: 9
  wire :decoded_inst_b2w_dout, width: 9
  wire :tid_p2d2e2m2b2w_din, width: 14
  wire :tid_p2d2e2m2b2w_dout, width: 14
  wire :inst_vld_e2m2b2w_din, width: 3
  wire :inst_vld_e2m2b2w_dout, width: 3
  wire :flush_exu_b2w_din, width: 2
  wire :flush_exu_b2w_dout, width: 2
  wire :exception_report_m2b_din, width: 3
  wire :exception_report_m2b_dout, width: 3
  wire :pr_wt_ff_din, width: 3
  wire :pr_wt_ff_dout, width: 3
  wire :trap_ccr_cwp_ff_din, width: 3
  wire :trap_ccr_cwp_ff_dout, width: 3
  wire :winblock_slot_tid_m2d2e2m_din, width: 6
  wire :winblock_slot_tid_m2d2e2m_dout, width: 6
  wire :i_rml_restore_en_ff_din, width: 15
  wire :i_rml_restore_en_ff_dout, width: 15
  wire :cwp_m2b_din, width: 6
  wire :cwp_m2b_dout, width: 6
  wire :cwp_b2w_din, width: 6
  wire :cwp_b2w_dout, width: 6
  wire :old_gl_ptr_din, width: 8
  wire :old_gl_ptr_dout, width: 8
  wire :cwp_speculative_dout, width: 4
  wire :cansave_pr_din, width: 12
  wire :cansave_pr_dout, width: 12
  wire :cansave_e2m2b2w_din, width: 9
  wire :cansave_e2m2b2w_dout, width: 9
  wire :canrestore_pr_din, width: 12
  wire :canrestore_pr_dout, width: 12
  wire :canrestore_e2m2b2w_din, width: 9
  wire :canrestore_e2m2b2w_dout, width: 9
  wire :otherwin_pr_din, width: 12
  wire :otherwin_pr_dout, width: 12
  wire :otherwin_e2m2b2w_din, width: 9
  wire :otherwin_e2m2b2w_dout, width: 9
  wire :cleanwin_pr_din, width: 12
  wire :cleanwin_pr_dout, width: 12
  wire :cleanwin_e2m2b2w_din, width: 9
  wire :cleanwin_e2m2b2w_dout, width: 9
  wire :wstate_pr_din, width: 24
  wire :wstate_pr_dout, width: 24
  wire :cwp_pr_din, width: 12
  wire :cwp_pr_dout, width: 12
  wire :cwp_e2m2b2w_dout, width: 3
  wire :pipe_rd_irf_ecc_valid_pp2p2d2e_din, width: 4
  wire :pipe_rd_irf_ecc_valid_pp2p2d2e_dout, width: 4
  wire :save_wrpr_cwp_tid_dout, width: 2
  wire :save_rd_irf_tid_dout, width: 2
  wire :save_wrpr_cwp_dout, width: 3
  wire :save_done_wrpr_cwp_dout
  wire :save_done_irf_ecc_dout
  wire :save_irf_ecc_data_dout, width: 8
  wire :pipe_ack_irf_ecc_dout
  wire :asr_ctl_din, width: 26
  wire :asr_ctl_dout, width: 26
  wire :clkgen_pm2_l1en
  wire :i_yreg0_ff_dout, width: 32
  wire :i_yreg1_ff_dout, width: 32
  wire :i_yreg2_ff_dout, width: 32
  wire :i_yreg3_ff_dout, width: 32
  wire :inst_0_0
  wire :inst_18_6, width: 13
  wire :cwp_inc2_cansave_m_0_0
  wire :cwp_inc2_cansave_m_1_1
  wire :cwp_inc2_cansave_m_2_2
  wire :cwp_we_w_0_0
  wire :cwp_we_w_1_1
  wire :cwp_we_w_2_2
  wire :cwp_we_w_3_3
  wire :cwp_pr_we_0_0
  wire :cwp_pr_we_1_1
  wire :cwp_pr_we_2_2
  wire :cwp_pr_we_3_3
  wire :gl_tid_0_0
  wire :gl_tid_1_1
  wire :cansave_we_w_0_0
  wire :cansave_we_w_1_1
  wire :cansave_we_w_2_2
  wire :cansave_we_w_3_3
  wire :cansave_pr_we_0_0
  wire :cansave_pr_we_1_1
  wire :cansave_pr_we_2_2
  wire :cansave_pr_we_3_3
  wire :canrestore_we_w_0_0
  wire :canrestore_we_w_1_1
  wire :canrestore_we_w_2_2
  wire :canrestore_we_w_3_3
  wire :canrestore_pr_we_0_0
  wire :canrestore_pr_we_1_1
  wire :canrestore_pr_we_2_2
  wire :canrestore_pr_we_3_3
  wire :otherwin_we_w_0_0
  wire :otherwin_we_w_1_1
  wire :otherwin_we_w_2_2
  wire :otherwin_we_w_3_3
  wire :otherwin_pr_we_0_0
  wire :otherwin_pr_we_1_1
  wire :otherwin_pr_we_2_2
  wire :otherwin_pr_we_3_3
  wire :cleanwin_we_w_0_0
  wire :cleanwin_we_w_1_1
  wire :cleanwin_we_w_2_2
  wire :cleanwin_we_w_3_3
  wire :cleanwin_pr_we_0_0
  wire :cleanwin_pr_we_1_1
  wire :cleanwin_pr_we_2_2
  wire :cleanwin_pr_we_3_3
  wire :wstate_pr_we_0_0
  wire :wstate_pr_we_1_1
  wire :wstate_pr_we_2_2
  wire :wstate_pr_we_3_3
  wire :cwp_new_update_0_0
  wire :cwp_new_update_1_1
  wire :cwp_new_update_2_2
  wire :cwp_new_update_3_3
  wire :cwp_flushed_0_0
  wire :cwp_flushed_1_1
  wire :cwp_flushed_2_2
  wire :cwp_flushed_3_3
  wire :cwp_oddwin_next_0_0
  wire :cwp_oddwin_next_1_1
  wire :cwp_oddwin_next_2_2
  wire :cwp_oddwin_next_3_3
  wire :cansave_thr0_0_0
  wire :cansave_thr0_2_1, width: 2
  wire :cansave_thr1_0_0
  wire :cansave_thr1_2_1, width: 2
  wire :cansave_thr2_0_0
  wire :cansave_thr2_2_1, width: 2
  wire :cansave_thr3_0_0
  wire :cansave_thr3_2_1, width: 2
  wire :data_1f_7_0, width: 8
  wire :data_1f_63_48, width: 16
  wire :send_ack_0_0
  wire :pr_rd_src_0_0
  wire :pr_rd_src_1_1
  wire :pr_rd_src_2_2
  wire :pr_rd_src_3_3
  wire :pr_rd_src_4_4
  wire :pr_rd_src_5_5
  wire :pr_wt_src_0_0
  wire :pr_wt_src_1_1
  wire :pr_wt_src_2_2
  wire :pr_wt_src_3_3
  wire :pr_wt_src_4_4
  wire :pr_wt_src_5_5
  wire :asr_rd_src_0_0
  wire :asr_rd_src_1_1
  wire :asr_rd_src_2_2
  wire :asr_wt_src_0_0
  wire :asr_wt_src_1_1
  wire :asr_wt_src_2_2
  wire :rml_rng_data_out_2_0, width: 3
  wire :rml_rng_data_out_5_3, width: 3
  wire :yreg_rng_we_0_0
  wire :yreg_rng_we_1_1
  wire :yreg_rng_we_2_2
  wire :yreg_rng_we_3_3
  wire :yreg_w_we_0_0
  wire :yreg_w_we_1_1
  wire :yreg_w_we_2_2
  wire :yreg_w_we_3_3

  instance :clkgen_pm1, ExuRmlCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm1, :l2clk]
  port :ect_tg_clken => [:clkgen_pm1, :l1en]
  port :pce_ov => [:clkgen_pm1, :pce_ov]
  port :stop => [:clkgen_pm1, :stop]
  port :se => [:clkgen_pm1, :se]
  port [:clkgen_pm1, :l1clk] => :l1clk_pm1

  instance :mbist, ExuRmlCtlMsffCtlMacroWidth16
  port :mbist_din => [:mbist, :din]
  port :l1clk_pm1 => [:mbist, :l1clk]
  port :mbist_scanin => [:mbist, :scan_in]
  port :siclk => [:mbist, :siclk]
  port :soclk => [:mbist, :soclk]
  port [:mbist, :dout] => :mbist_dout
  port [:mbist, :scan_out] => :mbist_scanout

  instance :cwp_trap, ExuRmlCtlMsffCtlMacroWidth6
  port :cwp_trap_din => [:cwp_trap, :din]
  port :l1clk_pm1 => [:cwp_trap, :l1clk]
  port :cwp_trap_scanin => [:cwp_trap, :scan_in]
  port :siclk => [:cwp_trap, :siclk]
  port :soclk => [:cwp_trap, :soclk]
  port [:cwp_trap, :dout] => :cwp_trap_dout
  port [:cwp_trap, :scan_out] => :cwp_trap_scanout

  instance :decoded_inst_d2e, ExuRmlCtlMsffCtlMacroWidth10
  port :decoded_inst_d2e_din => [:decoded_inst_d2e, :din]
  port :l1clk_pm1 => [:decoded_inst_d2e, :l1clk]
  port :decoded_inst_d2e_scanin => [:decoded_inst_d2e, :scan_in]
  port :siclk => [:decoded_inst_d2e, :siclk]
  port :soclk => [:decoded_inst_d2e, :soclk]
  port [:decoded_inst_d2e, :dout] => :decoded_inst_d2e_dout
  port [:decoded_inst_d2e, :scan_out] => :decoded_inst_d2e_scanout

  instance :decoded_inst_e2m, ExuRmlCtlMsffCtlMacroWidth10
  port :decoded_inst_e2m_din => [:decoded_inst_e2m, :din]
  port :l1clk_pm1 => [:decoded_inst_e2m, :l1clk]
  port :decoded_inst_e2m_scanin => [:decoded_inst_e2m, :scan_in]
  port :siclk => [:decoded_inst_e2m, :siclk]
  port :soclk => [:decoded_inst_e2m, :soclk]
  port [:decoded_inst_e2m, :dout] => :decoded_inst_e2m_dout
  port [:decoded_inst_e2m, :scan_out] => :decoded_inst_e2m_scanout

  instance :decoded_inst_m2b, ExuRmlCtlMsffCtlMacroWidth9
  port :decoded_inst_m2b_din => [:decoded_inst_m2b, :din]
  port :l1clk_pm1 => [:decoded_inst_m2b, :l1clk]
  port :decoded_inst_m2b_scanin => [:decoded_inst_m2b, :scan_in]
  port :siclk => [:decoded_inst_m2b, :siclk]
  port :soclk => [:decoded_inst_m2b, :soclk]
  port [:decoded_inst_m2b, :dout] => :decoded_inst_m2b_dout
  port [:decoded_inst_m2b, :scan_out] => :decoded_inst_m2b_scanout

  instance :decoded_inst_b2w, ExuRmlCtlMsffCtlMacroWidth9
  port :decoded_inst_b2w_din => [:decoded_inst_b2w, :din]
  port :l1clk_pm1 => [:decoded_inst_b2w, :l1clk]
  port :decoded_inst_b2w_scanin => [:decoded_inst_b2w, :scan_in]
  port :siclk => [:decoded_inst_b2w, :siclk]
  port :soclk => [:decoded_inst_b2w, :soclk]
  port [:decoded_inst_b2w, :dout] => :decoded_inst_b2w_dout
  port [:decoded_inst_b2w, :scan_out] => :decoded_inst_b2w_scanout

  instance :tid_p2d2e2m2b2w, ExuRmlCtlMsffCtlMacroWidth14
  port :tid_p2d2e2m2b2w_din => [:tid_p2d2e2m2b2w, :din]
  port :l1clk_pm1 => [:tid_p2d2e2m2b2w, :l1clk]
  port :tid_p2d2e2m2b2w_scanin => [:tid_p2d2e2m2b2w, :scan_in]
  port :siclk => [:tid_p2d2e2m2b2w, :siclk]
  port :soclk => [:tid_p2d2e2m2b2w, :soclk]
  port [:tid_p2d2e2m2b2w, :dout] => :tid_p2d2e2m2b2w_dout
  port [:tid_p2d2e2m2b2w, :scan_out] => :tid_p2d2e2m2b2w_scanout

  instance :inst_vld_e2m2b2w, ExuRmlCtlMsffCtlMacroWidth3
  port :inst_vld_e2m2b2w_din => [:inst_vld_e2m2b2w, :din]
  port :l1clk_pm1 => [:inst_vld_e2m2b2w, :l1clk]
  port :inst_vld_e2m2b2w_scanin => [:inst_vld_e2m2b2w, :scan_in]
  port :siclk => [:inst_vld_e2m2b2w, :siclk]
  port :soclk => [:inst_vld_e2m2b2w, :soclk]
  port [:inst_vld_e2m2b2w, :dout] => :inst_vld_e2m2b2w_dout
  port [:inst_vld_e2m2b2w, :scan_out] => :inst_vld_e2m2b2w_scanout

  instance :exception_detected_m2b, ExuRmlCtlMsffCtlMacroWidth1
  port :exception_detected_m => [:exception_detected_m2b, :din]
  port :l1clk_pm1 => [:exception_detected_m2b, :l1clk]
  port :exception_detected_m2b_scanin => [:exception_detected_m2b, :scan_in]
  port :siclk => [:exception_detected_m2b, :siclk]
  port :soclk => [:exception_detected_m2b, :soclk]
  port [:exception_detected_m2b, :dout] => :exception_detected_b
  port [:exception_detected_m2b, :scan_out] => :exception_detected_m2b_scanout

  instance :flush_exu_b2w, ExuRmlCtlMsffCtlMacroWidth2
  port :flush_exu_b2w_din => [:flush_exu_b2w, :din]
  port :l1clk_pm1 => [:flush_exu_b2w, :l1clk]
  port :flush_exu_b2w_scanin => [:flush_exu_b2w, :scan_in]
  port :siclk => [:flush_exu_b2w, :siclk]
  port :soclk => [:flush_exu_b2w, :soclk]
  port [:flush_exu_b2w, :dout] => :flush_exu_b2w_dout
  port [:flush_exu_b2w, :scan_out] => :flush_exu_b2w_scanout

  instance :exception_report_m2b, ExuRmlCtlMsffCtlMacroWidth3
  port :exception_report_m2b_din => [:exception_report_m2b, :din]
  port :l1clk_pm1 => [:exception_report_m2b, :l1clk]
  port :exception_report_m2b_scanin => [:exception_report_m2b, :scan_in]
  port :siclk => [:exception_report_m2b, :siclk]
  port :soclk => [:exception_report_m2b, :soclk]
  port [:exception_report_m2b, :dout] => :exception_report_m2b_dout
  port [:exception_report_m2b, :scan_out] => :exception_report_m2b_scanout

  instance :wrcwp_in_playf, ExuRmlCtlMsffCtlMacroWidth1
  port :wrcwp_in_play_in => [:wrcwp_in_playf, :din]
  port :l1clk_pm1 => [:wrcwp_in_playf, :l1clk]
  port :wrcwp_in_playf_scanin => [:wrcwp_in_playf, :scan_in]
  port :siclk => [:wrcwp_in_playf, :siclk]
  port :soclk => [:wrcwp_in_playf, :soclk]
  port [:wrcwp_in_playf, :dout] => :wrcwp_in_play
  port [:wrcwp_in_playf, :scan_out] => :wrcwp_in_playf_scanout

  instance :pr_wt_ff, ExuRmlCtlMsffCtlMacroWidth3
  port :pr_wt_ff_din => [:pr_wt_ff, :din]
  port :l1clk_pm1 => [:pr_wt_ff, :l1clk]
  port :pr_wt_ff_scanin => [:pr_wt_ff, :scan_in]
  port :siclk => [:pr_wt_ff, :siclk]
  port :soclk => [:pr_wt_ff, :soclk]
  port [:pr_wt_ff, :dout] => :pr_wt_ff_dout
  port [:pr_wt_ff, :scan_out] => :pr_wt_ff_scanout

  instance :trap_ccr_cwp_ff, ExuRmlCtlMsffCtlMacroWidth3
  port :trap_ccr_cwp_ff_din => [:trap_ccr_cwp_ff, :din]
  port :l1clk_pm1 => [:trap_ccr_cwp_ff, :l1clk]
  port :trap_ccr_cwp_ff_scanin => [:trap_ccr_cwp_ff, :scan_in]
  port :siclk => [:trap_ccr_cwp_ff, :siclk]
  port :soclk => [:trap_ccr_cwp_ff, :soclk]
  port [:trap_ccr_cwp_ff, :dout] => :trap_ccr_cwp_ff_dout
  port [:trap_ccr_cwp_ff, :scan_out] => :trap_ccr_cwp_ff_scanout

  instance :winblock_slot_tid_m2d2e2m, ExuRmlCtlMsffCtlMacroWidth6
  port :winblock_slot_tid_m2d2e2m_din => [:winblock_slot_tid_m2d2e2m, :din]
  port :l1clk_pm1 => [:winblock_slot_tid_m2d2e2m, :l1clk]
  port :winblock_slot_tid_m2d2e2m_scanin => [:winblock_slot_tid_m2d2e2m, :scan_in]
  port :siclk => [:winblock_slot_tid_m2d2e2m, :siclk]
  port :soclk => [:winblock_slot_tid_m2d2e2m, :soclk]
  port [:winblock_slot_tid_m2d2e2m, :dout] => :winblock_slot_tid_m2d2e2m_dout
  port [:winblock_slot_tid_m2d2e2m, :scan_out] => :winblock_slot_tid_m2d2e2m_scanout

  instance :i_rml_restore_en_ff, ExuRmlCtlMsffCtlMacroWidth15
  port :i_rml_restore_en_ff_din => [:i_rml_restore_en_ff, :din]
  port :l1clk_pm1 => [:i_rml_restore_en_ff, :l1clk]
  port :i_rml_restore_en_ff_scanin => [:i_rml_restore_en_ff, :scan_in]
  port :siclk => [:i_rml_restore_en_ff, :siclk]
  port :soclk => [:i_rml_restore_en_ff, :soclk]
  port [:i_rml_restore_en_ff, :dout] => :i_rml_restore_en_ff_dout
  port [:i_rml_restore_en_ff, :scan_out] => :i_rml_restore_en_ff_scanout

  instance :cwp_m2b, ExuRmlCtlMsffCtlMacroWidth6
  port :cwp_m2b_din => [:cwp_m2b, :din]
  port :l1clk_pm1 => [:cwp_m2b, :l1clk]
  port :cwp_m2b_scanin => [:cwp_m2b, :scan_in]
  port :siclk => [:cwp_m2b, :siclk]
  port :soclk => [:cwp_m2b, :soclk]
  port [:cwp_m2b, :dout] => :cwp_m2b_dout
  port [:cwp_m2b, :scan_out] => :cwp_m2b_scanout

  instance :cwp_b2w, ExuRmlCtlMsffCtlMacroWidth6
  port :cwp_b2w_din => [:cwp_b2w, :din]
  port :l1clk_pm1 => [:cwp_b2w, :l1clk]
  port :cwp_b2w_scanin => [:cwp_b2w, :scan_in]
  port :siclk => [:cwp_b2w, :siclk]
  port :soclk => [:cwp_b2w, :soclk]
  port [:cwp_b2w, :dout] => :cwp_b2w_dout
  port [:cwp_b2w, :scan_out] => :cwp_b2w_scanout

  instance :old_gl_ptr, ExuRmlCtlMsffCtlMacroWidth8
  port :old_gl_ptr_din => [:old_gl_ptr, :din]
  port :l1clk_pm1 => [:old_gl_ptr, :l1clk]
  port :old_gl_ptr_wmr_scanin => [:old_gl_ptr, :scan_in]
  port :spc_aclk_wmr => [:old_gl_ptr, :siclk]
  port :soclk => [:old_gl_ptr, :soclk]
  port [:old_gl_ptr, :dout] => :old_gl_ptr_dout
  port [:old_gl_ptr, :scan_out] => :old_gl_ptr_wmr_scanout

  instance :cwp_speculative, ExuRmlCtlMsffCtlMacroWidth4
  port :cwp_oddwin_next => [:cwp_speculative, :din]
  port :l1clk_pm1 => [:cwp_speculative, :l1clk]
  port :cwp_speculative_scanin => [:cwp_speculative, :scan_in]
  port :siclk => [:cwp_speculative, :siclk]
  port :soclk => [:cwp_speculative, :soclk]
  port [:cwp_speculative, :dout] => :cwp_speculative_dout
  port [:cwp_speculative, :scan_out] => :cwp_speculative_scanout

  instance :cansave_pr, ExuRmlCtlMsffCtlMacroWidth12
  port :cansave_pr_din => [:cansave_pr, :din]
  port :l1clk_pm1 => [:cansave_pr, :l1clk]
  port :cansave_pr_wmr_scanin => [:cansave_pr, :scan_in]
  port :spc_aclk_wmr => [:cansave_pr, :siclk]
  port :soclk => [:cansave_pr, :soclk]
  port [:cansave_pr, :dout] => :cansave_pr_dout
  port [:cansave_pr, :scan_out] => :cansave_pr_wmr_scanout

  instance :cansave_e2m2b2w, ExuRmlCtlMsffCtlMacroWidth9
  port :cansave_e2m2b2w_din => [:cansave_e2m2b2w, :din]
  port :l1clk_pm1 => [:cansave_e2m2b2w, :l1clk]
  port :cansave_e2m2b2w_scanin => [:cansave_e2m2b2w, :scan_in]
  port :siclk => [:cansave_e2m2b2w, :siclk]
  port :soclk => [:cansave_e2m2b2w, :soclk]
  port [:cansave_e2m2b2w, :dout] => :cansave_e2m2b2w_dout
  port [:cansave_e2m2b2w, :scan_out] => :cansave_e2m2b2w_scanout

  instance :canrestore_pr, ExuRmlCtlMsffCtlMacroWidth12
  port :canrestore_pr_din => [:canrestore_pr, :din]
  port :l1clk_pm1 => [:canrestore_pr, :l1clk]
  port :canrestore_pr_wmr_scanin => [:canrestore_pr, :scan_in]
  port :spc_aclk_wmr => [:canrestore_pr, :siclk]
  port :soclk => [:canrestore_pr, :soclk]
  port [:canrestore_pr, :dout] => :canrestore_pr_dout
  port [:canrestore_pr, :scan_out] => :canrestore_pr_wmr_scanout

  instance :canrestore_e2m2b2w, ExuRmlCtlMsffCtlMacroWidth9
  port :canrestore_e2m2b2w_din => [:canrestore_e2m2b2w, :din]
  port :l1clk_pm1 => [:canrestore_e2m2b2w, :l1clk]
  port :canrestore_e2m2b2w_scanin => [:canrestore_e2m2b2w, :scan_in]
  port :siclk => [:canrestore_e2m2b2w, :siclk]
  port :soclk => [:canrestore_e2m2b2w, :soclk]
  port [:canrestore_e2m2b2w, :dout] => :canrestore_e2m2b2w_dout
  port [:canrestore_e2m2b2w, :scan_out] => :canrestore_e2m2b2w_scanout

  instance :otherwin_pr, ExuRmlCtlMsffCtlMacroWidth12
  port :otherwin_pr_din => [:otherwin_pr, :din]
  port :l1clk_pm1 => [:otherwin_pr, :l1clk]
  port :otherwin_pr_wmr_scanin => [:otherwin_pr, :scan_in]
  port :spc_aclk_wmr => [:otherwin_pr, :siclk]
  port :soclk => [:otherwin_pr, :soclk]
  port [:otherwin_pr, :dout] => :otherwin_pr_dout
  port [:otherwin_pr, :scan_out] => :otherwin_pr_wmr_scanout

  instance :otherwin_e2m2b2w, ExuRmlCtlMsffCtlMacroWidth9
  port :otherwin_e2m2b2w_din => [:otherwin_e2m2b2w, :din]
  port :l1clk_pm1 => [:otherwin_e2m2b2w, :l1clk]
  port :otherwin_e2m2b2w_scanin => [:otherwin_e2m2b2w, :scan_in]
  port :siclk => [:otherwin_e2m2b2w, :siclk]
  port :soclk => [:otherwin_e2m2b2w, :soclk]
  port [:otherwin_e2m2b2w, :dout] => :otherwin_e2m2b2w_dout
  port [:otherwin_e2m2b2w, :scan_out] => :otherwin_e2m2b2w_scanout

  instance :cleanwin_pr, ExuRmlCtlMsffCtlMacroWidth12
  port :cleanwin_pr_din => [:cleanwin_pr, :din]
  port :l1clk_pm1 => [:cleanwin_pr, :l1clk]
  port :cleanwin_pr_wmr_scanin => [:cleanwin_pr, :scan_in]
  port :spc_aclk_wmr => [:cleanwin_pr, :siclk]
  port :soclk => [:cleanwin_pr, :soclk]
  port [:cleanwin_pr, :dout] => :cleanwin_pr_dout
  port [:cleanwin_pr, :scan_out] => :cleanwin_pr_wmr_scanout

  instance :cleanwin_e2m2b2w, ExuRmlCtlMsffCtlMacroWidth9
  port :cleanwin_e2m2b2w_din => [:cleanwin_e2m2b2w, :din]
  port :l1clk_pm1 => [:cleanwin_e2m2b2w, :l1clk]
  port :cleanwin_e2m2b2w_scanin => [:cleanwin_e2m2b2w, :scan_in]
  port :siclk => [:cleanwin_e2m2b2w, :siclk]
  port :soclk => [:cleanwin_e2m2b2w, :soclk]
  port [:cleanwin_e2m2b2w, :dout] => :cleanwin_e2m2b2w_dout
  port [:cleanwin_e2m2b2w, :scan_out] => :cleanwin_e2m2b2w_scanout

  instance :wstate_pr, ExuRmlCtlMsffCtlMacroWidth24
  port :wstate_pr_din => [:wstate_pr, :din]
  port :l1clk_pm1 => [:wstate_pr, :l1clk]
  port :wstate_pr_wmr_scanin => [:wstate_pr, :scan_in]
  port :spc_aclk_wmr => [:wstate_pr, :siclk]
  port :soclk => [:wstate_pr, :soclk]
  port [:wstate_pr, :dout] => :wstate_pr_dout
  port [:wstate_pr, :scan_out] => :wstate_pr_wmr_scanout

  instance :cwp_pr, ExuRmlCtlMsffCtlMacroWidth12
  port :cwp_pr_din => [:cwp_pr, :din]
  port :l1clk_pm1 => [:cwp_pr, :l1clk]
  port :cwp_pr_wmr_scanin => [:cwp_pr, :scan_in]
  port :spc_aclk_wmr => [:cwp_pr, :siclk]
  port :soclk => [:cwp_pr, :soclk]
  port [:cwp_pr, :dout] => :cwp_pr_dout
  port [:cwp_pr, :scan_out] => :cwp_pr_wmr_scanout

  instance :cwp_e2m2b2w, ExuRmlCtlMsffCtlMacroWidth3
  port :cwp_e => [:cwp_e2m2b2w, :din]
  port :l1clk_pm1 => [:cwp_e2m2b2w, :l1clk]
  port :cwp_e2m2b2w_scanin => [:cwp_e2m2b2w, :scan_in]
  port :siclk => [:cwp_e2m2b2w, :siclk]
  port :soclk => [:cwp_e2m2b2w, :soclk]
  port [:cwp_e2m2b2w, :dout] => :cwp_e2m2b2w_dout
  port [:cwp_e2m2b2w, :scan_out] => :cwp_e2m2b2w_scanout

  instance :pipe_rd_irf_ecc_valid_pp2p2d2e, ExuRmlCtlMsffCtlMacroWidth4
  port :pipe_rd_irf_ecc_valid_pp2p2d2e_din => [:pipe_rd_irf_ecc_valid_pp2p2d2e, :din]
  port :l1clk_pm1 => [:pipe_rd_irf_ecc_valid_pp2p2d2e, :l1clk]
  port :pipe_rd_irf_ecc_valid_pp2p2d2e_scanin => [:pipe_rd_irf_ecc_valid_pp2p2d2e, :scan_in]
  port :siclk => [:pipe_rd_irf_ecc_valid_pp2p2d2e, :siclk]
  port :soclk => [:pipe_rd_irf_ecc_valid_pp2p2d2e, :soclk]
  port [:pipe_rd_irf_ecc_valid_pp2p2d2e, :dout] => :pipe_rd_irf_ecc_valid_pp2p2d2e_dout
  port [:pipe_rd_irf_ecc_valid_pp2p2d2e, :scan_out] => :pipe_rd_irf_ecc_valid_pp2p2d2e_scanout

  instance :save_wrpr_cwp_tid, ExuRmlCtlMsffCtlMacroWidth2
  port :wrpr_cwp_tid_next => [:save_wrpr_cwp_tid, :din]
  port :l1clk_pm1 => [:save_wrpr_cwp_tid, :l1clk]
  port :save_wrpr_cwp_tid_scanin => [:save_wrpr_cwp_tid, :scan_in]
  port :siclk => [:save_wrpr_cwp_tid, :siclk]
  port :soclk => [:save_wrpr_cwp_tid, :soclk]
  port [:save_wrpr_cwp_tid, :dout] => :save_wrpr_cwp_tid_dout
  port [:save_wrpr_cwp_tid, :scan_out] => :save_wrpr_cwp_tid_scanout

  instance :save_rd_irf_tid, ExuRmlCtlMsffCtlMacroWidth2
  port :rd_irf_tid_next => [:save_rd_irf_tid, :din]
  port :l1clk_pm1 => [:save_rd_irf_tid, :l1clk]
  port :save_rd_irf_tid_scanin => [:save_rd_irf_tid, :scan_in]
  port :siclk => [:save_rd_irf_tid, :siclk]
  port :soclk => [:save_rd_irf_tid, :soclk]
  port [:save_rd_irf_tid, :dout] => :save_rd_irf_tid_dout
  port [:save_rd_irf_tid, :scan_out] => :save_rd_irf_tid_scanout

  instance :save_wrpr_cwp, ExuRmlCtlMsffCtlMacroWidth3
  port :pr_new_cwp_wt => [:save_wrpr_cwp, :din]
  port :l1clk_pm1 => [:save_wrpr_cwp, :l1clk]
  port :save_wrpr_cwp_scanin => [:save_wrpr_cwp, :scan_in]
  port :siclk => [:save_wrpr_cwp, :siclk]
  port :soclk => [:save_wrpr_cwp, :soclk]
  port [:save_wrpr_cwp, :dout] => :save_wrpr_cwp_dout
  port [:save_wrpr_cwp, :scan_out] => :save_wrpr_cwp_scanout

  instance :save_done_wrpr_cwp, ExuRmlCtlMsffCtlMacroWidth1
  port :done_wrpr_cwp => [:save_done_wrpr_cwp, :din]
  port :l1clk_pm1 => [:save_done_wrpr_cwp, :l1clk]
  port :save_done_wrpr_cwp_scanin => [:save_done_wrpr_cwp, :scan_in]
  port :siclk => [:save_done_wrpr_cwp, :siclk]
  port :soclk => [:save_done_wrpr_cwp, :soclk]
  port [:save_done_wrpr_cwp, :dout] => :save_done_wrpr_cwp_dout
  port [:save_done_wrpr_cwp, :scan_out] => :save_done_wrpr_cwp_scanout

  instance :save_done_irf_ecc, ExuRmlCtlMsffCtlMacroWidth1
  port :done_irf_ecc => [:save_done_irf_ecc, :din]
  port :l1clk_pm1 => [:save_done_irf_ecc, :l1clk]
  port :save_done_irf_ecc_scanin => [:save_done_irf_ecc, :scan_in]
  port :siclk => [:save_done_irf_ecc, :siclk]
  port :soclk => [:save_done_irf_ecc, :soclk]
  port [:save_done_irf_ecc, :dout] => :save_done_irf_ecc_dout
  port [:save_done_irf_ecc, :scan_out] => :save_done_irf_ecc_scanout

  instance :save_irf_ecc_data, ExuRmlCtlMsffCtlMacroWidth8
  port :irf_ecc_data => [:save_irf_ecc_data, :din]
  port :l1clk_pm1 => [:save_irf_ecc_data, :l1clk]
  port :save_irf_ecc_data_scanin => [:save_irf_ecc_data, :scan_in]
  port :siclk => [:save_irf_ecc_data, :siclk]
  port :soclk => [:save_irf_ecc_data, :soclk]
  port [:save_irf_ecc_data, :dout] => :save_irf_ecc_data_dout
  port [:save_irf_ecc_data, :scan_out] => :save_irf_ecc_data_scanout

  instance :pipe_ack_irf_ecc, ExuRmlCtlMsffCtlMacroWidth1
  port :send_ack_irf_ecc => [:pipe_ack_irf_ecc, :din]
  port :l1clk_pm1 => [:pipe_ack_irf_ecc, :l1clk]
  port :pipe_ack_irf_ecc_scanin => [:pipe_ack_irf_ecc, :scan_in]
  port :siclk => [:pipe_ack_irf_ecc, :siclk]
  port :soclk => [:pipe_ack_irf_ecc, :soclk]
  port [:pipe_ack_irf_ecc, :dout] => :pipe_ack_irf_ecc_dout
  port [:pipe_ack_irf_ecc, :scan_out] => :pipe_ack_irf_ecc_scanout

  instance :asr_ctl, ExuRmlCtlMsffCtlMacroWidth26
  port :asr_ctl_din => [:asr_ctl, :din]
  port :l1clk_pm1 => [:asr_ctl, :l1clk]
  port :asr_ctl_scanin => [:asr_ctl, :scan_in]
  port :siclk => [:asr_ctl, :siclk]
  port :soclk => [:asr_ctl, :soclk]
  port [:asr_ctl, :dout] => :asr_ctl_dout
  port [:asr_ctl, :scan_out] => :asr_ctl_scanout

  instance :clkgen_pm2, ExuRmlCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm2, :l2clk]
  port :clkgen_pm2_l1en => [:clkgen_pm2, :l1en]
  port :pce_ov => [:clkgen_pm2, :pce_ov]
  port :stop => [:clkgen_pm2, :stop]
  port :se => [:clkgen_pm2, :se]
  port [:clkgen_pm2, :l1clk] => :l1clk_pm2

  instance :i_yreg0_ff, ExuRmlCtlMsffCtlMacroWidth32
  port :arch_yreg_tid0_in => [:i_yreg0_ff, :din]
  port :l1clk_pm2 => [:i_yreg0_ff, :l1clk]
  port :i_yreg0_ff_wmr_scanin => [:i_yreg0_ff, :scan_in]
  port :spc_aclk_wmr => [:i_yreg0_ff, :siclk]
  port :soclk => [:i_yreg0_ff, :soclk]
  port [:i_yreg0_ff, :dout] => :i_yreg0_ff_dout
  port [:i_yreg0_ff, :scan_out] => :i_yreg0_ff_wmr_scanout

  instance :i_yreg1_ff, ExuRmlCtlMsffCtlMacroWidth32
  port :arch_yreg_tid1_in => [:i_yreg1_ff, :din]
  port :l1clk_pm2 => [:i_yreg1_ff, :l1clk]
  port :i_yreg1_ff_wmr_scanin => [:i_yreg1_ff, :scan_in]
  port :spc_aclk_wmr => [:i_yreg1_ff, :siclk]
  port :soclk => [:i_yreg1_ff, :soclk]
  port [:i_yreg1_ff, :dout] => :i_yreg1_ff_dout
  port [:i_yreg1_ff, :scan_out] => :i_yreg1_ff_wmr_scanout

  instance :i_yreg2_ff, ExuRmlCtlMsffCtlMacroWidth32
  port :arch_yreg_tid2_in => [:i_yreg2_ff, :din]
  port :l1clk_pm2 => [:i_yreg2_ff, :l1clk]
  port :i_yreg2_ff_wmr_scanin => [:i_yreg2_ff, :scan_in]
  port :spc_aclk_wmr => [:i_yreg2_ff, :siclk]
  port :soclk => [:i_yreg2_ff, :soclk]
  port [:i_yreg2_ff, :dout] => :i_yreg2_ff_dout
  port [:i_yreg2_ff, :scan_out] => :i_yreg2_ff_wmr_scanout

  instance :i_yreg3_ff, ExuRmlCtlMsffCtlMacroWidth32
  port :arch_yreg_tid3_in => [:i_yreg3_ff, :din]
  port :l1clk_pm2 => [:i_yreg3_ff, :l1clk]
  port :i_yreg3_ff_wmr_scanin => [:i_yreg3_ff, :scan_in]
  port :spc_aclk_wmr => [:i_yreg3_ff, :siclk]
  port :soclk => [:i_yreg3_ff, :soclk]
  port [:i_yreg3_ff, :dout] => :i_yreg3_ff_dout
  port [:i_yreg3_ff, :scan_out] => :i_yreg3_ff_wmr_scanout

  instance :spares, ExuRmlCtlSpareCtlMacroNum6
  port :l1clk_pm1 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    d_return <= ((dec_inst_d[18..17] == lit(2, width: 2)) & (dec_inst_d[11..6] == lit(57, width: 6)))
    d_save <= ((dec_inst_d[18..17] == lit(2, width: 2)) & (dec_inst_d[11..6] == lit(60, width: 6)))
    d_restore <= ((dec_inst_d[18..17] == lit(2, width: 2)) & (dec_inst_d[11..6] == lit(61, width: 6)))
    d_flushw <= (((dec_inst_d[18..17] == lit(2, width: 2)) & (dec_inst_d[11..6] == lit(43, width: 6))) & (inst_0_0 == lit(0, width: 1)))
    d_saved <= (inst_18_6 == lit(0x1031, width: 13))
    d_restored <= (inst_18_6 == lit(0x1071, width: 13))
    d_allclean <= (inst_18_6 == lit(0x10b1, width: 13))
    d_otherw <= (inst_18_6 == lit(0x10f1, width: 13))
    d_normalw <= (inst_18_6 == lit(0x1131, width: 13))
    d_invalw <= (inst_18_6 == lit(0x1171, width: 13))
    tid4_d <= cat(
      (tid_d == lit(3, width: 2)), (tid_d == lit(2, width: 2)), (tid_d == lit(1, width: 2)),
      (tid_d == lit(0, width: 2))
    )
    inst_vld_e <= dec_valid_e
    inst_vld_m <= (inst_vld_noflush_m & (~dec_flush_m))
    _exception_detected_m_1 = ((((spill_detected_m | exu_fill_m) | cleanwin_detected_m) | address_error_detected_m) | exu_ecc_m)
    exception_detected_m <= (_exception_detected_m_1 & (~dec_flush_m))
    exu_ecc_winop_flush_m <= ((((spill_detected_m | cleanwin_detected_m) | exu_fill_m) & (save_m | restore_m)) | exu_ecc_m)
    inst_vld_b <= (((inst_vld_noflush_b & (~exception_detected_b)) & (~tlu_flush_exu_b)) & (~dec_flush_b))
    cansave_is0_m <= (((~cansave_m[2]) & (~cansave_m[1])) & (~cansave_m[0]))
    canrestore_is0_m <= (((~canrestore_m[2]) & (~canrestore_m[1])) & (~canrestore_m[0]))
    otherwin_is0_m <= (((~otherwin_m[2]) & (~otherwin_m[1])) & (~otherwin_m[0]))
    cleanwin4save_is0_m <= (((~(cleanwin_m[2] ^ canrestore_m[2])) & (~(cleanwin_m[1] ^ canrestore_m[1]))) & (~(cleanwin_m[0] ^ canrestore_m[0])))
    noflushwin_m <= ((cansave_m[2] & cansave_m[1]) & (~cansave_m[0]))
    _spill_detected_m_2 = (((cansave_is0_m & inst_vld_noflush_m) & save_m) | (((~noflushwin_m) & inst_vld_noflush_m) & flushw_m))
    spill_detected_m <= ((~exu_ecc_m) & _spill_detected_m_2)
    exu_fill_m <= ((((~exu_ecc_m) & canrestore_is0_m) & inst_vld_noflush_m) & (restore_m | return_m))
    address_error_detected_m <= (((((~exu_ecc_m) & (~exu_fill_m)) & return_m) & inst_vld_noflush_m) & (exu_lsu_va_error_m | ect_misaligned_error_m))
    cleanwin_detected_m <= ((~exu_ecc_m) & ((((~cansave_is0_m) & cleanwin4save_is0_m) & inst_vld_noflush_m) & save_m))
    spill_m <= (spill_detected_m & (~dec_flush_m))
    cleanwin_exception_m <= (cleanwin_detected_m & (~dec_flush_m))
    return_consider_m <= (((return_m & (~ect_misaligned_error_m)) & (~exu_lsu_va_error_m)) | (return_m & exu_fill_m))
    exu_cleanwin_b <= cleanwin_exception_b
    exu_spill_b <= spill_b
    exu_normal_b <= otherwin_is0_b
    exu_wstate_b <= ((otherwin_is0_b.replicate(3) & wstate_b[2..0]) | ((~otherwin_is0_b).replicate(3) & wstate_b[5..3]))
    block_wrcwp <= (trap_ccr_cwp_valid | spill_detected_m)
    wrcwp_in_play_in <= ((detected_wrpr_cwp & block_wrcwp) | (wrcwp_in_play & block_wrcwp))
    actual_wrpr_cwp <= ((detected_wrpr_cwp | wrcwp_in_play) & (~block_wrcwp))
    make_2nd_window_slot <= ((spill_detected_m | pr_wt_m) | trap_ccr_cwp_valid)
    ack_wrpr_cwp_done <= pr_wt_m
    exu_window_block_m <= ((actual_wrpr_cwp | rd_irf_ecc_valid) | rd_irf_ecc_valid_lth)
    exu_tlu_window_block <= exu_window_block_m
    cwp_dec1_m <= (cwp_m - lit(1, width: 3))
    cwp_inc1_m <= (cwp_m + lit(1, width: 3)).resize(3)
    cwp_inc2_m <= (cwp_m[2..1] + lit(1, width: 2)).resize(2)
    _rml_irf_cwpswap_tid_m_3 = ((((~mbi_run_lth) & trap_ccr_cwp_valid).replicate(2) & trap_ccr_cwp_tid) | ((((~mbi_run_lth) & (~trap_ccr_cwp_valid)) & trap_ccr_cwp_valid_m).replicate(2) & slot_tid_m))
    _rml_irf_cwpswap_tid_m_4 = (((((~mbi_run_lth) & (~trap_ccr_cwp_valid)) & (~trap_ccr_cwp_valid_m)) & pr_wt_m).replicate(2) & wrpr_cwp_tid_hold)
    _rml_irf_cwpswap_tid_m_5 = ((((~mbi_run_lth) & (~trap_ccr_cwp_valid)) & (~trap_ccr_cwp_valid_m)) & (~pr_wt_m)).replicate(2)
    _rml_irf_cwpswap_tid_m_6 = (((_rml_irf_cwpswap_tid_m_3 | _rml_irf_cwpswap_tid_m_4) | (_rml_irf_cwpswap_tid_m_5 & tid_m)) | ((mbi_run_lth & (~mbi_irf_save_en_p2)).replicate(2) & mbi_addr_lth[3..2]))
    rml_irf_cwpswap_tid_m <= (_rml_irf_cwpswap_tid_m_6 | ((mbi_run_lth & mbi_irf_save_en_p2).replicate(2) & mbi_addr_lth[6..5]))
    _old_lo_tid_m_7 = ((trap_ccr_cwp_valid.replicate(2) & trap_ccr_cwp_tid) | (((~trap_ccr_cwp_valid).replicate(2) & pr_wt_m.replicate(2)) & wrpr_cwp_tid_hold))
    old_lo_tid_m <= (_old_lo_tid_m_7 | (((~trap_ccr_cwp_valid).replicate(2) & (~pr_wt_m).replicate(2)) & tid_m))
    old_lo_fetch_m <= (trap_ccr_cwp_valid | pr_wt_m)
    _rml_irf_old_lo_cwp_m_8 = (((((~mbi_run_lth) & old_lo_fetch_m) & (~old_lo_tid_m[1])) & (~old_lo_tid_m[0])).replicate(3) & cwp_thr0)
    _rml_irf_old_lo_cwp_m_9 = (((((~mbi_run_lth) & old_lo_fetch_m) & (~old_lo_tid_m[1])) & old_lo_tid_m[0]).replicate(3) & cwp_thr1)
    _rml_irf_old_lo_cwp_m_10 = (((((~mbi_run_lth) & (~old_lo_fetch_m)).replicate(3) & cwp_m) | _rml_irf_old_lo_cwp_m_8) | _rml_irf_old_lo_cwp_m_9)
    _rml_irf_old_lo_cwp_m_11 = (((((~mbi_run_lth) & old_lo_fetch_m) & old_lo_tid_m[1]) & (~old_lo_tid_m[0])).replicate(3) & cwp_thr2)
    _rml_irf_old_lo_cwp_m_12 = (((((~mbi_run_lth) & old_lo_fetch_m) & old_lo_tid_m[1]) & old_lo_tid_m[0]).replicate(3) & cwp_thr3)
    _rml_irf_old_lo_cwp_m_13 = (((_rml_irf_old_lo_cwp_m_10 | _rml_irf_old_lo_cwp_m_11) | _rml_irf_old_lo_cwp_m_12) | ((mbi_run_lth & (~mbi_irf_save_en_p2)).replicate(3) & mbi_addr_lth[2..0]))
    rml_irf_old_lo_cwp_m <= (_rml_irf_old_lo_cwp_m_13 | ((mbi_run_lth & mbi_irf_save_en_p2).replicate(3) & mbi_addr_lth[9..7]))
    old_lo_cwp_inc1_m <= (rml_irf_old_lo_cwp_m + lit(1, width: 3)).resize(3)
    old_lo_cwp_inc1_m_unused <= old_lo_cwp_inc1_m[0]
    _rml_irf_old_e_cwp_m_14 = ((((~mbi_run_lth) & (~old_lo_fetch_m)) & make_2nd_window_slot).replicate(2) & slot_old_cwp_inc1_m[2..1])
    _rml_irf_old_e_cwp_m_15 = ((((~mbi_run_lth) & old_lo_fetch_m).replicate(2) & old_lo_cwp_inc1_m[2..1]) | _rml_irf_old_e_cwp_m_14)
    _rml_irf_old_e_cwp_m_16 = ((((~mbi_run_lth) & (~old_lo_fetch_m)) & (~make_2nd_window_slot)).replicate(2) & cwp_inc1_m[2..1])
    _rml_irf_old_e_cwp_m_17 = ((_rml_irf_old_e_cwp_m_15 | _rml_irf_old_e_cwp_m_16) | ((mbi_run_lth & (~mbi_irf_save_en_p2)).replicate(2) & mbi_addr_lth[1..0]))
    rml_irf_old_e_cwp_m <= (_rml_irf_old_e_cwp_m_17 | ((mbi_run_lth & mbi_irf_save_en_p2).replicate(2) & mbi_addr_lth[9..8]))
    slot_old_cwp_inc1_m <= (rml_irf_old_lo_cwp_m + lit(1, width: 3)).resize(3)
    slot_old_cwp_inc1_m_unused <= slot_old_cwp_inc1_m[0]
    slot_new_cwp_inc1_m <= (rml_irf_new_lo_cwp_m + lit(1, width: 3)).resize(3)
    slot_new_cwp_inc1_m_unused <= slot_new_cwp_inc1_m[0]
    _rml_irf_new_lo_cwp_m_18 = (((inst_vld_m & (restore_m | return_consider_m)).replicate(3) & cwp_dec1_m) | (((inst_vld_m & save_m) & (~spill_detected_m)).replicate(3) & cwp_inc1_m))
    _rml_irf_new_lo_cwp_m_19 = (_rml_irf_new_lo_cwp_m_18 | (((inst_vld_m & (save_m | flushw_m)) & spill_detected_m).replicate(3) & cwp_inc2_cansave_m))
    _rml_irf_new_lo_cwp_m_20 = ((_rml_irf_new_lo_cwp_m_19 | (pr_wt_m.replicate(3) & pr_new_cwp_wt)) | (trap_ccr_cwp_valid.replicate(3) & trap_cwp))
    _rml_irf_new_lo_cwp_m_21 = (((~(inst_vld_m & (((restore_m | return_consider_m) | save_m) | flushw_m))) & (~pr_wt_m)) & (~trap_ccr_cwp_valid))
    rml_irf_new_lo_cwp_m <= (_rml_irf_new_lo_cwp_m_20 | (_rml_irf_new_lo_cwp_m_21.replicate(3) & cwp_m))
    _new_e_cwp_m_22 = (((inst_vld_m & (restore_m | return_consider_m)).replicate(2) & cwp_m[2..1]) | (((inst_vld_m & save_m) & (~spill_detected_m)).replicate(2) & cwp_inc2_m))
    _new_e_cwp_m_23 = (((~((inst_vld_m & save_m) & (~spill_detected_m))) & (~make_2nd_window_slot)).replicate(2) & cwp_m[2..1])
    new_e_cwp_m <= ((_new_e_cwp_m_22 | (make_2nd_window_slot.replicate(2) & slot_new_cwp_inc1_m[2..1])) | _new_e_cwp_m_23)
    _rml_irf_save_local_m_24 = ((((~mbi_run_lth) & inst_vld_m) & (~exu_ecc_m)) & (((save_m | restore_m) | return_consider_m) | spill_detected_m))
    rml_irf_save_local_m <= ((_rml_irf_save_local_m_24 | ((~mbi_run_lth) & (pr_wt_m | trap_ccr_cwp_valid))) | (mbi_run_lth & mbi_irf_save_en_p2))
    _rml_irf_save_odd_m_25 = (((((~mbi_run_lth) & inst_vld_m) & (~exu_ecc_m)) & (restore_m | return_consider_m)) & (~cwp_m[0]))
    _rml_irf_save_odd_m_26 = ((((((~mbi_run_lth) & inst_vld_m) & (~exu_ecc_m)) & save_m) & cwp_m[0]) | _rml_irf_save_odd_m_25)
    _rml_irf_save_odd_m_27 = (_rml_irf_save_odd_m_26 | ((~mbi_run_lth) & ((spill_detected_m | pr_wt_m) | trap_ccr_cwp_valid)))
    rml_irf_save_odd_m <= (_rml_irf_save_odd_m_27 | (mbi_run_lth & mbi_irf_save_en_p2))
    _rml_irf_save_even_m_28 = (((((((~mbi_run_lth) & inst_vld_m) & (~exu_ecc_m)) & save_m) & (~cansave_is0_m)) & (~cwp_m[0])) | (((((~mbi_run_lth) & inst_vld_m) & (~exu_ecc_m)) & (restore_m | return_consider_m)) & cwp_m[0]))
    _rml_irf_save_even_m_29 = (_rml_irf_save_even_m_28 | ((~mbi_run_lth) & ((spill_detected_m | pr_wt_m) | trap_ccr_cwp_valid)))
    rml_irf_save_even_m <= (_rml_irf_save_even_m_29 | (mbi_run_lth & mbi_irf_save_en_p2))
    _rml_irf_cwpswap_tid_b_30 = (((~mbi_run_lth).replicate(2) & raw_irf_cwpswap_tid_b) | ((mbi_run_lth & (~mbi_irf_restore_en_p2)).replicate(2) & mbi_addr_lth[1..0]))
    rml_irf_cwpswap_tid_b <= (_rml_irf_cwpswap_tid_b_30 | ((mbi_run_lth & mbi_irf_restore_en_p2).replicate(2) & mbi_addr_lth[6..5]))
    _rml_irf_new_lo_cwp_b_31 = (((~mbi_run_lth).replicate(3) & raw_irf_new_lo_cwp_b) | ((mbi_run_lth & (~mbi_irf_restore_en_p2)).replicate(3) & mbi_addr_lth[3..1]))
    rml_irf_new_lo_cwp_b <= (_rml_irf_new_lo_cwp_b_31 | ((mbi_run_lth & mbi_irf_restore_en_p2).replicate(3) & mbi_addr_lth[9..7]))
    _rml_irf_new_e_cwp_b_32 = (((~mbi_run_lth).replicate(2) & raw_irf_new_e_cwp_b) | ((mbi_run_lth & (~mbi_irf_restore_en_p2)).replicate(2) & mbi_addr_lth[4..3]))
    rml_irf_new_e_cwp_b <= (_rml_irf_new_e_cwp_b_32 | ((mbi_run_lth & mbi_irf_restore_en_p2).replicate(2) & mbi_addr_lth[9..8]))
    rml_irf_restore_even_b <= ((((~mbi_run_lth) & rml_irf_restore_even_b_ff) & (~tlu_flush_exu_b)) | (mbi_run_lth & mbi_irf_restore_en_p2))
    rml_irf_restore_odd_b <= ((((~mbi_run_lth) & rml_irf_restore_odd_b_ff) & (~tlu_flush_exu_b)) | (mbi_run_lth & mbi_irf_restore_en_p2))
    rml_irf_restore_local_b <= ((((~mbi_run_lth) & rml_irf_restore_local_b_ff) & (~tlu_flush_exu_b)) | (mbi_run_lth & mbi_irf_restore_en_p2))
    rml_irf_restore_global <= (((~mbi_run_lth) & rml_irf_restore_global_ff) | (mbi_run_lth & mbi_irf_restore_en_p2))
    cwp_update_m <= (rml_irf_save_local_m & (~exu_ecc_m))
    cwp_tid_m <= rml_irf_cwpswap_tid_m
    cwp_new_m <= rml_irf_new_lo_cwp_m
    cwp_update_no_flush_exu_b <= ((cwp_update_b & (~tlu_flush_exu_b)) & (~dec_flush_b))
    cwp_next_w <= cwp_new_w
    cwp_thr0_next <= (((cwp_we_w_0_0.replicate(3) & cwp_next_w) | (cwp_pr_we_0_0.replicate(3) & pr_new_cwp_wt)) | (((~cwp_pr_we_0_0).replicate(3) & (~cwp_we_w_0_0).replicate(3)) & cwp_thr0))
    cwp_thr1_next <= (((cwp_we_w_1_1.replicate(3) & cwp_next_w) | (cwp_pr_we_1_1.replicate(3) & pr_new_cwp_wt)) | (((~cwp_pr_we_1_1).replicate(3) & (~cwp_we_w_1_1).replicate(3)) & cwp_thr1))
    cwp_thr2_next <= (((cwp_we_w_2_2.replicate(3) & cwp_next_w) | (cwp_pr_we_2_2.replicate(3) & pr_new_cwp_wt)) | (((~cwp_pr_we_2_2).replicate(3) & (~cwp_we_w_2_2).replicate(3)) & cwp_thr2))
    cwp_thr3_next <= (((cwp_we_w_3_3.replicate(3) & cwp_next_w) | (cwp_pr_we_3_3.replicate(3) & pr_new_cwp_wt)) | (((~cwp_pr_we_3_3).replicate(3) & (~cwp_we_w_3_3).replicate(3)) & cwp_thr3))
    gl_changed_thr0 <= ((tlu_gl_thr0[1] ^ gl_thr0[1]) | (tlu_gl_thr0[0] ^ gl_thr0[0]))
    gl_changed_thr1 <= ((tlu_gl_thr1[1] ^ gl_thr1[1]) | (tlu_gl_thr1[0] ^ gl_thr1[0]))
    gl_changed_thr2 <= ((tlu_gl_thr2[1] ^ gl_thr2[1]) | (tlu_gl_thr2[0] ^ gl_thr2[0]))
    gl_changed_thr3 <= ((tlu_gl_thr3[1] ^ gl_thr3[1]) | (tlu_gl_thr3[0] ^ gl_thr3[0]))
    gl_changed <= (((gl_changed_thr0 | gl_changed_thr1) | gl_changed_thr2) | gl_changed_thr3)
    gl_thr0_next <= ((gl_changed_thr0.replicate(2) & tlu_gl_thr0) | ((~gl_changed_thr0).replicate(2) & gl_thr0))
    gl_thr1_next <= ((gl_changed_thr1.replicate(2) & tlu_gl_thr1) | ((~gl_changed_thr1).replicate(2) & gl_thr1))
    gl_thr2_next <= ((gl_changed_thr2.replicate(2) & tlu_gl_thr2) | ((~gl_changed_thr2).replicate(2) & gl_thr2))
    gl_thr3_next <= ((gl_changed_thr3.replicate(2) & tlu_gl_thr3) | ((~gl_changed_thr3).replicate(2) & gl_thr3))
    rml_irf_save_global <= (((~mbi_run_lth) & gl_changed) | (mbi_run_lth & mbi_irf_save_en_p2))
    rml_irf_global_tid <= (((~mbi_run_lth).replicate(2) & gl_tid) | (mbi_run_lth.replicate(2) & mbi_addr_lth[6..5]))
    _rml_irf_old_agp_33 = ((((~mbi_run_lth) & gl_changed_thr0).replicate(2) & gl_thr0) | (((~mbi_run_lth) & gl_changed_thr1).replicate(2) & gl_thr1))
    _rml_irf_old_agp_34 = ((_rml_irf_old_agp_33 | (((~mbi_run_lth) & gl_changed_thr2).replicate(2) & gl_thr2)) | (((~mbi_run_lth) & gl_changed_thr3).replicate(2) & gl_thr3))
    rml_irf_old_agp <= (_rml_irf_old_agp_34 | (mbi_run_lth.replicate(2) & mbi_addr_lth[8..7]))
    _rml_irf_new_agp_35 = ((((~mbi_run_lth) & gl_changed_thr0).replicate(2) & tlu_gl_thr0) | (((~mbi_run_lth) & gl_changed_thr1).replicate(2) & tlu_gl_thr1))
    _rml_irf_new_agp_36 = ((_rml_irf_new_agp_35 | (((~mbi_run_lth) & gl_changed_thr2).replicate(2) & tlu_gl_thr2)) | (((~mbi_run_lth) & gl_changed_thr3).replicate(2) & tlu_gl_thr3))
    rml_irf_new_agp <= (_rml_irf_new_agp_36 | (mbi_run_lth.replicate(2) & mbi_addr_lth[8..7]))
    cansave_dec1_w <= (cansave_w - lit(1, width: 3))
    cansave_inc1_w <= (cansave_w + lit(1, width: 3)).resize(3)
    canrestore_dec1_w <= (canrestore_w - lit(1, width: 3))
    canrestore_inc1_w <= (canrestore_w + lit(1, width: 3)).resize(3)
    otherwin_dec1_w <= (otherwin_w - lit(1, width: 3))
    cleanwin_inc1_w <= (cleanwin_w + lit(1, width: 3)).resize(3)
    otherwin_is0_w <= (~((otherwin_w[2] | otherwin_w[1]) | otherwin_w[0]))
    cleanwin_is111_w <= ((cleanwin_w[2] & cleanwin_w[1]) & cleanwin_w[0])
    cansave_inc_w <= (inst_vld_w & ((restore_w | saved_w) | return_w))
    cansave_dec_w <= (inst_vld_w & (save_w | (restored_w & otherwin_is0_w)))
    cansave_reset_w <= (inst_vld_w & invalw_w)
    cansave_update_w <= ((cansave_inc_w | cansave_dec_w) | cansave_reset_w)
    _cansave_next_w_37 = (((cansave_inc_w.replicate(3) & cansave_inc1_w) | (cansave_dec_w.replicate(3) & cansave_dec1_w)) | (cansave_reset_w.replicate(3) & lit(6, width: 3)))
    cansave_next_w <= (_cansave_next_w_37 | ((~cansave_update_w).replicate(3) & cansave_w))
    canrestore_inc_w <= (inst_vld_w & (save_w | restored_w))
    canrestore_dec_w <= (inst_vld_w & ((restore_w | (saved_w & otherwin_is0_w)) | return_w))
    canrestore_0_w <= (inst_vld_w & (otherw_w | invalw_w))
    canrestore_otherwin_w <= (inst_vld_w & normalw_w)
    canrestore_update_w <= (((canrestore_inc_w | canrestore_dec_w) | canrestore_0_w) | canrestore_otherwin_w)
    _canrestore_next_w_38 = ((canrestore_inc_w.replicate(3) & canrestore_inc1_w) | (canrestore_dec_w.replicate(3) & canrestore_dec1_w))
    _canrestore_next_w_39 = ((_canrestore_next_w_38 | (canrestore_0_w.replicate(3) & lit(0, width: 3))) | (canrestore_otherwin_w.replicate(3) & canrestore_normalwin_data_w))
    canrestore_next_w <= (_canrestore_next_w_39 | ((~canrestore_update_w).replicate(3) & canrestore_w))
    _canrestore_normalwin_data_w_40 = ((((~tid_w[1]) & (~tid_w[0])).replicate(3) & otherwin_thr0) | (((~tid_w[1]) & tid_w[0]).replicate(3) & otherwin_thr1))
    canrestore_normalwin_data_w <= ((_canrestore_normalwin_data_w_40 | ((tid_w[1] & (~tid_w[0])).replicate(3) & otherwin_thr2)) | ((tid_w[1] & tid_w[0]).replicate(3) & otherwin_thr3))
    otherwin_dec_w <= ((inst_vld_w & (~otherwin_is0_w)) & (saved_w | restored_w))
    otherwin_0_w <= (inst_vld_w & (normalw_w | invalw_w))
    otherwin_canrestore_w <= (inst_vld_w & otherw_w)
    otherwin_update_w <= ((otherwin_dec_w | otherwin_0_w) | otherwin_canrestore_w)
    _otherwin_next_w_41 = ((otherwin_dec_w.replicate(3) & otherwin_dec1_w) | (otherwin_0_w.replicate(3) & lit(0, width: 3)))
    otherwin_next_w <= ((_otherwin_next_w_41 | (otherwin_canrestore_w.replicate(3) & otherwin_otherw_data_w)) | ((~otherwin_update_w).replicate(3) & otherwin_w))
    _otherwin_otherw_data_w_42 = (((tid_w == lit(0, width: 2)).replicate(3) & canrestore_thr0) | ((tid_w == lit(1, width: 2)).replicate(3) & canrestore_thr1))
    otherwin_otherw_data_w <= ((_otherwin_otherw_data_w_42 | ((tid_w == lit(2, width: 2)).replicate(3) & canrestore_thr2)) | ((tid_w == lit(3, width: 2)).replicate(3) & canrestore_thr3))
    cleanwin_inc_w <= ((inst_vld_w & (~cleanwin_is111_w)) & restored_w)
    cleanwin_reset_w <= (inst_vld_w & allclean_w)
    cleanwin_update_w <= (cleanwin_inc_w | cleanwin_reset_w)
    _cleanwin_next_w_43 = ((cleanwin_inc_w.replicate(3) & cleanwin_inc1_w) | (cleanwin_reset_w.replicate(3) & lit(7, width: 3)))
    cleanwin_next_w <= (_cleanwin_next_w_43 | ((~cleanwin_update_w).replicate(3) & cleanwin_w))
    exu_oddwin_b <= cwp_oddwin_b
    _cansave_thr0_next_44 = ((cansave_we_w_0_0.replicate(3) & cansave_next_w) | (cansave_pr_we_0_0.replicate(3) & edp_rng_in_ff[2..0]))
    cansave_thr0_next <= (_cansave_thr0_next_44 | (((~cansave_pr_we_0_0).replicate(3) & (~cansave_we_w_0_0).replicate(3)) & cansave_thr0))
    _cansave_thr1_next_45 = ((cansave_we_w_1_1.replicate(3) & cansave_next_w) | (cansave_pr_we_1_1.replicate(3) & edp_rng_in_ff[2..0]))
    cansave_thr1_next <= (_cansave_thr1_next_45 | (((~cansave_pr_we_1_1).replicate(3) & (~cansave_we_w_1_1).replicate(3)) & cansave_thr1))
    _cansave_thr2_next_46 = ((cansave_we_w_2_2.replicate(3) & cansave_next_w) | (cansave_pr_we_2_2.replicate(3) & edp_rng_in_ff[2..0]))
    cansave_thr2_next <= (_cansave_thr2_next_46 | (((~cansave_pr_we_2_2).replicate(3) & (~cansave_we_w_2_2).replicate(3)) & cansave_thr2))
    _cansave_thr3_next_47 = ((cansave_we_w_3_3.replicate(3) & cansave_next_w) | (cansave_pr_we_3_3.replicate(3) & edp_rng_in_ff[2..0]))
    cansave_thr3_next <= (_cansave_thr3_next_47 | (((~cansave_pr_we_3_3).replicate(3) & (~cansave_we_w_3_3).replicate(3)) & cansave_thr3))
    cansave_thr0_next_l <= (~cansave_thr0_next[2..1])
    cansave_thr1_next_l <= (~cansave_thr1_next[2..1])
    cansave_thr2_next_l <= (~cansave_thr2_next[2..1])
    cansave_thr3_next_l <= (~cansave_thr3_next[2..1])
    _cansave_e_48 = (((tid_e == lit(0, width: 2)).replicate(3) & cansave_thr0) | ((tid_e == lit(1, width: 2)).replicate(3) & cansave_thr1))
    cansave_e <= ((_cansave_e_48 | ((tid_e == lit(2, width: 2)).replicate(3) & cansave_thr2)) | ((tid_e == lit(3, width: 2)).replicate(3) & cansave_thr3))
    _cansave_pr_rd_49 = (((pr_tid_ctl == lit(0, width: 2)).replicate(3) & cansave_thr0) | ((pr_tid_ctl == lit(1, width: 2)).replicate(3) & cansave_thr1))
    cansave_pr_rd <= ((_cansave_pr_rd_49 | ((pr_tid_ctl == lit(2, width: 2)).replicate(3) & cansave_thr2)) | ((pr_tid_ctl == lit(3, width: 2)).replicate(3) & cansave_thr3))
    _canrestore_thr0_next_50 = ((canrestore_we_w_0_0.replicate(3) & canrestore_next_w) | (canrestore_pr_we_0_0.replicate(3) & edp_rng_in_ff[2..0]))
    _canrestore_thr0_next_51 = (((~canrestore_pr_we_0_0).replicate(3) & (~canrestore_we_w_0_0).replicate(3)) & canrestore_thr0)
    canrestore_thr0_next <= (_canrestore_thr0_next_50 | _canrestore_thr0_next_51)
    _canrestore_thr1_next_52 = ((canrestore_we_w_1_1.replicate(3) & canrestore_next_w) | (canrestore_pr_we_1_1.replicate(3) & edp_rng_in_ff[2..0]))
    _canrestore_thr1_next_53 = (((~canrestore_pr_we_1_1).replicate(3) & (~canrestore_we_w_1_1).replicate(3)) & canrestore_thr1)
    canrestore_thr1_next <= (_canrestore_thr1_next_52 | _canrestore_thr1_next_53)
    _canrestore_thr2_next_54 = ((canrestore_we_w_2_2.replicate(3) & canrestore_next_w) | (canrestore_pr_we_2_2.replicate(3) & edp_rng_in_ff[2..0]))
    _canrestore_thr2_next_55 = (((~canrestore_pr_we_2_2).replicate(3) & (~canrestore_we_w_2_2).replicate(3)) & canrestore_thr2)
    canrestore_thr2_next <= (_canrestore_thr2_next_54 | _canrestore_thr2_next_55)
    _canrestore_thr3_next_56 = ((canrestore_we_w_3_3.replicate(3) & canrestore_next_w) | (canrestore_pr_we_3_3.replicate(3) & edp_rng_in_ff[2..0]))
    _canrestore_thr3_next_57 = (((~canrestore_pr_we_3_3).replicate(3) & (~canrestore_we_w_3_3).replicate(3)) & canrestore_thr3)
    canrestore_thr3_next <= (_canrestore_thr3_next_56 | _canrestore_thr3_next_57)
    _canrestore_e_58 = (((tid_e == lit(0, width: 2)).replicate(3) & canrestore_thr0) | ((tid_e == lit(1, width: 2)).replicate(3) & canrestore_thr1))
    canrestore_e <= ((_canrestore_e_58 | ((tid_e == lit(2, width: 2)).replicate(3) & canrestore_thr2)) | ((tid_e == lit(3, width: 2)).replicate(3) & canrestore_thr3))
    _canrestore_pr_rd_59 = (((pr_tid_ctl == lit(0, width: 2)).replicate(3) & canrestore_thr0) | ((pr_tid_ctl == lit(1, width: 2)).replicate(3) & canrestore_thr1))
    canrestore_pr_rd <= ((_canrestore_pr_rd_59 | ((pr_tid_ctl == lit(2, width: 2)).replicate(3) & canrestore_thr2)) | ((pr_tid_ctl == lit(3, width: 2)).replicate(3) & canrestore_thr3))
    _otherwin_thr0_next_60 = ((otherwin_we_w_0_0.replicate(3) & otherwin_next_w) | (otherwin_pr_we_0_0.replicate(3) & edp_rng_in_ff[2..0]))
    otherwin_thr0_next <= (_otherwin_thr0_next_60 | (((~otherwin_pr_we_0_0).replicate(3) & (~otherwin_we_w_0_0).replicate(3)) & otherwin_thr0))
    _otherwin_thr1_next_61 = ((otherwin_we_w_1_1.replicate(3) & otherwin_next_w) | (otherwin_pr_we_1_1.replicate(3) & edp_rng_in_ff[2..0]))
    otherwin_thr1_next <= (_otherwin_thr1_next_61 | (((~otherwin_pr_we_1_1).replicate(3) & (~otherwin_we_w_1_1).replicate(3)) & otherwin_thr1))
    _otherwin_thr2_next_62 = ((otherwin_we_w_2_2.replicate(3) & otherwin_next_w) | (otherwin_pr_we_2_2.replicate(3) & edp_rng_in_ff[2..0]))
    otherwin_thr2_next <= (_otherwin_thr2_next_62 | (((~otherwin_pr_we_2_2).replicate(3) & (~otherwin_we_w_2_2).replicate(3)) & otherwin_thr2))
    _otherwin_thr3_next_63 = ((otherwin_we_w_3_3.replicate(3) & otherwin_next_w) | (otherwin_pr_we_3_3.replicate(3) & edp_rng_in_ff[2..0]))
    otherwin_thr3_next <= (_otherwin_thr3_next_63 | (((~otherwin_pr_we_3_3).replicate(3) & (~otherwin_we_w_3_3).replicate(3)) & otherwin_thr3))
    _otherwin_e_64 = (((tid_e == lit(0, width: 2)).replicate(3) & otherwin_thr0) | ((tid_e == lit(1, width: 2)).replicate(3) & otherwin_thr1))
    otherwin_e <= ((_otherwin_e_64 | ((tid_e == lit(2, width: 2)).replicate(3) & otherwin_thr2)) | ((tid_e == lit(3, width: 2)).replicate(3) & otherwin_thr3))
    _otherwin_pr_rd_65 = (((pr_tid_ctl == lit(0, width: 2)).replicate(3) & otherwin_thr0) | ((pr_tid_ctl == lit(1, width: 2)).replicate(3) & otherwin_thr1))
    otherwin_pr_rd <= ((_otherwin_pr_rd_65 | ((pr_tid_ctl == lit(2, width: 2)).replicate(3) & otherwin_thr2)) | ((pr_tid_ctl == lit(3, width: 2)).replicate(3) & otherwin_thr3))
    _cleanwin_thr0_next_66 = ((cleanwin_we_w_0_0.replicate(3) & cleanwin_next_w) | (cleanwin_pr_we_0_0.replicate(3) & edp_rng_in_ff[2..0]))
    cleanwin_thr0_next <= (_cleanwin_thr0_next_66 | (((~cleanwin_pr_we_0_0).replicate(3) & (~cleanwin_we_w_0_0).replicate(3)) & cleanwin_thr0))
    _cleanwin_thr1_next_67 = ((cleanwin_we_w_1_1.replicate(3) & cleanwin_next_w) | (cleanwin_pr_we_1_1.replicate(3) & edp_rng_in_ff[2..0]))
    cleanwin_thr1_next <= (_cleanwin_thr1_next_67 | (((~cleanwin_pr_we_1_1).replicate(3) & (~cleanwin_we_w_1_1).replicate(3)) & cleanwin_thr1))
    _cleanwin_thr2_next_68 = ((cleanwin_we_w_2_2.replicate(3) & cleanwin_next_w) | (cleanwin_pr_we_2_2.replicate(3) & edp_rng_in_ff[2..0]))
    cleanwin_thr2_next <= (_cleanwin_thr2_next_68 | (((~cleanwin_pr_we_2_2).replicate(3) & (~cleanwin_we_w_2_2).replicate(3)) & cleanwin_thr2))
    _cleanwin_thr3_next_69 = ((cleanwin_we_w_3_3.replicate(3) & cleanwin_next_w) | (cleanwin_pr_we_3_3.replicate(3) & edp_rng_in_ff[2..0]))
    cleanwin_thr3_next <= (_cleanwin_thr3_next_69 | (((~cleanwin_pr_we_3_3).replicate(3) & (~cleanwin_we_w_3_3).replicate(3)) & cleanwin_thr3))
    cleanwin_thr0_next_l <= (~cleanwin_thr0_next)
    cleanwin_thr1_next_l <= (~cleanwin_thr1_next)
    cleanwin_thr2_next_l <= (~cleanwin_thr2_next)
    cleanwin_thr3_next_l <= (~cleanwin_thr3_next)
    cleanwin_thr0 <= (~cleanwin_thr0_l)
    cleanwin_thr1 <= (~cleanwin_thr1_l)
    cleanwin_thr2 <= (~cleanwin_thr2_l)
    cleanwin_thr3 <= (~cleanwin_thr3_l)
    _cleanwin_e_70 = (((tid_e == lit(0, width: 2)).replicate(3) & cleanwin_thr0) | ((tid_e == lit(1, width: 2)).replicate(3) & cleanwin_thr1))
    cleanwin_e <= ((_cleanwin_e_70 | ((tid_e == lit(2, width: 2)).replicate(3) & cleanwin_thr2)) | ((tid_e == lit(3, width: 2)).replicate(3) & cleanwin_thr3))
    _cleanwin_pr_rd_71 = (((pr_tid_ctl == lit(0, width: 2)).replicate(3) & cleanwin_thr0) | ((pr_tid_ctl == lit(1, width: 2)).replicate(3) & cleanwin_thr1))
    cleanwin_pr_rd <= ((_cleanwin_pr_rd_71 | ((pr_tid_ctl == lit(2, width: 2)).replicate(3) & cleanwin_thr2)) | ((pr_tid_ctl == lit(3, width: 2)).replicate(3) & cleanwin_thr3))
    wstate_thr0_next <= ((wstate_pr_we_0_0.replicate(6) & edp_rng_in_ff[5..0]) | ((~wstate_pr_we_0_0).replicate(6) & wstate_thr0))
    wstate_thr1_next <= ((wstate_pr_we_1_1.replicate(6) & edp_rng_in_ff[5..0]) | ((~wstate_pr_we_1_1).replicate(6) & wstate_thr1))
    wstate_thr2_next <= ((wstate_pr_we_2_2.replicate(6) & edp_rng_in_ff[5..0]) | ((~wstate_pr_we_2_2).replicate(6) & wstate_thr2))
    wstate_thr3_next <= ((wstate_pr_we_3_3.replicate(6) & edp_rng_in_ff[5..0]) | ((~wstate_pr_we_3_3).replicate(6) & wstate_thr3))
    _wstate_b_72 = (((tid_b == lit(0, width: 2)).replicate(6) & wstate_thr0) | ((tid_b == lit(1, width: 2)).replicate(6) & wstate_thr1))
    wstate_b <= ((_wstate_b_72 | ((tid_b == lit(2, width: 2)).replicate(6) & wstate_thr2)) | ((tid_b == lit(3, width: 2)).replicate(6) & wstate_thr3))
    _wstate_pr_rd_73 = (((pr_tid_ctl == lit(0, width: 2)).replicate(6) & wstate_thr0) | ((pr_tid_ctl == lit(1, width: 2)).replicate(6) & wstate_thr1))
    wstate_pr_rd <= ((_wstate_pr_rd_73 | ((pr_tid_ctl == lit(2, width: 2)).replicate(6) & wstate_thr2)) | ((pr_tid_ctl == lit(3, width: 2)).replicate(6) & wstate_thr3))
    _cwp_e_74 = (((tid_e == lit(0, width: 2)).replicate(3) & cwp_thr0) | ((tid_e == lit(1, width: 2)).replicate(3) & cwp_thr1))
    cwp_e <= ((_cwp_e_74 | ((tid_e == lit(2, width: 2)).replicate(3) & cwp_thr2)) | ((tid_e == lit(3, width: 2)).replicate(3) & cwp_thr3))
    _cwp_pr_rd_75 = (((pr_tid_ctl == lit(0, width: 2)).replicate(3) & cwp_thr0) | ((pr_tid_ctl == lit(1, width: 2)).replicate(3) & cwp_thr1))
    cwp_pr_rd <= ((_cwp_pr_rd_75 | ((pr_tid_ctl == lit(2, width: 2)).replicate(3) & cwp_thr2)) | ((pr_tid_ctl == lit(3, width: 2)).replicate(3) & cwp_thr3))
    exu_cwp_thr0 <= cwp_thr0
    exu_cwp_thr1 <= cwp_thr1
    exu_cwp_thr2 <= cwp_thr2
    exu_cwp_thr3 <= cwp_thr3
    ctl_1f <= edp_rng_in_ff[64]
    _pr_relevent_76 = (((ctl_1f & edp_rng_in_ff[63]) & (~edp_rng_in_ff[62])) & (edp_rng_in_ff[61..60] == lit(2, width: 2)))
    pr_relevent <= (_pr_relevent_76 & (edp_rng_in_ff[58] == dec_thread_group))
    _asr_relevent_77 = (((ctl_1f & edp_rng_in_ff[63]) & (~edp_rng_in_ff[62])) & (edp_rng_in_ff[61..60] == lit(1, width: 2)))
    asr_relevent <= (_asr_relevent_77 & (edp_rng_in_ff[58] == dec_thread_group))
    _asi_relevent_78 = (((ctl_1f & edp_rng_in_ff[63]) & (~edp_rng_in_ff[62])) & (edp_rng_in_ff[61..60] == lit(0, width: 2)))
    asi_relevent <= ((_asi_relevent_78 & (edp_rng_in_ff[58] == dec_thread_group)) & (edp_rng_in_ff[54] & (edp_rng_in_ff[51] | edp_rng_in_ff[49])))
    detected_empty_pkt <= (ctl_1f & (~edp_rng_in_ff[63]))
    pr_tid <= edp_rng_in_ff[57..56]
    match_cwp <= (pr_relevent & (edp_rng_in_ff[52..48] == lit(9, width: 5)))
    match_cansave <= (pr_relevent & (edp_rng_in_ff[52..48] == lit(10, width: 5)))
    match_canrestore <= (pr_relevent & (edp_rng_in_ff[52..48] == lit(11, width: 5)))
    match_cleanwin <= (pr_relevent & (edp_rng_in_ff[52..48] == lit(12, width: 5)))
    match_otherwin <= (pr_relevent & (edp_rng_in_ff[52..48] == lit(13, width: 5)))
    match_wstate <= (pr_relevent & (edp_rng_in_ff[52..48] == lit(14, width: 5)))
    match_yreg <= (asr_relevent & (edp_rng_in_ff[52..48] == lit(0, width: 5)))
    match_ccr <= (asr_relevent & (edp_rng_in_ff[52..48] == lit(2, width: 5)))
    match_imask <= ((asi_relevent & (edp_rng_in_ff[55..48] == lit(66, width: 8))) & edp_rng_in_ff[3])
    match_irf_ecc <= (asi_relevent & (edp_rng_in_ff[55..48] == lit(72, width: 8)))
    _pr_rd_79 = (((((match_cwp | match_cansave) | match_canrestore) | match_cleanwin) | match_otherwin) | match_wstate)
    pr_rd <= (edp_rng_in_ff[59] & _pr_rd_79)
    detected_wrpr_cwp <= pr_wt_src_0_0
    detected_rd_irf_ecc <= (edp_rng_in_ff[59] & match_irf_ecc)
    rd_irf_ecc_valid <= detected_rd_irf_ecc
    rd_irf_ecc_addr <= edp_rng_in_ff[7..3]
    exu_test_valid <= (rd_irf_ecc_valid_lth | mbi_irf_read_en_p1)
    exu_test_tid <= (((~mbi_run_lth).replicate(2) & pr_tid_ctl) | (mbi_run_lth.replicate(2) & mbi_addr_lth[6..5]))
    exu_test_addr <= (((~mbi_run_lth).replicate(5) & pr_addr_ctl) | (mbi_run_lth.replicate(5) & mbi_addr_lth[4..0]))
    wrpr_cwp_tid_next <= ((detected_wrpr_cwp.replicate(2) & pr_tid) | ((~detected_wrpr_cwp).replicate(2) & wrpr_cwp_tid_hold))
    rd_irf_tid_next <= ((detected_rd_irf_ecc.replicate(2) & pr_tid) | ((~detected_rd_irf_ecc).replicate(2) & rd_irf_tid_hold))
    pr_new_cwp_wt <= ((pr_wt_cwp_ctl.replicate(3) & edp_rng_in_ff[2..0]) | ((~pr_wt_cwp_ctl).replicate(3) & pr_new_cwp_wt_hold))
    send_ack_wrpr_cwp <= ((ack_wrpr_cwp_done & detected_empty_pkt) | (done_wrpr_cwp_hold & detected_empty_pkt))
    done_wrpr_cwp <= ((~send_ack_wrpr_cwp) & (ack_wrpr_cwp_done | done_wrpr_cwp_hold))
    send_ack_irf_ecc <= ((~send_ack_wrpr_cwp) & ((ack_irf_ecc_done & detected_empty_pkt) | (done_irf_ecc_hold & detected_empty_pkt)))
    done_irf_ecc <= ((~send_ack_irf_ecc) & (ack_irf_ecc_done | done_irf_ecc_hold))
    irf_ecc_data <= ((ack_irf_ecc_done.replicate(8) & edp_rs3_ecc_e) | ((~ack_irf_ecc_done).replicate(8) & irf_ecc_data_hold))
    rml_irf_ecc_data <= irf_ecc_data
    rml_rng_ack_sel_ctl <= ((send_ack_0_0 | send_ack_irf_ecc) | send_ack_wrpr_cwp)
    rml_rng_wt_imask_ctl <= asi_wt_imask_ctl
    rml_rng_wt_ccr_ctl <= asr_wt_ccr_ctl
    rml_rng_rd_ctl <= cat(send_ack_irf_ecc_piped, asi_rd_imask_ctl, asr_rd_yreg_ctl, asr_rd_ccr_ctl, pr_rd_ctl)
    rml_rng_ack_ctl <= send_ack
    rml_rng_ack_cwp_tid <= wrpr_cwp_tid_hold
    rml_rng_ack_ecc_tid <= rd_irf_tid_hold
    rml_rng_ack_det_vld <= ((~detected_wrpr_cwp) & (~detected_rd_irf_ecc))
    _arch_yreg_tid0_in_80 = ((yreg_rng_we_0_0.replicate(32) & edp_rng_in_ff[31..0]) | (yreg_w_we_0_0.replicate(32) & edp_rd_ff_w))
    arch_yreg_tid0_in <= (_arch_yreg_tid0_in_80 | (((~yreg_rng_we_0_0) & (~yreg_w_we_0_0)).replicate(32) & arch_yreg_tid0_ff))
    _arch_yreg_tid1_in_81 = ((yreg_rng_we_1_1.replicate(32) & edp_rng_in_ff[31..0]) | (yreg_w_we_1_1.replicate(32) & edp_rd_ff_w))
    arch_yreg_tid1_in <= (_arch_yreg_tid1_in_81 | (((~yreg_rng_we_1_1) & (~yreg_w_we_1_1)).replicate(32) & arch_yreg_tid1_ff))
    _arch_yreg_tid2_in_82 = ((yreg_rng_we_2_2.replicate(32) & edp_rng_in_ff[31..0]) | (yreg_w_we_2_2.replicate(32) & edp_rd_ff_w))
    arch_yreg_tid2_in <= (_arch_yreg_tid2_in_82 | (((~yreg_rng_we_2_2) & (~yreg_w_we_2_2)).replicate(32) & arch_yreg_tid2_ff))
    _arch_yreg_tid3_in_83 = ((yreg_rng_we_3_3.replicate(32) & edp_rng_in_ff[31..0]) | (yreg_w_we_3_3.replicate(32) & edp_rd_ff_w))
    arch_yreg_tid3_in <= (_arch_yreg_tid3_in_83 | (((~yreg_rng_we_3_3) & (~yreg_w_we_3_3)).replicate(32) & arch_yreg_tid3_ff))
    _exu_y_data_e_84 = (((tid4_e[0].replicate(32) & arch_yreg_tid0_ff) | (tid4_e[1].replicate(32) & arch_yreg_tid1_ff)) | (tid4_e[2].replicate(32) & arch_yreg_tid2_ff))
    exu_y_data_e <= (_exu_y_data_e_84 | (tid4_e[3].replicate(32) & arch_yreg_tid3_ff))
    _rml_rng_y_data_85 = (((pr_tid_ctl == lit(0, width: 2)).replicate(32) & arch_yreg_tid0_ff) | ((pr_tid_ctl == lit(1, width: 2)).replicate(32) & arch_yreg_tid1_ff))
    rml_rng_y_data <= ((_rml_rng_y_data_85 | ((pr_tid_ctl == lit(2, width: 2)).replicate(32) & arch_yreg_tid2_ff)) | ((pr_tid_ctl == lit(3, width: 2)).replicate(32) & arch_yreg_tid3_ff))
    mbist_scanin <= scan_in
    cwp_trap_scanin <= mbist_scanout
    decoded_inst_d2e_scanin <= cwp_trap_scanout
    decoded_inst_e2m_scanin <= decoded_inst_d2e_scanout
    decoded_inst_m2b_scanin <= decoded_inst_e2m_scanout
    decoded_inst_b2w_scanin <= decoded_inst_m2b_scanout
    tid_p2d2e2m2b2w_scanin <= decoded_inst_b2w_scanout
    inst_vld_e2m2b2w_scanin <= tid_p2d2e2m2b2w_scanout
    exception_detected_m2b_scanin <= inst_vld_e2m2b2w_scanout
    flush_exu_b2w_scanin <= exception_detected_m2b_scanout
    exception_report_m2b_scanin <= flush_exu_b2w_scanout
    wrcwp_in_playf_scanin <= exception_report_m2b_scanout
    pr_wt_ff_scanin <= wrcwp_in_playf_scanout
    trap_ccr_cwp_ff_scanin <= pr_wt_ff_scanout
    winblock_slot_tid_m2d2e2m_scanin <= trap_ccr_cwp_ff_scanout
    i_rml_restore_en_ff_scanin <= winblock_slot_tid_m2d2e2m_scanout
    cwp_m2b_scanin <= i_rml_restore_en_ff_scanout
    cwp_b2w_scanin <= cwp_m2b_scanout
    cwp_speculative_scanin <= cwp_b2w_scanout
    cansave_e2m2b2w_scanin <= cwp_speculative_scanout
    canrestore_e2m2b2w_scanin <= cansave_e2m2b2w_scanout
    otherwin_e2m2b2w_scanin <= canrestore_e2m2b2w_scanout
    cleanwin_e2m2b2w_scanin <= otherwin_e2m2b2w_scanout
    cwp_e2m2b2w_scanin <= cleanwin_e2m2b2w_scanout
    pipe_rd_irf_ecc_valid_pp2p2d2e_scanin <= cwp_e2m2b2w_scanout
    save_wrpr_cwp_tid_scanin <= pipe_rd_irf_ecc_valid_pp2p2d2e_scanout
    save_rd_irf_tid_scanin <= save_wrpr_cwp_tid_scanout
    save_wrpr_cwp_scanin <= save_rd_irf_tid_scanout
    save_done_wrpr_cwp_scanin <= save_wrpr_cwp_scanout
    save_done_irf_ecc_scanin <= save_done_wrpr_cwp_scanout
    save_irf_ecc_data_scanin <= save_done_irf_ecc_scanout
    pipe_ack_irf_ecc_scanin <= save_irf_ecc_data_scanout
    asr_ctl_scanin <= pipe_ack_irf_ecc_scanout
    spares_scanin <= asr_ctl_scanout
    scan_out <= spares_scanout
    old_gl_ptr_wmr_scanin <= wmr_scan_in
    cansave_pr_wmr_scanin <= old_gl_ptr_wmr_scanout
    canrestore_pr_wmr_scanin <= cansave_pr_wmr_scanout
    otherwin_pr_wmr_scanin <= canrestore_pr_wmr_scanout
    cleanwin_pr_wmr_scanin <= otherwin_pr_wmr_scanout
    wstate_pr_wmr_scanin <= cleanwin_pr_wmr_scanout
    cwp_pr_wmr_scanin <= wstate_pr_wmr_scanout
    i_yreg0_ff_wmr_scanin <= cwp_pr_wmr_scanout
    i_yreg1_ff_wmr_scanin <= i_yreg0_ff_wmr_scanout
    i_yreg2_ff_wmr_scanin <= i_yreg1_ff_wmr_scanout
    i_yreg3_ff_wmr_scanin <= i_yreg2_ff_wmr_scanout
    wmr_scan_out <= i_yreg3_ff_wmr_scanout
    mbist_din <= cat(
      mbi_run, mbi_irf_read_en, mbi_irf_save_en, mbi_irf_restore_en, mbi_addr, mbi_irf_save_en_p1,
      mbi_irf_restore_en_p1
    )
    mbi_irf_restore_en_p2 <= mbist_dout[0]
    mbi_irf_save_en_p2 <= mbist_dout[1]
    mbi_addr_lth <= mbist_dout[11..2]
    mbi_irf_restore_en_p1 <= mbist_dout[12]
    mbi_irf_save_en_p1 <= mbist_dout[13]
    mbi_irf_read_en_p1 <= mbist_dout[14]
    mbi_run_lth <= mbist_dout[15]
    cwp_trap_din <= cat(tlu_ccr_cwp_valid, tlu_ccr_cwp_tid, tlu_cwp)
    trap_cwp <= cwp_trap_dout[2..0]
    trap_ccr_cwp_tid <= cwp_trap_dout[4..3]
    trap_ccr_cwp_valid <= cwp_trap_dout[5]
    decoded_inst_d2e_din <= cat(
      d_return, d_save, d_restore, d_flushw, d_saved, d_restored, d_allclean, d_otherw, d_normalw,
      d_invalw
    )
    invalw_e <= decoded_inst_d2e_dout[0]
    normalw_e <= decoded_inst_d2e_dout[1]
    otherw_e <= decoded_inst_d2e_dout[2]
    allclean_e <= decoded_inst_d2e_dout[3]
    restored_e <= decoded_inst_d2e_dout[4]
    saved_e <= decoded_inst_d2e_dout[5]
    flushw_e <= decoded_inst_d2e_dout[6]
    restore_e <= decoded_inst_d2e_dout[7]
    save_e <= decoded_inst_d2e_dout[8]
    return_e <= decoded_inst_d2e_dout[9]
    decoded_inst_e2m_din <= cat(
      return_e, save_e, restore_e, flushw_e, saved_e, restored_e, allclean_e, otherw_e, normalw_e,
      invalw_e
    )
    invalw_m <= decoded_inst_e2m_dout[0]
    normalw_m <= decoded_inst_e2m_dout[1]
    otherw_m <= decoded_inst_e2m_dout[2]
    allclean_m <= decoded_inst_e2m_dout[3]
    restored_m <= decoded_inst_e2m_dout[4]
    saved_m <= decoded_inst_e2m_dout[5]
    flushw_m <= decoded_inst_e2m_dout[6]
    restore_m <= decoded_inst_e2m_dout[7]
    save_m <= decoded_inst_e2m_dout[8]
    return_m <= decoded_inst_e2m_dout[9]
    decoded_inst_m2b_din <= cat(
      return_m, save_m, restore_m, saved_m, restored_m, allclean_m, otherw_m, normalw_m, invalw_m
    )
    invalw_b <= decoded_inst_m2b_dout[0]
    normalw_b <= decoded_inst_m2b_dout[1]
    otherw_b <= decoded_inst_m2b_dout[2]
    allclean_b <= decoded_inst_m2b_dout[3]
    restored_b <= decoded_inst_m2b_dout[4]
    saved_b <= decoded_inst_m2b_dout[5]
    restore_b <= decoded_inst_m2b_dout[6]
    save_b <= decoded_inst_m2b_dout[7]
    return_b <= decoded_inst_m2b_dout[8]
    decoded_inst_b2w_din <= cat(
      return_b, save_b, restore_b, saved_b, restored_b, allclean_b, otherw_b, normalw_b, invalw_b
    )
    invalw_w <= decoded_inst_b2w_dout[0]
    normalw_w <= decoded_inst_b2w_dout[1]
    otherw_w <= decoded_inst_b2w_dout[2]
    allclean_w <= decoded_inst_b2w_dout[3]
    restored_w <= decoded_inst_b2w_dout[4]
    saved_w <= decoded_inst_b2w_dout[5]
    restore_w <= decoded_inst_b2w_dout[6]
    save_w <= decoded_inst_b2w_dout[7]
    return_w <= decoded_inst_b2w_dout[8]
    tid_p2d2e2m2b2w_din <= cat(dec_tid_p, tid_d, tid_e, tid_m, tid_b, tid4_d)
    tid4_e <= tid_p2d2e2m2b2w_dout[3..0]
    tid_w <= tid_p2d2e2m2b2w_dout[5..4]
    tid_b <= tid_p2d2e2m2b2w_dout[7..6]
    tid_m <= tid_p2d2e2m2b2w_dout[9..8]
    tid_e <= tid_p2d2e2m2b2w_dout[11..10]
    tid_d <= tid_p2d2e2m2b2w_dout[13..12]
    inst_vld_e2m2b2w_din <= cat(inst_vld_e, inst_vld_m, inst_vld_b)
    inst_vld_w <= inst_vld_e2m2b2w_dout[0]
    inst_vld_noflush_b <= inst_vld_e2m2b2w_dout[1]
    inst_vld_noflush_m <= inst_vld_e2m2b2w_dout[2]
    flush_exu_b2w_din <= cat(tlu_flush_exu_b, dec_flush_b)
    dec_flush_w <= flush_exu_b2w_dout[0]
    flush_exu_w <= flush_exu_b2w_dout[1]
    exception_report_m2b_din <= cat(spill_m, cleanwin_exception_m, otherwin_is0_m)
    otherwin_is0_b <= exception_report_m2b_dout[0]
    cleanwin_exception_b <= exception_report_m2b_dout[1]
    spill_b <= exception_report_m2b_dout[2]
    pr_wt_ff_din <= cat(actual_wrpr_cwp, actual_wrpr_cwp_d, actual_wrpr_cwp_e)
    pr_wt_m <= pr_wt_ff_dout[0]
    actual_wrpr_cwp_e <= pr_wt_ff_dout[1]
    actual_wrpr_cwp_d <= pr_wt_ff_dout[2]
    trap_ccr_cwp_ff_din <= cat(trap_ccr_cwp_valid, trap_ccr_cwp_valid_d, trap_ccr_cwp_valid_e)
    trap_ccr_cwp_valid_m <= trap_ccr_cwp_ff_dout[0]
    trap_ccr_cwp_valid_e <= trap_ccr_cwp_ff_dout[1]
    trap_ccr_cwp_valid_d <= trap_ccr_cwp_ff_dout[2]
    winblock_slot_tid_m2d2e2m_din <= cat(rml_irf_cwpswap_tid_m, slot_tid_d, slot_tid_e)
    slot_tid_m <= winblock_slot_tid_m2d2e2m_dout[1..0]
    slot_tid_e <= winblock_slot_tid_m2d2e2m_dout[3..2]
    slot_tid_d <= winblock_slot_tid_m2d2e2m_dout[5..4]
    i_rml_restore_en_ff_din <= cat(
      rml_irf_save_even_m, rml_irf_save_odd_m, rml_irf_save_local_m, rml_irf_save_global,
      rml_irf_global_tid, rml_irf_cwpswap_tid_m, new_e_cwp_m, rml_irf_new_lo_cwp_m, rml_irf_new_agp
    )
    rml_irf_new_agp_ff <= i_rml_restore_en_ff_dout[1..0]
    raw_irf_new_lo_cwp_b <= i_rml_restore_en_ff_dout[4..2]
    raw_irf_new_e_cwp_b <= i_rml_restore_en_ff_dout[6..5]
    raw_irf_cwpswap_tid_b <= i_rml_restore_en_ff_dout[8..7]
    rml_irf_global_tid_ff <= i_rml_restore_en_ff_dout[10..9]
    rml_irf_restore_global_ff <= i_rml_restore_en_ff_dout[11]
    rml_irf_restore_local_b_ff <= i_rml_restore_en_ff_dout[12]
    rml_irf_restore_odd_b_ff <= i_rml_restore_en_ff_dout[13]
    rml_irf_restore_even_b_ff <= i_rml_restore_en_ff_dout[14]
    cwp_m2b_din <= cat(cwp_tid_m, cwp_new_m, cwp_update_m)
    cwp_update_b <= cwp_m2b_dout[0]
    cwp_new_b <= cwp_m2b_dout[3..1]
    cwp_tid_b <= cwp_m2b_dout[5..4]
    cwp_b2w_din <= cat(cwp_tid_b, cwp_new_b, cwp_update_no_flush_exu_b)
    cwp_update_w <= cwp_b2w_dout[0]
    cwp_new_w <= cwp_b2w_dout[3..1]
    cwp_tid_w <= cwp_b2w_dout[5..4]
    old_gl_ptr_din <= cat(gl_thr0_next, gl_thr1_next, gl_thr2_next, gl_thr3_next)
    gl_thr3 <= old_gl_ptr_dout[1..0]
    gl_thr2 <= old_gl_ptr_dout[3..2]
    gl_thr1 <= old_gl_ptr_dout[5..4]
    gl_thr0 <= old_gl_ptr_dout[7..6]
    cwp_oddwin_b <= cwp_speculative_dout
    cansave_pr_din <= cat(
      cansave_thr0_next_l, cansave_thr0_next[0], cansave_thr1_next_l, cansave_thr1_next[0],
      cansave_thr2_next_l, cansave_thr2_next[0], cansave_thr3_next_l, cansave_thr3_next[0]
    )
    cansave_thr3_l <= cansave_pr_dout[2..1]
    cansave_thr2_l <= cansave_pr_dout[5..4]
    cansave_thr1_l <= cansave_pr_dout[8..7]
    cansave_thr0_l <= cansave_pr_dout[11..10]
    cansave_e2m2b2w_din <= cat(cansave_e, cansave_m, cansave_b)
    cansave_w <= cansave_e2m2b2w_dout[2..0]
    cansave_b <= cansave_e2m2b2w_dout[5..3]
    cansave_m <= cansave_e2m2b2w_dout[8..6]
    canrestore_pr_din <= cat(canrestore_thr0_next, canrestore_thr1_next, canrestore_thr2_next, canrestore_thr3_next)
    canrestore_thr3 <= canrestore_pr_dout[2..0]
    canrestore_thr2 <= canrestore_pr_dout[5..3]
    canrestore_thr1 <= canrestore_pr_dout[8..6]
    canrestore_thr0 <= canrestore_pr_dout[11..9]
    canrestore_e2m2b2w_din <= cat(canrestore_e, canrestore_m, canrestore_b)
    canrestore_w <= canrestore_e2m2b2w_dout[2..0]
    canrestore_b <= canrestore_e2m2b2w_dout[5..3]
    canrestore_m <= canrestore_e2m2b2w_dout[8..6]
    otherwin_pr_din <= cat(otherwin_thr0_next, otherwin_thr1_next, otherwin_thr2_next, otherwin_thr3_next)
    otherwin_thr3 <= otherwin_pr_dout[2..0]
    otherwin_thr2 <= otherwin_pr_dout[5..3]
    otherwin_thr1 <= otherwin_pr_dout[8..6]
    otherwin_thr0 <= otherwin_pr_dout[11..9]
    otherwin_e2m2b2w_din <= cat(otherwin_e, otherwin_m, otherwin_b)
    otherwin_w <= otherwin_e2m2b2w_dout[2..0]
    otherwin_b <= otherwin_e2m2b2w_dout[5..3]
    otherwin_m <= otherwin_e2m2b2w_dout[8..6]
    cleanwin_pr_din <= cat(cleanwin_thr0_next_l, cleanwin_thr1_next_l, cleanwin_thr2_next_l, cleanwin_thr3_next_l)
    cleanwin_thr3_l <= cleanwin_pr_dout[2..0]
    cleanwin_thr2_l <= cleanwin_pr_dout[5..3]
    cleanwin_thr1_l <= cleanwin_pr_dout[8..6]
    cleanwin_thr0_l <= cleanwin_pr_dout[11..9]
    cleanwin_e2m2b2w_din <= cat(cleanwin_e, cleanwin_m, cleanwin_b)
    cleanwin_w <= cleanwin_e2m2b2w_dout[2..0]
    cleanwin_b <= cleanwin_e2m2b2w_dout[5..3]
    cleanwin_m <= cleanwin_e2m2b2w_dout[8..6]
    wstate_pr_din <= cat(wstate_thr0_next, wstate_thr1_next, wstate_thr2_next, wstate_thr3_next)
    wstate_thr3 <= wstate_pr_dout[5..0]
    wstate_thr2 <= wstate_pr_dout[11..6]
    wstate_thr1 <= wstate_pr_dout[17..12]
    wstate_thr0 <= wstate_pr_dout[23..18]
    cwp_pr_din <= cat(cwp_thr0_next, cwp_thr1_next, cwp_thr2_next, cwp_thr3_next)
    cwp_thr3 <= cwp_pr_dout[2..0]
    cwp_thr2 <= cwp_pr_dout[5..3]
    cwp_thr1 <= cwp_pr_dout[8..6]
    cwp_thr0 <= cwp_pr_dout[11..9]
    cwp_m <= cwp_e2m2b2w_dout
    pipe_rd_irf_ecc_valid_pp2p2d2e_din <= cat(rd_irf_ecc_valid, exu_test_valid, test_valid_p, rml_test_valid_d)
    ack_irf_ecc_done <= pipe_rd_irf_ecc_valid_pp2p2d2e_dout[0]
    rml_test_valid_d <= pipe_rd_irf_ecc_valid_pp2p2d2e_dout[1]
    test_valid_p <= pipe_rd_irf_ecc_valid_pp2p2d2e_dout[2]
    rd_irf_ecc_valid_lth <= pipe_rd_irf_ecc_valid_pp2p2d2e_dout[3]
    wrpr_cwp_tid_hold <= save_wrpr_cwp_tid_dout
    rd_irf_tid_hold <= save_rd_irf_tid_dout
    pr_new_cwp_wt_hold <= save_wrpr_cwp_dout
    done_wrpr_cwp_hold <= save_done_wrpr_cwp_dout
    done_irf_ecc_hold <= save_done_irf_ecc_dout
    irf_ecc_data_hold <= save_irf_ecc_data_dout
    send_ack_irf_ecc_piped <= pipe_ack_irf_ecc_dout
    asr_ctl_din <= cat(pr_tid, rd_irf_ecc_addr, pr_rd, pr_rd_src, asr_rd_src, pr_wt_src, asr_wt_src)
    asr_wt_yreg_ctl <= asr_ctl_dout[0]
    asr_wt_ccr_ctl <= asr_ctl_dout[1]
    asi_wt_imask_ctl <= asr_ctl_dout[2]
    pr_wt_cwp_ctl <= asr_ctl_dout[3]
    pr_wt_cansave_ctl <= asr_ctl_dout[4]
    pr_wt_canrestore_ctl <= asr_ctl_dout[5]
    pr_wt_cleanwin_ctl <= asr_ctl_dout[6]
    pr_wt_otherwin_ctl <= asr_ctl_dout[7]
    pr_wt_wstate_ctl <= asr_ctl_dout[8]
    asr_rd_yreg_ctl <= asr_ctl_dout[9]
    asr_rd_ccr_ctl <= asr_ctl_dout[10]
    asi_rd_imask_ctl <= asr_ctl_dout[11]
    pr_rd_src_ctl <= asr_ctl_dout[17..12]
    pr_rd_ctl <= asr_ctl_dout[18]
    pr_addr_ctl <= asr_ctl_dout[23..19]
    pr_tid_ctl <= asr_ctl_dout[25..24]
    clkgen_pm2_l1en <= (asr_wt_yreg_ctl | ect_yreg_wr_w)
    arch_yreg_tid0_ff <= i_yreg0_ff_dout
    arch_yreg_tid1_ff <= i_yreg1_ff_dout
    arch_yreg_tid2_ff <= i_yreg2_ff_dout
    arch_yreg_tid3_ff <= i_yreg3_ff_dout
    inst_0_0 <= dec_inst_d[0]
    inst_18_6 <= dec_inst_d[18..6]
    inst <= cat(inst_18_6, lit(0, width: 5), inst_0_0)
    cwp_inc2_cansave_m_0_0 <= ((cwp_m[0] & (~cansave_m[0])) | ((~cwp_m[0]) & cansave_m[0]))
    _cwp_inc2_cansave_m_1_1_86 = (((((~cwp_m[1]) & cwp_m[0]) & cansave_m[1]) & cansave_m[0]) | (((cwp_m[1] & cwp_m[0]) & (~cansave_m[1])) & cansave_m[0]))
    _cwp_inc2_cansave_m_1_1_87 = ((_cwp_inc2_cansave_m_1_1_86 | ((cwp_m[1] & cansave_m[1]) & (~cansave_m[0]))) | ((cwp_m[1] & (~cwp_m[0])) & cansave_m[1]))
    cwp_inc2_cansave_m_1_1 <= ((_cwp_inc2_cansave_m_1_1_87 | (((~cwp_m[1]) & (~cansave_m[1])) & (~cansave_m[0]))) | (((~cwp_m[1]) & (~cwp_m[0])) & (~cansave_m[1])))
    _cwp_inc2_cansave_m_2_2_88 = ((((((cwp_m[2] & cwp_m[1]) & cwp_m[0]) & (~cansave_m[2])) & cansave_m[1]) & cansave_m[0]) | ((((((~cwp_m[2]) & cwp_m[1]) & cwp_m[0]) & cansave_m[2]) & cansave_m[1]) & cansave_m[0]))
    _cwp_inc2_cansave_m_2_2_89 = (_cwp_inc2_cansave_m_2_2_88 | ((((cwp_m[2] & (~cwp_m[1])) & (~cansave_m[2])) & (~cansave_m[1])) & (~cansave_m[0])))
    _cwp_inc2_cansave_m_2_2_90 = (_cwp_inc2_cansave_m_2_2_89 | (((((~cwp_m[2]) & (~cwp_m[1])) & cansave_m[2]) & (~cansave_m[1])) & (~cansave_m[0])))
    _cwp_inc2_cansave_m_2_2_91 = (_cwp_inc2_cansave_m_2_2_90 | (((((~cwp_m[2]) & cwp_m[0]) & (~cansave_m[2])) & (~cansave_m[1])) & cansave_m[0]))
    _cwp_inc2_cansave_m_2_2_92 = (_cwp_inc2_cansave_m_2_2_91 | ((((cwp_m[2] & cwp_m[0]) & cansave_m[2]) & (~cansave_m[1])) & cansave_m[0]))
    _cwp_inc2_cansave_m_2_2_93 = ((_cwp_inc2_cansave_m_2_2_92 | ((((~cwp_m[2]) & cwp_m[1]) & (~cwp_m[0])) & (~cansave_m[2]))) | (((cwp_m[2] & cwp_m[1]) & (~cwp_m[0])) & cansave_m[2]))
    _cwp_inc2_cansave_m_2_2_94 = (_cwp_inc2_cansave_m_2_2_93 | ((((cwp_m[2] & (~cwp_m[1])) & (~cwp_m[0])) & (~cansave_m[2])) & (~cansave_m[1])))
    _cwp_inc2_cansave_m_2_2_95 = (_cwp_inc2_cansave_m_2_2_94 | (((((~cwp_m[2]) & (~cwp_m[1])) & (~cwp_m[0])) & cansave_m[2]) & (~cansave_m[1])))
    _cwp_inc2_cansave_m_2_2_96 = ((_cwp_inc2_cansave_m_2_2_95 | ((((~cwp_m[2]) & cwp_m[1]) & (~cansave_m[2])) & (~cansave_m[0]))) | (((cwp_m[2] & cwp_m[1]) & cansave_m[2]) & (~cansave_m[0])))
    cwp_inc2_cansave_m_2_2 <= ((_cwp_inc2_cansave_m_2_2_96 | ((((~cwp_m[2]) & (~cwp_m[1])) & (~cansave_m[2])) & cansave_m[1])) | (((cwp_m[2] & (~cwp_m[1])) & cansave_m[2]) & cansave_m[1]))
    cwp_inc2_cansave_m <= cat(cwp_inc2_cansave_m_2_2, cwp_inc2_cansave_m_1_1, cwp_inc2_cansave_m_0_0)
    cwp_we_w_0_0 <= (((~cwp_tid_w[1]) & (~cwp_tid_w[0])) & cwp_update_w)
    cwp_we_w_1_1 <= (((~cwp_tid_w[1]) & cwp_tid_w[0]) & cwp_update_w)
    cwp_we_w_2_2 <= ((cwp_tid_w[1] & (~cwp_tid_w[0])) & cwp_update_w)
    cwp_we_w_3_3 <= ((cwp_tid_w[1] & cwp_tid_w[0]) & cwp_update_w)
    cwp_we_w <= cat(cwp_we_w_3_3, cwp_we_w_2_2, cwp_we_w_1_1, cwp_we_w_0_0)
    cwp_pr_we_0_0 <= (((~wrpr_cwp_tid_hold[1]) & (~wrpr_cwp_tid_hold[0])) & pr_wt_m)
    cwp_pr_we_1_1 <= (((~wrpr_cwp_tid_hold[1]) & wrpr_cwp_tid_hold[0]) & pr_wt_m)
    cwp_pr_we_2_2 <= ((wrpr_cwp_tid_hold[1] & (~wrpr_cwp_tid_hold[0])) & pr_wt_m)
    cwp_pr_we_3_3 <= ((wrpr_cwp_tid_hold[1] & wrpr_cwp_tid_hold[0]) & pr_wt_m)
    cwp_pr_we <= cat(cwp_pr_we_3_3, cwp_pr_we_2_2, cwp_pr_we_1_1, cwp_pr_we_0_0)
    gl_we <= cat(gl_changed_thr3, gl_changed_thr2, gl_changed_thr1, gl_changed_thr0)
    gl_tid_0_0 <= (gl_changed_thr1 | gl_changed_thr3)
    gl_tid_1_1 <= (gl_changed_thr2 | gl_changed_thr3)
    gl_tid <= cat(gl_tid_1_1, gl_tid_0_0)
    cansave_we_w_0_0 <= ((tid_w == lit(0, width: 2)) & cansave_update_w)
    cansave_we_w_1_1 <= ((tid_w == lit(1, width: 2)) & cansave_update_w)
    cansave_we_w_2_2 <= ((tid_w == lit(2, width: 2)) & cansave_update_w)
    cansave_we_w_3_3 <= ((tid_w == lit(3, width: 2)) & cansave_update_w)
    cansave_we_w <= cat(cansave_we_w_3_3, cansave_we_w_2_2, cansave_we_w_1_1, cansave_we_w_0_0)
    cansave_pr_we_0_0 <= ((pr_tid_ctl == lit(0, width: 2)) & pr_wt_cansave_ctl)
    cansave_pr_we_1_1 <= ((pr_tid_ctl == lit(1, width: 2)) & pr_wt_cansave_ctl)
    cansave_pr_we_2_2 <= ((pr_tid_ctl == lit(2, width: 2)) & pr_wt_cansave_ctl)
    cansave_pr_we_3_3 <= ((pr_tid_ctl == lit(3, width: 2)) & pr_wt_cansave_ctl)
    cansave_pr_we <= cat(cansave_pr_we_3_3, cansave_pr_we_2_2, cansave_pr_we_1_1, cansave_pr_we_0_0)
    canrestore_we_w_0_0 <= ((tid_w == lit(0, width: 2)) & canrestore_update_w)
    canrestore_we_w_1_1 <= ((tid_w == lit(1, width: 2)) & canrestore_update_w)
    canrestore_we_w_2_2 <= ((tid_w == lit(2, width: 2)) & canrestore_update_w)
    canrestore_we_w_3_3 <= ((tid_w == lit(3, width: 2)) & canrestore_update_w)
    canrestore_we_w <= cat(canrestore_we_w_3_3, canrestore_we_w_2_2, canrestore_we_w_1_1, canrestore_we_w_0_0)
    canrestore_pr_we_0_0 <= ((pr_tid_ctl == lit(0, width: 2)) & pr_wt_canrestore_ctl)
    canrestore_pr_we_1_1 <= ((pr_tid_ctl == lit(1, width: 2)) & pr_wt_canrestore_ctl)
    canrestore_pr_we_2_2 <= ((pr_tid_ctl == lit(2, width: 2)) & pr_wt_canrestore_ctl)
    canrestore_pr_we_3_3 <= ((pr_tid_ctl == lit(3, width: 2)) & pr_wt_canrestore_ctl)
    canrestore_pr_we <= cat(canrestore_pr_we_3_3, canrestore_pr_we_2_2, canrestore_pr_we_1_1, canrestore_pr_we_0_0)
    otherwin_we_w_0_0 <= (((~tid_w[1]) & (~tid_w[0])) & otherwin_update_w)
    otherwin_we_w_1_1 <= (((~tid_w[1]) & tid_w[0]) & otherwin_update_w)
    otherwin_we_w_2_2 <= ((tid_w[1] & (~tid_w[0])) & otherwin_update_w)
    otherwin_we_w_3_3 <= ((tid_w[1] & tid_w[0]) & otherwin_update_w)
    otherwin_we_w <= cat(otherwin_we_w_3_3, otherwin_we_w_2_2, otherwin_we_w_1_1, otherwin_we_w_0_0)
    otherwin_pr_we_0_0 <= ((pr_tid_ctl == lit(0, width: 2)) & pr_wt_otherwin_ctl)
    otherwin_pr_we_1_1 <= ((pr_tid_ctl == lit(1, width: 2)) & pr_wt_otherwin_ctl)
    otherwin_pr_we_2_2 <= ((pr_tid_ctl == lit(2, width: 2)) & pr_wt_otherwin_ctl)
    otherwin_pr_we_3_3 <= ((pr_tid_ctl == lit(3, width: 2)) & pr_wt_otherwin_ctl)
    otherwin_pr_we <= cat(otherwin_pr_we_3_3, otherwin_pr_we_2_2, otherwin_pr_we_1_1, otherwin_pr_we_0_0)
    cleanwin_we_w_0_0 <= ((tid_w == lit(0, width: 2)) & cleanwin_update_w)
    cleanwin_we_w_1_1 <= ((tid_w == lit(1, width: 2)) & cleanwin_update_w)
    cleanwin_we_w_2_2 <= ((tid_w == lit(2, width: 2)) & cleanwin_update_w)
    cleanwin_we_w_3_3 <= ((tid_w == lit(3, width: 2)) & cleanwin_update_w)
    cleanwin_we_w <= cat(cleanwin_we_w_3_3, cleanwin_we_w_2_2, cleanwin_we_w_1_1, cleanwin_we_w_0_0)
    cleanwin_pr_we_0_0 <= ((pr_tid_ctl == lit(0, width: 2)) & pr_wt_cleanwin_ctl)
    cleanwin_pr_we_1_1 <= ((pr_tid_ctl == lit(1, width: 2)) & pr_wt_cleanwin_ctl)
    cleanwin_pr_we_2_2 <= ((pr_tid_ctl == lit(2, width: 2)) & pr_wt_cleanwin_ctl)
    cleanwin_pr_we_3_3 <= ((pr_tid_ctl == lit(3, width: 2)) & pr_wt_cleanwin_ctl)
    cleanwin_pr_we <= cat(cleanwin_pr_we_3_3, cleanwin_pr_we_2_2, cleanwin_pr_we_1_1, cleanwin_pr_we_0_0)
    wstate_pr_we_0_0 <= ((pr_tid_ctl == lit(0, width: 2)) & pr_wt_wstate_ctl)
    wstate_pr_we_1_1 <= ((pr_tid_ctl == lit(1, width: 2)) & pr_wt_wstate_ctl)
    wstate_pr_we_2_2 <= ((pr_tid_ctl == lit(2, width: 2)) & pr_wt_wstate_ctl)
    wstate_pr_we_3_3 <= ((pr_tid_ctl == lit(3, width: 2)) & pr_wt_wstate_ctl)
    wstate_pr_we <= cat(wstate_pr_we_3_3, wstate_pr_we_2_2, wstate_pr_we_1_1, wstate_pr_we_0_0)
    cwp_new_update_0_0 <= ((cwp_update_m & (~cwp_tid_m[1])) & (~cwp_tid_m[0]))
    cwp_new_update_1_1 <= ((cwp_update_m & (~cwp_tid_m[1])) & cwp_tid_m[0])
    cwp_new_update_2_2 <= ((cwp_update_m & cwp_tid_m[1]) & (~cwp_tid_m[0]))
    cwp_new_update_3_3 <= ((cwp_update_m & cwp_tid_m[1]) & cwp_tid_m[0])
    cwp_new_update <= cat(cwp_new_update_3_3, cwp_new_update_2_2, cwp_new_update_1_1, cwp_new_update_0_0)
    cwp_flushed_0_0 <= (((flush_exu_w | dec_flush_w) & (~tid_w[1])) & (~tid_w[0]))
    cwp_flushed_1_1 <= (((flush_exu_w | dec_flush_w) & (~tid_w[1])) & tid_w[0])
    cwp_flushed_2_2 <= (((flush_exu_w | dec_flush_w) & tid_w[1]) & (~tid_w[0]))
    cwp_flushed_3_3 <= (((flush_exu_w | dec_flush_w) & tid_w[1]) & tid_w[0])
    cwp_flushed <= cat(cwp_flushed_3_3, cwp_flushed_2_2, cwp_flushed_1_1, cwp_flushed_0_0)
    _cwp_oddwin_next_0_0_97 = (((cwp_new_update_0_0 & (~cwp_flushed_0_0)) & cwp_new_m[0]) | (((~cwp_new_update_0_0) & (~cwp_flushed_0_0)) & cwp_oddwin_b[0]))
    cwp_oddwin_next_0_0 <= (_cwp_oddwin_next_0_0_97 | (cwp_flushed_0_0 & cwp_thr0[0]))
    _cwp_oddwin_next_1_1_98 = (((cwp_new_update_1_1 & (~cwp_flushed_1_1)) & cwp_new_m[0]) | (((~cwp_new_update_1_1) & (~cwp_flushed_1_1)) & cwp_oddwin_b[1]))
    cwp_oddwin_next_1_1 <= (_cwp_oddwin_next_1_1_98 | (cwp_flushed_1_1 & cwp_thr1[0]))
    _cwp_oddwin_next_2_2_99 = (((cwp_new_update_2_2 & (~cwp_flushed_2_2)) & cwp_new_m[0]) | (((~cwp_new_update_2_2) & (~cwp_flushed_2_2)) & cwp_oddwin_b[2]))
    cwp_oddwin_next_2_2 <= (_cwp_oddwin_next_2_2_99 | (cwp_flushed_2_2 & cwp_thr2[0]))
    _cwp_oddwin_next_3_3_100 = (((cwp_new_update_3_3 & (~cwp_flushed_3_3)) & cwp_new_m[0]) | (((~cwp_new_update_3_3) & (~cwp_flushed_3_3)) & cwp_oddwin_b[3]))
    cwp_oddwin_next_3_3 <= (_cwp_oddwin_next_3_3_100 | (cwp_flushed_3_3 & cwp_thr3[0]))
    cwp_oddwin_next <= cat(cwp_oddwin_next_3_3, cwp_oddwin_next_2_2, cwp_oddwin_next_1_1, cwp_oddwin_next_0_0)
    cansave_thr0_0_0 <= cansave_pr_dout[9]
    cansave_thr0_2_1 <= (~cansave_thr0_l)
    cansave_thr0 <= cat(cansave_thr0_2_1, cansave_thr0_0_0)
    cansave_thr1_0_0 <= cansave_pr_dout[6]
    cansave_thr1_2_1 <= (~cansave_thr1_l)
    cansave_thr1 <= cat(cansave_thr1_2_1, cansave_thr1_0_0)
    cansave_thr2_0_0 <= cansave_pr_dout[3]
    cansave_thr2_2_1 <= (~cansave_thr2_l)
    cansave_thr2 <= cat(cansave_thr2_2_1, cansave_thr2_0_0)
    cansave_thr3_0_0 <= cansave_pr_dout[0]
    cansave_thr3_2_1 <= (~cansave_thr3_l)
    cansave_thr3 <= cat(cansave_thr3_2_1, cansave_thr3_0_0)
    data_1f_7_0 <= edp_rng_in_ff[7..0]
    data_1f_63_48 <= edp_rng_in_ff[63..48]
    data_1f <= cat(data_1f_63_48, lit(0, width: 40), data_1f_7_0)
    send_ack_0_0 <= ((((_pr_rd_79 | match_yreg) | match_ccr) | match_imask) | match_irf_ecc)
    send_ack <= cat(send_ack_wrpr_cwp, send_ack_0_0)
    pr_rd_src_0_0 <= (edp_rng_in_ff[59] & match_cwp)
    pr_rd_src_1_1 <= (edp_rng_in_ff[59] & match_cansave)
    pr_rd_src_2_2 <= (edp_rng_in_ff[59] & match_canrestore)
    pr_rd_src_3_3 <= (edp_rng_in_ff[59] & match_cleanwin)
    pr_rd_src_4_4 <= (edp_rng_in_ff[59] & match_otherwin)
    pr_rd_src_5_5 <= (edp_rng_in_ff[59] & match_wstate)
    pr_rd_src <= cat(pr_rd_src_5_5, pr_rd_src_4_4, pr_rd_src_3_3, pr_rd_src_2_2, pr_rd_src_1_1, pr_rd_src_0_0)
    pr_wt_src_0_0 <= ((~edp_rng_in_ff[59]) & match_cwp)
    pr_wt_src_1_1 <= ((~edp_rng_in_ff[59]) & match_cansave)
    pr_wt_src_2_2 <= ((~edp_rng_in_ff[59]) & match_canrestore)
    pr_wt_src_3_3 <= ((~edp_rng_in_ff[59]) & match_cleanwin)
    pr_wt_src_4_4 <= ((~edp_rng_in_ff[59]) & match_otherwin)
    pr_wt_src_5_5 <= ((~edp_rng_in_ff[59]) & match_wstate)
    pr_wt_src <= cat(pr_wt_src_5_5, pr_wt_src_4_4, pr_wt_src_3_3, pr_wt_src_2_2, pr_wt_src_1_1, pr_wt_src_0_0)
    asr_rd_src_0_0 <= (edp_rng_in_ff[59] & match_yreg)
    asr_rd_src_1_1 <= (edp_rng_in_ff[59] & match_ccr)
    asr_rd_src_2_2 <= (edp_rng_in_ff[59] & match_imask)
    asr_rd_src <= cat(asr_rd_src_2_2, asr_rd_src_1_1, asr_rd_src_0_0)
    asr_wt_src_0_0 <= ((~edp_rng_in_ff[59]) & match_yreg)
    asr_wt_src_1_1 <= ((~edp_rng_in_ff[59]) & match_ccr)
    asr_wt_src_2_2 <= ((~edp_rng_in_ff[59]) & match_imask)
    asr_wt_src <= cat(asr_wt_src_2_2, asr_wt_src_1_1, asr_wt_src_0_0)
    _rml_rng_data_out_2_0_101 = (((pr_rd_src_ctl[0].replicate(3) & cwp_pr_rd) | (pr_rd_src_ctl[1].replicate(3) & cansave_pr_rd)) | (pr_rd_src_ctl[2].replicate(3) & canrestore_pr_rd))
    _rml_rng_data_out_2_0_102 = ((_rml_rng_data_out_2_0_101 | (pr_rd_src_ctl[3].replicate(3) & cleanwin_pr_rd)) | (pr_rd_src_ctl[4].replicate(3) & otherwin_pr_rd))
    rml_rng_data_out_2_0 <= (_rml_rng_data_out_2_0_102 | (pr_rd_src_ctl[5].replicate(3) & wstate_pr_rd[2..0]))
    rml_rng_data_out_5_3 <= (pr_rd_src_ctl[5].replicate(3) & wstate_pr_rd[5..3])
    rml_rng_data_out <= cat(rml_rng_data_out_5_3, rml_rng_data_out_2_0)
    yreg_rng_we_0_0 <= (asr_wt_yreg_ctl & (pr_tid_ctl == lit(0, width: 2)))
    yreg_rng_we_1_1 <= (asr_wt_yreg_ctl & (pr_tid_ctl == lit(1, width: 2)))
    yreg_rng_we_2_2 <= (asr_wt_yreg_ctl & (pr_tid_ctl == lit(2, width: 2)))
    yreg_rng_we_3_3 <= (asr_wt_yreg_ctl & (pr_tid_ctl == lit(3, width: 2)))
    yreg_rng_we <= cat(yreg_rng_we_3_3, yreg_rng_we_2_2, yreg_rng_we_1_1, yreg_rng_we_0_0)
    yreg_w_we_0_0 <= (ect_yreg_wr_w & (ect_tid_lth_w == lit(0, width: 2)))
    yreg_w_we_1_1 <= (ect_yreg_wr_w & (ect_tid_lth_w == lit(1, width: 2)))
    yreg_w_we_2_2 <= (ect_yreg_wr_w & (ect_tid_lth_w == lit(2, width: 2)))
    yreg_w_we_3_3 <= (ect_yreg_wr_w & (ect_tid_lth_w == lit(3, width: 2)))
    yreg_w_we <= cat(yreg_w_we_3_3, yreg_w_we_2_2, yreg_w_we_1_1, yreg_w_we_0_0)
  end
end
