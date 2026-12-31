# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_cmu_cmt_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_cmu_cmt_ctl.v:35 (fixed configuration)
class IfuCmuCmtCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_cmu_cmt_ctl"
  end

  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :l2clk
  input :ftu_cmiss, width: 8
  input :ftu_redirect, width: 8
  input :mct_fill_complete, width: 8
  input :ftu_inv_req, width: 8
  input :lsc_l15_valid, width: 8
  input :cmu_data_ready, width: 8
  input :cmu_has_dup_miss, width: 8
  input :mct_rst_dupmiss, width: 8
  input :mdp_mbhit_q, width: 8
  input :mct_ignore_cmiss
  output :csm_valid_req, width: 8
  output :cmu_null_st, width: 8
  output :cmu_dupmiss_st, width: 8
  output :cmu_req_st, width: 8
  output :cmu_canleave_st, width: 8
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :se
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :cmu_mbhit_c
  wire :csm0_scanin
  wire :csm0_scanout
  wire :csm1_scanin
  wire :csm1_scanout
  wire :csm2_scanin
  wire :csm2_scanout
  wire :csm3_scanin
  wire :csm3_scanout
  wire :csm4_scanin
  wire :csm4_scanout
  wire :csm5_scanin
  wire :csm5_scanout
  wire :csm6_scanin
  wire :csm6_scanout
  wire :csm7_scanin
  wire :csm7_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :csm0_ftu_cmiss
  wire :csm0_ftu_redirect
  wire :csm0_ftu_inv_req
  wire :csm0_lsc_l15_valid
  wire :csm0_mct_fill_complete
  wire :csm0_cmu_data_ready
  wire :csm0_cmu_has_dup_miss
  wire :csm0_mct_rst_dupmiss
  wire :csm0_mdp_mbhit_q
  wire :csm0_csm_valid_req
  wire :csm0_cmu_null_st
  wire :csm0_cmu_dupmiss_st
  wire :csm0_cmu_req_st
  wire :csm0_cmu_canleave_st
  wire :csm1_ftu_cmiss
  wire :csm1_ftu_redirect
  wire :csm1_ftu_inv_req
  wire :csm1_lsc_l15_valid
  wire :csm1_mct_fill_complete
  wire :csm1_cmu_data_ready
  wire :csm1_cmu_has_dup_miss
  wire :csm1_mct_rst_dupmiss
  wire :csm1_mdp_mbhit_q
  wire :csm1_csm_valid_req
  wire :csm1_cmu_null_st
  wire :csm1_cmu_dupmiss_st
  wire :csm1_cmu_req_st
  wire :csm1_cmu_canleave_st
  wire :csm2_ftu_cmiss
  wire :csm2_ftu_redirect
  wire :csm2_ftu_inv_req
  wire :csm2_lsc_l15_valid
  wire :csm2_mct_fill_complete
  wire :csm2_cmu_data_ready
  wire :csm2_cmu_has_dup_miss
  wire :csm2_mct_rst_dupmiss
  wire :csm2_mdp_mbhit_q
  wire :csm2_csm_valid_req
  wire :csm2_cmu_null_st
  wire :csm2_cmu_dupmiss_st
  wire :csm2_cmu_req_st
  wire :csm2_cmu_canleave_st
  wire :csm3_ftu_cmiss
  wire :csm3_ftu_redirect
  wire :csm3_ftu_inv_req
  wire :csm3_lsc_l15_valid
  wire :csm3_mct_fill_complete
  wire :csm3_cmu_data_ready
  wire :csm3_cmu_has_dup_miss
  wire :csm3_mct_rst_dupmiss
  wire :csm3_mdp_mbhit_q
  wire :csm3_csm_valid_req
  wire :csm3_cmu_null_st
  wire :csm3_cmu_dupmiss_st
  wire :csm3_cmu_req_st
  wire :csm3_cmu_canleave_st
  wire :csm4_ftu_cmiss
  wire :csm4_ftu_redirect
  wire :csm4_ftu_inv_req
  wire :csm4_lsc_l15_valid
  wire :csm4_mct_fill_complete
  wire :csm4_cmu_data_ready
  wire :csm4_cmu_has_dup_miss
  wire :csm4_mct_rst_dupmiss
  wire :csm4_mdp_mbhit_q
  wire :csm4_csm_valid_req
  wire :csm4_cmu_null_st
  wire :csm4_cmu_dupmiss_st
  wire :csm4_cmu_req_st
  wire :csm4_cmu_canleave_st
  wire :csm5_ftu_cmiss
  wire :csm5_ftu_redirect
  wire :csm5_ftu_inv_req
  wire :csm5_lsc_l15_valid
  wire :csm5_mct_fill_complete
  wire :csm5_cmu_data_ready
  wire :csm5_cmu_has_dup_miss
  wire :csm5_mct_rst_dupmiss
  wire :csm5_mdp_mbhit_q
  wire :csm5_csm_valid_req
  wire :csm5_cmu_null_st
  wire :csm5_cmu_dupmiss_st
  wire :csm5_cmu_req_st
  wire :csm5_cmu_canleave_st
  wire :csm6_ftu_cmiss
  wire :csm6_ftu_redirect
  wire :csm6_ftu_inv_req
  wire :csm6_lsc_l15_valid
  wire :csm6_mct_fill_complete
  wire :csm6_cmu_data_ready
  wire :csm6_cmu_has_dup_miss
  wire :csm6_mct_rst_dupmiss
  wire :csm6_mdp_mbhit_q
  wire :csm6_csm_valid_req
  wire :csm6_cmu_null_st
  wire :csm6_cmu_dupmiss_st
  wire :csm6_cmu_req_st
  wire :csm6_cmu_canleave_st
  wire :csm7_ftu_cmiss
  wire :csm7_ftu_redirect
  wire :csm7_ftu_inv_req
  wire :csm7_lsc_l15_valid
  wire :csm7_mct_fill_complete
  wire :csm7_cmu_data_ready
  wire :csm7_cmu_has_dup_miss
  wire :csm7_mct_rst_dupmiss
  wire :csm7_mdp_mbhit_q
  wire :csm7_csm_valid_req
  wire :csm7_cmu_null_st
  wire :csm7_cmu_dupmiss_st
  wire :csm7_cmu_req_st
  wire :csm7_cmu_canleave_st

  instance :clkgen, IfuCmuCmtCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :csm0, IfuCmuCsmCtl
  port :l1clk => [:csm0, :l1clk]
  port :csm0_scanin => [:csm0, :scan_in]
  port :spc_aclk => [:csm0, :spc_aclk]
  port :spc_bclk => [:csm0, :spc_bclk]
  port :csm0_ftu_cmiss => [:csm0, :ftu_cmiss]
  port :csm0_ftu_redirect => [:csm0, :ftu_redirect]
  port :csm0_ftu_inv_req => [:csm0, :ftu_inv_req]
  port :csm0_lsc_l15_valid => [:csm0, :lsc_l15_valid]
  port :csm0_mct_fill_complete => [:csm0, :mct_fill_complete]
  port :csm0_cmu_data_ready => [:csm0, :cmu_data_ready]
  port :csm0_cmu_has_dup_miss => [:csm0, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm0, :cmu_mbhit_c]
  port :csm0_mct_rst_dupmiss => [:csm0, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm0, :mct_ignore_cmiss]
  port :csm0_mdp_mbhit_q => [:csm0, :mdp_mbhit_q]
  port [:csm0, :csm_valid_req] => :csm0_csm_valid_req
  port [:csm0, :cmu_null_st] => :csm0_cmu_null_st
  port [:csm0, :cmu_dupmiss_st] => :csm0_cmu_dupmiss_st
  port [:csm0, :cmu_req_st] => :csm0_cmu_req_st
  port [:csm0, :cmu_canleave_st] => :csm0_cmu_canleave_st
  port [:csm0, :scan_out] => :csm0_scanout

  instance :csm1, IfuCmuCsmCtl
  port :l1clk => [:csm1, :l1clk]
  port :csm1_scanin => [:csm1, :scan_in]
  port :spc_aclk => [:csm1, :spc_aclk]
  port :spc_bclk => [:csm1, :spc_bclk]
  port :csm1_ftu_cmiss => [:csm1, :ftu_cmiss]
  port :csm1_ftu_redirect => [:csm1, :ftu_redirect]
  port :csm1_ftu_inv_req => [:csm1, :ftu_inv_req]
  port :csm1_lsc_l15_valid => [:csm1, :lsc_l15_valid]
  port :csm1_mct_fill_complete => [:csm1, :mct_fill_complete]
  port :csm1_cmu_data_ready => [:csm1, :cmu_data_ready]
  port :csm1_cmu_has_dup_miss => [:csm1, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm1, :cmu_mbhit_c]
  port :csm1_mct_rst_dupmiss => [:csm1, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm1, :mct_ignore_cmiss]
  port :csm1_mdp_mbhit_q => [:csm1, :mdp_mbhit_q]
  port [:csm1, :csm_valid_req] => :csm1_csm_valid_req
  port [:csm1, :cmu_null_st] => :csm1_cmu_null_st
  port [:csm1, :cmu_dupmiss_st] => :csm1_cmu_dupmiss_st
  port [:csm1, :cmu_req_st] => :csm1_cmu_req_st
  port [:csm1, :cmu_canleave_st] => :csm1_cmu_canleave_st
  port [:csm1, :scan_out] => :csm1_scanout

  instance :csm2, IfuCmuCsmCtl
  port :l1clk => [:csm2, :l1clk]
  port :csm2_scanin => [:csm2, :scan_in]
  port :spc_aclk => [:csm2, :spc_aclk]
  port :spc_bclk => [:csm2, :spc_bclk]
  port :csm2_ftu_cmiss => [:csm2, :ftu_cmiss]
  port :csm2_ftu_redirect => [:csm2, :ftu_redirect]
  port :csm2_ftu_inv_req => [:csm2, :ftu_inv_req]
  port :csm2_lsc_l15_valid => [:csm2, :lsc_l15_valid]
  port :csm2_mct_fill_complete => [:csm2, :mct_fill_complete]
  port :csm2_cmu_data_ready => [:csm2, :cmu_data_ready]
  port :csm2_cmu_has_dup_miss => [:csm2, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm2, :cmu_mbhit_c]
  port :csm2_mct_rst_dupmiss => [:csm2, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm2, :mct_ignore_cmiss]
  port :csm2_mdp_mbhit_q => [:csm2, :mdp_mbhit_q]
  port [:csm2, :csm_valid_req] => :csm2_csm_valid_req
  port [:csm2, :cmu_null_st] => :csm2_cmu_null_st
  port [:csm2, :cmu_dupmiss_st] => :csm2_cmu_dupmiss_st
  port [:csm2, :cmu_req_st] => :csm2_cmu_req_st
  port [:csm2, :cmu_canleave_st] => :csm2_cmu_canleave_st
  port [:csm2, :scan_out] => :csm2_scanout

  instance :csm3, IfuCmuCsmCtl
  port :l1clk => [:csm3, :l1clk]
  port :csm3_scanin => [:csm3, :scan_in]
  port :spc_aclk => [:csm3, :spc_aclk]
  port :spc_bclk => [:csm3, :spc_bclk]
  port :csm3_ftu_cmiss => [:csm3, :ftu_cmiss]
  port :csm3_ftu_redirect => [:csm3, :ftu_redirect]
  port :csm3_ftu_inv_req => [:csm3, :ftu_inv_req]
  port :csm3_lsc_l15_valid => [:csm3, :lsc_l15_valid]
  port :csm3_mct_fill_complete => [:csm3, :mct_fill_complete]
  port :csm3_cmu_data_ready => [:csm3, :cmu_data_ready]
  port :csm3_cmu_has_dup_miss => [:csm3, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm3, :cmu_mbhit_c]
  port :csm3_mct_rst_dupmiss => [:csm3, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm3, :mct_ignore_cmiss]
  port :csm3_mdp_mbhit_q => [:csm3, :mdp_mbhit_q]
  port [:csm3, :csm_valid_req] => :csm3_csm_valid_req
  port [:csm3, :cmu_null_st] => :csm3_cmu_null_st
  port [:csm3, :cmu_dupmiss_st] => :csm3_cmu_dupmiss_st
  port [:csm3, :cmu_req_st] => :csm3_cmu_req_st
  port [:csm3, :cmu_canleave_st] => :csm3_cmu_canleave_st
  port [:csm3, :scan_out] => :csm3_scanout

  instance :csm4, IfuCmuCsmCtl
  port :l1clk => [:csm4, :l1clk]
  port :csm4_scanin => [:csm4, :scan_in]
  port :spc_aclk => [:csm4, :spc_aclk]
  port :spc_bclk => [:csm4, :spc_bclk]
  port :csm4_ftu_cmiss => [:csm4, :ftu_cmiss]
  port :csm4_ftu_redirect => [:csm4, :ftu_redirect]
  port :csm4_ftu_inv_req => [:csm4, :ftu_inv_req]
  port :csm4_lsc_l15_valid => [:csm4, :lsc_l15_valid]
  port :csm4_mct_fill_complete => [:csm4, :mct_fill_complete]
  port :csm4_cmu_data_ready => [:csm4, :cmu_data_ready]
  port :csm4_cmu_has_dup_miss => [:csm4, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm4, :cmu_mbhit_c]
  port :csm4_mct_rst_dupmiss => [:csm4, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm4, :mct_ignore_cmiss]
  port :csm4_mdp_mbhit_q => [:csm4, :mdp_mbhit_q]
  port [:csm4, :csm_valid_req] => :csm4_csm_valid_req
  port [:csm4, :cmu_null_st] => :csm4_cmu_null_st
  port [:csm4, :cmu_dupmiss_st] => :csm4_cmu_dupmiss_st
  port [:csm4, :cmu_req_st] => :csm4_cmu_req_st
  port [:csm4, :cmu_canleave_st] => :csm4_cmu_canleave_st
  port [:csm4, :scan_out] => :csm4_scanout

  instance :csm5, IfuCmuCsmCtl
  port :l1clk => [:csm5, :l1clk]
  port :csm5_scanin => [:csm5, :scan_in]
  port :spc_aclk => [:csm5, :spc_aclk]
  port :spc_bclk => [:csm5, :spc_bclk]
  port :csm5_ftu_cmiss => [:csm5, :ftu_cmiss]
  port :csm5_ftu_redirect => [:csm5, :ftu_redirect]
  port :csm5_ftu_inv_req => [:csm5, :ftu_inv_req]
  port :csm5_lsc_l15_valid => [:csm5, :lsc_l15_valid]
  port :csm5_mct_fill_complete => [:csm5, :mct_fill_complete]
  port :csm5_cmu_data_ready => [:csm5, :cmu_data_ready]
  port :csm5_cmu_has_dup_miss => [:csm5, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm5, :cmu_mbhit_c]
  port :csm5_mct_rst_dupmiss => [:csm5, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm5, :mct_ignore_cmiss]
  port :csm5_mdp_mbhit_q => [:csm5, :mdp_mbhit_q]
  port [:csm5, :csm_valid_req] => :csm5_csm_valid_req
  port [:csm5, :cmu_null_st] => :csm5_cmu_null_st
  port [:csm5, :cmu_dupmiss_st] => :csm5_cmu_dupmiss_st
  port [:csm5, :cmu_req_st] => :csm5_cmu_req_st
  port [:csm5, :cmu_canleave_st] => :csm5_cmu_canleave_st
  port [:csm5, :scan_out] => :csm5_scanout

  instance :csm6, IfuCmuCsmCtl
  port :l1clk => [:csm6, :l1clk]
  port :csm6_scanin => [:csm6, :scan_in]
  port :spc_aclk => [:csm6, :spc_aclk]
  port :spc_bclk => [:csm6, :spc_bclk]
  port :csm6_ftu_cmiss => [:csm6, :ftu_cmiss]
  port :csm6_ftu_redirect => [:csm6, :ftu_redirect]
  port :csm6_ftu_inv_req => [:csm6, :ftu_inv_req]
  port :csm6_lsc_l15_valid => [:csm6, :lsc_l15_valid]
  port :csm6_mct_fill_complete => [:csm6, :mct_fill_complete]
  port :csm6_cmu_data_ready => [:csm6, :cmu_data_ready]
  port :csm6_cmu_has_dup_miss => [:csm6, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm6, :cmu_mbhit_c]
  port :csm6_mct_rst_dupmiss => [:csm6, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm6, :mct_ignore_cmiss]
  port :csm6_mdp_mbhit_q => [:csm6, :mdp_mbhit_q]
  port [:csm6, :csm_valid_req] => :csm6_csm_valid_req
  port [:csm6, :cmu_null_st] => :csm6_cmu_null_st
  port [:csm6, :cmu_dupmiss_st] => :csm6_cmu_dupmiss_st
  port [:csm6, :cmu_req_st] => :csm6_cmu_req_st
  port [:csm6, :cmu_canleave_st] => :csm6_cmu_canleave_st
  port [:csm6, :scan_out] => :csm6_scanout

  instance :csm7, IfuCmuCsmCtl
  port :l1clk => [:csm7, :l1clk]
  port :csm7_scanin => [:csm7, :scan_in]
  port :spc_aclk => [:csm7, :spc_aclk]
  port :spc_bclk => [:csm7, :spc_bclk]
  port :csm7_ftu_cmiss => [:csm7, :ftu_cmiss]
  port :csm7_ftu_redirect => [:csm7, :ftu_redirect]
  port :csm7_ftu_inv_req => [:csm7, :ftu_inv_req]
  port :csm7_lsc_l15_valid => [:csm7, :lsc_l15_valid]
  port :csm7_mct_fill_complete => [:csm7, :mct_fill_complete]
  port :csm7_cmu_data_ready => [:csm7, :cmu_data_ready]
  port :csm7_cmu_has_dup_miss => [:csm7, :cmu_has_dup_miss]
  port :cmu_mbhit_c => [:csm7, :cmu_mbhit_c]
  port :csm7_mct_rst_dupmiss => [:csm7, :mct_rst_dupmiss]
  port :mct_ignore_cmiss => [:csm7, :mct_ignore_cmiss]
  port :csm7_mdp_mbhit_q => [:csm7, :mdp_mbhit_q]
  port [:csm7, :csm_valid_req] => :csm7_csm_valid_req
  port [:csm7, :cmu_null_st] => :csm7_cmu_null_st
  port [:csm7, :cmu_dupmiss_st] => :csm7_cmu_dupmiss_st
  port [:csm7, :cmu_req_st] => :csm7_cmu_req_st
  port [:csm7, :cmu_canleave_st] => :csm7_cmu_canleave_st
  port [:csm7, :scan_out] => :csm7_scanout

  instance :spares, IfuCmuCmtCtlSpareCtlMacroNum1
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    se <= tcu_scan_en
    siclk <= spc_aclk
    soclk <= spc_bclk
    cmu_mbhit_c <= reduce_or(mdp_mbhit_q)
    csm0_scanin <= scan_in
    csm1_scanin <= csm0_scanout
    csm2_scanin <= csm1_scanout
    csm3_scanin <= csm2_scanout
    csm4_scanin <= csm3_scanout
    csm5_scanin <= csm4_scanout
    csm6_scanin <= csm5_scanout
    csm7_scanin <= csm6_scanout
    spares_scanin <= csm7_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    csm0_ftu_cmiss <= ftu_cmiss[0]
    csm0_ftu_redirect <= ftu_redirect[0]
    csm0_ftu_inv_req <= ftu_inv_req[0]
    csm0_lsc_l15_valid <= lsc_l15_valid[0]
    csm0_mct_fill_complete <= mct_fill_complete[0]
    csm0_cmu_data_ready <= cmu_data_ready[0]
    csm0_cmu_has_dup_miss <= cmu_has_dup_miss[0]
    csm0_mct_rst_dupmiss <= mct_rst_dupmiss[0]
    csm0_mdp_mbhit_q <= mdp_mbhit_q[0]
    csm1_ftu_cmiss <= ftu_cmiss[1]
    csm1_ftu_redirect <= ftu_redirect[1]
    csm1_ftu_inv_req <= ftu_inv_req[1]
    csm1_lsc_l15_valid <= lsc_l15_valid[1]
    csm1_mct_fill_complete <= mct_fill_complete[1]
    csm1_cmu_data_ready <= cmu_data_ready[1]
    csm1_cmu_has_dup_miss <= cmu_has_dup_miss[1]
    csm1_mct_rst_dupmiss <= mct_rst_dupmiss[1]
    csm1_mdp_mbhit_q <= mdp_mbhit_q[1]
    csm2_ftu_cmiss <= ftu_cmiss[2]
    csm2_ftu_redirect <= ftu_redirect[2]
    csm2_ftu_inv_req <= ftu_inv_req[2]
    csm2_lsc_l15_valid <= lsc_l15_valid[2]
    csm2_mct_fill_complete <= mct_fill_complete[2]
    csm2_cmu_data_ready <= cmu_data_ready[2]
    csm2_cmu_has_dup_miss <= cmu_has_dup_miss[2]
    csm2_mct_rst_dupmiss <= mct_rst_dupmiss[2]
    csm2_mdp_mbhit_q <= mdp_mbhit_q[2]
    csm3_ftu_cmiss <= ftu_cmiss[3]
    csm3_ftu_redirect <= ftu_redirect[3]
    csm3_ftu_inv_req <= ftu_inv_req[3]
    csm3_lsc_l15_valid <= lsc_l15_valid[3]
    csm3_mct_fill_complete <= mct_fill_complete[3]
    csm3_cmu_data_ready <= cmu_data_ready[3]
    csm3_cmu_has_dup_miss <= cmu_has_dup_miss[3]
    csm3_mct_rst_dupmiss <= mct_rst_dupmiss[3]
    csm3_mdp_mbhit_q <= mdp_mbhit_q[3]
    csm4_ftu_cmiss <= ftu_cmiss[4]
    csm4_ftu_redirect <= ftu_redirect[4]
    csm4_ftu_inv_req <= ftu_inv_req[4]
    csm4_lsc_l15_valid <= lsc_l15_valid[4]
    csm4_mct_fill_complete <= mct_fill_complete[4]
    csm4_cmu_data_ready <= cmu_data_ready[4]
    csm4_cmu_has_dup_miss <= cmu_has_dup_miss[4]
    csm4_mct_rst_dupmiss <= mct_rst_dupmiss[4]
    csm4_mdp_mbhit_q <= mdp_mbhit_q[4]
    csm5_ftu_cmiss <= ftu_cmiss[5]
    csm5_ftu_redirect <= ftu_redirect[5]
    csm5_ftu_inv_req <= ftu_inv_req[5]
    csm5_lsc_l15_valid <= lsc_l15_valid[5]
    csm5_mct_fill_complete <= mct_fill_complete[5]
    csm5_cmu_data_ready <= cmu_data_ready[5]
    csm5_cmu_has_dup_miss <= cmu_has_dup_miss[5]
    csm5_mct_rst_dupmiss <= mct_rst_dupmiss[5]
    csm5_mdp_mbhit_q <= mdp_mbhit_q[5]
    csm6_ftu_cmiss <= ftu_cmiss[6]
    csm6_ftu_redirect <= ftu_redirect[6]
    csm6_ftu_inv_req <= ftu_inv_req[6]
    csm6_lsc_l15_valid <= lsc_l15_valid[6]
    csm6_mct_fill_complete <= mct_fill_complete[6]
    csm6_cmu_data_ready <= cmu_data_ready[6]
    csm6_cmu_has_dup_miss <= cmu_has_dup_miss[6]
    csm6_mct_rst_dupmiss <= mct_rst_dupmiss[6]
    csm6_mdp_mbhit_q <= mdp_mbhit_q[6]
    csm7_ftu_cmiss <= ftu_cmiss[7]
    csm7_ftu_redirect <= ftu_redirect[7]
    csm7_ftu_inv_req <= ftu_inv_req[7]
    csm7_lsc_l15_valid <= lsc_l15_valid[7]
    csm7_mct_fill_complete <= mct_fill_complete[7]
    csm7_cmu_data_ready <= cmu_data_ready[7]
    csm7_cmu_has_dup_miss <= cmu_has_dup_miss[7]
    csm7_mct_rst_dupmiss <= mct_rst_dupmiss[7]
    csm7_mdp_mbhit_q <= mdp_mbhit_q[7]
    csm_valid_req <= cat(
      csm7_csm_valid_req, csm6_csm_valid_req, csm5_csm_valid_req, csm4_csm_valid_req,
      csm3_csm_valid_req, csm2_csm_valid_req, csm1_csm_valid_req, csm0_csm_valid_req
    )
    cmu_null_st <= cat(
      csm7_cmu_null_st, csm6_cmu_null_st, csm5_cmu_null_st, csm4_cmu_null_st, csm3_cmu_null_st,
      csm2_cmu_null_st, csm1_cmu_null_st, csm0_cmu_null_st
    )
    cmu_dupmiss_st <= cat(
      csm7_cmu_dupmiss_st, csm6_cmu_dupmiss_st, csm5_cmu_dupmiss_st, csm4_cmu_dupmiss_st,
      csm3_cmu_dupmiss_st, csm2_cmu_dupmiss_st, csm1_cmu_dupmiss_st, csm0_cmu_dupmiss_st
    )
    cmu_req_st <= cat(
      csm7_cmu_req_st, csm6_cmu_req_st, csm5_cmu_req_st, csm4_cmu_req_st, csm3_cmu_req_st,
      csm2_cmu_req_st, csm1_cmu_req_st, csm0_cmu_req_st
    )
    cmu_canleave_st <= cat(
      csm7_cmu_canleave_st, csm6_cmu_canleave_st, csm5_cmu_canleave_st, csm4_cmu_canleave_st,
      csm3_cmu_canleave_st, csm2_cmu_canleave_st, csm1_cmu_canleave_st, csm0_cmu_canleave_st
    )
  end
end
