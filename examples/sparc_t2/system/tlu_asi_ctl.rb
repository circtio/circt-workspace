# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_asi_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_asi_ctl.v:35 (fixed configuration)
class TluAsiCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_asi_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lsu_asi_clken
  input :lsu_tlu_pmen
  input :mbi_tsa0_write_en
  input :mbi_tsa1_write_en
  input :mbi_tca_write_en
  input :mbi_addr, width: 5
  input :mbi_run
  input :mbi_wdata, width: 8
  input :mbi_tsa0_read_en
  input :mbi_tsa1_read_en
  input :mbi_tca_read_en
  input :mbi_tlu_cmpsel, width: 4
  input :mbd_compare
  input :error_inject_enable
  input :error_inject_tccu
  input :error_inject_tsau
  input :error_inject_mask, width: 8
  input :lsu_rngf_cdbus, width: 65
  input :pct0_asi_data, width: 47
  input :pct1_asi_data, width: 47
  input :trl0_asi_data, width: 17
  input :trl1_asi_data, width: 17
  input :tlu_ceter_pscce, width: 8
  input :tsd_hpstate_hpriv, width: 8
  input :tsd_pstate_priv, width: 8
  input :tsd0_asi_data, width: 2
  input :tsd1_asi_data, width: 2
  input :tel0_ecc, width: 16
  input :tel0_tsac
  input :tel0_tsau
  input :tel1_ecc, width: 16
  input :tel1_tsac
  input :tel1_tsau
  input :tic_asi_data, width: 64
  input :cel_ecc, width: 8
  input :cer_asi_data, width: 64
  input :cel_tccp
  input :cel_tcup
  input :mmu_asi_data, width: 65
  input :mmu_asi_read
  input :mmu_asi_cecc
  input :mmu_asi_uecc
  input :dfd_desr_f, width: 8
  input :dfd_fesr_f, width: 8
  input :tlu_lsu_clear_ctl_reg_, width: 8
  input :hver_mask_major_rev, width: 4
  input :hver_mask_minor_rev, width: 4
  output :wmr_scan_out
  output :scan_out
  output :asi_error_tccu
  output :asi_error_tsau
  output :asi_error_mask, width: 8
  output :asi_tsa_rd_addr, width: 5
  output :asi_tsa_rd_iqr_ecc
  output :asi_tsa_tid, width: 2
  output :asi_rd_asireg, width: 8
  output :asi_wr_asireg, width: 8
  output :asi_rd_tick
  output :asi_wr_tick
  output :asi_rd_pc, width: 8
  output :asi_wr_set_softint, width: 8
  output :asi_wr_clear_softint, width: 8
  output :asi_rd_softint, width: 8
  output :asi_wr_softint, width: 8
  output :asi_tca_addr, width: 5
  output :asi_tca_addr_valid
  output :asi_tca_wr
  output :asi_wr_mondo_head, width: 2
  output :asi_wr_mondo_tail, width: 2
  output :asi_wr_device_head, width: 2
  output :asi_wr_device_tail, width: 2
  output :asi_wr_res_err_head, width: 2
  output :asi_wr_res_err_tail, width: 2
  output :asi_wr_nonres_err_head, width: 2
  output :asi_wr_nonres_err_tail, width: 2
  output :asi_rd_iqr_reg, width: 2
  output :asi_rd_iqr, width: 3
  output :asi_rd_tpc, width: 2
  output :asi_wr_tpc, width: 2
  output :asi_rd_tnpc, width: 2
  output :asi_wr_tnpc, width: 2
  output :asi_rd_tstate, width: 2
  output :asi_wr_tstate, width: 2
  output :asi_rd_tt, width: 2
  output :asi_wr_tt, width: 2
  output :asi_wr_tba, width: 8
  output :asi_wr_pstate, width: 8
  output :asi_rd_tl, width: 8
  output :asi_wr_tl, width: 8
  output :asi_rd_pil, width: 8
  output :asi_wr_pil, width: 8
  output :asi_rd_gl, width: 8
  output :asi_wr_gl, width: 8
  output :asi_wr_hpstate, width: 8
  output :asi_rd_htstate, width: 2
  output :asi_wr_htstate, width: 2
  output :asi_rd_hintp, width: 8
  output :asi_wr_hintp, width: 8
  output :asi_wr_htba, width: 8
  output :asi_rd_h_pstate_tba, width: 3
  output :asi_rd_tba_htba, width: 2
  output :asi_rd_pstate_hpstate, width: 2
  output :asi_preempt_trap, width: 2
  output :asi_preempt_done_retry, width: 2
  output :asi_rmw_tsa, width: 2
  output :asi_wr_int_rec, width: 8
  output :asi_wr_any_int_rec
  output :asi_rd_inc_vec_2, width: 8
  output :asi_int_rec_mux_sel_in, width: 3
  output :asi_rd_int_rec
  output :asi_rd_inc_vec
  output :asi_check_qr_exc, width: 8
  output :asi_tca_wr_data_63
  output :asi_wr_data_0, width: 64
  output :asi_wr_data_1, width: 63
  output :asi_tsd0_wr_data_12
  output :asi_tsd0_wr_data_10_08, width: 3
  output :asi_tsd0_wr_data_05_00, width: 6
  output :asi_tsd1_wr_data_12
  output :asi_tsd1_wr_data_10_08, width: 3
  output :asi_tsd1_wr_data_05_00, width: 6
  output :asi_tsa_wr_data, width: 48
  output :asi_tsa_wr_data_npc_oor_va
  output :asi_tsa_wr_data_npc_nonseq
  output :asi_rd_cerer
  output :asi_rd_ceter
  output :asi_wr_cerer
  output :asi_ceter_tid, width: 3
  output :asi_wr_ceter
  output :asi_rd_tid, width: 3
  output :asi_rd_isfsr
  output :asi_rd_dsfsr
  output :asi_rd_dsfar
  output :asi_rd_desr
  output :asi_rd_fesr
  output :asi_wr_isfsr, width: 8
  output :asi_wr_dsfsr, width: 8
  output :asi_wr_dsfar, width: 8
  output :asi_rd_iaw
  output :asi_wr_iaw, width: 2
  output :asi_decr, width: 18
  output :asi_ece_exc
  output :asi_eue_exc
  output :asi_ecc_tid, width: 3
  output :asi_tsac
  output :asi_tsau
  output :asi_tsacu, width: 2
  output :asi_tsacu_tid, width: 3
  output :asi_irl_cleared, width: 8
  output :asi_rd_stage_1
  output :asi_trl_pstate_en, width: 2
  output :asi_stg1_en
  output :asi_mbist_ecc_in, width: 8
  output :asi_mbist_tsa_ecc_in, width: 8
  output :asi_mbist_run
  output :asi_mbist_cmpsel, width: 4
  output :asi_mbd_compare_data, width: 8
  output :asi_mbd_sel_tsd0
  output :asi_mbd_sel_tsd1
  output :asi_mbd_sel_tic
  output :asi_mbist_addr, width: 5
  output :asi_mbist_tsa_rd_en, width: 2
  output :asi_mbist_tsa_wr_en, width: 2
  output :asi_mbist_tel_en, width: 2
  output :asi_tccup_in
  output :asi_tccud_in
  output :asi_immu_enable, width: 8
  output :asi_spec_enable, width: 8
  output :asi_halt, width: 8
  output :asi_clear_spu_trap_req, width: 8
  output :tlu_spec_enable, width: 8
  output :tlu_tca_tid, width: 3
  output :tlu_tca_index, width: 2
  output :tlu_mbi_tsa0_fail
  output :tlu_mbi_tsa1_fail
  output :tlu_mbi_tca_fail
  output :tlu_rngf_cdbus, width: 65
  output :tlu_rngf_cdbus_error

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :pmen_lat_scanin
  wire :pmen_lat_scanout
  wire :pmen
  wire :stg1_en_in
  wire :stg1_en_lat_scanin
  wire :stg1_en_lat_scanout
  wire :stg1_en
  wire :stg2_en_in
  wire :stg2_en
  wire :stg2_en_lat_scanin
  wire :stg2_en_lat_scanout
  wire :stg3_en_lat_scanin
  wire :stg3_en_lat_scanout
  wire :stg3_en
  wire :stg4_en_lat_scanin
  wire :stg4_en_lat_scanout
  wire :pstg4_en
  wire :stg4_en
  wire :data_4, width: 65
  wire :pm1_en
  wire :mbist_run
  wire :l1clk_pm1
  wire :pm2_en
  wire :l1clk_pm2
  wire :mbist_run_lat_scanin
  wire :mbist_run_lat_scanout
  wire :mbist_tsa0_write_lat_scanin
  wire :mbist_tsa0_write_lat_scanout
  wire :mbist_tsa0_wr_en
  wire :mbist_tsa1_write_lat_scanin
  wire :mbist_tsa1_write_lat_scanout
  wire :mbist_tsa1_wr_en
  wire :mbist_tca_write_lat_scanin
  wire :mbist_tca_write_lat_scanout
  wire :mbist_tca_wr_en
  wire :mbist_addr_lat_scanin
  wire :mbist_addr_lat_scanout
  wire :mbist_addr, width: 5
  wire :mbist_wdata, width: 8
  wire :data_1, width: 64
  wire :mbist_tsa0_read_lat_scanin
  wire :mbist_tsa0_read_lat_scanout
  wire :mbist_tsa0_rd_en
  wire :mbist_tsa1_read_lat_scanin
  wire :mbist_tsa1_read_lat_scanout
  wire :mbist_tsa1_rd_en
  wire :mbist_tca_read_lat_scanin
  wire :mbist_tca_read_lat_scanout
  wire :mbist_tca_rd_en
  wire :mbist_cmpsel_lat_scanin
  wire :mbist_cmpsel_lat_scanout
  wire :mbist_cmpsel, width: 4
  wire :mbist_wdata_2, width: 8
  wire :mbist_tsa1_rd_en_2
  wire :mbist_tsa0_rd_en_2
  wire :mbist_addr_2_lat_scanin
  wire :mbist_addr_2_lat_scanout
  wire :mbist_addr_2, width: 5
  wire :mbist_tsa0_read_2_lat_scanin
  wire :mbist_tsa0_read_2_lat_scanout
  wire :mbist_tsa1_read_2_lat_scanin
  wire :mbist_tsa1_read_2_lat_scanout
  wire :mbist_tca_read_2_lat_scanin
  wire :mbist_tca_read_2_lat_scanout
  wire :mbist_tca_rd_en_2
  wire :mbist_cmpsel_2_lat_scanin
  wire :mbist_cmpsel_2_lat_scanout
  wire :mbist_cmpsel_2, width: 4
  wire :mbist_wdata_2_lat_scanin
  wire :mbist_wdata_2_lat_scanout
  wire :mbist_tsa0_read_3_lat_scanin
  wire :mbist_tsa0_read_3_lat_scanout
  wire :mbist_tsa0_rd_en_3
  wire :mbist_tsa1_read_3_lat_scanin
  wire :mbist_tsa1_read_3_lat_scanout
  wire :mbist_tsa1_rd_en_3
  wire :mbist_tca_read_3_lat_scanin
  wire :mbist_tca_read_3_lat_scanout
  wire :mbist_tca_rd_en_3
  wire :mbist_wdata_3_lat_scanin
  wire :mbist_wdata_3_lat_scanout
  wire :mbist_wdata_3, width: 8
  wire :rd_tsa_pc_2
  wire :rd_tsa_nopc_2
  wire :rd_tsa_ecc_2
  wire :rd_tsa_pc_3
  wire :rd_tsa_nopc_3
  wire :rd_tsa_ecc_3
  wire :wr_tsa_2
  wire :wr_tsa_3
  wire :mbist_tsa0_read_4_lat_scanin
  wire :mbist_tsa0_read_4_lat_scanout
  wire :mbist_tsa0_rd_en_4
  wire :mbist_tsa1_read_4_lat_scanin
  wire :mbist_tsa1_read_4_lat_scanout
  wire :mbist_tsa1_rd_en_4
  wire :compare_data_in, width: 8
  wire :mbist_tsa_3
  wire :compare_data_lat_scanin
  wire :compare_data_lat_scanout
  wire :compare_data, width: 8
  wire :tsa0_fail_in
  wire :tsa1_fail_in
  wire :tca_fail_in
  wire :tsa0_fail_lat_scanin
  wire :tsa0_fail_lat_scanout
  wire :tsa0_fail
  wire :tsa1_fail_lat_scanin
  wire :tsa1_fail_lat_scanout
  wire :tsa1_fail
  wire :tca_fail_lat_scanin
  wire :tca_fail_lat_scanout
  wire :tca_fail
  wire :compare_lat_scanin
  wire :compare_lat_scanout
  wire :compare
  wire :ctl_0
  wire :data_0, width: 16
  wire :data_0_59_unused
  wire :data_0_57_unused
  wire :data_0_56_unused
  wire :asi_0
  wire :pr_0
  wire :hpr_0
  wire :pr_tstack_0
  wire :wr_gl_0
  wire :htstate_0
  wire :asi_25_0
  wire :tsa_diag_0
  wire :preempt_done_retry_in, width: 2
  wire :preempt_trap_in, width: 2
  wire :wr_gl_2
  wire :data_2, width: 64
  wire :preempt_trap_lat_scanin
  wire :preempt_trap_lat_scanout
  wire :preempt_trap, width: 2
  wire :preempt_done_retry, width: 2
  wire :sel_lsu
  wire :rd_clesr
  wire :rd_clfesr
  wire :clesr_data, width: 64
  wire :clfesr_in, width: 64
  wire :clfesr_data, width: 16
  wire :clfesr_lat_wmr_scanin
  wire :clfesr_lat_wmr_scanout
  wire :data_1_in, width: 64
  wire :rng_stg1_data_scanin
  wire :rng_stg1_data_scanout
  wire :ctl_1_lat_scanin
  wire :ctl_1_lat_scanout
  wire :ctl_1
  wire :rd_stage_1
  wire :hpstatehpriv_lat_scanin
  wire :hpstatehpriv_lat_scanout
  wire :hpstatehpriv, width: 8
  wire :pstatepriv_lat_scanin
  wire :pstatepriv_lat_scanout
  wire :pstatepriv, width: 8
  wire :hpstate_hpriv
  wire :rd_tid_dec, width: 8
  wire :pstate_priv
  wire :asi
  wire :asr
  wire :pr
  wire :hpr
  wire :asi_2
  wire :ctl_2
  wire :asr_2
  wire :pr_2
  wire :hpr_2
  wire :fast_asi
  wire :superfast_hpr_2
  wire :mondo_head
  wire :rd_mondo_head
  wire :wr_mondo_head
  wire :mondo_tail
  wire :rd_mondo_tail
  wire :wr_mondo_tail
  wire :device_head
  wire :rd_device_head
  wire :wr_device_head
  wire :device_tail
  wire :rd_device_tail
  wire :wr_device_tail
  wire :res_err_head
  wire :rd_res_err_head
  wire :wr_res_err_head
  wire :res_err_tail
  wire :rd_res_err_tail
  wire :wr_res_err_tail
  wire :nonres_err_head
  wire :rd_nonres_err_head
  wire :wr_nonres_err_head
  wire :nonres_err_tail
  wire :rd_nonres_err_tail
  wire :wr_nonres_err_tail
  wire :lsu_ctl
  wire :wr_lsu_ctl
  wire :decr
  wire :rd_decr
  wire :wr_decr
  wire :esr
  wire :desr
  wire :rd_desr
  wire :fesr
  wire :rd_fesr
  wire :clesr
  wire :clfesr
  wire :cerer
  wire :rd_cerer
  wire :wr_cerer
  wire :ceter
  wire :rd_ceter
  wire :wr_ceter
  wire :isfsr
  wire :rd_isfsr
  wire :wr_isfsr
  wire :iaw_2
  wire :rd_iaw_2
  wire :wr_iaw_2
  wire :dsfsr
  wire :rd_dsfsr
  wire :wr_dsfsr
  wire :dsfar
  wire :rd_dsfar
  wire :wr_dsfar
  wire :tca_diag
  wire :rd_tca_ecc
  wire :rd_tca_data
  wire :tsa_diag
  wire :rd_tsa_ecc
  wire :int_rec
  wire :rd_int_rec
  wire :wr_int_rec
  wire :inc_vec
  wire :rd_inc_vec
  wire :asireg_2
  wire :rd_asireg_2
  wire :wr_asireg_2
  wire :tick
  wire :rd_tick
  wire :tick_npt_1_
  wire :priv_action
  wire :wr_tick
  wire :tick_npt_, width: 8
  wire :pc_2
  wire :rd_pc_2
  wire :set_softint
  wire :wr_set_softint
  wire :clear_softint
  wire :wr_clear_softint
  wire :softint
  wire :rd_softint
  wire :wr_softint
  wire :tick_cmpr
  wire :rd_tick_cmpr
  wire :wr_tick_cmpr
  wire :stick_cmpr
  wire :rd_stick_cmpr
  wire :wr_stick_cmpr
  wire :tpc
  wire :rd_tpc
  wire :wr_tpc
  wire :tnpc
  wire :rd_tnpc
  wire :wr_tnpc
  wire :tstate
  wire :rd_tstate
  wire :wr_tstate
  wire :tt
  wire :rd_tt
  wire :wr_tt
  wire :tba_2
  wire :rd_tba_2
  wire :wr_tba_2
  wire :pstate
  wire :wr_pstate
  wire :pstate_2
  wire :rd_pstate_2
  wire :tl
  wire :rd_tl
  wire :wr_tl
  wire :pil
  wire :rd_pil
  wire :wr_pil
  wire :gl
  wire :rd_gl
  wire :wr_gl
  wire :hpstate
  wire :wr_hpstate
  wire :hpstate_2
  wire :rd_hpstate_2
  wire :htstate
  wire :rd_htstate
  wire :wr_htstate
  wire :hintp
  wire :rd_hintp
  wire :wr_hintp
  wire :htba_2
  wire :rd_htba_2
  wire :wr_htba_2
  wire :hver
  wire :rd_hver
  wire :rd_halt
  wire :wr_halt
  wire :hstick_cmpr
  wire :rd_hstick_cmpr
  wire :wr_hstick_cmpr
  wire :fast_tsa_rd_iqr
  wire :fast_rd_tsa_ecc
  wire :fast_tsa_rd_iqr_res_nonres
  wire :rd_tca
  wire :wr_tca
  wire :tca_rd_addr, width: 2
  wire :tca_addr, width: 5
  wire :wr_hstick_cmpr_2
  wire :wr_stick_cmpr_2
  wire :wr_tca_2
  wire :rd_tsa_nopc
  wire :rd_tsa_pc
  wire :wr_tstate_2
  wire :wr_tt_2
  wire :wr_htstate_2
  wire :wr_mondo_head_2
  wire :wr_mondo_tail_2
  wire :wr_device_head_2
  wire :wr_device_tail_2
  wire :wr_res_err_head_2
  wire :wr_res_err_tail_2
  wire :wr_nonres_err_head_2
  wire :wr_nonres_err_tail_2
  wire :wr_tpc_2
  wire :wr_tnpc_2
  wire :wr_tstate_3
  wire :wr_tt_3
  wire :wr_htstate_3
  wire :wr_mondo_head_3
  wire :wr_mondo_tail_3
  wire :wr_device_head_3
  wire :wr_device_tail_3
  wire :wr_res_err_head_3
  wire :wr_res_err_tail_3
  wire :wr_nonres_err_head_3
  wire :wr_nonres_err_tail_3
  wire :wr_tpc_3
  wire :wr_tnpc_3
  wire :rd_iqr_2, width: 3
  wire :rd_device_head_2
  wire :rd_nonres_err_head_2
  wire :rd_mondo_tail_2
  wire :rd_res_err_tail_2
  wire :rd_device_tail_2
  wire :rd_nonres_err_tail_2
  wire :rd_iqr_reg_2
  wire :rd_res_err_head_2
  wire :rd_mondo_head_2
  wire :rd_tpc_2
  wire :rd_tnpc_2
  wire :rd_tstate_2
  wire :rd_tt_2
  wire :rd_htstate_2
  wire :rd_cerer_2
  wire :rd_ceter_2
  wire :rd_inc_vec_2
  wire :wr_tid_dec, width: 8
  wire :rd_tick_3
  wire :rd_cth
  wire :rd_trl
  wire :rd_tic
  wire :rd_tsd_2
  wire :rd_tba_htba_2
  wire :rmw_tsa_in, width: 2
  wire :hver_value, width: 64
  wire :tic_ecc, width: 64
  wire :data_err_1, width: 64
  wire :decr_data, width: 64
  wire :decr_reg, width: 18
  wire :dsfar_data, width: 64
  wire :fesr_data, width: 64
  wire :desr_data, width: 64
  wire :isfsr_data, width: 64
  wire :dsfsr_data, width: 64
  wire :sel_data1
  wire :rd_hver_2
  wire :rd_cth_2
  wire :rd_tca_ecc_2
  wire :rd_tca_data_2
  wire :rd_desr_2
  wire :rd_fesr_2
  wire :rd_dsfar_2
  wire :rd_isfsr_2
  wire :rd_dsfsr_2
  wire :rd_decr_2
  wire :data_2_in, width: 64
  wire :tic_data, width: 65
  wire :stg2_data_lat_scanin
  wire :stg2_data_lat_scanout
  wire :stg2_ctl_lat_scanin
  wire :stg2_ctl_lat_scanout
  wire :rd_tic_2
  wire :rd_tick_2
  wire :rd_softint_2
  wire :rd_tl_2
  wire :rd_gl_2
  wire :rd_pil_2
  wire :rd_hintp_2
  wire :rd_trl_2
  wire :wr_int_rec_2
  wire :wr_tick_2
  wire :wr_set_softint_2
  wire :wr_clear_softint_2
  wire :wr_softint_2
  wire :wr_pstate_2
  wire :wr_tl_2
  wire :wr_pil_2
  wire :wr_hpstate_2
  wire :wr_hintp_2
  wire :wr_cerer_2
  wire :wr_ceter_2
  wire :wr_isfsr_2
  wire :wr_dsfsr_2
  wire :wr_dsfar_2
  wire :wr_decr_2
  wire :wr_lsu_ctl_2
  wire :wr_tid_dec_lat_scanin
  wire :wr_tid_dec_lat_scanout
  wire :mbist_tsa_wdata, width: 48
  wire :irl_any_cleared_in
  wire :irl_any_cleared_lat_scanin
  wire :irl_any_cleared_lat_scanout
  wire :irl_any_cleared
  wire :tid_dec_3, width: 8
  wire :data_3, width: 65
  wire :tick_npt_in_, width: 8
  wire :tick_npt_inv_lat_scanin
  wire :tick_npt_inv_lat_scanout
  wire :tick_npt_2_
  wire :tick_npt_3_inv_lat_scanin
  wire :tick_npt_3_inv_lat_scanout
  wire :tick_npt_3_
  wire :decr_reg_in, width: 18
  wire :decr_lat_scanin
  wire :decr_lat_scanout
  wire :rd_pct_2
  wire :trl_data, width: 65
  wire :tsd_data, width: 65
  wire :tba_htba_data, width: 65
  wire :tsa_nopc_data, width: 65
  wire :tsa_pc_data, width: 65
  wire :tsa_ecc_data, width: 65
  wire :tic_data_for_3, width: 65
  wire :tick_data, width: 65
  wire :pct_data, width: 65
  wire :rngf_cdbus_2, width: 65
  wire :no_rd_3
  wire :rd_trl_3
  wire :rd_tsd_3
  wire :rd_tba_htba_3
  wire :rd_tic_3
  wire :rd_pct_3
  wire :data_3_in, width: 65
  wire :rd_tca_diag_2
  wire :rng_stg3_scanin
  wire :rng_stg3_scanout
  wire :tsa_wr_lat_scanin
  wire :tsa_wr_lat_scanout
  wire :rd_tca_diag_3
  wire :wr_iqr_3
  wire :check_ecc
  wire :tsacu_in
  wire :kill_write_if_error_in
  wire :ecc_lat_scanin
  wire :ecc_lat_scanout
  wire :ptsacu
  wire :kill_write_if_error
  wire :tsac
  wire :tsau
  wire :tca_rd_addr_2_lat_scanin
  wire :tca_rd_addr_2_lat_scanout
  wire :tca_rd_addr_2, width: 2
  wire :tca_rd_addr_3_lat_scanin
  wire :tca_rd_addr_3_lat_scanout
  wire :tca_rd_addr_3, width: 2
  wire :tca_rd_addr_4_lat_scanin
  wire :tca_rd_addr_4_lat_scanout
  wire :tca_rd_addr_4, width: 2
  wire :rngf_cdbus_3, width: 65
  wire :data_4_in, width: 65
  wire :error_4_in
  wire :rng_stg4_scanin
  wire :rng_stg4_scanout
  wire :error_4_lat_scanin
  wire :error_4_lat_scanout
  wire :error_4
  wire :check_qr_exc_in, width: 4
  wire :check_qr_exc_lat_scanin
  wire :check_qr_exc_lat_scanout
  wire :check_qr_exc, width: 4
  wire :error_inject_lat_scanin
  wire :error_inject_lat_scanout
  wire :error_enable
  wire :error_tccu
  wire :error_tsau
  wire :error_mask, width: 8
  wire :write_lsu_ctl, width: 8
  wire :hold_lsu_ctl, width: 8
  wire :spec_enable_in, width: 8
  wire :spec_enable, width: 8
  wire :spec_enable_lat_scanin
  wire :spec_enable_lat_scanout
  wire :immu_enable_in, width: 8
  wire :immu_enable, width: 8
  wire :immu_enable_lat_scanin
  wire :immu_enable_lat_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :rd_halt_2
  wire :wr_halt_2
  wire :unused, width: 7
  wire :vss
  wire :vdd
  wire :free_clken_l1en
  wire :mbist_addr_lat_dout, width: 5
  wire :mbist_cmpsel_lat_dout, width: 4
  wire :mbist_addr_2_lat_dout, width: 5
  wire :mbist_cmpsel_2_lat_dout, width: 4
  wire :mbist_wdata_2_lat_dout, width: 8
  wire :mbist_wdata_3_lat_dout, width: 8
  wire :compare_data_lat_dout, width: 8
  wire :preempt_trap_lat_din, width: 4
  wire :preempt_trap_lat_dout, width: 4
  wire :clfesr_lat_din, width: 16
  wire :clfesr_lat_dout, width: 16
  wire :rng_stg1_data_dout, width: 64
  wire :ctl_1_lat_din
  wire :hpstatehpriv_lat_dout, width: 8
  wire :pstatepriv_lat_dout, width: 8
  wire :stg2_data_lat_dout, width: 64
  wire :stg2_ctl_lat_din, width: 72
  wire :stg2_ctl_lat_dout, width: 72
  wire :wr_tid_dec_lat_dout, width: 8
  wire :tick_npt_inv_lat_dout, width: 8
  wire :decr_lat_dout, width: 18
  wire :rng_stg3_dout, width: 65
  wire :tsa_wr_lat_din, width: 23
  wire :tsa_wr_lat_dout, width: 23
  wire :ecc_lat_din, width: 2
  wire :ecc_lat_dout, width: 2
  wire :tca_rd_addr_2_lat_dout, width: 2
  wire :tca_rd_addr_3_lat_dout, width: 2
  wire :tca_rd_addr_4_lat_dout, width: 2
  wire :rng_stg4_dout, width: 65
  wire :check_qr_exc_lat_dout, width: 4
  wire :error_inject_lat_din, width: 11
  wire :error_inject_lat_dout, width: 11
  wire :spec_enable_lat_dout, width: 8
  wire :immu_enable_lat_dout, width: 8
  wire :spare_8_0_lat_din, width: 9
  wire :spare_8_0_lat_dout, width: 9
  wire :clfesr_in_63_48, width: 16
  wire :tca_addr_2_0, width: 3
  wire :tca_addr_3_3
  wire :tca_addr_4_4
  wire :rd_iqr_2_0_0
  wire :rd_iqr_2_1_1
  wire :rd_iqr_2_2_2
  wire :tsd_data_1_0, width: 2
  wire :tsd_data_47_2, width: 46
  wire :tba_htba_data_47_0, width: 48
  wire :tba_htba_data_63_48, width: 16
  wire :tba_htba_data_64_64
  wire :tsa_pc_data_47_0, width: 48
  wire :tsa_pc_data_63_48, width: 16
  wire :pct_data_0_0
  wire :pct_data_63_2, width: 62

  instance :free_clken, TluAsiCtlL1clkhdrCtlMacro
  port :l2clk => [:free_clken, :l2clk]
  port :free_clken_l1en => [:free_clken, :l1en]
  port :pce_ov => [:free_clken, :pce_ov]
  port :stop => [:free_clken, :stop]
  port :se => [:free_clken, :se]
  port [:free_clken, :l1clk] => :l1clk

  instance :pmen_lat, TluAsiCtlMsffCtlMacroWidth1
  port :lsu_tlu_pmen => [:pmen_lat, :din]
  port :l1clk => [:pmen_lat, :l1clk]
  port :pmen_lat_scanin => [:pmen_lat, :scan_in]
  port :siclk => [:pmen_lat, :siclk]
  port :soclk => [:pmen_lat, :soclk]
  port [:pmen_lat, :dout] => :pmen
  port [:pmen_lat, :scan_out] => :pmen_lat_scanout

  instance :stg1_en_lat, TluAsiCtlMsffCtlMacroWidth1
  port :stg1_en_in => [:stg1_en_lat, :din]
  port :l1clk => [:stg1_en_lat, :l1clk]
  port :stg1_en_lat_scanin => [:stg1_en_lat, :scan_in]
  port :siclk => [:stg1_en_lat, :siclk]
  port :soclk => [:stg1_en_lat, :soclk]
  port [:stg1_en_lat, :dout] => :stg1_en
  port [:stg1_en_lat, :scan_out] => :stg1_en_lat_scanout

  instance :stg2_en_lat, TluAsiCtlMsffCtlMacroWidth1
  port :stg2_en_in => [:stg2_en_lat, :din]
  port :l1clk => [:stg2_en_lat, :l1clk]
  port :stg2_en_lat_scanin => [:stg2_en_lat, :scan_in]
  port :siclk => [:stg2_en_lat, :siclk]
  port :soclk => [:stg2_en_lat, :soclk]
  port [:stg2_en_lat, :dout] => :stg2_en
  port [:stg2_en_lat, :scan_out] => :stg2_en_lat_scanout

  instance :stg3_en_lat, TluAsiCtlMsffCtlMacroWidth1
  port :stg2_en => [:stg3_en_lat, :din]
  port :l1clk => [:stg3_en_lat, :l1clk]
  port :stg3_en_lat_scanin => [:stg3_en_lat, :scan_in]
  port :siclk => [:stg3_en_lat, :siclk]
  port :soclk => [:stg3_en_lat, :soclk]
  port [:stg3_en_lat, :dout] => :stg3_en
  port [:stg3_en_lat, :scan_out] => :stg3_en_lat_scanout

  instance :stg4_en_lat, TluAsiCtlMsffCtlMacroWidth1
  port :stg3_en => [:stg4_en_lat, :din]
  port :l1clk => [:stg4_en_lat, :l1clk]
  port :stg4_en_lat_scanin => [:stg4_en_lat, :scan_in]
  port :siclk => [:stg4_en_lat, :siclk]
  port :soclk => [:stg4_en_lat, :soclk]
  port [:stg4_en_lat, :dout] => :pstg4_en
  port [:stg4_en_lat, :scan_out] => :stg4_en_lat_scanout

  instance :stg4_clken, TluAsiCtlL1clkhdrCtlMacro
  port :l2clk => [:stg4_clken, :l2clk]
  port :pm1_en => [:stg4_clken, :l1en]
  port :pce_ov => [:stg4_clken, :pce_ov]
  port :stop => [:stg4_clken, :stop]
  port :se => [:stg4_clken, :se]
  port [:stg4_clken, :l1clk] => :l1clk_pm1

  instance :mbist_clken, TluAsiCtlL1clkhdrCtlMacro
  port :l2clk => [:mbist_clken, :l2clk]
  port :pm2_en => [:mbist_clken, :l1en]
  port :pce_ov => [:mbist_clken, :pce_ov]
  port :stop => [:mbist_clken, :stop]
  port :se => [:mbist_clken, :se]
  port [:mbist_clken, :l1clk] => :l1clk_pm2

  instance :mbist_run_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbi_run => [:mbist_run_lat, :din]
  port :l1clk => [:mbist_run_lat, :l1clk]
  port :mbist_run_lat_scanin => [:mbist_run_lat, :scan_in]
  port :siclk => [:mbist_run_lat, :siclk]
  port :soclk => [:mbist_run_lat, :soclk]
  port [:mbist_run_lat, :dout] => :mbist_run
  port [:mbist_run_lat, :scan_out] => :mbist_run_lat_scanout

  instance :mbist_tsa0_write_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbi_tsa0_write_en => [:mbist_tsa0_write_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa0_write_lat, :l1clk]
  port :mbist_tsa0_write_lat_scanin => [:mbist_tsa0_write_lat, :scan_in]
  port :siclk => [:mbist_tsa0_write_lat, :siclk]
  port :soclk => [:mbist_tsa0_write_lat, :soclk]
  port [:mbist_tsa0_write_lat, :dout] => :mbist_tsa0_wr_en
  port [:mbist_tsa0_write_lat, :scan_out] => :mbist_tsa0_write_lat_scanout

  instance :mbist_tsa1_write_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbi_tsa1_write_en => [:mbist_tsa1_write_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa1_write_lat, :l1clk]
  port :mbist_tsa1_write_lat_scanin => [:mbist_tsa1_write_lat, :scan_in]
  port :siclk => [:mbist_tsa1_write_lat, :siclk]
  port :soclk => [:mbist_tsa1_write_lat, :soclk]
  port [:mbist_tsa1_write_lat, :dout] => :mbist_tsa1_wr_en
  port [:mbist_tsa1_write_lat, :scan_out] => :mbist_tsa1_write_lat_scanout

  instance :mbist_tca_write_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbi_tca_write_en => [:mbist_tca_write_lat, :din]
  port :l1clk_pm2 => [:mbist_tca_write_lat, :l1clk]
  port :mbist_tca_write_lat_scanin => [:mbist_tca_write_lat, :scan_in]
  port :siclk => [:mbist_tca_write_lat, :siclk]
  port :soclk => [:mbist_tca_write_lat, :soclk]
  port [:mbist_tca_write_lat, :dout] => :mbist_tca_wr_en
  port [:mbist_tca_write_lat, :scan_out] => :mbist_tca_write_lat_scanout

  instance :mbist_addr_lat, TluAsiCtlMsffCtlMacroWidth5
  port :mbi_addr => [:mbist_addr_lat, :din]
  port :l1clk_pm2 => [:mbist_addr_lat, :l1clk]
  port :mbist_addr_lat_scanin => [:mbist_addr_lat, :scan_in]
  port :siclk => [:mbist_addr_lat, :siclk]
  port :soclk => [:mbist_addr_lat, :soclk]
  port [:mbist_addr_lat, :dout] => :mbist_addr_lat_dout
  port [:mbist_addr_lat, :scan_out] => :mbist_addr_lat_scanout

  instance :mbist_tsa0_read_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbi_tsa0_read_en => [:mbist_tsa0_read_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa0_read_lat, :l1clk]
  port :mbist_tsa0_read_lat_scanin => [:mbist_tsa0_read_lat, :scan_in]
  port :siclk => [:mbist_tsa0_read_lat, :siclk]
  port :soclk => [:mbist_tsa0_read_lat, :soclk]
  port [:mbist_tsa0_read_lat, :dout] => :mbist_tsa0_rd_en
  port [:mbist_tsa0_read_lat, :scan_out] => :mbist_tsa0_read_lat_scanout

  instance :mbist_tsa1_read_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbi_tsa1_read_en => [:mbist_tsa1_read_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa1_read_lat, :l1clk]
  port :mbist_tsa1_read_lat_scanin => [:mbist_tsa1_read_lat, :scan_in]
  port :siclk => [:mbist_tsa1_read_lat, :siclk]
  port :soclk => [:mbist_tsa1_read_lat, :soclk]
  port [:mbist_tsa1_read_lat, :dout] => :mbist_tsa1_rd_en
  port [:mbist_tsa1_read_lat, :scan_out] => :mbist_tsa1_read_lat_scanout

  instance :mbist_tca_read_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbi_tca_read_en => [:mbist_tca_read_lat, :din]
  port :l1clk_pm2 => [:mbist_tca_read_lat, :l1clk]
  port :mbist_tca_read_lat_scanin => [:mbist_tca_read_lat, :scan_in]
  port :siclk => [:mbist_tca_read_lat, :siclk]
  port :soclk => [:mbist_tca_read_lat, :soclk]
  port [:mbist_tca_read_lat, :dout] => :mbist_tca_rd_en
  port [:mbist_tca_read_lat, :scan_out] => :mbist_tca_read_lat_scanout

  instance :mbist_cmpsel_lat, TluAsiCtlMsffCtlMacroWidth4
  port :mbi_tlu_cmpsel => [:mbist_cmpsel_lat, :din]
  port :l1clk_pm2 => [:mbist_cmpsel_lat, :l1clk]
  port :mbist_cmpsel_lat_scanin => [:mbist_cmpsel_lat, :scan_in]
  port :siclk => [:mbist_cmpsel_lat, :siclk]
  port :soclk => [:mbist_cmpsel_lat, :soclk]
  port [:mbist_cmpsel_lat, :dout] => :mbist_cmpsel_lat_dout
  port [:mbist_cmpsel_lat, :scan_out] => :mbist_cmpsel_lat_scanout

  instance :mbist_addr_2_lat, TluAsiCtlMsffCtlMacroWidth5
  port :mbist_addr => [:mbist_addr_2_lat, :din]
  port :l1clk_pm2 => [:mbist_addr_2_lat, :l1clk]
  port :mbist_addr_2_lat_scanin => [:mbist_addr_2_lat, :scan_in]
  port :siclk => [:mbist_addr_2_lat, :siclk]
  port :soclk => [:mbist_addr_2_lat, :soclk]
  port [:mbist_addr_2_lat, :dout] => :mbist_addr_2_lat_dout
  port [:mbist_addr_2_lat, :scan_out] => :mbist_addr_2_lat_scanout

  instance :mbist_tsa0_read_2_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tsa0_rd_en => [:mbist_tsa0_read_2_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa0_read_2_lat, :l1clk]
  port :mbist_tsa0_read_2_lat_scanin => [:mbist_tsa0_read_2_lat, :scan_in]
  port :siclk => [:mbist_tsa0_read_2_lat, :siclk]
  port :soclk => [:mbist_tsa0_read_2_lat, :soclk]
  port [:mbist_tsa0_read_2_lat, :dout] => :mbist_tsa0_rd_en_2
  port [:mbist_tsa0_read_2_lat, :scan_out] => :mbist_tsa0_read_2_lat_scanout

  instance :mbist_tsa1_read_2_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tsa1_rd_en => [:mbist_tsa1_read_2_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa1_read_2_lat, :l1clk]
  port :mbist_tsa1_read_2_lat_scanin => [:mbist_tsa1_read_2_lat, :scan_in]
  port :siclk => [:mbist_tsa1_read_2_lat, :siclk]
  port :soclk => [:mbist_tsa1_read_2_lat, :soclk]
  port [:mbist_tsa1_read_2_lat, :dout] => :mbist_tsa1_rd_en_2
  port [:mbist_tsa1_read_2_lat, :scan_out] => :mbist_tsa1_read_2_lat_scanout

  instance :mbist_tca_read_2_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tca_rd_en => [:mbist_tca_read_2_lat, :din]
  port :l1clk_pm2 => [:mbist_tca_read_2_lat, :l1clk]
  port :mbist_tca_read_2_lat_scanin => [:mbist_tca_read_2_lat, :scan_in]
  port :siclk => [:mbist_tca_read_2_lat, :siclk]
  port :soclk => [:mbist_tca_read_2_lat, :soclk]
  port [:mbist_tca_read_2_lat, :dout] => :mbist_tca_rd_en_2
  port [:mbist_tca_read_2_lat, :scan_out] => :mbist_tca_read_2_lat_scanout

  instance :mbist_cmpsel_2_lat, TluAsiCtlMsffCtlMacroWidth4
  port :mbist_cmpsel => [:mbist_cmpsel_2_lat, :din]
  port :l1clk_pm2 => [:mbist_cmpsel_2_lat, :l1clk]
  port :mbist_cmpsel_2_lat_scanin => [:mbist_cmpsel_2_lat, :scan_in]
  port :siclk => [:mbist_cmpsel_2_lat, :siclk]
  port :soclk => [:mbist_cmpsel_2_lat, :soclk]
  port [:mbist_cmpsel_2_lat, :dout] => :mbist_cmpsel_2_lat_dout
  port [:mbist_cmpsel_2_lat, :scan_out] => :mbist_cmpsel_2_lat_scanout

  instance :mbist_wdata_2_lat, TluAsiCtlMsffCtlMacroWidth8
  port :mbist_wdata => [:mbist_wdata_2_lat, :din]
  port :l1clk_pm2 => [:mbist_wdata_2_lat, :l1clk]
  port :mbist_wdata_2_lat_scanin => [:mbist_wdata_2_lat, :scan_in]
  port :siclk => [:mbist_wdata_2_lat, :siclk]
  port :soclk => [:mbist_wdata_2_lat, :soclk]
  port [:mbist_wdata_2_lat, :dout] => :mbist_wdata_2_lat_dout
  port [:mbist_wdata_2_lat, :scan_out] => :mbist_wdata_2_lat_scanout

  instance :mbist_tsa0_read_3_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tsa0_rd_en_2 => [:mbist_tsa0_read_3_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa0_read_3_lat, :l1clk]
  port :mbist_tsa0_read_3_lat_scanin => [:mbist_tsa0_read_3_lat, :scan_in]
  port :siclk => [:mbist_tsa0_read_3_lat, :siclk]
  port :soclk => [:mbist_tsa0_read_3_lat, :soclk]
  port [:mbist_tsa0_read_3_lat, :dout] => :mbist_tsa0_rd_en_3
  port [:mbist_tsa0_read_3_lat, :scan_out] => :mbist_tsa0_read_3_lat_scanout

  instance :mbist_tsa1_read_3_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tsa1_rd_en_2 => [:mbist_tsa1_read_3_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa1_read_3_lat, :l1clk]
  port :mbist_tsa1_read_3_lat_scanin => [:mbist_tsa1_read_3_lat, :scan_in]
  port :siclk => [:mbist_tsa1_read_3_lat, :siclk]
  port :soclk => [:mbist_tsa1_read_3_lat, :soclk]
  port [:mbist_tsa1_read_3_lat, :dout] => :mbist_tsa1_rd_en_3
  port [:mbist_tsa1_read_3_lat, :scan_out] => :mbist_tsa1_read_3_lat_scanout

  instance :mbist_tca_read_3_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tca_rd_en_2 => [:mbist_tca_read_3_lat, :din]
  port :l1clk_pm2 => [:mbist_tca_read_3_lat, :l1clk]
  port :mbist_tca_read_3_lat_scanin => [:mbist_tca_read_3_lat, :scan_in]
  port :siclk => [:mbist_tca_read_3_lat, :siclk]
  port :soclk => [:mbist_tca_read_3_lat, :soclk]
  port [:mbist_tca_read_3_lat, :dout] => :mbist_tca_rd_en_3
  port [:mbist_tca_read_3_lat, :scan_out] => :mbist_tca_read_3_lat_scanout

  instance :mbist_wdata_3_lat, TluAsiCtlMsffCtlMacroWidth8
  port :mbist_wdata_2 => [:mbist_wdata_3_lat, :din]
  port :l1clk_pm2 => [:mbist_wdata_3_lat, :l1clk]
  port :mbist_wdata_3_lat_scanin => [:mbist_wdata_3_lat, :scan_in]
  port :siclk => [:mbist_wdata_3_lat, :siclk]
  port :soclk => [:mbist_wdata_3_lat, :soclk]
  port [:mbist_wdata_3_lat, :dout] => :mbist_wdata_3_lat_dout
  port [:mbist_wdata_3_lat, :scan_out] => :mbist_wdata_3_lat_scanout

  instance :mbist_tsa0_read_4_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tsa0_rd_en_3 => [:mbist_tsa0_read_4_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa0_read_4_lat, :l1clk]
  port :mbist_tsa0_read_4_lat_scanin => [:mbist_tsa0_read_4_lat, :scan_in]
  port :siclk => [:mbist_tsa0_read_4_lat, :siclk]
  port :soclk => [:mbist_tsa0_read_4_lat, :soclk]
  port [:mbist_tsa0_read_4_lat, :dout] => :mbist_tsa0_rd_en_4
  port [:mbist_tsa0_read_4_lat, :scan_out] => :mbist_tsa0_read_4_lat_scanout

  instance :mbist_tsa1_read_4_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbist_tsa1_rd_en_3 => [:mbist_tsa1_read_4_lat, :din]
  port :l1clk_pm2 => [:mbist_tsa1_read_4_lat, :l1clk]
  port :mbist_tsa1_read_4_lat_scanin => [:mbist_tsa1_read_4_lat, :scan_in]
  port :siclk => [:mbist_tsa1_read_4_lat, :siclk]
  port :soclk => [:mbist_tsa1_read_4_lat, :soclk]
  port [:mbist_tsa1_read_4_lat, :dout] => :mbist_tsa1_rd_en_4
  port [:mbist_tsa1_read_4_lat, :scan_out] => :mbist_tsa1_read_4_lat_scanout

  instance :compare_data_lat, TluAsiCtlMsffCtlMacroWidth8
  port :compare_data_in => [:compare_data_lat, :din]
  port :l1clk_pm2 => [:compare_data_lat, :l1clk]
  port :compare_data_lat_scanin => [:compare_data_lat, :scan_in]
  port :siclk => [:compare_data_lat, :siclk]
  port :soclk => [:compare_data_lat, :soclk]
  port [:compare_data_lat, :dout] => :compare_data_lat_dout
  port [:compare_data_lat, :scan_out] => :compare_data_lat_scanout

  instance :tsa0_fail_lat, TluAsiCtlMsffCtlMacroWidth1
  port :tsa0_fail_in => [:tsa0_fail_lat, :din]
  port :l1clk_pm2 => [:tsa0_fail_lat, :l1clk]
  port :tsa0_fail_lat_scanin => [:tsa0_fail_lat, :scan_in]
  port :siclk => [:tsa0_fail_lat, :siclk]
  port :soclk => [:tsa0_fail_lat, :soclk]
  port [:tsa0_fail_lat, :dout] => :tsa0_fail
  port [:tsa0_fail_lat, :scan_out] => :tsa0_fail_lat_scanout

  instance :tsa1_fail_lat, TluAsiCtlMsffCtlMacroWidth1
  port :tsa1_fail_in => [:tsa1_fail_lat, :din]
  port :l1clk_pm2 => [:tsa1_fail_lat, :l1clk]
  port :tsa1_fail_lat_scanin => [:tsa1_fail_lat, :scan_in]
  port :siclk => [:tsa1_fail_lat, :siclk]
  port :soclk => [:tsa1_fail_lat, :soclk]
  port [:tsa1_fail_lat, :dout] => :tsa1_fail
  port [:tsa1_fail_lat, :scan_out] => :tsa1_fail_lat_scanout

  instance :tca_fail_lat, TluAsiCtlMsffCtlMacroWidth1
  port :tca_fail_in => [:tca_fail_lat, :din]
  port :l1clk_pm2 => [:tca_fail_lat, :l1clk]
  port :tca_fail_lat_scanin => [:tca_fail_lat, :scan_in]
  port :siclk => [:tca_fail_lat, :siclk]
  port :soclk => [:tca_fail_lat, :soclk]
  port [:tca_fail_lat, :dout] => :tca_fail
  port [:tca_fail_lat, :scan_out] => :tca_fail_lat_scanout

  instance :compare_lat, TluAsiCtlMsffCtlMacroWidth1
  port :mbd_compare => [:compare_lat, :din]
  port :l1clk_pm2 => [:compare_lat, :l1clk]
  port :compare_lat_scanin => [:compare_lat, :scan_in]
  port :siclk => [:compare_lat, :siclk]
  port :soclk => [:compare_lat, :soclk]
  port [:compare_lat, :dout] => :compare
  port [:compare_lat, :scan_out] => :compare_lat_scanout

  instance :preempt_trap_lat, TluAsiCtlMsffCtlMacroWidth4
  port :preempt_trap_lat_din => [:preempt_trap_lat, :din]
  port :l1clk => [:preempt_trap_lat, :l1clk]
  port :preempt_trap_lat_scanin => [:preempt_trap_lat, :scan_in]
  port :siclk => [:preempt_trap_lat, :siclk]
  port :soclk => [:preempt_trap_lat, :soclk]
  port [:preempt_trap_lat, :dout] => :preempt_trap_lat_dout
  port [:preempt_trap_lat, :scan_out] => :preempt_trap_lat_scanout

  instance :clfesr_lat, TluAsiCtlMsffCtlMacroWidth16
  port :clfesr_lat_din => [:clfesr_lat, :din]
  port :l1clk => [:clfesr_lat, :l1clk]
  port :clfesr_lat_wmr_scanin => [:clfesr_lat, :scan_in]
  port :spc_aclk_wmr => [:clfesr_lat, :siclk]
  port :soclk => [:clfesr_lat, :soclk]
  port [:clfesr_lat, :dout] => :clfesr_lat_dout
  port [:clfesr_lat, :scan_out] => :clfesr_lat_wmr_scanout

  instance :rng_stg1_data, TluAsiCtlMsffCtlMacroWidth64
  port :data_1_in => [:rng_stg1_data, :din]
  port :l1clk_pm1 => [:rng_stg1_data, :l1clk]
  port :rng_stg1_data_scanin => [:rng_stg1_data, :scan_in]
  port :siclk => [:rng_stg1_data, :siclk]
  port :soclk => [:rng_stg1_data, :soclk]
  port [:rng_stg1_data, :dout] => :rng_stg1_data_dout
  port [:rng_stg1_data, :scan_out] => :rng_stg1_data_scanout

  instance :ctl_1_lat, TluAsiCtlMsffCtlMacroWidth1
  port :ctl_1_lat_din => [:ctl_1_lat, :din]
  port :l1clk_pm1 => [:ctl_1_lat, :l1clk]
  port :ctl_1_lat_scanin => [:ctl_1_lat, :scan_in]
  port :siclk => [:ctl_1_lat, :siclk]
  port :soclk => [:ctl_1_lat, :soclk]
  port [:ctl_1_lat, :dout] => :ctl_1
  port [:ctl_1_lat, :scan_out] => :ctl_1_lat_scanout

  instance :hpstatehpriv_lat, TluAsiCtlMsffCtlMacroWidth8
  port :tsd_hpstate_hpriv => [:hpstatehpriv_lat, :din]
  port :l1clk => [:hpstatehpriv_lat, :l1clk]
  port :hpstatehpriv_lat_scanin => [:hpstatehpriv_lat, :scan_in]
  port :siclk => [:hpstatehpriv_lat, :siclk]
  port :soclk => [:hpstatehpriv_lat, :soclk]
  port [:hpstatehpriv_lat, :dout] => :hpstatehpriv_lat_dout
  port [:hpstatehpriv_lat, :scan_out] => :hpstatehpriv_lat_scanout

  instance :pstatepriv_lat, TluAsiCtlMsffCtlMacroWidth8
  port :tsd_pstate_priv => [:pstatepriv_lat, :din]
  port :l1clk => [:pstatepriv_lat, :l1clk]
  port :pstatepriv_lat_scanin => [:pstatepriv_lat, :scan_in]
  port :siclk => [:pstatepriv_lat, :siclk]
  port :soclk => [:pstatepriv_lat, :soclk]
  port [:pstatepriv_lat, :dout] => :pstatepriv_lat_dout
  port [:pstatepriv_lat, :scan_out] => :pstatepriv_lat_scanout

  instance :stg2_data_lat, TluAsiCtlMsffCtlMacroWidth64
  port :data_2_in => [:stg2_data_lat, :din]
  port :l1clk_pm1 => [:stg2_data_lat, :l1clk]
  port :stg2_data_lat_scanin => [:stg2_data_lat, :scan_in]
  port :siclk => [:stg2_data_lat, :siclk]
  port :soclk => [:stg2_data_lat, :soclk]
  port [:stg2_data_lat, :dout] => :stg2_data_lat_dout
  port [:stg2_data_lat, :scan_out] => :stg2_data_lat_scanout

  instance :stg2_ctl_lat, TluAsiCtlMsffCtlMacroWidth72
  port :stg2_ctl_lat_din => [:stg2_ctl_lat, :din]
  port :l1clk_pm1 => [:stg2_ctl_lat, :l1clk]
  port :stg2_ctl_lat_scanin => [:stg2_ctl_lat, :scan_in]
  port :siclk => [:stg2_ctl_lat, :siclk]
  port :soclk => [:stg2_ctl_lat, :soclk]
  port [:stg2_ctl_lat, :dout] => :stg2_ctl_lat_dout
  port [:stg2_ctl_lat, :scan_out] => :stg2_ctl_lat_scanout

  instance :wr_tid_dec_lat, TluAsiCtlMsffCtlMacroWidth8
  port :rd_tid_dec => [:wr_tid_dec_lat, :din]
  port :l1clk_pm1 => [:wr_tid_dec_lat, :l1clk]
  port :wr_tid_dec_lat_scanin => [:wr_tid_dec_lat, :scan_in]
  port :siclk => [:wr_tid_dec_lat, :siclk]
  port :soclk => [:wr_tid_dec_lat, :soclk]
  port [:wr_tid_dec_lat, :dout] => :wr_tid_dec_lat_dout
  port [:wr_tid_dec_lat, :scan_out] => :wr_tid_dec_lat_scanout

  instance :irl_any_cleared_lat, TluAsiCtlMsffCtlMacroWidth1
  port :irl_any_cleared_in => [:irl_any_cleared_lat, :din]
  port :l1clk_pm1 => [:irl_any_cleared_lat, :l1clk]
  port :irl_any_cleared_lat_scanin => [:irl_any_cleared_lat, :scan_in]
  port :siclk => [:irl_any_cleared_lat, :siclk]
  port :soclk => [:irl_any_cleared_lat, :soclk]
  port [:irl_any_cleared_lat, :dout] => :irl_any_cleared
  port [:irl_any_cleared_lat, :scan_out] => :irl_any_cleared_lat_scanout

  instance :tick_npt_inv_lat, TluAsiCtlMsffCtlMacroWidth8
  port :tick_npt_in_ => [:tick_npt_inv_lat, :din]
  port :l1clk_pm1 => [:tick_npt_inv_lat, :l1clk]
  port :tick_npt_inv_lat_scanin => [:tick_npt_inv_lat, :scan_in]
  port :siclk => [:tick_npt_inv_lat, :siclk]
  port :soclk => [:tick_npt_inv_lat, :soclk]
  port [:tick_npt_inv_lat, :dout] => :tick_npt_inv_lat_dout
  port [:tick_npt_inv_lat, :scan_out] => :tick_npt_inv_lat_scanout

  instance :tick_npt_3_inv_lat, TluAsiCtlMsffCtlMacroWidth1
  port :tick_npt_2_ => [:tick_npt_3_inv_lat, :din]
  port :l1clk_pm1 => [:tick_npt_3_inv_lat, :l1clk]
  port :tick_npt_3_inv_lat_scanin => [:tick_npt_3_inv_lat, :scan_in]
  port :siclk => [:tick_npt_3_inv_lat, :siclk]
  port :soclk => [:tick_npt_3_inv_lat, :soclk]
  port [:tick_npt_3_inv_lat, :dout] => :tick_npt_3_
  port [:tick_npt_3_inv_lat, :scan_out] => :tick_npt_3_inv_lat_scanout

  instance :decr_lat, TluAsiCtlMsffCtlMacroWidth18
  port :decr_reg_in => [:decr_lat, :din]
  port :l1clk_pm1 => [:decr_lat, :l1clk]
  port :decr_lat_scanin => [:decr_lat, :scan_in]
  port :siclk => [:decr_lat, :siclk]
  port :soclk => [:decr_lat, :soclk]
  port [:decr_lat, :dout] => :decr_lat_dout
  port [:decr_lat, :scan_out] => :decr_lat_scanout

  instance :rng_stg3, TluAsiCtlMsffCtlMacroWidth65
  port :data_3_in => [:rng_stg3, :din]
  port :l1clk_pm1 => [:rng_stg3, :l1clk]
  port :rng_stg3_scanin => [:rng_stg3, :scan_in]
  port :siclk => [:rng_stg3, :siclk]
  port :soclk => [:rng_stg3, :soclk]
  port [:rng_stg3, :dout] => :rng_stg3_dout
  port [:rng_stg3, :scan_out] => :rng_stg3_scanout

  instance :tsa_wr_lat, TluAsiCtlMsffCtlMacroWidth23
  port :tsa_wr_lat_din => [:tsa_wr_lat, :din]
  port :l1clk_pm1 => [:tsa_wr_lat, :l1clk]
  port :tsa_wr_lat_scanin => [:tsa_wr_lat, :scan_in]
  port :siclk => [:tsa_wr_lat, :siclk]
  port :soclk => [:tsa_wr_lat, :soclk]
  port [:tsa_wr_lat, :dout] => :tsa_wr_lat_dout
  port [:tsa_wr_lat, :scan_out] => :tsa_wr_lat_scanout

  instance :ecc_lat, TluAsiCtlMsffCtlMacroWidth2
  port :ecc_lat_din => [:ecc_lat, :din]
  port :l1clk_pm1 => [:ecc_lat, :l1clk]
  port :ecc_lat_scanin => [:ecc_lat, :scan_in]
  port :siclk => [:ecc_lat, :siclk]
  port :soclk => [:ecc_lat, :soclk]
  port [:ecc_lat, :dout] => :ecc_lat_dout
  port [:ecc_lat, :scan_out] => :ecc_lat_scanout

  instance :tca_rd_addr_2_lat, TluAsiCtlMsffCtlMacroWidth2
  port :tca_rd_addr => [:tca_rd_addr_2_lat, :din]
  port :l1clk_pm1 => [:tca_rd_addr_2_lat, :l1clk]
  port :tca_rd_addr_2_lat_scanin => [:tca_rd_addr_2_lat, :scan_in]
  port :siclk => [:tca_rd_addr_2_lat, :siclk]
  port :soclk => [:tca_rd_addr_2_lat, :soclk]
  port [:tca_rd_addr_2_lat, :dout] => :tca_rd_addr_2_lat_dout
  port [:tca_rd_addr_2_lat, :scan_out] => :tca_rd_addr_2_lat_scanout

  instance :tca_rd_addr_3_lat, TluAsiCtlMsffCtlMacroWidth2
  port :tca_rd_addr_2 => [:tca_rd_addr_3_lat, :din]
  port :l1clk_pm1 => [:tca_rd_addr_3_lat, :l1clk]
  port :tca_rd_addr_3_lat_scanin => [:tca_rd_addr_3_lat, :scan_in]
  port :siclk => [:tca_rd_addr_3_lat, :siclk]
  port :soclk => [:tca_rd_addr_3_lat, :soclk]
  port [:tca_rd_addr_3_lat, :dout] => :tca_rd_addr_3_lat_dout
  port [:tca_rd_addr_3_lat, :scan_out] => :tca_rd_addr_3_lat_scanout

  instance :tca_rd_addr_4_lat, TluAsiCtlMsffCtlMacroWidth2
  port :tca_rd_addr_3 => [:tca_rd_addr_4_lat, :din]
  port :l1clk_pm1 => [:tca_rd_addr_4_lat, :l1clk]
  port :tca_rd_addr_4_lat_scanin => [:tca_rd_addr_4_lat, :scan_in]
  port :siclk => [:tca_rd_addr_4_lat, :siclk]
  port :soclk => [:tca_rd_addr_4_lat, :soclk]
  port [:tca_rd_addr_4_lat, :dout] => :tca_rd_addr_4_lat_dout
  port [:tca_rd_addr_4_lat, :scan_out] => :tca_rd_addr_4_lat_scanout

  instance :rng_stg4, TluAsiCtlMsffCtlMacroWidth65
  port :data_4_in => [:rng_stg4, :din]
  port :l1clk_pm1 => [:rng_stg4, :l1clk]
  port :rng_stg4_scanin => [:rng_stg4, :scan_in]
  port :siclk => [:rng_stg4, :siclk]
  port :soclk => [:rng_stg4, :soclk]
  port [:rng_stg4, :dout] => :rng_stg4_dout
  port [:rng_stg4, :scan_out] => :rng_stg4_scanout

  instance :error_4_lat, TluAsiCtlMsffCtlMacroWidth1
  port :error_4_in => [:error_4_lat, :din]
  port :l1clk => [:error_4_lat, :l1clk]
  port :error_4_lat_scanin => [:error_4_lat, :scan_in]
  port :siclk => [:error_4_lat, :siclk]
  port :soclk => [:error_4_lat, :soclk]
  port [:error_4_lat, :dout] => :error_4
  port [:error_4_lat, :scan_out] => :error_4_lat_scanout

  instance :check_qr_exc_lat, TluAsiCtlMsffCtlMacroWidth4
  port :check_qr_exc_in => [:check_qr_exc_lat, :din]
  port :l1clk_pm1 => [:check_qr_exc_lat, :l1clk]
  port :check_qr_exc_lat_scanin => [:check_qr_exc_lat, :scan_in]
  port :siclk => [:check_qr_exc_lat, :siclk]
  port :soclk => [:check_qr_exc_lat, :soclk]
  port [:check_qr_exc_lat, :dout] => :check_qr_exc_lat_dout
  port [:check_qr_exc_lat, :scan_out] => :check_qr_exc_lat_scanout

  instance :error_inject_lat, TluAsiCtlMsffCtlMacroWidth11
  port :error_inject_lat_din => [:error_inject_lat, :din]
  port :l1clk => [:error_inject_lat, :l1clk]
  port :error_inject_lat_scanin => [:error_inject_lat, :scan_in]
  port :siclk => [:error_inject_lat, :siclk]
  port :soclk => [:error_inject_lat, :soclk]
  port [:error_inject_lat, :dout] => :error_inject_lat_dout
  port [:error_inject_lat, :scan_out] => :error_inject_lat_scanout

  instance :spec_enable_lat, TluAsiCtlMsffCtlMacroWidth8
  port :spec_enable_in => [:spec_enable_lat, :din]
  port :l1clk => [:spec_enable_lat, :l1clk]
  port :spec_enable_lat_scanin => [:spec_enable_lat, :scan_in]
  port :siclk => [:spec_enable_lat, :siclk]
  port :soclk => [:spec_enable_lat, :soclk]
  port [:spec_enable_lat, :dout] => :spec_enable_lat_dout
  port [:spec_enable_lat, :scan_out] => :spec_enable_lat_scanout

  instance :immu_enable_lat, TluAsiCtlMsffCtlMacroWidth8
  port :immu_enable_in => [:immu_enable_lat, :din]
  port :l1clk => [:immu_enable_lat, :l1clk]
  port :immu_enable_lat_scanin => [:immu_enable_lat, :scan_in]
  port :siclk => [:immu_enable_lat, :siclk]
  port :soclk => [:immu_enable_lat, :soclk]
  port [:immu_enable_lat, :dout] => :immu_enable_lat_dout
  port [:immu_enable_lat, :scan_out] => :immu_enable_lat_scanout

  instance :spare_8_0_lat, TluAsiCtlMsffCtlMacroScanreverse1Width9
  port :spare_8_0_lat_din => [:spare_8_0_lat, :din]
  port :l1clk => [:spare_8_0_lat, :l1clk]
  port :spares_scanin => [:spare_8_0_lat, :scan_in]
  port :siclk => [:spare_8_0_lat, :siclk]
  port :soclk => [:spare_8_0_lat, :soclk]
  port [:spare_8_0_lat, :dout] => :spare_8_0_lat_dout
  port [:spare_8_0_lat, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    stg1_en_in <= lsu_asi_clken
    asi_stg1_en <= stg1_en
    stg2_en_in <= (((lsu_rngf_cdbus[64] & lsu_rngf_cdbus[63]) | ((~lsu_rngf_cdbus[64]) & stg2_en)) | (~pmen))
    stg4_en <= ((pstg4_en | mmu_asi_read) | data_4[64])
    pm1_en <= ((((stg1_en | stg2_en) | stg3_en) | stg4_en) | mbist_run)
    pm2_en <= (mbist_run | (~pmen))
    asi_mbist_run <= mbist_run
    mbist_wdata <= data_1[7..0]
    asi_mbist_ecc_in <= (mbist_wdata & mbist_run.replicate(8))
    asi_mbist_tsa_ecc_in <= (mbist_wdata_2 & mbist_run.replicate(8))
    asi_mbist_addr <= mbist_addr
    asi_mbist_tsa_rd_en <= (mbist_run.replicate(2) & cat(mbist_tsa1_rd_en_2, mbist_tsa0_rd_en_2))
    asi_mbist_tsa_wr_en <= (mbist_run.replicate(2) & cat(mbist_tsa1_wr_en, mbist_tsa0_wr_en))
    asi_mbist_cmpsel <= mbist_cmpsel_2
    _asi_mbist_tel_en_1 = (((((rd_tsa_pc_2 | rd_tsa_nopc_2) | rd_tsa_ecc_2) | rd_tsa_pc_3) | rd_tsa_nopc_3) | rd_tsa_ecc_3)
    asi_mbist_tel_en <= (cat(mbist_tsa1_rd_en_3, mbist_tsa0_rd_en_3) | (_asi_mbist_tel_en_1 | ((wr_tsa_2 | wr_tsa_3) | (~pmen))).replicate(2))
    compare_data_in <= ((mbist_wdata_2 & (~mbist_tsa_3).replicate(8)) | (mbist_wdata_3 & mbist_tsa_3.replicate(8)))
    asi_mbd_compare_data <= compare_data
    mbist_tsa_3 <= (mbist_tsa0_rd_en_3 | mbist_tsa1_rd_en_3)
    asi_mbd_sel_tsd0 <= mbist_tsa0_rd_en_4
    asi_mbd_sel_tsd1 <= mbist_tsa1_rd_en_4
    asi_mbd_sel_tic <= mbist_tca_rd_en_3
    tsa0_fail_in <= mbist_tsa0_rd_en_4
    tsa1_fail_in <= mbist_tsa1_rd_en_4
    tca_fail_in <= mbist_tca_rd_en_3
    tlu_mbi_tsa0_fail <= (tsa0_fail & (~compare))
    tlu_mbi_tsa1_fail <= (tsa1_fail & (~compare))
    tlu_mbi_tca_fail <= (tca_fail & (~compare))
    ctl_0 <= lsu_rngf_cdbus[64]
    data_0 <= lsu_rngf_cdbus[63..48]
    data_0_59_unused <= data_0[11]
    data_0_57_unused <= data_0[9]
    data_0_56_unused <= data_0[8]
    asi_0 <= (((ctl_0 & data_0[15]) & (~data_0[14])) & (data_0[13..12] == lit(0, width: 2)))
    pr_0 <= ((((ctl_0 & data_0[15]) & (~data_0[14])) & data_0[13]) & (~data_0[12]))
    hpr_0 <= (((ctl_0 & data_0[15]) & (~data_0[14])) & (data_0[13..12] == lit(3, width: 2)))
    pr_tstack_0 <= (pr_0 & (data_0[4..2] == lit(0, width: 3)))
    wr_gl_0 <= ((pr_0 & data_0[4]) & (~data_0[11]))
    htstate_0 <= (((hpr_0 & (~data_0[2])) & (~data_0[1])) & data_0[0])
    asi_25_0 <= (asi_0 & (data_0[7..0] == lit(37, width: 8)))
    tsa_diag_0 <= (asi_0 & (data_0[7..0] == lit(91, width: 8)))
    _preempt_done_retry_in_2 = (((((pr_tstack_0 | wr_gl_0) | htstate_0) | asi_25_0) | tsa_diag_0).replicate(2) & cat(data_0[10], (~data_0[10])))
    preempt_done_retry_in <= (_preempt_done_retry_in_2 | mbist_run.replicate(2))
    preempt_trap_in <= (wr_gl_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_preempt_trap <= preempt_trap
    asi_preempt_done_retry <= preempt_done_retry
    sel_lsu <= ((~rd_clesr) & (~rd_clfesr))
    clesr_data <= cat(
      dfd_desr_f[7], dfd_fesr_f[7], dfd_desr_f[6], dfd_fesr_f[6], dfd_desr_f[5], dfd_fesr_f[5],
      dfd_desr_f[4], dfd_fesr_f[4], dfd_desr_f[3], dfd_fesr_f[3], dfd_desr_f[2], dfd_fesr_f[2],
      dfd_desr_f[1], dfd_fesr_f[1], dfd_desr_f[0], dfd_fesr_f[0], lit(0, width: 1).replicate(48)
    )
    _data_1_in_3 = ((mbist_run.replicate(64) & mbi_wdata.replicate(8)) | ((sel_lsu & (~mbist_run)).replicate(64) & lsu_rngf_cdbus[63..0]))
    data_1_in <= ((_data_1_in_3 | ((rd_clesr & (~mbist_run)).replicate(64) & clesr_data)) | ((rd_clfesr & (~mbist_run)).replicate(64) & clfesr_in))
    asi_int_rec_mux_sel_in <= data_1[58..56]
    rd_stage_1 <= (ctl_1 & data_1[59])
    asi_rd_stage_1 <= rd_stage_1
    hpstate_hpriv <= reduce_or((hpstatehpriv & rd_tid_dec))
    pstate_priv <= (reduce_or((pstatepriv & rd_tid_dec)) | hpstate_hpriv)
    asi <= (((ctl_1 & data_1[63]) & (~data_1[62])) & (data_1[61..60] == lit(0, width: 2)))
    asr <= (((ctl_1 & data_1[63]) & (~data_1[62])) & (data_1[61..60] == lit(1, width: 2)))
    pr <= (((ctl_1 & data_1[63]) & (~data_1[62])) & (data_1[61..60] == lit(2, width: 2)))
    hpr <= (((ctl_1 & data_1[63]) & (~data_1[62])) & (data_1[61..60] == lit(3, width: 2)))
    asi_2 <= (((ctl_2 & data_2[63]) & (~data_2[62])) & (data_2[61..60] == lit(0, width: 2)))
    asr_2 <= (((ctl_2 & data_2[63]) & (~data_2[62])) & (data_2[61..60] == lit(1, width: 2)))
    pr_2 <= (((ctl_2 & data_2[63]) & (~data_2[62])) & (data_2[61..60] == lit(2, width: 2)))
    hpr_2 <= (((ctl_2 & data_2[63]) & (~data_2[62])) & (data_2[61..60] == lit(3, width: 2)))
    fast_asi <= ((~data_1[61]) & (~data_1[60]))
    superfast_hpr_2 <= data_2[60]
    mondo_head <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(0, width: 3)))
    rd_mondo_head <= (mondo_head & data_1[59])
    wr_mondo_head <= (mondo_head & (~data_1[59]))
    mondo_tail <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(1, width: 3)))
    rd_mondo_tail <= (mondo_tail & data_1[59])
    wr_mondo_tail <= (mondo_tail & (~data_1[59]))
    device_head <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(2, width: 3)))
    rd_device_head <= (device_head & data_1[59])
    wr_device_head <= (device_head & (~data_1[59]))
    device_tail <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(3, width: 3)))
    rd_device_tail <= (device_tail & data_1[59])
    wr_device_tail <= (device_tail & (~data_1[59]))
    res_err_head <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(4, width: 3)))
    rd_res_err_head <= (res_err_head & data_1[59])
    wr_res_err_head <= (res_err_head & (~data_1[59]))
    res_err_tail <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(5, width: 3)))
    rd_res_err_tail <= (res_err_tail & data_1[59])
    wr_res_err_tail <= (res_err_tail & (~data_1[59]))
    nonres_err_head <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(6, width: 3)))
    rd_nonres_err_head <= (nonres_err_head & data_1[59])
    wr_nonres_err_head <= (nonres_err_head & (~data_1[59]))
    nonres_err_tail <= ((asi & (data_1[55..48] == lit(37, width: 8))) & (data_1[5..3] == lit(7, width: 3)))
    rd_nonres_err_tail <= (nonres_err_tail & data_1[59])
    wr_nonres_err_tail <= (nonres_err_tail & (~data_1[59]))
    lsu_ctl <= (((asi & (data_1[55..48] == lit(69, width: 8))) & (~data_1[4])) & (~data_1[3]))
    wr_lsu_ctl <= (lsu_ctl & (~data_1[59]))
    decr <= (((asi & (data_1[55..48] == lit(69, width: 8))) & (~data_1[4])) & data_1[3])
    rd_decr <= (decr & data_1[59])
    wr_decr <= (decr & (~data_1[59]))
    esr <= (asi & (data_1[55..48] == lit(76, width: 8)))
    desr <= (esr & (data_1[5..3] == lit(0, width: 3)))
    rd_desr <= (desr & data_1[59])
    fesr <= (esr & (data_1[5..3] == lit(1, width: 3)))
    rd_fesr <= (fesr & data_1[59])
    clesr <= (esr & (data_1[5..3] == lit(4, width: 3)))
    rd_clesr <= (clesr & data_1[59])
    clfesr <= (esr & (data_1[5..3] == lit(5, width: 3)))
    rd_clfesr <= (clfesr & data_1[59])
    cerer <= (esr & (data_1[5..3] == lit(2, width: 3)))
    rd_cerer <= (cerer & data_1[59])
    wr_cerer <= (cerer & (~data_1[59]))
    ceter <= (esr & (data_1[5..3] == lit(3, width: 3)))
    rd_ceter <= (ceter & data_1[59])
    wr_ceter <= (ceter & (~data_1[59]))
    isfsr <= ((asi & (data_1[55..48] == lit(80, width: 8))) & (data_1[5..3] == lit(3, width: 3)))
    rd_isfsr <= (isfsr & data_1[59])
    wr_isfsr <= (isfsr & (~data_1[59]))
    iaw_2 <= ((asi_2 & (data_2[55..48] == lit(80, width: 8))) & (data_2[5..3] == lit(7, width: 3)))
    rd_iaw_2 <= (iaw_2 & data_2[59])
    wr_iaw_2 <= (iaw_2 & (~data_2[59]))
    dsfsr <= ((asi & (data_1[55..48] == lit(88, width: 8))) & (data_1[5..3] == lit(3, width: 3)))
    rd_dsfsr <= (dsfsr & data_1[59])
    wr_dsfsr <= (dsfsr & (~data_1[59]))
    dsfar <= ((asi & (data_1[55..48] == lit(88, width: 8))) & (data_1[5..3] == lit(4, width: 3)))
    rd_dsfar <= (dsfar & data_1[59])
    wr_dsfar <= (dsfar & (~data_1[59]))
    tca_diag <= (asi & (data_1[55..48] == lit(90, width: 8)))
    rd_tca_ecc <= ((tca_diag & (~data_1[5])) & data_1[59])
    rd_tca_data <= ((tca_diag & data_1[5]) & data_1[59])
    tsa_diag <= (asi & (data_1[55..48] == lit(91, width: 8)))
    rd_tsa_ecc <= ((tsa_diag & (~data_1[6])) & data_1[59])
    int_rec <= (asi & (data_1[55..48] == lit(114, width: 8)))
    rd_int_rec <= (int_rec & data_1[59])
    wr_int_rec <= (int_rec & (~data_1[59]))
    inc_vec <= (asi & (data_1[55..48] == lit(116, width: 8)))
    rd_inc_vec <= (inc_vec & data_1[59])
    asireg_2 <= (asr_2 & (data_2[55..48] == lit(3, width: 8)))
    rd_asireg_2 <= (asireg_2 & data_2[59])
    wr_asireg_2 <= (asireg_2 & (~data_2[59]))
    tick <= (((asr | pr) & (data_1[55..48] == lit(4, width: 8))) | (asr & (data_1[55..48] == lit(24, width: 8))))
    rd_tick <= ((tick & data_1[59]) & ((hpstate_hpriv | pstate_priv) | tick_npt_1_))
    priv_action <= ((tick & data_1[59]) & (~((hpstate_hpriv | pstate_priv) | tick_npt_1_)))
    wr_tick <= ((tick & (~data_1[59])) & hpstate_hpriv)
    tick_npt_1_ <= reduce_or((tick_npt_ & rd_tid_dec))
    pc_2 <= (asr_2 & (data_2[55..48] == lit(5, width: 8)))
    rd_pc_2 <= (pc_2 & data_2[59])
    set_softint <= (asr & (data_1[55..48] == lit(20, width: 8)))
    wr_set_softint <= (set_softint & (~data_1[59]))
    clear_softint <= (asr & (data_1[55..48] == lit(21, width: 8)))
    wr_clear_softint <= (clear_softint & (~data_1[59]))
    softint <= (asr & (data_1[55..48] == lit(22, width: 8)))
    rd_softint <= (softint & data_1[59])
    wr_softint <= (softint & (~data_1[59]))
    tick_cmpr <= (asr & (data_1[55..48] == lit(23, width: 8)))
    rd_tick_cmpr <= (tick_cmpr & data_1[59])
    wr_tick_cmpr <= (tick_cmpr & (~data_1[59]))
    stick_cmpr <= (asr & (data_1[55..48] == lit(25, width: 8)))
    rd_stick_cmpr <= ((stick_cmpr & data_1[59]) & pstate_priv)
    wr_stick_cmpr <= ((stick_cmpr & (~data_1[59])) & pstate_priv)
    tpc <= (pr & (data_1[55..48] == lit(0, width: 8)))
    rd_tpc <= (tpc & data_1[59])
    wr_tpc <= (tpc & (~data_1[59]))
    tnpc <= (pr & (data_1[55..48] == lit(1, width: 8)))
    rd_tnpc <= (tnpc & data_1[59])
    wr_tnpc <= (tnpc & (~data_1[59]))
    tstate <= (pr & (data_1[55..48] == lit(2, width: 8)))
    rd_tstate <= (tstate & data_1[59])
    wr_tstate <= (tstate & (~data_1[59]))
    tt <= (pr & (data_1[55..48] == lit(3, width: 8)))
    rd_tt <= (tt & data_1[59])
    wr_tt <= (tt & (~data_1[59]))
    tba_2 <= (pr_2 & (data_2[55..48] == lit(5, width: 8)))
    rd_tba_2 <= (tba_2 & data_2[59])
    wr_tba_2 <= (tba_2 & (~data_2[59]))
    pstate <= (pr & (data_1[55..48] == lit(6, width: 8)))
    wr_pstate <= (pstate & (~data_1[59]))
    pstate_2 <= (pr_2 & (data_2[55..48] == lit(6, width: 8)))
    rd_pstate_2 <= (pstate_2 & data_2[59])
    tl <= (pr & (data_1[55..48] == lit(7, width: 8)))
    rd_tl <= (tl & data_1[59])
    wr_tl <= (tl & (~data_1[59]))
    pil <= (pr & (data_1[55..48] == lit(8, width: 8)))
    rd_pil <= (pil & data_1[59])
    wr_pil <= (pil & (~data_1[59]))
    gl <= (pr & (data_1[55..48] == lit(16, width: 8)))
    rd_gl <= (gl & data_1[59])
    wr_gl <= (gl & (~data_1[59]))
    hpstate <= (hpr & (data_1[55..48] == lit(0, width: 8)))
    wr_hpstate <= (hpstate & (~data_1[59]))
    hpstate_2 <= (hpr_2 & (data_2[55..48] == lit(0, width: 8)))
    rd_hpstate_2 <= (hpstate_2 & data_2[59])
    htstate <= (hpr & (data_1[55..48] == lit(1, width: 8)))
    rd_htstate <= (htstate & data_1[59])
    wr_htstate <= (htstate & (~data_1[59]))
    hintp <= (hpr & (data_1[55..48] == lit(3, width: 8)))
    rd_hintp <= (hintp & data_1[59])
    wr_hintp <= (hintp & (~data_1[59]))
    htba_2 <= (hpr_2 & (data_2[55..48] == lit(5, width: 8)))
    rd_htba_2 <= (htba_2 & data_2[59])
    wr_htba_2 <= (htba_2 & (~data_2[59]))
    hver <= (hpr & (data_1[55..48] == lit(6, width: 8)))
    rd_hver <= (hver & data_1[59])
    rd_halt <= ((hpr & (data_1[55..48] == lit(30, width: 8))) & data_1[59])
    wr_halt <= ((hpr & (data_1[55..48] == lit(30, width: 8))) & (~data_1[59]))
    hstick_cmpr <= (hpr & (data_1[55..48] == lit(31, width: 8)))
    rd_hstick_cmpr <= (hstick_cmpr & data_1[59])
    wr_hstick_cmpr <= (hstick_cmpr & (~data_1[59]))
    fast_tsa_rd_iqr <= (fast_asi & data_1[48])
    fast_rd_tsa_ecc <= (fast_asi & (~data_1[48]))
    fast_tsa_rd_iqr_res_nonres <= (fast_tsa_rd_iqr & data_1[5])
    asi_tsa_rd_iqr_ecc <= (fast_asi | mbist_run)
    asi_tsa_tid <= data_1[57..56]
    _asi_tsa_rd_addr_4 = (((fast_tsa_rd_iqr & (~fast_rd_tsa_ecc)).replicate(3) & lit(6, width: 3)) | ((fast_tsa_rd_iqr_res_nonres & (~fast_rd_tsa_ecc)).replicate(3) & lit(7, width: 3)))
    _asi_tsa_rd_addr_5 = ((~mbist_run).replicate(5) & cat(data_1[57..56], (_asi_tsa_rd_addr_4 | (fast_rd_tsa_ecc.replicate(3) & data_1[5..3]))))
    asi_tsa_rd_addr <= (_asi_tsa_rd_addr_5 | (mbist_run.replicate(5) & mbist_addr_2))
    rd_tca <= ((((rd_tick_cmpr | rd_stick_cmpr) | rd_hstick_cmpr) | rd_tca_ecc) | rd_tca_data)
    wr_tca <= ((wr_tick_cmpr | wr_stick_cmpr) | wr_hstick_cmpr)
    asi_tca_addr <= (((~mbist_run).replicate(5) & tca_addr) | (mbist_run.replicate(5) & mbist_addr))
    asi_tca_addr_valid <= ((rd_tca | wr_tca_2) | mbist_run)
    asi_tca_wr <= ((wr_tca_2 & (~mbist_run)) | (mbist_tca_wr_en & mbist_run))
    rd_tid_dec <= cat(
      ((data_1[58] & data_1[57]) & data_1[56]), ((data_1[58] & data_1[57]) & (~data_1[56])),
      ((data_1[58] & (~data_1[57])) & data_1[56]), ((data_1[58] & (~data_1[57])) & (~data_1[56])),
      (((~data_1[58]) & data_1[57]) & data_1[56]), (((~data_1[58]) & data_1[57]) & (~data_1[56])),
      (((~data_1[58]) & (~data_1[57])) & data_1[56]),
      (((~data_1[58]) & (~data_1[57])) & (~data_1[56]))
    )
    asi_rd_tid <= data_1[58..56]
    _rd_tsa_nopc_6 = ((((((rd_tstate | rd_tt) | rd_htstate) | rd_mondo_head) | rd_mondo_tail) | rd_device_head) | rd_device_tail)
    rd_tsa_nopc <= ((((_rd_tsa_nopc_6 | rd_res_err_head) | rd_res_err_tail) | rd_nonres_err_head) | rd_nonres_err_tail)
    rd_tsa_pc <= (rd_tpc | rd_tnpc)
    _wr_tsa_2_7 = (((((wr_tstate_2 | wr_tt_2) | wr_htstate_2) | wr_mondo_head_2) | wr_mondo_tail_2) | wr_device_head_2)
    _wr_tsa_2_8 = ((((_wr_tsa_2_7 | wr_device_tail_2) | wr_res_err_head_2) | wr_res_err_tail_2) | wr_nonres_err_head_2)
    wr_tsa_2 <= (((_wr_tsa_2_8 | wr_nonres_err_tail_2) | wr_tpc_2) | wr_tnpc_2)
    _wr_tsa_3_9 = (((((wr_tstate_3 | wr_tt_3) | wr_htstate_3) | wr_mondo_head_3) | wr_mondo_tail_3) | wr_device_head_3)
    _wr_tsa_3_10 = ((((_wr_tsa_3_9 | wr_device_tail_3) | wr_res_err_head_3) | wr_res_err_tail_3) | wr_nonres_err_head_3)
    wr_tsa_3 <= (((_wr_tsa_3_10 | wr_nonres_err_tail_3) | wr_tpc_3) | wr_tnpc_3)
    _rd_iqr_reg_2_11 = ((((rd_nonres_err_tail_2 | rd_nonres_err_head_2) | rd_res_err_tail_2) | rd_res_err_head_2) | rd_device_tail_2)
    rd_iqr_reg_2 <= (((_rd_iqr_reg_2_11 | rd_device_head_2) | rd_mondo_tail_2) | rd_mondo_head_2)
    asi_rd_iqr <= rd_iqr_2
    asi_rd_tpc <= (rd_tpc_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_rd_tnpc <= (rd_tnpc_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_rd_tstate <= (rd_tstate_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_rd_tt <= (rd_tt_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_rd_htstate <= (rd_htstate_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_rd_iqr_reg <= (rd_iqr_reg_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_rd_cerer <= rd_cerer_2
    asi_rd_ceter <= rd_ceter_2
    asi_rd_int_rec <= rd_int_rec
    asi_rd_inc_vec <= rd_inc_vec
    asi_rd_inc_vec_2 <= (rd_inc_vec_2.replicate(8) & wr_tid_dec)
    asi_rd_asireg <= (rd_asireg_2.replicate(8) & wr_tid_dec)
    asi_rd_tick <= rd_tick_3
    asi_rd_pc <= (rd_pc_2.replicate(8) & wr_tid_dec)
    asi_rd_iaw <= rd_iaw_2
    asi_rd_isfsr <= rd_isfsr
    asi_rd_dsfsr <= rd_dsfsr
    asi_rd_h_pstate_tba <= cat(superfast_hpr_2, data_2[57..56])
    asi_rd_tba_htba <= ((rd_tba_2 | rd_htba_2).replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_rd_pstate_hpstate <= ((rd_pstate_2 | rd_hpstate_2).replicate(2) & cat(data_2[58], (~data_2[58])))
    rd_cth <= (rd_int_rec | rd_inc_vec)
    rd_trl <= ((((rd_tl | rd_pil) | rd_gl) | rd_softint) | rd_hintp)
    rd_tic <= ((rd_tick_cmpr | rd_stick_cmpr) | rd_hstick_cmpr)
    rd_tsd_2 <= ((rd_asireg_2 | rd_pstate_2) | rd_hpstate_2)
    rd_tba_htba_2 <= (rd_tba_2 | rd_htba_2)
    _rmw_tsa_in_12 = (((((((wr_tpc | wr_tnpc) | wr_tstate) | wr_tt) | wr_htstate) | wr_mondo_head) | wr_mondo_tail) | wr_device_head)
    _rmw_tsa_in_13 = ((((_rmw_tsa_in_12 | wr_device_tail) | wr_res_err_head) | wr_res_err_tail) | wr_nonres_err_head)
    rmw_tsa_in <= (((_rmw_tsa_in_13 | wr_nonres_err_tail).replicate(2) & cat(data_1[58], (~data_1[58]))) & (~data_1[59]).replicate(2))
    asi_rmw_tsa <= rmw_tsa_in
    hver_value <= cat(
      lit(0x3e0024, width: 32), hver_mask_major_rev, hver_mask_minor_rev, lit(0x30607, width: 24)
    )
    tic_ecc <= cat(lit(0, width: 1).replicate(56), cel_ecc)
    _data_err_1_14 = ((data_1[55..48] & (~priv_action.replicate(8))) | cat(lit(0, width: 1).replicate(6), priv_action, lit(0, width: 1)))
    data_err_1 <= cat(data_1[63], (data_1[62] | priv_action), data_1[61..56], _data_err_1_14, data_1[47..0])
    decr_data <= cat(decr_reg, lit(0, width: 1).replicate(46))
    dsfar_data <= cat(lit(0, width: 1).replicate(16), cer_asi_data[47..0])
    fesr_data <= cat(lit(0, width: 1).replicate(2), cer_asi_data[47..41], lit(0, width: 1).replicate(55))
    desr_data <= cat(cer_asi_data[18..11], lit(0, width: 1).replicate(45), cer_asi_data[10..0])
    isfsr_data <= cat(lit(0, width: 1).replicate(61), cer_asi_data[39..37])
    dsfsr_data <= cat(lit(0, width: 1).replicate(60), cer_asi_data[40..37])
    _sel_data1_15 = ((((((~priv_action) & (~rd_hver_2)) & (~rd_cth_2)) & (~rd_cerer_2)) & (~rd_tca_ecc_2)) & (~rd_tca_data_2))
    _sel_data1_16 = (((((_sel_data1_15 & (~rd_ceter_2)) & (~rd_desr_2)) & (~rd_fesr_2)) & (~rd_dsfar_2)) & (~rd_isfsr_2))
    sel_data1 <= ((_sel_data1_16 & (~rd_dsfsr_2)) & (~rd_decr_2))
    _data_2_in_17 = (((sel_data1.replicate(64) & data_1) | (priv_action.replicate(64) & data_err_1)) | (rd_hver_2.replicate(64) & hver_value))
    _data_2_in_18 = ((_data_2_in_17 | (rd_cth_2.replicate(64) & cer_asi_data)) | (rd_cerer_2.replicate(64) & cer_asi_data))
    _data_2_in_19 = ((_data_2_in_18 | (rd_tca_ecc_2.replicate(64) & tic_ecc)) | (rd_tca_data_2.replicate(64) & tic_data[63..0]))
    _data_2_in_20 = ((_data_2_in_19 | (rd_ceter_2.replicate(64) & cer_asi_data)) | (rd_desr_2.replicate(64) & desr_data))
    _data_2_in_21 = ((_data_2_in_20 | (rd_fesr_2.replicate(64) & fesr_data)) | (rd_dsfar_2.replicate(64) & dsfar_data))
    _data_2_in_22 = ((_data_2_in_21 | (rd_isfsr_2.replicate(64) & isfsr_data)) | (rd_dsfsr_2.replicate(64) & dsfsr_data))
    data_2_in <= (_data_2_in_22 | (rd_decr_2.replicate(64) & decr_data))
    asi_rd_softint <= (rd_softint_2.replicate(8) & wr_tid_dec)
    asi_rd_tl <= (rd_tl_2.replicate(8) & wr_tid_dec)
    asi_rd_pil <= (rd_pil_2.replicate(8) & wr_tid_dec)
    asi_rd_gl <= (rd_gl_2.replicate(8) & wr_tid_dec)
    asi_rd_hintp <= (rd_hintp_2.replicate(8) & wr_tid_dec)
    asi_wr_data_0 <= data_1
    asi_wr_data_1 <= data_1[62..0]
    asi_tsd0_wr_data_12 <= data_1[12]
    asi_tsd0_wr_data_10_08 <= data_1[10..8]
    asi_tsd0_wr_data_05_00 <= data_1[5..0]
    asi_tsd1_wr_data_12 <= data_1[12]
    asi_tsd1_wr_data_10_08 <= data_1[10..8]
    asi_tsd1_wr_data_05_00 <= data_1[5..0]
    asi_tca_wr_data_63 <= (((~data_1[63]) & (~mbist_run)) | (mbist_wdata[7] & mbist_run))
    asi_tsa_wr_data <= ((data_2[47..0] & (~mbist_run).replicate(48)) | (mbist_tsa_wdata & mbist_run.replicate(48)))
    mbist_tsa_wdata <= cat(mbist_wdata[5..0], mbist_wdata.replicate(5), lit(0, width: 2))
    asi_tsa_wr_data_npc_oor_va <= (mbist_run & mbist_wdata[0])
    asi_tsa_wr_data_npc_nonseq <= ((~mbist_run) | mbist_wdata[5])
    asi_wr_cerer <= wr_cerer_2
    asi_wr_ceter <= wr_ceter_2
    asi_ceter_tid <= data_2[58..56]
    asi_wr_int_rec <= (wr_int_rec_2.replicate(8) & wr_tid_dec)
    asi_wr_any_int_rec <= wr_int_rec_2
    asi_wr_asireg <= (wr_asireg_2.replicate(8) & wr_tid_dec)
    asi_wr_tick <= wr_tick_2
    asi_wr_set_softint <= (wr_set_softint_2.replicate(8) & wr_tid_dec)
    asi_wr_clear_softint <= (wr_clear_softint_2.replicate(8) & wr_tid_dec)
    asi_wr_softint <= (wr_softint_2.replicate(8) & wr_tid_dec)
    asi_wr_tba <= (wr_tba_2.replicate(8) & wr_tid_dec)
    asi_wr_pstate <= (wr_pstate.replicate(8) & rd_tid_dec)
    asi_wr_tl <= (wr_tl_2.replicate(8) & wr_tid_dec)
    asi_wr_pil <= (wr_pil_2.replicate(8) & wr_tid_dec)
    asi_wr_gl <= (wr_gl_2.replicate(8) & wr_tid_dec)
    asi_wr_hpstate <= (wr_hpstate.replicate(8) & rd_tid_dec)
    asi_wr_hintp <= (wr_hintp_2.replicate(8) & wr_tid_dec)
    asi_wr_htba <= (wr_htba_2.replicate(8) & wr_tid_dec)
    asi_rd_dsfar <= rd_dsfar
    asi_rd_desr <= rd_desr
    asi_rd_fesr <= rd_fesr
    asi_wr_isfsr <= (wr_isfsr_2.replicate(8) & wr_tid_dec)
    asi_wr_iaw <= (wr_iaw_2.replicate(2) & cat(data_2[58], (~data_2[58])))
    asi_wr_dsfsr <= (wr_dsfsr_2.replicate(8) & wr_tid_dec)
    asi_wr_dsfar <= (wr_dsfar_2.replicate(8) & wr_tid_dec)
    asi_trl_pstate_en <= ((wr_hpstate_2 | wr_pstate_2).replicate(2) & cat(data_2[58], (~data_2[58])))
    irl_any_cleared_in <= (rd_inc_vec_2 | wr_int_rec_2)
    tid_dec_3 <= cat(
      ((data_3[58] & data_3[57]) & data_3[56]), ((data_3[58] & data_3[57]) & (~data_3[56])),
      ((data_3[58] & (~data_3[57])) & data_3[56]), ((data_3[58] & (~data_3[57])) & (~data_3[56])),
      (((~data_3[58]) & data_3[57]) & data_3[56]), (((~data_3[58]) & data_3[57]) & (~data_3[56])),
      (((~data_3[58]) & (~data_3[57])) & data_3[56]),
      (((~data_3[58]) & (~data_3[57])) & (~data_3[56]))
    )
    asi_irl_cleared <= (irl_any_cleared.replicate(8) & tid_dec_3)
    tick_npt_in_ <= (((wr_tid_dec & wr_tick_2.replicate(8)) & (~data_1[63]).replicate(8)) | ((~(wr_tid_dec & wr_tick_2.replicate(8))) & tick_npt_))
    tick_npt_2_ <= reduce_or((tick_npt_ & wr_tid_dec))
    decr_reg_in <= (((~wr_decr_2).replicate(18) & decr_reg) | (wr_decr_2.replicate(18) & data_1[63..46]))
    asi_decr <= decr_reg
    rd_pct_2 <= (rd_pc_2 | rd_iaw_2)
    trl_data <= cat(
      lit(0, width: 1).replicate(48),
      ((trl1_asi_data & data_3[58].replicate(17)) | (trl0_asi_data & (~data_3[58]).replicate(17)))
    )
    tsa_nopc_data <= tsd_data
    tsa_ecc_data <= cat(
      lit(0, width: 1).replicate(49),
      ((data_3[58].replicate(16) & tel1_ecc) | ((~data_3[58]).replicate(16) & tel0_ecc))
    )
    tic_data <= cat(lit(0, width: 1), (~tic_asi_data[63]), tic_asi_data[62..0])
    tic_data_for_3 <= (tic_data | cat(lit(0, width: 1).replicate(58), (data_3[52] & rd_tick_3).replicate(7)))
    tick_data <= (cat(lit(0, width: 1), (~tick_npt_3_), tic_asi_data[62..0]) | cat(lit(0, width: 1).replicate(58), (data_3[52] & rd_tick_3).replicate(7)))
    rngf_cdbus_2 <= cat(ctl_2, data_2)
    _no_rd_3_23 = ((((((~rd_trl_3) & (~rd_tsd_3)) & (~rd_tba_htba_3)) & (~rd_tsa_pc_3)) & (~rd_tsa_ecc_3)) & (~rd_tsa_nopc_3))
    no_rd_3 <= (((_no_rd_3_23 & (~rd_tic_3)) & (~rd_tick_3)) & (~rd_pct_3))
    _data_3_in_24 = (((no_rd_3.replicate(65) & rngf_cdbus_2) | (rd_trl_3.replicate(65) & trl_data)) | (rd_tsd_3.replicate(65) & tsd_data))
    _data_3_in_25 = ((_data_3_in_24 | (rd_tba_htba_3.replicate(65) & tba_htba_data)) | (rd_tsa_pc_3.replicate(65) & tsa_pc_data))
    _data_3_in_26 = ((_data_3_in_25 | (rd_tsa_ecc_3.replicate(65) & tsa_ecc_data)) | (rd_tsa_nopc_3.replicate(65) & tsa_nopc_data))
    _data_3_in_27 = ((_data_3_in_26 | (rd_tic_3.replicate(65) & tic_data_for_3)) | (rd_tick_3.replicate(65) & tick_data))
    data_3_in <= (_data_3_in_27 | (rd_pct_3.replicate(65) & pct_data))
    rd_tca_diag_2 <= (rd_tca_ecc_2 | rd_tca_data_2)
    asi_wr_mondo_head <= (wr_mondo_head_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_mondo_tail <= (wr_mondo_tail_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_device_head <= (wr_device_head_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_device_tail <= (wr_device_tail_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_res_err_head <= (wr_res_err_head_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_res_err_tail <= (wr_res_err_tail_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_nonres_err_head <= (wr_nonres_err_head_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_nonres_err_tail <= (wr_nonres_err_tail_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_tpc <= (wr_tpc_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_tnpc <= ((wr_tnpc_3.replicate(2) & cat(data_3[58], (~data_3[58]))) | mbist_run.replicate(2))
    asi_wr_tstate <= (wr_tstate_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_tt <= (wr_tt_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    asi_wr_htstate <= (wr_htstate_3.replicate(2) & cat(data_3[58], (~data_3[58])))
    _wr_iqr_3_28 = ((((wr_mondo_head_3 | wr_mondo_tail_3) | wr_device_head_3) | wr_device_tail_3) | wr_res_err_head_3)
    wr_iqr_3 <= (_wr_iqr_3_28 | wr_res_err_tail_3)
    _check_ecc_29 = cat(
      ((data_3[58] & data_3[57]) & data_3[56]), ((data_3[58] & data_3[57]) & (~data_3[56])),
      ((data_3[58] & (~data_3[57])) & data_3[56]), ((data_3[58] & (~data_3[57])) & (~data_3[56])),
      (((~data_3[58]) & data_3[57]) & data_3[56]), (((~data_3[58]) & data_3[57]) & (~data_3[56])),
      (((~data_3[58]) & (~data_3[57])) & data_3[56]),
      (((~data_3[58]) & (~data_3[57])) & (~data_3[56]))
    )
    check_ecc <= reduce_or((tlu_ceter_pscce & _check_ecc_29))
    asi_tccup_in <= ((rd_tic_3 & (~rd_tick_3)) & check_ecc)
    asi_tccud_in <= ((~(rd_tic_3 & (~rd_tick_3))) & (~rd_tca_diag_3))
    tsacu_in <= (((rd_tsa_pc_3 | rd_tsa_nopc_3) | wr_tsa_3) & check_ecc)
    kill_write_if_error_in <= (wr_tsa_3 & check_ecc)
    tsac <= (((tel0_tsac & (~data_4[58])) | (tel1_tsac & data_4[58])) & ptsacu)
    tsau <= (((tel0_tsau & (~data_4[58])) | (tel1_tsau & data_4[58])) & ptsacu)
    asi_tsacu <= cat(
      (((tel1_tsac | tel1_tsau) & data_4[58]) & kill_write_if_error),
      (((tel0_tsac | tel0_tsau) & (~data_4[58])) & kill_write_if_error)
    )
    asi_ece_exc <= (tsac | cel_tccp)
    asi_eue_exc <= (tsau | cel_tcup)
    asi_ecc_tid <= data_4[58..56]
    asi_tsac <= tsac
    asi_tsau <= tsau
    asi_tsacu_tid <= data_4[58..56]
    tlu_tca_tid <= data_4[58..56]
    tlu_tca_index <= tca_rd_addr_4
    rngf_cdbus_3 <= data_3
    data_4_in <= (((~mmu_asi_read).replicate(65) & rngf_cdbus_3) | (mmu_asi_read.replicate(65) & mmu_asi_data))
    error_4_in <= (((((mmu_asi_cecc | mmu_asi_uecc) | cel_tccp) | cel_tcup) | tsac) | tsau)
    tlu_rngf_cdbus <= data_4
    tlu_rngf_cdbus_error <= error_4
    check_qr_exc_in <= cat(wr_iqr_3, data_3[58..56])
    _asi_check_qr_exc_30 = cat(
      ((check_qr_exc[2] & check_qr_exc[1]) & check_qr_exc[0]),
      ((check_qr_exc[2] & check_qr_exc[1]) & (~check_qr_exc[0])),
      ((check_qr_exc[2] & (~check_qr_exc[1])) & check_qr_exc[0]),
      ((check_qr_exc[2] & (~check_qr_exc[1])) & (~check_qr_exc[0])),
      (((~check_qr_exc[2]) & check_qr_exc[1]) & check_qr_exc[0]),
      (((~check_qr_exc[2]) & check_qr_exc[1]) & (~check_qr_exc[0])),
      (((~check_qr_exc[2]) & (~check_qr_exc[1])) & check_qr_exc[0]),
      (((~check_qr_exc[2]) & (~check_qr_exc[1])) & (~check_qr_exc[0]))
    )
    asi_check_qr_exc <= (check_qr_exc[3].replicate(8) & _asi_check_qr_exc_30)
    asi_error_tccu <= (error_enable & error_tccu)
    asi_error_tsau <= (error_enable & error_tsau)
    asi_error_mask <= error_mask
    write_lsu_ctl <= ((wr_lsu_ctl_2.replicate(8) & wr_tid_dec) & tlu_lsu_clear_ctl_reg_)
    hold_lsu_ctl <= (((~wr_lsu_ctl_2).replicate(8) | (~wr_tid_dec)) & tlu_lsu_clear_ctl_reg_)
    spec_enable_in <= ((write_lsu_ctl & data_1[4].replicate(8)) | (hold_lsu_ctl & spec_enable))
    asi_spec_enable <= spec_enable
    tlu_spec_enable <= spec_enable
    immu_enable_in <= ((write_lsu_ctl & data_1[2].replicate(8)) | (hold_lsu_ctl & immu_enable))
    asi_immu_enable <= immu_enable
    asi_halt <= (wr_halt_2.replicate(8) & wr_tid_dec)
    asi_clear_spu_trap_req <= (rd_halt_2.replicate(8) & wr_tid_dec)
    pmen_lat_scanin <= scan_in
    stg1_en_lat_scanin <= pmen_lat_scanout
    stg2_en_lat_scanin <= stg1_en_lat_scanout
    stg3_en_lat_scanin <= stg2_en_lat_scanout
    stg4_en_lat_scanin <= stg3_en_lat_scanout
    mbist_run_lat_scanin <= stg4_en_lat_scanout
    mbist_tsa0_write_lat_scanin <= mbist_run_lat_scanout
    mbist_tsa1_write_lat_scanin <= mbist_tsa0_write_lat_scanout
    mbist_tca_write_lat_scanin <= mbist_tsa1_write_lat_scanout
    mbist_addr_lat_scanin <= mbist_tca_write_lat_scanout
    mbist_tsa0_read_lat_scanin <= mbist_addr_lat_scanout
    mbist_tsa1_read_lat_scanin <= mbist_tsa0_read_lat_scanout
    mbist_tca_read_lat_scanin <= mbist_tsa1_read_lat_scanout
    mbist_cmpsel_lat_scanin <= mbist_tca_read_lat_scanout
    mbist_addr_2_lat_scanin <= mbist_cmpsel_lat_scanout
    mbist_tsa0_read_2_lat_scanin <= mbist_addr_2_lat_scanout
    mbist_tsa1_read_2_lat_scanin <= mbist_tsa0_read_2_lat_scanout
    mbist_tca_read_2_lat_scanin <= mbist_tsa1_read_2_lat_scanout
    mbist_cmpsel_2_lat_scanin <= mbist_tca_read_2_lat_scanout
    mbist_wdata_2_lat_scanin <= mbist_cmpsel_2_lat_scanout
    mbist_tsa0_read_3_lat_scanin <= mbist_wdata_2_lat_scanout
    mbist_tsa1_read_3_lat_scanin <= mbist_tsa0_read_3_lat_scanout
    mbist_tca_read_3_lat_scanin <= mbist_tsa1_read_3_lat_scanout
    mbist_wdata_3_lat_scanin <= mbist_tca_read_3_lat_scanout
    mbist_tsa0_read_4_lat_scanin <= mbist_wdata_3_lat_scanout
    mbist_tsa1_read_4_lat_scanin <= mbist_tsa0_read_4_lat_scanout
    compare_data_lat_scanin <= mbist_tsa1_read_4_lat_scanout
    tsa0_fail_lat_scanin <= compare_data_lat_scanout
    tsa1_fail_lat_scanin <= tsa0_fail_lat_scanout
    tca_fail_lat_scanin <= tsa1_fail_lat_scanout
    compare_lat_scanin <= tca_fail_lat_scanout
    preempt_trap_lat_scanin <= compare_lat_scanout
    rng_stg1_data_scanin <= preempt_trap_lat_scanout
    ctl_1_lat_scanin <= rng_stg1_data_scanout
    hpstatehpriv_lat_scanin <= ctl_1_lat_scanout
    pstatepriv_lat_scanin <= hpstatehpriv_lat_scanout
    stg2_data_lat_scanin <= pstatepriv_lat_scanout
    stg2_ctl_lat_scanin <= stg2_data_lat_scanout
    wr_tid_dec_lat_scanin <= stg2_ctl_lat_scanout
    irl_any_cleared_lat_scanin <= wr_tid_dec_lat_scanout
    tick_npt_inv_lat_scanin <= irl_any_cleared_lat_scanout
    tick_npt_3_inv_lat_scanin <= tick_npt_inv_lat_scanout
    decr_lat_scanin <= tick_npt_3_inv_lat_scanout
    rng_stg3_scanin <= decr_lat_scanout
    tsa_wr_lat_scanin <= rng_stg3_scanout
    ecc_lat_scanin <= tsa_wr_lat_scanout
    tca_rd_addr_2_lat_scanin <= ecc_lat_scanout
    tca_rd_addr_3_lat_scanin <= tca_rd_addr_2_lat_scanout
    tca_rd_addr_4_lat_scanin <= tca_rd_addr_3_lat_scanout
    rng_stg4_scanin <= tca_rd_addr_4_lat_scanout
    error_4_lat_scanin <= rng_stg4_scanout
    check_qr_exc_lat_scanin <= error_4_lat_scanout
    error_inject_lat_scanin <= check_qr_exc_lat_scanout
    spec_enable_lat_scanin <= error_inject_lat_scanout
    immu_enable_lat_scanin <= spec_enable_lat_scanout
    spares_scanin <= immu_enable_lat_scanout
    scan_out <= spares_scanout
    clfesr_lat_wmr_scanin <= wmr_scan_in
    wmr_scan_out <= clfesr_lat_wmr_scanout
    free_clken_l1en <= lit(1, width: 1)
    mbist_addr <= mbist_addr_lat_dout
    mbist_cmpsel <= mbist_cmpsel_lat_dout
    mbist_addr_2 <= mbist_addr_2_lat_dout
    mbist_cmpsel_2 <= mbist_cmpsel_2_lat_dout
    mbist_wdata_2 <= mbist_wdata_2_lat_dout
    mbist_wdata_3 <= mbist_wdata_3_lat_dout
    compare_data <= compare_data_lat_dout
    preempt_trap_lat_din <= cat(preempt_trap_in, preempt_done_retry_in)
    preempt_done_retry <= preempt_trap_lat_dout[1..0]
    preempt_trap <= preempt_trap_lat_dout[3..2]
    clfesr_lat_din <= clfesr_in_63_48
    clfesr_data <= clfesr_lat_dout
    data_1 <= rng_stg1_data_dout
    ctl_1_lat_din <= lsu_rngf_cdbus[64]
    hpstatehpriv <= hpstatehpriv_lat_dout
    pstatepriv <= pstatepriv_lat_dout
    data_2 <= stg2_data_lat_dout
    stg2_ctl_lat_din <= cat(
      ctl_1, rd_cth, rd_tsa_pc, rd_tsa_ecc, rd_tsa_nopc, rd_hver, rd_tic, rd_tca_ecc, rd_tca_data,
      rd_tick, rd_mondo_head, rd_mondo_tail, rd_device_head, rd_device_tail, rd_res_err_head,
      rd_res_err_tail, rd_nonres_err_head, rd_nonres_err_tail, rd_tpc, rd_tnpc, rd_tstate, rd_tt,
      rd_htstate, rd_ceter, rd_inc_vec, rd_decr, rd_softint, rd_tl, rd_gl, rd_pil, rd_hintp, rd_trl,
      rd_cerer, rd_isfsr, rd_dsfsr, rd_dsfar, rd_desr, rd_fesr, wr_mondo_head, wr_mondo_tail,
      wr_device_head, wr_device_tail, wr_res_err_head, wr_res_err_tail, wr_nonres_err_head,
      wr_nonres_err_tail, wr_int_rec, wr_tick, wr_set_softint, wr_clear_softint, wr_softint, wr_tpc,
      wr_tnpc, wr_tstate, wr_tt, wr_pstate, wr_tl, wr_pil, wr_gl, wr_hpstate, wr_htstate, wr_hintp,
      wr_tca, wr_hstick_cmpr, wr_stick_cmpr, wr_cerer, wr_ceter, wr_isfsr, wr_dsfsr, wr_dsfar,
      wr_decr, wr_lsu_ctl
    )
    wr_lsu_ctl_2 <= stg2_ctl_lat_dout[0]
    wr_decr_2 <= stg2_ctl_lat_dout[1]
    wr_dsfar_2 <= stg2_ctl_lat_dout[2]
    wr_dsfsr_2 <= stg2_ctl_lat_dout[3]
    wr_isfsr_2 <= stg2_ctl_lat_dout[4]
    wr_ceter_2 <= stg2_ctl_lat_dout[5]
    wr_cerer_2 <= stg2_ctl_lat_dout[6]
    wr_stick_cmpr_2 <= stg2_ctl_lat_dout[7]
    wr_hstick_cmpr_2 <= stg2_ctl_lat_dout[8]
    wr_tca_2 <= stg2_ctl_lat_dout[9]
    wr_hintp_2 <= stg2_ctl_lat_dout[10]
    wr_htstate_2 <= stg2_ctl_lat_dout[11]
    wr_hpstate_2 <= stg2_ctl_lat_dout[12]
    wr_gl_2 <= stg2_ctl_lat_dout[13]
    wr_pil_2 <= stg2_ctl_lat_dout[14]
    wr_tl_2 <= stg2_ctl_lat_dout[15]
    wr_pstate_2 <= stg2_ctl_lat_dout[16]
    wr_tt_2 <= stg2_ctl_lat_dout[17]
    wr_tstate_2 <= stg2_ctl_lat_dout[18]
    wr_tnpc_2 <= stg2_ctl_lat_dout[19]
    wr_tpc_2 <= stg2_ctl_lat_dout[20]
    wr_softint_2 <= stg2_ctl_lat_dout[21]
    wr_clear_softint_2 <= stg2_ctl_lat_dout[22]
    wr_set_softint_2 <= stg2_ctl_lat_dout[23]
    wr_tick_2 <= stg2_ctl_lat_dout[24]
    wr_int_rec_2 <= stg2_ctl_lat_dout[25]
    wr_nonres_err_tail_2 <= stg2_ctl_lat_dout[26]
    wr_nonres_err_head_2 <= stg2_ctl_lat_dout[27]
    wr_res_err_tail_2 <= stg2_ctl_lat_dout[28]
    wr_res_err_head_2 <= stg2_ctl_lat_dout[29]
    wr_device_tail_2 <= stg2_ctl_lat_dout[30]
    wr_device_head_2 <= stg2_ctl_lat_dout[31]
    wr_mondo_tail_2 <= stg2_ctl_lat_dout[32]
    wr_mondo_head_2 <= stg2_ctl_lat_dout[33]
    rd_fesr_2 <= stg2_ctl_lat_dout[34]
    rd_desr_2 <= stg2_ctl_lat_dout[35]
    rd_dsfar_2 <= stg2_ctl_lat_dout[36]
    rd_dsfsr_2 <= stg2_ctl_lat_dout[37]
    rd_isfsr_2 <= stg2_ctl_lat_dout[38]
    rd_cerer_2 <= stg2_ctl_lat_dout[39]
    rd_trl_2 <= stg2_ctl_lat_dout[40]
    rd_hintp_2 <= stg2_ctl_lat_dout[41]
    rd_pil_2 <= stg2_ctl_lat_dout[42]
    rd_gl_2 <= stg2_ctl_lat_dout[43]
    rd_tl_2 <= stg2_ctl_lat_dout[44]
    rd_softint_2 <= stg2_ctl_lat_dout[45]
    rd_decr_2 <= stg2_ctl_lat_dout[46]
    rd_inc_vec_2 <= stg2_ctl_lat_dout[47]
    rd_ceter_2 <= stg2_ctl_lat_dout[48]
    rd_htstate_2 <= stg2_ctl_lat_dout[49]
    rd_tt_2 <= stg2_ctl_lat_dout[50]
    rd_tstate_2 <= stg2_ctl_lat_dout[51]
    rd_tnpc_2 <= stg2_ctl_lat_dout[52]
    rd_tpc_2 <= stg2_ctl_lat_dout[53]
    rd_nonres_err_tail_2 <= stg2_ctl_lat_dout[54]
    rd_nonres_err_head_2 <= stg2_ctl_lat_dout[55]
    rd_res_err_tail_2 <= stg2_ctl_lat_dout[56]
    rd_res_err_head_2 <= stg2_ctl_lat_dout[57]
    rd_device_tail_2 <= stg2_ctl_lat_dout[58]
    rd_device_head_2 <= stg2_ctl_lat_dout[59]
    rd_mondo_tail_2 <= stg2_ctl_lat_dout[60]
    rd_mondo_head_2 <= stg2_ctl_lat_dout[61]
    rd_tick_2 <= stg2_ctl_lat_dout[62]
    rd_tca_data_2 <= stg2_ctl_lat_dout[63]
    rd_tca_ecc_2 <= stg2_ctl_lat_dout[64]
    rd_tic_2 <= stg2_ctl_lat_dout[65]
    rd_hver_2 <= stg2_ctl_lat_dout[66]
    rd_tsa_nopc_2 <= stg2_ctl_lat_dout[67]
    rd_tsa_ecc_2 <= stg2_ctl_lat_dout[68]
    rd_tsa_pc_2 <= stg2_ctl_lat_dout[69]
    rd_cth_2 <= stg2_ctl_lat_dout[70]
    ctl_2 <= stg2_ctl_lat_dout[71]
    wr_tid_dec <= wr_tid_dec_lat_dout
    tick_npt_ <= tick_npt_inv_lat_dout
    decr_reg <= decr_lat_dout
    data_3 <= rng_stg3_dout
    tsa_wr_lat_din <= cat(
      rd_tsa_nopc_2, rd_tsa_pc_2, rd_tsa_ecc_2, rd_tic_2, rd_tick_2, rd_trl_2, rd_pct_2, rd_tsd_2,
      rd_tba_htba_2, rd_tca_diag_2, wr_mondo_head_2, wr_mondo_tail_2, wr_device_head_2,
      wr_device_tail_2, wr_res_err_head_2, wr_res_err_tail_2, wr_nonres_err_head_2,
      wr_nonres_err_tail_2, wr_tpc_2, wr_tnpc_2, wr_tstate_2, wr_tt_2, wr_htstate_2
    )
    wr_htstate_3 <= tsa_wr_lat_dout[0]
    wr_tt_3 <= tsa_wr_lat_dout[1]
    wr_tstate_3 <= tsa_wr_lat_dout[2]
    wr_tnpc_3 <= tsa_wr_lat_dout[3]
    wr_tpc_3 <= tsa_wr_lat_dout[4]
    wr_nonres_err_tail_3 <= tsa_wr_lat_dout[5]
    wr_nonres_err_head_3 <= tsa_wr_lat_dout[6]
    wr_res_err_tail_3 <= tsa_wr_lat_dout[7]
    wr_res_err_head_3 <= tsa_wr_lat_dout[8]
    wr_device_tail_3 <= tsa_wr_lat_dout[9]
    wr_device_head_3 <= tsa_wr_lat_dout[10]
    wr_mondo_tail_3 <= tsa_wr_lat_dout[11]
    wr_mondo_head_3 <= tsa_wr_lat_dout[12]
    rd_tca_diag_3 <= tsa_wr_lat_dout[13]
    rd_tba_htba_3 <= tsa_wr_lat_dout[14]
    rd_tsd_3 <= tsa_wr_lat_dout[15]
    rd_pct_3 <= tsa_wr_lat_dout[16]
    rd_trl_3 <= tsa_wr_lat_dout[17]
    rd_tick_3 <= tsa_wr_lat_dout[18]
    rd_tic_3 <= tsa_wr_lat_dout[19]
    rd_tsa_ecc_3 <= tsa_wr_lat_dout[20]
    rd_tsa_pc_3 <= tsa_wr_lat_dout[21]
    rd_tsa_nopc_3 <= tsa_wr_lat_dout[22]
    ecc_lat_din <= cat(tsacu_in, kill_write_if_error_in)
    kill_write_if_error <= ecc_lat_dout[0]
    ptsacu <= ecc_lat_dout[1]
    tca_rd_addr_2 <= tca_rd_addr_2_lat_dout
    tca_rd_addr_3 <= tca_rd_addr_3_lat_dout
    tca_rd_addr_4 <= tca_rd_addr_4_lat_dout
    data_4 <= rng_stg4_dout
    check_qr_exc <= check_qr_exc_lat_dout
    error_inject_lat_din <= cat(error_inject_enable, error_inject_tccu, error_inject_tsau, error_inject_mask)
    error_mask <= error_inject_lat_dout[7..0]
    error_tsau <= error_inject_lat_dout[8]
    error_tccu <= error_inject_lat_dout[9]
    error_enable <= error_inject_lat_dout[10]
    spec_enable <= spec_enable_lat_dout
    immu_enable <= immu_enable_lat_dout
    spare_8_0_lat_din <= cat(rd_halt, wr_halt, lit(0, width: 1).replicate(7))
    unused <= spare_8_0_lat_dout[6..0]
    wr_halt_2 <= spare_8_0_lat_dout[7]
    rd_halt_2 <= spare_8_0_lat_dout[8]
    clfesr_in_63_48 <= (((~reduce_or(clfesr_data)).replicate(16) & clesr_data[63..48]) | (reduce_or(clesr_data[63..48]).replicate(16) & clfesr_data))
    clfesr_in <= cat(clfesr_in_63_48, lit(0, width: 48))
    tca_rd_addr <= cat(rd_hstick_cmpr, rd_stick_cmpr)
    tca_addr_2_0 <= ((data_1[58..56] & rd_tca.replicate(3)) | (data_2[58..56] & wr_tca_2.replicate(3)))
    tca_addr_3_3 <= ((rd_stick_cmpr | wr_stick_cmpr_2) | (tca_diag & data_1[3]))
    tca_addr_4_4 <= ((rd_hstick_cmpr | wr_hstick_cmpr_2) | (tca_diag & data_1[4]))
    tca_addr <= cat(tca_addr_4_4, tca_addr_3_3, tca_addr_2_0)
    rd_iqr_2_0_0 <= (rd_device_tail_2 | rd_nonres_err_tail_2)
    rd_iqr_2_1_1 <= (rd_mondo_tail_2 | rd_res_err_tail_2)
    rd_iqr_2_2_2 <= (rd_device_head_2 | rd_nonres_err_head_2)
    rd_iqr_2 <= cat(rd_iqr_2_2_2, rd_iqr_2_1_1, rd_iqr_2_0_0)
    tsd_data_1_0 <= ((tsd1_asi_data & data_3[58].replicate(2)) | (tsd0_asi_data & (~data_3[58]).replicate(2)))
    tsd_data_47_2 <= ((pct1_asi_data[45..0] & data_3[58].replicate(46)) | (pct0_asi_data[45..0] & (~data_3[58]).replicate(46)))
    tsd_data <= cat(lit(0, width: 17), tsd_data_47_2, tsd_data_1_0)
    tba_htba_data_47_0 <= cat(tsd_data_47_2, tsd_data_1_0)
    tba_htba_data_63_48 <= ((pct1_asi_data[45] & data_3[58]) | (pct0_asi_data[45] & (~data_3[58]))).replicate(16)
    tba_htba_data_64_64 <= lit(0, width: 1)
    tba_htba_data <= cat(tba_htba_data_64_64, tba_htba_data_63_48, tba_htba_data_47_0)
    tsa_pc_data_47_0 <= cat(tsd_data_47_2, tsd_data_1_0)
    tsa_pc_data_63_48 <= ((data_3[58].replicate(16) & pct1_asi_data[45].replicate(16)) | ((~data_3[58]).replicate(16) & pct0_asi_data[45].replicate(16)))
    tsa_pc_data <= cat(lit(0, width: 1), tsa_pc_data_63_48, tsa_pc_data_47_0)
    pct_data_0_0 <= ((pct1_asi_data[46] & data_3[58]) | (pct0_asi_data[46] & (~data_3[58])))
    pct_data_63_2 <= ((cat(pct1_asi_data[45].replicate(16), pct1_asi_data[45..0]) & data_3[58].replicate(62)) | (cat(pct0_asi_data[45].replicate(16), pct0_asi_data[45..0]) & (~data_3[58]).replicate(62)))
    pct_data <= cat(lit(0, width: 1), pct_data_63_2, lit(0, width: 1), pct_data_0_0)
  end
end
