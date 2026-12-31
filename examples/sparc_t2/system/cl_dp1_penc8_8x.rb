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

# libs/cl/cl_dp1/cl_dp1.v:10322 (fixed configuration)
class ClDp1Penc88x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cl_dp1_penc8_8x"
  end

  input :sel0
  input :sel1
  input :sel2
  input :sel3
  input :sel4
  input :sel5
  input :sel6
  input :test
  output :psel0
  output :psel1
  output :psel2
  output :psel3
  output :psel4
  output :psel5
  output :psel6
  output :psel7

  behavior do
    psel0 <= sel0
    psel1 <= (((~sel0) & sel1) & test)
    psel2 <= (((~sel0) & (~sel1)) & sel2)
    psel3 <= ((((~sel0) & (~sel1)) & (~sel2)) & sel3)
    psel4 <= (((((~sel0) & (~sel1)) & (~sel2)) & (~sel3)) & sel4)
    psel5 <= ((((((~sel0) & (~sel1)) & (~sel2)) & (~sel3)) & (~sel4)) & sel5)
    psel6 <= (((((((~sel0) & (~sel1)) & (~sel2)) & (~sel3)) & (~sel4)) & (~sel5)) & sel6)
    psel7 <= (((((((~sel0) & (~sel1)) & (~sel2)) & (~sel3)) & (~sel4)) & (~sel5)) & (~sel6))
  end
end
