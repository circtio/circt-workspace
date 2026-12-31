# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_sel_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_sel_dp.v:35 (fixed configuration)
class MmuSelDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_sel_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tlu_cerer_scac
  input :tlu_cerer_scau
  input :asi_sel_en
  input :asi_rd_scp0
  input :sed_syndrome, width: 8
  input :scp0_ecc, width: 8
  input :scp1_ecc, width: 8
  input :sed_cecc_err
  input :sed_uecc_err
  output :scan_out
  output :sel_syndrome, width: 8
  output :sel_crit_ecc, width: 8
  output :sel_scac
  output :sel_scau

  wire :pce_ov
  wire :clk
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :en
  wire :rd_ecc_in, width: 8
  wire :ecc_lat_scanin
  wire :ecc_lat_scanout
  wire :scac_in
  wire :scau_in
  wire :rd_ecc, width: 8
  wire :scac
  wire :scau
  wire :vss
  wire :vdd
  wire :rd_ecc_in_mux_dout, width: 8
  wire :ecc_lat_din, width: 18
  wire :ecc_lat_dout, width: 18

  instance :rd_ecc_in_mux, MmuSelDpMuxMacroMuxAopePorts2Width8
  port :scp0_ecc => [:rd_ecc_in_mux, :din0]
  port :scp1_ecc => [:rd_ecc_in_mux, :din1]
  port :asi_rd_scp0 => [:rd_ecc_in_mux, :sel0]
  port [:rd_ecc_in_mux, :dout] => :rd_ecc_in_mux_dout

  instance :ecc_lat, MmuSelDpMsffMacroWidth18
  port :ecc_lat_din => [:ecc_lat, :din]
  port :clk => [:ecc_lat, :clk]
  port :en => [:ecc_lat, :en]
  port :se => [:ecc_lat, :se]
  port :ecc_lat_scanin => [:ecc_lat, :scan_in]
  port :siclk => [:ecc_lat, :siclk]
  port :soclk => [:ecc_lat, :soclk]
  port :pce_ov => [:ecc_lat, :pce_ov]
  port :stop => [:ecc_lat, :stop]
  port [:ecc_lat, :dout] => :ecc_lat_dout
  port [:ecc_lat, :scan_out] => :ecc_lat_scanout

  instance :scac_in_and, MmuSelDpAndMacroPorts2Width1
  port :sed_cecc_err => [:scac_in_and, :din0]
  port :tlu_cerer_scac => [:scac_in_and, :din1]
  port [:scac_in_and, :dout] => :scac_in

  instance :scau_in_and, MmuSelDpAndMacroPorts2Width1
  port :sed_uecc_err => [:scau_in_and, :din0]
  port :tlu_cerer_scau => [:scau_in_and, :din1]
  port [:scau_in_and, :dout] => :scau_in

  behavior do
    pce_ov <= tcu_pce_ov
    clk <= l2clk
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    en <= asi_sel_en
    sel_crit_ecc <= rd_ecc
    sel_scac <= scac
    sel_scau <= scau
    ecc_lat_scanin <= scan_in
    scan_out <= ecc_lat_scanout
    rd_ecc_in <= rd_ecc_in_mux_dout
    ecc_lat_din <= cat(rd_ecc_in, scac_in, scau_in, sed_syndrome)
    sel_syndrome <= ecc_lat_dout[7..0]
    scau <= ecc_lat_dout[8]
    scac <= ecc_lat_dout[9]
    rd_ecc <= ecc_lat_dout[17..10]
  end
end
