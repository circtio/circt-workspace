# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# /////////////////////////////////////////////////////////////////////
# ////                                                             ////
# ////  WISHBONE Connection Bus Top Level		                 ////
# ////                                                             ////
# ////                                                             ////
# ////  Author: Johny Chi			                         ////
# ////          chisuhua@yahoo.com.cn                              ////
# ////                                                             ////
# ////                                                             ////
# ////                                                             ////
# /////////////////////////////////////////////////////////////////////
# ////                                                              ////
# //// Copyright (C) 2000 Authors and OPENCORES.ORG                 ////
# ////                                                              ////
# //// This source file may be used and distributed without         ////
# //// restriction provided that this copyright statement is not    ////
# //// removed from the file and that any derivative work contains  ////
# //// the original copyright notice and the associated disclaimer. ////
# ////                                                              ////
# //// This source file is free software; you can redistribute it   ////
# //// and/or modify it under the terms of the GNU Lesser General   ////
# //// Public License as published by the Free Software Foundation; ////
# //// either version 2.1 of the License, or (at your option) any   ////
# //// later version.                                               ////
# ////                                                              ////
# //// This source is distributed in the hope that it will be       ////
# //// useful, but WITHOUT ANY WARRANTY; without even the implied   ////
# //// warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR      ////
# //// PURPOSE.  See the GNU Lesser General Public License for more ////
# //// details.                                                     ////
# ////                                                              ////
# //// You should have received a copy of the GNU Lesser General    ////
# //// Public License along with this source; if not, download it   ////
# //// from http://www.opencores.org/lgpl.shtml                     ////
# ////                                                              ////
# //////////////////////////////////////////////////////////////////////
# //
# //  Description
# //	1. Up to 8 masters and 8 slaves share bus Wishbone connection
# //	2. no priorty arbitor , 8 masters are processed in a round
# //	   robin way,
# //	3. if WB_USE_TRISTATE was defined, the share bus is a tristate
# //	   bus, and use less logic resource.
# //	4. wb_conbus was synthesis to XC2S100-5-PQ208 using synplify,
# //     Max speed >60M , and 374 SLICE if using Multiplexor bus
# //		or 150 SLICE if using tri-state bus.
# //

