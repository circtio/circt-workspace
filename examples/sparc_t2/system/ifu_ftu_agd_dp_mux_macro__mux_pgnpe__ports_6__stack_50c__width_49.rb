# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_agd_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_agd_dp.v:2327 (fixed configuration)
class IfuFtuAgdDpMuxMacroMuxPgnpePorts6Stack50cWidth49 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_agd_dp_mux_macro__mux_pgnpe__ports_6__stack_50c__width_49"
  end

  input :din0, width: 49
  input :sel0
  input :din1, width: 49
  input :sel1
  input :din2, width: 49
  input :sel2
  input :din3, width: 49
  input :sel3
  input :din4, width: 49
  input :sel4
  input :din5, width: 49
  input :sel5
  input :muxtst
  output :dout, width: 49

  wire :buffout0
  wire :buffout1
  wire :buffout2
  wire :buffout3
  wire :buffout4
  wire :buffout5
  wire :d0_0_dout, width: 49

  instance :c0_0, ClDp1Muxbuff68x
  port :sel0 => [:c0_0, :in0]
  port :sel1 => [:c0_0, :in1]
  port :sel2 => [:c0_0, :in2]
  port :sel3 => [:c0_0, :in3]
  port :sel4 => [:c0_0, :in4]
  port :sel5 => [:c0_0, :in5]
  port [:c0_0, :out0] => :buffout0
  port [:c0_0, :out1] => :buffout1
  port [:c0_0, :out2] => :buffout2
  port [:c0_0, :out3] => :buffout3
  port [:c0_0, :out4] => :buffout4
  port [:c0_0, :out5] => :buffout5

  instance :d0_0, Mux6219, SIZE: 49
  port [:d0_0, :dout] => :d0_0_dout
  port :din0 => [:d0_0, :in0]
  port :din1 => [:d0_0, :in1]
  port :din2 => [:d0_0, :in2]
  port :din3 => [:d0_0, :in3]
  port :din4 => [:d0_0, :in4]
  port :din5 => [:d0_0, :in5]
  port :buffout0 => [:d0_0, :sel0]
  port :buffout1 => [:d0_0, :sel1]
  port :buffout2 => [:d0_0, :sel2]
  port :buffout3 => [:d0_0, :sel3]
  port :buffout4 => [:d0_0, :sel4]
  port :buffout5 => [:d0_0, :sel5]
  port :muxtst => [:d0_0, :muxtst]

  behavior do
    dout <= d0_0_dout
  end
end
