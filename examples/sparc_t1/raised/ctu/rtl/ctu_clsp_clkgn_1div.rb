# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_1div.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_1div.v:25 (fixed configuration)
class CtuClspClkgn1div < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_1div"
  end

  output :dom_div
  output :align_edge
  output :align_edge_b
  output :so
  input :pll_clk
  input :pll_clk_l
  input :init_l
  input :div_dec, width: 15
  input :stretch_l
  input :se
  input :si

  wire :scan, width: 20
  wire :joa_q_11_
  wire :joa_q_10_
  wire :joa_q_9_
  wire :joa_q_8_
  wire :joa_q_7_
  wire :joa_q_6_
  wire :joa_q_5_
  wire :joa_q_4_
  wire :joa_q_2_
  wire :joa_q_1_
  wire :d0_nxt_11_
  wire :d0_nxt_7_
  wire :d0_nxt_5_
  wire :d0_nxt_4_
  wire :d0_nxt_3_
  wire :d0_nxt_1_
  wire :d0_nxt_0_
  wire :d1_nxt, width: 12
  wire :u_align_edge_din_tmp
  wire :joa_algn_ff_din_tmp
  wire :joa_algn_ff_q_tmp
  wire :joa_clk_ff_din_tmp
  wire :init_reg_q_tmp
  wire :rst_slct_reg_din_tmp
  wire :rst_slct_reg_q_tmp
  wire :init_strch_reg_din_tmp
  wire :init_strch_reg_q_tmp
  wire :strch_din_tmp
  wire :strch_q_tmp
  wire :n9
  wire :n11
  wire :n12
  wire :n18
  wire :n55
  wire :n56
  wire :n58
  wire :n61
  wire :n62
  wire :n63
  wire :n64
  wire :n65
  wire :n66
  wire :n67
  wire :n69
  wire :n70
  wire :n71
  wire :n72
  wire :n73
  wire :n74
  wire :n76
  wire :n77
  wire :n79
  wire :n80
  wire :n81
  wire :n82
  wire :n83
  wire :n84
  wire :n86
  wire :n88
  wire :n89
  wire :n90
  wire :n93
  wire :n95
  wire :n96
  wire :n100
  wire :n101
  wire :n109
  wire :n111
  wire :n112
  wire :n114
  wire :n115
  wire :n116
  wire :n118
  wire :n119
  wire :n122
  wire :n123
  wire :n124
  wire :net219
  wire :net674
  wire :n125
  wire :n126
  wire :n127
  wire :n128
  wire :n129
  wire :n130
  wire :n131
  wire :n132
  wire :n133
  wire :n135
  wire :n136
  wire :n137
  wire :n138
  wire :n139
  wire :n140
  wire :n141
  wire :n142
  wire :n143
  wire :n144
  wire :n145
  wire :n146
  wire :strch_rst_wdelay
  wire :rst_slct_reg_q_tmp_inv
  wire :rst_slct_reg_u_dff_0__so
  wire :rst_slct_reg_u_dff_0__sd
  wire :init_reg_u_dff_0__so
  wire :init_reg_u_dff_0__sd
  wire :joa_ff_u_dffmx_9__so
  wire :joa_ff_u_dffmx_9__d1
  wire :joa_ff_u_dffmx_9__sd
  wire :joa_ff_u_dffmx_1__so
  wire :joa_ff_u_dffmx_1__d1
  wire :joa_ff_u_dffmx_1__sd
  wire :joa_ff_u_dffmx_0__so
  wire :joa_ff_u_dffmx_0__d1
  wire :joa_ff_u_dffmx_0__sd
  wire :joa_ff_u_dffmx_5__so
  wire :joa_ff_u_dffmx_5__d1
  wire :joa_ff_u_dffmx_5__sd
  wire :joa_ff_u_dffmx_6__so
  wire :joa_ff_u_dffmx_6__d1
  wire :joa_ff_u_dffmx_6__sd
  wire :joa_ff_u_dffmx_7__so
  wire :joa_ff_u_dffmx_7__d1
  wire :joa_ff_u_dffmx_7__sd
  wire :joa_clk_ff_u_dffrl_0__so
  wire :joa_clk_ff_u_dffrl_0__sd
  wire :U97_z
  wire :U99_z
  wire :U102_z
  wire :U105_a
  wire :U111_z
  wire :U112_a
  wire :U115_z
  wire :joa_algn_ff_u_dffrl_0__so
  wire :joa_algn_ff_u_dffrl_0__sd
  wire :joa_ff_u_dffmx_2__so
  wire :joa_ff_u_dffmx_2__d1
  wire :joa_ff_u_dffmx_2__sd
  wire :U146_z
  wire :joa_ff_u_dffmx_11__so
  wire :joa_ff_u_dffmx_11__d1
  wire :joa_ff_u_dffmx_11__sd
  wire :joa_ff_u_dffmx_3__so
  wire :joa_ff_u_dffmx_3__d1
  wire :joa_ff_u_dffmx_3__sd
  wire :strch_u_dffrl_0__so
  wire :init_strch_reg_u_dff_0__so
  wire :init_strch_reg_u_dff_0__sd
  wire :U183_a
  wire :U187_z
  wire :U189_z
  wire :U192_z
  wire :U198_s
  wire :U199_z
  wire :U219_z
  wire :joa_ff_u_dffmx_4__so
  wire :joa_ff_u_dffmx_4__d1
  wire :joa_ff_u_dffmx_4__sd
  wire :u_align_edge_u_dffrl_0__so
  wire :u_align_edge_u_dffrl_0__sd
  wire :joa_ff_u_dffmx_10__so
  wire :joa_ff_u_dffmx_10__d1
  wire :joa_ff_u_dffmx_10__sd
  wire :joa_ff_u_dffmx_8__so
  wire :joa_ff_u_dffmx_8__d1
  wire :joa_ff_u_dffmx_8__sd
  wire :U149_s
  wire :U232_a
  wire :U235_a
  wire :U145_a
  wire :U181_a
  wire :U181_b
  wire :U201_s0
  wire :U201_s1
  wire :U201_s2
  wire :U201_s3
  wire :U241_s
  wire :U140_a
  wire :U205_s0
  wire :U205_s1
  wire :U205_s2
  wire :U205_s3
  wire :U215_b1
  wire :U184_a
  wire :U200_a
  wire :U180_a
  wire :U180_b
  wire :U180_c
  wire :U186_a
  wire :U186_b
  wire :U216_s0
  wire :U216_s1
  wire :U216_s2
  wire :U210_a
  wire :U113_z
  wire :al_sync_sob
  wire :al_sync_si
  wire :al_sync_sib

  instance :u_rst_slct_reg_q_tmp_inv_eco, BwU1Inv5x
  port [:u_rst_slct_reg_q_tmp_inv_eco, :z] => :rst_slct_reg_q_tmp_inv
  port :rst_slct_reg_q_tmp => [:u_rst_slct_reg_q_tmp_inv_eco, :a]

  instance :u_strch_rst_wdelay_eco, BwU1Nand24x
  port [:u_strch_rst_wdelay_eco, :z] => :strch_rst_wdelay
  port :n58 => [:u_strch_rst_wdelay_eco, :a]
  port :rst_slct_reg_q_tmp_inv => [:u_strch_rst_wdelay_eco, :b]

  instance :rst_slct_reg_u_dff_0_, BwU1Soff8x
  port [:rst_slct_reg_u_dff_0_, :q] => :rst_slct_reg_q_tmp
  port [:rst_slct_reg_u_dff_0_, :so] => :rst_slct_reg_u_dff_0__so
  port :pll_clk => [:rst_slct_reg_u_dff_0_, :ck]
  port :rst_slct_reg_din_tmp => [:rst_slct_reg_u_dff_0_, :d]
  port :se => [:rst_slct_reg_u_dff_0_, :se]
  port :rst_slct_reg_u_dff_0__sd => [:rst_slct_reg_u_dff_0_, :sd]

  instance :init_reg_u_dff_0_, BwU1Soff8x
  port [:init_reg_u_dff_0_, :q] => :init_reg_q_tmp
  port [:init_reg_u_dff_0_, :so] => :init_reg_u_dff_0__so
  port :pll_clk => [:init_reg_u_dff_0_, :ck]
  port :init_l => [:init_reg_u_dff_0_, :d]
  port :se => [:init_reg_u_dff_0_, :se]
  port :init_reg_u_dff_0__sd => [:init_reg_u_dff_0_, :sd]

  instance :joa_ff_u_dffmx_9_, BwU1Soffm28x
  port [:joa_ff_u_dffmx_9_, :q] => :joa_q_9_
  port [:joa_ff_u_dffmx_9_, :so] => :joa_ff_u_dffmx_9__so
  port :pll_clk => [:joa_ff_u_dffmx_9_, :ck]
  port :net674 => [:joa_ff_u_dffmx_9_, :d0]
  port :joa_ff_u_dffmx_9__d1 => [:joa_ff_u_dffmx_9_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_9_, :s]
  port :se => [:joa_ff_u_dffmx_9_, :se]
  port :joa_ff_u_dffmx_9__sd => [:joa_ff_u_dffmx_9_, :sd]

  instance :joa_ff_u_dffmx_1_, BwU1Soffm28x
  port [:joa_ff_u_dffmx_1_, :q] => :joa_q_1_
  port [:joa_ff_u_dffmx_1_, :so] => :joa_ff_u_dffmx_1__so
  port :pll_clk => [:joa_ff_u_dffmx_1_, :ck]
  port :d0_nxt_1_ => [:joa_ff_u_dffmx_1_, :d0]
  port :joa_ff_u_dffmx_1__d1 => [:joa_ff_u_dffmx_1_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_1_, :s]
  port :se => [:joa_ff_u_dffmx_1_, :se]
  port :joa_ff_u_dffmx_1__sd => [:joa_ff_u_dffmx_1_, :sd]

  instance :joa_ff_u_dffmx_0_, BwU1Soffm28x
  port [:joa_ff_u_dffmx_0_, :q] => :joa_clk_ff_din_tmp
  port [:joa_ff_u_dffmx_0_, :so] => :joa_ff_u_dffmx_0__so
  port :pll_clk => [:joa_ff_u_dffmx_0_, :ck]
  port :d0_nxt_0_ => [:joa_ff_u_dffmx_0_, :d0]
  port :joa_ff_u_dffmx_0__d1 => [:joa_ff_u_dffmx_0_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_0_, :s]
  port :se => [:joa_ff_u_dffmx_0_, :se]
  port :joa_ff_u_dffmx_0__sd => [:joa_ff_u_dffmx_0_, :sd]

  instance :joa_ff_u_dffmx_5_, BwU1Soffm24x
  port [:joa_ff_u_dffmx_5_, :q] => :joa_q_5_
  port [:joa_ff_u_dffmx_5_, :so] => :joa_ff_u_dffmx_5__so
  port :pll_clk => [:joa_ff_u_dffmx_5_, :ck]
  port :d0_nxt_5_ => [:joa_ff_u_dffmx_5_, :d0]
  port :joa_ff_u_dffmx_5__d1 => [:joa_ff_u_dffmx_5_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_5_, :s]
  port :se => [:joa_ff_u_dffmx_5_, :se]
  port :joa_ff_u_dffmx_5__sd => [:joa_ff_u_dffmx_5_, :sd]

  instance :joa_ff_u_dffmx_6_, BwU1Soffm24x
  port [:joa_ff_u_dffmx_6_, :q] => :joa_q_6_
  port [:joa_ff_u_dffmx_6_, :so] => :joa_ff_u_dffmx_6__so
  port :pll_clk => [:joa_ff_u_dffmx_6_, :ck]
  port :joa_q_7_ => [:joa_ff_u_dffmx_6_, :d0]
  port :joa_ff_u_dffmx_6__d1 => [:joa_ff_u_dffmx_6_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_6_, :s]
  port :se => [:joa_ff_u_dffmx_6_, :se]
  port :joa_ff_u_dffmx_6__sd => [:joa_ff_u_dffmx_6_, :sd]

  instance :joa_ff_u_dffmx_7_, BwU1Soffm24x
  port [:joa_ff_u_dffmx_7_, :q] => :joa_q_7_
  port [:joa_ff_u_dffmx_7_, :so] => :joa_ff_u_dffmx_7__so
  port :pll_clk => [:joa_ff_u_dffmx_7_, :ck]
  port :d0_nxt_7_ => [:joa_ff_u_dffmx_7_, :d0]
  port :joa_ff_u_dffmx_7__d1 => [:joa_ff_u_dffmx_7_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_7_, :s]
  port :se => [:joa_ff_u_dffmx_7_, :se]
  port :joa_ff_u_dffmx_7__sd => [:joa_ff_u_dffmx_7_, :sd]

  instance :joa_clk_ff_u_dffrl_0_, BwU1Soffr2x
  port [:joa_clk_ff_u_dffrl_0_, :q] => :dom_div
  port [:joa_clk_ff_u_dffrl_0_, :so] => :joa_clk_ff_u_dffrl_0__so
  port :pll_clk => [:joa_clk_ff_u_dffrl_0_, :ck]
  port :n56 => [:joa_clk_ff_u_dffrl_0_, :d]
  port :se => [:joa_clk_ff_u_dffrl_0_, :se]
  port :joa_clk_ff_u_dffrl_0__sd => [:joa_clk_ff_u_dffrl_0_, :sd]
  port :n12 => [:joa_clk_ff_u_dffrl_0_, :r_l]

  instance :U96, BwU1Nand24x
  port [:U96, :z] => :n93
  port :init_l => [:U96, :a]
  port :stretch_l => [:U96, :b]

  instance :U97, BwU1Nand25x
  port [:U97, :z] => :U97_z
  port :n11 => [:U97, :a]
  port :n64 => [:U97, :b]

  instance :U98, BwU1Buf30x
  port [:U98, :z] => :n112
  port :strch_q_tmp => [:U98, :a]

  instance :U99, BwU1Nand24x
  port [:U99, :z] => :U99_z
  port :n11 => [:U99, :a]
  port :n65 => [:U99, :b]

  instance :U100, BwU1Nand24x
  port [:U100, :z] => :n65
  port :joa_q_6_ => [:U100, :a]
  port :n112 => [:U100, :b]

  instance :U102, BwU1Nand24x
  port [:U102, :z] => :U102_z
  port :n11 => [:U102, :a]
  port :n66 => [:U102, :b]

  instance :U103, BwU1Nand24x
  port [:U103, :z] => :n66
  port :joa_q_7_ => [:U103, :a]
  port :n112 => [:U103, :b]

  instance :U104, BwU1Inv5x
  port [:U104, :z] => :strch_din_tmp
  port :stretch_l => [:U104, :a]

  instance :U105, BwU1Inv5x
  port [:U105, :z] => :n73
  port :U105_a => [:U105, :a]

  instance :U111, BwU1Nand24x
  port [:U111, :z] => :U111_z
  port :n12 => [:U111, :a]
  port :n62 => [:U111, :b]

  instance :U112, BwU1Inv5x
  port [:U112, :z] => :n101
  port :U112_a => [:U112, :a]

  instance :U115, BwU1Nand24x
  port [:U115, :z] => :U115_z
  port :n11 => [:U115, :a]
  port :n63 => [:U115, :b]

  instance :U116, BwU1Nand24x
  port [:U116, :z] => :n63
  port :joa_q_2_ => [:U116, :a]
  port :n111 => [:U116, :b]

  instance :U120, BwU1Inv5x
  port [:U120, :z] => :n89
  port :joa_q_2_ => [:U120, :a]

  instance :U122, BwU1Inv5x
  port [:U122, :z] => :n72
  port :joa_q_5_ => [:U122, :a]

  instance :U123, BwU1Inv5x
  port [:U123, :z] => :n95
  port :joa_q_6_ => [:U123, :a]

  instance :U124, BwU1Inv5x
  port [:U124, :z] => :n71
  port :joa_q_7_ => [:U124, :a]

  instance :U125, BwU1Buf30x
  port [:U125, :z] => :n111
  port :strch_q_tmp => [:U125, :a]

  instance :joa_algn_ff_u_dffrl_0_, BwU1Soffr4x
  port [:joa_algn_ff_u_dffrl_0_, :q] => :joa_algn_ff_q_tmp
  port [:joa_algn_ff_u_dffrl_0_, :so] => :joa_algn_ff_u_dffrl_0__so
  port :pll_clk => [:joa_algn_ff_u_dffrl_0_, :ck]
  port :joa_algn_ff_din_tmp => [:joa_algn_ff_u_dffrl_0_, :d]
  port :se => [:joa_algn_ff_u_dffrl_0_, :se]
  port :joa_algn_ff_u_dffrl_0__sd => [:joa_algn_ff_u_dffrl_0_, :sd]
  port :n11 => [:joa_algn_ff_u_dffrl_0_, :r_l]

  instance :U130, BwU1Nand24x
  port [:U130, :z] => :d0_nxt_11_
  port :n76 => [:U130, :a]
  port :n77 => [:U130, :b]

  instance :U132, BwU1Inv5x
  port [:U132, :z] => :n55
  port :n56 => [:U132, :a]

  instance :U135, BwU1Nand24x
  port [:U135, :z] => :joa_algn_ff_din_tmp
  port :n73 => [:U135, :a]
  port :n55 => [:U135, :b]

  instance :joa_ff_u_dffmx_2_, BwU1Soffm24x
  port [:joa_ff_u_dffmx_2_, :q] => :joa_q_2_
  port [:joa_ff_u_dffmx_2_, :so] => :joa_ff_u_dffmx_2__so
  port :pll_clk => [:joa_ff_u_dffmx_2_, :ck]
  port :n109 => [:joa_ff_u_dffmx_2_, :d0]
  port :joa_ff_u_dffmx_2__d1 => [:joa_ff_u_dffmx_2_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_2_, :s]
  port :se => [:joa_ff_u_dffmx_2_, :se]
  port :joa_ff_u_dffmx_2__sd => [:joa_ff_u_dffmx_2_, :sd]

  instance :U146, BwU1Inv8x
  port [:U146, :z] => :U146_z
  port :n100 => [:U146, :a]

  instance :joa_ff_u_dffmx_11_, BwU1Soffm24x
  port [:joa_ff_u_dffmx_11_, :q] => :joa_q_11_
  port [:joa_ff_u_dffmx_11_, :so] => :joa_ff_u_dffmx_11__so
  port :pll_clk => [:joa_ff_u_dffmx_11_, :ck]
  port :d0_nxt_11_ => [:joa_ff_u_dffmx_11_, :d0]
  port :joa_ff_u_dffmx_11__d1 => [:joa_ff_u_dffmx_11_, :d1]
  port :n9 => [:joa_ff_u_dffmx_11_, :s]
  port :se => [:joa_ff_u_dffmx_11_, :se]
  port :joa_ff_u_dffmx_11__sd => [:joa_ff_u_dffmx_11_, :sd]

  instance :joa_ff_u_dffmx_3_, BwU1Soffm24x
  port [:joa_ff_u_dffmx_3_, :q] => :n18
  port [:joa_ff_u_dffmx_3_, :so] => :joa_ff_u_dffmx_3__so
  port :pll_clk => [:joa_ff_u_dffmx_3_, :ck]
  port :d0_nxt_3_ => [:joa_ff_u_dffmx_3_, :d0]
  port :joa_ff_u_dffmx_3__d1 => [:joa_ff_u_dffmx_3_, :d1]
  port :n9 => [:joa_ff_u_dffmx_3_, :s]
  port :se => [:joa_ff_u_dffmx_3_, :se]
  port :joa_ff_u_dffmx_3__sd => [:joa_ff_u_dffmx_3_, :sd]

  instance :strch_u_dffrl_0_, BwU1Soffr8x
  port [:strch_u_dffrl_0_, :q] => :strch_q_tmp
  port [:strch_u_dffrl_0_, :so] => :strch_u_dffrl_0__so
  port :pll_clk => [:strch_u_dffrl_0_, :ck]
  port :strch_din_tmp => [:strch_u_dffrl_0_, :d]
  port :se => [:strch_u_dffrl_0_, :se]
  port :si => [:strch_u_dffrl_0_, :sd]
  port :n12 => [:strch_u_dffrl_0_, :r_l]

  instance :init_strch_reg_u_dff_0_, BwU1Soff2x
  port [:init_strch_reg_u_dff_0_, :q] => :init_strch_reg_q_tmp
  port [:init_strch_reg_u_dff_0_, :so] => :init_strch_reg_u_dff_0__so
  port :pll_clk => [:init_strch_reg_u_dff_0_, :ck]
  port :init_strch_reg_din_tmp => [:init_strch_reg_u_dff_0_, :d]
  port :se => [:init_strch_reg_u_dff_0_, :se]
  port :init_strch_reg_u_dff_0__sd => [:init_strch_reg_u_dff_0_, :sd]

  instance :U183, BwU1Inv5x
  port [:U183, :z] => :n127
  port :U183_a => [:U183, :a]

  instance :U187, BwU1Nand24x
  port [:U187, :z] => :U187_z
  port :n12 => [:U187, :a]
  port :n79 => [:U187, :b]

  instance :U189, BwU1Nand24x
  port [:U189, :z] => :U189_z
  port :n12 => [:U189, :a]
  port :n69 => [:U189, :b]

  instance :U190, BwU1Buf30x
  port [:U190, :z] => :n12
  port :init_reg_q_tmp => [:U190, :a]

  instance :U192, BwU1Nand24x
  port [:U192, :z] => :U192_z
  port :n12 => [:U192, :a]
  port :n67 => [:U192, :b]

  instance :U193, BwU1Nand24x
  port [:U193, :z] => :n67
  port :n130 => [:U193, :a]
  port :n111 => [:U193, :b]

  instance :U195, BwU1Inv5x
  port [:U195, :z] => :init_strch_reg_din_tmp
  port :n93 => [:U195, :a]

  instance :U196, BwU1Buf30x
  port [:U196, :z] => :n11
  port :init_reg_q_tmp => [:U196, :a]

  instance :U197, BwU1Nand27x
  port [:U197, :z] => :n64
  port :joa_q_5_ => [:U197, :a]
  port :n112 => [:U197, :b]

  instance :U198, BwU1Muxi212x
  port [:U198, :z] => :d0_nxt_5_
  port :n95 => [:U198, :d0]
  port :n71 => [:U198, :d1]
  port :U198_s => [:U198, :s]

  instance :U199, BwU1Nand24x
  port [:U199, :z] => :U199_z
  port :n11 => [:U199, :a]
  port :n125 => [:U199, :b]

  instance :U217, BwU1Nand215x
  port [:U217, :z] => :n76
  port :n96 => [:U217, :a]
  port :n74 => [:U217, :b]

  instance :U218, BwU1Inv8x
  port [:U218, :z] => :n135
  port :joa_q_1_ => [:U218, :a]

  instance :U219, BwU1Nand24x
  port [:U219, :z] => :U219_z
  port :n11 => [:U219, :a]
  port :n133 => [:U219, :b]

  instance :joa_ff_u_dffmx_4_, BwU1Soffm28x
  port [:joa_ff_u_dffmx_4_, :q] => :joa_q_4_
  port [:joa_ff_u_dffmx_4_, :so] => :joa_ff_u_dffmx_4__so
  port :pll_clk => [:joa_ff_u_dffmx_4_, :ck]
  port :d0_nxt_4_ => [:joa_ff_u_dffmx_4_, :d0]
  port :joa_ff_u_dffmx_4__d1 => [:joa_ff_u_dffmx_4_, :d1]
  port :strch_rst_wdelay => [:joa_ff_u_dffmx_4_, :s]
  port :se => [:joa_ff_u_dffmx_4_, :se]
  port :joa_ff_u_dffmx_4__sd => [:joa_ff_u_dffmx_4_, :sd]

  instance :u_align_edge_u_dffrl_0_, BwU1Soffr4x
  port [:u_align_edge_u_dffrl_0_, :q] => :align_edge
  port [:u_align_edge_u_dffrl_0_, :so] => :u_align_edge_u_dffrl_0__so
  port :pll_clk => [:u_align_edge_u_dffrl_0_, :ck]
  port :u_align_edge_din_tmp => [:u_align_edge_u_dffrl_0_, :d]
  port :se => [:u_align_edge_u_dffrl_0_, :se]
  port :u_align_edge_u_dffrl_0__sd => [:u_align_edge_u_dffrl_0_, :sd]
  port :n11 => [:u_align_edge_u_dffrl_0_, :r_l]

  instance :joa_ff_u_dffmx_10_, BwU1Soffm28x
  port [:joa_ff_u_dffmx_10_, :q] => :joa_q_10_
  port [:joa_ff_u_dffmx_10_, :so] => :joa_ff_u_dffmx_10__so
  port :pll_clk => [:joa_ff_u_dffmx_10_, :ck]
  port :n131 => [:joa_ff_u_dffmx_10_, :d0]
  port :joa_ff_u_dffmx_10__d1 => [:joa_ff_u_dffmx_10_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_10_, :s]
  port :se => [:joa_ff_u_dffmx_10_, :se]
  port :joa_ff_u_dffmx_10__sd => [:joa_ff_u_dffmx_10_, :sd]

  instance :U220, BwU1Nand24x
  port [:U220, :z] => :n125
  port :n111 => [:U220, :a]
  port :joa_q_9_ => [:U220, :b]

  instance :U221, BwU1Inv8x
  port [:U221, :z] => :n128
  port :joa_q_9_ => [:U221, :a]

  instance :joa_ff_u_dffmx_8_, BwU1Soffm28x
  port [:joa_ff_u_dffmx_8_, :q] => :joa_q_8_
  port [:joa_ff_u_dffmx_8_, :so] => :joa_ff_u_dffmx_8__so
  port :pll_clk => [:joa_ff_u_dffmx_8_, :ck]
  port :joa_q_9_ => [:joa_ff_u_dffmx_8_, :d0]
  port :joa_ff_u_dffmx_8__d1 => [:joa_ff_u_dffmx_8_, :d1]
  port :rst_slct_reg_q_tmp => [:joa_ff_u_dffmx_8_, :s]
  port :se => [:joa_ff_u_dffmx_8_, :se]
  port :joa_ff_u_dffmx_8__sd => [:joa_ff_u_dffmx_8_, :sd]

  instance :U222, BwU1Nand35x
  port [:U222, :z] => :n100
  port :n111 => [:U222, :a]
  port :n56 => [:U222, :b]
  port :n12 => [:U222, :c]

  instance :U223, BwU1Buf30x
  port [:U223, :z] => :n56
  port :joa_clk_ff_din_tmp => [:U223, :a]

  instance :U224, BwU1Inv5x
  port [:U224, :z] => :n129
  port :n96 => [:U224, :a]

  instance :U225, BwU1Inv15x
  port [:U225, :z] => :n96
  port :joa_q_1_ => [:U225, :a]

  instance :U131, BwU1Nand24x
  port [:U131, :z] => :rst_slct_reg_din_tmp
  port :init_strch_reg_din_tmp => [:U131, :a]
  port :n132 => [:U131, :b]

  instance :U149, BwU1Muxi212x
  port [:U149, :z] => :d0_nxt_0_
  port :n96 => [:U149, :d0]
  port :n136 => [:U149, :d1]
  port :U149_s => [:U149, :s]

  instance :U136, BwU1Nand24x
  port [:U136, :z] => :n77
  port :n101 => [:U136, :a]
  port :n74 => [:U136, :b]

  instance :U227, BwU1Nand24x
  port [:U227, :z] => :n133
  port :n129 => [:U227, :a]
  port :n111 => [:U227, :b]

  instance :U228, BwU1Inv8x
  port [:U228, :z] => :n74
  port :joa_clk_ff_din_tmp => [:U228, :a]

  instance :U229, BwU1Inv5x
  port [:U229, :z] => :n136
  port :n74 => [:U229, :a]

  instance :U230, BwU1Nand25x
  port [:U230, :z] => :n9
  port :n58 => [:U230, :a]
  port :init_strch_reg_q_tmp => [:U230, :b]

  instance :U231, BwU1Nor28x
  port [:U231, :z] => :n142
  port :n90 => [:U231, :a]
  port :n145 => [:U231, :b]

  instance :U232, BwU1Inv5x
  port [:U232, :z] => :n145
  port :U232_a => [:U232, :a]

  instance :U233, BwU1Invh15x
  port [:U233, :z] => :n90
  port :joa_q_10_ => [:U233, :a]

  instance :U234, BwU1Nand25x
  port [:U234, :z] => :n138
  port :n137 => [:U234, :a]
  port :n139 => [:U234, :b]

  instance :U235, BwU1Inv5x
  port [:U235, :z] => :n139
  port :U235_a => [:U235, :a]

  instance :U236, BwU1Oai214x
  port [:U236, :z] => :n122
  port :n142 => [:U236, :b1]
  port :n137 => [:U236, :b2]
  port :n138 => [:U236, :a]

  instance :U151, BwU1Nand35x
  port [:U151, :z] => :u_align_edge_din_tmp
  port :n61 => [:U151, :a]
  port :n140 => [:U151, :b]
  port :n122 => [:U151, :c]

  instance :U237, BwU1Inv5x
  port [:U237, :z] => :n137
  port :joa_q_11_ => [:U237, :a]

  instance :U238, BwU1Inv5x
  port [:U238, :z] => :n141
  port :n137 => [:U238, :a]

  instance :U114, BwU1Nand24x
  port [:U114, :z] => :n146
  port :n112 => [:U114, :a]
  port :n141 => [:U114, :b]

  instance :U239, BwU1Buf30x
  port [:U239, :z] => :net219
  port :joa_q_11_ => [:U239, :a]

  instance :U240, BwU1Aoi318x
  port [:U240, :z] => :n140
  port :n116 => [:U240, :b1]
  port :net219 => [:U240, :b2]
  port :n90 => [:U240, :b3]
  port :n143 => [:U240, :a]

  instance :U214, BwU1Invh15x
  port [:U214, :z] => :n70
  port :net219 => [:U214, :a]

  instance :U145, BwU1Oai214x
  port [:U145, :z] => :n61
  port :n83 => [:U145, :b1]
  port :n80 => [:U145, :b2]
  port :U145_a => [:U145, :a]

  instance :U185, BwU1Nor33x
  port [:U185, :z] => :n83
  port :n84 => [:U185, :a]
  port :n115 => [:U185, :b]
  port :joa_q_8_ => [:U185, :c]

  instance :U126, BwU1Inv5x
  port [:U126, :z] => :n84
  port :joa_algn_ff_q_tmp => [:U126, :a]

  instance :U181, BwU1Nor22x
  port [:U181, :z] => :n115
  port :U181_a => [:U181, :a]
  port :U181_b => [:U181, :b]

  instance :U182, BwU1Inv5x
  port [:U182, :z] => :n86
  port :n115 => [:U182, :a]

  instance :U201, BwU1Muxi41d6x
  port [:U201, :z] => :d0_nxt_3_
  port :n56 => [:U201, :d0]
  port :n70 => [:U201, :d1]
  port :n76 => [:U201, :d2]
  port :n81 => [:U201, :d3]
  port :U201_s0 => [:U201, :s0]
  port :U201_s1 => [:U201, :s1]
  port :U201_s2 => [:U201, :s2]
  port :U201_s3 => [:U201, :s3]

  instance :U202, BwU1Inv5x
  port [:U202, :z] => :n123
  port :joa_q_8_ => [:U202, :a]

  instance :U241, BwU1Muxi212x
  port [:U241, :z] => :d0_nxt_7_
  port :n123 => [:U241, :d0]
  port :n70 => [:U241, :d1]
  port :U241_s => [:U241, :s]

  instance :U194, BwU1Inv5x
  port [:U194, :z] => :n130
  port :n123 => [:U194, :a]

  instance :U128, BwU1Nor33x
  port [:U128, :z] => :n80
  port :n81 => [:U128, :a]
  port :n82 => [:U128, :b]
  port :n18 => [:U128, :c]

  instance :U109, BwU1Inv5x
  port [:U109, :z] => :n81
  port :joa_q_4_ => [:U109, :a]

  instance :U203, BwU1Buf10x
  port [:U203, :z] => :n124
  port :joa_q_4_ => [:U203, :a]

  instance :U188, BwU1Nand24x
  port [:U188, :z] => :n79
  port :n111 => [:U188, :a]
  port :n124 => [:U188, :b]

  instance :U140, BwU1Inv5x
  port [:U140, :z] => :n82
  port :U140_a => [:U140, :a]

  instance :U119, BwU1Buf10x
  port [:U119, :z] => :n109
  port :n18 => [:U119, :a]

  instance :U204, BwU1Inv8x
  port [:U204, :z] => :n88
  port :n109 => [:U204, :a]

  instance :U143, BwU1Nand24x
  port [:U143, :z] => :n62
  port :n109 => [:U143, :a]
  port :n112 => [:U143, :b]

  instance :U205, BwU1Muxi41d4x
  port [:U205, :z] => :d0_nxt_1_
  port :n76 => [:U205, :d0]
  port :n88 => [:U205, :d1]
  port :n89 => [:U205, :d2]
  port :n56 => [:U205, :d3]
  port :U205_s0 => [:U205, :s0]
  port :U205_s1 => [:U205, :s1]
  port :U205_s2 => [:U205, :s2]
  port :U205_s3 => [:U205, :s3]

  instance :U215, BwU1Oai218x
  port [:U215, :z] => :n116
  port :U215_b1 => [:U215, :b1]
  port :n118 => [:U215, :b2]
  port :n114 => [:U215, :a]

  instance :U184, BwU1Inv5x
  port [:U184, :z] => :n118
  port :U184_a => [:U184, :a]

  instance :U200, BwU1Inv5x
  port [:U200, :z] => :n114
  port :U200_a => [:U200, :a]

  instance :U180, BwU1Nor31p4x
  port [:U180, :z] => :n144
  port :U180_a => [:U180, :a]
  port :U180_b => [:U180, :b]
  port :U180_c => [:U180, :c]

  instance :U150, BwU1Nand33x
  port [:U150, :z] => :n132
  port :n144 => [:U150, :a]
  port :n96 => [:U150, :b]
  port :n56 => [:U150, :c]

  instance :U186, BwU1Nor22x
  port [:U186, :z] => :n126
  port :U186_a => [:U186, :a]
  port :U186_b => [:U186, :b]

  instance :U211, BwU1Nand44x
  port [:U211, :z] => :n58
  port :n135 => [:U211, :a]
  port :joa_clk_ff_din_tmp => [:U211, :b]
  port :n126 => [:U211, :c]
  port :n119 => [:U211, :d]

  instance :U226, BwU1Inv8x
  port [:U226, :z] => :n131
  port :n70 => [:U226, :a]

  instance :U216, BwU1Muxi31d4x
  port [:U216, :z] => :d0_nxt_4_
  port :n70 => [:U216, :d0]
  port :n71 => [:U216, :d1]
  port :n72 => [:U216, :d2]
  port :U216_s0 => [:U216, :s0]
  port :U216_s1 => [:U216, :s1]
  port :U216_s2 => [:U216, :s2]

  instance :U208, BwU1Inv8x
  port [:U208, :z] => :net674
  port :n90 => [:U208, :a]

  instance :U191, BwU1Nand24x
  port [:U191, :z] => :n69
  port :n112 => [:U191, :a]
  port :net674 => [:U191, :b]

  instance :U209, BwU1Nor33x
  port [:U209, :z] => :n143
  port :n128 => [:U209, :a]
  port :joa_q_10_ => [:U209, :b]
  port :n127 => [:U209, :c]

  instance :U210, BwU1Inv40x
  port [:U210, :z] => :n119
  port :U210_a => [:U210, :a]

  instance :U113, BwU1Nand24x
  port [:U113, :z] => :U113_z
  port :n146 => [:U113, :a]
  port :n12 => [:U113, :b]

  instance :al_sync, BwZzctuSync
  port [:al_sync, :so] => :so
  port [:al_sync, :out] => :align_edge_b
  port [:al_sync, :sob] => :al_sync_sob
  port :u_align_edge_din_tmp => [:al_sync, :d]
  port :al_sync_si => [:al_sync, :si]
  port :al_sync_sib => [:al_sync, :sib]
  port :pll_clk => [:al_sync, :pll_out]
  port :pll_clk_l => [:al_sync, :pll_out_l]
  port :se => [:al_sync, :se]

  behavior do
    rst_slct_reg_u_dff_0__sd <= init_reg_u_dff_0__so
    init_reg_u_dff_0__sd <= joa_ff_u_dffmx_11__so
    joa_ff_u_dffmx_9__d1 <= self.U199_z
    joa_ff_u_dffmx_9__sd <= joa_ff_u_dffmx_8__so
    joa_ff_u_dffmx_1__d1 <= self.U219_z
    joa_ff_u_dffmx_1__sd <= joa_ff_u_dffmx_0__so
    joa_ff_u_dffmx_0__d1 <= self.U146_z
    joa_ff_u_dffmx_0__sd <= u_align_edge_u_dffrl_0__so
    joa_ff_u_dffmx_5__d1 <= self.U97_z
    joa_ff_u_dffmx_5__sd <= joa_ff_u_dffmx_4__so
    joa_ff_u_dffmx_6__d1 <= self.U99_z
    joa_ff_u_dffmx_6__sd <= joa_ff_u_dffmx_5__so
    joa_ff_u_dffmx_7__d1 <= self.U102_z
    joa_ff_u_dffmx_7__sd <= joa_ff_u_dffmx_6__so
    joa_clk_ff_u_dffrl_0__sd <= strch_u_dffrl_0__so
    self.U105_a <= div_dec[0]
    self.U112_a <= div_dec[14]
    joa_algn_ff_u_dffrl_0__sd <= joa_clk_ff_u_dffrl_0__so
    joa_ff_u_dffmx_2__d1 <= self.U115_z
    joa_ff_u_dffmx_2__sd <= joa_ff_u_dffmx_1__so
    joa_ff_u_dffmx_11__d1 <= self.U113_z
    joa_ff_u_dffmx_11__sd <= joa_ff_u_dffmx_10__so
    joa_ff_u_dffmx_3__d1 <= self.U111_z
    joa_ff_u_dffmx_3__sd <= joa_ff_u_dffmx_2__so
    init_strch_reg_u_dff_0__sd <= rst_slct_reg_u_dff_0__so
    self.U183_a <= div_dec[2]
    self.U198_s <= div_dec[12]
    joa_ff_u_dffmx_4__d1 <= self.U187_z
    joa_ff_u_dffmx_4__sd <= joa_ff_u_dffmx_3__so
    u_align_edge_u_dffrl_0__sd <= joa_algn_ff_u_dffrl_0__so
    joa_ff_u_dffmx_10__d1 <= self.U189_z
    joa_ff_u_dffmx_10__sd <= joa_ff_u_dffmx_9__so
    joa_ff_u_dffmx_8__d1 <= self.U192_z
    joa_ff_u_dffmx_8__sd <= joa_ff_u_dffmx_7__so
    self.U149_s <= div_dec[0]
    self.U232_a <= div_dec[3]
    self.U235_a <= div_dec[0]
    self.U145_a <= div_dec[1]
    self.U181_a <= div_dec[7]
    self.U181_b <= div_dec[8]
    self.U201_s0 <= div_dec[7]
    self.U201_s1 <= div_dec[6]
    self.U201_s2 <= div_dec[8]
    self.U201_s3 <= div_dec[5]
    self.U241_s <= div_dec[13]
    self.U140_a <= div_dec[5]
    self.U205_s0 <= div_dec[4]
    self.U205_s1 <= div_dec[2]
    self.U205_s2 <= div_dec[1]
    self.U205_s3 <= div_dec[3]
    self.U215_b1 <= div_dec[0]
    self.U184_a <= div_dec[6]
    self.U200_a <= div_dec[4]
    self.U180_a <= div_dec[0]
    self.U180_b <= div_dec[3]
    self.U180_c <= div_dec[4]
    self.U186_a <= div_dec[4]
    self.U186_b <= div_dec[0]
    self.U216_s0 <= div_dec[11]
    self.U216_s1 <= div_dec[10]
    self.U216_s2 <= div_dec[9]
    self.U210_a <= div_dec[3]
    al_sync_si <= al_sync_sob
    al_sync_sib <= init_strch_reg_u_dff_0__so
    scan <= cat(
      al_sync_sob, init_strch_reg_u_dff_0__so, rst_slct_reg_u_dff_0__so, init_reg_u_dff_0__so,
      joa_ff_u_dffmx_11__so, joa_ff_u_dffmx_10__so, joa_ff_u_dffmx_9__so, joa_ff_u_dffmx_8__so,
      joa_ff_u_dffmx_7__so, joa_ff_u_dffmx_6__so, joa_ff_u_dffmx_5__so, joa_ff_u_dffmx_4__so,
      joa_ff_u_dffmx_3__so, joa_ff_u_dffmx_2__so, joa_ff_u_dffmx_1__so, joa_ff_u_dffmx_0__so,
      u_align_edge_u_dffrl_0__so, joa_algn_ff_u_dffrl_0__so, joa_clk_ff_u_dffrl_0__so,
      strch_u_dffrl_0__so
    )
    d1_nxt <= cat(
      self.U113_z, self.U189_z, self.U199_z, self.U192_z, self.U102_z, self.U99_z, self.U97_z,
      self.U187_z, self.U111_z, self.U115_z, self.U219_z, self.U146_z
    )
  end
end
