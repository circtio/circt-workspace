# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_ssd_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_ssd_dp.v:35 (fixed configuration)
class TluSsdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_ssd_dp"
  end

  input :shscan_l2clk
  input :tcu_shscan_scan_in
  input :tcu_shscan_pce_ov
  input :tcu_shscan_aclk
  input :tcu_shscan_bclk
  input :tcu_shscan_scan_en
  input :trl1_shscanid_2
  input :sse_shscan_clk_stop
  input :sse_shadow_pc, width: 46
  input :tsd0_shadow_pstate, width: 11
  input :tsd1_shadow_pstate, width: 11
  input :tsd0_shadow_tpc, width: 46
  input :tsd1_shadow_tpc, width: 46
  input :tsd0_shadow_tt, width: 9
  input :tsd1_shadow_tt, width: 9
  input :trl0_shadow_tl, width: 3
  input :trl1_shadow_tl, width: 3
  input :trl0_tl_for_tt, width: 3
  input :trl1_tl_for_tt, width: 3
  output :spc_shscan_scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :en
  wire :clk
  wire :se
  wire :shadow_0_lat_scan_out
  wire :shadow_unused, width: 118
  wire :shadow_0_lat_din0, width: 60
  wire :shadow_0_lat_din1, width: 60
  wire :shadow_0_lat_dout, width: 60
  wire :shadow_1_lat_din0, width: 58
  wire :shadow_1_lat_din1, width: 58
  wire :shadow_1_lat_dout, width: 58

  instance :shadow_0_lat, TluSsdDpMsffMacroMuxAopePorts2Stack60cWidth60
  port :shadow_0_lat_din0 => [:shadow_0_lat, :din0]
  port :shadow_0_lat_din1 => [:shadow_0_lat, :din1]
  port :trl1_shscanid_2 => [:shadow_0_lat, :sel0]
  port :clk => [:shadow_0_lat, :clk]
  port :en => [:shadow_0_lat, :en]
  port :se => [:shadow_0_lat, :se]
  port :tcu_shscan_scan_in => [:shadow_0_lat, :scan_in]
  port :siclk => [:shadow_0_lat, :siclk]
  port :soclk => [:shadow_0_lat, :soclk]
  port :pce_ov => [:shadow_0_lat, :pce_ov]
  port :stop => [:shadow_0_lat, :stop]
  port [:shadow_0_lat, :dout] => :shadow_0_lat_dout
  port [:shadow_0_lat, :scan_out] => :shadow_0_lat_scan_out

  instance :shadow_1_lat, TluSsdDpMsffMacroMuxAopePorts2Stack60cWidth58
  port :shadow_1_lat_din0 => [:shadow_1_lat, :din0]
  port :shadow_1_lat_din1 => [:shadow_1_lat, :din1]
  port :trl1_shscanid_2 => [:shadow_1_lat, :sel0]
  port :clk => [:shadow_1_lat, :clk]
  port :en => [:shadow_1_lat, :en]
  port :se => [:shadow_1_lat, :se]
  port :shadow_0_lat_scan_out => [:shadow_1_lat, :scan_in]
  port :siclk => [:shadow_1_lat, :siclk]
  port :soclk => [:shadow_1_lat, :soclk]
  port :pce_ov => [:shadow_1_lat, :pce_ov]
  port :stop => [:shadow_1_lat, :stop]
  port [:shadow_1_lat, :dout] => :shadow_1_lat_dout
  port [:shadow_1_lat, :scan_out] => :spc_shscan_scan_out

  behavior do
    pce_ov <= tcu_shscan_pce_ov
    stop <= sse_shscan_clk_stop
    siclk <= tcu_shscan_aclk
    soclk <= tcu_shscan_bclk
    en <= lit(1, width: 1)
    clk <= shscan_l2clk
    se <= tcu_shscan_scan_en
    shadow_0_lat_din0 <= cat(sse_shadow_pc, tsd1_shadow_pstate, trl1_shadow_tl)
    shadow_0_lat_din1 <= cat(sse_shadow_pc, tsd0_shadow_pstate, trl0_shadow_tl)
    shadow_1_lat_din0 <= cat(tsd1_shadow_tpc, tsd1_shadow_tt, trl1_tl_for_tt)
    shadow_1_lat_din1 <= cat(tsd0_shadow_tpc, tsd0_shadow_tt, trl0_tl_for_tt)
    shadow_unused <= cat(shadow_0_lat_dout, shadow_1_lat_dout)
  end
end
