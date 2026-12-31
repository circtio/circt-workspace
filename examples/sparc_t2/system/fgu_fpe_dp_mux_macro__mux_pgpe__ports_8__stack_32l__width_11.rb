# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fpe_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fpe_dp.v:835 (fixed configuration)
class FguFpeDpMuxMacroMuxPgpePorts8Stack32lWidth11 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fpe_dp_mux_macro__mux_pgpe__ports_8__stack_32l__width_11"
  end

  input :din0, width: 11
  input :din1, width: 11
  input :din2, width: 11
  input :din3, width: 11
  input :din4, width: 11
  input :din5, width: 11
  input :din6, width: 11
  input :din7, width: 11
  input :sel0
  input :sel1
  input :sel2
  input :sel3
  input :sel4
  input :sel5
  input :sel6
  input :muxtst
  input :test
  output :dout, width: 11

  wire :psel0
  wire :psel1
  wire :psel2
  wire :psel3
  wire :psel4
  wire :psel5
  wire :psel6
  wire :psel7
  wire :d0_0_dout, width: 11

  instance :c0_0, ClDp1Penc88x
  port :sel0 => [:c0_0, :sel0]
  port :sel1 => [:c0_0, :sel1]
  port :sel2 => [:c0_0, :sel2]
  port :sel3 => [:c0_0, :sel3]
  port :sel4 => [:c0_0, :sel4]
  port :sel5 => [:c0_0, :sel5]
  port :sel6 => [:c0_0, :sel6]
  port :test => [:c0_0, :test]
  port [:c0_0, :psel0] => :psel0
  port [:c0_0, :psel1] => :psel1
  port [:c0_0, :psel2] => :psel2
  port [:c0_0, :psel3] => :psel3
  port [:c0_0, :psel4] => :psel4
  port [:c0_0, :psel5] => :psel5
  port [:c0_0, :psel6] => :psel6
  port [:c0_0, :psel7] => :psel7

  instance :d0_0, Mux8121, SIZE: 11
  port [:d0_0, :dout] => :d0_0_dout
  port :din0 => [:d0_0, :in0]
  port :din1 => [:d0_0, :in1]
  port :din2 => [:d0_0, :in2]
  port :din3 => [:d0_0, :in3]
  port :din4 => [:d0_0, :in4]
  port :din5 => [:d0_0, :in5]
  port :din6 => [:d0_0, :in6]
  port :din7 => [:d0_0, :in7]
  port :psel0 => [:d0_0, :sel0]
  port :psel1 => [:d0_0, :sel1]
  port :psel2 => [:d0_0, :sel2]
  port :psel3 => [:d0_0, :sel3]
  port :psel4 => [:d0_0, :sel4]
  port :psel5 => [:d0_0, :sel5]
  port :psel6 => [:d0_0, :sel6]
  port :psel7 => [:d0_0, :sel7]
  port :muxtst => [:d0_0, :muxtst]

  behavior do
    dout <= d0_0_dout
  end
end
