# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_l2d_sp_512kb_cust.v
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

# libs/tisram/soc/n2_l2d_sp_512kb_cust_l/n2_l2d_sp_512kb_cust/rtl/n2_l2d_sp_512kb_cust.v:17037 (fixed configuration)
class N2ClkClstrHdrClkgate < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_clk_clstr_hdr_clkgate"
  end

  input :atpg_mode
  input :clken
  input :l2clk
  output :l1clk

  wire :clken_gated
  wire :clken_gated_n
  wire :l1clk_n
  wire :clken_lat
  wire :so_unused
  wire :blatch_si
  wire :blatch_siclk
  wire :blatch_soclk

  instance :blatch, ClSc1Blatch4x
  port [:blatch, :latout] => :clken_lat
  port [:blatch, :so] => :so_unused
  port :clken => [:blatch, :d]
  port :l2clk => [:blatch, :l1clk]
  port :blatch_si => [:blatch, :si]
  port :blatch_siclk => [:blatch, :siclk]
  port :blatch_soclk => [:blatch, :soclk]

  instance :clken_nor, ClU1Nor21x
  port :clken_lat => [:clken_nor, :in0]
  port :atpg_mode => [:clken_nor, :in1]
  port [:clken_nor, :out] => :clken_gated_n

  instance :clken_gated_inv, ClU1Inv1x
  port :clken_gated_n => [:clken_gated_inv, :_in]
  port [:clken_gated_inv, :out] => :clken_gated

  instance :clk_nand, ClU1Nand21x
  port :clken_gated => [:clk_nand, :in0]
  port :l2clk => [:clk_nand, :in1]
  port [:clk_nand, :out] => :l1clk_n

  instance :clk_inv, ClU1Inv1x
  port :l1clk_n => [:clk_inv, :_in]
  port [:clk_inv, :out] => :l1clk

  behavior do
    blatch_si <= lit(0, width: 1)
    blatch_siclk <= lit(0, width: 1)
    blatch_soclk <= lit(0, width: 1)
  end
end
