# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_dcs_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_dcs_dp.v:35 (fixed configuration)
class LsuDcsDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dcs_dp"
  end

  input :l2clk
  input :scan_in
  input :wmr_scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk_wmr
  input :spc_aclk
  input :spc_bclk
  input :lb_scan_en_wmr
  output :scan_out
  output :wmr_scan_out
  input :const_cpuid, width: 3
  input :dec_lsu_tid0_d, width: 2
  input :dec_lsu_tid1_d, width: 2
  input :dec_lsu_tg_d
  input :dcc_ld_inst_unqual_e
  input :dcc_ctxt_tid0_d, width: 2
  input :dcc_ctxt_tid1_d, width: 2
  input :dcc_ctxt_tg_d
  input :dcc_tid_m, width: 3
  input :dcc_tid_b, width: 3
  input :dcc_asi_reload_sel, width: 8
  input :dcc_wr_wtchpt, width: 8
  input :dcc_wr_lsu_ctl_reg, width: 8
  input :dcc_wr_pwr_mgmt
  input :dcc_rd_lsu_ctl_reg_b
  input :dcc_rd_diag_reg_b
  input :dcc_rd_core_id_b
  input :dcc_rd_intr_id_b
  input :dcc_rd_rhs_asi_b
  input :dcc_rd_diag_dca_b
  input :dcc_rd_error_inj_b
  input :dcc_rd_pwr_mgmt_b
  input :dcc_wr_error_inj_w
  input :dcc_p0ctxt_rd_m
  input :dcc_p1ctxt_rd_m
  input :dcc_s0ctxt_rd_m
  input :dcc_s1ctxt_rd_m
  input :dcc_pid_rd_m
  input :dcc_wtchpt_sel_m
  input :dcc_wtchpt_rd_b
  input :dcc_pctxt_sel_e
  input :dcc_sctxt_sel_e
  input :dcc_dcs_memref_e
  input :dcc_direct_map
  input :dcc_asi_store_b
  input :dcc_asi_load_m
  input :dcc_asi_load_b
  input :lsu_ifu_direct_map
  input :asc_wr_p0ctxt, width: 8
  input :asc_wr_p1ctxt, width: 8
  input :asc_wr_s0ctxt, width: 8
  input :asc_wr_s1ctxt, width: 8
  input :asc_wr_pid, width: 8
  input :asc_wrasi, width: 8
  input :tlu_asi_0, width: 8
  input :tlu_asi_1, width: 8
  input :tlu_lsu_clear_ctl_reg_, width: 8
  input :dca_rparity_b, width: 8
  input :sbd_st_data_b, width: 48
  input :tgd_ldxa_asi_data_b, width: 64
  input :asd_asi_data, width: 13
  input :lsu_va_m, width: 21
  output :lsu_va_b, width: 21
  output :dcs_asi_d, width: 8
  output :dcs_context0_e, width: 13
  output :dcs_context1_e, width: 13
  output :dcs_pid_e, width: 3
  output :dcs_ldxa_asi_data_w, width: 64
  output :dcs_watchpoint_m, width: 45
  output :dcs_dc_enable, width: 8
  output :dcs_wpt_mask_m, width: 8
  output :dcs_wpt_enable_m, width: 2
  output :dcs_wpt_mode_m, width: 2
  output :dcs_dmmu_enable_d
  output :lsu_immu_enable, width: 8
  output :lsu_ic_enable, width: 8
  output :lsu_context_b, width: 13
  output :lsu_asi_error_inject, width: 32
  output :lsu_asi_pwr_mgmt, width: 16
  output :dcs_memref_m

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :siclk_wmr
  wire :scan_en_wmr
  wire :dff_in_data_scanin
  wire :dff_in_data_scanout
  wire :wsr_data_w, width: 48
  wire :asi_data_in, width: 13
  wire :reload_asi_0, width: 8
  wire :asi_state0, width: 8
  wire :asi_state0_in, width: 8
  wire :asi_state1, width: 8
  wire :asi_state1_in, width: 8
  wire :asi_state2, width: 8
  wire :asi_state2_in, width: 8
  wire :asi_state3, width: 8
  wire :asi_state3_in, width: 8
  wire :reload_asi_1, width: 8
  wire :asi_state4, width: 8
  wire :asi_state4_in, width: 8
  wire :asi_state5, width: 8
  wire :asi_state5_in, width: 8
  wire :asi_state6, width: 8
  wire :asi_state6_in, width: 8
  wire :asi_state7, width: 8
  wire :asi_state7_in, width: 8
  wire :wr_p1ctxt_, width: 8
  wire :wr_s1ctxt_, width: 8
  wire :wr_p0ctxt_, width: 8
  wire :wr_s0ctxt_, width: 8
  wire :wr_pid_, width: 8
  wire :wr_p1ctxt, width: 8
  wire :wr_s1ctxt, width: 8
  wire :wr_p0ctxt, width: 8
  wire :wr_s0ctxt, width: 8
  wire :wr_pid, width: 8
  wire :p0ctxt_0, width: 13
  wire :p0ctxt_0_in, width: 13
  wire :p0ctxt_1, width: 13
  wire :p0ctxt_1_in, width: 13
  wire :p0ctxt_2, width: 13
  wire :p0ctxt_2_in, width: 13
  wire :p0ctxt_3, width: 13
  wire :p0ctxt_3_in, width: 13
  wire :p0ctxt_4, width: 13
  wire :p0ctxt_4_in, width: 13
  wire :p0ctxt_5, width: 13
  wire :p0ctxt_5_in, width: 13
  wire :p0ctxt_6, width: 13
  wire :p0ctxt_6_in, width: 13
  wire :p0ctxt_7, width: 13
  wire :p0ctxt_7_in, width: 13
  wire :p1ctxt_0, width: 13
  wire :p1ctxt_0_in, width: 13
  wire :p1ctxt_1, width: 13
  wire :p1ctxt_1_in, width: 13
  wire :p1ctxt_2, width: 13
  wire :p1ctxt_2_in, width: 13
  wire :p1ctxt_3, width: 13
  wire :p1ctxt_3_in, width: 13
  wire :p1ctxt_4, width: 13
  wire :p1ctxt_4_in, width: 13
  wire :p1ctxt_5, width: 13
  wire :p1ctxt_5_in, width: 13
  wire :p1ctxt_6, width: 13
  wire :p1ctxt_6_in, width: 13
  wire :p1ctxt_7, width: 13
  wire :p1ctxt_7_in, width: 13
  wire :s0ctxt_0, width: 13
  wire :s0ctxt_0_in, width: 13
  wire :s0ctxt_1, width: 13
  wire :s0ctxt_1_in, width: 13
  wire :s0ctxt_2, width: 13
  wire :s0ctxt_2_in, width: 13
  wire :s0ctxt_3, width: 13
  wire :s0ctxt_3_in, width: 13
  wire :s0ctxt_4, width: 13
  wire :s0ctxt_4_in, width: 13
  wire :s0ctxt_5, width: 13
  wire :s0ctxt_5_in, width: 13
  wire :s0ctxt_6, width: 13
  wire :s0ctxt_6_in, width: 13
  wire :s0ctxt_7, width: 13
  wire :s0ctxt_7_in, width: 13
  wire :s1ctxt_0, width: 13
  wire :s1ctxt_0_in, width: 13
  wire :s1ctxt_1, width: 13
  wire :s1ctxt_1_in, width: 13
  wire :s1ctxt_2, width: 13
  wire :s1ctxt_2_in, width: 13
  wire :s1ctxt_3, width: 13
  wire :s1ctxt_3_in, width: 13
  wire :s1ctxt_4, width: 13
  wire :s1ctxt_4_in, width: 13
  wire :s1ctxt_5, width: 13
  wire :s1ctxt_5_in, width: 13
  wire :s1ctxt_6, width: 13
  wire :s1ctxt_6_in, width: 13
  wire :s1ctxt_7, width: 13
  wire :s1ctxt_7_in, width: 13
  wire :pid0, width: 3
  wire :pid0_in, width: 3
  wire :pid1, width: 3
  wire :pid1_in, width: 3
  wire :pid2, width: 3
  wire :pid2_in, width: 3
  wire :pid3, width: 3
  wire :pid3_in, width: 3
  wire :pid4, width: 3
  wire :pid4_in, width: 3
  wire :pid5, width: 3
  wire :pid5_in, width: 3
  wire :pid6, width: 3
  wire :pid6_in, width: 3
  wire :pid7, width: 3
  wire :pid7_in, width: 3
  wire :dff_state0_wmr_scanin
  wire :dff_state0_wmr_scanout
  wire :state0, width: 63
  wire :dff_state1_wmr_scanin
  wire :dff_state1_wmr_scanout
  wire :state1, width: 63
  wire :dff_state2_wmr_scanin
  wire :dff_state2_wmr_scanout
  wire :state2, width: 63
  wire :dff_state3_wmr_scanin
  wire :dff_state3_wmr_scanout
  wire :state3, width: 63
  wire :dff_state4_wmr_scanin
  wire :dff_state4_wmr_scanout
  wire :state4, width: 63
  wire :dff_state5_wmr_scanin
  wire :dff_state5_wmr_scanout
  wire :state5, width: 63
  wire :dff_state6_wmr_scanin
  wire :dff_state6_wmr_scanout
  wire :state6, width: 63
  wire :dff_state7_wmr_scanin
  wire :dff_state7_wmr_scanout
  wire :state7, width: 63
  wire :state_tg0, width: 63
  wire :state_tg1, width: 63
  wire :dmmu_enable, width: 8
  wire :dmmu_enable_tg0
  wire :dmmu_enable_tg1
  wire :dff_mx_ctxt_scanin
  wire :dff_mx_ctxt_scanout
  wire :dcs_p1ctxt_e, width: 13
  wire :dcs_s1ctxt_e, width: 13
  wire :dcs_p0ctxt_e, width: 13
  wire :dcs_s0ctxt_e, width: 13
  wire :context0_e, width: 13
  wire :context1_e, width: 13
  wire :dff_context_m_scanin
  wire :dff_context_m_scanout
  wire :memref_m
  wire :dcs_context0_m, width: 13
  wire :dff_context_b_scanin
  wire :dff_context_b_scanout
  wire :lsu_ctl_reg_m, width: 5
  wire :dcs_context0_b, width: 13
  wire :dcs_wpt_mode_b, width: 2
  wire :dcs_wpt_mask_b, width: 8
  wire :dcs_wpt_enable_b, width: 2
  wire :lsu_ctl_reg_b, width: 5
  wire :dff_state_m_scanin
  wire :dff_state_m_scanout
  wire :dcs_pid_m, width: 3
  wire :dcs_p1ctxt_m, width: 13
  wire :dcs_s1ctxt_m, width: 13
  wire :dcs_p0ctxt_m, width: 13
  wire :dcs_s0ctxt_m, width: 13
  wire :ldxa_asi_data_m, width: 13
  wire :dff_stg_b_scanin
  wire :dff_stg_b_scanout
  wire :watchpoint_m, width: 45
  wire :stg_b, width: 47
  wire :ldxa_asi_data_b, width: 13
  wire :watchpoint_b, width: 45
  wire :core_id, width: 6
  wire :max_core_id, width: 6
  wire :max_strand_id, width: 6
  wire :ldxa_asi_data_b_2, width: 64
  wire :dff_asi_w_scanin
  wire :dff_asi_w_scanout
  wire :dff_watchpoint_0_wmr_scanin
  wire :dff_watchpoint_0_wmr_scanout
  wire :watchpoint0, width: 45
  wire :dff_watchpoint_1_wmr_scanin
  wire :dff_watchpoint_1_wmr_scanout
  wire :watchpoint1, width: 45
  wire :dff_watchpoint_2_wmr_scanin
  wire :dff_watchpoint_2_wmr_scanout
  wire :watchpoint2, width: 45
  wire :dff_watchpoint_3_wmr_scanin
  wire :dff_watchpoint_3_wmr_scanout
  wire :watchpoint3, width: 45
  wire :dff_watchpoint_4_wmr_scanin
  wire :dff_watchpoint_4_wmr_scanout
  wire :watchpoint4, width: 45
  wire :dff_watchpoint_5_wmr_scanin
  wire :dff_watchpoint_5_wmr_scanout
  wire :watchpoint5, width: 45
  wire :dff_watchpoint_6_wmr_scanin
  wire :dff_watchpoint_6_wmr_scanout
  wire :watchpoint6, width: 45
  wire :dff_watchpoint_7_wmr_scanin
  wire :dff_watchpoint_7_wmr_scanout
  wire :watchpoint7, width: 45
  wire :watchpoint_mx_m, width: 45
  wire :ctl_reg0_in, width: 17
  wire :ctl_reg1_in, width: 17
  wire :ctl_reg2_in, width: 17
  wire :ctl_reg3_in, width: 17
  wire :ctl_reg4_in, width: 17
  wire :ctl_reg5_in, width: 17
  wire :ctl_reg6_in, width: 17
  wire :ctl_reg7_in, width: 17
  wire :dff_lsu_ctl_0_scanin
  wire :dff_lsu_ctl_0_scanout
  wire :wpt_mode_0, width: 2
  wire :wpt_mask_0, width: 8
  wire :wpt_enable_0, width: 2
  wire :spec_enable, width: 8
  wire :immu_enable, width: 8
  wire :dc_enable, width: 8
  wire :ic_enable, width: 8
  wire :dff_lsu_ctl_1_scanin
  wire :dff_lsu_ctl_1_scanout
  wire :wpt_mode_1, width: 2
  wire :wpt_mask_1, width: 8
  wire :wpt_enable_1, width: 2
  wire :dff_lsu_ctl_2_scanin
  wire :dff_lsu_ctl_2_scanout
  wire :wpt_mode_2, width: 2
  wire :wpt_mask_2, width: 8
  wire :wpt_enable_2, width: 2
  wire :dff_lsu_ctl_3_scanin
  wire :dff_lsu_ctl_3_scanout
  wire :wpt_mode_3, width: 2
  wire :wpt_mask_3, width: 8
  wire :wpt_enable_3, width: 2
  wire :dff_lsu_ctl_4_scanin
  wire :dff_lsu_ctl_4_scanout
  wire :wpt_mode_4, width: 2
  wire :wpt_mask_4, width: 8
  wire :wpt_enable_4, width: 2
  wire :dff_lsu_ctl_5_scanin
  wire :dff_lsu_ctl_5_scanout
  wire :wpt_mode_5, width: 2
  wire :wpt_mask_5, width: 8
  wire :wpt_enable_5, width: 2
  wire :dff_lsu_ctl_6_scanin
  wire :dff_lsu_ctl_6_scanout
  wire :wpt_mode_6, width: 2
  wire :wpt_mask_6, width: 8
  wire :wpt_enable_6, width: 2
  wire :dff_lsu_ctl_7_scanin
  wire :dff_lsu_ctl_7_scanout
  wire :wpt_mode_7, width: 2
  wire :wpt_mask_7, width: 8
  wire :wpt_enable_7, width: 2
  wire :lsu_ctl_mx, width: 17
  wire :dff_error_inject_scanin
  wire :dff_error_inject_scanout
  wire :asi_error_inject, width: 32
  wire :dff_pwr_mgmt_scanin
  wire :dff_pwr_mgmt_scanout
  wire :asi_pwr_mgmt, width: 16
  wire :dff_va_b_scanin
  wire :dff_va_b_scanout
  wire :va_b, width: 21
  wire :test_rep0_din, width: 6
  wire :test_rep0_dout, width: 6
  wire :dff_in_data_dout, width: 48
  wire :asi_data_buf_dout, width: 13
  wire :mx_asi_state0_din1, width: 8
  wire :mx_asi_state0_sel0
  wire :mx_asi_state0_sel1
  wire :mx_asi_state0_dout, width: 8
  wire :mx_asi_state1_din1, width: 8
  wire :mx_asi_state1_sel0
  wire :mx_asi_state1_sel1
  wire :mx_asi_state1_dout, width: 8
  wire :mx_asi_state2_din1, width: 8
  wire :mx_asi_state2_sel0
  wire :mx_asi_state2_sel1
  wire :mx_asi_state2_dout, width: 8
  wire :mx_asi_state3_din1, width: 8
  wire :mx_asi_state3_sel0
  wire :mx_asi_state3_sel1
  wire :mx_asi_state3_dout, width: 8
  wire :mx_asi_state4_din1, width: 8
  wire :mx_asi_state4_sel0
  wire :mx_asi_state4_sel1
  wire :mx_asi_state4_dout, width: 8
  wire :mx_asi_state5_din1, width: 8
  wire :mx_asi_state5_sel0
  wire :mx_asi_state5_sel1
  wire :mx_asi_state5_dout, width: 8
  wire :mx_asi_state6_din1, width: 8
  wire :mx_asi_state6_sel0
  wire :mx_asi_state6_sel1
  wire :mx_asi_state6_dout, width: 8
  wire :mx_asi_state7_din1, width: 8
  wire :mx_asi_state7_sel0
  wire :mx_asi_state7_sel1
  wire :mx_asi_state7_dout, width: 8
  wire :inv_sel0_din, width: 10
  wire :inv_sel0_dout, width: 10
  wire :inv_sel1_din, width: 10
  wire :inv_sel1_dout, width: 10
  wire :inv_sel2_din, width: 10
  wire :inv_sel2_dout, width: 10
  wire :inv_sel3_din, width: 10
  wire :inv_sel3_dout, width: 10
  wire :inv_sel4_din, width: 10
  wire :inv_sel4_dout, width: 10
  wire :inv_sel5_din, width: 10
  wire :inv_sel5_dout, width: 10
  wire :inv_sel6_din, width: 10
  wire :inv_sel6_dout, width: 10
  wire :inv_sel7_din, width: 10
  wire :inv_sel7_dout, width: 10
  wire :mx_p0ctxt_0_sel0
  wire :mx_p0ctxt_0_sel1
  wire :mx_p0ctxt_0_dout, width: 13
  wire :mx_p0ctxt_1_sel0
  wire :mx_p0ctxt_1_sel1
  wire :mx_p0ctxt_1_dout, width: 13
  wire :mx_p0ctxt_2_sel0
  wire :mx_p0ctxt_2_sel1
  wire :mx_p0ctxt_2_dout, width: 13
  wire :mx_p0ctxt_3_sel0
  wire :mx_p0ctxt_3_sel1
  wire :mx_p0ctxt_3_dout, width: 13
  wire :mx_p0ctxt_4_sel0
  wire :mx_p0ctxt_4_sel1
  wire :mx_p0ctxt_4_dout, width: 13
  wire :mx_p0ctxt_5_sel0
  wire :mx_p0ctxt_5_sel1
  wire :mx_p0ctxt_5_dout, width: 13
  wire :mx_p0ctxt_6_sel0
  wire :mx_p0ctxt_6_sel1
  wire :mx_p0ctxt_6_dout, width: 13
  wire :mx_p0ctxt_7_sel0
  wire :mx_p0ctxt_7_sel1
  wire :mx_p0ctxt_7_dout, width: 13
  wire :mx_p1ctxt_0_sel0
  wire :mx_p1ctxt_0_sel1
  wire :mx_p1ctxt_0_dout, width: 13
  wire :mx_p1ctxt_1_sel0
  wire :mx_p1ctxt_1_sel1
  wire :mx_p1ctxt_1_dout, width: 13
  wire :mx_p1ctxt_2_sel0
  wire :mx_p1ctxt_2_sel1
  wire :mx_p1ctxt_2_dout, width: 13
  wire :mx_p1ctxt_3_sel0
  wire :mx_p1ctxt_3_sel1
  wire :mx_p1ctxt_3_dout, width: 13
  wire :mx_p1ctxt_4_sel0
  wire :mx_p1ctxt_4_sel1
  wire :mx_p1ctxt_4_dout, width: 13
  wire :mx_p1ctxt_5_sel0
  wire :mx_p1ctxt_5_sel1
  wire :mx_p1ctxt_5_dout, width: 13
  wire :mx_p1ctxt_6_sel0
  wire :mx_p1ctxt_6_sel1
  wire :mx_p1ctxt_6_dout, width: 13
  wire :mx_p1ctxt_7_sel0
  wire :mx_p1ctxt_7_sel1
  wire :mx_p1ctxt_7_dout, width: 13
  wire :mx_s0ctxt_0_sel0
  wire :mx_s0ctxt_0_sel1
  wire :mx_s0ctxt_0_dout, width: 13
  wire :mx_s0ctxt_1_sel0
  wire :mx_s0ctxt_1_sel1
  wire :mx_s0ctxt_1_dout, width: 13
  wire :mx_s0ctxt_2_sel0
  wire :mx_s0ctxt_2_sel1
  wire :mx_s0ctxt_2_dout, width: 13
  wire :mx_s0ctxt_3_sel0
  wire :mx_s0ctxt_3_sel1
  wire :mx_s0ctxt_3_dout, width: 13
  wire :mx_s0ctxt_4_sel0
  wire :mx_s0ctxt_4_sel1
  wire :mx_s0ctxt_4_dout, width: 13
  wire :mx_s0ctxt_5_sel0
  wire :mx_s0ctxt_5_sel1
  wire :mx_s0ctxt_5_dout, width: 13
  wire :mx_s0ctxt_6_sel0
  wire :mx_s0ctxt_6_sel1
  wire :mx_s0ctxt_6_dout, width: 13
  wire :mx_s0ctxt_7_sel0
  wire :mx_s0ctxt_7_sel1
  wire :mx_s0ctxt_7_dout, width: 13
  wire :mx_s1ctxt_0_sel0
  wire :mx_s1ctxt_0_sel1
  wire :mx_s1ctxt_0_dout, width: 13
  wire :mx_s1ctxt_1_sel0
  wire :mx_s1ctxt_1_sel1
  wire :mx_s1ctxt_1_dout, width: 13
  wire :mx_s1ctxt_2_sel0
  wire :mx_s1ctxt_2_sel1
  wire :mx_s1ctxt_2_dout, width: 13
  wire :mx_s1ctxt_3_sel0
  wire :mx_s1ctxt_3_sel1
  wire :mx_s1ctxt_3_dout, width: 13
  wire :mx_s1ctxt_4_sel0
  wire :mx_s1ctxt_4_sel1
  wire :mx_s1ctxt_4_dout, width: 13
  wire :mx_s1ctxt_5_sel0
  wire :mx_s1ctxt_5_sel1
  wire :mx_s1ctxt_5_dout, width: 13
  wire :mx_s1ctxt_6_sel0
  wire :mx_s1ctxt_6_sel1
  wire :mx_s1ctxt_6_dout, width: 13
  wire :mx_s1ctxt_7_sel0
  wire :mx_s1ctxt_7_sel1
  wire :mx_s1ctxt_7_dout, width: 13
  wire :mx_pid0_din0, width: 3
  wire :mx_pid0_sel0
  wire :mx_pid0_sel1
  wire :mx_pid0_dout, width: 3
  wire :mx_pid1_din0, width: 3
  wire :mx_pid1_sel0
  wire :mx_pid1_sel1
  wire :mx_pid1_dout, width: 3
  wire :mx_pid2_din0, width: 3
  wire :mx_pid2_sel0
  wire :mx_pid2_sel1
  wire :mx_pid2_dout, width: 3
  wire :mx_pid3_din0, width: 3
  wire :mx_pid3_sel0
  wire :mx_pid3_sel1
  wire :mx_pid3_dout, width: 3
  wire :mx_pid4_din0, width: 3
  wire :mx_pid4_sel0
  wire :mx_pid4_sel1
  wire :mx_pid4_dout, width: 3
  wire :mx_pid5_din0, width: 3
  wire :mx_pid5_sel0
  wire :mx_pid5_sel1
  wire :mx_pid5_dout, width: 3
  wire :mx_pid6_din0, width: 3
  wire :mx_pid6_sel0
  wire :mx_pid6_sel1
  wire :mx_pid6_dout, width: 3
  wire :mx_pid7_din0, width: 3
  wire :mx_pid7_sel0
  wire :mx_pid7_sel1
  wire :mx_pid7_dout, width: 3
  wire :dff_state0_din, width: 63
  wire :dff_state0_en
  wire :dff_state0_dout, width: 63
  wire :dff_state1_din, width: 63
  wire :dff_state1_en
  wire :dff_state1_dout, width: 63
  wire :dff_state2_din, width: 63
  wire :dff_state2_en
  wire :dff_state2_dout, width: 63
  wire :dff_state3_din, width: 63
  wire :dff_state3_en
  wire :dff_state3_dout, width: 63
  wire :dff_state4_din, width: 63
  wire :dff_state4_en
  wire :dff_state4_dout, width: 63
  wire :dff_state5_din, width: 63
  wire :dff_state5_en
  wire :dff_state5_dout, width: 63
  wire :dff_state6_din, width: 63
  wire :dff_state6_en
  wire :dff_state6_dout, width: 63
  wire :dff_state7_din, width: 63
  wire :dff_state7_en
  wire :dff_state7_dout, width: 63
  wire :mx_ctxt0_din0, width: 55
  wire :mx_ctxt0_din1, width: 55
  wire :mx_ctxt0_din2, width: 55
  wire :mx_ctxt0_din3, width: 55
  wire :mx_ctxt0_dout, width: 55
  wire :mx_ctxt1_din0, width: 55
  wire :mx_ctxt1_din1, width: 55
  wire :mx_ctxt1_din2, width: 55
  wire :mx_ctxt1_din3, width: 55
  wire :mx_ctxt1_dout, width: 55
  wire :mx_asi0_din0, width: 9
  wire :mx_asi0_din1, width: 9
  wire :mx_asi0_din2, width: 9
  wire :mx_asi0_din3, width: 9
  wire :mx_asi0_dout, width: 9
  wire :mx_asi1_din0, width: 9
  wire :mx_asi1_din1, width: 9
  wire :mx_asi1_din2, width: 9
  wire :mx_asi1_din3, width: 9
  wire :mx_asi1_dout, width: 9
  wire :dff_mx_ctxt_din0, width: 55
  wire :dff_mx_ctxt_din1, width: 55
  wire :dff_mx_ctxt_en
  wire :dff_mx_ctxt_dout, width: 55
  wire :mx_asi_din0, width: 9
  wire :mx_asi_din1, width: 9
  wire :mx_asi_dout, width: 9
  wire :mx_context0_dout, width: 13
  wire :buf_context0_dout, width: 13
  wire :mx_context1_dout, width: 13
  wire :buf_context1_dout, width: 13
  wire :dff_context_m_din, width: 14
  wire :dff_context_m_dout, width: 14
  wire :dff_context_b_din, width: 30
  wire :dff_context_b_dout, width: 30
  wire :context_buf_dout, width: 13
  wire :dff_state_m_din, width: 55
  wire :dff_state_m_dout, width: 55
  wire :mx_state_rd_din4, width: 13
  wire :mx_state_rd_dout, width: 13
  wire :dff_stg_b_din0, width: 47
  wire :dff_stg_b_din1, width: 47
  wire :dff_stg_b_dout, width: 47
  wire :mx_asi_b_din0, width: 64
  wire :mx_asi_b_din1, width: 64
  wire :mx_asi_b_din2, width: 64
  wire :mx_asi_b_din3, width: 64
  wire :mx_asi_b_din4, width: 64
  wire :mx_asi_b_din5, width: 64
  wire :mx_asi_b_din6, width: 64
  wire :mx_asi_b_din7, width: 64
  wire :mx_asi_b_dout, width: 64
  wire :dff_asi_w_din0, width: 64
  wire :dff_asi_w_dout, width: 64
  wire :dff_watchpoint_0_din, width: 45
  wire :dff_watchpoint_0_en
  wire :dff_watchpoint_0_dout, width: 45
  wire :dff_watchpoint_1_din, width: 45
  wire :dff_watchpoint_1_en
  wire :dff_watchpoint_1_dout, width: 45
  wire :dff_watchpoint_2_din, width: 45
  wire :dff_watchpoint_2_en
  wire :dff_watchpoint_2_dout, width: 45
  wire :dff_watchpoint_3_din, width: 45
  wire :dff_watchpoint_3_en
  wire :dff_watchpoint_3_dout, width: 45
  wire :dff_watchpoint_4_din, width: 45
  wire :dff_watchpoint_4_en
  wire :dff_watchpoint_4_dout, width: 45
  wire :dff_watchpoint_5_din, width: 45
  wire :dff_watchpoint_5_en
  wire :dff_watchpoint_5_dout, width: 45
  wire :dff_watchpoint_6_din, width: 45
  wire :dff_watchpoint_6_en
  wire :dff_watchpoint_6_dout, width: 45
  wire :dff_watchpoint_7_din, width: 45
  wire :dff_watchpoint_7_en
  wire :dff_watchpoint_7_dout, width: 45
  wire :mx_watchpoint_dout, width: 45
  wire :buf_watchpoint_dout, width: 45
  wire :clr_ctl_0_din0, width: 17
  wire :clr_ctl_0_din1, width: 17
  wire :clr_ctl_0_dout, width: 17
  wire :clr_ctl_1_din0, width: 17
  wire :clr_ctl_1_din1, width: 17
  wire :clr_ctl_1_dout, width: 17
  wire :clr_ctl_2_din0, width: 17
  wire :clr_ctl_2_din1, width: 17
  wire :clr_ctl_2_dout, width: 17
  wire :clr_ctl_3_din0, width: 17
  wire :clr_ctl_3_din1, width: 17
  wire :clr_ctl_3_dout, width: 17
  wire :clr_ctl_4_din0, width: 17
  wire :clr_ctl_4_din1, width: 17
  wire :clr_ctl_4_dout, width: 17
  wire :clr_ctl_5_din0, width: 17
  wire :clr_ctl_5_din1, width: 17
  wire :clr_ctl_5_dout, width: 17
  wire :clr_ctl_6_din0, width: 17
  wire :clr_ctl_6_din1, width: 17
  wire :clr_ctl_6_dout, width: 17
  wire :clr_ctl_7_din0, width: 17
  wire :clr_ctl_7_din1, width: 17
  wire :clr_ctl_7_dout, width: 17
  wire :dff_lsu_ctl_0_en
  wire :dff_lsu_ctl_0_dout, width: 17
  wire :dff_lsu_ctl_1_en
  wire :dff_lsu_ctl_1_dout, width: 17
  wire :dff_lsu_ctl_2_en
  wire :dff_lsu_ctl_2_dout, width: 17
  wire :dff_lsu_ctl_3_en
  wire :dff_lsu_ctl_3_dout, width: 17
  wire :dff_lsu_ctl_4_en
  wire :dff_lsu_ctl_4_dout, width: 17
  wire :dff_lsu_ctl_5_en
  wire :dff_lsu_ctl_5_dout, width: 17
  wire :dff_lsu_ctl_6_en
  wire :dff_lsu_ctl_6_dout, width: 17
  wire :dff_lsu_ctl_7_en
  wire :dff_lsu_ctl_7_dout, width: 17
  wire :buf_lsu_ctl_0_din, width: 3
  wire :buf_lsu_ctl_0_dout, width: 3
  wire :buf_lsu_ctl_1_din, width: 3
  wire :buf_lsu_ctl_1_dout, width: 3
  wire :buf_lsu_ctl_2_din, width: 3
  wire :buf_lsu_ctl_2_dout, width: 3
  wire :buf_lsu_ctl_3_din, width: 3
  wire :buf_lsu_ctl_3_dout, width: 3
  wire :buf_lsu_ctl_4_din, width: 3
  wire :buf_lsu_ctl_4_dout, width: 3
  wire :buf_lsu_ctl_5_din, width: 3
  wire :buf_lsu_ctl_5_dout, width: 3
  wire :buf_lsu_ctl_6_din, width: 3
  wire :buf_lsu_ctl_6_dout, width: 3
  wire :buf_lsu_ctl_7_din, width: 3
  wire :buf_lsu_ctl_7_dout, width: 3
  wire :mx_lsu_ctl_din0, width: 17
  wire :mx_lsu_ctl_din1, width: 17
  wire :mx_lsu_ctl_din2, width: 17
  wire :mx_lsu_ctl_din3, width: 17
  wire :mx_lsu_ctl_din4, width: 17
  wire :mx_lsu_ctl_din5, width: 17
  wire :mx_lsu_ctl_din6, width: 17
  wire :mx_lsu_ctl_din7, width: 17
  wire :mx_lsu_ctl_dout, width: 17
  wire :buf_lsu_ctl_dout, width: 17
  wire :dff_error_inject_din, width: 32
  wire :dff_error_inject_dout, width: 32
  wire :buf_error_inject_dout, width: 32
  wire :dff_pwr_mgmt_din, width: 16
  wire :dff_pwr_mgmt_dout, width: 16
  wire :buf_pwr_mgmt_dout, width: 16
  wire :dff_va_b_din, width: 37
  wire :dff_va_b_en
  wire :dff_va_b_dout, width: 37
  wire :buf_va_b_dout, width: 21
  wire :wr_pid_0_0
  wire :wr_pid_1_1
  wire :wr_pid_2_2
  wire :wr_pid_3_3
  wire :wr_pid_4_4
  wire :wr_pid_5_5
  wire :wr_pid_6_6
  wire :wr_pid_7_7
  wire :wr_s0ctxt_0_0
  wire :wr_s0ctxt_1_1
  wire :wr_s0ctxt_2_2
  wire :wr_s0ctxt_3_3
  wire :wr_s0ctxt_4_4
  wire :wr_s0ctxt_5_5
  wire :wr_s0ctxt_6_6
  wire :wr_s0ctxt_7_7
  wire :wr_p0ctxt_0_0
  wire :wr_p0ctxt_1_1
  wire :wr_p0ctxt_2_2
  wire :wr_p0ctxt_3_3
  wire :wr_p0ctxt_4_4
  wire :wr_p0ctxt_5_5
  wire :wr_p0ctxt_6_6
  wire :wr_p0ctxt_7_7
  wire :wr_s1ctxt_0_0
  wire :wr_s1ctxt_1_1
  wire :wr_s1ctxt_2_2
  wire :wr_s1ctxt_3_3
  wire :wr_s1ctxt_4_4
  wire :wr_s1ctxt_5_5
  wire :wr_s1ctxt_6_6
  wire :wr_s1ctxt_7_7
  wire :wr_p1ctxt_0_0
  wire :wr_p1ctxt_1_1
  wire :wr_p1ctxt_2_2
  wire :wr_p1ctxt_3_3
  wire :wr_p1ctxt_4_4
  wire :wr_p1ctxt_5_5
  wire :wr_p1ctxt_6_6
  wire :wr_p1ctxt_7_7
  wire :wr_pid__0_0
  wire :wr_pid__1_1
  wire :wr_pid__2_2
  wire :wr_pid__3_3
  wire :wr_pid__4_4
  wire :wr_pid__5_5
  wire :wr_pid__6_6
  wire :wr_pid__7_7
  wire :wr_s0ctxt__0_0
  wire :wr_s0ctxt__1_1
  wire :wr_s0ctxt__2_2
  wire :wr_s0ctxt__3_3
  wire :wr_s0ctxt__4_4
  wire :wr_s0ctxt__5_5
  wire :wr_s0ctxt__6_6
  wire :wr_s0ctxt__7_7
  wire :wr_p0ctxt__0_0
  wire :wr_p0ctxt__1_1
  wire :wr_p0ctxt__2_2
  wire :wr_p0ctxt__3_3
  wire :wr_p0ctxt__4_4
  wire :wr_p0ctxt__5_5
  wire :wr_p0ctxt__6_6
  wire :wr_p0ctxt__7_7
  wire :wr_s1ctxt__0_0
  wire :wr_s1ctxt__1_1
  wire :wr_s1ctxt__2_2
  wire :wr_s1ctxt__3_3
  wire :wr_s1ctxt__4_4
  wire :wr_s1ctxt__5_5
  wire :wr_s1ctxt__6_6
  wire :wr_s1ctxt__7_7
  wire :wr_p1ctxt__0_0
  wire :wr_p1ctxt__1_1
  wire :wr_p1ctxt__2_2
  wire :wr_p1ctxt__3_3
  wire :wr_p1ctxt__4_4
  wire :wr_p1ctxt__5_5
  wire :wr_p1ctxt__6_6
  wire :wr_p1ctxt__7_7
  wire :state_tg0_7_0, width: 8
  wire :state_tg1_7_0, width: 8
  wire :ic_enable_0_0
  wire :ic_enable_1_1
  wire :ic_enable_2_2
  wire :ic_enable_3_3
  wire :ic_enable_4_4
  wire :ic_enable_5_5
  wire :ic_enable_6_6
  wire :ic_enable_7_7
  wire :dc_enable_0_0
  wire :dc_enable_1_1
  wire :dc_enable_2_2
  wire :dc_enable_3_3
  wire :dc_enable_4_4
  wire :dc_enable_5_5
  wire :dc_enable_6_6
  wire :dc_enable_7_7
  wire :immu_enable_0_0
  wire :immu_enable_1_1
  wire :immu_enable_2_2
  wire :immu_enable_3_3
  wire :immu_enable_4_4
  wire :immu_enable_5_5
  wire :immu_enable_6_6
  wire :immu_enable_7_7
  wire :dmmu_enable_0_0
  wire :dmmu_enable_1_1
  wire :dmmu_enable_2_2
  wire :dmmu_enable_3_3
  wire :dmmu_enable_4_4
  wire :dmmu_enable_5_5
  wire :dmmu_enable_6_6
  wire :dmmu_enable_7_7
  wire :spec_enable_0_0
  wire :spec_enable_1_1
  wire :spec_enable_2_2
  wire :spec_enable_3_3
  wire :spec_enable_4_4
  wire :spec_enable_5_5
  wire :spec_enable_6_6
  wire :spec_enable_7_7
  wire :lsu_ic_enable_0_0
  wire :lsu_ic_enable_1_1
  wire :lsu_ic_enable_2_2
  wire :lsu_ic_enable_3_3
  wire :lsu_ic_enable_4_4
  wire :lsu_ic_enable_5_5
  wire :lsu_ic_enable_6_6
  wire :lsu_ic_enable_7_7
  wire :dcs_dc_enable_0_0
  wire :dcs_dc_enable_1_1
  wire :dcs_dc_enable_2_2
  wire :dcs_dc_enable_3_3
  wire :dcs_dc_enable_4_4
  wire :dcs_dc_enable_5_5
  wire :dcs_dc_enable_6_6
  wire :dcs_dc_enable_7_7
  wire :lsu_immu_enable_0_0
  wire :lsu_immu_enable_1_1
  wire :lsu_immu_enable_2_2
  wire :lsu_immu_enable_3_3
  wire :lsu_immu_enable_4_4
  wire :lsu_immu_enable_5_5
  wire :lsu_immu_enable_6_6
  wire :lsu_immu_enable_7_7

  instance :test_rep0, LsuDcsDpBuffMacroDbuff32xRep1StackNoneWidth6
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :dff_in_data, LsuDcsDpMsffMacroLeft16Stack64cWidth48
  port :sbd_st_data_b => [:dff_in_data, :din]
  port :l2clk => [:dff_in_data, :clk]
  port :dcc_asi_store_b => [:dff_in_data, :en]
  port :se => [:dff_in_data, :se]
  port :dff_in_data_scanin => [:dff_in_data, :scan_in]
  port :siclk => [:dff_in_data, :siclk]
  port :soclk => [:dff_in_data, :soclk]
  port :pce_ov => [:dff_in_data, :pce_ov]
  port :stop => [:dff_in_data, :stop]
  port [:dff_in_data, :dout] => :dff_in_data_dout
  port [:dff_in_data, :scan_out] => :dff_in_data_scanout

  instance :asi_data_buf, LsuDcsDpBuffMacroDbuff16xRep1Width13
  port :asd_asi_data => [:asi_data_buf, :din]
  port [:asi_data_buf, :dout] => :asi_data_buf_dout

  instance :mx_asi_state0, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_0 => [:mx_asi_state0, :din0]
  port :mx_asi_state0_din1 => [:mx_asi_state0, :din1]
  port :asi_state0 => [:mx_asi_state0, :din2]
  port :mx_asi_state0_sel0 => [:mx_asi_state0, :sel0]
  port :mx_asi_state0_sel1 => [:mx_asi_state0, :sel1]
  port [:mx_asi_state0, :dout] => :mx_asi_state0_dout

  instance :mx_asi_state1, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_0 => [:mx_asi_state1, :din0]
  port :mx_asi_state1_din1 => [:mx_asi_state1, :din1]
  port :asi_state1 => [:mx_asi_state1, :din2]
  port :mx_asi_state1_sel0 => [:mx_asi_state1, :sel0]
  port :mx_asi_state1_sel1 => [:mx_asi_state1, :sel1]
  port [:mx_asi_state1, :dout] => :mx_asi_state1_dout

  instance :mx_asi_state2, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_0 => [:mx_asi_state2, :din0]
  port :mx_asi_state2_din1 => [:mx_asi_state2, :din1]
  port :asi_state2 => [:mx_asi_state2, :din2]
  port :mx_asi_state2_sel0 => [:mx_asi_state2, :sel0]
  port :mx_asi_state2_sel1 => [:mx_asi_state2, :sel1]
  port [:mx_asi_state2, :dout] => :mx_asi_state2_dout

  instance :mx_asi_state3, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_0 => [:mx_asi_state3, :din0]
  port :mx_asi_state3_din1 => [:mx_asi_state3, :din1]
  port :asi_state3 => [:mx_asi_state3, :din2]
  port :mx_asi_state3_sel0 => [:mx_asi_state3, :sel0]
  port :mx_asi_state3_sel1 => [:mx_asi_state3, :sel1]
  port [:mx_asi_state3, :dout] => :mx_asi_state3_dout

  instance :mx_asi_state4, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_1 => [:mx_asi_state4, :din0]
  port :mx_asi_state4_din1 => [:mx_asi_state4, :din1]
  port :asi_state4 => [:mx_asi_state4, :din2]
  port :mx_asi_state4_sel0 => [:mx_asi_state4, :sel0]
  port :mx_asi_state4_sel1 => [:mx_asi_state4, :sel1]
  port [:mx_asi_state4, :dout] => :mx_asi_state4_dout

  instance :mx_asi_state5, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_1 => [:mx_asi_state5, :din0]
  port :mx_asi_state5_din1 => [:mx_asi_state5, :din1]
  port :asi_state5 => [:mx_asi_state5, :din2]
  port :mx_asi_state5_sel0 => [:mx_asi_state5, :sel0]
  port :mx_asi_state5_sel1 => [:mx_asi_state5, :sel1]
  port [:mx_asi_state5, :dout] => :mx_asi_state5_dout

  instance :mx_asi_state6, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_1 => [:mx_asi_state6, :din0]
  port :mx_asi_state6_din1 => [:mx_asi_state6, :din1]
  port :asi_state6 => [:mx_asi_state6, :din2]
  port :mx_asi_state6_sel0 => [:mx_asi_state6, :sel0]
  port :mx_asi_state6_sel1 => [:mx_asi_state6, :sel1]
  port [:mx_asi_state6, :dout] => :mx_asi_state6_dout

  instance :mx_asi_state7, LsuDcsDpMuxMacroMuxAopePorts3Stack8rWidth8
  port :reload_asi_1 => [:mx_asi_state7, :din0]
  port :mx_asi_state7_din1 => [:mx_asi_state7, :din1]
  port :asi_state7 => [:mx_asi_state7, :din2]
  port :mx_asi_state7_sel0 => [:mx_asi_state7, :sel0]
  port :mx_asi_state7_sel1 => [:mx_asi_state7, :sel1]
  port [:mx_asi_state7, :dout] => :mx_asi_state7_dout

  instance :inv_sel0, LsuDcsDpInvMacroWidth10
  port :inv_sel0_din => [:inv_sel0, :din]
  port [:inv_sel0, :dout] => :inv_sel0_dout

  instance :inv_sel1, LsuDcsDpInvMacroWidth10
  port :inv_sel1_din => [:inv_sel1, :din]
  port [:inv_sel1, :dout] => :inv_sel1_dout

  instance :inv_sel2, LsuDcsDpInvMacroWidth10
  port :inv_sel2_din => [:inv_sel2, :din]
  port [:inv_sel2, :dout] => :inv_sel2_dout

  instance :inv_sel3, LsuDcsDpInvMacroWidth10
  port :inv_sel3_din => [:inv_sel3, :din]
  port [:inv_sel3, :dout] => :inv_sel3_dout

  instance :inv_sel4, LsuDcsDpInvMacroWidth10
  port :inv_sel4_din => [:inv_sel4, :din]
  port [:inv_sel4, :dout] => :inv_sel4_dout

  instance :inv_sel5, LsuDcsDpInvMacroWidth10
  port :inv_sel5_din => [:inv_sel5, :din]
  port [:inv_sel5, :dout] => :inv_sel5_dout

  instance :inv_sel6, LsuDcsDpInvMacroWidth10
  port :inv_sel6_din => [:inv_sel6, :din]
  port [:inv_sel6, :dout] => :inv_sel6_dout

  instance :inv_sel7, LsuDcsDpInvMacroWidth10
  port :inv_sel7_din => [:inv_sel7, :din]
  port [:inv_sel7, :dout] => :inv_sel7_dout

  instance :mx_p0ctxt_0, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_0, :din0]
  port :mx_p0ctxt_0_sel0 => [:mx_p0ctxt_0, :sel0]
  port :p0ctxt_0 => [:mx_p0ctxt_0, :din1]
  port :mx_p0ctxt_0_sel1 => [:mx_p0ctxt_0, :sel1]
  port [:mx_p0ctxt_0, :dout] => :mx_p0ctxt_0_dout

  instance :mx_p0ctxt_1, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_1, :din0]
  port :mx_p0ctxt_1_sel0 => [:mx_p0ctxt_1, :sel0]
  port :p0ctxt_1 => [:mx_p0ctxt_1, :din1]
  port :mx_p0ctxt_1_sel1 => [:mx_p0ctxt_1, :sel1]
  port [:mx_p0ctxt_1, :dout] => :mx_p0ctxt_1_dout

  instance :mx_p0ctxt_2, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_2, :din0]
  port :mx_p0ctxt_2_sel0 => [:mx_p0ctxt_2, :sel0]
  port :p0ctxt_2 => [:mx_p0ctxt_2, :din1]
  port :mx_p0ctxt_2_sel1 => [:mx_p0ctxt_2, :sel1]
  port [:mx_p0ctxt_2, :dout] => :mx_p0ctxt_2_dout

  instance :mx_p0ctxt_3, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_3, :din0]
  port :mx_p0ctxt_3_sel0 => [:mx_p0ctxt_3, :sel0]
  port :p0ctxt_3 => [:mx_p0ctxt_3, :din1]
  port :mx_p0ctxt_3_sel1 => [:mx_p0ctxt_3, :sel1]
  port [:mx_p0ctxt_3, :dout] => :mx_p0ctxt_3_dout

  instance :mx_p0ctxt_4, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_4, :din0]
  port :mx_p0ctxt_4_sel0 => [:mx_p0ctxt_4, :sel0]
  port :p0ctxt_4 => [:mx_p0ctxt_4, :din1]
  port :mx_p0ctxt_4_sel1 => [:mx_p0ctxt_4, :sel1]
  port [:mx_p0ctxt_4, :dout] => :mx_p0ctxt_4_dout

  instance :mx_p0ctxt_5, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_5, :din0]
  port :mx_p0ctxt_5_sel0 => [:mx_p0ctxt_5, :sel0]
  port :p0ctxt_5 => [:mx_p0ctxt_5, :din1]
  port :mx_p0ctxt_5_sel1 => [:mx_p0ctxt_5, :sel1]
  port [:mx_p0ctxt_5, :dout] => :mx_p0ctxt_5_dout

  instance :mx_p0ctxt_6, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_6, :din0]
  port :mx_p0ctxt_6_sel0 => [:mx_p0ctxt_6, :sel0]
  port :p0ctxt_6 => [:mx_p0ctxt_6, :din1]
  port :mx_p0ctxt_6_sel1 => [:mx_p0ctxt_6, :sel1]
  port [:mx_p0ctxt_6, :dout] => :mx_p0ctxt_6_dout

  instance :mx_p0ctxt_7, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p0ctxt_7, :din0]
  port :mx_p0ctxt_7_sel0 => [:mx_p0ctxt_7, :sel0]
  port :p0ctxt_7 => [:mx_p0ctxt_7, :din1]
  port :mx_p0ctxt_7_sel1 => [:mx_p0ctxt_7, :sel1]
  port [:mx_p0ctxt_7, :dout] => :mx_p0ctxt_7_dout

  instance :mx_p1ctxt_0, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_0, :din0]
  port :mx_p1ctxt_0_sel0 => [:mx_p1ctxt_0, :sel0]
  port :p1ctxt_0 => [:mx_p1ctxt_0, :din1]
  port :mx_p1ctxt_0_sel1 => [:mx_p1ctxt_0, :sel1]
  port [:mx_p1ctxt_0, :dout] => :mx_p1ctxt_0_dout

  instance :mx_p1ctxt_1, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_1, :din0]
  port :mx_p1ctxt_1_sel0 => [:mx_p1ctxt_1, :sel0]
  port :p1ctxt_1 => [:mx_p1ctxt_1, :din1]
  port :mx_p1ctxt_1_sel1 => [:mx_p1ctxt_1, :sel1]
  port [:mx_p1ctxt_1, :dout] => :mx_p1ctxt_1_dout

  instance :mx_p1ctxt_2, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_2, :din0]
  port :mx_p1ctxt_2_sel0 => [:mx_p1ctxt_2, :sel0]
  port :p1ctxt_2 => [:mx_p1ctxt_2, :din1]
  port :mx_p1ctxt_2_sel1 => [:mx_p1ctxt_2, :sel1]
  port [:mx_p1ctxt_2, :dout] => :mx_p1ctxt_2_dout

  instance :mx_p1ctxt_3, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_3, :din0]
  port :mx_p1ctxt_3_sel0 => [:mx_p1ctxt_3, :sel0]
  port :p1ctxt_3 => [:mx_p1ctxt_3, :din1]
  port :mx_p1ctxt_3_sel1 => [:mx_p1ctxt_3, :sel1]
  port [:mx_p1ctxt_3, :dout] => :mx_p1ctxt_3_dout

  instance :mx_p1ctxt_4, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_4, :din0]
  port :mx_p1ctxt_4_sel0 => [:mx_p1ctxt_4, :sel0]
  port :p1ctxt_4 => [:mx_p1ctxt_4, :din1]
  port :mx_p1ctxt_4_sel1 => [:mx_p1ctxt_4, :sel1]
  port [:mx_p1ctxt_4, :dout] => :mx_p1ctxt_4_dout

  instance :mx_p1ctxt_5, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_5, :din0]
  port :mx_p1ctxt_5_sel0 => [:mx_p1ctxt_5, :sel0]
  port :p1ctxt_5 => [:mx_p1ctxt_5, :din1]
  port :mx_p1ctxt_5_sel1 => [:mx_p1ctxt_5, :sel1]
  port [:mx_p1ctxt_5, :dout] => :mx_p1ctxt_5_dout

  instance :mx_p1ctxt_6, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_6, :din0]
  port :mx_p1ctxt_6_sel0 => [:mx_p1ctxt_6, :sel0]
  port :p1ctxt_6 => [:mx_p1ctxt_6, :din1]
  port :mx_p1ctxt_6_sel1 => [:mx_p1ctxt_6, :sel1]
  port [:mx_p1ctxt_6, :dout] => :mx_p1ctxt_6_dout

  instance :mx_p1ctxt_7, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_p1ctxt_7, :din0]
  port :mx_p1ctxt_7_sel0 => [:mx_p1ctxt_7, :sel0]
  port :p1ctxt_7 => [:mx_p1ctxt_7, :din1]
  port :mx_p1ctxt_7_sel1 => [:mx_p1ctxt_7, :sel1]
  port [:mx_p1ctxt_7, :dout] => :mx_p1ctxt_7_dout

  instance :mx_s0ctxt_0, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_0, :din0]
  port :mx_s0ctxt_0_sel0 => [:mx_s0ctxt_0, :sel0]
  port :s0ctxt_0 => [:mx_s0ctxt_0, :din1]
  port :mx_s0ctxt_0_sel1 => [:mx_s0ctxt_0, :sel1]
  port [:mx_s0ctxt_0, :dout] => :mx_s0ctxt_0_dout

  instance :mx_s0ctxt_1, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_1, :din0]
  port :mx_s0ctxt_1_sel0 => [:mx_s0ctxt_1, :sel0]
  port :s0ctxt_1 => [:mx_s0ctxt_1, :din1]
  port :mx_s0ctxt_1_sel1 => [:mx_s0ctxt_1, :sel1]
  port [:mx_s0ctxt_1, :dout] => :mx_s0ctxt_1_dout

  instance :mx_s0ctxt_2, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_2, :din0]
  port :mx_s0ctxt_2_sel0 => [:mx_s0ctxt_2, :sel0]
  port :s0ctxt_2 => [:mx_s0ctxt_2, :din1]
  port :mx_s0ctxt_2_sel1 => [:mx_s0ctxt_2, :sel1]
  port [:mx_s0ctxt_2, :dout] => :mx_s0ctxt_2_dout

  instance :mx_s0ctxt_3, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_3, :din0]
  port :mx_s0ctxt_3_sel0 => [:mx_s0ctxt_3, :sel0]
  port :s0ctxt_3 => [:mx_s0ctxt_3, :din1]
  port :mx_s0ctxt_3_sel1 => [:mx_s0ctxt_3, :sel1]
  port [:mx_s0ctxt_3, :dout] => :mx_s0ctxt_3_dout

  instance :mx_s0ctxt_4, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_4, :din0]
  port :mx_s0ctxt_4_sel0 => [:mx_s0ctxt_4, :sel0]
  port :s0ctxt_4 => [:mx_s0ctxt_4, :din1]
  port :mx_s0ctxt_4_sel1 => [:mx_s0ctxt_4, :sel1]
  port [:mx_s0ctxt_4, :dout] => :mx_s0ctxt_4_dout

  instance :mx_s0ctxt_5, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_5, :din0]
  port :mx_s0ctxt_5_sel0 => [:mx_s0ctxt_5, :sel0]
  port :s0ctxt_5 => [:mx_s0ctxt_5, :din1]
  port :mx_s0ctxt_5_sel1 => [:mx_s0ctxt_5, :sel1]
  port [:mx_s0ctxt_5, :dout] => :mx_s0ctxt_5_dout

  instance :mx_s0ctxt_6, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_6, :din0]
  port :mx_s0ctxt_6_sel0 => [:mx_s0ctxt_6, :sel0]
  port :s0ctxt_6 => [:mx_s0ctxt_6, :din1]
  port :mx_s0ctxt_6_sel1 => [:mx_s0ctxt_6, :sel1]
  port [:mx_s0ctxt_6, :dout] => :mx_s0ctxt_6_dout

  instance :mx_s0ctxt_7, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s0ctxt_7, :din0]
  port :mx_s0ctxt_7_sel0 => [:mx_s0ctxt_7, :sel0]
  port :s0ctxt_7 => [:mx_s0ctxt_7, :din1]
  port :mx_s0ctxt_7_sel1 => [:mx_s0ctxt_7, :sel1]
  port [:mx_s0ctxt_7, :dout] => :mx_s0ctxt_7_dout

  instance :mx_s1ctxt_0, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_0, :din0]
  port :mx_s1ctxt_0_sel0 => [:mx_s1ctxt_0, :sel0]
  port :s1ctxt_0 => [:mx_s1ctxt_0, :din1]
  port :mx_s1ctxt_0_sel1 => [:mx_s1ctxt_0, :sel1]
  port [:mx_s1ctxt_0, :dout] => :mx_s1ctxt_0_dout

  instance :mx_s1ctxt_1, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_1, :din0]
  port :mx_s1ctxt_1_sel0 => [:mx_s1ctxt_1, :sel0]
  port :s1ctxt_1 => [:mx_s1ctxt_1, :din1]
  port :mx_s1ctxt_1_sel1 => [:mx_s1ctxt_1, :sel1]
  port [:mx_s1ctxt_1, :dout] => :mx_s1ctxt_1_dout

  instance :mx_s1ctxt_2, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_2, :din0]
  port :mx_s1ctxt_2_sel0 => [:mx_s1ctxt_2, :sel0]
  port :s1ctxt_2 => [:mx_s1ctxt_2, :din1]
  port :mx_s1ctxt_2_sel1 => [:mx_s1ctxt_2, :sel1]
  port [:mx_s1ctxt_2, :dout] => :mx_s1ctxt_2_dout

  instance :mx_s1ctxt_3, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_3, :din0]
  port :mx_s1ctxt_3_sel0 => [:mx_s1ctxt_3, :sel0]
  port :s1ctxt_3 => [:mx_s1ctxt_3, :din1]
  port :mx_s1ctxt_3_sel1 => [:mx_s1ctxt_3, :sel1]
  port [:mx_s1ctxt_3, :dout] => :mx_s1ctxt_3_dout

  instance :mx_s1ctxt_4, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_4, :din0]
  port :mx_s1ctxt_4_sel0 => [:mx_s1ctxt_4, :sel0]
  port :s1ctxt_4 => [:mx_s1ctxt_4, :din1]
  port :mx_s1ctxt_4_sel1 => [:mx_s1ctxt_4, :sel1]
  port [:mx_s1ctxt_4, :dout] => :mx_s1ctxt_4_dout

  instance :mx_s1ctxt_5, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_5, :din0]
  port :mx_s1ctxt_5_sel0 => [:mx_s1ctxt_5, :sel0]
  port :s1ctxt_5 => [:mx_s1ctxt_5, :din1]
  port :mx_s1ctxt_5_sel1 => [:mx_s1ctxt_5, :sel1]
  port [:mx_s1ctxt_5, :dout] => :mx_s1ctxt_5_dout

  instance :mx_s1ctxt_6, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_6, :din0]
  port :mx_s1ctxt_6_sel0 => [:mx_s1ctxt_6, :sel0]
  port :s1ctxt_6 => [:mx_s1ctxt_6, :din1]
  port :mx_s1ctxt_6_sel1 => [:mx_s1ctxt_6, :sel1]
  port [:mx_s1ctxt_6, :dout] => :mx_s1ctxt_6_dout

  instance :mx_s1ctxt_7, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width13
  port :asi_data_in => [:mx_s1ctxt_7, :din0]
  port :mx_s1ctxt_7_sel0 => [:mx_s1ctxt_7, :sel0]
  port :s1ctxt_7 => [:mx_s1ctxt_7, :din1]
  port :mx_s1ctxt_7_sel1 => [:mx_s1ctxt_7, :sel1]
  port [:mx_s1ctxt_7, :dout] => :mx_s1ctxt_7_dout

  instance :mx_pid0, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid0_din0 => [:mx_pid0, :din0]
  port :mx_pid0_sel0 => [:mx_pid0, :sel0]
  port :pid0 => [:mx_pid0, :din1]
  port :mx_pid0_sel1 => [:mx_pid0, :sel1]
  port [:mx_pid0, :dout] => :mx_pid0_dout

  instance :mx_pid1, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid1_din0 => [:mx_pid1, :din0]
  port :mx_pid1_sel0 => [:mx_pid1, :sel0]
  port :pid1 => [:mx_pid1, :din1]
  port :mx_pid1_sel1 => [:mx_pid1, :sel1]
  port [:mx_pid1, :dout] => :mx_pid1_dout

  instance :mx_pid2, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid2_din0 => [:mx_pid2, :din0]
  port :mx_pid2_sel0 => [:mx_pid2, :sel0]
  port :pid2 => [:mx_pid2, :din1]
  port :mx_pid2_sel1 => [:mx_pid2, :sel1]
  port [:mx_pid2, :dout] => :mx_pid2_dout

  instance :mx_pid3, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid3_din0 => [:mx_pid3, :din0]
  port :mx_pid3_sel0 => [:mx_pid3, :sel0]
  port :pid3 => [:mx_pid3, :din1]
  port :mx_pid3_sel1 => [:mx_pid3, :sel1]
  port [:mx_pid3, :dout] => :mx_pid3_dout

  instance :mx_pid4, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid4_din0 => [:mx_pid4, :din0]
  port :mx_pid4_sel0 => [:mx_pid4, :sel0]
  port :pid4 => [:mx_pid4, :din1]
  port :mx_pid4_sel1 => [:mx_pid4, :sel1]
  port [:mx_pid4, :dout] => :mx_pid4_dout

  instance :mx_pid5, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid5_din0 => [:mx_pid5, :din0]
  port :mx_pid5_sel0 => [:mx_pid5, :sel0]
  port :pid5 => [:mx_pid5, :din1]
  port :mx_pid5_sel1 => [:mx_pid5, :sel1]
  port [:mx_pid5, :dout] => :mx_pid5_dout

  instance :mx_pid6, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid6_din0 => [:mx_pid6, :din0]
  port :mx_pid6_sel0 => [:mx_pid6, :sel0]
  port :pid6 => [:mx_pid6, :din1]
  port :mx_pid6_sel1 => [:mx_pid6, :sel1]
  port [:mx_pid6, :dout] => :mx_pid6_dout

  instance :mx_pid7, LsuDcsDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :mx_pid7_din0 => [:mx_pid7, :din0]
  port :mx_pid7_sel0 => [:mx_pid7, :sel0]
  port :pid7 => [:mx_pid7, :din1]
  port :mx_pid7_sel1 => [:mx_pid7, :sel1]
  port [:mx_pid7, :dout] => :mx_pid7_dout

  instance :dff_state0, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state0_din => [:dff_state0, :din]
  port :l2clk => [:dff_state0, :clk]
  port :dff_state0_en => [:dff_state0, :en]
  port :se => [:dff_state0, :se]
  port :dff_state0_wmr_scanin => [:dff_state0, :scan_in]
  port :siclk_wmr => [:dff_state0, :siclk]
  port :soclk => [:dff_state0, :soclk]
  port :pce_ov => [:dff_state0, :pce_ov]
  port :stop => [:dff_state0, :stop]
  port [:dff_state0, :dout] => :dff_state0_dout
  port [:dff_state0, :scan_out] => :dff_state0_wmr_scanout

  instance :dff_state1, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state1_din => [:dff_state1, :din]
  port :l2clk => [:dff_state1, :clk]
  port :dff_state1_en => [:dff_state1, :en]
  port :se => [:dff_state1, :se]
  port :dff_state1_wmr_scanin => [:dff_state1, :scan_in]
  port :siclk_wmr => [:dff_state1, :siclk]
  port :soclk => [:dff_state1, :soclk]
  port :pce_ov => [:dff_state1, :pce_ov]
  port :stop => [:dff_state1, :stop]
  port [:dff_state1, :dout] => :dff_state1_dout
  port [:dff_state1, :scan_out] => :dff_state1_wmr_scanout

  instance :dff_state2, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state2_din => [:dff_state2, :din]
  port :l2clk => [:dff_state2, :clk]
  port :dff_state2_en => [:dff_state2, :en]
  port :se => [:dff_state2, :se]
  port :dff_state2_wmr_scanin => [:dff_state2, :scan_in]
  port :siclk_wmr => [:dff_state2, :siclk]
  port :soclk => [:dff_state2, :soclk]
  port :pce_ov => [:dff_state2, :pce_ov]
  port :stop => [:dff_state2, :stop]
  port [:dff_state2, :dout] => :dff_state2_dout
  port [:dff_state2, :scan_out] => :dff_state2_wmr_scanout

  instance :dff_state3, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state3_din => [:dff_state3, :din]
  port :l2clk => [:dff_state3, :clk]
  port :dff_state3_en => [:dff_state3, :en]
  port :se => [:dff_state3, :se]
  port :dff_state3_wmr_scanin => [:dff_state3, :scan_in]
  port :siclk_wmr => [:dff_state3, :siclk]
  port :soclk => [:dff_state3, :soclk]
  port :pce_ov => [:dff_state3, :pce_ov]
  port :stop => [:dff_state3, :stop]
  port [:dff_state3, :dout] => :dff_state3_dout
  port [:dff_state3, :scan_out] => :dff_state3_wmr_scanout

  instance :dff_state4, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state4_din => [:dff_state4, :din]
  port :l2clk => [:dff_state4, :clk]
  port :dff_state4_en => [:dff_state4, :en]
  port :se => [:dff_state4, :se]
  port :dff_state4_wmr_scanin => [:dff_state4, :scan_in]
  port :siclk_wmr => [:dff_state4, :siclk]
  port :soclk => [:dff_state4, :soclk]
  port :pce_ov => [:dff_state4, :pce_ov]
  port :stop => [:dff_state4, :stop]
  port [:dff_state4, :dout] => :dff_state4_dout
  port [:dff_state4, :scan_out] => :dff_state4_wmr_scanout

  instance :dff_state5, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state5_din => [:dff_state5, :din]
  port :l2clk => [:dff_state5, :clk]
  port :dff_state5_en => [:dff_state5, :en]
  port :se => [:dff_state5, :se]
  port :dff_state5_wmr_scanin => [:dff_state5, :scan_in]
  port :siclk_wmr => [:dff_state5, :siclk]
  port :soclk => [:dff_state5, :soclk]
  port :pce_ov => [:dff_state5, :pce_ov]
  port :stop => [:dff_state5, :stop]
  port [:dff_state5, :dout] => :dff_state5_dout
  port [:dff_state5, :scan_out] => :dff_state5_wmr_scanout

  instance :dff_state6, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state6_din => [:dff_state6, :din]
  port :l2clk => [:dff_state6, :clk]
  port :dff_state6_en => [:dff_state6, :en]
  port :se => [:dff_state6, :se]
  port :dff_state6_wmr_scanin => [:dff_state6, :scan_in]
  port :siclk_wmr => [:dff_state6, :siclk]
  port :soclk => [:dff_state6, :soclk]
  port :pce_ov => [:dff_state6, :pce_ov]
  port :stop => [:dff_state6, :stop]
  port [:dff_state6, :dout] => :dff_state6_dout
  port [:dff_state6, :scan_out] => :dff_state6_wmr_scanout

  instance :dff_state7, LsuDcsDpMsffMacroLeft1Stack64cWidth63
  port :dff_state7_din => [:dff_state7, :din]
  port :l2clk => [:dff_state7, :clk]
  port :dff_state7_en => [:dff_state7, :en]
  port :se => [:dff_state7, :se]
  port :dff_state7_wmr_scanin => [:dff_state7, :scan_in]
  port :siclk_wmr => [:dff_state7, :siclk]
  port :soclk => [:dff_state7, :soclk]
  port :pce_ov => [:dff_state7, :pce_ov]
  port :stop => [:dff_state7, :stop]
  port [:dff_state7, :dout] => :dff_state7_dout
  port [:dff_state7, :scan_out] => :dff_state7_wmr_scanout

  instance :mx_ctxt0, LsuDcsDpMuxMacroMuxAodecPorts4Stack64cWidth55
  port :mx_ctxt0_din0 => [:mx_ctxt0, :din0]
  port :mx_ctxt0_din1 => [:mx_ctxt0, :din1]
  port :mx_ctxt0_din2 => [:mx_ctxt0, :din2]
  port :mx_ctxt0_din3 => [:mx_ctxt0, :din3]
  port :dcc_ctxt_tid0_d => [:mx_ctxt0, :sel]
  port [:mx_ctxt0, :dout] => :mx_ctxt0_dout

  instance :mx_ctxt1, LsuDcsDpMuxMacroMuxAodecPorts4Stack64cWidth55
  port :mx_ctxt1_din0 => [:mx_ctxt1, :din0]
  port :mx_ctxt1_din1 => [:mx_ctxt1, :din1]
  port :mx_ctxt1_din2 => [:mx_ctxt1, :din2]
  port :mx_ctxt1_din3 => [:mx_ctxt1, :din3]
  port :dcc_ctxt_tid1_d => [:mx_ctxt1, :sel]
  port [:mx_ctxt1, :dout] => :mx_ctxt1_dout

  instance :mx_asi0, LsuDcsDpMuxMacroMuxAodecPorts4Stack10rWidth9
  port :mx_asi0_din0 => [:mx_asi0, :din0]
  port :mx_asi0_din1 => [:mx_asi0, :din1]
  port :mx_asi0_din2 => [:mx_asi0, :din2]
  port :mx_asi0_din3 => [:mx_asi0, :din3]
  port :dec_lsu_tid0_d => [:mx_asi0, :sel]
  port [:mx_asi0, :dout] => :mx_asi0_dout

  instance :mx_asi1, LsuDcsDpMuxMacroMuxAodecPorts4Stack10rWidth9
  port :mx_asi1_din0 => [:mx_asi1, :din0]
  port :mx_asi1_din1 => [:mx_asi1, :din1]
  port :mx_asi1_din2 => [:mx_asi1, :din2]
  port :mx_asi1_din3 => [:mx_asi1, :din3]
  port :dec_lsu_tid1_d => [:mx_asi1, :sel]
  port [:mx_asi1, :dout] => :mx_asi1_dout

  instance :dff_mx_ctxt, LsuDcsDpMsffMacroMuxAopePorts2Stack64cWidth55
  port :dff_mx_ctxt_din0 => [:dff_mx_ctxt, :din0]
  port :dff_mx_ctxt_din1 => [:dff_mx_ctxt, :din1]
  port :dcc_ctxt_tg_d => [:dff_mx_ctxt, :sel0]
  port :l2clk => [:dff_mx_ctxt, :clk]
  port :dff_mx_ctxt_en => [:dff_mx_ctxt, :en]
  port :se => [:dff_mx_ctxt, :se]
  port :dff_mx_ctxt_scanin => [:dff_mx_ctxt, :scan_in]
  port :siclk => [:dff_mx_ctxt, :siclk]
  port :soclk => [:dff_mx_ctxt, :soclk]
  port :pce_ov => [:dff_mx_ctxt, :pce_ov]
  port :stop => [:dff_mx_ctxt, :stop]
  port [:dff_mx_ctxt, :dout] => :dff_mx_ctxt_dout
  port [:dff_mx_ctxt, :scan_out] => :dff_mx_ctxt_scanout

  instance :mx_asi, LsuDcsDpMuxMacroMuxPgpePorts2Stack10rWidth9
  port :mx_asi_din0 => [:mx_asi, :din0]
  port :mx_asi_din1 => [:mx_asi, :din1]
  port :dec_lsu_tg_d => [:mx_asi, :sel0]
  port [:mx_asi, :dout] => :mx_asi_dout

  instance :mx_context0, LsuDcsDpMuxMacroMuxAonpePorts2Stack14lWidth13
  port :dcs_p0ctxt_e => [:mx_context0, :din0]
  port :dcc_pctxt_sel_e => [:mx_context0, :sel0]
  port :dcs_s0ctxt_e => [:mx_context0, :din1]
  port :dcc_sctxt_sel_e => [:mx_context0, :sel1]
  port [:mx_context0, :dout] => :mx_context0_dout

  instance :buf_context0, LsuDcsDpBuffMacroDbuff16xRep1Stack14rWidth13
  port :context0_e => [:buf_context0, :din]
  port [:buf_context0, :dout] => :buf_context0_dout

  instance :mx_context1, LsuDcsDpMuxMacroMuxAonpePorts2Stack14rWidth13
  port :dcs_p1ctxt_e => [:mx_context1, :din0]
  port :dcc_pctxt_sel_e => [:mx_context1, :sel0]
  port :dcs_s1ctxt_e => [:mx_context1, :din1]
  port :dcc_sctxt_sel_e => [:mx_context1, :sel1]
  port [:mx_context1, :dout] => :mx_context1_dout

  instance :buf_context1, LsuDcsDpBuffMacroDbuff16xRep1Stack14rWidth13
  port :context1_e => [:buf_context1, :din]
  port [:buf_context1, :dout] => :buf_context1_dout

  instance :dff_context_m, LsuDcsDpMsffMacroStack14rWidth14
  port :dff_context_m_din => [:dff_context_m, :din]
  port :l2clk => [:dff_context_m, :clk]
  port :dcc_dcs_memref_e => [:dff_context_m, :en]
  port :se => [:dff_context_m, :se]
  port :dff_context_m_scanin => [:dff_context_m, :scan_in]
  port :siclk => [:dff_context_m, :siclk]
  port :soclk => [:dff_context_m, :soclk]
  port :pce_ov => [:dff_context_m, :pce_ov]
  port :stop => [:dff_context_m, :stop]
  port [:dff_context_m, :dout] => :dff_context_m_dout
  port [:dff_context_m, :scan_out] => :dff_context_m_scanout

  instance :dff_context_b, LsuDcsDpMsffMacroStack30rWidth30
  port :dff_context_b_din => [:dff_context_b, :din]
  port :l2clk => [:dff_context_b, :clk]
  port :memref_m => [:dff_context_b, :en]
  port :se => [:dff_context_b, :se]
  port :dff_context_b_scanin => [:dff_context_b, :scan_in]
  port :siclk => [:dff_context_b, :siclk]
  port :soclk => [:dff_context_b, :soclk]
  port :pce_ov => [:dff_context_b, :pce_ov]
  port :stop => [:dff_context_b, :stop]
  port [:dff_context_b, :dout] => :dff_context_b_dout
  port [:dff_context_b, :scan_out] => :dff_context_b_scanout

  instance :context_buf, LsuDcsDpBuffMacroDbuff16xRep1Width13
  port :dcs_context0_b => [:context_buf, :din]
  port [:context_buf, :dout] => :context_buf_dout

  instance :dff_state_m, LsuDcsDpMsffMacroStack64cWidth55
  port :dff_state_m_din => [:dff_state_m, :din]
  port :l2clk => [:dff_state_m, :clk]
  port :dcc_ld_inst_unqual_e => [:dff_state_m, :en]
  port :se => [:dff_state_m, :se]
  port :dff_state_m_scanin => [:dff_state_m, :scan_in]
  port :siclk => [:dff_state_m, :siclk]
  port :soclk => [:dff_state_m, :soclk]
  port :pce_ov => [:dff_state_m, :pce_ov]
  port :stop => [:dff_state_m, :stop]
  port [:dff_state_m, :dout] => :dff_state_m_dout
  port [:dff_state_m, :scan_out] => :dff_state_m_scanout

  instance :mx_state_rd, LsuDcsDpMuxMacroMuxAonpePorts5Stack14lWidth13
  port :dcs_p0ctxt_m => [:mx_state_rd, :din0]
  port :dcc_p0ctxt_rd_m => [:mx_state_rd, :sel0]
  port :dcs_p1ctxt_m => [:mx_state_rd, :din1]
  port :dcc_p1ctxt_rd_m => [:mx_state_rd, :sel1]
  port :dcs_s0ctxt_m => [:mx_state_rd, :din2]
  port :dcc_s0ctxt_rd_m => [:mx_state_rd, :sel2]
  port :dcs_s1ctxt_m => [:mx_state_rd, :din3]
  port :dcc_s1ctxt_rd_m => [:mx_state_rd, :sel3]
  port :mx_state_rd_din4 => [:mx_state_rd, :din4]
  port :dcc_pid_rd_m => [:mx_state_rd, :sel4]
  port [:mx_state_rd, :dout] => :mx_state_rd_dout

  instance :dff_stg_b, LsuDcsDpMsffMacroLeft17MuxAopePorts2Stack64cWidth47
  port :dff_stg_b_din0 => [:dff_stg_b, :din0]
  port :dff_stg_b_din1 => [:dff_stg_b, :din1]
  port :dcc_wtchpt_sel_m => [:dff_stg_b, :sel0]
  port :l2clk => [:dff_stg_b, :clk]
  port :dcc_asi_load_m => [:dff_stg_b, :en]
  port :se => [:dff_stg_b, :se]
  port :dff_stg_b_scanin => [:dff_stg_b, :scan_in]
  port :siclk => [:dff_stg_b, :siclk]
  port :soclk => [:dff_stg_b, :soclk]
  port :pce_ov => [:dff_stg_b, :pce_ov]
  port :stop => [:dff_stg_b, :stop]
  port [:dff_stg_b, :dout] => :dff_stg_b_dout
  port [:dff_stg_b, :scan_out] => :dff_stg_b_scanout

  instance :mx_asi_b, LsuDcsDpMuxMacroMuxAopePorts8Stack64cWidth64
  port :mx_asi_b_din0 => [:mx_asi_b, :din0]
  port :mx_asi_b_din1 => [:mx_asi_b, :din1]
  port :mx_asi_b_din2 => [:mx_asi_b, :din2]
  port :mx_asi_b_din3 => [:mx_asi_b, :din3]
  port :mx_asi_b_din4 => [:mx_asi_b, :din4]
  port :mx_asi_b_din5 => [:mx_asi_b, :din5]
  port :mx_asi_b_din6 => [:mx_asi_b, :din6]
  port :mx_asi_b_din7 => [:mx_asi_b, :din7]
  port :dcc_wtchpt_rd_b => [:mx_asi_b, :sel0]
  port :dcc_rd_lsu_ctl_reg_b => [:mx_asi_b, :sel1]
  port :dcc_rd_diag_dca_b => [:mx_asi_b, :sel2]
  port :dcc_rd_core_id_b => [:mx_asi_b, :sel3]
  port :dcc_rd_intr_id_b => [:mx_asi_b, :sel4]
  port :dcc_rd_error_inj_b => [:mx_asi_b, :sel5]
  port :dcc_rd_pwr_mgmt_b => [:mx_asi_b, :sel6]
  port [:mx_asi_b, :dout] => :mx_asi_b_dout

  instance :dff_asi_w, LsuDcsDpMsffMacroMuxAopePorts3Stack64cWidth64
  port :dff_asi_w_din0 => [:dff_asi_w, :din0]
  port :tgd_ldxa_asi_data_b => [:dff_asi_w, :din1]
  port :ldxa_asi_data_b_2 => [:dff_asi_w, :din2]
  port :dcc_rd_diag_reg_b => [:dff_asi_w, :sel0]
  port :dcc_rd_rhs_asi_b => [:dff_asi_w, :sel1]
  port :l2clk => [:dff_asi_w, :clk]
  port :dcc_asi_load_b => [:dff_asi_w, :en]
  port :se => [:dff_asi_w, :se]
  port :dff_asi_w_scanin => [:dff_asi_w, :scan_in]
  port :siclk => [:dff_asi_w, :siclk]
  port :soclk => [:dff_asi_w, :soclk]
  port :pce_ov => [:dff_asi_w, :pce_ov]
  port :stop => [:dff_asi_w, :stop]
  port [:dff_asi_w, :dout] => :dff_asi_w_dout
  port [:dff_asi_w, :scan_out] => :dff_asi_w_scanout

  instance :dff_watchpoint_0, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_0_din => [:dff_watchpoint_0, :din]
  port :l2clk => [:dff_watchpoint_0, :clk]
  port :dff_watchpoint_0_en => [:dff_watchpoint_0, :en]
  port :scan_en_wmr => [:dff_watchpoint_0, :se]
  port :dff_watchpoint_0_wmr_scanin => [:dff_watchpoint_0, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_0, :siclk]
  port :soclk => [:dff_watchpoint_0, :soclk]
  port :pce_ov => [:dff_watchpoint_0, :pce_ov]
  port :stop => [:dff_watchpoint_0, :stop]
  port [:dff_watchpoint_0, :dout] => :dff_watchpoint_0_dout
  port [:dff_watchpoint_0, :scan_out] => :dff_watchpoint_0_wmr_scanout

  instance :dff_watchpoint_1, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_1_din => [:dff_watchpoint_1, :din]
  port :l2clk => [:dff_watchpoint_1, :clk]
  port :dff_watchpoint_1_en => [:dff_watchpoint_1, :en]
  port :scan_en_wmr => [:dff_watchpoint_1, :se]
  port :dff_watchpoint_1_wmr_scanin => [:dff_watchpoint_1, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_1, :siclk]
  port :soclk => [:dff_watchpoint_1, :soclk]
  port :pce_ov => [:dff_watchpoint_1, :pce_ov]
  port :stop => [:dff_watchpoint_1, :stop]
  port [:dff_watchpoint_1, :dout] => :dff_watchpoint_1_dout
  port [:dff_watchpoint_1, :scan_out] => :dff_watchpoint_1_wmr_scanout

  instance :dff_watchpoint_2, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_2_din => [:dff_watchpoint_2, :din]
  port :l2clk => [:dff_watchpoint_2, :clk]
  port :dff_watchpoint_2_en => [:dff_watchpoint_2, :en]
  port :scan_en_wmr => [:dff_watchpoint_2, :se]
  port :dff_watchpoint_2_wmr_scanin => [:dff_watchpoint_2, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_2, :siclk]
  port :soclk => [:dff_watchpoint_2, :soclk]
  port :pce_ov => [:dff_watchpoint_2, :pce_ov]
  port :stop => [:dff_watchpoint_2, :stop]
  port [:dff_watchpoint_2, :dout] => :dff_watchpoint_2_dout
  port [:dff_watchpoint_2, :scan_out] => :dff_watchpoint_2_wmr_scanout

  instance :dff_watchpoint_3, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_3_din => [:dff_watchpoint_3, :din]
  port :l2clk => [:dff_watchpoint_3, :clk]
  port :dff_watchpoint_3_en => [:dff_watchpoint_3, :en]
  port :scan_en_wmr => [:dff_watchpoint_3, :se]
  port :dff_watchpoint_3_wmr_scanin => [:dff_watchpoint_3, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_3, :siclk]
  port :soclk => [:dff_watchpoint_3, :soclk]
  port :pce_ov => [:dff_watchpoint_3, :pce_ov]
  port :stop => [:dff_watchpoint_3, :stop]
  port [:dff_watchpoint_3, :dout] => :dff_watchpoint_3_dout
  port [:dff_watchpoint_3, :scan_out] => :dff_watchpoint_3_wmr_scanout

  instance :dff_watchpoint_4, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_4_din => [:dff_watchpoint_4, :din]
  port :l2clk => [:dff_watchpoint_4, :clk]
  port :dff_watchpoint_4_en => [:dff_watchpoint_4, :en]
  port :scan_en_wmr => [:dff_watchpoint_4, :se]
  port :dff_watchpoint_4_wmr_scanin => [:dff_watchpoint_4, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_4, :siclk]
  port :soclk => [:dff_watchpoint_4, :soclk]
  port :pce_ov => [:dff_watchpoint_4, :pce_ov]
  port :stop => [:dff_watchpoint_4, :stop]
  port [:dff_watchpoint_4, :dout] => :dff_watchpoint_4_dout
  port [:dff_watchpoint_4, :scan_out] => :dff_watchpoint_4_wmr_scanout

  instance :dff_watchpoint_5, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_5_din => [:dff_watchpoint_5, :din]
  port :l2clk => [:dff_watchpoint_5, :clk]
  port :dff_watchpoint_5_en => [:dff_watchpoint_5, :en]
  port :scan_en_wmr => [:dff_watchpoint_5, :se]
  port :dff_watchpoint_5_wmr_scanin => [:dff_watchpoint_5, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_5, :siclk]
  port :soclk => [:dff_watchpoint_5, :soclk]
  port :pce_ov => [:dff_watchpoint_5, :pce_ov]
  port :stop => [:dff_watchpoint_5, :stop]
  port [:dff_watchpoint_5, :dout] => :dff_watchpoint_5_dout
  port [:dff_watchpoint_5, :scan_out] => :dff_watchpoint_5_wmr_scanout

  instance :dff_watchpoint_6, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_6_din => [:dff_watchpoint_6, :din]
  port :l2clk => [:dff_watchpoint_6, :clk]
  port :dff_watchpoint_6_en => [:dff_watchpoint_6, :en]
  port :scan_en_wmr => [:dff_watchpoint_6, :se]
  port :dff_watchpoint_6_wmr_scanin => [:dff_watchpoint_6, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_6, :siclk]
  port :soclk => [:dff_watchpoint_6, :soclk]
  port :pce_ov => [:dff_watchpoint_6, :pce_ov]
  port :stop => [:dff_watchpoint_6, :stop]
  port [:dff_watchpoint_6, :dout] => :dff_watchpoint_6_dout
  port [:dff_watchpoint_6, :scan_out] => :dff_watchpoint_6_wmr_scanout

  instance :dff_watchpoint_7, LsuDcsDpMsffMacroLeft18Stack64cWidth45
  port :dff_watchpoint_7_din => [:dff_watchpoint_7, :din]
  port :l2clk => [:dff_watchpoint_7, :clk]
  port :dff_watchpoint_7_en => [:dff_watchpoint_7, :en]
  port :scan_en_wmr => [:dff_watchpoint_7, :se]
  port :dff_watchpoint_7_wmr_scanin => [:dff_watchpoint_7, :scan_in]
  port :siclk_wmr => [:dff_watchpoint_7, :siclk]
  port :soclk => [:dff_watchpoint_7, :soclk]
  port :pce_ov => [:dff_watchpoint_7, :pce_ov]
  port :stop => [:dff_watchpoint_7, :stop]
  port [:dff_watchpoint_7, :dout] => :dff_watchpoint_7_dout
  port [:dff_watchpoint_7, :scan_out] => :dff_watchpoint_7_wmr_scanout

  instance :mx_watchpoint, LsuDcsDpMuxMacroLeft18MuxAodecPorts8Stack64cWidth45
  port :watchpoint0 => [:mx_watchpoint, :din0]
  port :watchpoint1 => [:mx_watchpoint, :din1]
  port :watchpoint2 => [:mx_watchpoint, :din2]
  port :watchpoint3 => [:mx_watchpoint, :din3]
  port :watchpoint4 => [:mx_watchpoint, :din4]
  port :watchpoint5 => [:mx_watchpoint, :din5]
  port :watchpoint6 => [:mx_watchpoint, :din6]
  port :watchpoint7 => [:mx_watchpoint, :din7]
  port :dcc_tid_m => [:mx_watchpoint, :sel]
  port [:mx_watchpoint, :dout] => :mx_watchpoint_dout

  instance :buf_watchpoint, LsuDcsDpBuffMacroLeft18Stack64cWidth45
  port :watchpoint_mx_m => [:buf_watchpoint, :din]
  port [:buf_watchpoint, :dout] => :buf_watchpoint_dout

  instance :clr_ctl_0, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_0_din0 => [:clr_ctl_0, :din0]
  port :clr_ctl_0_din1 => [:clr_ctl_0, :din1]
  port [:clr_ctl_0, :dout] => :clr_ctl_0_dout

  instance :clr_ctl_1, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_1_din0 => [:clr_ctl_1, :din0]
  port :clr_ctl_1_din1 => [:clr_ctl_1, :din1]
  port [:clr_ctl_1, :dout] => :clr_ctl_1_dout

  instance :clr_ctl_2, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_2_din0 => [:clr_ctl_2, :din0]
  port :clr_ctl_2_din1 => [:clr_ctl_2, :din1]
  port [:clr_ctl_2, :dout] => :clr_ctl_2_dout

  instance :clr_ctl_3, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_3_din0 => [:clr_ctl_3, :din0]
  port :clr_ctl_3_din1 => [:clr_ctl_3, :din1]
  port [:clr_ctl_3, :dout] => :clr_ctl_3_dout

  instance :clr_ctl_4, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_4_din0 => [:clr_ctl_4, :din0]
  port :clr_ctl_4_din1 => [:clr_ctl_4, :din1]
  port [:clr_ctl_4, :dout] => :clr_ctl_4_dout

  instance :clr_ctl_5, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_5_din0 => [:clr_ctl_5, :din0]
  port :clr_ctl_5_din1 => [:clr_ctl_5, :din1]
  port [:clr_ctl_5, :dout] => :clr_ctl_5_dout

  instance :clr_ctl_6, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_6_din0 => [:clr_ctl_6, :din0]
  port :clr_ctl_6_din1 => [:clr_ctl_6, :din1]
  port [:clr_ctl_6, :dout] => :clr_ctl_6_dout

  instance :clr_ctl_7, LsuDcsDpAndMacroPorts2Stack18rWidth17
  port :clr_ctl_7_din0 => [:clr_ctl_7, :din0]
  port :clr_ctl_7_din1 => [:clr_ctl_7, :din1]
  port [:clr_ctl_7, :dout] => :clr_ctl_7_dout

  instance :dff_lsu_ctl_0, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg0_in => [:dff_lsu_ctl_0, :din]
  port :l2clk => [:dff_lsu_ctl_0, :clk]
  port :dff_lsu_ctl_0_en => [:dff_lsu_ctl_0, :en]
  port :se => [:dff_lsu_ctl_0, :se]
  port :dff_lsu_ctl_0_scanin => [:dff_lsu_ctl_0, :scan_in]
  port :siclk => [:dff_lsu_ctl_0, :siclk]
  port :soclk => [:dff_lsu_ctl_0, :soclk]
  port :pce_ov => [:dff_lsu_ctl_0, :pce_ov]
  port :stop => [:dff_lsu_ctl_0, :stop]
  port [:dff_lsu_ctl_0, :dout] => :dff_lsu_ctl_0_dout
  port [:dff_lsu_ctl_0, :scan_out] => :dff_lsu_ctl_0_scanout

  instance :dff_lsu_ctl_1, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg1_in => [:dff_lsu_ctl_1, :din]
  port :l2clk => [:dff_lsu_ctl_1, :clk]
  port :dff_lsu_ctl_1_en => [:dff_lsu_ctl_1, :en]
  port :se => [:dff_lsu_ctl_1, :se]
  port :dff_lsu_ctl_1_scanin => [:dff_lsu_ctl_1, :scan_in]
  port :siclk => [:dff_lsu_ctl_1, :siclk]
  port :soclk => [:dff_lsu_ctl_1, :soclk]
  port :pce_ov => [:dff_lsu_ctl_1, :pce_ov]
  port :stop => [:dff_lsu_ctl_1, :stop]
  port [:dff_lsu_ctl_1, :dout] => :dff_lsu_ctl_1_dout
  port [:dff_lsu_ctl_1, :scan_out] => :dff_lsu_ctl_1_scanout

  instance :dff_lsu_ctl_2, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg2_in => [:dff_lsu_ctl_2, :din]
  port :l2clk => [:dff_lsu_ctl_2, :clk]
  port :dff_lsu_ctl_2_en => [:dff_lsu_ctl_2, :en]
  port :se => [:dff_lsu_ctl_2, :se]
  port :dff_lsu_ctl_2_scanin => [:dff_lsu_ctl_2, :scan_in]
  port :siclk => [:dff_lsu_ctl_2, :siclk]
  port :soclk => [:dff_lsu_ctl_2, :soclk]
  port :pce_ov => [:dff_lsu_ctl_2, :pce_ov]
  port :stop => [:dff_lsu_ctl_2, :stop]
  port [:dff_lsu_ctl_2, :dout] => :dff_lsu_ctl_2_dout
  port [:dff_lsu_ctl_2, :scan_out] => :dff_lsu_ctl_2_scanout

  instance :dff_lsu_ctl_3, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg3_in => [:dff_lsu_ctl_3, :din]
  port :l2clk => [:dff_lsu_ctl_3, :clk]
  port :dff_lsu_ctl_3_en => [:dff_lsu_ctl_3, :en]
  port :se => [:dff_lsu_ctl_3, :se]
  port :dff_lsu_ctl_3_scanin => [:dff_lsu_ctl_3, :scan_in]
  port :siclk => [:dff_lsu_ctl_3, :siclk]
  port :soclk => [:dff_lsu_ctl_3, :soclk]
  port :pce_ov => [:dff_lsu_ctl_3, :pce_ov]
  port :stop => [:dff_lsu_ctl_3, :stop]
  port [:dff_lsu_ctl_3, :dout] => :dff_lsu_ctl_3_dout
  port [:dff_lsu_ctl_3, :scan_out] => :dff_lsu_ctl_3_scanout

  instance :dff_lsu_ctl_4, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg4_in => [:dff_lsu_ctl_4, :din]
  port :l2clk => [:dff_lsu_ctl_4, :clk]
  port :dff_lsu_ctl_4_en => [:dff_lsu_ctl_4, :en]
  port :se => [:dff_lsu_ctl_4, :se]
  port :dff_lsu_ctl_4_scanin => [:dff_lsu_ctl_4, :scan_in]
  port :siclk => [:dff_lsu_ctl_4, :siclk]
  port :soclk => [:dff_lsu_ctl_4, :soclk]
  port :pce_ov => [:dff_lsu_ctl_4, :pce_ov]
  port :stop => [:dff_lsu_ctl_4, :stop]
  port [:dff_lsu_ctl_4, :dout] => :dff_lsu_ctl_4_dout
  port [:dff_lsu_ctl_4, :scan_out] => :dff_lsu_ctl_4_scanout

  instance :dff_lsu_ctl_5, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg5_in => [:dff_lsu_ctl_5, :din]
  port :l2clk => [:dff_lsu_ctl_5, :clk]
  port :dff_lsu_ctl_5_en => [:dff_lsu_ctl_5, :en]
  port :se => [:dff_lsu_ctl_5, :se]
  port :dff_lsu_ctl_5_scanin => [:dff_lsu_ctl_5, :scan_in]
  port :siclk => [:dff_lsu_ctl_5, :siclk]
  port :soclk => [:dff_lsu_ctl_5, :soclk]
  port :pce_ov => [:dff_lsu_ctl_5, :pce_ov]
  port :stop => [:dff_lsu_ctl_5, :stop]
  port [:dff_lsu_ctl_5, :dout] => :dff_lsu_ctl_5_dout
  port [:dff_lsu_ctl_5, :scan_out] => :dff_lsu_ctl_5_scanout

  instance :dff_lsu_ctl_6, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg6_in => [:dff_lsu_ctl_6, :din]
  port :l2clk => [:dff_lsu_ctl_6, :clk]
  port :dff_lsu_ctl_6_en => [:dff_lsu_ctl_6, :en]
  port :se => [:dff_lsu_ctl_6, :se]
  port :dff_lsu_ctl_6_scanin => [:dff_lsu_ctl_6, :scan_in]
  port :siclk => [:dff_lsu_ctl_6, :siclk]
  port :soclk => [:dff_lsu_ctl_6, :soclk]
  port :pce_ov => [:dff_lsu_ctl_6, :pce_ov]
  port :stop => [:dff_lsu_ctl_6, :stop]
  port [:dff_lsu_ctl_6, :dout] => :dff_lsu_ctl_6_dout
  port [:dff_lsu_ctl_6, :scan_out] => :dff_lsu_ctl_6_scanout

  instance :dff_lsu_ctl_7, LsuDcsDpMsffMacroStack18rWidth17
  port :ctl_reg7_in => [:dff_lsu_ctl_7, :din]
  port :l2clk => [:dff_lsu_ctl_7, :clk]
  port :dff_lsu_ctl_7_en => [:dff_lsu_ctl_7, :en]
  port :se => [:dff_lsu_ctl_7, :se]
  port :dff_lsu_ctl_7_scanin => [:dff_lsu_ctl_7, :scan_in]
  port :siclk => [:dff_lsu_ctl_7, :siclk]
  port :soclk => [:dff_lsu_ctl_7, :soclk]
  port :pce_ov => [:dff_lsu_ctl_7, :pce_ov]
  port :stop => [:dff_lsu_ctl_7, :stop]
  port [:dff_lsu_ctl_7, :dout] => :dff_lsu_ctl_7_dout
  port [:dff_lsu_ctl_7, :scan_out] => :dff_lsu_ctl_7_scanout

  instance :buf_lsu_ctl_0, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_0_din => [:buf_lsu_ctl_0, :din]
  port [:buf_lsu_ctl_0, :dout] => :buf_lsu_ctl_0_dout

  instance :buf_lsu_ctl_1, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_1_din => [:buf_lsu_ctl_1, :din]
  port [:buf_lsu_ctl_1, :dout] => :buf_lsu_ctl_1_dout

  instance :buf_lsu_ctl_2, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_2_din => [:buf_lsu_ctl_2, :din]
  port [:buf_lsu_ctl_2, :dout] => :buf_lsu_ctl_2_dout

  instance :buf_lsu_ctl_3, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_3_din => [:buf_lsu_ctl_3, :din]
  port [:buf_lsu_ctl_3, :dout] => :buf_lsu_ctl_3_dout

  instance :buf_lsu_ctl_4, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_4_din => [:buf_lsu_ctl_4, :din]
  port [:buf_lsu_ctl_4, :dout] => :buf_lsu_ctl_4_dout

  instance :buf_lsu_ctl_5, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_5_din => [:buf_lsu_ctl_5, :din]
  port [:buf_lsu_ctl_5, :dout] => :buf_lsu_ctl_5_dout

  instance :buf_lsu_ctl_6, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_6_din => [:buf_lsu_ctl_6, :din]
  port [:buf_lsu_ctl_6, :dout] => :buf_lsu_ctl_6_dout

  instance :buf_lsu_ctl_7, LsuDcsDpBuffMacroStack4lWidth3
  port :buf_lsu_ctl_7_din => [:buf_lsu_ctl_7, :din]
  port [:buf_lsu_ctl_7, :dout] => :buf_lsu_ctl_7_dout

  instance :mx_lsu_ctl, LsuDcsDpMuxMacroMuxAodecPorts8Stack18rWidth17
  port :mx_lsu_ctl_din0 => [:mx_lsu_ctl, :din0]
  port :mx_lsu_ctl_din1 => [:mx_lsu_ctl, :din1]
  port :mx_lsu_ctl_din2 => [:mx_lsu_ctl, :din2]
  port :mx_lsu_ctl_din3 => [:mx_lsu_ctl, :din3]
  port :mx_lsu_ctl_din4 => [:mx_lsu_ctl, :din4]
  port :mx_lsu_ctl_din5 => [:mx_lsu_ctl, :din5]
  port :mx_lsu_ctl_din6 => [:mx_lsu_ctl, :din6]
  port :mx_lsu_ctl_din7 => [:mx_lsu_ctl, :din7]
  port :dcc_tid_m => [:mx_lsu_ctl, :sel]
  port [:mx_lsu_ctl, :dout] => :mx_lsu_ctl_dout

  instance :buf_lsu_ctl, LsuDcsDpBuffMacroStack18rWidth17
  port :lsu_ctl_mx => [:buf_lsu_ctl, :din]
  port [:buf_lsu_ctl, :dout] => :buf_lsu_ctl_dout

  instance :dff_error_inject, LsuDcsDpMsffMacroStack64cWidth32
  port :dff_error_inject_din => [:dff_error_inject, :din]
  port :l2clk => [:dff_error_inject, :clk]
  port :dcc_wr_error_inj_w => [:dff_error_inject, :en]
  port :se => [:dff_error_inject, :se]
  port :dff_error_inject_scanin => [:dff_error_inject, :scan_in]
  port :siclk => [:dff_error_inject, :siclk]
  port :soclk => [:dff_error_inject, :soclk]
  port :pce_ov => [:dff_error_inject, :pce_ov]
  port :stop => [:dff_error_inject, :stop]
  port [:dff_error_inject, :dout] => :dff_error_inject_dout
  port [:dff_error_inject, :scan_out] => :dff_error_inject_scanout

  instance :buf_error_inject, LsuDcsDpBuffMacroDbuff16xRep1Stack64cWidth32
  port :asi_error_inject => [:buf_error_inject, :din]
  port [:buf_error_inject, :dout] => :buf_error_inject_dout

  instance :dff_pwr_mgmt, LsuDcsDpMsffMacroStack16rWidth16
  port :dff_pwr_mgmt_din => [:dff_pwr_mgmt, :din]
  port :l2clk => [:dff_pwr_mgmt, :clk]
  port :dcc_wr_pwr_mgmt => [:dff_pwr_mgmt, :en]
  port :se => [:dff_pwr_mgmt, :se]
  port :dff_pwr_mgmt_scanin => [:dff_pwr_mgmt, :scan_in]
  port :siclk => [:dff_pwr_mgmt, :siclk]
  port :soclk => [:dff_pwr_mgmt, :soclk]
  port :pce_ov => [:dff_pwr_mgmt, :pce_ov]
  port :stop => [:dff_pwr_mgmt, :stop]
  port [:dff_pwr_mgmt, :dout] => :dff_pwr_mgmt_dout
  port [:dff_pwr_mgmt, :scan_out] => :dff_pwr_mgmt_scanout

  instance :buf_pwr_mgmt, LsuDcsDpBuffMacroDbuff16xRep1Stack16rWidth16
  port :asi_pwr_mgmt => [:buf_pwr_mgmt, :din]
  port [:buf_pwr_mgmt, :dout] => :buf_pwr_mgmt_dout

  instance :dff_va_b, LsuDcsDpMsffMacroStack48cWidth37
  port :dff_va_b_din => [:dff_va_b, :din]
  port :l2clk => [:dff_va_b, :clk]
  port :dff_va_b_en => [:dff_va_b, :en]
  port :se => [:dff_va_b, :se]
  port :dff_va_b_scanin => [:dff_va_b, :scan_in]
  port :siclk => [:dff_va_b, :siclk]
  port :soclk => [:dff_va_b, :soclk]
  port :pce_ov => [:dff_va_b, :pce_ov]
  port :stop => [:dff_va_b, :stop]
  port [:dff_va_b, :dout] => :dff_va_b_dout
  port [:dff_va_b, :scan_out] => :dff_va_b_scanout

  instance :buf_va_b, LsuDcsDpBuffMacroStack48cWidth21
  port :va_b => [:buf_va_b, :din]
  port [:buf_va_b, :dout] => :buf_va_b_dout

  behavior do
    stop <= lit(0, width: 1)
    asi_state0 <= state0[7..0]
    s0ctxt_0 <= state0[20..8]
    p0ctxt_0 <= state0[33..21]
    s1ctxt_0 <= state0[46..34]
    p1ctxt_0 <= state0[59..47]
    pid0 <= state0[62..60]
    asi_state1 <= state1[7..0]
    s0ctxt_1 <= state1[20..8]
    p0ctxt_1 <= state1[33..21]
    s1ctxt_1 <= state1[46..34]
    p1ctxt_1 <= state1[59..47]
    pid1 <= state1[62..60]
    asi_state2 <= state2[7..0]
    s0ctxt_2 <= state2[20..8]
    p0ctxt_2 <= state2[33..21]
    s1ctxt_2 <= state2[46..34]
    p1ctxt_2 <= state2[59..47]
    pid2 <= state2[62..60]
    asi_state3 <= state3[7..0]
    s0ctxt_3 <= state3[20..8]
    p0ctxt_3 <= state3[33..21]
    s1ctxt_3 <= state3[46..34]
    p1ctxt_3 <= state3[59..47]
    pid3 <= state3[62..60]
    asi_state4 <= state4[7..0]
    s0ctxt_4 <= state4[20..8]
    p0ctxt_4 <= state4[33..21]
    s1ctxt_4 <= state4[46..34]
    p1ctxt_4 <= state4[59..47]
    pid4 <= state4[62..60]
    asi_state5 <= state5[7..0]
    s0ctxt_5 <= state5[20..8]
    p0ctxt_5 <= state5[33..21]
    s1ctxt_5 <= state5[46..34]
    p1ctxt_5 <= state5[59..47]
    pid5 <= state5[62..60]
    asi_state6 <= state6[7..0]
    s0ctxt_6 <= state6[20..8]
    p0ctxt_6 <= state6[33..21]
    s1ctxt_6 <= state6[46..34]
    p1ctxt_6 <= state6[59..47]
    pid6 <= state6[62..60]
    asi_state7 <= state7[7..0]
    s0ctxt_7 <= state7[20..8]
    p0ctxt_7 <= state7[33..21]
    s1ctxt_7 <= state7[46..34]
    p1ctxt_7 <= state7[59..47]
    pid7 <= state7[62..60]
    dcs_memref_m <= memref_m
    ldxa_asi_data_b <= stg_b[12..0]
    watchpoint_b <= stg_b[46..2]
    core_id <= cat(const_cpuid, dcc_tid_b)
    max_core_id <= lit(63, width: 6)
    max_strand_id <= lit(7, width: 6)
    dcs_watchpoint_m <= watchpoint_m
    dff_in_data_scanin <= scan_in
    dff_mx_ctxt_scanin <= dff_in_data_scanout
    dff_context_m_scanin <= dff_mx_ctxt_scanout
    dff_context_b_scanin <= dff_context_m_scanout
    dff_state_m_scanin <= dff_context_b_scanout
    dff_stg_b_scanin <= dff_state_m_scanout
    dff_asi_w_scanin <= dff_stg_b_scanout
    dff_lsu_ctl_0_scanin <= dff_asi_w_scanout
    dff_lsu_ctl_1_scanin <= dff_lsu_ctl_0_scanout
    dff_lsu_ctl_2_scanin <= dff_lsu_ctl_1_scanout
    dff_lsu_ctl_3_scanin <= dff_lsu_ctl_2_scanout
    dff_lsu_ctl_4_scanin <= dff_lsu_ctl_3_scanout
    dff_lsu_ctl_5_scanin <= dff_lsu_ctl_4_scanout
    dff_lsu_ctl_6_scanin <= dff_lsu_ctl_5_scanout
    dff_lsu_ctl_7_scanin <= dff_lsu_ctl_6_scanout
    dff_error_inject_scanin <= dff_lsu_ctl_7_scanout
    dff_pwr_mgmt_scanin <= dff_error_inject_scanout
    dff_va_b_scanin <= dff_pwr_mgmt_scanout
    scan_out <= dff_va_b_scanout
    dff_state0_wmr_scanin <= wmr_scan_in
    dff_state1_wmr_scanin <= dff_state0_wmr_scanout
    dff_state2_wmr_scanin <= dff_state1_wmr_scanout
    dff_state3_wmr_scanin <= dff_state2_wmr_scanout
    dff_state4_wmr_scanin <= dff_state3_wmr_scanout
    dff_state5_wmr_scanin <= dff_state4_wmr_scanout
    dff_state6_wmr_scanin <= dff_state5_wmr_scanout
    dff_state7_wmr_scanin <= dff_state6_wmr_scanout
    dff_watchpoint_0_wmr_scanin <= dff_state7_wmr_scanout
    dff_watchpoint_1_wmr_scanin <= dff_watchpoint_0_wmr_scanout
    dff_watchpoint_2_wmr_scanin <= dff_watchpoint_1_wmr_scanout
    dff_watchpoint_3_wmr_scanin <= dff_watchpoint_2_wmr_scanout
    dff_watchpoint_4_wmr_scanin <= dff_watchpoint_3_wmr_scanout
    dff_watchpoint_5_wmr_scanin <= dff_watchpoint_4_wmr_scanout
    dff_watchpoint_6_wmr_scanin <= dff_watchpoint_5_wmr_scanout
    dff_watchpoint_7_wmr_scanin <= dff_watchpoint_6_wmr_scanout
    wmr_scan_out <= dff_watchpoint_7_wmr_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk, spc_aclk_wmr, lb_scan_en_wmr)
    scan_en_wmr <= test_rep0_dout[0]
    siclk_wmr <= test_rep0_dout[1]
    soclk <= test_rep0_dout[2]
    siclk <= test_rep0_dout[3]
    pce_ov <= test_rep0_dout[4]
    se <= test_rep0_dout[5]
    wsr_data_w <= dff_in_data_dout
    asi_data_in <= asi_data_buf_dout
    mx_asi_state0_din1 <= asi_data_in[7..0]
    mx_asi_state0_sel0 <= dcc_asi_reload_sel[0]
    mx_asi_state0_sel1 <= asc_wrasi[0]
    asi_state0_in <= mx_asi_state0_dout
    mx_asi_state1_din1 <= asi_data_in[7..0]
    mx_asi_state1_sel0 <= dcc_asi_reload_sel[1]
    mx_asi_state1_sel1 <= asc_wrasi[1]
    asi_state1_in <= mx_asi_state1_dout
    mx_asi_state2_din1 <= asi_data_in[7..0]
    mx_asi_state2_sel0 <= dcc_asi_reload_sel[2]
    mx_asi_state2_sel1 <= asc_wrasi[2]
    asi_state2_in <= mx_asi_state2_dout
    mx_asi_state3_din1 <= asi_data_in[7..0]
    mx_asi_state3_sel0 <= dcc_asi_reload_sel[3]
    mx_asi_state3_sel1 <= asc_wrasi[3]
    asi_state3_in <= mx_asi_state3_dout
    mx_asi_state4_din1 <= asi_data_in[7..0]
    mx_asi_state4_sel0 <= dcc_asi_reload_sel[4]
    mx_asi_state4_sel1 <= asc_wrasi[4]
    asi_state4_in <= mx_asi_state4_dout
    mx_asi_state5_din1 <= asi_data_in[7..0]
    mx_asi_state5_sel0 <= dcc_asi_reload_sel[5]
    mx_asi_state5_sel1 <= asc_wrasi[5]
    asi_state5_in <= mx_asi_state5_dout
    mx_asi_state6_din1 <= asi_data_in[7..0]
    mx_asi_state6_sel0 <= dcc_asi_reload_sel[6]
    mx_asi_state6_sel1 <= asc_wrasi[6]
    asi_state6_in <= mx_asi_state6_dout
    mx_asi_state7_din1 <= asi_data_in[7..0]
    mx_asi_state7_sel0 <= dcc_asi_reload_sel[7]
    mx_asi_state7_sel1 <= asc_wrasi[7]
    asi_state7_in <= mx_asi_state7_dout
    inv_sel0_din <= cat(
      asc_wr_p1ctxt[0], asc_wr_s1ctxt[0], asc_wr_p0ctxt[0], asc_wr_s0ctxt[0], asc_wr_pid[0],
      wr_p1ctxt__0_0, wr_s1ctxt__0_0, wr_p0ctxt__0_0, wr_s0ctxt__0_0, wr_pid__0_0
    )
    inv_sel1_din <= cat(
      asc_wr_p1ctxt[1], asc_wr_s1ctxt[1], asc_wr_p0ctxt[1], asc_wr_s0ctxt[1], asc_wr_pid[1],
      wr_p1ctxt__1_1, wr_s1ctxt__1_1, wr_p0ctxt__1_1, wr_s0ctxt__1_1, wr_pid__1_1
    )
    inv_sel2_din <= cat(
      asc_wr_p1ctxt[2], asc_wr_s1ctxt[2], asc_wr_p0ctxt[2], asc_wr_s0ctxt[2], asc_wr_pid[2],
      wr_p1ctxt__2_2, wr_s1ctxt__2_2, wr_p0ctxt__2_2, wr_s0ctxt__2_2, wr_pid__2_2
    )
    inv_sel3_din <= cat(
      asc_wr_p1ctxt[3], asc_wr_s1ctxt[3], asc_wr_p0ctxt[3], asc_wr_s0ctxt[3], asc_wr_pid[3],
      wr_p1ctxt__3_3, wr_s1ctxt__3_3, wr_p0ctxt__3_3, wr_s0ctxt__3_3, wr_pid__3_3
    )
    inv_sel4_din <= cat(
      asc_wr_p1ctxt[4], asc_wr_s1ctxt[4], asc_wr_p0ctxt[4], asc_wr_s0ctxt[4], asc_wr_pid[4],
      wr_p1ctxt__4_4, wr_s1ctxt__4_4, wr_p0ctxt__4_4, wr_s0ctxt__4_4, wr_pid__4_4
    )
    inv_sel5_din <= cat(
      asc_wr_p1ctxt[5], asc_wr_s1ctxt[5], asc_wr_p0ctxt[5], asc_wr_s0ctxt[5], asc_wr_pid[5],
      wr_p1ctxt__5_5, wr_s1ctxt__5_5, wr_p0ctxt__5_5, wr_s0ctxt__5_5, wr_pid__5_5
    )
    inv_sel6_din <= cat(
      asc_wr_p1ctxt[6], asc_wr_s1ctxt[6], asc_wr_p0ctxt[6], asc_wr_s0ctxt[6], asc_wr_pid[6],
      wr_p1ctxt__6_6, wr_s1ctxt__6_6, wr_p0ctxt__6_6, wr_s0ctxt__6_6, wr_pid__6_6
    )
    inv_sel7_din <= cat(
      asc_wr_p1ctxt[7], asc_wr_s1ctxt[7], asc_wr_p0ctxt[7], asc_wr_s0ctxt[7], asc_wr_pid[7],
      wr_p1ctxt__7_7, wr_s1ctxt__7_7, wr_p0ctxt__7_7, wr_s0ctxt__7_7, wr_pid__7_7
    )
    mx_p0ctxt_0_sel0 <= wr_p0ctxt_0_0
    mx_p0ctxt_0_sel1 <= wr_p0ctxt__0_0
    p0ctxt_0_in <= mx_p0ctxt_0_dout
    mx_p0ctxt_1_sel0 <= wr_p0ctxt_1_1
    mx_p0ctxt_1_sel1 <= wr_p0ctxt__1_1
    p0ctxt_1_in <= mx_p0ctxt_1_dout
    mx_p0ctxt_2_sel0 <= wr_p0ctxt_2_2
    mx_p0ctxt_2_sel1 <= wr_p0ctxt__2_2
    p0ctxt_2_in <= mx_p0ctxt_2_dout
    mx_p0ctxt_3_sel0 <= wr_p0ctxt_3_3
    mx_p0ctxt_3_sel1 <= wr_p0ctxt__3_3
    p0ctxt_3_in <= mx_p0ctxt_3_dout
    mx_p0ctxt_4_sel0 <= wr_p0ctxt_4_4
    mx_p0ctxt_4_sel1 <= wr_p0ctxt__4_4
    p0ctxt_4_in <= mx_p0ctxt_4_dout
    mx_p0ctxt_5_sel0 <= wr_p0ctxt_5_5
    mx_p0ctxt_5_sel1 <= wr_p0ctxt__5_5
    p0ctxt_5_in <= mx_p0ctxt_5_dout
    mx_p0ctxt_6_sel0 <= wr_p0ctxt_6_6
    mx_p0ctxt_6_sel1 <= wr_p0ctxt__6_6
    p0ctxt_6_in <= mx_p0ctxt_6_dout
    mx_p0ctxt_7_sel0 <= wr_p0ctxt_7_7
    mx_p0ctxt_7_sel1 <= wr_p0ctxt__7_7
    p0ctxt_7_in <= mx_p0ctxt_7_dout
    mx_p1ctxt_0_sel0 <= wr_p1ctxt_0_0
    mx_p1ctxt_0_sel1 <= wr_p1ctxt__0_0
    p1ctxt_0_in <= mx_p1ctxt_0_dout
    mx_p1ctxt_1_sel0 <= wr_p1ctxt_1_1
    mx_p1ctxt_1_sel1 <= wr_p1ctxt__1_1
    p1ctxt_1_in <= mx_p1ctxt_1_dout
    mx_p1ctxt_2_sel0 <= wr_p1ctxt_2_2
    mx_p1ctxt_2_sel1 <= wr_p1ctxt__2_2
    p1ctxt_2_in <= mx_p1ctxt_2_dout
    mx_p1ctxt_3_sel0 <= wr_p1ctxt_3_3
    mx_p1ctxt_3_sel1 <= wr_p1ctxt__3_3
    p1ctxt_3_in <= mx_p1ctxt_3_dout
    mx_p1ctxt_4_sel0 <= wr_p1ctxt_4_4
    mx_p1ctxt_4_sel1 <= wr_p1ctxt__4_4
    p1ctxt_4_in <= mx_p1ctxt_4_dout
    mx_p1ctxt_5_sel0 <= wr_p1ctxt_5_5
    mx_p1ctxt_5_sel1 <= wr_p1ctxt__5_5
    p1ctxt_5_in <= mx_p1ctxt_5_dout
    mx_p1ctxt_6_sel0 <= wr_p1ctxt_6_6
    mx_p1ctxt_6_sel1 <= wr_p1ctxt__6_6
    p1ctxt_6_in <= mx_p1ctxt_6_dout
    mx_p1ctxt_7_sel0 <= wr_p1ctxt_7_7
    mx_p1ctxt_7_sel1 <= wr_p1ctxt__7_7
    p1ctxt_7_in <= mx_p1ctxt_7_dout
    mx_s0ctxt_0_sel0 <= wr_s0ctxt_0_0
    mx_s0ctxt_0_sel1 <= wr_s0ctxt__0_0
    s0ctxt_0_in <= mx_s0ctxt_0_dout
    mx_s0ctxt_1_sel0 <= wr_s0ctxt_1_1
    mx_s0ctxt_1_sel1 <= wr_s0ctxt__1_1
    s0ctxt_1_in <= mx_s0ctxt_1_dout
    mx_s0ctxt_2_sel0 <= wr_s0ctxt_2_2
    mx_s0ctxt_2_sel1 <= wr_s0ctxt__2_2
    s0ctxt_2_in <= mx_s0ctxt_2_dout
    mx_s0ctxt_3_sel0 <= wr_s0ctxt_3_3
    mx_s0ctxt_3_sel1 <= wr_s0ctxt__3_3
    s0ctxt_3_in <= mx_s0ctxt_3_dout
    mx_s0ctxt_4_sel0 <= wr_s0ctxt_4_4
    mx_s0ctxt_4_sel1 <= wr_s0ctxt__4_4
    s0ctxt_4_in <= mx_s0ctxt_4_dout
    mx_s0ctxt_5_sel0 <= wr_s0ctxt_5_5
    mx_s0ctxt_5_sel1 <= wr_s0ctxt__5_5
    s0ctxt_5_in <= mx_s0ctxt_5_dout
    mx_s0ctxt_6_sel0 <= wr_s0ctxt_6_6
    mx_s0ctxt_6_sel1 <= wr_s0ctxt__6_6
    s0ctxt_6_in <= mx_s0ctxt_6_dout
    mx_s0ctxt_7_sel0 <= wr_s0ctxt_7_7
    mx_s0ctxt_7_sel1 <= wr_s0ctxt__7_7
    s0ctxt_7_in <= mx_s0ctxt_7_dout
    mx_s1ctxt_0_sel0 <= wr_s1ctxt_0_0
    mx_s1ctxt_0_sel1 <= wr_s1ctxt__0_0
    s1ctxt_0_in <= mx_s1ctxt_0_dout
    mx_s1ctxt_1_sel0 <= wr_s1ctxt_1_1
    mx_s1ctxt_1_sel1 <= wr_s1ctxt__1_1
    s1ctxt_1_in <= mx_s1ctxt_1_dout
    mx_s1ctxt_2_sel0 <= wr_s1ctxt_2_2
    mx_s1ctxt_2_sel1 <= wr_s1ctxt__2_2
    s1ctxt_2_in <= mx_s1ctxt_2_dout
    mx_s1ctxt_3_sel0 <= wr_s1ctxt_3_3
    mx_s1ctxt_3_sel1 <= wr_s1ctxt__3_3
    s1ctxt_3_in <= mx_s1ctxt_3_dout
    mx_s1ctxt_4_sel0 <= wr_s1ctxt_4_4
    mx_s1ctxt_4_sel1 <= wr_s1ctxt__4_4
    s1ctxt_4_in <= mx_s1ctxt_4_dout
    mx_s1ctxt_5_sel0 <= wr_s1ctxt_5_5
    mx_s1ctxt_5_sel1 <= wr_s1ctxt__5_5
    s1ctxt_5_in <= mx_s1ctxt_5_dout
    mx_s1ctxt_6_sel0 <= wr_s1ctxt_6_6
    mx_s1ctxt_6_sel1 <= wr_s1ctxt__6_6
    s1ctxt_6_in <= mx_s1ctxt_6_dout
    mx_s1ctxt_7_sel0 <= wr_s1ctxt_7_7
    mx_s1ctxt_7_sel1 <= wr_s1ctxt__7_7
    s1ctxt_7_in <= mx_s1ctxt_7_dout
    mx_pid0_din0 <= asi_data_in[2..0]
    mx_pid0_sel0 <= wr_pid_0_0
    mx_pid0_sel1 <= wr_pid__0_0
    pid0_in <= mx_pid0_dout
    mx_pid1_din0 <= asi_data_in[2..0]
    mx_pid1_sel0 <= wr_pid_1_1
    mx_pid1_sel1 <= wr_pid__1_1
    pid1_in <= mx_pid1_dout
    mx_pid2_din0 <= asi_data_in[2..0]
    mx_pid2_sel0 <= wr_pid_2_2
    mx_pid2_sel1 <= wr_pid__2_2
    pid2_in <= mx_pid2_dout
    mx_pid3_din0 <= asi_data_in[2..0]
    mx_pid3_sel0 <= wr_pid_3_3
    mx_pid3_sel1 <= wr_pid__3_3
    pid3_in <= mx_pid3_dout
    mx_pid4_din0 <= asi_data_in[2..0]
    mx_pid4_sel0 <= wr_pid_4_4
    mx_pid4_sel1 <= wr_pid__4_4
    pid4_in <= mx_pid4_dout
    mx_pid5_din0 <= asi_data_in[2..0]
    mx_pid5_sel0 <= wr_pid_5_5
    mx_pid5_sel1 <= wr_pid__5_5
    pid5_in <= mx_pid5_dout
    mx_pid6_din0 <= asi_data_in[2..0]
    mx_pid6_sel0 <= wr_pid_6_6
    mx_pid6_sel1 <= wr_pid__6_6
    pid6_in <= mx_pid6_dout
    mx_pid7_din0 <= asi_data_in[2..0]
    mx_pid7_sel0 <= wr_pid_7_7
    mx_pid7_sel1 <= wr_pid__7_7
    pid7_in <= mx_pid7_dout
    dff_state0_din <= cat(pid0_in, p1ctxt_0_in, s1ctxt_0_in, p0ctxt_0_in, s0ctxt_0_in, asi_state0_in)
    dff_state0_en <= lit(1, width: 1)
    state0 <= dff_state0_dout
    dff_state1_din <= cat(pid1_in, p1ctxt_1_in, s1ctxt_1_in, p0ctxt_1_in, s0ctxt_1_in, asi_state1_in)
    dff_state1_en <= lit(1, width: 1)
    state1 <= dff_state1_dout
    dff_state2_din <= cat(pid2_in, p1ctxt_2_in, s1ctxt_2_in, p0ctxt_2_in, s0ctxt_2_in, asi_state2_in)
    dff_state2_en <= lit(1, width: 1)
    state2 <= dff_state2_dout
    dff_state3_din <= cat(pid3_in, p1ctxt_3_in, s1ctxt_3_in, p0ctxt_3_in, s0ctxt_3_in, asi_state3_in)
    dff_state3_en <= lit(1, width: 1)
    state3 <= dff_state3_dout
    dff_state4_din <= cat(pid4_in, p1ctxt_4_in, s1ctxt_4_in, p0ctxt_4_in, s0ctxt_4_in, asi_state4_in)
    dff_state4_en <= lit(1, width: 1)
    state4 <= dff_state4_dout
    dff_state5_din <= cat(pid5_in, p1ctxt_5_in, s1ctxt_5_in, p0ctxt_5_in, s0ctxt_5_in, asi_state5_in)
    dff_state5_en <= lit(1, width: 1)
    state5 <= dff_state5_dout
    dff_state6_din <= cat(pid6_in, p1ctxt_6_in, s1ctxt_6_in, p0ctxt_6_in, s0ctxt_6_in, asi_state6_in)
    dff_state6_en <= lit(1, width: 1)
    state6 <= dff_state6_dout
    dff_state7_din <= cat(pid7_in, p1ctxt_7_in, s1ctxt_7_in, p0ctxt_7_in, s0ctxt_7_in, asi_state7_in)
    dff_state7_en <= lit(1, width: 1)
    state7 <= dff_state7_dout
    mx_ctxt0_din0 <= state0[62..8]
    mx_ctxt0_din1 <= state1[62..8]
    mx_ctxt0_din2 <= state2[62..8]
    mx_ctxt0_din3 <= state3[62..8]
    mx_ctxt1_din0 <= state4[62..8]
    mx_ctxt1_din1 <= state5[62..8]
    mx_ctxt1_din2 <= state6[62..8]
    mx_ctxt1_din3 <= state7[62..8]
    mx_asi0_din0 <= cat(asi_state0, dmmu_enable_0_0)
    mx_asi0_din1 <= cat(asi_state1, dmmu_enable_1_1)
    mx_asi0_din2 <= cat(asi_state2, dmmu_enable_2_2)
    mx_asi0_din3 <= cat(asi_state3, dmmu_enable_3_3)
    dmmu_enable_tg0 <= mx_asi0_dout[0]
    mx_asi1_din0 <= cat(asi_state4, dmmu_enable_4_4)
    mx_asi1_din1 <= cat(asi_state5, dmmu_enable_5_5)
    mx_asi1_din2 <= cat(asi_state6, dmmu_enable_6_6)
    mx_asi1_din3 <= cat(asi_state7, dmmu_enable_7_7)
    dmmu_enable_tg1 <= mx_asi1_dout[0]
    dff_mx_ctxt_din0 <= mx_ctxt1_dout
    dff_mx_ctxt_din1 <= mx_ctxt0_dout
    dff_mx_ctxt_en <= lit(1, width: 1)
    dcs_s0ctxt_e <= dff_mx_ctxt_dout[12..0]
    dcs_p0ctxt_e <= dff_mx_ctxt_dout[25..13]
    dcs_s1ctxt_e <= dff_mx_ctxt_dout[38..26]
    dcs_p1ctxt_e <= dff_mx_ctxt_dout[51..39]
    dcs_pid_e <= dff_mx_ctxt_dout[54..52]
    mx_asi_din0 <= cat(state_tg1_7_0, dmmu_enable_tg1)
    mx_asi_din1 <= cat(state_tg0_7_0, dmmu_enable_tg0)
    dcs_dmmu_enable_d <= mx_asi_dout[0]
    dcs_asi_d <= mx_asi_dout[8..1]
    context0_e <= mx_context0_dout
    dcs_context0_e <= buf_context0_dout
    context1_e <= mx_context1_dout
    dcs_context1_e <= buf_context1_dout
    dff_context_m_din <= cat(dcc_dcs_memref_e, context0_e)
    dcs_context0_m <= dff_context_m_dout[12..0]
    memref_m <= dff_context_m_dout[13]
    dff_context_b_din <= cat(dcs_context0_m, dcs_wpt_mode_m, dcs_wpt_mask_m, dcs_wpt_enable_m, lsu_ctl_reg_m)
    lsu_ctl_reg_b <= dff_context_b_dout[4..0]
    dcs_wpt_enable_b <= dff_context_b_dout[6..5]
    dcs_wpt_mask_b <= dff_context_b_dout[14..7]
    dcs_wpt_mode_b <= dff_context_b_dout[16..15]
    dcs_context0_b <= dff_context_b_dout[29..17]
    lsu_context_b <= context_buf_dout
    dff_state_m_din <= cat(dcs_pid_e, dcs_p1ctxt_e, dcs_s1ctxt_e, dcs_p0ctxt_e, dcs_s0ctxt_e)
    dcs_s0ctxt_m <= dff_state_m_dout[12..0]
    dcs_p0ctxt_m <= dff_state_m_dout[25..13]
    dcs_s1ctxt_m <= dff_state_m_dout[38..26]
    dcs_p1ctxt_m <= dff_state_m_dout[51..39]
    dcs_pid_m <= dff_state_m_dout[54..52]
    mx_state_rd_din4 <= cat(lit(0, width: 10), dcs_pid_m)
    ldxa_asi_data_m <= mx_state_rd_dout
    dff_stg_b_din0 <= cat(watchpoint_m, lit(0, width: 2))
    dff_stg_b_din1 <= cat(lit(0, width: 34), ldxa_asi_data_m)
    stg_b <= dff_stg_b_dout
    mx_asi_b_din0 <= cat(watchpoint_b[44].replicate(16), watchpoint_b, lit(0, width: 3))
    mx_asi_b_din1 <= cat(
      lit(0, width: 29), dcs_wpt_mode_b, dcs_wpt_mask_b, dcs_wpt_enable_b, lit(0, width: 18),
      lsu_ctl_reg_b
    )
    mx_asi_b_din2 <= cat(lit(0, width: 56), dca_rparity_b)
    mx_asi_b_din3 <= cat(
      lit(0, width: 26), max_strand_id, lit(0, width: 10), max_core_id, lit(0, width: 10), core_id
    )
    mx_asi_b_din4 <= cat(lit(0, width: 58), core_id)
    mx_asi_b_din5 <= cat(lit(0, width: 32), lsu_asi_error_inject)
    mx_asi_b_din6 <= cat(lit(0, width: 48), lsu_asi_pwr_mgmt)
    mx_asi_b_din7 <= cat(lit(0, width: 51), ldxa_asi_data_b)
    ldxa_asi_data_b_2 <= mx_asi_b_dout
    dff_asi_w_din0 <= cat(lit(0, width: 62), dcc_direct_map, lsu_ifu_direct_map)
    dcs_ldxa_asi_data_w <= dff_asi_w_dout
    dff_watchpoint_0_din <= wsr_data_w[47..3]
    dff_watchpoint_0_en <= dcc_wr_wtchpt[0]
    watchpoint0 <= dff_watchpoint_0_dout
    dff_watchpoint_1_din <= wsr_data_w[47..3]
    dff_watchpoint_1_en <= dcc_wr_wtchpt[1]
    watchpoint1 <= dff_watchpoint_1_dout
    dff_watchpoint_2_din <= wsr_data_w[47..3]
    dff_watchpoint_2_en <= dcc_wr_wtchpt[2]
    watchpoint2 <= dff_watchpoint_2_dout
    dff_watchpoint_3_din <= wsr_data_w[47..3]
    dff_watchpoint_3_en <= dcc_wr_wtchpt[3]
    watchpoint3 <= dff_watchpoint_3_dout
    dff_watchpoint_4_din <= wsr_data_w[47..3]
    dff_watchpoint_4_en <= dcc_wr_wtchpt[4]
    watchpoint4 <= dff_watchpoint_4_dout
    dff_watchpoint_5_din <= wsr_data_w[47..3]
    dff_watchpoint_5_en <= dcc_wr_wtchpt[5]
    watchpoint5 <= dff_watchpoint_5_dout
    dff_watchpoint_6_din <= wsr_data_w[47..3]
    dff_watchpoint_6_en <= dcc_wr_wtchpt[6]
    watchpoint6 <= dff_watchpoint_6_dout
    dff_watchpoint_7_din <= wsr_data_w[47..3]
    dff_watchpoint_7_en <= dcc_wr_wtchpt[7]
    watchpoint7 <= dff_watchpoint_7_dout
    watchpoint_mx_m <= mx_watchpoint_dout
    watchpoint_m <= buf_watchpoint_dout
    clr_ctl_0_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_0_din1 <= tlu_lsu_clear_ctl_reg_[0].replicate(17)
    ctl_reg0_in <= clr_ctl_0_dout
    clr_ctl_1_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_1_din1 <= tlu_lsu_clear_ctl_reg_[1].replicate(17)
    ctl_reg1_in <= clr_ctl_1_dout
    clr_ctl_2_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_2_din1 <= tlu_lsu_clear_ctl_reg_[2].replicate(17)
    ctl_reg2_in <= clr_ctl_2_dout
    clr_ctl_3_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_3_din1 <= tlu_lsu_clear_ctl_reg_[3].replicate(17)
    ctl_reg3_in <= clr_ctl_3_dout
    clr_ctl_4_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_4_din1 <= tlu_lsu_clear_ctl_reg_[4].replicate(17)
    ctl_reg4_in <= clr_ctl_4_dout
    clr_ctl_5_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_5_din1 <= tlu_lsu_clear_ctl_reg_[5].replicate(17)
    ctl_reg5_in <= clr_ctl_5_dout
    clr_ctl_6_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_6_din1 <= tlu_lsu_clear_ctl_reg_[6].replicate(17)
    ctl_reg6_in <= clr_ctl_6_dout
    clr_ctl_7_din0 <= cat(wsr_data_w[34..23], wsr_data_w[4..0])
    clr_ctl_7_din1 <= tlu_lsu_clear_ctl_reg_[7].replicate(17)
    ctl_reg7_in <= clr_ctl_7_dout
    dff_lsu_ctl_0_en <= dcc_wr_lsu_ctl_reg[0]
    wpt_enable_0 <= dff_lsu_ctl_0_dout[6..5]
    wpt_mask_0 <= dff_lsu_ctl_0_dout[14..7]
    wpt_mode_0 <= dff_lsu_ctl_0_dout[16..15]
    dff_lsu_ctl_1_en <= dcc_wr_lsu_ctl_reg[1]
    wpt_enable_1 <= dff_lsu_ctl_1_dout[6..5]
    wpt_mask_1 <= dff_lsu_ctl_1_dout[14..7]
    wpt_mode_1 <= dff_lsu_ctl_1_dout[16..15]
    dff_lsu_ctl_2_en <= dcc_wr_lsu_ctl_reg[2]
    wpt_enable_2 <= dff_lsu_ctl_2_dout[6..5]
    wpt_mask_2 <= dff_lsu_ctl_2_dout[14..7]
    wpt_mode_2 <= dff_lsu_ctl_2_dout[16..15]
    dff_lsu_ctl_3_en <= dcc_wr_lsu_ctl_reg[3]
    wpt_enable_3 <= dff_lsu_ctl_3_dout[6..5]
    wpt_mask_3 <= dff_lsu_ctl_3_dout[14..7]
    wpt_mode_3 <= dff_lsu_ctl_3_dout[16..15]
    dff_lsu_ctl_4_en <= dcc_wr_lsu_ctl_reg[4]
    wpt_enable_4 <= dff_lsu_ctl_4_dout[6..5]
    wpt_mask_4 <= dff_lsu_ctl_4_dout[14..7]
    wpt_mode_4 <= dff_lsu_ctl_4_dout[16..15]
    dff_lsu_ctl_5_en <= dcc_wr_lsu_ctl_reg[5]
    wpt_enable_5 <= dff_lsu_ctl_5_dout[6..5]
    wpt_mask_5 <= dff_lsu_ctl_5_dout[14..7]
    wpt_mode_5 <= dff_lsu_ctl_5_dout[16..15]
    dff_lsu_ctl_6_en <= dcc_wr_lsu_ctl_reg[6]
    wpt_enable_6 <= dff_lsu_ctl_6_dout[6..5]
    wpt_mask_6 <= dff_lsu_ctl_6_dout[14..7]
    wpt_mode_6 <= dff_lsu_ctl_6_dout[16..15]
    dff_lsu_ctl_7_en <= dcc_wr_lsu_ctl_reg[7]
    wpt_enable_7 <= dff_lsu_ctl_7_dout[6..5]
    wpt_mask_7 <= dff_lsu_ctl_7_dout[14..7]
    wpt_mode_7 <= dff_lsu_ctl_7_dout[16..15]
    buf_lsu_ctl_0_din <= cat(immu_enable_0_0, dc_enable_0_0, ic_enable_0_0)
    buf_lsu_ctl_1_din <= cat(immu_enable_1_1, dc_enable_1_1, ic_enable_1_1)
    buf_lsu_ctl_2_din <= cat(immu_enable_2_2, dc_enable_2_2, ic_enable_2_2)
    buf_lsu_ctl_3_din <= cat(immu_enable_3_3, dc_enable_3_3, ic_enable_3_3)
    buf_lsu_ctl_4_din <= cat(immu_enable_4_4, dc_enable_4_4, ic_enable_4_4)
    buf_lsu_ctl_5_din <= cat(immu_enable_5_5, dc_enable_5_5, ic_enable_5_5)
    buf_lsu_ctl_6_din <= cat(immu_enable_6_6, dc_enable_6_6, ic_enable_6_6)
    buf_lsu_ctl_7_din <= cat(immu_enable_7_7, dc_enable_7_7, ic_enable_7_7)
    mx_lsu_ctl_din0 <= cat(
      wpt_mode_0, wpt_mask_0, wpt_enable_0, spec_enable_0_0, dmmu_enable_0_0, immu_enable_0_0,
      dc_enable_0_0, ic_enable_0_0
    )
    mx_lsu_ctl_din1 <= cat(
      wpt_mode_1, wpt_mask_1, wpt_enable_1, spec_enable_1_1, dmmu_enable_1_1, immu_enable_1_1,
      dc_enable_1_1, ic_enable_1_1
    )
    mx_lsu_ctl_din2 <= cat(
      wpt_mode_2, wpt_mask_2, wpt_enable_2, spec_enable_2_2, dmmu_enable_2_2, immu_enable_2_2,
      dc_enable_2_2, ic_enable_2_2
    )
    mx_lsu_ctl_din3 <= cat(
      wpt_mode_3, wpt_mask_3, wpt_enable_3, spec_enable_3_3, dmmu_enable_3_3, immu_enable_3_3,
      dc_enable_3_3, ic_enable_3_3
    )
    mx_lsu_ctl_din4 <= cat(
      wpt_mode_4, wpt_mask_4, wpt_enable_4, spec_enable_4_4, dmmu_enable_4_4, immu_enable_4_4,
      dc_enable_4_4, ic_enable_4_4
    )
    mx_lsu_ctl_din5 <= cat(
      wpt_mode_5, wpt_mask_5, wpt_enable_5, spec_enable_5_5, dmmu_enable_5_5, immu_enable_5_5,
      dc_enable_5_5, ic_enable_5_5
    )
    mx_lsu_ctl_din6 <= cat(
      wpt_mode_6, wpt_mask_6, wpt_enable_6, spec_enable_6_6, dmmu_enable_6_6, immu_enable_6_6,
      dc_enable_6_6, ic_enable_6_6
    )
    mx_lsu_ctl_din7 <= cat(
      wpt_mode_7, wpt_mask_7, wpt_enable_7, spec_enable_7_7, dmmu_enable_7_7, immu_enable_7_7,
      dc_enable_7_7, ic_enable_7_7
    )
    lsu_ctl_mx <= mx_lsu_ctl_dout
    lsu_ctl_reg_m <= buf_lsu_ctl_dout[4..0]
    dcs_wpt_enable_m <= buf_lsu_ctl_dout[6..5]
    dcs_wpt_mask_m <= buf_lsu_ctl_dout[14..7]
    dcs_wpt_mode_m <= buf_lsu_ctl_dout[16..15]
    dff_error_inject_din <= cat(
      wsr_data_w[31], lit(0, width: 1), wsr_data_w[29..19], lit(0, width: 1), wsr_data_w[17],
      lit(0, width: 9), wsr_data_w[7..0]
    )
    asi_error_inject <= dff_error_inject_dout
    lsu_asi_error_inject <= buf_error_inject_dout
    dff_pwr_mgmt_din <= wsr_data_w[15..0]
    asi_pwr_mgmt <= dff_pwr_mgmt_dout
    lsu_asi_pwr_mgmt <= buf_pwr_mgmt_dout
    dff_va_b_din <= cat(tlu_asi_0, tlu_asi_1, lsu_va_m)
    dff_va_b_en <= lit(1, width: 1)
    va_b <= dff_va_b_dout[20..0]
    reload_asi_1 <= dff_va_b_dout[28..21]
    reload_asi_0 <= dff_va_b_dout[36..29]
    lsu_va_b <= buf_va_b_dout
    wr_pid_0_0 <= inv_sel0_dout[0]
    wr_pid_1_1 <= inv_sel1_dout[0]
    wr_pid_2_2 <= inv_sel2_dout[0]
    wr_pid_3_3 <= inv_sel3_dout[0]
    wr_pid_4_4 <= inv_sel4_dout[0]
    wr_pid_5_5 <= inv_sel5_dout[0]
    wr_pid_6_6 <= inv_sel6_dout[0]
    wr_pid_7_7 <= inv_sel7_dout[0]
    wr_pid <= cat(
      wr_pid_7_7, wr_pid_6_6, wr_pid_5_5, wr_pid_4_4, wr_pid_3_3, wr_pid_2_2, wr_pid_1_1, wr_pid_0_0
    )
    wr_s0ctxt_0_0 <= inv_sel0_dout[1]
    wr_s0ctxt_1_1 <= inv_sel1_dout[1]
    wr_s0ctxt_2_2 <= inv_sel2_dout[1]
    wr_s0ctxt_3_3 <= inv_sel3_dout[1]
    wr_s0ctxt_4_4 <= inv_sel4_dout[1]
    wr_s0ctxt_5_5 <= inv_sel5_dout[1]
    wr_s0ctxt_6_6 <= inv_sel6_dout[1]
    wr_s0ctxt_7_7 <= inv_sel7_dout[1]
    wr_s0ctxt <= cat(
      wr_s0ctxt_7_7, wr_s0ctxt_6_6, wr_s0ctxt_5_5, wr_s0ctxt_4_4, wr_s0ctxt_3_3, wr_s0ctxt_2_2,
      wr_s0ctxt_1_1, wr_s0ctxt_0_0
    )
    wr_p0ctxt_0_0 <= inv_sel0_dout[2]
    wr_p0ctxt_1_1 <= inv_sel1_dout[2]
    wr_p0ctxt_2_2 <= inv_sel2_dout[2]
    wr_p0ctxt_3_3 <= inv_sel3_dout[2]
    wr_p0ctxt_4_4 <= inv_sel4_dout[2]
    wr_p0ctxt_5_5 <= inv_sel5_dout[2]
    wr_p0ctxt_6_6 <= inv_sel6_dout[2]
    wr_p0ctxt_7_7 <= inv_sel7_dout[2]
    wr_p0ctxt <= cat(
      wr_p0ctxt_7_7, wr_p0ctxt_6_6, wr_p0ctxt_5_5, wr_p0ctxt_4_4, wr_p0ctxt_3_3, wr_p0ctxt_2_2,
      wr_p0ctxt_1_1, wr_p0ctxt_0_0
    )
    wr_s1ctxt_0_0 <= inv_sel0_dout[3]
    wr_s1ctxt_1_1 <= inv_sel1_dout[3]
    wr_s1ctxt_2_2 <= inv_sel2_dout[3]
    wr_s1ctxt_3_3 <= inv_sel3_dout[3]
    wr_s1ctxt_4_4 <= inv_sel4_dout[3]
    wr_s1ctxt_5_5 <= inv_sel5_dout[3]
    wr_s1ctxt_6_6 <= inv_sel6_dout[3]
    wr_s1ctxt_7_7 <= inv_sel7_dout[3]
    wr_s1ctxt <= cat(
      wr_s1ctxt_7_7, wr_s1ctxt_6_6, wr_s1ctxt_5_5, wr_s1ctxt_4_4, wr_s1ctxt_3_3, wr_s1ctxt_2_2,
      wr_s1ctxt_1_1, wr_s1ctxt_0_0
    )
    wr_p1ctxt_0_0 <= inv_sel0_dout[4]
    wr_p1ctxt_1_1 <= inv_sel1_dout[4]
    wr_p1ctxt_2_2 <= inv_sel2_dout[4]
    wr_p1ctxt_3_3 <= inv_sel3_dout[4]
    wr_p1ctxt_4_4 <= inv_sel4_dout[4]
    wr_p1ctxt_5_5 <= inv_sel5_dout[4]
    wr_p1ctxt_6_6 <= inv_sel6_dout[4]
    wr_p1ctxt_7_7 <= inv_sel7_dout[4]
    wr_p1ctxt <= cat(
      wr_p1ctxt_7_7, wr_p1ctxt_6_6, wr_p1ctxt_5_5, wr_p1ctxt_4_4, wr_p1ctxt_3_3, wr_p1ctxt_2_2,
      wr_p1ctxt_1_1, wr_p1ctxt_0_0
    )
    wr_pid__0_0 <= inv_sel0_dout[5]
    wr_pid__1_1 <= inv_sel1_dout[5]
    wr_pid__2_2 <= inv_sel2_dout[5]
    wr_pid__3_3 <= inv_sel3_dout[5]
    wr_pid__4_4 <= inv_sel4_dout[5]
    wr_pid__5_5 <= inv_sel5_dout[5]
    wr_pid__6_6 <= inv_sel6_dout[5]
    wr_pid__7_7 <= inv_sel7_dout[5]
    wr_pid_ <= cat(
      wr_pid__7_7, wr_pid__6_6, wr_pid__5_5, wr_pid__4_4, wr_pid__3_3, wr_pid__2_2, wr_pid__1_1,
      wr_pid__0_0
    )
    wr_s0ctxt__0_0 <= inv_sel0_dout[6]
    wr_s0ctxt__1_1 <= inv_sel1_dout[6]
    wr_s0ctxt__2_2 <= inv_sel2_dout[6]
    wr_s0ctxt__3_3 <= inv_sel3_dout[6]
    wr_s0ctxt__4_4 <= inv_sel4_dout[6]
    wr_s0ctxt__5_5 <= inv_sel5_dout[6]
    wr_s0ctxt__6_6 <= inv_sel6_dout[6]
    wr_s0ctxt__7_7 <= inv_sel7_dout[6]
    wr_s0ctxt_ <= cat(
      wr_s0ctxt__7_7, wr_s0ctxt__6_6, wr_s0ctxt__5_5, wr_s0ctxt__4_4, wr_s0ctxt__3_3, wr_s0ctxt__2_2,
      wr_s0ctxt__1_1, wr_s0ctxt__0_0
    )
    wr_p0ctxt__0_0 <= inv_sel0_dout[7]
    wr_p0ctxt__1_1 <= inv_sel1_dout[7]
    wr_p0ctxt__2_2 <= inv_sel2_dout[7]
    wr_p0ctxt__3_3 <= inv_sel3_dout[7]
    wr_p0ctxt__4_4 <= inv_sel4_dout[7]
    wr_p0ctxt__5_5 <= inv_sel5_dout[7]
    wr_p0ctxt__6_6 <= inv_sel6_dout[7]
    wr_p0ctxt__7_7 <= inv_sel7_dout[7]
    wr_p0ctxt_ <= cat(
      wr_p0ctxt__7_7, wr_p0ctxt__6_6, wr_p0ctxt__5_5, wr_p0ctxt__4_4, wr_p0ctxt__3_3, wr_p0ctxt__2_2,
      wr_p0ctxt__1_1, wr_p0ctxt__0_0
    )
    wr_s1ctxt__0_0 <= inv_sel0_dout[8]
    wr_s1ctxt__1_1 <= inv_sel1_dout[8]
    wr_s1ctxt__2_2 <= inv_sel2_dout[8]
    wr_s1ctxt__3_3 <= inv_sel3_dout[8]
    wr_s1ctxt__4_4 <= inv_sel4_dout[8]
    wr_s1ctxt__5_5 <= inv_sel5_dout[8]
    wr_s1ctxt__6_6 <= inv_sel6_dout[8]
    wr_s1ctxt__7_7 <= inv_sel7_dout[8]
    wr_s1ctxt_ <= cat(
      wr_s1ctxt__7_7, wr_s1ctxt__6_6, wr_s1ctxt__5_5, wr_s1ctxt__4_4, wr_s1ctxt__3_3, wr_s1ctxt__2_2,
      wr_s1ctxt__1_1, wr_s1ctxt__0_0
    )
    wr_p1ctxt__0_0 <= inv_sel0_dout[9]
    wr_p1ctxt__1_1 <= inv_sel1_dout[9]
    wr_p1ctxt__2_2 <= inv_sel2_dout[9]
    wr_p1ctxt__3_3 <= inv_sel3_dout[9]
    wr_p1ctxt__4_4 <= inv_sel4_dout[9]
    wr_p1ctxt__5_5 <= inv_sel5_dout[9]
    wr_p1ctxt__6_6 <= inv_sel6_dout[9]
    wr_p1ctxt__7_7 <= inv_sel7_dout[9]
    wr_p1ctxt_ <= cat(
      wr_p1ctxt__7_7, wr_p1ctxt__6_6, wr_p1ctxt__5_5, wr_p1ctxt__4_4, wr_p1ctxt__3_3, wr_p1ctxt__2_2,
      wr_p1ctxt__1_1, wr_p1ctxt__0_0
    )
    state_tg0_7_0 <= mx_asi0_dout[8..1]
    state_tg0 <= cat(mx_ctxt0_dout, state_tg0_7_0)
    state_tg1_7_0 <= mx_asi1_dout[8..1]
    state_tg1 <= cat(mx_ctxt1_dout, state_tg1_7_0)
    ic_enable_0_0 <= dff_lsu_ctl_0_dout[0]
    ic_enable_1_1 <= dff_lsu_ctl_1_dout[0]
    ic_enable_2_2 <= dff_lsu_ctl_2_dout[0]
    ic_enable_3_3 <= dff_lsu_ctl_3_dout[0]
    ic_enable_4_4 <= dff_lsu_ctl_4_dout[0]
    ic_enable_5_5 <= dff_lsu_ctl_5_dout[0]
    ic_enable_6_6 <= dff_lsu_ctl_6_dout[0]
    ic_enable_7_7 <= dff_lsu_ctl_7_dout[0]
    ic_enable <= cat(
      ic_enable_7_7, ic_enable_6_6, ic_enable_5_5, ic_enable_4_4, ic_enable_3_3, ic_enable_2_2,
      ic_enable_1_1, ic_enable_0_0
    )
    dc_enable_0_0 <= dff_lsu_ctl_0_dout[1]
    dc_enable_1_1 <= dff_lsu_ctl_1_dout[1]
    dc_enable_2_2 <= dff_lsu_ctl_2_dout[1]
    dc_enable_3_3 <= dff_lsu_ctl_3_dout[1]
    dc_enable_4_4 <= dff_lsu_ctl_4_dout[1]
    dc_enable_5_5 <= dff_lsu_ctl_5_dout[1]
    dc_enable_6_6 <= dff_lsu_ctl_6_dout[1]
    dc_enable_7_7 <= dff_lsu_ctl_7_dout[1]
    dc_enable <= cat(
      dc_enable_7_7, dc_enable_6_6, dc_enable_5_5, dc_enable_4_4, dc_enable_3_3, dc_enable_2_2,
      dc_enable_1_1, dc_enable_0_0
    )
    immu_enable_0_0 <= dff_lsu_ctl_0_dout[2]
    immu_enable_1_1 <= dff_lsu_ctl_1_dout[2]
    immu_enable_2_2 <= dff_lsu_ctl_2_dout[2]
    immu_enable_3_3 <= dff_lsu_ctl_3_dout[2]
    immu_enable_4_4 <= dff_lsu_ctl_4_dout[2]
    immu_enable_5_5 <= dff_lsu_ctl_5_dout[2]
    immu_enable_6_6 <= dff_lsu_ctl_6_dout[2]
    immu_enable_7_7 <= dff_lsu_ctl_7_dout[2]
    immu_enable <= cat(
      immu_enable_7_7, immu_enable_6_6, immu_enable_5_5, immu_enable_4_4, immu_enable_3_3,
      immu_enable_2_2, immu_enable_1_1, immu_enable_0_0
    )
    dmmu_enable_0_0 <= dff_lsu_ctl_0_dout[3]
    dmmu_enable_1_1 <= dff_lsu_ctl_1_dout[3]
    dmmu_enable_2_2 <= dff_lsu_ctl_2_dout[3]
    dmmu_enable_3_3 <= dff_lsu_ctl_3_dout[3]
    dmmu_enable_4_4 <= dff_lsu_ctl_4_dout[3]
    dmmu_enable_5_5 <= dff_lsu_ctl_5_dout[3]
    dmmu_enable_6_6 <= dff_lsu_ctl_6_dout[3]
    dmmu_enable_7_7 <= dff_lsu_ctl_7_dout[3]
    dmmu_enable <= cat(
      dmmu_enable_7_7, dmmu_enable_6_6, dmmu_enable_5_5, dmmu_enable_4_4, dmmu_enable_3_3,
      dmmu_enable_2_2, dmmu_enable_1_1, dmmu_enable_0_0
    )
    spec_enable_0_0 <= dff_lsu_ctl_0_dout[4]
    spec_enable_1_1 <= dff_lsu_ctl_1_dout[4]
    spec_enable_2_2 <= dff_lsu_ctl_2_dout[4]
    spec_enable_3_3 <= dff_lsu_ctl_3_dout[4]
    spec_enable_4_4 <= dff_lsu_ctl_4_dout[4]
    spec_enable_5_5 <= dff_lsu_ctl_5_dout[4]
    spec_enable_6_6 <= dff_lsu_ctl_6_dout[4]
    spec_enable_7_7 <= dff_lsu_ctl_7_dout[4]
    spec_enable <= cat(
      spec_enable_7_7, spec_enable_6_6, spec_enable_5_5, spec_enable_4_4, spec_enable_3_3,
      spec_enable_2_2, spec_enable_1_1, spec_enable_0_0
    )
    lsu_ic_enable_0_0 <= buf_lsu_ctl_0_dout[0]
    lsu_ic_enable_1_1 <= buf_lsu_ctl_1_dout[0]
    lsu_ic_enable_2_2 <= buf_lsu_ctl_2_dout[0]
    lsu_ic_enable_3_3 <= buf_lsu_ctl_3_dout[0]
    lsu_ic_enable_4_4 <= buf_lsu_ctl_4_dout[0]
    lsu_ic_enable_5_5 <= buf_lsu_ctl_5_dout[0]
    lsu_ic_enable_6_6 <= buf_lsu_ctl_6_dout[0]
    lsu_ic_enable_7_7 <= buf_lsu_ctl_7_dout[0]
    lsu_ic_enable <= cat(
      lsu_ic_enable_7_7, lsu_ic_enable_6_6, lsu_ic_enable_5_5, lsu_ic_enable_4_4, lsu_ic_enable_3_3,
      lsu_ic_enable_2_2, lsu_ic_enable_1_1, lsu_ic_enable_0_0
    )
    dcs_dc_enable_0_0 <= buf_lsu_ctl_0_dout[1]
    dcs_dc_enable_1_1 <= buf_lsu_ctl_1_dout[1]
    dcs_dc_enable_2_2 <= buf_lsu_ctl_2_dout[1]
    dcs_dc_enable_3_3 <= buf_lsu_ctl_3_dout[1]
    dcs_dc_enable_4_4 <= buf_lsu_ctl_4_dout[1]
    dcs_dc_enable_5_5 <= buf_lsu_ctl_5_dout[1]
    dcs_dc_enable_6_6 <= buf_lsu_ctl_6_dout[1]
    dcs_dc_enable_7_7 <= buf_lsu_ctl_7_dout[1]
    dcs_dc_enable <= cat(
      dcs_dc_enable_7_7, dcs_dc_enable_6_6, dcs_dc_enable_5_5, dcs_dc_enable_4_4, dcs_dc_enable_3_3,
      dcs_dc_enable_2_2, dcs_dc_enable_1_1, dcs_dc_enable_0_0
    )
    lsu_immu_enable_0_0 <= buf_lsu_ctl_0_dout[2]
    lsu_immu_enable_1_1 <= buf_lsu_ctl_1_dout[2]
    lsu_immu_enable_2_2 <= buf_lsu_ctl_2_dout[2]
    lsu_immu_enable_3_3 <= buf_lsu_ctl_3_dout[2]
    lsu_immu_enable_4_4 <= buf_lsu_ctl_4_dout[2]
    lsu_immu_enable_5_5 <= buf_lsu_ctl_5_dout[2]
    lsu_immu_enable_6_6 <= buf_lsu_ctl_6_dout[2]
    lsu_immu_enable_7_7 <= buf_lsu_ctl_7_dout[2]
    lsu_immu_enable <= cat(
      lsu_immu_enable_7_7, lsu_immu_enable_6_6, lsu_immu_enable_5_5, lsu_immu_enable_4_4,
      lsu_immu_enable_3_3, lsu_immu_enable_2_2, lsu_immu_enable_1_1, lsu_immu_enable_0_0
    )
  end
end
