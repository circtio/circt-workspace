# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_rml.v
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

# T1-CPU/exu/sparc_exu_rml.v:39 (fixed configuration)
class SparcExuRml < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "sparc_exu_rml"
  end

  output :exu_tlu_spill_wtype, width: 3
  output :exu_tlu_spill_other
  output :exu_tlu_cwp_retry
  output :exu_tlu_cwp3_w, width: 3
  output :exu_tlu_cwp2_w, width: 3
  output :exu_tlu_cwp1_w, width: 3
  output :exu_tlu_cwp0_w, width: 3
  output :so
  output :exu_tlu_cwp_cmplt
  output :exu_tlu_cwp_cmplt_tid, width: 2
  output :rml_ecl_cwp_d, width: 3
  output :rml_ecl_cansave_d, width: 3
  output :rml_ecl_canrestore_d, width: 3
  output :rml_ecl_otherwin_d, width: 3
  output :rml_ecl_wstate_d, width: 6
  output :rml_ecl_cleanwin_d, width: 3
  output :rml_ecl_fill_e
  output :rml_ecl_clean_window_e
  output :rml_ecl_other_e
  output :rml_ecl_wtype_e, width: 3
  output :exu_ifu_spill_e
  output :rml_ecl_gl_e, width: 2
  output :rml_irf_old_lo_cwp_e, width: 3
  output :rml_irf_new_lo_cwp_e, width: 3
  output :rml_irf_old_e_cwp_e, width: 2
  output :rml_irf_new_e_cwp_e, width: 2
  output :rml_irf_swap_even_e
  output :rml_irf_swap_odd_e
  output :rml_irf_swap_local_e
  output :rml_irf_kill_restore_w
  output :rml_irf_cwpswap_tid_e, width: 2
  output :rml_ecl_swap_done, width: 4
  output :rml_ecl_rmlop_done_e
  output :exu_ifu_oddwin_s, width: 4
  output :exu_tlu_spill
  output :exu_tlu_spill_tid, width: 2
  output :rml_ecl_kill_m
  output :rml_irf_old_agp, width: 2
  output :rml_irf_new_agp, width: 2
  output :rml_irf_swap_global
  output :rml_irf_global_tid, width: 2
  input :tlu_exu_cwp_retry_m
  input :rst_tri_en
  input :rclk
  input :se
  input :si
  input :grst_l
  input :arst_l
  input :ifu_exu_tid_s2, width: 2
  input :ifu_exu_save_d
  input :ifu_exu_restore_d
  input :ifu_exu_saved_e
  input :ifu_exu_restored_e
  input :ifu_exu_flushw_e
  input :ecl_rml_thr_m, width: 4
  input :ecl_rml_thr_w, width: 4
  input :ecl_rml_cwp_wen_e
  input :ecl_rml_cansave_wen_w
  input :ecl_rml_canrestore_wen_w
  input :ecl_rml_otherwin_wen_w
  input :ecl_rml_wstate_wen_w
  input :ecl_rml_cleanwin_wen_w
  input :ecl_rml_xor_data_e, width: 3
  input :ecl_rml_kill_e
  input :ecl_rml_kill_w
  input :ecl_rml_early_flush_w
  input :exu_tlu_wsr_data_w, width: 6
  input :tlu_exu_agp, width: 2
  input :tlu_exu_agp_swap
  input :tlu_exu_agp_tid, width: 2
  input :tlu_exu_cwp_m, width: 3
  input :tlu_exu_cwpccr_update_m
  input :ecl_rml_inst_vld_w
  output :current_cwp, width: 12

  wire :clk
  wire :tid_d, width: 2
  wire :thr_d, width: 4
  wire :tid_e, width: 2
  wire :rml_reset_l
  wire :reset
  wire :save_e
  wire :save_m
  wire :restore_e
  wire :swap_e
  wire :agp_wen
  wire :agp_thr0, width: 2
  wire :agp_thr1, width: 2
  wire :agp_thr2, width: 2
  wire :agp_thr3, width: 2
  wire :agp_thr0_next, width: 2
  wire :agp_thr1_next, width: 2
  wire :agp_thr2_next, width: 2
  wire :agp_thr3_next, width: 2
  wire :agp_wen_thr0_w
  wire :agp_wen_thr1_w
  wire :agp_wen_thr2_w
  wire :agp_wen_thr3_w
  wire :new_agp, width: 2
  wire :agp_tid, width: 2
  wire :agp_thr, width: 4
  wire :full_swap_e
  wire :did_restore_m
  wire :did_restore_w
  wire :kill_restore_m
  wire :kill_restore_w
  wire :rml_ecl_cwp_e, width: 3
  wire :rml_ecl_cansave_e, width: 3
  wire :rml_ecl_canrestore_e, width: 3
  wire :rml_ecl_otherwin_e, width: 3
  wire :rml_ecl_cleanwin_e, width: 3
  wire :rml_next_cwp_e, width: 3
  wire :rml_next_cansave_e, width: 3
  wire :rml_next_canrestore_e, width: 3
  wire :rml_next_otherwin_e, width: 3
  wire :rml_next_cleanwin_e, width: 3
  wire :next_cwp_e, width: 3
  wire :next_cansave_e, width: 3
  wire :next_canrestore_e, width: 3
  wire :next_otherwin_e, width: 3
  wire :next_cleanwin_e, width: 3
  wire :next_cwp_m, width: 3
  wire :next_cansave_m, width: 3
  wire :next_canrestore_m, width: 3
  wire :next_otherwin_m, width: 3
  wire :next_cleanwin_m, width: 3
  wire :next_cansave_w, width: 3
  wire :next_canrestore_w, width: 3
  wire :next_otherwin_w, width: 3
  wire :next_cleanwin_w, width: 3
  wire :next_cwp_noreset_w, width: 3
  wire :next_cwp_w, width: 3
  wire :rml_cwp_wen_e
  wire :rml_cwp_wen_m
  wire :spill_cwp_e, width: 3
  wire :spill_cwp_carry0
  wire :spill_cwp_carry1
  wire :next_cwp_sel_inc
  wire :rml_cansave_wen_w
  wire :rml_canrestore_wen_w
  wire :rml_otherwin_wen_w
  wire :rml_cleanwin_wen_w
  wire :cansave_wen_w
  wire :canrestore_wen_w
  wire :otherwin_wen_w
  wire :cleanwin_wen_w
  wire :cwp_wen_nokill_w
  wire :cwp_wen_w
  wire :wstate_wen_w
  wire :cwp_wen_m
  wire :cansave_wen_m
  wire :canrestore_wen_m
  wire :otherwin_wen_m
  wire :cleanwin_wen_m
  wire :cansave_wen_valid_m
  wire :canrestore_wen_valid_m
  wire :otherwin_wen_valid_m
  wire :cleanwin_wen_valid_m
  wire :cwp_wen_e
  wire :cansave_wen_e
  wire :canrestore_wen_e
  wire :otherwin_wen_e
  wire :cleanwin_wen_e
  wire :cansave_inc_e
  wire :canrestore_inc_e
  wire :spill_trap_save
  wire :spill_trap_flush
  wire :spill_m
  wire :cleanwin_xor_canrestore, width: 3
  wire :otherwin_is0_e
  wire :cansave_is0_e
  wire :canrestore_is0_e
  wire :swap_locals_ins
  wire :swap_outs
  wire :old_cwp_e, width: 3
  wire :new_cwp_e, width: 3
  wire :rml_ecl_wtype_d, width: 3
  wire :rml_ecl_other_d
  wire :exu_tlu_spill_e
  wire :rml_ecl_kill_e
  wire :rml_kill_w
  wire :vld_w
  wire :win_trap_e
  wire :win_trap_m
  wire :win_trap_w
  wire :oddwin_m, width: 4
  wire :oddwin_w, width: 4
  wire :i, width: 32
  wire :next_cwp, width: 12
  wire :rstff_si
  wire :tid_s2d_q, width: 2
  wire :tid_s2d_si, width: 2
  wire :tid_d2e_q, width: 2
  wire :tid_d2e_si, width: 2
  wire :save_d2e_si
  wire :save_e2m_si
  wire :restore_d2e_si
  wire :win_trap_e2m_si
  wire :win_trap_m2w_si
  wire :spill_e2m_si
  wire :rml_kill_e2m_si
  wire :other_d2e_si
  wire :wtype_mux_dout, width: 3
  wire :wtype_mux_in0, width: 3
  wire :wtype_mux_in1, width: 3
  wire :wtype_mux_sel0
  wire :wtype_d2e_q, width: 3
  wire :wtype_d2e_si, width: 3
  wire :dff_did_restore_e2m_si
  wire :dff_did_restore_m2w_si
  wire :dff_kill_restore_m2w_si
  wire :cwp_inc_dout, width: 3
  wire :next_cwp_mux_dout, width: 3
  wire :cwp_wen_e2m_si
  wire :next_cwp_e2m_q, width: 3
  wire :next_cwp_e2m_si, width: 3
  wire :next_cwp_m2w_q, width: 3
  wire :next_cwp_m2w_si, width: 3
  wire :cwp_wen_m2w_si
  wire :oddwin_dff_q, width: 4
  wire :oddwin_dff_si, width: 4
  wire :cwp_rml_ecl_cwp_d, width: 3
  wire :cwp_rml_ecl_cwp_e, width: 3
  wire :cwp_exu_tlu_cwp0_w, width: 3
  wire :cwp_exu_tlu_cwp1_w, width: 3
  wire :cwp_exu_tlu_cwp2_w, width: 3
  wire :cwp_exu_tlu_cwp3_w, width: 3
  wire :cwp_rml_irf_cwpswap_tid_e, width: 2
  wire :cwp_old_cwp_e, width: 3
  wire :cwp_new_cwp_e, width: 3
  wire :cwp_exu_tlu_spill_wtype, width: 3
  wire :cwp_exu_tlu_spill_tid, width: 2
  wire :cwp_rml_ecl_swap_done, width: 4
  wire :cwp_exu_tlu_cwp_cmplt_tid, width: 2
  wire :cwp_oddwin_w, width: 4
  wire :cansave_inc_dout, width: 3
  wire :next_cansave_mux_dout, width: 3
  wire :next_cansave_mux_sel0
  wire :cansave_wen_e2m_si
  wire :next_cansave_e2m_q, width: 3
  wire :next_cansave_e2m_si, width: 3
  wire :cansave_wen_m2w_si
  wire :next_cansave_m2w_q, width: 3
  wire :next_cansave_m2w_si, width: 3
  wire :canrestore_inc_dout, width: 3
  wire :next_canrestore_mux_dout, width: 3
  wire :next_canrestore_mux_sel0
  wire :canrestore_wen_e2m_si
  wire :next_canrestore_e2m_q, width: 3
  wire :next_canrestore_e2m_si, width: 3
  wire :canrestore_wen_m2w_si
  wire :next_canrestore_m2w_q, width: 3
  wire :next_canrestore_m2w_si, width: 3
  wire :next_otherwin_mux_dout, width: 3
  wire :next_otherwin_mux_sel0
  wire :otherwin_wen_e2m_si
  wire :next_otherwin_e2m_q, width: 3
  wire :next_otherwin_e2m_si, width: 3
  wire :otherwin_wen_m2w_si
  wire :next_otherwin_m2w_q, width: 3
  wire :next_otherwin_m2w_si, width: 3
  wire :next_cleanwin_mux_dout, width: 3
  wire :next_cleanwin_mux_sel0
  wire :cleanwin_wen_e2m_si
  wire :next_cleanwin_e2m_q, width: 3
  wire :next_cleanwin_e2m_si, width: 3
  wire :cleanwin_wen_m2w_si
  wire :next_cleanwin_m2w_q, width: 3
  wire :next_cleanwin_m2w_si, width: 3
  wire :cansave_reg_data_out, width: 3
  wire :cansave_d2e_q, width: 3
  wire :cansave_d2e_si, width: 3
  wire :canrestore_reg_data_out, width: 3
  wire :canrestore_d2e_q, width: 3
  wire :canrestore_d2e_si, width: 3
  wire :otherwin_reg_data_out, width: 3
  wire :otherwin_d2e_q, width: 3
  wire :otherwin_d2e_si, width: 3
  wire :cleanwin_reg_data_out, width: 3
  wire :cleanwin_d2e_q, width: 3
  wire :cleanwin_d2e_si, width: 3
  wire :hi_wstate_reg_data_out, width: 3
  wire :hi_wstate_reg_data_in_w, width: 3
  wire :lo_wstate_reg_data_out, width: 3
  wire :lo_wstate_reg_data_in_w, width: 3
  wire :mux_agp_out1_dout, width: 2
  wire :mux_agp_out1_sel0
  wire :mux_agp_out1_sel1
  wire :mux_agp_out1_sel2
  wire :mux_agp_out1_sel3
  wire :agp_next0_mux_dout, width: 2
  wire :agp_next0_mux_sel0
  wire :agp_next1_mux_dout, width: 2
  wire :agp_next1_mux_sel0
  wire :agp_next2_mux_dout, width: 2
  wire :agp_next2_mux_sel0
  wire :agp_next3_mux_dout, width: 2
  wire :agp_next3_mux_sel0
  wire :dff_agp_thr0_q, width: 2
  wire :dff_agp_thr0_si, width: 2
  wire :dff_agp_thr1_q, width: 2
  wire :dff_agp_thr1_si, width: 2
  wire :dff_agp_thr2_q, width: 2
  wire :dff_agp_thr2_si, width: 2
  wire :dff_agp_thr3_q, width: 2
  wire :dff_agp_thr3_si, width: 2
  wire :thr_d_0_0
  wire :thr_d_1_1
  wire :thr_d_2_2
  wire :thr_d_3_3
  wire :spill_cwp_e_0_0
  wire :spill_cwp_e_1_1
  wire :spill_cwp_e_2_2
  wire :oddwin_m_0_0
  wire :oddwin_m_1_1
  wire :oddwin_m_2_2
  wire :oddwin_m_3_3
  wire :rml_next_otherwin_e_0_0
  wire :rml_next_otherwin_e_1_1
  wire :rml_next_otherwin_e_2_2
  wire :rml_next_cleanwin_e_0_0
  wire :rml_next_cleanwin_e_1_1
  wire :rml_next_cleanwin_e_2_2
  wire :agp_thr_0_0
  wire :agp_thr_1_1
  wire :agp_thr_2_2
  wire :agp_thr_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :rml_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :tid_s2d, DffS4, SIZE: 2
  port :ifu_exu_tid_s2 => [:tid_s2d, :din]
  port :clk => [:tid_s2d, :clk]
  port [:tid_s2d, :q] => :tid_s2d_q
  port :se => [:tid_s2d, :se]
  port :tid_s2d_si => [:tid_s2d, :si]

  instance :tid_d2e, DffS4, SIZE: 2
  port :tid_d => [:tid_d2e, :din]
  port :clk => [:tid_d2e, :clk]
  port [:tid_d2e, :q] => :tid_d2e_q
  port :se => [:tid_d2e, :se]
  port :tid_d2e_si => [:tid_d2e, :si]

  instance :save_d2e, DffS, SIZE: 1
  port :ifu_exu_save_d => [:save_d2e, :din]
  port :clk => [:save_d2e, :clk]
  port [:save_d2e, :q] => :save_e
  port :se => [:save_d2e, :se]
  port :save_d2e_si => [:save_d2e, :si]

  instance :save_e2m, DffS, SIZE: 1
  port :save_e => [:save_e2m, :din]
  port :clk => [:save_e2m, :clk]
  port [:save_e2m, :q] => :save_m
  port :se => [:save_e2m, :se]
  port :save_e2m_si => [:save_e2m, :si]

  instance :restore_d2e, DffS, SIZE: 1
  port :ifu_exu_restore_d => [:restore_d2e, :din]
  port :clk => [:restore_d2e, :clk]
  port [:restore_d2e, :q] => :restore_e
  port :se => [:restore_d2e, :se]
  port :restore_d2e_si => [:restore_d2e, :si]

  instance :win_trap_e2m, DffS, SIZE: 1
  port :win_trap_e => [:win_trap_e2m, :din]
  port :clk => [:win_trap_e2m, :clk]
  port [:win_trap_e2m, :q] => :win_trap_m
  port :se => [:win_trap_e2m, :se]
  port :win_trap_e2m_si => [:win_trap_e2m, :si]

  instance :win_trap_m2w, DffS, SIZE: 1
  port :win_trap_m => [:win_trap_m2w, :din]
  port :clk => [:win_trap_m2w, :clk]
  port [:win_trap_m2w, :q] => :win_trap_w
  port :se => [:win_trap_m2w, :se]
  port :win_trap_m2w_si => [:win_trap_m2w, :si]

  instance :spill_e2m, DffS, SIZE: 1
  port :exu_tlu_spill_e => [:spill_e2m, :din]
  port :clk => [:spill_e2m, :clk]
  port [:spill_e2m, :q] => :spill_m
  port :se => [:spill_e2m, :se]
  port :spill_e2m_si => [:spill_e2m, :si]

  instance :rml_kill_e2m, DffS, SIZE: 1
  port :rml_ecl_kill_e => [:rml_kill_e2m, :din]
  port :clk => [:rml_kill_e2m, :clk]
  port [:rml_kill_e2m, :q] => :rml_ecl_kill_m
  port :se => [:rml_kill_e2m, :se]
  port :rml_kill_e2m_si => [:rml_kill_e2m, :si]

  instance :other_d2e, DffS, SIZE: 1
  port :rml_ecl_other_d => [:other_d2e, :din]
  port :clk => [:other_d2e, :clk]
  port [:other_d2e, :q] => :rml_ecl_other_e
  port :se => [:other_d2e, :se]
  port :other_d2e_si => [:other_d2e, :si]

  instance :wtype_mux, Mux2ds153, SIZE: 3
  port [:wtype_mux, :dout] => :wtype_mux_dout
  port :wtype_mux_in0 => [:wtype_mux, :in0]
  port :wtype_mux_in1 => [:wtype_mux, :in1]
  port :wtype_mux_sel0 => [:wtype_mux, :sel0]
  port :rml_ecl_other_d => [:wtype_mux, :sel1]

  instance :wtype_d2e, DffS3, SIZE: 3
  port :rml_ecl_wtype_d => [:wtype_d2e, :din]
  port :clk => [:wtype_d2e, :clk]
  port [:wtype_d2e, :q] => :wtype_d2e_q
  port :se => [:wtype_d2e, :se]
  port :wtype_d2e_si => [:wtype_d2e, :si]

  instance :dff_did_restore_e2m, DffS, SIZE: 1
  port :swap_e => [:dff_did_restore_e2m, :din]
  port :clk => [:dff_did_restore_e2m, :clk]
  port [:dff_did_restore_e2m, :q] => :did_restore_m
  port :se => [:dff_did_restore_e2m, :se]
  port :dff_did_restore_e2m_si => [:dff_did_restore_e2m, :si]

  instance :dff_did_restore_m2w, DffS, SIZE: 1
  port :did_restore_m => [:dff_did_restore_m2w, :din]
  port :clk => [:dff_did_restore_m2w, :clk]
  port [:dff_did_restore_m2w, :q] => :did_restore_w
  port :se => [:dff_did_restore_m2w, :se]
  port :dff_did_restore_m2w_si => [:dff_did_restore_m2w, :si]

  instance :dff_kill_restore_m2w, DffS, SIZE: 1
  port :kill_restore_m => [:dff_kill_restore_m2w, :din]
  port :clk => [:dff_kill_restore_m2w, :clk]
  port [:dff_kill_restore_m2w, :q] => :kill_restore_w
  port :se => [:dff_kill_restore_m2w, :se]
  port :dff_kill_restore_m2w_si => [:dff_kill_restore_m2w, :si]

  instance :cwp_inc, SparcExuRmlInc3
  port [:cwp_inc, :dout] => :cwp_inc_dout
  port :rml_ecl_cwp_e => [:cwp_inc, :din]
  port :save_e => [:cwp_inc, :inc]

  instance :next_cwp_mux, Mux3ds, SIZE: 3
  port [:next_cwp_mux, :dout] => :next_cwp_mux_dout
  port :rml_next_cwp_e => [:next_cwp_mux, :in0]
  port :ecl_rml_xor_data_e => [:next_cwp_mux, :in1]
  port :spill_cwp_e => [:next_cwp_mux, :in2]
  port :next_cwp_sel_inc => [:next_cwp_mux, :sel0]
  port :ecl_rml_cwp_wen_e => [:next_cwp_mux, :sel1]
  port :exu_tlu_spill_e => [:next_cwp_mux, :sel2]

  instance :cwp_wen_e2m, DffS, SIZE: 1
  port :cwp_wen_e => [:cwp_wen_e2m, :din]
  port :clk => [:cwp_wen_e2m, :clk]
  port [:cwp_wen_e2m, :q] => :rml_cwp_wen_m
  port :se => [:cwp_wen_e2m, :se]
  port :cwp_wen_e2m_si => [:cwp_wen_e2m, :si]

  instance :next_cwp_e2m, DffS3, SIZE: 3
  port :next_cwp_e => [:next_cwp_e2m, :din]
  port :clk => [:next_cwp_e2m, :clk]
  port [:next_cwp_e2m, :q] => :next_cwp_e2m_q
  port :se => [:next_cwp_e2m, :se]
  port :next_cwp_e2m_si => [:next_cwp_e2m, :si]

  instance :next_cwp_m2w, DffS3, SIZE: 3
  port :next_cwp_m => [:next_cwp_m2w, :din]
  port :clk => [:next_cwp_m2w, :clk]
  port [:next_cwp_m2w, :q] => :next_cwp_m2w_q
  port :se => [:next_cwp_m2w, :se]
  port :next_cwp_m2w_si => [:next_cwp_m2w, :si]

  instance :cwp_wen_m2w, DffS, SIZE: 1
  port :cwp_wen_m => [:cwp_wen_m2w, :din]
  port :clk => [:cwp_wen_m2w, :clk]
  port [:cwp_wen_m2w, :q] => :cwp_wen_nokill_w
  port :se => [:cwp_wen_m2w, :se]
  port :cwp_wen_m2w_si => [:cwp_wen_m2w, :si]

  instance :oddwin_dff, DffS5, SIZE: 4
  port :oddwin_m => [:oddwin_dff, :din]
  port :clk => [:oddwin_dff, :clk]
  port [:oddwin_dff, :q] => :oddwin_dff_q
  port :se => [:oddwin_dff, :se]
  port :oddwin_dff_si => [:oddwin_dff, :si]

  instance :cwp, SparcExuRmlCwp
  port [:cwp, :rml_ecl_cwp_d] => :cwp_rml_ecl_cwp_d
  port [:cwp, :rml_ecl_cwp_e] => :cwp_rml_ecl_cwp_e
  port [:cwp, :exu_tlu_cwp0_w] => :cwp_exu_tlu_cwp0_w
  port [:cwp, :exu_tlu_cwp1_w] => :cwp_exu_tlu_cwp1_w
  port [:cwp, :exu_tlu_cwp2_w] => :cwp_exu_tlu_cwp2_w
  port [:cwp, :exu_tlu_cwp3_w] => :cwp_exu_tlu_cwp3_w
  port [:cwp, :rml_irf_cwpswap_tid_e] => :cwp_rml_irf_cwpswap_tid_e
  port [:cwp, :old_cwp_e] => :cwp_old_cwp_e
  port [:cwp, :new_cwp_e] => :cwp_new_cwp_e
  port [:cwp, :swap_locals_ins] => :swap_locals_ins
  port [:cwp, :swap_outs] => :swap_outs
  port [:cwp, :exu_tlu_spill] => :exu_tlu_spill
  port [:cwp, :exu_tlu_spill_wtype] => :cwp_exu_tlu_spill_wtype
  port [:cwp, :exu_tlu_spill_other] => :exu_tlu_spill_other
  port [:cwp, :exu_tlu_spill_tid] => :cwp_exu_tlu_spill_tid
  port [:cwp, :rml_ecl_swap_done] => :cwp_rml_ecl_swap_done
  port [:cwp, :exu_tlu_cwp_cmplt] => :exu_tlu_cwp_cmplt
  port [:cwp, :exu_tlu_cwp_cmplt_tid] => :cwp_exu_tlu_cwp_cmplt_tid
  port [:cwp, :exu_tlu_cwp_retry] => :exu_tlu_cwp_retry
  port [:cwp, :oddwin_w] => :cwp_oddwin_w
  port :clk => [:cwp, :clk]
  port :se => [:cwp, :se]
  port :reset => [:cwp, :reset]
  port :rst_tri_en => [:cwp, :rst_tri_en]
  port :rml_ecl_wtype_e => [:cwp, :rml_ecl_wtype_e]
  port :rml_ecl_other_e => [:cwp, :rml_ecl_other_e]
  port :exu_tlu_spill_e => [:cwp, :exu_tlu_spill_e]
  port :tlu_exu_cwpccr_update_m => [:cwp, :tlu_exu_cwpccr_update_m]
  port :tlu_exu_cwp_retry_m => [:cwp, :tlu_exu_cwp_retry_m]
  port :tlu_exu_cwp_m => [:cwp, :tlu_exu_cwp_m]
  port :thr_d => [:cwp, :thr_d]
  port :ecl_rml_thr_m => [:cwp, :ecl_rml_thr_m]
  port :ecl_rml_thr_w => [:cwp, :ecl_rml_thr_w]
  port :tid_e => [:cwp, :tid_e]
  port :next_cwp_w => [:cwp, :next_cwp_w]
  port :next_cwp_e => [:cwp, :next_cwp_e]
  port :cwp_wen_w => [:cwp, :cwp_wen_w]
  port :save_e => [:cwp, :save_e]
  port :restore_e => [:cwp, :restore_e]
  port :ifu_exu_flushw_e => [:cwp, :ifu_exu_flushw_e]
  port :ecl_rml_cwp_wen_e => [:cwp, :ecl_rml_cwp_wen_e]
  port :full_swap_e => [:cwp, :full_swap_e]
  port :rml_kill_w => [:cwp, :rml_kill_w]
  port [:cwp, :next_cwp] => :next_cwp

  instance :cansave_inc, SparcExuRmlInc3
  port [:cansave_inc, :dout] => :cansave_inc_dout
  port :rml_ecl_cansave_e => [:cansave_inc, :din]
  port :cansave_inc_e => [:cansave_inc, :inc]

  instance :next_cansave_mux, Mux2ds153, SIZE: 3
  port [:next_cansave_mux, :dout] => :next_cansave_mux_dout
  port :ecl_rml_xor_data_e => [:next_cansave_mux, :in0]
  port :rml_next_cansave_e => [:next_cansave_mux, :in1]
  port :next_cansave_mux_sel0 => [:next_cansave_mux, :sel0]
  port :cansave_wen_e => [:next_cansave_mux, :sel1]

  instance :cansave_wen_e2m, DffS, SIZE: 1
  port :cansave_wen_e => [:cansave_wen_e2m, :din]
  port :clk => [:cansave_wen_e2m, :clk]
  port [:cansave_wen_e2m, :q] => :cansave_wen_m
  port :se => [:cansave_wen_e2m, :se]
  port :cansave_wen_e2m_si => [:cansave_wen_e2m, :si]

  instance :next_cansave_e2m, DffS3, SIZE: 3
  port :next_cansave_e => [:next_cansave_e2m, :din]
  port :clk => [:next_cansave_e2m, :clk]
  port [:next_cansave_e2m, :q] => :next_cansave_e2m_q
  port :se => [:next_cansave_e2m, :se]
  port :next_cansave_e2m_si => [:next_cansave_e2m, :si]

  instance :cansave_wen_m2w, DffS, SIZE: 1
  port :cansave_wen_valid_m => [:cansave_wen_m2w, :din]
  port :clk => [:cansave_wen_m2w, :clk]
  port [:cansave_wen_m2w, :q] => :rml_cansave_wen_w
  port :se => [:cansave_wen_m2w, :se]
  port :cansave_wen_m2w_si => [:cansave_wen_m2w, :si]

  instance :next_cansave_m2w, DffS3, SIZE: 3
  port :next_cansave_m => [:next_cansave_m2w, :din]
  port :clk => [:next_cansave_m2w, :clk]
  port [:next_cansave_m2w, :q] => :next_cansave_m2w_q
  port :se => [:next_cansave_m2w, :se]
  port :next_cansave_m2w_si => [:next_cansave_m2w, :si]

  instance :canrestore_inc, SparcExuRmlInc3
  port [:canrestore_inc, :dout] => :canrestore_inc_dout
  port :rml_ecl_canrestore_e => [:canrestore_inc, :din]
  port :canrestore_inc_e => [:canrestore_inc, :inc]

  instance :next_canrestore_mux, Mux2ds153, SIZE: 3
  port [:next_canrestore_mux, :dout] => :next_canrestore_mux_dout
  port :ecl_rml_xor_data_e => [:next_canrestore_mux, :in0]
  port :rml_next_canrestore_e => [:next_canrestore_mux, :in1]
  port :next_canrestore_mux_sel0 => [:next_canrestore_mux, :sel0]
  port :canrestore_wen_e => [:next_canrestore_mux, :sel1]

  instance :canrestore_wen_e2m, DffS, SIZE: 1
  port :canrestore_wen_e => [:canrestore_wen_e2m, :din]
  port :clk => [:canrestore_wen_e2m, :clk]
  port [:canrestore_wen_e2m, :q] => :canrestore_wen_m
  port :se => [:canrestore_wen_e2m, :se]
  port :canrestore_wen_e2m_si => [:canrestore_wen_e2m, :si]

  instance :next_canrestore_e2m, DffS3, SIZE: 3
  port :next_canrestore_e => [:next_canrestore_e2m, :din]
  port :clk => [:next_canrestore_e2m, :clk]
  port [:next_canrestore_e2m, :q] => :next_canrestore_e2m_q
  port :se => [:next_canrestore_e2m, :se]
  port :next_canrestore_e2m_si => [:next_canrestore_e2m, :si]

  instance :canrestore_wen_m2w, DffS, SIZE: 1
  port :canrestore_wen_valid_m => [:canrestore_wen_m2w, :din]
  port :clk => [:canrestore_wen_m2w, :clk]
  port [:canrestore_wen_m2w, :q] => :rml_canrestore_wen_w
  port :se => [:canrestore_wen_m2w, :se]
  port :canrestore_wen_m2w_si => [:canrestore_wen_m2w, :si]

  instance :next_canrestore_m2w, DffS3, SIZE: 3
  port :next_canrestore_m => [:next_canrestore_m2w, :din]
  port :clk => [:next_canrestore_m2w, :clk]
  port [:next_canrestore_m2w, :q] => :next_canrestore_m2w_q
  port :se => [:next_canrestore_m2w, :se]
  port :next_canrestore_m2w_si => [:next_canrestore_m2w, :si]

  instance :next_otherwin_mux, Mux2ds153, SIZE: 3
  port [:next_otherwin_mux, :dout] => :next_otherwin_mux_dout
  port :ecl_rml_xor_data_e => [:next_otherwin_mux, :in0]
  port :rml_next_otherwin_e => [:next_otherwin_mux, :in1]
  port :next_otherwin_mux_sel0 => [:next_otherwin_mux, :sel0]
  port :otherwin_wen_e => [:next_otherwin_mux, :sel1]

  instance :otherwin_wen_e2m, DffS, SIZE: 1
  port :otherwin_wen_e => [:otherwin_wen_e2m, :din]
  port :clk => [:otherwin_wen_e2m, :clk]
  port [:otherwin_wen_e2m, :q] => :otherwin_wen_m
  port :se => [:otherwin_wen_e2m, :se]
  port :otherwin_wen_e2m_si => [:otherwin_wen_e2m, :si]

  instance :next_otherwin_e2m, DffS3, SIZE: 3
  port :next_otherwin_e => [:next_otherwin_e2m, :din]
  port :clk => [:next_otherwin_e2m, :clk]
  port [:next_otherwin_e2m, :q] => :next_otherwin_e2m_q
  port :se => [:next_otherwin_e2m, :se]
  port :next_otherwin_e2m_si => [:next_otherwin_e2m, :si]

  instance :otherwin_wen_m2w, DffS, SIZE: 1
  port :otherwin_wen_valid_m => [:otherwin_wen_m2w, :din]
  port :clk => [:otherwin_wen_m2w, :clk]
  port [:otherwin_wen_m2w, :q] => :rml_otherwin_wen_w
  port :se => [:otherwin_wen_m2w, :se]
  port :otherwin_wen_m2w_si => [:otherwin_wen_m2w, :si]

  instance :next_otherwin_m2w, DffS3, SIZE: 3
  port :next_otherwin_m => [:next_otherwin_m2w, :din]
  port :clk => [:next_otherwin_m2w, :clk]
  port [:next_otherwin_m2w, :q] => :next_otherwin_m2w_q
  port :se => [:next_otherwin_m2w, :se]
  port :next_otherwin_m2w_si => [:next_otherwin_m2w, :si]

  instance :next_cleanwin_mux, Mux2ds153, SIZE: 3
  port [:next_cleanwin_mux, :dout] => :next_cleanwin_mux_dout
  port :ecl_rml_xor_data_e => [:next_cleanwin_mux, :in0]
  port :rml_next_cleanwin_e => [:next_cleanwin_mux, :in1]
  port :next_cleanwin_mux_sel0 => [:next_cleanwin_mux, :sel0]
  port :cleanwin_wen_e => [:next_cleanwin_mux, :sel1]

  instance :cleanwin_wen_e2m, DffS, SIZE: 1
  port :cleanwin_wen_e => [:cleanwin_wen_e2m, :din]
  port :clk => [:cleanwin_wen_e2m, :clk]
  port [:cleanwin_wen_e2m, :q] => :cleanwin_wen_m
  port :se => [:cleanwin_wen_e2m, :se]
  port :cleanwin_wen_e2m_si => [:cleanwin_wen_e2m, :si]

  instance :next_cleanwin_e2m, DffS3, SIZE: 3
  port :next_cleanwin_e => [:next_cleanwin_e2m, :din]
  port :clk => [:next_cleanwin_e2m, :clk]
  port [:next_cleanwin_e2m, :q] => :next_cleanwin_e2m_q
  port :se => [:next_cleanwin_e2m, :se]
  port :next_cleanwin_e2m_si => [:next_cleanwin_e2m, :si]

  instance :cleanwin_wen_m2w, DffS, SIZE: 1
  port :cleanwin_wen_valid_m => [:cleanwin_wen_m2w, :din]
  port :clk => [:cleanwin_wen_m2w, :clk]
  port [:cleanwin_wen_m2w, :q] => :rml_cleanwin_wen_w
  port :se => [:cleanwin_wen_m2w, :se]
  port :cleanwin_wen_m2w_si => [:cleanwin_wen_m2w, :si]

  instance :next_cleanwin_m2w, DffS3, SIZE: 3
  port :next_cleanwin_m => [:next_cleanwin_m2w, :din]
  port :clk => [:next_cleanwin_m2w, :clk]
  port [:next_cleanwin_m2w, :q] => :next_cleanwin_m2w_q
  port :se => [:next_cleanwin_m2w, :se]
  port :next_cleanwin_m2w_si => [:next_cleanwin_m2w, :si]

  instance :cansave_reg, SparcExuReg
  port [:cansave_reg, :data_out] => :cansave_reg_data_out
  port :clk => [:cansave_reg, :clk]
  port :se => [:cansave_reg, :se]
  port :thr_d => [:cansave_reg, :thr_out]
  port :cansave_wen_w => [:cansave_reg, :wen_w]
  port :ecl_rml_thr_w => [:cansave_reg, :thr_w]
  port :next_cansave_w => [:cansave_reg, :data_in_w]

  instance :cansave_d2e, DffS3, SIZE: 3
  port :rml_ecl_cansave_d => [:cansave_d2e, :din]
  port :clk => [:cansave_d2e, :clk]
  port [:cansave_d2e, :q] => :cansave_d2e_q
  port :se => [:cansave_d2e, :se]
  port :cansave_d2e_si => [:cansave_d2e, :si]

  instance :canrestore_reg, SparcExuReg
  port [:canrestore_reg, :data_out] => :canrestore_reg_data_out
  port :clk => [:canrestore_reg, :clk]
  port :se => [:canrestore_reg, :se]
  port :thr_d => [:canrestore_reg, :thr_out]
  port :canrestore_wen_w => [:canrestore_reg, :wen_w]
  port :ecl_rml_thr_w => [:canrestore_reg, :thr_w]
  port :next_canrestore_w => [:canrestore_reg, :data_in_w]

  instance :canrestore_d2e, DffS3, SIZE: 3
  port :rml_ecl_canrestore_d => [:canrestore_d2e, :din]
  port :clk => [:canrestore_d2e, :clk]
  port [:canrestore_d2e, :q] => :canrestore_d2e_q
  port :se => [:canrestore_d2e, :se]
  port :canrestore_d2e_si => [:canrestore_d2e, :si]

  instance :otherwin_reg, SparcExuReg
  port [:otherwin_reg, :data_out] => :otherwin_reg_data_out
  port :clk => [:otherwin_reg, :clk]
  port :se => [:otherwin_reg, :se]
  port :thr_d => [:otherwin_reg, :thr_out]
  port :otherwin_wen_w => [:otherwin_reg, :wen_w]
  port :ecl_rml_thr_w => [:otherwin_reg, :thr_w]
  port :next_otherwin_w => [:otherwin_reg, :data_in_w]

  instance :otherwin_d2e, DffS3, SIZE: 3
  port :rml_ecl_otherwin_d => [:otherwin_d2e, :din]
  port :clk => [:otherwin_d2e, :clk]
  port [:otherwin_d2e, :q] => :otherwin_d2e_q
  port :se => [:otherwin_d2e, :se]
  port :otherwin_d2e_si => [:otherwin_d2e, :si]

  instance :cleanwin_reg, SparcExuReg
  port [:cleanwin_reg, :data_out] => :cleanwin_reg_data_out
  port :clk => [:cleanwin_reg, :clk]
  port :se => [:cleanwin_reg, :se]
  port :thr_d => [:cleanwin_reg, :thr_out]
  port :cleanwin_wen_w => [:cleanwin_reg, :wen_w]
  port :ecl_rml_thr_w => [:cleanwin_reg, :thr_w]
  port :next_cleanwin_w => [:cleanwin_reg, :data_in_w]

  instance :cleanwin_d2e, DffS3, SIZE: 3
  port :rml_ecl_cleanwin_d => [:cleanwin_d2e, :din]
  port :clk => [:cleanwin_d2e, :clk]
  port [:cleanwin_d2e, :q] => :cleanwin_d2e_q
  port :se => [:cleanwin_d2e, :se]
  port :cleanwin_d2e_si => [:cleanwin_d2e, :si]

  instance :hi_wstate_reg, SparcExuReg
  port [:hi_wstate_reg, :data_out] => :hi_wstate_reg_data_out
  port :clk => [:hi_wstate_reg, :clk]
  port :se => [:hi_wstate_reg, :se]
  port :thr_d => [:hi_wstate_reg, :thr_out]
  port :wstate_wen_w => [:hi_wstate_reg, :wen_w]
  port :ecl_rml_thr_w => [:hi_wstate_reg, :thr_w]
  port :hi_wstate_reg_data_in_w => [:hi_wstate_reg, :data_in_w]

  instance :lo_wstate_reg, SparcExuReg
  port [:lo_wstate_reg, :data_out] => :lo_wstate_reg_data_out
  port :clk => [:lo_wstate_reg, :clk]
  port :se => [:lo_wstate_reg, :se]
  port :thr_d => [:lo_wstate_reg, :thr_out]
  port :wstate_wen_w => [:lo_wstate_reg, :wen_w]
  port :ecl_rml_thr_w => [:lo_wstate_reg, :thr_w]
  port :lo_wstate_reg_data_in_w => [:lo_wstate_reg, :data_in_w]

  instance :mux_agp_out1, Mux4ds12, SIZE: 2
  port [:mux_agp_out1, :dout] => :mux_agp_out1_dout
  port :agp_thr0 => [:mux_agp_out1, :in0]
  port :agp_thr1 => [:mux_agp_out1, :in1]
  port :agp_thr2 => [:mux_agp_out1, :in2]
  port :agp_thr3 => [:mux_agp_out1, :in3]
  port :mux_agp_out1_sel0 => [:mux_agp_out1, :sel0]
  port :mux_agp_out1_sel1 => [:mux_agp_out1, :sel1]
  port :mux_agp_out1_sel2 => [:mux_agp_out1, :sel2]
  port :mux_agp_out1_sel3 => [:mux_agp_out1, :sel3]

  instance :agp_next0_mux, Mux2ds116, SIZE: 2
  port [:agp_next0_mux, :dout] => :agp_next0_mux_dout
  port :agp_thr0 => [:agp_next0_mux, :in0]
  port :new_agp => [:agp_next0_mux, :in1]
  port :agp_next0_mux_sel0 => [:agp_next0_mux, :sel0]
  port :agp_wen_thr0_w => [:agp_next0_mux, :sel1]

  instance :agp_next1_mux, Mux2ds116, SIZE: 2
  port [:agp_next1_mux, :dout] => :agp_next1_mux_dout
  port :agp_thr1 => [:agp_next1_mux, :in0]
  port :new_agp => [:agp_next1_mux, :in1]
  port :agp_next1_mux_sel0 => [:agp_next1_mux, :sel0]
  port :agp_wen_thr1_w => [:agp_next1_mux, :sel1]

  instance :agp_next2_mux, Mux2ds116, SIZE: 2
  port [:agp_next2_mux, :dout] => :agp_next2_mux_dout
  port :agp_thr2 => [:agp_next2_mux, :in0]
  port :new_agp => [:agp_next2_mux, :in1]
  port :agp_next2_mux_sel0 => [:agp_next2_mux, :sel0]
  port :agp_wen_thr2_w => [:agp_next2_mux, :sel1]

  instance :agp_next3_mux, Mux2ds116, SIZE: 2
  port [:agp_next3_mux, :dout] => :agp_next3_mux_dout
  port :agp_thr3 => [:agp_next3_mux, :in0]
  port :new_agp => [:agp_next3_mux, :in1]
  port :agp_next3_mux_sel0 => [:agp_next3_mux, :sel0]
  port :agp_wen_thr3_w => [:agp_next3_mux, :sel1]

  instance :dff_agp_thr0, DffS4, SIZE: 2
  port :agp_thr0_next => [:dff_agp_thr0, :din]
  port :clk => [:dff_agp_thr0, :clk]
  port [:dff_agp_thr0, :q] => :dff_agp_thr0_q
  port :se => [:dff_agp_thr0, :se]
  port :dff_agp_thr0_si => [:dff_agp_thr0, :si]

  instance :dff_agp_thr1, DffS4, SIZE: 2
  port :agp_thr1_next => [:dff_agp_thr1, :din]
  port :clk => [:dff_agp_thr1, :clk]
  port [:dff_agp_thr1, :q] => :dff_agp_thr1_q
  port :se => [:dff_agp_thr1, :se]
  port :dff_agp_thr1_si => [:dff_agp_thr1, :si]

  instance :dff_agp_thr2, DffS4, SIZE: 2
  port :agp_thr2_next => [:dff_agp_thr2, :din]
  port :clk => [:dff_agp_thr2, :clk]
  port [:dff_agp_thr2, :q] => :dff_agp_thr2_q
  port :se => [:dff_agp_thr2, :se]
  port :dff_agp_thr2_si => [:dff_agp_thr2, :si]

  instance :dff_agp_thr3, DffS4, SIZE: 2
  port :agp_thr3_next => [:dff_agp_thr3, :din]
  port :clk => [:dff_agp_thr3, :clk]
  port [:dff_agp_thr3, :q] => :dff_agp_thr3_q
  port :se => [:dff_agp_thr3, :se]
  port :dff_agp_thr3_si => [:dff_agp_thr3, :si]

  sequential clock: :clk do
    _current_cwp_1 = cat(
      cat(current_cwp[11..3], mux((cwp_wen_m & ecl_rml_thr_m[0]), next_cwp_m, next_cwp[2..0]))[11..6],
      mux((cwp_wen_m & ecl_rml_thr_m[1]), next_cwp_m, next_cwp[5..3]),
      cat(current_cwp[11..3], mux((cwp_wen_m & ecl_rml_thr_m[0]), next_cwp_m, next_cwp[2..0]))[2..0]
    )
    _current_cwp_2 = cat(
      _current_cwp_1[11..9], mux((cwp_wen_m & ecl_rml_thr_m[2]), next_cwp_m, next_cwp[8..6]),
      _current_cwp_1[5..0]
    )
    current_cwp <= cat(mux((cwp_wen_m & ecl_rml_thr_m[3]), next_cwp_m, next_cwp[11..9]), _current_cwp_2[8..0])
  end

  behavior do
    clk <= rclk
    reset <= (~rml_reset_l)
    vld_w <= (ecl_rml_inst_vld_w & ((~ecl_rml_early_flush_w) | win_trap_w))
    rml_kill_w <= (ecl_rml_kill_w | (~vld_w))
    win_trap_e <= ((rml_ecl_fill_e | exu_tlu_spill_e) | rml_ecl_clean_window_e)
    canrestore_is0_e <= (((~rml_ecl_canrestore_e[0]) & (~rml_ecl_canrestore_e[1])) & (~rml_ecl_canrestore_e[2]))
    cansave_is0_e <= (((~rml_ecl_cansave_e[0]) & (~rml_ecl_cansave_e[1])) & (~rml_ecl_cansave_e[2]))
    otherwin_is0_e <= (~rml_ecl_other_e)
    rml_ecl_rmlop_done_e <= ((ifu_exu_saved_e | ifu_exu_restored_e) | (ifu_exu_flushw_e & (~spill_trap_flush)))
    rml_ecl_fill_e <= (restore_e & canrestore_is0_e)
    spill_trap_save <= (save_e & cansave_is0_e)
    exu_ifu_spill_e <= spill_trap_save
    spill_trap_flush <= (ifu_exu_flushw_e & (~((rml_ecl_cansave_e[2] & rml_ecl_cansave_e[1]) & (~rml_ecl_cansave_e[0]))))
    exu_tlu_spill_e <= (spill_trap_save | spill_trap_flush)
    cleanwin_xor_canrestore <= (rml_ecl_cleanwin_e ^ rml_ecl_canrestore_e)
    _rml_ecl_clean_window_e_3 = ((~((cleanwin_xor_canrestore[2] | cleanwin_xor_canrestore[1]) | cleanwin_xor_canrestore[0])) & save_e)
    rml_ecl_clean_window_e <= (_rml_ecl_clean_window_e_3 & (~exu_tlu_spill_e))
    rml_ecl_kill_e <= (rml_ecl_fill_e | exu_tlu_spill_e)
    rml_ecl_other_d <= ((rml_ecl_otherwin_d[0] | rml_ecl_otherwin_d[1]) | rml_ecl_otherwin_d[2])
    rml_irf_old_lo_cwp_e <= old_cwp_e
    rml_irf_new_lo_cwp_e <= new_cwp_e
    rml_irf_old_e_cwp_e <= mux(old_cwp_e[0], (old_cwp_e[2..1] + lit(1, width: 2)).resize(2), old_cwp_e[2..1])
    rml_irf_new_e_cwp_e <= mux(new_cwp_e[0], (new_cwp_e[2..1] + lit(1, width: 2)).resize(2), new_cwp_e[2..1])
    rml_irf_swap_local_e <= (swap_e | swap_locals_ins)
    rml_irf_swap_odd_e <= (((((save_e | ecl_rml_cwp_wen_e) | spill_trap_flush) | swap_locals_ins) & old_cwp_e[0]) | ((restore_e | swap_outs) & (~old_cwp_e[0])))
    rml_irf_swap_even_e <= (((((save_e | ecl_rml_cwp_wen_e) | spill_trap_flush) | swap_locals_ins) & (~old_cwp_e[0])) | ((restore_e | swap_outs) & old_cwp_e[0]))
    swap_e <= (((save_e | restore_e) | ecl_rml_cwp_wen_e) | spill_trap_flush)
    kill_restore_m <= ((~spill_m) & save_m)
    rml_irf_kill_restore_w <= (kill_restore_w | (did_restore_w & rml_kill_w))
    spill_cwp_carry0 <= (rml_ecl_cwp_e[0] & rml_ecl_cansave_e[0])
    spill_cwp_carry1 <= (((rml_ecl_cwp_e[1] | rml_ecl_cansave_e[1]) | spill_cwp_carry0) & (~((rml_ecl_cwp_e[1] & rml_ecl_cansave_e[1]) & spill_cwp_carry0)))
    rml_cwp_wen_e <= ((save_e | restore_e) & (~exu_tlu_spill_e))
    cwp_wen_e <= ((rml_cwp_wen_e | ecl_rml_cwp_wen_e) & (~ecl_rml_kill_e))
    next_cwp_sel_inc <= (~(ecl_rml_cwp_wen_e | exu_tlu_spill_e))
    cwp_wen_m <= rml_cwp_wen_m
    cwp_wen_w <= (cwp_wen_nokill_w & (~rml_kill_w))
    next_cwp_w <= next_cwp_noreset_w
    full_swap_e <= (exu_tlu_spill_e | ecl_rml_cwp_wen_e)
    _cansave_wen_e_4 = ((((save_e & (~cansave_is0_e)) & (~rml_ecl_clean_window_e)) | ifu_exu_saved_e) | (restore_e & (~canrestore_is0_e)))
    cansave_wen_e <= (_cansave_wen_e_4 | (ifu_exu_restored_e & otherwin_is0_e))
    cansave_inc_e <= (restore_e | ifu_exu_saved_e)
    cansave_wen_valid_m <= cansave_wen_m
    cansave_wen_w <= ((rml_cansave_wen_w | ecl_rml_cansave_wen_w) & (~rml_kill_w))
    _canrestore_wen_e_5 = ((((save_e & (~cansave_is0_e)) & (~rml_ecl_clean_window_e)) | ifu_exu_restored_e) | (restore_e & (~canrestore_is0_e)))
    canrestore_wen_e <= (_canrestore_wen_e_5 | (ifu_exu_saved_e & otherwin_is0_e))
    canrestore_inc_e <= (ifu_exu_restored_e | save_e)
    canrestore_wen_valid_m <= canrestore_wen_m
    canrestore_wen_w <= ((rml_canrestore_wen_w | ecl_rml_canrestore_wen_w) & (~rml_kill_w))
    otherwin_wen_e <= ((ifu_exu_saved_e | ifu_exu_restored_e) & (~otherwin_is0_e))
    otherwin_wen_valid_m <= otherwin_wen_m
    otherwin_wen_w <= ((rml_otherwin_wen_w | ecl_rml_otherwin_wen_w) & (~rml_kill_w))
    cleanwin_wen_e <= (ifu_exu_restored_e & (~((rml_ecl_cleanwin_e[2] & rml_ecl_cleanwin_e[1]) & rml_ecl_cleanwin_e[0])))
    cleanwin_wen_valid_m <= cleanwin_wen_m
    cleanwin_wen_w <= ((rml_cleanwin_wen_w | ecl_rml_cleanwin_wen_w) & (~rml_kill_w))
    wstate_wen_w <= (ecl_rml_wstate_wen_w & (~rml_kill_w))
    rml_irf_new_agp <= tlu_exu_agp
    agp_tid <= tlu_exu_agp_tid
    agp_wen_thr0_w <= ((agp_thr_0_0 & agp_wen) | reset)
    agp_wen_thr1_w <= ((agp_thr_1_1 & agp_wen) | reset)
    agp_wen_thr2_w <= ((agp_thr_2_2 & agp_wen) | reset)
    agp_wen_thr3_w <= ((agp_thr_3_3 & agp_wen) | reset)
    agp_wen <= tlu_exu_agp_swap
    rml_irf_swap_global <= agp_wen
    rml_irf_global_tid <= agp_tid
    new_agp <= (rml_irf_new_agp | reset.replicate(2))
    rml_ecl_gl_e <= case_expr(tid_e, {
      0 => agp_thr0,
      1 => agp_thr1,
      2 => agp_thr2
    }, default: agp_thr3, width: 2)
    rstff_si <= lit(0, width: 1)
    tid_d <= tid_s2d_q
    tid_s2d_si <= lit(0, width: 2)
    tid_e <= tid_d2e_q
    tid_d2e_si <= lit(0, width: 2)
    save_d2e_si <= lit(0, width: 1)
    save_e2m_si <= lit(0, width: 1)
    restore_d2e_si <= lit(0, width: 1)
    win_trap_e2m_si <= lit(0, width: 1)
    win_trap_m2w_si <= lit(0, width: 1)
    spill_e2m_si <= lit(0, width: 1)
    rml_kill_e2m_si <= lit(0, width: 1)
    other_d2e_si <= lit(0, width: 1)
    rml_ecl_wtype_d <= wtype_mux_dout
    wtype_mux_in0 <= lo_wstate_reg_data_out
    wtype_mux_in1 <= hi_wstate_reg_data_out
    wtype_mux_sel0 <= (~rml_ecl_other_d)
    rml_ecl_wtype_e <= wtype_d2e_q
    wtype_d2e_si <= lit(0, width: 3)
    dff_did_restore_e2m_si <= lit(0, width: 1)
    dff_did_restore_m2w_si <= lit(0, width: 1)
    dff_kill_restore_m2w_si <= lit(0, width: 1)
    rml_next_cwp_e <= cwp_inc_dout
    next_cwp_e <= next_cwp_mux_dout
    cwp_wen_e2m_si <= lit(0, width: 1)
    next_cwp_m <= next_cwp_e2m_q
    next_cwp_e2m_si <= lit(0, width: 3)
    next_cwp_noreset_w <= next_cwp_m2w_q
    next_cwp_m2w_si <= lit(0, width: 3)
    cwp_wen_m2w_si <= lit(0, width: 1)
    exu_ifu_oddwin_s <= oddwin_dff_q
    oddwin_dff_si <= lit(0, width: 4)
    rml_ecl_cwp_d <= cwp_rml_ecl_cwp_d
    rml_ecl_cwp_e <= cwp_rml_ecl_cwp_e
    exu_tlu_cwp0_w <= cwp_exu_tlu_cwp0_w
    exu_tlu_cwp1_w <= cwp_exu_tlu_cwp1_w
    exu_tlu_cwp2_w <= cwp_exu_tlu_cwp2_w
    exu_tlu_cwp3_w <= cwp_exu_tlu_cwp3_w
    rml_irf_cwpswap_tid_e <= cwp_rml_irf_cwpswap_tid_e
    old_cwp_e <= cwp_old_cwp_e
    new_cwp_e <= cwp_new_cwp_e
    exu_tlu_spill_wtype <= cwp_exu_tlu_spill_wtype
    exu_tlu_spill_tid <= cwp_exu_tlu_spill_tid
    rml_ecl_swap_done <= cwp_rml_ecl_swap_done
    exu_tlu_cwp_cmplt_tid <= cwp_exu_tlu_cwp_cmplt_tid
    oddwin_w <= cwp_oddwin_w
    rml_next_cansave_e <= cansave_inc_dout
    next_cansave_e <= next_cansave_mux_dout
    next_cansave_mux_sel0 <= (~cansave_wen_e)
    cansave_wen_e2m_si <= lit(0, width: 1)
    next_cansave_m <= next_cansave_e2m_q
    next_cansave_e2m_si <= lit(0, width: 3)
    cansave_wen_m2w_si <= lit(0, width: 1)
    next_cansave_w <= next_cansave_m2w_q
    next_cansave_m2w_si <= lit(0, width: 3)
    rml_next_canrestore_e <= canrestore_inc_dout
    next_canrestore_e <= next_canrestore_mux_dout
    next_canrestore_mux_sel0 <= (~canrestore_wen_e)
    canrestore_wen_e2m_si <= lit(0, width: 1)
    next_canrestore_m <= next_canrestore_e2m_q
    next_canrestore_e2m_si <= lit(0, width: 3)
    canrestore_wen_m2w_si <= lit(0, width: 1)
    next_canrestore_w <= next_canrestore_m2w_q
    next_canrestore_m2w_si <= lit(0, width: 3)
    next_otherwin_e <= next_otherwin_mux_dout
    next_otherwin_mux_sel0 <= (~otherwin_wen_e)
    otherwin_wen_e2m_si <= lit(0, width: 1)
    next_otherwin_m <= next_otherwin_e2m_q
    next_otherwin_e2m_si <= lit(0, width: 3)
    otherwin_wen_m2w_si <= lit(0, width: 1)
    next_otherwin_w <= next_otherwin_m2w_q
    next_otherwin_m2w_si <= lit(0, width: 3)
    next_cleanwin_e <= next_cleanwin_mux_dout
    next_cleanwin_mux_sel0 <= (~cleanwin_wen_e)
    cleanwin_wen_e2m_si <= lit(0, width: 1)
    next_cleanwin_m <= next_cleanwin_e2m_q
    next_cleanwin_e2m_si <= lit(0, width: 3)
    cleanwin_wen_m2w_si <= lit(0, width: 1)
    next_cleanwin_w <= next_cleanwin_m2w_q
    next_cleanwin_m2w_si <= lit(0, width: 3)
    rml_ecl_cansave_d <= cansave_reg_data_out
    rml_ecl_cansave_e <= cansave_d2e_q
    cansave_d2e_si <= lit(0, width: 3)
    rml_ecl_canrestore_d <= canrestore_reg_data_out
    rml_ecl_canrestore_e <= canrestore_d2e_q
    canrestore_d2e_si <= lit(0, width: 3)
    rml_ecl_otherwin_d <= otherwin_reg_data_out
    rml_ecl_otherwin_e <= otherwin_d2e_q
    otherwin_d2e_si <= lit(0, width: 3)
    rml_ecl_cleanwin_d <= cleanwin_reg_data_out
    rml_ecl_cleanwin_e <= cleanwin_d2e_q
    cleanwin_d2e_si <= lit(0, width: 3)
    hi_wstate_reg_data_in_w <= exu_tlu_wsr_data_w[5..3]
    lo_wstate_reg_data_in_w <= exu_tlu_wsr_data_w[2..0]
    rml_irf_old_agp <= mux_agp_out1_dout
    mux_agp_out1_sel0 <= agp_thr_0_0
    mux_agp_out1_sel1 <= agp_thr_1_1
    mux_agp_out1_sel2 <= agp_thr_2_2
    mux_agp_out1_sel3 <= agp_thr_3_3
    agp_thr0_next <= agp_next0_mux_dout
    agp_next0_mux_sel0 <= (~agp_wen_thr0_w)
    agp_thr1_next <= agp_next1_mux_dout
    agp_next1_mux_sel0 <= (~agp_wen_thr1_w)
    agp_thr2_next <= agp_next2_mux_dout
    agp_next2_mux_sel0 <= (~agp_wen_thr2_w)
    agp_thr3_next <= agp_next3_mux_dout
    agp_next3_mux_sel0 <= (~agp_wen_thr3_w)
    agp_thr0 <= dff_agp_thr0_q
    dff_agp_thr0_si <= lit(0, width: 2)
    agp_thr1 <= dff_agp_thr1_q
    dff_agp_thr1_si <= lit(0, width: 2)
    agp_thr2 <= dff_agp_thr2_q
    dff_agp_thr2_si <= lit(0, width: 2)
    agp_thr3 <= dff_agp_thr3_q
    dff_agp_thr3_si <= lit(0, width: 2)
    thr_d_0_0 <= ((~tid_d[1]) & (~tid_d[0]))
    thr_d_1_1 <= ((~tid_d[1]) & tid_d[0])
    thr_d_2_2 <= (tid_d[1] & (~tid_d[0]))
    thr_d_3_3 <= (tid_d[1] & tid_d[0])
    thr_d <= cat(thr_d_3_3, thr_d_2_2, thr_d_1_1, thr_d_0_0)
    spill_cwp_e_0_0 <= (rml_ecl_cwp_e[0] ^ rml_ecl_cansave_e[0])
    spill_cwp_e_1_1 <= ((rml_ecl_cwp_e[1] ^ rml_ecl_cansave_e[1]) ^ (~spill_cwp_carry0))
    spill_cwp_e_2_2 <= ((rml_ecl_cwp_e[2] ^ rml_ecl_cansave_e[2]) ^ spill_cwp_carry1)
    spill_cwp_e <= cat(spill_cwp_e_2_2, spill_cwp_e_1_1, spill_cwp_e_0_0)
    oddwin_m_0_0 <= mux((cwp_wen_m & ecl_rml_thr_m[0]), next_cwp_m[0], oddwin_w[0])
    oddwin_m_1_1 <= mux((cwp_wen_m & ecl_rml_thr_m[1]), next_cwp_m[0], oddwin_w[1])
    oddwin_m_2_2 <= mux((cwp_wen_m & ecl_rml_thr_m[2]), next_cwp_m[0], oddwin_w[2])
    oddwin_m_3_3 <= mux((cwp_wen_m & ecl_rml_thr_m[3]), next_cwp_m[0], oddwin_w[3])
    oddwin_m <= cat(oddwin_m_3_3, oddwin_m_2_2, oddwin_m_1_1, oddwin_m_0_0)
    rml_next_otherwin_e_0_0 <= (~rml_ecl_otherwin_e[0])
    rml_next_otherwin_e_1_1 <= (rml_ecl_otherwin_e[1] ^ (~rml_ecl_otherwin_e[0]))
    rml_next_otherwin_e_2_2 <= ((rml_ecl_otherwin_e[2] & rml_ecl_otherwin_e[1]) | (rml_ecl_otherwin_e[2] & rml_ecl_otherwin_e[0]))
    rml_next_otherwin_e <= cat(rml_next_otherwin_e_2_2, rml_next_otherwin_e_1_1, rml_next_otherwin_e_0_0)
    rml_next_cleanwin_e_0_0 <= (~rml_ecl_cleanwin_e[0])
    rml_next_cleanwin_e_1_1 <= (rml_ecl_cleanwin_e[1] ^ rml_ecl_cleanwin_e[0])
    rml_next_cleanwin_e_2_2 <= ((((~rml_ecl_cleanwin_e[2]) & rml_ecl_cleanwin_e[1]) & rml_ecl_cleanwin_e[0]) | rml_ecl_cleanwin_e[2])
    rml_next_cleanwin_e <= cat(rml_next_cleanwin_e_2_2, rml_next_cleanwin_e_1_1, rml_next_cleanwin_e_0_0)
    agp_thr_0_0 <= ((~agp_tid[1]) & (~agp_tid[0]))
    agp_thr_1_1 <= ((~agp_tid[1]) & agp_tid[0])
    agp_thr_2_2 <= (agp_tid[1] & (~agp_tid[0]))
    agp_thr_3_3 <= (agp_tid[1] & agp_tid[0])
    agp_thr <= cat(agp_thr_3_3, agp_thr_2_2, agp_thr_1_1, agp_thr_0_0)
    rml_ecl_wstate_d <= cat(hi_wstate_reg_data_out, lo_wstate_reg_data_out)
    so <= lit(0, width: 1)
  end
end
