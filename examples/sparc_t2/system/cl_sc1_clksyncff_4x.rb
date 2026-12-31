# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cl_sc1.v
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

# libs/cl/cl_sc1/cl_sc1.v:5925 (fixed configuration)
class ClSc1Clksyncff4x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cl_sc1_clksyncff_4x"
  end

  input :l1clk
  input :d
  input :si
  input :siclk
  input :soclk
  output :q
  output :so

  wire :q1o
  wire :slo

  instance :xx0, ClSc1Msff4x
  port [:xx0, :q] => :q1o
  port [:xx0, :so] => :slo
  port :d => [:xx0, :d]
  port :l1clk => [:xx0, :l1clk]
  port :si => [:xx0, :si]
  port :siclk => [:xx0, :siclk]
  port :soclk => [:xx0, :soclk]

  instance :xx1, ClSc1Msff4x
  port [:xx1, :q] => :q
  port [:xx1, :so] => :so
  port :q1o => [:xx1, :d]
  port :l1clk => [:xx1, :l1clk]
  port :slo => [:xx1, :si]
  port :siclk => [:xx1, :siclk]
  port :soclk => [:xx1, :soclk]
end
