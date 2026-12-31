# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fad_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fad_dp.v:2840 (fixed configuration)
class FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fad_dp_msff_macro__mux_aodec__ports_8__stack_32l__width_28"
  end

  input :din0, width: 28
  input :din1, width: 28
  input :din2, width: 28
  input :din3, width: 28
  input :din4, width: 28
  input :din5, width: 28
  input :din6, width: 28
  input :din7, width: 28
  input :sel, width: 3
  input :clk
  input :en
  input :se
  input :scan_in
  input :siclk
  input :soclk
  input :pce_ov
  input :stop
  output :dout, width: 28
  output :scan_out

  wire :psel0
  wire :psel1
  wire :psel2
  wire :psel3
  wire :psel4
  wire :psel5
  wire :psel6
  wire :psel7
  wire :muxout, width: 28
  wire :l1clk
  wire :siclk_out
  wire :soclk_out
  wire :so, width: 27
  wire :c1_0_sel0
  wire :c1_0_sel1
  wire :c1_0_sel2
  wire :c1_0_test
  wire :d1_0_dout, width: 28
  wire :d0_0_q, width: 28
  wire :d0_0_so, width: 28
  wire :d0_0_si, width: 28

  instance :c1_0, ClDp1Pdec88x
  port :c1_0_sel0 => [:c1_0, :sel0]
  port :c1_0_sel1 => [:c1_0, :sel1]
  port :c1_0_sel2 => [:c1_0, :sel2]
  port :c1_0_test => [:c1_0, :test]
  port [:c1_0, :psel0] => :psel0
  port [:c1_0, :psel1] => :psel1
  port [:c1_0, :psel2] => :psel2
  port [:c1_0, :psel3] => :psel3
  port [:c1_0, :psel4] => :psel4
  port [:c1_0, :psel5] => :psel5
  port [:c1_0, :psel6] => :psel6
  port [:c1_0, :psel7] => :psel7

  instance :d1_0, Mux8s197
  port [:d1_0, :dout] => :d1_0_dout
  port :din0 => [:d1_0, :in0]
  port :din1 => [:d1_0, :in1]
  port :din2 => [:d1_0, :in2]
  port :din3 => [:d1_0, :in3]
  port :din4 => [:d1_0, :in4]
  port :din5 => [:d1_0, :in5]
  port :din6 => [:d1_0, :in6]
  port :din7 => [:d1_0, :in7]
  port :psel0 => [:d1_0, :sel0]
  port :psel1 => [:d1_0, :sel1]
  port :psel2 => [:d1_0, :sel2]
  port :psel3 => [:d1_0, :sel3]
  port :psel4 => [:d1_0, :sel4]
  port :psel5 => [:d1_0, :sel5]
  port :psel6 => [:d1_0, :sel6]
  port :psel7 => [:d1_0, :sel7]

  instance :c0_0, ClDp1L1hdr8x
  port [:c0_0, :l1clk] => :l1clk
  port :clk => [:c0_0, :l2clk]
  port :se => [:c0_0, :se]
  port :en => [:c0_0, :pce]
  port :pce_ov => [:c0_0, :pce_ov]
  port :stop => [:c0_0, :stop]
  port :siclk => [:c0_0, :aclk]
  port :soclk => [:c0_0, :bclk]
  port [:c0_0, :siclk_out] => :siclk_out
  port [:c0_0, :soclk_out] => :soclk_out

  instance :d0_0, Dff30
  port [:d0_0, :q] => :d0_0_q
  port [:d0_0, :so] => :d0_0_so
  port :muxout => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk_out => [:d0_0, :siclk]
  port :soclk_out => [:d0_0, :soclk]

  behavior do
    c1_0_sel0 <= sel[0]
    c1_0_sel1 <= sel[1]
    c1_0_sel2 <= sel[2]
    c1_0_test <= lit(1, width: 1)
    muxout <= d1_0_dout
    dout <= d0_0_q
    scan_out <= d0_0_so[0]
    so <= d0_0_so[27..1]
    d0_0_si <= cat(scan_in, so)
  end
end
