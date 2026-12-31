# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_cep_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_cep_dp.v:35 (fixed configuration)
class TluCepDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_cep_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :lsu_rngf_cdbus, width: 64
  input :asi_stg1_en
  output :scan_out
  output :cep_wr_data, width: 64

  wire :pce_ov
  wire :clk
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :bit63_
  wire :asi_lat_scanin
  wire :asi_lat_scanout
  wire :bit63_inv_din
  wire :asi_lat_din, width: 64
  wire :asi_lat_dout, width: 64

  instance :bit63_inv, TluCepDpInvMacroLeft63Width1
  port :bit63_inv_din => [:bit63_inv, :din]
  port [:bit63_inv, :dout] => :bit63_

  instance :asi_lat, TluCepDpMsffMacroWidth64
  port :asi_lat_din => [:asi_lat, :din]
  port :clk => [:asi_lat, :clk]
  port :asi_stg1_en => [:asi_lat, :en]
  port :se => [:asi_lat, :se]
  port :asi_lat_scanin => [:asi_lat, :scan_in]
  port :siclk => [:asi_lat, :siclk]
  port :soclk => [:asi_lat, :soclk]
  port :pce_ov => [:asi_lat, :pce_ov]
  port :stop => [:asi_lat, :stop]
  port [:asi_lat, :dout] => :asi_lat_dout
  port [:asi_lat, :scan_out] => :asi_lat_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    clk <= l2clk
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    asi_lat_scanin <= scan_in
    scan_out <= asi_lat_scanout
    bit63_inv_din <= lsu_rngf_cdbus[63]
    asi_lat_din <= cat(bit63_, lsu_rngf_cdbus[62..0])
    cep_wr_data <= asi_lat_dout
  end
end
