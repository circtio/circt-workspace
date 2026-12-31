# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_tmc_ctl.v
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

# design/sys/iop/spc/mmu/rtl/mmu_tmc_ctl.v:35 (fixed configuration)
class MmuTmcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_tmc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :htc_data_rcvd_hw1, width: 8
  input :htc_tlb_miss_m, width: 8
  input :htc_tsb_done_hw2, width: 8
  input :htc_vld_tsbptr_m2, width: 8
  input :htc_thr_valid_m1, width: 8
  input :htc_thr_valid_m0, width: 8
  input :htc_hwtw_burst, width: 8
  input :htc_cindex_bit0, width: 8
  input :htc_cindex_bit1, width: 8
  input :trs_eperr_st, width: 8
  input :trs_eccerr_st, width: 8
  output :tsm_tsb_miss_hw2, width: 8
  output :tsm_rqv, width: 8
  output :tsm_waitfortte, width: 8
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :se
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :tsm0_scanin
  wire :tsm0_scanout
  wire :tsm1_scanin
  wire :tsm1_scanout
  wire :tsm2_scanin
  wire :tsm2_scanout
  wire :tsm3_scanin
  wire :tsm3_scanout
  wire :tsm4_scanin
  wire :tsm4_scanout
  wire :tsm5_scanin
  wire :tsm5_scanout
  wire :tsm6_scanin
  wire :tsm6_scanout
  wire :tsm7_scanin
  wire :tsm7_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :clkgen_l1en
  wire :tsm0_data_rcvd_hw1
  wire :tsm0_tlb_miss_m
  wire :tsm0_tsb_done_hw2
  wire :tsm0_vld_tsbptr_m2
  wire :tsm0_thr_valid_m1
  wire :tsm0_thr_valid_m0
  wire :tsm0_cindex_bit0
  wire :tsm0_cindex_bit1
  wire :tsm0_hwtw_burst
  wire :tsm0_trs_eperr_st
  wire :tsm0_trs_eccerr_st
  wire :tsm0_tsm_tsb_miss_hw2
  wire :tsm0_tsm_rqv
  wire :tsm0_tsm_waitfortte
  wire :tsm1_data_rcvd_hw1
  wire :tsm1_tlb_miss_m
  wire :tsm1_tsb_done_hw2
  wire :tsm1_vld_tsbptr_m2
  wire :tsm1_thr_valid_m1
  wire :tsm1_thr_valid_m0
  wire :tsm1_cindex_bit0
  wire :tsm1_cindex_bit1
  wire :tsm1_hwtw_burst
  wire :tsm1_trs_eperr_st
  wire :tsm1_trs_eccerr_st
  wire :tsm1_tsm_tsb_miss_hw2
  wire :tsm1_tsm_rqv
  wire :tsm1_tsm_waitfortte
  wire :tsm2_data_rcvd_hw1
  wire :tsm2_tlb_miss_m
  wire :tsm2_tsb_done_hw2
  wire :tsm2_vld_tsbptr_m2
  wire :tsm2_thr_valid_m1
  wire :tsm2_thr_valid_m0
  wire :tsm2_cindex_bit0
  wire :tsm2_cindex_bit1
  wire :tsm2_hwtw_burst
  wire :tsm2_trs_eperr_st
  wire :tsm2_trs_eccerr_st
  wire :tsm2_tsm_tsb_miss_hw2
  wire :tsm2_tsm_rqv
  wire :tsm2_tsm_waitfortte
  wire :tsm3_data_rcvd_hw1
  wire :tsm3_tlb_miss_m
  wire :tsm3_tsb_done_hw2
  wire :tsm3_vld_tsbptr_m2
  wire :tsm3_thr_valid_m1
  wire :tsm3_thr_valid_m0
  wire :tsm3_cindex_bit0
  wire :tsm3_cindex_bit1
  wire :tsm3_hwtw_burst
  wire :tsm3_trs_eperr_st
  wire :tsm3_trs_eccerr_st
  wire :tsm3_tsm_tsb_miss_hw2
  wire :tsm3_tsm_rqv
  wire :tsm3_tsm_waitfortte
  wire :tsm4_data_rcvd_hw1
  wire :tsm4_tlb_miss_m
  wire :tsm4_tsb_done_hw2
  wire :tsm4_vld_tsbptr_m2
  wire :tsm4_thr_valid_m1
  wire :tsm4_thr_valid_m0
  wire :tsm4_cindex_bit0
  wire :tsm4_cindex_bit1
  wire :tsm4_hwtw_burst
  wire :tsm4_trs_eperr_st
  wire :tsm4_trs_eccerr_st
  wire :tsm4_tsm_tsb_miss_hw2
  wire :tsm4_tsm_rqv
  wire :tsm4_tsm_waitfortte
  wire :tsm5_data_rcvd_hw1
  wire :tsm5_tlb_miss_m
  wire :tsm5_tsb_done_hw2
  wire :tsm5_vld_tsbptr_m2
  wire :tsm5_thr_valid_m1
  wire :tsm5_thr_valid_m0
  wire :tsm5_cindex_bit0
  wire :tsm5_cindex_bit1
  wire :tsm5_hwtw_burst
  wire :tsm5_trs_eperr_st
  wire :tsm5_trs_eccerr_st
  wire :tsm5_tsm_tsb_miss_hw2
  wire :tsm5_tsm_rqv
  wire :tsm5_tsm_waitfortte
  wire :tsm6_data_rcvd_hw1
  wire :tsm6_tlb_miss_m
  wire :tsm6_tsb_done_hw2
  wire :tsm6_vld_tsbptr_m2
  wire :tsm6_thr_valid_m1
  wire :tsm6_thr_valid_m0
  wire :tsm6_cindex_bit0
  wire :tsm6_cindex_bit1
  wire :tsm6_hwtw_burst
  wire :tsm6_trs_eperr_st
  wire :tsm6_trs_eccerr_st
  wire :tsm6_tsm_tsb_miss_hw2
  wire :tsm6_tsm_rqv
  wire :tsm6_tsm_waitfortte
  wire :tsm7_data_rcvd_hw1
  wire :tsm7_tlb_miss_m
  wire :tsm7_tsb_done_hw2
  wire :tsm7_vld_tsbptr_m2
  wire :tsm7_thr_valid_m1
  wire :tsm7_thr_valid_m0
  wire :tsm7_cindex_bit0
  wire :tsm7_cindex_bit1
  wire :tsm7_hwtw_burst
  wire :tsm7_trs_eperr_st
  wire :tsm7_trs_eccerr_st
  wire :tsm7_tsm_tsb_miss_hw2
  wire :tsm7_tsm_rqv
  wire :tsm7_tsm_waitfortte

  instance :clkgen, MmuTmcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :tsm0, MmuTsmCtl
  port :l1clk => [:tsm0, :l1clk]
  port :tsm0_scanin => [:tsm0, :scan_in]
  port :spc_aclk => [:tsm0, :spc_aclk]
  port :spc_bclk => [:tsm0, :spc_bclk]
  port :tsm0_data_rcvd_hw1 => [:tsm0, :data_rcvd_hw1]
  port :tsm0_tlb_miss_m => [:tsm0, :tlb_miss_m]
  port :tsm0_tsb_done_hw2 => [:tsm0, :tsb_done_hw2]
  port :tsm0_vld_tsbptr_m2 => [:tsm0, :vld_tsbptr_m2]
  port :tsm0_thr_valid_m1 => [:tsm0, :thr_valid_m1]
  port :tsm0_thr_valid_m0 => [:tsm0, :thr_valid_m0]
  port :tsm0_cindex_bit0 => [:tsm0, :cindex_bit0]
  port :tsm0_cindex_bit1 => [:tsm0, :cindex_bit1]
  port :tsm0_hwtw_burst => [:tsm0, :hwtw_burst]
  port :tsm0_trs_eperr_st => [:tsm0, :trs_eperr_st]
  port :tsm0_trs_eccerr_st => [:tsm0, :trs_eccerr_st]
  port [:tsm0, :tsm_tsb_miss_hw2] => :tsm0_tsm_tsb_miss_hw2
  port [:tsm0, :tsm_rqv] => :tsm0_tsm_rqv
  port [:tsm0, :tsm_waitfortte] => :tsm0_tsm_waitfortte
  port [:tsm0, :scan_out] => :tsm0_scanout

  instance :tsm1, MmuTsmCtl
  port :l1clk => [:tsm1, :l1clk]
  port :tsm1_scanin => [:tsm1, :scan_in]
  port :spc_aclk => [:tsm1, :spc_aclk]
  port :spc_bclk => [:tsm1, :spc_bclk]
  port :tsm1_data_rcvd_hw1 => [:tsm1, :data_rcvd_hw1]
  port :tsm1_tlb_miss_m => [:tsm1, :tlb_miss_m]
  port :tsm1_tsb_done_hw2 => [:tsm1, :tsb_done_hw2]
  port :tsm1_vld_tsbptr_m2 => [:tsm1, :vld_tsbptr_m2]
  port :tsm1_thr_valid_m1 => [:tsm1, :thr_valid_m1]
  port :tsm1_thr_valid_m0 => [:tsm1, :thr_valid_m0]
  port :tsm1_cindex_bit0 => [:tsm1, :cindex_bit0]
  port :tsm1_cindex_bit1 => [:tsm1, :cindex_bit1]
  port :tsm1_hwtw_burst => [:tsm1, :hwtw_burst]
  port :tsm1_trs_eperr_st => [:tsm1, :trs_eperr_st]
  port :tsm1_trs_eccerr_st => [:tsm1, :trs_eccerr_st]
  port [:tsm1, :tsm_tsb_miss_hw2] => :tsm1_tsm_tsb_miss_hw2
  port [:tsm1, :tsm_rqv] => :tsm1_tsm_rqv
  port [:tsm1, :tsm_waitfortte] => :tsm1_tsm_waitfortte
  port [:tsm1, :scan_out] => :tsm1_scanout

  instance :tsm2, MmuTsmCtl
  port :l1clk => [:tsm2, :l1clk]
  port :tsm2_scanin => [:tsm2, :scan_in]
  port :spc_aclk => [:tsm2, :spc_aclk]
  port :spc_bclk => [:tsm2, :spc_bclk]
  port :tsm2_data_rcvd_hw1 => [:tsm2, :data_rcvd_hw1]
  port :tsm2_tlb_miss_m => [:tsm2, :tlb_miss_m]
  port :tsm2_tsb_done_hw2 => [:tsm2, :tsb_done_hw2]
  port :tsm2_vld_tsbptr_m2 => [:tsm2, :vld_tsbptr_m2]
  port :tsm2_thr_valid_m1 => [:tsm2, :thr_valid_m1]
  port :tsm2_thr_valid_m0 => [:tsm2, :thr_valid_m0]
  port :tsm2_cindex_bit0 => [:tsm2, :cindex_bit0]
  port :tsm2_cindex_bit1 => [:tsm2, :cindex_bit1]
  port :tsm2_hwtw_burst => [:tsm2, :hwtw_burst]
  port :tsm2_trs_eperr_st => [:tsm2, :trs_eperr_st]
  port :tsm2_trs_eccerr_st => [:tsm2, :trs_eccerr_st]
  port [:tsm2, :tsm_tsb_miss_hw2] => :tsm2_tsm_tsb_miss_hw2
  port [:tsm2, :tsm_rqv] => :tsm2_tsm_rqv
  port [:tsm2, :tsm_waitfortte] => :tsm2_tsm_waitfortte
  port [:tsm2, :scan_out] => :tsm2_scanout

  instance :tsm3, MmuTsmCtl
  port :l1clk => [:tsm3, :l1clk]
  port :tsm3_scanin => [:tsm3, :scan_in]
  port :spc_aclk => [:tsm3, :spc_aclk]
  port :spc_bclk => [:tsm3, :spc_bclk]
  port :tsm3_data_rcvd_hw1 => [:tsm3, :data_rcvd_hw1]
  port :tsm3_tlb_miss_m => [:tsm3, :tlb_miss_m]
  port :tsm3_tsb_done_hw2 => [:tsm3, :tsb_done_hw2]
  port :tsm3_vld_tsbptr_m2 => [:tsm3, :vld_tsbptr_m2]
  port :tsm3_thr_valid_m1 => [:tsm3, :thr_valid_m1]
  port :tsm3_thr_valid_m0 => [:tsm3, :thr_valid_m0]
  port :tsm3_cindex_bit0 => [:tsm3, :cindex_bit0]
  port :tsm3_cindex_bit1 => [:tsm3, :cindex_bit1]
  port :tsm3_hwtw_burst => [:tsm3, :hwtw_burst]
  port :tsm3_trs_eperr_st => [:tsm3, :trs_eperr_st]
  port :tsm3_trs_eccerr_st => [:tsm3, :trs_eccerr_st]
  port [:tsm3, :tsm_tsb_miss_hw2] => :tsm3_tsm_tsb_miss_hw2
  port [:tsm3, :tsm_rqv] => :tsm3_tsm_rqv
  port [:tsm3, :tsm_waitfortte] => :tsm3_tsm_waitfortte
  port [:tsm3, :scan_out] => :tsm3_scanout

  instance :tsm4, MmuTsmCtl
  port :l1clk => [:tsm4, :l1clk]
  port :tsm4_scanin => [:tsm4, :scan_in]
  port :spc_aclk => [:tsm4, :spc_aclk]
  port :spc_bclk => [:tsm4, :spc_bclk]
  port :tsm4_data_rcvd_hw1 => [:tsm4, :data_rcvd_hw1]
  port :tsm4_tlb_miss_m => [:tsm4, :tlb_miss_m]
  port :tsm4_tsb_done_hw2 => [:tsm4, :tsb_done_hw2]
  port :tsm4_vld_tsbptr_m2 => [:tsm4, :vld_tsbptr_m2]
  port :tsm4_thr_valid_m1 => [:tsm4, :thr_valid_m1]
  port :tsm4_thr_valid_m0 => [:tsm4, :thr_valid_m0]
  port :tsm4_cindex_bit0 => [:tsm4, :cindex_bit0]
  port :tsm4_cindex_bit1 => [:tsm4, :cindex_bit1]
  port :tsm4_hwtw_burst => [:tsm4, :hwtw_burst]
  port :tsm4_trs_eperr_st => [:tsm4, :trs_eperr_st]
  port :tsm4_trs_eccerr_st => [:tsm4, :trs_eccerr_st]
  port [:tsm4, :tsm_tsb_miss_hw2] => :tsm4_tsm_tsb_miss_hw2
  port [:tsm4, :tsm_rqv] => :tsm4_tsm_rqv
  port [:tsm4, :tsm_waitfortte] => :tsm4_tsm_waitfortte
  port [:tsm4, :scan_out] => :tsm4_scanout

  instance :tsm5, MmuTsmCtl
  port :l1clk => [:tsm5, :l1clk]
  port :tsm5_scanin => [:tsm5, :scan_in]
  port :spc_aclk => [:tsm5, :spc_aclk]
  port :spc_bclk => [:tsm5, :spc_bclk]
  port :tsm5_data_rcvd_hw1 => [:tsm5, :data_rcvd_hw1]
  port :tsm5_tlb_miss_m => [:tsm5, :tlb_miss_m]
  port :tsm5_tsb_done_hw2 => [:tsm5, :tsb_done_hw2]
  port :tsm5_vld_tsbptr_m2 => [:tsm5, :vld_tsbptr_m2]
  port :tsm5_thr_valid_m1 => [:tsm5, :thr_valid_m1]
  port :tsm5_thr_valid_m0 => [:tsm5, :thr_valid_m0]
  port :tsm5_cindex_bit0 => [:tsm5, :cindex_bit0]
  port :tsm5_cindex_bit1 => [:tsm5, :cindex_bit1]
  port :tsm5_hwtw_burst => [:tsm5, :hwtw_burst]
  port :tsm5_trs_eperr_st => [:tsm5, :trs_eperr_st]
  port :tsm5_trs_eccerr_st => [:tsm5, :trs_eccerr_st]
  port [:tsm5, :tsm_tsb_miss_hw2] => :tsm5_tsm_tsb_miss_hw2
  port [:tsm5, :tsm_rqv] => :tsm5_tsm_rqv
  port [:tsm5, :tsm_waitfortte] => :tsm5_tsm_waitfortte
  port [:tsm5, :scan_out] => :tsm5_scanout

  instance :tsm6, MmuTsmCtl
  port :l1clk => [:tsm6, :l1clk]
  port :tsm6_scanin => [:tsm6, :scan_in]
  port :spc_aclk => [:tsm6, :spc_aclk]
  port :spc_bclk => [:tsm6, :spc_bclk]
  port :tsm6_data_rcvd_hw1 => [:tsm6, :data_rcvd_hw1]
  port :tsm6_tlb_miss_m => [:tsm6, :tlb_miss_m]
  port :tsm6_tsb_done_hw2 => [:tsm6, :tsb_done_hw2]
  port :tsm6_vld_tsbptr_m2 => [:tsm6, :vld_tsbptr_m2]
  port :tsm6_thr_valid_m1 => [:tsm6, :thr_valid_m1]
  port :tsm6_thr_valid_m0 => [:tsm6, :thr_valid_m0]
  port :tsm6_cindex_bit0 => [:tsm6, :cindex_bit0]
  port :tsm6_cindex_bit1 => [:tsm6, :cindex_bit1]
  port :tsm6_hwtw_burst => [:tsm6, :hwtw_burst]
  port :tsm6_trs_eperr_st => [:tsm6, :trs_eperr_st]
  port :tsm6_trs_eccerr_st => [:tsm6, :trs_eccerr_st]
  port [:tsm6, :tsm_tsb_miss_hw2] => :tsm6_tsm_tsb_miss_hw2
  port [:tsm6, :tsm_rqv] => :tsm6_tsm_rqv
  port [:tsm6, :tsm_waitfortte] => :tsm6_tsm_waitfortte
  port [:tsm6, :scan_out] => :tsm6_scanout

  instance :tsm7, MmuTsmCtl
  port :l1clk => [:tsm7, :l1clk]
  port :tsm7_scanin => [:tsm7, :scan_in]
  port :spc_aclk => [:tsm7, :spc_aclk]
  port :spc_bclk => [:tsm7, :spc_bclk]
  port :tsm7_data_rcvd_hw1 => [:tsm7, :data_rcvd_hw1]
  port :tsm7_tlb_miss_m => [:tsm7, :tlb_miss_m]
  port :tsm7_tsb_done_hw2 => [:tsm7, :tsb_done_hw2]
  port :tsm7_vld_tsbptr_m2 => [:tsm7, :vld_tsbptr_m2]
  port :tsm7_thr_valid_m1 => [:tsm7, :thr_valid_m1]
  port :tsm7_thr_valid_m0 => [:tsm7, :thr_valid_m0]
  port :tsm7_cindex_bit0 => [:tsm7, :cindex_bit0]
  port :tsm7_cindex_bit1 => [:tsm7, :cindex_bit1]
  port :tsm7_hwtw_burst => [:tsm7, :hwtw_burst]
  port :tsm7_trs_eperr_st => [:tsm7, :trs_eperr_st]
  port :tsm7_trs_eccerr_st => [:tsm7, :trs_eccerr_st]
  port [:tsm7, :tsm_tsb_miss_hw2] => :tsm7_tsm_tsb_miss_hw2
  port [:tsm7, :tsm_rqv] => :tsm7_tsm_rqv
  port [:tsm7, :tsm_waitfortte] => :tsm7_tsm_waitfortte
  port [:tsm7, :scan_out] => :tsm7_scanout

  instance :spares, MmuTmcCtlSpareCtlMacroNum3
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
    tsm0_scanin <= scan_in
    tsm1_scanin <= tsm0_scanout
    tsm2_scanin <= tsm1_scanout
    tsm3_scanin <= tsm2_scanout
    tsm4_scanin <= tsm3_scanout
    tsm5_scanin <= tsm4_scanout
    tsm6_scanin <= tsm5_scanout
    tsm7_scanin <= tsm6_scanout
    spares_scanin <= tsm7_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    tsm0_data_rcvd_hw1 <= htc_data_rcvd_hw1[0]
    tsm0_tlb_miss_m <= htc_tlb_miss_m[0]
    tsm0_tsb_done_hw2 <= htc_tsb_done_hw2[0]
    tsm0_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[0]
    tsm0_thr_valid_m1 <= htc_thr_valid_m1[0]
    tsm0_thr_valid_m0 <= htc_thr_valid_m0[0]
    tsm0_cindex_bit0 <= htc_cindex_bit0[0]
    tsm0_cindex_bit1 <= htc_cindex_bit1[0]
    tsm0_hwtw_burst <= htc_hwtw_burst[0]
    tsm0_trs_eperr_st <= trs_eperr_st[0]
    tsm0_trs_eccerr_st <= trs_eccerr_st[0]
    tsm1_data_rcvd_hw1 <= htc_data_rcvd_hw1[1]
    tsm1_tlb_miss_m <= htc_tlb_miss_m[1]
    tsm1_tsb_done_hw2 <= htc_tsb_done_hw2[1]
    tsm1_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[1]
    tsm1_thr_valid_m1 <= htc_thr_valid_m1[1]
    tsm1_thr_valid_m0 <= htc_thr_valid_m0[1]
    tsm1_cindex_bit0 <= htc_cindex_bit0[1]
    tsm1_cindex_bit1 <= htc_cindex_bit1[1]
    tsm1_hwtw_burst <= htc_hwtw_burst[1]
    tsm1_trs_eperr_st <= trs_eperr_st[1]
    tsm1_trs_eccerr_st <= trs_eccerr_st[1]
    tsm2_data_rcvd_hw1 <= htc_data_rcvd_hw1[2]
    tsm2_tlb_miss_m <= htc_tlb_miss_m[2]
    tsm2_tsb_done_hw2 <= htc_tsb_done_hw2[2]
    tsm2_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[2]
    tsm2_thr_valid_m1 <= htc_thr_valid_m1[2]
    tsm2_thr_valid_m0 <= htc_thr_valid_m0[2]
    tsm2_cindex_bit0 <= htc_cindex_bit0[2]
    tsm2_cindex_bit1 <= htc_cindex_bit1[2]
    tsm2_hwtw_burst <= htc_hwtw_burst[2]
    tsm2_trs_eperr_st <= trs_eperr_st[2]
    tsm2_trs_eccerr_st <= trs_eccerr_st[2]
    tsm3_data_rcvd_hw1 <= htc_data_rcvd_hw1[3]
    tsm3_tlb_miss_m <= htc_tlb_miss_m[3]
    tsm3_tsb_done_hw2 <= htc_tsb_done_hw2[3]
    tsm3_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[3]
    tsm3_thr_valid_m1 <= htc_thr_valid_m1[3]
    tsm3_thr_valid_m0 <= htc_thr_valid_m0[3]
    tsm3_cindex_bit0 <= htc_cindex_bit0[3]
    tsm3_cindex_bit1 <= htc_cindex_bit1[3]
    tsm3_hwtw_burst <= htc_hwtw_burst[3]
    tsm3_trs_eperr_st <= trs_eperr_st[3]
    tsm3_trs_eccerr_st <= trs_eccerr_st[3]
    tsm4_data_rcvd_hw1 <= htc_data_rcvd_hw1[4]
    tsm4_tlb_miss_m <= htc_tlb_miss_m[4]
    tsm4_tsb_done_hw2 <= htc_tsb_done_hw2[4]
    tsm4_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[4]
    tsm4_thr_valid_m1 <= htc_thr_valid_m1[4]
    tsm4_thr_valid_m0 <= htc_thr_valid_m0[4]
    tsm4_cindex_bit0 <= htc_cindex_bit0[4]
    tsm4_cindex_bit1 <= htc_cindex_bit1[4]
    tsm4_hwtw_burst <= htc_hwtw_burst[4]
    tsm4_trs_eperr_st <= trs_eperr_st[4]
    tsm4_trs_eccerr_st <= trs_eccerr_st[4]
    tsm5_data_rcvd_hw1 <= htc_data_rcvd_hw1[5]
    tsm5_tlb_miss_m <= htc_tlb_miss_m[5]
    tsm5_tsb_done_hw2 <= htc_tsb_done_hw2[5]
    tsm5_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[5]
    tsm5_thr_valid_m1 <= htc_thr_valid_m1[5]
    tsm5_thr_valid_m0 <= htc_thr_valid_m0[5]
    tsm5_cindex_bit0 <= htc_cindex_bit0[5]
    tsm5_cindex_bit1 <= htc_cindex_bit1[5]
    tsm5_hwtw_burst <= htc_hwtw_burst[5]
    tsm5_trs_eperr_st <= trs_eperr_st[5]
    tsm5_trs_eccerr_st <= trs_eccerr_st[5]
    tsm6_data_rcvd_hw1 <= htc_data_rcvd_hw1[6]
    tsm6_tlb_miss_m <= htc_tlb_miss_m[6]
    tsm6_tsb_done_hw2 <= htc_tsb_done_hw2[6]
    tsm6_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[6]
    tsm6_thr_valid_m1 <= htc_thr_valid_m1[6]
    tsm6_thr_valid_m0 <= htc_thr_valid_m0[6]
    tsm6_cindex_bit0 <= htc_cindex_bit0[6]
    tsm6_cindex_bit1 <= htc_cindex_bit1[6]
    tsm6_hwtw_burst <= htc_hwtw_burst[6]
    tsm6_trs_eperr_st <= trs_eperr_st[6]
    tsm6_trs_eccerr_st <= trs_eccerr_st[6]
    tsm7_data_rcvd_hw1 <= htc_data_rcvd_hw1[7]
    tsm7_tlb_miss_m <= htc_tlb_miss_m[7]
    tsm7_tsb_done_hw2 <= htc_tsb_done_hw2[7]
    tsm7_vld_tsbptr_m2 <= htc_vld_tsbptr_m2[7]
    tsm7_thr_valid_m1 <= htc_thr_valid_m1[7]
    tsm7_thr_valid_m0 <= htc_thr_valid_m0[7]
    tsm7_cindex_bit0 <= htc_cindex_bit0[7]
    tsm7_cindex_bit1 <= htc_cindex_bit1[7]
    tsm7_hwtw_burst <= htc_hwtw_burst[7]
    tsm7_trs_eperr_st <= trs_eperr_st[7]
    tsm7_trs_eccerr_st <= trs_eccerr_st[7]
    tsm_tsb_miss_hw2 <= cat(
      tsm7_tsm_tsb_miss_hw2, tsm6_tsm_tsb_miss_hw2, tsm5_tsm_tsb_miss_hw2, tsm4_tsm_tsb_miss_hw2,
      tsm3_tsm_tsb_miss_hw2, tsm2_tsm_tsb_miss_hw2, tsm1_tsm_tsb_miss_hw2, tsm0_tsm_tsb_miss_hw2
    )
    tsm_rqv <= cat(
      tsm7_tsm_rqv, tsm6_tsm_rqv, tsm5_tsm_rqv, tsm4_tsm_rqv, tsm3_tsm_rqv, tsm2_tsm_rqv,
      tsm1_tsm_rqv, tsm0_tsm_rqv
    )
    tsm_waitfortte <= cat(
      tsm7_tsm_waitfortte, tsm6_tsm_waitfortte, tsm5_tsm_waitfortte, tsm4_tsm_waitfortte,
      tsm3_tsm_waitfortte, tsm2_tsm_waitfortte, tsm1_tsm_waitfortte, tsm0_tsm_waitfortte
    )
  end
end
