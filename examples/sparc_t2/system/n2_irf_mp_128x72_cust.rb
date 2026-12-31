# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_irf_mp_128x72_cust.v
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

# libs/n2sram/mp/n2_irf_mp_128x72_cust_l/n2_irf_mp_128x72_cust/rtl/n2_irf_mp_128x72_cust.v:35 (fixed configuration)
class N2IrfMp128x72Cust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_irf_mp_128x72_cust"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_array_wr_inhibit
  input :tcu_scan_en
  input :tcu_se_scancollar_in
  input :clken
  input :rd_tid, width: 2
  input :rd_addr_p0, width: 5
  input :rd_addr_p1, width: 5
  input :rd_addr_p2, width: 5
  input :rd_en_p0
  input :rd_en_p1
  input :rd_en_p2
  input :wr_en_p0
  input :wr_en_p1
  input :wr_tid_p0, width: 2
  input :wr_tid_p1, width: 2
  input :wr_addr_p0, width: 5
  input :wr_addr_p1, width: 5
  input :wr_data_p0, width: 72
  input :wr_data_p1, width: 72
  input :save_tid, width: 2
  input :save_local_addr, width: 3
  input :save_even_addr, width: 2
  input :save_odd_addr, width: 2
  input :save_even_en
  input :save_odd_en
  input :save_local_en
  input :restore_tid, width: 2
  input :restore_local_addr, width: 3
  input :restore_even_addr, width: 2
  input :restore_odd_addr, width: 2
  input :restore_even_en
  input :restore_odd_en
  input :restore_local_en
  input :save_global_en
  input :save_global_tid, width: 2
  input :save_global_addr, width: 2
  input :restore_global_en
  input :restore_global_tid, width: 2
  input :restore_global_addr, width: 2
  output :dout_p0, width: 72
  output :dout_p1, width: 72
  output :dout_p2, width: 72
  output :scan_out

  wire :siclk
  wire :soclk
  wire :l1clk_sci
  wire :i_wr_data_1st_p0_ff_scanin, width: 36
  wire :i_wr_data_1st_p0_ff_scanout, width: 36
  wire :wr_data_p0_ff, width: 72
  wire :i_wr_data_1st_p1_ff_scanin, width: 36
  wire :i_wr_data_1st_p1_ff_scanout, width: 36
  wire :wr_data_p1_ff, width: 72
  wire :i_rd_control_ff_scanin, width: 20
  wire :i_rd_control_ff_scanout, width: 20
  wire :l1clk_free
  wire :rd_en_p0_ff
  wire :rd_en_p1_ff
  wire :rd_en_p2_ff
  wire :rd_addr_p0_ff, width: 5
  wire :rd_addr_p1_ff, width: 5
  wire :rd_addr_p2_ff, width: 5
  wire :rd_tid_ff, width: 2
  wire :rd_control_l1_l_unused, width: 20
  wire :rd_control_ff_l_unused, width: 20
  wire :rd_control_ff_unused, width: 20
  wire :i_wr_control_ff_scanin, width: 16
  wire :i_wr_control_ff_scanout, width: 16
  wire :wr_addr_p1_ff, width: 5
  wire :wr_tid_p1_ff, width: 2
  wire :wr_en_p1_ff
  wire :wr_addr_p0_ff, width: 5
  wire :wr_tid_p0_ff, width: 2
  wire :wr_en_p0_ff
  wire :i_restore_ff_scanin, width: 17
  wire :i_restore_ff_scanout, width: 17
  wire :restore_even_addr_ff, width: 2
  wire :restore_local_addr_ff, width: 3
  wire :restore_odd_addr_ff, width: 2
  wire :restore_global_addr_ff, width: 2
  wire :restore_even_en_ff
  wire :restore_odd_en_ff
  wire :restore_local_en_ff
  wire :restore_global_en_ff
  wire :restore_tid_ff, width: 2
  wire :restore_global_tid_ff, width: 2
  wire :i_save_ff_scanin, width: 17
  wire :i_save_ff_scanout, width: 17
  wire :save_even_addr_ff, width: 2
  wire :save_local_addr_ff, width: 3
  wire :save_odd_addr_ff, width: 2
  wire :save_global_addr_ff, width: 2
  wire :save_even_en_ff
  wire :save_odd_en_ff
  wire :save_local_en_ff
  wire :save_global_en_ff
  wire :save_tid_ff, width: 2
  wire :save_global_tid_ff, width: 2
  wire :i_wr_data_2nd_p0_ff_scanin, width: 36
  wire :i_wr_data_2nd_p0_ff_scanout, width: 36
  wire :i_wr_data_2nd_p1_ff_scanin, width: 36
  wire :i_wr_data_2nd_p1_ff_scanout, width: 36
  wire :vss
  wire :vdd
  wire :clkgen_sci_stop
  wire :i_wr_data_1st_p0_ff_din, width: 36
  wire :i_wr_data_1st_p0_ff_dout, width: 36
  wire :i_wr_data_1st_p0_ff_scan_out, width: 36
  wire :i_wr_data_1st_p1_ff_din, width: 36
  wire :i_wr_data_1st_p1_ff_dout, width: 36
  wire :i_wr_data_1st_p1_ff_scan_out, width: 36
  wire :i_rd_control_ff_d, width: 20
  wire :i_rd_control_ff_mq, width: 20
  wire :i_rd_control_ff_mq_l, width: 20
  wire :i_rd_control_ff_scan_out, width: 20
  wire :i_rd_control_ff_q, width: 20
  wire :i_rd_control_ff_q_l, width: 20
  wire :i_wr_control_ff_din, width: 16
  wire :i_wr_control_ff_dout, width: 16
  wire :i_wr_control_ff_scan_out, width: 16
  wire :i_restore_ff_din, width: 17
  wire :i_restore_ff_dout, width: 17
  wire :i_restore_ff_scan_out, width: 17
  wire :i_save_ff_din, width: 17
  wire :i_save_ff_dout, width: 17
  wire :i_save_ff_scan_out, width: 17
  wire :i_wr_data_2nd_p0_ff_din, width: 36
  wire :i_wr_data_2nd_p0_ff_dout, width: 36
  wire :i_wr_data_2nd_p0_ff_scan_out, width: 36
  wire :i_wr_data_2nd_p1_ff_din, width: 36
  wire :i_wr_data_2nd_p1_ff_dout, width: 36
  wire :i_wr_data_2nd_p1_ff_scan_out, width: 36
  wire :clkgen_free_stop
  wire :irf_array_a_rd_data_p0, width: 72
  wire :irf_array_a_rd_data_p1, width: 72
  wire :irf_array_a_rd_data_p2, width: 72
  wire :i_wr_data_1st_p0_ff_scanin_1_1
  wire :i_wr_data_1st_p0_ff_scanin_2_2
  wire :i_wr_data_1st_p0_ff_scanin_3_3
  wire :i_wr_data_1st_p0_ff_scanin_4_4
  wire :i_wr_data_1st_p0_ff_scanin_5_5
  wire :i_wr_data_1st_p0_ff_scanin_6_6
  wire :i_wr_data_1st_p0_ff_scanin_7_7
  wire :i_wr_data_1st_p0_ff_scanin_8_8
  wire :i_wr_data_1st_p0_ff_scanin_9_9
  wire :i_wr_data_1st_p0_ff_scanin_10_10
  wire :i_wr_data_1st_p0_ff_scanin_11_11
  wire :i_wr_data_1st_p0_ff_scanin_12_12
  wire :i_wr_data_1st_p0_ff_scanin_13_13
  wire :i_wr_data_1st_p0_ff_scanin_14_14
  wire :i_wr_data_1st_p0_ff_scanin_15_15
  wire :i_wr_data_1st_p0_ff_scanin_16_16
  wire :i_wr_data_1st_p0_ff_scanin_17_17
  wire :i_wr_data_1st_p0_ff_scanin_18_18
  wire :i_wr_data_1st_p0_ff_scanin_19_19
  wire :i_wr_data_1st_p0_ff_scanin_20_20
  wire :i_wr_data_1st_p0_ff_scanin_21_21
  wire :i_wr_data_1st_p0_ff_scanin_22_22
  wire :i_wr_data_1st_p0_ff_scanin_23_23
  wire :i_wr_data_1st_p0_ff_scanin_24_24
  wire :i_wr_data_1st_p0_ff_scanin_25_25
  wire :i_wr_data_1st_p0_ff_scanin_26_26
  wire :i_wr_data_1st_p0_ff_scanin_27_27
  wire :i_wr_data_1st_p0_ff_scanin_28_28
  wire :i_wr_data_1st_p0_ff_scanin_29_29
  wire :i_wr_data_1st_p0_ff_scanin_30_30
  wire :i_wr_data_1st_p0_ff_scanin_31_31
  wire :i_wr_data_1st_p0_ff_scanin_32_32
  wire :i_wr_data_1st_p0_ff_scanin_33_33
  wire :i_wr_data_1st_p0_ff_scanin_34_34
  wire :i_wr_data_1st_p0_ff_scanin_35_35
  wire :i_wr_data_1st_p1_ff_scanin_0_0
  wire :i_wr_data_1st_p1_ff_scanin_1_1
  wire :i_wr_data_1st_p1_ff_scanin_2_2
  wire :i_wr_data_1st_p1_ff_scanin_3_3
  wire :i_wr_data_1st_p1_ff_scanin_4_4
  wire :i_wr_data_1st_p1_ff_scanin_5_5
  wire :i_wr_data_1st_p1_ff_scanin_6_6
  wire :i_wr_data_1st_p1_ff_scanin_7_7
  wire :i_wr_data_1st_p1_ff_scanin_8_8
  wire :i_wr_data_1st_p1_ff_scanin_9_9
  wire :i_wr_data_1st_p1_ff_scanin_10_10
  wire :i_wr_data_1st_p1_ff_scanin_11_11
  wire :i_wr_data_1st_p1_ff_scanin_12_12
  wire :i_wr_data_1st_p1_ff_scanin_13_13
  wire :i_wr_data_1st_p1_ff_scanin_14_14
  wire :i_wr_data_1st_p1_ff_scanin_15_15
  wire :i_wr_data_1st_p1_ff_scanin_16_16
  wire :i_wr_data_1st_p1_ff_scanin_17_17
  wire :i_wr_data_1st_p1_ff_scanin_18_18
  wire :i_wr_data_1st_p1_ff_scanin_19_19
  wire :i_wr_data_1st_p1_ff_scanin_20_20
  wire :i_wr_data_1st_p1_ff_scanin_21_21
  wire :i_wr_data_1st_p1_ff_scanin_22_22
  wire :i_wr_data_1st_p1_ff_scanin_23_23
  wire :i_wr_data_1st_p1_ff_scanin_24_24
  wire :i_wr_data_1st_p1_ff_scanin_25_25
  wire :i_wr_data_1st_p1_ff_scanin_26_26
  wire :i_wr_data_1st_p1_ff_scanin_27_27
  wire :i_wr_data_1st_p1_ff_scanin_28_28
  wire :i_wr_data_1st_p1_ff_scanin_29_29
  wire :i_wr_data_1st_p1_ff_scanin_30_30
  wire :i_wr_data_1st_p1_ff_scanin_31_31
  wire :i_wr_data_1st_p1_ff_scanin_32_32
  wire :i_wr_data_1st_p1_ff_scanin_33_33
  wire :i_wr_data_1st_p1_ff_scanin_34_34
  wire :i_wr_data_1st_p1_ff_scanin_35_35
  wire :i_rd_control_ff_scanin_0_0
  wire :i_rd_control_ff_scanin_1_1
  wire :i_rd_control_ff_scanin_2_2
  wire :i_rd_control_ff_scanin_3_3
  wire :i_rd_control_ff_scanin_4_4
  wire :i_rd_control_ff_scanin_5_5
  wire :i_rd_control_ff_scanin_6_6
  wire :i_rd_control_ff_scanin_7_7
  wire :i_rd_control_ff_scanin_8_8
  wire :i_rd_control_ff_scanin_9_9
  wire :i_rd_control_ff_scanin_10_10
  wire :i_rd_control_ff_scanin_11_11
  wire :i_rd_control_ff_scanin_12_12
  wire :i_rd_control_ff_scanin_13_13
  wire :i_rd_control_ff_scanin_14_14
  wire :i_rd_control_ff_scanin_15_15
  wire :i_rd_control_ff_scanin_16_16
  wire :i_rd_control_ff_scanin_17_17
  wire :i_rd_control_ff_scanin_18_18
  wire :i_rd_control_ff_scanin_19_19
  wire :i_wr_control_ff_scanin_0_0
  wire :i_wr_control_ff_scanin_1_1
  wire :i_wr_control_ff_scanin_2_2
  wire :i_wr_control_ff_scanin_3_3
  wire :i_wr_control_ff_scanin_4_4
  wire :i_wr_control_ff_scanin_5_5
  wire :i_wr_control_ff_scanin_6_6
  wire :i_wr_control_ff_scanin_7_7
  wire :i_wr_control_ff_scanin_8_8
  wire :i_wr_control_ff_scanin_9_9
  wire :i_wr_control_ff_scanin_10_10
  wire :i_wr_control_ff_scanin_11_11
  wire :i_wr_control_ff_scanin_12_12
  wire :i_wr_control_ff_scanin_13_13
  wire :i_wr_control_ff_scanin_14_14
  wire :i_wr_control_ff_scanin_15_15
  wire :i_restore_ff_scanin_0_0
  wire :i_restore_ff_scanin_1_1
  wire :i_restore_ff_scanin_2_2
  wire :i_restore_ff_scanin_3_3
  wire :i_restore_ff_scanin_4_4
  wire :i_restore_ff_scanin_5_5
  wire :i_restore_ff_scanin_6_6
  wire :i_restore_ff_scanin_7_7
  wire :i_restore_ff_scanin_8_8
  wire :i_restore_ff_scanin_9_9
  wire :i_restore_ff_scanin_10_10
  wire :i_restore_ff_scanin_11_11
  wire :i_restore_ff_scanin_12_12
  wire :i_restore_ff_scanin_13_13
  wire :i_restore_ff_scanin_14_14
  wire :i_restore_ff_scanin_15_15
  wire :i_restore_ff_scanin_16_16
  wire :i_save_ff_scanin_0_0
  wire :i_save_ff_scanin_1_1
  wire :i_save_ff_scanin_2_2
  wire :i_save_ff_scanin_3_3
  wire :i_save_ff_scanin_4_4
  wire :i_save_ff_scanin_5_5
  wire :i_save_ff_scanin_6_6
  wire :i_save_ff_scanin_7_7
  wire :i_save_ff_scanin_8_8
  wire :i_save_ff_scanin_9_9
  wire :i_save_ff_scanin_10_10
  wire :i_save_ff_scanin_11_11
  wire :i_save_ff_scanin_12_12
  wire :i_save_ff_scanin_13_13
  wire :i_save_ff_scanin_14_14
  wire :i_save_ff_scanin_15_15
  wire :i_save_ff_scanin_16_16
  wire :i_wr_data_2nd_p0_ff_scanin_0_0
  wire :i_wr_data_2nd_p0_ff_scanin_1_1
  wire :i_wr_data_2nd_p0_ff_scanin_2_2
  wire :i_wr_data_2nd_p0_ff_scanin_3_3
  wire :i_wr_data_2nd_p0_ff_scanin_4_4
  wire :i_wr_data_2nd_p0_ff_scanin_5_5
  wire :i_wr_data_2nd_p0_ff_scanin_6_6
  wire :i_wr_data_2nd_p0_ff_scanin_7_7
  wire :i_wr_data_2nd_p0_ff_scanin_8_8
  wire :i_wr_data_2nd_p0_ff_scanin_9_9
  wire :i_wr_data_2nd_p0_ff_scanin_10_10
  wire :i_wr_data_2nd_p0_ff_scanin_11_11
  wire :i_wr_data_2nd_p0_ff_scanin_12_12
  wire :i_wr_data_2nd_p0_ff_scanin_13_13
  wire :i_wr_data_2nd_p0_ff_scanin_14_14
  wire :i_wr_data_2nd_p0_ff_scanin_15_15
  wire :i_wr_data_2nd_p0_ff_scanin_16_16
  wire :i_wr_data_2nd_p0_ff_scanin_17_17
  wire :i_wr_data_2nd_p0_ff_scanin_18_18
  wire :i_wr_data_2nd_p0_ff_scanin_19_19
  wire :i_wr_data_2nd_p0_ff_scanin_20_20
  wire :i_wr_data_2nd_p0_ff_scanin_21_21
  wire :i_wr_data_2nd_p0_ff_scanin_22_22
  wire :i_wr_data_2nd_p0_ff_scanin_23_23
  wire :i_wr_data_2nd_p0_ff_scanin_24_24
  wire :i_wr_data_2nd_p0_ff_scanin_25_25
  wire :i_wr_data_2nd_p0_ff_scanin_26_26
  wire :i_wr_data_2nd_p0_ff_scanin_27_27
  wire :i_wr_data_2nd_p0_ff_scanin_28_28
  wire :i_wr_data_2nd_p0_ff_scanin_29_29
  wire :i_wr_data_2nd_p0_ff_scanin_30_30
  wire :i_wr_data_2nd_p0_ff_scanin_31_31
  wire :i_wr_data_2nd_p0_ff_scanin_32_32
  wire :i_wr_data_2nd_p0_ff_scanin_33_33
  wire :i_wr_data_2nd_p0_ff_scanin_34_34
  wire :i_wr_data_2nd_p0_ff_scanin_35_35
  wire :i_wr_data_2nd_p1_ff_scanin_0_0
  wire :i_wr_data_2nd_p1_ff_scanin_1_1
  wire :i_wr_data_2nd_p1_ff_scanin_2_2
  wire :i_wr_data_2nd_p1_ff_scanin_3_3
  wire :i_wr_data_2nd_p1_ff_scanin_4_4
  wire :i_wr_data_2nd_p1_ff_scanin_5_5
  wire :i_wr_data_2nd_p1_ff_scanin_6_6
  wire :i_wr_data_2nd_p1_ff_scanin_7_7
  wire :i_wr_data_2nd_p1_ff_scanin_8_8
  wire :i_wr_data_2nd_p1_ff_scanin_9_9
  wire :i_wr_data_2nd_p1_ff_scanin_10_10
  wire :i_wr_data_2nd_p1_ff_scanin_11_11
  wire :i_wr_data_2nd_p1_ff_scanin_12_12
  wire :i_wr_data_2nd_p1_ff_scanin_13_13
  wire :i_wr_data_2nd_p1_ff_scanin_14_14
  wire :i_wr_data_2nd_p1_ff_scanin_15_15
  wire :i_wr_data_2nd_p1_ff_scanin_16_16
  wire :i_wr_data_2nd_p1_ff_scanin_17_17
  wire :i_wr_data_2nd_p1_ff_scanin_18_18
  wire :i_wr_data_2nd_p1_ff_scanin_19_19
  wire :i_wr_data_2nd_p1_ff_scanin_20_20
  wire :i_wr_data_2nd_p1_ff_scanin_21_21
  wire :i_wr_data_2nd_p1_ff_scanin_22_22
  wire :i_wr_data_2nd_p1_ff_scanin_23_23
  wire :i_wr_data_2nd_p1_ff_scanin_24_24
  wire :i_wr_data_2nd_p1_ff_scanin_25_25
  wire :i_wr_data_2nd_p1_ff_scanin_26_26
  wire :i_wr_data_2nd_p1_ff_scanin_27_27
  wire :i_wr_data_2nd_p1_ff_scanin_28_28
  wire :i_wr_data_2nd_p1_ff_scanin_29_29
  wire :i_wr_data_2nd_p1_ff_scanin_30_30
  wire :i_wr_data_2nd_p1_ff_scanin_31_31
  wire :i_wr_data_2nd_p1_ff_scanin_32_32
  wire :i_wr_data_2nd_p1_ff_scanin_33_33
  wire :i_wr_data_2nd_p1_ff_scanin_34_34
  wire :i_wr_data_2nd_p1_ff_scanin_35_35

  instance :clkgen_sci, N2IrfMp128x72CustL1clkhdrCtlMacro
  port :l2clk => [:clkgen_sci, :l2clk]
  port :clken => [:clkgen_sci, :l1en]
  port :tcu_pce_ov => [:clkgen_sci, :pce_ov]
  port :clkgen_sci_stop => [:clkgen_sci, :stop]
  port :tcu_se_scancollar_in => [:clkgen_sci, :se]
  port [:clkgen_sci, :l1clk] => :l1clk_sci

  instance :i_wr_data_1st_p0_ff, N2IrfMp128x72CustMsffCtlMacroFs1Width36
  port :i_wr_data_1st_p0_ff_din => [:i_wr_data_1st_p0_ff, :din]
  port :l1clk_sci => [:i_wr_data_1st_p0_ff, :l1clk]
  port :i_wr_data_1st_p0_ff_scanin => [:i_wr_data_1st_p0_ff, :scan_in]
  port :siclk => [:i_wr_data_1st_p0_ff, :siclk]
  port :soclk => [:i_wr_data_1st_p0_ff, :soclk]
  port [:i_wr_data_1st_p0_ff, :dout] => :i_wr_data_1st_p0_ff_dout
  port [:i_wr_data_1st_p0_ff, :scan_out] => :i_wr_data_1st_p0_ff_scan_out

  instance :i_wr_data_1st_p1_ff, N2IrfMp128x72CustMsffCtlMacroFs1Width36
  port :i_wr_data_1st_p1_ff_din => [:i_wr_data_1st_p1_ff, :din]
  port :l1clk_sci => [:i_wr_data_1st_p1_ff, :l1clk]
  port :i_wr_data_1st_p1_ff_scanin => [:i_wr_data_1st_p1_ff, :scan_in]
  port :siclk => [:i_wr_data_1st_p1_ff, :siclk]
  port :soclk => [:i_wr_data_1st_p1_ff, :soclk]
  port [:i_wr_data_1st_p1_ff, :dout] => :i_wr_data_1st_p1_ff_dout
  port [:i_wr_data_1st_p1_ff, :scan_out] => :i_wr_data_1st_p1_ff_scan_out

  instance :i_rd_control_ff, N2IrfMp128x72CustSramMsffMoMacroFs1Width20
  port :i_rd_control_ff_d => [:i_rd_control_ff, :d]
  port :i_rd_control_ff_scanin => [:i_rd_control_ff, :scan_in]
  port :l1clk_sci => [:i_rd_control_ff, :l1clk]
  port :l1clk_free => [:i_rd_control_ff, :and_clk]
  port :siclk => [:i_rd_control_ff, :siclk]
  port :soclk => [:i_rd_control_ff, :soclk]
  port [:i_rd_control_ff, :mq] => :i_rd_control_ff_mq
  port [:i_rd_control_ff, :mq_l] => :i_rd_control_ff_mq_l
  port [:i_rd_control_ff, :scan_out] => :i_rd_control_ff_scan_out
  port [:i_rd_control_ff, :q] => :i_rd_control_ff_q
  port [:i_rd_control_ff, :q_l] => :i_rd_control_ff_q_l

  instance :i_wr_control_ff, N2IrfMp128x72CustMsffCtlMacroFs1Width16
  port :i_wr_control_ff_din => [:i_wr_control_ff, :din]
  port :l1clk_sci => [:i_wr_control_ff, :l1clk]
  port :i_wr_control_ff_scanin => [:i_wr_control_ff, :scan_in]
  port :siclk => [:i_wr_control_ff, :siclk]
  port :soclk => [:i_wr_control_ff, :soclk]
  port [:i_wr_control_ff, :dout] => :i_wr_control_ff_dout
  port [:i_wr_control_ff, :scan_out] => :i_wr_control_ff_scan_out

  instance :i_restore_ff, N2IrfMp128x72CustMsffCtlMacroFs1Width17
  port :i_restore_ff_din => [:i_restore_ff, :din]
  port :l1clk_sci => [:i_restore_ff, :l1clk]
  port :i_restore_ff_scanin => [:i_restore_ff, :scan_in]
  port :siclk => [:i_restore_ff, :siclk]
  port :soclk => [:i_restore_ff, :soclk]
  port [:i_restore_ff, :dout] => :i_restore_ff_dout
  port [:i_restore_ff, :scan_out] => :i_restore_ff_scan_out

  instance :i_save_ff, N2IrfMp128x72CustMsffCtlMacroFs1Width17
  port :i_save_ff_din => [:i_save_ff, :din]
  port :l1clk_sci => [:i_save_ff, :l1clk]
  port :i_save_ff_scanin => [:i_save_ff, :scan_in]
  port :siclk => [:i_save_ff, :siclk]
  port :soclk => [:i_save_ff, :soclk]
  port [:i_save_ff, :dout] => :i_save_ff_dout
  port [:i_save_ff, :scan_out] => :i_save_ff_scan_out

  instance :i_wr_data_2nd_p0_ff, N2IrfMp128x72CustMsffCtlMacroFs1Width36
  port :i_wr_data_2nd_p0_ff_din => [:i_wr_data_2nd_p0_ff, :din]
  port :l1clk_sci => [:i_wr_data_2nd_p0_ff, :l1clk]
  port :i_wr_data_2nd_p0_ff_scanin => [:i_wr_data_2nd_p0_ff, :scan_in]
  port :siclk => [:i_wr_data_2nd_p0_ff, :siclk]
  port :soclk => [:i_wr_data_2nd_p0_ff, :soclk]
  port [:i_wr_data_2nd_p0_ff, :dout] => :i_wr_data_2nd_p0_ff_dout
  port [:i_wr_data_2nd_p0_ff, :scan_out] => :i_wr_data_2nd_p0_ff_scan_out

  instance :i_wr_data_2nd_p1_ff, N2IrfMp128x72CustMsffCtlMacroFs1Width36
  port :i_wr_data_2nd_p1_ff_din => [:i_wr_data_2nd_p1_ff, :din]
  port :l1clk_sci => [:i_wr_data_2nd_p1_ff, :l1clk]
  port :i_wr_data_2nd_p1_ff_scanin => [:i_wr_data_2nd_p1_ff, :scan_in]
  port :siclk => [:i_wr_data_2nd_p1_ff, :siclk]
  port :soclk => [:i_wr_data_2nd_p1_ff, :soclk]
  port [:i_wr_data_2nd_p1_ff, :dout] => :i_wr_data_2nd_p1_ff_dout
  port [:i_wr_data_2nd_p1_ff, :scan_out] => :i_wr_data_2nd_p1_ff_scan_out

  instance :clkgen_free, N2IrfMp128x72CustL1clkhdrCtlMacro
  port :l2clk => [:clkgen_free, :l2clk]
  port :clken => [:clkgen_free, :l1en]
  port :tcu_pce_ov => [:clkgen_free, :pce_ov]
  port :clkgen_free_stop => [:clkgen_free, :stop]
  port :tcu_scan_en => [:clkgen_free, :se]
  port [:clkgen_free, :l1clk] => :l1clk_free

  instance :irf_array, ExuIrfArray
  port :l1clk_free => [:irf_array, :clk]
  port :tcu_array_wr_inhibit => [:irf_array, :tcu_array_wr_inhibit]
  port :rd_en_p0_ff => [:irf_array, :a_rd_en_p0]
  port :rd_en_p1_ff => [:irf_array, :a_rd_en_p1]
  port :rd_en_p2_ff => [:irf_array, :a_rd_en_p2]
  port :rd_tid_ff => [:irf_array, :a_rd_tid]
  port :rd_addr_p0_ff => [:irf_array, :a_rd_addr_p0]
  port :rd_addr_p1_ff => [:irf_array, :a_rd_addr_p1]
  port :rd_addr_p2_ff => [:irf_array, :a_rd_addr_p2]
  port :wr_en_p0_ff => [:irf_array, :a_wr_en_p0]
  port :wr_tid_p0_ff => [:irf_array, :a_wr_tid_p0]
  port :wr_addr_p0_ff => [:irf_array, :a_wr_addr_p0]
  port :wr_data_p0_ff => [:irf_array, :a_wr_data_p0]
  port :wr_en_p1_ff => [:irf_array, :a_wr_en_p1]
  port :wr_tid_p1_ff => [:irf_array, :a_wr_tid_p1]
  port :wr_addr_p1_ff => [:irf_array, :a_wr_addr_p1]
  port :wr_data_p1_ff => [:irf_array, :a_wr_data_p1]
  port :save_tid_ff => [:irf_array, :a_save_tid]
  port :save_global_tid_ff => [:irf_array, :a_save_global_tid]
  port :save_global_addr_ff => [:irf_array, :a_save_global_addr]
  port :save_even_addr_ff => [:irf_array, :a_save_even_addr]
  port :save_local_addr_ff => [:irf_array, :a_save_local_addr]
  port :save_odd_addr_ff => [:irf_array, :a_save_odd_addr]
  port :save_global_en_ff => [:irf_array, :a_save_global_en]
  port :save_even_en_ff => [:irf_array, :a_save_even_en]
  port :save_local_en_ff => [:irf_array, :a_save_local_en]
  port :save_odd_en_ff => [:irf_array, :a_save_odd_en]
  port :restore_tid_ff => [:irf_array, :a_restore_tid]
  port :restore_global_tid_ff => [:irf_array, :a_restore_global_tid]
  port :restore_global_addr_ff => [:irf_array, :a_restore_global_addr]
  port :restore_even_addr_ff => [:irf_array, :a_restore_even_addr]
  port :restore_odd_addr_ff => [:irf_array, :a_restore_odd_addr]
  port :restore_local_addr_ff => [:irf_array, :a_restore_local_addr]
  port :restore_global_en_ff => [:irf_array, :a_restore_global_en]
  port :restore_even_en_ff => [:irf_array, :a_restore_even_en]
  port :restore_local_en_ff => [:irf_array, :a_restore_local_en]
  port :restore_odd_en_ff => [:irf_array, :a_restore_odd_en]
  port [:irf_array, :a_rd_data_p0] => :irf_array_a_rd_data_p0
  port [:irf_array, :a_rd_data_p1] => :irf_array_a_rd_data_p1
  port [:irf_array, :a_rd_data_p2] => :irf_array_a_rd_data_p2

  behavior do
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    scan_out <= i_wr_data_2nd_p1_ff_scanout[35]
    clkgen_sci_stop <= lit(0, width: 1)
    i_wr_data_1st_p0_ff_din <= wr_data_p0[35..0]
    i_wr_data_1st_p0_ff_scanout <= i_wr_data_1st_p0_ff_scan_out
    i_wr_data_1st_p1_ff_din <= wr_data_p1[35..0]
    i_wr_data_1st_p1_ff_scanout <= i_wr_data_1st_p1_ff_scan_out
    i_rd_control_ff_d <= cat(rd_en_p0, rd_en_p1, rd_en_p2, rd_addr_p0, rd_addr_p1, rd_addr_p2, rd_tid)
    rd_tid_ff <= i_rd_control_ff_mq[1..0]
    rd_addr_p2_ff <= i_rd_control_ff_mq[6..2]
    rd_addr_p1_ff <= i_rd_control_ff_mq[11..7]
    rd_addr_p0_ff <= i_rd_control_ff_mq[16..12]
    rd_en_p2_ff <= i_rd_control_ff_mq[17]
    rd_en_p1_ff <= i_rd_control_ff_mq[18]
    rd_en_p0_ff <= i_rd_control_ff_mq[19]
    rd_control_l1_l_unused <= i_rd_control_ff_mq_l
    i_rd_control_ff_scanout <= i_rd_control_ff_scan_out
    rd_control_ff_unused <= i_rd_control_ff_q
    rd_control_ff_l_unused <= i_rd_control_ff_q_l
    i_wr_control_ff_din <= cat(wr_addr_p1, wr_tid_p1, wr_en_p1, wr_addr_p0, wr_tid_p0, wr_en_p0)
    wr_en_p0_ff <= i_wr_control_ff_dout[0]
    wr_tid_p0_ff <= i_wr_control_ff_dout[2..1]
    wr_addr_p0_ff <= i_wr_control_ff_dout[7..3]
    wr_en_p1_ff <= i_wr_control_ff_dout[8]
    wr_tid_p1_ff <= i_wr_control_ff_dout[10..9]
    wr_addr_p1_ff <= i_wr_control_ff_dout[15..11]
    i_wr_control_ff_scanout <= i_wr_control_ff_scan_out
    i_restore_ff_din <= cat(
      restore_even_addr, restore_local_addr, restore_odd_addr, restore_global_addr, restore_even_en,
      restore_odd_en, restore_local_en, restore_global_en, restore_tid, restore_global_tid
    )
    restore_global_tid_ff <= i_restore_ff_dout[1..0]
    restore_tid_ff <= i_restore_ff_dout[3..2]
    restore_global_en_ff <= i_restore_ff_dout[4]
    restore_local_en_ff <= i_restore_ff_dout[5]
    restore_odd_en_ff <= i_restore_ff_dout[6]
    restore_even_en_ff <= i_restore_ff_dout[7]
    restore_global_addr_ff <= i_restore_ff_dout[9..8]
    restore_odd_addr_ff <= i_restore_ff_dout[11..10]
    restore_local_addr_ff <= i_restore_ff_dout[14..12]
    restore_even_addr_ff <= i_restore_ff_dout[16..15]
    i_restore_ff_scanout <= i_restore_ff_scan_out
    i_save_ff_din <= cat(
      save_even_addr, save_local_addr, save_odd_addr, save_global_addr, save_even_en, save_odd_en,
      save_local_en, save_global_en, save_tid, save_global_tid
    )
    save_global_tid_ff <= i_save_ff_dout[1..0]
    save_tid_ff <= i_save_ff_dout[3..2]
    save_global_en_ff <= i_save_ff_dout[4]
    save_local_en_ff <= i_save_ff_dout[5]
    save_odd_en_ff <= i_save_ff_dout[6]
    save_even_en_ff <= i_save_ff_dout[7]
    save_global_addr_ff <= i_save_ff_dout[9..8]
    save_odd_addr_ff <= i_save_ff_dout[11..10]
    save_local_addr_ff <= i_save_ff_dout[14..12]
    save_even_addr_ff <= i_save_ff_dout[16..15]
    i_save_ff_scanout <= i_save_ff_scan_out
    i_wr_data_2nd_p0_ff_din <= wr_data_p0[71..36]
    i_wr_data_2nd_p0_ff_scanout <= i_wr_data_2nd_p0_ff_scan_out
    i_wr_data_2nd_p1_ff_din <= wr_data_p1[71..36]
    i_wr_data_2nd_p1_ff_scanout <= i_wr_data_2nd_p1_ff_scan_out
    clkgen_free_stop <= lit(0, width: 1)
    dout_p0 <= irf_array_a_rd_data_p0
    dout_p1 <= irf_array_a_rd_data_p1
    dout_p2 <= irf_array_a_rd_data_p2
    i_wr_data_1st_p0_ff_scanin_1_1 <= i_wr_data_1st_p1_ff_scanout[0]
    i_wr_data_1st_p0_ff_scanin_2_2 <= i_wr_data_1st_p1_ff_scanout[1]
    i_wr_data_1st_p0_ff_scanin_3_3 <= i_wr_data_1st_p1_ff_scanout[2]
    i_wr_data_1st_p0_ff_scanin_4_4 <= i_wr_data_1st_p1_ff_scanout[3]
    i_wr_data_1st_p0_ff_scanin_5_5 <= i_wr_data_1st_p1_ff_scanout[4]
    i_wr_data_1st_p0_ff_scanin_6_6 <= i_wr_data_1st_p1_ff_scanout[5]
    i_wr_data_1st_p0_ff_scanin_7_7 <= i_wr_data_1st_p1_ff_scanout[6]
    i_wr_data_1st_p0_ff_scanin_8_8 <= i_wr_data_1st_p1_ff_scanout[7]
    i_wr_data_1st_p0_ff_scanin_9_9 <= i_wr_data_1st_p1_ff_scanout[8]
    i_wr_data_1st_p0_ff_scanin_10_10 <= i_wr_data_1st_p1_ff_scanout[9]
    i_wr_data_1st_p0_ff_scanin_11_11 <= i_wr_data_1st_p1_ff_scanout[10]
    i_wr_data_1st_p0_ff_scanin_12_12 <= i_wr_data_1st_p1_ff_scanout[11]
    i_wr_data_1st_p0_ff_scanin_13_13 <= i_wr_data_1st_p1_ff_scanout[12]
    i_wr_data_1st_p0_ff_scanin_14_14 <= i_wr_data_1st_p1_ff_scanout[13]
    i_wr_data_1st_p0_ff_scanin_15_15 <= i_wr_data_1st_p1_ff_scanout[14]
    i_wr_data_1st_p0_ff_scanin_16_16 <= i_wr_data_1st_p1_ff_scanout[15]
    i_wr_data_1st_p0_ff_scanin_17_17 <= i_wr_data_1st_p1_ff_scanout[16]
    i_wr_data_1st_p0_ff_scanin_18_18 <= i_wr_data_1st_p1_ff_scanout[17]
    i_wr_data_1st_p0_ff_scanin_19_19 <= i_wr_data_1st_p1_ff_scanout[18]
    i_wr_data_1st_p0_ff_scanin_20_20 <= i_wr_data_1st_p1_ff_scanout[19]
    i_wr_data_1st_p0_ff_scanin_21_21 <= i_wr_data_1st_p1_ff_scanout[20]
    i_wr_data_1st_p0_ff_scanin_22_22 <= i_wr_data_1st_p1_ff_scanout[21]
    i_wr_data_1st_p0_ff_scanin_23_23 <= i_wr_data_1st_p1_ff_scanout[22]
    i_wr_data_1st_p0_ff_scanin_24_24 <= i_wr_data_1st_p1_ff_scanout[23]
    i_wr_data_1st_p0_ff_scanin_25_25 <= i_wr_data_1st_p1_ff_scanout[24]
    i_wr_data_1st_p0_ff_scanin_26_26 <= i_wr_data_1st_p1_ff_scanout[25]
    i_wr_data_1st_p0_ff_scanin_27_27 <= i_wr_data_1st_p1_ff_scanout[26]
    i_wr_data_1st_p0_ff_scanin_28_28 <= i_wr_data_1st_p1_ff_scanout[27]
    i_wr_data_1st_p0_ff_scanin_29_29 <= i_wr_data_1st_p1_ff_scanout[28]
    i_wr_data_1st_p0_ff_scanin_30_30 <= i_wr_data_1st_p1_ff_scanout[29]
    i_wr_data_1st_p0_ff_scanin_31_31 <= i_wr_data_1st_p1_ff_scanout[30]
    i_wr_data_1st_p0_ff_scanin_32_32 <= i_wr_data_1st_p1_ff_scanout[31]
    i_wr_data_1st_p0_ff_scanin_33_33 <= i_wr_data_1st_p1_ff_scanout[32]
    i_wr_data_1st_p0_ff_scanin_34_34 <= i_wr_data_1st_p1_ff_scanout[33]
    i_wr_data_1st_p0_ff_scanin_35_35 <= i_wr_data_1st_p1_ff_scanout[34]
    i_wr_data_1st_p0_ff_scanin <= cat(
      i_wr_data_1st_p0_ff_scanin_35_35, i_wr_data_1st_p0_ff_scanin_34_34,
      i_wr_data_1st_p0_ff_scanin_33_33, i_wr_data_1st_p0_ff_scanin_32_32,
      i_wr_data_1st_p0_ff_scanin_31_31, i_wr_data_1st_p0_ff_scanin_30_30,
      i_wr_data_1st_p0_ff_scanin_29_29, i_wr_data_1st_p0_ff_scanin_28_28,
      i_wr_data_1st_p0_ff_scanin_27_27, i_wr_data_1st_p0_ff_scanin_26_26,
      i_wr_data_1st_p0_ff_scanin_25_25, i_wr_data_1st_p0_ff_scanin_24_24,
      i_wr_data_1st_p0_ff_scanin_23_23, i_wr_data_1st_p0_ff_scanin_22_22,
      i_wr_data_1st_p0_ff_scanin_21_21, i_wr_data_1st_p0_ff_scanin_20_20,
      i_wr_data_1st_p0_ff_scanin_19_19, i_wr_data_1st_p0_ff_scanin_18_18,
      i_wr_data_1st_p0_ff_scanin_17_17, i_wr_data_1st_p0_ff_scanin_16_16,
      i_wr_data_1st_p0_ff_scanin_15_15, i_wr_data_1st_p0_ff_scanin_14_14,
      i_wr_data_1st_p0_ff_scanin_13_13, i_wr_data_1st_p0_ff_scanin_12_12,
      i_wr_data_1st_p0_ff_scanin_11_11, i_wr_data_1st_p0_ff_scanin_10_10,
      i_wr_data_1st_p0_ff_scanin_9_9, i_wr_data_1st_p0_ff_scanin_8_8, i_wr_data_1st_p0_ff_scanin_7_7,
      i_wr_data_1st_p0_ff_scanin_6_6, i_wr_data_1st_p0_ff_scanin_5_5, i_wr_data_1st_p0_ff_scanin_4_4,
      i_wr_data_1st_p0_ff_scanin_3_3, i_wr_data_1st_p0_ff_scanin_2_2, i_wr_data_1st_p0_ff_scanin_1_1,
      scan_in
    )
    i_wr_data_1st_p1_ff_scanin_0_0 <= i_wr_data_1st_p0_ff_scanout[0]
    i_wr_data_1st_p1_ff_scanin_1_1 <= i_wr_data_1st_p0_ff_scanout[1]
    i_wr_data_1st_p1_ff_scanin_2_2 <= i_wr_data_1st_p0_ff_scanout[2]
    i_wr_data_1st_p1_ff_scanin_3_3 <= i_wr_data_1st_p0_ff_scanout[3]
    i_wr_data_1st_p1_ff_scanin_4_4 <= i_wr_data_1st_p0_ff_scanout[4]
    i_wr_data_1st_p1_ff_scanin_5_5 <= i_wr_data_1st_p0_ff_scanout[5]
    i_wr_data_1st_p1_ff_scanin_6_6 <= i_wr_data_1st_p0_ff_scanout[6]
    i_wr_data_1st_p1_ff_scanin_7_7 <= i_wr_data_1st_p0_ff_scanout[7]
    i_wr_data_1st_p1_ff_scanin_8_8 <= i_wr_data_1st_p0_ff_scanout[8]
    i_wr_data_1st_p1_ff_scanin_9_9 <= i_wr_data_1st_p0_ff_scanout[9]
    i_wr_data_1st_p1_ff_scanin_10_10 <= i_wr_data_1st_p0_ff_scanout[10]
    i_wr_data_1st_p1_ff_scanin_11_11 <= i_wr_data_1st_p0_ff_scanout[11]
    i_wr_data_1st_p1_ff_scanin_12_12 <= i_wr_data_1st_p0_ff_scanout[12]
    i_wr_data_1st_p1_ff_scanin_13_13 <= i_wr_data_1st_p0_ff_scanout[13]
    i_wr_data_1st_p1_ff_scanin_14_14 <= i_wr_data_1st_p0_ff_scanout[14]
    i_wr_data_1st_p1_ff_scanin_15_15 <= i_wr_data_1st_p0_ff_scanout[15]
    i_wr_data_1st_p1_ff_scanin_16_16 <= i_wr_data_1st_p0_ff_scanout[16]
    i_wr_data_1st_p1_ff_scanin_17_17 <= i_wr_data_1st_p0_ff_scanout[17]
    i_wr_data_1st_p1_ff_scanin_18_18 <= i_wr_data_1st_p0_ff_scanout[18]
    i_wr_data_1st_p1_ff_scanin_19_19 <= i_wr_data_1st_p0_ff_scanout[19]
    i_wr_data_1st_p1_ff_scanin_20_20 <= i_wr_data_1st_p0_ff_scanout[20]
    i_wr_data_1st_p1_ff_scanin_21_21 <= i_wr_data_1st_p0_ff_scanout[21]
    i_wr_data_1st_p1_ff_scanin_22_22 <= i_wr_data_1st_p0_ff_scanout[22]
    i_wr_data_1st_p1_ff_scanin_23_23 <= i_wr_data_1st_p0_ff_scanout[23]
    i_wr_data_1st_p1_ff_scanin_24_24 <= i_wr_data_1st_p0_ff_scanout[24]
    i_wr_data_1st_p1_ff_scanin_25_25 <= i_wr_data_1st_p0_ff_scanout[25]
    i_wr_data_1st_p1_ff_scanin_26_26 <= i_wr_data_1st_p0_ff_scanout[26]
    i_wr_data_1st_p1_ff_scanin_27_27 <= i_wr_data_1st_p0_ff_scanout[27]
    i_wr_data_1st_p1_ff_scanin_28_28 <= i_wr_data_1st_p0_ff_scanout[28]
    i_wr_data_1st_p1_ff_scanin_29_29 <= i_wr_data_1st_p0_ff_scanout[29]
    i_wr_data_1st_p1_ff_scanin_30_30 <= i_wr_data_1st_p0_ff_scanout[30]
    i_wr_data_1st_p1_ff_scanin_31_31 <= i_wr_data_1st_p0_ff_scanout[31]
    i_wr_data_1st_p1_ff_scanin_32_32 <= i_wr_data_1st_p0_ff_scanout[32]
    i_wr_data_1st_p1_ff_scanin_33_33 <= i_wr_data_1st_p0_ff_scanout[33]
    i_wr_data_1st_p1_ff_scanin_34_34 <= i_wr_data_1st_p0_ff_scanout[34]
    i_wr_data_1st_p1_ff_scanin_35_35 <= i_wr_data_1st_p0_ff_scanout[35]
    i_wr_data_1st_p1_ff_scanin <= cat(
      i_wr_data_1st_p1_ff_scanin_35_35, i_wr_data_1st_p1_ff_scanin_34_34,
      i_wr_data_1st_p1_ff_scanin_33_33, i_wr_data_1st_p1_ff_scanin_32_32,
      i_wr_data_1st_p1_ff_scanin_31_31, i_wr_data_1st_p1_ff_scanin_30_30,
      i_wr_data_1st_p1_ff_scanin_29_29, i_wr_data_1st_p1_ff_scanin_28_28,
      i_wr_data_1st_p1_ff_scanin_27_27, i_wr_data_1st_p1_ff_scanin_26_26,
      i_wr_data_1st_p1_ff_scanin_25_25, i_wr_data_1st_p1_ff_scanin_24_24,
      i_wr_data_1st_p1_ff_scanin_23_23, i_wr_data_1st_p1_ff_scanin_22_22,
      i_wr_data_1st_p1_ff_scanin_21_21, i_wr_data_1st_p1_ff_scanin_20_20,
      i_wr_data_1st_p1_ff_scanin_19_19, i_wr_data_1st_p1_ff_scanin_18_18,
      i_wr_data_1st_p1_ff_scanin_17_17, i_wr_data_1st_p1_ff_scanin_16_16,
      i_wr_data_1st_p1_ff_scanin_15_15, i_wr_data_1st_p1_ff_scanin_14_14,
      i_wr_data_1st_p1_ff_scanin_13_13, i_wr_data_1st_p1_ff_scanin_12_12,
      i_wr_data_1st_p1_ff_scanin_11_11, i_wr_data_1st_p1_ff_scanin_10_10,
      i_wr_data_1st_p1_ff_scanin_9_9, i_wr_data_1st_p1_ff_scanin_8_8, i_wr_data_1st_p1_ff_scanin_7_7,
      i_wr_data_1st_p1_ff_scanin_6_6, i_wr_data_1st_p1_ff_scanin_5_5, i_wr_data_1st_p1_ff_scanin_4_4,
      i_wr_data_1st_p1_ff_scanin_3_3, i_wr_data_1st_p1_ff_scanin_2_2, i_wr_data_1st_p1_ff_scanin_1_1,
      i_wr_data_1st_p1_ff_scanin_0_0
    )
    i_rd_control_ff_scanin_0_0 <= i_rd_control_ff_scanout[1]
    i_rd_control_ff_scanin_1_1 <= i_wr_data_1st_p1_ff_scanout[35]
    i_rd_control_ff_scanin_2_2 <= i_rd_control_ff_scanout[3]
    i_rd_control_ff_scanin_3_3 <= i_rd_control_ff_scanout[4]
    i_rd_control_ff_scanin_4_4 <= i_rd_control_ff_scanout[5]
    i_rd_control_ff_scanin_5_5 <= i_rd_control_ff_scanout[6]
    i_rd_control_ff_scanin_6_6 <= i_rd_control_ff_scanout[0]
    i_rd_control_ff_scanin_7_7 <= i_rd_control_ff_scanout[17]
    i_rd_control_ff_scanin_8_8 <= i_rd_control_ff_scanout[7]
    i_rd_control_ff_scanin_9_9 <= i_rd_control_ff_scanout[8]
    i_rd_control_ff_scanin_10_10 <= i_rd_control_ff_scanout[9]
    i_rd_control_ff_scanin_11_11 <= i_rd_control_ff_scanout[10]
    i_rd_control_ff_scanin_12_12 <= i_rd_control_ff_scanout[18]
    i_rd_control_ff_scanin_13_13 <= i_rd_control_ff_scanout[12]
    i_rd_control_ff_scanin_14_14 <= i_rd_control_ff_scanout[13]
    i_rd_control_ff_scanin_15_15 <= i_rd_control_ff_scanout[14]
    i_rd_control_ff_scanin_16_16 <= i_rd_control_ff_scanout[15]
    i_rd_control_ff_scanin_17_17 <= i_rd_control_ff_scanout[2]
    i_rd_control_ff_scanin_18_18 <= i_rd_control_ff_scanout[11]
    i_rd_control_ff_scanin_19_19 <= i_rd_control_ff_scanout[16]
    i_rd_control_ff_scanin <= cat(
      i_rd_control_ff_scanin_19_19, i_rd_control_ff_scanin_18_18, i_rd_control_ff_scanin_17_17,
      i_rd_control_ff_scanin_16_16, i_rd_control_ff_scanin_15_15, i_rd_control_ff_scanin_14_14,
      i_rd_control_ff_scanin_13_13, i_rd_control_ff_scanin_12_12, i_rd_control_ff_scanin_11_11,
      i_rd_control_ff_scanin_10_10, i_rd_control_ff_scanin_9_9, i_rd_control_ff_scanin_8_8,
      i_rd_control_ff_scanin_7_7, i_rd_control_ff_scanin_6_6, i_rd_control_ff_scanin_5_5,
      i_rd_control_ff_scanin_4_4, i_rd_control_ff_scanin_3_3, i_rd_control_ff_scanin_2_2,
      i_rd_control_ff_scanin_1_1, i_rd_control_ff_scanin_0_0
    )
    i_wr_control_ff_scanin_0_0 <= i_rd_control_ff_scanout[19]
    i_wr_control_ff_scanin_1_1 <= i_wr_control_ff_scanout[0]
    i_wr_control_ff_scanin_2_2 <= i_wr_control_ff_scanout[1]
    i_wr_control_ff_scanin_3_3 <= i_wr_control_ff_scanout[10]
    i_wr_control_ff_scanin_4_4 <= i_wr_control_ff_scanout[3]
    i_wr_control_ff_scanin_5_5 <= i_wr_control_ff_scanout[4]
    i_wr_control_ff_scanin_6_6 <= i_wr_control_ff_scanout[5]
    i_wr_control_ff_scanin_7_7 <= i_wr_control_ff_scanout[6]
    i_wr_control_ff_scanin_8_8 <= i_wr_control_ff_scanout[2]
    i_wr_control_ff_scanin_9_9 <= i_wr_control_ff_scanout[8]
    i_wr_control_ff_scanin_10_10 <= i_wr_control_ff_scanout[9]
    i_wr_control_ff_scanin_11_11 <= i_wr_control_ff_scanout[7]
    i_wr_control_ff_scanin_12_12 <= i_wr_control_ff_scanout[11]
    i_wr_control_ff_scanin_13_13 <= i_wr_control_ff_scanout[12]
    i_wr_control_ff_scanin_14_14 <= i_wr_control_ff_scanout[13]
    i_wr_control_ff_scanin_15_15 <= i_wr_control_ff_scanout[14]
    i_wr_control_ff_scanin <= cat(
      i_wr_control_ff_scanin_15_15, i_wr_control_ff_scanin_14_14, i_wr_control_ff_scanin_13_13,
      i_wr_control_ff_scanin_12_12, i_wr_control_ff_scanin_11_11, i_wr_control_ff_scanin_10_10,
      i_wr_control_ff_scanin_9_9, i_wr_control_ff_scanin_8_8, i_wr_control_ff_scanin_7_7,
      i_wr_control_ff_scanin_6_6, i_wr_control_ff_scanin_5_5, i_wr_control_ff_scanin_4_4,
      i_wr_control_ff_scanin_3_3, i_wr_control_ff_scanin_2_2, i_wr_control_ff_scanin_1_1,
      i_wr_control_ff_scanin_0_0
    )
    i_restore_ff_scanin_0_0 <= i_restore_ff_scanout[1]
    i_restore_ff_scanin_1_1 <= i_wr_control_ff_scanout[15]
    i_restore_ff_scanin_2_2 <= i_restore_ff_scanout[0]
    i_restore_ff_scanin_3_3 <= i_restore_ff_scanout[2]
    i_restore_ff_scanin_4_4 <= i_restore_ff_scanout[3]
    i_restore_ff_scanin_5_5 <= i_restore_ff_scanout[6]
    i_restore_ff_scanin_6_6 <= i_restore_ff_scanout[4]
    i_restore_ff_scanin_7_7 <= i_restore_ff_scanout[8]
    i_restore_ff_scanin_8_8 <= i_restore_ff_scanout[9]
    i_restore_ff_scanin_9_9 <= i_restore_ff_scanout[10]
    i_restore_ff_scanin_10_10 <= i_restore_ff_scanout[11]
    i_restore_ff_scanin_11_11 <= i_restore_ff_scanout[5]
    i_restore_ff_scanin_12_12 <= i_restore_ff_scanout[7]
    i_restore_ff_scanin_13_13 <= i_restore_ff_scanout[12]
    i_restore_ff_scanin_14_14 <= i_restore_ff_scanout[13]
    i_restore_ff_scanin_15_15 <= i_restore_ff_scanout[14]
    i_restore_ff_scanin_16_16 <= i_restore_ff_scanout[15]
    i_restore_ff_scanin <= cat(
      i_restore_ff_scanin_16_16, i_restore_ff_scanin_15_15, i_restore_ff_scanin_14_14,
      i_restore_ff_scanin_13_13, i_restore_ff_scanin_12_12, i_restore_ff_scanin_11_11,
      i_restore_ff_scanin_10_10, i_restore_ff_scanin_9_9, i_restore_ff_scanin_8_8,
      i_restore_ff_scanin_7_7, i_restore_ff_scanin_6_6, i_restore_ff_scanin_5_5,
      i_restore_ff_scanin_4_4, i_restore_ff_scanin_3_3, i_restore_ff_scanin_2_2,
      i_restore_ff_scanin_1_1, i_restore_ff_scanin_0_0
    )
    i_save_ff_scanin_0_0 <= i_save_ff_scanout[1]
    i_save_ff_scanin_1_1 <= i_restore_ff_scanout[16]
    i_save_ff_scanin_2_2 <= i_save_ff_scanout[0]
    i_save_ff_scanin_3_3 <= i_save_ff_scanout[2]
    i_save_ff_scanin_4_4 <= i_save_ff_scanout[3]
    i_save_ff_scanin_5_5 <= i_save_ff_scanout[6]
    i_save_ff_scanin_6_6 <= i_save_ff_scanout[4]
    i_save_ff_scanin_7_7 <= i_save_ff_scanout[8]
    i_save_ff_scanin_8_8 <= i_save_ff_scanout[9]
    i_save_ff_scanin_9_9 <= i_save_ff_scanout[10]
    i_save_ff_scanin_10_10 <= i_save_ff_scanout[11]
    i_save_ff_scanin_11_11 <= i_save_ff_scanout[5]
    i_save_ff_scanin_12_12 <= i_save_ff_scanout[7]
    i_save_ff_scanin_13_13 <= i_save_ff_scanout[12]
    i_save_ff_scanin_14_14 <= i_save_ff_scanout[13]
    i_save_ff_scanin_15_15 <= i_save_ff_scanout[14]
    i_save_ff_scanin_16_16 <= i_save_ff_scanout[15]
    i_save_ff_scanin <= cat(
      i_save_ff_scanin_16_16, i_save_ff_scanin_15_15, i_save_ff_scanin_14_14, i_save_ff_scanin_13_13,
      i_save_ff_scanin_12_12, i_save_ff_scanin_11_11, i_save_ff_scanin_10_10, i_save_ff_scanin_9_9,
      i_save_ff_scanin_8_8, i_save_ff_scanin_7_7, i_save_ff_scanin_6_6, i_save_ff_scanin_5_5,
      i_save_ff_scanin_4_4, i_save_ff_scanin_3_3, i_save_ff_scanin_2_2, i_save_ff_scanin_1_1,
      i_save_ff_scanin_0_0
    )
    i_wr_data_2nd_p0_ff_scanin_0_0 <= i_save_ff_scanout[16]
    i_wr_data_2nd_p0_ff_scanin_1_1 <= i_wr_data_2nd_p1_ff_scanout[0]
    i_wr_data_2nd_p0_ff_scanin_2_2 <= i_wr_data_2nd_p1_ff_scanout[1]
    i_wr_data_2nd_p0_ff_scanin_3_3 <= i_wr_data_2nd_p1_ff_scanout[2]
    i_wr_data_2nd_p0_ff_scanin_4_4 <= i_wr_data_2nd_p1_ff_scanout[3]
    i_wr_data_2nd_p0_ff_scanin_5_5 <= i_wr_data_2nd_p1_ff_scanout[4]
    i_wr_data_2nd_p0_ff_scanin_6_6 <= i_wr_data_2nd_p1_ff_scanout[5]
    i_wr_data_2nd_p0_ff_scanin_7_7 <= i_wr_data_2nd_p1_ff_scanout[6]
    i_wr_data_2nd_p0_ff_scanin_8_8 <= i_wr_data_2nd_p1_ff_scanout[7]
    i_wr_data_2nd_p0_ff_scanin_9_9 <= i_wr_data_2nd_p1_ff_scanout[8]
    i_wr_data_2nd_p0_ff_scanin_10_10 <= i_wr_data_2nd_p1_ff_scanout[9]
    i_wr_data_2nd_p0_ff_scanin_11_11 <= i_wr_data_2nd_p1_ff_scanout[10]
    i_wr_data_2nd_p0_ff_scanin_12_12 <= i_wr_data_2nd_p1_ff_scanout[11]
    i_wr_data_2nd_p0_ff_scanin_13_13 <= i_wr_data_2nd_p1_ff_scanout[12]
    i_wr_data_2nd_p0_ff_scanin_14_14 <= i_wr_data_2nd_p1_ff_scanout[13]
    i_wr_data_2nd_p0_ff_scanin_15_15 <= i_wr_data_2nd_p1_ff_scanout[14]
    i_wr_data_2nd_p0_ff_scanin_16_16 <= i_wr_data_2nd_p1_ff_scanout[15]
    i_wr_data_2nd_p0_ff_scanin_17_17 <= i_wr_data_2nd_p1_ff_scanout[16]
    i_wr_data_2nd_p0_ff_scanin_18_18 <= i_wr_data_2nd_p1_ff_scanout[17]
    i_wr_data_2nd_p0_ff_scanin_19_19 <= i_wr_data_2nd_p1_ff_scanout[18]
    i_wr_data_2nd_p0_ff_scanin_20_20 <= i_wr_data_2nd_p1_ff_scanout[19]
    i_wr_data_2nd_p0_ff_scanin_21_21 <= i_wr_data_2nd_p1_ff_scanout[20]
    i_wr_data_2nd_p0_ff_scanin_22_22 <= i_wr_data_2nd_p1_ff_scanout[21]
    i_wr_data_2nd_p0_ff_scanin_23_23 <= i_wr_data_2nd_p1_ff_scanout[22]
    i_wr_data_2nd_p0_ff_scanin_24_24 <= i_wr_data_2nd_p1_ff_scanout[23]
    i_wr_data_2nd_p0_ff_scanin_25_25 <= i_wr_data_2nd_p1_ff_scanout[24]
    i_wr_data_2nd_p0_ff_scanin_26_26 <= i_wr_data_2nd_p1_ff_scanout[25]
    i_wr_data_2nd_p0_ff_scanin_27_27 <= i_wr_data_2nd_p1_ff_scanout[26]
    i_wr_data_2nd_p0_ff_scanin_28_28 <= i_wr_data_2nd_p1_ff_scanout[27]
    i_wr_data_2nd_p0_ff_scanin_29_29 <= i_wr_data_2nd_p1_ff_scanout[28]
    i_wr_data_2nd_p0_ff_scanin_30_30 <= i_wr_data_2nd_p1_ff_scanout[29]
    i_wr_data_2nd_p0_ff_scanin_31_31 <= i_wr_data_2nd_p1_ff_scanout[30]
    i_wr_data_2nd_p0_ff_scanin_32_32 <= i_wr_data_2nd_p1_ff_scanout[31]
    i_wr_data_2nd_p0_ff_scanin_33_33 <= i_wr_data_2nd_p1_ff_scanout[32]
    i_wr_data_2nd_p0_ff_scanin_34_34 <= i_wr_data_2nd_p1_ff_scanout[33]
    i_wr_data_2nd_p0_ff_scanin_35_35 <= i_wr_data_2nd_p1_ff_scanout[34]
    i_wr_data_2nd_p0_ff_scanin <= cat(
      i_wr_data_2nd_p0_ff_scanin_35_35, i_wr_data_2nd_p0_ff_scanin_34_34,
      i_wr_data_2nd_p0_ff_scanin_33_33, i_wr_data_2nd_p0_ff_scanin_32_32,
      i_wr_data_2nd_p0_ff_scanin_31_31, i_wr_data_2nd_p0_ff_scanin_30_30,
      i_wr_data_2nd_p0_ff_scanin_29_29, i_wr_data_2nd_p0_ff_scanin_28_28,
      i_wr_data_2nd_p0_ff_scanin_27_27, i_wr_data_2nd_p0_ff_scanin_26_26,
      i_wr_data_2nd_p0_ff_scanin_25_25, i_wr_data_2nd_p0_ff_scanin_24_24,
      i_wr_data_2nd_p0_ff_scanin_23_23, i_wr_data_2nd_p0_ff_scanin_22_22,
      i_wr_data_2nd_p0_ff_scanin_21_21, i_wr_data_2nd_p0_ff_scanin_20_20,
      i_wr_data_2nd_p0_ff_scanin_19_19, i_wr_data_2nd_p0_ff_scanin_18_18,
      i_wr_data_2nd_p0_ff_scanin_17_17, i_wr_data_2nd_p0_ff_scanin_16_16,
      i_wr_data_2nd_p0_ff_scanin_15_15, i_wr_data_2nd_p0_ff_scanin_14_14,
      i_wr_data_2nd_p0_ff_scanin_13_13, i_wr_data_2nd_p0_ff_scanin_12_12,
      i_wr_data_2nd_p0_ff_scanin_11_11, i_wr_data_2nd_p0_ff_scanin_10_10,
      i_wr_data_2nd_p0_ff_scanin_9_9, i_wr_data_2nd_p0_ff_scanin_8_8, i_wr_data_2nd_p0_ff_scanin_7_7,
      i_wr_data_2nd_p0_ff_scanin_6_6, i_wr_data_2nd_p0_ff_scanin_5_5, i_wr_data_2nd_p0_ff_scanin_4_4,
      i_wr_data_2nd_p0_ff_scanin_3_3, i_wr_data_2nd_p0_ff_scanin_2_2, i_wr_data_2nd_p0_ff_scanin_1_1,
      i_wr_data_2nd_p0_ff_scanin_0_0
    )
    i_wr_data_2nd_p1_ff_scanin_0_0 <= i_wr_data_2nd_p0_ff_scanout[0]
    i_wr_data_2nd_p1_ff_scanin_1_1 <= i_wr_data_2nd_p0_ff_scanout[1]
    i_wr_data_2nd_p1_ff_scanin_2_2 <= i_wr_data_2nd_p0_ff_scanout[2]
    i_wr_data_2nd_p1_ff_scanin_3_3 <= i_wr_data_2nd_p0_ff_scanout[3]
    i_wr_data_2nd_p1_ff_scanin_4_4 <= i_wr_data_2nd_p0_ff_scanout[4]
    i_wr_data_2nd_p1_ff_scanin_5_5 <= i_wr_data_2nd_p0_ff_scanout[5]
    i_wr_data_2nd_p1_ff_scanin_6_6 <= i_wr_data_2nd_p0_ff_scanout[6]
    i_wr_data_2nd_p1_ff_scanin_7_7 <= i_wr_data_2nd_p0_ff_scanout[7]
    i_wr_data_2nd_p1_ff_scanin_8_8 <= i_wr_data_2nd_p0_ff_scanout[8]
    i_wr_data_2nd_p1_ff_scanin_9_9 <= i_wr_data_2nd_p0_ff_scanout[9]
    i_wr_data_2nd_p1_ff_scanin_10_10 <= i_wr_data_2nd_p0_ff_scanout[10]
    i_wr_data_2nd_p1_ff_scanin_11_11 <= i_wr_data_2nd_p0_ff_scanout[11]
    i_wr_data_2nd_p1_ff_scanin_12_12 <= i_wr_data_2nd_p0_ff_scanout[12]
    i_wr_data_2nd_p1_ff_scanin_13_13 <= i_wr_data_2nd_p0_ff_scanout[13]
    i_wr_data_2nd_p1_ff_scanin_14_14 <= i_wr_data_2nd_p0_ff_scanout[14]
    i_wr_data_2nd_p1_ff_scanin_15_15 <= i_wr_data_2nd_p0_ff_scanout[15]
    i_wr_data_2nd_p1_ff_scanin_16_16 <= i_wr_data_2nd_p0_ff_scanout[16]
    i_wr_data_2nd_p1_ff_scanin_17_17 <= i_wr_data_2nd_p0_ff_scanout[17]
    i_wr_data_2nd_p1_ff_scanin_18_18 <= i_wr_data_2nd_p0_ff_scanout[18]
    i_wr_data_2nd_p1_ff_scanin_19_19 <= i_wr_data_2nd_p0_ff_scanout[19]
    i_wr_data_2nd_p1_ff_scanin_20_20 <= i_wr_data_2nd_p0_ff_scanout[20]
    i_wr_data_2nd_p1_ff_scanin_21_21 <= i_wr_data_2nd_p0_ff_scanout[21]
    i_wr_data_2nd_p1_ff_scanin_22_22 <= i_wr_data_2nd_p0_ff_scanout[22]
    i_wr_data_2nd_p1_ff_scanin_23_23 <= i_wr_data_2nd_p0_ff_scanout[23]
    i_wr_data_2nd_p1_ff_scanin_24_24 <= i_wr_data_2nd_p0_ff_scanout[24]
    i_wr_data_2nd_p1_ff_scanin_25_25 <= i_wr_data_2nd_p0_ff_scanout[25]
    i_wr_data_2nd_p1_ff_scanin_26_26 <= i_wr_data_2nd_p0_ff_scanout[26]
    i_wr_data_2nd_p1_ff_scanin_27_27 <= i_wr_data_2nd_p0_ff_scanout[27]
    i_wr_data_2nd_p1_ff_scanin_28_28 <= i_wr_data_2nd_p0_ff_scanout[28]
    i_wr_data_2nd_p1_ff_scanin_29_29 <= i_wr_data_2nd_p0_ff_scanout[29]
    i_wr_data_2nd_p1_ff_scanin_30_30 <= i_wr_data_2nd_p0_ff_scanout[30]
    i_wr_data_2nd_p1_ff_scanin_31_31 <= i_wr_data_2nd_p0_ff_scanout[31]
    i_wr_data_2nd_p1_ff_scanin_32_32 <= i_wr_data_2nd_p0_ff_scanout[32]
    i_wr_data_2nd_p1_ff_scanin_33_33 <= i_wr_data_2nd_p0_ff_scanout[33]
    i_wr_data_2nd_p1_ff_scanin_34_34 <= i_wr_data_2nd_p0_ff_scanout[34]
    i_wr_data_2nd_p1_ff_scanin_35_35 <= i_wr_data_2nd_p0_ff_scanout[35]
    i_wr_data_2nd_p1_ff_scanin <= cat(
      i_wr_data_2nd_p1_ff_scanin_35_35, i_wr_data_2nd_p1_ff_scanin_34_34,
      i_wr_data_2nd_p1_ff_scanin_33_33, i_wr_data_2nd_p1_ff_scanin_32_32,
      i_wr_data_2nd_p1_ff_scanin_31_31, i_wr_data_2nd_p1_ff_scanin_30_30,
      i_wr_data_2nd_p1_ff_scanin_29_29, i_wr_data_2nd_p1_ff_scanin_28_28,
      i_wr_data_2nd_p1_ff_scanin_27_27, i_wr_data_2nd_p1_ff_scanin_26_26,
      i_wr_data_2nd_p1_ff_scanin_25_25, i_wr_data_2nd_p1_ff_scanin_24_24,
      i_wr_data_2nd_p1_ff_scanin_23_23, i_wr_data_2nd_p1_ff_scanin_22_22,
      i_wr_data_2nd_p1_ff_scanin_21_21, i_wr_data_2nd_p1_ff_scanin_20_20,
      i_wr_data_2nd_p1_ff_scanin_19_19, i_wr_data_2nd_p1_ff_scanin_18_18,
      i_wr_data_2nd_p1_ff_scanin_17_17, i_wr_data_2nd_p1_ff_scanin_16_16,
      i_wr_data_2nd_p1_ff_scanin_15_15, i_wr_data_2nd_p1_ff_scanin_14_14,
      i_wr_data_2nd_p1_ff_scanin_13_13, i_wr_data_2nd_p1_ff_scanin_12_12,
      i_wr_data_2nd_p1_ff_scanin_11_11, i_wr_data_2nd_p1_ff_scanin_10_10,
      i_wr_data_2nd_p1_ff_scanin_9_9, i_wr_data_2nd_p1_ff_scanin_8_8, i_wr_data_2nd_p1_ff_scanin_7_7,
      i_wr_data_2nd_p1_ff_scanin_6_6, i_wr_data_2nd_p1_ff_scanin_5_5, i_wr_data_2nd_p1_ff_scanin_4_4,
      i_wr_data_2nd_p1_ff_scanin_3_3, i_wr_data_2nd_p1_ff_scanin_2_2, i_wr_data_2nd_p1_ff_scanin_1_1,
      i_wr_data_2nd_p1_ff_scanin_0_0
    )
    wr_data_p0_ff <= cat(i_wr_data_2nd_p0_ff_dout, i_wr_data_1st_p0_ff_dout)
    wr_data_p1_ff <= cat(i_wr_data_2nd_p1_ff_dout, i_wr_data_1st_p1_ff_dout)
  end
end
