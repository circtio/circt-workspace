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

# libs/tisram/soc/n2_l2d_sp_512kb_cust_l/n2_l2d_sp_512kb_cust/rtl/n2_l2d_sp_512kb_cust.v:16985 (fixed configuration)
class N2ClkClstrHdrClkStopSyncff < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_clk_clstr_hdr_clk_stop_syncff"
  end

  input :din
  output :synced
  input :clkin
  input :sync_clk
  input :sel

  wire :so_unused, width: 3
  wire :sel_n
  wire :din_q1_lat
  wire :din_q1
  wire :din_muxed
  wire :din_stg1_so
  wire :din_stg1_si
  wire :din_stg1_siclk
  wire :din_stg1_soclk
  wire :blatch_so
  wire :blatch_si
  wire :blatch_siclk
  wire :blatch_soclk
  wire :din_stg2_so
  wire :din_stg2_si
  wire :din_stg2_siclk
  wire :din_stg2_soclk

  instance :sel_inv, ClU1Inv1x
  port :sel => [:sel_inv, :_in]
  port [:sel_inv, :out] => :sel_n

  instance :sync_mux1, ClSc1Aomux21x
  port :din_q1 => [:sync_mux1, :in0]
  port :din => [:sync_mux1, :in1]
  port :sel_n => [:sync_mux1, :sel0]
  port :sel => [:sync_mux1, :sel1]
  port [:sync_mux1, :out] => :din_muxed

  instance :din_stg1, ClSc1Msff1x
  port [:din_stg1, :q] => :din_q1
  port [:din_stg1, :so] => :din_stg1_so
  port :din_muxed => [:din_stg1, :d]
  port :clkin => [:din_stg1, :l1clk]
  port :din_stg1_si => [:din_stg1, :si]
  port :din_stg1_siclk => [:din_stg1, :siclk]
  port :din_stg1_soclk => [:din_stg1, :soclk]

  instance :blatch, ClSc1Blatch4x
  port [:blatch, :latout] => :din_q1_lat
  port [:blatch, :so] => :blatch_so
  port :din_q1 => [:blatch, :d]
  port :clkin => [:blatch, :l1clk]
  port :blatch_si => [:blatch, :si]
  port :blatch_siclk => [:blatch, :siclk]
  port :blatch_soclk => [:blatch, :soclk]

  instance :din_stg2, ClSc1Msff1x
  port [:din_stg2, :q] => :synced
  port [:din_stg2, :so] => :din_stg2_so
  port :din_q1_lat => [:din_stg2, :d]
  port :sync_clk => [:din_stg2, :l1clk]
  port :din_stg2_si => [:din_stg2, :si]
  port :din_stg2_siclk => [:din_stg2, :siclk]
  port :din_stg2_soclk => [:din_stg2, :soclk]

  behavior do
    din_stg1_si <= lit(0, width: 1)
    din_stg1_siclk <= lit(0, width: 1)
    din_stg1_soclk <= lit(0, width: 1)
    blatch_si <= lit(0, width: 1)
    blatch_siclk <= lit(0, width: 1)
    blatch_soclk <= lit(0, width: 1)
    din_stg2_si <= lit(0, width: 1)
    din_stg2_siclk <= lit(0, width: 1)
    din_stg2_soclk <= lit(0, width: 1)
    so_unused <= cat(din_stg2_so, blatch_so, din_stg1_so)
  end
end
