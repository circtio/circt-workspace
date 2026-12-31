# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_dta_sp_1920b_cust.v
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

# libs/tisram/core/n2_dta_sp_1920b_cust_l/n2_dta_sp_1920b_cust/rtl/n2_dta_sp_1920b_cust.v:35 (fixed configuration)
class N2DtaSp1920bCust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_dta_sp_1920b_cust"
  end

  input :index0_x, width: 7
  input :index1_x, width: 7
  input :index_sel_x
  input :wrway_x, width: 2
  input :rdreq_x
  input :wrreq_x
  input :wrtag_x, width: 30
  input :dta_clken
  output :rdtag_w0_y, width: 30
  output :rdtag_w1_y, width: 30
  output :rdtag_w2_y, width: 30
  output :rdtag_w3_y, width: 30
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_se_scancollar_in
  input :tcu_scan_en
  input :tcu_array_wr_inhibit
  output :scan_out

  wire :l1clk_din
  wire :l1clk_in
  wire :l1clk_array
  wire :index_x, width: 7
  wire :dff_inputs1_scanin
  wire :dff_inputs1_scanout
  wire :wrway_y, width: 2
  wire :index_y, width: 7
  wire :dff_inputs1_unused, width: 9
  wire :dff_inputs2_scanin
  wire :dff_inputs2_scanout
  wire :index_y_unused
  wire :dff_inputs3_scanin
  wire :dff_inputs3_scanout
  wire :rdreq_b
  wire :wrreq_b
  wire :dff_inputs3_unused, width: 2
  wire :dff_inputs4_scanin
  wire :dff_inputs4_scanout
  wire :rdreq_a
  wire :wrreq_a
  wire :dff_wrtag_scanin
  wire :dff_wrtag_scanout
  wire :wrtag_y, width: 30
  wire :wrway_y_, width: 2
  wire :wr_inhibit_
  wire :wr_inhibit
  wire :wr_way, width: 4
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :vss
  wire :vdd
  wire :l1ch_in_l1en
  wire :dff_inputs1_d, width: 9
  wire :dff_inputs1_latout, width: 9
  wire :dff_inputs1_latout_l, width: 9
  wire :dff_inputs2_din
  wire :dff_inputs2_dout
  wire :dff_inputs3_d, width: 2
  wire :dff_inputs3_latout, width: 2
  wire :dff_inputs3_latout_l, width: 2
  wire :dff_inputs4_din, width: 2
  wire :dff_inputs4_dout, width: 2
  wire :dff_wrtag_din, width: 30
  wire :dff_wrtag_dout, width: 30
  wire :way_inv_din, width: 3
  wire :way_inv_dout, width: 3
  wire :way_and_din0, width: 4
  wire :way_and_din1, width: 4
  wire :way_and_din2, width: 4
  wire :way_and_din3, width: 4
  wire :way_and_dout, width: 4
  wire :way0_wr_en_b
  wire :way0_dout, width: 30
  wire :way1_wr_en_b
  wire :way1_dout, width: 30
  wire :way2_wr_en_b
  wire :way2_dout, width: 30
  wire :way3_wr_en_b
  wire :way3_dout, width: 30
  wire :index_y_0_0
  wire :index_y_1_1
  wire :index_y_2_2
  wire :index_y_3_3
  wire :index_y_4_4
  wire :index_y_5_5
  wire :index_y_6_6
  wire :wrtag_y_0_0
  wire :wrtag_y_1_1
  wire :wrtag_y_2_2
  wire :wrtag_y_3_3
  wire :wrtag_y_4_4
  wire :wrtag_y_5_5
  wire :wrtag_y_6_6
  wire :wrtag_y_7_7
  wire :wrtag_y_8_8
  wire :wrtag_y_9_9
  wire :wrtag_y_10_10
  wire :wrtag_y_11_11
  wire :wrtag_y_12_12
  wire :wrtag_y_13_13
  wire :wrtag_y_14_14
  wire :wrtag_y_15_15
  wire :wrtag_y_16_16
  wire :wrtag_y_17_17
  wire :wrtag_y_18_18
  wire :wrtag_y_19_19
  wire :wrtag_y_20_20
  wire :wrtag_y_21_21
  wire :wrtag_y_22_22
  wire :wrtag_y_23_23
  wire :wrtag_y_24_24
  wire :wrtag_y_25_25
  wire :wrtag_y_26_26
  wire :wrtag_y_27_27
  wire :wrtag_y_28_28
  wire :wrtag_y_29_29

  instance :l1ch_din, N2DtaSp1920bCustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_din, :l2clk]
  port :dta_clken => [:l1ch_din, :l1en]
  port :pce_ov => [:l1ch_din, :pce_ov]
  port :stop => [:l1ch_din, :stop]
  port :tcu_se_scancollar_in => [:l1ch_din, :se]
  port [:l1ch_din, :l1clk] => :l1clk_din

  instance :l1ch_in, N2DtaSp1920bCustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_in, :l2clk]
  port :l1ch_in_l1en => [:l1ch_in, :l1en]
  port :pce_ov => [:l1ch_in, :pce_ov]
  port :stop => [:l1ch_in, :stop]
  port :tcu_se_scancollar_in => [:l1ch_in, :se]
  port [:l1ch_in, :l1clk] => :l1clk_in

  instance :l1ch_array, N2DtaSp1920bCustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_array, :l2clk]
  port :dta_clken => [:l1ch_array, :l1en]
  port :pce_ov => [:l1ch_array, :pce_ov]
  port :stop => [:l1ch_array, :stop]
  port :tcu_scan_en => [:l1ch_array, :se]
  port [:l1ch_array, :l1clk] => :l1clk_array

  instance :dff_inputs1, N2DtaSp1920bCustTisramMsffMacroWidth9
  port :dff_inputs1_d => [:dff_inputs1, :d]
  port :dff_inputs1_scanin => [:dff_inputs1, :scan_in]
  port :l1clk_in => [:dff_inputs1, :l1clk]
  port :siclk => [:dff_inputs1, :siclk]
  port :soclk => [:dff_inputs1, :soclk]
  port [:dff_inputs1, :scan_out] => :dff_inputs1_scanout
  port [:dff_inputs1, :latout] => :dff_inputs1_latout
  port [:dff_inputs1, :latout_l] => :dff_inputs1_latout_l

  instance :dff_inputs2, N2DtaSp1920bCustMsffCtlMacroWidth1
  port :dff_inputs2_din => [:dff_inputs2, :din]
  port :l1clk_in => [:dff_inputs2, :l1clk]
  port :dff_inputs2_scanin => [:dff_inputs2, :scan_in]
  port :siclk => [:dff_inputs2, :siclk]
  port :soclk => [:dff_inputs2, :soclk]
  port [:dff_inputs2, :dout] => :dff_inputs2_dout
  port [:dff_inputs2, :scan_out] => :dff_inputs2_scanout

  instance :dff_inputs3, N2DtaSp1920bCustTisramMsffMacroWidth2
  port :dff_inputs3_d => [:dff_inputs3, :d]
  port :dff_inputs3_scanin => [:dff_inputs3, :scan_in]
  port :l1clk_in => [:dff_inputs3, :l1clk]
  port :siclk => [:dff_inputs3, :siclk]
  port :soclk => [:dff_inputs3, :soclk]
  port [:dff_inputs3, :scan_out] => :dff_inputs3_scanout
  port [:dff_inputs3, :latout] => :dff_inputs3_latout
  port [:dff_inputs3, :latout_l] => :dff_inputs3_latout_l

  instance :dff_inputs4, N2DtaSp1920bCustMsffCtlMacroWidth2
  port :dff_inputs4_din => [:dff_inputs4, :din]
  port :l1clk_in => [:dff_inputs4, :l1clk]
  port :dff_inputs4_scanin => [:dff_inputs4, :scan_in]
  port :siclk => [:dff_inputs4, :siclk]
  port :soclk => [:dff_inputs4, :soclk]
  port [:dff_inputs4, :dout] => :dff_inputs4_dout
  port [:dff_inputs4, :scan_out] => :dff_inputs4_scanout

  instance :dff_wrtag, N2DtaSp1920bCustMsffCtlMacroWidth30
  port :dff_wrtag_din => [:dff_wrtag, :din]
  port :l1clk_din => [:dff_wrtag, :l1clk]
  port :dff_wrtag_scanin => [:dff_wrtag, :scan_in]
  port :siclk => [:dff_wrtag, :siclk]
  port :soclk => [:dff_wrtag, :soclk]
  port [:dff_wrtag, :dout] => :dff_wrtag_dout
  port [:dff_wrtag, :scan_out] => :dff_wrtag_scanout

  instance :way_inv, N2DtaSp1920bCustInvMacroWidth3
  port :way_inv_din => [:way_inv, :din]
  port [:way_inv, :dout] => :way_inv_dout

  instance :way_and, N2DtaSp1920bCustAndMacroPorts4Width4
  port :way_and_din0 => [:way_and, :din0]
  port :way_and_din1 => [:way_and, :din1]
  port :way_and_din2 => [:way_and, :din2]
  port :way_and_din3 => [:way_and, :din3]
  port [:way_and, :dout] => :way_and_dout

  instance :way0, N2DtaSp1920bArray
  port :l1clk_array => [:way0, :clk]
  port :rdreq_b => [:way0, :rd_en_b]
  port :way0_wr_en_b => [:way0, :wr_en_b]
  port :rdreq_a => [:way0, :rd_en_a]
  port :wrreq_a => [:way0, :wr_en_a]
  port :index_y => [:way0, :addr]
  port :wr_inhibit => [:way0, :wr_inhibit]
  port :wrtag_y => [:way0, :din]
  port [:way0, :dout] => :way0_dout

  instance :way1, N2DtaSp1920bArray
  port :l1clk_array => [:way1, :clk]
  port :rdreq_b => [:way1, :rd_en_b]
  port :way1_wr_en_b => [:way1, :wr_en_b]
  port :rdreq_a => [:way1, :rd_en_a]
  port :wrreq_a => [:way1, :wr_en_a]
  port :index_y => [:way1, :addr]
  port :wr_inhibit => [:way1, :wr_inhibit]
  port :wrtag_y => [:way1, :din]
  port [:way1, :dout] => :way1_dout

  instance :way2, N2DtaSp1920bArray
  port :l1clk_array => [:way2, :clk]
  port :rdreq_b => [:way2, :rd_en_b]
  port :way2_wr_en_b => [:way2, :wr_en_b]
  port :rdreq_a => [:way2, :rd_en_a]
  port :wrreq_a => [:way2, :wr_en_a]
  port :index_y => [:way2, :addr]
  port :wr_inhibit => [:way2, :wr_inhibit]
  port :wrtag_y => [:way2, :din]
  port [:way2, :dout] => :way2_dout

  instance :way3, N2DtaSp1920bArray
  port :l1clk_array => [:way3, :clk]
  port :rdreq_b => [:way3, :rd_en_b]
  port :way3_wr_en_b => [:way3, :wr_en_b]
  port :rdreq_a => [:way3, :rd_en_a]
  port :wrreq_a => [:way3, :wr_en_a]
  port :index_y => [:way3, :addr]
  port :wr_inhibit => [:way3, :wr_inhibit]
  port :wrtag_y => [:way3, :din]
  port [:way3, :dout] => :way3_dout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    index_x <= mux(index_sel_x, index1_x, index0_x)
    wr_inhibit <= tcu_array_wr_inhibit
    dff_inputs1_scanin <= scan_in
    dff_inputs2_scanin <= dff_inputs1_scanout
    dff_inputs3_scanin <= dff_inputs2_scanout
    dff_inputs4_scanin <= dff_inputs3_scanout
    dff_wrtag_scanin <= dff_inputs4_scanout
    scan_out <= dff_wrtag_scanout
    l1ch_in_l1en <= lit(1, width: 1)
    dff_inputs1_d <= cat(
      wrway_x, index_x[0], index_x[1], index_x[2], index_x[3], index_x[4], index_x[5], index_x[6]
    )
    wrway_y <= dff_inputs1_latout[8..7]
    dff_inputs1_unused <= dff_inputs1_latout_l
    dff_inputs2_din <= index_x[0]
    index_y_unused <= dff_inputs2_dout
    dff_inputs3_d <= cat(rdreq_x, wrreq_x)
    wrreq_b <= dff_inputs3_latout[0]
    rdreq_b <= dff_inputs3_latout[1]
    dff_inputs3_unused <= dff_inputs3_latout_l
    dff_inputs4_din <= cat(rdreq_x, wrreq_x)
    wrreq_a <= dff_inputs4_dout[0]
    rdreq_a <= dff_inputs4_dout[1]
    dff_wrtag_din <= cat(
      wrtag_x[0], wrtag_x[1], wrtag_x[2], wrtag_x[3], wrtag_x[4], wrtag_x[5], wrtag_x[6], wrtag_x[7],
      wrtag_x[8], wrtag_x[9], wrtag_x[10], wrtag_x[11], wrtag_x[12], wrtag_x[13], wrtag_x[14],
      wrtag_x[15], wrtag_x[16], wrtag_x[17], wrtag_x[18], wrtag_x[19], wrtag_x[20], wrtag_x[21],
      wrtag_x[22], wrtag_x[23], wrtag_x[24], wrtag_x[25], wrtag_x[26], wrtag_x[27], wrtag_x[28],
      wrtag_x[29]
    )
    way_inv_din <= cat(wrway_y, tcu_array_wr_inhibit)
    wr_inhibit_ <= way_inv_dout[0]
    wrway_y_ <= way_inv_dout[2..1]
    way_and_din0 <= cat(wrreq_b, wrreq_b, wrreq_b, wrreq_b)
    way_and_din1 <= cat(wrway_y[0], wrway_y_[0], wrway_y[0], wrway_y_[0])
    way_and_din2 <= cat(wrway_y[1], wrway_y[1], wrway_y_[1], wrway_y_[1])
    way_and_din3 <= wr_inhibit_.replicate(4)
    wr_way <= way_and_dout
    way0_wr_en_b <= wr_way[0]
    rdtag_w0_y <= way0_dout
    way1_wr_en_b <= wr_way[1]
    rdtag_w1_y <= way1_dout
    way2_wr_en_b <= wr_way[2]
    rdtag_w2_y <= way2_dout
    way3_wr_en_b <= wr_way[3]
    rdtag_w3_y <= way3_dout
    index_y_0_0 <= dff_inputs1_latout[6]
    index_y_1_1 <= dff_inputs1_latout[5]
    index_y_2_2 <= dff_inputs1_latout[4]
    index_y_3_3 <= dff_inputs1_latout[3]
    index_y_4_4 <= dff_inputs1_latout[2]
    index_y_5_5 <= dff_inputs1_latout[1]
    index_y_6_6 <= dff_inputs1_latout[0]
    index_y <= cat(index_y_6_6, index_y_5_5, index_y_4_4, index_y_3_3, index_y_2_2, index_y_1_1, index_y_0_0)
    wrtag_y_0_0 <= dff_wrtag_dout[29]
    wrtag_y_1_1 <= dff_wrtag_dout[28]
    wrtag_y_2_2 <= dff_wrtag_dout[27]
    wrtag_y_3_3 <= dff_wrtag_dout[26]
    wrtag_y_4_4 <= dff_wrtag_dout[25]
    wrtag_y_5_5 <= dff_wrtag_dout[24]
    wrtag_y_6_6 <= dff_wrtag_dout[23]
    wrtag_y_7_7 <= dff_wrtag_dout[22]
    wrtag_y_8_8 <= dff_wrtag_dout[21]
    wrtag_y_9_9 <= dff_wrtag_dout[20]
    wrtag_y_10_10 <= dff_wrtag_dout[19]
    wrtag_y_11_11 <= dff_wrtag_dout[18]
    wrtag_y_12_12 <= dff_wrtag_dout[17]
    wrtag_y_13_13 <= dff_wrtag_dout[16]
    wrtag_y_14_14 <= dff_wrtag_dout[15]
    wrtag_y_15_15 <= dff_wrtag_dout[14]
    wrtag_y_16_16 <= dff_wrtag_dout[13]
    wrtag_y_17_17 <= dff_wrtag_dout[12]
    wrtag_y_18_18 <= dff_wrtag_dout[11]
    wrtag_y_19_19 <= dff_wrtag_dout[10]
    wrtag_y_20_20 <= dff_wrtag_dout[9]
    wrtag_y_21_21 <= dff_wrtag_dout[8]
    wrtag_y_22_22 <= dff_wrtag_dout[7]
    wrtag_y_23_23 <= dff_wrtag_dout[6]
    wrtag_y_24_24 <= dff_wrtag_dout[5]
    wrtag_y_25_25 <= dff_wrtag_dout[4]
    wrtag_y_26_26 <= dff_wrtag_dout[3]
    wrtag_y_27_27 <= dff_wrtag_dout[2]
    wrtag_y_28_28 <= dff_wrtag_dout[1]
    wrtag_y_29_29 <= dff_wrtag_dout[0]
    wrtag_y <= cat(
      wrtag_y_29_29, wrtag_y_28_28, wrtag_y_27_27, wrtag_y_26_26, wrtag_y_25_25, wrtag_y_24_24,
      wrtag_y_23_23, wrtag_y_22_22, wrtag_y_21_21, wrtag_y_20_20, wrtag_y_19_19, wrtag_y_18_18,
      wrtag_y_17_17, wrtag_y_16_16, wrtag_y_15_15, wrtag_y_14_14, wrtag_y_13_13, wrtag_y_12_12,
      wrtag_y_11_11, wrtag_y_10_10, wrtag_y_9_9, wrtag_y_8_8, wrtag_y_7_7, wrtag_y_6_6, wrtag_y_5_5,
      wrtag_y_4_4, wrtag_y_3_3, wrtag_y_2_2, wrtag_y_1_1, wrtag_y_0_0
    )
  end
end
