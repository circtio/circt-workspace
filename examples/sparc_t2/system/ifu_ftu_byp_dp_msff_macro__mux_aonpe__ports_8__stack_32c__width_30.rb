# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_byp_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_byp_dp.v:1516 (fixed configuration)
class IfuFtuBypDpMsffMacroMuxAonpePorts8Stack32cWidth30 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_byp_dp_msff_macro__mux_aonpe__ports_8__stack_32c__width_30"
  end

  input :din0, width: 30
  input :sel0
  input :din1, width: 30
  input :sel1
  input :din2, width: 30
  input :sel2
  input :din3, width: 30
  input :sel3
  input :din4, width: 30
  input :sel4
  input :din5, width: 30
  input :sel5
  input :din6, width: 30
  input :sel6
  input :din7, width: 30
  input :sel7
  input :clk
  input :en
  input :se
  input :scan_in
  input :siclk
  input :soclk
  input :pce_ov
  input :stop
  output :dout, width: 30
  output :scan_out

  wire :buffout0
  wire :buffout1
  wire :buffout2
  wire :buffout3
  wire :buffout4
  wire :buffout5
  wire :buffout6
  wire :buffout7
  wire :muxout, width: 30
  wire :l1clk
  wire :siclk_out
  wire :soclk_out
  wire :so, width: 29
  wire :d1_0_dout, width: 30
  wire :d0_0_q, width: 30
  wire :d0_0_so, width: 30
  wire :d0_0_si, width: 30

  instance :c1_0, ClDp1Muxbuff88x
  port :sel0 => [:c1_0, :in0]
  port :sel1 => [:c1_0, :in1]
  port :sel2 => [:c1_0, :in2]
  port :sel3 => [:c1_0, :in3]
  port :sel4 => [:c1_0, :in4]
  port :sel5 => [:c1_0, :in5]
  port :sel6 => [:c1_0, :in6]
  port :sel7 => [:c1_0, :in7]
  port [:c1_0, :out0] => :buffout0
  port [:c1_0, :out1] => :buffout1
  port [:c1_0, :out2] => :buffout2
  port [:c1_0, :out3] => :buffout3
  port [:c1_0, :out4] => :buffout4
  port [:c1_0, :out5] => :buffout5
  port [:c1_0, :out6] => :buffout6
  port [:c1_0, :out7] => :buffout7

  instance :d1_0, Mux8s281
  port [:d1_0, :dout] => :d1_0_dout
  port :din0 => [:d1_0, :in0]
  port :din1 => [:d1_0, :in1]
  port :din2 => [:d1_0, :in2]
  port :din3 => [:d1_0, :in3]
  port :din4 => [:d1_0, :in4]
  port :din5 => [:d1_0, :in5]
  port :din6 => [:d1_0, :in6]
  port :din7 => [:d1_0, :in7]
  port :buffout0 => [:d1_0, :sel0]
  port :buffout1 => [:d1_0, :sel1]
  port :buffout2 => [:d1_0, :sel2]
  port :buffout3 => [:d1_0, :sel3]
  port :buffout4 => [:d1_0, :sel4]
  port :buffout5 => [:d1_0, :sel5]
  port :buffout6 => [:d1_0, :sel6]
  port :buffout7 => [:d1_0, :sel7]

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

  instance :d0_0, Dff282
  port [:d0_0, :q] => :d0_0_q
  port [:d0_0, :so] => :d0_0_so
  port :muxout => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk_out => [:d0_0, :siclk]
  port :soclk_out => [:d0_0, :soclk]

  behavior do
    muxout <= d1_0_dout
    dout <= d0_0_q
    scan_out <= d0_0_so[0]
    so <= d0_0_so[29..1]
    d0_0_si <= cat(scan_in, so)
  end
end
