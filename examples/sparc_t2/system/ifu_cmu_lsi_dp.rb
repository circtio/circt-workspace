# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_cmu_lsi_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_cmu_lsi_dp.v:35 (fixed configuration)
class IfuCmuLsiDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_cmu_lsi_dp"
  end

  input :tcu_scan_en
  input :l2clk
  input :spc_aclk
  input :spc_bclk
  input :tcu_pce_ov
  input :scan_in
  input :lsc_clken
  input :lsc_data_sel, width: 8
  input :l15_spc_data1, width: 128
  input :lsc_fill_rtn1
  input :lsc_fill_rtn2
  input :gkt_ifu_legal, width: 4
  input :gkt_ifu_flip_parity, width: 4
  output :cmu_ic_data, width: 264
  output :cmu_fill_inst0, width: 33
  output :cmu_fill_inst1, width: 33
  output :cmu_fill_inst2, width: 33
  output :cmu_fill_inst3, width: 33
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :l15_w0_parity_pre
  wire :l15_w0_parity
  wire :l15_w1_parity_pre
  wire :l15_w1_parity
  wire :l15_w2_parity_pre
  wire :l15_w2_parity
  wire :l15_w3_parity_pre
  wire :l15_w3_parity
  wire :gkt_data, width: 128
  wire :w0_data_r1_buf, width: 33
  wire :w0_data_in, width: 33
  wire :w1_data_r1_buf, width: 33
  wire :w1_data_in, width: 33
  wire :w2_data_r1_buf, width: 33
  wire :w2_data_in, width: 33
  wire :w3_data_r1_buf, width: 33
  wire :w3_data_in, width: 33
  wire :w4_data_r1_buf, width: 33
  wire :w4_data_in, width: 33
  wire :w5_data_r1_buf, width: 33
  wire :w5_data_in, width: 33
  wire :w6_data_r1_buf, width: 33
  wire :w6_data_in, width: 33
  wire :w7_data_r1_buf, width: 33
  wire :w7_data_in, width: 33
  wire :fill_data_w0_reg_scanin
  wire :fill_data_w0_reg_scanout
  wire :w0_data_r1, width: 33
  wire :fill_data_w1_reg_scanin
  wire :fill_data_w1_reg_scanout
  wire :w1_data_r1, width: 33
  wire :fill_data_w2_reg_scanin
  wire :fill_data_w2_reg_scanout
  wire :w2_data_r1, width: 33
  wire :fill_data_w3_reg_scanin
  wire :fill_data_w3_reg_scanout
  wire :w3_data_r1, width: 33
  wire :fill_data_w4_reg_scanin
  wire :fill_data_w4_reg_scanout
  wire :w4_data_r1, width: 33
  wire :fill_data_w5_reg_scanin
  wire :fill_data_w5_reg_scanout
  wire :w5_data_r1, width: 33
  wire :fill_data_w6_reg_scanin
  wire :fill_data_w6_reg_scanout
  wire :w6_data_r1, width: 33
  wire :fill_data_w7_reg_scanin
  wire :fill_data_w7_reg_scanout
  wire :w7_data_r1, width: 33
  wire :paddr_lat_scanin
  wire :paddr_lat_scanout
  wire :lsc_data_sel_lat, width: 8
  wire :cmu_fill_inst0_prebuf, width: 33
  wire :cmu_fill_inst1_prebuf, width: 33
  wire :cmu_fill_inst2_prebuf, width: 33
  wire :cmu_fill_inst3_prebuf, width: 33
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :w0_parity_din, width: 32
  wire :w0_parity_final_din1
  wire :w1_parity_din, width: 32
  wire :w1_parity_final_din1
  wire :w2_parity_din, width: 32
  wire :w2_parity_final_din1
  wire :w3_parity_din, width: 32
  wire :w3_parity_final_din1
  wire :zero_opc_and0_din0, width: 5
  wire :zero_opc_and0_din1, width: 5
  wire :zero_opc_and0_dout, width: 5
  wire :zero_opc_and1_din0, width: 5
  wire :zero_opc_and1_din1, width: 5
  wire :zero_opc_and1_dout, width: 5
  wire :zero_opc_and2_din0, width: 5
  wire :zero_opc_and2_din1, width: 5
  wire :zero_opc_and2_dout, width: 5
  wire :zero_opc_and3_din0, width: 5
  wire :zero_opc_and3_din1, width: 5
  wire :zero_opc_and3_dout, width: 5
  wire :w0_data_mux_din0, width: 33
  wire :w0_data_mux_dout, width: 33
  wire :w1_data_mux_din0, width: 33
  wire :w1_data_mux_dout, width: 33
  wire :w2_data_mux_din0, width: 33
  wire :w2_data_mux_dout, width: 33
  wire :w3_data_mux_din0, width: 33
  wire :w3_data_mux_dout, width: 33
  wire :w4_data_mux_din0, width: 33
  wire :w4_data_mux_dout, width: 33
  wire :w5_data_mux_din0, width: 33
  wire :w5_data_mux_dout, width: 33
  wire :w6_data_mux_din0, width: 33
  wire :w6_data_mux_dout, width: 33
  wire :w7_data_mux_din0, width: 33
  wire :w7_data_mux_dout, width: 33
  wire :fill_data_w0_reg_dout, width: 33
  wire :fill_data_w1_reg_dout, width: 33
  wire :fill_data_w2_reg_dout, width: 33
  wire :fill_data_w3_reg_dout, width: 33
  wire :fill_data_w4_reg_dout, width: 33
  wire :fill_data_w5_reg_dout, width: 33
  wire :fill_data_w6_reg_dout, width: 33
  wire :fill_data_w7_reg_dout, width: 33
  wire :paddr_lat_dout, width: 8
  wire :inst0_mux_sel0
  wire :inst0_mux_sel1
  wire :inst0_mux_sel2
  wire :inst0_mux_sel3
  wire :inst0_mux_sel4
  wire :inst0_mux_sel5
  wire :inst0_mux_sel6
  wire :inst0_mux_sel7
  wire :inst0_mux_dout, width: 33
  wire :inst0_buf_dout, width: 33
  wire :inst1_mux_sel0
  wire :inst1_mux_sel1
  wire :inst1_mux_sel2
  wire :inst1_mux_sel3
  wire :inst1_mux_sel4
  wire :inst1_mux_sel5
  wire :inst1_mux_sel6
  wire :inst1_mux_sel7
  wire :inst1_mux_dout, width: 33
  wire :inst1_buf_dout, width: 33
  wire :inst2_mux_sel0
  wire :inst2_mux_sel1
  wire :inst2_mux_sel2
  wire :inst2_mux_sel3
  wire :inst2_mux_sel4
  wire :inst2_mux_sel5
  wire :inst2_mux_sel6
  wire :inst2_mux_sel7
  wire :inst2_mux_dout, width: 33
  wire :inst2_buf_dout, width: 33
  wire :inst3_mux_sel0
  wire :inst3_mux_sel1
  wire :inst3_mux_sel2
  wire :inst3_mux_sel3
  wire :inst3_mux_sel4
  wire :inst3_mux_sel5
  wire :inst3_mux_sel6
  wire :inst3_mux_sel7
  wire :inst3_mux_dout, width: 33
  wire :inst3_buf_dout, width: 33
  wire :w0_data_buf_dout, width: 33
  wire :w1_data_buf_dout, width: 33
  wire :w2_data_buf_dout, width: 33
  wire :w3_data_buf_dout, width: 33
  wire :w4_data_buf_dout, width: 33
  wire :w5_data_buf_dout, width: 33
  wire :w6_data_buf_dout, width: 33
  wire :w7_data_buf_dout, width: 33
  wire :gkt_data_21_0, width: 22
  wire :gkt_data_22_22
  wire :gkt_data_23_23
  wire :gkt_data_24_24
  wire :gkt_data_29_25, width: 5
  wire :gkt_data_30_30
  wire :gkt_data_31_31
  wire :gkt_data_53_32, width: 22
  wire :gkt_data_54_54
  wire :gkt_data_55_55
  wire :gkt_data_56_56
  wire :gkt_data_61_57, width: 5
  wire :gkt_data_62_62
  wire :gkt_data_63_63
  wire :gkt_data_85_64, width: 22
  wire :gkt_data_86_86
  wire :gkt_data_87_87
  wire :gkt_data_88_88
  wire :gkt_data_93_89, width: 5
  wire :gkt_data_94_94
  wire :gkt_data_95_95
  wire :gkt_data_117_96, width: 22
  wire :gkt_data_118_118
  wire :gkt_data_119_119
  wire :gkt_data_120_120
  wire :gkt_data_125_121, width: 5
  wire :gkt_data_126_126
  wire :gkt_data_127_127

  instance :test_rep0, IfuCmuLsiDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :w0_parity, IfuCmuLsiDpPrtyMacroDprty8xWidth32
  port :w0_parity_din => [:w0_parity, :din]
  port [:w0_parity, :dout] => :l15_w0_parity_pre

  instance :w0_parity_final, IfuCmuLsiDpXorMacroPorts2Stack34cWidth1
  port :l15_w0_parity_pre => [:w0_parity_final, :din0]
  port :w0_parity_final_din1 => [:w0_parity_final, :din1]
  port [:w0_parity_final, :dout] => :l15_w0_parity

  instance :w1_parity, IfuCmuLsiDpPrtyMacroDprty8xWidth32
  port :w1_parity_din => [:w1_parity, :din]
  port [:w1_parity, :dout] => :l15_w1_parity_pre

  instance :w1_parity_final, IfuCmuLsiDpXorMacroPorts2Stack34cWidth1
  port :l15_w1_parity_pre => [:w1_parity_final, :din0]
  port :w1_parity_final_din1 => [:w1_parity_final, :din1]
  port [:w1_parity_final, :dout] => :l15_w1_parity

  instance :w2_parity, IfuCmuLsiDpPrtyMacroDprty8xWidth32
  port :w2_parity_din => [:w2_parity, :din]
  port [:w2_parity, :dout] => :l15_w2_parity_pre

  instance :w2_parity_final, IfuCmuLsiDpXorMacroPorts2Stack34cWidth1
  port :l15_w2_parity_pre => [:w2_parity_final, :din0]
  port :w2_parity_final_din1 => [:w2_parity_final, :din1]
  port [:w2_parity_final, :dout] => :l15_w2_parity

  instance :w3_parity, IfuCmuLsiDpPrtyMacroDprty8xWidth32
  port :w3_parity_din => [:w3_parity, :din]
  port [:w3_parity, :dout] => :l15_w3_parity_pre

  instance :w3_parity_final, IfuCmuLsiDpXorMacroPorts2Stack34cWidth1
  port :l15_w3_parity_pre => [:w3_parity_final, :din0]
  port :w3_parity_final_din1 => [:w3_parity_final, :din1]
  port [:w3_parity_final, :dout] => :l15_w3_parity

  instance :zero_opc_and0, IfuCmuLsiDpAndMacroStack34cWidth5
  port :zero_opc_and0_din0 => [:zero_opc_and0, :din0]
  port :zero_opc_and0_din1 => [:zero_opc_and0, :din1]
  port [:zero_opc_and0, :dout] => :zero_opc_and0_dout

  instance :zero_opc_and1, IfuCmuLsiDpAndMacroStack34cWidth5
  port :zero_opc_and1_din0 => [:zero_opc_and1, :din0]
  port :zero_opc_and1_din1 => [:zero_opc_and1, :din1]
  port [:zero_opc_and1, :dout] => :zero_opc_and1_dout

  instance :zero_opc_and2, IfuCmuLsiDpAndMacroStack34cWidth5
  port :zero_opc_and2_din0 => [:zero_opc_and2, :din0]
  port :zero_opc_and2_din1 => [:zero_opc_and2, :din1]
  port [:zero_opc_and2, :dout] => :zero_opc_and2_dout

  instance :zero_opc_and3, IfuCmuLsiDpAndMacroStack34cWidth5
  port :zero_opc_and3_din0 => [:zero_opc_and3, :din0]
  port :zero_opc_and3_din1 => [:zero_opc_and3, :din1]
  port [:zero_opc_and3, :dout] => :zero_opc_and3_dout

  instance :w0_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w0_data_mux_din0 => [:w0_data_mux, :din0]
  port :w0_data_r1_buf => [:w0_data_mux, :din1]
  port :lsc_fill_rtn1 => [:w0_data_mux, :sel0]
  port [:w0_data_mux, :dout] => :w0_data_mux_dout

  instance :w1_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w1_data_mux_din0 => [:w1_data_mux, :din0]
  port :w1_data_r1_buf => [:w1_data_mux, :din1]
  port :lsc_fill_rtn1 => [:w1_data_mux, :sel0]
  port [:w1_data_mux, :dout] => :w1_data_mux_dout

  instance :w2_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w2_data_mux_din0 => [:w2_data_mux, :din0]
  port :w2_data_r1_buf => [:w2_data_mux, :din1]
  port :lsc_fill_rtn1 => [:w2_data_mux, :sel0]
  port [:w2_data_mux, :dout] => :w2_data_mux_dout

  instance :w3_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w3_data_mux_din0 => [:w3_data_mux, :din0]
  port :w3_data_r1_buf => [:w3_data_mux, :din1]
  port :lsc_fill_rtn1 => [:w3_data_mux, :sel0]
  port [:w3_data_mux, :dout] => :w3_data_mux_dout

  instance :w4_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w4_data_mux_din0 => [:w4_data_mux, :din0]
  port :w4_data_r1_buf => [:w4_data_mux, :din1]
  port :lsc_fill_rtn2 => [:w4_data_mux, :sel0]
  port [:w4_data_mux, :dout] => :w4_data_mux_dout

  instance :w5_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w5_data_mux_din0 => [:w5_data_mux, :din0]
  port :w5_data_r1_buf => [:w5_data_mux, :din1]
  port :lsc_fill_rtn2 => [:w5_data_mux, :sel0]
  port [:w5_data_mux, :dout] => :w5_data_mux_dout

  instance :w6_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w6_data_mux_din0 => [:w6_data_mux, :din0]
  port :w6_data_r1_buf => [:w6_data_mux, :din1]
  port :lsc_fill_rtn2 => [:w6_data_mux, :sel0]
  port [:w6_data_mux, :dout] => :w6_data_mux_dout

  instance :w7_data_mux, IfuCmuLsiDpMuxMacroMuxAopePorts2Stack34cWidth33
  port :w7_data_mux_din0 => [:w7_data_mux, :din0]
  port :w7_data_r1_buf => [:w7_data_mux, :din1]
  port :lsc_fill_rtn2 => [:w7_data_mux, :sel0]
  port [:w7_data_mux, :dout] => :w7_data_mux_dout

  instance :fill_data_w0_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w0_data_in => [:fill_data_w0_reg, :din]
  port :l2clk => [:fill_data_w0_reg, :clk]
  port :lsc_clken => [:fill_data_w0_reg, :en]
  port :se => [:fill_data_w0_reg, :se]
  port :fill_data_w0_reg_scanin => [:fill_data_w0_reg, :scan_in]
  port :siclk => [:fill_data_w0_reg, :siclk]
  port :soclk => [:fill_data_w0_reg, :soclk]
  port :pce_ov => [:fill_data_w0_reg, :pce_ov]
  port :stop => [:fill_data_w0_reg, :stop]
  port [:fill_data_w0_reg, :dout] => :fill_data_w0_reg_dout
  port [:fill_data_w0_reg, :scan_out] => :fill_data_w0_reg_scanout

  instance :fill_data_w1_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w1_data_in => [:fill_data_w1_reg, :din]
  port :l2clk => [:fill_data_w1_reg, :clk]
  port :lsc_clken => [:fill_data_w1_reg, :en]
  port :se => [:fill_data_w1_reg, :se]
  port :fill_data_w1_reg_scanin => [:fill_data_w1_reg, :scan_in]
  port :siclk => [:fill_data_w1_reg, :siclk]
  port :soclk => [:fill_data_w1_reg, :soclk]
  port :pce_ov => [:fill_data_w1_reg, :pce_ov]
  port :stop => [:fill_data_w1_reg, :stop]
  port [:fill_data_w1_reg, :dout] => :fill_data_w1_reg_dout
  port [:fill_data_w1_reg, :scan_out] => :fill_data_w1_reg_scanout

  instance :fill_data_w2_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w2_data_in => [:fill_data_w2_reg, :din]
  port :l2clk => [:fill_data_w2_reg, :clk]
  port :lsc_clken => [:fill_data_w2_reg, :en]
  port :se => [:fill_data_w2_reg, :se]
  port :fill_data_w2_reg_scanin => [:fill_data_w2_reg, :scan_in]
  port :siclk => [:fill_data_w2_reg, :siclk]
  port :soclk => [:fill_data_w2_reg, :soclk]
  port :pce_ov => [:fill_data_w2_reg, :pce_ov]
  port :stop => [:fill_data_w2_reg, :stop]
  port [:fill_data_w2_reg, :dout] => :fill_data_w2_reg_dout
  port [:fill_data_w2_reg, :scan_out] => :fill_data_w2_reg_scanout

  instance :fill_data_w3_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w3_data_in => [:fill_data_w3_reg, :din]
  port :l2clk => [:fill_data_w3_reg, :clk]
  port :lsc_clken => [:fill_data_w3_reg, :en]
  port :se => [:fill_data_w3_reg, :se]
  port :fill_data_w3_reg_scanin => [:fill_data_w3_reg, :scan_in]
  port :siclk => [:fill_data_w3_reg, :siclk]
  port :soclk => [:fill_data_w3_reg, :soclk]
  port :pce_ov => [:fill_data_w3_reg, :pce_ov]
  port :stop => [:fill_data_w3_reg, :stop]
  port [:fill_data_w3_reg, :dout] => :fill_data_w3_reg_dout
  port [:fill_data_w3_reg, :scan_out] => :fill_data_w3_reg_scanout

  instance :fill_data_w4_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w4_data_in => [:fill_data_w4_reg, :din]
  port :l2clk => [:fill_data_w4_reg, :clk]
  port :lsc_clken => [:fill_data_w4_reg, :en]
  port :se => [:fill_data_w4_reg, :se]
  port :fill_data_w4_reg_scanin => [:fill_data_w4_reg, :scan_in]
  port :siclk => [:fill_data_w4_reg, :siclk]
  port :soclk => [:fill_data_w4_reg, :soclk]
  port :pce_ov => [:fill_data_w4_reg, :pce_ov]
  port :stop => [:fill_data_w4_reg, :stop]
  port [:fill_data_w4_reg, :dout] => :fill_data_w4_reg_dout
  port [:fill_data_w4_reg, :scan_out] => :fill_data_w4_reg_scanout

  instance :fill_data_w5_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w5_data_in => [:fill_data_w5_reg, :din]
  port :l2clk => [:fill_data_w5_reg, :clk]
  port :lsc_clken => [:fill_data_w5_reg, :en]
  port :se => [:fill_data_w5_reg, :se]
  port :fill_data_w5_reg_scanin => [:fill_data_w5_reg, :scan_in]
  port :siclk => [:fill_data_w5_reg, :siclk]
  port :soclk => [:fill_data_w5_reg, :soclk]
  port :pce_ov => [:fill_data_w5_reg, :pce_ov]
  port :stop => [:fill_data_w5_reg, :stop]
  port [:fill_data_w5_reg, :dout] => :fill_data_w5_reg_dout
  port [:fill_data_w5_reg, :scan_out] => :fill_data_w5_reg_scanout

  instance :fill_data_w6_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w6_data_in => [:fill_data_w6_reg, :din]
  port :l2clk => [:fill_data_w6_reg, :clk]
  port :lsc_clken => [:fill_data_w6_reg, :en]
  port :se => [:fill_data_w6_reg, :se]
  port :fill_data_w6_reg_scanin => [:fill_data_w6_reg, :scan_in]
  port :siclk => [:fill_data_w6_reg, :siclk]
  port :soclk => [:fill_data_w6_reg, :soclk]
  port :pce_ov => [:fill_data_w6_reg, :pce_ov]
  port :stop => [:fill_data_w6_reg, :stop]
  port [:fill_data_w6_reg, :dout] => :fill_data_w6_reg_dout
  port [:fill_data_w6_reg, :scan_out] => :fill_data_w6_reg_scanout

  instance :fill_data_w7_reg, IfuCmuLsiDpMsffMacroStack34cWidth33
  port :w7_data_in => [:fill_data_w7_reg, :din]
  port :l2clk => [:fill_data_w7_reg, :clk]
  port :lsc_clken => [:fill_data_w7_reg, :en]
  port :se => [:fill_data_w7_reg, :se]
  port :fill_data_w7_reg_scanin => [:fill_data_w7_reg, :scan_in]
  port :siclk => [:fill_data_w7_reg, :siclk]
  port :soclk => [:fill_data_w7_reg, :soclk]
  port :pce_ov => [:fill_data_w7_reg, :pce_ov]
  port :stop => [:fill_data_w7_reg, :stop]
  port [:fill_data_w7_reg, :dout] => :fill_data_w7_reg_dout
  port [:fill_data_w7_reg, :scan_out] => :fill_data_w7_reg_scanout

  instance :paddr_lat, IfuCmuLsiDpMsffMacroLeft8Stack16lWidth8
  port :lsc_data_sel => [:paddr_lat, :din]
  port :l2clk => [:paddr_lat, :clk]
  port :lsc_clken => [:paddr_lat, :en]
  port :se => [:paddr_lat, :se]
  port :paddr_lat_scanin => [:paddr_lat, :scan_in]
  port :siclk => [:paddr_lat, :siclk]
  port :soclk => [:paddr_lat, :soclk]
  port :pce_ov => [:paddr_lat, :pce_ov]
  port :stop => [:paddr_lat, :stop]
  port [:paddr_lat, :dout] => :paddr_lat_dout
  port [:paddr_lat, :scan_out] => :paddr_lat_scanout

  instance :inst0_mux, IfuCmuLsiDpMuxMacroMuxAonpePorts8Stack34cWidth33
  port :w0_data_r1_buf => [:inst0_mux, :din0]
  port :inst0_mux_sel0 => [:inst0_mux, :sel0]
  port :w1_data_r1_buf => [:inst0_mux, :din1]
  port :inst0_mux_sel1 => [:inst0_mux, :sel1]
  port :w2_data_r1_buf => [:inst0_mux, :din2]
  port :inst0_mux_sel2 => [:inst0_mux, :sel2]
  port :w3_data_r1_buf => [:inst0_mux, :din3]
  port :inst0_mux_sel3 => [:inst0_mux, :sel3]
  port :w4_data_r1_buf => [:inst0_mux, :din4]
  port :inst0_mux_sel4 => [:inst0_mux, :sel4]
  port :w5_data_r1_buf => [:inst0_mux, :din5]
  port :inst0_mux_sel5 => [:inst0_mux, :sel5]
  port :w6_data_r1_buf => [:inst0_mux, :din6]
  port :inst0_mux_sel6 => [:inst0_mux, :sel6]
  port :w7_data_r1_buf => [:inst0_mux, :din7]
  port :inst0_mux_sel7 => [:inst0_mux, :sel7]
  port [:inst0_mux, :dout] => :inst0_mux_dout

  instance :inst0_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :cmu_fill_inst0_prebuf => [:inst0_buf, :din]
  port [:inst0_buf, :dout] => :inst0_buf_dout

  instance :inst1_mux, IfuCmuLsiDpMuxMacroMuxAonpePorts8Stack34cWidth33
  port :w1_data_r1_buf => [:inst1_mux, :din0]
  port :inst1_mux_sel0 => [:inst1_mux, :sel0]
  port :w2_data_r1_buf => [:inst1_mux, :din1]
  port :inst1_mux_sel1 => [:inst1_mux, :sel1]
  port :w3_data_r1_buf => [:inst1_mux, :din2]
  port :inst1_mux_sel2 => [:inst1_mux, :sel2]
  port :w4_data_r1_buf => [:inst1_mux, :din3]
  port :inst1_mux_sel3 => [:inst1_mux, :sel3]
  port :w5_data_r1_buf => [:inst1_mux, :din4]
  port :inst1_mux_sel4 => [:inst1_mux, :sel4]
  port :w6_data_r1_buf => [:inst1_mux, :din5]
  port :inst1_mux_sel5 => [:inst1_mux, :sel5]
  port :w7_data_r1_buf => [:inst1_mux, :din6]
  port :inst1_mux_sel6 => [:inst1_mux, :sel6]
  port :w0_data_r1_buf => [:inst1_mux, :din7]
  port :inst1_mux_sel7 => [:inst1_mux, :sel7]
  port [:inst1_mux, :dout] => :inst1_mux_dout

  instance :inst1_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :cmu_fill_inst1_prebuf => [:inst1_buf, :din]
  port [:inst1_buf, :dout] => :inst1_buf_dout

  instance :inst2_mux, IfuCmuLsiDpMuxMacroMuxAonpePorts8Stack34cWidth33
  port :w2_data_r1_buf => [:inst2_mux, :din0]
  port :inst2_mux_sel0 => [:inst2_mux, :sel0]
  port :w3_data_r1_buf => [:inst2_mux, :din1]
  port :inst2_mux_sel1 => [:inst2_mux, :sel1]
  port :w4_data_r1_buf => [:inst2_mux, :din2]
  port :inst2_mux_sel2 => [:inst2_mux, :sel2]
  port :w5_data_r1_buf => [:inst2_mux, :din3]
  port :inst2_mux_sel3 => [:inst2_mux, :sel3]
  port :w6_data_r1_buf => [:inst2_mux, :din4]
  port :inst2_mux_sel4 => [:inst2_mux, :sel4]
  port :w7_data_r1_buf => [:inst2_mux, :din5]
  port :inst2_mux_sel5 => [:inst2_mux, :sel5]
  port :w0_data_r1_buf => [:inst2_mux, :din6]
  port :inst2_mux_sel6 => [:inst2_mux, :sel6]
  port :w1_data_r1_buf => [:inst2_mux, :din7]
  port :inst2_mux_sel7 => [:inst2_mux, :sel7]
  port [:inst2_mux, :dout] => :inst2_mux_dout

  instance :inst2_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :cmu_fill_inst2_prebuf => [:inst2_buf, :din]
  port [:inst2_buf, :dout] => :inst2_buf_dout

  instance :inst3_mux, IfuCmuLsiDpMuxMacroMuxAonpePorts8Stack34cWidth33
  port :w3_data_r1_buf => [:inst3_mux, :din0]
  port :inst3_mux_sel0 => [:inst3_mux, :sel0]
  port :w4_data_r1_buf => [:inst3_mux, :din1]
  port :inst3_mux_sel1 => [:inst3_mux, :sel1]
  port :w5_data_r1_buf => [:inst3_mux, :din2]
  port :inst3_mux_sel2 => [:inst3_mux, :sel2]
  port :w6_data_r1_buf => [:inst3_mux, :din3]
  port :inst3_mux_sel3 => [:inst3_mux, :sel3]
  port :w7_data_r1_buf => [:inst3_mux, :din4]
  port :inst3_mux_sel4 => [:inst3_mux, :sel4]
  port :w0_data_r1_buf => [:inst3_mux, :din5]
  port :inst3_mux_sel5 => [:inst3_mux, :sel5]
  port :w1_data_r1_buf => [:inst3_mux, :din6]
  port :inst3_mux_sel6 => [:inst3_mux, :sel6]
  port :w2_data_r1_buf => [:inst3_mux, :din7]
  port :inst3_mux_sel7 => [:inst3_mux, :sel7]
  port [:inst3_mux, :dout] => :inst3_mux_dout

  instance :inst3_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :cmu_fill_inst3_prebuf => [:inst3_buf, :din]
  port [:inst3_buf, :dout] => :inst3_buf_dout

  instance :w0_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w0_data_r1 => [:w0_data_buf, :din]
  port [:w0_data_buf, :dout] => :w0_data_buf_dout

  instance :w1_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w1_data_r1 => [:w1_data_buf, :din]
  port [:w1_data_buf, :dout] => :w1_data_buf_dout

  instance :w2_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w2_data_r1 => [:w2_data_buf, :din]
  port [:w2_data_buf, :dout] => :w2_data_buf_dout

  instance :w3_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w3_data_r1 => [:w3_data_buf, :din]
  port [:w3_data_buf, :dout] => :w3_data_buf_dout

  instance :w4_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w4_data_r1 => [:w4_data_buf, :din]
  port [:w4_data_buf, :dout] => :w4_data_buf_dout

  instance :w5_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w5_data_r1 => [:w5_data_buf, :din]
  port [:w5_data_buf, :dout] => :w5_data_buf_dout

  instance :w6_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w6_data_r1 => [:w6_data_buf, :din]
  port [:w6_data_buf, :dout] => :w6_data_buf_dout

  instance :w7_data_buf, IfuCmuLsiDpBuffMacroStack34cWidth33
  port :w7_data_r1 => [:w7_data_buf, :din]
  port [:w7_data_buf, :dout] => :w7_data_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    fill_data_w0_reg_scanin <= scan_in
    fill_data_w1_reg_scanin <= fill_data_w0_reg_scanout
    fill_data_w2_reg_scanin <= fill_data_w1_reg_scanout
    fill_data_w3_reg_scanin <= fill_data_w2_reg_scanout
    fill_data_w4_reg_scanin <= fill_data_w3_reg_scanout
    fill_data_w5_reg_scanin <= fill_data_w4_reg_scanout
    fill_data_w6_reg_scanin <= fill_data_w5_reg_scanout
    fill_data_w7_reg_scanin <= fill_data_w6_reg_scanout
    paddr_lat_scanin <= fill_data_w7_reg_scanout
    scan_out <= paddr_lat_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    w0_parity_din <= l15_spc_data1[127..96]
    w0_parity_final_din1 <= gkt_ifu_flip_parity[3]
    w1_parity_din <= l15_spc_data1[95..64]
    w1_parity_final_din1 <= gkt_ifu_flip_parity[2]
    w2_parity_din <= l15_spc_data1[63..32]
    w2_parity_final_din1 <= gkt_ifu_flip_parity[1]
    w3_parity_din <= l15_spc_data1[31..0]
    w3_parity_final_din1 <= gkt_ifu_flip_parity[0]
    zero_opc_and0_din0 <= cat(
      l15_spc_data1[31], l15_spc_data1[30], l15_spc_data1[24], l15_spc_data1[23], l15_spc_data1[22]
    )
    zero_opc_and0_din1 <= gkt_ifu_legal[0].replicate(5)
    zero_opc_and1_din0 <= cat(
      l15_spc_data1[63], l15_spc_data1[62], l15_spc_data1[56], l15_spc_data1[55], l15_spc_data1[54]
    )
    zero_opc_and1_din1 <= gkt_ifu_legal[1].replicate(5)
    zero_opc_and2_din0 <= cat(
      l15_spc_data1[95], l15_spc_data1[94], l15_spc_data1[88], l15_spc_data1[87], l15_spc_data1[86]
    )
    zero_opc_and2_din1 <= gkt_ifu_legal[2].replicate(5)
    zero_opc_and3_din0 <= cat(
      l15_spc_data1[127], l15_spc_data1[126], l15_spc_data1[120], l15_spc_data1[119],
      l15_spc_data1[118]
    )
    zero_opc_and3_din1 <= gkt_ifu_legal[3].replicate(5)
    _w0_data_mux_din0_1 = cat(
      gkt_data_127_127, gkt_data_126_126, gkt_data_125_121, gkt_data_120_120, gkt_data_119_119,
      gkt_data_118_118, gkt_data_117_96
    )
    w0_data_mux_din0 <= cat(l15_w0_parity, _w0_data_mux_din0_1)
    w0_data_in <= w0_data_mux_dout
    _w1_data_mux_din0_2 = cat(
      gkt_data_95_95, gkt_data_94_94, gkt_data_93_89, gkt_data_88_88, gkt_data_87_87, gkt_data_86_86,
      gkt_data_85_64
    )
    w1_data_mux_din0 <= cat(l15_w1_parity, _w1_data_mux_din0_2)
    w1_data_in <= w1_data_mux_dout
    _w2_data_mux_din0_3 = cat(
      gkt_data_63_63, gkt_data_62_62, gkt_data_61_57, gkt_data_56_56, gkt_data_55_55, gkt_data_54_54,
      gkt_data_53_32
    )
    w2_data_mux_din0 <= cat(l15_w2_parity, _w2_data_mux_din0_3)
    w2_data_in <= w2_data_mux_dout
    _w3_data_mux_din0_4 = cat(
      gkt_data_31_31, gkt_data_30_30, gkt_data_29_25, gkt_data_24_24, gkt_data_23_23, gkt_data_22_22,
      gkt_data_21_0
    )
    w3_data_mux_din0 <= cat(l15_w3_parity, _w3_data_mux_din0_4)
    w3_data_in <= w3_data_mux_dout
    w4_data_mux_din0 <= cat(l15_w0_parity, _w0_data_mux_din0_1)
    w4_data_in <= w4_data_mux_dout
    w5_data_mux_din0 <= cat(l15_w1_parity, _w1_data_mux_din0_2)
    w5_data_in <= w5_data_mux_dout
    w6_data_mux_din0 <= cat(l15_w2_parity, _w2_data_mux_din0_3)
    w6_data_in <= w6_data_mux_dout
    w7_data_mux_din0 <= cat(l15_w3_parity, _w3_data_mux_din0_4)
    w7_data_in <= w7_data_mux_dout
    w0_data_r1 <= fill_data_w0_reg_dout
    w1_data_r1 <= fill_data_w1_reg_dout
    w2_data_r1 <= fill_data_w2_reg_dout
    w3_data_r1 <= fill_data_w3_reg_dout
    w4_data_r1 <= fill_data_w4_reg_dout
    w5_data_r1 <= fill_data_w5_reg_dout
    w6_data_r1 <= fill_data_w6_reg_dout
    w7_data_r1 <= fill_data_w7_reg_dout
    lsc_data_sel_lat <= paddr_lat_dout
    inst0_mux_sel0 <= lsc_data_sel_lat[0]
    inst0_mux_sel1 <= lsc_data_sel_lat[1]
    inst0_mux_sel2 <= lsc_data_sel_lat[2]
    inst0_mux_sel3 <= lsc_data_sel_lat[3]
    inst0_mux_sel4 <= lsc_data_sel_lat[4]
    inst0_mux_sel5 <= lsc_data_sel_lat[5]
    inst0_mux_sel6 <= lsc_data_sel_lat[6]
    inst0_mux_sel7 <= lsc_data_sel_lat[7]
    cmu_fill_inst0_prebuf <= inst0_mux_dout
    cmu_fill_inst0 <= inst0_buf_dout
    inst1_mux_sel0 <= lsc_data_sel_lat[0]
    inst1_mux_sel1 <= lsc_data_sel_lat[1]
    inst1_mux_sel2 <= lsc_data_sel_lat[2]
    inst1_mux_sel3 <= lsc_data_sel_lat[3]
    inst1_mux_sel4 <= lsc_data_sel_lat[4]
    inst1_mux_sel5 <= lsc_data_sel_lat[5]
    inst1_mux_sel6 <= lsc_data_sel_lat[6]
    inst1_mux_sel7 <= lsc_data_sel_lat[7]
    cmu_fill_inst1_prebuf <= inst1_mux_dout
    cmu_fill_inst1 <= inst1_buf_dout
    inst2_mux_sel0 <= lsc_data_sel_lat[0]
    inst2_mux_sel1 <= lsc_data_sel_lat[1]
    inst2_mux_sel2 <= lsc_data_sel_lat[2]
    inst2_mux_sel3 <= lsc_data_sel_lat[3]
    inst2_mux_sel4 <= lsc_data_sel_lat[4]
    inst2_mux_sel5 <= lsc_data_sel_lat[5]
    inst2_mux_sel6 <= lsc_data_sel_lat[6]
    inst2_mux_sel7 <= lsc_data_sel_lat[7]
    cmu_fill_inst2_prebuf <= inst2_mux_dout
    cmu_fill_inst2 <= inst2_buf_dout
    inst3_mux_sel0 <= lsc_data_sel_lat[0]
    inst3_mux_sel1 <= lsc_data_sel_lat[1]
    inst3_mux_sel2 <= lsc_data_sel_lat[2]
    inst3_mux_sel3 <= lsc_data_sel_lat[3]
    inst3_mux_sel4 <= lsc_data_sel_lat[4]
    inst3_mux_sel5 <= lsc_data_sel_lat[5]
    inst3_mux_sel6 <= lsc_data_sel_lat[6]
    inst3_mux_sel7 <= lsc_data_sel_lat[7]
    cmu_fill_inst3_prebuf <= inst3_mux_dout
    cmu_fill_inst3 <= inst3_buf_dout
    w0_data_r1_buf <= w0_data_buf_dout
    w1_data_r1_buf <= w1_data_buf_dout
    w2_data_r1_buf <= w2_data_buf_dout
    w3_data_r1_buf <= w3_data_buf_dout
    w4_data_r1_buf <= w4_data_buf_dout
    w5_data_r1_buf <= w5_data_buf_dout
    w6_data_r1_buf <= w6_data_buf_dout
    w7_data_r1_buf <= w7_data_buf_dout
    gkt_data_21_0 <= l15_spc_data1[21..0]
    gkt_data_22_22 <= zero_opc_and0_dout[0]
    gkt_data_23_23 <= zero_opc_and0_dout[1]
    gkt_data_24_24 <= zero_opc_and0_dout[2]
    gkt_data_29_25 <= l15_spc_data1[29..25]
    gkt_data_30_30 <= zero_opc_and0_dout[3]
    gkt_data_31_31 <= zero_opc_and0_dout[4]
    gkt_data_53_32 <= l15_spc_data1[53..32]
    gkt_data_54_54 <= zero_opc_and1_dout[0]
    gkt_data_55_55 <= zero_opc_and1_dout[1]
    gkt_data_56_56 <= zero_opc_and1_dout[2]
    gkt_data_61_57 <= l15_spc_data1[61..57]
    gkt_data_62_62 <= zero_opc_and1_dout[3]
    gkt_data_63_63 <= zero_opc_and1_dout[4]
    gkt_data_85_64 <= l15_spc_data1[85..64]
    gkt_data_86_86 <= zero_opc_and2_dout[0]
    gkt_data_87_87 <= zero_opc_and2_dout[1]
    gkt_data_88_88 <= zero_opc_and2_dout[2]
    gkt_data_93_89 <= l15_spc_data1[93..89]
    gkt_data_94_94 <= zero_opc_and2_dout[3]
    gkt_data_95_95 <= zero_opc_and2_dout[4]
    gkt_data_117_96 <= l15_spc_data1[117..96]
    gkt_data_118_118 <= zero_opc_and3_dout[0]
    gkt_data_119_119 <= zero_opc_and3_dout[1]
    gkt_data_120_120 <= zero_opc_and3_dout[2]
    gkt_data_125_121 <= l15_spc_data1[125..121]
    gkt_data_126_126 <= zero_opc_and3_dout[3]
    gkt_data_127_127 <= zero_opc_and3_dout[4]
    gkt_data <= cat(
      gkt_data_127_127, gkt_data_126_126, gkt_data_125_121, gkt_data_120_120, gkt_data_119_119,
      gkt_data_118_118, gkt_data_117_96, gkt_data_95_95, gkt_data_94_94, gkt_data_93_89,
      gkt_data_88_88, gkt_data_87_87, gkt_data_86_86, gkt_data_85_64, gkt_data_63_63, gkt_data_62_62,
      gkt_data_61_57, gkt_data_56_56, gkt_data_55_55, gkt_data_54_54, gkt_data_53_32, gkt_data_31_31,
      gkt_data_30_30, gkt_data_29_25, gkt_data_24_24, gkt_data_23_23, gkt_data_22_22, gkt_data_21_0
    )
    cmu_ic_data <= cat(
      w7_data_r1_buf, w6_data_r1_buf, w5_data_r1_buf, w4_data_r1_buf, w3_data_r1_buf, w2_data_r1_buf,
      w1_data_r1_buf, w0_data_r1_buf
    )
  end
end
