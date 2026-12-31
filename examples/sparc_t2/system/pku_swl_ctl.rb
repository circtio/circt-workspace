# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pku_swl_ctl.v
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

# design/sys/iop/spc/pku/rtl/pku_swl_ctl.v:35 (fixed configuration)
class PkuSwlCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pku_swl_ctl"
  end

  input :tlu_halted
  input :dec_block_store_stall
  input :dec_ierr_d
  input :tcu_do_mode
  input :lsu_pku_pmen
  input :spc_core_running_status
  input :lsu_spec_enable
  input :ifu_ibuffer_write_c
  input :ifu_buf0_inst, width: 32
  input :lsu_stb_alloc
  input :lsu_stb_dealloc
  input :lsu_block_store_kill
  input :swl_divide_wait_all, width: 8
  input :fgu_divide_completion
  input :ifu_buf0_valid_p
  input :ifu_upper_buffer_valid_p
  input :pku_raw_pick_p
  input :tlu_flush_ifu
  input :tlu_retry_state
  input :dec_valid_d
  input :dec_decode_d
  input :dec_true_valid_e
  input :lsu_sync
  input :lsu_complete
  input :dec_br_taken_e
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :swl_ready_p
  output :swl_spec_ready_p
  output :pku_inst_cnt_brtaken0, width: 2
  output :pku_inst_cnt_brtaken1, width: 2
  output :pku_annul_ds_dcti_brtaken0_e
  output :pku_annul_ds_dcti_brtaken1_e
  output :pku_load_flush_w
  output :pku_flush_upper_buffer
  output :pku_flush_buffer0
  output :pku_valid_e
  output :pku_flush_m
  output :pku_flush_b
  output :pku_flush_lm
  output :pku_flush_lb
  output :pku_flush_f1
  output :pku_flush_f2
  output :pku_ds_e
  output :swl_divide_wait
  output :swl_cancel_pick_p
  output :pku_quiesce
  output :scan_out
  output :pku_lsu_p
  output :pku_fgu_p
  output :pku_pdist_p
  output :pku_twocycle_p
  output :pku_idest_p
  output :pku_fdest_p
  output :pku_fsrc_rd_p
  output :pku_isrc_rs1_p
  output :pku_isrc_rs2_p
  output :pku_isrc_rd_p

  wire :l1clk
  wire :spares_scanin
  wire :spares_scanout
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :illegal_p
  wire :i, width: 32
  wire :isrc_rs1_u
  wire :isrc_rs2_u
  wire :isrc_rd_u
  wire :idest_u
  wire :fsrc_rs1_u
  wire :fsrc_rs2_u
  wire :fsrc_rd_u
  wire :fdest_u
  wire :fgu_u
  wire :dcti_u
  wire :specbr_u
  wire :specld_u
  wire :specfp_u
  wire :lsu_u
  wire :postsync_u
  wire :div_u
  wire :pdist_u
  wire :condbr_u
  wire :callclass_u
  wire :fccsrc_u
  wire :fsrsync_u
  wire :twocycle_u
  wire :bkick_u
  wire :fbkick_u
  wire :fccdest_u
  wire :fpdest_single_u
  wire :fpdest_double_u
  wire :fpsrc_single_u
  wire :fpsrc_double_u
  wire :store_u
  wire :windowsync_u
  wire :fsrc_rs1_p
  wire :fsrc_rs2_p
  wire :dcti_p
  wire :specbr_p
  wire :specld_p
  wire :specfp_p
  wire :postsync_p
  wire :do_mode_f
  wire :div_p
  wire :condbr_p
  wire :callclass_p
  wire :fccsrc_p
  wire :fsrsync_p
  wire :bkick_p
  wire :fbkick_p
  wire :fccdest_p
  wire :fpdest_single_p
  wire :fpdest_double_p
  wire :fpsrc_single_p
  wire :fpsrc_double_p
  wire :store_p
  wire :windowsync_p
  wire :do_modef_scanin
  wire :do_modef_scanout
  wire :l1clk_pm1
  wire :rs1, width: 5
  wire :rs2, width: 5
  wire :rd, width: 5
  wire :annul
  wire :vld_p
  wire :vld_1
  wire :valid
  wire :vld_d
  wire :vld_e
  wire :vld_m
  wire :vld_b
  wire :vld_w
  wire :vld_f4
  wire :vld_f5
  wire :vld_fb
  wire :lsu_sync_wait
  wire :pick_clken
  wire :vldraw_d
  wire :vldraw_e
  wire :vldraw_m
  wire :ext_flush
  wire :thread_active
  wire :l1clk_pm2
  wire :active_clken
  wire :external_flushf_scanin
  wire :external_flushf_scanout
  wire :lsu_ext_flush_in
  wire :lsu_ext_flushf_scanin
  wire :lsu_ext_flushf_scanout
  wire :lsu_ext_flush_w
  wire :divide_wait_outstanding
  wire :fpdouble_wait
  wire :fpdest_single_d
  wire :fpdest_single_e
  wire :fpdest_single_m
  wire :lsu_b
  wire :fpdest_single_b
  wire :lsu_w
  wire :fpdest_single_w
  wire :lsu_f4
  wire :fpdest_single_f4
  wire :fpdouble_cancel
  wire :lsu_f5
  wire :fpdest_single_f5
  wire :fpsingle_wait
  wire :fpdest_double_d
  wire :fpdest_double_e
  wire :fpdest_double_m
  wire :fpdest_double_b
  wire :fpdest_double_w
  wire :fpdest_double_f4
  wire :fpsingle_cancel
  wire :fpdest_double_f5
  wire :fccdep_wait
  wire :fccdest_d
  wire :fccdest_e
  wire :fccdest_m
  wire :fccdep_cancel
  wire :fccdest_b
  wire :fsrsync_wait
  wire :fgu_d
  wire :fgu_e
  wire :fgu_m
  wire :fgu_b
  wire :fgu_w
  wire :fsrsync_cancel
  wire :check_rs1_d
  wire :idest_d
  wire :specld_d
  wire :fdest_d
  wire :check_rs2_d
  wire :check_rd_d
  wire :check_rs1_e
  wire :idest_e
  wire :specld_e
  wire :fdest_e
  wire :check_rs2_e
  wire :check_rd_e
  wire :check_rs1_m
  wire :fdest_m
  wire :check_rs2_m
  wire :check_rd_m
  wire :check_rs1_b
  wire :fdest_b
  wire :check_rs2_b
  wire :check_rd_b
  wire :check_rs1_w
  wire :fdest_w
  wire :check_rs2_w
  wire :check_rd_w
  wire :cmp_rs1_rd_d
  wire :rd_d, width: 5
  wire :cmp_rs2_rd_d
  wire :cmp_rd_rd_d
  wire :cmp_rs1_rd_e
  wire :rd_e, width: 5
  wire :cmp_rs2_rd_e
  wire :cmp_rd_rd_e
  wire :cmp_rs1_rd_m
  wire :rd_m, width: 5
  wire :cmp_rs2_rd_m
  wire :cmp_rd_rd_m
  wire :cmp_rs1_rd_b
  wire :rd_b, width: 5
  wire :cmp_rs2_rd_b
  wire :cmp_rd_rd_b
  wire :cmp_rs1_rd_w
  wire :rd_w, width: 5
  wire :cmp_rs2_rd_w
  wire :cmp_rd_rd_w
  wire :dependent_cancel
  wire :wait_rs1_d
  wire :wait_rs2_d
  wire :wait_rd_d
  wire :wait_rs1_e
  wire :wait_rs2_e
  wire :wait_rd_e
  wire :wait_rd_m
  wire :wait_rd_b
  wire :dependent_wait
  wire :tlu_retryf_scanin
  wire :tlu_retryf_scanout
  wire :retry_state
  wire :block_store_stallf_scanin
  wire :block_store_stallf_scanout
  wire :block_store_stall, width: 2
  wire :full_scnt
  wire :lsu_sync_raw_w
  wire :dcti_d
  wire :dcti_e
  wire :any_twocycle_m
  wire :divide_wait1
  wire :stb_cancel
  wire :ldst_sync_single
  wire :ldst_sync_ldfsr
  wire :restore_scnt
  wire :pick_raw_p
  wire :pick_p
  wire :actual_pick_p
  wire :flush_p
  wire :actual_raw_pick_p
  wire :rawflush_p
  wire :set_postsync
  wire :clear_postsync
  wire :postsync_d
  wire :flush_d
  wire :postsync_e
  wire :flush_e
  wire :bkick_w
  wire :fbkick_fb
  wire :br_mispredict_m
  wire :callclass_m
  wire :bkick_m
  wire :postsync_in
  wire :post_sync
  wire :post_syncf_scanin
  wire :post_syncf_scanout
  wire :spec_enf_scanin
  wire :spec_enf_scanout
  wire :spec_en
  wire :active_threadf_scanin
  wire :active_threadf_scanout
  wire :set_postsync_ns
  wire :clear_postsync_ns
  wire :specbr_m
  wire :specld_b
  wire :fpvld_w2
  wire :lsu_sync_w
  wire :postsync_ns_in
  wire :postsync_ns
  wire :postsync_nsf_scanin
  wire :postsync_nsf_scanout
  wire :set_dep_wait
  wire :clear_dep_wait
  wire :dep_wait_in
  wire :set_dcti_wait
  wire :clear_dcti_wait
  wire :dcti_wait_in
  wire :set_dcti_couple_wait
  wire :clear_dcti_couple_wait
  wire :dcti_couple_wait_in
  wire :flush_div
  wire :div_d
  wire :div_e
  wire :set_divide_wait_in
  wire :clear_divide_wait_in
  wire :divide_wait_in
  wire :divide_waitf_scanin
  wire :divide_waitf_scanout
  wire :divide_wait1f_scanin
  wire :divide_wait1f_scanout
  wire :otherdivide_wait_in
  wire :lsu_completef_scanin
  wire :lsu_completef_scanout
  wire :lsu_complete_d1
  wire :lsu_complete_d2
  wire :set_lsu_sync_wait
  wire :clear_lsu_sync_wait
  wire :lsu_sync_wait_in
  wire :lsu_sync_waitf_scanin
  wire :lsu_sync_waitf_scanout
  wire :clear_lsu_sync_single
  wire :ldst_sync_single_in
  wire :ldst_sync_singlef_scanin
  wire :ldst_sync_singlef_scanout
  wire :clear_lsu_sync_ldfsr
  wire :fsrsync_w
  wire :specld_w
  wire :idest_w
  wire :ldst_sync_ldfsr_in
  wire :ldst_sync_ldfsrf_scanin
  wire :ldst_sync_ldfsrf_scanout
  wire :br_flush1_in
  wire :br_mispredict_e
  wire :brflush1_f_scanin
  wire :brflush1_f_scanout
  wire :br_flush1
  wire :br_flush2_in
  wire :brflush2_f_scanin
  wire :brflush2_f_scanout
  wire :brflush2
  wire :not_annul_ds1_in
  wire :annul_ds_dcti_e
  wire :not_annul_ds1_f_scanin
  wire :not_annul_ds1_f_scanout
  wire :not_annul_ds1
  wire :not_annul_ds2_in
  wire :not_annul_ds2_f_scanin
  wire :not_annul_ds2_f_scanout
  wire :not_annul_ds2
  wire :store_ds1_in
  wire :pick_store_d
  wire :store_ds1_f_scanin
  wire :store_ds1_f_scanout
  wire :store_ds1
  wire :store_ds2_in
  wire :store_ds2_f_scanin
  wire :store_ds2_f_scanout
  wire :store_ds2
  wire :store_ds
  wire :pick_store_p
  wire :late_flush_p
  wire :pickstoref_scanin
  wire :pickstoref_scanout
  wire :alloc_scnt
  wire :dealloc_scnt
  wire :inc_scnt_raw
  wire :dec_scnt_raw
  wire :hold_scnt_raw
  wire :annul_store_in
  wire :annul_store_f_scanin
  wire :annul_store_f_scanout
  wire :annul_store_d
  wire :inc_scnt
  wire :dec1_scnt
  wire :hold_scnt
  wire :dec2_scnt
  wire :inc2_ccnt
  wire :inc_ccnt_raw
  wire :inc1_ccnt
  wire :hold_ccnt_raw
  wire :hold_ccnt
  wire :dec_ccnt_raw
  wire :dec1_ccnt
  wire :ccnt_in, width: 4
  wire :ccnt, width: 4
  wire :scnt_in, width: 4
  wire :scnt, width: 4
  wire :scnt_f_scanin
  wire :scnt_f_scanout
  wire :alloc_ccnt
  wire :dealloc_ccnt
  wire :ccnt_raw_in, width: 4
  wire :ccnt_f_scanin
  wire :ccnt_f_scanout
  wire :stb_wait_in
  wire :rdy_in
  wire :spec_in
  wire :vld_d_in
  wire :specbr_d_in
  wire :specld_d_in
  wire :vld_e_in
  wire :specbr_e_in
  wire :specld_e_in
  wire :vld_m_in
  wire :specld_m_in
  wire :vld_b_in
  wire :specld_b_in
  wire :vld_w_in
  wire :specld_w_in
  wire :ready_in
  wire :readyf_scanin
  wire :readyf_scanout
  wire :spec_ready_in
  wire :spec_readyf_scanin
  wire :spec_readyf_scanout
  wire :allds_actual_p
  wire :allds_p
  wire :allds_is_p
  wire :allds_actual_d
  wire :allds_d
  wire :allds_is_d
  wire :allds_p_in
  wire :allds_p_f_scanin
  wire :allds_p_f_scanout
  wire :allds_d_in
  wire :allds_d_f_scanin
  wire :allds_d_f_scanout
  wire :allds_e_in
  wire :allds_e_f_scanin
  wire :allds_e_f_scanout
  wire :set_vld_d
  wire :clear_vld_d
  wire :vld_df_scanin
  wire :vld_df_scanout
  wire :vld_ef_scanin
  wire :vld_ef_scanout
  wire :valid_e
  wire :valid_e_in
  wire :valid_ef_scanin
  wire :valid_ef_scanout
  wire :vld_mf_scanin
  wire :vld_mf_scanout
  wire :flush_m
  wire :vld_bf_scanin
  wire :vld_bf_scanout
  wire :flush_b
  wire :vld_wf_scanin
  wire :vld_wf_scanout
  wire :fpvld_w1_in
  wire :specfp_w
  wire :fpvld_w1f_scanin
  wire :fpvld_w1f_scanout
  wire :fpvld_w1
  wire :fpvld_w2_in
  wire :fpvld_w2f_scanin
  wire :fpvld_w2f_scanout
  wire :set_vldraw_d
  wire :clear_vldraw_d
  wire :rawflush_d
  wire :vldraw_d_in
  wire :vldraw_df_scanin
  wire :vldraw_df_scanout
  wire :vldraw_e_in
  wire :vldraw_ef_scanin
  wire :vldraw_ef_scanout
  wire :vldraw_m_in
  wire :vldraw_mf_scanin
  wire :vldraw_mf_scanout
  wire :annul_ds_dcti_mf_scanin
  wire :annul_ds_dcti_mf_scanout
  wire :annul_ds_dcti_m
  wire :vldcnt_e_brtaken0_in
  wire :vldcnt_e_brtaken1_in
  wire :vldcnt_m_in
  wire :vld_f4_in
  wire :flush_w
  wire :vld_f4f_scanin
  wire :vld_f4f_scanout
  wire :vld_f5_in
  wire :flush_f4
  wire :vld_f5f_scanin
  wire :vld_f5f_scanout
  wire :vld_fb_in
  wire :flush_f5
  wire :vld_fbf_scanin
  wire :vld_fbf_scanout
  wire :any_twocycle_p
  wire :data_d_in, width: 24
  wire :data_d, width: 24
  wire :data_df_scanin
  wire :data_df_scanout
  wire :any_twocycle_d
  wire :bkick_d
  wire :lsu_d
  wire :fbkick_d
  wire :specfp_d
  wire :condbr_d
  wire :callclass_d
  wire :annul_d
  wire :specbr_d
  wire :specld_m
  wire :rdf_scanin
  wire :rdf_scanout
  wire :anytwocyclef_scanin
  wire :anytwocyclef_scanout
  wire :any_twocycle_e
  wire :specldf_scanin
  wire :specldf_scanout
  wire :postsyncf_scanin
  wire :postsyncf_scanout
  wire :divf_scanin
  wire :divf_scanout
  wire :dctif_scanin
  wire :dctif_scanout
  wire :specbref_scanin
  wire :specbref_scanout
  wire :specbr_e
  wire :specbrmf_scanin
  wire :specbrmf_scanout
  wire :annulf_scanin
  wire :annulf_scanout
  wire :annul_e
  wire :callclassf_scanin
  wire :callclassf_scanout
  wire :callclass_e
  wire :condbrf_scanin
  wire :condbrf_scanout
  wire :condbr_e
  wire :idestf_scanin
  wire :idestf_scanout
  wire :idest_m
  wire :idest_b
  wire :fdestf_scanin
  wire :fdestf_scanout
  wire :specfpf_scanin
  wire :specfpf_scanout
  wire :specfp_e
  wire :specfp_m
  wire :specfp_b
  wire :fbkickf_scanin
  wire :fbkickf_scanout
  wire :fbkick_e
  wire :fbkick_m
  wire :fbkick_b
  wire :fbkick_w
  wire :fbkick_f4
  wire :fbkick_f5
  wire :fgu_d_in
  wire :fguf_scanin
  wire :fguf_scanout
  wire :bkickf_scanin
  wire :bkickf_scanout
  wire :bkick_e
  wire :bkick_b
  wire :fpdest_doublef_scanin
  wire :fpdest_doublef_scanout
  wire :fpdest_singlef_scanin
  wire :fpdest_singlef_scanout
  wire :fccdestf_scanin
  wire :fccdestf_scanout
  wire :lsu_d_in
  wire :lsuf_scanin
  wire :lsuf_scanout
  wire :lsu_e
  wire :lsu_m
  wire :lsu_sync_early
  wire :lsu_sync_in
  wire :lsu_syncf_scanin
  wire :lsu_syncf_scanout
  wire :lsu_sync_raw_in
  wire :lsu_sync_rawf_scanin
  wire :lsu_sync_rawf_scanout
  wire :flush_f3
  wire :br_mispredict_m_in
  wire :br_mispredict_mf_scanin
  wire :br_mispredict_mf_scanout
  wire :flush_m_in
  wire :flush_mf_scanin
  wire :flush_mf_scanout
  wire :i_unused, width: 7
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :block_store_stallf_din, width: 2
  wire :block_store_stallf_dout, width: 2
  wire :lsu_completef_din, width: 2
  wire :lsu_completef_dout, width: 2
  wire :scnt_f_dout, width: 4
  wire :ccnt_f_dout, width: 4
  wire :data_df_dout, width: 24
  wire :rdf_din, width: 20
  wire :rdf_dout, width: 20
  wire :anytwocyclef_din, width: 2
  wire :anytwocyclef_dout, width: 2
  wire :specldf_din, width: 4
  wire :specldf_dout, width: 4
  wire :callclassf_din, width: 2
  wire :callclassf_dout, width: 2
  wire :idestf_din, width: 4
  wire :idestf_dout, width: 4
  wire :fdestf_din, width: 4
  wire :fdestf_dout, width: 4
  wire :specfpf_din, width: 4
  wire :specfpf_dout, width: 4
  wire :fbkickf_din, width: 7
  wire :fbkickf_dout, width: 7
  wire :fguf_din, width: 4
  wire :fguf_dout, width: 4
  wire :bkickf_din, width: 4
  wire :bkickf_dout, width: 4
  wire :fpdest_doublef_din, width: 6
  wire :fpdest_doublef_dout, width: 6
  wire :fpdest_singlef_din, width: 6
  wire :fpdest_singlef_dout, width: 6
  wire :fccdestf_din, width: 3
  wire :fccdestf_dout, width: 3
  wire :lsuf_din, width: 6
  wire :lsuf_dout, width: 6

  instance :clkgen, PkuSwlCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :spares, PkuSwlCtlSpareCtlMacroNum4
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :do_modef, PkuSwlCtlMsffCtlMacroWidth1
  port :tcu_do_mode => [:do_modef, :din]
  port :l1clk_pm1 => [:do_modef, :l1clk]
  port :do_modef_scanin => [:do_modef, :scan_in]
  port :siclk => [:do_modef, :siclk]
  port :soclk => [:do_modef, :soclk]
  port [:do_modef, :dout] => :do_mode_f
  port [:do_modef, :scan_out] => :do_modef_scanout

  instance :clkgenpm, PkuSwlCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgenpm, :l2clk]
  port :pick_clken => [:clkgenpm, :l1en]
  port :pce_ov => [:clkgenpm, :pce_ov]
  port :stop => [:clkgenpm, :stop]
  port :se => [:clkgenpm, :se]
  port [:clkgenpm, :l1clk] => :l1clk_pm2

  instance :clkgenactive, PkuSwlCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgenactive, :l2clk]
  port :active_clken => [:clkgenactive, :l1en]
  port :pce_ov => [:clkgenactive, :pce_ov]
  port :stop => [:clkgenactive, :stop]
  port :se => [:clkgenactive, :se]
  port [:clkgenactive, :l1clk] => :l1clk_pm1

  instance :external_flushf, PkuSwlCtlMsffCtlMacroWidth1
  port :tlu_flush_ifu => [:external_flushf, :din]
  port :l1clk_pm1 => [:external_flushf, :l1clk]
  port :external_flushf_scanin => [:external_flushf, :scan_in]
  port :siclk => [:external_flushf, :siclk]
  port :soclk => [:external_flushf, :soclk]
  port [:external_flushf, :dout] => :ext_flush
  port [:external_flushf, :scan_out] => :external_flushf_scanout

  instance :lsu_ext_flushf, PkuSwlCtlMsffCtlMacroWidth1
  port :lsu_ext_flush_in => [:lsu_ext_flushf, :din]
  port :l1clk_pm1 => [:lsu_ext_flushf, :l1clk]
  port :lsu_ext_flushf_scanin => [:lsu_ext_flushf, :scan_in]
  port :siclk => [:lsu_ext_flushf, :siclk]
  port :soclk => [:lsu_ext_flushf, :soclk]
  port [:lsu_ext_flushf, :dout] => :lsu_ext_flush_w
  port [:lsu_ext_flushf, :scan_out] => :lsu_ext_flushf_scanout

  instance :tlu_retryf, PkuSwlCtlMsffCtlMacroWidth1
  port :tlu_retry_state => [:tlu_retryf, :din]
  port :l1clk_pm1 => [:tlu_retryf, :l1clk]
  port :tlu_retryf_scanin => [:tlu_retryf, :scan_in]
  port :siclk => [:tlu_retryf, :siclk]
  port :soclk => [:tlu_retryf, :soclk]
  port [:tlu_retryf, :dout] => :retry_state
  port [:tlu_retryf, :scan_out] => :tlu_retryf_scanout

  instance :block_store_stallf, PkuSwlCtlMsffCtlMacroWidth2
  port :block_store_stallf_din => [:block_store_stallf, :din]
  port :l1clk_pm1 => [:block_store_stallf, :l1clk]
  port :block_store_stallf_scanin => [:block_store_stallf, :scan_in]
  port :siclk => [:block_store_stallf, :siclk]
  port :soclk => [:block_store_stallf, :soclk]
  port [:block_store_stallf, :dout] => :block_store_stallf_dout
  port [:block_store_stallf, :scan_out] => :block_store_stallf_scanout

  instance :post_syncf, PkuSwlCtlMsffCtlMacroWidth1
  port :postsync_in => [:post_syncf, :din]
  port :l1clk_pm2 => [:post_syncf, :l1clk]
  port :post_syncf_scanin => [:post_syncf, :scan_in]
  port :siclk => [:post_syncf, :siclk]
  port :soclk => [:post_syncf, :soclk]
  port [:post_syncf, :dout] => :post_sync
  port [:post_syncf, :scan_out] => :post_syncf_scanout

  instance :spec_enf, PkuSwlCtlMsffCtlMacroWidth1
  port :lsu_spec_enable => [:spec_enf, :din]
  port :l1clk_pm1 => [:spec_enf, :l1clk]
  port :spec_enf_scanin => [:spec_enf, :scan_in]
  port :siclk => [:spec_enf, :siclk]
  port :soclk => [:spec_enf, :soclk]
  port [:spec_enf, :dout] => :spec_en
  port [:spec_enf, :scan_out] => :spec_enf_scanout

  instance :active_threadf, PkuSwlCtlMsffCtlMacroWidth1
  port :spc_core_running_status => [:active_threadf, :din]
  port :l1clk => [:active_threadf, :l1clk]
  port :active_threadf_scanin => [:active_threadf, :scan_in]
  port :siclk => [:active_threadf, :siclk]
  port :soclk => [:active_threadf, :soclk]
  port [:active_threadf, :dout] => :thread_active
  port [:active_threadf, :scan_out] => :active_threadf_scanout

  instance :postsync_nsf, PkuSwlCtlMsffCtlMacroWidth1
  port :postsync_ns_in => [:postsync_nsf, :din]
  port :l1clk_pm2 => [:postsync_nsf, :l1clk]
  port :postsync_nsf_scanin => [:postsync_nsf, :scan_in]
  port :siclk => [:postsync_nsf, :siclk]
  port :soclk => [:postsync_nsf, :soclk]
  port [:postsync_nsf, :dout] => :postsync_ns
  port [:postsync_nsf, :scan_out] => :postsync_nsf_scanout

  instance :divide_waitf, PkuSwlCtlMsffCtlMacroWidth1
  port :divide_wait_in => [:divide_waitf, :din]
  port :l1clk_pm1 => [:divide_waitf, :l1clk]
  port :divide_waitf_scanin => [:divide_waitf, :scan_in]
  port :siclk => [:divide_waitf, :siclk]
  port :soclk => [:divide_waitf, :soclk]
  port [:divide_waitf, :dout] => :swl_divide_wait
  port [:divide_waitf, :scan_out] => :divide_waitf_scanout

  instance :divide_wait1f, PkuSwlCtlMsffCtlMacroWidth1
  port :swl_divide_wait => [:divide_wait1f, :din]
  port :l1clk_pm1 => [:divide_wait1f, :l1clk]
  port :divide_wait1f_scanin => [:divide_wait1f, :scan_in]
  port :siclk => [:divide_wait1f, :siclk]
  port :soclk => [:divide_wait1f, :soclk]
  port [:divide_wait1f, :dout] => :divide_wait1
  port [:divide_wait1f, :scan_out] => :divide_wait1f_scanout

  instance :lsu_completef, PkuSwlCtlMsffCtlMacroWidth2
  port :lsu_completef_din => [:lsu_completef, :din]
  port :l1clk_pm1 => [:lsu_completef, :l1clk]
  port :lsu_completef_scanin => [:lsu_completef, :scan_in]
  port :siclk => [:lsu_completef, :siclk]
  port :soclk => [:lsu_completef, :soclk]
  port [:lsu_completef, :dout] => :lsu_completef_dout
  port [:lsu_completef, :scan_out] => :lsu_completef_scanout

  instance :lsu_sync_waitf, PkuSwlCtlMsffCtlMacroWidth1
  port :lsu_sync_wait_in => [:lsu_sync_waitf, :din]
  port :l1clk_pm1 => [:lsu_sync_waitf, :l1clk]
  port :lsu_sync_waitf_scanin => [:lsu_sync_waitf, :scan_in]
  port :siclk => [:lsu_sync_waitf, :siclk]
  port :soclk => [:lsu_sync_waitf, :soclk]
  port [:lsu_sync_waitf, :dout] => :lsu_sync_wait
  port [:lsu_sync_waitf, :scan_out] => :lsu_sync_waitf_scanout

  instance :ldst_sync_singlef, PkuSwlCtlMsffCtlMacroWidth1
  port :ldst_sync_single_in => [:ldst_sync_singlef, :din]
  port :l1clk_pm1 => [:ldst_sync_singlef, :l1clk]
  port :ldst_sync_singlef_scanin => [:ldst_sync_singlef, :scan_in]
  port :siclk => [:ldst_sync_singlef, :siclk]
  port :soclk => [:ldst_sync_singlef, :soclk]
  port [:ldst_sync_singlef, :dout] => :ldst_sync_single
  port [:ldst_sync_singlef, :scan_out] => :ldst_sync_singlef_scanout

  instance :ldst_sync_ldfsrf, PkuSwlCtlMsffCtlMacroWidth1
  port :ldst_sync_ldfsr_in => [:ldst_sync_ldfsrf, :din]
  port :l1clk_pm1 => [:ldst_sync_ldfsrf, :l1clk]
  port :ldst_sync_ldfsrf_scanin => [:ldst_sync_ldfsrf, :scan_in]
  port :siclk => [:ldst_sync_ldfsrf, :siclk]
  port :soclk => [:ldst_sync_ldfsrf, :soclk]
  port [:ldst_sync_ldfsrf, :dout] => :ldst_sync_ldfsr
  port [:ldst_sync_ldfsrf, :scan_out] => :ldst_sync_ldfsrf_scanout

  instance :brflush1_f, PkuSwlCtlMsffCtlMacroWidth1
  port :br_flush1_in => [:brflush1_f, :din]
  port :l1clk_pm2 => [:brflush1_f, :l1clk]
  port :brflush1_f_scanin => [:brflush1_f, :scan_in]
  port :siclk => [:brflush1_f, :siclk]
  port :soclk => [:brflush1_f, :soclk]
  port [:brflush1_f, :dout] => :br_flush1
  port [:brflush1_f, :scan_out] => :brflush1_f_scanout

  instance :brflush2_f, PkuSwlCtlMsffCtlMacroWidth1
  port :br_flush2_in => [:brflush2_f, :din]
  port :l1clk_pm2 => [:brflush2_f, :l1clk]
  port :brflush2_f_scanin => [:brflush2_f, :scan_in]
  port :siclk => [:brflush2_f, :siclk]
  port :soclk => [:brflush2_f, :soclk]
  port [:brflush2_f, :dout] => :brflush2
  port [:brflush2_f, :scan_out] => :brflush2_f_scanout

  instance :not_annul_ds1_f, PkuSwlCtlMsffCtlMacroWidth1
  port :not_annul_ds1_in => [:not_annul_ds1_f, :din]
  port :l1clk_pm2 => [:not_annul_ds1_f, :l1clk]
  port :not_annul_ds1_f_scanin => [:not_annul_ds1_f, :scan_in]
  port :siclk => [:not_annul_ds1_f, :siclk]
  port :soclk => [:not_annul_ds1_f, :soclk]
  port [:not_annul_ds1_f, :dout] => :not_annul_ds1
  port [:not_annul_ds1_f, :scan_out] => :not_annul_ds1_f_scanout

  instance :not_annul_ds2_f, PkuSwlCtlMsffCtlMacroWidth1
  port :not_annul_ds2_in => [:not_annul_ds2_f, :din]
  port :l1clk_pm2 => [:not_annul_ds2_f, :l1clk]
  port :not_annul_ds2_f_scanin => [:not_annul_ds2_f, :scan_in]
  port :siclk => [:not_annul_ds2_f, :siclk]
  port :soclk => [:not_annul_ds2_f, :soclk]
  port [:not_annul_ds2_f, :dout] => :not_annul_ds2
  port [:not_annul_ds2_f, :scan_out] => :not_annul_ds2_f_scanout

  instance :store_ds1_f, PkuSwlCtlMsffCtlMacroWidth1
  port :store_ds1_in => [:store_ds1_f, :din]
  port :l1clk_pm2 => [:store_ds1_f, :l1clk]
  port :store_ds1_f_scanin => [:store_ds1_f, :scan_in]
  port :siclk => [:store_ds1_f, :siclk]
  port :soclk => [:store_ds1_f, :soclk]
  port [:store_ds1_f, :dout] => :store_ds1
  port [:store_ds1_f, :scan_out] => :store_ds1_f_scanout

  instance :store_ds2_f, PkuSwlCtlMsffCtlMacroWidth1
  port :store_ds2_in => [:store_ds2_f, :din]
  port :l1clk_pm2 => [:store_ds2_f, :l1clk]
  port :store_ds2_f_scanin => [:store_ds2_f, :scan_in]
  port :siclk => [:store_ds2_f, :siclk]
  port :soclk => [:store_ds2_f, :soclk]
  port [:store_ds2_f, :dout] => :store_ds2
  port [:store_ds2_f, :scan_out] => :store_ds2_f_scanout

  instance :pickstoref, PkuSwlCtlMsffCtlMacroWidth1
  port :pick_store_p => [:pickstoref, :din]
  port :l1clk_pm2 => [:pickstoref, :l1clk]
  port :pickstoref_scanin => [:pickstoref, :scan_in]
  port :siclk => [:pickstoref, :siclk]
  port :soclk => [:pickstoref, :soclk]
  port [:pickstoref, :dout] => :pick_store_d
  port [:pickstoref, :scan_out] => :pickstoref_scanout

  instance :annul_store_f, PkuSwlCtlMsffCtlMacroWidth1
  port :annul_store_in => [:annul_store_f, :din]
  port :l1clk_pm1 => [:annul_store_f, :l1clk]
  port :annul_store_f_scanin => [:annul_store_f, :scan_in]
  port :siclk => [:annul_store_f, :siclk]
  port :soclk => [:annul_store_f, :soclk]
  port [:annul_store_f, :dout] => :annul_store_d
  port [:annul_store_f, :scan_out] => :annul_store_f_scanout

  instance :scnt_f, PkuSwlCtlMsffCtlMacroWidth4
  port :scnt_in => [:scnt_f, :din]
  port :l1clk_pm1 => [:scnt_f, :l1clk]
  port :scnt_f_scanin => [:scnt_f, :scan_in]
  port :siclk => [:scnt_f, :siclk]
  port :soclk => [:scnt_f, :soclk]
  port [:scnt_f, :dout] => :scnt_f_dout
  port [:scnt_f, :scan_out] => :scnt_f_scanout

  instance :ccnt_f, PkuSwlCtlMsffCtlMacroWidth4
  port :ccnt_raw_in => [:ccnt_f, :din]
  port :l1clk_pm1 => [:ccnt_f, :l1clk]
  port :ccnt_f_scanin => [:ccnt_f, :scan_in]
  port :siclk => [:ccnt_f, :siclk]
  port :soclk => [:ccnt_f, :soclk]
  port [:ccnt_f, :dout] => :ccnt_f_dout
  port [:ccnt_f, :scan_out] => :ccnt_f_scanout

  instance :readyf, PkuSwlCtlMsffCtlMacroWidth1
  port :ready_in => [:readyf, :din]
  port :l1clk_pm1 => [:readyf, :l1clk]
  port :readyf_scanin => [:readyf, :scan_in]
  port :siclk => [:readyf, :siclk]
  port :soclk => [:readyf, :soclk]
  port [:readyf, :dout] => :swl_ready_p
  port [:readyf, :scan_out] => :readyf_scanout

  instance :spec_readyf, PkuSwlCtlMsffCtlMacroWidth1
  port :spec_ready_in => [:spec_readyf, :din]
  port :l1clk_pm1 => [:spec_readyf, :l1clk]
  port :spec_readyf_scanin => [:spec_readyf, :scan_in]
  port :siclk => [:spec_readyf, :siclk]
  port :soclk => [:spec_readyf, :soclk]
  port [:spec_readyf, :dout] => :swl_spec_ready_p
  port [:spec_readyf, :scan_out] => :spec_readyf_scanout

  instance :allds_p_f, PkuSwlCtlMsffCtlMacroWidth1
  port :allds_p_in => [:allds_p_f, :din]
  port :l1clk_pm2 => [:allds_p_f, :l1clk]
  port :allds_p_f_scanin => [:allds_p_f, :scan_in]
  port :siclk => [:allds_p_f, :siclk]
  port :soclk => [:allds_p_f, :soclk]
  port [:allds_p_f, :dout] => :allds_p
  port [:allds_p_f, :scan_out] => :allds_p_f_scanout

  instance :allds_d_f, PkuSwlCtlMsffCtlMacroWidth1
  port :allds_d_in => [:allds_d_f, :din]
  port :l1clk_pm2 => [:allds_d_f, :l1clk]
  port :allds_d_f_scanin => [:allds_d_f, :scan_in]
  port :siclk => [:allds_d_f, :siclk]
  port :soclk => [:allds_d_f, :soclk]
  port [:allds_d_f, :dout] => :allds_d
  port [:allds_d_f, :scan_out] => :allds_d_f_scanout

  instance :allds_e_f, PkuSwlCtlMsffCtlMacroWidth1
  port :allds_e_in => [:allds_e_f, :din]
  port :l1clk_pm2 => [:allds_e_f, :l1clk]
  port :allds_e_f_scanin => [:allds_e_f, :scan_in]
  port :siclk => [:allds_e_f, :siclk]
  port :soclk => [:allds_e_f, :soclk]
  port [:allds_e_f, :dout] => :pku_ds_e
  port [:allds_e_f, :scan_out] => :allds_e_f_scanout

  instance :vld_df, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_d_in => [:vld_df, :din]
  port :l1clk_pm2 => [:vld_df, :l1clk]
  port :vld_df_scanin => [:vld_df, :scan_in]
  port :siclk => [:vld_df, :siclk]
  port :soclk => [:vld_df, :soclk]
  port [:vld_df, :dout] => :vld_d
  port [:vld_df, :scan_out] => :vld_df_scanout

  instance :vld_ef, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_e_in => [:vld_ef, :din]
  port :l1clk_pm2 => [:vld_ef, :l1clk]
  port :vld_ef_scanin => [:vld_ef, :scan_in]
  port :siclk => [:vld_ef, :siclk]
  port :soclk => [:vld_ef, :soclk]
  port [:vld_ef, :dout] => :vld_e
  port [:vld_ef, :scan_out] => :vld_ef_scanout

  instance :valid_ef, PkuSwlCtlMsffCtlMacroWidth1
  port :valid_e_in => [:valid_ef, :din]
  port :l1clk_pm2 => [:valid_ef, :l1clk]
  port :valid_ef_scanin => [:valid_ef, :scan_in]
  port :siclk => [:valid_ef, :siclk]
  port :soclk => [:valid_ef, :soclk]
  port [:valid_ef, :dout] => :pku_valid_e
  port [:valid_ef, :scan_out] => :valid_ef_scanout

  instance :vld_mf, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_m_in => [:vld_mf, :din]
  port :l1clk_pm2 => [:vld_mf, :l1clk]
  port :vld_mf_scanin => [:vld_mf, :scan_in]
  port :siclk => [:vld_mf, :siclk]
  port :soclk => [:vld_mf, :soclk]
  port [:vld_mf, :dout] => :vld_m
  port [:vld_mf, :scan_out] => :vld_mf_scanout

  instance :vld_bf, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_b_in => [:vld_bf, :din]
  port :l1clk_pm2 => [:vld_bf, :l1clk]
  port :vld_bf_scanin => [:vld_bf, :scan_in]
  port :siclk => [:vld_bf, :siclk]
  port :soclk => [:vld_bf, :soclk]
  port [:vld_bf, :dout] => :vld_b
  port [:vld_bf, :scan_out] => :vld_bf_scanout

  instance :vld_wf, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_w_in => [:vld_wf, :din]
  port :l1clk_pm2 => [:vld_wf, :l1clk]
  port :vld_wf_scanin => [:vld_wf, :scan_in]
  port :siclk => [:vld_wf, :siclk]
  port :soclk => [:vld_wf, :soclk]
  port [:vld_wf, :dout] => :vld_w
  port [:vld_wf, :scan_out] => :vld_wf_scanout

  instance :fpvld_w1f, PkuSwlCtlMsffCtlMacroWidth1
  port :fpvld_w1_in => [:fpvld_w1f, :din]
  port :l1clk_pm2 => [:fpvld_w1f, :l1clk]
  port :fpvld_w1f_scanin => [:fpvld_w1f, :scan_in]
  port :siclk => [:fpvld_w1f, :siclk]
  port :soclk => [:fpvld_w1f, :soclk]
  port [:fpvld_w1f, :dout] => :fpvld_w1
  port [:fpvld_w1f, :scan_out] => :fpvld_w1f_scanout

  instance :fpvld_w2f, PkuSwlCtlMsffCtlMacroWidth1
  port :fpvld_w2_in => [:fpvld_w2f, :din]
  port :l1clk_pm2 => [:fpvld_w2f, :l1clk]
  port :fpvld_w2f_scanin => [:fpvld_w2f, :scan_in]
  port :siclk => [:fpvld_w2f, :siclk]
  port :soclk => [:fpvld_w2f, :soclk]
  port [:fpvld_w2f, :dout] => :fpvld_w2
  port [:fpvld_w2f, :scan_out] => :fpvld_w2f_scanout

  instance :vldraw_df, PkuSwlCtlMsffCtlMacroWidth1
  port :vldraw_d_in => [:vldraw_df, :din]
  port :l1clk_pm2 => [:vldraw_df, :l1clk]
  port :vldraw_df_scanin => [:vldraw_df, :scan_in]
  port :siclk => [:vldraw_df, :siclk]
  port :soclk => [:vldraw_df, :soclk]
  port [:vldraw_df, :dout] => :vldraw_d
  port [:vldraw_df, :scan_out] => :vldraw_df_scanout

  instance :vldraw_ef, PkuSwlCtlMsffCtlMacroWidth1
  port :vldraw_e_in => [:vldraw_ef, :din]
  port :l1clk_pm2 => [:vldraw_ef, :l1clk]
  port :vldraw_ef_scanin => [:vldraw_ef, :scan_in]
  port :siclk => [:vldraw_ef, :siclk]
  port :soclk => [:vldraw_ef, :soclk]
  port [:vldraw_ef, :dout] => :vldraw_e
  port [:vldraw_ef, :scan_out] => :vldraw_ef_scanout

  instance :vldraw_mf, PkuSwlCtlMsffCtlMacroWidth1
  port :vldraw_m_in => [:vldraw_mf, :din]
  port :l1clk_pm2 => [:vldraw_mf, :l1clk]
  port :vldraw_mf_scanin => [:vldraw_mf, :scan_in]
  port :siclk => [:vldraw_mf, :siclk]
  port :soclk => [:vldraw_mf, :soclk]
  port [:vldraw_mf, :dout] => :vldraw_m
  port [:vldraw_mf, :scan_out] => :vldraw_mf_scanout

  instance :annul_ds_dcti_mf, PkuSwlCtlMsffCtlMacroWidth1
  port :annul_ds_dcti_e => [:annul_ds_dcti_mf, :din]
  port :l1clk_pm2 => [:annul_ds_dcti_mf, :l1clk]
  port :annul_ds_dcti_mf_scanin => [:annul_ds_dcti_mf, :scan_in]
  port :siclk => [:annul_ds_dcti_mf, :siclk]
  port :soclk => [:annul_ds_dcti_mf, :soclk]
  port [:annul_ds_dcti_mf, :dout] => :annul_ds_dcti_m
  port [:annul_ds_dcti_mf, :scan_out] => :annul_ds_dcti_mf_scanout

  instance :vld_f4f, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_f4_in => [:vld_f4f, :din]
  port :l1clk_pm2 => [:vld_f4f, :l1clk]
  port :vld_f4f_scanin => [:vld_f4f, :scan_in]
  port :siclk => [:vld_f4f, :siclk]
  port :soclk => [:vld_f4f, :soclk]
  port [:vld_f4f, :dout] => :vld_f4
  port [:vld_f4f, :scan_out] => :vld_f4f_scanout

  instance :vld_f5f, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_f5_in => [:vld_f5f, :din]
  port :l1clk_pm2 => [:vld_f5f, :l1clk]
  port :vld_f5f_scanin => [:vld_f5f, :scan_in]
  port :siclk => [:vld_f5f, :siclk]
  port :soclk => [:vld_f5f, :soclk]
  port [:vld_f5f, :dout] => :vld_f5
  port [:vld_f5f, :scan_out] => :vld_f5f_scanout

  instance :vld_fbf, PkuSwlCtlMsffCtlMacroWidth1
  port :vld_fb_in => [:vld_fbf, :din]
  port :l1clk_pm2 => [:vld_fbf, :l1clk]
  port :vld_fbf_scanin => [:vld_fbf, :scan_in]
  port :siclk => [:vld_fbf, :siclk]
  port :soclk => [:vld_fbf, :soclk]
  port [:vld_fbf, :dout] => :vld_fb
  port [:vld_fbf, :scan_out] => :vld_fbf_scanout

  instance :data_df, PkuSwlCtlMsffCtlMacroWidth24
  port :data_d_in => [:data_df, :din]
  port :l1clk_pm2 => [:data_df, :l1clk]
  port :data_df_scanin => [:data_df, :scan_in]
  port :siclk => [:data_df, :siclk]
  port :soclk => [:data_df, :soclk]
  port [:data_df, :dout] => :data_df_dout
  port [:data_df, :scan_out] => :data_df_scanout

  instance :rdf, PkuSwlCtlMsffCtlMacroWidth20
  port :rdf_din => [:rdf, :din]
  port :l1clk_pm2 => [:rdf, :l1clk]
  port :rdf_scanin => [:rdf, :scan_in]
  port :siclk => [:rdf, :siclk]
  port :soclk => [:rdf, :soclk]
  port [:rdf, :dout] => :rdf_dout
  port [:rdf, :scan_out] => :rdf_scanout

  instance :anytwocyclef, PkuSwlCtlMsffCtlMacroWidth2
  port :anytwocyclef_din => [:anytwocyclef, :din]
  port :l1clk_pm2 => [:anytwocyclef, :l1clk]
  port :anytwocyclef_scanin => [:anytwocyclef, :scan_in]
  port :siclk => [:anytwocyclef, :siclk]
  port :soclk => [:anytwocyclef, :soclk]
  port [:anytwocyclef, :dout] => :anytwocyclef_dout
  port [:anytwocyclef, :scan_out] => :anytwocyclef_scanout

  instance :specldf, PkuSwlCtlMsffCtlMacroWidth4
  port :specldf_din => [:specldf, :din]
  port :l1clk_pm2 => [:specldf, :l1clk]
  port :specldf_scanin => [:specldf, :scan_in]
  port :siclk => [:specldf, :siclk]
  port :soclk => [:specldf, :soclk]
  port [:specldf, :dout] => :specldf_dout
  port [:specldf, :scan_out] => :specldf_scanout

  instance :postsyncf, PkuSwlCtlMsffCtlMacroWidth1
  port :postsync_d => [:postsyncf, :din]
  port :l1clk_pm2 => [:postsyncf, :l1clk]
  port :postsyncf_scanin => [:postsyncf, :scan_in]
  port :siclk => [:postsyncf, :siclk]
  port :soclk => [:postsyncf, :soclk]
  port [:postsyncf, :dout] => :postsync_e
  port [:postsyncf, :scan_out] => :postsyncf_scanout

  instance :divf, PkuSwlCtlMsffCtlMacroWidth1
  port :div_d => [:divf, :din]
  port :l1clk_pm2 => [:divf, :l1clk]
  port :divf_scanin => [:divf, :scan_in]
  port :siclk => [:divf, :siclk]
  port :soclk => [:divf, :soclk]
  port [:divf, :dout] => :div_e
  port [:divf, :scan_out] => :divf_scanout

  instance :dctif, PkuSwlCtlMsffCtlMacroWidth1
  port :dcti_d => [:dctif, :din]
  port :l1clk_pm2 => [:dctif, :l1clk]
  port :dctif_scanin => [:dctif, :scan_in]
  port :siclk => [:dctif, :siclk]
  port :soclk => [:dctif, :soclk]
  port [:dctif, :dout] => :dcti_e
  port [:dctif, :scan_out] => :dctif_scanout

  instance :specbref, PkuSwlCtlMsffCtlMacroWidth1
  port :specbr_d => [:specbref, :din]
  port :l1clk_pm2 => [:specbref, :l1clk]
  port :specbref_scanin => [:specbref, :scan_in]
  port :siclk => [:specbref, :siclk]
  port :soclk => [:specbref, :soclk]
  port [:specbref, :dout] => :specbr_e
  port [:specbref, :scan_out] => :specbref_scanout

  instance :specbrmf, PkuSwlCtlMsffCtlMacroWidth1
  port :specbr_e => [:specbrmf, :din]
  port :l1clk_pm2 => [:specbrmf, :l1clk]
  port :specbrmf_scanin => [:specbrmf, :scan_in]
  port :siclk => [:specbrmf, :siclk]
  port :soclk => [:specbrmf, :soclk]
  port [:specbrmf, :dout] => :specbr_m
  port [:specbrmf, :scan_out] => :specbrmf_scanout

  instance :annulf, PkuSwlCtlMsffCtlMacroWidth1
  port :annul_d => [:annulf, :din]
  port :l1clk_pm2 => [:annulf, :l1clk]
  port :annulf_scanin => [:annulf, :scan_in]
  port :siclk => [:annulf, :siclk]
  port :soclk => [:annulf, :soclk]
  port [:annulf, :dout] => :annul_e
  port [:annulf, :scan_out] => :annulf_scanout

  instance :callclassf, PkuSwlCtlMsffCtlMacroWidth2
  port :callclassf_din => [:callclassf, :din]
  port :l1clk_pm2 => [:callclassf, :l1clk]
  port :callclassf_scanin => [:callclassf, :scan_in]
  port :siclk => [:callclassf, :siclk]
  port :soclk => [:callclassf, :soclk]
  port [:callclassf, :dout] => :callclassf_dout
  port [:callclassf, :scan_out] => :callclassf_scanout

  instance :condbrf, PkuSwlCtlMsffCtlMacroWidth1
  port :condbr_d => [:condbrf, :din]
  port :l1clk_pm2 => [:condbrf, :l1clk]
  port :condbrf_scanin => [:condbrf, :scan_in]
  port :siclk => [:condbrf, :siclk]
  port :soclk => [:condbrf, :soclk]
  port [:condbrf, :dout] => :condbr_e
  port [:condbrf, :scan_out] => :condbrf_scanout

  instance :idestf, PkuSwlCtlMsffCtlMacroWidth4
  port :idestf_din => [:idestf, :din]
  port :l1clk_pm2 => [:idestf, :l1clk]
  port :idestf_scanin => [:idestf, :scan_in]
  port :siclk => [:idestf, :siclk]
  port :soclk => [:idestf, :soclk]
  port [:idestf, :dout] => :idestf_dout
  port [:idestf, :scan_out] => :idestf_scanout

  instance :fdestf, PkuSwlCtlMsffCtlMacroWidth4
  port :fdestf_din => [:fdestf, :din]
  port :l1clk_pm2 => [:fdestf, :l1clk]
  port :fdestf_scanin => [:fdestf, :scan_in]
  port :siclk => [:fdestf, :siclk]
  port :soclk => [:fdestf, :soclk]
  port [:fdestf, :dout] => :fdestf_dout
  port [:fdestf, :scan_out] => :fdestf_scanout

  instance :specfpf, PkuSwlCtlMsffCtlMacroWidth4
  port :specfpf_din => [:specfpf, :din]
  port :l1clk_pm2 => [:specfpf, :l1clk]
  port :specfpf_scanin => [:specfpf, :scan_in]
  port :siclk => [:specfpf, :siclk]
  port :soclk => [:specfpf, :soclk]
  port [:specfpf, :dout] => :specfpf_dout
  port [:specfpf, :scan_out] => :specfpf_scanout

  instance :fbkickf, PkuSwlCtlMsffCtlMacroWidth7
  port :fbkickf_din => [:fbkickf, :din]
  port :l1clk_pm2 => [:fbkickf, :l1clk]
  port :fbkickf_scanin => [:fbkickf, :scan_in]
  port :siclk => [:fbkickf, :siclk]
  port :soclk => [:fbkickf, :soclk]
  port [:fbkickf, :dout] => :fbkickf_dout
  port [:fbkickf, :scan_out] => :fbkickf_scanout

  instance :fguf, PkuSwlCtlMsffCtlMacroWidth4
  port :fguf_din => [:fguf, :din]
  port :l1clk_pm2 => [:fguf, :l1clk]
  port :fguf_scanin => [:fguf, :scan_in]
  port :siclk => [:fguf, :siclk]
  port :soclk => [:fguf, :soclk]
  port [:fguf, :dout] => :fguf_dout
  port [:fguf, :scan_out] => :fguf_scanout

  instance :bkickf, PkuSwlCtlMsffCtlMacroWidth4
  port :bkickf_din => [:bkickf, :din]
  port :l1clk_pm2 => [:bkickf, :l1clk]
  port :bkickf_scanin => [:bkickf, :scan_in]
  port :siclk => [:bkickf, :siclk]
  port :soclk => [:bkickf, :soclk]
  port [:bkickf, :dout] => :bkickf_dout
  port [:bkickf, :scan_out] => :bkickf_scanout

  instance :fpdest_doublef, PkuSwlCtlMsffCtlMacroWidth6
  port :fpdest_doublef_din => [:fpdest_doublef, :din]
  port :l1clk_pm2 => [:fpdest_doublef, :l1clk]
  port :fpdest_doublef_scanin => [:fpdest_doublef, :scan_in]
  port :siclk => [:fpdest_doublef, :siclk]
  port :soclk => [:fpdest_doublef, :soclk]
  port [:fpdest_doublef, :dout] => :fpdest_doublef_dout
  port [:fpdest_doublef, :scan_out] => :fpdest_doublef_scanout

  instance :fpdest_singlef, PkuSwlCtlMsffCtlMacroWidth6
  port :fpdest_singlef_din => [:fpdest_singlef, :din]
  port :l1clk_pm2 => [:fpdest_singlef, :l1clk]
  port :fpdest_singlef_scanin => [:fpdest_singlef, :scan_in]
  port :siclk => [:fpdest_singlef, :siclk]
  port :soclk => [:fpdest_singlef, :soclk]
  port [:fpdest_singlef, :dout] => :fpdest_singlef_dout
  port [:fpdest_singlef, :scan_out] => :fpdest_singlef_scanout

  instance :fccdestf, PkuSwlCtlMsffCtlMacroWidth3
  port :fccdestf_din => [:fccdestf, :din]
  port :l1clk_pm2 => [:fccdestf, :l1clk]
  port :fccdestf_scanin => [:fccdestf, :scan_in]
  port :siclk => [:fccdestf, :siclk]
  port :soclk => [:fccdestf, :soclk]
  port [:fccdestf, :dout] => :fccdestf_dout
  port [:fccdestf, :scan_out] => :fccdestf_scanout

  instance :lsuf, PkuSwlCtlMsffCtlMacroWidth6
  port :lsuf_din => [:lsuf, :din]
  port :l1clk_pm2 => [:lsuf, :l1clk]
  port :lsuf_scanin => [:lsuf, :scan_in]
  port :siclk => [:lsuf, :siclk]
  port :soclk => [:lsuf, :soclk]
  port [:lsuf, :dout] => :lsuf_dout
  port [:lsuf, :scan_out] => :lsuf_scanout

  instance :lsu_syncf, PkuSwlCtlMsffCtlMacroWidth1
  port :lsu_sync_in => [:lsu_syncf, :din]
  port :l1clk_pm2 => [:lsu_syncf, :l1clk]
  port :lsu_syncf_scanin => [:lsu_syncf, :scan_in]
  port :siclk => [:lsu_syncf, :siclk]
  port :soclk => [:lsu_syncf, :soclk]
  port [:lsu_syncf, :dout] => :lsu_sync_w
  port [:lsu_syncf, :scan_out] => :lsu_syncf_scanout

  instance :lsu_sync_rawf, PkuSwlCtlMsffCtlMacroWidth1
  port :lsu_sync_raw_in => [:lsu_sync_rawf, :din]
  port :l1clk_pm2 => [:lsu_sync_rawf, :l1clk]
  port :lsu_sync_rawf_scanin => [:lsu_sync_rawf, :scan_in]
  port :siclk => [:lsu_sync_rawf, :siclk]
  port :soclk => [:lsu_sync_rawf, :soclk]
  port [:lsu_sync_rawf, :dout] => :lsu_sync_raw_w
  port [:lsu_sync_rawf, :scan_out] => :lsu_sync_rawf_scanout

  instance :br_mispredict_mf, PkuSwlCtlMsffCtlMacroWidth1
  port :br_mispredict_m_in => [:br_mispredict_mf, :din]
  port :l1clk_pm2 => [:br_mispredict_mf, :l1clk]
  port :br_mispredict_mf_scanin => [:br_mispredict_mf, :scan_in]
  port :siclk => [:br_mispredict_mf, :siclk]
  port :soclk => [:br_mispredict_mf, :soclk]
  port [:br_mispredict_mf, :dout] => :br_mispredict_m
  port [:br_mispredict_mf, :scan_out] => :br_mispredict_mf_scanout

  instance :flush_mf, PkuSwlCtlMsffCtlMacroWidth1
  port :flush_m_in => [:flush_mf, :din]
  port :l1clk_pm2 => [:flush_mf, :l1clk]
  port :flush_mf_scanin => [:flush_mf, :scan_in]
  port :siclk => [:flush_mf, :siclk]
  port :soclk => [:flush_mf, :soclk]
  port [:flush_mf, :dout] => :pku_flush_m
  port [:flush_mf, :scan_out] => :flush_mf_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    illegal_p <= (((((~i[31]) & (~i[30])) & (~i[24])) & (~i[23])) & (~i[22]))
    _isrc_rs1_u_1 = (((((i[31] & (~i[21])) & i[20]) & (~i[19])) | (((i[31] & (~i[21])) & (~i[17])) & i[16])) | ((((i[31] & (~i[21])) & (~i[19])) & (~i[16])) & (~i[13])))
    _isrc_rs1_u_2 = (_isrc_rs1_u_1 | (((((((i[31] & (~i[22])) & (~i[20])) & (~i[19])) & (~i[13])) & (~i[12])) & (~i[6])) & (~i[5])))
    _isrc_rs1_u_3 = ((_isrc_rs1_u_2 | (((((i[31] & (~i[22])) & i[20]) & (~i[12])) & (~i[11])) & (~i[10]))) | ((((i[31] & (~i[28])) & (~i[22])) & (~i[19])) & i[13]))
    _isrc_rs1_u_4 = ((_isrc_rs1_u_3 | ((((i[31] & (~i[26])) & (~i[22])) & (~i[19])) & i[13])) | ((((~i[30]) & (~i[24])) & i[23]) & i[22]))
    _isrc_rs1_u_5 = ((_isrc_rs1_u_4 | (((i[31] & i[21]) & i[20]) & i[19])) | (((i[31] & i[22]) & (~i[20])) & i[19]))
    _isrc_rs1_u_6 = ((_isrc_rs1_u_5 | (((i[31] & i[23]) & (~i[21])) & i[20])) | ((((~i[30]) & i[23]) & i[22]) & (~i[20])))
    isrc_rs1_u <= ((((_isrc_rs1_u_6 | ((i[31] & (~i[23])) & (~i[22]))) | (i[31] & (~i[24]))) | (i[31] & i[30])) | (((i[31] & i[19]) & (~i[9])) & i[7]))
    _isrc_rs2_u_7 = (((((i[31] & i[30]) & i[24]) & i[22]) & (~i[19])) | ((((i[31] & (~i[22])) & (~i[21])) & (~i[19])) & (~i[13])))
    _isrc_rs2_u_8 = ((_isrc_rs2_u_7 | ((((i[31] & i[23]) & i[22]) & (~i[21])) & (~i[13]))) | ((((i[31] & i[23]) & i[22]) & (~i[20])) & (~i[13])))
    _isrc_rs2_u_9 = (_isrc_rs2_u_8 | ((((((i[31] & (~i[22])) & i[20]) & (~i[13])) & (~i[12])) & (~i[11])) & (~i[10])))
    _isrc_rs2_u_10 = (((_isrc_rs2_u_9 | (((i[31] & (~i[23])) & i[21]) & (~i[13]))) | ((i[31] & i[30]) & (~i[13]))) | ((i[31] & (~i[24])) & (~i[13])))
    isrc_rs2_u <= (_isrc_rs2_u_10 | (((i[31] & (~i[23])) & (~i[22])) & (~i[13])))
    _isrc_rd_u_11 = (((((i[31] & i[30]) & i[22]) & i[21]) & i[20]) | ((((i[31] & i[30]) & i[22]) & i[21]) & (~i[19])))
    isrc_rd_u <= (_isrc_rd_u_11 | ((((i[31] & i[30]) & (~i[24])) & (~i[22])) & i[21]))
    _idest_u_12 = (((((i[31] & (~i[30])) & (~i[23])) & i[20]) & (~i[19])) | ((((i[31] & (~i[30])) & (~i[23])) & (~i[19])) & (~i[17])))
    _idest_u_13 = ((_idest_u_12 | ((((i[31] & (~i[30])) & (~i[23])) & (~i[20])) & i[19])) | (((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & (~i[10])) & i[9]))
    _idest_u_14 = (_idest_u_13 | (((((((i[31] & (~i[30])) & (~i[22])) & i[21]) & i[20]) & (~i[12])) & (~i[11])) & (~i[9])))
    _idest_u_15 = ((_idest_u_14 | ((((i[31] & (~i[30])) & i[22]) & i[21]) & i[16])) | (((i[30] & i[24]) & i[22]) & (~i[19])))
    _idest_u_16 = ((_idest_u_15 | (((i[30] & (~i[24])) & i[22]) & i[19])) | ((((i[31] & (~i[30])) & (~i[23])) & (~i[19])) & (~i[16])))
    _idest_u_17 = ((_idest_u_16 | ((i[30] & (~i[24])) & (~i[21]))) | ((((i[24] & i[23]) & i[22]) & (~i[20])) & (~i[19])))
    _idest_u_18 = ((_idest_u_17 | ((((i[31] & (~i[30])) & i[22]) & i[21]) & i[19])) | (((~i[30]) & (~i[23])) & (~i[22])))
    idest_u <= ((_idest_u_18 | ((i[31] & (~i[30])) & (~i[24]))) | ((~i[31]) & i[30]))
    _fsrc_rs1_u_19 = ((((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[9]) & (~i[7])) & (~i[6])) | ((((((i[31] & (~i[30])) & (~i[13])) & (~i[12])) & i[9]) & (~i[8])) & i[5]))
    _fsrc_rs1_u_20 = ((_fsrc_rs1_u_19 | ((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[10]) & (~i[9])) & i[8])) | (((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & (~i[9])) & i[8]) & (~i[5])))
    _fsrc_rs1_u_21 = (_fsrc_rs1_u_20 | (((((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & i[11]) & i[10]) & i[7]) & (~i[6])))
    _fsrc_rs1_u_22 = ((_fsrc_rs1_u_21 | ((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & (~i[7])) & i[6])) | (((((((i[31] & (~i[30])) & i[20]) & (~i[19])) & (~i[13])) & (~i[11])) & i[10]) & (~i[5])))
    _fsrc_rs1_u_23 = (_fsrc_rs1_u_22 | (((((((i[31] & (~i[30])) & (~i[22])) & (~i[20])) & (~i[19])) & (~i[13])) & (~i[12])) & i[11]))
    fsrc_rs1_u <= (_fsrc_rs1_u_23 | ((((((i[31] & (~i[30])) & (~i[13])) & (~i[12])) & i[11]) & i[9]) & (~i[8])))
    _fsrc_rs2_u_24 = ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[8]) & (~i[6])) | (((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[8])) & i[6]))
    _fsrc_rs2_u_25 = ((_fsrc_rs2_u_24 | (((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[9]) & (~i[7]))) | (((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[9])) & i[7]))
    _fsrc_rs2_u_26 = ((_fsrc_rs2_u_25 | (((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[11]) & (~i[10]))) | (((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & (~i[11])) & i[10]))
    fsrc_rs2_u <= (_fsrc_rs2_u_26 | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])))
    fsrc_rd_u <= ((((((i[31] & i[30]) & i[24]) & (~i[22])) & i[21]) & (~i[19])) | (((((i[31] & i[30]) & i[24]) & i[21]) & i[20]) & i[19]))
    _fdest_u_27 = (((((i[31] & (~i[30])) & (~i[13])) & i[10]) & i[9]) | (((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])) & (~i[9])))
    _fdest_u_28 = ((_fdest_u_27 | (((((i[31] & (~i[30])) & (~i[22])) & (~i[19])) & (~i[13])) & i[11])) | ((((i[31] & i[30]) & i[24]) & (~i[21])) & i[20]))
    fdest_u <= (_fdest_u_28 | ((((i[31] & i[30]) & i[24]) & (~i[21])) & (~i[19])))
    _fgu_u_29 = (((((i[31] & (~i[30])) & (~i[13])) & i[12]) & i[5]) | ((((i[31] & (~i[30])) & (~i[13])) & i[9]) & i[8]))
    _fgu_u_30 = ((_fgu_u_29 | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & i[21]) & i[20]) & (~i[19]))) | ((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[11]))
    _fgu_u_31 = ((_fgu_u_30 | ((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[10])) | (((((i[31] & (~i[30])) & i[22]) & i[21]) & (~i[20])) & i[19]))
    _fgu_u_32 = ((_fgu_u_31 | (((((i[31] & (~i[30])) & i[24]) & i[23]) & i[21]) & (~i[20]))) | ((((i[31] & i[30]) & i[24]) & (~i[22])) & i[21]))
    _fgu_u_33 = ((_fgu_u_32 | ((((i[31] & (~i[30])) & (~i[24])) & i[22]) & i[19])) | ((((i[31] & (~i[30])) & (~i[24])) & i[22]) & i[20]))
    fgu_u <= (_fgu_u_33 | (((((i[31] & i[24]) & (~i[22])) & i[21]) & (~i[20])) & (~i[19])))
    _dcti_u_34 = ((((((i[24] & i[23]) & i[22]) & (~i[21])) & (~i[20])) | ((~i[31]) & i[23])) | ((~i[31]) & i[22]))
    dcti_u <= (_dcti_u_34 | ((~i[31]) & i[30]))
    specbr_u <= ((((~i[31]) & (~i[30])) & i[22]) | (((~i[31]) & (~i[30])) & i[23]))
    specld_u <= ((i[31] & i[30]) & (~i[21]))
    _specfp_u_35 = (((((i[31] & (~i[30])) & (~i[13])) & i[12]) & i[5]) | ((((i[31] & (~i[30])) & (~i[13])) & i[10]) & i[9]))
    specfp_u <= ((_specfp_u_35 | ((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[11])) | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])))
    _lsu_u_36 = (((((((i[31] & i[24]) & (~i[23])) & i[22]) & i[20]) & (~i[19])) & i[16]) | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[17])) & i[16]))
    _lsu_u_37 = ((_lsu_u_36 | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[20])) & i[19])) | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & (~i[19])) & (~i[16])))
    _lsu_u_38 = ((_lsu_u_37 | (((((i[31] & i[24]) & i[23]) & (~i[22])) & (~i[21])) & i[20])) | ((((((i[31] & (~i[28])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[19])))
    _lsu_u_39 = ((_lsu_u_38 | ((((i[31] & i[24]) & i[23]) & i[20]) & i[19])) | (((((i[31] & i[29]) & i[24]) & i[23]) & (~i[22])) & (~i[21])))
    _lsu_u_40 = ((_lsu_u_39 | (((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[1])) | (((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[5]))
    lsu_u <= ((_lsu_u_40 | (((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[6])) | (i[31] & i[30]))
    _postsync_u_41 = ((((((i[31] & i[24]) & i[22]) & (~i[21])) & (~i[20])) & i[6]) | (((((i[31] & i[24]) & i[22]) & (~i[21])) & (~i[20])) & i[5]))
    _postsync_u_42 = ((_postsync_u_41 | (((((i[31] & i[24]) & i[22]) & (~i[21])) & (~i[20])) & i[1])) | (((((i[31] & i[24]) & i[22]) & (~i[21])) & (~i[20])) & (~i[17])))
    _postsync_u_43 = ((_postsync_u_42 | (((((i[31] & i[24]) & i[22]) & (~i[21])) & (~i[20])) & (~i[15]))) | (((((((i[31] & i[24]) & i[20]) & (~i[19])) & (~i[13])) & (~i[11])) & i[10]) & (~i[9])))
    _postsync_u_44 = (_postsync_u_43 | ((((((i[31] & (~i[30])) & (~i[28])) & i[24]) & i[23]) & (~i[21])) & (~i[20])))
    _postsync_u_45 = ((_postsync_u_44 | (((i[24] & i[23]) & i[22]) & i[21])) | ((((((i[31] & (~i[30])) & (~i[26])) & i[24]) & i[23]) & (~i[21])) & (~i[20])))
    _postsync_u_46 = (_postsync_u_45 | (((((((i[31] & (~i[30])) & i[24]) & (~i[23])) & (~i[22])) & i[21]) & (~i[20])) & (~i[19])))
    _postsync_u_47 = ((_postsync_u_46 | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & i[20])) | (((((i[31] & i[24]) & (~i[23])) & i[22]) & i[20]) & (~i[19])))
    _postsync_u_48 = ((_postsync_u_47 | (((i[24] & i[23]) & i[22]) & (~i[20]))) | ((((i[31] & (~i[30])) & i[22]) & (~i[21])) & i[19]))
    _postsync_u_49 = ((_postsync_u_48 | (((i[30] & i[24]) & (~i[20])) & i[19])) | (((i[30] & i[22]) & i[21]) & i[19]))
    postsync_u <= ((_postsync_u_49 | (((((i[31] & (~i[30])) & (~i[24])) & i[22]) & (~i[21])) & i[20])) | ((~i[31]) & i[30]))
    _div_u_50 = (((((((i[31] & (~i[30])) & (~i[20])) & (~i[19])) & (~i[13])) & (~i[11])) & i[10]) | (((((i[31] & (~i[30])) & (~i[20])) & (~i[13])) & i[8]) & i[7]))
    div_u <= ((_div_u_50 | ((((((i[31] & (~i[30])) & (~i[23])) & i[22]) & i[21]) & (~i[20])) & i[19])) | (((((i[31] & (~i[30])) & (~i[24])) & i[22]) & i[21]) & i[20]))
    pdist_u <= (((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[9]) & i[8]) & i[7]) & (~i[5]))
    _condbr_u_51 = ((((((~i[31]) & (~i[30])) & i[27]) & i[22]) | ((((~i[31]) & (~i[30])) & i[25]) & i[22])) | ((((~i[31]) & (~i[30])) & i[26]) & i[22]))
    _condbr_u_52 = ((_condbr_u_51 | ((((~i[31]) & (~i[30])) & i[27]) & i[23])) | ((((~i[31]) & (~i[30])) & i[25]) & i[23]))
    condbr_u <= (_condbr_u_52 | ((((~i[31]) & (~i[30])) & i[26]) & i[23]))
    callclass_u <= (((((i[24] & i[23]) & i[22]) & (~i[21])) & (~i[20])) | ((~i[31]) & i[30]))
    _fccsrc_u_53 = (((((((((~i[30]) & i[24]) & i[23]) & (~i[22])) & i[21]) & i[19]) & (~i[13])) & (~i[9])) & (~i[7]))
    _fccsrc_u_54 = (_fccsrc_u_53 | ((((((((~i[30]) & i[24]) & (~i[23])) & i[22]) & i[21]) & (~i[20])) & (~i[19])) & (~i[18])))
    fccsrc_u <= ((_fccsrc_u_54 | ((((~i[31]) & (~i[30])) & i[24]) & i[23])) | ((((~i[31]) & (~i[30])) & i[24]) & i[22]))
    fsrsync_u <= ((((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[9]) & i[8]) & i[7]) & (~i[5])) | (((((i[31] & i[30]) & i[24]) & (~i[22])) & (~i[20])) & i[19]))
    twocycle_u <= (((((i[31] & i[30]) & i[24]) & i[22]) & (~i[19])) | ((((((i[31] & i[30]) & (~i[24])) & (~i[22])) & i[21]) & i[20]) & i[19]))
    _bkick_u_55 = (((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[20]) & i[19]) | (((((i[31] & i[24]) & i[23]) & (~i[21])) & (~i[20])) & i[19]))
    bkick_u <= (_bkick_u_55 | (((((i[31] & i[30]) & i[24]) & (~i[22])) & (~i[20])) & i[19]))
    _fbkick_u_56 = ((((((((i[31] & (~i[30])) & i[20]) & (~i[19])) & (~i[13])) & (~i[11])) & i[10]) & (~i[9])) | ((((((i[31] & i[24]) & (~i[23])) & i[22]) & i[21]) & i[20]) & (~i[19])))
    _fbkick_u_57 = (_fbkick_u_56 | (((((((i[31] & (~i[30])) & i[24]) & (~i[23])) & (~i[22])) & i[21]) & (~i[20])) & (~i[19])))
    _fbkick_u_58 = ((_fbkick_u_57 | ((((((~i[30]) & i[24]) & i[23]) & i[22]) & i[21]) & (~i[20]))) | (((((i[31] & (~i[30])) & (~i[24])) & i[22]) & (~i[21])) & i[19]))
    fbkick_u <= (_fbkick_u_58 | (((((i[31] & (~i[30])) & (~i[24])) & i[22]) & (~i[21])) & i[20]))
    fccdest_u <= ((((i[31] & (~i[30])) & i[19]) & (~i[13])) & i[9])
    _fpdest_single_u_59 = ((((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & i[12]) & i[7]) | ((((((i[31] & (~i[30])) & (~i[13])) & i[9]) & i[8]) & i[6]) & i[5]))
    _fpdest_single_u_60 = ((_fpdest_single_u_59 | ((((((i[31] & (~i[30])) & (~i[13])) & i[9]) & i[8]) & i[7]) & i[5])) | ((((((i[31] & (~i[30])) & (~i[20])) & (~i[13])) & (~i[11])) & i[10]) & i[5]))
    _fpdest_single_u_61 = (_fpdest_single_u_60 | (((((((i[31] & (~i[30])) & (~i[22])) & (~i[19])) & (~i[13])) & i[12]) & i[11]) & (~i[8])))
    _fpdest_single_u_62 = (_fpdest_single_u_61 | ((((((i[31] & (~i[30])) & (~i[19])) & (~i[13])) & i[11]) & (~i[8])) & i[5]))
    _fpdest_single_u_63 = (_fpdest_single_u_62 | (((((((i[31] & i[24]) & i[23]) & (~i[22])) & (~i[20])) & i[19]) & (~i[9])) & i[5]))
    _fpdest_single_u_64 = (_fpdest_single_u_63 | (((((((i[31] & (~i[30])) & (~i[20])) & (~i[19])) & (~i[13])) & (~i[12])) & (~i[10])) & i[5]))
    fpdest_single_u <= ((_fpdest_single_u_64 | ((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & i[10]) & i[5])) | ((((i[31] & i[30]) & i[24]) & (~i[22])) & (~i[19])))
    _fpdest_double_u_65 = ((((((((i[31] & (~i[30])) & (~i[22])) & (~i[20])) & (~i[19])) & (~i[13])) & i[12]) & (~i[9])) & (~i[7]))
    _fpdest_double_u_66 = ((_fpdest_double_u_65 | ((((i[31] & (~i[30])) & i[19]) & (~i[13])) & i[9])) | ((((((i[31] & (~i[30])) & (~i[20])) & (~i[19])) & (~i[13])) & i[11]) & i[10]))
    _fpdest_double_u_67 = ((_fpdest_double_u_66 | (((((i[31] & i[24]) & (~i[22])) & i[19]) & (~i[13])) & i[6])) | (((((i[31] & (~i[30])) & (~i[13])) & i[10]) & i[9]) & (~i[5])))
    _fpdest_double_u_68 = (_fpdest_double_u_67 | (((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[9]) & (~i[7])) & (~i[6])))
    _fpdest_double_u_69 = (_fpdest_double_u_68 | ((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & (~i[10])) & i[8]))
    _fpdest_double_u_70 = (_fpdest_double_u_69 | ((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[9]) & (~i[8])))
    _fpdest_double_u_71 = ((((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])) & (~i[11])) & i[6])
    fpdest_double_u <= (((_fpdest_double_u_70 | _fpdest_double_u_71) | ((((i[31] & i[30]) & i[24]) & i[20]) & i[19])) | ((((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & (~i[12])) & i[11]) & (~i[5])))
    _fpsrc_single_u_72 = (((((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & i[12]) & i[11]) & (~i[6])) | (((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[9]) & (~i[6])) & (~i[5])))
    _fpsrc_single_u_73 = (_fpsrc_single_u_72 | (((((((i[31] & (~i[30])) & (~i[13])) & i[10]) & i[8]) & (~i[7])) & (~i[6])) & i[5]))
    _fpsrc_single_u_74 = ((_fpsrc_single_u_73 | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[8])) & i[6]) & i[5])) | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[7])) & i[6]) & i[5]))
    _fpsrc_single_u_75 = (_fpsrc_single_u_74 | (((((((i[31] & (~i[30])) & (~i[13])) & i[10]) & (~i[8])) & i[7]) & (~i[6])) & i[5]))
    _fpsrc_single_u_76 = ((_fpsrc_single_u_75 | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[7]) & (~i[6])) & i[5])) | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[9])) & i[8]) & i[5]))
    _fpsrc_single_u_77 = (_fpsrc_single_u_76 | ((((((i[31] & (~i[30])) & (~i[13])) & i[9]) & (~i[8])) & (~i[7])) & i[5]))
    fpsrc_single_u <= ((_fpsrc_single_u_77 | ((((((i[31] & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])) & i[5])) | ((((i[31] & i[30]) & i[24]) & (~i[22])) & (~i[19])))
    _fpsrc_double_u_78 = ((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[8]) & i[7]) | ((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[8]) & i[6]))
    _fpsrc_double_u_79 = (_fpsrc_double_u_78 | ((((((i[31] & (~i[30])) & (~i[13])) & i[10]) & (~i[9])) & i[8]) & (~i[5])))
    _fpsrc_double_u_80 = ((((((((i[31] & (~i[30])) & (~i[22])) & (~i[13])) & (~i[11])) & i[10]) & (~i[8])) & (~i[7])) & (~i[6]))
    _fpsrc_double_u_81 = ((_fpsrc_double_u_79 | _fpsrc_double_u_80) | ((((((i[31] & (~i[30])) & (~i[13])) & i[10]) & i[7]) & (~i[6])) & (~i[5])))
    _fpsrc_double_u_82 = (_fpsrc_double_u_81 | (((((((i[31] & (~i[30])) & i[20]) & (~i[13])) & i[11]) & i[8]) & (~i[6])) & (~i[5])))
    _fpsrc_double_u_83 = ((_fpsrc_double_u_82 | ((((((i[31] & (~i[30])) & (~i[13])) & (~i[11])) & i[10]) & i[7]) & i[6])) | ((((((i[31] & (~i[30])) & (~i[13])) & i[10]) & (~i[7])) & i[6]) & (~i[5])))
    _fpsrc_double_u_84 = (_fpsrc_double_u_83 | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & i[9]) & (~i[8])) & (~i[5])))
    _fpsrc_double_u_85 = (_fpsrc_double_u_84 | ((((((i[31] & (~i[30])) & (~i[13])) & i[11]) & (~i[9])) & i[6]) & (~i[5])))
    _fpsrc_double_u_86 = ((((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & i[21]) & (~i[20])) & (~i[11])) & (~i[5]))
    fpsrc_double_u <= ((_fpsrc_double_u_85 | _fpsrc_double_u_86) | ((((i[31] & i[30]) & i[24]) & i[20]) & i[19]))
    _store_u_87 = ((((((((i[31] & (~i[30])) & (~i[26])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[19])) | (((i[31] & i[30]) & i[21]) & (~i[19])))
    _store_u_88 = (_store_u_87 | (((((((i[31] & (~i[30])) & (~i[28])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & (~i[19])))
    _store_u_89 = ((_store_u_88 | ((((((i[31] & (~i[30])) & i[24]) & i[23]) & (~i[22])) & (~i[21])) & i[20])) | (((i[31] & i[30]) & (~i[22])) & i[21]))
    store_u <= (_store_u_89 | (((i[31] & i[30]) & (~i[24])) & i[21]))
    _windowsync_u_90 = (((((((i[31] & i[24]) & (~i[23])) & i[22]) & (~i[21])) & i[20]) & i[19]) | ((((((~i[30]) & i[24]) & i[23]) & i[22]) & i[21]) & (~i[20])))
    windowsync_u <= (_windowsync_u_90 | ((((((~i[30]) & i[24]) & i[23]) & i[22]) & (~i[20])) & i[19]))
    pku_isrc_rs1_p <= (isrc_rs1_u & (~illegal_p))
    pku_isrc_rs2_p <= (isrc_rs2_u & (~illegal_p))
    pku_isrc_rd_p <= (isrc_rd_u & (~illegal_p))
    pku_idest_p <= (idest_u & (~illegal_p))
    fsrc_rs1_p <= (fsrc_rs1_u & (~illegal_p))
    fsrc_rs2_p <= (fsrc_rs2_u & (~illegal_p))
    pku_fsrc_rd_p <= (fsrc_rd_u & (~illegal_p))
    pku_fdest_p <= (fdest_u & (~illegal_p))
    pku_fgu_p <= (fgu_u & (~illegal_p))
    dcti_p <= (dcti_u & (~illegal_p))
    specbr_p <= (specbr_u & (~illegal_p))
    specld_p <= (specld_u & (~illegal_p))
    specfp_p <= (specfp_u & (~illegal_p))
    pku_lsu_p <= (lsu_u & (~illegal_p))
    postsync_p <= ((postsync_u & (~do_mode_f)) & (~illegal_p))
    div_p <= (div_u & (~illegal_p))
    pku_pdist_p <= (pdist_u & (~illegal_p))
    condbr_p <= (condbr_u & (~illegal_p))
    callclass_p <= (callclass_u & (~illegal_p))
    fccsrc_p <= (fccsrc_u & (~illegal_p))
    fsrsync_p <= (fsrsync_u & (~illegal_p))
    pku_twocycle_p <= (twocycle_u & (~illegal_p))
    bkick_p <= (bkick_u & (~illegal_p))
    fbkick_p <= (fbkick_u & (~illegal_p))
    fccdest_p <= (fccdest_u & (~illegal_p))
    fpdest_single_p <= ((fpdest_single_u & (~fsrc_rd_u)) & (~illegal_p))
    fpdest_double_p <= ((fpdest_double_u & (~fsrc_rd_u)) & (~illegal_p))
    fpsrc_single_p <= (fpsrc_single_u & (~illegal_p))
    fpsrc_double_p <= (fpsrc_double_u & (~illegal_p))
    store_p <= (store_u & (~illegal_p))
    windowsync_p <= (windowsync_u & (~illegal_p))
    i <= ifu_buf0_inst
    rs1 <= i[18..14]
    rs2 <= i[4..0]
    rd <= i[29..25]
    annul <= i[29]
    vld_p <= (ifu_buf0_valid_p & (~pku_flush_buffer0))
    vld_1 <= (ifu_upper_buffer_valid_p & (~pku_flush_upper_buffer))
    _valid_91 = ((((((((ifu_buf0_valid_p | vld_d) | vld_e) | vld_m) | vld_b) | vld_w) | vld_f4) | vld_f5) | vld_fb)
    valid <= ((_valid_91 | swl_divide_wait) | lsu_sync_wait)
    pku_quiesce <= (~valid)
    _pick_clken_92 = (((((ifu_buf0_valid_p & (swl_ready_p | swl_spec_ready_p)) | vldraw_d) | vldraw_e) | vldraw_m) | vld_d)
    _pick_clken_93 = ((((((((_pick_clken_92 | vld_e) | vld_m) | vld_b) | vld_w) | vld_f4) | vld_f5) | vld_fb) | ext_flush)
    pick_clken <= ((_pick_clken_93 & thread_active) | (~lsu_pku_pmen))
    active_clken <= (thread_active | (~lsu_pku_pmen))
    lsu_ext_flush_in <= (tlu_flush_ifu | lsu_sync)
    divide_wait_outstanding <= reduce_or(swl_divide_wait_all)
    _fpdouble_wait_94 = ((((fpsrc_double_p & vld_d) & fpdest_single_d) | ((fpsrc_double_p & vld_e) & fpdest_single_e)) | ((fpsrc_double_p & vld_m) & fpdest_single_m))
    _fpdouble_wait_95 = ((_fpdouble_wait_94 | (((fpsrc_double_p & vld_b) & (~lsu_b)) & fpdest_single_b)) | (((fpsrc_double_p & vld_w) & (~lsu_w)) & fpdest_single_w))
    fpdouble_wait <= (_fpdouble_wait_95 | (((fpsrc_double_p & vld_f4) & (~lsu_f4)) & fpdest_single_f4))
    fpdouble_cancel <= ((fpdouble_wait | (((fpsrc_double_p & vld_b) & lsu_b) & fpdest_single_b)) | (((fpsrc_double_p & vld_f5) & (~lsu_f5)) & fpdest_single_f5))
    _fpsingle_wait_96 = ((((fpsrc_single_p & vld_d) & fpdest_double_d) | ((fpsrc_single_p & vld_e) & fpdest_double_e)) | ((fpsrc_single_p & vld_m) & fpdest_double_m))
    _fpsingle_wait_97 = ((_fpsingle_wait_96 | (((fpsrc_single_p & vld_b) & (~lsu_b)) & fpdest_double_b)) | (((fpsrc_single_p & vld_w) & (~lsu_w)) & fpdest_double_w))
    fpsingle_wait <= (_fpsingle_wait_97 | (((fpsrc_single_p & vld_f4) & (~lsu_f4)) & fpdest_double_f4))
    fpsingle_cancel <= ((fpsingle_wait | (((fpsrc_single_p & vld_b) & lsu_b) & fpdest_double_b)) | (((fpsrc_single_p & vld_f5) & (~lsu_f5)) & fpdest_double_f5))
    fccdep_wait <= ((((fccsrc_p & vld_d) & fccdest_d) | ((fccsrc_p & vld_e) & fccdest_e)) | ((fccsrc_p & vld_m) & fccdest_m))
    fccdep_cancel <= (fccdep_wait | ((fccsrc_p & vld_b) & fccdest_b))
    _fsrsync_wait_98 = ((((fsrsync_p & vld_d) & fgu_d) | ((fsrsync_p & vld_e) & fgu_e)) | ((fsrsync_p & vld_m) & fgu_m))
    fsrsync_wait <= (((_fsrsync_wait_98 | ((fsrsync_p & vld_b) & fgu_b)) | ((fsrsync_p & vld_w) & fgu_w)) | (fsrsync_p & vld_f4))
    fsrsync_cancel <= (fsrsync_wait | (fsrsync_p & vld_f5))
    check_rs1_d <= (((idest_d & specld_d) & pku_isrc_rs1_p) | (fdest_d & fsrc_rs1_p))
    check_rs2_d <= (((idest_d & specld_d) & pku_isrc_rs2_p) | (fdest_d & fsrc_rs2_p))
    check_rd_d <= ((((idest_d & specld_d) & pku_isrc_rd_p) | (fdest_d & pku_fsrc_rd_p)) | (((fdest_d & fgu_d) & pku_fdest_p) & pku_lsu_p))
    check_rs1_e <= (((idest_e & specld_e) & pku_isrc_rs1_p) | ((fdest_e & fgu_e) & fsrc_rs1_p))
    check_rs2_e <= (((idest_e & specld_e) & pku_isrc_rs2_p) | ((fdest_e & fgu_e) & fsrc_rs2_p))
    check_rd_e <= ((((idest_e & specld_e) & pku_isrc_rd_p) | ((fdest_e & fgu_e) & pku_fsrc_rd_p)) | (((fdest_e & fgu_e) & pku_fdest_p) & pku_lsu_p))
    check_rs1_m <= ((fdest_m & fgu_m) & fsrc_rs1_p)
    check_rs2_m <= ((fdest_m & fgu_m) & fsrc_rs2_p)
    check_rd_m <= (((fdest_m & fgu_m) & pku_fsrc_rd_p) | (((fdest_m & fgu_m) & pku_fdest_p) & pku_lsu_p))
    check_rs1_b <= ((fdest_b & fgu_b) & fsrc_rs1_p)
    check_rs2_b <= ((fdest_b & fgu_b) & fsrc_rs2_p)
    check_rd_b <= ((fdest_b & fgu_b) & pku_fsrc_rd_p)
    check_rs1_w <= ((fdest_w & fgu_w) & fsrc_rs1_p)
    check_rs2_w <= ((fdest_w & fgu_w) & fsrc_rs2_p)
    check_rd_w <= ((fdest_w & fgu_w) & pku_fsrc_rd_p)
    cmp_rs1_rd_d <= (rs1 == rd_d)
    cmp_rs2_rd_d <= (rs2 == rd_d)
    cmp_rd_rd_d <= (rd == rd_d)
    cmp_rs1_rd_e <= (rs1 == rd_e)
    cmp_rs2_rd_e <= (rs2 == rd_e)
    cmp_rd_rd_e <= (rd == rd_e)
    cmp_rs1_rd_m <= (rs1 == rd_m)
    cmp_rs2_rd_m <= (rs2 == rd_m)
    cmp_rd_rd_m <= (rd == rd_m)
    cmp_rs1_rd_b <= (rs1 == rd_b)
    cmp_rs2_rd_b <= (rs2 == rd_b)
    cmp_rd_rd_b <= (rd == rd_b)
    cmp_rs1_rd_w <= (rs1 == rd_w)
    cmp_rs2_rd_w <= (rs2 == rd_w)
    cmp_rd_rd_w <= (rd == rd_w)
    _dependent_cancel_99 = ((((cmp_rs1_rd_d & vld_d) & check_rs1_d) | ((cmp_rs2_rd_d & vld_d) & check_rs2_d)) | ((cmp_rd_rd_d & vld_d) & check_rd_d))
    _dependent_cancel_100 = ((_dependent_cancel_99 | ((cmp_rs1_rd_e & vld_e) & check_rs1_e)) | ((cmp_rs2_rd_e & vld_e) & check_rs2_e))
    _dependent_cancel_101 = ((_dependent_cancel_100 | ((cmp_rd_rd_e & vld_e) & check_rd_e)) | ((cmp_rs1_rd_m & vld_m) & check_rs1_m))
    _dependent_cancel_102 = ((_dependent_cancel_101 | ((cmp_rs2_rd_m & vld_m) & check_rs2_m)) | ((cmp_rd_rd_m & vld_m) & check_rd_m))
    _dependent_cancel_103 = ((_dependent_cancel_102 | ((cmp_rs1_rd_b & vld_b) & check_rs1_b)) | ((cmp_rs2_rd_b & vld_b) & check_rs2_b))
    _dependent_cancel_104 = ((_dependent_cancel_103 | ((cmp_rd_rd_b & vld_b) & check_rd_b)) | ((cmp_rs1_rd_w & vld_w) & check_rs1_w))
    dependent_cancel <= ((_dependent_cancel_104 | ((cmp_rs2_rd_w & vld_w) & check_rs2_w)) | ((cmp_rd_rd_w & vld_w) & check_rd_w))
    wait_rs1_d <= (((idest_d & specld_d) & pku_isrc_rs1_p) | ((fdest_d & fgu_d) & fsrc_rs1_p))
    wait_rs2_d <= (((idest_d & specld_d) & pku_isrc_rs2_p) | ((fdest_d & fgu_d) & fsrc_rs2_p))
    wait_rd_d <= ((((idest_d & specld_d) & pku_isrc_rd_p) | ((fdest_d & fgu_d) & pku_fsrc_rd_p)) | (((fdest_d & fgu_d) & pku_fdest_p) & pku_lsu_p))
    wait_rs1_e <= ((fdest_e & fgu_e) & fsrc_rs1_p)
    wait_rs2_e <= ((fdest_e & fgu_e) & fsrc_rs2_p)
    wait_rd_e <= (((fdest_e & fgu_e) & pku_fsrc_rd_p) | (((fdest_e & fgu_e) & pku_fdest_p) & pku_lsu_p))
    wait_rd_m <= ((fdest_m & fgu_m) & pku_fsrc_rd_p)
    wait_rd_b <= ((fdest_b & fgu_b) & pku_fsrc_rd_p)
    _dependent_wait_105 = ((((cmp_rs1_rd_d & vld_d) & wait_rs1_d) | ((cmp_rs2_rd_d & vld_d) & wait_rs2_d)) | ((cmp_rd_rd_d & vld_d) & wait_rd_d))
    _dependent_wait_106 = ((_dependent_wait_105 | ((cmp_rs1_rd_e & vld_e) & wait_rs1_e)) | ((cmp_rs2_rd_e & vld_e) & wait_rs2_e))
    _dependent_wait_107 = ((_dependent_wait_106 | ((cmp_rd_rd_e & vld_e) & wait_rd_e)) | ((cmp_rs1_rd_m & vld_m) & check_rs1_m))
    _dependent_wait_108 = ((_dependent_wait_107 | ((cmp_rs2_rd_m & vld_m) & check_rs2_m)) | ((cmp_rd_rd_m & vld_m) & wait_rd_m))
    _dependent_wait_109 = ((_dependent_wait_108 | ((cmp_rs1_rd_b & vld_b) & check_rs1_b)) | ((cmp_rs2_rd_b & vld_b) & check_rs2_b))
    dependent_wait <= (_dependent_wait_109 | ((cmp_rd_rd_b & vld_b) & wait_rd_b))
    full_scnt <= ((~block_store_stall[0]) & block_store_stall[1])
    _swl_cancel_pick_p_110 = (((lsu_sync_raw_w | ((dcti_p & (~vld_1)) & (~retry_state))) | ((dcti_p & vld_d) & dcti_d)) | (((dcti_p & (~vld_d)) & vld_e) & dcti_e))
    _swl_cancel_pick_p_111 = ((_swl_cancel_pick_p_110 | (((pku_twocycle_p & vld_d) & specld_d) & idest_d)) | dependent_cancel)
    _swl_cancel_pick_p_112 = (windowsync_p & ((((vld_d | vld_e) | (vld_m & any_twocycle_m)) | divide_wait1) | block_store_stall[0]))
    _swl_cancel_pick_p_113 = ((((_swl_cancel_pick_p_111 | _swl_cancel_pick_p_112) | fpsingle_cancel) | fpdouble_cancel) | fccdep_cancel)
    _swl_cancel_pick_p_114 = ((((_swl_cancel_pick_p_113 | fsrsync_cancel) | stb_cancel) | (div_p & divide_wait_outstanding)) | (ldst_sync_single & fpsrc_double_p))
    swl_cancel_pick_p <= ((_swl_cancel_pick_p_114 | ldst_sync_ldfsr) | (restore_scnt & store_p))
    pick_raw_p <= ((pku_raw_pick_p & (~swl_cancel_pick_p)) & (~((~dec_decode_d) & dec_valid_d)))
    pick_p <= (pick_raw_p & (~pku_flush_buffer0))
    actual_pick_p <= (pick_p & (~flush_p))
    actual_raw_pick_p <= ((vld_p & pick_raw_p) & (~rawflush_p))
    set_postsync <= (actual_pick_p & postsync_p)
    _clear_postsync_115 = ((((postsync_d & flush_d) | (postsync_e & flush_e)) | (vld_w & bkick_w)) | (vld_fb & fbkick_fb))
    clear_postsync <= (((_clear_postsync_115 | ((br_mispredict_m & callclass_m) & (~bkick_m))) | lsu_sync_raw_w) | ext_flush)
    postsync_in <= ((post_sync & (~clear_postsync)) | set_postsync)
    set_postsync_ns <= (actual_pick_p & (((specbr_p | specld_p) | specfp_p) & (~spec_en)))
    clear_postsync_ns <= ((((((vld_m & specbr_m) | (vld_b & specld_b)) | fpvld_w2) | ext_flush) | br_mispredict_m) | lsu_sync_w)
    postsync_ns_in <= ((postsync_ns | set_postsync_ns) & (~clear_postsync_ns))
    set_dep_wait <= (vld_p & ((((dependent_wait | fccdep_wait) | fsrsync_wait) | fpdouble_wait) | fpsingle_wait))
    clear_dep_wait <= flush_p
    dep_wait_in <= (set_dep_wait & (~clear_dep_wait))
    set_dcti_wait <= (((dcti_p & vld_p) & (~vld_1)) & (~retry_state))
    clear_dcti_wait <= (ifu_ibuffer_write_c | flush_p)
    dcti_wait_in <= (set_dcti_wait & (~clear_dcti_wait))
    set_dcti_couple_wait <= (((dcti_d & vld_d) & dcti_p) & vld_p)
    clear_dcti_couple_wait <= flush_p
    dcti_couple_wait_in <= (set_dcti_couple_wait & (~clear_dcti_couple_wait))
    flush_div <= (((((flush_d & div_d) | (flush_e & div_e)) & swl_divide_wait) | lsu_sync_w) | ext_flush)
    set_divide_wait_in <= (actual_pick_p & div_p)
    clear_divide_wait_in <= (fgu_divide_completion | flush_div)
    divide_wait_in <= ((set_divide_wait_in | swl_divide_wait) & (~clear_divide_wait_in))
    otherdivide_wait_in <= (((div_p & vld_p) & divide_wait_outstanding) & (~flush_p))
    set_lsu_sync_wait <= lsu_sync_raw_w
    clear_lsu_sync_wait <= (ext_flush | lsu_complete)
    lsu_sync_wait_in <= ((set_lsu_sync_wait | lsu_sync_wait) & (~clear_lsu_sync_wait))
    clear_lsu_sync_single <= (ext_flush | lsu_complete_d2)
    ldst_sync_single_in <= (((lsu_sync_raw_w & (~clear_lsu_sync_single)) & fpdest_single_w) | (((~lsu_sync_raw_w) & (~clear_lsu_sync_single)) & ldst_sync_single))
    clear_lsu_sync_ldfsr <= (ext_flush | lsu_complete_d2)
    fsrsync_w <= ((specld_w & (~fdest_w)) & (~idest_w))
    ldst_sync_ldfsr_in <= (((lsu_sync_raw_w & (~clear_lsu_sync_ldfsr)) & fsrsync_w) | (((~lsu_sync_raw_w) & (~clear_lsu_sync_ldfsr)) & ldst_sync_ldfsr))
    br_flush1_in <= (br_mispredict_e & (~(lsu_sync_w | ext_flush)))
    br_flush2_in <= (br_flush1 & (~(lsu_sync_w | ext_flush)))
    not_annul_ds1_in <= (~annul_ds_dcti_e)
    not_annul_ds2_in <= not_annul_ds1
    store_ds1_in <= ((((~annul_ds_dcti_e) & vld_d) & pick_store_d) & (~(lsu_sync_w | ext_flush)))
    store_ds2_in <= ((store_ds1 | ((not_annul_ds1 & vld_d) & pick_store_d)) & (~(lsu_sync_w | ext_flush)))
    store_ds <= ((store_ds2 | ((not_annul_ds2 & vld_d) & pick_store_d)) & (~(lsu_sync_w | ext_flush)))
    restore_scnt <= ((brflush2 | lsu_sync_w) | ext_flush)
    pick_store_p <= ((pick_p & (~late_flush_p)) & store_p)
    alloc_scnt <= pick_store_d
    dealloc_scnt <= lsu_stb_dealloc
    inc_scnt_raw <= (alloc_scnt & (~dealloc_scnt))
    dec_scnt_raw <= ((~alloc_scnt) & dealloc_scnt)
    hold_scnt_raw <= ((~inc_scnt_raw) & (~dec_scnt_raw))
    annul_store_in <= ((((annul_ds_dcti_e & vld_d) & pick_store_d) & (~restore_scnt)) & (~full_scnt))
    inc_scnt <= (inc_scnt_raw & (~annul_store_d))
    dec1_scnt <= ((dec_scnt_raw & (~annul_store_d)) | (hold_scnt_raw & annul_store_d))
    hold_scnt <= ((hold_scnt_raw & (~annul_store_d)) | (inc_scnt_raw & annul_store_d))
    dec2_scnt <= (dec_scnt_raw & annul_store_d)
    inc2_ccnt <= (inc_ccnt_raw & store_ds)
    inc1_ccnt <= ((inc_ccnt_raw & (~store_ds)) | (hold_ccnt_raw & store_ds))
    hold_ccnt <= ((hold_ccnt_raw & (~store_ds)) | (dec_ccnt_raw & store_ds))
    dec1_ccnt <= (dec_ccnt_raw & (~store_ds))
    _ccnt_in_116 = ((hold_ccnt.replicate(4) & ccnt) | (inc2_ccnt.replicate(4) & (ccnt + lit(2, width: 4)).resize(4)))
    ccnt_in <= ((_ccnt_in_116 | (inc1_ccnt.replicate(4) & (ccnt + lit(1, width: 4)).resize(4))) | (dec1_ccnt.replicate(4) & (ccnt - lit(1, width: 4))))
    _scnt_in_117 = ((((~restore_scnt) & inc_scnt) & (~full_scnt)).replicate(4) & (scnt + lit(1, width: 4)).resize(4))
    _scnt_in_118 = ((((((~restore_scnt) & hold_scnt) & (~full_scnt)).replicate(4) & scnt) | _scnt_in_117) | ((((~restore_scnt) & dec1_scnt) & (~full_scnt)).replicate(4) & (scnt - lit(1, width: 4))))
    _scnt_in_119 = (_scnt_in_118 | ((((~restore_scnt) & dec2_scnt) & (~full_scnt)).replicate(4) & (scnt - lit(2, width: 4))))
    _scnt_in_120 = ((_scnt_in_119 | ((restore_scnt & (~full_scnt)).replicate(4) & ccnt_in)) | (full_scnt.replicate(4) & lit(8, width: 4)))
    scnt_in <= (_scnt_in_120 & (~lsu_block_store_kill).replicate(4))
    alloc_ccnt <= lsu_stb_alloc
    dealloc_ccnt <= lsu_stb_dealloc
    inc_ccnt_raw <= (alloc_ccnt & (~dealloc_ccnt))
    dec_ccnt_raw <= ((~alloc_ccnt) & dealloc_ccnt)
    hold_ccnt_raw <= ((~inc_ccnt_raw) & (~dec_ccnt_raw))
    _ccnt_raw_in_121 = ((hold_ccnt_raw.replicate(4) & ccnt) | (inc_ccnt_raw.replicate(4) & (ccnt + lit(1, width: 4)).resize(4)))
    ccnt_raw_in <= ((_ccnt_raw_in_121 | (dec_ccnt_raw.replicate(4) & (ccnt - lit(1, width: 4)))) & (~lsu_block_store_kill).replicate(4))
    stb_cancel <= ((scnt[3] | (((scnt[2] & scnt[1]) & scnt[0]) & pick_store_d)) & store_p)
    stb_wait_in <= stb_cancel
    _rdy_in_122 = (((((lsu_sync_wait_in | otherdivide_wait_in) | divide_wait_in) | postsync_in) | postsync_ns_in) | dep_wait_in)
    rdy_in <= (~(((_rdy_in_122 | stb_wait_in) | dcti_wait_in) | dcti_couple_wait_in))
    _spec_in_123 = (((spec_en & vld_d_in) & (specbr_d_in | specld_d_in)) | ((spec_en & vld_e_in) & (specbr_e_in | specld_e_in)))
    spec_in <= (((_spec_in_123 | ((spec_en & vld_m_in) & specld_m_in)) | ((spec_en & vld_b_in) & specld_b_in)) | ((spec_en & vld_w_in) & specld_w_in))
    ready_in <= ((rdy_in & (~tlu_halted)) & (~spec_in))
    spec_ready_in <= (rdy_in & spec_in)
    allds_actual_p <= ((allds_p | allds_is_p) & (~(lsu_sync_w | ext_flush)))
    allds_actual_d <= ((allds_d | allds_is_d) & (~(lsu_sync_w | ext_flush)))
    allds_p_in <= ((~actual_pick_p) & allds_actual_p)
    allds_d_in <= ((actual_pick_p & allds_actual_p) | ((~dec_decode_d) & allds_actual_d))
    allds_e_in <= (dec_decode_d & allds_actual_d)
    set_vld_d <= actual_pick_p
    clear_vld_d <= (dec_decode_d | flush_d)
    vld_d_in <= ((vld_d & (~clear_vld_d)) | set_vld_d)
    vld_e_in <= ((vld_d & dec_decode_d) & (~flush_d))
    valid_e <= (vld_e & dec_true_valid_e)
    valid_e_in <= (((vld_e_in & (~lsu_sync)) & (~tlu_flush_ifu)) & (~annul_ds_dcti_e))
    vld_m_in <= (vld_e & (~flush_e))
    vld_b_in <= (vld_m & (~flush_m))
    vld_w_in <= (vld_b & (~flush_b))
    fpvld_w1_in <= ((vld_w & specfp_w) & (~ext_flush))
    fpvld_w2_in <= (fpvld_w1 & (~ext_flush))
    set_vldraw_d <= actual_raw_pick_p
    clear_vldraw_d <= (dec_decode_d | rawflush_d)
    vldraw_d_in <= ((vldraw_d & (~clear_vldraw_d)) | set_vldraw_d)
    vldraw_e_in <= (dec_decode_d & vldraw_d)
    vldraw_m_in <= vldraw_e
    vldcnt_e_brtaken0_in <= (((pku_annul_ds_dcti_brtaken0_e & vldraw_e_in) | (annul_ds_dcti_m & vldraw_e_in)) | ((((~pku_annul_ds_dcti_brtaken0_e) & (~annul_ds_dcti_m)) & vld_d) & dec_decode_d))
    vldcnt_e_brtaken1_in <= (((pku_annul_ds_dcti_brtaken1_e & vldraw_e_in) | (annul_ds_dcti_m & vldraw_e_in)) | ((((~pku_annul_ds_dcti_brtaken1_e) & (~annul_ds_dcti_m)) & vld_d) & dec_decode_d))
    vldcnt_m_in <= ((annul_ds_dcti_m & vldraw_m_in) | ((~annul_ds_dcti_m) & vld_m_in))
    pku_inst_cnt_brtaken0 <= ((cat(lit(0, width: 1), vldcnt_e_brtaken0_in) + cat(lit(0, width: 1), vldcnt_m_in)).resize(2) + cat(lit(0, width: 1), vld_b_in)).resize(2)
    pku_inst_cnt_brtaken1 <= ((cat(lit(0, width: 1), vldcnt_e_brtaken1_in) + cat(lit(0, width: 1), vldcnt_m_in)).resize(2) + cat(lit(0, width: 1), vld_b_in)).resize(2)
    vld_f4_in <= ((vld_w & fgu_w) & (~flush_w))
    vld_f5_in <= (vld_f4 & (~flush_f4))
    vld_fb_in <= (vld_f5 & (~flush_f5))
    any_twocycle_p <= (pku_twocycle_p | pku_pdist_p)
    _data_d_in_124 = cat(
      any_twocycle_p, postsync_p, div_p, bkick_p, fpdest_double_p, fpdest_single_p, fccdest_p,
      pku_lsu_p, pku_fgu_p, fbkick_p, specfp_p, pku_fdest_p, pku_idest_p, condbr_p, callclass_p,
      annul, specbr_p, dcti_p, specld_p, rd
    )
    data_d_in <= ((pick_p.replicate(24) & _data_d_in_124) | ((~pick_p).replicate(24) & data_d))
    specld_d_in <= data_d_in[5]
    specbr_d_in <= data_d_in[7]
    rd_d <= data_d[4..0]
    specld_d <= data_d[5]
    dcti_d <= data_d[6]
    specbr_d <= data_d[7]
    annul_d <= data_d[8]
    callclass_d <= data_d[9]
    condbr_d <= data_d[10]
    idest_d <= data_d[11]
    fdest_d <= data_d[12]
    specfp_d <= data_d[13]
    fbkick_d <= data_d[14]
    fgu_d <= data_d[15]
    lsu_d <= data_d[16]
    fccdest_d <= data_d[17]
    fpdest_single_d <= data_d[18]
    fpdest_double_d <= data_d[19]
    bkick_d <= data_d[20]
    div_d <= data_d[21]
    postsync_d <= data_d[22]
    any_twocycle_d <= data_d[23]
    specbr_e_in <= specbr_d
    specld_e_in <= specld_d
    specld_m_in <= specld_e
    specld_b_in <= specld_m
    specld_w_in <= specld_b
    fgu_d_in <= ((fgu_d & (~dec_ierr_d)) & vld_d)
    lsu_d_in <= ((lsu_d & (~dec_ierr_d)) & vld_d)
    lsu_sync_early <= ((~pku_flush_lb) & (((vld_d_in | vld_e_in) | vld_m_in) | vld_b_in))
    lsu_sync_in <= (lsu_sync & lsu_sync_early)
    lsu_sync_raw_in <= (lsu_sync & (~pku_flush_lb))
    br_mispredict_e <= (valid_e & dec_br_taken_e)
    pku_annul_ds_dcti_brtaken0_e <= (((valid_e & annul_e) & condbr_e) | ((((valid_e & dcti_e) & annul_e) & (~condbr_e)) & (~callclass_e)))
    pku_annul_ds_dcti_brtaken1_e <= ((((valid_e & dcti_e) & annul_e) & (~condbr_e)) & (~callclass_e))
    annul_ds_dcti_e <= (((~dec_br_taken_e) & pku_annul_ds_dcti_brtaken0_e) | (dec_br_taken_e & pku_annul_ds_dcti_brtaken1_e))
    allds_is_p <= (((valid_e & dec_br_taken_e) & (~annul_ds_dcti_e)) & (~vld_d))
    allds_is_d <= (((valid_e & dec_br_taken_e) & (~annul_ds_dcti_e)) & vld_d)
    late_flush_p <= ((((br_mispredict_e & vld_d) | (annul_ds_dcti_e & (~vld_d))) | lsu_sync_w) | ext_flush)
    _flush_p_125 = (((br_mispredict_m & (vld_d | vld_e)) | ((annul_ds_dcti_m & (~vld_d)) & (~vld_e))) | lsu_sync_w)
    flush_p <= (_flush_p_125 | ext_flush)
    rawflush_p <= (((br_mispredict_m & (vld_d | vld_e)) | lsu_sync_w) | ext_flush)
    flush_d <= (((((br_mispredict_m & vld_d) & vld_e) | ((annul_ds_dcti_m & vld_d) & (~vld_e))) | lsu_sync_w) | ext_flush)
    rawflush_d <= (lsu_sync_w | ext_flush)
    flush_e <= (lsu_ext_flush_w | (annul_ds_dcti_m & vld_e))
    flush_m <= lsu_ext_flush_w
    flush_b <= lsu_ext_flush_w
    flush_w <= ext_flush
    flush_f3 <= ext_flush
    flush_f4 <= flush_f3
    flush_f5 <= flush_f3
    pku_load_flush_w <= lsu_sync_w
    br_mispredict_m_in <= br_mispredict_e
    pku_flush_upper_buffer <= ((br_mispredict_m | lsu_sync_w) | ext_flush)
    pku_flush_buffer0 <= flush_p
    flush_m_in <= ((vld_m_in & tlu_flush_ifu) | (vld_m_in & lsu_sync))
    pku_flush_b <= (vld_b & lsu_ext_flush_w)
    pku_flush_lm <= ((vld_m & lsu_m) & lsu_ext_flush_w)
    pku_flush_lb <= ((vld_b & lsu_b) & lsu_ext_flush_w)
    pku_flush_f1 <= ((vld_m & fgu_m) & lsu_ext_flush_w)
    pku_flush_f2 <= ((vld_b & fgu_b) & lsu_ext_flush_w)
    i_unused <= cat(i[15], i[14], i[4..0])
    spares_scanin <= scan_in
    do_modef_scanin <= spares_scanout
    external_flushf_scanin <= do_modef_scanout
    lsu_ext_flushf_scanin <= external_flushf_scanout
    tlu_retryf_scanin <= lsu_ext_flushf_scanout
    block_store_stallf_scanin <= tlu_retryf_scanout
    post_syncf_scanin <= block_store_stallf_scanout
    spec_enf_scanin <= post_syncf_scanout
    active_threadf_scanin <= spec_enf_scanout
    postsync_nsf_scanin <= active_threadf_scanout
    divide_waitf_scanin <= postsync_nsf_scanout
    divide_wait1f_scanin <= divide_waitf_scanout
    lsu_completef_scanin <= divide_wait1f_scanout
    lsu_sync_waitf_scanin <= lsu_completef_scanout
    ldst_sync_singlef_scanin <= lsu_sync_waitf_scanout
    ldst_sync_ldfsrf_scanin <= ldst_sync_singlef_scanout
    brflush1_f_scanin <= ldst_sync_ldfsrf_scanout
    brflush2_f_scanin <= brflush1_f_scanout
    not_annul_ds1_f_scanin <= brflush2_f_scanout
    not_annul_ds2_f_scanin <= not_annul_ds1_f_scanout
    store_ds1_f_scanin <= not_annul_ds2_f_scanout
    store_ds2_f_scanin <= store_ds1_f_scanout
    pickstoref_scanin <= store_ds2_f_scanout
    annul_store_f_scanin <= pickstoref_scanout
    scnt_f_scanin <= annul_store_f_scanout
    ccnt_f_scanin <= scnt_f_scanout
    readyf_scanin <= ccnt_f_scanout
    spec_readyf_scanin <= readyf_scanout
    allds_p_f_scanin <= spec_readyf_scanout
    allds_d_f_scanin <= allds_p_f_scanout
    allds_e_f_scanin <= allds_d_f_scanout
    vld_df_scanin <= allds_e_f_scanout
    vld_ef_scanin <= vld_df_scanout
    valid_ef_scanin <= vld_ef_scanout
    vld_mf_scanin <= valid_ef_scanout
    vld_bf_scanin <= vld_mf_scanout
    vld_wf_scanin <= vld_bf_scanout
    fpvld_w1f_scanin <= vld_wf_scanout
    fpvld_w2f_scanin <= fpvld_w1f_scanout
    vldraw_df_scanin <= fpvld_w2f_scanout
    vldraw_ef_scanin <= vldraw_df_scanout
    vldraw_mf_scanin <= vldraw_ef_scanout
    annul_ds_dcti_mf_scanin <= vldraw_mf_scanout
    vld_f4f_scanin <= annul_ds_dcti_mf_scanout
    vld_f5f_scanin <= vld_f4f_scanout
    vld_fbf_scanin <= vld_f5f_scanout
    data_df_scanin <= vld_fbf_scanout
    rdf_scanin <= data_df_scanout
    anytwocyclef_scanin <= rdf_scanout
    specldf_scanin <= anytwocyclef_scanout
    postsyncf_scanin <= specldf_scanout
    divf_scanin <= postsyncf_scanout
    dctif_scanin <= divf_scanout
    specbref_scanin <= dctif_scanout
    specbrmf_scanin <= specbref_scanout
    annulf_scanin <= specbrmf_scanout
    callclassf_scanin <= annulf_scanout
    condbrf_scanin <= callclassf_scanout
    idestf_scanin <= condbrf_scanout
    fdestf_scanin <= idestf_scanout
    specfpf_scanin <= fdestf_scanout
    fbkickf_scanin <= specfpf_scanout
    fguf_scanin <= fbkickf_scanout
    bkickf_scanin <= fguf_scanout
    fpdest_doublef_scanin <= bkickf_scanout
    fpdest_singlef_scanin <= fpdest_doublef_scanout
    fccdestf_scanin <= fpdest_singlef_scanout
    lsuf_scanin <= fccdestf_scanout
    lsu_syncf_scanin <= lsuf_scanout
    lsu_sync_rawf_scanin <= lsu_syncf_scanout
    br_mispredict_mf_scanin <= lsu_sync_rawf_scanout
    flush_mf_scanin <= br_mispredict_mf_scanout
    scan_out <= flush_mf_scanout
    clkgen_l1en <= lit(1, width: 1)
    block_store_stallf_din <= cat(dec_block_store_stall, block_store_stall[1])
    block_store_stall <= block_store_stallf_dout
    lsu_completef_din <= cat(lsu_complete, lsu_complete_d1)
    lsu_complete_d2 <= lsu_completef_dout[0]
    lsu_complete_d1 <= lsu_completef_dout[1]
    scnt <= scnt_f_dout
    ccnt <= ccnt_f_dout
    data_d <= data_df_dout
    rdf_din <= cat(rd_d, rd_e, rd_m, rd_b)
    rd_w <= rdf_dout[4..0]
    rd_b <= rdf_dout[9..5]
    rd_m <= rdf_dout[14..10]
    rd_e <= rdf_dout[19..15]
    anytwocyclef_din <= cat(any_twocycle_d, any_twocycle_e)
    any_twocycle_m <= anytwocyclef_dout[0]
    any_twocycle_e <= anytwocyclef_dout[1]
    specldf_din <= cat(specld_d, specld_e, specld_m, specld_b)
    specld_w <= specldf_dout[0]
    specld_b <= specldf_dout[1]
    specld_m <= specldf_dout[2]
    specld_e <= specldf_dout[3]
    callclassf_din <= cat(callclass_d, callclass_e)
    callclass_m <= callclassf_dout[0]
    callclass_e <= callclassf_dout[1]
    idestf_din <= cat(idest_d, idest_e, idest_m, idest_b)
    idest_w <= idestf_dout[0]
    idest_b <= idestf_dout[1]
    idest_m <= idestf_dout[2]
    idest_e <= idestf_dout[3]
    fdestf_din <= cat(fdest_d, fdest_e, fdest_m, fdest_b)
    fdest_w <= fdestf_dout[0]
    fdest_b <= fdestf_dout[1]
    fdest_m <= fdestf_dout[2]
    fdest_e <= fdestf_dout[3]
    specfpf_din <= cat(specfp_d, specfp_e, specfp_m, specfp_b)
    specfp_w <= specfpf_dout[0]
    specfp_b <= specfpf_dout[1]
    specfp_m <= specfpf_dout[2]
    specfp_e <= specfpf_dout[3]
    fbkickf_din <= cat(fbkick_d, fbkick_e, fbkick_m, fbkick_b, fbkick_w, fbkick_f4, fbkick_f5)
    fbkick_fb <= fbkickf_dout[0]
    fbkick_f5 <= fbkickf_dout[1]
    fbkick_f4 <= fbkickf_dout[2]
    fbkick_w <= fbkickf_dout[3]
    fbkick_b <= fbkickf_dout[4]
    fbkick_m <= fbkickf_dout[5]
    fbkick_e <= fbkickf_dout[6]
    fguf_din <= cat(fgu_d_in, fgu_e, fgu_m, fgu_b)
    fgu_w <= fguf_dout[0]
    fgu_b <= fguf_dout[1]
    fgu_m <= fguf_dout[2]
    fgu_e <= fguf_dout[3]
    bkickf_din <= cat(bkick_d, bkick_e, bkick_m, bkick_b)
    bkick_w <= bkickf_dout[0]
    bkick_b <= bkickf_dout[1]
    bkick_m <= bkickf_dout[2]
    bkick_e <= bkickf_dout[3]
    fpdest_doublef_din <= cat(
      fpdest_double_d, fpdest_double_e, fpdest_double_m, fpdest_double_b, fpdest_double_w,
      fpdest_double_f4
    )
    fpdest_double_f5 <= fpdest_doublef_dout[0]
    fpdest_double_f4 <= fpdest_doublef_dout[1]
    fpdest_double_w <= fpdest_doublef_dout[2]
    fpdest_double_b <= fpdest_doublef_dout[3]
    fpdest_double_m <= fpdest_doublef_dout[4]
    fpdest_double_e <= fpdest_doublef_dout[5]
    fpdest_singlef_din <= cat(
      fpdest_single_d, fpdest_single_e, fpdest_single_m, fpdest_single_b, fpdest_single_w,
      fpdest_single_f4
    )
    fpdest_single_f5 <= fpdest_singlef_dout[0]
    fpdest_single_f4 <= fpdest_singlef_dout[1]
    fpdest_single_w <= fpdest_singlef_dout[2]
    fpdest_single_b <= fpdest_singlef_dout[3]
    fpdest_single_m <= fpdest_singlef_dout[4]
    fpdest_single_e <= fpdest_singlef_dout[5]
    fccdestf_din <= cat(fccdest_d, fccdest_e, fccdest_m)
    fccdest_b <= fccdestf_dout[0]
    fccdest_m <= fccdestf_dout[1]
    fccdest_e <= fccdestf_dout[2]
    lsuf_din <= cat(lsu_d_in, lsu_e, lsu_m, lsu_b, lsu_w, lsu_f4)
    lsu_f5 <= lsuf_dout[0]
    lsu_f4 <= lsuf_dout[1]
    lsu_w <= lsuf_dout[2]
    lsu_b <= lsuf_dout[3]
    lsu_m <= lsuf_dout[4]
    lsu_e <= lsuf_dout[5]
  end
end
