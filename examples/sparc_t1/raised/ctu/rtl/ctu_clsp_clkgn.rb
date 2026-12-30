# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn.v:32 (fixed configuration)
class CtuClspClkgn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn"
  end

  input :physical_accelerate
  output :jbus_mult_rst_l
  output :jbus_gclk_dup_out
  output :dram_gclk_out
  output :de_grst_jsync_edge
  output :de_grst_dsync_edge_dl
  output :de_dbginit_jsync_edge
  output :de_dbginit_dsync_edge_dl
  output :ctu_jbus_tx_sync_cl
  output :ctu_jbus_rx_sync_cl
  output :ctu_jbi_ssiclk
  output :ctu_dram_tx_sync_cl
  output :ctu_dram_rx_sync_cl
  output :coin_edge
  output :cmp_grst_cl_l
  output :cmp_gclk_out
  output :cmp_dbginit_cl_l
  output :a_grst_dl
  output :a_dbginit_dl
  output :jbus_gclk_out
  output :shadreg_div_dmult, width: 10
  output :shadreg_div_jmult, width: 10
  input :update_shadow_cl
  input :testmode_l
  input :stretch_cnt_vec, width: 15
  input :start_clk_early_jl
  input :start_clk_cl
  input :start_2clk_early_jl
  input :ssiclk_enable
  input :se
  input :reg_jdiv_vec, width: 15
  input :reg_jdiv_0
  input :reg_div_jmult, width: 10
  input :reg_div_dmult, width: 10
  input :reg_div_cmult, width: 14
  input :reg_ddiv_vec, width: 15
  input :reg_ddiv_0
  input :reg_cdiv_vec, width: 15
  input :reg_cdiv_0
  input :pll_reset_ref_dly1_l
  input :pll_raw_clk_out
  input :pll_clk_out_pre_l
  input :pll_clk_out_pre
  input :pll_clk_out_l
  input :pll_clk_out
  input :jtag_nstep_vld
  input :jtag_nstep_domain, width: 3
  input :jtag_nstep_count, width: 4
  input :jtag_clsp_sel_tck2
  input :jtag_clsp_sel_jbus, width: 3
  input :jtag_clsp_sel_dram, width: 3
  input :jtag_clsp_sel_cpu, width: 3
  input :jtag_clsp_force_cken_jbus
  input :jtag_clsp_force_cken_dram
  input :jtag_clsp_force_cken_cmp
  input :jtag_clock_dr
  input :jsync_reg_tx2, width: 5
  input :jsync_reg_tx1, width: 5
  input :jsync_reg_tx0, width: 5
  input :jsync_reg_rx2, width: 2
  input :jsync_reg_rx1, width: 2
  input :jsync_reg_rx0, width: 2
  input :jsync_reg_period, width: 5
  input :jsync_reg_init, width: 5
  input :jbus_tx_sync
  input :jbus_clk
  input :io_tck2
  input :io_pwron_rst_l
  input :dsync_reg_tx2, width: 5
  input :dsync_reg_tx1, width: 5
  input :dsync_reg_tx0, width: 5
  input :dsync_reg_rx2, width: 2
  input :dsync_reg_rx1, width: 2
  input :dsync_reg_rx0, width: 2
  input :dsync_reg_period, width: 5
  input :dsync_reg_init, width: 5
  input :dram_a_grst_cl
  input :dft_clsp_nstep_capture_l
  input :de_grst_cl
  input :de_dbginit_cl
  input :ctu_dram_tx_sync_early
  input :cmp_clk
  input :clk_stretch_trig
  input :clk_stretch_cnt_val_odd
  input :clk_stretch_cnt_val_6
  input :a_grst_cl
  input :a_dbginit_cl

  wire :cmp_clk_sel
  wire :cmp_div0
  wire :cmp_div1
  wire :cmp_div_bypass
  wire :cmp_gclk_byp
  wire :cmp_gclk_byp_int
  wire :cmp_gclk_byp_inv
  wire :cmp_gclk_byp_pre
  wire :cmp_nstep_sel
  wire :cmp_tst_clk
  wire :coin_cnt_en
  wire :coin_cnt_ld
  wire :dram_clk_sel
  wire :dram_div0
  wire :dram_div1
  wire :dram_gclk_byp
  wire :dram_gclk_byp_int
  wire :dram_gclk_byp_inv
  wire :dram_gclk_byp_pre
  wire :dram_nstep_sel
  wire :dram_tst_clk
  wire :dsync_shadreg_init, width: 5
  wire :dsync_shadreg_period, width: 5
  wire :dsync_shadreg_rx0, width: 2
  wire :dsync_shadreg_rx1, width: 2
  wire :dsync_shadreg_rx2, width: 2
  wire :dsync_shadreg_tx0, width: 5
  wire :dsync_shadreg_tx1, width: 5
  wire :dsync_shadreg_tx2, width: 5
  wire :jbus_alt_bypsel_l
  wire :jbus_clk_sel
  wire :jbus_div0
  wire :jbus_div1
  wire :jbus_div_bypass
  wire :jbus_dup_div0
  wire :jbus_gclk_byp
  wire :jbus_gclk_byp_int
  wire :jbus_gclk_byp_inv
  wire :jbus_gclk_byp_pre
  wire :jbus_nstep_sel
  wire :jbus_tst_clk
  wire :jsync_shadreg_init, width: 5
  wire :jsync_shadreg_period, width: 5
  wire :jsync_shadreg_rx0, width: 2
  wire :jsync_shadreg_rx1, width: 2
  wire :jsync_shadreg_rx2, width: 2
  wire :jsync_shadreg_tx0, width: 5
  wire :jsync_shadreg_tx1, width: 5
  wire :jsync_shadreg_tx2, width: 5
  wire :jtag_clock_dr_cmp
  wire :jtag_clock_dr_dram
  wire :jtag_clock_dr_jbus
  wire :shadreg_cdiv_0
  wire :shadreg_cdiv_vec, width: 15
  wire :shadreg_ddiv_0
  wire :shadreg_ddiv_vec, width: 15
  wire :shadreg_div_cmult, width: 14
  wire :shadreg_jdiv_0
  wire :shadreg_jdiv_vec, width: 15
  wire :u_ctu_clsp_clkgn_fstlog_bypclksel
  wire :u_ctu_clsp_clkgn_fstlog_si
  wire :u_ctu_clsp_clkgn_mux_jbus_gclk_dupl_mux_0
  wire :u_ctu_clsp_clkgn_mux_jbus_dup_div1
  wire :u_ctu_clsp_clkgn_mux_tcu_sel_jbus_dup
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx2, width: 2
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx1, width: 2
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx0, width: 2
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx2, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx1, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx0, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_period, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_init, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx2, width: 2
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx1, width: 2
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx0, width: 2
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx2, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx1, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx0, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_period, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_init, width: 5
  wire :u_ctu_clsp_clkgn_shadreg_shadreg_cdiv_vec, width: 15
  wire :u_ctu_clsp_clkgn_shadreg_shadreg_ddiv_vec, width: 15
  wire :u_ctu_clsp_clkgn_shadreg_shadreg_jdiv_vec, width: 15
  wire :u_ctu_clsp_clkgn_shadreg_shadreg_div_jmult, width: 10
  wire :u_ctu_clsp_clkgn_shadreg_shadreg_div_dmult, width: 10
  wire :u_ctu_clsp_clkgn_shadreg_shadreg_div_cmult, width: 14
  wire :u_ctu_clsp_clkgn_shadreg_jtag_ctu_bypass_mode

  instance :u_ctu_clsp_clkgn_fstlog, CtuClspClkgnFstlog
  port [:u_ctu_clsp_clkgn_fstlog, :cmp_div0] => :cmp_div0
  port [:u_ctu_clsp_clkgn_fstlog, :cmp_div1] => :cmp_div1
  port [:u_ctu_clsp_clkgn_fstlog, :dram_div0] => :dram_div0
  port [:u_ctu_clsp_clkgn_fstlog, :dram_div1] => :dram_div1
  port [:u_ctu_clsp_clkgn_fstlog, :jbus_div0] => :jbus_div0
  port [:u_ctu_clsp_clkgn_fstlog, :jbus_div1] => :jbus_div1
  port [:u_ctu_clsp_clkgn_fstlog, :jbus_dup_div0] => :jbus_dup_div0
  port [:u_ctu_clsp_clkgn_fstlog, :cmp_div_bypass] => :cmp_div_bypass
  port [:u_ctu_clsp_clkgn_fstlog, :jbus_div_bypass] => :jbus_div_bypass
  port [:u_ctu_clsp_clkgn_fstlog, :jbus_mult_rst_l] => :jbus_mult_rst_l
  port [:u_ctu_clsp_clkgn_fstlog, :jbus_alt_bypsel_l] => :jbus_alt_bypsel_l
  port :shadreg_jdiv_0 => [:u_ctu_clsp_clkgn_fstlog, :clsp_fstlog_corepll_j_0]
  port :shadreg_ddiv_0 => [:u_ctu_clsp_clkgn_fstlog, :clsp_fstlog_corepll_d_0]
  port :shadreg_cdiv_0 => [:u_ctu_clsp_clkgn_fstlog, :clsp_fstlog_corepll_c_0]
  port :shadreg_cdiv_vec => [:u_ctu_clsp_clkgn_fstlog, :cdiv_vec]
  port :shadreg_ddiv_vec => [:u_ctu_clsp_clkgn_fstlog, :ddiv_vec]
  port :shadreg_jdiv_vec => [:u_ctu_clsp_clkgn_fstlog, :jdiv_vec]
  port :stretch_cnt_vec => [:u_ctu_clsp_clkgn_fstlog, :stretch_cnt_vec]
  port :u_ctu_clsp_clkgn_fstlog_bypclksel => [:u_ctu_clsp_clkgn_fstlog, :bypclksel]
  port :se => [:u_ctu_clsp_clkgn_fstlog, :se]
  port :u_ctu_clsp_clkgn_fstlog_si => [:u_ctu_clsp_clkgn_fstlog, :si]
  port :pll_reset_ref_dly1_l => [:u_ctu_clsp_clkgn_fstlog, :pll_reset_ref_l]
  port :start_2clk_early_jl => [:u_ctu_clsp_clkgn_fstlog, :start_clk_jl]
  port :clk_stretch_cnt_val_6 => [:u_ctu_clsp_clkgn_fstlog, :clk_stretch_cnt_val_6]
  port :clk_stretch_cnt_val_odd => [:u_ctu_clsp_clkgn_fstlog, :clk_stretch_cnt_val_odd]
  port :clk_stretch_trig => [:u_ctu_clsp_clkgn_fstlog, :clk_stretch_trig]
  port :pll_clk_out => [:u_ctu_clsp_clkgn_fstlog, :pll_clk_out]
  port :pll_clk_out_l => [:u_ctu_clsp_clkgn_fstlog, :pll_clk_out_l]

  instance :u_ctu_clsp_clkgn_jsyncp, CtuClspClkgnSyncp
  port [:u_ctu_clsp_clkgn_jsyncp, :tx_sync] => :ctu_jbus_tx_sync_cl
  port [:u_ctu_clsp_clkgn_jsyncp, :rx_sync] => :ctu_jbus_rx_sync_cl
  port :cmp_clk => [:u_ctu_clsp_clkgn_jsyncp, :cmp_clk]
  port :start_clk_early_jl => [:u_ctu_clsp_clkgn_jsyncp, :start_clk_early_jl]
  port :coin_cnt_en => [:u_ctu_clsp_clkgn_jsyncp, :coin_cnt_en]
  port :coin_cnt_ld => [:u_ctu_clsp_clkgn_jsyncp, :coin_cnt_ld]
  port :jsync_shadreg_tx0 => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_tx0]
  port :jsync_shadreg_tx1 => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_tx1]
  port :jsync_shadreg_tx2 => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_tx2]
  port :jsync_shadreg_rx0 => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_rx0]
  port :jsync_shadreg_rx1 => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_rx1]
  port :jsync_shadreg_rx2 => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_rx2]
  port :jsync_shadreg_init => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_init]
  port :jsync_shadreg_period => [:u_ctu_clsp_clkgn_jsyncp, :clsp_sync_period]

  instance :u_ctu_clsp_clkgn_dsyncp, CtuClspClkgnSyncp
  port [:u_ctu_clsp_clkgn_dsyncp, :tx_sync] => :ctu_dram_tx_sync_cl
  port [:u_ctu_clsp_clkgn_dsyncp, :rx_sync] => :ctu_dram_rx_sync_cl
  port :cmp_clk => [:u_ctu_clsp_clkgn_dsyncp, :cmp_clk]
  port :start_clk_early_jl => [:u_ctu_clsp_clkgn_dsyncp, :start_clk_early_jl]
  port :coin_cnt_en => [:u_ctu_clsp_clkgn_dsyncp, :coin_cnt_en]
  port :coin_cnt_ld => [:u_ctu_clsp_clkgn_dsyncp, :coin_cnt_ld]
  port :dsync_shadreg_tx0 => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_tx0]
  port :dsync_shadreg_tx1 => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_tx1]
  port :dsync_shadreg_tx2 => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_tx2]
  port :dsync_shadreg_rx0 => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_rx0]
  port :dsync_shadreg_rx1 => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_rx1]
  port :dsync_shadreg_rx2 => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_rx2]
  port :dsync_shadreg_init => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_init]
  port :dsync_shadreg_period => [:u_ctu_clsp_clkgn_dsyncp, :clsp_sync_period]

  instance :u_ctu_clsp_clkgn_ssiclk, CtuClspClkgnSsiclk
  port [:u_ctu_clsp_clkgn_ssiclk, :ctu_jbi_ssiclk] => :ctu_jbi_ssiclk
  port :io_pwron_rst_l => [:u_ctu_clsp_clkgn_ssiclk, :io_pwron_rst_l]
  port :jbus_clk => [:u_ctu_clsp_clkgn_ssiclk, :jbus_clk]
  port :ssiclk_enable => [:u_ctu_clsp_clkgn_ssiclk, :ssiclk_enable]

  instance :u_ctu_clsp_clkgn_clksw_cmp_tck_mux, CtuMux21
  port :jtag_clock_dr => [:u_ctu_clsp_clkgn_clksw_cmp_tck_mux, :d0]
  port :io_tck2 => [:u_ctu_clsp_clkgn_clksw_cmp_tck_mux, :d1]
  port :jtag_clsp_sel_tck2 => [:u_ctu_clsp_clkgn_clksw_cmp_tck_mux, :s]
  port [:u_ctu_clsp_clkgn_clksw_cmp_tck_mux, :z] => :jtag_clock_dr_cmp

  instance :u_ctu_clsp_clkgn_clksw_jbus_tck_mux, CtuMux21
  port :jtag_clock_dr => [:u_ctu_clsp_clkgn_clksw_jbus_tck_mux, :d0]
  port :pll_raw_clk_out => [:u_ctu_clsp_clkgn_clksw_jbus_tck_mux, :d1]
  port :jtag_clsp_sel_tck2 => [:u_ctu_clsp_clkgn_clksw_jbus_tck_mux, :s]
  port [:u_ctu_clsp_clkgn_clksw_jbus_tck_mux, :z] => :jtag_clock_dr_jbus

  instance :u_ctu_clsp_clkgn_clksw_dram_tck_mux, CtuMux21
  port :jtag_clock_dr => [:u_ctu_clsp_clkgn_clksw_dram_tck_mux, :d0]
  port :pll_raw_clk_out => [:u_ctu_clsp_clkgn_clksw_dram_tck_mux, :d1]
  port :jtag_clsp_sel_tck2 => [:u_ctu_clsp_clkgn_clksw_dram_tck_mux, :s]
  port [:u_ctu_clsp_clkgn_clksw_dram_tck_mux, :z] => :jtag_clock_dr_dram

  instance :u_ctu_clsp_clkgn_nstep, CtuClspClkgnNstep
  port [:u_ctu_clsp_clkgn_nstep, :cmp_nstep_sel] => :cmp_nstep_sel
  port [:u_ctu_clsp_clkgn_nstep, :jbus_nstep_sel] => :jbus_nstep_sel
  port [:u_ctu_clsp_clkgn_nstep, :dram_nstep_sel] => :dram_nstep_sel
  port :io_pwron_rst_l => [:u_ctu_clsp_clkgn_nstep, :io_pwron_rst_l]
  port :jtag_clock_dr_cmp => [:u_ctu_clsp_clkgn_nstep, :jtag_clock_dr_cmp]
  port :jtag_clock_dr_dram => [:u_ctu_clsp_clkgn_nstep, :jtag_clock_dr_dram]
  port :jtag_clock_dr_jbus => [:u_ctu_clsp_clkgn_nstep, :jtag_clock_dr_jbus]
  port :jtag_clsp_force_cken_jbus => [:u_ctu_clsp_clkgn_nstep, :jtag_clsp_force_cken_jbus]
  port :jtag_clsp_force_cken_dram => [:u_ctu_clsp_clkgn_nstep, :jtag_clsp_force_cken_dram]
  port :jtag_clsp_force_cken_cmp => [:u_ctu_clsp_clkgn_nstep, :jtag_clsp_force_cken_cmp]
  port :jtag_nstep_count => [:u_ctu_clsp_clkgn_nstep, :jtag_nstep_count]
  port :jtag_nstep_domain => [:u_ctu_clsp_clkgn_nstep, :jtag_nstep_domain]
  port :jtag_nstep_vld => [:u_ctu_clsp_clkgn_nstep, :jtag_nstep_vld]
  port :cmp_gclk_byp_int => [:u_ctu_clsp_clkgn_nstep, :cmp_gclk_bypass]
  port :dram_gclk_byp_int => [:u_ctu_clsp_clkgn_nstep, :dram_gclk_bypass]
  port :jbus_gclk_byp_int => [:u_ctu_clsp_clkgn_nstep, :jbus_gclk_bypass]
  port :dft_clsp_nstep_capture_l => [:u_ctu_clsp_clkgn_nstep, :capture_l]
  port :start_clk_early_jl => [:u_ctu_clsp_clkgn_nstep, :start_clk_early_jl]
  port :testmode_l => [:u_ctu_clsp_clkgn_nstep, :testmode_l]
  port :shadreg_div_cmult => [:u_ctu_clsp_clkgn_nstep, :shadreg_div_cmult]
  port :shadreg_div_jmult => [:u_ctu_clsp_clkgn_nstep, :shadreg_div_jmult]
  port :shadreg_div_dmult => [:u_ctu_clsp_clkgn_nstep, :shadreg_div_dmult]

  instance :u_ctu_clsp_clkgn_clksw, CtuClspClkgnClksw
  port [:u_ctu_clsp_clkgn_clksw, :cmp_tst_clk] => :cmp_tst_clk
  port [:u_ctu_clsp_clkgn_clksw, :cmp_clk_sel] => :cmp_clk_sel
  port [:u_ctu_clsp_clkgn_clksw, :dram_tst_clk] => :dram_tst_clk
  port [:u_ctu_clsp_clkgn_clksw, :dram_clk_sel] => :dram_clk_sel
  port [:u_ctu_clsp_clkgn_clksw, :jbus_tst_clk] => :jbus_tst_clk
  port [:u_ctu_clsp_clkgn_clksw, :jbus_clk_sel] => :jbus_clk_sel
  port :io_pwron_rst_l => [:u_ctu_clsp_clkgn_clksw, :io_pwron_rst_l]
  port :jtag_clock_dr_cmp => [:u_ctu_clsp_clkgn_clksw, :jtag_clock_dr_cmp]
  port :jtag_clock_dr_jbus => [:u_ctu_clsp_clkgn_clksw, :jtag_clock_dr_jbus]
  port :jtag_clock_dr_dram => [:u_ctu_clsp_clkgn_clksw, :jtag_clock_dr_dram]
  port :dft_clsp_nstep_capture_l => [:u_ctu_clsp_clkgn_clksw, :capture_l]
  port :jtag_clsp_sel_cpu => [:u_ctu_clsp_clkgn_clksw, :jtag_clsp_sel_cpu]
  port :jtag_clsp_sel_dram => [:u_ctu_clsp_clkgn_clksw, :jtag_clsp_sel_dram]
  port :jtag_clsp_sel_jbus => [:u_ctu_clsp_clkgn_clksw, :jtag_clsp_sel_jbus]
  port :jbus_alt_bypsel_l => [:u_ctu_clsp_clkgn_clksw, :jbus_alt_bypsel_l]
  port :cmp_div_bypass => [:u_ctu_clsp_clkgn_clksw, :cmp_div_bypass]
  port :cmp_gclk_byp => [:u_ctu_clsp_clkgn_clksw, :cmp_gclk_bypass]
  port :jbus_div_bypass => [:u_ctu_clsp_clkgn_clksw, :jbus_div_bypass]
  port :jbus_gclk_byp => [:u_ctu_clsp_clkgn_clksw, :jbus_gclk_bypass]
  port :dram_gclk_byp => [:u_ctu_clsp_clkgn_clksw, :dram_gclk_bypass]
  port :testmode_l => [:u_ctu_clsp_clkgn_clksw, :testmode_l]
  port :cmp_nstep_sel => [:u_ctu_clsp_clkgn_clksw, :cmp_nstep_sel]
  port :jbus_nstep_sel => [:u_ctu_clsp_clkgn_clksw, :jbus_nstep_sel]
  port :dram_nstep_sel => [:u_ctu_clsp_clkgn_clksw, :dram_nstep_sel]

  instance :u_ctu_clsp_clkgn_mux_dram0_gated, BwU1Inv5x
  port [:u_ctu_clsp_clkgn_mux_dram0_gated, :z] => :dram_gclk_byp
  port :dram_gclk_byp_inv => [:u_ctu_clsp_clkgn_mux_dram0_gated, :a]

  instance :u_ctu_clsp_clkgn_mux_dram1_gated, BwU1Inv5x
  port [:u_ctu_clsp_clkgn_mux_dram1_gated, :z] => :dram_gclk_byp_pre
  port :dram_gclk_byp_inv => [:u_ctu_clsp_clkgn_mux_dram1_gated, :a]

  instance :u_ctu_clsp_clkgn_mux_dram2_gated, BwU1Ckbuf30x
  port [:u_ctu_clsp_clkgn_mux_dram2_gated, :clk] => :dram_gclk_byp_int
  port :dram_gclk_byp_pre => [:u_ctu_clsp_clkgn_mux_dram2_gated, :rclk]

  instance :u_ctu_clsp_clkgn_mux_jbus0_gated, BwU1Inv5x
  port [:u_ctu_clsp_clkgn_mux_jbus0_gated, :z] => :jbus_gclk_byp
  port :jbus_gclk_byp_inv => [:u_ctu_clsp_clkgn_mux_jbus0_gated, :a]

  instance :u_ctu_clsp_clkgn_mux_jbus1_gated, BwU1Inv5x
  port [:u_ctu_clsp_clkgn_mux_jbus1_gated, :z] => :jbus_gclk_byp_pre
  port :jbus_gclk_byp_inv => [:u_ctu_clsp_clkgn_mux_jbus1_gated, :a]

  instance :u_ctu_clsp_clkgn_mux_jbus2_gated, BwU1Ckbuf30x
  port [:u_ctu_clsp_clkgn_mux_jbus2_gated, :clk] => :jbus_gclk_byp_int
  port :jbus_gclk_byp_pre => [:u_ctu_clsp_clkgn_mux_jbus2_gated, :rclk]

  instance :u_ctu_clsp_clkgn_mux_cmp0_gated, BwU1Inv5x
  port [:u_ctu_clsp_clkgn_mux_cmp0_gated, :z] => :cmp_gclk_byp
  port :cmp_gclk_byp_inv => [:u_ctu_clsp_clkgn_mux_cmp0_gated, :a]

  instance :u_ctu_clsp_clkgn_mux_cmp1_gated, BwU1Inv5x
  port [:u_ctu_clsp_clkgn_mux_cmp1_gated, :z] => :cmp_gclk_byp_pre
  port :cmp_gclk_byp_inv => [:u_ctu_clsp_clkgn_mux_cmp1_gated, :a]

  instance :u_ctu_clsp_clkgn_mux_cmp2_gated, BwClkClCtu2xcmp
  port [:u_ctu_clsp_clkgn_mux_cmp2_gated, :bw_pll_2x_clk_local] => :cmp_gclk_byp_int
  port :cmp_gclk_byp_pre => [:u_ctu_clsp_clkgn_mux_cmp2_gated, :bw_pll_2xclk]

  instance :u_ctu_clsp_clkgn_mux, BwCtuClkSyncMux
  port :jbus_div0 => [:u_ctu_clsp_clkgn_mux, :jbus_div0]
  port :jbus_tst_clk => [:u_ctu_clsp_clkgn_mux, :jbus_clk_mux_0]
  port :jbus_clk_sel => [:u_ctu_clsp_clkgn_mux, :tcu_sel_jbus]
  port :jbus_div1 => [:u_ctu_clsp_clkgn_mux, :jbus_div1]
  port :dram_tst_clk => [:u_ctu_clsp_clkgn_mux, :dram_clk_mux_0]
  port :dram_div0 => [:u_ctu_clsp_clkgn_mux, :dram_div0]
  port :dram_div1 => [:u_ctu_clsp_clkgn_mux, :dram_div1]
  port :dram_clk_sel => [:u_ctu_clsp_clkgn_mux, :tcu_sel_dram]
  port :cmp_clk_sel => [:u_ctu_clsp_clkgn_mux, :tcu_sel_cpu]
  port :pll_clk_out_pre => [:u_ctu_clsp_clkgn_mux, :pll_clk_out]
  port :cmp_div1 => [:u_ctu_clsp_clkgn_mux, :cmp_div1]
  port :cmp_div0 => [:u_ctu_clsp_clkgn_mux, :cmp_div0]
  port :cmp_tst_clk => [:u_ctu_clsp_clkgn_mux, :cmp_clk_mux_0]
  port [:u_ctu_clsp_clkgn_mux, :cmp_gclk_byp] => :cmp_gclk_byp_inv
  port [:u_ctu_clsp_clkgn_mux, :dram_gclk_byp] => :dram_gclk_byp_inv
  port [:u_ctu_clsp_clkgn_mux, :jbus_gclk_byp] => :jbus_gclk_byp_inv
  port :pll_clk_out_pre_l => [:u_ctu_clsp_clkgn_mux, :pll_clk_out_l]
  port [:u_ctu_clsp_clkgn_mux, :cmp_gclk_out] => :cmp_gclk_out
  port [:u_ctu_clsp_clkgn_mux, :dram_gclk_out] => :dram_gclk_out
  port [:u_ctu_clsp_clkgn_mux, :jbus_gclk_out] => :jbus_gclk_out
  port [:u_ctu_clsp_clkgn_mux, :jbus_gclk_dup_out] => :jbus_gclk_dup_out
  port :u_ctu_clsp_clkgn_mux_jbus_gclk_dupl_mux_0 => [:u_ctu_clsp_clkgn_mux, :jbus_gclk_dupl_mux_0]
  port :jbus_dup_div0 => [:u_ctu_clsp_clkgn_mux, :jbus_dup_div0]
  port :u_ctu_clsp_clkgn_mux_jbus_dup_div1 => [:u_ctu_clsp_clkgn_mux, :jbus_dup_div1]
  port :u_ctu_clsp_clkgn_mux_tcu_sel_jbus_dup => [:u_ctu_clsp_clkgn_mux, :tcu_sel_jbus_dup]

  instance :u_ctu_clsp_clkgn_shadreg, CtuClspClkgnShadreg
  port :physical_accelerate => [:u_ctu_clsp_clkgn_shadreg, :physical_accelerate]
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_rx2] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx2
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_rx1] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx1
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_rx0] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx0
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_tx2] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx2
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_tx1] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx1
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_tx0] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx0
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_period] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_period
  port [:u_ctu_clsp_clkgn_shadreg, :jsync_shadreg_init] => :u_ctu_clsp_clkgn_shadreg_jsync_shadreg_init
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_rx2] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx2
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_rx1] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx1
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_rx0] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx0
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_tx2] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx2
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_tx1] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx1
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_tx0] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx0
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_period] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_period
  port [:u_ctu_clsp_clkgn_shadreg, :dsync_shadreg_init] => :u_ctu_clsp_clkgn_shadreg_dsync_shadreg_init
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_cdiv_vec] => :u_ctu_clsp_clkgn_shadreg_shadreg_cdiv_vec
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_cdiv_0] => :shadreg_cdiv_0
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_ddiv_vec] => :u_ctu_clsp_clkgn_shadreg_shadreg_ddiv_vec
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_ddiv_0] => :shadreg_ddiv_0
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_jdiv_vec] => :u_ctu_clsp_clkgn_shadreg_shadreg_jdiv_vec
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_jdiv_0] => :shadreg_jdiv_0
  port [:u_ctu_clsp_clkgn_shadreg, :cmp_grst_cl_l] => :cmp_grst_cl_l
  port [:u_ctu_clsp_clkgn_shadreg, :cmp_dbginit_cl_l] => :cmp_dbginit_cl_l
  port [:u_ctu_clsp_clkgn_shadreg, :a_grst_dl] => :a_grst_dl
  port [:u_ctu_clsp_clkgn_shadreg, :a_dbginit_dl] => :a_dbginit_dl
  port [:u_ctu_clsp_clkgn_shadreg, :de_grst_dsync_edge_dl] => :de_grst_dsync_edge_dl
  port [:u_ctu_clsp_clkgn_shadreg, :de_grst_jsync_edge] => :de_grst_jsync_edge
  port [:u_ctu_clsp_clkgn_shadreg, :de_dbginit_dsync_edge_dl] => :de_dbginit_dsync_edge_dl
  port [:u_ctu_clsp_clkgn_shadreg, :de_dbginit_jsync_edge] => :de_dbginit_jsync_edge
  port [:u_ctu_clsp_clkgn_shadreg, :coin_cnt_en] => :coin_cnt_en
  port [:u_ctu_clsp_clkgn_shadreg, :coin_cnt_ld] => :coin_cnt_ld
  port [:u_ctu_clsp_clkgn_shadreg, :coin_edge] => :coin_edge
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_div_jmult] => :u_ctu_clsp_clkgn_shadreg_shadreg_div_jmult
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_div_dmult] => :u_ctu_clsp_clkgn_shadreg_shadreg_div_dmult
  port [:u_ctu_clsp_clkgn_shadreg, :shadreg_div_cmult] => :u_ctu_clsp_clkgn_shadreg_shadreg_div_cmult
  port :io_pwron_rst_l => [:u_ctu_clsp_clkgn_shadreg, :io_pwron_rst_l]
  port :se => [:u_ctu_clsp_clkgn_shadreg, :se]
  port :start_clk_early_jl => [:u_ctu_clsp_clkgn_shadreg, :start_clk_early_jl]
  port :start_clk_cl => [:u_ctu_clsp_clkgn_shadreg, :start_clk_cl]
  port :cmp_clk => [:u_ctu_clsp_clkgn_shadreg, :cmp_clk]
  port :jbus_tx_sync => [:u_ctu_clsp_clkgn_shadreg, :jbus_tx_sync]
  port :ctu_dram_tx_sync_early => [:u_ctu_clsp_clkgn_shadreg, :ctu_dram_tx_sync_early]
  port :a_dbginit_cl => [:u_ctu_clsp_clkgn_shadreg, :a_dbginit_cl]
  port :de_dbginit_cl => [:u_ctu_clsp_clkgn_shadreg, :de_dbginit_cl]
  port :de_grst_cl => [:u_ctu_clsp_clkgn_shadreg, :de_grst_cl]
  port :a_grst_cl => [:u_ctu_clsp_clkgn_shadreg, :a_grst_cl]
  port :dram_a_grst_cl => [:u_ctu_clsp_clkgn_shadreg, :dram_a_grst_cl]
  port :update_shadow_cl => [:u_ctu_clsp_clkgn_shadreg, :update_shadow_cl]
  port :u_ctu_clsp_clkgn_shadreg_jtag_ctu_bypass_mode => [:u_ctu_clsp_clkgn_shadreg, :jtag_ctu_bypass_mode]
  port :jsync_reg_rx2 => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_rx2]
  port :jsync_reg_rx1 => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_rx1]
  port :jsync_reg_rx0 => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_rx0]
  port :jsync_reg_tx2 => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_tx2]
  port :jsync_reg_tx1 => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_tx1]
  port :jsync_reg_tx0 => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_tx0]
  port :jsync_reg_period => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_period]
  port :jsync_reg_init => [:u_ctu_clsp_clkgn_shadreg, :jsync_reg_init]
  port :dsync_reg_rx2 => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_rx2]
  port :dsync_reg_rx1 => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_rx1]
  port :dsync_reg_rx0 => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_rx0]
  port :dsync_reg_tx2 => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_tx2]
  port :dsync_reg_tx1 => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_tx1]
  port :dsync_reg_tx0 => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_tx0]
  port :dsync_reg_period => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_period]
  port :dsync_reg_init => [:u_ctu_clsp_clkgn_shadreg, :dsync_reg_init]
  port :reg_div_cmult => [:u_ctu_clsp_clkgn_shadreg, :reg_div_cmult]
  port :reg_div_jmult => [:u_ctu_clsp_clkgn_shadreg, :reg_div_jmult]
  port :reg_div_dmult => [:u_ctu_clsp_clkgn_shadreg, :reg_div_dmult]
  port :reg_cdiv_0 => [:u_ctu_clsp_clkgn_shadreg, :reg_cdiv_0]
  port :reg_cdiv_vec => [:u_ctu_clsp_clkgn_shadreg, :reg_cdiv_vec]
  port :reg_ddiv_0 => [:u_ctu_clsp_clkgn_shadreg, :reg_ddiv_0]
  port :reg_ddiv_vec => [:u_ctu_clsp_clkgn_shadreg, :reg_ddiv_vec]
  port :reg_jdiv_0 => [:u_ctu_clsp_clkgn_shadreg, :reg_jdiv_0]
  port :reg_jdiv_vec => [:u_ctu_clsp_clkgn_shadreg, :reg_jdiv_vec]

  behavior do
    u_ctu_clsp_clkgn_fstlog_bypclksel <= jtag_clsp_sel_jbus[2]
    u_ctu_clsp_clkgn_fstlog_si <= lit(0, width: 1)
    u_ctu_clsp_clkgn_mux_jbus_gclk_dupl_mux_0 <= lit(0, width: 1)
    u_ctu_clsp_clkgn_mux_jbus_dup_div1 <= lit(0, width: 1)
    u_ctu_clsp_clkgn_mux_tcu_sel_jbus_dup <= lit(1, width: 1)
    jsync_shadreg_rx2 <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx2
    jsync_shadreg_rx1 <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx1
    jsync_shadreg_rx0 <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_rx0
    jsync_shadreg_tx2 <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx2
    jsync_shadreg_tx1 <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx1
    jsync_shadreg_tx0 <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_tx0
    jsync_shadreg_period <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_period
    jsync_shadreg_init <= u_ctu_clsp_clkgn_shadreg_jsync_shadreg_init
    dsync_shadreg_rx2 <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx2
    dsync_shadreg_rx1 <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx1
    dsync_shadreg_rx0 <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_rx0
    dsync_shadreg_tx2 <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx2
    dsync_shadreg_tx1 <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx1
    dsync_shadreg_tx0 <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_tx0
    dsync_shadreg_period <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_period
    dsync_shadreg_init <= u_ctu_clsp_clkgn_shadreg_dsync_shadreg_init
    shadreg_cdiv_vec <= u_ctu_clsp_clkgn_shadreg_shadreg_cdiv_vec
    shadreg_ddiv_vec <= u_ctu_clsp_clkgn_shadreg_shadreg_ddiv_vec
    shadreg_jdiv_vec <= u_ctu_clsp_clkgn_shadreg_shadreg_jdiv_vec
    shadreg_div_jmult <= u_ctu_clsp_clkgn_shadreg_shadreg_div_jmult
    shadreg_div_dmult <= u_ctu_clsp_clkgn_shadreg_shadreg_div_dmult
    shadreg_div_cmult <= u_ctu_clsp_clkgn_shadreg_shadreg_div_cmult
    u_ctu_clsp_clkgn_shadreg_jtag_ctu_bypass_mode <= jtag_clsp_sel_jbus[2]
  end
end
