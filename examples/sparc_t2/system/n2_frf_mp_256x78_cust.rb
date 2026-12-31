# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_frf_mp_256x78_cust.v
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

# libs/n2sram/mp/n2_frf_mp_256x78_cust_l/n2_frf_mp_256x78_cust/rtl/n2_frf_mp_256x78_cust.v:35 (fixed configuration)
class N2FrfMp256x78Cust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_frf_mp_256x78_cust"
  end

  output :frf_r1_data, width: 64
  output :frf_r1_ecc, width: 14
  output :frf_r2_data, width: 64
  output :frf_r2_ecc, width: 14
  input :l2clk
  input :scan_in
  input :pce
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_array_wr_inhibit
  input :tcu_scan_en
  input :tcu_se_scancollar_in
  input :main_clken
  output :scan_out
  input :r_tid, width: 3
  input :r1_valid
  input :r1_addr, width: 5
  input :r2_valid
  input :r2_addr, width: 5
  input :w1_tid, width: 3
  input :w1_valid, width: 2
  input :w1_addr, width: 5
  input :w2_tid, width: 3
  input :w2_valid, width: 2
  input :w2_addr, width: 5
  input :w1_data, width: 64
  input :w1_ecc, width: 14
  input :w2_data, width: 64
  input :w2_ecc, width: 14

  wire :siclk
  wire :soclk
  wire :l1clk
  wire :l1clk_main
  wire :w1_ecc_synd_fb_to_fw_scanin, width: 14
  wire :w1_ecc_synd_fb_to_fw_scanout, width: 14
  wire :w1_ecc_fw, width: 14
  wire :w2_ecc_synd_fb_to_fw_scanin, width: 14
  wire :w2_ecc_synd_fb_to_fw_scanout, width: 14
  wire :w2_ecc_fw, width: 14
  wire :frf_read_ctl_in2ph2_scanin, width: 15
  wire :frf_read_ctl_in2ph2_scanout, width: 15
  wire :r1_addr_ph2, width: 5
  wire :r2_addr_ph2, width: 5
  wire :r1_valid_ph2
  wire :r2_valid_ph2
  wire :r_tid_ph2, width: 3
  wire :fw_w2data_scanin, width: 64
  wire :fw_w2data_scanout, width: 64
  wire :w2_data_fw, width: 64
  wire :fw_w1data_scanin, width: 64
  wire :fw_w1data_scanout, width: 64
  wire :w1_data_fw, width: 64
  wire :frf_write_input_ctl_in2fb_scanin, width: 20
  wire :frf_write_input_ctl_in2fb_scanout, width: 20
  wire :w1_tid_fw, width: 3
  wire :w1_valid_fw, width: 2
  wire :w1_addr_fw, width: 5
  wire :w2_tid_fw, width: 3
  wire :w2_valid_fw, width: 2
  wire :w2_addr_fw, width: 5
  wire :l1clk_free
  wire :vss
  wire :vdd
  wire :clkgen_stop
  wire :clkgen_main_stop
  wire :w1_ecc_synd_fb_to_fw_dout, width: 14
  wire :w1_ecc_synd_fb_to_fw_scan_out, width: 14
  wire :w2_ecc_synd_fb_to_fw_dout, width: 14
  wire :w2_ecc_synd_fb_to_fw_scan_out, width: 14
  wire :frf_read_ctl_in2ph2_din, width: 15
  wire :frf_read_ctl_in2ph2_dout, width: 15
  wire :frf_read_ctl_in2ph2_scan_out, width: 15
  wire :fw_w2data_dout, width: 64
  wire :fw_w2data_scan_out, width: 64
  wire :fw_w1data_dout, width: 64
  wire :fw_w1data_scan_out, width: 64
  wire :frf_write_input_ctl_in2fb_din, width: 20
  wire :frf_write_input_ctl_in2fb_dout, width: 20
  wire :frf_write_input_ctl_in2fb_scan_out, width: 20
  wire :clkgen_free_stop
  wire :frf_array_o_r1_addr, width: 8
  wire :frf_array_o_r2_addr, width: 8
  wire :frf_array_o_w1_valid
  wire :frf_array_o_w1_addr, width: 8
  wire :frf_array_o_w2_valid
  wire :frf_array_o_w2_addr, width: 8
  wire :frf_array_o_w1_data, width: 39
  wire :frf_array_o_w2_data, width: 39
  wire :frf_array_o_r1_data, width: 39
  wire :frf_array_o_r2_data, width: 39
  wire :frf_array_e_r1_addr, width: 8
  wire :frf_array_e_r2_addr, width: 8
  wire :frf_array_e_w1_valid
  wire :frf_array_e_w1_addr, width: 8
  wire :frf_array_e_w2_valid
  wire :frf_array_e_w2_addr, width: 8
  wire :frf_array_e_w1_data, width: 39
  wire :frf_array_e_w2_data, width: 39
  wire :frf_array_e_r1_data, width: 39
  wire :frf_array_e_r2_data, width: 39
  wire :w1_ecc_synd_fb_to_fw_scanin_0_0
  wire :w1_ecc_synd_fb_to_fw_scanin_1_1
  wire :w1_ecc_synd_fb_to_fw_scanin_2_2
  wire :w1_ecc_synd_fb_to_fw_scanin_3_3
  wire :w1_ecc_synd_fb_to_fw_scanin_4_4
  wire :w1_ecc_synd_fb_to_fw_scanin_5_5
  wire :w1_ecc_synd_fb_to_fw_scanin_6_6
  wire :w1_ecc_synd_fb_to_fw_scanin_7_7
  wire :w1_ecc_synd_fb_to_fw_scanin_8_8
  wire :w1_ecc_synd_fb_to_fw_scanin_9_9
  wire :w1_ecc_synd_fb_to_fw_scanin_10_10
  wire :w1_ecc_synd_fb_to_fw_scanin_11_11
  wire :w1_ecc_synd_fb_to_fw_scanin_12_12
  wire :fw_w1data_scanin_0_0
  wire :fw_w1data_scanin_1_1
  wire :fw_w1data_scanin_2_2
  wire :fw_w1data_scanin_3_3
  wire :fw_w1data_scanin_4_4
  wire :fw_w1data_scanin_5_5
  wire :fw_w1data_scanin_6_6
  wire :fw_w1data_scanin_7_7
  wire :fw_w1data_scanin_8_8
  wire :fw_w1data_scanin_9_9
  wire :fw_w1data_scanin_10_10
  wire :fw_w1data_scanin_11_11
  wire :fw_w1data_scanin_12_12
  wire :fw_w1data_scanin_13_13
  wire :fw_w1data_scanin_14_14
  wire :fw_w1data_scanin_15_15
  wire :fw_w1data_scanin_16_16
  wire :fw_w1data_scanin_17_17
  wire :fw_w1data_scanin_18_18
  wire :fw_w1data_scanin_19_19
  wire :fw_w1data_scanin_20_20
  wire :fw_w1data_scanin_21_21
  wire :fw_w1data_scanin_22_22
  wire :fw_w1data_scanin_23_23
  wire :fw_w1data_scanin_24_24
  wire :fw_w1data_scanin_25_25
  wire :fw_w1data_scanin_26_26
  wire :fw_w1data_scanin_27_27
  wire :fw_w1data_scanin_28_28
  wire :fw_w1data_scanin_29_29
  wire :fw_w1data_scanin_30_30
  wire :fw_w1data_scanin_31_31
  wire :fw_w1data_scanin_32_32
  wire :fw_w1data_scanin_33_33
  wire :fw_w1data_scanin_34_34
  wire :fw_w1data_scanin_35_35
  wire :fw_w1data_scanin_36_36
  wire :fw_w1data_scanin_37_37
  wire :fw_w1data_scanin_38_38
  wire :fw_w1data_scanin_39_39
  wire :fw_w1data_scanin_40_40
  wire :fw_w1data_scanin_41_41
  wire :fw_w1data_scanin_42_42
  wire :fw_w1data_scanin_43_43
  wire :fw_w1data_scanin_44_44
  wire :fw_w1data_scanin_45_45
  wire :fw_w1data_scanin_46_46
  wire :fw_w1data_scanin_47_47
  wire :fw_w1data_scanin_48_48
  wire :fw_w1data_scanin_49_49
  wire :fw_w1data_scanin_50_50
  wire :fw_w1data_scanin_51_51
  wire :fw_w1data_scanin_52_52
  wire :fw_w1data_scanin_53_53
  wire :fw_w1data_scanin_54_54
  wire :fw_w1data_scanin_55_55
  wire :fw_w1data_scanin_56_56
  wire :fw_w1data_scanin_57_57
  wire :fw_w1data_scanin_58_58
  wire :fw_w1data_scanin_59_59
  wire :fw_w1data_scanin_60_60
  wire :fw_w1data_scanin_61_61
  wire :fw_w1data_scanin_62_62
  wire :fw_w1data_scanin_63_63
  wire :frf_write_input_ctl_in2fb_scanin_0_0
  wire :frf_write_input_ctl_in2fb_scanin_1_1
  wire :frf_write_input_ctl_in2fb_scanin_2_2
  wire :frf_write_input_ctl_in2fb_scanin_3_3
  wire :frf_write_input_ctl_in2fb_scanin_4_4
  wire :frf_write_input_ctl_in2fb_scanin_5_5
  wire :frf_write_input_ctl_in2fb_scanin_6_6
  wire :frf_write_input_ctl_in2fb_scanin_7_7
  wire :frf_write_input_ctl_in2fb_scanin_8_8
  wire :frf_write_input_ctl_in2fb_scanin_9_9
  wire :frf_write_input_ctl_in2fb_scanin_10_10
  wire :frf_write_input_ctl_in2fb_scanin_11_11
  wire :frf_write_input_ctl_in2fb_scanin_12_12
  wire :frf_write_input_ctl_in2fb_scanin_13_13
  wire :frf_write_input_ctl_in2fb_scanin_14_14
  wire :frf_write_input_ctl_in2fb_scanin_15_15
  wire :frf_write_input_ctl_in2fb_scanin_16_16
  wire :frf_write_input_ctl_in2fb_scanin_17_17
  wire :frf_write_input_ctl_in2fb_scanin_18_18
  wire :frf_write_input_ctl_in2fb_scanin_19_19
  wire :frf_read_ctl_in2ph2_scanin_0_0
  wire :frf_read_ctl_in2ph2_scanin_1_1
  wire :frf_read_ctl_in2ph2_scanin_2_2
  wire :frf_read_ctl_in2ph2_scanin_3_3
  wire :frf_read_ctl_in2ph2_scanin_4_4
  wire :frf_read_ctl_in2ph2_scanin_5_5
  wire :frf_read_ctl_in2ph2_scanin_6_6
  wire :frf_read_ctl_in2ph2_scanin_7_7
  wire :frf_read_ctl_in2ph2_scanin_8_8
  wire :frf_read_ctl_in2ph2_scanin_9_9
  wire :frf_read_ctl_in2ph2_scanin_10_10
  wire :frf_read_ctl_in2ph2_scanin_11_11
  wire :frf_read_ctl_in2ph2_scanin_12_12
  wire :frf_read_ctl_in2ph2_scanin_13_13
  wire :frf_read_ctl_in2ph2_scanin_14_14
  wire :fw_w2data_scanin_0_0
  wire :fw_w2data_scanin_1_1
  wire :fw_w2data_scanin_2_2
  wire :fw_w2data_scanin_3_3
  wire :fw_w2data_scanin_4_4
  wire :fw_w2data_scanin_5_5
  wire :fw_w2data_scanin_6_6
  wire :fw_w2data_scanin_7_7
  wire :fw_w2data_scanin_8_8
  wire :fw_w2data_scanin_9_9
  wire :fw_w2data_scanin_10_10
  wire :fw_w2data_scanin_11_11
  wire :fw_w2data_scanin_12_12
  wire :fw_w2data_scanin_13_13
  wire :fw_w2data_scanin_14_14
  wire :fw_w2data_scanin_15_15
  wire :fw_w2data_scanin_16_16
  wire :fw_w2data_scanin_17_17
  wire :fw_w2data_scanin_18_18
  wire :fw_w2data_scanin_19_19
  wire :fw_w2data_scanin_20_20
  wire :fw_w2data_scanin_21_21
  wire :fw_w2data_scanin_22_22
  wire :fw_w2data_scanin_23_23
  wire :fw_w2data_scanin_24_24
  wire :fw_w2data_scanin_25_25
  wire :fw_w2data_scanin_26_26
  wire :fw_w2data_scanin_27_27
  wire :fw_w2data_scanin_28_28
  wire :fw_w2data_scanin_29_29
  wire :fw_w2data_scanin_30_30
  wire :fw_w2data_scanin_31_31
  wire :fw_w2data_scanin_32_32
  wire :fw_w2data_scanin_33_33
  wire :fw_w2data_scanin_34_34
  wire :fw_w2data_scanin_35_35
  wire :fw_w2data_scanin_36_36
  wire :fw_w2data_scanin_37_37
  wire :fw_w2data_scanin_38_38
  wire :fw_w2data_scanin_39_39
  wire :fw_w2data_scanin_40_40
  wire :fw_w2data_scanin_41_41
  wire :fw_w2data_scanin_42_42
  wire :fw_w2data_scanin_43_43
  wire :fw_w2data_scanin_44_44
  wire :fw_w2data_scanin_45_45
  wire :fw_w2data_scanin_46_46
  wire :fw_w2data_scanin_47_47
  wire :fw_w2data_scanin_48_48
  wire :fw_w2data_scanin_49_49
  wire :fw_w2data_scanin_50_50
  wire :fw_w2data_scanin_51_51
  wire :fw_w2data_scanin_52_52
  wire :fw_w2data_scanin_53_53
  wire :fw_w2data_scanin_54_54
  wire :fw_w2data_scanin_55_55
  wire :fw_w2data_scanin_56_56
  wire :fw_w2data_scanin_57_57
  wire :fw_w2data_scanin_58_58
  wire :fw_w2data_scanin_59_59
  wire :fw_w2data_scanin_60_60
  wire :fw_w2data_scanin_61_61
  wire :fw_w2data_scanin_62_62
  wire :fw_w2data_scanin_63_63
  wire :w2_ecc_synd_fb_to_fw_scanin_0_0
  wire :w2_ecc_synd_fb_to_fw_scanin_1_1
  wire :w2_ecc_synd_fb_to_fw_scanin_2_2
  wire :w2_ecc_synd_fb_to_fw_scanin_3_3
  wire :w2_ecc_synd_fb_to_fw_scanin_4_4
  wire :w2_ecc_synd_fb_to_fw_scanin_5_5
  wire :w2_ecc_synd_fb_to_fw_scanin_6_6
  wire :w2_ecc_synd_fb_to_fw_scanin_7_7
  wire :w2_ecc_synd_fb_to_fw_scanin_8_8
  wire :w2_ecc_synd_fb_to_fw_scanin_9_9
  wire :w2_ecc_synd_fb_to_fw_scanin_10_10
  wire :w2_ecc_synd_fb_to_fw_scanin_11_11
  wire :w2_ecc_synd_fb_to_fw_scanin_12_12
  wire :w2_ecc_synd_fb_to_fw_scanin_13_13
  wire :frf_r1_data_31_0, width: 32
  wire :frf_r1_data_63_32, width: 32
  wire :frf_r1_ecc_6_0, width: 7
  wire :frf_r1_ecc_13_7, width: 7
  wire :frf_r2_data_31_0, width: 32
  wire :frf_r2_data_63_32, width: 32
  wire :frf_r2_ecc_6_0, width: 7
  wire :frf_r2_ecc_13_7, width: 7

  instance :clkgen, N2FrfMp256x78CustL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :pce => [:clkgen, :l1en]
  port :tcu_pce_ov => [:clkgen, :pce_ov]
  port :clkgen_stop => [:clkgen, :stop]
  port :tcu_se_scancollar_in => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :clkgen_main, N2FrfMp256x78CustL1clkhdrCtlMacro
  port :l2clk => [:clkgen_main, :l2clk]
  port :main_clken => [:clkgen_main, :l1en]
  port :tcu_pce_ov => [:clkgen_main, :pce_ov]
  port :clkgen_main_stop => [:clkgen_main, :stop]
  port :tcu_se_scancollar_in => [:clkgen_main, :se]
  port [:clkgen_main, :l1clk] => :l1clk_main

  instance :w1_ecc_synd_fb_to_fw, N2FrfMp256x78CustMsffCtlMacroFs1Width14
  port :w1_ecc => [:w1_ecc_synd_fb_to_fw, :din]
  port :l1clk_main => [:w1_ecc_synd_fb_to_fw, :l1clk]
  port :w1_ecc_synd_fb_to_fw_scanin => [:w1_ecc_synd_fb_to_fw, :scan_in]
  port :siclk => [:w1_ecc_synd_fb_to_fw, :siclk]
  port :soclk => [:w1_ecc_synd_fb_to_fw, :soclk]
  port [:w1_ecc_synd_fb_to_fw, :dout] => :w1_ecc_synd_fb_to_fw_dout
  port [:w1_ecc_synd_fb_to_fw, :scan_out] => :w1_ecc_synd_fb_to_fw_scan_out

  instance :w2_ecc_synd_fb_to_fw, N2FrfMp256x78CustMsffCtlMacroFs1Scanreverse1Width14
  port :w2_ecc => [:w2_ecc_synd_fb_to_fw, :din]
  port :l1clk_main => [:w2_ecc_synd_fb_to_fw, :l1clk]
  port :w2_ecc_synd_fb_to_fw_scanin => [:w2_ecc_synd_fb_to_fw, :scan_in]
  port :siclk => [:w2_ecc_synd_fb_to_fw, :siclk]
  port :soclk => [:w2_ecc_synd_fb_to_fw, :soclk]
  port [:w2_ecc_synd_fb_to_fw, :dout] => :w2_ecc_synd_fb_to_fw_dout
  port [:w2_ecc_synd_fb_to_fw, :scan_out] => :w2_ecc_synd_fb_to_fw_scan_out

  instance :frf_read_ctl_in2ph2, N2FrfMp256x78CustMsffCtlMacroFs1Width15
  port :frf_read_ctl_in2ph2_din => [:frf_read_ctl_in2ph2, :din]
  port :l1clk => [:frf_read_ctl_in2ph2, :l1clk]
  port :frf_read_ctl_in2ph2_scanin => [:frf_read_ctl_in2ph2, :scan_in]
  port :siclk => [:frf_read_ctl_in2ph2, :siclk]
  port :soclk => [:frf_read_ctl_in2ph2, :soclk]
  port [:frf_read_ctl_in2ph2, :dout] => :frf_read_ctl_in2ph2_dout
  port [:frf_read_ctl_in2ph2, :scan_out] => :frf_read_ctl_in2ph2_scan_out

  instance :fw_w2data, N2FrfMp256x78CustMsffCtlMacroFs1Scanreverse1Width64
  port :w2_data => [:fw_w2data, :din]
  port :l1clk_main => [:fw_w2data, :l1clk]
  port :fw_w2data_scanin => [:fw_w2data, :scan_in]
  port :siclk => [:fw_w2data, :siclk]
  port :soclk => [:fw_w2data, :soclk]
  port [:fw_w2data, :dout] => :fw_w2data_dout
  port [:fw_w2data, :scan_out] => :fw_w2data_scan_out

  instance :fw_w1data, N2FrfMp256x78CustMsffCtlMacroFs1Width64
  port :w1_data => [:fw_w1data, :din]
  port :l1clk_main => [:fw_w1data, :l1clk]
  port :fw_w1data_scanin => [:fw_w1data, :scan_in]
  port :siclk => [:fw_w1data, :siclk]
  port :soclk => [:fw_w1data, :soclk]
  port [:fw_w1data, :dout] => :fw_w1data_dout
  port [:fw_w1data, :scan_out] => :fw_w1data_scan_out

  instance :frf_write_input_ctl_in2fb, N2FrfMp256x78CustMsffCtlMacroFs1Width20
  port :frf_write_input_ctl_in2fb_din => [:frf_write_input_ctl_in2fb, :din]
  port :l1clk_main => [:frf_write_input_ctl_in2fb, :l1clk]
  port :frf_write_input_ctl_in2fb_scanin => [:frf_write_input_ctl_in2fb, :scan_in]
  port :siclk => [:frf_write_input_ctl_in2fb, :siclk]
  port :soclk => [:frf_write_input_ctl_in2fb, :soclk]
  port [:frf_write_input_ctl_in2fb, :dout] => :frf_write_input_ctl_in2fb_dout
  port [:frf_write_input_ctl_in2fb, :scan_out] => :frf_write_input_ctl_in2fb_scan_out

  instance :clkgen_free, N2FrfMp256x78CustL1clkhdrCtlMacro
  port :l2clk => [:clkgen_free, :l2clk]
  port :pce => [:clkgen_free, :l1en]
  port :tcu_pce_ov => [:clkgen_free, :pce_ov]
  port :clkgen_free_stop => [:clkgen_free, :stop]
  port :tcu_scan_en => [:clkgen_free, :se]
  port [:clkgen_free, :l1clk] => :l1clk_free

  instance :frf_array_o, FguFrfArray
  port :l1clk_free => [:frf_array_o, :clk]
  port :tcu_array_wr_inhibit => [:frf_array_o, :tcu_array_wr_inhibit]
  port :r1_valid_ph2 => [:frf_array_o, :r1_valid]
  port :frf_array_o_r1_addr => [:frf_array_o, :r1_addr]
  port :r2_valid_ph2 => [:frf_array_o, :r2_valid]
  port :frf_array_o_r2_addr => [:frf_array_o, :r2_addr]
  port :frf_array_o_w1_valid => [:frf_array_o, :w1_valid]
  port :frf_array_o_w1_addr => [:frf_array_o, :w1_addr]
  port :frf_array_o_w2_valid => [:frf_array_o, :w2_valid]
  port :frf_array_o_w2_addr => [:frf_array_o, :w2_addr]
  port :frf_array_o_w1_data => [:frf_array_o, :w1_data]
  port :frf_array_o_w2_data => [:frf_array_o, :w2_data]
  port [:frf_array_o, :r1_data] => :frf_array_o_r1_data
  port [:frf_array_o, :r2_data] => :frf_array_o_r2_data

  instance :frf_array_e, FguFrfArray
  port :l1clk_free => [:frf_array_e, :clk]
  port :tcu_array_wr_inhibit => [:frf_array_e, :tcu_array_wr_inhibit]
  port :r1_valid_ph2 => [:frf_array_e, :r1_valid]
  port :frf_array_e_r1_addr => [:frf_array_e, :r1_addr]
  port :r2_valid_ph2 => [:frf_array_e, :r2_valid]
  port :frf_array_e_r2_addr => [:frf_array_e, :r2_addr]
  port :frf_array_e_w1_valid => [:frf_array_e, :w1_valid]
  port :frf_array_e_w1_addr => [:frf_array_e, :w1_addr]
  port :frf_array_e_w2_valid => [:frf_array_e, :w2_valid]
  port :frf_array_e_w2_addr => [:frf_array_e, :w2_addr]
  port :frf_array_e_w1_data => [:frf_array_e, :w1_data]
  port :frf_array_e_w2_data => [:frf_array_e, :w2_data]
  port [:frf_array_e, :r1_data] => :frf_array_e_r1_data
  port [:frf_array_e, :r2_data] => :frf_array_e_r2_data

  behavior do
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    scan_out <= w2_ecc_synd_fb_to_fw_scanout[13]
    clkgen_stop <= lit(0, width: 1)
    clkgen_main_stop <= lit(0, width: 1)
    w1_ecc_fw <= w1_ecc_synd_fb_to_fw_dout
    w1_ecc_synd_fb_to_fw_scanout <= w1_ecc_synd_fb_to_fw_scan_out
    w2_ecc_fw <= w2_ecc_synd_fb_to_fw_dout
    w2_ecc_synd_fb_to_fw_scanout <= w2_ecc_synd_fb_to_fw_scan_out
    frf_read_ctl_in2ph2_din <= cat(r1_addr, r2_addr, r1_valid, r2_valid, r_tid)
    r_tid_ph2 <= frf_read_ctl_in2ph2_dout[2..0]
    r2_valid_ph2 <= frf_read_ctl_in2ph2_dout[3]
    r1_valid_ph2 <= frf_read_ctl_in2ph2_dout[4]
    r2_addr_ph2 <= frf_read_ctl_in2ph2_dout[9..5]
    r1_addr_ph2 <= frf_read_ctl_in2ph2_dout[14..10]
    frf_read_ctl_in2ph2_scanout <= frf_read_ctl_in2ph2_scan_out
    w2_data_fw <= fw_w2data_dout
    fw_w2data_scanout <= fw_w2data_scan_out
    w1_data_fw <= fw_w1data_dout
    fw_w1data_scanout <= fw_w1data_scan_out
    frf_write_input_ctl_in2fb_din <= cat(w1_tid, w1_valid, w1_addr, w2_tid, w2_valid, w2_addr)
    w2_addr_fw <= frf_write_input_ctl_in2fb_dout[4..0]
    w2_valid_fw <= frf_write_input_ctl_in2fb_dout[6..5]
    w2_tid_fw <= frf_write_input_ctl_in2fb_dout[9..7]
    w1_addr_fw <= frf_write_input_ctl_in2fb_dout[14..10]
    w1_valid_fw <= frf_write_input_ctl_in2fb_dout[16..15]
    w1_tid_fw <= frf_write_input_ctl_in2fb_dout[19..17]
    frf_write_input_ctl_in2fb_scanout <= frf_write_input_ctl_in2fb_scan_out
    clkgen_free_stop <= lit(0, width: 1)
    frf_array_o_r1_addr <= cat(r_tid_ph2, r1_addr_ph2)
    frf_array_o_r2_addr <= cat(r_tid_ph2, r2_addr_ph2)
    frf_array_o_w1_valid <= w1_valid_fw[0]
    frf_array_o_w1_addr <= cat(w1_tid_fw, w1_addr_fw)
    frf_array_o_w2_valid <= w2_valid_fw[0]
    frf_array_o_w2_addr <= cat(w2_tid_fw, w2_addr_fw)
    frf_array_o_w1_data <= cat(w1_ecc_fw[6..0], w1_data_fw[31..0])
    frf_array_o_w2_data <= cat(w2_ecc_fw[6..0], w2_data_fw[31..0])
    frf_array_e_r1_addr <= cat(r_tid_ph2, r1_addr_ph2)
    frf_array_e_r2_addr <= cat(r_tid_ph2, r2_addr_ph2)
    frf_array_e_w1_valid <= w1_valid_fw[1]
    frf_array_e_w1_addr <= cat(w1_tid_fw, w1_addr_fw)
    frf_array_e_w2_valid <= w2_valid_fw[1]
    frf_array_e_w2_addr <= cat(w2_tid_fw, w2_addr_fw)
    frf_array_e_w1_data <= cat(w1_ecc_fw[13..7], w1_data_fw[63..32])
    frf_array_e_w2_data <= cat(w2_ecc_fw[13..7], w2_data_fw[63..32])
    w1_ecc_synd_fb_to_fw_scanin_0_0 <= w1_ecc_synd_fb_to_fw_scanout[1]
    w1_ecc_synd_fb_to_fw_scanin_1_1 <= w1_ecc_synd_fb_to_fw_scanout[2]
    w1_ecc_synd_fb_to_fw_scanin_2_2 <= w1_ecc_synd_fb_to_fw_scanout[3]
    w1_ecc_synd_fb_to_fw_scanin_3_3 <= w1_ecc_synd_fb_to_fw_scanout[4]
    w1_ecc_synd_fb_to_fw_scanin_4_4 <= w1_ecc_synd_fb_to_fw_scanout[5]
    w1_ecc_synd_fb_to_fw_scanin_5_5 <= w1_ecc_synd_fb_to_fw_scanout[6]
    w1_ecc_synd_fb_to_fw_scanin_6_6 <= frf_write_input_ctl_in2fb_scanout[5]
    w1_ecc_synd_fb_to_fw_scanin_7_7 <= w1_ecc_synd_fb_to_fw_scanout[8]
    w1_ecc_synd_fb_to_fw_scanin_8_8 <= w1_ecc_synd_fb_to_fw_scanout[9]
    w1_ecc_synd_fb_to_fw_scanin_9_9 <= w1_ecc_synd_fb_to_fw_scanout[10]
    w1_ecc_synd_fb_to_fw_scanin_10_10 <= w1_ecc_synd_fb_to_fw_scanout[11]
    w1_ecc_synd_fb_to_fw_scanin_11_11 <= w1_ecc_synd_fb_to_fw_scanout[12]
    w1_ecc_synd_fb_to_fw_scanin_12_12 <= w1_ecc_synd_fb_to_fw_scanout[13]
    w1_ecc_synd_fb_to_fw_scanin <= cat(
      scan_in, w1_ecc_synd_fb_to_fw_scanin_12_12, w1_ecc_synd_fb_to_fw_scanin_11_11,
      w1_ecc_synd_fb_to_fw_scanin_10_10, w1_ecc_synd_fb_to_fw_scanin_9_9,
      w1_ecc_synd_fb_to_fw_scanin_8_8, w1_ecc_synd_fb_to_fw_scanin_7_7,
      w1_ecc_synd_fb_to_fw_scanin_6_6, w1_ecc_synd_fb_to_fw_scanin_5_5,
      w1_ecc_synd_fb_to_fw_scanin_4_4, w1_ecc_synd_fb_to_fw_scanin_3_3,
      w1_ecc_synd_fb_to_fw_scanin_2_2, w1_ecc_synd_fb_to_fw_scanin_1_1,
      w1_ecc_synd_fb_to_fw_scanin_0_0
    )
    fw_w1data_scanin_0_0 <= fw_w1data_scanout[1]
    fw_w1data_scanin_1_1 <= fw_w1data_scanout[2]
    fw_w1data_scanin_2_2 <= fw_w1data_scanout[3]
    fw_w1data_scanin_3_3 <= fw_w1data_scanout[4]
    fw_w1data_scanin_4_4 <= fw_w1data_scanout[5]
    fw_w1data_scanin_5_5 <= fw_w1data_scanout[6]
    fw_w1data_scanin_6_6 <= fw_w1data_scanout[7]
    fw_w1data_scanin_7_7 <= fw_w1data_scanout[8]
    fw_w1data_scanin_8_8 <= fw_w1data_scanout[9]
    fw_w1data_scanin_9_9 <= fw_w1data_scanout[10]
    fw_w1data_scanin_10_10 <= fw_w1data_scanout[11]
    fw_w1data_scanin_11_11 <= fw_w1data_scanout[12]
    fw_w1data_scanin_12_12 <= fw_w1data_scanout[13]
    fw_w1data_scanin_13_13 <= fw_w1data_scanout[14]
    fw_w1data_scanin_14_14 <= fw_w1data_scanout[15]
    fw_w1data_scanin_15_15 <= fw_w1data_scanout[16]
    fw_w1data_scanin_16_16 <= fw_w1data_scanout[17]
    fw_w1data_scanin_17_17 <= fw_w1data_scanout[18]
    fw_w1data_scanin_18_18 <= fw_w1data_scanout[19]
    fw_w1data_scanin_19_19 <= fw_w1data_scanout[20]
    fw_w1data_scanin_20_20 <= fw_w1data_scanout[21]
    fw_w1data_scanin_21_21 <= fw_w1data_scanout[22]
    fw_w1data_scanin_22_22 <= fw_w1data_scanout[23]
    fw_w1data_scanin_23_23 <= fw_w1data_scanout[24]
    fw_w1data_scanin_24_24 <= fw_w1data_scanout[25]
    fw_w1data_scanin_25_25 <= fw_w1data_scanout[26]
    fw_w1data_scanin_26_26 <= fw_w1data_scanout[27]
    fw_w1data_scanin_27_27 <= fw_w1data_scanout[28]
    fw_w1data_scanin_28_28 <= fw_w1data_scanout[29]
    fw_w1data_scanin_29_29 <= fw_w1data_scanout[30]
    fw_w1data_scanin_30_30 <= fw_w1data_scanout[31]
    fw_w1data_scanin_31_31 <= w1_ecc_synd_fb_to_fw_scanout[0]
    fw_w1data_scanin_32_32 <= fw_w1data_scanout[33]
    fw_w1data_scanin_33_33 <= fw_w1data_scanout[34]
    fw_w1data_scanin_34_34 <= fw_w1data_scanout[35]
    fw_w1data_scanin_35_35 <= fw_w1data_scanout[36]
    fw_w1data_scanin_36_36 <= fw_w1data_scanout[37]
    fw_w1data_scanin_37_37 <= fw_w1data_scanout[38]
    fw_w1data_scanin_38_38 <= fw_w1data_scanout[39]
    fw_w1data_scanin_39_39 <= fw_w1data_scanout[40]
    fw_w1data_scanin_40_40 <= fw_w1data_scanout[41]
    fw_w1data_scanin_41_41 <= fw_w1data_scanout[42]
    fw_w1data_scanin_42_42 <= fw_w1data_scanout[43]
    fw_w1data_scanin_43_43 <= fw_w1data_scanout[44]
    fw_w1data_scanin_44_44 <= fw_w1data_scanout[45]
    fw_w1data_scanin_45_45 <= fw_w1data_scanout[46]
    fw_w1data_scanin_46_46 <= fw_w1data_scanout[47]
    fw_w1data_scanin_47_47 <= fw_w1data_scanout[48]
    fw_w1data_scanin_48_48 <= fw_w1data_scanout[49]
    fw_w1data_scanin_49_49 <= fw_w1data_scanout[50]
    fw_w1data_scanin_50_50 <= fw_w1data_scanout[51]
    fw_w1data_scanin_51_51 <= fw_w1data_scanout[52]
    fw_w1data_scanin_52_52 <= fw_w1data_scanout[53]
    fw_w1data_scanin_53_53 <= fw_w1data_scanout[54]
    fw_w1data_scanin_54_54 <= fw_w1data_scanout[55]
    fw_w1data_scanin_55_55 <= fw_w1data_scanout[56]
    fw_w1data_scanin_56_56 <= fw_w1data_scanout[57]
    fw_w1data_scanin_57_57 <= fw_w1data_scanout[58]
    fw_w1data_scanin_58_58 <= fw_w1data_scanout[59]
    fw_w1data_scanin_59_59 <= fw_w1data_scanout[60]
    fw_w1data_scanin_60_60 <= fw_w1data_scanout[61]
    fw_w1data_scanin_61_61 <= fw_w1data_scanout[62]
    fw_w1data_scanin_62_62 <= fw_w1data_scanout[63]
    fw_w1data_scanin_63_63 <= w1_ecc_synd_fb_to_fw_scanout[7]
    fw_w1data_scanin <= cat(
      fw_w1data_scanin_63_63, fw_w1data_scanin_62_62, fw_w1data_scanin_61_61, fw_w1data_scanin_60_60,
      fw_w1data_scanin_59_59, fw_w1data_scanin_58_58, fw_w1data_scanin_57_57, fw_w1data_scanin_56_56,
      fw_w1data_scanin_55_55, fw_w1data_scanin_54_54, fw_w1data_scanin_53_53, fw_w1data_scanin_52_52,
      fw_w1data_scanin_51_51, fw_w1data_scanin_50_50, fw_w1data_scanin_49_49, fw_w1data_scanin_48_48,
      fw_w1data_scanin_47_47, fw_w1data_scanin_46_46, fw_w1data_scanin_45_45, fw_w1data_scanin_44_44,
      fw_w1data_scanin_43_43, fw_w1data_scanin_42_42, fw_w1data_scanin_41_41, fw_w1data_scanin_40_40,
      fw_w1data_scanin_39_39, fw_w1data_scanin_38_38, fw_w1data_scanin_37_37, fw_w1data_scanin_36_36,
      fw_w1data_scanin_35_35, fw_w1data_scanin_34_34, fw_w1data_scanin_33_33, fw_w1data_scanin_32_32,
      fw_w1data_scanin_31_31, fw_w1data_scanin_30_30, fw_w1data_scanin_29_29, fw_w1data_scanin_28_28,
      fw_w1data_scanin_27_27, fw_w1data_scanin_26_26, fw_w1data_scanin_25_25, fw_w1data_scanin_24_24,
      fw_w1data_scanin_23_23, fw_w1data_scanin_22_22, fw_w1data_scanin_21_21, fw_w1data_scanin_20_20,
      fw_w1data_scanin_19_19, fw_w1data_scanin_18_18, fw_w1data_scanin_17_17, fw_w1data_scanin_16_16,
      fw_w1data_scanin_15_15, fw_w1data_scanin_14_14, fw_w1data_scanin_13_13, fw_w1data_scanin_12_12,
      fw_w1data_scanin_11_11, fw_w1data_scanin_10_10, fw_w1data_scanin_9_9, fw_w1data_scanin_8_8,
      fw_w1data_scanin_7_7, fw_w1data_scanin_6_6, fw_w1data_scanin_5_5, fw_w1data_scanin_4_4,
      fw_w1data_scanin_3_3, fw_w1data_scanin_2_2, fw_w1data_scanin_1_1, fw_w1data_scanin_0_0
    )
    frf_write_input_ctl_in2fb_scanin_0_0 <= frf_write_input_ctl_in2fb_scanout[7]
    frf_write_input_ctl_in2fb_scanin_1_1 <= frf_write_input_ctl_in2fb_scanout[15]
    frf_write_input_ctl_in2fb_scanin_2_2 <= frf_write_input_ctl_in2fb_scanout[1]
    frf_write_input_ctl_in2fb_scanin_3_3 <= frf_write_input_ctl_in2fb_scanout[2]
    frf_write_input_ctl_in2fb_scanin_4_4 <= frf_read_ctl_in2ph2_scanout[5]
    frf_write_input_ctl_in2fb_scanin_5_5 <= frf_write_input_ctl_in2fb_scanout[4]
    frf_write_input_ctl_in2fb_scanin_6_6 <= frf_write_input_ctl_in2fb_scanout[19]
    frf_write_input_ctl_in2fb_scanin_7_7 <= frf_write_input_ctl_in2fb_scanout[8]
    frf_write_input_ctl_in2fb_scanin_8_8 <= frf_write_input_ctl_in2fb_scanout[9]
    frf_write_input_ctl_in2fb_scanin_9_9 <= frf_read_ctl_in2ph2_scanout[10]
    frf_write_input_ctl_in2fb_scanin_10_10 <= frf_read_ctl_in2ph2_scanout[4]
    frf_write_input_ctl_in2fb_scanin_11_11 <= frf_write_input_ctl_in2fb_scanout[10]
    frf_write_input_ctl_in2fb_scanin_12_12 <= frf_write_input_ctl_in2fb_scanout[11]
    frf_write_input_ctl_in2fb_scanin_13_13 <= frf_write_input_ctl_in2fb_scanout[12]
    frf_write_input_ctl_in2fb_scanin_14_14 <= frf_write_input_ctl_in2fb_scanout[13]
    frf_write_input_ctl_in2fb_scanin_15_15 <= w2_ecc_synd_fb_to_fw_scanout[6]
    frf_write_input_ctl_in2fb_scanin_16_16 <= fw_w1data_scanout[32]
    frf_write_input_ctl_in2fb_scanin_17_17 <= frf_write_input_ctl_in2fb_scanout[14]
    frf_write_input_ctl_in2fb_scanin_18_18 <= frf_write_input_ctl_in2fb_scanout[17]
    frf_write_input_ctl_in2fb_scanin_19_19 <= frf_write_input_ctl_in2fb_scanout[18]
    frf_write_input_ctl_in2fb_scanin <= cat(
      frf_write_input_ctl_in2fb_scanin_19_19, frf_write_input_ctl_in2fb_scanin_18_18,
      frf_write_input_ctl_in2fb_scanin_17_17, frf_write_input_ctl_in2fb_scanin_16_16,
      frf_write_input_ctl_in2fb_scanin_15_15, frf_write_input_ctl_in2fb_scanin_14_14,
      frf_write_input_ctl_in2fb_scanin_13_13, frf_write_input_ctl_in2fb_scanin_12_12,
      frf_write_input_ctl_in2fb_scanin_11_11, frf_write_input_ctl_in2fb_scanin_10_10,
      frf_write_input_ctl_in2fb_scanin_9_9, frf_write_input_ctl_in2fb_scanin_8_8,
      frf_write_input_ctl_in2fb_scanin_7_7, frf_write_input_ctl_in2fb_scanin_6_6,
      frf_write_input_ctl_in2fb_scanin_5_5, frf_write_input_ctl_in2fb_scanin_4_4,
      frf_write_input_ctl_in2fb_scanin_3_3, frf_write_input_ctl_in2fb_scanin_2_2,
      frf_write_input_ctl_in2fb_scanin_1_1, frf_write_input_ctl_in2fb_scanin_0_0
    )
    frf_read_ctl_in2ph2_scanin_0_0 <= frf_read_ctl_in2ph2_scanout[1]
    frf_read_ctl_in2ph2_scanin_1_1 <= frf_read_ctl_in2ph2_scanout[2]
    frf_read_ctl_in2ph2_scanin_2_2 <= frf_write_input_ctl_in2fb_scanout[0]
    frf_read_ctl_in2ph2_scanin_3_3 <= frf_write_input_ctl_in2fb_scanout[3]
    frf_read_ctl_in2ph2_scanin_4_4 <= frf_read_ctl_in2ph2_scanout[3]
    frf_read_ctl_in2ph2_scanin_5_5 <= frf_read_ctl_in2ph2_scanout[6]
    frf_read_ctl_in2ph2_scanin_6_6 <= frf_read_ctl_in2ph2_scanout[7]
    frf_read_ctl_in2ph2_scanin_7_7 <= frf_read_ctl_in2ph2_scanout[8]
    frf_read_ctl_in2ph2_scanin_8_8 <= frf_read_ctl_in2ph2_scanout[9]
    frf_read_ctl_in2ph2_scanin_9_9 <= frf_read_ctl_in2ph2_scanout[0]
    frf_read_ctl_in2ph2_scanin_10_10 <= frf_read_ctl_in2ph2_scanout[11]
    frf_read_ctl_in2ph2_scanin_11_11 <= frf_read_ctl_in2ph2_scanout[12]
    frf_read_ctl_in2ph2_scanin_12_12 <= frf_read_ctl_in2ph2_scanout[13]
    frf_read_ctl_in2ph2_scanin_13_13 <= frf_read_ctl_in2ph2_scanout[14]
    frf_read_ctl_in2ph2_scanin_14_14 <= frf_write_input_ctl_in2fb_scanout[16]
    frf_read_ctl_in2ph2_scanin <= cat(
      frf_read_ctl_in2ph2_scanin_14_14, frf_read_ctl_in2ph2_scanin_13_13,
      frf_read_ctl_in2ph2_scanin_12_12, frf_read_ctl_in2ph2_scanin_11_11,
      frf_read_ctl_in2ph2_scanin_10_10, frf_read_ctl_in2ph2_scanin_9_9,
      frf_read_ctl_in2ph2_scanin_8_8, frf_read_ctl_in2ph2_scanin_7_7, frf_read_ctl_in2ph2_scanin_6_6,
      frf_read_ctl_in2ph2_scanin_5_5, frf_read_ctl_in2ph2_scanin_4_4, frf_read_ctl_in2ph2_scanin_3_3,
      frf_read_ctl_in2ph2_scanin_2_2, frf_read_ctl_in2ph2_scanin_1_1, frf_read_ctl_in2ph2_scanin_0_0
    )
    fw_w2data_scanin_0_0 <= fw_w1data_scanout[0]
    fw_w2data_scanin_1_1 <= fw_w2data_scanout[0]
    fw_w2data_scanin_2_2 <= fw_w2data_scanout[1]
    fw_w2data_scanin_3_3 <= fw_w2data_scanout[2]
    fw_w2data_scanin_4_4 <= fw_w2data_scanout[3]
    fw_w2data_scanin_5_5 <= fw_w2data_scanout[4]
    fw_w2data_scanin_6_6 <= fw_w2data_scanout[5]
    fw_w2data_scanin_7_7 <= fw_w2data_scanout[6]
    fw_w2data_scanin_8_8 <= fw_w2data_scanout[7]
    fw_w2data_scanin_9_9 <= fw_w2data_scanout[8]
    fw_w2data_scanin_10_10 <= fw_w2data_scanout[9]
    fw_w2data_scanin_11_11 <= fw_w2data_scanout[10]
    fw_w2data_scanin_12_12 <= fw_w2data_scanout[11]
    fw_w2data_scanin_13_13 <= fw_w2data_scanout[12]
    fw_w2data_scanin_14_14 <= fw_w2data_scanout[13]
    fw_w2data_scanin_15_15 <= fw_w2data_scanout[14]
    fw_w2data_scanin_16_16 <= fw_w2data_scanout[15]
    fw_w2data_scanin_17_17 <= fw_w2data_scanout[16]
    fw_w2data_scanin_18_18 <= fw_w2data_scanout[17]
    fw_w2data_scanin_19_19 <= fw_w2data_scanout[18]
    fw_w2data_scanin_20_20 <= fw_w2data_scanout[19]
    fw_w2data_scanin_21_21 <= fw_w2data_scanout[20]
    fw_w2data_scanin_22_22 <= fw_w2data_scanout[21]
    fw_w2data_scanin_23_23 <= fw_w2data_scanout[22]
    fw_w2data_scanin_24_24 <= fw_w2data_scanout[23]
    fw_w2data_scanin_25_25 <= fw_w2data_scanout[24]
    fw_w2data_scanin_26_26 <= fw_w2data_scanout[25]
    fw_w2data_scanin_27_27 <= fw_w2data_scanout[26]
    fw_w2data_scanin_28_28 <= fw_w2data_scanout[27]
    fw_w2data_scanin_29_29 <= fw_w2data_scanout[28]
    fw_w2data_scanin_30_30 <= fw_w2data_scanout[29]
    fw_w2data_scanin_31_31 <= fw_w2data_scanout[30]
    fw_w2data_scanin_32_32 <= frf_write_input_ctl_in2fb_scanout[6]
    fw_w2data_scanin_33_33 <= fw_w2data_scanout[32]
    fw_w2data_scanin_34_34 <= fw_w2data_scanout[33]
    fw_w2data_scanin_35_35 <= fw_w2data_scanout[34]
    fw_w2data_scanin_36_36 <= fw_w2data_scanout[35]
    fw_w2data_scanin_37_37 <= fw_w2data_scanout[36]
    fw_w2data_scanin_38_38 <= fw_w2data_scanout[37]
    fw_w2data_scanin_39_39 <= fw_w2data_scanout[38]
    fw_w2data_scanin_40_40 <= fw_w2data_scanout[39]
    fw_w2data_scanin_41_41 <= fw_w2data_scanout[40]
    fw_w2data_scanin_42_42 <= fw_w2data_scanout[41]
    fw_w2data_scanin_43_43 <= fw_w2data_scanout[42]
    fw_w2data_scanin_44_44 <= fw_w2data_scanout[43]
    fw_w2data_scanin_45_45 <= fw_w2data_scanout[44]
    fw_w2data_scanin_46_46 <= fw_w2data_scanout[45]
    fw_w2data_scanin_47_47 <= fw_w2data_scanout[46]
    fw_w2data_scanin_48_48 <= fw_w2data_scanout[47]
    fw_w2data_scanin_49_49 <= fw_w2data_scanout[48]
    fw_w2data_scanin_50_50 <= fw_w2data_scanout[49]
    fw_w2data_scanin_51_51 <= fw_w2data_scanout[50]
    fw_w2data_scanin_52_52 <= fw_w2data_scanout[51]
    fw_w2data_scanin_53_53 <= fw_w2data_scanout[52]
    fw_w2data_scanin_54_54 <= fw_w2data_scanout[53]
    fw_w2data_scanin_55_55 <= fw_w2data_scanout[54]
    fw_w2data_scanin_56_56 <= fw_w2data_scanout[55]
    fw_w2data_scanin_57_57 <= fw_w2data_scanout[56]
    fw_w2data_scanin_58_58 <= fw_w2data_scanout[57]
    fw_w2data_scanin_59_59 <= fw_w2data_scanout[58]
    fw_w2data_scanin_60_60 <= fw_w2data_scanout[59]
    fw_w2data_scanin_61_61 <= fw_w2data_scanout[60]
    fw_w2data_scanin_62_62 <= fw_w2data_scanout[61]
    fw_w2data_scanin_63_63 <= fw_w2data_scanout[62]
    fw_w2data_scanin <= cat(
      fw_w2data_scanin_63_63, fw_w2data_scanin_62_62, fw_w2data_scanin_61_61, fw_w2data_scanin_60_60,
      fw_w2data_scanin_59_59, fw_w2data_scanin_58_58, fw_w2data_scanin_57_57, fw_w2data_scanin_56_56,
      fw_w2data_scanin_55_55, fw_w2data_scanin_54_54, fw_w2data_scanin_53_53, fw_w2data_scanin_52_52,
      fw_w2data_scanin_51_51, fw_w2data_scanin_50_50, fw_w2data_scanin_49_49, fw_w2data_scanin_48_48,
      fw_w2data_scanin_47_47, fw_w2data_scanin_46_46, fw_w2data_scanin_45_45, fw_w2data_scanin_44_44,
      fw_w2data_scanin_43_43, fw_w2data_scanin_42_42, fw_w2data_scanin_41_41, fw_w2data_scanin_40_40,
      fw_w2data_scanin_39_39, fw_w2data_scanin_38_38, fw_w2data_scanin_37_37, fw_w2data_scanin_36_36,
      fw_w2data_scanin_35_35, fw_w2data_scanin_34_34, fw_w2data_scanin_33_33, fw_w2data_scanin_32_32,
      fw_w2data_scanin_31_31, fw_w2data_scanin_30_30, fw_w2data_scanin_29_29, fw_w2data_scanin_28_28,
      fw_w2data_scanin_27_27, fw_w2data_scanin_26_26, fw_w2data_scanin_25_25, fw_w2data_scanin_24_24,
      fw_w2data_scanin_23_23, fw_w2data_scanin_22_22, fw_w2data_scanin_21_21, fw_w2data_scanin_20_20,
      fw_w2data_scanin_19_19, fw_w2data_scanin_18_18, fw_w2data_scanin_17_17, fw_w2data_scanin_16_16,
      fw_w2data_scanin_15_15, fw_w2data_scanin_14_14, fw_w2data_scanin_13_13, fw_w2data_scanin_12_12,
      fw_w2data_scanin_11_11, fw_w2data_scanin_10_10, fw_w2data_scanin_9_9, fw_w2data_scanin_8_8,
      fw_w2data_scanin_7_7, fw_w2data_scanin_6_6, fw_w2data_scanin_5_5, fw_w2data_scanin_4_4,
      fw_w2data_scanin_3_3, fw_w2data_scanin_2_2, fw_w2data_scanin_1_1, fw_w2data_scanin_0_0
    )
    w2_ecc_synd_fb_to_fw_scanin_0_0 <= fw_w2data_scanout[31]
    w2_ecc_synd_fb_to_fw_scanin_1_1 <= w2_ecc_synd_fb_to_fw_scanout[0]
    w2_ecc_synd_fb_to_fw_scanin_2_2 <= w2_ecc_synd_fb_to_fw_scanout[1]
    w2_ecc_synd_fb_to_fw_scanin_3_3 <= w2_ecc_synd_fb_to_fw_scanout[2]
    w2_ecc_synd_fb_to_fw_scanin_4_4 <= w2_ecc_synd_fb_to_fw_scanout[3]
    w2_ecc_synd_fb_to_fw_scanin_5_5 <= w2_ecc_synd_fb_to_fw_scanout[4]
    w2_ecc_synd_fb_to_fw_scanin_6_6 <= w2_ecc_synd_fb_to_fw_scanout[5]
    w2_ecc_synd_fb_to_fw_scanin_7_7 <= fw_w2data_scanout[63]
    w2_ecc_synd_fb_to_fw_scanin_8_8 <= w2_ecc_synd_fb_to_fw_scanout[7]
    w2_ecc_synd_fb_to_fw_scanin_9_9 <= w2_ecc_synd_fb_to_fw_scanout[8]
    w2_ecc_synd_fb_to_fw_scanin_10_10 <= w2_ecc_synd_fb_to_fw_scanout[9]
    w2_ecc_synd_fb_to_fw_scanin_11_11 <= w2_ecc_synd_fb_to_fw_scanout[10]
    w2_ecc_synd_fb_to_fw_scanin_12_12 <= w2_ecc_synd_fb_to_fw_scanout[11]
    w2_ecc_synd_fb_to_fw_scanin_13_13 <= w2_ecc_synd_fb_to_fw_scanout[12]
    w2_ecc_synd_fb_to_fw_scanin <= cat(
      w2_ecc_synd_fb_to_fw_scanin_13_13, w2_ecc_synd_fb_to_fw_scanin_12_12,
      w2_ecc_synd_fb_to_fw_scanin_11_11, w2_ecc_synd_fb_to_fw_scanin_10_10,
      w2_ecc_synd_fb_to_fw_scanin_9_9, w2_ecc_synd_fb_to_fw_scanin_8_8,
      w2_ecc_synd_fb_to_fw_scanin_7_7, w2_ecc_synd_fb_to_fw_scanin_6_6,
      w2_ecc_synd_fb_to_fw_scanin_5_5, w2_ecc_synd_fb_to_fw_scanin_4_4,
      w2_ecc_synd_fb_to_fw_scanin_3_3, w2_ecc_synd_fb_to_fw_scanin_2_2,
      w2_ecc_synd_fb_to_fw_scanin_1_1, w2_ecc_synd_fb_to_fw_scanin_0_0
    )
    frf_r1_data_31_0 <= frf_array_o_r1_data[31..0]
    frf_r1_data_63_32 <= frf_array_e_r1_data[31..0]
    frf_r1_data <= cat(frf_r1_data_63_32, frf_r1_data_31_0)
    frf_r1_ecc_6_0 <= frf_array_o_r1_data[38..32]
    frf_r1_ecc_13_7 <= frf_array_e_r1_data[38..32]
    frf_r1_ecc <= cat(frf_r1_ecc_13_7, frf_r1_ecc_6_0)
    frf_r2_data_31_0 <= frf_array_o_r2_data[31..0]
    frf_r2_data_63_32 <= frf_array_e_r2_data[31..0]
    frf_r2_data <= cat(frf_r2_data_63_32, frf_r2_data_31_0)
    frf_r2_ecc_6_0 <= frf_array_o_r2_data[38..32]
    frf_r2_ecc_13_7 <= frf_array_e_r2_data[38..32]
    frf_r2_ecc <= cat(frf_r2_ecc_13_7, frf_r2_ecc_6_0)
  end
end
