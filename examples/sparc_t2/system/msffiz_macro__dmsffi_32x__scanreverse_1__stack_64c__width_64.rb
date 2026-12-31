# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_bfd_dp.v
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

# design/sys/iop/ccx/rtl/cpx_bfd_dp.v:830 (fixed configuration)
class MsffizMacroDmsffi32xScanreverse1Stack64cWidth64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "msffiz_macro__dmsffi_32x__scanreverse_1__stack_64c__width_64"
  end

  input :din, width: 64
  input :clk
  input :en
  input :se
  input :scan_in
  input :siclk
  input :soclk
  input :pce_ov
  input :stop
  output :dout_l, width: 64
  output :scan_out

  wire :l1clk
  wire :siclk_out
  wire :soclk_out
  wire :so, width: 63
  wire :d0_0_q_l, width: 64
  wire :d0_0_so, width: 64
  wire :d0_0_si, width: 64

  instance :c0_0, ClDp1L1hdr8x
  port [:c0_0, :l1clk] => :l1clk
  port :clk => [:c0_0, :l2clk]
  port :se => [:c0_0, :se]
  port :en => [:c0_0, :pce]
  port :pce_ov => [:c0_0, :pce_ov]
  port :stop => [:c0_0, :stop]
  port :siclk => [:c0_0, :aclk]
  port :soclk => [:c0_0, :bclk]
  port [:c0_0, :siclk_out] => :siclk_out
  port [:c0_0, :soclk_out] => :soclk_out

  instance :d0_0, MsffizDp, SIZE: 64
  port [:d0_0, :q_l] => :d0_0_q_l
  port [:d0_0, :so] => :d0_0_so
  port :din => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk_out => [:d0_0, :siclk]
  port :soclk_out => [:d0_0, :soclk]

  behavior do
    dout_l <= d0_0_q_l
    so <= d0_0_so[62..0]
    scan_out <= d0_0_so[63]
    d0_0_si <= cat(so, scan_in)
  end
end
