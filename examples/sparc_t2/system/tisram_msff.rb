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

# libs/cl/cl_rtl_ext.v:943 (reusable configuration)
class TisramMsff < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tisram_msff"
  end

  parameter :SIZE, default: 1

  output :latout, width: :SIZE
  output :latout_l, width: :SIZE
  output :so, width: :SIZE
  input :d, width: :SIZE
  input :l1clk
  input :si, width: :SIZE
  input :siclk
  input :soclk

  wire :m, width: :SIZE
  wire :s, width: :SIZE
  wire :si_unused, width: :SIZE
  wire :soclk_unused

  def self.define_logic
    behavior do
      si_unused <= si
      soclk_unused <= soclk
      _m_1 = mux((siclk & l1clk), si, mux(((siclk.resize(32) == lit(0, width: 32)) & (l1clk.resize(32) == lit(0, width: 32))), d, m))
      m <= mux((siclk & (~l1clk)), lit(0, width: param(:SIZE)), _m_1)
      latout <= m
      latout_l <= (~m)
      so <= lit(0, width: param(:SIZE))
    end
  end

  define_logic
end
