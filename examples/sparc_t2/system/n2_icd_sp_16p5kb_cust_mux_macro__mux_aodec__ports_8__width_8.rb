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

# libs/tisram/core/n2_icd_sp_16p5kb_cust_l/n2_icd_sp_16p5kb_cust/rtl/n2_icd_sp_16p5kb_cust.v:5151 (fixed configuration)
class N2IcdSp16p5kbCustMuxMacroMuxAodecPorts8Width8 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_icd_sp_16p5kb_cust_mux_macro__mux_aodec__ports_8__width_8"
  end

  input :din0, width: 8
  input :din1, width: 8
  input :din2, width: 8
  input :din3, width: 8
  input :din4, width: 8
  input :din5, width: 8
  input :din6, width: 8
  input :din7, width: 8
  input :sel, width: 3
  output :dout, width: 8

  wire :psel0
  wire :psel1
  wire :psel2
  wire :psel3
  wire :psel4
  wire :psel5
  wire :psel6
  wire :psel7
  wire :c0_0_sel0
  wire :c0_0_sel1
  wire :c0_0_sel2
  wire :c0_0_test
  wire :d0_0_dout, width: 8

  instance :c0_0, ClDp1Pdec88x
  port :c0_0_sel0 => [:c0_0, :sel0]
  port :c0_0_sel1 => [:c0_0, :sel1]
  port :c0_0_sel2 => [:c0_0, :sel2]
  port :c0_0_test => [:c0_0, :test]
  port [:c0_0, :psel0] => :psel0
  port [:c0_0, :psel1] => :psel1
  port [:c0_0, :psel2] => :psel2
  port [:c0_0, :psel3] => :psel3
  port [:c0_0, :psel4] => :psel4
  port [:c0_0, :psel5] => :psel5
  port [:c0_0, :psel6] => :psel6
  port [:c0_0, :psel7] => :psel7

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
  port :psel0 => [:d0_0, :sel0]
  port :psel1 => [:d0_0, :sel1]
  port :psel2 => [:d0_0, :sel2]
  port :psel3 => [:d0_0, :sel3]
  port :psel4 => [:d0_0, :sel4]
  port :psel5 => [:d0_0, :sel5]
  port :psel6 => [:d0_0, :sel6]
  port :psel7 => [:d0_0, :sel7]

  behavior do
    c0_0_sel0 <= sel[0]
    c0_0_sel1 <= sel[1]
    c0_0_sel2 <= sel[2]
    c0_0_test <= lit(1, width: 1)
    dout <= d0_0_dout
  end
end