# WB/wb_conbus_top.v:60 (fixed configuration)
class WbConbusTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "wb_conbus_top"
  end

  input :clk_i
  input :rst_i
  input :m0_dat_i, width: 64
  output :m0_dat_o, width: 64
  input :m0_adr_i, width: 64
  input :m0_sel_i, width: 8
  input :m0_we_i
  input :m0_cyc_i
  input :m0_stb_i
  output :m0_ack_o
  output :m0_err_o
  output :m0_rty_o
  input :m0_cab_i
  input :m1_dat_i, width: 64
  output :m1_dat_o, width: 64
  input :m1_adr_i, width: 64
  input :m1_sel_i, width: 8
  input :m1_we_i
  input :m1_cyc_i
  input :m1_stb_i
  output :m1_ack_o
  output :m1_err_o
  output :m1_rty_o
  input :m1_cab_i
  input :m2_dat_i, width: 64
  output :m2_dat_o, width: 64
  input :m2_adr_i, width: 64
  input :m2_sel_i, width: 8
  input :m2_we_i
  input :m2_cyc_i
  input :m2_stb_i
  output :m2_ack_o
  output :m2_err_o
  output :m2_rty_o
  input :m2_cab_i
  input :m3_dat_i, width: 64
  output :m3_dat_o, width: 64
  input :m3_adr_i, width: 64
  input :m3_sel_i, width: 8
  input :m3_we_i
  input :m3_cyc_i
  input :m3_stb_i
  output :m3_ack_o
  output :m3_err_o
  output :m3_rty_o
  input :m3_cab_i
  input :m4_dat_i, width: 64
  output :m4_dat_o, width: 64
  input :m4_adr_i, width: 64
  input :m4_sel_i, width: 8
  input :m4_we_i
  input :m4_cyc_i
  input :m4_stb_i
  output :m4_ack_o
  output :m4_err_o
  output :m4_rty_o
  input :m4_cab_i
  input :m5_dat_i, width: 64
  output :m5_dat_o, width: 64
  input :m5_adr_i, width: 64
  input :m5_sel_i, width: 8
  input :m5_we_i
  input :m5_cyc_i
  input :m5_stb_i
  output :m5_ack_o
  output :m5_err_o
  output :m5_rty_o
  input :m5_cab_i
  input :m6_dat_i, width: 64
  output :m6_dat_o, width: 64
  input :m6_adr_i, width: 64
  input :m6_sel_i, width: 8
  input :m6_we_i
  input :m6_cyc_i
  input :m6_stb_i
  output :m6_ack_o
  output :m6_err_o
  output :m6_rty_o
  input :m6_cab_i
  input :m7_dat_i, width: 64
  output :m7_dat_o, width: 64
  input :m7_adr_i, width: 64
  input :m7_sel_i, width: 8
  input :m7_we_i
  input :m7_cyc_i
  input :m7_stb_i
  output :m7_ack_o
  output :m7_err_o
  output :m7_rty_o
  input :m7_cab_i
  input :s0_dat_i, width: 64
  output :s0_dat_o, width: 64
  output :s0_adr_o, width: 64
  output :s0_sel_o, width: 8
  output :s0_we_o
  output :s0_cyc_o
  output :s0_stb_o
  input :s0_ack_i
  input :s0_err_i
  input :s0_rty_i
  output :s0_cab_o
  input :s1_dat_i, width: 64
  output :s1_dat_o, width: 64
  output :s1_adr_o, width: 64
  output :s1_sel_o, width: 8
  output :s1_we_o
  output :s1_cyc_o
  output :s1_stb_o
  input :s1_ack_i
  input :s1_err_i
  input :s1_rty_i
  output :s1_cab_o
  input :s2_dat_i, width: 64
  output :s2_dat_o, width: 64
  output :s2_adr_o, width: 64
  output :s2_sel_o, width: 8
  output :s2_we_o
  output :s2_cyc_o
  output :s2_stb_o
  input :s2_ack_i
  input :s2_err_i
  input :s2_rty_i
  output :s2_cab_o
  input :s3_dat_i, width: 64
  output :s3_dat_o, width: 64
  output :s3_adr_o, width: 64
  output :s3_sel_o, width: 8
  output :s3_we_o
  output :s3_cyc_o
  output :s3_stb_o
  input :s3_ack_i
  input :s3_err_i
  input :s3_rty_i
  output :s3_cab_o
  input :s4_dat_i, width: 64
  output :s4_dat_o, width: 64
  output :s4_adr_o, width: 64
  output :s4_sel_o, width: 8
  output :s4_we_o
  output :s4_cyc_o
  output :s4_stb_o
  input :s4_ack_i
  input :s4_err_i
  input :s4_rty_i
  output :s4_cab_o
  input :s5_dat_i, width: 64
  output :s5_dat_o, width: 64
  output :s5_adr_o, width: 64
  output :s5_sel_o, width: 8
  output :s5_we_o
  output :s5_cyc_o
  output :s5_stb_o
  input :s5_ack_i
  input :s5_err_i
  input :s5_rty_i
  output :s5_cab_o
  input :s6_dat_i, width: 64
  output :s6_dat_o, width: 64
  output :s6_adr_o, width: 64
  output :s6_sel_o, width: 8
  output :s6_we_o
  output :s6_cyc_o
  output :s6_stb_o
  input :s6_ack_i
  input :s6_err_i
  input :s6_rty_i
  output :s6_cab_o
  input :s7_dat_i, width: 64
  output :s7_dat_o, width: 64
  output :s7_adr_o, width: 64
  output :s7_sel_o, width: 8
  output :s7_we_o
  output :s7_cyc_o
  output :s7_stb_o
  input :s7_ack_i
  input :s7_err_i
  input :s7_rty_i
  output :s7_cab_o

  wire :i_gnt_arb, width: 8
  wire :gnt, width: 3
  wire :i_ssel_dec, width: 8
  wire :i_bus_m, width: 140
  wire :i_dat_s, width: 64
  wire :i_bus_s, width: 3
  wire :m0_ssel_dec, width: 8
  wire :m1_ssel_dec, width: 8
  wire :m2_ssel_dec, width: 8
  wire :m3_ssel_dec, width: 8
  wire :m4_ssel_dec, width: 8
  wire :m5_ssel_dec, width: 8
  wire :m6_ssel_dec, width: 8
  wire :m7_ssel_dec, width: 8
  wire :wb_conbus_arb_req, width: 8
  wire :i_gnt_arb_0_0
  wire :i_gnt_arb_1_1
  wire :i_gnt_arb_2_2
  wire :i_gnt_arb_3_3
  wire :i_gnt_arb_4_4
  wire :i_gnt_arb_5_5
  wire :i_gnt_arb_6_6
  wire :i_gnt_arb_7_7
  wire :m0_ssel_dec_0_0
  wire :m0_ssel_dec_1_1
  wire :m0_ssel_dec_2_2
  wire :m0_ssel_dec_3_3
  wire :m0_ssel_dec_4_4
  wire :m0_ssel_dec_5_5
  wire :m0_ssel_dec_6_6
  wire :m0_ssel_dec_7_7
  wire :m1_ssel_dec_0_0
  wire :m1_ssel_dec_1_1
  wire :m1_ssel_dec_2_2
  wire :m1_ssel_dec_3_3
  wire :m1_ssel_dec_4_4
  wire :m1_ssel_dec_5_5
  wire :m1_ssel_dec_6_6
  wire :m1_ssel_dec_7_7
  wire :m2_ssel_dec_0_0
  wire :m2_ssel_dec_1_1
  wire :m2_ssel_dec_2_2
  wire :m2_ssel_dec_3_3
  wire :m2_ssel_dec_4_4
  wire :m2_ssel_dec_5_5
  wire :m2_ssel_dec_6_6
  wire :m2_ssel_dec_7_7
  wire :m3_ssel_dec_0_0
  wire :m3_ssel_dec_1_1
  wire :m3_ssel_dec_2_2
  wire :m3_ssel_dec_3_3
  wire :m3_ssel_dec_4_4
  wire :m3_ssel_dec_5_5
  wire :m3_ssel_dec_6_6
  wire :m3_ssel_dec_7_7
  wire :m4_ssel_dec_0_0
  wire :m4_ssel_dec_1_1
  wire :m4_ssel_dec_2_2
  wire :m4_ssel_dec_3_3
  wire :m4_ssel_dec_4_4
  wire :m4_ssel_dec_5_5
  wire :m4_ssel_dec_6_6
  wire :m4_ssel_dec_7_7
  wire :m5_ssel_dec_0_0
  wire :m5_ssel_dec_1_1
  wire :m5_ssel_dec_2_2
  wire :m5_ssel_dec_3_3
  wire :m5_ssel_dec_4_4
  wire :m5_ssel_dec_5_5
  wire :m5_ssel_dec_6_6
  wire :m5_ssel_dec_7_7
  wire :m6_ssel_dec_0_0
  wire :m6_ssel_dec_1_1
  wire :m6_ssel_dec_2_2
  wire :m6_ssel_dec_3_3
  wire :m6_ssel_dec_4_4
  wire :m6_ssel_dec_5_5
  wire :m6_ssel_dec_6_6
  wire :m6_ssel_dec_7_7
  wire :m7_ssel_dec_0_0
  wire :m7_ssel_dec_1_1
  wire :m7_ssel_dec_2_2
  wire :m7_ssel_dec_3_3
  wire :m7_ssel_dec_4_4
  wire :m7_ssel_dec_5_5
  wire :m7_ssel_dec_6_6
  wire :m7_ssel_dec_7_7

  instance :wb_conbus_arb, WbConbusArb
  port :clk_i => [:wb_conbus_arb, :clk]
  port :rst_i => [:wb_conbus_arb, :rst]
  port :wb_conbus_arb_req => [:wb_conbus_arb, :req]
  port [:wb_conbus_arb, :gnt] => :gnt

  behavior do
    m0_dat_o <= i_dat_s
    m0_rty_o <= (i_bus_s & i_gnt_arb_0_0.replicate(3))[0]
    m0_err_o <= (i_bus_s & i_gnt_arb_0_0.replicate(3))[1]
    m0_ack_o <= (i_bus_s & i_gnt_arb_0_0.replicate(3))[2]
    m1_dat_o <= i_dat_s
    m1_rty_o <= (i_bus_s & i_gnt_arb_1_1.replicate(3))[0]
    m1_err_o <= (i_bus_s & i_gnt_arb_1_1.replicate(3))[1]
    m1_ack_o <= (i_bus_s & i_gnt_arb_1_1.replicate(3))[2]
    m2_dat_o <= i_dat_s
    m2_rty_o <= (i_bus_s & i_gnt_arb_2_2.replicate(3))[0]
    m2_err_o <= (i_bus_s & i_gnt_arb_2_2.replicate(3))[1]
    m2_ack_o <= (i_bus_s & i_gnt_arb_2_2.replicate(3))[2]
    m3_dat_o <= i_dat_s
    m3_rty_o <= (i_bus_s & i_gnt_arb_3_3.replicate(3))[0]
    m3_err_o <= (i_bus_s & i_gnt_arb_3_3.replicate(3))[1]
    m3_ack_o <= (i_bus_s & i_gnt_arb_3_3.replicate(3))[2]
    m4_dat_o <= i_dat_s
    m4_rty_o <= (i_bus_s & i_gnt_arb_4_4.replicate(3))[0]
    m4_err_o <= (i_bus_s & i_gnt_arb_4_4.replicate(3))[1]
    m4_ack_o <= (i_bus_s & i_gnt_arb_4_4.replicate(3))[2]
    m5_dat_o <= i_dat_s
    m5_rty_o <= (i_bus_s & i_gnt_arb_5_5.replicate(3))[0]
    m5_err_o <= (i_bus_s & i_gnt_arb_5_5.replicate(3))[1]
    m5_ack_o <= (i_bus_s & i_gnt_arb_5_5.replicate(3))[2]
    m6_dat_o <= i_dat_s
    m6_rty_o <= (i_bus_s & i_gnt_arb_6_6.replicate(3))[0]
    m6_err_o <= (i_bus_s & i_gnt_arb_6_6.replicate(3))[1]
    m6_ack_o <= (i_bus_s & i_gnt_arb_6_6.replicate(3))[2]
    m7_dat_o <= i_dat_s
    m7_rty_o <= (i_bus_s & i_gnt_arb_7_7.replicate(3))[0]
    m7_err_o <= (i_bus_s & i_gnt_arb_7_7.replicate(3))[1]
    m7_ack_o <= (i_bus_s & i_gnt_arb_7_7.replicate(3))[2]
    _i_bus_s_1 = (((((((s0_ack_i | s1_ack_i) | s2_ack_i) | s3_ack_i) | s4_ack_i) | s5_ack_i) | s6_ack_i) | s7_ack_i)
    _i_bus_s_2 = (((((((s0_err_i | s1_err_i) | s2_err_i) | s3_err_i) | s4_err_i) | s5_err_i) | s6_err_i) | s7_err_i)
    _i_bus_s_3 = (((((((s0_rty_i | s1_rty_i) | s2_rty_i) | s3_rty_i) | s4_rty_i) | s5_rty_i) | s6_rty_i) | s7_rty_i)
    i_bus_s <= cat(_i_bus_s_1, _i_bus_s_2, _i_bus_s_3)
    s0_cyc_o <= i_bus_m[1]
    s0_cab_o <= i_bus_m[2]
    s0_we_o <= i_bus_m[3]
    s0_dat_o <= i_bus_m[67..4]
    s0_sel_o <= i_bus_m[75..68]
    s0_adr_o <= i_bus_m[139..76]
    s0_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[0])
    s1_cyc_o <= i_bus_m[1]
    s1_cab_o <= i_bus_m[2]
    s1_we_o <= i_bus_m[3]
    s1_dat_o <= i_bus_m[67..4]
    s1_sel_o <= i_bus_m[75..68]
    s1_adr_o <= i_bus_m[139..76]
    s1_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[1])
    s2_cyc_o <= i_bus_m[1]
    s2_cab_o <= i_bus_m[2]
    s2_we_o <= i_bus_m[3]
    s2_dat_o <= i_bus_m[67..4]
    s2_sel_o <= i_bus_m[75..68]
    s2_adr_o <= i_bus_m[139..76]
    s2_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[2])
    s3_cyc_o <= i_bus_m[1]
    s3_cab_o <= i_bus_m[2]
    s3_we_o <= i_bus_m[3]
    s3_dat_o <= i_bus_m[67..4]
    s3_sel_o <= i_bus_m[75..68]
    s3_adr_o <= i_bus_m[139..76]
    s3_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[3])
    s4_cyc_o <= i_bus_m[1]
    s4_cab_o <= i_bus_m[2]
    s4_we_o <= i_bus_m[3]
    s4_dat_o <= i_bus_m[67..4]
    s4_sel_o <= i_bus_m[75..68]
    s4_adr_o <= i_bus_m[139..76]
    s4_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[4])
    s5_cyc_o <= i_bus_m[1]
    s5_cab_o <= i_bus_m[2]
    s5_we_o <= i_bus_m[3]
    s5_dat_o <= i_bus_m[67..4]
    s5_sel_o <= i_bus_m[75..68]
    s5_adr_o <= i_bus_m[139..76]
    s5_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[5])
    s6_cyc_o <= i_bus_m[1]
    s6_cab_o <= i_bus_m[2]
    s6_we_o <= i_bus_m[3]
    s6_dat_o <= i_bus_m[67..4]
    s6_sel_o <= i_bus_m[75..68]
    s6_adr_o <= i_bus_m[139..76]
    s6_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[6])
    s7_cyc_o <= i_bus_m[1]
    s7_cab_o <= i_bus_m[2]
    s7_we_o <= i_bus_m[3]
    s7_dat_o <= i_bus_m[67..4]
    s7_sel_o <= i_bus_m[75..68]
    s7_adr_o <= i_bus_m[139..76]
    s7_stb_o <= ((i_bus_m[1] & i_bus_m[0]) & i_ssel_dec[7])
    i_bus_m <= case_expr(gnt, {
      0 => cat(m0_adr_i, m0_sel_i, m0_dat_i, m0_we_i, m0_cab_i, m0_cyc_i, m0_stb_i),
      1 => cat(m1_adr_i, m1_sel_i, m1_dat_i, m1_we_i, m1_cab_i, m1_cyc_i, m1_stb_i),
      2 => cat(m2_adr_i, m2_sel_i, m2_dat_i, m2_we_i, m2_cab_i, m2_cyc_i, m2_stb_i),
      3 => cat(m3_adr_i, m3_sel_i, m3_dat_i, m3_we_i, m3_cab_i, m3_cyc_i, m3_stb_i),
      4 => cat(m4_adr_i, m4_sel_i, m4_dat_i, m4_we_i, m4_cab_i, m4_cyc_i, m4_stb_i),
      5 => cat(m5_adr_i, m5_sel_i, m5_dat_i, m5_we_i, m5_cab_i, m5_cyc_i, m5_stb_i),
      6 => cat(m6_adr_i, m6_sel_i, m6_dat_i, m6_we_i, m6_cab_i, m6_cyc_i, m6_stb_i),
      7 => cat(m7_adr_i, m7_sel_i, m7_dat_i, m7_we_i, m7_cab_i, m7_cyc_i, m7_stb_i)
    }, default: lit(0, width: 140), width: 140)
    _i_dat_s_4 = mux(i_ssel_dec[5], s5_dat_i, mux(i_ssel_dec[6], s6_dat_i, mux(i_ssel_dec[7], s7_dat_i, lit(0, width: 64))))
    _i_dat_s_5 = mux(i_ssel_dec[2], s2_dat_i, mux(i_ssel_dec[3], s3_dat_i, mux(i_ssel_dec[4], s4_dat_i, _i_dat_s_4)))
    i_dat_s <= mux(i_ssel_dec[0], s0_dat_i, mux(i_ssel_dec[1], s1_dat_i, _i_dat_s_5))
    i_ssel_dec <= case_expr(gnt, {
      0 => m0_ssel_dec,
      1 => m1_ssel_dec,
      2 => m2_ssel_dec,
      3 => m3_ssel_dec,
      4 => m4_ssel_dec,
      5 => m5_ssel_dec,
      6 => m6_ssel_dec,
      7 => m7_ssel_dec
    }, default: lit(0, width: 8), width: 8)
    wb_conbus_arb_req <= cat(m7_cyc_i, m6_cyc_i, m5_cyc_i, m4_cyc_i, m3_cyc_i, m2_cyc_i, m1_cyc_i, m0_cyc_i)
    i_gnt_arb_0_0 <= (gnt == lit(0, width: 3))
    i_gnt_arb_1_1 <= (gnt == lit(1, width: 3))
    i_gnt_arb_2_2 <= (gnt == lit(2, width: 3))
    i_gnt_arb_3_3 <= (gnt == lit(3, width: 3))
    i_gnt_arb_4_4 <= (gnt == lit(4, width: 3))
    i_gnt_arb_5_5 <= (gnt == lit(5, width: 3))
    i_gnt_arb_6_6 <= (gnt == lit(6, width: 3))
    i_gnt_arb_7_7 <= (gnt == lit(7, width: 3))
    i_gnt_arb <= cat(
      i_gnt_arb_7_7, i_gnt_arb_6_6, i_gnt_arb_5_5, i_gnt_arb_4_4, i_gnt_arb_3_3, i_gnt_arb_2_2,
      i_gnt_arb_1_1, i_gnt_arb_0_0
    )
    m0_ssel_dec_0_0 <= (m0_adr_i[63] == lit(0, width: 1))
    m0_ssel_dec_1_1 <= (m0_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m0_ssel_dec_2_2 <= (m0_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m0_ssel_dec_3_3 <= (m0_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m0_ssel_dec_4_4 <= (m0_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m0_ssel_dec_5_5 <= (m0_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m0_ssel_dec_6_6 <= (m0_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m0_ssel_dec_7_7 <= (m0_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m0_ssel_dec <= cat(
      m0_ssel_dec_7_7, m0_ssel_dec_6_6, m0_ssel_dec_5_5, m0_ssel_dec_4_4, m0_ssel_dec_3_3,
      m0_ssel_dec_2_2, m0_ssel_dec_1_1, m0_ssel_dec_0_0
    )
    m1_ssel_dec_0_0 <= (m1_adr_i[63] == lit(0, width: 1))
    m1_ssel_dec_1_1 <= (m1_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m1_ssel_dec_2_2 <= (m1_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m1_ssel_dec_3_3 <= (m1_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m1_ssel_dec_4_4 <= (m1_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m1_ssel_dec_5_5 <= (m1_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m1_ssel_dec_6_6 <= (m1_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m1_ssel_dec_7_7 <= (m1_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m1_ssel_dec <= cat(
      m1_ssel_dec_7_7, m1_ssel_dec_6_6, m1_ssel_dec_5_5, m1_ssel_dec_4_4, m1_ssel_dec_3_3,
      m1_ssel_dec_2_2, m1_ssel_dec_1_1, m1_ssel_dec_0_0
    )
    m2_ssel_dec_0_0 <= (m2_adr_i[63] == lit(0, width: 1))
    m2_ssel_dec_1_1 <= (m2_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m2_ssel_dec_2_2 <= (m2_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m2_ssel_dec_3_3 <= (m2_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m2_ssel_dec_4_4 <= (m2_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m2_ssel_dec_5_5 <= (m2_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m2_ssel_dec_6_6 <= (m2_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m2_ssel_dec_7_7 <= (m2_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m2_ssel_dec <= cat(
      m2_ssel_dec_7_7, m2_ssel_dec_6_6, m2_ssel_dec_5_5, m2_ssel_dec_4_4, m2_ssel_dec_3_3,
      m2_ssel_dec_2_2, m2_ssel_dec_1_1, m2_ssel_dec_0_0
    )
    m3_ssel_dec_0_0 <= (m3_adr_i[63] == lit(0, width: 1))
    m3_ssel_dec_1_1 <= (m3_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m3_ssel_dec_2_2 <= (m3_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m3_ssel_dec_3_3 <= (m3_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m3_ssel_dec_4_4 <= (m3_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m3_ssel_dec_5_5 <= (m3_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m3_ssel_dec_6_6 <= (m3_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m3_ssel_dec_7_7 <= (m3_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m3_ssel_dec <= cat(
      m3_ssel_dec_7_7, m3_ssel_dec_6_6, m3_ssel_dec_5_5, m3_ssel_dec_4_4, m3_ssel_dec_3_3,
      m3_ssel_dec_2_2, m3_ssel_dec_1_1, m3_ssel_dec_0_0
    )
    m4_ssel_dec_0_0 <= (m4_adr_i[63] == lit(0, width: 1))
    m4_ssel_dec_1_1 <= (m4_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m4_ssel_dec_2_2 <= (m4_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m4_ssel_dec_3_3 <= (m4_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m4_ssel_dec_4_4 <= (m4_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m4_ssel_dec_5_5 <= (m4_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m4_ssel_dec_6_6 <= (m4_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m4_ssel_dec_7_7 <= (m4_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m4_ssel_dec <= cat(
      m4_ssel_dec_7_7, m4_ssel_dec_6_6, m4_ssel_dec_5_5, m4_ssel_dec_4_4, m4_ssel_dec_3_3,
      m4_ssel_dec_2_2, m4_ssel_dec_1_1, m4_ssel_dec_0_0
    )
    m5_ssel_dec_0_0 <= (m5_adr_i[63] == lit(0, width: 1))
    m5_ssel_dec_1_1 <= (m5_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m5_ssel_dec_2_2 <= (m5_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m5_ssel_dec_3_3 <= (m5_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m5_ssel_dec_4_4 <= (m5_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m5_ssel_dec_5_5 <= (m5_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m5_ssel_dec_6_6 <= (m5_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m5_ssel_dec_7_7 <= (m5_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m5_ssel_dec <= cat(
      m5_ssel_dec_7_7, m5_ssel_dec_6_6, m5_ssel_dec_5_5, m5_ssel_dec_4_4, m5_ssel_dec_3_3,
      m5_ssel_dec_2_2, m5_ssel_dec_1_1, m5_ssel_dec_0_0
    )
    m6_ssel_dec_0_0 <= (m6_adr_i[63] == lit(0, width: 1))
    m6_ssel_dec_1_1 <= (m6_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m6_ssel_dec_2_2 <= (m6_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m6_ssel_dec_3_3 <= (m6_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m6_ssel_dec_4_4 <= (m6_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m6_ssel_dec_5_5 <= (m6_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m6_ssel_dec_6_6 <= (m6_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m6_ssel_dec_7_7 <= (m6_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m6_ssel_dec <= cat(
      m6_ssel_dec_7_7, m6_ssel_dec_6_6, m6_ssel_dec_5_5, m6_ssel_dec_4_4, m6_ssel_dec_3_3,
      m6_ssel_dec_2_2, m6_ssel_dec_1_1, m6_ssel_dec_0_0
    )
    m7_ssel_dec_0_0 <= (m7_adr_i[63] == lit(0, width: 1))
    m7_ssel_dec_1_1 <= (m7_adr_i[63..23] == lit(0x1000001ffe0, width: 41))
    m7_ssel_dec_2_2 <= (m7_adr_i[63..8] == lit(0x800000fff0c2c1, width: 56))
    m7_ssel_dec_3_3 <= (m7_adr_i[63..4] == lit(0x800000fff0c2c00, width: 60))
    m7_ssel_dec_4_4 <= (m7_adr_i[63..27] == lit(0x1000001fff, width: 37))
    m7_ssel_dec_5_5 <= (m7_adr_i[63..4] == lit(0x400000f00000000, width: 60))
    m7_ssel_dec_6_6 <= (m7_adr_i[63..4] == lit(0x500000f00000000, width: 60))
    m7_ssel_dec_7_7 <= (m7_adr_i[63..4] == lit(0x600000f00000000, width: 60))
    m7_ssel_dec <= cat(
      m7_ssel_dec_7_7, m7_ssel_dec_6_6, m7_ssel_dec_5_5, m7_ssel_dec_4_4, m7_ssel_dec_3_3,
      m7_ssel_dec_2_2, m7_ssel_dec_1_1, m7_ssel_dec_0_0
    )
  end
end
