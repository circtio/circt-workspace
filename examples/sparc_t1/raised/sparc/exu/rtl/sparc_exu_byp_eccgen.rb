# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_byp_eccgen.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/exu/rtl/sparc_exu_byp_eccgen.v:27 (fixed configuration)
class SparcExuBypEccgen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_byp_eccgen"
  end

  output :p, width: 8
  input :d, width: 64
  input :msk, width: 8
  input :clk
  input :se

  wire :p0_g, width: 8
  wire :p0_w, width: 8
  wire :p1_g, width: 8
  wire :p1_w, width: 8
  wire :p2_g, width: 8
  wire :p2_w, width: 8
  wire :p3_g, width: 8
  wire :p3_w, width: 8
  wire :p4_g, width: 4
  wire :p4_w, width: 4
  wire :p5_g, width: 2
  wire :p5_w, width: 2
  wire :p6_g, width: 2
  wire :p6_w, width: 2
  wire :p7_g, width: 8
  wire :p7_w, width: 8
  wire :msk_w5
  wire :msk_w4
  wire :Imsk_5__din
  wire :Imsk_5__si
  wire :Imsk_4__din
  wire :Imsk_4__si
  wire :Ip0ff_7__din
  wire :Ip0ff_7__q
  wire :Ip0ff_7__si
  wire :Ip0ff_6__din
  wire :Ip0ff_6__q
  wire :Ip0ff_6__si
  wire :Ip0ff_5__din
  wire :Ip0ff_5__q
  wire :Ip0ff_5__si
  wire :Ip0ff_4__din
  wire :Ip0ff_4__q
  wire :Ip0ff_4__si
  wire :Ip0ff_3__din
  wire :Ip0ff_3__q
  wire :Ip0ff_3__si
  wire :Ip0ff_2__din
  wire :Ip0ff_2__q
  wire :Ip0ff_2__si
  wire :Ip0ff_1__din
  wire :Ip0ff_1__q
  wire :Ip0ff_1__si
  wire :Ip0ff_0__din
  wire :Ip0ff_0__q
  wire :Ip0ff_0__si
  wire :Ip1ff_7__din
  wire :Ip1ff_7__q
  wire :Ip1ff_7__si
  wire :Ip1ff_6__din
  wire :Ip1ff_6__q
  wire :Ip1ff_6__si
  wire :Ip1ff_5__din
  wire :Ip1ff_5__q
  wire :Ip1ff_5__si
  wire :Ip1ff_4__din
  wire :Ip1ff_4__q
  wire :Ip1ff_4__si
  wire :Ip1ff_3__din
  wire :Ip1ff_3__q
  wire :Ip1ff_3__si
  wire :Ip1ff_2__din
  wire :Ip1ff_2__q
  wire :Ip1ff_2__si
  wire :Ip1ff_1__din
  wire :Ip1ff_1__q
  wire :Ip1ff_1__si
  wire :Ip1ff_0__din
  wire :Ip1ff_0__q
  wire :Ip1ff_0__si
  wire :Ip2ff_7__din
  wire :Ip2ff_7__q
  wire :Ip2ff_7__si
  wire :Ip2ff_6__din
  wire :Ip2ff_6__q
  wire :Ip2ff_6__si
  wire :Ip2ff_5__din
  wire :Ip2ff_5__q
  wire :Ip2ff_5__si
  wire :Ip2ff_4__din
  wire :Ip2ff_4__q
  wire :Ip2ff_4__si
  wire :Ip2ff_3__din
  wire :Ip2ff_3__q
  wire :Ip2ff_3__si
  wire :Ip2ff_2__din
  wire :Ip2ff_2__q
  wire :Ip2ff_2__si
  wire :Ip2ff_1__din
  wire :Ip2ff_1__q
  wire :Ip2ff_1__si
  wire :Ip2ff_0__din
  wire :Ip2ff_0__q
  wire :Ip2ff_0__si
  wire :Ip3ff_7__din
  wire :Ip3ff_7__q
  wire :Ip3ff_7__si
  wire :Ip3ff_6__din
  wire :Ip3ff_6__q
  wire :Ip3ff_6__si
  wire :Ip3ff_5__din
  wire :Ip3ff_5__q
  wire :Ip3ff_5__si
  wire :Ip3ff_4__din
  wire :Ip3ff_4__q
  wire :Ip3ff_4__si
  wire :Ip3ff_3__din
  wire :Ip3ff_3__q
  wire :Ip3ff_3__si
  wire :Ip3ff_2__din
  wire :Ip3ff_2__q
  wire :Ip3ff_2__si
  wire :Ip3ff_1__din
  wire :Ip3ff_1__q
  wire :Ip3ff_1__si
  wire :Ip3ff_0__din
  wire :Ip3ff_0__q
  wire :Ip3ff_0__si
  wire :Ip4ff_3__din
  wire :Ip4ff_3__q
  wire :Ip4ff_3__si
  wire :Ip4ff_2__din
  wire :Ip4ff_2__q
  wire :Ip4ff_2__si
  wire :Ip4ff_1__din
  wire :Ip4ff_1__q
  wire :Ip4ff_1__si
  wire :Ip4ff_0__din
  wire :Ip4ff_0__q
  wire :Ip4ff_0__si
  wire :Ip5ff_1__din
  wire :Ip5ff_1__q
  wire :Ip5ff_1__si
  wire :Ip5ff_0__din
  wire :Ip5ff_0__q
  wire :Ip5ff_0__si
  wire :Ip6ff_1__din
  wire :Ip6ff_1__q
  wire :Ip6ff_1__si
  wire :Ip6ff_0__din
  wire :Ip6ff_0__q
  wire :Ip6ff_0__si
  wire :Ip7ff_7__din
  wire :Ip7ff_7__q
  wire :Ip7ff_7__si
  wire :Ip7ff_6__din
  wire :Ip7ff_6__q
  wire :Ip7ff_6__si
  wire :Ip7ff_5__din
  wire :Ip7ff_5__q
  wire :Ip7ff_5__si
  wire :Ip7ff_4__din
  wire :Ip7ff_4__q
  wire :Ip7ff_4__si
  wire :Ip7ff_3__din
  wire :Ip7ff_3__q
  wire :Ip7ff_3__si
  wire :Ip7ff_2__din
  wire :Ip7ff_2__q
  wire :Ip7ff_2__si
  wire :Ip7ff_1__din
  wire :Ip7ff_1__q
  wire :Ip7ff_1__si
  wire :Ip7ff_0__din
  wire :Ip7ff_0__q
  wire :Ip7ff_0__si
  wire :p_0_0
  wire :p_1_1
  wire :p_2_2
  wire :p_3_3
  wire :p_4_4
  wire :p_5_5
  wire :p_6_6
  wire :p_7_7
  wire :p0_g_0_0
  wire :p0_g_1_1
  wire :p0_g_2_2
  wire :p0_g_3_3
  wire :p0_g_4_4
  wire :p0_g_5_5
  wire :p0_g_6_6
  wire :p0_g_7_7
  wire :p1_g_0_0
  wire :p1_g_1_1
  wire :p1_g_2_2
  wire :p1_g_3_3
  wire :p1_g_4_4
  wire :p1_g_5_5
  wire :p1_g_6_6
  wire :p1_g_7_7
  wire :p2_g_0_0
  wire :p2_g_1_1
  wire :p2_g_2_2
  wire :p2_g_3_3
  wire :p2_g_4_4
  wire :p2_g_5_5
  wire :p2_g_6_6
  wire :p2_g_7_7
  wire :p3_g_0_0
  wire :p3_g_1_1
  wire :p3_g_2_2
  wire :p3_g_3_3
  wire :p3_g_4_4
  wire :p3_g_5_5
  wire :p3_g_6_6
  wire :p3_g_7_7
  wire :p4_g_0_0
  wire :p4_g_1_1
  wire :p4_g_2_2
  wire :p4_g_3_3
  wire :p5_g_0_0
  wire :p5_g_1_1
  wire :p6_g_0_0
  wire :p6_g_1_1
  wire :p7_g_0_0
  wire :p7_g_1_1
  wire :p7_g_2_2
  wire :p7_g_3_3
  wire :p7_g_4_4
  wire :p7_g_5_5
  wire :p7_g_6_6
  wire :p7_g_7_7

  instance :Imsk_5_, DffS0, SIZE: 1
  port :Imsk_5__din => [:Imsk_5_, :din]
  port :clk => [:Imsk_5_, :clk]
  port [:Imsk_5_, :q] => :msk_w5
  port :se => [:Imsk_5_, :se]
  port :Imsk_5__si => [:Imsk_5_, :si]

  instance :Imsk_4_, DffS0, SIZE: 1
  port :Imsk_4__din => [:Imsk_4_, :din]
  port :clk => [:Imsk_4_, :clk]
  port [:Imsk_4_, :q] => :msk_w4
  port :se => [:Imsk_4_, :se]
  port :Imsk_4__si => [:Imsk_4_, :si]

  instance :Ip0ff_7_, DffS0, SIZE: 1
  port :Ip0ff_7__din => [:Ip0ff_7_, :din]
  port :clk => [:Ip0ff_7_, :clk]
  port [:Ip0ff_7_, :q] => :Ip0ff_7__q
  port :se => [:Ip0ff_7_, :se]
  port :Ip0ff_7__si => [:Ip0ff_7_, :si]

  instance :Ip0ff_6_, DffS0, SIZE: 1
  port :Ip0ff_6__din => [:Ip0ff_6_, :din]
  port :clk => [:Ip0ff_6_, :clk]
  port [:Ip0ff_6_, :q] => :Ip0ff_6__q
  port :se => [:Ip0ff_6_, :se]
  port :Ip0ff_6__si => [:Ip0ff_6_, :si]

  instance :Ip0ff_5_, DffS0, SIZE: 1
  port :Ip0ff_5__din => [:Ip0ff_5_, :din]
  port :clk => [:Ip0ff_5_, :clk]
  port [:Ip0ff_5_, :q] => :Ip0ff_5__q
  port :se => [:Ip0ff_5_, :se]
  port :Ip0ff_5__si => [:Ip0ff_5_, :si]

  instance :Ip0ff_4_, DffS0, SIZE: 1
  port :Ip0ff_4__din => [:Ip0ff_4_, :din]
  port :clk => [:Ip0ff_4_, :clk]
  port [:Ip0ff_4_, :q] => :Ip0ff_4__q
  port :se => [:Ip0ff_4_, :se]
  port :Ip0ff_4__si => [:Ip0ff_4_, :si]

  instance :Ip0ff_3_, DffS0, SIZE: 1
  port :Ip0ff_3__din => [:Ip0ff_3_, :din]
  port :clk => [:Ip0ff_3_, :clk]
  port [:Ip0ff_3_, :q] => :Ip0ff_3__q
  port :se => [:Ip0ff_3_, :se]
  port :Ip0ff_3__si => [:Ip0ff_3_, :si]

  instance :Ip0ff_2_, DffS0, SIZE: 1
  port :Ip0ff_2__din => [:Ip0ff_2_, :din]
  port :clk => [:Ip0ff_2_, :clk]
  port [:Ip0ff_2_, :q] => :Ip0ff_2__q
  port :se => [:Ip0ff_2_, :se]
  port :Ip0ff_2__si => [:Ip0ff_2_, :si]

  instance :Ip0ff_1_, DffS0, SIZE: 1
  port :Ip0ff_1__din => [:Ip0ff_1_, :din]
  port :clk => [:Ip0ff_1_, :clk]
  port [:Ip0ff_1_, :q] => :Ip0ff_1__q
  port :se => [:Ip0ff_1_, :se]
  port :Ip0ff_1__si => [:Ip0ff_1_, :si]

  instance :Ip0ff_0_, DffS0, SIZE: 1
  port :Ip0ff_0__din => [:Ip0ff_0_, :din]
  port :clk => [:Ip0ff_0_, :clk]
  port [:Ip0ff_0_, :q] => :Ip0ff_0__q
  port :se => [:Ip0ff_0_, :se]
  port :Ip0ff_0__si => [:Ip0ff_0_, :si]

  instance :Ip1ff_7_, DffS0, SIZE: 1
  port :Ip1ff_7__din => [:Ip1ff_7_, :din]
  port :clk => [:Ip1ff_7_, :clk]
  port [:Ip1ff_7_, :q] => :Ip1ff_7__q
  port :se => [:Ip1ff_7_, :se]
  port :Ip1ff_7__si => [:Ip1ff_7_, :si]

  instance :Ip1ff_6_, DffS0, SIZE: 1
  port :Ip1ff_6__din => [:Ip1ff_6_, :din]
  port :clk => [:Ip1ff_6_, :clk]
  port [:Ip1ff_6_, :q] => :Ip1ff_6__q
  port :se => [:Ip1ff_6_, :se]
  port :Ip1ff_6__si => [:Ip1ff_6_, :si]

  instance :Ip1ff_5_, DffS0, SIZE: 1
  port :Ip1ff_5__din => [:Ip1ff_5_, :din]
  port :clk => [:Ip1ff_5_, :clk]
  port [:Ip1ff_5_, :q] => :Ip1ff_5__q
  port :se => [:Ip1ff_5_, :se]
  port :Ip1ff_5__si => [:Ip1ff_5_, :si]

  instance :Ip1ff_4_, DffS0, SIZE: 1
  port :Ip1ff_4__din => [:Ip1ff_4_, :din]
  port :clk => [:Ip1ff_4_, :clk]
  port [:Ip1ff_4_, :q] => :Ip1ff_4__q
  port :se => [:Ip1ff_4_, :se]
  port :Ip1ff_4__si => [:Ip1ff_4_, :si]

  instance :Ip1ff_3_, DffS0, SIZE: 1
  port :Ip1ff_3__din => [:Ip1ff_3_, :din]
  port :clk => [:Ip1ff_3_, :clk]
  port [:Ip1ff_3_, :q] => :Ip1ff_3__q
  port :se => [:Ip1ff_3_, :se]
  port :Ip1ff_3__si => [:Ip1ff_3_, :si]

  instance :Ip1ff_2_, DffS0, SIZE: 1
  port :Ip1ff_2__din => [:Ip1ff_2_, :din]
  port :clk => [:Ip1ff_2_, :clk]
  port [:Ip1ff_2_, :q] => :Ip1ff_2__q
  port :se => [:Ip1ff_2_, :se]
  port :Ip1ff_2__si => [:Ip1ff_2_, :si]

  instance :Ip1ff_1_, DffS0, SIZE: 1
  port :Ip1ff_1__din => [:Ip1ff_1_, :din]
  port :clk => [:Ip1ff_1_, :clk]
  port [:Ip1ff_1_, :q] => :Ip1ff_1__q
  port :se => [:Ip1ff_1_, :se]
  port :Ip1ff_1__si => [:Ip1ff_1_, :si]

  instance :Ip1ff_0_, DffS0, SIZE: 1
  port :Ip1ff_0__din => [:Ip1ff_0_, :din]
  port :clk => [:Ip1ff_0_, :clk]
  port [:Ip1ff_0_, :q] => :Ip1ff_0__q
  port :se => [:Ip1ff_0_, :se]
  port :Ip1ff_0__si => [:Ip1ff_0_, :si]

  instance :Ip2ff_7_, DffS0, SIZE: 1
  port :Ip2ff_7__din => [:Ip2ff_7_, :din]
  port :clk => [:Ip2ff_7_, :clk]
  port [:Ip2ff_7_, :q] => :Ip2ff_7__q
  port :se => [:Ip2ff_7_, :se]
  port :Ip2ff_7__si => [:Ip2ff_7_, :si]

  instance :Ip2ff_6_, DffS0, SIZE: 1
  port :Ip2ff_6__din => [:Ip2ff_6_, :din]
  port :clk => [:Ip2ff_6_, :clk]
  port [:Ip2ff_6_, :q] => :Ip2ff_6__q
  port :se => [:Ip2ff_6_, :se]
  port :Ip2ff_6__si => [:Ip2ff_6_, :si]

  instance :Ip2ff_5_, DffS0, SIZE: 1
  port :Ip2ff_5__din => [:Ip2ff_5_, :din]
  port :clk => [:Ip2ff_5_, :clk]
  port [:Ip2ff_5_, :q] => :Ip2ff_5__q
  port :se => [:Ip2ff_5_, :se]
  port :Ip2ff_5__si => [:Ip2ff_5_, :si]

  instance :Ip2ff_4_, DffS0, SIZE: 1
  port :Ip2ff_4__din => [:Ip2ff_4_, :din]
  port :clk => [:Ip2ff_4_, :clk]
  port [:Ip2ff_4_, :q] => :Ip2ff_4__q
  port :se => [:Ip2ff_4_, :se]
  port :Ip2ff_4__si => [:Ip2ff_4_, :si]

  instance :Ip2ff_3_, DffS0, SIZE: 1
  port :Ip2ff_3__din => [:Ip2ff_3_, :din]
  port :clk => [:Ip2ff_3_, :clk]
  port [:Ip2ff_3_, :q] => :Ip2ff_3__q
  port :se => [:Ip2ff_3_, :se]
  port :Ip2ff_3__si => [:Ip2ff_3_, :si]

  instance :Ip2ff_2_, DffS0, SIZE: 1
  port :Ip2ff_2__din => [:Ip2ff_2_, :din]
  port :clk => [:Ip2ff_2_, :clk]
  port [:Ip2ff_2_, :q] => :Ip2ff_2__q
  port :se => [:Ip2ff_2_, :se]
  port :Ip2ff_2__si => [:Ip2ff_2_, :si]

  instance :Ip2ff_1_, DffS0, SIZE: 1
  port :Ip2ff_1__din => [:Ip2ff_1_, :din]
  port :clk => [:Ip2ff_1_, :clk]
  port [:Ip2ff_1_, :q] => :Ip2ff_1__q
  port :se => [:Ip2ff_1_, :se]
  port :Ip2ff_1__si => [:Ip2ff_1_, :si]

  instance :Ip2ff_0_, DffS0, SIZE: 1
  port :Ip2ff_0__din => [:Ip2ff_0_, :din]
  port :clk => [:Ip2ff_0_, :clk]
  port [:Ip2ff_0_, :q] => :Ip2ff_0__q
  port :se => [:Ip2ff_0_, :se]
  port :Ip2ff_0__si => [:Ip2ff_0_, :si]

  instance :Ip3ff_7_, DffS0, SIZE: 1
  port :Ip3ff_7__din => [:Ip3ff_7_, :din]
  port :clk => [:Ip3ff_7_, :clk]
  port [:Ip3ff_7_, :q] => :Ip3ff_7__q
  port :se => [:Ip3ff_7_, :se]
  port :Ip3ff_7__si => [:Ip3ff_7_, :si]

  instance :Ip3ff_6_, DffS0, SIZE: 1
  port :Ip3ff_6__din => [:Ip3ff_6_, :din]
  port :clk => [:Ip3ff_6_, :clk]
  port [:Ip3ff_6_, :q] => :Ip3ff_6__q
  port :se => [:Ip3ff_6_, :se]
  port :Ip3ff_6__si => [:Ip3ff_6_, :si]

  instance :Ip3ff_5_, DffS0, SIZE: 1
  port :Ip3ff_5__din => [:Ip3ff_5_, :din]
  port :clk => [:Ip3ff_5_, :clk]
  port [:Ip3ff_5_, :q] => :Ip3ff_5__q
  port :se => [:Ip3ff_5_, :se]
  port :Ip3ff_5__si => [:Ip3ff_5_, :si]

  instance :Ip3ff_4_, DffS0, SIZE: 1
  port :Ip3ff_4__din => [:Ip3ff_4_, :din]
  port :clk => [:Ip3ff_4_, :clk]
  port [:Ip3ff_4_, :q] => :Ip3ff_4__q
  port :se => [:Ip3ff_4_, :se]
  port :Ip3ff_4__si => [:Ip3ff_4_, :si]

  instance :Ip3ff_3_, DffS0, SIZE: 1
  port :Ip3ff_3__din => [:Ip3ff_3_, :din]
  port :clk => [:Ip3ff_3_, :clk]
  port [:Ip3ff_3_, :q] => :Ip3ff_3__q
  port :se => [:Ip3ff_3_, :se]
  port :Ip3ff_3__si => [:Ip3ff_3_, :si]

  instance :Ip3ff_2_, DffS0, SIZE: 1
  port :Ip3ff_2__din => [:Ip3ff_2_, :din]
  port :clk => [:Ip3ff_2_, :clk]
  port [:Ip3ff_2_, :q] => :Ip3ff_2__q
  port :se => [:Ip3ff_2_, :se]
  port :Ip3ff_2__si => [:Ip3ff_2_, :si]

  instance :Ip3ff_1_, DffS0, SIZE: 1
  port :Ip3ff_1__din => [:Ip3ff_1_, :din]
  port :clk => [:Ip3ff_1_, :clk]
  port [:Ip3ff_1_, :q] => :Ip3ff_1__q
  port :se => [:Ip3ff_1_, :se]
  port :Ip3ff_1__si => [:Ip3ff_1_, :si]

  instance :Ip3ff_0_, DffS0, SIZE: 1
  port :Ip3ff_0__din => [:Ip3ff_0_, :din]
  port :clk => [:Ip3ff_0_, :clk]
  port [:Ip3ff_0_, :q] => :Ip3ff_0__q
  port :se => [:Ip3ff_0_, :se]
  port :Ip3ff_0__si => [:Ip3ff_0_, :si]

  instance :Ip4ff_3_, DffS0, SIZE: 1
  port :Ip4ff_3__din => [:Ip4ff_3_, :din]
  port :clk => [:Ip4ff_3_, :clk]
  port [:Ip4ff_3_, :q] => :Ip4ff_3__q
  port :se => [:Ip4ff_3_, :se]
  port :Ip4ff_3__si => [:Ip4ff_3_, :si]

  instance :Ip4ff_2_, DffS0, SIZE: 1
  port :Ip4ff_2__din => [:Ip4ff_2_, :din]
  port :clk => [:Ip4ff_2_, :clk]
  port [:Ip4ff_2_, :q] => :Ip4ff_2__q
  port :se => [:Ip4ff_2_, :se]
  port :Ip4ff_2__si => [:Ip4ff_2_, :si]

  instance :Ip4ff_1_, DffS0, SIZE: 1
  port :Ip4ff_1__din => [:Ip4ff_1_, :din]
  port :clk => [:Ip4ff_1_, :clk]
  port [:Ip4ff_1_, :q] => :Ip4ff_1__q
  port :se => [:Ip4ff_1_, :se]
  port :Ip4ff_1__si => [:Ip4ff_1_, :si]

  instance :Ip4ff_0_, DffS0, SIZE: 1
  port :Ip4ff_0__din => [:Ip4ff_0_, :din]
  port :clk => [:Ip4ff_0_, :clk]
  port [:Ip4ff_0_, :q] => :Ip4ff_0__q
  port :se => [:Ip4ff_0_, :se]
  port :Ip4ff_0__si => [:Ip4ff_0_, :si]

  instance :Ip5ff_1_, DffS0, SIZE: 1
  port :Ip5ff_1__din => [:Ip5ff_1_, :din]
  port :clk => [:Ip5ff_1_, :clk]
  port [:Ip5ff_1_, :q] => :Ip5ff_1__q
  port :se => [:Ip5ff_1_, :se]
  port :Ip5ff_1__si => [:Ip5ff_1_, :si]

  instance :Ip5ff_0_, DffS0, SIZE: 1
  port :Ip5ff_0__din => [:Ip5ff_0_, :din]
  port :clk => [:Ip5ff_0_, :clk]
  port [:Ip5ff_0_, :q] => :Ip5ff_0__q
  port :se => [:Ip5ff_0_, :se]
  port :Ip5ff_0__si => [:Ip5ff_0_, :si]

  instance :Ip6ff_1_, DffS0, SIZE: 1
  port :Ip6ff_1__din => [:Ip6ff_1_, :din]
  port :clk => [:Ip6ff_1_, :clk]
  port [:Ip6ff_1_, :q] => :Ip6ff_1__q
  port :se => [:Ip6ff_1_, :se]
  port :Ip6ff_1__si => [:Ip6ff_1_, :si]

  instance :Ip6ff_0_, DffS0, SIZE: 1
  port :Ip6ff_0__din => [:Ip6ff_0_, :din]
  port :clk => [:Ip6ff_0_, :clk]
  port [:Ip6ff_0_, :q] => :Ip6ff_0__q
  port :se => [:Ip6ff_0_, :se]
  port :Ip6ff_0__si => [:Ip6ff_0_, :si]

  instance :Ip7ff_7_, DffS0, SIZE: 1
  port :Ip7ff_7__din => [:Ip7ff_7_, :din]
  port :clk => [:Ip7ff_7_, :clk]
  port [:Ip7ff_7_, :q] => :Ip7ff_7__q
  port :se => [:Ip7ff_7_, :se]
  port :Ip7ff_7__si => [:Ip7ff_7_, :si]

  instance :Ip7ff_6_, DffS0, SIZE: 1
  port :Ip7ff_6__din => [:Ip7ff_6_, :din]
  port :clk => [:Ip7ff_6_, :clk]
  port [:Ip7ff_6_, :q] => :Ip7ff_6__q
  port :se => [:Ip7ff_6_, :se]
  port :Ip7ff_6__si => [:Ip7ff_6_, :si]

  instance :Ip7ff_5_, DffS0, SIZE: 1
  port :Ip7ff_5__din => [:Ip7ff_5_, :din]
  port :clk => [:Ip7ff_5_, :clk]
  port [:Ip7ff_5_, :q] => :Ip7ff_5__q
  port :se => [:Ip7ff_5_, :se]
  port :Ip7ff_5__si => [:Ip7ff_5_, :si]

  instance :Ip7ff_4_, DffS0, SIZE: 1
  port :Ip7ff_4__din => [:Ip7ff_4_, :din]
  port :clk => [:Ip7ff_4_, :clk]
  port [:Ip7ff_4_, :q] => :Ip7ff_4__q
  port :se => [:Ip7ff_4_, :se]
  port :Ip7ff_4__si => [:Ip7ff_4_, :si]

  instance :Ip7ff_3_, DffS0, SIZE: 1
  port :Ip7ff_3__din => [:Ip7ff_3_, :din]
  port :clk => [:Ip7ff_3_, :clk]
  port [:Ip7ff_3_, :q] => :Ip7ff_3__q
  port :se => [:Ip7ff_3_, :se]
  port :Ip7ff_3__si => [:Ip7ff_3_, :si]

  instance :Ip7ff_2_, DffS0, SIZE: 1
  port :Ip7ff_2__din => [:Ip7ff_2_, :din]
  port :clk => [:Ip7ff_2_, :clk]
  port [:Ip7ff_2_, :q] => :Ip7ff_2__q
  port :se => [:Ip7ff_2_, :se]
  port :Ip7ff_2__si => [:Ip7ff_2_, :si]

  instance :Ip7ff_1_, DffS0, SIZE: 1
  port :Ip7ff_1__din => [:Ip7ff_1_, :din]
  port :clk => [:Ip7ff_1_, :clk]
  port [:Ip7ff_1_, :q] => :Ip7ff_1__q
  port :se => [:Ip7ff_1_, :se]
  port :Ip7ff_1__si => [:Ip7ff_1_, :si]

  instance :Ip7ff_0_, DffS0, SIZE: 1
  port :Ip7ff_0__din => [:Ip7ff_0_, :din]
  port :clk => [:Ip7ff_0_, :clk]
  port [:Ip7ff_0_, :q] => :Ip7ff_0__q
  port :se => [:Ip7ff_0_, :se]
  port :Ip7ff_0__si => [:Ip7ff_0_, :si]

  behavior do
    self.Imsk_5__din <= msk[5]
    self.Imsk_5__si <= lit(0, width: 1)
    self.Imsk_4__din <= msk[4]
    self.Imsk_4__si <= lit(0, width: 1)
    self.Ip0ff_7__din <= p0_g_7_7
    self.Ip0ff_7__si <= lit(0, width: 1)
    self.Ip0ff_6__din <= p0_g_6_6
    self.Ip0ff_6__si <= lit(0, width: 1)
    self.Ip0ff_5__din <= p0_g_5_5
    self.Ip0ff_5__si <= lit(0, width: 1)
    self.Ip0ff_4__din <= p0_g_4_4
    self.Ip0ff_4__si <= lit(0, width: 1)
    self.Ip0ff_3__din <= p0_g_3_3
    self.Ip0ff_3__si <= lit(0, width: 1)
    self.Ip0ff_2__din <= p0_g_2_2
    self.Ip0ff_2__si <= lit(0, width: 1)
    self.Ip0ff_1__din <= p0_g_1_1
    self.Ip0ff_1__si <= lit(0, width: 1)
    self.Ip0ff_0__din <= p0_g_0_0
    self.Ip0ff_0__si <= lit(0, width: 1)
    self.Ip1ff_7__din <= p1_g_7_7
    self.Ip1ff_7__si <= lit(0, width: 1)
    self.Ip1ff_6__din <= p1_g_6_6
    self.Ip1ff_6__si <= lit(0, width: 1)
    self.Ip1ff_5__din <= p1_g_5_5
    self.Ip1ff_5__si <= lit(0, width: 1)
    self.Ip1ff_4__din <= p1_g_4_4
    self.Ip1ff_4__si <= lit(0, width: 1)
    self.Ip1ff_3__din <= p1_g_3_3
    self.Ip1ff_3__si <= lit(0, width: 1)
    self.Ip1ff_2__din <= p1_g_2_2
    self.Ip1ff_2__si <= lit(0, width: 1)
    self.Ip1ff_1__din <= p1_g_1_1
    self.Ip1ff_1__si <= lit(0, width: 1)
    self.Ip1ff_0__din <= p1_g_0_0
    self.Ip1ff_0__si <= lit(0, width: 1)
    self.Ip2ff_7__din <= p2_g_7_7
    self.Ip2ff_7__si <= lit(0, width: 1)
    self.Ip2ff_6__din <= p2_g_6_6
    self.Ip2ff_6__si <= lit(0, width: 1)
    self.Ip2ff_5__din <= p2_g_5_5
    self.Ip2ff_5__si <= lit(0, width: 1)
    self.Ip2ff_4__din <= p2_g_4_4
    self.Ip2ff_4__si <= lit(0, width: 1)
    self.Ip2ff_3__din <= p2_g_3_3
    self.Ip2ff_3__si <= lit(0, width: 1)
    self.Ip2ff_2__din <= p2_g_2_2
    self.Ip2ff_2__si <= lit(0, width: 1)
    self.Ip2ff_1__din <= p2_g_1_1
    self.Ip2ff_1__si <= lit(0, width: 1)
    self.Ip2ff_0__din <= p2_g_0_0
    self.Ip2ff_0__si <= lit(0, width: 1)
    self.Ip3ff_7__din <= p3_g_7_7
    self.Ip3ff_7__si <= lit(0, width: 1)
    self.Ip3ff_6__din <= p3_g_6_6
    self.Ip3ff_6__si <= lit(0, width: 1)
    self.Ip3ff_5__din <= p3_g_5_5
    self.Ip3ff_5__si <= lit(0, width: 1)
    self.Ip3ff_4__din <= p3_g_4_4
    self.Ip3ff_4__si <= lit(0, width: 1)
    self.Ip3ff_3__din <= p3_g_3_3
    self.Ip3ff_3__si <= lit(0, width: 1)
    self.Ip3ff_2__din <= p3_g_2_2
    self.Ip3ff_2__si <= lit(0, width: 1)
    self.Ip3ff_1__din <= p3_g_1_1
    self.Ip3ff_1__si <= lit(0, width: 1)
    self.Ip3ff_0__din <= p3_g_0_0
    self.Ip3ff_0__si <= lit(0, width: 1)
    self.Ip4ff_3__din <= p4_g_3_3
    self.Ip4ff_3__si <= lit(0, width: 1)
    self.Ip4ff_2__din <= p4_g_2_2
    self.Ip4ff_2__si <= lit(0, width: 1)
    self.Ip4ff_1__din <= p4_g_1_1
    self.Ip4ff_1__si <= lit(0, width: 1)
    self.Ip4ff_0__din <= p4_g_0_0
    self.Ip4ff_0__si <= lit(0, width: 1)
    self.Ip5ff_1__din <= p5_g_1_1
    self.Ip5ff_1__si <= lit(0, width: 1)
    self.Ip5ff_0__din <= p5_g_0_0
    self.Ip5ff_0__si <= lit(0, width: 1)
    self.Ip6ff_1__din <= p6_g_1_1
    self.Ip6ff_1__si <= lit(0, width: 1)
    self.Ip6ff_0__din <= p6_g_0_0
    self.Ip6ff_0__si <= lit(0, width: 1)
    self.Ip7ff_7__din <= p7_g_7_7
    self.Ip7ff_7__si <= lit(0, width: 1)
    self.Ip7ff_6__din <= p7_g_6_6
    self.Ip7ff_6__si <= lit(0, width: 1)
    self.Ip7ff_5__din <= p7_g_5_5
    self.Ip7ff_5__si <= lit(0, width: 1)
    self.Ip7ff_4__din <= p7_g_4_4
    self.Ip7ff_4__si <= lit(0, width: 1)
    self.Ip7ff_3__din <= p7_g_3_3
    self.Ip7ff_3__si <= lit(0, width: 1)
    self.Ip7ff_2__din <= p7_g_2_2
    self.Ip7ff_2__si <= lit(0, width: 1)
    self.Ip7ff_1__din <= p7_g_1_1
    self.Ip7ff_1__si <= lit(0, width: 1)
    self.Ip7ff_0__din <= p7_g_0_0
    self.Ip7ff_0__si <= lit(0, width: 1)
    _p_0_0_1 = (((((self.Ip0ff_0__q ^ self.Ip0ff_1__q) ^ self.Ip0ff_2__q) ^ self.Ip0ff_3__q) ^ self.Ip0ff_4__q) ^ self.Ip0ff_5__q)
    p_0_0 <= ((_p_0_0_1 ^ self.Ip0ff_6__q) ^ self.Ip0ff_7__q)
    _p_1_1_2 = (((((self.Ip1ff_0__q ^ self.Ip1ff_1__q) ^ self.Ip1ff_2__q) ^ self.Ip1ff_3__q) ^ self.Ip1ff_4__q) ^ self.Ip1ff_5__q)
    p_1_1 <= ((_p_1_1_2 ^ self.Ip1ff_6__q) ^ self.Ip1ff_7__q)
    _p_2_2_3 = (((((self.Ip2ff_0__q ^ self.Ip2ff_1__q) ^ self.Ip2ff_2__q) ^ self.Ip2ff_3__q) ^ self.Ip2ff_4__q) ^ self.Ip2ff_5__q)
    p_2_2 <= ((_p_2_2_3 ^ self.Ip2ff_6__q) ^ self.Ip2ff_7__q)
    _p_3_3_4 = (((((self.Ip3ff_0__q ^ self.Ip3ff_1__q) ^ self.Ip3ff_2__q) ^ self.Ip3ff_3__q) ^ self.Ip3ff_4__q) ^ self.Ip3ff_5__q)
    p_3_3 <= ((_p_3_3_4 ^ self.Ip3ff_6__q) ^ self.Ip3ff_7__q)
    p_4_4 <= ((((self.Ip4ff_0__q ^ self.Ip4ff_1__q) ^ self.Ip4ff_2__q) ^ self.Ip4ff_3__q) ^ msk_w4)
    p_5_5 <= ((((self.Ip5ff_0__q ^ self.Ip5ff_1__q) ^ self.Ip4ff_2__q) ^ self.Ip4ff_3__q) ^ msk_w5)
    p_6_6 <= (self.Ip6ff_0__q ^ self.Ip6ff_1__q)
    _p_7_7_5 = (((((self.Ip7ff_0__q ^ self.Ip7ff_1__q) ^ self.Ip7ff_2__q) ^ self.Ip7ff_3__q) ^ self.Ip7ff_4__q) ^ self.Ip7ff_5__q)
    p_7_7 <= ((_p_7_7_5 ^ self.Ip7ff_6__q) ^ self.Ip7ff_7__q)
    p <= cat(p_7_7, p_6_6, p_5_5, p_4_4, p_3_3, p_2_2, p_1_1, p_0_0)
    p0_g_0_0 <= (((d[0] ^ d[1]) ^ d[3]) ^ d[4])
    p0_g_1_1 <= (((d[6] ^ d[8]) ^ d[10]) ^ d[11])
    p0_g_2_2 <= (((d[13] ^ d[15]) ^ d[17]) ^ d[19])
    p0_g_3_3 <= (((d[21] ^ d[23]) ^ d[25]) ^ d[26])
    p0_g_4_4 <= (((d[28] ^ d[30]) ^ d[32]) ^ d[34])
    p0_g_5_5 <= (((d[36] ^ d[38]) ^ d[40]) ^ d[42])
    p0_g_6_6 <= (((d[44] ^ d[46]) ^ d[48]) ^ d[50])
    p0_g_7_7 <= (((((((d[52] ^ d[54]) ^ d[56]) ^ d[57]) ^ d[59]) ^ d[61]) ^ d[63]) ^ msk[0])
    p0_g <= cat(p0_g_7_7, p0_g_6_6, p0_g_5_5, p0_g_4_4, p0_g_3_3, p0_g_2_2, p0_g_1_1, p0_g_0_0)
    p1_g_0_0 <= (((d[0] ^ d[2]) ^ d[3]) ^ d[5])
    p1_g_1_1 <= (((d[6] ^ d[9]) ^ d[10]) ^ d[12])
    p1_g_2_2 <= (((d[13] ^ d[16]) ^ d[17]) ^ d[20])
    p1_g_3_3 <= (((d[21] ^ d[24]) ^ d[25]) ^ d[27])
    p1_g_4_4 <= (((d[28] ^ d[31]) ^ d[32]) ^ d[35])
    p1_g_5_5 <= (((d[36] ^ d[39]) ^ d[40]) ^ d[43])
    p1_g_6_6 <= (((d[44] ^ d[47]) ^ d[48]) ^ d[51])
    p1_g_7_7 <= (((((((d[52] ^ d[55]) ^ d[56]) ^ d[58]) ^ d[59]) ^ d[62]) ^ d[63]) ^ msk[1])
    p1_g <= cat(p1_g_7_7, p1_g_6_6, p1_g_5_5, p1_g_4_4, p1_g_3_3, p1_g_2_2, p1_g_1_1, p1_g_0_0)
    p2_g_0_0 <= (((d[1] ^ d[2]) ^ d[3]) ^ d[7])
    p2_g_1_1 <= (((d[8] ^ d[9]) ^ d[10]) ^ d[14])
    p2_g_2_2 <= (((d[15] ^ d[16]) ^ d[17]) ^ d[22])
    p2_g_3_3 <= (((d[23] ^ d[24]) ^ d[25]) ^ d[29])
    p2_g_4_4 <= (((d[30] ^ d[31]) ^ d[32]) ^ d[37])
    p2_g_5_5 <= (((d[38] ^ d[39]) ^ d[40]) ^ d[45])
    p2_g_6_6 <= (((d[46] ^ d[47]) ^ d[48]) ^ d[53])
    p2_g_7_7 <= (((((((d[54] ^ d[55]) ^ d[56]) ^ d[60]) ^ d[61]) ^ d[62]) ^ d[63]) ^ msk[2])
    p2_g <= cat(p2_g_7_7, p2_g_6_6, p2_g_5_5, p2_g_4_4, p2_g_3_3, p2_g_2_2, p2_g_1_1, p2_g_0_0)
    p3_g_0_0 <= (((d[4] ^ d[5]) ^ d[6]) ^ d[7])
    p3_g_1_1 <= (((d[8] ^ d[9]) ^ d[10]) ^ d[18])
    p3_g_2_2 <= (((d[19] ^ d[20]) ^ d[21]) ^ d[22])
    p3_g_3_3 <= (((d[23] ^ d[24]) ^ d[25]) ^ d[33])
    p3_g_4_4 <= (((d[34] ^ d[35]) ^ d[36]) ^ d[37])
    p3_g_5_5 <= (((d[38] ^ d[39]) ^ d[40]) ^ d[49])
    p3_g_6_6 <= (((d[50] ^ d[51]) ^ d[52]) ^ d[53])
    p3_g_7_7 <= (((d[54] ^ d[55]) ^ d[56]) ^ msk[3])
    p3_g <= cat(p3_g_7_7, p3_g_6_6, p3_g_5_5, p3_g_4_4, p3_g_3_3, p3_g_2_2, p3_g_1_1, p3_g_0_0)
    p4_g_0_0 <= (((((((d[11] ^ d[12]) ^ d[13]) ^ d[14]) ^ d[15]) ^ d[16]) ^ d[17]) ^ d[18])
    p4_g_1_1 <= (((((((d[19] ^ d[20]) ^ d[21]) ^ d[22]) ^ d[23]) ^ d[24]) ^ d[25]) ^ d[41])
    p4_g_2_2 <= (((((((d[42] ^ d[43]) ^ d[44]) ^ d[45]) ^ d[46]) ^ d[47]) ^ d[48]) ^ d[49])
    p4_g_3_3 <= ((((((d[50] ^ d[51]) ^ d[52]) ^ d[53]) ^ d[54]) ^ d[55]) ^ d[56])
    p4_g <= cat(p4_g_3_3, p4_g_2_2, p4_g_1_1, p4_g_0_0)
    p5_g_0_0 <= (((((((d[26] ^ d[27]) ^ d[28]) ^ d[29]) ^ d[30]) ^ d[31]) ^ d[32]) ^ d[33])
    p5_g_1_1 <= (((((((d[34] ^ d[35]) ^ d[36]) ^ d[37]) ^ d[38]) ^ d[39]) ^ d[40]) ^ d[41])
    p5_g <= cat(p5_g_1_1, p5_g_0_0)
    p6_g_0_0 <= (((d[57] ^ d[58]) ^ d[59]) ^ d[60])
    p6_g_1_1 <= (((d[61] ^ d[62]) ^ d[63]) ^ msk[6])
    p6_g <= cat(p6_g_1_1, p6_g_0_0)
    p7_g_0_0 <= (((d[0] ^ d[1]) ^ d[2]) ^ d[4])
    p7_g_1_1 <= (((d[5] ^ d[7]) ^ d[10]) ^ d[11])
    p7_g_2_2 <= (((d[12] ^ d[14]) ^ d[17]) ^ d[18])
    p7_g_3_3 <= (((d[21] ^ d[23]) ^ d[24]) ^ d[26])
    p7_g_4_4 <= (((d[27] ^ d[29]) ^ d[32]) ^ d[33])
    p7_g_5_5 <= (((d[36] ^ d[38]) ^ d[39]) ^ d[41])
    p7_g_6_6 <= (((d[44] ^ d[46]) ^ d[47]) ^ d[50])
    p7_g_7_7 <= (((((((d[51] ^ d[53]) ^ d[56]) ^ d[57]) ^ d[58]) ^ d[60]) ^ d[63]) ^ msk[7])
    p7_g <= cat(p7_g_7_7, p7_g_6_6, p7_g_5_5, p7_g_4_4, p7_g_3_3, p7_g_2_2, p7_g_1_1, p7_g_0_0)
    p0_w <= cat(
      self.Ip0ff_7__q, self.Ip0ff_6__q, self.Ip0ff_5__q, self.Ip0ff_4__q, self.Ip0ff_3__q,
      self.Ip0ff_2__q, self.Ip0ff_1__q, self.Ip0ff_0__q
    )
    p1_w <= cat(
      self.Ip1ff_7__q, self.Ip1ff_6__q, self.Ip1ff_5__q, self.Ip1ff_4__q, self.Ip1ff_3__q,
      self.Ip1ff_2__q, self.Ip1ff_1__q, self.Ip1ff_0__q
    )
    p2_w <= cat(
      self.Ip2ff_7__q, self.Ip2ff_6__q, self.Ip2ff_5__q, self.Ip2ff_4__q, self.Ip2ff_3__q,
      self.Ip2ff_2__q, self.Ip2ff_1__q, self.Ip2ff_0__q
    )
    p3_w <= cat(
      self.Ip3ff_7__q, self.Ip3ff_6__q, self.Ip3ff_5__q, self.Ip3ff_4__q, self.Ip3ff_3__q,
      self.Ip3ff_2__q, self.Ip3ff_1__q, self.Ip3ff_0__q
    )
    p4_w <= cat(self.Ip4ff_3__q, self.Ip4ff_2__q, self.Ip4ff_1__q, self.Ip4ff_0__q)
    p5_w <= cat(self.Ip5ff_1__q, self.Ip5ff_0__q)
    p6_w <= cat(self.Ip6ff_1__q, self.Ip6ff_0__q)
    p7_w <= cat(
      self.Ip7ff_7__q, self.Ip7ff_6__q, self.Ip7ff_5__q, self.Ip7ff_4__q, self.Ip7ff_3__q,
      self.Ip7ff_2__q, self.Ip7ff_1__q, self.Ip7ff_0__q
    )
  end
end
