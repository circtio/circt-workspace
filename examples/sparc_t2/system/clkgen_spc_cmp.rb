# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: clkgen_spc_cmp.v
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

# libs/clk/rtl/clkgen_spc_cmp.v:35 (fixed configuration)
class ClkgenSpcCmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "clkgen_spc_cmp"
  end

  output :array_wr_inhibit
  input :tcu_atpg_mode
  input :tcu_wr_inhibit
  output :l2clk
  output :aclk
  output :bclk
  output :scan_out
  output :pce_ov
  output :aclk_wmr
  output :wmr_protect
  output :wmr_
  output :por_
  output :cmp_slow_sync_en
  output :slow_cmp_sync_en
  input :tcu_clk_stop
  input :tcu_pce_ov
  input :rst_wmr_protect
  input :rst_wmr_
  input :rst_por_
  input :ccu_cmp_slow_sync_en
  input :ccu_slow_cmp_sync_en
  input :tcu_div_bypass
  input :ccu_div_ph
  input :cluster_div_en
  input :gclk
  input :cluster_arst_l
  input :clk_ext
  input :ccu_serdes_dtm
  input :tcu_aclk
  input :tcu_bclk
  input :scan_en
  input :scan_in

  wire :cclk

  instance :xcluster_header, N2ClkClstrHdrCust
  port :gclk => [:xcluster_header, :gclk]
  port :l2clk => [:xcluster_header, :l2clk]
  port :cluster_arst_l => [:xcluster_header, :cluster_arst_l]
  port :ccu_div_ph => [:xcluster_header, :ccu_div_ph]
  port :cluster_div_en => [:xcluster_header, :cluster_div_en]
  port :tcu_div_bypass => [:xcluster_header, :tcu_div_bypass]
  port :scan_in => [:xcluster_header, :scan_in]
  port :scan_en => [:xcluster_header, :scan_en]
  port :tcu_aclk => [:xcluster_header, :tcu_aclk]
  port :tcu_bclk => [:xcluster_header, :tcu_bclk]
  port :ccu_cmp_slow_sync_en => [:xcluster_header, :ccu_cmp_slow_sync_en]
  port :ccu_slow_cmp_sync_en => [:xcluster_header, :ccu_slow_cmp_sync_en]
  port :tcu_pce_ov => [:xcluster_header, :tcu_pce_ov]
  port :tcu_clk_stop => [:xcluster_header, :tcu_clk_stop]
  port :rst_por_ => [:xcluster_header, :rst_por_]
  port :rst_wmr_ => [:xcluster_header, :rst_wmr_]
  port :rst_wmr_protect => [:xcluster_header, :rst_wmr_protect]
  port :tcu_wr_inhibit => [:xcluster_header, :tcu_wr_inhibit]
  port :tcu_atpg_mode => [:xcluster_header, :tcu_atpg_mode]
  port [:xcluster_header, :array_wr_inhibit] => :array_wr_inhibit
  port [:xcluster_header, :aclk_wmr] => :aclk_wmr
  port [:xcluster_header, :aclk] => :aclk
  port [:xcluster_header, :bclk] => :bclk
  port [:xcluster_header, :cmp_slow_sync_en] => :cmp_slow_sync_en
  port [:xcluster_header, :slow_cmp_sync_en] => :slow_cmp_sync_en
  port [:xcluster_header, :pce_ov] => :pce_ov
  port [:xcluster_header, :por_] => :por_
  port [:xcluster_header, :wmr_] => :wmr_
  port [:xcluster_header, :wmr_protect] => :wmr_protect
  port [:xcluster_header, :scan_out] => :scan_out
  port [:xcluster_header, :cclk] => :cclk

  instance :xright, N2ClkSpcCmpCust
  port :cclk => [:xright, :cclk]
  port [:xright, :l2clk] => :l2clk

  instance :xleft, N2ClkSpcCmpCust
  port :cclk => [:xleft, :cclk]
end
