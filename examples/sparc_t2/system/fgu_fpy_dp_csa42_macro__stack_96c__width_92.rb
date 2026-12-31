# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fpy_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fpy_dp.v:5538 (fixed configuration)
class FguFpyDpCsa42MacroStack96cWidth92 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fpy_dp_csa42_macro__stack_96c__width_92"
  end

  input :i0, width: 92
  input :i1, width: 92
  input :i2, width: 92
  input :i3, width: 92
  input :cin
  output :cout
  output :carry, width: 92
  output :sum, width: 92

  wire :d0_0_sum, width: 92
  wire :d0_0_carry, width: 92

  instance :d0_0, Csa42110
  port [:d0_0, :sum] => :d0_0_sum
  port [:d0_0, :carry] => :d0_0_carry
  port [:d0_0, :cout] => :cout
  port :cin => [:d0_0, :cin]
  port :i0 => [:d0_0, :in0]
  port :i1 => [:d0_0, :in1]
  port :i2 => [:d0_0, :in2]
  port :i3 => [:d0_0, :in3]

  behavior do
    sum <= d0_0_sum
    carry <= d0_0_carry
  end
end
