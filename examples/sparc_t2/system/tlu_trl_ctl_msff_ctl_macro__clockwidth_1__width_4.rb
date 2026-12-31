# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_trl_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_trl_ctl.v:7597 (fixed configuration)
class TluTrlCtlMsffCtlMacroClockwidth1Width4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_trl_ctl_msff_ctl_macro__clockwidth_1__width_4"
  end

  input :din, width: 4
  input :l1clk, width: 4
  input :scan_in
  input :siclk
  input :soclk
  output :dout, width: 4
  output :scan_out

  wire :fdin, width: 4
  wire :sout, width: 3
  wire :d0_0_q
  wire :d0_0_d
  wire :d0_0_l1clk
  wire :d0_0_si
  wire :d0_1_q
  wire :d0_1_so
  wire :d0_1_d
  wire :d0_1_l1clk
  wire :d0_1_si
  wire :d0_2_q
  wire :d0_2_so
  wire :d0_2_d
  wire :d0_2_l1clk
  wire :d0_2_si
  wire :d0_3_q
  wire :d0_3_so
  wire :d0_3_d
  wire :d0_3_l1clk

  instance :d0_0, ClSc1Msff4x
  port [:d0_0, :q] => :d0_0_q
  port [:d0_0, :so] => :scan_out
  port :d0_0_d => [:d0_0, :d]
  port :d0_0_l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk => [:d0_0, :siclk]
  port :soclk => [:d0_0, :soclk]

  instance :d0_1, ClSc1Msff4x
  port [:d0_1, :q] => :d0_1_q
  port [:d0_1, :so] => :d0_1_so
  port :d0_1_d => [:d0_1, :d]
  port :d0_1_l1clk => [:d0_1, :l1clk]
  port :d0_1_si => [:d0_1, :si]
  port :siclk => [:d0_1, :siclk]
  port :soclk => [:d0_1, :soclk]

  instance :d0_2, ClSc1Msff4x
  port [:d0_2, :q] => :d0_2_q
  port [:d0_2, :so] => :d0_2_so
  port :d0_2_d => [:d0_2, :d]
  port :d0_2_l1clk => [:d0_2, :l1clk]
  port :d0_2_si => [:d0_2, :si]
  port :siclk => [:d0_2, :siclk]
  port :soclk => [:d0_2, :soclk]

  instance :d0_3, ClSc1Msff4x
  port [:d0_3, :q] => :d0_3_q
  port [:d0_3, :so] => :d0_3_so
  port :d0_3_d => [:d0_3, :d]
  port :d0_3_l1clk => [:d0_3, :l1clk]
  port :scan_in => [:d0_3, :si]
  port :siclk => [:d0_3, :siclk]
  port :soclk => [:d0_3, :soclk]

  behavior do
    fdin <= din
    d0_0_d <= fdin[0]
    d0_0_l1clk <= l1clk[0]
    d0_0_si <= d0_1_so
    d0_1_d <= fdin[1]
    d0_1_l1clk <= l1clk[1]
    d0_1_si <= d0_2_so
    d0_2_d <= fdin[2]
    d0_2_l1clk <= l1clk[2]
    d0_2_si <= d0_3_so
    d0_3_d <= fdin[3]
    d0_3_l1clk <= l1clk[3]
    dout <= cat(d0_3_q, d0_2_q, d0_1_q, d0_0_q)
    sout <= cat(d0_3_so, d0_2_so, d0_1_so)
  end
end
