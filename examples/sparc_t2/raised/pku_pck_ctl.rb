# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pku_pck_ctl.v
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

# pku_pck_ctl.v:35 (fixed configuration)
class PkuPckCtl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "pku_pck_ctl"
  end

  input :lsu_pku_pmen
  input :pku_pick_p, width: 4
  input :swl_ready_p, width: 4
  input :swl_spec_ready_p, width: 4
  input :ifu_buf0_valid_p, width: 4
  input :scan_in
  input :l2clk
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :pku_raw_pick_p, width: 4
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :pick_en
  wire :nsready, width: 4
  wire :sready, width: 4
  wire :l1clk_pm1
  wire :spares_scanin
  wire :spares_scanout
  wire :nspick_sel
  wire :nspick, width: 4
  wire :lru, width: 8
  wire :spick, width: 4
  wire :ipick, width: 4
  wire :nlru, width: 8
  wire :any_pick
  wire :real_nlru_in, width: 8
  wire :lru_out, width: 8
  wire :lruf_scanin
  wire :lruf_scanout
  wire :state, width: 8
  wire :nspick_0_0
  wire :nspick_1_1
  wire :nspick_2_2
  wire :nspick_3_3
  wire :spick_0_0
  wire :spick_1_1
  wire :spick_2_2
  wire :spick_3_3
  wire :nlru_0_0
  wire :nlru_1_1
  wire :nlru_2_2
  wire :nlru_3_3
  wire :nlru_4_4
  wire :nlru_5_5
  wire :nlru_6_6
  wire :nlru_7_7

  sequential clock: :l2clk, reset: :spc_aclk, reset_active_low: false,
             reset_values: { state: 0 },
             initial_values: { state: 0 } do
    state <= mux((pick_en | tcu_pce_ov), real_nlru_in, state)
  end

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    pick_en <= ((reduce_or(nsready) | reduce_or(sready)) | (~lsu_pku_pmen))
    nsready <= (swl_ready_p & ifu_buf0_valid_p)
    nspick_sel <= reduce_or(nsready)
    sready <= (swl_spec_ready_p & ifu_buf0_valid_p)
    ipick <= ((nspick_sel.replicate(4) & nspick) | ((~nspick_sel).replicate(4) & spick))
    pku_raw_pick_p <= ipick
    any_pick <= reduce_or(pku_pick_p)
    _real_nlru_in_1 = (any_pick.replicate(8) & cat(nlru_7_7, nlru_6_6, nlru_5_5, (~nlru_4_4), (~nlru_3_3), nlru_2_2, (~nlru_1_1), (~nlru_0_0)))
    real_nlru_in <= (_real_nlru_in_1 | ((~any_pick).replicate(8) & lru_out))
    lru_out <= state
    lru <= cat(
      lru_out[7], lru_out[6], lru_out[5], (~lru_out[4]), (~lru_out[3]), lru_out[2], (~lru_out[1]),
      (~lru_out[0])
    )
    scan_out <= lru_out[0]
    _nspick_0_0_2 = ((((((~nsready[3]) & (~nsready[1])) & nsready[0]) & lru[1]) & (~lru[0])) | (((((~nsready[3]) & (~nsready[2])) & nsready[0]) & (~lru[1])) & lru[0]))
    _nspick_0_0_3 = ((_nspick_0_0_2 | ((((~nsready[2]) & nsready[0]) & lru[2]) & lru[0])) | ((((~nsready[1]) & nsready[0]) & lru[3]) & lru[1]))
    _nspick_0_0_4 = ((_nspick_0_0_3 | (((((~nsready[2]) & (~nsready[1])) & nsready[0]) & lru[1]) & lru[0])) | ((((((~nsready[3]) & nsready[0]) & lru[7]) & lru[6]) & (~lru[5])) & (~lru[4])))
    nspick_0_0 <= ((_nspick_0_0_4 | ((nsready[0] & (~lru[7])) & (~lru[6]))) | ((((~nsready[3]) & (~nsready[2])) & (~nsready[1])) & nsready[0]))
    _nspick_1_1_5 = ((((((~nsready[3]) & (~nsready[2])) & nsready[1]) & (~lru[1])) & (~lru[0])) | (((((~nsready[2]) & nsready[1]) & (~nsready[0])) & lru[1]) & lru[0]))
    _nspick_1_1_6 = ((_nspick_1_1_5 | ((((~nsready[3]) & nsready[1]) & (~lru[2])) & (~lru[0]))) | (((nsready[1] & (~nsready[0])) & lru[3]) & lru[1]))
    _nspick_1_1_7 = ((_nspick_1_1_6 | (((((~nsready[3]) & nsready[1]) & (~nsready[0])) & lru[1]) & (~lru[0]))) | ((((((~nsready[2]) & nsready[1]) & lru[7]) & (~lru[6])) & (~lru[5])) & lru[4]))
    nspick_1_1 <= ((_nspick_1_1_7 | ((nsready[1] & (~lru[7])) & lru[6])) | ((((~nsready[3]) & (~nsready[2])) & nsready[1]) & (~nsready[0])))
    _nspick_2_2_8 = ((((((~nsready[3]) & nsready[2]) & (~nsready[1])) & (~lru[1])) & (~lru[0])) | ((((nsready[2] & (~nsready[1])) & (~nsready[0])) & lru[1]) & lru[0]))
    _nspick_2_2_9 = ((_nspick_2_2_8 | (((nsready[2] & (~nsready[0])) & lru[2]) & lru[0])) | ((((~nsready[3]) & nsready[2]) & (~lru[3])) & (~lru[1])))
    _nspick_2_2_10 = ((_nspick_2_2_9 | (((((~nsready[3]) & nsready[2]) & (~nsready[0])) & (~lru[1])) & lru[0])) | (((((nsready[2] & (~nsready[1])) & (~lru[7])) & lru[6]) & lru[5]) & (~lru[4])))
    nspick_2_2 <= ((_nspick_2_2_10 | ((nsready[2] & lru[7]) & (~lru[6]))) | ((((~nsready[3]) & nsready[2]) & (~nsready[1])) & (~nsready[0])))
    _nspick_3_3_11 = (((((nsready[3] & (~nsready[1])) & (~nsready[0])) & lru[1]) & (~lru[0])) | ((((nsready[3] & (~nsready[2])) & (~nsready[0])) & (~lru[1])) & lru[0]))
    _nspick_3_3_12 = ((_nspick_3_3_11 | (((nsready[3] & (~nsready[1])) & (~lru[2])) & (~lru[0]))) | (((nsready[3] & (~nsready[2])) & (~lru[3])) & (~lru[1])))
    _nspick_3_3_13 = ((_nspick_3_3_12 | ((((nsready[3] & (~nsready[2])) & (~nsready[1])) & (~lru[1])) & (~lru[0]))) | (((((nsready[3] & (~nsready[0])) & (~lru[7])) & (~lru[6])) & lru[5]) & lru[4]))
    nspick_3_3 <= ((_nspick_3_3_13 | ((nsready[3] & lru[7]) & lru[6])) | (((nsready[3] & (~nsready[2])) & (~nsready[1])) & (~nsready[0])))
    nspick <= cat(nspick_3_3, nspick_2_2, nspick_1_1, nspick_0_0)
    _spick_0_0_14 = ((((((~sready[3]) & (~sready[1])) & sready[0]) & lru[1]) & (~lru[0])) | (((((~sready[3]) & (~sready[2])) & sready[0]) & (~lru[1])) & lru[0]))
    _spick_0_0_15 = ((_spick_0_0_14 | ((((~sready[2]) & sready[0]) & lru[2]) & lru[0])) | ((((~sready[1]) & sready[0]) & lru[3]) & lru[1]))
    _spick_0_0_16 = ((_spick_0_0_15 | (((((~sready[2]) & (~sready[1])) & sready[0]) & lru[1]) & lru[0])) | ((((((~sready[3]) & sready[0]) & lru[7]) & lru[6]) & (~lru[5])) & (~lru[4])))
    spick_0_0 <= ((_spick_0_0_16 | ((sready[0] & (~lru[7])) & (~lru[6]))) | ((((~sready[3]) & (~sready[2])) & (~sready[1])) & sready[0]))
    _spick_1_1_17 = ((((((~sready[3]) & (~sready[2])) & sready[1]) & (~lru[1])) & (~lru[0])) | (((((~sready[2]) & sready[1]) & (~sready[0])) & lru[1]) & lru[0]))
    _spick_1_1_18 = ((_spick_1_1_17 | ((((~sready[3]) & sready[1]) & (~lru[2])) & (~lru[0]))) | (((sready[1] & (~sready[0])) & lru[3]) & lru[1]))
    _spick_1_1_19 = ((_spick_1_1_18 | (((((~sready[3]) & sready[1]) & (~sready[0])) & lru[1]) & (~lru[0]))) | ((((((~sready[2]) & sready[1]) & lru[7]) & (~lru[6])) & (~lru[5])) & lru[4]))
    spick_1_1 <= ((_spick_1_1_19 | ((sready[1] & (~lru[7])) & lru[6])) | ((((~sready[3]) & (~sready[2])) & sready[1]) & (~sready[0])))
    _spick_2_2_20 = ((((((~sready[3]) & sready[2]) & (~sready[1])) & (~lru[1])) & (~lru[0])) | ((((sready[2] & (~sready[1])) & (~sready[0])) & lru[1]) & lru[0]))
    _spick_2_2_21 = ((_spick_2_2_20 | (((sready[2] & (~sready[0])) & lru[2]) & lru[0])) | ((((~sready[3]) & sready[2]) & (~lru[3])) & (~lru[1])))
    _spick_2_2_22 = ((_spick_2_2_21 | (((((~sready[3]) & sready[2]) & (~sready[0])) & (~lru[1])) & lru[0])) | (((((sready[2] & (~sready[1])) & (~lru[7])) & lru[6]) & lru[5]) & (~lru[4])))
    spick_2_2 <= ((_spick_2_2_22 | ((sready[2] & lru[7]) & (~lru[6]))) | ((((~sready[3]) & sready[2]) & (~sready[1])) & (~sready[0])))
    _spick_3_3_23 = (((((sready[3] & (~sready[1])) & (~sready[0])) & lru[1]) & (~lru[0])) | ((((sready[3] & (~sready[2])) & (~sready[0])) & (~lru[1])) & lru[0]))
    _spick_3_3_24 = ((_spick_3_3_23 | (((sready[3] & (~sready[1])) & (~lru[2])) & (~lru[0]))) | (((sready[3] & (~sready[2])) & (~lru[3])) & (~lru[1])))
    _spick_3_3_25 = ((_spick_3_3_24 | ((((sready[3] & (~sready[2])) & (~sready[1])) & (~lru[1])) & (~lru[0]))) | (((((sready[3] & (~sready[0])) & (~lru[7])) & (~lru[6])) & lru[5]) & lru[4]))
    spick_3_3 <= ((_spick_3_3_25 | ((sready[3] & lru[7]) & lru[6])) | (((sready[3] & (~sready[2])) & (~sready[1])) & (~sready[0])))
    spick <= cat(spick_3_3, spick_2_2, spick_1_1, spick_0_0)
    nlru_0_0 <= (((((~ipick[2]) & (~ipick[0])) & lru[0]) | ipick[3]) | ipick[1])
    nlru_1_1 <= (((((~ipick[1]) & (~ipick[0])) & lru[1]) | ipick[3]) | ipick[2])
    _nlru_2_2_26 = (((((ipick[3] & (~lru[1])) & lru[0]) | ((ipick[1] & lru[1]) & lru[0])) | (lru[2] & lru[0])) | (((((~ipick[3]) & (~ipick[2])) & (~ipick[1])) & lru[2]) & (~lru[1])))
    _nlru_2_2_27 = ((_nlru_2_2_26 | (((((~ipick[3]) & (~ipick[1])) & (~ipick[0])) & lru[2]) & lru[1])) | (ipick[2] & lru[0]))
    nlru_2_2 <= (_nlru_2_2_27 | (ipick[0] & lru[0]))
    _nlru_3_3_28 = ((((ipick[3] & lru[1]) & (~lru[0])) | ((ipick[2] & lru[1]) & lru[0])) | (((((~ipick[3]) & (~ipick[2])) & (~ipick[1])) & lru[3]) & (~lru[0])))
    _nlru_3_3_29 = ((_nlru_3_3_28 | (((((~ipick[3]) & (~ipick[2])) & (~ipick[0])) & lru[3]) & lru[0])) | (ipick[1] & lru[1]))
    nlru_3_3 <= ((_nlru_3_3_29 | (ipick[0] & lru[1])) | (lru[3] & lru[1]))
    _nlru_4_4_30 = ((((ipick[0] & lru[1]) & (~lru[0])) | ((ipick[2] & lru[2]) & lru[0])) | (((((~ipick[3]) & (~ipick[2])) & lru[4]) & (~lru[3])) & (~lru[1])))
    _nlru_4_4_31 = ((_nlru_4_4_30 | (((ipick[3] & (~lru[3])) & lru[2]) & (~lru[0]))) | ((ipick[0] & (~lru[6])) & lru[2]))
    _nlru_4_4_32 = ((_nlru_4_4_31 | (((ipick[1] & lru[3]) & lru[2]) & (~lru[0]))) | ((ipick[2] & lru[2]) & (~lru[1])))
    _nlru_4_4_33 = ((_nlru_4_4_32 | ((((((~ipick[3]) & (~ipick[0])) & (~lru[7])) & (~lru[6])) & lru[5]) & lru[4])) | ((((((~ipick[1]) & (~ipick[0])) & (~lru[6])) & (~lru[5])) & lru[4]) & lru[3]))
    nlru_4_4 <= ((_nlru_4_4_33 | ((((((~ipick[2]) & (~ipick[1])) & (~lru[6])) & lru[4]) & (~lru[3])) & lru[1])) | ((((~ipick[3]) & (~ipick[1])) & lru[4]) & (~lru[0])))
    _nlru_5_5_34 = (((((((~ipick[3]) & (~ipick[0])) & lru[5]) & lru[4]) & lru[2]) & lru[1]) | ((ipick[0] & (~lru[1])) & lru[0]))
    _nlru_5_5_35 = ((_nlru_5_5_34 | ((ipick[1] & lru[3]) & lru[1])) | (((ipick[3] & lru[3]) & (~lru[2])) & (~lru[1])))
    _nlru_5_5_36 = ((_nlru_5_5_35 | ((ipick[0] & (~lru[7])) & lru[3])) | (((ipick[2] & lru[3]) & lru[2]) & (~lru[1])))
    _nlru_5_5_37 = ((_nlru_5_5_36 | ((ipick[1] & lru[3]) & (~lru[0]))) | ((((((~ipick[2]) & (~ipick[0])) & (~lru[7])) & lru[5]) & (~lru[4])) & lru[2]))
    _nlru_5_5_38 = ((_nlru_5_5_37 | ((((((~ipick[3]) & (~ipick[1])) & (~lru[7])) & lru[5]) & lru[4]) & (~lru[2]))) | ((((((~ipick[2]) & (~ipick[1])) & (~lru[7])) & lru[5]) & (~lru[2])) & lru[0]))
    nlru_5_5 <= (_nlru_5_5_38 | ((((~ipick[3]) & (~ipick[2])) & lru[5]) & (~lru[1])))
    _nlru_6_6_39 = ((((ipick[0] & (~lru[7])) & lru[4]) | ((ipick[2] & lru[7]) & lru[4])) | ((~lru[2]) & (~lru[0])))
    nlru_6_6 <= ((_nlru_6_6_39 | (((~ipick[1]) & (~lru[7])) & lru[6])) | (((~ipick[3]) & lru[7]) & lru[6]))
    _nlru_7_7_40 = ((((ipick[0] & (~lru[6])) & lru[5]) | ((ipick[1] & lru[6]) & lru[5])) | ((~lru[3]) & (~lru[1])))
    nlru_7_7 <= ((_nlru_7_7_40 | (((~ipick[2]) & lru[7]) & (~lru[6]))) | (((~ipick[3]) & lru[7]) & lru[6]))
    nlru <= cat(nlru_7_7, nlru_6_6, nlru_5_5, nlru_4_4, nlru_3_3, nlru_2_2, nlru_1_1, nlru_0_0)
  end
end
