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

# design/sys/iop/spc/pku/rtl/pku_pck_ctl.v:35 (fixed configuration)
class PkuPckCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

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
  wire :vss
  wire :vdd
  wire :lruf_dout, width: 8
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

  instance :clkgen, PkuPckCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :pick_en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk_pm1

  instance :spares, PkuPckCtlSpareCtlMacroNum1
  port :l1clk_pm1 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :lruf, PkuPckCtlMsffCtlMacroWidth8
  port :real_nlru_in => [:lruf, :din]
  port :l1clk_pm1 => [:lruf, :l1clk]
  port :lruf_scanin => [:lruf, :scan_in]
  port :siclk => [:lruf, :siclk]
  port :soclk => [:lruf, :soclk]
  port [:lruf, :dout] => :lruf_dout
  port [:lruf, :scan_out] => :lruf_scanout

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
    lru <= cat(
      lru_out[7], lru_out[6], lru_out[5], (~lru_out[4]), (~lru_out[3]), lru_out[2], (~lru_out[1]),
      (~lru_out[0])
    )
    spares_scanin <= scan_in
    lruf_scanin <= spares_scanout
    scan_out <= lruf_scanout
    lru_out <= lruf_dout
    _nspick_0_0_2 = ((((((~nsready[3]) & (~nsready[1])) & nsready[0]) & (~lru_out[1])) & (~(~lru_out[0]))) | (((((~nsready[3]) & (~nsready[2])) & nsready[0]) & (~(~lru_out[1]))) & (~lru_out[0])))
    _nspick_0_0_3 = ((_nspick_0_0_2 | ((((~nsready[2]) & nsready[0]) & lru_out[2]) & (~lru_out[0]))) | ((((~nsready[1]) & nsready[0]) & (~lru_out[3])) & (~lru_out[1])))
    _nspick_0_0_4 = (_nspick_0_0_3 | (((((~nsready[2]) & (~nsready[1])) & nsready[0]) & (~lru_out[1])) & (~lru_out[0])))
    _nspick_0_0_5 = ((((((~nsready[3]) & nsready[0]) & lru_out[7]) & lru_out[6]) & (~lru_out[5])) & (~(~lru_out[4])))
    nspick_0_0 <= (((_nspick_0_0_4 | _nspick_0_0_5) | ((nsready[0] & (~lru_out[7])) & (~lru_out[6]))) | ((((~nsready[3]) & (~nsready[2])) & (~nsready[1])) & nsready[0]))
    _nspick_1_1_6 = ((((((~nsready[3]) & (~nsready[2])) & nsready[1]) & (~(~lru_out[1]))) & (~(~lru_out[0]))) | (((((~nsready[2]) & nsready[1]) & (~nsready[0])) & (~lru_out[1])) & (~lru_out[0])))
    _nspick_1_1_7 = ((_nspick_1_1_6 | ((((~nsready[3]) & nsready[1]) & (~lru_out[2])) & (~(~lru_out[0])))) | (((nsready[1] & (~nsready[0])) & (~lru_out[3])) & (~lru_out[1])))
    _nspick_1_1_8 = (_nspick_1_1_7 | (((((~nsready[3]) & nsready[1]) & (~nsready[0])) & (~lru_out[1])) & (~(~lru_out[0]))))
    _nspick_1_1_9 = ((((((~nsready[2]) & nsready[1]) & lru_out[7]) & (~lru_out[6])) & (~lru_out[5])) & (~lru_out[4]))
    nspick_1_1 <= (((_nspick_1_1_8 | _nspick_1_1_9) | ((nsready[1] & (~lru_out[7])) & lru_out[6])) | ((((~nsready[3]) & (~nsready[2])) & nsready[1]) & (~nsready[0])))
    _nspick_2_2_10 = ((((((~nsready[3]) & nsready[2]) & (~nsready[1])) & (~(~lru_out[1]))) & (~(~lru_out[0]))) | ((((nsready[2] & (~nsready[1])) & (~nsready[0])) & (~lru_out[1])) & (~lru_out[0])))
    _nspick_2_2_11 = ((_nspick_2_2_10 | (((nsready[2] & (~nsready[0])) & lru_out[2]) & (~lru_out[0]))) | ((((~nsready[3]) & nsready[2]) & (~(~lru_out[3]))) & (~(~lru_out[1]))))
    _nspick_2_2_12 = (_nspick_2_2_11 | (((((~nsready[3]) & nsready[2]) & (~nsready[0])) & (~(~lru_out[1]))) & (~lru_out[0])))
    _nspick_2_2_13 = (((((nsready[2] & (~nsready[1])) & (~lru_out[7])) & lru_out[6]) & lru_out[5]) & (~(~lru_out[4])))
    nspick_2_2 <= (((_nspick_2_2_12 | _nspick_2_2_13) | ((nsready[2] & lru_out[7]) & (~lru_out[6]))) | ((((~nsready[3]) & nsready[2]) & (~nsready[1])) & (~nsready[0])))
    _nspick_3_3_14 = (((((nsready[3] & (~nsready[1])) & (~nsready[0])) & (~lru_out[1])) & (~(~lru_out[0]))) | ((((nsready[3] & (~nsready[2])) & (~nsready[0])) & (~(~lru_out[1]))) & (~lru_out[0])))
    _nspick_3_3_15 = ((_nspick_3_3_14 | (((nsready[3] & (~nsready[1])) & (~lru_out[2])) & (~(~lru_out[0])))) | (((nsready[3] & (~nsready[2])) & (~(~lru_out[3]))) & (~(~lru_out[1]))))
    _nspick_3_3_16 = (_nspick_3_3_15 | ((((nsready[3] & (~nsready[2])) & (~nsready[1])) & (~(~lru_out[1]))) & (~(~lru_out[0]))))
    _nspick_3_3_17 = (((((nsready[3] & (~nsready[0])) & (~lru_out[7])) & (~lru_out[6])) & lru_out[5]) & (~lru_out[4]))
    nspick_3_3 <= (((_nspick_3_3_16 | _nspick_3_3_17) | ((nsready[3] & lru_out[7]) & lru_out[6])) | (((nsready[3] & (~nsready[2])) & (~nsready[1])) & (~nsready[0])))
    nspick <= cat(nspick_3_3, nspick_2_2, nspick_1_1, nspick_0_0)
    _spick_0_0_18 = ((((((~sready[3]) & (~sready[1])) & sready[0]) & (~lru_out[1])) & (~(~lru_out[0]))) | (((((~sready[3]) & (~sready[2])) & sready[0]) & (~(~lru_out[1]))) & (~lru_out[0])))
    _spick_0_0_19 = ((_spick_0_0_18 | ((((~sready[2]) & sready[0]) & lru_out[2]) & (~lru_out[0]))) | ((((~sready[1]) & sready[0]) & (~lru_out[3])) & (~lru_out[1])))
    _spick_0_0_20 = (_spick_0_0_19 | (((((~sready[2]) & (~sready[1])) & sready[0]) & (~lru_out[1])) & (~lru_out[0])))
    _spick_0_0_21 = (_spick_0_0_20 | ((((((~sready[3]) & sready[0]) & lru_out[7]) & lru_out[6]) & (~lru_out[5])) & (~(~lru_out[4]))))
    spick_0_0 <= ((_spick_0_0_21 | ((sready[0] & (~lru_out[7])) & (~lru_out[6]))) | ((((~sready[3]) & (~sready[2])) & (~sready[1])) & sready[0]))
    _spick_1_1_22 = ((((((~sready[3]) & (~sready[2])) & sready[1]) & (~(~lru_out[1]))) & (~(~lru_out[0]))) | (((((~sready[2]) & sready[1]) & (~sready[0])) & (~lru_out[1])) & (~lru_out[0])))
    _spick_1_1_23 = ((_spick_1_1_22 | ((((~sready[3]) & sready[1]) & (~lru_out[2])) & (~(~lru_out[0])))) | (((sready[1] & (~sready[0])) & (~lru_out[3])) & (~lru_out[1])))
    _spick_1_1_24 = (_spick_1_1_23 | (((((~sready[3]) & sready[1]) & (~sready[0])) & (~lru_out[1])) & (~(~lru_out[0]))))
    _spick_1_1_25 = (_spick_1_1_24 | ((((((~sready[2]) & sready[1]) & lru_out[7]) & (~lru_out[6])) & (~lru_out[5])) & (~lru_out[4])))
    spick_1_1 <= ((_spick_1_1_25 | ((sready[1] & (~lru_out[7])) & lru_out[6])) | ((((~sready[3]) & (~sready[2])) & sready[1]) & (~sready[0])))
    _spick_2_2_26 = ((((((~sready[3]) & sready[2]) & (~sready[1])) & (~(~lru_out[1]))) & (~(~lru_out[0]))) | ((((sready[2] & (~sready[1])) & (~sready[0])) & (~lru_out[1])) & (~lru_out[0])))
    _spick_2_2_27 = ((_spick_2_2_26 | (((sready[2] & (~sready[0])) & lru_out[2]) & (~lru_out[0]))) | ((((~sready[3]) & sready[2]) & (~(~lru_out[3]))) & (~(~lru_out[1]))))
    _spick_2_2_28 = (_spick_2_2_27 | (((((~sready[3]) & sready[2]) & (~sready[0])) & (~(~lru_out[1]))) & (~lru_out[0])))
    _spick_2_2_29 = (_spick_2_2_28 | (((((sready[2] & (~sready[1])) & (~lru_out[7])) & lru_out[6]) & lru_out[5]) & (~(~lru_out[4]))))
    spick_2_2 <= ((_spick_2_2_29 | ((sready[2] & lru_out[7]) & (~lru_out[6]))) | ((((~sready[3]) & sready[2]) & (~sready[1])) & (~sready[0])))
    _spick_3_3_30 = (((((sready[3] & (~sready[1])) & (~sready[0])) & (~lru_out[1])) & (~(~lru_out[0]))) | ((((sready[3] & (~sready[2])) & (~sready[0])) & (~(~lru_out[1]))) & (~lru_out[0])))
    _spick_3_3_31 = ((_spick_3_3_30 | (((sready[3] & (~sready[1])) & (~lru_out[2])) & (~(~lru_out[0])))) | (((sready[3] & (~sready[2])) & (~(~lru_out[3]))) & (~(~lru_out[1]))))
    _spick_3_3_32 = (_spick_3_3_31 | ((((sready[3] & (~sready[2])) & (~sready[1])) & (~(~lru_out[1]))) & (~(~lru_out[0]))))
    _spick_3_3_33 = (_spick_3_3_32 | (((((sready[3] & (~sready[0])) & (~lru_out[7])) & (~lru_out[6])) & lru_out[5]) & (~lru_out[4])))
    spick_3_3 <= ((_spick_3_3_33 | ((sready[3] & lru_out[7]) & lru_out[6])) | (((sready[3] & (~sready[2])) & (~sready[1])) & (~sready[0])))
    spick <= cat(spick_3_3, spick_2_2, spick_1_1, spick_0_0)
    nlru_0_0 <= (((((~ipick[2]) & (~ipick[0])) & (~lru_out[0])) | ipick[3]) | ipick[1])
    nlru_1_1 <= (((((~ipick[1]) & (~ipick[0])) & (~lru_out[1])) | ipick[3]) | ipick[2])
    _nlru_2_2_34 = (((ipick[3] & (~(~lru_out[1]))) & (~lru_out[0])) | ((ipick[1] & (~lru_out[1])) & (~lru_out[0])))
    _nlru_2_2_35 = ((_nlru_2_2_34 | (lru_out[2] & (~lru_out[0]))) | (((((~ipick[3]) & (~ipick[2])) & (~ipick[1])) & lru_out[2]) & (~(~lru_out[1]))))
    _nlru_2_2_36 = ((_nlru_2_2_35 | (((((~ipick[3]) & (~ipick[1])) & (~ipick[0])) & lru_out[2]) & (~lru_out[1]))) | (ipick[2] & (~lru_out[0])))
    nlru_2_2 <= (_nlru_2_2_36 | (ipick[0] & (~lru_out[0])))
    _nlru_3_3_37 = (((ipick[3] & (~lru_out[1])) & (~(~lru_out[0]))) | ((ipick[2] & (~lru_out[1])) & (~lru_out[0])))
    _nlru_3_3_38 = (_nlru_3_3_37 | (((((~ipick[3]) & (~ipick[2])) & (~ipick[1])) & (~lru_out[3])) & (~(~lru_out[0]))))
    _nlru_3_3_39 = (_nlru_3_3_38 | (((((~ipick[3]) & (~ipick[2])) & (~ipick[0])) & (~lru_out[3])) & (~lru_out[0])))
    nlru_3_3 <= (((_nlru_3_3_39 | (ipick[1] & (~lru_out[1]))) | (ipick[0] & (~lru_out[1]))) | ((~lru_out[3]) & (~lru_out[1])))
    _nlru_4_4_40 = ((((ipick[0] & (~lru_out[1])) & (~(~lru_out[0]))) | ((ipick[2] & lru_out[2]) & (~lru_out[0]))) | (((((~ipick[3]) & (~ipick[2])) & (~lru_out[4])) & (~(~lru_out[3]))) & (~(~lru_out[1]))))
    _nlru_4_4_41 = ((_nlru_4_4_40 | (((ipick[3] & (~(~lru_out[3]))) & lru_out[2]) & (~(~lru_out[0])))) | ((ipick[0] & (~lru_out[6])) & lru_out[2]))
    _nlru_4_4_42 = ((_nlru_4_4_41 | (((ipick[1] & (~lru_out[3])) & lru_out[2]) & (~(~lru_out[0])))) | ((ipick[2] & lru_out[2]) & (~(~lru_out[1]))))
    _nlru_4_4_43 = ((((((~ipick[3]) & (~ipick[0])) & (~lru_out[7])) & (~lru_out[6])) & lru_out[5]) & (~lru_out[4]))
    _nlru_4_4_44 = ((((((~ipick[1]) & (~ipick[0])) & (~lru_out[6])) & (~lru_out[5])) & (~lru_out[4])) & (~lru_out[3]))
    _nlru_4_4_45 = ((((((~ipick[2]) & (~ipick[1])) & (~lru_out[6])) & (~lru_out[4])) & (~(~lru_out[3]))) & (~lru_out[1]))
    nlru_4_4 <= ((((_nlru_4_4_42 | _nlru_4_4_43) | _nlru_4_4_44) | _nlru_4_4_45) | ((((~ipick[3]) & (~ipick[1])) & (~lru_out[4])) & (~(~lru_out[0]))))
    _nlru_5_5_46 = (((((((~ipick[3]) & (~ipick[0])) & lru_out[5]) & (~lru_out[4])) & lru_out[2]) & (~lru_out[1])) | ((ipick[0] & (~(~lru_out[1]))) & (~lru_out[0])))
    _nlru_5_5_47 = ((_nlru_5_5_46 | ((ipick[1] & (~lru_out[3])) & (~lru_out[1]))) | (((ipick[3] & (~lru_out[3])) & (~lru_out[2])) & (~(~lru_out[1]))))
    _nlru_5_5_48 = ((_nlru_5_5_47 | ((ipick[0] & (~lru_out[7])) & (~lru_out[3]))) | (((ipick[2] & (~lru_out[3])) & lru_out[2]) & (~(~lru_out[1]))))
    _nlru_5_5_49 = ((((((~ipick[2]) & (~ipick[0])) & (~lru_out[7])) & lru_out[5]) & (~(~lru_out[4]))) & lru_out[2])
    _nlru_5_5_50 = ((((((~ipick[3]) & (~ipick[1])) & (~lru_out[7])) & lru_out[5]) & (~lru_out[4])) & (~lru_out[2]))
    _nlru_5_5_51 = (((_nlru_5_5_48 | ((ipick[1] & (~lru_out[3])) & (~(~lru_out[0])))) | _nlru_5_5_49) | _nlru_5_5_50)
    _nlru_5_5_52 = ((((((~ipick[2]) & (~ipick[1])) & (~lru_out[7])) & lru_out[5]) & (~lru_out[2])) & (~lru_out[0]))
    nlru_5_5 <= ((_nlru_5_5_51 | _nlru_5_5_52) | ((((~ipick[3]) & (~ipick[2])) & lru_out[5]) & (~(~lru_out[1]))))
    _nlru_6_6_53 = ((((ipick[0] & (~lru_out[7])) & (~lru_out[4])) | ((ipick[2] & lru_out[7]) & (~lru_out[4]))) | ((~lru_out[2]) & (~(~lru_out[0]))))
    nlru_6_6 <= ((_nlru_6_6_53 | (((~ipick[1]) & (~lru_out[7])) & lru_out[6])) | (((~ipick[3]) & lru_out[7]) & lru_out[6]))
    _nlru_7_7_54 = ((((ipick[0] & (~lru_out[6])) & lru_out[5]) | ((ipick[1] & lru_out[6]) & lru_out[5])) | ((~(~lru_out[3])) & (~(~lru_out[1]))))
    nlru_7_7 <= ((_nlru_7_7_54 | (((~ipick[2]) & lru_out[7]) & (~lru_out[6]))) | (((~ipick[3]) & lru_out[7]) & lru_out[6]))
    nlru <= cat(nlru_7_7, nlru_6_6, nlru_5_5, nlru_4_4, nlru_3_3, nlru_2_2, nlru_1_1, nlru_0_0)
  end
end
