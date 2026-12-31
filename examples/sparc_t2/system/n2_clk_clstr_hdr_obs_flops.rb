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

# libs/tisram/soc/n2_l2d_sp_512kb_cust_l/n2_l2d_sp_512kb_cust/rtl/n2_l2d_sp_512kb_cust.v:16721 (fixed configuration)
class N2ClkClstrHdrObsFlops < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_clk_clstr_hdr_obs_flops"
  end

  input :tcu_clk_stop
  input :ccu_div_ph
  input :array_wr_inhibit
  input :l1clk
  input :aclk
  input :bclk
  input :scan_in
  output :scan_out

  wire :scan_ch1
  wire :scan_ch2
  wire :obs_ff1_unused
  wire :obs_ff2_unused
  wire :obs_ff3_unused

  instance :obs_ff1, ClSc1Msff1x
  port [:obs_ff1, :q] => :obs_ff1_unused
  port [:obs_ff1, :so] => :scan_ch1
  port :tcu_clk_stop => [:obs_ff1, :d]
  port :l1clk => [:obs_ff1, :l1clk]
  port :scan_in => [:obs_ff1, :si]
  port :aclk => [:obs_ff1, :siclk]
  port :bclk => [:obs_ff1, :soclk]

  instance :obs_ff2, ClSc1Msff1x
  port [:obs_ff2, :q] => :obs_ff2_unused
  port [:obs_ff2, :so] => :scan_ch2
  port :ccu_div_ph => [:obs_ff2, :d]
  port :l1clk => [:obs_ff2, :l1clk]
  port :scan_ch1 => [:obs_ff2, :si]
  port :aclk => [:obs_ff2, :siclk]
  port :bclk => [:obs_ff2, :soclk]

  instance :obs_ff3, ClSc1Msff1x
  port [:obs_ff3, :q] => :obs_ff3_unused
  port [:obs_ff3, :so] => :scan_out
  port :array_wr_inhibit => [:obs_ff3, :d]
  port :l1clk => [:obs_ff3, :l1clk]
  port :scan_ch2 => [:obs_ff3, :si]
  port :aclk => [:obs_ff3, :siclk]
  port :bclk => [:obs_ff3, :soclk]
end
