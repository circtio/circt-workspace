# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_sse_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_sse_dp.v:35 (fixed configuration)
class TluSseDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_sse_dp"
  end

  input :l2clk
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :scan_in
  input :tcu_shscan_clk_stop
  input :trl1_shscanid_2
  input :fls_ss_update_pc_w, width: 2
  input :pct0_shadow_pc_d, width: 46
  input :pct1_shadow_pc_d, width: 46
  input :fls0_spc_hardstop_request
  input :fls0_spc_softstop_request
  input :fls0_spc_trigger_pulse
  input :fls1_spc_hardstop_request
  input :fls1_spc_softstop_request
  input :fls1_spc_trigger_pulse
  output :scan_out
  output :sse_shscan_clk_stop
  output :sse_shadow_pc, width: 46
  output :tlu_hardstop_request
  output :tlu_softstop_request
  output :tlu_trigger_pulse

  wire :stop
  wire :en
  wire :clk
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :pc_e_lat_scanin
  wire :pc_e_lat_scanout
  wire :pc_e, width: 46
  wire :pc_m_lat_scanin
  wire :pc_m_lat_scanout
  wire :pc_m, width: 46
  wire :pc_b_lat_scanin
  wire :pc_b_lat_scanout
  wire :shscan_clk_stop_in
  wire :pc_b, width: 46
  wire :pc_w_lat_scanin
  wire :pc_w_lat_scanout
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :pc_e_lat_dout, width: 46
  wire :pc_m_lat_dout, width: 46
  wire :pc_b_lat_din, width: 48
  wire :pc_b_lat_dout, width: 48
  wire :pc_w_lat_sel0
  wire :pc_w_lat_sel1
  wire :pc_w_lat_dout, width: 46
  wire :debug_or_din0, width: 3
  wire :debug_or_din1, width: 3
  wire :debug_or_dout, width: 3

  instance :clk_control_buf, TluSseDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :pc_e_lat, TluSseDpMsffMacroLeft14MuxAopePorts2Stack60cWidth46
  port :pct1_shadow_pc_d => [:pc_e_lat, :din0]
  port :pct0_shadow_pc_d => [:pc_e_lat, :din1]
  port :trl1_shscanid_2 => [:pc_e_lat, :sel0]
  port :clk => [:pc_e_lat, :clk]
  port :en => [:pc_e_lat, :en]
  port :se => [:pc_e_lat, :se]
  port :pc_e_lat_scanin => [:pc_e_lat, :scan_in]
  port :siclk => [:pc_e_lat, :siclk]
  port :soclk => [:pc_e_lat, :soclk]
  port :pce_ov => [:pc_e_lat, :pce_ov]
  port :stop => [:pc_e_lat, :stop]
  port [:pc_e_lat, :dout] => :pc_e_lat_dout
  port [:pc_e_lat, :scan_out] => :pc_e_lat_scanout

  instance :pc_m_lat, TluSseDpMsffMacroLeft14Stack60cWidth46
  port :pc_e => [:pc_m_lat, :din]
  port :clk => [:pc_m_lat, :clk]
  port :en => [:pc_m_lat, :en]
  port :se => [:pc_m_lat, :se]
  port :pc_m_lat_scanin => [:pc_m_lat, :scan_in]
  port :siclk => [:pc_m_lat, :siclk]
  port :soclk => [:pc_m_lat, :soclk]
  port :pce_ov => [:pc_m_lat, :pce_ov]
  port :stop => [:pc_m_lat, :stop]
  port [:pc_m_lat, :dout] => :pc_m_lat_dout
  port [:pc_m_lat, :scan_out] => :pc_m_lat_scanout

  instance :pc_b_lat, TluSseDpMsffMacroLeft12Stack60cWidth48
  port :pc_b_lat_din => [:pc_b_lat, :din]
  port :clk => [:pc_b_lat, :clk]
  port :en => [:pc_b_lat, :en]
  port :se => [:pc_b_lat, :se]
  port :pc_b_lat_scanin => [:pc_b_lat, :scan_in]
  port :siclk => [:pc_b_lat, :siclk]
  port :soclk => [:pc_b_lat, :soclk]
  port :pce_ov => [:pc_b_lat, :pce_ov]
  port :stop => [:pc_b_lat, :stop]
  port [:pc_b_lat, :dout] => :pc_b_lat_dout
  port [:pc_b_lat, :scan_out] => :pc_b_lat_scanout

  instance :pc_w_lat, TluSseDpMsffMacroLeft14MuxAopePorts3Stack60cWidth46
  port :pc_b => [:pc_w_lat, :din0]
  port :pc_b => [:pc_w_lat, :din1]
  port :sse_shadow_pc => [:pc_w_lat, :din2]
  port :pc_w_lat_sel0 => [:pc_w_lat, :sel0]
  port :pc_w_lat_sel1 => [:pc_w_lat, :sel1]
  port :clk => [:pc_w_lat, :clk]
  port :en => [:pc_w_lat, :en]
  port :se => [:pc_w_lat, :se]
  port :pc_w_lat_scanin => [:pc_w_lat, :scan_in]
  port :siclk => [:pc_w_lat, :siclk]
  port :soclk => [:pc_w_lat, :soclk]
  port :pce_ov => [:pc_w_lat, :pce_ov]
  port :stop => [:pc_w_lat, :stop]
  port [:pc_w_lat, :dout] => :pc_w_lat_dout
  port [:pc_w_lat, :scan_out] => :pc_w_lat_scanout

  instance :debug_or, TluSseDpOrMacroPorts2Stack60cWidth3
  port :debug_or_din0 => [:debug_or, :din0]
  port :debug_or_din1 => [:debug_or, :din1]
  port [:debug_or, :dout] => :debug_or_dout

  behavior do
    stop <= lit(0, width: 1)
    en <= lit(1, width: 1)
    clk <= l2clk
    pc_e_lat_scanin <= scan_in
    pc_m_lat_scanin <= pc_e_lat_scanout
    pc_b_lat_scanin <= pc_m_lat_scanout
    pc_w_lat_scanin <= pc_b_lat_scanout
    scan_out <= pc_w_lat_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    pc_e <= pc_e_lat_dout
    pc_m <= pc_m_lat_dout
    pc_b_lat_din <= cat(pc_m, tcu_shscan_clk_stop, shscan_clk_stop_in)
    sse_shscan_clk_stop <= pc_b_lat_dout[0]
    shscan_clk_stop_in <= pc_b_lat_dout[1]
    pc_b <= pc_b_lat_dout[47..2]
    pc_w_lat_sel0 <= fls_ss_update_pc_w[0]
    pc_w_lat_sel1 <= fls_ss_update_pc_w[1]
    sse_shadow_pc <= pc_w_lat_dout
    debug_or_din0 <= cat(fls0_spc_hardstop_request, fls0_spc_softstop_request, fls0_spc_trigger_pulse)
    debug_or_din1 <= cat(fls1_spc_hardstop_request, fls1_spc_softstop_request, fls1_spc_trigger_pulse)
    tlu_trigger_pulse <= debug_or_dout[0]
    tlu_softstop_request <= debug_or_dout[1]
    tlu_hardstop_request <= debug_or_dout[2]
  end
end
