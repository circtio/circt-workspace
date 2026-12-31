# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_icd_sp_16p5kb_cust.v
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

# libs/tisram/core/n2_icd_sp_16p5kb_cust_l/n2_icd_sp_16p5kb_cust/rtl/n2_icd_sp_16p5kb_cust.v:3944 (fixed configuration)
class N2IcdSp16p5kbCustTisramMsffMacroWidth9 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_icd_sp_16p5kb_cust_tisram_msff_macro__width_9"
  end

  input :d, width: 9
  input :scan_in
  input :l1clk
  input :siclk
  input :soclk
  output :scan_out
  output :latout, width: 9
  output :latout_l, width: 9

  wire :so, width: 8
  wire :d0_0_latout, width: 9
  wire :d0_0_latout_l, width: 9
  wire :d0_0_so, width: 9
  wire :d0_0_si, width: 9

  instance :d0_0, TisramMsff247, SIZE: 9
  port [:d0_0, :latout] => :d0_0_latout
  port [:d0_0, :latout_l] => :d0_0_latout_l
  port [:d0_0, :so] => :d0_0_so
  port :d => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk => [:d0_0, :siclk]
  port :soclk => [:d0_0, :soclk]

  behavior do
    latout <= d0_0_latout
    latout_l <= d0_0_latout_l
    scan_out <= d0_0_so[0]
    so <= d0_0_so[8..1]
    d0_0_si <= cat(scan_in, so)
  end
end
