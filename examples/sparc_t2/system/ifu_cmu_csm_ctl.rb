# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_cmu_csm_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_cmu_csm_ctl.v:35 (fixed configuration)
class IfuCmuCsmCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_cmu_csm_ctl"
  end

  input :l1clk
  input :scan_in
  input :spc_aclk
  input :spc_bclk
  input :ftu_cmiss
  input :ftu_redirect
  input :ftu_inv_req
  input :lsc_l15_valid
  input :mct_fill_complete
  input :cmu_data_ready
  input :cmu_has_dup_miss
  input :cmu_mbhit_c
  input :mct_rst_dupmiss
  input :mct_ignore_cmiss
  input :mdp_mbhit_q
  output :csm_valid_req
  output :cmu_null_st
  output :cmu_dupmiss_st
  output :cmu_req_st
  output :cmu_canleave_st
  output :scan_out

  wire :siclk
  wire :soclk
  wire :inv_req_reg_scanin
  wire :inv_req_reg_scanout
  wire :inv_req_ff
  wire :redirect_reg_scanin
  wire :redirect_reg_scanout
  wire :ftu_redirect_lat
  wire :go_to_null_state
  wire :null_state
  wire :req_state
  wire :canleave_state
  wire :fillwait_state
  wire :dupmiss_state
  wire :invreq_state
  wire :next_null_state_
  wire :null_state_
  wire :null_state_reg_scanin
  wire :null_state_reg_scanout
  wire :go_to_req_state
  wire :next_req_state
  wire :req_state_reg_scanin
  wire :req_state_reg_scanout
  wire :go_to_canleave_state
  wire :next_canleave_state
  wire :canleave_state_reg_scanin
  wire :canleave_state_reg_scanout
  wire :go_to_retwait_state
  wire :retwait_state
  wire :next_retwait_state
  wire :retwait_state_reg_scanin
  wire :retwait_state_reg_scanout
  wire :go_to_fillwait_state
  wire :next_fillwait_state
  wire :fillwait_state_reg_scanin
  wire :fillwait_state_reg_scanout
  wire :go_to_dupmiss_state
  wire :next_dupmiss_state
  wire :dupmiss_state_reg_scanin
  wire :dupmiss_state_reg_scanout
  wire :go_to_invreq_state
  wire :next_invreq_state
  wire :invreq_state_reg_scanin
  wire :invreq_state_reg_scanout
  wire :vss
  wire :vdd

  instance :inv_req_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :ftu_inv_req => [:inv_req_reg, :din]
  port :l1clk => [:inv_req_reg, :l1clk]
  port :inv_req_reg_scanin => [:inv_req_reg, :scan_in]
  port :siclk => [:inv_req_reg, :siclk]
  port :soclk => [:inv_req_reg, :soclk]
  port [:inv_req_reg, :dout] => :inv_req_ff
  port [:inv_req_reg, :scan_out] => :inv_req_reg_scanout

  instance :redirect_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :ftu_redirect => [:redirect_reg, :din]
  port :l1clk => [:redirect_reg, :l1clk]
  port :redirect_reg_scanin => [:redirect_reg, :scan_in]
  port :siclk => [:redirect_reg, :siclk]
  port :soclk => [:redirect_reg, :soclk]
  port [:redirect_reg, :dout] => :ftu_redirect_lat
  port [:redirect_reg, :scan_out] => :redirect_reg_scanout

  instance :null_state_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :next_null_state_ => [:null_state_reg, :din]
  port :l1clk => [:null_state_reg, :l1clk]
  port :null_state_reg_scanin => [:null_state_reg, :scan_in]
  port :siclk => [:null_state_reg, :siclk]
  port :soclk => [:null_state_reg, :soclk]
  port [:null_state_reg, :dout] => :null_state_
  port [:null_state_reg, :scan_out] => :null_state_reg_scanout

  instance :req_state_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :next_req_state => [:req_state_reg, :din]
  port :l1clk => [:req_state_reg, :l1clk]
  port :req_state_reg_scanin => [:req_state_reg, :scan_in]
  port :siclk => [:req_state_reg, :siclk]
  port :soclk => [:req_state_reg, :soclk]
  port [:req_state_reg, :dout] => :req_state
  port [:req_state_reg, :scan_out] => :req_state_reg_scanout

  instance :canleave_state_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :next_canleave_state => [:canleave_state_reg, :din]
  port :l1clk => [:canleave_state_reg, :l1clk]
  port :canleave_state_reg_scanin => [:canleave_state_reg, :scan_in]
  port :siclk => [:canleave_state_reg, :siclk]
  port :soclk => [:canleave_state_reg, :soclk]
  port [:canleave_state_reg, :dout] => :canleave_state
  port [:canleave_state_reg, :scan_out] => :canleave_state_reg_scanout

  instance :retwait_state_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :next_retwait_state => [:retwait_state_reg, :din]
  port :l1clk => [:retwait_state_reg, :l1clk]
  port :retwait_state_reg_scanin => [:retwait_state_reg, :scan_in]
  port :siclk => [:retwait_state_reg, :siclk]
  port :soclk => [:retwait_state_reg, :soclk]
  port [:retwait_state_reg, :dout] => :retwait_state
  port [:retwait_state_reg, :scan_out] => :retwait_state_reg_scanout

  instance :fillwait_state_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :next_fillwait_state => [:fillwait_state_reg, :din]
  port :l1clk => [:fillwait_state_reg, :l1clk]
  port :fillwait_state_reg_scanin => [:fillwait_state_reg, :scan_in]
  port :siclk => [:fillwait_state_reg, :siclk]
  port :soclk => [:fillwait_state_reg, :soclk]
  port [:fillwait_state_reg, :dout] => :fillwait_state
  port [:fillwait_state_reg, :scan_out] => :fillwait_state_reg_scanout

  instance :dupmiss_state_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :next_dupmiss_state => [:dupmiss_state_reg, :din]
  port :l1clk => [:dupmiss_state_reg, :l1clk]
  port :dupmiss_state_reg_scanin => [:dupmiss_state_reg, :scan_in]
  port :siclk => [:dupmiss_state_reg, :siclk]
  port :soclk => [:dupmiss_state_reg, :soclk]
  port [:dupmiss_state_reg, :dout] => :dupmiss_state
  port [:dupmiss_state_reg, :scan_out] => :dupmiss_state_reg_scanout

  instance :invreq_state_reg, IfuCmuCsmCtlMsffCtlMacroWidth1
  port :next_invreq_state => [:invreq_state_reg, :din]
  port :l1clk => [:invreq_state_reg, :l1clk]
  port :invreq_state_reg_scanin => [:invreq_state_reg, :scan_in]
  port :siclk => [:invreq_state_reg, :siclk]
  port :soclk => [:invreq_state_reg, :soclk]
  port [:invreq_state_reg, :dout] => :invreq_state
  port [:invreq_state_reg, :scan_out] => :invreq_state_reg_scanout

  behavior do
    siclk <= spc_aclk
    soclk <= spc_bclk
    _go_to_null_state_1 = (((null_state & (~(ftu_cmiss & (~mct_ignore_cmiss)))) & (~inv_req_ff)) | ((((req_state & (~lsc_l15_valid)) & ftu_redirect_lat) & (~cmu_has_dup_miss)) & (~mdp_mbhit_q)))
    _go_to_null_state_2 = (_go_to_null_state_1 | (((canleave_state & (~lsc_l15_valid)) & (~cmu_has_dup_miss)) & (~mdp_mbhit_q)))
    _go_to_null_state_3 = ((_go_to_null_state_2 | (fillwait_state & mct_fill_complete)) | (dupmiss_state & (ftu_redirect | mct_rst_dupmiss)))
    go_to_null_state <= (_go_to_null_state_3 | (invreq_state & lsc_l15_valid))
    next_null_state_ <= (~go_to_null_state)
    null_state <= (~null_state_)
    go_to_req_state <= (((null_state & ftu_cmiss) & (~cmu_mbhit_c)) | ((req_state & (~lsc_l15_valid)) & (~ftu_redirect_lat)))
    next_req_state <= go_to_req_state
    _go_to_canleave_state_4 = ((((req_state & ftu_redirect_lat) & cmu_has_dup_miss) & (~lsc_l15_valid)) | (((req_state & ftu_redirect_lat) & mdp_mbhit_q) & (~lsc_l15_valid)))
    go_to_canleave_state <= ((_go_to_canleave_state_4 | ((canleave_state & cmu_has_dup_miss) & (~lsc_l15_valid))) | ((canleave_state & mdp_mbhit_q) & (~lsc_l15_valid)))
    next_canleave_state <= go_to_canleave_state
    go_to_retwait_state <= (((req_state & lsc_l15_valid) | (canleave_state & lsc_l15_valid)) | (retwait_state & (~cmu_data_ready)))
    next_retwait_state <= go_to_retwait_state
    go_to_fillwait_state <= ((retwait_state & cmu_data_ready) | (fillwait_state & (~mct_fill_complete)))
    next_fillwait_state <= go_to_fillwait_state
    go_to_dupmiss_state <= ((((null_state & ftu_cmiss) & cmu_mbhit_c) & (~mct_ignore_cmiss)) | ((dupmiss_state & (~ftu_redirect)) & (~mct_rst_dupmiss)))
    next_dupmiss_state <= go_to_dupmiss_state
    go_to_invreq_state <= ((null_state & inv_req_ff) | (invreq_state & (~lsc_l15_valid)))
    next_invreq_state <= go_to_invreq_state
    _csm_valid_req_5 = ((req_state & (~(ftu_redirect_lat & (~cmu_has_dup_miss)))) | (canleave_state & cmu_has_dup_miss))
    csm_valid_req <= (_csm_valid_req_5 | invreq_state)
    cmu_null_st <= null_state
    cmu_dupmiss_st <= dupmiss_state
    cmu_req_st <= req_state
    cmu_canleave_st <= canleave_state
    inv_req_reg_scanin <= scan_in
    redirect_reg_scanin <= inv_req_reg_scanout
    null_state_reg_scanin <= redirect_reg_scanout
    req_state_reg_scanin <= null_state_reg_scanout
    canleave_state_reg_scanin <= req_state_reg_scanout
    retwait_state_reg_scanin <= canleave_state_reg_scanout
    fillwait_state_reg_scanin <= retwait_state_reg_scanout
    dupmiss_state_reg_scanin <= fillwait_state_reg_scanout
    invreq_state_reg_scanin <= dupmiss_state_reg_scanout
    scan_out <= invreq_state_reg_scanout
  end
end
