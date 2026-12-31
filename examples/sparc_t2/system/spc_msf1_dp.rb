# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spc_msf1_dp.v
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

# design/sys/iop/spc/rtl/spc_msf1_dp.v:35 (fixed configuration)
class SpcMsf1Dp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc_msf1_dp"
  end

  input :l2clk
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_se_scancollar_out
  input :scan_in
  output :scan_out
  input :tcu_spc_mbist_start
  input :spc_mbist_fail_buf
  input :spc_mbist_done_buf
  output :tcu_spc_mbist_start_ff
  output :spc_mbist_fail_ff
  output :spc_mbist_done_ff

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :en
  wire :clk
  wire :tcu_spc_mbist_start_rep0
  wire :bank0_lat_scanin
  wire :bank0_lat_scanout
  wire :bank0_lat_din, width: 3
  wire :bank0_lat_dout, width: 3

  instance :chip_io_rep0, SpcMsf1DpbuffMacroDbuff32xRep1StackNoneWidth1
  port :tcu_spc_mbist_start => [:chip_io_rep0, :din]
  port [:chip_io_rep0, :dout] => :tcu_spc_mbist_start_rep0

  instance :bank0_lat, SpcMsf1DpmsffMacroStack8rWidth3
  port :bank0_lat_din => [:bank0_lat, :din]
  port :clk => [:bank0_lat, :clk]
  port :en => [:bank0_lat, :en]
  port :tcu_se_scancollar_out => [:bank0_lat, :se]
  port :bank0_lat_scanin => [:bank0_lat, :scan_in]
  port :siclk => [:bank0_lat, :siclk]
  port :soclk => [:bank0_lat, :soclk]
  port :pce_ov => [:bank0_lat, :pce_ov]
  port :stop => [:bank0_lat, :stop]
  port [:bank0_lat, :dout] => :bank0_lat_dout
  port [:bank0_lat, :scan_out] => :bank0_lat_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    en <= lit(1, width: 1)
    clk <= l2clk
    bank0_lat_scanin <= scan_in
    scan_out <= bank0_lat_scanout
    bank0_lat_din <= cat(tcu_spc_mbist_start_rep0, spc_mbist_fail_buf, spc_mbist_done_buf)
    spc_mbist_done_ff <= bank0_lat_dout[0]
    spc_mbist_fail_ff <= bank0_lat_dout[1]
    tcu_spc_mbist_start_ff <= bank0_lat_dout[2]
  end
end
