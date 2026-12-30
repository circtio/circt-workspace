# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_nstep.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_nstep.v:28 (fixed configuration)
class CtuClspClkgnNstep < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_nstep"
  end

  output :cmp_nstep_sel
  output :jbus_nstep_sel
  output :dram_nstep_sel
  input :io_pwron_rst_l
  input :jtag_clock_dr_cmp
  input :jtag_clock_dr_dram
  input :jtag_clock_dr_jbus
  input :jtag_clsp_force_cken_jbus
  input :jtag_clsp_force_cken_dram
  input :jtag_clsp_force_cken_cmp
  input :jtag_nstep_count, width: 4
  input :jtag_nstep_domain, width: 3
  input :jtag_nstep_vld
  input :cmp_gclk_bypass
  input :dram_gclk_bypass
  input :jbus_gclk_bypass
  input :capture_l
  input :start_clk_early_jl
  input :testmode_l
  input :shadreg_div_cmult, width: 14
  input :shadreg_div_jmult, width: 10
  input :shadreg_div_dmult, width: 10

  wire :u_cmp_jtag_nstep_domain
  wire :u_jbus_jtag_nstep_domain
  wire :u_jbus_shadreg_div_mult, width: 14
  wire :u_dram_jtag_nstep_domain
  wire :u_dram_shadreg_div_mult, width: 14

  instance :u_cmp, CtuClspClkgnNstepCnt
  port [:u_cmp, :nstep_sel] => :cmp_nstep_sel
  port :io_pwron_rst_l => [:u_cmp, :io_pwron_rst_l]
  port :cmp_gclk_bypass => [:u_cmp, :clk]
  port :jtag_clock_dr_cmp => [:u_cmp, :jtag_clock_dr]
  port :jtag_nstep_count => [:u_cmp, :jtag_nstep_count]
  port :u_cmp_jtag_nstep_domain => [:u_cmp, :jtag_nstep_domain]
  port :jtag_nstep_vld => [:u_cmp, :jtag_nstep_vld]
  port :capture_l => [:u_cmp, :capture_l]
  port :testmode_l => [:u_cmp, :testmode_l]
  port :start_clk_early_jl => [:u_cmp, :start_clk_early_jl]
  port :shadreg_div_cmult => [:u_cmp, :shadreg_div_mult]
  port :jtag_clsp_force_cken_cmp => [:u_cmp, :force_cken]

  instance :u_jbus, CtuClspClkgnNstepCnt
  port [:u_jbus, :nstep_sel] => :jbus_nstep_sel
  port :io_pwron_rst_l => [:u_jbus, :io_pwron_rst_l]
  port :jbus_gclk_bypass => [:u_jbus, :clk]
  port :jtag_clock_dr_jbus => [:u_jbus, :jtag_clock_dr]
  port :jtag_nstep_count => [:u_jbus, :jtag_nstep_count]
  port :u_jbus_jtag_nstep_domain => [:u_jbus, :jtag_nstep_domain]
  port :jtag_nstep_vld => [:u_jbus, :jtag_nstep_vld]
  port :capture_l => [:u_jbus, :capture_l]
  port :testmode_l => [:u_jbus, :testmode_l]
  port :start_clk_early_jl => [:u_jbus, :start_clk_early_jl]
  port :u_jbus_shadreg_div_mult => [:u_jbus, :shadreg_div_mult]
  port :jtag_clsp_force_cken_jbus => [:u_jbus, :force_cken]

  instance :u_dram, CtuClspClkgnNstepCnt
  port [:u_dram, :nstep_sel] => :dram_nstep_sel
  port :io_pwron_rst_l => [:u_dram, :io_pwron_rst_l]
  port :dram_gclk_bypass => [:u_dram, :clk]
  port :jtag_clock_dr_dram => [:u_dram, :jtag_clock_dr]
  port :jtag_nstep_count => [:u_dram, :jtag_nstep_count]
  port :u_dram_jtag_nstep_domain => [:u_dram, :jtag_nstep_domain]
  port :jtag_nstep_vld => [:u_dram, :jtag_nstep_vld]
  port :capture_l => [:u_dram, :capture_l]
  port :testmode_l => [:u_dram, :testmode_l]
  port :start_clk_early_jl => [:u_dram, :start_clk_early_jl]
  port :u_dram_shadreg_div_mult => [:u_dram, :shadreg_div_mult]
  port :jtag_clsp_force_cken_dram => [:u_dram, :force_cken]

  behavior do
    u_cmp_jtag_nstep_domain <= jtag_nstep_domain[0]
    u_jbus_jtag_nstep_domain <= jtag_nstep_domain[2]
    u_jbus_shadreg_div_mult <= cat(lit(0, width: 4), shadreg_div_jmult)
    u_dram_jtag_nstep_domain <= jtag_nstep_domain[1]
    u_dram_shadreg_div_mult <= cat(lit(0, width: 4), shadreg_div_dmult)
  end
end
