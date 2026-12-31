# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_mcr_dp.v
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

# design/sys/iop/ccx/rtl/cpx_mcr_dp.v:1344 (fixed configuration)
class CcxNewMacroTypeCR < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_new_macro__type_c_r"
  end

  input :l2clk
  input :l1clk
  input :pce0
  input :pce1
  input :pce_ov
  input :se
  input :stop
  input :siclk_in
  input :soclk_in
  input :scan_in
  input :grant_a
  input :qsel0
  input :shift
  input :data_a, width: 10
  input :data_crit_x_l, width: 10
  input :data_ncrit_x_l, width: 10
  output :data_x_l, width: 10
  output :scan_out

  wire :so5
  wire :siclk_out
  wire :soclk_out
  wire :l1clk0
  wire :l1clk1
  wire :grant_x
  wire :qsel0_buf
  wire :shift_buf
  wire :mac_c_data_x_l, width: 10

  instance :c0, ClDp1Ccxhdr
  port :l2clk => [:c0, :l2clk]
  port :pce0 => [:c0, :pce0]
  port :pce1 => [:c0, :pce1]
  port :pce_ov => [:c0, :pce_ov]
  port :stop => [:c0, :stop]
  port :siclk_in => [:c0, :siclk_in]
  port :soclk_in => [:c0, :soclk_in]
  port [:c0, :siclk_out] => :siclk_out
  port [:c0, :soclk_out] => :soclk_out
  port [:c0, :l1clk0] => :l1clk0
  port [:c0, :l1clk1] => :l1clk1
  port :se => [:c0, :se]
  port :scan_in => [:c0, :si]
  port [:c0, :so] => :so5
  port :l1clk => [:c0, :l1clk]
  port :grant_a => [:c0, :grant_a]
  port [:c0, :grant_x] => :grant_x
  port :qsel0 => [:c0, :qsel0]
  port [:c0, :qsel0_buf] => :qsel0_buf
  port :shift => [:c0, :shift]
  port [:c0, :shift_buf] => :shift_buf

  instance :mac_c, CcxMacC
  port :l1clk0 => [:mac_c, :l1clk0]
  port :l1clk1 => [:mac_c, :l1clk1]
  port :siclk_out => [:mac_c, :siclk]
  port :soclk_out => [:mac_c, :soclk]
  port :grant_x => [:mac_c, :grant_x]
  port :data_a => [:mac_c, :data_a]
  port :data_crit_x_l => [:mac_c, :data_crit_x_l]
  port :data_ncrit_x_l => [:mac_c, :data_ncrit_x_l]
  port [:mac_c, :data_x_l] => :mac_c_data_x_l
  port :qsel0_buf => [:mac_c, :qsel0_buf]
  port :shift_buf => [:mac_c, :shift_buf]
  port :so5 => [:mac_c, :si]
  port [:mac_c, :so] => :scan_out

  behavior do
    data_x_l <= mac_c_data_x_l
  end
end
