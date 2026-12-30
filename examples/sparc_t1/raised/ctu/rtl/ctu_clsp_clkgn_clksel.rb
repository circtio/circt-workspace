# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_clksel.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_clksel.v:28 (fixed configuration)
class CtuClspClkgnClksel < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_clksel"
  end

  output :clkout
  output :sysclk_sel
  input :io_pwron_rst_l
  input :sel, width: 3
  input :testmode_l
  input :sysclk
  input :divbypclk
  input :byp_mult_sel_l
  input :nstepsel
  input :jtag_clock_dr
  input :capture_l
  input :bypmode

  wire :force_altclk_l
  wire :altclk_sync_l
  wire :tck_sync
  wire :bypclk_sync_pre
  wire :bypclk_sync
  wire :tck_sync_pre
  wire :force_alt_clk_sync
  wire :mult_sel
  wire :nstep_clock_dr
  wire :clock_dr
  wire :altclk_sync_l_bar
  wire :sysclk_sel_bar
  wire :altclk_sync_pre
  wire :u_mult_sel_clk_aset_l
  wire :u_byp_mult_sel_sync_aset_l
  wire :u_bypclk_sync_arst_l
  wire :u_tck_sync_aset_l

  instance :u_capture_l_gated, CtuAnd2
  port [:u_capture_l_gated, :z] => :nstep_clock_dr
  port :jtag_clock_dr => [:u_capture_l_gated, :a]
  port :capture_l => [:u_capture_l_gated, :b]

  instance :u_jtag_clock_mux_gated, CtuMux21
  port :jtag_clock_dr => [:u_jtag_clock_mux_gated, :d0]
  port :nstep_clock_dr => [:u_jtag_clock_mux_gated, :d1]
  port :testmode_l => [:u_jtag_clock_mux_gated, :s]
  port [:u_jtag_clock_mux_gated, :z] => :clock_dr

  instance :u_mult_sel_clk, CtuClkselAsyncSynchronizer
  port [:u_mult_sel_clk, :syncdata] => :force_alt_clk_sync
  port :sysclk => [:u_mult_sel_clk, :clk]
  port :mult_sel => [:u_mult_sel_clk, :presyncdata]
  port :io_pwron_rst_l => [:u_mult_sel_clk, :arst_l]
  port :u_mult_sel_clk_aset_l => [:u_mult_sel_clk, :aset_l]

  instance :u_byp_mult_sel_sync, CtuClkselAsyncSynchronizer
  port [:u_byp_mult_sel_sync, :syncdata] => :altclk_sync_l
  port :divbypclk => [:u_byp_mult_sel_sync, :clk]
  port :altclk_sync_pre => [:u_byp_mult_sel_sync, :presyncdata]
  port :io_pwron_rst_l => [:u_byp_mult_sel_sync, :arst_l]
  port :u_byp_mult_sel_sync_aset_l => [:u_byp_mult_sel_sync, :aset_l]

  instance :u_bypclk_sync, CtuClkselAsyncSynchronizer
  port [:u_bypclk_sync, :syncdata] => :bypclk_sync
  port :divbypclk => [:u_bypclk_sync, :clk]
  port :bypclk_sync_pre => [:u_bypclk_sync, :presyncdata]
  port :u_bypclk_sync_arst_l => [:u_bypclk_sync, :arst_l]
  port :io_pwron_rst_l => [:u_bypclk_sync, :aset_l]

  instance :u_tck_sync, CtuClkselAsyncSynchronizer
  port [:u_tck_sync, :syncdata] => :tck_sync
  port :jtag_clock_dr => [:u_tck_sync, :clk]
  port :tck_sync_pre => [:u_tck_sync, :presyncdata]
  port :io_pwron_rst_l => [:u_tck_sync, :arst_l]
  port :u_tck_sync_aset_l => [:u_tck_sync, :aset_l]

  instance :u_clkout_gated, BwU1Aoi224x
  port [:u_clkout_gated, :z] => :clkout
  port :tck_sync => [:u_clkout_gated, :b1]
  port :clock_dr => [:u_clkout_gated, :b2]
  port :bypclk_sync => [:u_clkout_gated, :a1]
  port :divbypclk => [:u_clkout_gated, :a2]

  instance :u_altclk_sync_l_gated, CtuInv
  port [:u_altclk_sync_l_gated, :z] => :altclk_sync_l_bar
  port :altclk_sync_l => [:u_altclk_sync_l_gated, :a]

  instance :u_sysclk_sel_bar_gated, BwU1Oai214x
  port [:u_sysclk_sel_bar_gated, :z] => :sysclk_sel_bar
  port :force_altclk_l => [:u_sysclk_sel_bar_gated, :b1]
  port :force_alt_clk_sync => [:u_sysclk_sel_bar_gated, :b2]
  port :altclk_sync_l_bar => [:u_sysclk_sel_bar_gated, :a]

  instance :u_sysclk_sel_gated, CtuInv
  port [:u_sysclk_sel_gated, :z] => :sysclk_sel
  port :sysclk_sel_bar => [:u_sysclk_sel_gated, :a]

  behavior do
    mult_sel <= (bypmode | nstepsel)
    force_altclk_l <= sel[0]
    altclk_sync_pre <= byp_mult_sel_l
    bypclk_sync_pre <= sel[2]
    tck_sync_pre <= sel[1]
    u_mult_sel_clk_aset_l <= lit(1, width: 1)
    u_byp_mult_sel_sync_aset_l <= lit(1, width: 1)
    u_bypclk_sync_arst_l <= lit(1, width: 1)
    u_tck_sync_aset_l <= lit(1, width: 1)
  end
end
