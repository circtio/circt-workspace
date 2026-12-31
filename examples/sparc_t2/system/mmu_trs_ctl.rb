# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_trs_ctl.v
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

# design/sys/iop/spc/mmu/rtl/mmu_trs_ctl.v:35 (fixed configuration)
class MmuTrsCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_trs_ctl"
  end

  input :l1clk
  input :scan_in
  input :spc_aclk
  input :spc_bclk
  input :tsb_hit_hw1
  input :thr_valid_hw3
  input :ra2pahit_hw5
  input :ranotpax_hw5
  input :tsm_waitfortte
  input :ep_miss_hw1
  input :rrindex_bit0
  input :rrindex_bit1
  input :l2_ecc_err_hw1
  input :cfg_ecc_err_m3
  input :rr_ecc_err_hw5
  input :l2_ecc_err_type, width: 2
  input :cfg_ecc_err_type, width: 2
  input :rr_ecc_err_type, width: 2
  input :cfg_ecc_err_index, width: 3
  input :rr_ecc_err_index, width: 3
  output :trs_rqv
  output :trs_null_st
  output :trs_waitrr3_st
  output :trs_ecc_err
  output :trs_ep_err
  output :trs_err_type, width: 3
  output :trs_err_index, width: 3
  output :trs_eccerr_st
  output :trs_eperr_st
  output :scan_out

  wire :siclk
  wire :soclk
  wire :rrindex, width: 2
  wire :goto_null_state
  wire :null_state
  wire :ignorette_state
  wire :eperr_state
  wire :eccerr_state
  wire :next_null_state
  wire :next_null_state_
  wire :null_state_
  wire :null_state_reg_scanin
  wire :null_state_reg_scanout
  wire :goto_validreq_state
  wire :validreq_state
  wire :next_validreq_state
  wire :validreq_state_reg_scanin
  wire :validreq_state_reg_scanout
  wire :goto_waitrr2_state
  wire :next_waitrr2_state
  wire :waitrr2_state_reg_scanin
  wire :waitrr2_state_reg_scanout
  wire :waitrr2_state
  wire :goto_waitrr3_state
  wire :next_waitrr3_state
  wire :waitrr3_state_reg_scanin
  wire :waitrr3_state_reg_scanout
  wire :waitrr3_state
  wire :goto_ignorette_state
  wire :next_ignorette_state
  wire :ignorette_state_reg_scanin
  wire :ignorette_state_reg_scanout
  wire :goto_eperr_state
  wire :next_eperr_state
  wire :eperr_state_reg_scanin
  wire :eperr_state_reg_scanout
  wire :goto_eccerr_state
  wire :next_eccerr_state
  wire :eccerr_state_reg_scanin
  wire :eccerr_state_reg_scanout
  wire :take_l2_err
  wire :take_cfg_err
  wire :take_rr_err
  wire :err_type, width: 3
  wire :err_type_en
  wire :err_type_in, width: 3
  wire :new_err_index, width: 3
  wire :err_index_in, width: 3
  wire :err_type_reg_scanin
  wire :err_type_reg_scanout
  wire :err_index_reg_scanin
  wire :err_index_reg_scanout
  wire :vss
  wire :vdd
  wire :err_type_reg_dout, width: 3
  wire :err_index_reg_dout, width: 3
  wire :err_type_1_0, width: 2
  wire :err_type_2_2

  instance :null_state_reg, MmuTrsCtlMsffCtlMacroWidth1
  port :next_null_state_ => [:null_state_reg, :din]
  port :l1clk => [:null_state_reg, :l1clk]
  port :null_state_reg_scanin => [:null_state_reg, :scan_in]
  port :siclk => [:null_state_reg, :siclk]
  port :soclk => [:null_state_reg, :soclk]
  port [:null_state_reg, :dout] => :null_state_
  port [:null_state_reg, :scan_out] => :null_state_reg_scanout

  instance :validreq_state_reg, MmuTrsCtlMsffCtlMacroWidth1
  port :next_validreq_state => [:validreq_state_reg, :din]
  port :l1clk => [:validreq_state_reg, :l1clk]
  port :validreq_state_reg_scanin => [:validreq_state_reg, :scan_in]
  port :siclk => [:validreq_state_reg, :siclk]
  port :soclk => [:validreq_state_reg, :soclk]
  port [:validreq_state_reg, :dout] => :validreq_state
  port [:validreq_state_reg, :scan_out] => :validreq_state_reg_scanout

  instance :waitrr2_state_reg, MmuTrsCtlMsffCtlMacroWidth1
  port :next_waitrr2_state => [:waitrr2_state_reg, :din]
  port :l1clk => [:waitrr2_state_reg, :l1clk]
  port :waitrr2_state_reg_scanin => [:waitrr2_state_reg, :scan_in]
  port :siclk => [:waitrr2_state_reg, :siclk]
  port :soclk => [:waitrr2_state_reg, :soclk]
  port [:waitrr2_state_reg, :dout] => :waitrr2_state
  port [:waitrr2_state_reg, :scan_out] => :waitrr2_state_reg_scanout

  instance :waitrr3_state_reg, MmuTrsCtlMsffCtlMacroWidth1
  port :next_waitrr3_state => [:waitrr3_state_reg, :din]
  port :l1clk => [:waitrr3_state_reg, :l1clk]
  port :waitrr3_state_reg_scanin => [:waitrr3_state_reg, :scan_in]
  port :siclk => [:waitrr3_state_reg, :siclk]
  port :soclk => [:waitrr3_state_reg, :soclk]
  port [:waitrr3_state_reg, :dout] => :waitrr3_state
  port [:waitrr3_state_reg, :scan_out] => :waitrr3_state_reg_scanout

  instance :ignorette_state_reg, MmuTrsCtlMsffCtlMacroWidth1
  port :next_ignorette_state => [:ignorette_state_reg, :din]
  port :l1clk => [:ignorette_state_reg, :l1clk]
  port :ignorette_state_reg_scanin => [:ignorette_state_reg, :scan_in]
  port :siclk => [:ignorette_state_reg, :siclk]
  port :soclk => [:ignorette_state_reg, :soclk]
  port [:ignorette_state_reg, :dout] => :ignorette_state
  port [:ignorette_state_reg, :scan_out] => :ignorette_state_reg_scanout

  instance :eperr_state_reg, MmuTrsCtlMsffCtlMacroWidth1
  port :next_eperr_state => [:eperr_state_reg, :din]
  port :l1clk => [:eperr_state_reg, :l1clk]
  port :eperr_state_reg_scanin => [:eperr_state_reg, :scan_in]
  port :siclk => [:eperr_state_reg, :siclk]
  port :soclk => [:eperr_state_reg, :soclk]
  port [:eperr_state_reg, :dout] => :eperr_state
  port [:eperr_state_reg, :scan_out] => :eperr_state_reg_scanout

  instance :eccerr_state_reg, MmuTrsCtlMsffCtlMacroWidth1
  port :next_eccerr_state => [:eccerr_state_reg, :din]
  port :l1clk => [:eccerr_state_reg, :l1clk]
  port :eccerr_state_reg_scanin => [:eccerr_state_reg, :scan_in]
  port :siclk => [:eccerr_state_reg, :siclk]
  port :soclk => [:eccerr_state_reg, :soclk]
  port [:eccerr_state_reg, :dout] => :eccerr_state
  port [:eccerr_state_reg, :scan_out] => :eccerr_state_reg_scanout

  instance :err_type_reg, MmuTrsCtlMsffCtlMacroWidth3
  port :err_type_in => [:err_type_reg, :din]
  port :l1clk => [:err_type_reg, :l1clk]
  port :err_type_reg_scanin => [:err_type_reg, :scan_in]
  port :siclk => [:err_type_reg, :siclk]
  port :soclk => [:err_type_reg, :soclk]
  port [:err_type_reg, :dout] => :err_type_reg_dout
  port [:err_type_reg, :scan_out] => :err_type_reg_scanout

  instance :err_index_reg, MmuTrsCtlMsffCtlMacroWidth3
  port :err_index_in => [:err_index_reg, :din]
  port :l1clk => [:err_index_reg, :l1clk]
  port :err_index_reg_scanin => [:err_index_reg, :scan_in]
  port :siclk => [:err_index_reg, :siclk]
  port :soclk => [:err_index_reg, :soclk]
  port [:err_index_reg, :dout] => :err_index_reg_dout
  port [:err_index_reg, :scan_out] => :err_index_reg_scanout

  behavior do
    siclk <= spc_aclk
    soclk <= spc_bclk
    rrindex <= cat(rrindex_bit1, rrindex_bit0)
    _goto_null_state_1 = (((((null_state & (~tsb_hit_hw1)) & (~l2_ecc_err_hw1)) & (~cfg_ecc_err_m3)) & (~ep_miss_hw1)) | (ignorette_state & (~tsm_waitfortte)))
    goto_null_state <= ((_goto_null_state_1 | (eperr_state & (~tsm_waitfortte))) | (eccerr_state & (~tsm_waitfortte)))
    next_null_state <= goto_null_state
    next_null_state_ <= (~next_null_state)
    null_state <= (~null_state_)
    _goto_validreq_state_2 = ((((validreq_state & (~ra2pahit_hw5)) & (~ranotpax_hw5)) & (~rr_ecc_err_hw5)) & (~((rrindex[1] & rrindex[0]) & thr_valid_hw3)))
    goto_validreq_state <= (((null_state & tsb_hit_hw1) & (~cfg_ecc_err_m3)) | _goto_validreq_state_2)
    next_validreq_state <= goto_validreq_state
    _goto_waitrr2_state_3 = (((((validreq_state & (~ra2pahit_hw5)) & (~ranotpax_hw5)) & rrindex[1]) & rrindex[0]) & thr_valid_hw3)
    goto_waitrr2_state <= (_goto_waitrr2_state_3 & (~rr_ecc_err_hw5))
    next_waitrr2_state <= goto_waitrr2_state
    goto_waitrr3_state <= (((waitrr2_state & (~ra2pahit_hw5)) & (~ranotpax_hw5)) & (~rr_ecc_err_hw5))
    next_waitrr3_state <= goto_waitrr3_state
    _goto_ignorette_state_4 = ((((validreq_state | waitrr2_state) & (ra2pahit_hw5 | ranotpax_hw5)) & (~rr_ecc_err_hw5)) | (waitrr3_state & (~rr_ecc_err_hw5)))
    goto_ignorette_state <= (_goto_ignorette_state_4 | (ignorette_state & tsm_waitfortte))
    next_ignorette_state <= goto_ignorette_state
    goto_eperr_state <= (((null_state & ep_miss_hw1) & (~cfg_ecc_err_m3)) | (eperr_state & tsm_waitfortte))
    next_eperr_state <= goto_eperr_state
    _goto_eccerr_state_5 = ((null_state & (l2_ecc_err_hw1 | cfg_ecc_err_m3)) | (((validreq_state | waitrr2_state) | waitrr3_state) & rr_ecc_err_hw5))
    goto_eccerr_state <= (_goto_eccerr_state_5 | (eccerr_state & tsm_waitfortte))
    next_eccerr_state <= goto_eccerr_state
    take_l2_err <= (null_state & l2_ecc_err_hw1)
    take_cfg_err <= ((null_state & (~l2_ecc_err_hw1)) & cfg_ecc_err_m3)
    take_rr_err <= (((validreq_state | waitrr2_state) | waitrr3_state) & rr_ecc_err_hw5)
    err_type_en <= ((take_l2_err | take_cfg_err) | take_rr_err)
    err_type_in <= ((err_type_en.replicate(3) & err_type) | ((~err_type_en).replicate(3) & trs_err_type))
    new_err_index <= ((take_cfg_err.replicate(3) & cfg_ecc_err_index) | (take_rr_err.replicate(3) & rr_ecc_err_index))
    err_index_in <= ((err_type_en.replicate(3) & new_err_index) | ((~err_type_en).replicate(3) & trs_err_index))
    trs_rqv <= validreq_state
    trs_null_st <= null_state
    trs_ecc_err <= (eccerr_state & (~tsm_waitfortte))
    trs_eccerr_st <= eccerr_state
    trs_waitrr3_st <= waitrr3_state
    trs_ep_err <= (eperr_state & (~tsm_waitfortte))
    trs_eperr_st <= eperr_state
    null_state_reg_scanin <= scan_in
    validreq_state_reg_scanin <= null_state_reg_scanout
    waitrr2_state_reg_scanin <= validreq_state_reg_scanout
    waitrr3_state_reg_scanin <= waitrr2_state_reg_scanout
    ignorette_state_reg_scanin <= waitrr3_state_reg_scanout
    eperr_state_reg_scanin <= ignorette_state_reg_scanout
    eccerr_state_reg_scanin <= eperr_state_reg_scanout
    err_type_reg_scanin <= eccerr_state_reg_scanout
    err_index_reg_scanin <= err_type_reg_scanout
    scan_out <= err_index_reg_scanout
    trs_err_type <= err_type_reg_dout
    trs_err_index <= err_index_reg_dout
    err_type_1_0 <= (((take_l2_err.replicate(2) & l2_ecc_err_type) | (take_cfg_err.replicate(2) & cfg_ecc_err_type)) | (take_rr_err.replicate(2) & rr_ecc_err_type))
    err_type_2_2 <= ((take_cfg_err | take_rr_err) & (~take_l2_err))
    err_type <= cat(err_type_2_2, err_type_1_0)
  end
end
