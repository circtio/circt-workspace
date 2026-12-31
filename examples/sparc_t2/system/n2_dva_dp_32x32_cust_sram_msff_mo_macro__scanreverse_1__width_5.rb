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

# libs/n2sram/dp/n2_dva_dp_32x32_cust_l/n2_dva_dp_32x32_cust/rtl/n2_dva_dp_32x32_cust.v:438 (fixed configuration)
class N2DvaDp32x32CustSramMsffMoMacroScanreverse1Width5 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_dva_dp_32x32_cust_sram_msff_mo_macro__scanreverse_1__width_5"
  end

  input :d, width: 5
  input :scan_in
  input :l1clk
  input :and_clk
  input :siclk
  input :soclk
  output :mq, width: 5
  output :mq_l, width: 5
  output :scan_out
  output :q, width: 5
  output :q_l, width: 5

  wire :so, width: 4
  wire :d0_0_mq, width: 5
  wire :d0_0_mq_l, width: 5
  wire :d0_0_q, width: 5
  wire :d0_0_q_l, width: 5
  wire :d0_0_so, width: 5
  wire :d0_0_si, width: 5

  instance :d0_0, NewDlata, SIZE: 5
  port :and_clk => [:d0_0, :and_clk]
  port [:d0_0, :mq] => :d0_0_mq
  port [:d0_0, :mq_l] => :d0_0_mq_l
  port [:d0_0, :q] => :d0_0_q
  port [:d0_0, :q_l] => :d0_0_q_l
  port [:d0_0, :so] => :d0_0_so
  port :d => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk => [:d0_0, :siclk]
  port :soclk => [:d0_0, :soclk]

  behavior do
    mq <= d0_0_mq
    mq_l <= d0_0_mq_l
    q <= d0_0_q
    q_l <= d0_0_q_l
    so <= d0_0_so[3..0]
    scan_out <= d0_0_so[4]
    d0_0_si <= cat(so, scan_in)
  end
end
