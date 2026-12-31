# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_fls_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_fls_ctl.v:7189 (fixed configuration)
class TluFlsCtlMsffCtlMacroScanreverse1Width16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_fls_ctl_msff_ctl_macro__scanreverse_1__width_16"
  end

  input :din, width: 16
  input :l1clk
  input :scan_in
  input :siclk
  input :soclk
  output :dout, width: 16
  output :scan_out

  wire :fdin, width: 16
  wire :so, width: 15
  wire :d0_0_q, width: 16
  wire :d0_0_so, width: 16
  wire :d0_0_si, width: 16

  instance :d0_0, Dff18
  port [:d0_0, :q] => :d0_0_q
  port [:d0_0, :so] => :d0_0_so
  port :fdin => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk => [:d0_0, :siclk]
  port :soclk => [:d0_0, :soclk]

  behavior do
    fdin <= din
    dout <= d0_0_q
    so <= d0_0_so[14..0]
    scan_out <= d0_0_so[15]
    d0_0_si <= cat(so, scan_in)
  end
end
