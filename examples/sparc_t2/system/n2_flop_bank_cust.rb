# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_flop_bank_cust.v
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

# libs/clk/n2_flop_bank_cust_l/n2_flop_bank_cust/rtl/n2_flop_bank_cust.v:35 (fixed configuration)
class N2FlopBankCust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_flop_bank_cust"
  end

  input :l2clk
  input :scan_in
  output :scan_out
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_scan_en
  input :tcu_pce_ov
  input :local_stop
  output :data_out, width: 16
  input :data_in, width: 16

  wire :siclk
  wire :soclk
  wire :se
  wire :pce_ov
  wire :l1clk
  wire :datain_ff_scanin
  wire :datain_ff_scanout
  wire :fdin, width: 15
  wire :flop_out, width: 16
  wire :buf_15__in
  wire :buf_15__out
  wire :buf_14__in
  wire :buf_14__out
  wire :buf_13__in
  wire :buf_13__out
  wire :buf_12__in
  wire :buf_12__out
  wire :buf_11__in
  wire :buf_11__out
  wire :buf_10__in
  wire :buf_10__out
  wire :buf_9__in
  wire :buf_9__out
  wire :buf_8__in
  wire :buf_8__out
  wire :buf_7__in
  wire :buf_7__out
  wire :buf_6__in
  wire :buf_6__out
  wire :buf_5__in
  wire :buf_5__out
  wire :buf_4__in
  wire :buf_4__out
  wire :buf_3__in
  wire :buf_3__out
  wire :buf_2__in
  wire :buf_2__out
  wire :buf_1__in
  wire :buf_1__out
  wire :buf_0__in
  wire :buf_0__out
  wire :c_0_pce
  wire :d0_0_q
  wire :d0_0_so
  wire :d0_0_d
  wire :d0_1_q
  wire :d0_1_so
  wire :d0_1_d
  wire :d0_1_si
  wire :d0_2_q
  wire :d0_2_so
  wire :d0_2_d
  wire :d0_2_si
  wire :d0_3_q
  wire :d0_3_so
  wire :d0_3_d
  wire :d0_3_si
  wire :d0_4_q
  wire :d0_4_so
  wire :d0_4_d
  wire :d0_4_si
  wire :d0_5_q
  wire :d0_5_so
  wire :d0_5_d
  wire :d0_5_si
  wire :d0_6_q
  wire :d0_6_so
  wire :d0_6_d
  wire :d0_6_si
  wire :d0_7_q
  wire :d0_7_so
  wire :d0_7_d
  wire :d0_7_si
  wire :d0_8_q
  wire :d0_8_so
  wire :d0_8_d
  wire :d0_8_si
  wire :d0_9_q
  wire :d0_9_so
  wire :d0_9_d
  wire :d0_9_si
  wire :d0_10_q
  wire :d0_10_so
  wire :d0_10_d
  wire :d0_10_si
  wire :d0_11_q
  wire :d0_11_so
  wire :d0_11_d
  wire :d0_11_si
  wire :d0_12_q
  wire :d0_12_so
  wire :d0_12_d
  wire :d0_12_si
  wire :d0_13_q
  wire :d0_13_so
  wire :d0_13_d
  wire :d0_13_si
  wire :d0_14_q
  wire :d0_14_so
  wire :d0_14_d
  wire :d0_14_si
  wire :d0_15_q
  wire :d0_15_d
  wire :d0_15_si

  instance :buf_15_, ClU1Buf32x
  port :buf_15__in => [:buf_15_, :_in]
  port [:buf_15_, :out] => :buf_15__out

  instance :buf_14_, ClU1Buf32x
  port :buf_14__in => [:buf_14_, :_in]
  port [:buf_14_, :out] => :buf_14__out

  instance :buf_13_, ClU1Buf32x
  port :buf_13__in => [:buf_13_, :_in]
  port [:buf_13_, :out] => :buf_13__out

  instance :buf_12_, ClU1Buf32x
  port :buf_12__in => [:buf_12_, :_in]
  port [:buf_12_, :out] => :buf_12__out

  instance :buf_11_, ClU1Buf32x
  port :buf_11__in => [:buf_11_, :_in]
  port [:buf_11_, :out] => :buf_11__out

  instance :buf_10_, ClU1Buf32x
  port :buf_10__in => [:buf_10_, :_in]
  port [:buf_10_, :out] => :buf_10__out

  instance :buf_9_, ClU1Buf32x
  port :buf_9__in => [:buf_9_, :_in]
  port [:buf_9_, :out] => :buf_9__out

  instance :buf_8_, ClU1Buf32x
  port :buf_8__in => [:buf_8_, :_in]
  port [:buf_8_, :out] => :buf_8__out

  instance :buf_7_, ClU1Buf32x
  port :buf_7__in => [:buf_7_, :_in]
  port [:buf_7_, :out] => :buf_7__out

  instance :buf_6_, ClU1Buf32x
  port :buf_6__in => [:buf_6_, :_in]
  port [:buf_6_, :out] => :buf_6__out

  instance :buf_5_, ClU1Buf32x
  port :buf_5__in => [:buf_5_, :_in]
  port [:buf_5_, :out] => :buf_5__out

  instance :buf_4_, ClU1Buf32x
  port :buf_4__in => [:buf_4_, :_in]
  port [:buf_4_, :out] => :buf_4__out

  instance :buf_3_, ClU1Buf32x
  port :buf_3__in => [:buf_3_, :_in]
  port [:buf_3_, :out] => :buf_3__out

  instance :buf_2_, ClU1Buf32x
  port :buf_2__in => [:buf_2_, :_in]
  port [:buf_2_, :out] => :buf_2__out

  instance :buf_1_, ClU1Buf32x
  port :buf_1__in => [:buf_1_, :_in]
  port [:buf_1_, :out] => :buf_1__out

  instance :buf_0_, ClU1Buf32x
  port :buf_0__in => [:buf_0_, :_in]
  port [:buf_0_, :out] => :buf_0__out

  instance :c_0, ClSc1L1hdr32x
  port :l2clk => [:c_0, :l2clk]
  port :se => [:c_0, :se]
  port :c_0_pce => [:c_0, :pce]
  port :pce_ov => [:c_0, :pce_ov]
  port :local_stop => [:c_0, :stop]
  port [:c_0, :l1clk] => :l1clk

  instance :d0_0, ClSc1Msff8x
  port [:d0_0, :q] => :d0_0_q
  port [:d0_0, :so] => :d0_0_so
  port :d0_0_d => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :scan_in => [:d0_0, :si]
  port :tcu_aclk => [:d0_0, :siclk]
  port :tcu_bclk => [:d0_0, :soclk]

  instance :d0_1, ClSc1Msff8x
  port [:d0_1, :q] => :d0_1_q
  port [:d0_1, :so] => :d0_1_so
  port :d0_1_d => [:d0_1, :d]
  port :l1clk => [:d0_1, :l1clk]
  port :d0_1_si => [:d0_1, :si]
  port :tcu_aclk => [:d0_1, :siclk]
  port :tcu_bclk => [:d0_1, :soclk]

  instance :d0_2, ClSc1Msff8x
  port [:d0_2, :q] => :d0_2_q
  port [:d0_2, :so] => :d0_2_so
  port :d0_2_d => [:d0_2, :d]
  port :l1clk => [:d0_2, :l1clk]
  port :d0_2_si => [:d0_2, :si]
  port :tcu_aclk => [:d0_2, :siclk]
  port :tcu_bclk => [:d0_2, :soclk]

  instance :d0_3, ClSc1Msff8x
  port [:d0_3, :q] => :d0_3_q
  port [:d0_3, :so] => :d0_3_so
  port :d0_3_d => [:d0_3, :d]
  port :l1clk => [:d0_3, :l1clk]
  port :d0_3_si => [:d0_3, :si]
  port :tcu_aclk => [:d0_3, :siclk]
  port :tcu_bclk => [:d0_3, :soclk]

  instance :d0_4, ClSc1Msff8x
  port [:d0_4, :q] => :d0_4_q
  port [:d0_4, :so] => :d0_4_so
  port :d0_4_d => [:d0_4, :d]
  port :l1clk => [:d0_4, :l1clk]
  port :d0_4_si => [:d0_4, :si]
  port :tcu_aclk => [:d0_4, :siclk]
  port :tcu_bclk => [:d0_4, :soclk]

  instance :d0_5, ClSc1Msff8x
  port [:d0_5, :q] => :d0_5_q
  port [:d0_5, :so] => :d0_5_so
  port :d0_5_d => [:d0_5, :d]
  port :l1clk => [:d0_5, :l1clk]
  port :d0_5_si => [:d0_5, :si]
  port :tcu_aclk => [:d0_5, :siclk]
  port :tcu_bclk => [:d0_5, :soclk]

  instance :d0_6, ClSc1Msff8x
  port [:d0_6, :q] => :d0_6_q
  port [:d0_6, :so] => :d0_6_so
  port :d0_6_d => [:d0_6, :d]
  port :l1clk => [:d0_6, :l1clk]
  port :d0_6_si => [:d0_6, :si]
  port :tcu_aclk => [:d0_6, :siclk]
  port :tcu_bclk => [:d0_6, :soclk]

  instance :d0_7, ClSc1Msff8x
  port [:d0_7, :q] => :d0_7_q
  port [:d0_7, :so] => :d0_7_so
  port :d0_7_d => [:d0_7, :d]
  port :l1clk => [:d0_7, :l1clk]
  port :d0_7_si => [:d0_7, :si]
  port :tcu_aclk => [:d0_7, :siclk]
  port :tcu_bclk => [:d0_7, :soclk]

  instance :d0_8, ClSc1Msff8x
  port [:d0_8, :q] => :d0_8_q
  port [:d0_8, :so] => :d0_8_so
  port :d0_8_d => [:d0_8, :d]
  port :l1clk => [:d0_8, :l1clk]
  port :d0_8_si => [:d0_8, :si]
  port :tcu_aclk => [:d0_8, :siclk]
  port :tcu_bclk => [:d0_8, :soclk]

  instance :d0_9, ClSc1Msff8x
  port [:d0_9, :q] => :d0_9_q
  port [:d0_9, :so] => :d0_9_so
  port :d0_9_d => [:d0_9, :d]
  port :l1clk => [:d0_9, :l1clk]
  port :d0_9_si => [:d0_9, :si]
  port :tcu_aclk => [:d0_9, :siclk]
  port :tcu_bclk => [:d0_9, :soclk]

  instance :d0_10, ClSc1Msff8x
  port [:d0_10, :q] => :d0_10_q
  port [:d0_10, :so] => :d0_10_so
  port :d0_10_d => [:d0_10, :d]
  port :l1clk => [:d0_10, :l1clk]
  port :d0_10_si => [:d0_10, :si]
  port :tcu_aclk => [:d0_10, :siclk]
  port :tcu_bclk => [:d0_10, :soclk]

  instance :d0_11, ClSc1Msff8x
  port [:d0_11, :q] => :d0_11_q
  port [:d0_11, :so] => :d0_11_so
  port :d0_11_d => [:d0_11, :d]
  port :l1clk => [:d0_11, :l1clk]
  port :d0_11_si => [:d0_11, :si]
  port :tcu_aclk => [:d0_11, :siclk]
  port :tcu_bclk => [:d0_11, :soclk]

  instance :d0_12, ClSc1Msff8x
  port [:d0_12, :q] => :d0_12_q
  port [:d0_12, :so] => :d0_12_so
  port :d0_12_d => [:d0_12, :d]
  port :l1clk => [:d0_12, :l1clk]
  port :d0_12_si => [:d0_12, :si]
  port :tcu_aclk => [:d0_12, :siclk]
  port :tcu_bclk => [:d0_12, :soclk]

  instance :d0_13, ClSc1Msff8x
  port [:d0_13, :q] => :d0_13_q
  port [:d0_13, :so] => :d0_13_so
  port :d0_13_d => [:d0_13, :d]
  port :l1clk => [:d0_13, :l1clk]
  port :d0_13_si => [:d0_13, :si]
  port :tcu_aclk => [:d0_13, :siclk]
  port :tcu_bclk => [:d0_13, :soclk]

  instance :d0_14, ClSc1Msff8x
  port [:d0_14, :q] => :d0_14_q
  port [:d0_14, :so] => :d0_14_so
  port :d0_14_d => [:d0_14, :d]
  port :l1clk => [:d0_14, :l1clk]
  port :d0_14_si => [:d0_14, :si]
  port :tcu_aclk => [:d0_14, :siclk]
  port :tcu_bclk => [:d0_14, :soclk]

  instance :d0_15, ClSc1Msff8x
  port [:d0_15, :q] => :d0_15_q
  port [:d0_15, :so] => :scan_out
  port :d0_15_d => [:d0_15, :d]
  port :l1clk => [:d0_15, :l1clk]
  port :d0_15_si => [:d0_15, :si]
  port :tcu_aclk => [:d0_15, :siclk]
  port :tcu_bclk => [:d0_15, :soclk]

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    buf_15__in <= d0_15_q
    buf_14__in <= d0_14_q
    buf_13__in <= d0_13_q
    buf_12__in <= d0_12_q
    buf_11__in <= d0_11_q
    buf_10__in <= d0_10_q
    buf_9__in <= d0_9_q
    buf_8__in <= d0_8_q
    buf_7__in <= d0_7_q
    buf_6__in <= d0_6_q
    buf_5__in <= d0_5_q
    buf_4__in <= d0_4_q
    buf_3__in <= d0_3_q
    buf_2__in <= d0_2_q
    buf_1__in <= d0_1_q
    buf_0__in <= d0_0_q
    c_0_pce <= lit(1, width: 1)
    d0_0_d <= data_in[0]
    d0_1_d <= data_in[1]
    d0_1_si <= d0_0_so
    d0_2_d <= data_in[2]
    d0_2_si <= d0_1_so
    d0_3_d <= data_in[3]
    d0_3_si <= d0_2_so
    d0_4_d <= data_in[4]
    d0_4_si <= d0_3_so
    d0_5_d <= data_in[5]
    d0_5_si <= d0_4_so
    d0_6_d <= data_in[6]
    d0_6_si <= d0_5_so
    d0_7_d <= data_in[7]
    d0_7_si <= d0_6_so
    d0_8_d <= data_in[8]
    d0_8_si <= d0_7_so
    d0_9_d <= data_in[9]
    d0_9_si <= d0_8_so
    d0_10_d <= data_in[10]
    d0_10_si <= d0_9_so
    d0_11_d <= data_in[11]
    d0_11_si <= d0_10_so
    d0_12_d <= data_in[12]
    d0_12_si <= d0_11_so
    d0_13_d <= data_in[13]
    d0_13_si <= d0_12_so
    d0_14_d <= data_in[14]
    d0_14_si <= d0_13_so
    d0_15_d <= data_in[15]
    d0_15_si <= d0_14_so
    data_out <= cat(
      buf_15__out, buf_14__out, buf_13__out, buf_12__out, buf_11__out, buf_10__out, buf_9__out,
      buf_8__out, buf_7__out, buf_6__out, buf_5__out, buf_4__out, buf_3__out, buf_2__out, buf_1__out,
      buf_0__out
    )
    flop_out <= cat(
      d0_15_q, d0_14_q, d0_13_q, d0_12_q, d0_11_q, d0_10_q, d0_9_q, d0_8_q, d0_7_q, d0_6_q, d0_5_q,
      d0_4_q, d0_3_q, d0_2_q, d0_1_q, d0_0_q
    )
    fdin <= cat(
      d0_14_so, d0_13_so, d0_12_so, d0_11_so, d0_10_so, d0_9_so, d0_8_so, d0_7_so, d0_6_so, d0_5_so,
      d0_4_so, d0_3_so, d0_2_so, d0_1_so, d0_0_so
    )
  end
end
