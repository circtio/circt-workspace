# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_dcd_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_dcd_dp.v:484 (fixed configuration)
class LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts8Stack8cWidth8 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dcd_dp_mux_macro__buffsel_none__mux_aonpe__ports_8__stack_8c__width_8"
  end

  input :din0, width: 8
  input :sel0
  input :din1, width: 8
  input :sel1
  input :din2, width: 8
  input :sel2
  input :din3, width: 8
  input :sel3
  input :din4, width: 8
  input :sel4
  input :din5, width: 8
  input :sel5
  input :din6, width: 8
  input :sel6
  input :din7, width: 8
  input :sel7
  output :dout, width: 8

  wire :d0_0_dout, width: 8

  instance :d0_0, Mux8s149
  port [:d0_0, :dout] => :d0_0_dout
  port :din0 => [:d0_0, :in0]
  port :din1 => [:d0_0, :in1]
  port :din2 => [:d0_0, :in2]
  port :din3 => [:d0_0, :in3]
  port :din4 => [:d0_0, :in4]
  port :din5 => [:d0_0, :in5]
  port :din6 => [:d0_0, :in6]
  port :din7 => [:d0_0, :in7]
  port :sel0 => [:d0_0, :sel0]
  port :sel1 => [:d0_0, :sel1]
  port :sel2 => [:d0_0, :sel2]
  port :sel3 => [:d0_0, :sel3]
  port :sel4 => [:d0_0, :sel4]
  port :sel5 => [:d0_0, :sel5]
  port :sel6 => [:d0_0, :sel6]
  port :sel7 => [:d0_0, :sel7]

  behavior do
    dout <= d0_0_dout
  end
end
