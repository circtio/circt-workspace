# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_4sig_clk_x2.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_4sig_clk_x2.v:22 (fixed configuration)
class BwIoDdr4sigClkX2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_4sig_clk_x2"
  end

  input :pad_clk_si
  input :testmode_l_i_r
  output :pad_clk_so
  input :vrefcode_i_l, width: 8
  input :vrefcode_i_r, width: 8
  input :testmode_l_i_l
  input :dram_ck_n_in, width: 4
  output :dram_ck_n_out, width: 4
  output :dram_ck_n_oe, width: 4
  output :dram_ck_n_invalid, width: 4
  input :dram_ck_p_in, width: 4
  output :dram_ck_p_out, width: 4
  output :dram_ck_p_oe, width: 4
  output :dram_ck_p_invalid, width: 4
  input :shift_dr_i_l
  input :clock_dr_i_l
  input :cbd_i_l, width: 8
  input :se_i_l
  input :update_dr_i_l
  input :cbu_i_l, width: 8
  input :mode_ctrl_i_l
  input :hiz_n_i_l
  input :dram_io_clk_enable
  output :bso
  input :bsi
  input :cbu_i_r, width: 8
  input :cbd_i_r, width: 8
  input :se_i_r
  input :mode_ctrl_i_r
  input :shift_dr_i_r
  input :clock_dr_i_r
  input :hiz_n_i_r
  input :update_dr_i_r
  input :rclk
  input :vdd_h

  wire :dram_ck_n, width: 4
  wire :dram_ck_p, width: 4
  wire :vdd
  wire :vss
  wire :clk_pad_clk_s0
  wire :bs0
  wire :ddr_4sig_clk0_dram_ck_in, width: 4
  wire :ddr_4sig_clk0_dram_ck_out, width: 4
  wire :ddr_4sig_clk0_dram_ck_oe, width: 4
  wire :ddr_4sig_clk0_dram_ck_invalid, width: 4
  wire :ddr_4sig_clk0_clk_value, width: 4
  wire :ddr_4sig_clk1_dram_ck_in, width: 4
  wire :ddr_4sig_clk1_dram_ck_out, width: 4
  wire :ddr_4sig_clk1_dram_ck_oe, width: 4
  wire :ddr_4sig_clk1_dram_ck_invalid, width: 4
  wire :ddr_4sig_clk1_clk_value, width: 4
  wire :dram_ck_n_out_1_0, width: 2
  wire :dram_ck_n_out_3_2, width: 2
  wire :dram_ck_p_out_1_0, width: 2
  wire :dram_ck_p_out_3_2, width: 2
  wire :dram_ck_n_oe_1_0, width: 2
  wire :dram_ck_n_oe_3_2, width: 2
  wire :dram_ck_p_oe_1_0, width: 2
  wire :dram_ck_p_oe_3_2, width: 2
  wire :dram_ck_n_invalid_1_0, width: 2
  wire :dram_ck_n_invalid_3_2, width: 2
  wire :dram_ck_p_invalid_1_0, width: 2
  wire :dram_ck_p_invalid_3_2, width: 2

  instance :ddr_4sig_clk0, BwIoDdr4sigClk
  port :dram_io_clk_enable => [:ddr_4sig_clk0, :dram_io_clk_enable]
  port :testmode_l_i_l => [:ddr_4sig_clk0, :testmode_l]
  port :pad_clk_si => [:ddr_4sig_clk0, :pad_clk_si]
  port [:ddr_4sig_clk0, :pad_clk_so] => :clk_pad_clk_s0
  port :vrefcode_i_l => [:ddr_4sig_clk0, :vrefcode]
  port :ddr_4sig_clk0_dram_ck_in => [:ddr_4sig_clk0, :dram_ck_in]
  port [:ddr_4sig_clk0, :dram_ck_out] => :ddr_4sig_clk0_dram_ck_out
  port [:ddr_4sig_clk0, :dram_ck_oe] => :ddr_4sig_clk0_dram_ck_oe
  port [:ddr_4sig_clk0, :dram_ck_invalid] => :ddr_4sig_clk0_dram_ck_invalid
  port :se_i_l => [:ddr_4sig_clk0, :se]
  port :rclk => [:ddr_4sig_clk0, :rclk]
  port :mode_ctrl_i_l => [:ddr_4sig_clk0, :mode_ctrl]
  port :vdd_h => [:ddr_4sig_clk0, :vdd_h]
  port [:ddr_4sig_clk0, :bso] => :bs0
  port :bsi => [:ddr_4sig_clk0, :bsi]
  port :hiz_n_i_l => [:ddr_4sig_clk0, :hiz_n]
  port :clock_dr_i_l => [:ddr_4sig_clk0, :clock_dr]
  port :shift_dr_i_l => [:ddr_4sig_clk0, :shift_dr]
  port :update_dr_i_l => [:ddr_4sig_clk0, :update_dr]
  port :ddr_4sig_clk0_clk_value => [:ddr_4sig_clk0, :clk_value]
  port :cbu_i_l => [:ddr_4sig_clk0, :cbu]
  port :cbd_i_l => [:ddr_4sig_clk0, :cbd]

  instance :ddr_4sig_clk1, BwIoDdr4sigClk
  port :dram_io_clk_enable => [:ddr_4sig_clk1, :dram_io_clk_enable]
  port :testmode_l_i_r => [:ddr_4sig_clk1, :testmode_l]
  port :clk_pad_clk_s0 => [:ddr_4sig_clk1, :pad_clk_si]
  port [:ddr_4sig_clk1, :pad_clk_so] => :pad_clk_so
  port :vrefcode_i_r => [:ddr_4sig_clk1, :vrefcode]
  port :ddr_4sig_clk1_dram_ck_in => [:ddr_4sig_clk1, :dram_ck_in]
  port [:ddr_4sig_clk1, :dram_ck_out] => :ddr_4sig_clk1_dram_ck_out
  port [:ddr_4sig_clk1, :dram_ck_oe] => :ddr_4sig_clk1_dram_ck_oe
  port [:ddr_4sig_clk1, :dram_ck_invalid] => :ddr_4sig_clk1_dram_ck_invalid
  port :se_i_r => [:ddr_4sig_clk1, :se]
  port :rclk => [:ddr_4sig_clk1, :rclk]
  port :mode_ctrl_i_r => [:ddr_4sig_clk1, :mode_ctrl]
  port :vdd_h => [:ddr_4sig_clk1, :vdd_h]
  port [:ddr_4sig_clk1, :bso] => :bso
  port :bs0 => [:ddr_4sig_clk1, :bsi]
  port :hiz_n_i_r => [:ddr_4sig_clk1, :hiz_n]
  port :clock_dr_i_r => [:ddr_4sig_clk1, :clock_dr]
  port :shift_dr_i_r => [:ddr_4sig_clk1, :shift_dr]
  port :update_dr_i_r => [:ddr_4sig_clk1, :update_dr]
  port :ddr_4sig_clk1_clk_value => [:ddr_4sig_clk1, :clk_value]
  port :cbu_i_r => [:ddr_4sig_clk1, :cbu]
  port :cbd_i_r => [:ddr_4sig_clk1, :cbd]

  behavior do
    dram_ck_n <= dram_ck_n_in
    dram_ck_p <= dram_ck_p_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    ddr_4sig_clk0_dram_ck_in <= cat(dram_ck_p[1..0], dram_ck_n[1..0])
    ddr_4sig_clk0_clk_value <= cat(vdd, vdd, vss, vss)
    ddr_4sig_clk1_dram_ck_in <= cat(dram_ck_p[3..2], dram_ck_n[3..2])
    ddr_4sig_clk1_clk_value <= cat(vdd, vdd, vss, vss)
    dram_ck_n_out_1_0 <= ddr_4sig_clk0_dram_ck_out[1..0]
    dram_ck_n_out_3_2 <= ddr_4sig_clk1_dram_ck_out[1..0]
    dram_ck_n_out <= cat(dram_ck_n_out_3_2, dram_ck_n_out_1_0)
    dram_ck_p_out_1_0 <= ddr_4sig_clk0_dram_ck_out[3..2]
    dram_ck_p_out_3_2 <= ddr_4sig_clk1_dram_ck_out[3..2]
    dram_ck_p_out <= cat(dram_ck_p_out_3_2, dram_ck_p_out_1_0)
    dram_ck_n_oe_1_0 <= ddr_4sig_clk0_dram_ck_oe[1..0]
    dram_ck_n_oe_3_2 <= ddr_4sig_clk1_dram_ck_oe[1..0]
    dram_ck_n_oe <= cat(dram_ck_n_oe_3_2, dram_ck_n_oe_1_0)
    dram_ck_p_oe_1_0 <= ddr_4sig_clk0_dram_ck_oe[3..2]
    dram_ck_p_oe_3_2 <= ddr_4sig_clk1_dram_ck_oe[3..2]
    dram_ck_p_oe <= cat(dram_ck_p_oe_3_2, dram_ck_p_oe_1_0)
    dram_ck_n_invalid_1_0 <= ddr_4sig_clk0_dram_ck_invalid[1..0]
    dram_ck_n_invalid_3_2 <= ddr_4sig_clk1_dram_ck_invalid[1..0]
    dram_ck_n_invalid <= cat(dram_ck_n_invalid_3_2, dram_ck_n_invalid_1_0)
    dram_ck_p_invalid_1_0 <= ddr_4sig_clk0_dram_ck_invalid[3..2]
    dram_ck_p_invalid_3_2 <= ddr_4sig_clk1_dram_ck_invalid[3..2]
    dram_ck_p_invalid <= cat(dram_ck_p_invalid_3_2, dram_ck_p_invalid_1_0)
  end
end
