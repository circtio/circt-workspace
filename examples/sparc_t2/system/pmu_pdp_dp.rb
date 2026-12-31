# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pmu_pdp_dp.v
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

# design/sys/iop/spc/pmu/rtl/pmu_pdp_dp.v:35 (fixed configuration)
class PmuPdpDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pmu_pdp_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :scan_out
  input :in_rngl_cdbus, width: 64
  input :pct_rd_pic, width: 8
  input :pct_rd_a_pic
  input :pct_rd_pic_pcr
  input :pct_bypass_asi
  input :pct_pcr_data, width: 32
  input :pct_exception
  input :pct_pic_clken, width: 8
  input :pct_pic07_w2_clken
  input :pct_wr_pic_w2, width: 8
  input :pct_incr_pic_w1, width: 7
  input :pct_incr_asi_w1
  input :pct_pich07_add_w2, width: 4
  input :pct_picl07_add_w2, width: 4
  input :pmu_asi_clken
  output :pmu_rngl_cdbus, width: 64
  output :pdp_asi_din_to_pctl, width: 32
  output :pdp_asi_ctlin_to_pctl_15_8, width: 8
  output :pdp_asi_ctlin_to_pctl_4_0, width: 5
  output :pdp_pich_cout07
  output :pdp_picl_cout07
  output :pdp_pich_wrap, width: 8
  output :pdp_picl_wrap, width: 8

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :asi_din_scanin
  wire :asi_din_scanout
  wire :pdp_asi_din, width: 64
  wire :pic0_scanin
  wire :pic0_scanout
  wire :pich07_incr, width: 32
  wire :picl07_incr, width: 32
  wire :pich0, width: 32
  wire :picl0, width: 32
  wire :pdp_pich_wrapa, width: 8
  wire :pdp_picl_wrapa, width: 8
  wire :pdp_pich_wrapb, width: 8
  wire :pdp_picl_wrapb, width: 8
  wire :pic1_scanin
  wire :pic1_scanout
  wire :pich1, width: 32
  wire :picl1, width: 32
  wire :pic2_scanin
  wire :pic2_scanout
  wire :pich2, width: 32
  wire :picl2, width: 32
  wire :pic3_scanin
  wire :pic3_scanout
  wire :pich3, width: 32
  wire :picl3, width: 32
  wire :pic4_scanin
  wire :pic4_scanout
  wire :pich4, width: 32
  wire :picl4, width: 32
  wire :pic5_scanin
  wire :pic5_scanout
  wire :pich5, width: 32
  wire :picl5, width: 32
  wire :pic6_scanin
  wire :pic6_scanout
  wire :pich6, width: 32
  wire :picl6, width: 32
  wire :pic7_scanin
  wire :pic7_scanout
  wire :pich7, width: 32
  wire :picl7, width: 32
  wire :pich07_w1, width: 32
  wire :picl07_w1, width: 32
  wire :pic07_w2_scanin
  wire :pic07_w2_scanout
  wire :pich07_w2, width: 32
  wire :picl07_w2, width: 32
  wire :pdp_pic_data, width: 64
  wire :picpcr_data, width: 64
  wire :asi_dout_scanin
  wire :asi_dout_scanout
  wire :pmu_rngl_cdbus_nobuf, width: 64
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :asi_din_dout, width: 64
  wire :pic0_din1, width: 64
  wire :pic0_sel0
  wire :pic0_en
  wire :pic0_dout, width: 64
  wire :pic0hca_din0, width: 16
  wire :pic0hca_din1, width: 16
  wire :pic0hca_dout
  wire :pic0lca_din0, width: 16
  wire :pic0lca_din1, width: 16
  wire :pic0lca_dout
  wire :pic0hcb_din0, width: 12
  wire :pic0hcb_din1, width: 12
  wire :pic0hcb_dout
  wire :pic0lcb_din0, width: 12
  wire :pic0lcb_din1, width: 12
  wire :pic0lcb_dout
  wire :pic1_din1, width: 64
  wire :pic1_sel0
  wire :pic1_en
  wire :pic1_dout, width: 64
  wire :pic1hca_din0, width: 16
  wire :pic1hca_din1, width: 16
  wire :pic1hca_dout
  wire :pic1lca_din0, width: 16
  wire :pic1lca_din1, width: 16
  wire :pic1lca_dout
  wire :pic1hcb_din0, width: 12
  wire :pic1hcb_din1, width: 12
  wire :pic1hcb_dout
  wire :pic1lcb_din0, width: 12
  wire :pic1lcb_din1, width: 12
  wire :pic1lcb_dout
  wire :pic2_din1, width: 64
  wire :pic2_sel0
  wire :pic2_en
  wire :pic2_dout, width: 64
  wire :pic2hca_din0, width: 16
  wire :pic2hca_din1, width: 16
  wire :pic2hca_dout
  wire :pic2lca_din0, width: 16
  wire :pic2lca_din1, width: 16
  wire :pic2lca_dout
  wire :pic2hcb_din0, width: 12
  wire :pic2hcb_din1, width: 12
  wire :pic2hcb_dout
  wire :pic2lcb_din0, width: 12
  wire :pic2lcb_din1, width: 12
  wire :pic2lcb_dout
  wire :pic3_din1, width: 64
  wire :pic3_sel0
  wire :pic3_en
  wire :pic3_dout, width: 64
  wire :pic3hca_din0, width: 16
  wire :pic3hca_din1, width: 16
  wire :pic3hca_dout
  wire :pic3lca_din0, width: 16
  wire :pic3lca_din1, width: 16
  wire :pic3lca_dout
  wire :pic3hcb_din0, width: 12
  wire :pic3hcb_din1, width: 12
  wire :pic3hcb_dout
  wire :pic3lcb_din0, width: 12
  wire :pic3lcb_din1, width: 12
  wire :pic3lcb_dout
  wire :pic4_din1, width: 64
  wire :pic4_sel0
  wire :pic4_en
  wire :pic4_dout, width: 64
  wire :pic4hca_din0, width: 16
  wire :pic4hca_din1, width: 16
  wire :pic4hca_dout
  wire :pic4lca_din0, width: 16
  wire :pic4lca_din1, width: 16
  wire :pic4lca_dout
  wire :pic4hcb_din0, width: 12
  wire :pic4hcb_din1, width: 12
  wire :pic4hcb_dout
  wire :pic4lcb_din0, width: 12
  wire :pic4lcb_din1, width: 12
  wire :pic4lcb_dout
  wire :pic5_din1, width: 64
  wire :pic5_sel0
  wire :pic5_en
  wire :pic5_dout, width: 64
  wire :pic5hca_din0, width: 16
  wire :pic5hca_din1, width: 16
  wire :pic5hca_dout
  wire :pic5lca_din0, width: 16
  wire :pic5lca_din1, width: 16
  wire :pic5lca_dout
  wire :pic5hcb_din0, width: 12
  wire :pic5hcb_din1, width: 12
  wire :pic5hcb_dout
  wire :pic5lcb_din0, width: 12
  wire :pic5lcb_din1, width: 12
  wire :pic5lcb_dout
  wire :pic6_din1, width: 64
  wire :pic6_sel0
  wire :pic6_en
  wire :pic6_dout, width: 64
  wire :pic6hca_din0, width: 16
  wire :pic6hca_din1, width: 16
  wire :pic6hca_dout
  wire :pic6lca_din0, width: 16
  wire :pic6lca_din1, width: 16
  wire :pic6lca_dout
  wire :pic6hcb_din0, width: 12
  wire :pic6hcb_din1, width: 12
  wire :pic6hcb_dout
  wire :pic6lcb_din0, width: 12
  wire :pic6lcb_din1, width: 12
  wire :pic6lcb_dout
  wire :pic7_din1, width: 64
  wire :pic7_sel0
  wire :pic7_en
  wire :pic7_dout, width: 64
  wire :pic7hca_din0, width: 16
  wire :pic7hca_din1, width: 16
  wire :pic7hca_dout
  wire :pic7lca_din0, width: 16
  wire :pic7lca_din1, width: 16
  wire :pic7lca_dout
  wire :pic7hcb_din0, width: 12
  wire :pic7hcb_din1, width: 12
  wire :pic7hcb_dout
  wire :pic7lcb_din0, width: 12
  wire :pic7lcb_din1, width: 12
  wire :pic7lcb_dout
  wire :pich0wrap_din0, width: 16
  wire :pich0wrap_din1, width: 16
  wire :pich0wrap_dout, width: 16
  wire :pic07_mux_din0, width: 64
  wire :pic07_mux_din1, width: 64
  wire :pic07_mux_din2, width: 64
  wire :pic07_mux_din3, width: 64
  wire :pic07_mux_din4, width: 64
  wire :pic07_mux_din5, width: 64
  wire :pic07_mux_din6, width: 64
  wire :pic07_mux_din7, width: 64
  wire :pic07_mux_sel0
  wire :pic07_mux_sel1
  wire :pic07_mux_sel2
  wire :pic07_mux_sel3
  wire :pic07_mux_sel4
  wire :pic07_mux_sel5
  wire :pic07_mux_sel6
  wire :pic07_mux_dout, width: 64
  wire :pic07_w2_din1, width: 64
  wire :pic07_w2_dout, width: 64
  wire :pich07_cla_cin
  wire :pich07_cla_din0, width: 32
  wire :pich07_cla_dout, width: 32
  wire :picl07_cla_cin
  wire :picl07_cla_din0, width: 32
  wire :picl07_cla_dout, width: 32
  wire :pic_mux_din0, width: 64
  wire :pic_mux_sel0
  wire :pic_mux_din1, width: 64
  wire :pic_mux_sel1
  wire :pic_mux_din2, width: 64
  wire :pic_mux_sel2
  wire :pic_mux_din3, width: 64
  wire :pic_mux_sel3
  wire :pic_mux_din4, width: 64
  wire :pic_mux_sel4
  wire :pic_mux_din5, width: 64
  wire :pic_mux_sel5
  wire :pic_mux_din6, width: 64
  wire :pic_mux_sel6
  wire :pic_mux_din7, width: 64
  wire :pic_mux_sel7
  wire :pic_mux_dout, width: 64
  wire :picpcr_mux_din1, width: 64
  wire :picpcr_mux_dout, width: 64
  wire :asi_dout_din2, width: 64
  wire :asi_dout_dout, width: 64
  wire :rngl_out_buf_dout, width: 64

  instance :test_rep0, PmuPdpDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :asi_din, PmuPdpDpMsffMacroStack64cWidth64
  port :in_rngl_cdbus => [:asi_din, :din]
  port :l2clk => [:asi_din, :clk]
  port :pmu_asi_clken => [:asi_din, :en]
  port :se => [:asi_din, :se]
  port :asi_din_scanin => [:asi_din, :scan_in]
  port :siclk => [:asi_din, :siclk]
  port :soclk => [:asi_din, :soclk]
  port :pce_ov => [:asi_din, :pce_ov]
  port :stop => [:asi_din, :stop]
  port [:asi_din, :dout] => :asi_din_dout
  port [:asi_din, :scan_out] => :asi_din_scanout

  instance :pic0, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic0, :din0]
  port :pic0_din1 => [:pic0, :din1]
  port :pic0_sel0 => [:pic0, :sel0]
  port :l2clk => [:pic0, :clk]
  port :pic0_en => [:pic0, :en]
  port :se => [:pic0, :se]
  port :pic0_scanin => [:pic0, :scan_in]
  port :siclk => [:pic0, :siclk]
  port :soclk => [:pic0, :soclk]
  port :pce_ov => [:pic0, :pce_ov]
  port :stop => [:pic0, :stop]
  port [:pic0, :dout] => :pic0_dout
  port [:pic0, :scan_out] => :pic0_scanout

  instance :pic0hca, PmuPdpDpCmpMacroWidth16
  port :pic0hca_din0 => [:pic0hca, :din0]
  port :pic0hca_din1 => [:pic0hca, :din1]
  port [:pic0hca, :dout] => :pic0hca_dout

  instance :pic0lca, PmuPdpDpCmpMacroWidth16
  port :pic0lca_din0 => [:pic0lca, :din0]
  port :pic0lca_din1 => [:pic0lca, :din1]
  port [:pic0lca, :dout] => :pic0lca_dout

  instance :pic0hcb, PmuPdpDpCmpMacroWidth12
  port :pic0hcb_din0 => [:pic0hcb, :din0]
  port :pic0hcb_din1 => [:pic0hcb, :din1]
  port [:pic0hcb, :dout] => :pic0hcb_dout

  instance :pic0lcb, PmuPdpDpCmpMacroWidth12
  port :pic0lcb_din0 => [:pic0lcb, :din0]
  port :pic0lcb_din1 => [:pic0lcb, :din1]
  port [:pic0lcb, :dout] => :pic0lcb_dout

  instance :pic1, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic1, :din0]
  port :pic1_din1 => [:pic1, :din1]
  port :pic1_sel0 => [:pic1, :sel0]
  port :l2clk => [:pic1, :clk]
  port :pic1_en => [:pic1, :en]
  port :se => [:pic1, :se]
  port :pic1_scanin => [:pic1, :scan_in]
  port :siclk => [:pic1, :siclk]
  port :soclk => [:pic1, :soclk]
  port :pce_ov => [:pic1, :pce_ov]
  port :stop => [:pic1, :stop]
  port [:pic1, :dout] => :pic1_dout
  port [:pic1, :scan_out] => :pic1_scanout

  instance :pic1hca, PmuPdpDpCmpMacroWidth16
  port :pic1hca_din0 => [:pic1hca, :din0]
  port :pic1hca_din1 => [:pic1hca, :din1]
  port [:pic1hca, :dout] => :pic1hca_dout

  instance :pic1lca, PmuPdpDpCmpMacroWidth16
  port :pic1lca_din0 => [:pic1lca, :din0]
  port :pic1lca_din1 => [:pic1lca, :din1]
  port [:pic1lca, :dout] => :pic1lca_dout

  instance :pic1hcb, PmuPdpDpCmpMacroWidth12
  port :pic1hcb_din0 => [:pic1hcb, :din0]
  port :pic1hcb_din1 => [:pic1hcb, :din1]
  port [:pic1hcb, :dout] => :pic1hcb_dout

  instance :pic1lcb, PmuPdpDpCmpMacroWidth12
  port :pic1lcb_din0 => [:pic1lcb, :din0]
  port :pic1lcb_din1 => [:pic1lcb, :din1]
  port [:pic1lcb, :dout] => :pic1lcb_dout

  instance :pic2, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic2, :din0]
  port :pic2_din1 => [:pic2, :din1]
  port :pic2_sel0 => [:pic2, :sel0]
  port :l2clk => [:pic2, :clk]
  port :pic2_en => [:pic2, :en]
  port :se => [:pic2, :se]
  port :pic2_scanin => [:pic2, :scan_in]
  port :siclk => [:pic2, :siclk]
  port :soclk => [:pic2, :soclk]
  port :pce_ov => [:pic2, :pce_ov]
  port :stop => [:pic2, :stop]
  port [:pic2, :dout] => :pic2_dout
  port [:pic2, :scan_out] => :pic2_scanout

  instance :pic2hca, PmuPdpDpCmpMacroWidth16
  port :pic2hca_din0 => [:pic2hca, :din0]
  port :pic2hca_din1 => [:pic2hca, :din1]
  port [:pic2hca, :dout] => :pic2hca_dout

  instance :pic2lca, PmuPdpDpCmpMacroWidth16
  port :pic2lca_din0 => [:pic2lca, :din0]
  port :pic2lca_din1 => [:pic2lca, :din1]
  port [:pic2lca, :dout] => :pic2lca_dout

  instance :pic2hcb, PmuPdpDpCmpMacroWidth12
  port :pic2hcb_din0 => [:pic2hcb, :din0]
  port :pic2hcb_din1 => [:pic2hcb, :din1]
  port [:pic2hcb, :dout] => :pic2hcb_dout

  instance :pic2lcb, PmuPdpDpCmpMacroWidth12
  port :pic2lcb_din0 => [:pic2lcb, :din0]
  port :pic2lcb_din1 => [:pic2lcb, :din1]
  port [:pic2lcb, :dout] => :pic2lcb_dout

  instance :pic3, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic3, :din0]
  port :pic3_din1 => [:pic3, :din1]
  port :pic3_sel0 => [:pic3, :sel0]
  port :l2clk => [:pic3, :clk]
  port :pic3_en => [:pic3, :en]
  port :se => [:pic3, :se]
  port :pic3_scanin => [:pic3, :scan_in]
  port :siclk => [:pic3, :siclk]
  port :soclk => [:pic3, :soclk]
  port :pce_ov => [:pic3, :pce_ov]
  port :stop => [:pic3, :stop]
  port [:pic3, :dout] => :pic3_dout
  port [:pic3, :scan_out] => :pic3_scanout

  instance :pic3hca, PmuPdpDpCmpMacroWidth16
  port :pic3hca_din0 => [:pic3hca, :din0]
  port :pic3hca_din1 => [:pic3hca, :din1]
  port [:pic3hca, :dout] => :pic3hca_dout

  instance :pic3lca, PmuPdpDpCmpMacroWidth16
  port :pic3lca_din0 => [:pic3lca, :din0]
  port :pic3lca_din1 => [:pic3lca, :din1]
  port [:pic3lca, :dout] => :pic3lca_dout

  instance :pic3hcb, PmuPdpDpCmpMacroWidth12
  port :pic3hcb_din0 => [:pic3hcb, :din0]
  port :pic3hcb_din1 => [:pic3hcb, :din1]
  port [:pic3hcb, :dout] => :pic3hcb_dout

  instance :pic3lcb, PmuPdpDpCmpMacroWidth12
  port :pic3lcb_din0 => [:pic3lcb, :din0]
  port :pic3lcb_din1 => [:pic3lcb, :din1]
  port [:pic3lcb, :dout] => :pic3lcb_dout

  instance :pic4, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic4, :din0]
  port :pic4_din1 => [:pic4, :din1]
  port :pic4_sel0 => [:pic4, :sel0]
  port :l2clk => [:pic4, :clk]
  port :pic4_en => [:pic4, :en]
  port :se => [:pic4, :se]
  port :pic4_scanin => [:pic4, :scan_in]
  port :siclk => [:pic4, :siclk]
  port :soclk => [:pic4, :soclk]
  port :pce_ov => [:pic4, :pce_ov]
  port :stop => [:pic4, :stop]
  port [:pic4, :dout] => :pic4_dout
  port [:pic4, :scan_out] => :pic4_scanout

  instance :pic4hca, PmuPdpDpCmpMacroWidth16
  port :pic4hca_din0 => [:pic4hca, :din0]
  port :pic4hca_din1 => [:pic4hca, :din1]
  port [:pic4hca, :dout] => :pic4hca_dout

  instance :pic4lca, PmuPdpDpCmpMacroWidth16
  port :pic4lca_din0 => [:pic4lca, :din0]
  port :pic4lca_din1 => [:pic4lca, :din1]
  port [:pic4lca, :dout] => :pic4lca_dout

  instance :pic4hcb, PmuPdpDpCmpMacroWidth12
  port :pic4hcb_din0 => [:pic4hcb, :din0]
  port :pic4hcb_din1 => [:pic4hcb, :din1]
  port [:pic4hcb, :dout] => :pic4hcb_dout

  instance :pic4lcb, PmuPdpDpCmpMacroWidth12
  port :pic4lcb_din0 => [:pic4lcb, :din0]
  port :pic4lcb_din1 => [:pic4lcb, :din1]
  port [:pic4lcb, :dout] => :pic4lcb_dout

  instance :pic5, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic5, :din0]
  port :pic5_din1 => [:pic5, :din1]
  port :pic5_sel0 => [:pic5, :sel0]
  port :l2clk => [:pic5, :clk]
  port :pic5_en => [:pic5, :en]
  port :se => [:pic5, :se]
  port :pic5_scanin => [:pic5, :scan_in]
  port :siclk => [:pic5, :siclk]
  port :soclk => [:pic5, :soclk]
  port :pce_ov => [:pic5, :pce_ov]
  port :stop => [:pic5, :stop]
  port [:pic5, :dout] => :pic5_dout
  port [:pic5, :scan_out] => :pic5_scanout

  instance :pic5hca, PmuPdpDpCmpMacroWidth16
  port :pic5hca_din0 => [:pic5hca, :din0]
  port :pic5hca_din1 => [:pic5hca, :din1]
  port [:pic5hca, :dout] => :pic5hca_dout

  instance :pic5lca, PmuPdpDpCmpMacroWidth16
  port :pic5lca_din0 => [:pic5lca, :din0]
  port :pic5lca_din1 => [:pic5lca, :din1]
  port [:pic5lca, :dout] => :pic5lca_dout

  instance :pic5hcb, PmuPdpDpCmpMacroWidth12
  port :pic5hcb_din0 => [:pic5hcb, :din0]
  port :pic5hcb_din1 => [:pic5hcb, :din1]
  port [:pic5hcb, :dout] => :pic5hcb_dout

  instance :pic5lcb, PmuPdpDpCmpMacroWidth12
  port :pic5lcb_din0 => [:pic5lcb, :din0]
  port :pic5lcb_din1 => [:pic5lcb, :din1]
  port [:pic5lcb, :dout] => :pic5lcb_dout

  instance :pic6, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic6, :din0]
  port :pic6_din1 => [:pic6, :din1]
  port :pic6_sel0 => [:pic6, :sel0]
  port :l2clk => [:pic6, :clk]
  port :pic6_en => [:pic6, :en]
  port :se => [:pic6, :se]
  port :pic6_scanin => [:pic6, :scan_in]
  port :siclk => [:pic6, :siclk]
  port :soclk => [:pic6, :soclk]
  port :pce_ov => [:pic6, :pce_ov]
  port :stop => [:pic6, :stop]
  port [:pic6, :dout] => :pic6_dout
  port [:pic6, :scan_out] => :pic6_scanout

  instance :pic6hca, PmuPdpDpCmpMacroWidth16
  port :pic6hca_din0 => [:pic6hca, :din0]
  port :pic6hca_din1 => [:pic6hca, :din1]
  port [:pic6hca, :dout] => :pic6hca_dout

  instance :pic6lca, PmuPdpDpCmpMacroWidth16
  port :pic6lca_din0 => [:pic6lca, :din0]
  port :pic6lca_din1 => [:pic6lca, :din1]
  port [:pic6lca, :dout] => :pic6lca_dout

  instance :pic6hcb, PmuPdpDpCmpMacroWidth12
  port :pic6hcb_din0 => [:pic6hcb, :din0]
  port :pic6hcb_din1 => [:pic6hcb, :din1]
  port [:pic6hcb, :dout] => :pic6hcb_dout

  instance :pic6lcb, PmuPdpDpCmpMacroWidth12
  port :pic6lcb_din0 => [:pic6lcb, :din0]
  port :pic6lcb_din1 => [:pic6lcb, :din1]
  port [:pic6lcb, :dout] => :pic6lcb_dout

  instance :pic7, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic7, :din0]
  port :pic7_din1 => [:pic7, :din1]
  port :pic7_sel0 => [:pic7, :sel0]
  port :l2clk => [:pic7, :clk]
  port :pic7_en => [:pic7, :en]
  port :se => [:pic7, :se]
  port :pic7_scanin => [:pic7, :scan_in]
  port :siclk => [:pic7, :siclk]
  port :soclk => [:pic7, :soclk]
  port :pce_ov => [:pic7, :pce_ov]
  port :stop => [:pic7, :stop]
  port [:pic7, :dout] => :pic7_dout
  port [:pic7, :scan_out] => :pic7_scanout

  instance :pic7hca, PmuPdpDpCmpMacroWidth16
  port :pic7hca_din0 => [:pic7hca, :din0]
  port :pic7hca_din1 => [:pic7hca, :din1]
  port [:pic7hca, :dout] => :pic7hca_dout

  instance :pic7lca, PmuPdpDpCmpMacroWidth16
  port :pic7lca_din0 => [:pic7lca, :din0]
  port :pic7lca_din1 => [:pic7lca, :din1]
  port [:pic7lca, :dout] => :pic7lca_dout

  instance :pic7hcb, PmuPdpDpCmpMacroWidth12
  port :pic7hcb_din0 => [:pic7hcb, :din0]
  port :pic7hcb_din1 => [:pic7hcb, :din1]
  port [:pic7hcb, :dout] => :pic7hcb_dout

  instance :pic7lcb, PmuPdpDpCmpMacroWidth12
  port :pic7lcb_din0 => [:pic7lcb, :din0]
  port :pic7lcb_din1 => [:pic7lcb, :din1]
  port [:pic7lcb, :dout] => :pic7lcb_dout

  instance :pich0wrap, PmuPdpDpAndMacroPorts2Width16
  port :pich0wrap_din0 => [:pich0wrap, :din0]
  port :pich0wrap_din1 => [:pich0wrap, :din1]
  port [:pich0wrap, :dout] => :pich0wrap_dout

  instance :pic07_mux, PmuPdpDpMuxMacroMuxAopePorts8Width64
  port :pic07_mux_din0 => [:pic07_mux, :din0]
  port :pic07_mux_din1 => [:pic07_mux, :din1]
  port :pic07_mux_din2 => [:pic07_mux, :din2]
  port :pic07_mux_din3 => [:pic07_mux, :din3]
  port :pic07_mux_din4 => [:pic07_mux, :din4]
  port :pic07_mux_din5 => [:pic07_mux, :din5]
  port :pic07_mux_din6 => [:pic07_mux, :din6]
  port :pic07_mux_din7 => [:pic07_mux, :din7]
  port :pic07_mux_sel0 => [:pic07_mux, :sel0]
  port :pic07_mux_sel1 => [:pic07_mux, :sel1]
  port :pic07_mux_sel2 => [:pic07_mux, :sel2]
  port :pic07_mux_sel3 => [:pic07_mux, :sel3]
  port :pic07_mux_sel4 => [:pic07_mux, :sel4]
  port :pic07_mux_sel5 => [:pic07_mux, :sel5]
  port :pic07_mux_sel6 => [:pic07_mux, :sel6]
  port [:pic07_mux, :dout] => :pic07_mux_dout

  instance :pic07_w2, PmuPdpDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :pdp_asi_din => [:pic07_w2, :din0]
  port :pic07_w2_din1 => [:pic07_w2, :din1]
  port :pct_incr_asi_w1 => [:pic07_w2, :sel0]
  port :l2clk => [:pic07_w2, :clk]
  port :pct_pic07_w2_clken => [:pic07_w2, :en]
  port :se => [:pic07_w2, :se]
  port :pic07_w2_scanin => [:pic07_w2, :scan_in]
  port :siclk => [:pic07_w2, :siclk]
  port :soclk => [:pic07_w2, :soclk]
  port :pce_ov => [:pic07_w2, :pce_ov]
  port :stop => [:pic07_w2, :stop]
  port [:pic07_w2, :dout] => :pic07_w2_dout
  port [:pic07_w2, :scan_out] => :pic07_w2_scanout

  instance :pich07_cla, PmuPdpDpClaMacroWidth32
  port :pich07_cla_cin => [:pich07_cla, :cin]
  port :pich07_cla_din0 => [:pich07_cla, :din0]
  port :pich07_w2 => [:pich07_cla, :din1]
  port [:pich07_cla, :dout] => :pich07_cla_dout
  port [:pich07_cla, :cout] => :pdp_pich_cout07

  instance :picl07_cla, PmuPdpDpClaMacroWidth32
  port :picl07_cla_cin => [:picl07_cla, :cin]
  port :picl07_cla_din0 => [:picl07_cla, :din0]
  port :picl07_w2 => [:picl07_cla, :din1]
  port [:picl07_cla, :dout] => :picl07_cla_dout
  port [:picl07_cla, :cout] => :pdp_picl_cout07

  instance :pic_mux, PmuPdpDpMuxMacroMuxAonpePorts8Width64
  port :pic_mux_din0 => [:pic_mux, :din0]
  port :pic_mux_sel0 => [:pic_mux, :sel0]
  port :pic_mux_din1 => [:pic_mux, :din1]
  port :pic_mux_sel1 => [:pic_mux, :sel1]
  port :pic_mux_din2 => [:pic_mux, :din2]
  port :pic_mux_sel2 => [:pic_mux, :sel2]
  port :pic_mux_din3 => [:pic_mux, :din3]
  port :pic_mux_sel3 => [:pic_mux, :sel3]
  port :pic_mux_din4 => [:pic_mux, :din4]
  port :pic_mux_sel4 => [:pic_mux, :sel4]
  port :pic_mux_din5 => [:pic_mux, :din5]
  port :pic_mux_sel5 => [:pic_mux, :sel5]
  port :pic_mux_din6 => [:pic_mux, :din6]
  port :pic_mux_sel6 => [:pic_mux, :sel6]
  port :pic_mux_din7 => [:pic_mux, :din7]
  port :pic_mux_sel7 => [:pic_mux, :sel7]
  port [:pic_mux, :dout] => :pic_mux_dout

  instance :picpcr_mux, PmuPdpDpMuxMacroMuxAopePorts2Width64
  port :pdp_pic_data => [:picpcr_mux, :din0]
  port :picpcr_mux_din1 => [:picpcr_mux, :din1]
  port :pct_rd_a_pic => [:picpcr_mux, :sel0]
  port [:picpcr_mux, :dout] => :picpcr_mux_dout

  instance :asi_dout, PmuPdpDpMsffMacroMuxAopePorts3Stack64cWidth64
  port :pdp_asi_din => [:asi_dout, :din0]
  port :picpcr_data => [:asi_dout, :din1]
  port :asi_dout_din2 => [:asi_dout, :din2]
  port :pct_bypass_asi => [:asi_dout, :sel0]
  port :pct_rd_pic_pcr => [:asi_dout, :sel1]
  port :l2clk => [:asi_dout, :clk]
  port :pmu_asi_clken => [:asi_dout, :en]
  port :se => [:asi_dout, :se]
  port :asi_dout_scanin => [:asi_dout, :scan_in]
  port :siclk => [:asi_dout, :siclk]
  port :soclk => [:asi_dout, :soclk]
  port :pce_ov => [:asi_dout, :pce_ov]
  port :stop => [:asi_dout, :stop]
  port [:asi_dout, :dout] => :asi_dout_dout
  port [:asi_dout, :scan_out] => :asi_dout_scanout

  instance :rngl_out_buf, PmuPdpDpBuffMacroDbuff32xRep1Stack64cWidth64
  port :pmu_rngl_cdbus_nobuf => [:rngl_out_buf, :din]
  port [:rngl_out_buf, :dout] => :rngl_out_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    pdp_asi_din_to_pctl <= pdp_asi_din[31..0]
    pdp_asi_ctlin_to_pctl_15_8 <= pdp_asi_din[63..56]
    pdp_asi_ctlin_to_pctl_4_0 <= pdp_asi_din[52..48]
    asi_din_scanin <= scan_in
    pic0_scanin <= asi_din_scanout
    pic1_scanin <= pic0_scanout
    pic2_scanin <= pic1_scanout
    pic3_scanin <= pic2_scanout
    pic4_scanin <= pic3_scanout
    pic5_scanin <= pic4_scanout
    pic6_scanin <= pic5_scanout
    pic7_scanin <= pic6_scanout
    pic07_w2_scanin <= pic7_scanout
    asi_dout_scanin <= pic07_w2_scanout
    scan_out <= asi_dout_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    pdp_asi_din <= asi_din_dout
    pic0_din1 <= cat(pich07_incr, picl07_incr)
    pic0_sel0 <= pct_wr_pic_w2[0]
    pic0_en <= pct_pic_clken[0]
    picl0 <= pic0_dout[31..0]
    pich0 <= pic0_dout[63..32]
    pic0hca_din0 <= pich0[31..16]
    pic0hca_din1 <= lit(0xffff, width: 16)
    pic0lca_din0 <= picl0[31..16]
    pic0lca_din1 <= lit(0xffff, width: 16)
    pic0hcb_din0 <= pich0[15..4]
    pic0hcb_din1 <= lit(0xfff, width: 12)
    pic0lcb_din0 <= picl0[15..4]
    pic0lcb_din1 <= lit(0xfff, width: 12)
    pic1_din1 <= cat(pich07_incr, picl07_incr)
    pic1_sel0 <= pct_wr_pic_w2[1]
    pic1_en <= pct_pic_clken[1]
    picl1 <= pic1_dout[31..0]
    pich1 <= pic1_dout[63..32]
    pic1hca_din0 <= pich1[31..16]
    pic1hca_din1 <= lit(0xffff, width: 16)
    pic1lca_din0 <= picl1[31..16]
    pic1lca_din1 <= lit(0xffff, width: 16)
    pic1hcb_din0 <= pich1[15..4]
    pic1hcb_din1 <= lit(0xfff, width: 12)
    pic1lcb_din0 <= picl1[15..4]
    pic1lcb_din1 <= lit(0xfff, width: 12)
    pic2_din1 <= cat(pich07_incr, picl07_incr)
    pic2_sel0 <= pct_wr_pic_w2[2]
    pic2_en <= pct_pic_clken[2]
    picl2 <= pic2_dout[31..0]
    pich2 <= pic2_dout[63..32]
    pic2hca_din0 <= pich2[31..16]
    pic2hca_din1 <= lit(0xffff, width: 16)
    pic2lca_din0 <= picl2[31..16]
    pic2lca_din1 <= lit(0xffff, width: 16)
    pic2hcb_din0 <= pich2[15..4]
    pic2hcb_din1 <= lit(0xfff, width: 12)
    pic2lcb_din0 <= picl2[15..4]
    pic2lcb_din1 <= lit(0xfff, width: 12)
    pic3_din1 <= cat(pich07_incr, picl07_incr)
    pic3_sel0 <= pct_wr_pic_w2[3]
    pic3_en <= pct_pic_clken[3]
    picl3 <= pic3_dout[31..0]
    pich3 <= pic3_dout[63..32]
    pic3hca_din0 <= pich3[31..16]
    pic3hca_din1 <= lit(0xffff, width: 16)
    pic3lca_din0 <= picl3[31..16]
    pic3lca_din1 <= lit(0xffff, width: 16)
    pic3hcb_din0 <= pich3[15..4]
    pic3hcb_din1 <= lit(0xfff, width: 12)
    pic3lcb_din0 <= picl3[15..4]
    pic3lcb_din1 <= lit(0xfff, width: 12)
    pic4_din1 <= cat(pich07_incr, picl07_incr)
    pic4_sel0 <= pct_wr_pic_w2[4]
    pic4_en <= pct_pic_clken[4]
    picl4 <= pic4_dout[31..0]
    pich4 <= pic4_dout[63..32]
    pic4hca_din0 <= pich4[31..16]
    pic4hca_din1 <= lit(0xffff, width: 16)
    pic4lca_din0 <= picl4[31..16]
    pic4lca_din1 <= lit(0xffff, width: 16)
    pic4hcb_din0 <= pich4[15..4]
    pic4hcb_din1 <= lit(0xfff, width: 12)
    pic4lcb_din0 <= picl4[15..4]
    pic4lcb_din1 <= lit(0xfff, width: 12)
    pic5_din1 <= cat(pich07_incr, picl07_incr)
    pic5_sel0 <= pct_wr_pic_w2[5]
    pic5_en <= pct_pic_clken[5]
    picl5 <= pic5_dout[31..0]
    pich5 <= pic5_dout[63..32]
    pic5hca_din0 <= pich5[31..16]
    pic5hca_din1 <= lit(0xffff, width: 16)
    pic5lca_din0 <= picl5[31..16]
    pic5lca_din1 <= lit(0xffff, width: 16)
    pic5hcb_din0 <= pich5[15..4]
    pic5hcb_din1 <= lit(0xfff, width: 12)
    pic5lcb_din0 <= picl5[15..4]
    pic5lcb_din1 <= lit(0xfff, width: 12)
    pic6_din1 <= cat(pich07_incr, picl07_incr)
    pic6_sel0 <= pct_wr_pic_w2[6]
    pic6_en <= pct_pic_clken[6]
    picl6 <= pic6_dout[31..0]
    pich6 <= pic6_dout[63..32]
    pic6hca_din0 <= pich6[31..16]
    pic6hca_din1 <= lit(0xffff, width: 16)
    pic6lca_din0 <= picl6[31..16]
    pic6lca_din1 <= lit(0xffff, width: 16)
    pic6hcb_din0 <= pich6[15..4]
    pic6hcb_din1 <= lit(0xfff, width: 12)
    pic6lcb_din0 <= picl6[15..4]
    pic6lcb_din1 <= lit(0xfff, width: 12)
    pic7_din1 <= cat(pich07_incr, picl07_incr)
    pic7_sel0 <= pct_wr_pic_w2[7]
    pic7_en <= pct_pic_clken[7]
    picl7 <= pic7_dout[31..0]
    pich7 <= pic7_dout[63..32]
    pic7hca_din0 <= pich7[31..16]
    pic7hca_din1 <= lit(0xffff, width: 16)
    pic7lca_din0 <= picl7[31..16]
    pic7lca_din1 <= lit(0xffff, width: 16)
    pic7hcb_din0 <= pich7[15..4]
    pic7hcb_din1 <= lit(0xfff, width: 12)
    pic7lcb_din0 <= picl7[15..4]
    pic7lcb_din1 <= lit(0xfff, width: 12)
    pich0wrap_din0 <= cat(pdp_pich_wrapa, pdp_picl_wrapa)
    pich0wrap_din1 <= cat(pdp_pich_wrapb, pdp_picl_wrapb)
    pdp_picl_wrap <= pich0wrap_dout[7..0]
    pdp_pich_wrap <= pich0wrap_dout[15..8]
    pic07_mux_din0 <= cat(pich0, picl0)
    pic07_mux_din1 <= cat(pich1, picl1)
    pic07_mux_din2 <= cat(pich2, picl2)
    pic07_mux_din3 <= cat(pich3, picl3)
    pic07_mux_din4 <= cat(pich4, picl4)
    pic07_mux_din5 <= cat(pich5, picl5)
    pic07_mux_din6 <= cat(pich6, picl6)
    pic07_mux_din7 <= cat(pich7, picl7)
    pic07_mux_sel0 <= pct_incr_pic_w1[0]
    pic07_mux_sel1 <= pct_incr_pic_w1[1]
    pic07_mux_sel2 <= pct_incr_pic_w1[2]
    pic07_mux_sel3 <= pct_incr_pic_w1[3]
    pic07_mux_sel4 <= pct_incr_pic_w1[4]
    pic07_mux_sel5 <= pct_incr_pic_w1[5]
    pic07_mux_sel6 <= pct_incr_pic_w1[6]
    picl07_w1 <= pic07_mux_dout[31..0]
    pich07_w1 <= pic07_mux_dout[63..32]
    pic07_w2_din1 <= cat(pich07_w1, picl07_w1)
    picl07_w2 <= pic07_w2_dout[31..0]
    pich07_w2 <= pic07_w2_dout[63..32]
    pich07_cla_cin <= lit(0, width: 1)
    pich07_cla_din0 <= cat(lit(0, width: 28), pct_pich07_add_w2)
    pich07_incr <= pich07_cla_dout
    picl07_cla_cin <= lit(0, width: 1)
    picl07_cla_din0 <= cat(lit(0, width: 28), pct_picl07_add_w2)
    picl07_incr <= picl07_cla_dout
    pic_mux_din0 <= cat(pich0, picl0)
    pic_mux_sel0 <= pct_rd_pic[0]
    pic_mux_din1 <= cat(pich1, picl1)
    pic_mux_sel1 <= pct_rd_pic[1]
    pic_mux_din2 <= cat(pich2, picl2)
    pic_mux_sel2 <= pct_rd_pic[2]
    pic_mux_din3 <= cat(pich3, picl3)
    pic_mux_sel3 <= pct_rd_pic[3]
    pic_mux_din4 <= cat(pich4, picl4)
    pic_mux_sel4 <= pct_rd_pic[4]
    pic_mux_din5 <= cat(pich5, picl5)
    pic_mux_sel5 <= pct_rd_pic[5]
    pic_mux_din6 <= cat(pich6, picl6)
    pic_mux_sel6 <= pct_rd_pic[6]
    pic_mux_din7 <= cat(pich7, picl7)
    pic_mux_sel7 <= pct_rd_pic[7]
    pdp_pic_data <= pic_mux_dout
    picpcr_mux_din1 <= cat(lit(0, width: 32), pct_pcr_data)
    picpcr_data <= picpcr_mux_dout
    asi_dout_din2 <= cat(
      pdp_asi_din[63], lit(1, width: 1), pdp_asi_din[61..56], lit(0, width: 6), pct_exception,
      lit(0, width: 1), pdp_asi_din[47..0]
    )
    pmu_rngl_cdbus_nobuf <= asi_dout_dout
    pmu_rngl_cdbus <= rngl_out_buf_dout
    pdp_pich_wrapa <= cat(
      pic7hca_dout, pic6hca_dout, pic5hca_dout, pic4hca_dout, pic3hca_dout, pic2hca_dout,
      pic1hca_dout, pic0hca_dout
    )
    pdp_picl_wrapa <= cat(
      pic7lca_dout, pic6lca_dout, pic5lca_dout, pic4lca_dout, pic3lca_dout, pic2lca_dout,
      pic1lca_dout, pic0lca_dout
    )
    pdp_pich_wrapb <= cat(
      pic7hcb_dout, pic6hcb_dout, pic5hcb_dout, pic4hcb_dout, pic3hcb_dout, pic2hcb_dout,
      pic1hcb_dout, pic0hcb_dout
    )
    pdp_picl_wrapb <= cat(
      pic7lcb_dout, pic6lcb_dout, pic5lcb_dout, pic4lcb_dout, pic3lcb_dout, pic2lcb_dout,
      pic1lcb_dout, pic0lcb_dout
    )
  end
end
