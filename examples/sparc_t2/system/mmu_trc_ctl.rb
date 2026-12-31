# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_trc_ctl.v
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

# design/sys/iop/spc/mmu/rtl/mmu_trc_ctl.v:35 (fixed configuration)
class MmuTrcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_trc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :htc_tsb_hit_hw1, width: 8
  input :htc_thr_valid_hw3, width: 8
  input :htc_ra2pahit_hw5, width: 8
  input :htc_ranotpax_hw5, width: 8
  input :tsm_waitfortte, width: 8
  input :htc_ep_miss_hw1, width: 8
  input :htc_rrindex_bit0, width: 8
  input :htc_rrindex_bit1, width: 8
  input :l2_ecc_err_hw1, width: 8
  input :cfg_ecc_err_m3, width: 8
  input :rr_ecc_err_hw5, width: 8
  input :l2_ecc_err_type, width: 2
  input :cfg_ecc_err_type, width: 2
  input :rr_ecc_err_type, width: 2
  input :cfg_ecc_err_index, width: 3
  input :rr_ecc_err_index, width: 3
  output :trs_rqv, width: 8
  output :trs_null_st, width: 8
  output :trs_waitrr3_st, width: 8
  output :trs_ep_err, width: 8
  output :trs_ecc_err, width: 8
  output :trs0_err_type, width: 3
  output :trs1_err_type, width: 3
  output :trs2_err_type, width: 3
  output :trs3_err_type, width: 3
  output :trs4_err_type, width: 3
  output :trs5_err_type, width: 3
  output :trs6_err_type, width: 3
  output :trs7_err_type, width: 3
  output :trs0_err_index, width: 3
  output :trs1_err_index, width: 3
  output :trs2_err_index, width: 3
  output :trs3_err_index, width: 3
  output :trs4_err_index, width: 3
  output :trs5_err_index, width: 3
  output :trs6_err_index, width: 3
  output :trs7_err_index, width: 3
  output :trs_eccerr_st, width: 8
  output :trs_eperr_st, width: 8
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :se
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :trs0_scanin
  wire :trs0_scanout
  wire :trs1_scanin
  wire :trs1_scanout
  wire :trs2_scanin
  wire :trs2_scanout
  wire :trs3_scanin
  wire :trs3_scanout
  wire :trs4_scanin
  wire :trs4_scanout
  wire :trs5_scanin
  wire :trs5_scanout
  wire :trs6_scanin
  wire :trs6_scanout
  wire :trs7_scanin
  wire :trs7_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :clkgen_l1en
  wire :trs0_tsb_hit_hw1
  wire :trs0_thr_valid_hw3
  wire :trs0_ra2pahit_hw5
  wire :trs0_ranotpax_hw5
  wire :trs0_tsm_waitfortte
  wire :trs0_ep_miss_hw1
  wire :trs0_rrindex_bit0
  wire :trs0_rrindex_bit1
  wire :trs0_l2_ecc_err_hw1
  wire :trs0_cfg_ecc_err_m3
  wire :trs0_rr_ecc_err_hw5
  wire :trs0_trs_rqv
  wire :trs0_trs_null_st
  wire :trs0_trs_waitrr3_st
  wire :trs0_trs_ecc_err
  wire :trs0_trs_ep_err
  wire :trs0_trs_err_type, width: 3
  wire :trs0_trs_err_index, width: 3
  wire :trs0_trs_eccerr_st
  wire :trs0_trs_eperr_st
  wire :trs1_tsb_hit_hw1
  wire :trs1_thr_valid_hw3
  wire :trs1_ra2pahit_hw5
  wire :trs1_ranotpax_hw5
  wire :trs1_tsm_waitfortte
  wire :trs1_ep_miss_hw1
  wire :trs1_rrindex_bit0
  wire :trs1_rrindex_bit1
  wire :trs1_l2_ecc_err_hw1
  wire :trs1_cfg_ecc_err_m3
  wire :trs1_rr_ecc_err_hw5
  wire :trs1_trs_rqv
  wire :trs1_trs_null_st
  wire :trs1_trs_waitrr3_st
  wire :trs1_trs_ecc_err
  wire :trs1_trs_ep_err
  wire :trs1_trs_err_type, width: 3
  wire :trs1_trs_err_index, width: 3
  wire :trs1_trs_eccerr_st
  wire :trs1_trs_eperr_st
  wire :trs2_tsb_hit_hw1
  wire :trs2_thr_valid_hw3
  wire :trs2_ra2pahit_hw5
  wire :trs2_ranotpax_hw5
  wire :trs2_tsm_waitfortte
  wire :trs2_ep_miss_hw1
  wire :trs2_rrindex_bit0
  wire :trs2_rrindex_bit1
  wire :trs2_l2_ecc_err_hw1
  wire :trs2_cfg_ecc_err_m3
  wire :trs2_rr_ecc_err_hw5
  wire :trs2_trs_rqv
  wire :trs2_trs_null_st
  wire :trs2_trs_waitrr3_st
  wire :trs2_trs_ecc_err
  wire :trs2_trs_ep_err
  wire :trs2_trs_err_type, width: 3
  wire :trs2_trs_err_index, width: 3
  wire :trs2_trs_eccerr_st
  wire :trs2_trs_eperr_st
  wire :trs3_tsb_hit_hw1
  wire :trs3_thr_valid_hw3
  wire :trs3_ra2pahit_hw5
  wire :trs3_ranotpax_hw5
  wire :trs3_tsm_waitfortte
  wire :trs3_ep_miss_hw1
  wire :trs3_rrindex_bit0
  wire :trs3_rrindex_bit1
  wire :trs3_l2_ecc_err_hw1
  wire :trs3_cfg_ecc_err_m3
  wire :trs3_rr_ecc_err_hw5
  wire :trs3_trs_rqv
  wire :trs3_trs_null_st
  wire :trs3_trs_waitrr3_st
  wire :trs3_trs_ecc_err
  wire :trs3_trs_ep_err
  wire :trs3_trs_err_type, width: 3
  wire :trs3_trs_err_index, width: 3
  wire :trs3_trs_eccerr_st
  wire :trs3_trs_eperr_st
  wire :trs4_tsb_hit_hw1
  wire :trs4_thr_valid_hw3
  wire :trs4_ra2pahit_hw5
  wire :trs4_ranotpax_hw5
  wire :trs4_tsm_waitfortte
  wire :trs4_ep_miss_hw1
  wire :trs4_rrindex_bit0
  wire :trs4_rrindex_bit1
  wire :trs4_l2_ecc_err_hw1
  wire :trs4_cfg_ecc_err_m3
  wire :trs4_rr_ecc_err_hw5
  wire :trs4_trs_rqv
  wire :trs4_trs_null_st
  wire :trs4_trs_waitrr3_st
  wire :trs4_trs_ecc_err
  wire :trs4_trs_ep_err
  wire :trs4_trs_err_type, width: 3
  wire :trs4_trs_err_index, width: 3
  wire :trs4_trs_eccerr_st
  wire :trs4_trs_eperr_st
  wire :trs5_tsb_hit_hw1
  wire :trs5_thr_valid_hw3
  wire :trs5_ra2pahit_hw5
  wire :trs5_ranotpax_hw5
  wire :trs5_tsm_waitfortte
  wire :trs5_ep_miss_hw1
  wire :trs5_rrindex_bit0
  wire :trs5_rrindex_bit1
  wire :trs5_l2_ecc_err_hw1
  wire :trs5_cfg_ecc_err_m3
  wire :trs5_rr_ecc_err_hw5
  wire :trs5_trs_rqv
  wire :trs5_trs_null_st
  wire :trs5_trs_waitrr3_st
  wire :trs5_trs_ecc_err
  wire :trs5_trs_ep_err
  wire :trs5_trs_err_type, width: 3
  wire :trs5_trs_err_index, width: 3
  wire :trs5_trs_eccerr_st
  wire :trs5_trs_eperr_st
  wire :trs6_tsb_hit_hw1
  wire :trs6_thr_valid_hw3
  wire :trs6_ra2pahit_hw5
  wire :trs6_ranotpax_hw5
  wire :trs6_tsm_waitfortte
  wire :trs6_ep_miss_hw1
  wire :trs6_rrindex_bit0
  wire :trs6_rrindex_bit1
  wire :trs6_l2_ecc_err_hw1
  wire :trs6_cfg_ecc_err_m3
  wire :trs6_rr_ecc_err_hw5
  wire :trs6_trs_rqv
  wire :trs6_trs_null_st
  wire :trs6_trs_waitrr3_st
  wire :trs6_trs_ecc_err
  wire :trs6_trs_ep_err
  wire :trs6_trs_err_type, width: 3
  wire :trs6_trs_err_index, width: 3
  wire :trs6_trs_eccerr_st
  wire :trs6_trs_eperr_st
  wire :trs7_tsb_hit_hw1
  wire :trs7_thr_valid_hw3
  wire :trs7_ra2pahit_hw5
  wire :trs7_ranotpax_hw5
  wire :trs7_tsm_waitfortte
  wire :trs7_ep_miss_hw1
  wire :trs7_rrindex_bit0
  wire :trs7_rrindex_bit1
  wire :trs7_l2_ecc_err_hw1
  wire :trs7_cfg_ecc_err_m3
  wire :trs7_rr_ecc_err_hw5
  wire :trs7_trs_rqv
  wire :trs7_trs_null_st
  wire :trs7_trs_waitrr3_st
  wire :trs7_trs_ecc_err
  wire :trs7_trs_ep_err
  wire :trs7_trs_err_type, width: 3
  wire :trs7_trs_err_index, width: 3
  wire :trs7_trs_eccerr_st
  wire :trs7_trs_eperr_st

  instance :clkgen, MmuTrcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :trs0, MmuTrsCtl
  port :l1clk => [:trs0, :l1clk]
  port :trs0_scanin => [:trs0, :scan_in]
  port :spc_aclk => [:trs0, :spc_aclk]
  port :spc_bclk => [:trs0, :spc_bclk]
  port :trs0_tsb_hit_hw1 => [:trs0, :tsb_hit_hw1]
  port :trs0_thr_valid_hw3 => [:trs0, :thr_valid_hw3]
  port :trs0_ra2pahit_hw5 => [:trs0, :ra2pahit_hw5]
  port :trs0_ranotpax_hw5 => [:trs0, :ranotpax_hw5]
  port :trs0_tsm_waitfortte => [:trs0, :tsm_waitfortte]
  port :trs0_ep_miss_hw1 => [:trs0, :ep_miss_hw1]
  port :trs0_rrindex_bit0 => [:trs0, :rrindex_bit0]
  port :trs0_rrindex_bit1 => [:trs0, :rrindex_bit1]
  port :trs0_l2_ecc_err_hw1 => [:trs0, :l2_ecc_err_hw1]
  port :trs0_cfg_ecc_err_m3 => [:trs0, :cfg_ecc_err_m3]
  port :trs0_rr_ecc_err_hw5 => [:trs0, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs0, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs0, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs0, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs0, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs0, :rr_ecc_err_index]
  port [:trs0, :trs_rqv] => :trs0_trs_rqv
  port [:trs0, :trs_null_st] => :trs0_trs_null_st
  port [:trs0, :trs_waitrr3_st] => :trs0_trs_waitrr3_st
  port [:trs0, :trs_ecc_err] => :trs0_trs_ecc_err
  port [:trs0, :trs_ep_err] => :trs0_trs_ep_err
  port [:trs0, :trs_err_type] => :trs0_trs_err_type
  port [:trs0, :trs_err_index] => :trs0_trs_err_index
  port [:trs0, :trs_eccerr_st] => :trs0_trs_eccerr_st
  port [:trs0, :trs_eperr_st] => :trs0_trs_eperr_st
  port [:trs0, :scan_out] => :trs0_scanout

  instance :trs1, MmuTrsCtl
  port :l1clk => [:trs1, :l1clk]
  port :trs1_scanin => [:trs1, :scan_in]
  port :spc_aclk => [:trs1, :spc_aclk]
  port :spc_bclk => [:trs1, :spc_bclk]
  port :trs1_tsb_hit_hw1 => [:trs1, :tsb_hit_hw1]
  port :trs1_thr_valid_hw3 => [:trs1, :thr_valid_hw3]
  port :trs1_ra2pahit_hw5 => [:trs1, :ra2pahit_hw5]
  port :trs1_ranotpax_hw5 => [:trs1, :ranotpax_hw5]
  port :trs1_tsm_waitfortte => [:trs1, :tsm_waitfortte]
  port :trs1_ep_miss_hw1 => [:trs1, :ep_miss_hw1]
  port :trs1_rrindex_bit0 => [:trs1, :rrindex_bit0]
  port :trs1_rrindex_bit1 => [:trs1, :rrindex_bit1]
  port :trs1_l2_ecc_err_hw1 => [:trs1, :l2_ecc_err_hw1]
  port :trs1_cfg_ecc_err_m3 => [:trs1, :cfg_ecc_err_m3]
  port :trs1_rr_ecc_err_hw5 => [:trs1, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs1, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs1, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs1, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs1, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs1, :rr_ecc_err_index]
  port [:trs1, :trs_rqv] => :trs1_trs_rqv
  port [:trs1, :trs_null_st] => :trs1_trs_null_st
  port [:trs1, :trs_waitrr3_st] => :trs1_trs_waitrr3_st
  port [:trs1, :trs_ecc_err] => :trs1_trs_ecc_err
  port [:trs1, :trs_ep_err] => :trs1_trs_ep_err
  port [:trs1, :trs_err_type] => :trs1_trs_err_type
  port [:trs1, :trs_err_index] => :trs1_trs_err_index
  port [:trs1, :trs_eccerr_st] => :trs1_trs_eccerr_st
  port [:trs1, :trs_eperr_st] => :trs1_trs_eperr_st
  port [:trs1, :scan_out] => :trs1_scanout

  instance :trs2, MmuTrsCtl
  port :l1clk => [:trs2, :l1clk]
  port :trs2_scanin => [:trs2, :scan_in]
  port :spc_aclk => [:trs2, :spc_aclk]
  port :spc_bclk => [:trs2, :spc_bclk]
  port :trs2_tsb_hit_hw1 => [:trs2, :tsb_hit_hw1]
  port :trs2_thr_valid_hw3 => [:trs2, :thr_valid_hw3]
  port :trs2_ra2pahit_hw5 => [:trs2, :ra2pahit_hw5]
  port :trs2_ranotpax_hw5 => [:trs2, :ranotpax_hw5]
  port :trs2_tsm_waitfortte => [:trs2, :tsm_waitfortte]
  port :trs2_ep_miss_hw1 => [:trs2, :ep_miss_hw1]
  port :trs2_rrindex_bit0 => [:trs2, :rrindex_bit0]
  port :trs2_rrindex_bit1 => [:trs2, :rrindex_bit1]
  port :trs2_l2_ecc_err_hw1 => [:trs2, :l2_ecc_err_hw1]
  port :trs2_cfg_ecc_err_m3 => [:trs2, :cfg_ecc_err_m3]
  port :trs2_rr_ecc_err_hw5 => [:trs2, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs2, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs2, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs2, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs2, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs2, :rr_ecc_err_index]
  port [:trs2, :trs_rqv] => :trs2_trs_rqv
  port [:trs2, :trs_null_st] => :trs2_trs_null_st
  port [:trs2, :trs_waitrr3_st] => :trs2_trs_waitrr3_st
  port [:trs2, :trs_ecc_err] => :trs2_trs_ecc_err
  port [:trs2, :trs_ep_err] => :trs2_trs_ep_err
  port [:trs2, :trs_err_type] => :trs2_trs_err_type
  port [:trs2, :trs_err_index] => :trs2_trs_err_index
  port [:trs2, :trs_eccerr_st] => :trs2_trs_eccerr_st
  port [:trs2, :trs_eperr_st] => :trs2_trs_eperr_st
  port [:trs2, :scan_out] => :trs2_scanout

  instance :trs3, MmuTrsCtl
  port :l1clk => [:trs3, :l1clk]
  port :trs3_scanin => [:trs3, :scan_in]
  port :spc_aclk => [:trs3, :spc_aclk]
  port :spc_bclk => [:trs3, :spc_bclk]
  port :trs3_tsb_hit_hw1 => [:trs3, :tsb_hit_hw1]
  port :trs3_thr_valid_hw3 => [:trs3, :thr_valid_hw3]
  port :trs3_ra2pahit_hw5 => [:trs3, :ra2pahit_hw5]
  port :trs3_ranotpax_hw5 => [:trs3, :ranotpax_hw5]
  port :trs3_tsm_waitfortte => [:trs3, :tsm_waitfortte]
  port :trs3_ep_miss_hw1 => [:trs3, :ep_miss_hw1]
  port :trs3_rrindex_bit0 => [:trs3, :rrindex_bit0]
  port :trs3_rrindex_bit1 => [:trs3, :rrindex_bit1]
  port :trs3_l2_ecc_err_hw1 => [:trs3, :l2_ecc_err_hw1]
  port :trs3_cfg_ecc_err_m3 => [:trs3, :cfg_ecc_err_m3]
  port :trs3_rr_ecc_err_hw5 => [:trs3, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs3, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs3, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs3, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs3, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs3, :rr_ecc_err_index]
  port [:trs3, :trs_rqv] => :trs3_trs_rqv
  port [:trs3, :trs_null_st] => :trs3_trs_null_st
  port [:trs3, :trs_waitrr3_st] => :trs3_trs_waitrr3_st
  port [:trs3, :trs_ecc_err] => :trs3_trs_ecc_err
  port [:trs3, :trs_ep_err] => :trs3_trs_ep_err
  port [:trs3, :trs_err_type] => :trs3_trs_err_type
  port [:trs3, :trs_err_index] => :trs3_trs_err_index
  port [:trs3, :trs_eccerr_st] => :trs3_trs_eccerr_st
  port [:trs3, :trs_eperr_st] => :trs3_trs_eperr_st
  port [:trs3, :scan_out] => :trs3_scanout

  instance :trs4, MmuTrsCtl
  port :l1clk => [:trs4, :l1clk]
  port :trs4_scanin => [:trs4, :scan_in]
  port :spc_aclk => [:trs4, :spc_aclk]
  port :spc_bclk => [:trs4, :spc_bclk]
  port :trs4_tsb_hit_hw1 => [:trs4, :tsb_hit_hw1]
  port :trs4_thr_valid_hw3 => [:trs4, :thr_valid_hw3]
  port :trs4_ra2pahit_hw5 => [:trs4, :ra2pahit_hw5]
  port :trs4_ranotpax_hw5 => [:trs4, :ranotpax_hw5]
  port :trs4_tsm_waitfortte => [:trs4, :tsm_waitfortte]
  port :trs4_ep_miss_hw1 => [:trs4, :ep_miss_hw1]
  port :trs4_rrindex_bit0 => [:trs4, :rrindex_bit0]
  port :trs4_rrindex_bit1 => [:trs4, :rrindex_bit1]
  port :trs4_l2_ecc_err_hw1 => [:trs4, :l2_ecc_err_hw1]
  port :trs4_cfg_ecc_err_m3 => [:trs4, :cfg_ecc_err_m3]
  port :trs4_rr_ecc_err_hw5 => [:trs4, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs4, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs4, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs4, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs4, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs4, :rr_ecc_err_index]
  port [:trs4, :trs_rqv] => :trs4_trs_rqv
  port [:trs4, :trs_null_st] => :trs4_trs_null_st
  port [:trs4, :trs_waitrr3_st] => :trs4_trs_waitrr3_st
  port [:trs4, :trs_ecc_err] => :trs4_trs_ecc_err
  port [:trs4, :trs_ep_err] => :trs4_trs_ep_err
  port [:trs4, :trs_err_type] => :trs4_trs_err_type
  port [:trs4, :trs_err_index] => :trs4_trs_err_index
  port [:trs4, :trs_eccerr_st] => :trs4_trs_eccerr_st
  port [:trs4, :trs_eperr_st] => :trs4_trs_eperr_st
  port [:trs4, :scan_out] => :trs4_scanout

  instance :trs5, MmuTrsCtl
  port :l1clk => [:trs5, :l1clk]
  port :trs5_scanin => [:trs5, :scan_in]
  port :spc_aclk => [:trs5, :spc_aclk]
  port :spc_bclk => [:trs5, :spc_bclk]
  port :trs5_tsb_hit_hw1 => [:trs5, :tsb_hit_hw1]
  port :trs5_thr_valid_hw3 => [:trs5, :thr_valid_hw3]
  port :trs5_ra2pahit_hw5 => [:trs5, :ra2pahit_hw5]
  port :trs5_ranotpax_hw5 => [:trs5, :ranotpax_hw5]
  port :trs5_tsm_waitfortte => [:trs5, :tsm_waitfortte]
  port :trs5_ep_miss_hw1 => [:trs5, :ep_miss_hw1]
  port :trs5_rrindex_bit0 => [:trs5, :rrindex_bit0]
  port :trs5_rrindex_bit1 => [:trs5, :rrindex_bit1]
  port :trs5_l2_ecc_err_hw1 => [:trs5, :l2_ecc_err_hw1]
  port :trs5_cfg_ecc_err_m3 => [:trs5, :cfg_ecc_err_m3]
  port :trs5_rr_ecc_err_hw5 => [:trs5, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs5, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs5, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs5, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs5, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs5, :rr_ecc_err_index]
  port [:trs5, :trs_rqv] => :trs5_trs_rqv
  port [:trs5, :trs_null_st] => :trs5_trs_null_st
  port [:trs5, :trs_waitrr3_st] => :trs5_trs_waitrr3_st
  port [:trs5, :trs_ecc_err] => :trs5_trs_ecc_err
  port [:trs5, :trs_ep_err] => :trs5_trs_ep_err
  port [:trs5, :trs_err_type] => :trs5_trs_err_type
  port [:trs5, :trs_err_index] => :trs5_trs_err_index
  port [:trs5, :trs_eccerr_st] => :trs5_trs_eccerr_st
  port [:trs5, :trs_eperr_st] => :trs5_trs_eperr_st
  port [:trs5, :scan_out] => :trs5_scanout

  instance :trs6, MmuTrsCtl
  port :l1clk => [:trs6, :l1clk]
  port :trs6_scanin => [:trs6, :scan_in]
  port :spc_aclk => [:trs6, :spc_aclk]
  port :spc_bclk => [:trs6, :spc_bclk]
  port :trs6_tsb_hit_hw1 => [:trs6, :tsb_hit_hw1]
  port :trs6_thr_valid_hw3 => [:trs6, :thr_valid_hw3]
  port :trs6_ra2pahit_hw5 => [:trs6, :ra2pahit_hw5]
  port :trs6_ranotpax_hw5 => [:trs6, :ranotpax_hw5]
  port :trs6_tsm_waitfortte => [:trs6, :tsm_waitfortte]
  port :trs6_ep_miss_hw1 => [:trs6, :ep_miss_hw1]
  port :trs6_rrindex_bit0 => [:trs6, :rrindex_bit0]
  port :trs6_rrindex_bit1 => [:trs6, :rrindex_bit1]
  port :trs6_l2_ecc_err_hw1 => [:trs6, :l2_ecc_err_hw1]
  port :trs6_cfg_ecc_err_m3 => [:trs6, :cfg_ecc_err_m3]
  port :trs6_rr_ecc_err_hw5 => [:trs6, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs6, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs6, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs6, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs6, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs6, :rr_ecc_err_index]
  port [:trs6, :trs_rqv] => :trs6_trs_rqv
  port [:trs6, :trs_null_st] => :trs6_trs_null_st
  port [:trs6, :trs_waitrr3_st] => :trs6_trs_waitrr3_st
  port [:trs6, :trs_ecc_err] => :trs6_trs_ecc_err
  port [:trs6, :trs_ep_err] => :trs6_trs_ep_err
  port [:trs6, :trs_err_type] => :trs6_trs_err_type
  port [:trs6, :trs_err_index] => :trs6_trs_err_index
  port [:trs6, :trs_eccerr_st] => :trs6_trs_eccerr_st
  port [:trs6, :trs_eperr_st] => :trs6_trs_eperr_st
  port [:trs6, :scan_out] => :trs6_scanout

  instance :trs7, MmuTrsCtl
  port :l1clk => [:trs7, :l1clk]
  port :trs7_scanin => [:trs7, :scan_in]
  port :spc_aclk => [:trs7, :spc_aclk]
  port :spc_bclk => [:trs7, :spc_bclk]
  port :trs7_tsb_hit_hw1 => [:trs7, :tsb_hit_hw1]
  port :trs7_thr_valid_hw3 => [:trs7, :thr_valid_hw3]
  port :trs7_ra2pahit_hw5 => [:trs7, :ra2pahit_hw5]
  port :trs7_ranotpax_hw5 => [:trs7, :ranotpax_hw5]
  port :trs7_tsm_waitfortte => [:trs7, :tsm_waitfortte]
  port :trs7_ep_miss_hw1 => [:trs7, :ep_miss_hw1]
  port :trs7_rrindex_bit0 => [:trs7, :rrindex_bit0]
  port :trs7_rrindex_bit1 => [:trs7, :rrindex_bit1]
  port :trs7_l2_ecc_err_hw1 => [:trs7, :l2_ecc_err_hw1]
  port :trs7_cfg_ecc_err_m3 => [:trs7, :cfg_ecc_err_m3]
  port :trs7_rr_ecc_err_hw5 => [:trs7, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trs7, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trs7, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trs7, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trs7, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trs7, :rr_ecc_err_index]
  port [:trs7, :trs_rqv] => :trs7_trs_rqv
  port [:trs7, :trs_null_st] => :trs7_trs_null_st
  port [:trs7, :trs_waitrr3_st] => :trs7_trs_waitrr3_st
  port [:trs7, :trs_ecc_err] => :trs7_trs_ecc_err
  port [:trs7, :trs_ep_err] => :trs7_trs_ep_err
  port [:trs7, :trs_err_type] => :trs7_trs_err_type
  port [:trs7, :trs_err_index] => :trs7_trs_err_index
  port [:trs7, :trs_eccerr_st] => :trs7_trs_eccerr_st
  port [:trs7, :trs_eperr_st] => :trs7_trs_eperr_st
  port [:trs7, :scan_out] => :trs7_scanout

  instance :spares, MmuTrcCtlSpareCtlMacroNum2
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
    trs0_scanin <= scan_in
    trs1_scanin <= trs0_scanout
    trs2_scanin <= trs1_scanout
    trs3_scanin <= trs2_scanout
    trs4_scanin <= trs3_scanout
    trs5_scanin <= trs4_scanout
    trs6_scanin <= trs5_scanout
    trs7_scanin <= trs6_scanout
    spares_scanin <= trs7_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    trs0_tsb_hit_hw1 <= htc_tsb_hit_hw1[0]
    trs0_thr_valid_hw3 <= htc_thr_valid_hw3[0]
    trs0_ra2pahit_hw5 <= htc_ra2pahit_hw5[0]
    trs0_ranotpax_hw5 <= htc_ranotpax_hw5[0]
    trs0_tsm_waitfortte <= tsm_waitfortte[0]
    trs0_ep_miss_hw1 <= htc_ep_miss_hw1[0]
    trs0_rrindex_bit0 <= htc_rrindex_bit0[0]
    trs0_rrindex_bit1 <= htc_rrindex_bit1[0]
    trs0_l2_ecc_err_hw1 <= l2_ecc_err_hw1[0]
    trs0_cfg_ecc_err_m3 <= cfg_ecc_err_m3[0]
    trs0_rr_ecc_err_hw5 <= rr_ecc_err_hw5[0]
    trs0_err_type <= trs0_trs_err_type
    trs0_err_index <= trs0_trs_err_index
    trs1_tsb_hit_hw1 <= htc_tsb_hit_hw1[1]
    trs1_thr_valid_hw3 <= htc_thr_valid_hw3[1]
    trs1_ra2pahit_hw5 <= htc_ra2pahit_hw5[1]
    trs1_ranotpax_hw5 <= htc_ranotpax_hw5[1]
    trs1_tsm_waitfortte <= tsm_waitfortte[1]
    trs1_ep_miss_hw1 <= htc_ep_miss_hw1[1]
    trs1_rrindex_bit0 <= htc_rrindex_bit0[1]
    trs1_rrindex_bit1 <= htc_rrindex_bit1[1]
    trs1_l2_ecc_err_hw1 <= l2_ecc_err_hw1[1]
    trs1_cfg_ecc_err_m3 <= cfg_ecc_err_m3[1]
    trs1_rr_ecc_err_hw5 <= rr_ecc_err_hw5[1]
    trs1_err_type <= trs1_trs_err_type
    trs1_err_index <= trs1_trs_err_index
    trs2_tsb_hit_hw1 <= htc_tsb_hit_hw1[2]
    trs2_thr_valid_hw3 <= htc_thr_valid_hw3[2]
    trs2_ra2pahit_hw5 <= htc_ra2pahit_hw5[2]
    trs2_ranotpax_hw5 <= htc_ranotpax_hw5[2]
    trs2_tsm_waitfortte <= tsm_waitfortte[2]
    trs2_ep_miss_hw1 <= htc_ep_miss_hw1[2]
    trs2_rrindex_bit0 <= htc_rrindex_bit0[2]
    trs2_rrindex_bit1 <= htc_rrindex_bit1[2]
    trs2_l2_ecc_err_hw1 <= l2_ecc_err_hw1[2]
    trs2_cfg_ecc_err_m3 <= cfg_ecc_err_m3[2]
    trs2_rr_ecc_err_hw5 <= rr_ecc_err_hw5[2]
    trs2_err_type <= trs2_trs_err_type
    trs2_err_index <= trs2_trs_err_index
    trs3_tsb_hit_hw1 <= htc_tsb_hit_hw1[3]
    trs3_thr_valid_hw3 <= htc_thr_valid_hw3[3]
    trs3_ra2pahit_hw5 <= htc_ra2pahit_hw5[3]
    trs3_ranotpax_hw5 <= htc_ranotpax_hw5[3]
    trs3_tsm_waitfortte <= tsm_waitfortte[3]
    trs3_ep_miss_hw1 <= htc_ep_miss_hw1[3]
    trs3_rrindex_bit0 <= htc_rrindex_bit0[3]
    trs3_rrindex_bit1 <= htc_rrindex_bit1[3]
    trs3_l2_ecc_err_hw1 <= l2_ecc_err_hw1[3]
    trs3_cfg_ecc_err_m3 <= cfg_ecc_err_m3[3]
    trs3_rr_ecc_err_hw5 <= rr_ecc_err_hw5[3]
    trs3_err_type <= trs3_trs_err_type
    trs3_err_index <= trs3_trs_err_index
    trs4_tsb_hit_hw1 <= htc_tsb_hit_hw1[4]
    trs4_thr_valid_hw3 <= htc_thr_valid_hw3[4]
    trs4_ra2pahit_hw5 <= htc_ra2pahit_hw5[4]
    trs4_ranotpax_hw5 <= htc_ranotpax_hw5[4]
    trs4_tsm_waitfortte <= tsm_waitfortte[4]
    trs4_ep_miss_hw1 <= htc_ep_miss_hw1[4]
    trs4_rrindex_bit0 <= htc_rrindex_bit0[4]
    trs4_rrindex_bit1 <= htc_rrindex_bit1[4]
    trs4_l2_ecc_err_hw1 <= l2_ecc_err_hw1[4]
    trs4_cfg_ecc_err_m3 <= cfg_ecc_err_m3[4]
    trs4_rr_ecc_err_hw5 <= rr_ecc_err_hw5[4]
    trs4_err_type <= trs4_trs_err_type
    trs4_err_index <= trs4_trs_err_index
    trs5_tsb_hit_hw1 <= htc_tsb_hit_hw1[5]
    trs5_thr_valid_hw3 <= htc_thr_valid_hw3[5]
    trs5_ra2pahit_hw5 <= htc_ra2pahit_hw5[5]
    trs5_ranotpax_hw5 <= htc_ranotpax_hw5[5]
    trs5_tsm_waitfortte <= tsm_waitfortte[5]
    trs5_ep_miss_hw1 <= htc_ep_miss_hw1[5]
    trs5_rrindex_bit0 <= htc_rrindex_bit0[5]
    trs5_rrindex_bit1 <= htc_rrindex_bit1[5]
    trs5_l2_ecc_err_hw1 <= l2_ecc_err_hw1[5]
    trs5_cfg_ecc_err_m3 <= cfg_ecc_err_m3[5]
    trs5_rr_ecc_err_hw5 <= rr_ecc_err_hw5[5]
    trs5_err_type <= trs5_trs_err_type
    trs5_err_index <= trs5_trs_err_index
    trs6_tsb_hit_hw1 <= htc_tsb_hit_hw1[6]
    trs6_thr_valid_hw3 <= htc_thr_valid_hw3[6]
    trs6_ra2pahit_hw5 <= htc_ra2pahit_hw5[6]
    trs6_ranotpax_hw5 <= htc_ranotpax_hw5[6]
    trs6_tsm_waitfortte <= tsm_waitfortte[6]
    trs6_ep_miss_hw1 <= htc_ep_miss_hw1[6]
    trs6_rrindex_bit0 <= htc_rrindex_bit0[6]
    trs6_rrindex_bit1 <= htc_rrindex_bit1[6]
    trs6_l2_ecc_err_hw1 <= l2_ecc_err_hw1[6]
    trs6_cfg_ecc_err_m3 <= cfg_ecc_err_m3[6]
    trs6_rr_ecc_err_hw5 <= rr_ecc_err_hw5[6]
    trs6_err_type <= trs6_trs_err_type
    trs6_err_index <= trs6_trs_err_index
    trs7_tsb_hit_hw1 <= htc_tsb_hit_hw1[7]
    trs7_thr_valid_hw3 <= htc_thr_valid_hw3[7]
    trs7_ra2pahit_hw5 <= htc_ra2pahit_hw5[7]
    trs7_ranotpax_hw5 <= htc_ranotpax_hw5[7]
    trs7_tsm_waitfortte <= tsm_waitfortte[7]
    trs7_ep_miss_hw1 <= htc_ep_miss_hw1[7]
    trs7_rrindex_bit0 <= htc_rrindex_bit0[7]
    trs7_rrindex_bit1 <= htc_rrindex_bit1[7]
    trs7_l2_ecc_err_hw1 <= l2_ecc_err_hw1[7]
    trs7_cfg_ecc_err_m3 <= cfg_ecc_err_m3[7]
    trs7_rr_ecc_err_hw5 <= rr_ecc_err_hw5[7]
    trs7_err_type <= trs7_trs_err_type
    trs7_err_index <= trs7_trs_err_index
    trs_rqv <= cat(
      trs7_trs_rqv, trs6_trs_rqv, trs5_trs_rqv, trs4_trs_rqv, trs3_trs_rqv, trs2_trs_rqv,
      trs1_trs_rqv, trs0_trs_rqv
    )
    trs_null_st <= cat(
      trs7_trs_null_st, trs6_trs_null_st, trs5_trs_null_st, trs4_trs_null_st, trs3_trs_null_st,
      trs2_trs_null_st, trs1_trs_null_st, trs0_trs_null_st
    )
    trs_waitrr3_st <= cat(
      trs7_trs_waitrr3_st, trs6_trs_waitrr3_st, trs5_trs_waitrr3_st, trs4_trs_waitrr3_st,
      trs3_trs_waitrr3_st, trs2_trs_waitrr3_st, trs1_trs_waitrr3_st, trs0_trs_waitrr3_st
    )
    trs_ecc_err <= cat(
      trs7_trs_ecc_err, trs6_trs_ecc_err, trs5_trs_ecc_err, trs4_trs_ecc_err, trs3_trs_ecc_err,
      trs2_trs_ecc_err, trs1_trs_ecc_err, trs0_trs_ecc_err
    )
    trs_ep_err <= cat(
      trs7_trs_ep_err, trs6_trs_ep_err, trs5_trs_ep_err, trs4_trs_ep_err, trs3_trs_ep_err,
      trs2_trs_ep_err, trs1_trs_ep_err, trs0_trs_ep_err
    )
    trs_eccerr_st <= cat(
      trs7_trs_eccerr_st, trs6_trs_eccerr_st, trs5_trs_eccerr_st, trs4_trs_eccerr_st,
      trs3_trs_eccerr_st, trs2_trs_eccerr_st, trs1_trs_eccerr_st, trs0_trs_eccerr_st
    )
    trs_eperr_st <= cat(
      trs7_trs_eperr_st, trs6_trs_eperr_st, trs5_trs_eperr_st, trs4_trs_eperr_st, trs3_trs_eperr_st,
      trs2_trs_eperr_st, trs1_trs_eperr_st, trs0_trs_eperr_st
    )
  end
end
