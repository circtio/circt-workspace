# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_clksw.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_clksw.v:28 (fixed configuration)
class CtuClspClkgnClksw < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_clksw"
  end

  output :cmp_tst_clk
  output :cmp_clk_sel
  output :dram_tst_clk
  output :dram_clk_sel
  output :jbus_tst_clk
  output :jbus_clk_sel
  input :io_pwron_rst_l
  input :jtag_clock_dr_cmp
  input :jtag_clock_dr_jbus
  input :jtag_clock_dr_dram
  input :capture_l
  input :jtag_clsp_sel_cpu, width: 3
  input :jtag_clsp_sel_dram, width: 3
  input :jtag_clsp_sel_jbus, width: 3
  input :jbus_alt_bypsel_l
  input :cmp_div_bypass
  input :cmp_gclk_bypass
  input :jbus_div_bypass
  input :jbus_gclk_bypass
  input :dram_gclk_bypass
  input :testmode_l
  input :cmp_nstep_sel
  input :jbus_nstep_sel
  input :dram_nstep_sel

  wire :u_cmp_byp_mult_sel_l
  wire :u_cmp_bypmode
  wire :u_jbus_bypmode
  wire :u_dram_divbypclk
  wire :u_dram_byp_mult_sel_l
  wire :u_dram_bypmode

  instance :u_cmp, CtuClspClkgnClksel
  port [:u_cmp, :clkout] => :cmp_tst_clk
  port [:u_cmp, :sysclk_sel] => :cmp_clk_sel
  port :io_pwron_rst_l => [:u_cmp, :io_pwron_rst_l]
  port :jtag_clsp_sel_cpu => [:u_cmp, :sel]
  port :testmode_l => [:u_cmp, :testmode_l]
  port :cmp_gclk_bypass => [:u_cmp, :sysclk]
  port :cmp_div_bypass => [:u_cmp, :divbypclk]
  port :u_cmp_byp_mult_sel_l => [:u_cmp, :byp_mult_sel_l]
  port :cmp_nstep_sel => [:u_cmp, :nstepsel]
  port :jtag_clock_dr_cmp => [:u_cmp, :jtag_clock_dr]
  port :capture_l => [:u_cmp, :capture_l]
  port :u_cmp_bypmode => [:u_cmp, :bypmode]

  instance :u_jbus, CtuClspClkgnClksel
  port [:u_jbus, :clkout] => :jbus_tst_clk
  port [:u_jbus, :sysclk_sel] => :jbus_clk_sel
  port :io_pwron_rst_l => [:u_jbus, :io_pwron_rst_l]
  port :jtag_clsp_sel_jbus => [:u_jbus, :sel]
  port :testmode_l => [:u_jbus, :testmode_l]
  port :jbus_gclk_bypass => [:u_jbus, :sysclk]
  port :jbus_div_bypass => [:u_jbus, :divbypclk]
  port :jbus_alt_bypsel_l => [:u_jbus, :byp_mult_sel_l]
  port :jbus_nstep_sel => [:u_jbus, :nstepsel]
  port :jtag_clock_dr_jbus => [:u_jbus, :jtag_clock_dr]
  port :capture_l => [:u_jbus, :capture_l]
  port :u_jbus_bypmode => [:u_jbus, :bypmode]

  instance :u_dram, CtuClspClkgnClksel
  port [:u_dram, :clkout] => :dram_tst_clk
  port [:u_dram, :sysclk_sel] => :dram_clk_sel
  port :io_pwron_rst_l => [:u_dram, :io_pwron_rst_l]
  port :jtag_clsp_sel_dram => [:u_dram, :sel]
  port :testmode_l => [:u_dram, :testmode_l]
  port :dram_gclk_bypass => [:u_dram, :sysclk]
  port :u_dram_divbypclk => [:u_dram, :divbypclk]
  port :u_dram_byp_mult_sel_l => [:u_dram, :byp_mult_sel_l]
  port :dram_nstep_sel => [:u_dram, :nstepsel]
  port :jtag_clock_dr_dram => [:u_dram, :jtag_clock_dr]
  port :capture_l => [:u_dram, :capture_l]
  port :u_dram_bypmode => [:u_dram, :bypmode]

  behavior do
    u_cmp_byp_mult_sel_l <= lit(0, width: 1)
    u_cmp_bypmode <= lit(0, width: 1)
    u_jbus_bypmode <= jtag_clsp_sel_jbus[2]
    u_dram_divbypclk <= lit(0, width: 1)
    u_dram_byp_mult_sel_l <= lit(1, width: 1)
    u_dram_bypmode <= lit(0, width: 1)
  end
end
