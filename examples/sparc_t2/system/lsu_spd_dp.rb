# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_spd_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_spd_dp.v:35 (fixed configuration)
class LsuSpdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_spd_dp"
  end

  input :sbd_st_addr_b, width: 37
  input :sbc_st_addr_new, width: 8
  input :sbc_thread_b, width: 8
  input :sbc_spd_clken
  input :sbc_tidb_eq_tidw
  input :sbc_inv_addr_prty
  input :sbc_cam_line_en_m, width: 8
  input :stb_cam_data, width: 45
  input :stb_ram_cparity
  input :dcc_bmask_parity_b
  output :spd_st_line_match
  output :stb_cam_perr
  output :stb_cparity_calc
  output :stb_cam_line_en_b, width: 8
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :tcu_se_scancollar_in
  input :spc_aclk
  input :spc_bclk
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :st_addr_b, width: 37
  wire :dff_st_addr_w_scanin
  wire :dff_st_addr_w_scanout
  wire :st_addr_w, width: 33
  wire :dff_last_line_0_scanin
  wire :dff_last_line_0_scanout
  wire :last_line_0, width: 33
  wire :dff_last_line_1_scanin
  wire :dff_last_line_1_scanout
  wire :last_line_1, width: 33
  wire :dff_last_line_2_scanin
  wire :dff_last_line_2_scanout
  wire :last_line_2, width: 33
  wire :dff_last_line_3_scanin
  wire :dff_last_line_3_scanout
  wire :last_line_3, width: 33
  wire :dff_last_line_4_scanin
  wire :dff_last_line_4_scanout
  wire :last_line_4, width: 33
  wire :dff_last_line_5_scanin
  wire :dff_last_line_5_scanout
  wire :last_line_5, width: 33
  wire :dff_last_line_6_scanin
  wire :dff_last_line_6_scanout
  wire :last_line_6, width: 33
  wire :dff_last_line_7_scanin
  wire :dff_last_line_7_scanout
  wire :last_line_7, width: 33
  wire :last_line, width: 33
  wire :cmp_addr, width: 33
  wire :line_match_38_23
  wire :line_match_22_7
  wire :line_match_6
  wire :pa_b39_b_
  wire :addr_parity_hi
  wire :addr_parity_lo
  wire :stb_cparity_calc_
  wire :rd_p0
  wire :rd_p1
  wire :cam_perr_
  wire :dff_cam_line_en_b_scanin
  wire :dff_cam_line_en_b_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :st_addr_b_buf_dout, width: 37
  wire :dff_st_addr_w_din, width: 33
  wire :dff_st_addr_w_dout, width: 33
  wire :dff_last_line_0_en
  wire :dff_last_line_0_dout, width: 33
  wire :dff_last_line_1_en
  wire :dff_last_line_1_dout, width: 33
  wire :dff_last_line_2_en
  wire :dff_last_line_2_dout, width: 33
  wire :dff_last_line_3_en
  wire :dff_last_line_3_dout, width: 33
  wire :dff_last_line_4_en
  wire :dff_last_line_4_dout, width: 33
  wire :dff_last_line_5_en
  wire :dff_last_line_5_dout, width: 33
  wire :dff_last_line_6_en
  wire :dff_last_line_6_dout, width: 33
  wire :dff_last_line_7_en
  wire :dff_last_line_7_dout, width: 33
  wire :mux_last_line_sel0
  wire :mux_last_line_sel1
  wire :mux_last_line_sel2
  wire :mux_last_line_sel3
  wire :mux_last_line_sel4
  wire :mux_last_line_sel5
  wire :mux_last_line_sel6
  wire :mux_last_line_sel7
  wire :mux_last_line_dout, width: 33
  wire :mux_cmp_addr_dout, width: 33
  wire :st_addr_cmp0_din0, width: 16
  wire :st_addr_cmp0_din1, width: 16
  wire :st_addr_cmp1_din0, width: 16
  wire :st_addr_cmp1_din1, width: 16
  wire :st_addr_cmp2_din0
  wire :st_addr_cmp2_din1
  wire :pa_b39_inv_din
  wire :cam_wr_p0_din, width: 8
  wire :cam_wr_p1_din, width: 32
  wire :cam_rd_p0_din, width: 32
  wire :cam_rd_p1_din, width: 16
  wire :dff_cam_line_en_b_en
  wire :dff_cam_line_en_b_dout, width: 8

  instance :test_rep0, LsuSpdDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :st_addr_b_buf, LsuSpdDpBuffMacroRep1Stack40cWidth37
  port :sbd_st_addr_b => [:st_addr_b_buf, :din]
  port [:st_addr_b_buf, :dout] => :st_addr_b_buf_dout

  instance :dff_st_addr_w, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :dff_st_addr_w_din => [:dff_st_addr_w, :din]
  port :l2clk => [:dff_st_addr_w, :clk]
  port :sbc_spd_clken => [:dff_st_addr_w, :en]
  port :se => [:dff_st_addr_w, :se]
  port :dff_st_addr_w_scanin => [:dff_st_addr_w, :scan_in]
  port :siclk => [:dff_st_addr_w, :siclk]
  port :soclk => [:dff_st_addr_w, :soclk]
  port :pce_ov => [:dff_st_addr_w, :pce_ov]
  port :stop => [:dff_st_addr_w, :stop]
  port [:dff_st_addr_w, :dout] => :dff_st_addr_w_dout
  port [:dff_st_addr_w, :scan_out] => :dff_st_addr_w_scanout

  instance :dff_last_line_0, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_0, :din]
  port :l2clk => [:dff_last_line_0, :clk]
  port :dff_last_line_0_en => [:dff_last_line_0, :en]
  port :se => [:dff_last_line_0, :se]
  port :dff_last_line_0_scanin => [:dff_last_line_0, :scan_in]
  port :siclk => [:dff_last_line_0, :siclk]
  port :soclk => [:dff_last_line_0, :soclk]
  port :pce_ov => [:dff_last_line_0, :pce_ov]
  port :stop => [:dff_last_line_0, :stop]
  port [:dff_last_line_0, :dout] => :dff_last_line_0_dout
  port [:dff_last_line_0, :scan_out] => :dff_last_line_0_scanout

  instance :dff_last_line_1, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_1, :din]
  port :l2clk => [:dff_last_line_1, :clk]
  port :dff_last_line_1_en => [:dff_last_line_1, :en]
  port :se => [:dff_last_line_1, :se]
  port :dff_last_line_1_scanin => [:dff_last_line_1, :scan_in]
  port :siclk => [:dff_last_line_1, :siclk]
  port :soclk => [:dff_last_line_1, :soclk]
  port :pce_ov => [:dff_last_line_1, :pce_ov]
  port :stop => [:dff_last_line_1, :stop]
  port [:dff_last_line_1, :dout] => :dff_last_line_1_dout
  port [:dff_last_line_1, :scan_out] => :dff_last_line_1_scanout

  instance :dff_last_line_2, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_2, :din]
  port :l2clk => [:dff_last_line_2, :clk]
  port :dff_last_line_2_en => [:dff_last_line_2, :en]
  port :se => [:dff_last_line_2, :se]
  port :dff_last_line_2_scanin => [:dff_last_line_2, :scan_in]
  port :siclk => [:dff_last_line_2, :siclk]
  port :soclk => [:dff_last_line_2, :soclk]
  port :pce_ov => [:dff_last_line_2, :pce_ov]
  port :stop => [:dff_last_line_2, :stop]
  port [:dff_last_line_2, :dout] => :dff_last_line_2_dout
  port [:dff_last_line_2, :scan_out] => :dff_last_line_2_scanout

  instance :dff_last_line_3, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_3, :din]
  port :l2clk => [:dff_last_line_3, :clk]
  port :dff_last_line_3_en => [:dff_last_line_3, :en]
  port :se => [:dff_last_line_3, :se]
  port :dff_last_line_3_scanin => [:dff_last_line_3, :scan_in]
  port :siclk => [:dff_last_line_3, :siclk]
  port :soclk => [:dff_last_line_3, :soclk]
  port :pce_ov => [:dff_last_line_3, :pce_ov]
  port :stop => [:dff_last_line_3, :stop]
  port [:dff_last_line_3, :dout] => :dff_last_line_3_dout
  port [:dff_last_line_3, :scan_out] => :dff_last_line_3_scanout

  instance :dff_last_line_4, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_4, :din]
  port :l2clk => [:dff_last_line_4, :clk]
  port :dff_last_line_4_en => [:dff_last_line_4, :en]
  port :se => [:dff_last_line_4, :se]
  port :dff_last_line_4_scanin => [:dff_last_line_4, :scan_in]
  port :siclk => [:dff_last_line_4, :siclk]
  port :soclk => [:dff_last_line_4, :soclk]
  port :pce_ov => [:dff_last_line_4, :pce_ov]
  port :stop => [:dff_last_line_4, :stop]
  port [:dff_last_line_4, :dout] => :dff_last_line_4_dout
  port [:dff_last_line_4, :scan_out] => :dff_last_line_4_scanout

  instance :dff_last_line_5, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_5, :din]
  port :l2clk => [:dff_last_line_5, :clk]
  port :dff_last_line_5_en => [:dff_last_line_5, :en]
  port :se => [:dff_last_line_5, :se]
  port :dff_last_line_5_scanin => [:dff_last_line_5, :scan_in]
  port :siclk => [:dff_last_line_5, :siclk]
  port :soclk => [:dff_last_line_5, :soclk]
  port :pce_ov => [:dff_last_line_5, :pce_ov]
  port :stop => [:dff_last_line_5, :stop]
  port [:dff_last_line_5, :dout] => :dff_last_line_5_dout
  port [:dff_last_line_5, :scan_out] => :dff_last_line_5_scanout

  instance :dff_last_line_6, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_6, :din]
  port :l2clk => [:dff_last_line_6, :clk]
  port :dff_last_line_6_en => [:dff_last_line_6, :en]
  port :se => [:dff_last_line_6, :se]
  port :dff_last_line_6_scanin => [:dff_last_line_6, :scan_in]
  port :siclk => [:dff_last_line_6, :siclk]
  port :soclk => [:dff_last_line_6, :soclk]
  port :pce_ov => [:dff_last_line_6, :pce_ov]
  port :stop => [:dff_last_line_6, :stop]
  port [:dff_last_line_6, :dout] => :dff_last_line_6_dout
  port [:dff_last_line_6, :scan_out] => :dff_last_line_6_scanout

  instance :dff_last_line_7, LsuSpdDpMsffMacroLeft3Stack40cWidth33
  port :st_addr_w => [:dff_last_line_7, :din]
  port :l2clk => [:dff_last_line_7, :clk]
  port :dff_last_line_7_en => [:dff_last_line_7, :en]
  port :se => [:dff_last_line_7, :se]
  port :dff_last_line_7_scanin => [:dff_last_line_7, :scan_in]
  port :siclk => [:dff_last_line_7, :siclk]
  port :soclk => [:dff_last_line_7, :soclk]
  port :pce_ov => [:dff_last_line_7, :pce_ov]
  port :stop => [:dff_last_line_7, :stop]
  port [:dff_last_line_7, :dout] => :dff_last_line_7_dout
  port [:dff_last_line_7, :scan_out] => :dff_last_line_7_scanout

  instance :mux_last_line, LsuSpdDpMuxMacroLeft3MuxAonpePorts8Stack40cWidth33
  port :last_line_0 => [:mux_last_line, :din0]
  port :mux_last_line_sel0 => [:mux_last_line, :sel0]
  port :last_line_1 => [:mux_last_line, :din1]
  port :mux_last_line_sel1 => [:mux_last_line, :sel1]
  port :last_line_2 => [:mux_last_line, :din2]
  port :mux_last_line_sel2 => [:mux_last_line, :sel2]
  port :last_line_3 => [:mux_last_line, :din3]
  port :mux_last_line_sel3 => [:mux_last_line, :sel3]
  port :last_line_4 => [:mux_last_line, :din4]
  port :mux_last_line_sel4 => [:mux_last_line, :sel4]
  port :last_line_5 => [:mux_last_line, :din5]
  port :mux_last_line_sel5 => [:mux_last_line, :sel5]
  port :last_line_6 => [:mux_last_line, :din6]
  port :mux_last_line_sel6 => [:mux_last_line, :sel6]
  port :last_line_7 => [:mux_last_line, :din7]
  port :mux_last_line_sel7 => [:mux_last_line, :sel7]
  port [:mux_last_line, :dout] => :mux_last_line_dout

  instance :mux_cmp_addr, LsuSpdDpMuxMacroLeft3MuxAopePorts2Stack40cWidth33
  port :st_addr_w => [:mux_cmp_addr, :din0]
  port :last_line => [:mux_cmp_addr, :din1]
  port :sbc_tidb_eq_tidw => [:mux_cmp_addr, :sel0]
  port [:mux_cmp_addr, :dout] => :mux_cmp_addr_dout

  instance :st_addr_cmp0, LsuSpdDpCmpMacroWidth16
  port :st_addr_cmp0_din0 => [:st_addr_cmp0, :din0]
  port :st_addr_cmp0_din1 => [:st_addr_cmp0, :din1]
  port [:st_addr_cmp0, :dout] => :line_match_38_23

  instance :st_addr_cmp1, LsuSpdDpCmpMacroWidth16
  port :st_addr_cmp1_din0 => [:st_addr_cmp1, :din0]
  port :st_addr_cmp1_din1 => [:st_addr_cmp1, :din1]
  port [:st_addr_cmp1, :dout] => :line_match_22_7

  instance :st_addr_cmp2, LsuSpdDpXnorMacroWidth1
  port :st_addr_cmp2_din0 => [:st_addr_cmp2, :din0]
  port :st_addr_cmp2_din1 => [:st_addr_cmp2, :din1]
  port [:st_addr_cmp2, :dout] => :line_match_6

  instance :pa_b39_inv, LsuSpdDpInvMacroWidth1
  port :pa_b39_inv_din => [:pa_b39_inv, :din]
  port [:pa_b39_inv, :dout] => :pa_b39_b_

  instance :st_addr_cmp, LsuSpdDpAndMacroPorts4Width1
  port :line_match_38_23 => [:st_addr_cmp, :din0]
  port :line_match_22_7 => [:st_addr_cmp, :din1]
  port :line_match_6 => [:st_addr_cmp, :din2]
  port :pa_b39_b_ => [:st_addr_cmp, :din3]
  port [:st_addr_cmp, :dout] => :spd_st_line_match

  instance :cam_wr_p0, LsuSpdDpPrtyMacroWidth8
  port :cam_wr_p0_din => [:cam_wr_p0, :din]
  port [:cam_wr_p0, :dout] => :addr_parity_hi

  instance :cam_wr_p1, LsuSpdDpPrtyMacroWidth32
  port :cam_wr_p1_din => [:cam_wr_p1, :din]
  port [:cam_wr_p1, :dout] => :addr_parity_lo

  instance :camwr_parity_bar, LsuSpdDpXnorMacroPorts2Width1
  port :addr_parity_hi => [:camwr_parity_bar, :din0]
  port :addr_parity_lo => [:camwr_parity_bar, :din1]
  port [:camwr_parity_bar, :dout] => :stb_cparity_calc_

  instance :camwr_parity, LsuSpdDpInvMacroWidth1
  port :stb_cparity_calc_ => [:camwr_parity, :din]
  port [:camwr_parity, :dout] => :stb_cparity_calc

  instance :cam_rd_p0, LsuSpdDpPrtyMacroWidth32
  port :cam_rd_p0_din => [:cam_rd_p0, :din]
  port [:cam_rd_p0, :dout] => :rd_p0

  instance :cam_rd_p1, LsuSpdDpPrtyMacroWidth16
  port :cam_rd_p1_din => [:cam_rd_p1, :din]
  port [:cam_rd_p1, :dout] => :rd_p1

  instance :cam_rd_perr, LsuSpdDpXnorMacroPorts2Width1
  port :rd_p0 => [:cam_rd_perr, :din0]
  port :rd_p1 => [:cam_rd_perr, :din1]
  port [:cam_rd_perr, :dout] => :cam_perr_

  instance :buf_cam_perr, LsuSpdDpInvMacroWidth1
  port :cam_perr_ => [:buf_cam_perr, :din]
  port [:buf_cam_perr, :dout] => :stb_cam_perr

  instance :dff_cam_line_en_b, LsuSpdDpMsffMacroStack8lWidth8
  port :sbc_cam_line_en_m => [:dff_cam_line_en_b, :din]
  port :l2clk => [:dff_cam_line_en_b, :clk]
  port :dff_cam_line_en_b_en => [:dff_cam_line_en_b, :en]
  port :tcu_se_scancollar_in => [:dff_cam_line_en_b, :se]
  port :dff_cam_line_en_b_scanin => [:dff_cam_line_en_b, :scan_in]
  port :siclk => [:dff_cam_line_en_b, :siclk]
  port :soclk => [:dff_cam_line_en_b, :soclk]
  port :pce_ov => [:dff_cam_line_en_b, :pce_ov]
  port :stop => [:dff_cam_line_en_b, :stop]
  port [:dff_cam_line_en_b, :dout] => :dff_cam_line_en_b_dout
  port [:dff_cam_line_en_b, :scan_out] => :dff_cam_line_en_b_scanout

  behavior do
    stop <= lit(0, width: 1)
    dff_st_addr_w_scanin <= scan_in
    dff_last_line_0_scanin <= dff_st_addr_w_scanout
    dff_last_line_1_scanin <= dff_last_line_0_scanout
    dff_last_line_2_scanin <= dff_last_line_1_scanout
    dff_last_line_3_scanin <= dff_last_line_2_scanout
    dff_last_line_4_scanin <= dff_last_line_3_scanout
    dff_last_line_5_scanin <= dff_last_line_4_scanout
    dff_last_line_6_scanin <= dff_last_line_5_scanout
    dff_last_line_7_scanin <= dff_last_line_6_scanout
    dff_cam_line_en_b_scanin <= dff_last_line_7_scanout
    scan_out <= dff_cam_line_en_b_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    st_addr_b <= st_addr_b_buf_dout
    dff_st_addr_w_din <= st_addr_b[35..3]
    st_addr_w <= dff_st_addr_w_dout
    dff_last_line_0_en <= sbc_st_addr_new[0]
    last_line_0 <= dff_last_line_0_dout
    dff_last_line_1_en <= sbc_st_addr_new[1]
    last_line_1 <= dff_last_line_1_dout
    dff_last_line_2_en <= sbc_st_addr_new[2]
    last_line_2 <= dff_last_line_2_dout
    dff_last_line_3_en <= sbc_st_addr_new[3]
    last_line_3 <= dff_last_line_3_dout
    dff_last_line_4_en <= sbc_st_addr_new[4]
    last_line_4 <= dff_last_line_4_dout
    dff_last_line_5_en <= sbc_st_addr_new[5]
    last_line_5 <= dff_last_line_5_dout
    dff_last_line_6_en <= sbc_st_addr_new[6]
    last_line_6 <= dff_last_line_6_dout
    dff_last_line_7_en <= sbc_st_addr_new[7]
    last_line_7 <= dff_last_line_7_dout
    mux_last_line_sel0 <= sbc_thread_b[0]
    mux_last_line_sel1 <= sbc_thread_b[1]
    mux_last_line_sel2 <= sbc_thread_b[2]
    mux_last_line_sel3 <= sbc_thread_b[3]
    mux_last_line_sel4 <= sbc_thread_b[4]
    mux_last_line_sel5 <= sbc_thread_b[5]
    mux_last_line_sel6 <= sbc_thread_b[6]
    mux_last_line_sel7 <= sbc_thread_b[7]
    last_line <= mux_last_line_dout
    cmp_addr <= mux_cmp_addr_dout
    st_addr_cmp0_din0 <= st_addr_b[35..20]
    st_addr_cmp0_din1 <= cmp_addr[32..17]
    st_addr_cmp1_din0 <= st_addr_b[19..4]
    st_addr_cmp1_din1 <= cmp_addr[16..1]
    st_addr_cmp2_din0 <= st_addr_b[3]
    st_addr_cmp2_din1 <= cmp_addr[0]
    pa_b39_inv_din <= st_addr_b[36]
    cam_wr_p0_din <= cat(dcc_bmask_parity_b, sbc_inv_addr_prty, lit(0, width: 1), st_addr_b[36..32])
    cam_wr_p1_din <= st_addr_b[31..0]
    cam_rd_p0_din <= cat(stb_cam_data[7..0], stb_cam_data[44..23], lit(0, width: 2))
    cam_rd_p1_din <= cat(stb_cam_data[22..8], stb_ram_cparity)
    dff_cam_line_en_b_en <= lit(1, width: 1)
    stb_cam_line_en_b <= dff_cam_line_en_b_dout
  end
end
