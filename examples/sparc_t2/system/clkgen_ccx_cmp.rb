# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: clkgen_ccx_cmp.v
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

# libs/clk/rtl/clkgen_ccx_cmp.v:277 (fixed configuration)
class ClkgenCcxCmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "clkgen_ccx_cmp"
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
  input :tcu_clk_stop_left
  input :tcu_clk_stop_right
  input :tcu_pce_ov
  input :rst_wmr_protect
  input :rst_wmr_
  input :rst_por_
  input :ccu_cmp_slow_sync_en
  input :ccu_slow_cmp_sync_en
  input :tcu_div_bypass_left
  input :tcu_div_bypass_right
  input :ccu_div_ph
  input :cluster_div_en
  input :gclk_left
  input :gclk_right
  input :cluster_arst_l_left
  input :cluster_arst_l_right
  input :clk_ext
  input :ccu_serdes_dtm
  input :tcu_aclk
  input :tcu_bclk
  input :scan_en
  input :scan_in

  wire :cclk_left
  wire :cclk_right
  wire :scan_tmp
  wire :xcluster_header_left_scan_in
  wire :xcluster_header_left_scan_en
  wire :xcluster_header_left_tcu_aclk
  wire :xcluster_header_left_tcu_bclk
  wire :xcluster_header_left_ccu_cmp_slow_sync_en
  wire :xcluster_header_left_ccu_slow_cmp_sync_en
  wire :xcluster_header_left_tcu_pce_ov
  wire :xcluster_header_left_rst_por_
  wire :xcluster_header_left_rst_wmr_
  wire :xcluster_header_left_rst_wmr_protect
  wire :xcluster_header_left_tcu_wr_inhibit

  instance :xcluster_header_right, N2ClkClstrHdrCust
  port :gclk_right => [:xcluster_header_right, :gclk]
  port :l2clk => [:xcluster_header_right, :l2clk]
  port :cluster_arst_l_right => [:xcluster_header_right, :cluster_arst_l]
  port :ccu_div_ph => [:xcluster_header_right, :ccu_div_ph]
  port :cluster_div_en => [:xcluster_header_right, :cluster_div_en]
  port :tcu_div_bypass_right => [:xcluster_header_right, :tcu_div_bypass]
  port :scan_in => [:xcluster_header_right, :scan_in]
  port :scan_en => [:xcluster_header_right, :scan_en]
  port :tcu_aclk => [:xcluster_header_right, :tcu_aclk]
  port :tcu_bclk => [:xcluster_header_right, :tcu_bclk]
  port :ccu_cmp_slow_sync_en => [:xcluster_header_right, :ccu_cmp_slow_sync_en]
  port :ccu_slow_cmp_sync_en => [:xcluster_header_right, :ccu_slow_cmp_sync_en]
  port :tcu_pce_ov => [:xcluster_header_right, :tcu_pce_ov]
  port :tcu_clk_stop_right => [:xcluster_header_right, :tcu_clk_stop]
  port :rst_por_ => [:xcluster_header_right, :rst_por_]
  port :rst_wmr_ => [:xcluster_header_right, :rst_wmr_]
  port :rst_wmr_protect => [:xcluster_header_right, :rst_wmr_protect]
  port :tcu_wr_inhibit => [:xcluster_header_right, :tcu_wr_inhibit]
  port :tcu_atpg_mode => [:xcluster_header_right, :tcu_atpg_mode]
  port [:xcluster_header_right, :array_wr_inhibit] => :array_wr_inhibit
  port [:xcluster_header_right, :aclk_wmr] => :aclk_wmr
  port [:xcluster_header_right, :aclk] => :aclk
  port [:xcluster_header_right, :bclk] => :bclk
  port [:xcluster_header_right, :cmp_slow_sync_en] => :cmp_slow_sync_en
  port [:xcluster_header_right, :slow_cmp_sync_en] => :slow_cmp_sync_en
  port [:xcluster_header_right, :pce_ov] => :pce_ov
  port [:xcluster_header_right, :por_] => :por_
  port [:xcluster_header_right, :wmr_] => :wmr_
  port [:xcluster_header_right, :wmr_protect] => :wmr_protect
  port [:xcluster_header_right, :scan_out] => :scan_out
  port [:xcluster_header_right, :cclk] => :cclk_right

  instance :xcluster_header_left, N2ClkClstrHdrCust
  port :gclk_left => [:xcluster_header_left, :gclk]
  port :l2clk => [:xcluster_header_left, :l2clk]
  port :cluster_arst_l_left => [:xcluster_header_left, :cluster_arst_l]
  port :ccu_div_ph => [:xcluster_header_left, :ccu_div_ph]
  port :cluster_div_en => [:xcluster_header_left, :cluster_div_en]
  port :tcu_div_bypass_left => [:xcluster_header_left, :tcu_div_bypass]
  port :xcluster_header_left_scan_in => [:xcluster_header_left, :scan_in]
  port :xcluster_header_left_scan_en => [:xcluster_header_left, :scan_en]
  port :xcluster_header_left_tcu_aclk => [:xcluster_header_left, :tcu_aclk]
  port :xcluster_header_left_tcu_bclk => [:xcluster_header_left, :tcu_bclk]
  port :xcluster_header_left_ccu_cmp_slow_sync_en => [:xcluster_header_left, :ccu_cmp_slow_sync_en]
  port :xcluster_header_left_ccu_slow_cmp_sync_en => [:xcluster_header_left, :ccu_slow_cmp_sync_en]
  port :xcluster_header_left_tcu_pce_ov => [:xcluster_header_left, :tcu_pce_ov]
  port :tcu_clk_stop_left => [:xcluster_header_left, :tcu_clk_stop]
  port :xcluster_header_left_rst_por_ => [:xcluster_header_left, :rst_por_]
  port :xcluster_header_left_rst_wmr_ => [:xcluster_header_left, :rst_wmr_]
  port :xcluster_header_left_rst_wmr_protect => [:xcluster_header_left, :rst_wmr_protect]
  port :xcluster_header_left_tcu_wr_inhibit => [:xcluster_header_left, :tcu_wr_inhibit]
  port :tcu_atpg_mode => [:xcluster_header_left, :tcu_atpg_mode]
  port [:xcluster_header_left, :cclk] => :cclk_left

  instance :xbottom, N2ClkCcxCmpCust
  port :cclk_left => [:xbottom, :cclk_left]
  port :cclk_right => [:xbottom, :cclk_right]
  port [:xbottom, :l2clk] => :l2clk

  instance :xtop, N2ClkCcxCmpCust
  port :cclk_left => [:xtop, :cclk_left]
  port :cclk_right => [:xtop, :cclk_right]

  behavior do
    xcluster_header_left_scan_in <= lit(0, width: 1)
    xcluster_header_left_scan_en <= lit(0, width: 1)
    xcluster_header_left_tcu_aclk <= lit(0, width: 1)
    xcluster_header_left_tcu_bclk <= lit(0, width: 1)
    xcluster_header_left_ccu_cmp_slow_sync_en <= lit(0, width: 1)
    xcluster_header_left_ccu_slow_cmp_sync_en <= lit(0, width: 1)
    xcluster_header_left_tcu_pce_ov <= lit(1, width: 1)
    xcluster_header_left_rst_por_ <= lit(0, width: 1)
    xcluster_header_left_rst_wmr_ <= lit(0, width: 1)
    xcluster_header_left_rst_wmr_protect <= lit(0, width: 1)
    xcluster_header_left_tcu_wr_inhibit <= lit(0, width: 1)
  end
end
