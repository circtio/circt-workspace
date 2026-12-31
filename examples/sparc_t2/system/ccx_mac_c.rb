# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cl_rtl_ext.v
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

# libs/cl/cl_rtl_ext.v:1512 (fixed configuration)
class CcxMacC < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_mac_c"
  end

  input :l1clk0
  input :l1clk1
  input :siclk
  input :soclk
  input :grant_x
  input :data_a, width: 10
  input :data_crit_x_l, width: 10
  input :data_ncrit_x_l, width: 10
  output :data_x_l, width: 10
  input :qsel0_buf
  input :shift_buf
  input :si
  output :so

  wire :msff1_so, width: 10
  wire :msff1_si, width: 10
  wire :msff0_so, width: 10
  wire :msff0_si, width: 10
  wire :q1, width: 10
  wire :q0, width: 10
  wire :q0_in, width: 10
  wire :x4, width: 10
  wire :x5, width: 10
  wire :msff1_q, width: 10
  wire :msff1_so_2, width: 10
  wire :msff0_q, width: 10
  wire :msff0_so_2, width: 10

  instance :msff1, Dff11
  port [:msff1, :q] => :msff1_q
  port [:msff1, :so] => :msff1_so_2
  port :data_a => [:msff1, :d]
  port :l1clk1 => [:msff1, :l1clk]
  port :msff1_si => [:msff1, :si]
  port :siclk => [:msff1, :siclk]
  port :soclk => [:msff1, :soclk]

  instance :msff0, Dff11
  port [:msff0, :q] => :msff0_q
  port [:msff0, :so] => :msff0_so_2
  port :q0_in => [:msff0, :d]
  port :l1clk0 => [:msff0, :l1clk]
  port :msff0_si => [:msff0, :si]
  port :siclk => [:msff0, :siclk]
  port :soclk => [:msff0, :soclk]

  behavior do
    q0_in <= ((qsel0_buf.replicate(10) & data_a) | (shift_buf.replicate(10) & q1))
    x4 <= (~(q0 & grant_x.replicate(10)))
    x5 <= (~((x4 & data_crit_x_l) & data_ncrit_x_l))
    data_x_l <= (~x5)
    msff1_si <= cat(msff0_so[8..5], si, msff0_so[3..0], msff0_so[9])
    msff0_si <= msff1_so
    so <= msff0_so[4]
    q1 <= msff1_q
    msff1_so <= msff1_so_2
    q0 <= msff0_q
    msff0_so <= msff0_so_2
  end
end
