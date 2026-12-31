# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_tsm_ctl.v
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

# design/sys/iop/spc/mmu/rtl/mmu_tsm_ctl.v:35 (fixed configuration)
class MmuTsmCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_tsm_ctl"
  end

  input :l1clk
  input :scan_in
  input :spc_aclk
  input :spc_bclk
  input :data_rcvd_hw1
  input :tlb_miss_m
  input :tsb_done_hw2
  input :vld_tsbptr_m2
  input :thr_valid_m1
  input :thr_valid_m0
  input :cindex_bit0
  input :cindex_bit1
  input :hwtw_burst
  input :trs_eperr_st
  input :trs_eccerr_st
  output :tsm_tsb_miss_hw2
  output :tsm_rqv
  output :tsm_waitfortte
  output :scan_out

  wire :siclk
  wire :soclk
  wire :cindex, width: 2
  wire :goto_null_state
  wire :null_state
  wire :validreq_state
  wire :seqm1_state
  wire :seqm2_state
  wire :cfgdone_state
  wire :ttewait_state
  wire :next_null_state
  wire :next_null_state_
  wire :null_state_
  wire :null_state_reg_scanin
  wire :null_state_reg_scanout
  wire :goto_validreq_state
  wire :outstanding_miss_state
  wire :next_validreq_state
  wire :validreq_state_reg_scanin
  wire :validreq_state_reg_scanout
  wire :goto_seqm1_state
  wire :next_seqm1_state
  wire :seqm1_state_reg_scanin
  wire :seqm1_state_reg_scanout
  wire :goto_seqm2_state
  wire :next_seqm2_state
  wire :seqm2_state_reg_scanin
  wire :seqm2_state_reg_scanout
  wire :goto_cfgdone_state
  wire :next_cfgdone_state
  wire :cfgdone_state_reg_scanin
  wire :cfgdone_state_reg_scanout
  wire :goto_ttewait_state
  wire :next_ttewait_state
  wire :ttewait_state_reg_scanin
  wire :ttewait_state_reg_scanout
  wire :goto_outstanding_miss_state
  wire :next_outstanding_miss_state
  wire :outstanding_miss_state_reg_scanin
  wire :outstanding_miss_state_reg_scanout
  wire :data_rcvd_lat_scanin
  wire :data_rcvd_lat_scanout
  wire :data_rcvd_hw1_ff
  wire :req_enq
  wire :req_deq
  wire :next_bal, width: 4
  wire :bal, width: 4
  wire :bal_lat_scanin
  wire :bal_lat_scanout
  wire :vss
  wire :vdd
  wire :bal_lat_dout, width: 4

  instance :null_state_reg, MmuTsmCtlMsffCtlMacroWidth1
  port :next_null_state_ => [:null_state_reg, :din]
  port :l1clk => [:null_state_reg, :l1clk]
  port :null_state_reg_scanin => [:null_state_reg, :scan_in]
  port :siclk => [:null_state_reg, :siclk]
  port :soclk => [:null_state_reg, :soclk]
  port [:null_state_reg, :dout] => :null_state_
  port [:null_state_reg, :scan_out] => :null_state_reg_scanout

  instance :validreq_state_reg, MmuTsmCtlMsffCtlMacroWidth1
  port :next_validreq_state => [:validreq_state_reg, :din]
  port :l1clk => [:validreq_state_reg, :l1clk]
  port :validreq_state_reg_scanin => [:validreq_state_reg, :scan_in]
  port :siclk => [:validreq_state_reg, :siclk]
  port :soclk => [:validreq_state_reg, :soclk]
  port [:validreq_state_reg, :dout] => :validreq_state
  port [:validreq_state_reg, :scan_out] => :validreq_state_reg_scanout

  instance :seqm1_state_reg, MmuTsmCtlMsffCtlMacroWidth1
  port :next_seqm1_state => [:seqm1_state_reg, :din]
  port :l1clk => [:seqm1_state_reg, :l1clk]
  port :seqm1_state_reg_scanin => [:seqm1_state_reg, :scan_in]
  port :siclk => [:seqm1_state_reg, :siclk]
  port :soclk => [:seqm1_state_reg, :soclk]
  port [:seqm1_state_reg, :dout] => :seqm1_state
  port [:seqm1_state_reg, :scan_out] => :seqm1_state_reg_scanout

  instance :seqm2_state_reg, MmuTsmCtlMsffCtlMacroWidth1
  port :next_seqm2_state => [:seqm2_state_reg, :din]
  port :l1clk => [:seqm2_state_reg, :l1clk]
  port :seqm2_state_reg_scanin => [:seqm2_state_reg, :scan_in]
  port :siclk => [:seqm2_state_reg, :siclk]
  port :soclk => [:seqm2_state_reg, :soclk]
  port [:seqm2_state_reg, :dout] => :seqm2_state
  port [:seqm2_state_reg, :scan_out] => :seqm2_state_reg_scanout

  instance :cfgdone_state_reg, MmuTsmCtlMsffCtlMacroWidth1
  port :next_cfgdone_state => [:cfgdone_state_reg, :din]
  port :l1clk => [:cfgdone_state_reg, :l1clk]
  port :cfgdone_state_reg_scanin => [:cfgdone_state_reg, :scan_in]
  port :siclk => [:cfgdone_state_reg, :siclk]
  port :soclk => [:cfgdone_state_reg, :soclk]
  port [:cfgdone_state_reg, :dout] => :cfgdone_state
  port [:cfgdone_state_reg, :scan_out] => :cfgdone_state_reg_scanout

  instance :ttewait_state_reg, MmuTsmCtlMsffCtlMacroWidth1
  port :next_ttewait_state => [:ttewait_state_reg, :din]
  port :l1clk => [:ttewait_state_reg, :l1clk]
  port :ttewait_state_reg_scanin => [:ttewait_state_reg, :scan_in]
  port :siclk => [:ttewait_state_reg, :siclk]
  port :soclk => [:ttewait_state_reg, :soclk]
  port [:ttewait_state_reg, :dout] => :ttewait_state
  port [:ttewait_state_reg, :scan_out] => :ttewait_state_reg_scanout

  instance :outstanding_miss_state_reg, MmuTsmCtlMsffCtlMacroWidth1
  port :next_outstanding_miss_state => [:outstanding_miss_state_reg, :din]
  port :l1clk => [:outstanding_miss_state_reg, :l1clk]
  port :outstanding_miss_state_reg_scanin => [:outstanding_miss_state_reg, :scan_in]
  port :siclk => [:outstanding_miss_state_reg, :siclk]
  port :soclk => [:outstanding_miss_state_reg, :soclk]
  port [:outstanding_miss_state_reg, :dout] => :outstanding_miss_state
  port [:outstanding_miss_state_reg, :scan_out] => :outstanding_miss_state_reg_scanout

  instance :data_rcvd_lat, MmuTsmCtlMsffCtlMacroWidth1
  port :data_rcvd_hw1 => [:data_rcvd_lat, :din]
  port :l1clk => [:data_rcvd_lat, :l1clk]
  port :data_rcvd_lat_scanin => [:data_rcvd_lat, :scan_in]
  port :siclk => [:data_rcvd_lat, :siclk]
  port :soclk => [:data_rcvd_lat, :soclk]
  port [:data_rcvd_lat, :dout] => :data_rcvd_hw1_ff
  port [:data_rcvd_lat, :scan_out] => :data_rcvd_lat_scanout

  instance :bal_lat, MmuTsmCtlMsffCtlMacroWidth4
  port :next_bal => [:bal_lat, :din]
  port :l1clk => [:bal_lat, :l1clk]
  port :bal_lat_scanin => [:bal_lat, :scan_in]
  port :siclk => [:bal_lat, :siclk]
  port :soclk => [:bal_lat, :soclk]
  port [:bal_lat, :dout] => :bal_lat_dout
  port [:bal_lat, :scan_out] => :bal_lat_scanout

  behavior do
    siclk <= spc_aclk
    soclk <= spc_bclk
    cindex <= cat(cindex_bit1, cindex_bit0)
    _goto_null_state_1 = (((null_state & (~tlb_miss_m)) | ((validreq_state & tsb_done_hw2) & (~tsm_waitfortte))) | ((seqm1_state & tsb_done_hw2) & (~tsm_waitfortte)))
    _goto_null_state_2 = ((_goto_null_state_1 | ((seqm2_state & tsb_done_hw2) & (~tsm_waitfortte))) | (cfgdone_state & (~tsm_waitfortte)))
    goto_null_state <= (_goto_null_state_2 | ((ttewait_state & (~tsm_waitfortte)) & (~tlb_miss_m)))
    next_null_state <= goto_null_state
    next_null_state_ <= (~next_null_state)
    null_state <= (~null_state_)
    _goto_validreq_state_3 = (((validreq_state & (~tsb_done_hw2)) & hwtw_burst) & (~((cindex[1] & cindex[0]) & thr_valid_m1)))
    _goto_validreq_state_4 = (_goto_validreq_state_3 | (((validreq_state & (~tsb_done_hw2)) & (~hwtw_burst)) & (~thr_valid_m0)))
    _goto_validreq_state_5 = ((_goto_validreq_state_4 | ((seqm1_state & (~tsb_done_hw2)) & (~thr_valid_m1))) | ((seqm2_state & (~tsb_done_hw2)) & (~tsm_waitfortte)))
    goto_validreq_state <= ((_goto_validreq_state_5 | (null_state & tlb_miss_m)) | (outstanding_miss_state & (~tsm_waitfortte)))
    next_validreq_state <= goto_validreq_state
    goto_seqm1_state <= (((validreq_state & (~tsb_done_hw2)) & (~hwtw_burst)) & thr_valid_m0)
    next_seqm1_state <= goto_seqm1_state
    goto_seqm2_state <= ((((seqm1_state & (~tsb_done_hw2)) & thr_valid_m1) & (~(cindex[1] & cindex[0]))) | ((seqm2_state & (~tsb_done_hw2)) & tsm_waitfortte))
    next_seqm2_state <= goto_seqm2_state
    _goto_cfgdone_state_6 = (((cfgdone_state & (~tsb_done_hw2)) & tsm_waitfortte) | (((((validreq_state & (~tsb_done_hw2)) & hwtw_burst) & cindex[1]) & cindex[0]) & thr_valid_m1))
    goto_cfgdone_state <= (_goto_cfgdone_state_6 | ((((seqm1_state & (~tsb_done_hw2)) & cindex[1]) & cindex[0]) & thr_valid_m1))
    next_cfgdone_state <= goto_cfgdone_state
    _goto_ttewait_state_7 = (((ttewait_state & (~tlb_miss_m)) & tsm_waitfortte) | ((validreq_state & tsb_done_hw2) & tsm_waitfortte))
    _goto_ttewait_state_8 = ((_goto_ttewait_state_7 | ((seqm1_state & tsb_done_hw2) & tsm_waitfortte)) | ((seqm2_state & tsb_done_hw2) & tsm_waitfortte))
    goto_ttewait_state <= (_goto_ttewait_state_8 | ((cfgdone_state & tsb_done_hw2) & tsm_waitfortte))
    next_ttewait_state <= goto_ttewait_state
    goto_outstanding_miss_state <= ((outstanding_miss_state & tsm_waitfortte) | (ttewait_state & tlb_miss_m))
    next_outstanding_miss_state <= goto_outstanding_miss_state
    req_enq <= (vld_tsbptr_m2 & (~data_rcvd_hw1_ff))
    req_deq <= (data_rcvd_hw1_ff & (~vld_tsbptr_m2))
    _next_bal_9 = (((((req_enq & (~bal[3])) & (~bal[2])) & (~bal[1])) & (~bal[0])).replicate(4) & lit(1, width: 4))
    _next_bal_10 = (_next_bal_9 | (((((req_enq & (~bal[3])) & (~bal[2])) & (~bal[1])) & bal[0]).replicate(4) & lit(3, width: 4)))
    _next_bal_11 = (_next_bal_10 | (((((req_enq & (~bal[3])) & (~bal[2])) & bal[1]) & bal[0]).replicate(4) & lit(7, width: 4)))
    _next_bal_12 = (_next_bal_11 | (((((req_enq & (~bal[3])) & bal[2]) & bal[1]) & bal[0]).replicate(4) & lit(15, width: 4)))
    _next_bal_13 = (_next_bal_12 | (((((req_deq & bal[3]) & bal[2]) & bal[1]) & bal[0]).replicate(4) & lit(7, width: 4)))
    _next_bal_14 = (_next_bal_13 | (((((req_deq & (~bal[3])) & bal[2]) & bal[1]) & bal[0]).replicate(4) & lit(3, width: 4)))
    _next_bal_15 = (_next_bal_14 | (((((req_deq & (~bal[3])) & (~bal[2])) & bal[1]) & bal[0]).replicate(4) & lit(1, width: 4)))
    _next_bal_16 = (_next_bal_15 | (((((req_deq & (~bal[3])) & (~bal[2])) & (~bal[1])) & bal[0]).replicate(4) & lit(0, width: 4)))
    next_bal <= (_next_bal_16 | (((~req_deq) & (~req_enq)).replicate(4) & bal))
    tsm_tsb_miss_hw2 <= (((((~tsm_waitfortte) & cfgdone_state) & (~tsb_done_hw2)) & (~trs_eccerr_st)) & (~trs_eperr_st))
    tsm_rqv <= validreq_state
    tsm_waitfortte <= reduce_or(next_bal)
    null_state_reg_scanin <= scan_in
    validreq_state_reg_scanin <= null_state_reg_scanout
    seqm1_state_reg_scanin <= validreq_state_reg_scanout
    seqm2_state_reg_scanin <= seqm1_state_reg_scanout
    cfgdone_state_reg_scanin <= seqm2_state_reg_scanout
    ttewait_state_reg_scanin <= cfgdone_state_reg_scanout
    outstanding_miss_state_reg_scanin <= ttewait_state_reg_scanout
    data_rcvd_lat_scanin <= outstanding_miss_state_reg_scanout
    bal_lat_scanin <= data_rcvd_lat_scanout
    scan_out <= bal_lat_scanout
    bal <= bal_lat_dout
  end
end
