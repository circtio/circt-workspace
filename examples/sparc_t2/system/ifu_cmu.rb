# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_cmu.v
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

# design/sys/iop/spc/ifu/rtl/ifu_cmu.v:35 (fixed configuration)
class IfuCmu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_cmu"
  end

  input :tcu_scan_en
  input :l2clk
  input :spc_aclk
  input :spc_bclk
  input :tcu_pce_ov
  input :scan_in
  input :const_cpuid, width: 3
  input :lsu_ifu_cmu_pmen
  input :ftu_paddr, width: 40
  input :ftu_rep_way, width: 3
  input :ftu_thrx_un_cacheable
  input :ftu_curr_fetch_thr_f, width: 8
  input :ftu_agc_thr0_cmiss_c
  input :ftu_agc_thr1_cmiss_c
  input :ftu_agc_thr2_cmiss_c
  input :ftu_agc_thr3_cmiss_c
  input :ftu_agc_thr4_cmiss_c
  input :ftu_agc_thr5_cmiss_c
  input :ftu_agc_thr6_cmiss_c
  input :ftu_agc_thr7_cmiss_c
  input :ftu_thr0_inv_req_c
  input :ftu_thr1_inv_req_c
  input :ftu_thr2_inv_req_c
  input :ftu_thr3_inv_req_c
  input :ftu_thr4_inv_req_c
  input :ftu_thr5_inv_req_c
  input :ftu_thr6_inv_req_c
  input :ftu_thr7_inv_req_c
  input :ftu_thr0_redirect_bf
  input :ftu_thr1_redirect_bf
  input :ftu_thr2_redirect_bf
  input :ftu_thr3_redirect_bf
  input :ftu_thr4_redirect_bf
  input :ftu_thr5_redirect_bf
  input :ftu_thr6_redirect_bf
  input :ftu_thr7_redirect_bf
  input :lsu_ifu_ld_index, width: 6
  input :l15_spc_cpkt, width: 18
  input :l15_spc_data1, width: 128
  input :l15_ifu_valid
  input :l15_ifu_grant
  input :gkt_ifu_legal, width: 4
  input :gkt_ifu_flip_parity, width: 4
  output :cmu_l2miss
  output :cmu_any_data_ready
  output :cmu_thr0_data_ready
  output :cmu_thr1_data_ready
  output :cmu_thr2_data_ready
  output :cmu_thr3_data_ready
  output :cmu_thr4_data_ready
  output :cmu_thr5_data_ready
  output :cmu_thr6_data_ready
  output :cmu_thr7_data_ready
  output :cmu_any_un_cacheable
  output :cmu_null_st, width: 8
  output :cmu_dupmiss_st, width: 8
  output :cmu_rst_dupmiss, width: 8
  output :cmu_inst0_v
  output :cmu_inst1_v
  output :cmu_inst2_v
  output :cmu_inst3_v
  output :cmu_fill_wrway, width: 3
  output :cmu_fill_paddr, width: 40
  output :cmu_fill_inst0, width: 33
  output :cmu_fill_inst1, width: 33
  output :cmu_fill_inst2, width: 33
  output :cmu_fill_inst3, width: 33
  output :cmu_ic_data, width: 264
  output :cmu_icache_invalidate
  output :cmu_icache_invalidate_way, width: 3
  output :cmu_icache_invalidate_index, width: 6
  output :cmu_icache_inv_way1, width: 3
  output :cmu_evic_invalidate
  output :cmu_inval_ack, width: 8
  output :cmu_l2_err, width: 2
  output :ifu_l15_valid
  output :ifu_l15_cpkt, width: 8
  output :ifu_l15_addr, width: 40
  output :ifu_lsu_if_vld
  output :ifu_lsu_if_tid, width: 3
  output :ifu_lsu_if_addr, width: 6
  output :scan_out

  wire :ftu_cmiss, width: 8
  wire :ftu_inv_req, width: 8
  wire :ftu_redirect, width: 8
  wire :cmu_data_ready, width: 8
  wire :mct_rst_dupmiss, width: 8
  wire :ftu_fetch_f, width: 8
  wire :csm_valid_req, width: 8
  wire :cmu_req_st, width: 8
  wire :cmu_canleave_st, width: 8
  wire :cmsm_top_scanin
  wire :cmsm_top_scanout
  wire :mct_fill_complete, width: 8
  wire :lsc_l15_valid, width: 8
  wire :cmu_has_dup_miss, width: 8
  wire :mct_ignore_cmiss
  wire :lsc_fill_rtn1
  wire :lsc_fill_rtn2
  wire :lsc_req_sel, width: 8
  wire :lsc_pending_req
  wire :lsi_ctl_scanin
  wire :lsi_ctl_scanout
  wire :mct_early_req
  wire :mdp_lsi_nc_bit
  wire :mdp_lsi_inv_bit
  wire :mdp_lsi_rway, width: 3
  wire :lsi_dp_scanin
  wire :lsi_dp_scanout
  wire :mct_clken, width: 8
  wire :mct_upd_addr, width: 8
  wire :mct_real_wom, width: 8
  wire :missbuff_ctl_scanin
  wire :missbuff_ctl_scanout
  wire :mdp_mbhit_q, width: 8
  wire :missbuff_dp_scanin
  wire :missbuff_dp_scanout
  wire :lsc_data_sel, width: 8
  wire :lsc_clken
  wire :cmt_csm_valid_req, width: 8
  wire :cmt_cmu_null_st, width: 8
  wire :cmt_cmu_dupmiss_st, width: 8
  wire :cmt_cmu_req_st, width: 8
  wire :cmt_cmu_canleave_st, width: 8
  wire :lsc_ifu_l15_addr, width: 6
  wire :lsc_cmu_fill_paddr, width: 3
  wire :lsc_lsc_req_sel, width: 8
  wire :lsc_lsc_l15_valid, width: 8
  wire :lsc_lsc_data_sel, width: 8
  wire :lsc_cmu_data_ready, width: 8
  wire :lsc_cmu_icache_invalidate_way, width: 3
  wire :lsc_cmu_icache_invalidate_index, width: 6
  wire :lsc_cmu_icache_inv_way1, width: 3
  wire :lsc_cmu_inval_ack, width: 8
  wire :lsc_cmu_l2_err, width: 2
  wire :lsc_ifu_l15_cpkt, width: 8
  wire :lsc_ifu_lsu_if_tid, width: 3
  wire :lsc_ifu_lsu_if_addr, width: 6
  wire :lsd_cmu_ic_data, width: 264
  wire :lsd_cmu_fill_inst0, width: 33
  wire :lsd_cmu_fill_inst1, width: 33
  wire :lsd_cmu_fill_inst2, width: 33
  wire :lsd_cmu_fill_inst3, width: 33
  wire :mct_l15_spc_cpkt, width: 3
  wire :mct_mct_real_wom, width: 8
  wire :mct_mct_upd_addr, width: 8
  wire :mct_cmu_has_dup_miss, width: 8
  wire :mct_mct_rst_dupmiss, width: 8
  wire :mct_mct_fill_complete, width: 8
  wire :mct_mct_clken, width: 8
  wire :mdp_l15_spc_cpkt, width: 3
  wire :mdp_mdp_mbhit_q, width: 8
  wire :mdp_mdp_lsi_rway, width: 3
  wire :mdp_ifu_l15_addr, width: 40
  wire :mdp_cmu_fill_wrway, width: 3
  wire :mdp_cmu_fill_paddr, width: 40

  instance :cmt, IfuCmuCmtCtl
  port :cmsm_top_scanin => [:cmt, :scan_in]
  port :tcu_pce_ov => [:cmt, :tcu_pce_ov]
  port :spc_aclk => [:cmt, :spc_aclk]
  port :spc_bclk => [:cmt, :spc_bclk]
  port :tcu_scan_en => [:cmt, :tcu_scan_en]
  port :l2clk => [:cmt, :l2clk]
  port :ftu_cmiss => [:cmt, :ftu_cmiss]
  port :ftu_redirect => [:cmt, :ftu_redirect]
  port :mct_fill_complete => [:cmt, :mct_fill_complete]
  port :ftu_inv_req => [:cmt, :ftu_inv_req]
  port :lsc_l15_valid => [:cmt, :lsc_l15_valid]
  port :cmu_data_ready => [:cmt, :cmu_data_ready]
  port :cmu_has_dup_miss => [:cmt, :cmu_has_dup_miss]
  port :mct_rst_dupmiss => [:cmt, :mct_rst_dupmiss]
  port :mdp_mbhit_q => [:cmt, :mdp_mbhit_q]
  port :mct_ignore_cmiss => [:cmt, :mct_ignore_cmiss]
  port [:cmt, :csm_valid_req] => :cmt_csm_valid_req
  port [:cmt, :cmu_null_st] => :cmt_cmu_null_st
  port [:cmt, :cmu_dupmiss_st] => :cmt_cmu_dupmiss_st
  port [:cmt, :cmu_req_st] => :cmt_cmu_req_st
  port [:cmt, :cmu_canleave_st] => :cmt_cmu_canleave_st
  port [:cmt, :scan_out] => :cmsm_top_scanout

  instance :lsc, IfuCmuLsiCtl
  port :tcu_scan_en => [:lsc, :tcu_scan_en]
  port :l2clk => [:lsc, :l2clk]
  port :lsi_ctl_scanin => [:lsc, :scan_in]
  port :tcu_pce_ov => [:lsc, :tcu_pce_ov]
  port :spc_aclk => [:lsc, :spc_aclk]
  port :spc_bclk => [:lsc, :spc_bclk]
  port :const_cpuid => [:lsc, :const_cpuid]
  port :mct_early_req => [:lsc, :mct_early_req]
  port :ftu_cmiss => [:lsc, :ftu_cmiss]
  port :ftu_rep_way => [:lsc, :ftu_rep_way]
  port :ftu_thrx_un_cacheable => [:lsc, :ftu_thrx_un_cacheable]
  port :lsc_ifu_l15_addr => [:lsc, :ifu_l15_addr]
  port :csm_valid_req => [:lsc, :csm_valid_req]
  port :l15_spc_data1 => [:lsc, :l15_spc_data1]
  port :l15_spc_cpkt => [:lsc, :l15_spc_cpkt]
  port :l15_ifu_valid => [:lsc, :l15_ifu_valid]
  port :l15_ifu_grant => [:lsc, :l15_ifu_grant]
  port :lsu_ifu_ld_index => [:lsc, :lsu_ifu_ld_index]
  port :lsc_cmu_fill_paddr => [:lsc, :cmu_fill_paddr]
  port :mdp_lsi_nc_bit => [:lsc, :mdp_lsi_nc_bit]
  port :mdp_lsi_inv_bit => [:lsc, :mdp_lsi_inv_bit]
  port :mdp_lsi_rway => [:lsc, :mdp_lsi_rway]
  port :lsu_ifu_cmu_pmen => [:lsc, :lsu_ifu_cmu_pmen]
  port [:lsc, :lsc_fill_rtn1] => :lsc_fill_rtn1
  port [:lsc, :lsc_fill_rtn2] => :lsc_fill_rtn2
  port [:lsc, :lsc_req_sel] => :lsc_lsc_req_sel
  port [:lsc, :lsc_pending_req] => :lsc_pending_req
  port [:lsc, :lsc_l15_valid] => :lsc_lsc_l15_valid
  port [:lsc, :lsc_data_sel] => :lsc_lsc_data_sel
  port [:lsc, :cmu_any_data_ready] => :cmu_any_data_ready
  port [:lsc, :cmu_any_un_cacheable] => :cmu_any_un_cacheable
  port [:lsc, :cmu_data_ready] => :lsc_cmu_data_ready
  port [:lsc, :cmu_inst0_v] => :cmu_inst0_v
  port [:lsc, :cmu_inst1_v] => :cmu_inst1_v
  port [:lsc, :cmu_inst2_v] => :cmu_inst2_v
  port [:lsc, :cmu_inst3_v] => :cmu_inst3_v
  port [:lsc, :cmu_icache_invalidate] => :cmu_icache_invalidate
  port [:lsc, :cmu_icache_invalidate_way] => :lsc_cmu_icache_invalidate_way
  port [:lsc, :cmu_icache_invalidate_index] => :lsc_cmu_icache_invalidate_index
  port [:lsc, :cmu_evic_invalidate] => :cmu_evic_invalidate
  port [:lsc, :cmu_icache_inv_way1] => :lsc_cmu_icache_inv_way1
  port [:lsc, :cmu_inval_ack] => :lsc_cmu_inval_ack
  port [:lsc, :cmu_l2_err] => :lsc_cmu_l2_err
  port [:lsc, :cmu_l2miss] => :cmu_l2miss
  port [:lsc, :ifu_l15_valid] => :ifu_l15_valid
  port [:lsc, :ifu_l15_cpkt] => :lsc_ifu_l15_cpkt
  port [:lsc, :lsc_clken] => :lsc_clken
  port [:lsc, :ifu_lsu_if_vld] => :ifu_lsu_if_vld
  port [:lsc, :ifu_lsu_if_tid] => :lsc_ifu_lsu_if_tid
  port [:lsc, :ifu_lsu_if_addr] => :lsc_ifu_lsu_if_addr
  port [:lsc, :scan_out] => :lsi_ctl_scanout

  instance :lsd, IfuCmuLsiDp
  port :tcu_scan_en => [:lsd, :tcu_scan_en]
  port :l2clk => [:lsd, :l2clk]
  port :spc_aclk => [:lsd, :spc_aclk]
  port :spc_bclk => [:lsd, :spc_bclk]
  port :tcu_pce_ov => [:lsd, :tcu_pce_ov]
  port :lsi_dp_scanin => [:lsd, :scan_in]
  port :lsc_clken => [:lsd, :lsc_clken]
  port :lsc_data_sel => [:lsd, :lsc_data_sel]
  port :l15_spc_data1 => [:lsd, :l15_spc_data1]
  port :lsc_fill_rtn1 => [:lsd, :lsc_fill_rtn1]
  port :lsc_fill_rtn2 => [:lsd, :lsc_fill_rtn2]
  port :gkt_ifu_legal => [:lsd, :gkt_ifu_legal]
  port :gkt_ifu_flip_parity => [:lsd, :gkt_ifu_flip_parity]
  port [:lsd, :cmu_ic_data] => :lsd_cmu_ic_data
  port [:lsd, :cmu_fill_inst0] => :lsd_cmu_fill_inst0
  port [:lsd, :cmu_fill_inst1] => :lsd_cmu_fill_inst1
  port [:lsd, :cmu_fill_inst2] => :lsd_cmu_fill_inst2
  port [:lsd, :cmu_fill_inst3] => :lsd_cmu_fill_inst3
  port [:lsd, :scan_out] => :lsi_dp_scanout

  instance :mct, IfuCmuMsbCtl
  port :tcu_scan_en => [:mct, :tcu_scan_en]
  port :l2clk => [:mct, :l2clk]
  port :missbuff_ctl_scanin => [:mct, :scan_in]
  port :tcu_pce_ov => [:mct, :tcu_pce_ov]
  port :spc_aclk => [:mct, :spc_aclk]
  port :spc_bclk => [:mct, :spc_bclk]
  port :lsu_ifu_cmu_pmen => [:mct, :lsu_ifu_cmu_pmen]
  port :mct_l15_spc_cpkt => [:mct, :l15_spc_cpkt]
  port :ftu_fetch_f => [:mct, :ftu_fetch_f]
  port :ftu_cmiss => [:mct, :ftu_cmiss]
  port :ftu_inv_req => [:mct, :ftu_inv_req]
  port :ftu_redirect => [:mct, :ftu_redirect]
  port :cmu_req_st => [:mct, :cmu_req_st]
  port :cmu_canleave_st => [:mct, :cmu_canleave_st]
  port :lsc_l15_valid => [:mct, :lsc_l15_valid]
  port :cmu_data_ready => [:mct, :cmu_data_ready]
  port :lsc_fill_rtn2 => [:mct, :lsc_fill_rtn2]
  port :mdp_mbhit_q => [:mct, :mdp_mbhit_q]
  port [:mct, :mct_early_req] => :mct_early_req
  port [:mct, :mct_real_wom] => :mct_mct_real_wom
  port [:mct, :mct_upd_addr] => :mct_mct_upd_addr
  port [:mct, :cmu_has_dup_miss] => :mct_cmu_has_dup_miss
  port [:mct, :mct_rst_dupmiss] => :mct_mct_rst_dupmiss
  port [:mct, :mct_fill_complete] => :mct_mct_fill_complete
  port [:mct, :mct_ignore_cmiss] => :mct_ignore_cmiss
  port [:mct, :mct_clken] => :mct_mct_clken
  port [:mct, :scan_out] => :missbuff_ctl_scanout

  instance :mdp, IfuCmuMsbDp
  port :tcu_scan_en => [:mdp, :tcu_scan_en]
  port :l2clk => [:mdp, :l2clk]
  port :missbuff_dp_scanin => [:mdp, :scan_in]
  port :tcu_pce_ov => [:mdp, :tcu_pce_ov]
  port :spc_aclk => [:mdp, :spc_aclk]
  port :spc_bclk => [:mdp, :spc_bclk]
  port :mct_clken => [:mdp, :mct_clken]
  port :mdp_l15_spc_cpkt => [:mdp, :l15_spc_cpkt]
  port :ftu_paddr => [:mdp, :ftu_paddr]
  port :ftu_rep_way => [:mdp, :ftu_rep_way]
  port :ftu_inv_req => [:mdp, :ftu_inv_req]
  port :ftu_thrx_un_cacheable => [:mdp, :ftu_thrx_un_cacheable]
  port :lsc_pending_req => [:mdp, :lsc_pending_req]
  port :lsc_req_sel => [:mdp, :lsc_req_sel]
  port :mct_upd_addr => [:mdp, :mct_upd_addr]
  port :mct_real_wom => [:mdp, :mct_real_wom]
  port [:mdp, :mdp_mbhit_q] => :mdp_mdp_mbhit_q
  port [:mdp, :mdp_lsi_rway] => :mdp_mdp_lsi_rway
  port [:mdp, :ifu_l15_addr] => :mdp_ifu_l15_addr
  port [:mdp, :mdp_lsi_nc_bit] => :mdp_lsi_nc_bit
  port [:mdp, :mdp_lsi_inv_bit] => :mdp_lsi_inv_bit
  port [:mdp, :cmu_fill_wrway] => :mdp_cmu_fill_wrway
  port [:mdp, :cmu_fill_paddr] => :mdp_cmu_fill_paddr
  port [:mdp, :scan_out] => :missbuff_dp_scanout

  behavior do
    ftu_cmiss <= cat(
      ftu_agc_thr7_cmiss_c, ftu_agc_thr6_cmiss_c, ftu_agc_thr5_cmiss_c, ftu_agc_thr4_cmiss_c,
      ftu_agc_thr3_cmiss_c, ftu_agc_thr2_cmiss_c, ftu_agc_thr1_cmiss_c, ftu_agc_thr0_cmiss_c
    )
    ftu_inv_req <= cat(
      ftu_thr7_inv_req_c, ftu_thr6_inv_req_c, ftu_thr5_inv_req_c, ftu_thr4_inv_req_c,
      ftu_thr3_inv_req_c, ftu_thr2_inv_req_c, ftu_thr1_inv_req_c, ftu_thr0_inv_req_c
    )
    ftu_redirect <= cat(
      ftu_thr7_redirect_bf, ftu_thr6_redirect_bf, ftu_thr5_redirect_bf, ftu_thr4_redirect_bf,
      ftu_thr3_redirect_bf, ftu_thr2_redirect_bf, ftu_thr1_redirect_bf, ftu_thr0_redirect_bf
    )
    cmu_thr0_data_ready <= cmu_data_ready[0]
    cmu_thr1_data_ready <= cmu_data_ready[1]
    cmu_thr2_data_ready <= cmu_data_ready[2]
    cmu_thr3_data_ready <= cmu_data_ready[3]
    cmu_thr4_data_ready <= cmu_data_ready[4]
    cmu_thr5_data_ready <= cmu_data_ready[5]
    cmu_thr6_data_ready <= cmu_data_ready[6]
    cmu_thr7_data_ready <= cmu_data_ready[7]
    cmu_rst_dupmiss <= mct_rst_dupmiss
    ftu_fetch_f <= ftu_curr_fetch_thr_f
    cmsm_top_scanin <= scan_in
    lsi_ctl_scanin <= cmsm_top_scanout
    lsi_dp_scanin <= lsi_ctl_scanout
    missbuff_ctl_scanin <= lsi_dp_scanout
    missbuff_dp_scanin <= missbuff_ctl_scanout
    scan_out <= missbuff_dp_scanout
    csm_valid_req <= cmt_csm_valid_req
    cmu_null_st <= cmt_cmu_null_st
    cmu_dupmiss_st <= cmt_cmu_dupmiss_st
    cmu_req_st <= cmt_cmu_req_st
    cmu_canleave_st <= cmt_cmu_canleave_st
    lsc_ifu_l15_addr <= ifu_l15_addr[10..5]
    lsc_cmu_fill_paddr <= cmu_fill_paddr[4..2]
    lsc_req_sel <= lsc_lsc_req_sel
    lsc_l15_valid <= lsc_lsc_l15_valid
    lsc_data_sel <= lsc_lsc_data_sel
    cmu_data_ready <= lsc_cmu_data_ready
    cmu_icache_invalidate_way <= lsc_cmu_icache_invalidate_way
    cmu_icache_invalidate_index <= lsc_cmu_icache_invalidate_index
    cmu_icache_inv_way1 <= lsc_cmu_icache_inv_way1
    cmu_inval_ack <= lsc_cmu_inval_ack
    cmu_l2_err <= lsc_cmu_l2_err
    ifu_l15_cpkt <= lsc_ifu_l15_cpkt
    ifu_lsu_if_tid <= lsc_ifu_lsu_if_tid
    ifu_lsu_if_addr <= lsc_ifu_lsu_if_addr
    cmu_ic_data <= lsd_cmu_ic_data
    cmu_fill_inst0 <= lsd_cmu_fill_inst0
    cmu_fill_inst1 <= lsd_cmu_fill_inst1
    cmu_fill_inst2 <= lsd_cmu_fill_inst2
    cmu_fill_inst3 <= lsd_cmu_fill_inst3
    mct_l15_spc_cpkt <= l15_spc_cpkt[8..6]
    mct_real_wom <= mct_mct_real_wom
    mct_upd_addr <= mct_mct_upd_addr
    cmu_has_dup_miss <= mct_cmu_has_dup_miss
    mct_rst_dupmiss <= mct_mct_rst_dupmiss
    mct_fill_complete <= mct_mct_fill_complete
    mct_clken <= mct_mct_clken
    mdp_l15_spc_cpkt <= l15_spc_cpkt[8..6]
    mdp_mbhit_q <= mdp_mdp_mbhit_q
    mdp_lsi_rway <= mdp_mdp_lsi_rway
    ifu_l15_addr <= mdp_ifu_l15_addr
    cmu_fill_wrway <= mdp_cmu_fill_wrway
    cmu_fill_paddr <= mdp_cmu_fill_paddr
  end
end
