# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_bfg_dp.v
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

# design/sys/iop/ccx/rtl/cpx_bfg_dp.v:338 (fixed configuration)
class CpxBfgDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_bfg_dp"
  end

  output :cpx_sctag_grant_cx, width: 8
  input :cpx_sctag_grant_ca, width: 8
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out
  output :ccx_aclk_out
  output :ccx_bclk_out
  output :tcu_pce_ov_out
  output :tcu_scan_en_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :i_dff_grant_x_scanin
  wire :i_dff_grant_x_scanout
  wire :cpx_sctag_grant_x, width: 8
  wire :scan_out_prebuf
  wire :buf_hfn_din, width: 4
  wire :buf_hfn_dout, width: 4
  wire :i_dff_grant_x_en
  wire :i_dff_grant_x_dout, width: 8
  wire :i_buf_grant_x_dout, width: 8

  instance :buf_hfn, BuffMacroDbuff8xStackNoneWidth4
  port :buf_hfn_din => [:buf_hfn, :din]
  port [:buf_hfn, :dout] => :buf_hfn_dout

  instance :i_dff_grant_x, MsffMacroStack8rWidth8
  port :cpx_sctag_grant_ca => [:i_dff_grant_x, :din]
  port :l2clk => [:i_dff_grant_x, :clk]
  port :i_dff_grant_x_en => [:i_dff_grant_x, :en]
  port :se => [:i_dff_grant_x, :se]
  port :i_dff_grant_x_scanin => [:i_dff_grant_x, :scan_in]
  port :siclk => [:i_dff_grant_x, :siclk]
  port :soclk => [:i_dff_grant_x, :soclk]
  port :pce_ov => [:i_dff_grant_x, :pce_ov]
  port :stop => [:i_dff_grant_x, :stop]
  port [:i_dff_grant_x, :dout] => :i_dff_grant_x_dout
  port [:i_dff_grant_x, :scan_out] => :i_dff_grant_x_scanout

  instance :i_buf_grant_x, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag_grant_x => [:i_buf_grant_x, :din]
  port [:i_buf_grant_x, :dout] => :i_buf_grant_x_dout

  instance :buf_scanout, BuffMacroDbuff8xStackNoneWidth1
  port :scan_out_prebuf => [:buf_scanout, :din]
  port [:buf_scanout, :dout] => :scan_out

  behavior do
    pce_ov <= tcu_pce_ov_out
    stop <= lit(0, width: 1)
    siclk <= ccx_aclk_out
    soclk <= ccx_bclk_out
    se <= tcu_scan_en_out
    i_dff_grant_x_scanin <= scan_in
    scan_out_prebuf <= i_dff_grant_x_scanout
    buf_hfn_din <= cat(ccx_aclk, ccx_bclk, tcu_pce_ov, tcu_scan_en)
    tcu_scan_en_out <= buf_hfn_dout[0]
    tcu_pce_ov_out <= buf_hfn_dout[1]
    ccx_bclk_out <= buf_hfn_dout[2]
    ccx_aclk_out <= buf_hfn_dout[3]
    i_dff_grant_x_en <= lit(1, width: 1)
    cpx_sctag_grant_x <= i_dff_grant_x_dout
    cpx_sctag_grant_cx <= i_buf_grant_x_dout
  end
end
