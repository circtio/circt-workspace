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

# libs/tisram/soc/n2_l2d_sp_512kb_cust_l/n2_l2d_sp_512kb_cust/rtl/n2_l2d_sp_512kb_cust.v:16792 (fixed configuration)
class N2ClkClstrHdrSync < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_clk_clstr_hdr_sync"
  end

  input :div_r
  input :gclk
  input :l1clk
  input :ccu_slow_cmp_sync_en
  input :ccu_cmp_slow_sync_en
  input :rst_por_
  input :rst_wmr_
  input :scan_in
  input :aclk
  input :bclk
  output :slow_cmp_sync_en
  output :cmp_slow_sync_en
  output :por_
  output :wmr_
  output :scan_out

  wire :scan_ch1
  wire :scan_ch2
  wire :scan_ch3

  instance :slow_cmp_sync_en_syncff, N2ClkClstrHdrSyncFf
  port :ccu_slow_cmp_sync_en => [:slow_cmp_sync_en_syncff, :din]
  port [:slow_cmp_sync_en_syncff, :synced] => :slow_cmp_sync_en
  port :gclk => [:slow_cmp_sync_en_syncff, :clkin]
  port :l1clk => [:slow_cmp_sync_en_syncff, :sync_clk]
  port :div_r => [:slow_cmp_sync_en_syncff, :sel]
  port :aclk => [:slow_cmp_sync_en_syncff, :siclk]
  port :bclk => [:slow_cmp_sync_en_syncff, :soclk]
  port :scan_in => [:slow_cmp_sync_en_syncff, :si]
  port [:slow_cmp_sync_en_syncff, :so] => :scan_ch1

  instance :cmp_slow_sync_en_syncff, N2ClkClstrHdrSyncFf
  port :ccu_cmp_slow_sync_en => [:cmp_slow_sync_en_syncff, :din]
  port [:cmp_slow_sync_en_syncff, :synced] => :cmp_slow_sync_en
  port :gclk => [:cmp_slow_sync_en_syncff, :clkin]
  port :l1clk => [:cmp_slow_sync_en_syncff, :sync_clk]
  port :div_r => [:cmp_slow_sync_en_syncff, :sel]
  port :aclk => [:cmp_slow_sync_en_syncff, :siclk]
  port :bclk => [:cmp_slow_sync_en_syncff, :soclk]
  port :scan_ch1 => [:cmp_slow_sync_en_syncff, :si]
  port [:cmp_slow_sync_en_syncff, :so] => :scan_ch2

  instance :por_syncff, N2ClkClstrHdrSyncFf
  port :rst_por_ => [:por_syncff, :din]
  port [:por_syncff, :synced] => :por_
  port :gclk => [:por_syncff, :clkin]
  port :l1clk => [:por_syncff, :sync_clk]
  port :div_r => [:por_syncff, :sel]
  port :aclk => [:por_syncff, :siclk]
  port :bclk => [:por_syncff, :soclk]
  port :scan_ch2 => [:por_syncff, :si]
  port [:por_syncff, :so] => :scan_ch3

  instance :wmr_syncff, N2ClkClstrHdrSyncFf
  port :rst_wmr_ => [:wmr_syncff, :din]
  port [:wmr_syncff, :synced] => :wmr_
  port :gclk => [:wmr_syncff, :clkin]
  port :l1clk => [:wmr_syncff, :sync_clk]
  port :div_r => [:wmr_syncff, :sel]
  port :aclk => [:wmr_syncff, :siclk]
  port :bclk => [:wmr_syncff, :soclk]
  port :scan_ch3 => [:wmr_syncff, :si]
  port [:wmr_syncff, :so] => :scan_out
end
