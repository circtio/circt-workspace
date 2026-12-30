# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_4sig_clk.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_4sig_clk.v:22 (fixed configuration)
class BwIoDdr4sigClk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_4sig_clk"
  end

  input :dram_io_clk_enable
  input :testmode_l
  input :pad_clk_si
  output :pad_clk_so
  input :vrefcode, width: 8
  input :dram_ck_in, width: 4
  output :dram_ck_out, width: 4
  output :dram_ck_oe, width: 4
  output :dram_ck_invalid, width: 4
  input :se
  input :rclk
  input :mode_ctrl
  input :vdd_h
  output :bso
  input :bsi
  input :hiz_n
  input :clock_dr
  input :shift_dr
  input :update_dr
  input :clk_value, width: 4
  input :cbu, width: 8
  input :cbd, width: 8

  wire :dram_ck, width: 4
  wire :net74
  wire :clk_so0_clk_si1
  wire :bso0_bsi1
  wire :bso2_bsi3
  wire :clk_so1_clk_si2
  wire :clk_so2_clk_si3
  wire :bso1_bsi2
  wire :clk_pad0_pad_in
  wire :clk_pad0_pad_out
  wire :clk_pad0_pad_oe
  wire :clk_pad0_pad_invalid
  wire :clk_pad0_clk_value
  wire :clk_pad1_pad_in
  wire :clk_pad1_pad_out
  wire :clk_pad1_pad_oe
  wire :clk_pad1_pad_invalid
  wire :clk_pad1_clk_value
  wire :clk_pad2_pad_in
  wire :clk_pad2_pad_out
  wire :clk_pad2_pad_oe
  wire :clk_pad2_pad_invalid
  wire :clk_pad2_clk_value
  wire :clk_pad3_pad_in
  wire :clk_pad3_pad_out
  wire :clk_pad3_pad_oe
  wire :clk_pad3_pad_invalid
  wire :clk_pad3_clk_value

  instance :I86, BwU1Ckbuf11x
  port [:I86, :clk] => :net74
  port :rclk => [:I86, :rclk]

  instance :clk_pad0, DramClkPad
  port [:clk_pad0, :clk_pad_clk_so] => :clk_so0_clk_si1
  port [:clk_pad0, :bso] => :bso0_bsi1
  port :clk_pad0_pad_in => [:clk_pad0, :pad_in]
  port [:clk_pad0, :pad_out] => :clk_pad0_pad_out
  port [:clk_pad0, :pad_oe] => :clk_pad0_pad_oe
  port [:clk_pad0, :pad_invalid] => :clk_pad0_pad_invalid
  port :vrefcode => [:clk_pad0, :vrefcode]
  port :vdd_h => [:clk_pad0, :vdd_h]
  port :update_dr => [:clk_pad0, :update_dr]
  port :testmode_l => [:clk_pad0, :testmode_l]
  port :shift_dr => [:clk_pad0, :shift_dr]
  port :mode_ctrl => [:clk_pad0, :mode_ctrl]
  port :hiz_n => [:clk_pad0, :hiz_n]
  port :dram_io_clk_enable => [:clk_pad0, :dram_io_clk_enable]
  port :clock_dr => [:clk_pad0, :clock_dr]
  port :clk_pad0_clk_value => [:clk_pad0, :clk_value]
  port :pad_clk_si => [:clk_pad0, :clk_pad_clk_si]
  port :se => [:clk_pad0, :clk_pad_clk_se]
  port :net74 => [:clk_pad0, :clk]
  port :cbu => [:clk_pad0, :cbu]
  port :cbd => [:clk_pad0, :cbd]
  port :bsi => [:clk_pad0, :bsi]

  instance :clk_pad1, DramClkPad
  port [:clk_pad1, :clk_pad_clk_so] => :clk_so1_clk_si2
  port [:clk_pad1, :bso] => :bso1_bsi2
  port :clk_pad1_pad_in => [:clk_pad1, :pad_in]
  port [:clk_pad1, :pad_out] => :clk_pad1_pad_out
  port [:clk_pad1, :pad_oe] => :clk_pad1_pad_oe
  port [:clk_pad1, :pad_invalid] => :clk_pad1_pad_invalid
  port :vrefcode => [:clk_pad1, :vrefcode]
  port :vdd_h => [:clk_pad1, :vdd_h]
  port :update_dr => [:clk_pad1, :update_dr]
  port :testmode_l => [:clk_pad1, :testmode_l]
  port :shift_dr => [:clk_pad1, :shift_dr]
  port :mode_ctrl => [:clk_pad1, :mode_ctrl]
  port :hiz_n => [:clk_pad1, :hiz_n]
  port :dram_io_clk_enable => [:clk_pad1, :dram_io_clk_enable]
  port :clock_dr => [:clk_pad1, :clock_dr]
  port :clk_pad1_clk_value => [:clk_pad1, :clk_value]
  port :clk_so0_clk_si1 => [:clk_pad1, :clk_pad_clk_si]
  port :se => [:clk_pad1, :clk_pad_clk_se]
  port :net74 => [:clk_pad1, :clk]
  port :cbu => [:clk_pad1, :cbu]
  port :cbd => [:clk_pad1, :cbd]
  port :bso0_bsi1 => [:clk_pad1, :bsi]

  instance :clk_pad2, DramClkPad
  port [:clk_pad2, :clk_pad_clk_so] => :clk_so2_clk_si3
  port [:clk_pad2, :bso] => :bso2_bsi3
  port :clk_pad2_pad_in => [:clk_pad2, :pad_in]
  port [:clk_pad2, :pad_out] => :clk_pad2_pad_out
  port [:clk_pad2, :pad_oe] => :clk_pad2_pad_oe
  port [:clk_pad2, :pad_invalid] => :clk_pad2_pad_invalid
  port :vrefcode => [:clk_pad2, :vrefcode]
  port :vdd_h => [:clk_pad2, :vdd_h]
  port :update_dr => [:clk_pad2, :update_dr]
  port :testmode_l => [:clk_pad2, :testmode_l]
  port :shift_dr => [:clk_pad2, :shift_dr]
  port :mode_ctrl => [:clk_pad2, :mode_ctrl]
  port :hiz_n => [:clk_pad2, :hiz_n]
  port :dram_io_clk_enable => [:clk_pad2, :dram_io_clk_enable]
  port :clock_dr => [:clk_pad2, :clock_dr]
  port :clk_pad2_clk_value => [:clk_pad2, :clk_value]
  port :clk_so1_clk_si2 => [:clk_pad2, :clk_pad_clk_si]
  port :se => [:clk_pad2, :clk_pad_clk_se]
  port :net74 => [:clk_pad2, :clk]
  port :cbu => [:clk_pad2, :cbu]
  port :cbd => [:clk_pad2, :cbd]
  port :bso1_bsi2 => [:clk_pad2, :bsi]

  instance :clk_pad3, DramClkPad
  port [:clk_pad3, :clk_pad_clk_so] => :pad_clk_so
  port [:clk_pad3, :bso] => :bso
  port :clk_pad3_pad_in => [:clk_pad3, :pad_in]
  port [:clk_pad3, :pad_out] => :clk_pad3_pad_out
  port [:clk_pad3, :pad_oe] => :clk_pad3_pad_oe
  port [:clk_pad3, :pad_invalid] => :clk_pad3_pad_invalid
  port :vrefcode => [:clk_pad3, :vrefcode]
  port :vdd_h => [:clk_pad3, :vdd_h]
  port :update_dr => [:clk_pad3, :update_dr]
  port :testmode_l => [:clk_pad3, :testmode_l]
  port :shift_dr => [:clk_pad3, :shift_dr]
  port :mode_ctrl => [:clk_pad3, :mode_ctrl]
  port :hiz_n => [:clk_pad3, :hiz_n]
  port :dram_io_clk_enable => [:clk_pad3, :dram_io_clk_enable]
  port :clock_dr => [:clk_pad3, :clock_dr]
  port :clk_pad3_clk_value => [:clk_pad3, :clk_value]
  port :clk_so2_clk_si3 => [:clk_pad3, :clk_pad_clk_si]
  port :se => [:clk_pad3, :clk_pad_clk_se]
  port :net74 => [:clk_pad3, :clk]
  port :cbu => [:clk_pad3, :cbu]
  port :cbd => [:clk_pad3, :cbd]
  port :bso2_bsi3 => [:clk_pad3, :bsi]

  behavior do
    dram_ck <= dram_ck_in
    clk_pad0_pad_in <= dram_ck[0]
    clk_pad0_clk_value <= clk_value[0]
    clk_pad1_pad_in <= dram_ck[1]
    clk_pad1_clk_value <= clk_value[1]
    clk_pad2_pad_in <= dram_ck[2]
    clk_pad2_clk_value <= clk_value[2]
    clk_pad3_pad_in <= dram_ck[3]
    clk_pad3_clk_value <= clk_value[3]
    dram_ck_out <= cat(clk_pad3_pad_out, clk_pad2_pad_out, clk_pad1_pad_out, clk_pad0_pad_out)
    dram_ck_oe <= cat(clk_pad3_pad_oe, clk_pad2_pad_oe, clk_pad1_pad_oe, clk_pad0_pad_oe)
    dram_ck_invalid <= cat(clk_pad3_pad_invalid, clk_pad2_pad_invalid, clk_pad1_pad_invalid, clk_pad0_pad_invalid)
  end
end
