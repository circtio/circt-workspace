# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_icd_sp_16p5kb_cust.v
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

# libs/tisram/core/n2_icd_sp_16p5kb_cust_l/n2_icd_sp_16p5kb_cust/rtl/n2_icd_sp_16p5kb_cust.v:4753 (fixed configuration)
class N2IcdSp16p5kbCustMuxMacroMuxAonpePorts2Stack50cWidth8 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_icd_sp_16p5kb_cust_mux_macro__mux_aonpe__ports_2__stack_50c__width_8"
  end

  input :din0, width: 8
  input :sel0
  input :din1, width: 8
  input :sel1
  output :dout, width: 8

  wire :buffout0
  wire :buffout1
  wire :d0_0_dout, width: 8

  instance :c0_0, ClDp1Muxbuff28x
  port :sel0 => [:c0_0, :in0]
  port :sel1 => [:c0_0, :in1]
  port [:c0_0, :out0] => :buffout0
  port [:c0_0, :out1] => :buffout1

  instance :d0_0, Mux2s202
  port [:d0_0, :dout] => :d0_0_dout
  port :din0 => [:d0_0, :in0]
  port :din1 => [:d0_0, :in1]
  port :buffout0 => [:d0_0, :sel0]
  port :buffout1 => [:d0_0, :sel1]

  behavior do
    dout <= d0_0_dout
  end
end
