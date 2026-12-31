# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_com_dp_32x152_cust.v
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

# libs/n2sram/compiler/physical/n2_com_dp_32x152_cust_l/n2_com_dp_32x152_cust/rtl/n2_com_dp_32x152_cust.v:35 (fixed configuration)
class N2ComDp32x152Cust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_com_dp_32x152_cust"
  end

  input :wr_adr, width: 5
  input :wr_en
  input :rd_adr, width: 5
  input :rd_en
  input :din, width: 152
  output :dout, width: 152
  input :rdclk
  input :wrclk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :bist_clk_mux_sel
  input :rd_pce
  input :wr_pce
  output :scan_out

  wire :rd_lce
  wire :wr_lce
  wire :rdclk_in
  wire :wrclk_in
  wire :rdclk_free
  wire :wrclk_free
  wire :dff_wr_addr_scanin
  wire :dff_wr_addr_scanout
  wire :wr_adr_d1, width: 5
  wire :dff_rd_addr_scan, width: 4
  wire :dff_rd_addr_scanin
  wire :dff_rd_addr_scanout
  wire :rd_adr_d1, width: 5
  wire :rd_adr_mq_l_unused, width: 5
  wire :rd_adr_q_unused, width: 5
  wire :rd_adr_q_l_unused, width: 5
  wire :dff_rd_en_scanin
  wire :dff_rd_en_scanout
  wire :rd_en_d1
  wire :rd_en_mq_l_unused
  wire :rd_en_q_unused
  wire :rd_en_q_l_unused
  wire :dff_wr_en_scanin
  wire :dff_wr_en_scanout
  wire :wr_en_d1
  wire :dff_din_hi_scan, width: 75
  wire :dff_din_hi_scanin
  wire :dff_din_hi_scanout
  wire :din_d1, width: 152
  wire :dff_din_lo_scan, width: 75
  wire :dff_din_lo_scanin
  wire :dff_din_lo_scanout
  wire :wr_inh_
  wire :rd_en_d1_qual
  wire :wr_en_d1_qual
  wire :local_dout, width: 152
  wire :dff_dout_scanout
  wire :dff_dout_scanin
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :vss
  wire :vdd
  wire :rch_free_se
  wire :wch_free_se
  wire :dff_wr_addr_dout, width: 5
  wire :dff_rd_addr_scan_in, width: 5
  wire :dff_rd_addr_mq, width: 5
  wire :dff_rd_addr_mq_l, width: 5
  wire :dff_rd_addr_scan_out, width: 5
  wire :dff_rd_addr_q, width: 5
  wire :dff_rd_addr_q_l, width: 5
  wire :dff_din_hi_din, width: 76
  wire :dff_din_hi_scan_in, width: 76
  wire :dff_din_hi_dout, width: 76
  wire :dff_din_hi_scan_out, width: 76
  wire :dff_din_lo_din, width: 76
  wire :dff_din_lo_scan_in, width: 76
  wire :dff_din_lo_dout, width: 76
  wire :dff_din_lo_scan_out, width: 76
  wire :enable_qual_din0, width: 2
  wire :enable_qual_din1, width: 2
  wire :enable_qual_dout, width: 2
  wire :array_dout, width: 152

  instance :rd_pce_lat, ClMc1Bistlatch4x
  port :rdclk => [:rd_pce_lat, :l2clk]
  port :rd_pce => [:rd_pce_lat, :pce]
  port :pce_ov => [:rd_pce_lat, :pce_ov]
  port [:rd_pce_lat, :lce] => :rd_lce

  instance :wr_pce_lat, ClMc1Bistlatch4x
  port :wrclk => [:wr_pce_lat, :l2clk]
  port :wr_pce => [:wr_pce_lat, :pce]
  port :pce_ov => [:wr_pce_lat, :pce_ov]
  port [:wr_pce_lat, :lce] => :wr_lce

  instance :rch_in, ClMc1Bistl1hdr8x
  port :rdclk => [:rch_in, :l2clk]
  port :tcu_se_scancollar_in => [:rch_in, :se]
  port :bist_clk_mux_sel => [:rch_in, :clksel]
  port :rdclk => [:rch_in, :bistclk]
  port :rd_lce => [:rch_in, :lce]
  port [:rch_in, :l1clk] => :rdclk_in

  instance :wch_in, ClMc1Bistl1hdr8x
  port :wrclk => [:wch_in, :l2clk]
  port :tcu_se_scancollar_in => [:wch_in, :se]
  port :bist_clk_mux_sel => [:wch_in, :clksel]
  port :rdclk => [:wch_in, :bistclk]
  port :wr_lce => [:wch_in, :lce]
  port [:wch_in, :l1clk] => :wrclk_in

  instance :rch_free, ClMc1Bistl1hdr8x
  port :rdclk => [:rch_free, :l2clk]
  port :rch_free_se => [:rch_free, :se]
  port :bist_clk_mux_sel => [:rch_free, :clksel]
  port :rdclk => [:rch_free, :bistclk]
  port :rd_lce => [:rch_free, :lce]
  port [:rch_free, :l1clk] => :rdclk_free

  instance :wch_free, ClMc1Bistl1hdr8x
  port :wrclk => [:wch_free, :l2clk]
  port :wch_free_se => [:wch_free, :se]
  port :bist_clk_mux_sel => [:wch_free, :clksel]
  port :rdclk => [:wch_free, :bistclk]
  port :wr_lce => [:wch_free, :lce]
  port [:wch_free, :l1clk] => :wrclk_free

  instance :dff_wr_addr, N2ComDp32x152CustMsffCtlMacroWidth5
  port :wr_adr => [:dff_wr_addr, :din]
  port :wrclk_in => [:dff_wr_addr, :l1clk]
  port :dff_wr_addr_scanin => [:dff_wr_addr, :scan_in]
  port :siclk => [:dff_wr_addr, :siclk]
  port :soclk => [:dff_wr_addr, :soclk]
  port [:dff_wr_addr, :dout] => :dff_wr_addr_dout
  port [:dff_wr_addr, :scan_out] => :dff_wr_addr_scanout

  instance :dff_rd_addr, N2ComDp32x152CustSramMsffMoMacroFs1Width5
  port :rd_adr => [:dff_rd_addr, :d]
  port :dff_rd_addr_scan_in => [:dff_rd_addr, :scan_in]
  port :rdclk_in => [:dff_rd_addr, :l1clk]
  port :rdclk_in => [:dff_rd_addr, :and_clk]
  port :siclk => [:dff_rd_addr, :siclk]
  port :soclk => [:dff_rd_addr, :soclk]
  port [:dff_rd_addr, :mq] => :dff_rd_addr_mq
  port [:dff_rd_addr, :mq_l] => :dff_rd_addr_mq_l
  port [:dff_rd_addr, :scan_out] => :dff_rd_addr_scan_out
  port [:dff_rd_addr, :q] => :dff_rd_addr_q
  port [:dff_rd_addr, :q_l] => :dff_rd_addr_q_l

  instance :dff_rd_en, N2ComDp32x152CustSramMsffMoMacroWidth1
  port :rd_en => [:dff_rd_en, :d]
  port :dff_rd_en_scanin => [:dff_rd_en, :scan_in]
  port :rdclk_in => [:dff_rd_en, :l1clk]
  port :rdclk_in => [:dff_rd_en, :and_clk]
  port :siclk => [:dff_rd_en, :siclk]
  port :soclk => [:dff_rd_en, :soclk]
  port [:dff_rd_en, :mq] => :rd_en_d1
  port [:dff_rd_en, :mq_l] => :rd_en_mq_l_unused
  port [:dff_rd_en, :scan_out] => :dff_rd_en_scanout
  port [:dff_rd_en, :q] => :rd_en_q_unused
  port [:dff_rd_en, :q_l] => :rd_en_q_l_unused

  instance :dff_wr_en, N2ComDp32x152CustMsffCtlMacroWidth1
  port :wr_en => [:dff_wr_en, :din]
  port :wrclk_in => [:dff_wr_en, :l1clk]
  port :dff_wr_en_scanin => [:dff_wr_en, :scan_in]
  port :siclk => [:dff_wr_en, :siclk]
  port :soclk => [:dff_wr_en, :soclk]
  port [:dff_wr_en, :dout] => :wr_en_d1
  port [:dff_wr_en, :scan_out] => :dff_wr_en_scanout

  instance :dff_din_hi, N2ComDp32x152CustMsffCtlMacroFs1Width76
  port :dff_din_hi_din => [:dff_din_hi, :din]
  port :wrclk_in => [:dff_din_hi, :l1clk]
  port :dff_din_hi_scan_in => [:dff_din_hi, :scan_in]
  port :siclk => [:dff_din_hi, :siclk]
  port :soclk => [:dff_din_hi, :soclk]
  port [:dff_din_hi, :dout] => :dff_din_hi_dout
  port [:dff_din_hi, :scan_out] => :dff_din_hi_scan_out

  instance :dff_din_lo, N2ComDp32x152CustMsffCtlMacroFs1Width76
  port :dff_din_lo_din => [:dff_din_lo, :din]
  port :wrclk_in => [:dff_din_lo, :l1clk]
  port :dff_din_lo_scan_in => [:dff_din_lo, :scan_in]
  port :siclk => [:dff_din_lo, :siclk]
  port :soclk => [:dff_din_lo, :soclk]
  port [:dff_din_lo, :dout] => :dff_din_lo_dout
  port [:dff_din_lo, :scan_out] => :dff_din_lo_scan_out

  instance :wr_inh_inv, N2ComDp32x152CustInvMacroWidth1
  port :tcu_array_wr_inhibit => [:wr_inh_inv, :din]
  port [:wr_inh_inv, :dout] => :wr_inh_

  instance :enable_qual, N2ComDp32x152CustAndMacroWidth2
  port :enable_qual_din0 => [:enable_qual, :din0]
  port :enable_qual_din1 => [:enable_qual, :din1]
  port [:enable_qual, :dout] => :enable_qual_dout

  instance :array, N2ComDp32x152CustN2ComArrayMacroRows32Width152ZArray
  port :rdclk_free => [:array, :rclk]
  port :wrclk_free => [:array, :wclk]
  port :rd_adr_d1 => [:array, :rd_adr]
  port :rd_en_d1_qual => [:array, :rd_en]
  port :wr_en_d1_qual => [:array, :wr_en]
  port :wr_adr_d1 => [:array, :wr_adr]
  port :din_d1 => [:array, :din]
  port [:array, :dout] => :array_dout

  behavior do
    pce_ov <= tcu_pce_ov
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    dout <= local_dout
    dff_dout_scanout <= dff_dout_scanin
    dff_din_lo_scanin <= scan_in
    dff_wr_addr_scanin <= dff_din_lo_scanout
    dff_rd_addr_scanin <= dff_wr_addr_scanout
    dff_wr_en_scanin <= dff_rd_addr_scanout
    dff_rd_en_scanin <= dff_wr_en_scanout
    dff_din_hi_scanin <= dff_rd_en_scanout
    dff_dout_scanin <= dff_din_hi_scanout
    scan_out <= dff_dout_scanout
    rch_free_se <= lit(0, width: 1)
    wch_free_se <= lit(0, width: 1)
    wr_adr_d1 <= dff_wr_addr_dout
    dff_rd_addr_scan_in <= cat(dff_rd_addr_scan, dff_rd_addr_scanin)
    rd_adr_d1 <= dff_rd_addr_mq
    rd_adr_mq_l_unused <= dff_rd_addr_mq_l
    dff_rd_addr_scan <= dff_rd_addr_scan_out[3..0]
    dff_rd_addr_scanout <= dff_rd_addr_scan_out[4]
    rd_adr_q_unused <= dff_rd_addr_q
    rd_adr_q_l_unused <= dff_rd_addr_q_l
    dff_din_hi_din <= din[151..76]
    dff_din_hi_scan_in <= cat(dff_din_hi_scan, dff_din_hi_scanin)
    dff_din_hi_scan <= dff_din_hi_scan_out[74..0]
    dff_din_hi_scanout <= dff_din_hi_scan_out[75]
    dff_din_lo_din <= din[75..0]
    dff_din_lo_scan_in <= cat(dff_din_lo_scan, dff_din_lo_scanin)
    dff_din_lo_scan <= dff_din_lo_scan_out[74..0]
    dff_din_lo_scanout <= dff_din_lo_scan_out[75]
    enable_qual_din0 <= wr_inh_.replicate(2)
    enable_qual_din1 <= cat(rd_en_d1, wr_en_d1)
    wr_en_d1_qual <= enable_qual_dout[0]
    rd_en_d1_qual <= enable_qual_dout[1]
    local_dout <= array_dout
    din_d1 <= cat(dff_din_hi_dout, dff_din_lo_dout)
  end
end
