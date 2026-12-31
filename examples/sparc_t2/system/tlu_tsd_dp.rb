# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_tsd_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_tsd_dp.v:35 (fixed configuration)
class TluTsdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_tsd_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_scan_en_wmr
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :trl_shscanid, width: 2
  input :exu_ccr0, width: 8
  input :exu_ccr1, width: 8
  input :exu_ccr2, width: 8
  input :exu_ccr3, width: 8
  input :fls_cwp0, width: 3
  input :fls_cwp1, width: 3
  input :fls_cwp2, width: 3
  input :fls_cwp3, width: 3
  input :pct_tsa_pc, width: 46
  input :pct_tsa_pc_oor_va
  input :pct_tsa_npc, width: 46
  input :pct_tsa_npc_oor_va
  input :pct_tsa_npc_nonseq
  input :trl_tsa_gl, width: 2
  input :trl_tsa_trap_type, width: 9
  input :trl_asireg_sel, width: 5
  input :trl_asireg_en
  input :trl_thread_sel, width: 4
  input :trl_tba_sel, width: 3
  input :trl_pstate_thread_sel, width: 5
  input :trl_don_ret_pstate_sel, width: 4
  input :trl_pstate_en
  input :trl_reset_trap
  input :trl_stay_in_priv
  input :trl_other_trap
  input :trl_tl_gt_0
  input :trl_tsd_tsa_en
  input :trl_tsd_tsa_wd_en
  input :trl_save_tsa
  input :trl_capture_ss
  input :trl_rmw_tsa
  input :tsa_tpc, width: 46
  input :tsa_tpc_oor_va
  input :tsa_tnpc, width: 46
  input :tsa_tnpc_oor_va
  input :tsa_tnpc_nonseq
  input :tsa_gl, width: 2
  input :tsa_rd_data, width: 30
  input :tsa_trap_type, width: 9
  input :asi_wr_mondo_head
  input :asi_wr_mondo_tail
  input :asi_wr_device_head
  input :asi_wr_device_tail
  input :asi_wr_res_err_head
  input :asi_wr_res_err_tail
  input :asi_wr_nonres_err_head
  input :asi_wr_nonres_err_tail
  input :asi_rd_iqr_reg
  input :asi_rd_iqr, width: 3
  input :asi_rd_tpc
  input :asi_wr_tpc
  input :asi_rd_tnpc
  input :asi_wr_tnpc
  input :asi_rd_tstate
  input :asi_wr_tstate
  input :asi_rd_tt
  input :asi_wr_tt
  input :asi_rd_htstate
  input :asi_wr_htstate
  input :asi_wr_tba, width: 4
  input :asi_wr_pstate, width: 4
  input :asi_wr_hpstate, width: 4
  input :asi_wr_htba, width: 4
  input :asi_rd_asireg, width: 4
  input :asi_wr_asireg, width: 4
  input :asi_rd_h_pstate_tba, width: 3
  input :asi_rd_tba_htba
  input :asi_rd_pstate_hpstate
  input :asi_wr_data_47_14, width: 34
  input :asi_wr_data_07_00, width: 8
  input :asi_tsd_wr_data_12
  input :asi_tsd_wr_data_10_08, width: 3
  input :asi_tsd_wr_data_05_00, width: 6
  input :asi_tsa_wr_data, width: 48
  input :asi_tsa_wr_data_npc_oor_va
  input :asi_tsa_wr_data_npc_nonseq
  input :asi_mbist_ecc_in, width: 8
  input :asi_mbist_run
  input :asi_mbist_cmpsel, width: 4
  input :tel_ecc, width: 16
  output :scan_out
  output :wmr_scan_out
  output :tsd_tba, width: 34
  output :tsd_wr_tpc, width: 46
  output :tsd_wr_tpc_oor_va
  output :tsd_wr_tnpc, width: 46
  output :tsd_wr_tnpc_oor_va
  output :tsd_wr_tnpc_nonseq
  output :tsd_wr_gl, width: 2
  output :tsd_wr_data, width: 30
  output :tsd_wr_trap_type, width: 9
  output :tsd_tpc, width: 46
  output :tsd_tpc_oor_va
  output :tsd_tnpc, width: 46
  output :tsd_tnpc_oor_va
  output :tsd_tnpc_nonseq
  output :tsd_mrqr_exc_
  output :tsd_dqr_exc_
  output :tsd_asi_data_, width: 46
  output :tsd_asi_data, width: 2
  output :tsd_ted_mra_rd_data, width: 136
  output :tsd_hpstate_ibe, width: 4
  output :tsd_hpstate_red, width: 4
  output :tsd_hpstate_hpriv, width: 4
  output :tsd_hpstate_tlz, width: 4
  output :tsd_pstate_tct, width: 4
  output :tsd_pstate_priv, width: 4
  output :tsd_pstate_ie, width: 4
  output :tsd_pstate_am, width: 4
  output :tsd_htstate_hpriv
  output :tsd_shadow_pstate, width: 11
  output :tsd_shadow_tpc, width: 46
  output :tsd_shadow_tt, width: 9
  output :tsd_mbist_data, width: 32
  output :tsd_itlb_bypass, width: 4
  output :tlu_itlb_bypass, width: 4
  output :tlu_lsu_hpstate_hpriv, width: 4
  output :tlu_lsu_pstate_priv, width: 4
  output :tlu_ifu_hpstate_hpriv, width: 4
  output :tlu_ifu_pstate_priv, width: 4
  output :tlu_pmu_hpstate_hpriv, width: 4
  output :tlu_pmu_pstate_priv, width: 4
  output :tlu_dec_hpstate_hpriv, width: 4
  output :tlu_dec_pstate_priv, width: 4
  output :tlu_dec_pstate_pef, width: 4
  output :tlu_pstate_cle, width: 4
  output :tlu_pstate_am, width: 4
  output :tlu_ccr, width: 8
  output :tlu_asi, width: 8
  output :tlu_cwp, width: 3

  wire :clk
  wire :stop
  wire :test
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :wr_data, width: 48
  wire :asireg_lat_wmr_scanin
  wire :asireg_lat_wmr_scanout
  wire :asimux3, width: 8
  wire :asimux2, width: 8
  wire :asimux1, width: 8
  wire :asimux0, width: 8
  wire :asi3, width: 8
  wire :asi2, width: 8
  wire :asi1, width: 8
  wire :asi0, width: 8
  wire :htba3_lat_wmr_scanin
  wire :htba3_lat_wmr_scanout
  wire :htba3, width: 34
  wire :htba2_lat_wmr_scanin
  wire :htba2_lat_wmr_scanout
  wire :htba2, width: 34
  wire :htba1_lat_wmr_scanin
  wire :htba1_lat_wmr_scanout
  wire :htba1, width: 34
  wire :htba0_lat_wmr_scanin
  wire :htba0_lat_wmr_scanout
  wire :htba0, width: 34
  wire :tba3_lat_wmr_scanin
  wire :tba3_lat_wmr_scanout
  wire :tba3, width: 33
  wire :tba2_lat_wmr_scanin
  wire :tba2_lat_wmr_scanout
  wire :tba2, width: 33
  wire :tba1_lat_wmr_scanin
  wire :tba1_lat_wmr_scanout
  wire :tba1, width: 33
  wire :tba0_lat_wmr_scanin
  wire :tba0_lat_wmr_scanout
  wire :tba0, width: 33
  wire :pstate_lat_scanin
  wire :pstate_lat_scanout
  wire :wdr_pstate3, width: 11
  wire :wdr_pstate2, width: 11
  wire :wdr_pstate1, width: 11
  wire :new_pstate0, width: 11
  wire :new_pstate1, width: 11
  wire :wdr_pstate0, width: 11
  wire :new_pstate2, width: 11
  wire :new_pstate3, width: 11
  wire :pstate3_reg, width: 11
  wire :pstate2_reg, width: 11
  wire :pstate1_reg, width: 11
  wire :pstate0_reg, width: 11
  wire :shadow_pstate, width: 11
  wire :arch_pstate3, width: 13
  wire :arch_pstate2, width: 13
  wire :arch_pstate1, width: 13
  wire :arch_pstate0, width: 13
  wire :arch_hpstate3, width: 13
  wire :arch_hpstate2, width: 13
  wire :arch_hpstate1, width: 13
  wire :arch_hpstate0, width: 13
  wire :asi_tsd_wr_data_crit, width: 13
  wire :wr_pstate, width: 4
  wire :asi_pstate3, width: 11
  wire :asi_pstate2, width: 11
  wire :asi_pstate1, width: 11
  wire :asi_pstate0, width: 11
  wire :wr_hpstate, width: 4
  wire :asi_hpstate3, width: 11
  wire :asi_hpstate2, width: 11
  wire :asi_hpstate1, width: 11
  wire :asi_hpstate0, width: 11
  wire :don_ret_pstate, width: 11
  wire :read_tpc_lat_scanin
  wire :read_tpc_lat_scanout
  wire :tpc_mod_crit, width: 46
  wire :tpc_oor_va_mod_crit
  wire :tpc_mod, width: 46
  wire :tpc_oor_va_mod
  wire :read_tnpc_lat_scanin
  wire :read_tnpc_lat_scanout
  wire :tnpc_mod_crit, width: 46
  wire :tnpc_oor_va_mod_crit
  wire :tnpc_nonseq_mod_crit
  wire :tnpc_mod, width: 46
  wire :tnpc_oor_va_mod
  wire :tnpc_nonseq_mod
  wire :read_tstate_lat_scanin
  wire :read_tstate_lat_scanout
  wire :gl_mod_crit, width: 2
  wire :tstate_mod_crit, width: 30
  wire :trap_type_mod_crit, width: 9
  wire :gl_mod, width: 2
  wire :tstate_mod, width: 30
  wire :trap_type_mod, width: 9
  wire :wr_tpc_lat_scanin
  wire :wr_tpc_lat_scanout
  wire :shadow_tpc_lat_scanin
  wire :shadow_tpc_lat_scanout
  wire :wr_tnpc_lat_scanin
  wire :wr_tnpc_lat_scanout
  wire :wr_tstate_lat_scanin
  wire :wr_tstate_lat_scanout
  wire :tsa_wr_data, width: 30
  wire :shadow_tt_lat_scanin
  wire :shadow_tt_lat_scanout
  wire :rd_ctl_lat_scanin
  wire :rd_ctl_lat_scanout
  wire :rd_iqr, width: 3
  wire :rd_h_pstate_tba, width: 3
  wire :rd_asireg, width: 4
  wire :rd_tba_htba
  wire :rd_pstate_hpstate
  wire :rd_tpc
  wire :rd_tnpc
  wire :rd_tstate
  wire :rd_tt
  wire :rd_htstate
  wire :rd_iqr_reg
  wire :asi_h_pstate, width: 48
  wire :asi_h_tba, width: 48
  wire :asi_data, width: 48
  wire :iqr_ungated, width: 12
  wire :iqr_reg, width: 12
  wire :pstate_mod, width: 11
  wire :tsa_asi_data, width: 48
  wire :asi_data_, width: 48
  wire :cmpsel_lat_scanin
  wire :cmpsel_lat_scanout
  wire :cmpsel, width: 4
  wire :tcu_muxtest_rep0
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :wr_data_47_14_buf_dout, width: 34
  wire :wr_data_07_00_buf_dout, width: 8
  wire :asireg_lat_din0, width: 32
  wire :asireg_lat_din1, width: 32
  wire :asireg_lat_din2, width: 32
  wire :asireg_lat_din3, width: 32
  wire :asireg_lat_din4, width: 32
  wire :asireg_lat_sel0
  wire :asireg_lat_sel1
  wire :asireg_lat_sel2
  wire :asireg_lat_sel3
  wire :asireg_lat_dout, width: 32
  wire :asireg_mux_din0, width: 32
  wire :asireg_mux_sel0
  wire :asireg_mux_din1, width: 32
  wire :asireg_mux_sel1
  wire :asireg_mux_din2, width: 32
  wire :asireg_mux_sel2
  wire :asireg_mux_din3, width: 32
  wire :asireg_mux_sel3
  wire :asireg_mux_din4, width: 32
  wire :asireg_mux_sel4
  wire :asireg_mux_dout, width: 32
  wire :htba3_lat_din, width: 34
  wire :htba3_lat_en
  wire :htba3_lat_dout, width: 34
  wire :htba2_lat_din, width: 34
  wire :htba2_lat_en
  wire :htba2_lat_dout, width: 34
  wire :htba1_lat_din, width: 34
  wire :htba1_lat_en
  wire :htba1_lat_dout, width: 34
  wire :htba0_lat_din, width: 34
  wire :htba0_lat_en
  wire :htba0_lat_dout, width: 34
  wire :tba3_lat_din, width: 33
  wire :tba3_lat_en
  wire :tba3_lat_dout, width: 33
  wire :tba2_lat_din, width: 33
  wire :tba2_lat_en
  wire :tba2_lat_dout, width: 33
  wire :tba1_lat_din, width: 33
  wire :tba1_lat_en
  wire :tba1_lat_dout, width: 33
  wire :tba0_lat_din, width: 33
  wire :tba0_lat_en
  wire :tba0_lat_dout, width: 33
  wire :tba_mux_din0, width: 34
  wire :tba_mux_din1, width: 34
  wire :tba_mux_din2, width: 34
  wire :tba_mux_din3, width: 34
  wire :tba_mux_dout, width: 34
  wire :pstate_lat_din0, width: 44
  wire :pstate_lat_sel0
  wire :pstate_lat_din1, width: 44
  wire :pstate_lat_sel1
  wire :pstate_lat_din2, width: 44
  wire :pstate_lat_sel2
  wire :pstate_lat_din3, width: 44
  wire :pstate_lat_sel3
  wire :pstate_lat_din4, width: 44
  wire :pstate_lat_sel4
  wire :pstate_lat_dout, width: 44
  wire :shadow_pstate_mux_dout, width: 11
  wire :pmu_pstate_buf_din, width: 48
  wire :pmu_pstate_buf_dout, width: 48
  wire :itlb_bypass_or_din0, width: 4
  wire :itlb_bypass_or_din1, width: 4
  wire :itlb_bypass_or_dout, width: 4
  wire :itlb_bypass_buf_dout, width: 4
  wire :asi_pstate_mux_din0, width: 44
  wire :asi_pstate_mux_din1, width: 44
  wire :asi_pstate_mux_din2, width: 44
  wire :asi_pstate_mux_din3, width: 44
  wire :asi_pstate_mux_din4, width: 44
  wire :asi_pstate_mux_sel0
  wire :asi_pstate_mux_sel1
  wire :asi_pstate_mux_sel2
  wire :asi_pstate_mux_sel3
  wire :asi_pstate_mux_dout, width: 44
  wire :asi_hpstate_mux_din0, width: 44
  wire :asi_hpstate_mux_din1, width: 44
  wire :asi_hpstate_mux_din2, width: 44
  wire :asi_hpstate_mux_din3, width: 44
  wire :asi_hpstate_mux_din4, width: 44
  wire :asi_hpstate_mux_sel0
  wire :asi_hpstate_mux_sel1
  wire :asi_hpstate_mux_sel2
  wire :asi_hpstate_mux_sel3
  wire :asi_hpstate_mux_dout, width: 44
  wire :don_ret_mux_din0, width: 44
  wire :don_ret_mux_din1, width: 44
  wire :don_ret_mux_din2, width: 44
  wire :don_ret_mux_din3, width: 44
  wire :don_ret_mux_din4, width: 44
  wire :don_ret_mux_sel0
  wire :don_ret_mux_sel1
  wire :don_ret_mux_sel2
  wire :don_ret_mux_sel3
  wire :don_ret_mux_dout, width: 44
  wire :trap_pstate_mux_din0, width: 44
  wire :trap_pstate_mux_din1, width: 44
  wire :trap_pstate_mux_din2, width: 44
  wire :trap_pstate_mux_dout, width: 44
  wire :read_tpc_lat_din, width: 47
  wire :read_tpc_lat_dout, width: 47
  wire :read_tpc_buf_din, width: 47
  wire :read_tpc_buf_dout, width: 47
  wire :read_tnpc_lat_din, width: 48
  wire :read_tnpc_lat_dout, width: 48
  wire :read_tnpc_buf_din, width: 48
  wire :read_tnpc_buf_dout, width: 48
  wire :read_tstate_lat_din, width: 41
  wire :read_tstate_lat_dout, width: 41
  wire :read_tstate_buf_din, width: 42
  wire :read_tstate_buf_dout, width: 42
  wire :wr_tpc_lat_din0, width: 47
  wire :wr_tpc_lat_din1, width: 47
  wire :wr_tpc_lat_din2, width: 47
  wire :wr_tpc_lat_din3, width: 47
  wire :wr_tpc_lat_din4, width: 47
  wire :wr_tpc_lat_din5, width: 47
  wire :wr_tpc_lat_din6, width: 47
  wire :wr_tpc_lat_din7, width: 47
  wire :wr_tpc_lat_dout, width: 47
  wire :shadow_tpc_lat_dout, width: 46
  wire :mondo_res_err_cmp_din0, width: 12
  wire :mondo_res_err_cmp_din1, width: 12
  wire :device_cmp_din0, width: 12
  wire :device_cmp_din1, width: 12
  wire :wr_tnpc_lat_din0, width: 48
  wire :wr_tnpc_lat_din1, width: 48
  wire :wr_tnpc_lat_din2, width: 48
  wire :wr_tnpc_lat_din3, width: 48
  wire :wr_tnpc_lat_din4, width: 48
  wire :wr_tnpc_lat_din5, width: 48
  wire :wr_tnpc_lat_din6, width: 48
  wire :wr_tnpc_lat_din7, width: 48
  wire :wr_tnpc_lat_dout, width: 48
  wire :wr_tstate_lat_din0, width: 41
  wire :wr_tstate_lat_din1, width: 41
  wire :wr_tstate_lat_din2, width: 41
  wire :wr_tstate_lat_din3, width: 41
  wire :wr_tstate_lat_din4, width: 41
  wire :wr_tstate_lat_din5, width: 41
  wire :wr_tstate_lat_din6, width: 41
  wire :wr_tstate_lat_din7, width: 41
  wire :wr_tstate_lat_dout, width: 41
  wire :ccr_cwp_asi_buf_dout, width: 30
  wire :shadow_tt_lat_dout, width: 9
  wire :tsa_write_lat_din0, width: 30
  wire :tsa_write_lat_sel0
  wire :tsa_write_lat_din1, width: 30
  wire :tsa_write_lat_sel1
  wire :tsa_write_lat_din2, width: 30
  wire :tsa_write_lat_sel2
  wire :tsa_write_lat_din3, width: 30
  wire :tsa_write_lat_sel3
  wire :tsa_write_lat_dout, width: 30
  wire :rd_ctl_lat_din, width: 26
  wire :rd_ctl_lat_en
  wire :rd_ctl_lat_dout, width: 26
  wire :asi_php_mux_dout, width: 13
  wire :asi_pstate_tba_mux_din0, width: 34
  wire :asi_pstate_tba_mux_din1, width: 34
  wire :asi_pstate_tba_mux_din2, width: 34
  wire :asi_pstate_tba_mux_din3, width: 34
  wire :asi_pstate_tba_mux_dout, width: 34
  wire :asi_data_mux_din0, width: 48
  wire :asi_data_mux_sel0
  wire :asi_data_mux_din1, width: 48
  wire :asi_data_mux_sel1
  wire :asi_data_mux_din2, width: 48
  wire :asi_data_mux_sel2
  wire :asi_data_mux_din3, width: 48
  wire :asi_data_mux_sel3
  wire :asi_data_mux_dout, width: 48
  wire :iqr_mux_din0, width: 12
  wire :iqr_mux_din1, width: 12
  wire :iqr_mux_din2, width: 12
  wire :iqr_mux_din3, width: 12
  wire :iqr_mux_sel0
  wire :iqr_mux_sel1
  wire :iqr_mux_sel2
  wire :iqr_mux_dout, width: 12
  wire :iqr_and_din1, width: 12
  wire :iqr_and_dout, width: 12
  wire :tsa_asi_data_mux_din0, width: 48
  wire :tsa_asi_data_mux_din1, width: 48
  wire :tsa_asi_data_mux_din2, width: 48
  wire :tsa_asi_data_mux_din3, width: 48
  wire :tsa_asi_data_mux_din4, width: 48
  wire :tsa_asi_data_mux_dout, width: 48
  wire :asi_data_nor_din2, width: 48
  wire :asi_data_nor_dout, width: 48
  wire :asi_data_b_buf_din, width: 46
  wire :asi_data_b_buf_dout, width: 46
  wire :asi_data_inv_din, width: 2
  wire :asi_data_inv_dout, width: 2
  wire :cmpsel_lat_dout, width: 4
  wire :mbist_mux_din0, width: 32
  wire :mbist_mux_din1, width: 32
  wire :mbist_mux_din2, width: 32
  wire :mbist_mux_din3, width: 32
  wire :mbist_mux_din4, width: 32
  wire :mbist_mux_sel0
  wire :mbist_mux_sel1
  wire :mbist_mux_sel2
  wire :mbist_mux_sel3
  wire :mbist_mux_dout, width: 32
  wire :tsd_pstate_priv_0_0
  wire :tsd_pstate_priv_1_1
  wire :tsd_pstate_priv_2_2
  wire :tsd_pstate_priv_3_3
  wire :tlu_ifu_pstate_priv_0_0
  wire :tlu_ifu_pstate_priv_1_1
  wire :tlu_ifu_pstate_priv_2_2
  wire :tlu_ifu_pstate_priv_3_3
  wire :tlu_dec_pstate_priv_0_0
  wire :tlu_dec_pstate_priv_1_1
  wire :tlu_dec_pstate_priv_2_2
  wire :tlu_dec_pstate_priv_3_3
  wire :tlu_lsu_pstate_priv_0_0
  wire :tlu_lsu_pstate_priv_1_1
  wire :tlu_lsu_pstate_priv_2_2
  wire :tlu_lsu_pstate_priv_3_3
  wire :tlu_pmu_pstate_priv_0_0
  wire :tlu_pmu_pstate_priv_1_1
  wire :tlu_pmu_pstate_priv_2_2
  wire :tlu_pmu_pstate_priv_3_3
  wire :tlu_dec_pstate_pef_0_0
  wire :tlu_dec_pstate_pef_1_1
  wire :tlu_dec_pstate_pef_2_2
  wire :tlu_dec_pstate_pef_3_3
  wire :tsd_hpstate_hpriv_0_0
  wire :tsd_hpstate_hpriv_1_1
  wire :tsd_hpstate_hpriv_2_2
  wire :tsd_hpstate_hpriv_3_3
  wire :tlu_ifu_hpstate_hpriv_0_0
  wire :tlu_ifu_hpstate_hpriv_1_1
  wire :tlu_ifu_hpstate_hpriv_2_2
  wire :tlu_ifu_hpstate_hpriv_3_3
  wire :tlu_dec_hpstate_hpriv_0_0
  wire :tlu_dec_hpstate_hpriv_1_1
  wire :tlu_dec_hpstate_hpriv_2_2
  wire :tlu_dec_hpstate_hpriv_3_3
  wire :tlu_lsu_hpstate_hpriv_0_0
  wire :tlu_lsu_hpstate_hpriv_1_1
  wire :tlu_lsu_hpstate_hpriv_2_2
  wire :tlu_lsu_hpstate_hpriv_3_3
  wire :tlu_pmu_hpstate_hpriv_0_0
  wire :tlu_pmu_hpstate_hpriv_1_1
  wire :tlu_pmu_hpstate_hpriv_2_2
  wire :tlu_pmu_hpstate_hpriv_3_3
  wire :tlu_pstate_cle_0_0
  wire :tlu_pstate_cle_1_1
  wire :tlu_pstate_cle_2_2
  wire :tlu_pstate_cle_3_3

  instance :clk_control_buf, TluTsdDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :wr_data_47_14_buf, TluTsdDpBuffMacroWidth34
  port :asi_wr_data_47_14 => [:wr_data_47_14_buf, :din]
  port [:wr_data_47_14_buf, :dout] => :wr_data_47_14_buf_dout

  instance :wr_data_07_00_buf, TluTsdDpBuffMacroWidth8
  port :asi_wr_data_07_00 => [:wr_data_07_00_buf, :din]
  port [:wr_data_07_00_buf, :dout] => :wr_data_07_00_buf_dout

  instance :asireg_lat, TluTsdDpMsffMacroMuxAopePorts5Stack48cWidth32
  port :asireg_lat_din0 => [:asireg_lat, :din0]
  port :asireg_lat_din1 => [:asireg_lat, :din1]
  port :asireg_lat_din2 => [:asireg_lat, :din2]
  port :asireg_lat_din3 => [:asireg_lat, :din3]
  port :asireg_lat_din4 => [:asireg_lat, :din4]
  port :asireg_lat_sel0 => [:asireg_lat, :sel0]
  port :asireg_lat_sel1 => [:asireg_lat, :sel1]
  port :asireg_lat_sel2 => [:asireg_lat, :sel2]
  port :asireg_lat_sel3 => [:asireg_lat, :sel3]
  port :clk => [:asireg_lat, :clk]
  port :trl_asireg_en => [:asireg_lat, :en]
  port :tcu_scan_en_wmr => [:asireg_lat, :se]
  port :asireg_lat_wmr_scanin => [:asireg_lat, :scan_in]
  port :spc_aclk_wmr => [:asireg_lat, :siclk]
  port :soclk => [:asireg_lat, :soclk]
  port :pce_ov => [:asireg_lat, :pce_ov]
  port :stop => [:asireg_lat, :stop]
  port [:asireg_lat, :dout] => :asireg_lat_dout
  port [:asireg_lat, :scan_out] => :asireg_lat_wmr_scanout

  instance :asireg_mux, TluTsdDpMuxMacroMuxAonpePorts5Stack48cWidth32
  port :asireg_mux_din0 => [:asireg_mux, :din0]
  port :asireg_mux_sel0 => [:asireg_mux, :sel0]
  port :asireg_mux_din1 => [:asireg_mux, :din1]
  port :asireg_mux_sel1 => [:asireg_mux, :sel1]
  port :asireg_mux_din2 => [:asireg_mux, :din2]
  port :asireg_mux_sel2 => [:asireg_mux, :sel2]
  port :asireg_mux_din3 => [:asireg_mux, :din3]
  port :asireg_mux_sel3 => [:asireg_mux, :sel3]
  port :asireg_mux_din4 => [:asireg_mux, :din4]
  port :asireg_mux_sel4 => [:asireg_mux, :sel4]
  port [:asireg_mux, :dout] => :asireg_mux_dout

  instance :htba3_lat, TluTsdDpMsffMacroLeft14Stack48cWidth34
  port :htba3_lat_din => [:htba3_lat, :din]
  port :clk => [:htba3_lat, :clk]
  port :htba3_lat_en => [:htba3_lat, :en]
  port :tcu_scan_en_wmr => [:htba3_lat, :se]
  port :htba3_lat_wmr_scanin => [:htba3_lat, :scan_in]
  port :spc_aclk_wmr => [:htba3_lat, :siclk]
  port :soclk => [:htba3_lat, :soclk]
  port :pce_ov => [:htba3_lat, :pce_ov]
  port :stop => [:htba3_lat, :stop]
  port [:htba3_lat, :dout] => :htba3_lat_dout
  port [:htba3_lat, :scan_out] => :htba3_lat_wmr_scanout

  instance :htba2_lat, TluTsdDpMsffMacroLeft14Stack48cWidth34
  port :htba2_lat_din => [:htba2_lat, :din]
  port :clk => [:htba2_lat, :clk]
  port :htba2_lat_en => [:htba2_lat, :en]
  port :tcu_scan_en_wmr => [:htba2_lat, :se]
  port :htba2_lat_wmr_scanin => [:htba2_lat, :scan_in]
  port :spc_aclk_wmr => [:htba2_lat, :siclk]
  port :soclk => [:htba2_lat, :soclk]
  port :pce_ov => [:htba2_lat, :pce_ov]
  port :stop => [:htba2_lat, :stop]
  port [:htba2_lat, :dout] => :htba2_lat_dout
  port [:htba2_lat, :scan_out] => :htba2_lat_wmr_scanout

  instance :htba1_lat, TluTsdDpMsffMacroLeft14Stack48cWidth34
  port :htba1_lat_din => [:htba1_lat, :din]
  port :clk => [:htba1_lat, :clk]
  port :htba1_lat_en => [:htba1_lat, :en]
  port :tcu_scan_en_wmr => [:htba1_lat, :se]
  port :htba1_lat_wmr_scanin => [:htba1_lat, :scan_in]
  port :spc_aclk_wmr => [:htba1_lat, :siclk]
  port :soclk => [:htba1_lat, :soclk]
  port :pce_ov => [:htba1_lat, :pce_ov]
  port :stop => [:htba1_lat, :stop]
  port [:htba1_lat, :dout] => :htba1_lat_dout
  port [:htba1_lat, :scan_out] => :htba1_lat_wmr_scanout

  instance :htba0_lat, TluTsdDpMsffMacroLeft14Stack48cWidth34
  port :htba0_lat_din => [:htba0_lat, :din]
  port :clk => [:htba0_lat, :clk]
  port :htba0_lat_en => [:htba0_lat, :en]
  port :tcu_scan_en_wmr => [:htba0_lat, :se]
  port :htba0_lat_wmr_scanin => [:htba0_lat, :scan_in]
  port :spc_aclk_wmr => [:htba0_lat, :siclk]
  port :soclk => [:htba0_lat, :soclk]
  port :pce_ov => [:htba0_lat, :pce_ov]
  port :stop => [:htba0_lat, :stop]
  port [:htba0_lat, :dout] => :htba0_lat_dout
  port [:htba0_lat, :scan_out] => :htba0_lat_wmr_scanout

  instance :tba3_lat, TluTsdDpMsffMacroLeft15Stack48cWidth33
  port :tba3_lat_din => [:tba3_lat, :din]
  port :clk => [:tba3_lat, :clk]
  port :tba3_lat_en => [:tba3_lat, :en]
  port :tcu_scan_en_wmr => [:tba3_lat, :se]
  port :tba3_lat_wmr_scanin => [:tba3_lat, :scan_in]
  port :spc_aclk_wmr => [:tba3_lat, :siclk]
  port :soclk => [:tba3_lat, :soclk]
  port :pce_ov => [:tba3_lat, :pce_ov]
  port :stop => [:tba3_lat, :stop]
  port [:tba3_lat, :dout] => :tba3_lat_dout
  port [:tba3_lat, :scan_out] => :tba3_lat_wmr_scanout

  instance :tba2_lat, TluTsdDpMsffMacroLeft15Stack48cWidth33
  port :tba2_lat_din => [:tba2_lat, :din]
  port :clk => [:tba2_lat, :clk]
  port :tba2_lat_en => [:tba2_lat, :en]
  port :tcu_scan_en_wmr => [:tba2_lat, :se]
  port :tba2_lat_wmr_scanin => [:tba2_lat, :scan_in]
  port :spc_aclk_wmr => [:tba2_lat, :siclk]
  port :soclk => [:tba2_lat, :soclk]
  port :pce_ov => [:tba2_lat, :pce_ov]
  port :stop => [:tba2_lat, :stop]
  port [:tba2_lat, :dout] => :tba2_lat_dout
  port [:tba2_lat, :scan_out] => :tba2_lat_wmr_scanout

  instance :tba1_lat, TluTsdDpMsffMacroLeft15Stack48cWidth33
  port :tba1_lat_din => [:tba1_lat, :din]
  port :clk => [:tba1_lat, :clk]
  port :tba1_lat_en => [:tba1_lat, :en]
  port :tcu_scan_en_wmr => [:tba1_lat, :se]
  port :tba1_lat_wmr_scanin => [:tba1_lat, :scan_in]
  port :spc_aclk_wmr => [:tba1_lat, :siclk]
  port :soclk => [:tba1_lat, :soclk]
  port :pce_ov => [:tba1_lat, :pce_ov]
  port :stop => [:tba1_lat, :stop]
  port [:tba1_lat, :dout] => :tba1_lat_dout
  port [:tba1_lat, :scan_out] => :tba1_lat_wmr_scanout

  instance :tba0_lat, TluTsdDpMsffMacroLeft15Stack48cWidth33
  port :tba0_lat_din => [:tba0_lat, :din]
  port :clk => [:tba0_lat, :clk]
  port :tba0_lat_en => [:tba0_lat, :en]
  port :tcu_scan_en_wmr => [:tba0_lat, :se]
  port :tba0_lat_wmr_scanin => [:tba0_lat, :scan_in]
  port :spc_aclk_wmr => [:tba0_lat, :siclk]
  port :soclk => [:tba0_lat, :soclk]
  port :pce_ov => [:tba0_lat, :pce_ov]
  port :stop => [:tba0_lat, :stop]
  port [:tba0_lat, :dout] => :tba0_lat_dout
  port [:tba0_lat, :scan_out] => :tba0_lat_wmr_scanout

  instance :tba_mux, TluTsdDpMuxMacroDmux8xLeft14MuxAodecPorts8Stack48cWidth34
  port :tba_mux_din0 => [:tba_mux, :din0]
  port :tba_mux_din1 => [:tba_mux, :din1]
  port :tba_mux_din2 => [:tba_mux, :din2]
  port :tba_mux_din3 => [:tba_mux, :din3]
  port :htba0 => [:tba_mux, :din4]
  port :htba1 => [:tba_mux, :din5]
  port :htba2 => [:tba_mux, :din6]
  port :htba3 => [:tba_mux, :din7]
  port :trl_tba_sel => [:tba_mux, :sel]
  port [:tba_mux, :dout] => :tba_mux_dout

  instance :pstate_lat, TluTsdDpMsffMacroMuxAonpePorts5Stack48cWidth44
  port :pstate_lat_din0 => [:pstate_lat, :din0]
  port :pstate_lat_sel0 => [:pstate_lat, :sel0]
  port :pstate_lat_din1 => [:pstate_lat, :din1]
  port :pstate_lat_sel1 => [:pstate_lat, :sel1]
  port :pstate_lat_din2 => [:pstate_lat, :din2]
  port :pstate_lat_sel2 => [:pstate_lat, :sel2]
  port :pstate_lat_din3 => [:pstate_lat, :din3]
  port :pstate_lat_sel3 => [:pstate_lat, :sel3]
  port :pstate_lat_din4 => [:pstate_lat, :din4]
  port :pstate_lat_sel4 => [:pstate_lat, :sel4]
  port :clk => [:pstate_lat, :clk]
  port :trl_pstate_en => [:pstate_lat, :en]
  port :se => [:pstate_lat, :se]
  port :pstate_lat_scanin => [:pstate_lat, :scan_in]
  port :siclk => [:pstate_lat, :siclk]
  port :soclk => [:pstate_lat, :soclk]
  port :pce_ov => [:pstate_lat, :pce_ov]
  port :stop => [:pstate_lat, :stop]
  port [:pstate_lat, :dout] => :pstate_lat_dout
  port [:pstate_lat, :scan_out] => :pstate_lat_scanout

  instance :shadow_pstate_mux, TluTsdDpMuxMacroMuxAodecPorts4Stack48cWidth11
  port :pstate0_reg => [:shadow_pstate_mux, :din0]
  port :pstate1_reg => [:shadow_pstate_mux, :din1]
  port :pstate2_reg => [:shadow_pstate_mux, :din2]
  port :pstate3_reg => [:shadow_pstate_mux, :din3]
  port :trl_shscanid => [:shadow_pstate_mux, :sel]
  port [:shadow_pstate_mux, :dout] => :shadow_pstate_mux_dout

  instance :pmu_pstate_buf, TluTsdDpBuffMacroRep1Stack48cWidth48
  port :pmu_pstate_buf_din => [:pmu_pstate_buf, :din]
  port [:pmu_pstate_buf, :dout] => :pmu_pstate_buf_dout

  instance :itlb_bypass_or, TluTsdDpOrMacroPorts2Stack4rWidth4
  port :itlb_bypass_or_din0 => [:itlb_bypass_or, :din0]
  port :itlb_bypass_or_din1 => [:itlb_bypass_or, :din1]
  port [:itlb_bypass_or, :dout] => :itlb_bypass_or_dout

  instance :itlb_bypass_buf, TluTsdDpBuffMacroRep1Stack4rWidth4
  port :tlu_itlb_bypass => [:itlb_bypass_buf, :din]
  port [:itlb_bypass_buf, :dout] => :itlb_bypass_buf_dout

  instance :asi_pstate_mux, TluTsdDpMuxMacroMuxAopePorts5Stack48cWidth44
  port :asi_pstate_mux_din0 => [:asi_pstate_mux, :din0]
  port :asi_pstate_mux_din1 => [:asi_pstate_mux, :din1]
  port :asi_pstate_mux_din2 => [:asi_pstate_mux, :din2]
  port :asi_pstate_mux_din3 => [:asi_pstate_mux, :din3]
  port :asi_pstate_mux_din4 => [:asi_pstate_mux, :din4]
  port :asi_pstate_mux_sel0 => [:asi_pstate_mux, :sel0]
  port :asi_pstate_mux_sel1 => [:asi_pstate_mux, :sel1]
  port :asi_pstate_mux_sel2 => [:asi_pstate_mux, :sel2]
  port :asi_pstate_mux_sel3 => [:asi_pstate_mux, :sel3]
  port [:asi_pstate_mux, :dout] => :asi_pstate_mux_dout

  instance :asi_hpstate_mux, TluTsdDpMuxMacroMuxAopePorts5Stack48cWidth44
  port :asi_hpstate_mux_din0 => [:asi_hpstate_mux, :din0]
  port :asi_hpstate_mux_din1 => [:asi_hpstate_mux, :din1]
  port :asi_hpstate_mux_din2 => [:asi_hpstate_mux, :din2]
  port :asi_hpstate_mux_din3 => [:asi_hpstate_mux, :din3]
  port :asi_hpstate_mux_din4 => [:asi_hpstate_mux, :din4]
  port :asi_hpstate_mux_sel0 => [:asi_hpstate_mux, :sel0]
  port :asi_hpstate_mux_sel1 => [:asi_hpstate_mux, :sel1]
  port :asi_hpstate_mux_sel2 => [:asi_hpstate_mux, :sel2]
  port :asi_hpstate_mux_sel3 => [:asi_hpstate_mux, :sel3]
  port [:asi_hpstate_mux, :dout] => :asi_hpstate_mux_dout

  instance :don_ret_mux, TluTsdDpMuxMacroMuxAopePorts5Stack48cWidth44
  port :don_ret_mux_din0 => [:don_ret_mux, :din0]
  port :don_ret_mux_din1 => [:don_ret_mux, :din1]
  port :don_ret_mux_din2 => [:don_ret_mux, :din2]
  port :don_ret_mux_din3 => [:don_ret_mux, :din3]
  port :don_ret_mux_din4 => [:don_ret_mux, :din4]
  port :don_ret_mux_sel0 => [:don_ret_mux, :sel0]
  port :don_ret_mux_sel1 => [:don_ret_mux, :sel1]
  port :don_ret_mux_sel2 => [:don_ret_mux, :sel2]
  port :don_ret_mux_sel3 => [:don_ret_mux, :sel3]
  port [:don_ret_mux, :dout] => :don_ret_mux_dout

  instance :trap_pstate_mux, TluTsdDpMuxMacroMuxAonpePorts3Stack48cWidth44
  port :trap_pstate_mux_din0 => [:trap_pstate_mux, :din0]
  port :trl_reset_trap => [:trap_pstate_mux, :sel0]
  port :trap_pstate_mux_din1 => [:trap_pstate_mux, :din1]
  port :trl_stay_in_priv => [:trap_pstate_mux, :sel1]
  port :trap_pstate_mux_din2 => [:trap_pstate_mux, :din2]
  port :trl_other_trap => [:trap_pstate_mux, :sel2]
  port [:trap_pstate_mux, :dout] => :trap_pstate_mux_dout

  instance :read_tpc_lat, TluTsdDpMsffMacroLeft1Minbuff1Stack48cWidth47
  port :read_tpc_lat_din => [:read_tpc_lat, :din]
  port :clk => [:read_tpc_lat, :clk]
  port :trl_tsd_tsa_en => [:read_tpc_lat, :en]
  port :se => [:read_tpc_lat, :se]
  port :read_tpc_lat_scanin => [:read_tpc_lat, :scan_in]
  port :siclk => [:read_tpc_lat, :siclk]
  port :soclk => [:read_tpc_lat, :soclk]
  port :pce_ov => [:read_tpc_lat, :pce_ov]
  port :stop => [:read_tpc_lat, :stop]
  port [:read_tpc_lat, :dout] => :read_tpc_lat_dout
  port [:read_tpc_lat, :scan_out] => :read_tpc_lat_scanout

  instance :read_tpc_buf, TluTsdDpBuffMacroLeft1Rep1Stack48cWidth47
  port :read_tpc_buf_din => [:read_tpc_buf, :din]
  port [:read_tpc_buf, :dout] => :read_tpc_buf_dout

  instance :read_tnpc_lat, TluTsdDpMsffMacroMinbuff1Stack48cWidth48
  port :read_tnpc_lat_din => [:read_tnpc_lat, :din]
  port :clk => [:read_tnpc_lat, :clk]
  port :trl_tsd_tsa_en => [:read_tnpc_lat, :en]
  port :se => [:read_tnpc_lat, :se]
  port :read_tnpc_lat_scanin => [:read_tnpc_lat, :scan_in]
  port :siclk => [:read_tnpc_lat, :siclk]
  port :soclk => [:read_tnpc_lat, :soclk]
  port :pce_ov => [:read_tnpc_lat, :pce_ov]
  port :stop => [:read_tnpc_lat, :stop]
  port [:read_tnpc_lat, :dout] => :read_tnpc_lat_dout
  port [:read_tnpc_lat, :scan_out] => :read_tnpc_lat_scanout

  instance :read_tnpc_buf, TluTsdDpBuffMacroRep1Stack48cWidth48
  port :read_tnpc_buf_din => [:read_tnpc_buf, :din]
  port [:read_tnpc_buf, :dout] => :read_tnpc_buf_dout

  instance :read_tstate_lat, TluTsdDpMsffMacroLeft7Minbuff1Stack48cWidth41
  port :read_tstate_lat_din => [:read_tstate_lat, :din]
  port :clk => [:read_tstate_lat, :clk]
  port :trl_tsd_tsa_en => [:read_tstate_lat, :en]
  port :se => [:read_tstate_lat, :se]
  port :read_tstate_lat_scanin => [:read_tstate_lat, :scan_in]
  port :siclk => [:read_tstate_lat, :siclk]
  port :soclk => [:read_tstate_lat, :soclk]
  port :pce_ov => [:read_tstate_lat, :pce_ov]
  port :stop => [:read_tstate_lat, :stop]
  port [:read_tstate_lat, :dout] => :read_tstate_lat_dout
  port [:read_tstate_lat, :scan_out] => :read_tstate_lat_scanout

  instance :read_tstate_buf, TluTsdDpBuffMacroLeft6Stack48cWidth42
  port :read_tstate_buf_din => [:read_tstate_buf, :din]
  port [:read_tstate_buf, :dout] => :read_tstate_buf_dout

  instance :wr_tpc_lat, TluTsdDpMsffMacroLeft1MuxAopePorts8Stack48cWidth47
  port :wr_tpc_lat_din0 => [:wr_tpc_lat, :din0]
  port :wr_tpc_lat_din1 => [:wr_tpc_lat, :din1]
  port :wr_tpc_lat_din2 => [:wr_tpc_lat, :din2]
  port :wr_tpc_lat_din3 => [:wr_tpc_lat, :din3]
  port :wr_tpc_lat_din4 => [:wr_tpc_lat, :din4]
  port :wr_tpc_lat_din5 => [:wr_tpc_lat, :din5]
  port :wr_tpc_lat_din6 => [:wr_tpc_lat, :din6]
  port :wr_tpc_lat_din7 => [:wr_tpc_lat, :din7]
  port :asi_mbist_run => [:wr_tpc_lat, :sel0]
  port :asi_wr_tpc => [:wr_tpc_lat, :sel1]
  port :asi_wr_mondo_head => [:wr_tpc_lat, :sel2]
  port :asi_wr_device_head => [:wr_tpc_lat, :sel3]
  port :asi_wr_res_err_head => [:wr_tpc_lat, :sel4]
  port :asi_wr_nonres_err_head => [:wr_tpc_lat, :sel5]
  port :trl_rmw_tsa => [:wr_tpc_lat, :sel6]
  port :clk => [:wr_tpc_lat, :clk]
  port :trl_tsd_tsa_wd_en => [:wr_tpc_lat, :en]
  port :se => [:wr_tpc_lat, :se]
  port :wr_tpc_lat_scanin => [:wr_tpc_lat, :scan_in]
  port :siclk => [:wr_tpc_lat, :siclk]
  port :soclk => [:wr_tpc_lat, :soclk]
  port :pce_ov => [:wr_tpc_lat, :pce_ov]
  port :stop => [:wr_tpc_lat, :stop]
  port [:wr_tpc_lat, :dout] => :wr_tpc_lat_dout
  port [:wr_tpc_lat, :scan_out] => :wr_tpc_lat_scanout

  instance :shadow_tpc_lat, TluTsdDpMsffMacroLeft2Minbuff1Stack48cWidth46
  port :tsd_wr_tpc => [:shadow_tpc_lat, :din]
  port :clk => [:shadow_tpc_lat, :clk]
  port :trl_capture_ss => [:shadow_tpc_lat, :en]
  port :se => [:shadow_tpc_lat, :se]
  port :shadow_tpc_lat_scanin => [:shadow_tpc_lat, :scan_in]
  port :siclk => [:shadow_tpc_lat, :siclk]
  port :soclk => [:shadow_tpc_lat, :soclk]
  port :pce_ov => [:shadow_tpc_lat, :pce_ov]
  port :stop => [:shadow_tpc_lat, :stop]
  port [:shadow_tpc_lat, :dout] => :shadow_tpc_lat_dout
  port [:shadow_tpc_lat, :scan_out] => :shadow_tpc_lat_scanout

  instance :mondo_res_err_cmp, TluTsdDpCmpMacroWidth12
  port :mondo_res_err_cmp_din0 => [:mondo_res_err_cmp, :din0]
  port :mondo_res_err_cmp_din1 => [:mondo_res_err_cmp, :din1]
  port [:mondo_res_err_cmp, :dout] => :tsd_mrqr_exc_

  instance :device_cmp, TluTsdDpCmpMacroWidth12
  port :device_cmp_din0 => [:device_cmp, :din0]
  port :device_cmp_din1 => [:device_cmp, :din1]
  port [:device_cmp, :dout] => :tsd_dqr_exc_

  instance :wr_tnpc_lat, TluTsdDpMsffMacroMuxAopePorts8Stack48cWidth48
  port :wr_tnpc_lat_din0 => [:wr_tnpc_lat, :din0]
  port :wr_tnpc_lat_din1 => [:wr_tnpc_lat, :din1]
  port :wr_tnpc_lat_din2 => [:wr_tnpc_lat, :din2]
  port :wr_tnpc_lat_din3 => [:wr_tnpc_lat, :din3]
  port :wr_tnpc_lat_din4 => [:wr_tnpc_lat, :din4]
  port :wr_tnpc_lat_din5 => [:wr_tnpc_lat, :din5]
  port :wr_tnpc_lat_din6 => [:wr_tnpc_lat, :din6]
  port :wr_tnpc_lat_din7 => [:wr_tnpc_lat, :din7]
  port :asi_wr_tnpc => [:wr_tnpc_lat, :sel0]
  port :asi_wr_tpc => [:wr_tnpc_lat, :sel1]
  port :asi_wr_mondo_tail => [:wr_tnpc_lat, :sel2]
  port :asi_wr_device_tail => [:wr_tnpc_lat, :sel3]
  port :asi_wr_res_err_tail => [:wr_tnpc_lat, :sel4]
  port :asi_wr_nonres_err_tail => [:wr_tnpc_lat, :sel5]
  port :trl_rmw_tsa => [:wr_tnpc_lat, :sel6]
  port :clk => [:wr_tnpc_lat, :clk]
  port :trl_tsd_tsa_wd_en => [:wr_tnpc_lat, :en]
  port :se => [:wr_tnpc_lat, :se]
  port :wr_tnpc_lat_scanin => [:wr_tnpc_lat, :scan_in]
  port :siclk => [:wr_tnpc_lat, :siclk]
  port :soclk => [:wr_tnpc_lat, :soclk]
  port :pce_ov => [:wr_tnpc_lat, :pce_ov]
  port :stop => [:wr_tnpc_lat, :stop]
  port [:wr_tnpc_lat, :dout] => :wr_tnpc_lat_dout
  port [:wr_tnpc_lat, :scan_out] => :wr_tnpc_lat_scanout

  instance :wr_tstate_lat, TluTsdDpMsffMacroMuxAopePorts8Stack48cWidth41
  port :wr_tstate_lat_din0 => [:wr_tstate_lat, :din0]
  port :wr_tstate_lat_din1 => [:wr_tstate_lat, :din1]
  port :wr_tstate_lat_din2 => [:wr_tstate_lat, :din2]
  port :wr_tstate_lat_din3 => [:wr_tstate_lat, :din3]
  port :wr_tstate_lat_din4 => [:wr_tstate_lat, :din4]
  port :wr_tstate_lat_din5 => [:wr_tstate_lat, :din5]
  port :wr_tstate_lat_din6 => [:wr_tstate_lat, :din6]
  port :wr_tstate_lat_din7 => [:wr_tstate_lat, :din7]
  port :asi_mbist_run => [:wr_tstate_lat, :sel0]
  port :asi_wr_tpc => [:wr_tstate_lat, :sel1]
  port :asi_wr_tnpc => [:wr_tstate_lat, :sel2]
  port :asi_wr_tstate => [:wr_tstate_lat, :sel3]
  port :asi_wr_tt => [:wr_tstate_lat, :sel4]
  port :asi_wr_htstate => [:wr_tstate_lat, :sel5]
  port :trl_save_tsa => [:wr_tstate_lat, :sel6]
  port :clk => [:wr_tstate_lat, :clk]
  port :trl_tsd_tsa_wd_en => [:wr_tstate_lat, :en]
  port :se => [:wr_tstate_lat, :se]
  port :wr_tstate_lat_scanin => [:wr_tstate_lat, :scan_in]
  port :siclk => [:wr_tstate_lat, :siclk]
  port :soclk => [:wr_tstate_lat, :soclk]
  port :pce_ov => [:wr_tstate_lat, :pce_ov]
  port :stop => [:wr_tstate_lat, :stop]
  port [:wr_tstate_lat, :dout] => :wr_tstate_lat_dout
  port [:wr_tstate_lat, :scan_out] => :wr_tstate_lat_scanout

  instance :ccr_cwp_asi_buf, TluTsdDpBuffMacroRep1Stack48cWidth30
  port :tsd_wr_data => [:ccr_cwp_asi_buf, :din]
  port [:ccr_cwp_asi_buf, :dout] => :ccr_cwp_asi_buf_dout

  instance :shadow_tt_lat, TluTsdDpMsffMacroStack48cWidth9
  port :tsd_wr_trap_type => [:shadow_tt_lat, :din]
  port :clk => [:shadow_tt_lat, :clk]
  port :trl_capture_ss => [:shadow_tt_lat, :en]
  port :se => [:shadow_tt_lat, :se]
  port :shadow_tt_lat_scanin => [:shadow_tt_lat, :scan_in]
  port :siclk => [:shadow_tt_lat, :siclk]
  port :soclk => [:shadow_tt_lat, :soclk]
  port :pce_ov => [:shadow_tt_lat, :pce_ov]
  port :stop => [:shadow_tt_lat, :stop]
  port [:shadow_tt_lat, :dout] => :shadow_tt_lat_dout
  port [:shadow_tt_lat, :scan_out] => :shadow_tt_lat_scanout

  instance :tsa_write_lat, TluTsdDpMuxMacroMuxAonpePorts4Stack48cWidth30
  port :tsa_write_lat_din0 => [:tsa_write_lat, :din0]
  port :tsa_write_lat_sel0 => [:tsa_write_lat, :sel0]
  port :tsa_write_lat_din1 => [:tsa_write_lat, :din1]
  port :tsa_write_lat_sel1 => [:tsa_write_lat, :sel1]
  port :tsa_write_lat_din2 => [:tsa_write_lat, :din2]
  port :tsa_write_lat_sel2 => [:tsa_write_lat, :sel2]
  port :tsa_write_lat_din3 => [:tsa_write_lat, :din3]
  port :tsa_write_lat_sel3 => [:tsa_write_lat, :sel3]
  port [:tsa_write_lat, :dout] => :tsa_write_lat_dout

  instance :rd_ctl_lat, TluTsdDpMsffMacroLeft11Stack48cWidth26
  port :rd_ctl_lat_din => [:rd_ctl_lat, :din]
  port :clk => [:rd_ctl_lat, :clk]
  port :rd_ctl_lat_en => [:rd_ctl_lat, :en]
  port :se => [:rd_ctl_lat, :se]
  port :rd_ctl_lat_scanin => [:rd_ctl_lat, :scan_in]
  port :siclk => [:rd_ctl_lat, :siclk]
  port :soclk => [:rd_ctl_lat, :soclk]
  port :pce_ov => [:rd_ctl_lat, :pce_ov]
  port :stop => [:rd_ctl_lat, :stop]
  port [:rd_ctl_lat, :dout] => :rd_ctl_lat_dout
  port [:rd_ctl_lat, :scan_out] => :rd_ctl_lat_scanout

  instance :asi_php_mux, TluTsdDpMuxMacroMuxAodecPorts8Stack48cWidth13
  port :arch_pstate0 => [:asi_php_mux, :din0]
  port :arch_pstate1 => [:asi_php_mux, :din1]
  port :arch_pstate2 => [:asi_php_mux, :din2]
  port :arch_pstate3 => [:asi_php_mux, :din3]
  port :arch_hpstate0 => [:asi_php_mux, :din4]
  port :arch_hpstate1 => [:asi_php_mux, :din5]
  port :arch_hpstate2 => [:asi_php_mux, :din6]
  port :arch_hpstate3 => [:asi_php_mux, :din7]
  port :rd_h_pstate_tba => [:asi_php_mux, :sel]
  port [:asi_php_mux, :dout] => :asi_php_mux_dout

  instance :asi_pstate_tba_mux, TluTsdDpMuxMacroLeft14MuxAodecPorts8Stack48cWidth34
  port :asi_pstate_tba_mux_din0 => [:asi_pstate_tba_mux, :din0]
  port :asi_pstate_tba_mux_din1 => [:asi_pstate_tba_mux, :din1]
  port :asi_pstate_tba_mux_din2 => [:asi_pstate_tba_mux, :din2]
  port :asi_pstate_tba_mux_din3 => [:asi_pstate_tba_mux, :din3]
  port :htba0 => [:asi_pstate_tba_mux, :din4]
  port :htba1 => [:asi_pstate_tba_mux, :din5]
  port :htba2 => [:asi_pstate_tba_mux, :din6]
  port :htba3 => [:asi_pstate_tba_mux, :din7]
  port :rd_h_pstate_tba => [:asi_pstate_tba_mux, :sel]
  port [:asi_pstate_tba_mux, :dout] => :asi_pstate_tba_mux_dout

  instance :asi_data_mux, TluTsdDpMuxMacroDmux8xMuxAonpePorts6Stack48cWidth48
  port :asi_data_mux_din0 => [:asi_data_mux, :din0]
  port :asi_data_mux_sel0 => [:asi_data_mux, :sel0]
  port :asi_data_mux_din1 => [:asi_data_mux, :din1]
  port :asi_data_mux_sel1 => [:asi_data_mux, :sel1]
  port :asi_data_mux_din2 => [:asi_data_mux, :din2]
  port :asi_data_mux_sel2 => [:asi_data_mux, :sel2]
  port :asi_data_mux_din3 => [:asi_data_mux, :din3]
  port :asi_data_mux_sel3 => [:asi_data_mux, :sel3]
  port :asi_h_tba => [:asi_data_mux, :din4]
  port :rd_tba_htba => [:asi_data_mux, :sel4]
  port :asi_h_pstate => [:asi_data_mux, :din5]
  port :rd_pstate_hpstate => [:asi_data_mux, :sel5]
  port [:asi_data_mux, :dout] => :asi_data_mux_dout

  instance :iqr_mux, TluTsdDpMuxMacroLeft6MuxAopePorts4Stack48cWidth12
  port :iqr_mux_din0 => [:iqr_mux, :din0]
  port :iqr_mux_din1 => [:iqr_mux, :din1]
  port :iqr_mux_din2 => [:iqr_mux, :din2]
  port :iqr_mux_din3 => [:iqr_mux, :din3]
  port :iqr_mux_sel0 => [:iqr_mux, :sel0]
  port :iqr_mux_sel1 => [:iqr_mux, :sel1]
  port :iqr_mux_sel2 => [:iqr_mux, :sel2]
  port [:iqr_mux, :dout] => :iqr_mux_dout

  instance :iqr_and, TluTsdDpAndMacroLeft6Ports2Stack48cWidth12
  port :iqr_ungated => [:iqr_and, :din0]
  port :iqr_and_din1 => [:iqr_and, :din1]
  port [:iqr_and, :dout] => :iqr_and_dout

  instance :tsa_asi_data_mux, TluTsdDpMuxMacroMuxAonpePorts5Stack48cWidth48
  port :tsa_asi_data_mux_din0 => [:tsa_asi_data_mux, :din0]
  port :rd_tpc => [:tsa_asi_data_mux, :sel0]
  port :tsa_asi_data_mux_din1 => [:tsa_asi_data_mux, :din1]
  port :rd_tnpc => [:tsa_asi_data_mux, :sel1]
  port :tsa_asi_data_mux_din2 => [:tsa_asi_data_mux, :din2]
  port :rd_tstate => [:tsa_asi_data_mux, :sel2]
  port :tsa_asi_data_mux_din3 => [:tsa_asi_data_mux, :din3]
  port :rd_tt => [:tsa_asi_data_mux, :sel3]
  port :tsa_asi_data_mux_din4 => [:tsa_asi_data_mux, :din4]
  port :rd_htstate => [:tsa_asi_data_mux, :sel4]
  port [:tsa_asi_data_mux, :dout] => :tsa_asi_data_mux_dout

  instance :asi_data_nor, TluTsdDpNorMacroPorts3Stack48cWidth48
  port :asi_data => [:asi_data_nor, :din0]
  port :tsa_asi_data => [:asi_data_nor, :din1]
  port :asi_data_nor_din2 => [:asi_data_nor, :din2]
  port [:asi_data_nor, :dout] => :asi_data_nor_dout

  instance :asi_data_b_buf, TluTsdDpBuffMacroLeft2Rep1Stack48cWidth46
  port :asi_data_b_buf_din => [:asi_data_b_buf, :din]
  port [:asi_data_b_buf, :dout] => :asi_data_b_buf_dout

  instance :asi_data_inv, TluTsdDpInvMacroStack48cWidth2
  port :asi_data_inv_din => [:asi_data_inv, :din]
  port [:asi_data_inv, :dout] => :asi_data_inv_dout

  instance :cmpsel_lat, TluTsdDpMsffMacroWidth4
  port :asi_mbist_cmpsel => [:cmpsel_lat, :din]
  port :clk => [:cmpsel_lat, :clk]
  port :asi_mbist_run => [:cmpsel_lat, :en]
  port :se => [:cmpsel_lat, :se]
  port :cmpsel_lat_scanin => [:cmpsel_lat, :scan_in]
  port :siclk => [:cmpsel_lat, :siclk]
  port :soclk => [:cmpsel_lat, :soclk]
  port :pce_ov => [:cmpsel_lat, :pce_ov]
  port :stop => [:cmpsel_lat, :stop]
  port [:cmpsel_lat, :dout] => :cmpsel_lat_dout
  port [:cmpsel_lat, :scan_out] => :cmpsel_lat_scanout

  instance :tst_mux_rep0, TluTsdDpBuffMacroDbuff32xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :mbist_mux, TluTsdDpMuxMacroMuxPgpePorts5Stack48cWidth32
  port :mbist_mux_din0 => [:mbist_mux, :din0]
  port :mbist_mux_din1 => [:mbist_mux, :din1]
  port :mbist_mux_din2 => [:mbist_mux, :din2]
  port :mbist_mux_din3 => [:mbist_mux, :din3]
  port :mbist_mux_din4 => [:mbist_mux, :din4]
  port :mbist_mux_sel0 => [:mbist_mux, :sel0]
  port :mbist_mux_sel1 => [:mbist_mux, :sel1]
  port :mbist_mux_sel2 => [:mbist_mux, :sel2]
  port :mbist_mux_sel3 => [:mbist_mux, :sel3]
  port :tcu_muxtest_rep0 => [:mbist_mux, :muxtst]
  port :test => [:mbist_mux, :test]
  port [:mbist_mux, :dout] => :mbist_mux_dout

  behavior do
    clk <= l2clk
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    tsd_shadow_pstate <= shadow_pstate
    arch_pstate3 <= cat(
      pstate3_reg[7], lit(0, width: 2), pstate3_reg[9..8], lit(0, width: 3), pstate3_reg[4..1],
      lit(0, width: 1)
    )
    arch_pstate2 <= cat(
      pstate2_reg[7], lit(0, width: 2), pstate2_reg[9..8], lit(0, width: 3), pstate2_reg[4..1],
      lit(0, width: 1)
    )
    arch_pstate1 <= cat(
      pstate1_reg[7], lit(0, width: 2), pstate1_reg[9..8], lit(0, width: 3), pstate1_reg[4..1],
      lit(0, width: 1)
    )
    arch_pstate0 <= cat(
      pstate0_reg[7], lit(0, width: 2), pstate0_reg[9..8], lit(0, width: 3), pstate0_reg[4..1],
      lit(0, width: 1)
    )
    arch_hpstate3 <= cat(
      lit(0, width: 1).replicate(2), pstate3_reg[10], lit(0, width: 1).replicate(4), pstate3_reg[5],
      lit(0, width: 1).replicate(2), pstate3_reg[6], lit(0, width: 1), pstate3_reg[0]
    )
    arch_hpstate2 <= cat(
      lit(0, width: 1).replicate(2), pstate2_reg[10], lit(0, width: 1).replicate(4), pstate2_reg[5],
      lit(0, width: 1).replicate(2), pstate2_reg[6], lit(0, width: 1), pstate2_reg[0]
    )
    arch_hpstate1 <= cat(
      lit(0, width: 1).replicate(2), pstate1_reg[10], lit(0, width: 1).replicate(4), pstate1_reg[5],
      lit(0, width: 1).replicate(2), pstate1_reg[6], lit(0, width: 1), pstate1_reg[0]
    )
    arch_hpstate0 <= cat(
      lit(0, width: 1).replicate(2), pstate0_reg[10], lit(0, width: 1).replicate(4), pstate0_reg[5],
      lit(0, width: 1).replicate(2), pstate0_reg[6], lit(0, width: 1), pstate0_reg[0]
    )
    tsd_pstate_tct <= cat(pstate3_reg[7], pstate2_reg[7], pstate1_reg[7], pstate0_reg[7])
    tlu_pstate_am <= cat(pstate3_reg[3], pstate2_reg[3], pstate1_reg[3], pstate0_reg[3])
    tsd_pstate_am <= cat(pstate3_reg[3], pstate2_reg[3], pstate1_reg[3], pstate0_reg[3])
    tsd_pstate_ie <= cat(pstate3_reg[1], pstate2_reg[1], pstate1_reg[1], pstate0_reg[1])
    tsd_hpstate_ibe <= cat(pstate3_reg[10], pstate2_reg[10], pstate1_reg[10], pstate0_reg[10])
    tsd_hpstate_red <= cat(pstate3_reg[5], pstate2_reg[5], pstate1_reg[5], pstate0_reg[5])
    tsd_hpstate_tlz <= cat(pstate3_reg[0], pstate2_reg[0], pstate1_reg[0], pstate0_reg[0])
    tsd_tpc <= tpc_mod
    tsd_tpc_oor_va <= tpc_oor_va_mod
    tsd_tnpc <= tnpc_mod
    tsd_tnpc_oor_va <= tnpc_oor_va_mod
    tsd_tnpc_nonseq <= tnpc_nonseq_mod
    tsd_ted_mra_rd_data <= cat(
      tpc_oor_va_mod_crit, tnpc_oor_va_mod_crit, tnpc_nonseq_mod_crit, gl_mod_crit, tstate_mod_crit,
      trap_type_mod_crit, tpc_mod_crit, tnpc_mod_crit
    )
    pstate_mod <= tstate_mod[13..3]
    pstate_lat_scanin <= scan_in
    read_tpc_lat_scanin <= pstate_lat_scanout
    read_tnpc_lat_scanin <= read_tpc_lat_scanout
    read_tstate_lat_scanin <= read_tnpc_lat_scanout
    wr_tpc_lat_scanin <= read_tstate_lat_scanout
    shadow_tpc_lat_scanin <= wr_tpc_lat_scanout
    wr_tnpc_lat_scanin <= shadow_tpc_lat_scanout
    wr_tstate_lat_scanin <= wr_tnpc_lat_scanout
    shadow_tt_lat_scanin <= wr_tstate_lat_scanout
    rd_ctl_lat_scanin <= shadow_tt_lat_scanout
    cmpsel_lat_scanin <= rd_ctl_lat_scanout
    scan_out <= cmpsel_lat_scanout
    asireg_lat_wmr_scanin <= wmr_scan_in
    htba3_lat_wmr_scanin <= asireg_lat_wmr_scanout
    htba2_lat_wmr_scanin <= htba3_lat_wmr_scanout
    htba1_lat_wmr_scanin <= htba2_lat_wmr_scanout
    htba0_lat_wmr_scanin <= htba1_lat_wmr_scanout
    tba3_lat_wmr_scanin <= htba0_lat_wmr_scanout
    tba2_lat_wmr_scanin <= tba3_lat_wmr_scanout
    tba1_lat_wmr_scanin <= tba2_lat_wmr_scanout
    tba0_lat_wmr_scanin <= tba1_lat_wmr_scanout
    wmr_scan_out <= tba0_lat_wmr_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    asireg_lat_din0 <= cat(asimux3, asimux2, asimux1, wr_data_07_00_buf_dout)
    asireg_lat_din1 <= cat(asimux3, asimux2, wr_data_07_00_buf_dout, asimux0)
    asireg_lat_din2 <= cat(asimux3, wr_data_07_00_buf_dout, asimux1, asimux0)
    asireg_lat_din3 <= cat(wr_data_07_00_buf_dout, asimux2, asimux1, asimux0)
    asireg_lat_din4 <= cat(asimux3, asimux2, asimux1, asimux0)
    asireg_lat_sel0 <= asi_wr_asireg[0]
    asireg_lat_sel1 <= asi_wr_asireg[1]
    asireg_lat_sel2 <= asi_wr_asireg[2]
    asireg_lat_sel3 <= asi_wr_asireg[3]
    asi0 <= asireg_lat_dout[7..0]
    asi1 <= asireg_lat_dout[15..8]
    asi2 <= asireg_lat_dout[23..16]
    asi3 <= asireg_lat_dout[31..24]
    asireg_mux_din0 <= cat(asi3, asi2, asi1, tlu_asi)
    asireg_mux_sel0 <= trl_asireg_sel[0]
    asireg_mux_din1 <= cat(asi3, asi2, tlu_asi, asi0)
    asireg_mux_sel1 <= trl_asireg_sel[1]
    asireg_mux_din2 <= cat(asi3, tlu_asi, asi1, asi0)
    asireg_mux_sel2 <= trl_asireg_sel[2]
    asireg_mux_din3 <= cat(tlu_asi, asi2, asi1, asi0)
    asireg_mux_sel3 <= trl_asireg_sel[3]
    asireg_mux_din4 <= cat(asi3, asi2, asi1, asi0)
    asireg_mux_sel4 <= trl_asireg_sel[4]
    asimux0 <= asireg_mux_dout[7..0]
    asimux1 <= asireg_mux_dout[15..8]
    asimux2 <= asireg_mux_dout[23..16]
    asimux3 <= asireg_mux_dout[31..24]
    htba3_lat_din <= wr_data_47_14_buf_dout
    htba3_lat_en <= asi_wr_htba[3]
    htba3 <= htba3_lat_dout
    htba2_lat_din <= wr_data_47_14_buf_dout
    htba2_lat_en <= asi_wr_htba[2]
    htba2 <= htba2_lat_dout
    htba1_lat_din <= wr_data_47_14_buf_dout
    htba1_lat_en <= asi_wr_htba[1]
    htba1 <= htba1_lat_dout
    htba0_lat_din <= wr_data_47_14_buf_dout
    htba0_lat_en <= asi_wr_htba[0]
    htba0 <= htba0_lat_dout
    tba3_lat_din <= wr_data_47_14_buf_dout[33..1]
    tba3_lat_en <= asi_wr_tba[3]
    tba3 <= tba3_lat_dout
    tba2_lat_din <= wr_data_47_14_buf_dout[33..1]
    tba2_lat_en <= asi_wr_tba[2]
    tba2 <= tba2_lat_dout
    tba1_lat_din <= wr_data_47_14_buf_dout[33..1]
    tba1_lat_en <= asi_wr_tba[1]
    tba1 <= tba1_lat_dout
    tba0_lat_din <= wr_data_47_14_buf_dout[33..1]
    tba0_lat_en <= asi_wr_tba[0]
    tba0 <= tba0_lat_dout
    tba_mux_din0 <= cat(tba0, trl_tl_gt_0)
    tba_mux_din1 <= cat(tba1, trl_tl_gt_0)
    tba_mux_din2 <= cat(tba2, trl_tl_gt_0)
    tba_mux_din3 <= cat(tba3, trl_tl_gt_0)
    tsd_tba <= tba_mux_dout
    pstate_lat_din0 <= cat(wdr_pstate3, wdr_pstate2, wdr_pstate1, new_pstate0)
    pstate_lat_sel0 <= trl_pstate_thread_sel[0]
    pstate_lat_din1 <= cat(wdr_pstate3, wdr_pstate2, new_pstate1, wdr_pstate0)
    pstate_lat_sel1 <= trl_pstate_thread_sel[1]
    pstate_lat_din2 <= cat(wdr_pstate3, new_pstate2, wdr_pstate1, wdr_pstate0)
    pstate_lat_sel2 <= trl_pstate_thread_sel[2]
    pstate_lat_din3 <= cat(new_pstate3, wdr_pstate2, wdr_pstate1, wdr_pstate0)
    pstate_lat_sel3 <= trl_pstate_thread_sel[3]
    pstate_lat_din4 <= cat(wdr_pstate3, wdr_pstate2, wdr_pstate1, wdr_pstate0)
    pstate_lat_sel4 <= trl_pstate_thread_sel[4]
    pstate0_reg <= pstate_lat_dout[10..0]
    pstate1_reg <= pstate_lat_dout[21..11]
    pstate2_reg <= pstate_lat_dout[32..22]
    pstate3_reg <= pstate_lat_dout[43..33]
    shadow_pstate <= shadow_pstate_mux_dout
    pmu_pstate_buf_din <= cat(
      pstate3_reg[9], pstate3_reg[6].replicate(5), pstate3_reg[4], pstate3_reg[2].replicate(5),
      pstate2_reg[9], pstate2_reg[6].replicate(5), pstate2_reg[4], pstate2_reg[2].replicate(5),
      pstate1_reg[9], pstate1_reg[6].replicate(5), pstate1_reg[4], pstate1_reg[2].replicate(5),
      pstate0_reg[9], pstate0_reg[6].replicate(5), pstate0_reg[4], pstate0_reg[2].replicate(5)
    )
    itlb_bypass_or_din0 <= cat(pstate3_reg[5], pstate2_reg[5], pstate1_reg[5], pstate0_reg[5])
    itlb_bypass_or_din1 <= cat(pstate3_reg[6], pstate2_reg[6], pstate1_reg[6], pstate0_reg[6])
    tlu_itlb_bypass <= itlb_bypass_or_dout
    tsd_itlb_bypass <= itlb_bypass_buf_dout
    asi_pstate_mux_din0 <= cat(
      pstate3_reg, pstate2_reg, pstate1_reg, pstate0_reg[10], asi_tsd_wr_data_10_08[1..0],
      asi_tsd_wr_data_12, pstate0_reg[6..5], asi_tsd_wr_data_05_00[4..1], pstate0_reg[0]
    )
    asi_pstate_mux_din1 <= cat(
      pstate3_reg, pstate2_reg, pstate1_reg[10], asi_tsd_wr_data_10_08[1..0], asi_tsd_wr_data_12,
      pstate1_reg[6..5], asi_tsd_wr_data_05_00[4..1], pstate1_reg[0], pstate0_reg
    )
    asi_pstate_mux_din2 <= cat(
      pstate3_reg, pstate2_reg[10], asi_tsd_wr_data_10_08[1..0], asi_tsd_wr_data_12,
      pstate2_reg[6..5], asi_tsd_wr_data_05_00[4..1], pstate2_reg[0], pstate1_reg, pstate0_reg
    )
    asi_pstate_mux_din3 <= cat(
      pstate3_reg[10], asi_tsd_wr_data_10_08[1..0], asi_tsd_wr_data_12, pstate3_reg[6..5],
      asi_tsd_wr_data_05_00[4..1], pstate3_reg[0], pstate2_reg, pstate1_reg, pstate0_reg
    )
    asi_pstate_mux_din4 <= cat(pstate3_reg, pstate2_reg, pstate1_reg, pstate0_reg)
    asi_pstate_mux_sel0 <= wr_pstate[0]
    asi_pstate_mux_sel1 <= wr_pstate[1]
    asi_pstate_mux_sel2 <= wr_pstate[2]
    asi_pstate_mux_sel3 <= wr_pstate[3]
    asi_pstate0 <= asi_pstate_mux_dout[10..0]
    asi_pstate1 <= asi_pstate_mux_dout[21..11]
    asi_pstate2 <= asi_pstate_mux_dout[32..22]
    asi_pstate3 <= asi_pstate_mux_dout[43..33]
    asi_hpstate_mux_din0 <= cat(
      asi_pstate3, asi_pstate2, asi_pstate1, asi_tsd_wr_data_10_08[2], asi_pstate0[9..7],
      asi_tsd_wr_data_05_00[2], asi_tsd_wr_data_05_00[5], asi_pstate0[4..1], asi_tsd_wr_data_05_00[0]
    )
    asi_hpstate_mux_din1 <= cat(
      asi_pstate3, asi_pstate2, asi_tsd_wr_data_10_08[2], asi_pstate1[9..7], asi_tsd_wr_data_05_00[2],
      asi_tsd_wr_data_05_00[5], asi_pstate1[4..1], asi_tsd_wr_data_05_00[0], asi_pstate0
    )
    asi_hpstate_mux_din2 <= cat(
      asi_pstate3, asi_tsd_wr_data_10_08[2], asi_pstate2[9..7], asi_tsd_wr_data_05_00[2],
      asi_tsd_wr_data_05_00[5], asi_pstate2[4..1], asi_tsd_wr_data_05_00[0], asi_pstate1, asi_pstate0
    )
    asi_hpstate_mux_din3 <= cat(
      asi_tsd_wr_data_10_08[2], asi_pstate3[9..7], asi_tsd_wr_data_05_00[2], asi_tsd_wr_data_05_00[5],
      asi_pstate3[4..1], asi_tsd_wr_data_05_00[0], asi_pstate2, asi_pstate1, asi_pstate0
    )
    asi_hpstate_mux_din4 <= cat(asi_pstate3, asi_pstate2, asi_pstate1, asi_pstate0)
    asi_hpstate_mux_sel0 <= wr_hpstate[0]
    asi_hpstate_mux_sel1 <= wr_hpstate[1]
    asi_hpstate_mux_sel2 <= wr_hpstate[2]
    asi_hpstate_mux_sel3 <= wr_hpstate[3]
    asi_hpstate0 <= asi_hpstate_mux_dout[10..0]
    asi_hpstate1 <= asi_hpstate_mux_dout[21..11]
    asi_hpstate2 <= asi_hpstate_mux_dout[32..22]
    asi_hpstate3 <= asi_hpstate_mux_dout[43..33]
    don_ret_mux_din0 <= cat(asi_hpstate3, asi_hpstate2, asi_hpstate1, don_ret_pstate)
    don_ret_mux_din1 <= cat(asi_hpstate3, asi_hpstate2, don_ret_pstate, asi_hpstate0)
    don_ret_mux_din2 <= cat(asi_hpstate3, don_ret_pstate, asi_hpstate1, asi_hpstate0)
    don_ret_mux_din3 <= cat(don_ret_pstate, asi_hpstate2, asi_hpstate1, asi_hpstate0)
    don_ret_mux_din4 <= cat(asi_hpstate3, asi_hpstate2, asi_hpstate1, asi_hpstate0)
    don_ret_mux_sel0 <= trl_don_ret_pstate_sel[0]
    don_ret_mux_sel1 <= trl_don_ret_pstate_sel[1]
    don_ret_mux_sel2 <= trl_don_ret_pstate_sel[2]
    don_ret_mux_sel3 <= trl_don_ret_pstate_sel[3]
    wdr_pstate0 <= don_ret_mux_dout[10..0]
    wdr_pstate1 <= don_ret_mux_dout[21..11]
    wdr_pstate2 <= don_ret_mux_dout[32..22]
    wdr_pstate3 <= don_ret_mux_dout[43..33]
    trap_pstate_mux_din0 <= lit(0xe81d03a074, width: 44)
    trap_pstate_mux_din1 <= cat(
      pstate3_reg[10], pstate3_reg[8], pstate3_reg[8], lit(0, width: 1), pstate3_reg[6],
      lit(10, width: 5), pstate3_reg[0], pstate2_reg[10], pstate2_reg[8], pstate2_reg[8],
      lit(0, width: 1), pstate2_reg[6], lit(10, width: 5), pstate2_reg[0], pstate1_reg[10],
      pstate1_reg[8], pstate1_reg[8], lit(0, width: 1), pstate1_reg[6], lit(10, width: 5),
      pstate1_reg[0], pstate0_reg[10], pstate0_reg[8], pstate0_reg[8], lit(0, width: 1),
      pstate0_reg[6], lit(10, width: 5), pstate0_reg[0]
    )
    trap_pstate_mux_din2 <= cat(
      lit(0, width: 2), pstate3_reg[8], lit(40, width: 7), pstate3_reg[0], lit(0, width: 2),
      pstate2_reg[8], lit(40, width: 7), pstate2_reg[0], lit(0, width: 2), pstate1_reg[8],
      lit(40, width: 7), pstate1_reg[0], lit(0, width: 2), pstate0_reg[8], lit(40, width: 7),
      pstate0_reg[0]
    )
    new_pstate0 <= trap_pstate_mux_dout[10..0]
    new_pstate1 <= trap_pstate_mux_dout[21..11]
    new_pstate2 <= trap_pstate_mux_dout[32..22]
    new_pstate3 <= trap_pstate_mux_dout[43..33]
    read_tpc_lat_din <= cat(tsa_tpc, tsa_tpc_oor_va)
    tpc_oor_va_mod_crit <= read_tpc_lat_dout[0]
    tpc_mod_crit <= read_tpc_lat_dout[46..1]
    read_tpc_buf_din <= cat(tpc_mod_crit, tpc_oor_va_mod_crit)
    tpc_oor_va_mod <= read_tpc_buf_dout[0]
    tpc_mod <= read_tpc_buf_dout[46..1]
    read_tnpc_lat_din <= cat(tsa_tnpc, tsa_tnpc_oor_va, tsa_tnpc_nonseq)
    tnpc_nonseq_mod_crit <= read_tnpc_lat_dout[0]
    tnpc_oor_va_mod_crit <= read_tnpc_lat_dout[1]
    tnpc_mod_crit <= read_tnpc_lat_dout[47..2]
    read_tnpc_buf_din <= cat(tnpc_mod_crit, tnpc_oor_va_mod_crit, tnpc_nonseq_mod_crit)
    tnpc_nonseq_mod <= read_tnpc_buf_dout[0]
    tnpc_oor_va_mod <= read_tnpc_buf_dout[1]
    tnpc_mod <= read_tnpc_buf_dout[47..2]
    read_tstate_lat_din <= cat(tsa_gl, tsa_rd_data, tsa_trap_type)
    trap_type_mod_crit <= read_tstate_lat_dout[8..0]
    tstate_mod_crit <= read_tstate_lat_dout[38..9]
    gl_mod_crit <= read_tstate_lat_dout[40..39]
    read_tstate_buf_din <= cat(gl_mod_crit, tstate_mod_crit, trap_type_mod_crit, tstate_mod_crit[9])
    tsd_htstate_hpriv <= read_tstate_buf_dout[0]
    trap_type_mod <= read_tstate_buf_dout[9..1]
    tstate_mod <= read_tstate_buf_dout[39..10]
    gl_mod <= read_tstate_buf_dout[41..40]
    wr_tpc_lat_din0 <= cat(
      asi_mbist_ecc_in[3..0], asi_mbist_ecc_in.replicate(5), asi_mbist_ecc_in[7..6],
      asi_mbist_ecc_in[1]
    )
    wr_tpc_lat_din1 <= cat(asi_tsa_wr_data[47..2], lit(0, width: 1))
    wr_tpc_lat_din2 <= cat(asi_tsa_wr_data[17..6], tpc_mod[33..0], tpc_oor_va_mod)
    wr_tpc_lat_din3 <= cat(tpc_mod[45..34], asi_tsa_wr_data[17..6], tpc_mod[21..0], tpc_oor_va_mod)
    wr_tpc_lat_din4 <= cat(asi_tsa_wr_data[17..6], tpc_mod[33..0], tpc_oor_va_mod)
    wr_tpc_lat_din5 <= cat(tpc_mod[45..34], asi_tsa_wr_data[17..6], tpc_mod[21..0], tpc_oor_va_mod)
    wr_tpc_lat_din6 <= cat(tpc_mod, tpc_oor_va_mod)
    wr_tpc_lat_din7 <= cat(pct_tsa_pc, pct_tsa_pc_oor_va)
    tsd_wr_tpc_oor_va <= wr_tpc_lat_dout[0]
    tsd_wr_tpc <= wr_tpc_lat_dout[46..1]
    tsd_shadow_tpc <= shadow_tpc_lat_dout
    mondo_res_err_cmp_din0 <= tsd_wr_tpc[45..34]
    mondo_res_err_cmp_din1 <= tsd_wr_tnpc[45..34]
    device_cmp_din0 <= tsd_wr_tpc[33..22]
    device_cmp_din1 <= tsd_wr_tnpc[33..22]
    wr_tnpc_lat_din0 <= cat(asi_tsa_wr_data[47..2], asi_tsa_wr_data_npc_oor_va, asi_tsa_wr_data_npc_nonseq)
    wr_tnpc_lat_din1 <= cat(tnpc_mod, tnpc_oor_va_mod, lit(1, width: 1))
    wr_tnpc_lat_din2 <= cat(asi_tsa_wr_data[17..6], tnpc_mod[33..0], tnpc_oor_va_mod, tnpc_nonseq_mod)
    wr_tnpc_lat_din3 <= cat(
      tnpc_mod[45..34], asi_tsa_wr_data[17..6], tnpc_mod[21..0], tnpc_oor_va_mod, tnpc_nonseq_mod
    )
    wr_tnpc_lat_din4 <= cat(asi_tsa_wr_data[17..6], tnpc_mod[33..0], tnpc_oor_va_mod, tnpc_nonseq_mod)
    wr_tnpc_lat_din5 <= cat(
      tnpc_mod[45..34], asi_tsa_wr_data[17..6], tnpc_mod[21..0], tnpc_oor_va_mod, tnpc_nonseq_mod
    )
    wr_tnpc_lat_din6 <= cat(tnpc_mod, tnpc_oor_va_mod, tnpc_nonseq_mod)
    wr_tnpc_lat_din7 <= cat(pct_tsa_npc, pct_tsa_npc_oor_va, pct_tsa_npc_nonseq)
    tsd_wr_tnpc_nonseq <= wr_tnpc_lat_dout[0]
    tsd_wr_tnpc_oor_va <= wr_tnpc_lat_dout[1]
    tsd_wr_tnpc <= wr_tnpc_lat_dout[47..2]
    wr_tstate_lat_din0 <= cat(asi_mbist_ecc_in[4..0], asi_mbist_ecc_in.replicate(4), asi_mbist_ecc_in[7..4])
    wr_tstate_lat_din1 <= cat(gl_mod, tstate_mod, trap_type_mod)
    wr_tstate_lat_din2 <= cat(gl_mod, tstate_mod, trap_type_mod)
    wr_tstate_lat_din3 <= cat(
      asi_tsa_wr_data[41..40], asi_tsa_wr_data[39..32], asi_tsa_wr_data[31..24], tstate_mod[13],
      asi_tsa_wr_data[17..16], asi_tsa_wr_data[20], tstate_mod[9], tstate_mod[8],
      asi_tsa_wr_data[12..9], tstate_mod[3], asi_tsa_wr_data[2..0], trap_type_mod
    )
    wr_tstate_lat_din4 <= cat(gl_mod, tstate_mod, asi_tsa_wr_data[8..0])
    wr_tstate_lat_din5 <= cat(
      gl_mod, tstate_mod[29..22], tstate_mod[21..14], asi_tsa_wr_data[10], tstate_mod[12..11],
      tstate_mod[10], asi_tsa_wr_data[2], asi_tsa_wr_data[5], tstate_mod[7..4], asi_tsa_wr_data[0],
      tstate_mod[2..0], trap_type_mod
    )
    wr_tstate_lat_din6 <= cat(gl_mod, tstate_mod, trap_type_mod)
    wr_tstate_lat_din7 <= cat(trl_tsa_gl, tsa_wr_data, trl_tsa_trap_type)
    tsd_wr_trap_type <= wr_tstate_lat_dout[8..0]
    tsd_wr_data <= wr_tstate_lat_dout[38..9]
    tsd_wr_gl <= wr_tstate_lat_dout[40..39]
    tlu_cwp <= ccr_cwp_asi_buf_dout[2..0]
    don_ret_pstate <= ccr_cwp_asi_buf_dout[13..3]
    tlu_asi <= ccr_cwp_asi_buf_dout[21..14]
    tlu_ccr <= ccr_cwp_asi_buf_dout[29..22]
    tsd_shadow_tt <= shadow_tt_lat_dout
    tsa_write_lat_din0 <= cat(exu_ccr0, asi0, pstate0_reg, fls_cwp0)
    tsa_write_lat_sel0 <= trl_thread_sel[0]
    tsa_write_lat_din1 <= cat(exu_ccr1, asi1, pstate1_reg, fls_cwp1)
    tsa_write_lat_sel1 <= trl_thread_sel[1]
    tsa_write_lat_din2 <= cat(exu_ccr2, asi2, pstate2_reg, fls_cwp2)
    tsa_write_lat_sel2 <= trl_thread_sel[2]
    tsa_write_lat_din3 <= cat(exu_ccr3, asi3, pstate3_reg, fls_cwp3)
    tsa_write_lat_sel3 <= trl_thread_sel[3]
    tsa_wr_data <= tsa_write_lat_dout
    rd_ctl_lat_din <= cat(
      asi_rd_iqr, asi_wr_pstate, asi_rd_h_pstate_tba, asi_rd_asireg, asi_rd_tba_htba,
      asi_rd_pstate_hpstate, asi_wr_hpstate, asi_rd_tpc, asi_rd_tnpc, asi_rd_tstate, asi_rd_tt,
      asi_rd_htstate, asi_rd_iqr_reg
    )
    rd_ctl_lat_en <= lit(1, width: 1)
    rd_iqr_reg <= rd_ctl_lat_dout[0]
    rd_htstate <= rd_ctl_lat_dout[1]
    rd_tt <= rd_ctl_lat_dout[2]
    rd_tstate <= rd_ctl_lat_dout[3]
    rd_tnpc <= rd_ctl_lat_dout[4]
    rd_tpc <= rd_ctl_lat_dout[5]
    wr_hpstate <= rd_ctl_lat_dout[9..6]
    rd_pstate_hpstate <= rd_ctl_lat_dout[10]
    rd_tba_htba <= rd_ctl_lat_dout[11]
    rd_asireg <= rd_ctl_lat_dout[15..12]
    rd_h_pstate_tba <= rd_ctl_lat_dout[18..16]
    wr_pstate <= rd_ctl_lat_dout[22..19]
    rd_iqr <= rd_ctl_lat_dout[25..23]
    asi_pstate_tba_mux_din0 <= cat(tba0, lit(0, width: 1))
    asi_pstate_tba_mux_din1 <= cat(tba1, lit(0, width: 1))
    asi_pstate_tba_mux_din2 <= cat(tba2, lit(0, width: 1))
    asi_pstate_tba_mux_din3 <= cat(tba3, lit(0, width: 1))
    asi_data_mux_din0 <= cat(lit(0, width: 40), asi0)
    asi_data_mux_sel0 <= rd_asireg[0]
    asi_data_mux_din1 <= cat(lit(0, width: 40), asi1)
    asi_data_mux_sel1 <= rd_asireg[1]
    asi_data_mux_din2 <= cat(lit(0, width: 40), asi2)
    asi_data_mux_sel2 <= rd_asireg[2]
    asi_data_mux_din3 <= cat(lit(0, width: 40), asi3)
    asi_data_mux_sel3 <= rd_asireg[3]
    asi_data <= asi_data_mux_dout
    iqr_mux_din0 <= tnpc_mod[33..22]
    iqr_mux_din1 <= tnpc_mod[45..34]
    iqr_mux_din2 <= tpc_mod[33..22]
    iqr_mux_din3 <= tpc_mod[45..34]
    iqr_mux_sel0 <= rd_iqr[0]
    iqr_mux_sel1 <= rd_iqr[1]
    iqr_mux_sel2 <= rd_iqr[2]
    iqr_ungated <= iqr_mux_dout
    iqr_and_din1 <= rd_iqr_reg.replicate(12)
    iqr_reg <= iqr_and_dout
    tsa_asi_data_mux_din0 <= cat(tpc_mod, lit(0, width: 2))
    tsa_asi_data_mux_din1 <= cat(tnpc_mod, lit(0, width: 2))
    tsa_asi_data_mux_din2 <= cat(
      lit(0, width: 6), gl_mod, tstate_mod[29..14], lit(0, width: 3), pstate_mod[7], lit(0, width: 2),
      pstate_mod[9..8], lit(0, width: 2), lit(0, width: 1), pstate_mod[4..1], lit(0, width: 1),
      lit(0, width: 5), tstate_mod[2..0]
    )
    tsa_asi_data_mux_din3 <= cat(lit(0, width: 39), trap_type_mod)
    tsa_asi_data_mux_din4 <= cat(
      lit(0, width: 37), pstate_mod[10], lit(0, width: 4), pstate_mod[5], lit(0, width: 2),
      pstate_mod[6], lit(0, width: 1), pstate_mod[0]
    )
    tsa_asi_data <= tsa_asi_data_mux_dout
    asi_data_nor_din2 <= cat(lit(0, width: 30), iqr_reg, lit(0, width: 6))
    asi_data_ <= asi_data_nor_dout
    asi_data_b_buf_din <= asi_data_[47..2]
    tsd_asi_data_ <= asi_data_b_buf_dout
    asi_data_inv_din <= asi_data_[1..0]
    tsd_asi_data <= asi_data_inv_dout
    cmpsel <= cmpsel_lat_dout
    mbist_mux_din0 <= tnpc_mod[31..0]
    mbist_mux_din1 <= cat(tpc_mod[17..0], tnpc_mod[45..32])
    mbist_mux_din2 <= cat(trap_type_mod[3..0], tpc_mod[45..18])
    mbist_mux_din3 <= cat(tstate_mod[26..0], trap_type_mod[8..4])
    mbist_mux_din4 <= cat(
      tel_ecc[15..10], tpc_oor_va_mod, tnpc_oor_va_mod, tel_ecc, tel_ecc[7..6], tnpc_nonseq_mod,
      gl_mod, tstate_mod[29..27]
    )
    mbist_mux_sel0 <= cmpsel[0]
    mbist_mux_sel1 <= cmpsel[1]
    mbist_mux_sel2 <= cmpsel[2]
    mbist_mux_sel3 <= cmpsel[3]
    tsd_mbist_data <= mbist_mux_dout
    asi_tsd_wr_data_crit <= cat(
      asi_tsd_wr_data_12, lit(0, width: 1), asi_tsd_wr_data_10_08, lit(0, width: 2),
      asi_tsd_wr_data_05_00
    )
    asi_h_pstate <= cat(lit(0, width: 35), asi_php_mux_dout)
    asi_h_tba <= cat(asi_pstate_tba_mux_dout, lit(0, width: 14))
    wr_data <= cat(wr_data_47_14_buf_dout, lit(0, width: 6), wr_data_07_00_buf_dout)
    tsd_pstate_priv_0_0 <= pmu_pstate_buf_dout[0]
    tsd_pstate_priv_1_1 <= pmu_pstate_buf_dout[12]
    tsd_pstate_priv_2_2 <= pmu_pstate_buf_dout[24]
    tsd_pstate_priv_3_3 <= pmu_pstate_buf_dout[36]
    tsd_pstate_priv <= cat(tsd_pstate_priv_3_3, tsd_pstate_priv_2_2, tsd_pstate_priv_1_1, tsd_pstate_priv_0_0)
    tlu_ifu_pstate_priv_0_0 <= pmu_pstate_buf_dout[1]
    tlu_ifu_pstate_priv_1_1 <= pmu_pstate_buf_dout[13]
    tlu_ifu_pstate_priv_2_2 <= pmu_pstate_buf_dout[25]
    tlu_ifu_pstate_priv_3_3 <= pmu_pstate_buf_dout[37]
    tlu_ifu_pstate_priv <= cat(
      tlu_ifu_pstate_priv_3_3, tlu_ifu_pstate_priv_2_2, tlu_ifu_pstate_priv_1_1,
      tlu_ifu_pstate_priv_0_0
    )
    tlu_dec_pstate_priv_0_0 <= pmu_pstate_buf_dout[2]
    tlu_dec_pstate_priv_1_1 <= pmu_pstate_buf_dout[14]
    tlu_dec_pstate_priv_2_2 <= pmu_pstate_buf_dout[26]
    tlu_dec_pstate_priv_3_3 <= pmu_pstate_buf_dout[38]
    tlu_dec_pstate_priv <= cat(
      tlu_dec_pstate_priv_3_3, tlu_dec_pstate_priv_2_2, tlu_dec_pstate_priv_1_1,
      tlu_dec_pstate_priv_0_0
    )
    tlu_lsu_pstate_priv_0_0 <= pmu_pstate_buf_dout[3]
    tlu_lsu_pstate_priv_1_1 <= pmu_pstate_buf_dout[15]
    tlu_lsu_pstate_priv_2_2 <= pmu_pstate_buf_dout[27]
    tlu_lsu_pstate_priv_3_3 <= pmu_pstate_buf_dout[39]
    tlu_lsu_pstate_priv <= cat(
      tlu_lsu_pstate_priv_3_3, tlu_lsu_pstate_priv_2_2, tlu_lsu_pstate_priv_1_1,
      tlu_lsu_pstate_priv_0_0
    )
    tlu_pmu_pstate_priv_0_0 <= pmu_pstate_buf_dout[4]
    tlu_pmu_pstate_priv_1_1 <= pmu_pstate_buf_dout[16]
    tlu_pmu_pstate_priv_2_2 <= pmu_pstate_buf_dout[28]
    tlu_pmu_pstate_priv_3_3 <= pmu_pstate_buf_dout[40]
    tlu_pmu_pstate_priv <= cat(
      tlu_pmu_pstate_priv_3_3, tlu_pmu_pstate_priv_2_2, tlu_pmu_pstate_priv_1_1,
      tlu_pmu_pstate_priv_0_0
    )
    tlu_dec_pstate_pef_0_0 <= pmu_pstate_buf_dout[5]
    tlu_dec_pstate_pef_1_1 <= pmu_pstate_buf_dout[17]
    tlu_dec_pstate_pef_2_2 <= pmu_pstate_buf_dout[29]
    tlu_dec_pstate_pef_3_3 <= pmu_pstate_buf_dout[41]
    tlu_dec_pstate_pef <= cat(
      tlu_dec_pstate_pef_3_3, tlu_dec_pstate_pef_2_2, tlu_dec_pstate_pef_1_1, tlu_dec_pstate_pef_0_0
    )
    tsd_hpstate_hpriv_0_0 <= pmu_pstate_buf_dout[6]
    tsd_hpstate_hpriv_1_1 <= pmu_pstate_buf_dout[18]
    tsd_hpstate_hpriv_2_2 <= pmu_pstate_buf_dout[30]
    tsd_hpstate_hpriv_3_3 <= pmu_pstate_buf_dout[42]
    tsd_hpstate_hpriv <= cat(tsd_hpstate_hpriv_3_3, tsd_hpstate_hpriv_2_2, tsd_hpstate_hpriv_1_1, tsd_hpstate_hpriv_0_0)
    tlu_ifu_hpstate_hpriv_0_0 <= pmu_pstate_buf_dout[7]
    tlu_ifu_hpstate_hpriv_1_1 <= pmu_pstate_buf_dout[19]
    tlu_ifu_hpstate_hpriv_2_2 <= pmu_pstate_buf_dout[31]
    tlu_ifu_hpstate_hpriv_3_3 <= pmu_pstate_buf_dout[43]
    tlu_ifu_hpstate_hpriv <= cat(
      tlu_ifu_hpstate_hpriv_3_3, tlu_ifu_hpstate_hpriv_2_2, tlu_ifu_hpstate_hpriv_1_1,
      tlu_ifu_hpstate_hpriv_0_0
    )
    tlu_dec_hpstate_hpriv_0_0 <= pmu_pstate_buf_dout[8]
    tlu_dec_hpstate_hpriv_1_1 <= pmu_pstate_buf_dout[20]
    tlu_dec_hpstate_hpriv_2_2 <= pmu_pstate_buf_dout[32]
    tlu_dec_hpstate_hpriv_3_3 <= pmu_pstate_buf_dout[44]
    tlu_dec_hpstate_hpriv <= cat(
      tlu_dec_hpstate_hpriv_3_3, tlu_dec_hpstate_hpriv_2_2, tlu_dec_hpstate_hpriv_1_1,
      tlu_dec_hpstate_hpriv_0_0
    )
    tlu_lsu_hpstate_hpriv_0_0 <= pmu_pstate_buf_dout[9]
    tlu_lsu_hpstate_hpriv_1_1 <= pmu_pstate_buf_dout[21]
    tlu_lsu_hpstate_hpriv_2_2 <= pmu_pstate_buf_dout[33]
    tlu_lsu_hpstate_hpriv_3_3 <= pmu_pstate_buf_dout[45]
    tlu_lsu_hpstate_hpriv <= cat(
      tlu_lsu_hpstate_hpriv_3_3, tlu_lsu_hpstate_hpriv_2_2, tlu_lsu_hpstate_hpriv_1_1,
      tlu_lsu_hpstate_hpriv_0_0
    )
    tlu_pmu_hpstate_hpriv_0_0 <= pmu_pstate_buf_dout[10]
    tlu_pmu_hpstate_hpriv_1_1 <= pmu_pstate_buf_dout[22]
    tlu_pmu_hpstate_hpriv_2_2 <= pmu_pstate_buf_dout[34]
    tlu_pmu_hpstate_hpriv_3_3 <= pmu_pstate_buf_dout[46]
    tlu_pmu_hpstate_hpriv <= cat(
      tlu_pmu_hpstate_hpriv_3_3, tlu_pmu_hpstate_hpriv_2_2, tlu_pmu_hpstate_hpriv_1_1,
      tlu_pmu_hpstate_hpriv_0_0
    )
    tlu_pstate_cle_0_0 <= pmu_pstate_buf_dout[11]
    tlu_pstate_cle_1_1 <= pmu_pstate_buf_dout[23]
    tlu_pstate_cle_2_2 <= pmu_pstate_buf_dout[35]
    tlu_pstate_cle_3_3 <= pmu_pstate_buf_dout[47]
    tlu_pstate_cle <= cat(tlu_pstate_cle_3_3, tlu_pstate_cle_2_2, tlu_pstate_cle_1_1, tlu_pstate_cle_0_0)
  end
end
