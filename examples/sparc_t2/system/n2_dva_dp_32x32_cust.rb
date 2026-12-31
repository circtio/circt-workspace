# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_dva_dp_32x32_cust.v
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

# libs/n2sram/dp/n2_dva_dp_32x32_cust_l/n2_dva_dp_32x32_cust/rtl/n2_dva_dp_32x32_cust.v:35 (fixed configuration)
class N2DvaDp32x32Cust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_dva_dp_32x32_cust"
  end

  input :l2clk
  input :tcu_pce_ov
  input :tcu_se_scancollar_in
  input :tcu_scan_en
  input :tcu_array_wr_inhibit
  input :tcu_aclk
  input :tcu_bclk
  input :pce
  input :scan_in
  input :rd_addr, width: 5
  input :wr_addr, width: 5
  input :din, width: 32
  input :bit_wen, width: 32
  input :rd_en
  input :wr_en
  output :dout, width: 32
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk_in
  wire :l1clk_free
  wire :dff_bit_en_scanin
  wire :dff_bit_en_scanout
  wire :bit_wen_d1, width: 32
  wire :dff_wr_en_scanin
  wire :dff_wr_en_scanout
  wire :wr_en_d1
  wire :dff_rd_addr_scanin
  wire :dff_rd_addr_scanout
  wire :rd_addr_d1, width: 5
  wire :mq_l_rd_addr_unused, width: 5
  wire :q_rd_addr_unused, width: 5
  wire :q_l_rd_addr_unused, width: 5
  wire :dff_rd_en_scanin
  wire :dff_rd_en_scanout
  wire :rd_en_d1
  wire :mq_l_rd_en_unused
  wire :q_rd_en_unused
  wire :q_l_rd_en_unused
  wire :dff_wr_addr_scanin
  wire :dff_wr_addr_scanout
  wire :wr_addr_d1, width: 5
  wire :dff_din_scanin
  wire :dff_din_scanout
  wire :din_d1, width: 32
  wire :wr_inhibit_
  wire :wr_en_qual
  wire :rd_en_qual
  wire :vss
  wire :vdd
  wire :dff_bit_en_dout, width: 32
  wire :dff_rd_addr_mq, width: 5
  wire :dff_rd_addr_mq_l, width: 5
  wire :dff_rd_addr_q, width: 5
  wire :dff_rd_addr_q_l, width: 5
  wire :dff_wr_addr_dout, width: 5
  wire :dff_din_dout, width: 32
  wire :wr_and_din0, width: 2
  wire :wr_and_din1, width: 2
  wire :wr_and_dout, width: 2
  wire :array_dout, width: 32

  instance :l1ch_in, N2DvaDp32x32CustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_in, :l2clk]
  port :pce => [:l1ch_in, :l1en]
  port :pce_ov => [:l1ch_in, :pce_ov]
  port :stop => [:l1ch_in, :stop]
  port :tcu_se_scancollar_in => [:l1ch_in, :se]
  port [:l1ch_in, :l1clk] => :l1clk_in

  instance :l1ch_free, N2DvaDp32x32CustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_free, :l2clk]
  port :pce => [:l1ch_free, :l1en]
  port :pce_ov => [:l1ch_free, :pce_ov]
  port :stop => [:l1ch_free, :stop]
  port :tcu_scan_en => [:l1ch_free, :se]
  port [:l1ch_free, :l1clk] => :l1clk_free

  instance :dff_bit_en, N2DvaDp32x32CustMsffCtlMacroScanreverse1Width32
  port :bit_wen => [:dff_bit_en, :din]
  port :l1clk_in => [:dff_bit_en, :l1clk]
  port :dff_bit_en_scanin => [:dff_bit_en, :scan_in]
  port :siclk => [:dff_bit_en, :siclk]
  port :soclk => [:dff_bit_en, :soclk]
  port [:dff_bit_en, :dout] => :dff_bit_en_dout
  port [:dff_bit_en, :scan_out] => :dff_bit_en_scanout

  instance :dff_wr_en, N2DvaDp32x32CustMsffCtlMacroWidth1
  port :wr_en => [:dff_wr_en, :din]
  port :l1clk_in => [:dff_wr_en, :l1clk]
  port :dff_wr_en_scanin => [:dff_wr_en, :scan_in]
  port :siclk => [:dff_wr_en, :siclk]
  port :soclk => [:dff_wr_en, :soclk]
  port [:dff_wr_en, :dout] => :wr_en_d1
  port [:dff_wr_en, :scan_out] => :dff_wr_en_scanout

  instance :dff_rd_addr, N2DvaDp32x32CustSramMsffMoMacroScanreverse1Width5
  port :rd_addr => [:dff_rd_addr, :d]
  port :dff_rd_addr_scanin => [:dff_rd_addr, :scan_in]
  port :l1clk_in => [:dff_rd_addr, :l1clk]
  port :l1clk_free => [:dff_rd_addr, :and_clk]
  port :siclk => [:dff_rd_addr, :siclk]
  port :soclk => [:dff_rd_addr, :soclk]
  port [:dff_rd_addr, :mq] => :dff_rd_addr_mq
  port [:dff_rd_addr, :mq_l] => :dff_rd_addr_mq_l
  port [:dff_rd_addr, :scan_out] => :dff_rd_addr_scanout
  port [:dff_rd_addr, :q] => :dff_rd_addr_q
  port [:dff_rd_addr, :q_l] => :dff_rd_addr_q_l

  instance :dff_rd_en, N2DvaDp32x32CustSramMsffMoMacroWidth1
  port :rd_en => [:dff_rd_en, :d]
  port :dff_rd_en_scanin => [:dff_rd_en, :scan_in]
  port :l1clk_in => [:dff_rd_en, :l1clk]
  port :l1clk_free => [:dff_rd_en, :and_clk]
  port :siclk => [:dff_rd_en, :siclk]
  port :soclk => [:dff_rd_en, :soclk]
  port [:dff_rd_en, :mq] => :rd_en_d1
  port [:dff_rd_en, :mq_l] => :mq_l_rd_en_unused
  port [:dff_rd_en, :scan_out] => :dff_rd_en_scanout
  port [:dff_rd_en, :q] => :q_rd_en_unused
  port [:dff_rd_en, :q_l] => :q_l_rd_en_unused

  instance :dff_wr_addr, N2DvaDp32x32CustMsffCtlMacroWidth5
  port :wr_addr => [:dff_wr_addr, :din]
  port :l1clk_in => [:dff_wr_addr, :l1clk]
  port :dff_wr_addr_scanin => [:dff_wr_addr, :scan_in]
  port :siclk => [:dff_wr_addr, :siclk]
  port :soclk => [:dff_wr_addr, :soclk]
  port [:dff_wr_addr, :dout] => :dff_wr_addr_dout
  port [:dff_wr_addr, :scan_out] => :dff_wr_addr_scanout

  instance :dff_din, N2DvaDp32x32CustMsffCtlMacroWidth32
  port :din => [:dff_din, :din]
  port :l1clk_in => [:dff_din, :l1clk]
  port :dff_din_scanin => [:dff_din, :scan_in]
  port :siclk => [:dff_din, :siclk]
  port :soclk => [:dff_din, :soclk]
  port [:dff_din, :dout] => :dff_din_dout
  port [:dff_din, :scan_out] => :dff_din_scanout

  instance :wr_inh_inv, N2DvaDp32x32CustInvMacroWidth1
  port :tcu_array_wr_inhibit => [:wr_inh_inv, :din]
  port [:wr_inh_inv, :dout] => :wr_inhibit_

  instance :wr_and, N2DvaDp32x32CustAndMacroWidth2
  port :wr_and_din0 => [:wr_and, :din0]
  port :wr_and_din1 => [:wr_and, :din1]
  port [:wr_and, :dout] => :wr_and_dout

  instance :array, N2DvaDp32x32Array
  port :l1clk_free => [:array, :clk]
  port :rd_addr_d1 => [:array, :rd_addr]
  port :wr_addr_d1 => [:array, :wr_addr]
  port :din_d1 => [:array, :din]
  port :bit_wen_d1 => [:array, :bit_wen]
  port :rd_en_qual => [:array, :rd_en]
  port :wr_en_qual => [:array, :wr_en]
  port [:array, :dout] => :array_dout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    dff_bit_en_scanin <= scan_in
    dff_wr_en_scanin <= dff_bit_en_scanout
    dff_rd_addr_scanin <= dff_wr_en_scanout
    dff_rd_en_scanin <= dff_rd_addr_scanout
    dff_wr_addr_scanin <= dff_rd_en_scanout
    dff_din_scanin <= dff_wr_addr_scanout
    scan_out <= dff_din_scanout
    bit_wen_d1 <= dff_bit_en_dout
    rd_addr_d1 <= dff_rd_addr_mq
    mq_l_rd_addr_unused <= dff_rd_addr_mq_l
    q_rd_addr_unused <= dff_rd_addr_q
    q_l_rd_addr_unused <= dff_rd_addr_q_l
    wr_addr_d1 <= dff_wr_addr_dout
    din_d1 <= dff_din_dout
    wr_and_din0 <= cat(wr_en_d1, rd_en_d1)
    wr_and_din1 <= cat(wr_inhibit_, wr_inhibit_)
    rd_en_qual <= wr_and_dout[0]
    wr_en_qual <= wr_and_dout[1]
    dout <= array_dout
  end
end
