# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_cel_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_cel_dp.v:35 (fixed configuration)
class TluCelDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_cel_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tlu_cerer_tccp
  input :tlu_cerer_tcup
  input :tlu_cerer_tccd
  input :tlu_cerer_tcud
  input :ced_syndrome, width: 8
  input :tca_ecc, width: 8
  input :ced_cecc_err
  input :ced_uecc_err
  input :asi_tccup_in
  input :asi_tccud_in
  output :scan_out
  output :cel_syndrome, width: 8
  output :cel_ecc, width: 8
  output :cel_crit_ecc, width: 8
  output :cel_tccp
  output :cel_tcup
  output :cel_tccd
  output :cel_tcud

  wire :pce_ov
  wire :clk
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :en
  wire :ecc_lat_scanin
  wire :ecc_lat_scanout
  wire :tccp_in
  wire :tcup_in
  wire :tccd_in
  wire :tcud_in
  wire :syndrome_in, width: 8
  wire :rd_ecc, width: 8
  wire :tccp
  wire :tcup
  wire :tccd
  wire :tcud
  wire :vss
  wire :vdd
  wire :ecc_lat_din, width: 28
  wire :ecc_lat_dout, width: 28
  wire :ecc_buf_dout, width: 8

  instance :ecc_lat, TluCelDpMsffMacroMinbuff1Width28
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

  instance :ecc_buf, TluCelDpBuffMacroRep1Width8
  port :rd_ecc => [:ecc_buf, :din]
  port [:ecc_buf, :dout] => :ecc_buf_dout

  instance :tccp_in_and, TluCelDpAndMacroPorts3Width1
  port :ced_cecc_err => [:tccp_in_and, :din0]
  port :tlu_cerer_tccp => [:tccp_in_and, :din1]
  port :asi_tccup_in => [:tccp_in_and, :din2]
  port [:tccp_in_and, :dout] => :tccp_in

  instance :tcup_in_and, TluCelDpAndMacroPorts3Width1
  port :ced_uecc_err => [:tcup_in_and, :din0]
  port :tlu_cerer_tcup => [:tcup_in_and, :din1]
  port :asi_tccup_in => [:tcup_in_and, :din2]
  port [:tcup_in_and, :dout] => :tcup_in

  instance :tccd_in_and, TluCelDpAndMacroPorts3Width1
  port :ced_cecc_err => [:tccd_in_and, :din0]
  port :tlu_cerer_tccd => [:tccd_in_and, :din1]
  port :asi_tccud_in => [:tccd_in_and, :din2]
  port [:tccd_in_and, :dout] => :tccd_in

  instance :tcud_in_and, TluCelDpAndMacroPorts3Width1
  port :ced_uecc_err => [:tcud_in_and, :din0]
  port :tlu_cerer_tcud => [:tcud_in_and, :din1]
  port :asi_tccud_in => [:tcud_in_and, :din2]
  port [:tcud_in_and, :dout] => :tcud_in

  behavior do
    pce_ov <= tcu_pce_ov
    clk <= l2clk
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    en <= lit(1, width: 1)
    cel_crit_ecc <= rd_ecc
    cel_tccp <= tccp
    cel_tcup <= tcup
    cel_tccd <= tccd
    cel_tcud <= tcud
    ecc_lat_scanin <= scan_in
    scan_out <= ecc_lat_scanout
    ecc_lat_din <= cat(tca_ecc, tccp_in, tcup_in, tccd_in, tcud_in, ced_syndrome, syndrome_in)
    cel_syndrome <= ecc_lat_dout[7..0]
    syndrome_in <= ecc_lat_dout[15..8]
    tcud <= ecc_lat_dout[16]
    tccd <= ecc_lat_dout[17]
    tcup <= ecc_lat_dout[18]
    tccp <= ecc_lat_dout[19]
    rd_ecc <= ecc_lat_dout[27..20]
    cel_ecc <= ecc_buf_dout
  end
end
