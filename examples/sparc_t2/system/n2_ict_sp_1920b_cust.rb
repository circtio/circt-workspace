# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_ict_sp_1920b_cust.v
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

# libs/tisram/core/n2_ict_sp_1920b_cust_l/n2_ict_sp_1920b_cust/rtl/n2_ict_sp_1920b_cust.v:35 (fixed configuration)
class N2IctSp1920bCust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_ict_sp_1920b_cust"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_se_scancollar_in
  input :tcu_array_wr_inhibit
  input :agd_ic_index_bf, width: 6
  input :agc_fill_wrway_bf, width: 3
  input :ftp_tg_rd_req_bf
  input :ftp_tg_wr_req_bf
  input :ftp_tg_clk_en
  input :agd_ict_wrtag_bf, width: 30
  output :ict_itlb_way_0_tag_f, width: 30
  output :ict_itlb_way_1_tag_f, width: 30
  output :ict_itlb_way_2_tag_f, width: 30
  output :ict_itlb_way_3_tag_f, width: 30
  output :ict_itlb_way_4_tag_f, width: 30
  output :ict_itlb_way_5_tag_f, width: 30
  output :ict_itlb_way_6_tag_f, width: 30
  output :ict_itlb_way_7_tag_f, width: 30
  output :scan_out

  wire :l1clk_din
  wire :l1clk_in
  wire :l1clk_array
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :wr_inhibit
  wire :wrway_b, width: 3
  wire :wrway_dec_b, width: 8
  wire :wr_inhibit_
  wire :wrreq_b
  wire :wr_en_way_b, width: 8
  wire :wr_en_way_f, width: 8
  wire :wr_en_unused, width: 8
  wire :wrway_reg_scanin
  wire :wrway_reg_scanout
  wire :wrway_b_unused, width: 3
  wire :index_reg_i_5_scanin
  wire :index_reg_i_5_scanout
  wire :index_f, width: 6
  wire :index_f_l_unused, width: 6
  wire :index_reg_i_6_scanin
  wire :index_reg_i_6_scanout
  wire :index_reg_i_7_scanin
  wire :index_reg_i_7_scanout
  wire :index_reg_i_8_scanin
  wire :index_reg_i_8_scanout
  wire :index_reg_i_9_scanin
  wire :index_reg_i_9_scanout
  wire :index_reg_i_10_scanin
  wire :index_reg_i_10_scanout
  wire :rdreq_reg_scanin
  wire :rdreq_reg_scanout
  wire :rdreq_a
  wire :rdreq_f
  wire :rdreq_f_unused
  wire :wrreq_reg_scanin
  wire :wrreq_reg_scanout
  wire :wrreq_a
  wire :rdreq_reg_dup_scanin
  wire :rdreq_reg_dup_scanout
  wire :rdreq_b
  wire :rdreq_f_l_dup_unused
  wire :wrreq_reg_dup_scanin
  wire :wrreq_reg_dup_scanout
  wire :wrreq_b_
  wire :rd_en_b
  wire :wrtag_reg_in, width: 30
  wire :wrtag_reg_scanin
  wire :wrtag_reg_scanout
  wire :wrtag_reg_out, width: 30
  wire :ic_wrtag_f_l, width: 30
  wire :ic_wrtag_f, width: 30
  wire :vss
  wire :vdd
  wire :l1ch_in_l1en
  wire :wr_way_decode_din0, width: 8
  wire :wr_way_decode_din1, width: 8
  wire :wr_way_decode_din2, width: 8
  wire :wr_way_decode_din3, width: 8
  wire :wr_way_decode_din4, width: 8
  wire :wr_way_decode_din5, width: 8
  wire :wr_way_decode_din6, width: 8
  wire :wr_way_decode_din7, width: 8
  wire :wr_way_decode_dout, width: 8
  wire :wr_en_gate_din1, width: 8
  wire :wr_en_gate_din2, width: 8
  wire :wr_en_gate_dout, width: 8
  wire :wrway_reg_latout, width: 3
  wire :wrway_reg_latout_l, width: 3
  wire :index_reg_i_5_d
  wire :index_reg_i_5_latout
  wire :index_reg_i_5_latout_l
  wire :index_reg_i_6_d
  wire :index_reg_i_6_latout
  wire :index_reg_i_6_latout_l
  wire :index_reg_i_7_d
  wire :index_reg_i_7_latout
  wire :index_reg_i_7_latout_l
  wire :index_reg_i_8_d
  wire :index_reg_i_8_latout
  wire :index_reg_i_8_latout_l
  wire :index_reg_i_9_d
  wire :index_reg_i_9_latout
  wire :index_reg_i_9_latout_l
  wire :index_reg_i_10_d
  wire :index_reg_i_10_latout
  wire :index_reg_i_10_latout_l
  wire :wrtag_reg_q_l, width: 30
  wire :data_inv_dout, width: 30
  wire :tag_way_0_wr_en_w_b
  wire :tag_way_0_dout, width: 30
  wire :tag_way_1_wr_en_w_b
  wire :tag_way_1_dout, width: 30
  wire :tag_way_2_wr_en_w_b
  wire :tag_way_2_dout, width: 30
  wire :tag_way_3_wr_en_w_b
  wire :tag_way_3_dout, width: 30
  wire :tag_way_4_wr_en_w_b
  wire :tag_way_4_dout, width: 30
  wire :tag_way_5_wr_en_w_b
  wire :tag_way_5_dout, width: 30
  wire :tag_way_6_wr_en_w_b
  wire :tag_way_6_dout, width: 30
  wire :tag_way_7_wr_en_w_b
  wire :tag_way_7_dout, width: 30

  instance :l1ch_din, N2IctSp1920bCustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_din, :l2clk]
  port :ftp_tg_clk_en => [:l1ch_din, :l1en]
  port :pce_ov => [:l1ch_din, :pce_ov]
  port :stop => [:l1ch_din, :stop]
  port :tcu_se_scancollar_in => [:l1ch_din, :se]
  port [:l1ch_din, :l1clk] => :l1clk_din

  instance :l1ch_in, N2IctSp1920bCustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_in, :l2clk]
  port :l1ch_in_l1en => [:l1ch_in, :l1en]
  port :pce_ov => [:l1ch_in, :pce_ov]
  port :stop => [:l1ch_in, :stop]
  port :tcu_se_scancollar_in => [:l1ch_in, :se]
  port [:l1ch_in, :l1clk] => :l1clk_in

  instance :l1ch_free, N2IctSp1920bCustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_free, :l2clk]
  port :ftp_tg_clk_en => [:l1ch_free, :l1en]
  port :pce_ov => [:l1ch_free, :pce_ov]
  port :stop => [:l1ch_free, :stop]
  port :tcu_scan_en => [:l1ch_free, :se]
  port [:l1ch_free, :l1clk] => :l1clk_array

  instance :wr_way_decode, N2IctSp1920bCustMuxMacroMuxAodecPorts8Width8
  port :wr_way_decode_din0 => [:wr_way_decode, :din0]
  port :wr_way_decode_din1 => [:wr_way_decode, :din1]
  port :wr_way_decode_din2 => [:wr_way_decode, :din2]
  port :wr_way_decode_din3 => [:wr_way_decode, :din3]
  port :wr_way_decode_din4 => [:wr_way_decode, :din4]
  port :wr_way_decode_din5 => [:wr_way_decode, :din5]
  port :wr_way_decode_din6 => [:wr_way_decode, :din6]
  port :wr_way_decode_din7 => [:wr_way_decode, :din7]
  port :wrway_b => [:wr_way_decode, :sel]
  port [:wr_way_decode, :dout] => :wr_way_decode_dout

  instance :wr_inhibit_gate, N2IctSp1920bCustInvMacroWidth1
  port :wr_inhibit => [:wr_inhibit_gate, :din]
  port [:wr_inhibit_gate, :dout] => :wr_inhibit_

  instance :wr_en_gate, N2IctSp1920bCustAndMacroPorts3Width8
  port :wrway_dec_b => [:wr_en_gate, :din0]
  port :wr_en_gate_din1 => [:wr_en_gate, :din1]
  port :wr_en_gate_din2 => [:wr_en_gate, :din2]
  port [:wr_en_gate, :dout] => :wr_en_gate_dout

  instance :wrway_reg, N2IctSp1920bCustTisramMsffMacroWidth3
  port :agc_fill_wrway_bf => [:wrway_reg, :d]
  port :wrway_reg_scanin => [:wrway_reg, :scan_in]
  port :l1clk_in => [:wrway_reg, :l1clk]
  port :siclk => [:wrway_reg, :siclk]
  port :soclk => [:wrway_reg, :soclk]
  port [:wrway_reg, :scan_out] => :wrway_reg_scanout
  port [:wrway_reg, :latout] => :wrway_reg_latout
  port [:wrway_reg, :latout_l] => :wrway_reg_latout_l

  instance :index_reg_i_5, N2IctSp1920bCustTisramMsffMacroWidth1
  port :index_reg_i_5_d => [:index_reg_i_5, :d]
  port :index_reg_i_5_scanin => [:index_reg_i_5, :scan_in]
  port :l1clk_in => [:index_reg_i_5, :l1clk]
  port :siclk => [:index_reg_i_5, :siclk]
  port :soclk => [:index_reg_i_5, :soclk]
  port [:index_reg_i_5, :scan_out] => :index_reg_i_5_scanout
  port [:index_reg_i_5, :latout] => :index_reg_i_5_latout
  port [:index_reg_i_5, :latout_l] => :index_reg_i_5_latout_l

  instance :index_reg_i_6, N2IctSp1920bCustTisramMsffMacroWidth1
  port :index_reg_i_6_d => [:index_reg_i_6, :d]
  port :index_reg_i_6_scanin => [:index_reg_i_6, :scan_in]
  port :l1clk_in => [:index_reg_i_6, :l1clk]
  port :siclk => [:index_reg_i_6, :siclk]
  port :soclk => [:index_reg_i_6, :soclk]
  port [:index_reg_i_6, :scan_out] => :index_reg_i_6_scanout
  port [:index_reg_i_6, :latout] => :index_reg_i_6_latout
  port [:index_reg_i_6, :latout_l] => :index_reg_i_6_latout_l

  instance :index_reg_i_7, N2IctSp1920bCustTisramMsffMacroWidth1
  port :index_reg_i_7_d => [:index_reg_i_7, :d]
  port :index_reg_i_7_scanin => [:index_reg_i_7, :scan_in]
  port :l1clk_in => [:index_reg_i_7, :l1clk]
  port :siclk => [:index_reg_i_7, :siclk]
  port :soclk => [:index_reg_i_7, :soclk]
  port [:index_reg_i_7, :scan_out] => :index_reg_i_7_scanout
  port [:index_reg_i_7, :latout] => :index_reg_i_7_latout
  port [:index_reg_i_7, :latout_l] => :index_reg_i_7_latout_l

  instance :index_reg_i_8, N2IctSp1920bCustTisramMsffMacroWidth1
  port :index_reg_i_8_d => [:index_reg_i_8, :d]
  port :index_reg_i_8_scanin => [:index_reg_i_8, :scan_in]
  port :l1clk_in => [:index_reg_i_8, :l1clk]
  port :siclk => [:index_reg_i_8, :siclk]
  port :soclk => [:index_reg_i_8, :soclk]
  port [:index_reg_i_8, :scan_out] => :index_reg_i_8_scanout
  port [:index_reg_i_8, :latout] => :index_reg_i_8_latout
  port [:index_reg_i_8, :latout_l] => :index_reg_i_8_latout_l

  instance :index_reg_i_9, N2IctSp1920bCustTisramMsffMacroWidth1
  port :index_reg_i_9_d => [:index_reg_i_9, :d]
  port :index_reg_i_9_scanin => [:index_reg_i_9, :scan_in]
  port :l1clk_in => [:index_reg_i_9, :l1clk]
  port :siclk => [:index_reg_i_9, :siclk]
  port :soclk => [:index_reg_i_9, :soclk]
  port [:index_reg_i_9, :scan_out] => :index_reg_i_9_scanout
  port [:index_reg_i_9, :latout] => :index_reg_i_9_latout
  port [:index_reg_i_9, :latout_l] => :index_reg_i_9_latout_l

  instance :index_reg_i_10, N2IctSp1920bCustTisramMsffMacroWidth1
  port :index_reg_i_10_d => [:index_reg_i_10, :d]
  port :index_reg_i_10_scanin => [:index_reg_i_10, :scan_in]
  port :l1clk_in => [:index_reg_i_10, :l1clk]
  port :siclk => [:index_reg_i_10, :siclk]
  port :soclk => [:index_reg_i_10, :soclk]
  port [:index_reg_i_10, :scan_out] => :index_reg_i_10_scanout
  port [:index_reg_i_10, :latout] => :index_reg_i_10_latout
  port [:index_reg_i_10, :latout_l] => :index_reg_i_10_latout_l

  instance :rdreq_reg, N2IctSp1920bCustMsffCtlMacroWidth1
  port :ftp_tg_rd_req_bf => [:rdreq_reg, :din]
  port :l1clk_in => [:rdreq_reg, :l1clk]
  port :rdreq_reg_scanin => [:rdreq_reg, :scan_in]
  port :siclk => [:rdreq_reg, :siclk]
  port :soclk => [:rdreq_reg, :soclk]
  port [:rdreq_reg, :dout] => :rdreq_a
  port [:rdreq_reg, :scan_out] => :rdreq_reg_scanout

  instance :wrreq_reg, N2IctSp1920bCustMsffCtlMacroWidth1
  port :ftp_tg_wr_req_bf => [:wrreq_reg, :din]
  port :l1clk_in => [:wrreq_reg, :l1clk]
  port :wrreq_reg_scanin => [:wrreq_reg, :scan_in]
  port :siclk => [:wrreq_reg, :siclk]
  port :soclk => [:wrreq_reg, :soclk]
  port [:wrreq_reg, :dout] => :wrreq_a
  port [:wrreq_reg, :scan_out] => :wrreq_reg_scanout

  instance :rdreq_reg_dup, N2IctSp1920bCustTisramMsffMacroWidth1
  port :ftp_tg_rd_req_bf => [:rdreq_reg_dup, :d]
  port :rdreq_reg_dup_scanin => [:rdreq_reg_dup, :scan_in]
  port :l1clk_in => [:rdreq_reg_dup, :l1clk]
  port :siclk => [:rdreq_reg_dup, :siclk]
  port :soclk => [:rdreq_reg_dup, :soclk]
  port [:rdreq_reg_dup, :scan_out] => :rdreq_reg_dup_scanout
  port [:rdreq_reg_dup, :latout] => :rdreq_b
  port [:rdreq_reg_dup, :latout_l] => :rdreq_f_l_dup_unused

  instance :wrreq_reg_dup, N2IctSp1920bCustTisramMsffMacroWidth1
  port :ftp_tg_wr_req_bf => [:wrreq_reg_dup, :d]
  port :wrreq_reg_dup_scanin => [:wrreq_reg_dup, :scan_in]
  port :l1clk_in => [:wrreq_reg_dup, :l1clk]
  port :siclk => [:wrreq_reg_dup, :siclk]
  port :soclk => [:wrreq_reg_dup, :soclk]
  port [:wrreq_reg_dup, :scan_out] => :wrreq_reg_dup_scanout
  port [:wrreq_reg_dup, :latout] => :wrreq_b
  port [:wrreq_reg_dup, :latout_l] => :wrreq_b_

  instance :read_and, N2IctSp1920bCustAndMacroPorts3Width1
  port :rdreq_b => [:read_and, :din0]
  port :wrreq_b_ => [:read_and, :din1]
  port :wr_inhibit_ => [:read_and, :din2]
  port [:read_and, :dout] => :rd_en_b

  instance :wrtag_reg, N2IctSp1920bCustMsffiCtlMacroWidth30
  port :wrtag_reg_in => [:wrtag_reg, :din]
  port :l1clk_din => [:wrtag_reg, :l1clk]
  port :wrtag_reg_scanin => [:wrtag_reg, :scan_in]
  port :siclk => [:wrtag_reg, :siclk]
  port :soclk => [:wrtag_reg, :soclk]
  port [:wrtag_reg, :q_l] => :wrtag_reg_q_l
  port [:wrtag_reg, :scan_out] => :wrtag_reg_scanout

  instance :data_inv, N2IctSp1920bCustInvMacroWidth30
  port :ic_wrtag_f_l => [:data_inv, :din]
  port [:data_inv, :dout] => :data_inv_dout

  instance :tag_way_0, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_0, :clk]
  port :rd_en_b => [:tag_way_0, :rd_en_b]
  port :tag_way_0_wr_en_w_b => [:tag_way_0, :wr_en_w_b]
  port :rdreq_a => [:tag_way_0, :rd_en_a]
  port :wrreq_a => [:tag_way_0, :wrreq_a]
  port :index_f => [:tag_way_0, :addr]
  port :wr_inhibit => [:tag_way_0, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_0, :din]
  port [:tag_way_0, :dout] => :tag_way_0_dout

  instance :tag_way_1, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_1, :clk]
  port :rd_en_b => [:tag_way_1, :rd_en_b]
  port :tag_way_1_wr_en_w_b => [:tag_way_1, :wr_en_w_b]
  port :rdreq_a => [:tag_way_1, :rd_en_a]
  port :wrreq_a => [:tag_way_1, :wrreq_a]
  port :index_f => [:tag_way_1, :addr]
  port :wr_inhibit => [:tag_way_1, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_1, :din]
  port [:tag_way_1, :dout] => :tag_way_1_dout

  instance :tag_way_2, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_2, :clk]
  port :rd_en_b => [:tag_way_2, :rd_en_b]
  port :tag_way_2_wr_en_w_b => [:tag_way_2, :wr_en_w_b]
  port :rdreq_a => [:tag_way_2, :rd_en_a]
  port :wrreq_a => [:tag_way_2, :wrreq_a]
  port :index_f => [:tag_way_2, :addr]
  port :wr_inhibit => [:tag_way_2, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_2, :din]
  port [:tag_way_2, :dout] => :tag_way_2_dout

  instance :tag_way_3, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_3, :clk]
  port :rd_en_b => [:tag_way_3, :rd_en_b]
  port :tag_way_3_wr_en_w_b => [:tag_way_3, :wr_en_w_b]
  port :rdreq_a => [:tag_way_3, :rd_en_a]
  port :wrreq_a => [:tag_way_3, :wrreq_a]
  port :index_f => [:tag_way_3, :addr]
  port :wr_inhibit => [:tag_way_3, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_3, :din]
  port [:tag_way_3, :dout] => :tag_way_3_dout

  instance :tag_way_4, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_4, :clk]
  port :rd_en_b => [:tag_way_4, :rd_en_b]
  port :tag_way_4_wr_en_w_b => [:tag_way_4, :wr_en_w_b]
  port :rdreq_a => [:tag_way_4, :rd_en_a]
  port :wrreq_a => [:tag_way_4, :wrreq_a]
  port :index_f => [:tag_way_4, :addr]
  port :wr_inhibit => [:tag_way_4, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_4, :din]
  port [:tag_way_4, :dout] => :tag_way_4_dout

  instance :tag_way_5, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_5, :clk]
  port :rd_en_b => [:tag_way_5, :rd_en_b]
  port :tag_way_5_wr_en_w_b => [:tag_way_5, :wr_en_w_b]
  port :rdreq_a => [:tag_way_5, :rd_en_a]
  port :wrreq_a => [:tag_way_5, :wrreq_a]
  port :index_f => [:tag_way_5, :addr]
  port :wr_inhibit => [:tag_way_5, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_5, :din]
  port [:tag_way_5, :dout] => :tag_way_5_dout

  instance :tag_way_6, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_6, :clk]
  port :rd_en_b => [:tag_way_6, :rd_en_b]
  port :tag_way_6_wr_en_w_b => [:tag_way_6, :wr_en_w_b]
  port :rdreq_a => [:tag_way_6, :rd_en_a]
  port :wrreq_a => [:tag_way_6, :wrreq_a]
  port :index_f => [:tag_way_6, :addr]
  port :wr_inhibit => [:tag_way_6, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_6, :din]
  port [:tag_way_6, :dout] => :tag_way_6_dout

  instance :tag_way_7, N2IctSp1920bArray
  port :l1clk_array => [:tag_way_7, :clk]
  port :rd_en_b => [:tag_way_7, :rd_en_b]
  port :tag_way_7_wr_en_w_b => [:tag_way_7, :wr_en_w_b]
  port :rdreq_a => [:tag_way_7, :rd_en_a]
  port :wrreq_a => [:tag_way_7, :wrreq_a]
  port :index_f => [:tag_way_7, :addr]
  port :wr_inhibit => [:tag_way_7, :wr_inhibit]
  port :ic_wrtag_f => [:tag_way_7, :din]
  port [:tag_way_7, :dout] => :tag_way_7_dout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    wr_inhibit <= tcu_array_wr_inhibit
    wr_en_way_f <= wr_en_way_b
    wr_en_unused <= wr_en_way_f
    rdreq_f <= rdreq_a
    rdreq_f_unused <= rdreq_f
    wrtag_reg_in <= cat(
      agd_ict_wrtag_bf[0], agd_ict_wrtag_bf[1], agd_ict_wrtag_bf[2], agd_ict_wrtag_bf[3],
      agd_ict_wrtag_bf[4], agd_ict_wrtag_bf[5], agd_ict_wrtag_bf[6], agd_ict_wrtag_bf[7],
      agd_ict_wrtag_bf[8], agd_ict_wrtag_bf[9], agd_ict_wrtag_bf[10], agd_ict_wrtag_bf[11],
      agd_ict_wrtag_bf[12], agd_ict_wrtag_bf[13], agd_ict_wrtag_bf[14], agd_ict_wrtag_bf[15],
      agd_ict_wrtag_bf[16], agd_ict_wrtag_bf[17], agd_ict_wrtag_bf[18], agd_ict_wrtag_bf[19],
      agd_ict_wrtag_bf[20], agd_ict_wrtag_bf[21], agd_ict_wrtag_bf[22], agd_ict_wrtag_bf[23],
      agd_ict_wrtag_bf[24], agd_ict_wrtag_bf[25], agd_ict_wrtag_bf[26], agd_ict_wrtag_bf[27],
      agd_ict_wrtag_bf[28], agd_ict_wrtag_bf[29]
    )
    ic_wrtag_f_l <= cat(
      wrtag_reg_out[0], wrtag_reg_out[1], wrtag_reg_out[2], wrtag_reg_out[3], wrtag_reg_out[4],
      wrtag_reg_out[5], wrtag_reg_out[6], wrtag_reg_out[7], wrtag_reg_out[8], wrtag_reg_out[9],
      wrtag_reg_out[10], wrtag_reg_out[11], wrtag_reg_out[12], wrtag_reg_out[13], wrtag_reg_out[14],
      wrtag_reg_out[15], wrtag_reg_out[16], wrtag_reg_out[17], wrtag_reg_out[18], wrtag_reg_out[19],
      wrtag_reg_out[20], wrtag_reg_out[21], wrtag_reg_out[22], wrtag_reg_out[23], wrtag_reg_out[24],
      wrtag_reg_out[25], wrtag_reg_out[26], wrtag_reg_out[27], wrtag_reg_out[28], wrtag_reg_out[29]
    )
    wrway_reg_scanin <= scan_in
    index_reg_i_5_scanin <= wrway_reg_scanout
    index_reg_i_6_scanin <= index_reg_i_5_scanout
    index_reg_i_7_scanin <= index_reg_i_6_scanout
    index_reg_i_8_scanin <= index_reg_i_7_scanout
    index_reg_i_9_scanin <= index_reg_i_8_scanout
    index_reg_i_10_scanin <= index_reg_i_9_scanout
    rdreq_reg_scanin <= index_reg_i_10_scanout
    wrreq_reg_scanin <= rdreq_reg_scanout
    rdreq_reg_dup_scanin <= wrreq_reg_scanout
    wrreq_reg_dup_scanin <= rdreq_reg_dup_scanout
    wrtag_reg_scanin <= wrreq_reg_dup_scanout
    scan_out <= wrtag_reg_scanout
    l1ch_in_l1en <= lit(1, width: 1)
    wr_way_decode_din0 <= lit(1, width: 8)
    wr_way_decode_din1 <= lit(2, width: 8)
    wr_way_decode_din2 <= lit(4, width: 8)
    wr_way_decode_din3 <= lit(8, width: 8)
    wr_way_decode_din4 <= lit(16, width: 8)
    wr_way_decode_din5 <= lit(32, width: 8)
    wr_way_decode_din6 <= lit(64, width: 8)
    wr_way_decode_din7 <= lit(128, width: 8)
    wrway_dec_b <= wr_way_decode_dout
    wr_en_gate_din1 <= wrreq_b.replicate(8)
    wr_en_gate_din2 <= wr_inhibit_.replicate(8)
    wr_en_way_b <= wr_en_gate_dout
    wrway_b <= wrway_reg_latout
    wrway_b_unused <= wrway_reg_latout_l
    index_reg_i_5_d <= agd_ic_index_bf[0]
    index_reg_i_6_d <= agd_ic_index_bf[1]
    index_reg_i_7_d <= agd_ic_index_bf[2]
    index_reg_i_8_d <= agd_ic_index_bf[3]
    index_reg_i_9_d <= agd_ic_index_bf[4]
    index_reg_i_10_d <= agd_ic_index_bf[5]
    wrtag_reg_out <= wrtag_reg_q_l
    ic_wrtag_f <= data_inv_dout
    tag_way_0_wr_en_w_b <= wr_en_way_b[0]
    ict_itlb_way_0_tag_f <= tag_way_0_dout
    tag_way_1_wr_en_w_b <= wr_en_way_b[1]
    ict_itlb_way_1_tag_f <= tag_way_1_dout
    tag_way_2_wr_en_w_b <= wr_en_way_b[2]
    ict_itlb_way_2_tag_f <= tag_way_2_dout
    tag_way_3_wr_en_w_b <= wr_en_way_b[3]
    ict_itlb_way_3_tag_f <= tag_way_3_dout
    tag_way_4_wr_en_w_b <= wr_en_way_b[4]
    ict_itlb_way_4_tag_f <= tag_way_4_dout
    tag_way_5_wr_en_w_b <= wr_en_way_b[5]
    ict_itlb_way_5_tag_f <= tag_way_5_dout
    tag_way_6_wr_en_w_b <= wr_en_way_b[6]
    ict_itlb_way_6_tag_f <= tag_way_6_dout
    tag_way_7_wr_en_w_b <= wr_en_way_b[7]
    ict_itlb_way_7_tag_f <= tag_way_7_dout
    index_f <= cat(
      index_reg_i_10_latout, index_reg_i_9_latout, index_reg_i_8_latout, index_reg_i_7_latout,
      index_reg_i_6_latout, index_reg_i_5_latout
    )
    index_f_l_unused <= cat(
      index_reg_i_10_latout_l, index_reg_i_9_latout_l, index_reg_i_8_latout_l, index_reg_i_7_latout_l,
      index_reg_i_6_latout_l, index_reg_i_5_latout_l
    )
  end
end
