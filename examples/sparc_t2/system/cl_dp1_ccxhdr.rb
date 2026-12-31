# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cl_dp1.v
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

# libs/cl/cl_dp1/cl_dp1.v:10561 (fixed configuration)
class ClDp1Ccxhdr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cl_dp1_ccxhdr"
  end

  input :l2clk
  input :pce0
  input :pce1
  input :pce_ov
  input :stop
  input :siclk_in
  input :soclk_in
  output :siclk_out
  output :soclk_out
  output :l1clk0
  output :l1clk1
  input :se
  input :si
  output :so
  input :l1clk
  input :grant_a
  output :grant_x
  input :qsel0
  output :qsel0_buf
  input :shift
  output :shift_buf

  wire :siclk_out_unused
  wire :soclk_out_unused

  instance :hdr0, ClDp1CcxL1hdr16x
  port [:hdr0, :l1clk] => :l1clk0
  port :l2clk => [:hdr0, :l2clk]
  port :se => [:hdr0, :se]
  port :pce0 => [:hdr0, :pce]
  port :pce_ov => [:hdr0, :pce_ov]
  port :stop => [:hdr0, :stop]
  port :siclk_in => [:hdr0, :aclk]
  port :soclk_in => [:hdr0, :bclk]
  port [:hdr0, :siclk_out] => :siclk_out
  port [:hdr0, :soclk_out] => :soclk_out

  instance :hdr1, ClDp1CcxL1hdr16x
  port [:hdr1, :l1clk] => :l1clk1
  port :l2clk => [:hdr1, :l2clk]
  port :se => [:hdr1, :se]
  port :pce1 => [:hdr1, :pce]
  port :pce_ov => [:hdr1, :pce_ov]
  port :stop => [:hdr1, :stop]
  port :siclk_in => [:hdr1, :aclk]
  port :soclk_in => [:hdr1, :bclk]
  port [:hdr1, :siclk_out] => :siclk_out_unused
  port [:hdr1, :soclk_out] => :soclk_out_unused

  instance :msff1, ClDp1CcxMsff16x
  port [:msff1, :q] => :grant_x
  port [:msff1, :so] => :so
  port :grant_a => [:msff1, :d]
  port :l1clk => [:msff1, :l1clk]
  port :si => [:msff1, :si]
  port :siclk_out => [:msff1, :siclk]
  port :soclk_out => [:msff1, :soclk]

  behavior do
    qsel0_buf <= qsel0
    shift_buf <= shift
  end
end
