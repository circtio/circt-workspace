# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu.v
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

# design/sys/iop/ctu/rtl/ctu.v:31 (fixed configuration)
class Ctu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu"
  end

  input :phase_10ps
  input :physical_accelerate
  input :physical_dram_queue_empty
  input :physical_rng_step
  input :pll_raw_clock
  input :pll_vco_clock
  output :pll_feedback
  output :pll_bypassed
  output :pll_reset_n
  output :tap_iob_vld
  output :tap_iob_stall
  output :tap_iob_data, width: 8
  output :pscan_select
  output :jbus_grst_out_l
  output :jbus_gdbginit_out_l
  output :jbus_gclk_out
  output :jbus_gclk_dup_out
  output :jbus_arst_l
  output :jbus_adbginit_l
  output :global_scan_bypass_en
  output :dram_grst_out_l
  output :dram_gdbginit_out_l
  output :dram_gclk_out
  output :dram_arst_l
  output :dram_adbginit_l
  output :ctu_tst_scan_disable
  output :ctu_spc_sscan_tid, width: 4
  output :ctu_spc_const_maskid, width: 8
  output :ctu_spc7_tck
  output :ctu_spc7_sscan_se
  output :ctu_spc7_mbisten
  output :ctu_spc7_cmp_cken
  output :ctu_spc6_tck
  output :ctu_spc6_sscan_se
  output :ctu_spc6_mbisten
  output :ctu_spc6_cmp_cken
  output :ctu_spc5_tck
  output :ctu_spc5_sscan_se
  output :ctu_spc5_mbisten
  output :ctu_spc5_cmp_cken
  output :ctu_spc4_tck
  output :ctu_spc4_sscan_se
  output :ctu_spc4_mbisten
  output :ctu_spc4_cmp_cken
  output :ctu_spc3_tck
  output :ctu_spc3_sscan_se
  output :ctu_spc3_mbisten
  output :ctu_spc3_cmp_cken
  output :ctu_spc2_tck
  output :ctu_spc2_sscan_se
  output :ctu_spc2_mbisten
  output :ctu_spc2_cmp_cken
  output :ctu_spc1_tck
  output :ctu_spc1_sscan_se
  output :ctu_spc1_mbisten
  output :ctu_spc1_cmp_cken
  output :ctu_spc0_tck
  output :ctu_spc0_sscan_se
  output :ctu_spc0_mbisten
  output :ctu_spc0_cmp_cken
  output :ctu_sctag3_mbisten
  output :ctu_sctag3_cmp_cken
  output :ctu_sctag2_mbisten
  output :ctu_sctag2_cmp_cken
  output :ctu_sctag1_mbisten
  output :ctu_sctag1_cmp_cken
  output :ctu_sctag0_mbisten
  output :ctu_sctag0_cmp_cken
  output :ctu_scdata3_cmp_cken
  output :ctu_scdata2_cmp_cken
  output :ctu_scdata1_cmp_cken
  output :ctu_scdata0_cmp_cken
  output :ctu_pads_sscan_update
  output :ctu_pads_so
  output :ctu_pads_bso
  output :ctu_misc_update_dr
  output :ctu_misc_shift_dr
  output :ctu_misc_mode_ctl
  output :ctu_misc_jbus_cken
  output :ctu_misc_hiz_l
  output :ctu_misc_clock_dr
  output :ctu_jbusr_update_dr
  output :ctu_jbusr_shift_dr
  output :ctu_jbusr_mode_ctl
  output :ctu_jbusr_jbus_cken
  output :ctu_jbusr_hiz_l
  output :ctu_jbusr_clock_dr
  output :ctu_jbusl_update_dr
  output :ctu_jbusl_shift_dr
  output :ctu_jbusl_mode_ctl
  output :ctu_jbusl_jbus_cken
  output :ctu_jbusl_hiz_l
  output :ctu_jbusl_clock_dr
  output :ctu_jbi_jbus_cken
  output :ctu_jbi_cmp_cken
  output :ctu_iob_wake_thr
  output :ctu_iob_resetstat_wr
  output :ctu_iob_resetstat, width: 3
  output :ctu_iob_jbus_cken
  output :ctu_iob_cmp_cken
  output :ctu_io_tsr_testio, width: 2
  output :ctu_io_tdo_en
  output :ctu_io_tdo
  output :ctu_io_j_err
  output :ctu_io_clkobs, width: 2
  output :ctu_global_snap
  output :ctu_fpu_so
  output :ctu_fpu_cmp_cken
  output :ctu_efc_updatedr
  output :ctu_efc_tck
  output :ctu_efc_shiftdr
  output :ctu_efc_rowaddr, width: 7
  output :ctu_efc_read_mode, width: 3
  output :ctu_efc_read_en
  output :ctu_efc_jbus_cken
  output :ctu_efc_fuse_bypass
  output :ctu_efc_dest_sample
  output :ctu_efc_data_in
  output :ctu_efc_coladdr, width: 5
  output :ctu_efc_capturedr
  output :ctu_dram_selfrsh
  output :ctu_dram13_jbus_cken
  output :ctu_dram13_dram_cken
  output :ctu_dram13_cmp_cken
  output :ctu_dram02_jbus_cken
  output :ctu_dram02_dram_cken
  output :ctu_dram02_cmp_cken
  output :ctu_dll3_byp_val, width: 5
  output :ctu_dll3_byp_l
  output :ctu_dll2_byp_val, width: 5
  output :ctu_dll2_byp_l
  output :ctu_dll1_byp_val, width: 5
  output :ctu_dll1_byp_l
  output :ctu_dll0_byp_val, width: 5
  output :ctu_dll0_byp_l
  output :ctu_debug_update_dr
  output :ctu_debug_shift_dr
  output :ctu_debug_mode_ctl
  output :ctu_debug_hiz_l
  output :ctu_debug_clock_dr
  output :ctu_ddr_testmode_l
  output :ctu_ddr3_update_dr
  output :ctu_ddr3_shift_dr
  output :ctu_ddr3_mode_ctl
  output :ctu_ddr3_iodll_rst_l
  output :ctu_ddr3_hiz_l
  output :ctu_ddr3_dram_cken
  output :ctu_ddr3_dll_delayctr, width: 3
  output :ctu_ddr3_clock_dr
  output :ctu_ddr2_update_dr
  output :ctu_ddr2_shift_dr
  output :ctu_ddr2_mode_ctl
  output :ctu_ddr2_iodll_rst_l
  output :ctu_ddr2_hiz_l
  output :ctu_ddr2_dram_cken
  output :ctu_ddr2_dll_delayctr, width: 3
  output :ctu_ddr2_clock_dr
  output :ctu_ddr1_update_dr
  output :ctu_ddr1_shift_dr
  output :ctu_ddr1_mode_ctl
  output :ctu_ddr1_iodll_rst_l
  output :ctu_ddr1_hiz_l
  output :ctu_ddr1_dram_cken
  output :ctu_ddr1_dll_delayctr, width: 3
  output :ctu_ddr1_clock_dr
  output :ctu_ddr0_update_dr
  output :ctu_ddr0_shift_dr
  output :ctu_ddr0_mode_ctl
  output :ctu_ddr0_iodll_rst_l
  output :ctu_ddr0_hiz_l
  output :ctu_ddr0_dram_cken
  output :ctu_ddr0_dll_delayctr, width: 3
  output :ctu_ddr0_clock_dr
  output :ctu_dbg_jbus_cken
  output :ctu_ccx_cmp_cken
  output :cmp_gdbginit_out_l
  output :cmp_gclk_out
  output :cmp_arst_l
  output :cmp_adbginit_l
  output :clsp_iob_vld
  output :clsp_iob_stall
  output :clsp_iob_data, width: 4
  output :afo_tsr_dout, width: 8
  output :afo_rt_data_out, width: 32
  output :afo_rt_ack
  output :afo_rng_data
  output :afo_rng_clk
  output :ctu_tst_pre_grst_l
  output :global_shift_enable
  output :ctu_tst_scanmode
  output :ctu_tst_macrotest
  output :ctu_tst_short_chain
  output :ctu_efc_read_start
  output :ctu_jbi_ssiclk
  output :ctu_dram_rx_sync_out
  output :ctu_dram_tx_sync_out
  output :ctu_jbus_rx_sync_out
  output :ctu_jbus_tx_sync_out
  output :cmp_grst_out_l
  input :spc7_ctu_sscan_out
  input :spc7_ctu_mbisterr
  input :spc7_ctu_mbistdone
  input :spc6_ctu_sscan_out
  input :spc6_ctu_mbisterr
  input :spc6_ctu_mbistdone
  input :spc5_ctu_sscan_out
  input :spc5_ctu_mbisterr
  input :spc5_ctu_mbistdone
  input :spc4_ctu_sscan_out
  input :spc4_ctu_mbisterr
  input :spc4_ctu_mbistdone
  input :spc3_ctu_sscan_out
  input :spc3_ctu_mbisterr
  input :spc3_ctu_mbistdone
  input :spc2_ctu_sscan_out
  input :spc2_ctu_mbisterr
  input :spc2_ctu_mbistdone
  input :spc1_ctu_sscan_out
  input :spc1_ctu_mbisterr
  input :spc1_ctu_mbistdone
  input :spc0_ctu_sscan_out
  input :spc0_ctu_mbisterr
  input :spc0_ctu_mbistdone
  input :sctag3_ctu_tr
  input :sctag3_ctu_mbisterr
  input :sctag3_ctu_mbistdone
  input :sctag2_ctu_tr
  input :sctag2_ctu_serial_scan_in
  input :sctag2_ctu_mbisterr
  input :sctag2_ctu_mbistdone
  input :sctag1_ctu_tr
  input :sctag1_ctu_mbisterr
  input :sctag1_ctu_mbistdone
  input :sctag0_ctu_tr
  input :sctag0_ctu_mbisterr
  input :sctag0_ctu_mbistdone
  input :pads_ctu_si
  input :pads_ctu_bsi
  input :jbus_grst_l
  input :jbus_gclk_dup
  input :jbus_gclk_cts
  input :jbus_gclk
  input :jbi_ctu_tr
  input :iob_tap_vld
  input :iob_tap_stall
  input :iob_tap_data, width: 8
  input :iob_ctu_tr
  input :iob_ctu_l2_tr
  input :iob_ctu_coreavail, width: 8
  input :iob_clsp_vld
  input :iob_clsp_stall
  input :iob_clsp_data, width: 4
  input :io_vreg_selbg_l
  input :io_vdda_tsr
  input :io_vdda_rng
  input :io_vdda_pll
  input :io_trst_l
  input :io_tms
  input :io_test_mode
  input :io_tdi
  input :io_tck2
  input :io_tck
  input :io_pwron_rst_l
  input :io_pll_char_in
  input :io_j_rst_l
  input :io_do_bist
  input :io_clk_stretch
  input :efc_ctu_data_out
  input :dram_gclk_cts
  input :dram13_ctu_tr
  input :dram02_ctu_tr
  input :dll3_ctu_ctrl, width: 5
  input :dll2_ctu_ctrl, width: 5
  input :dll1_ctu_ctrl, width: 5
  input :dll0_ctu_ctrl, width: 5
  input :ddr3_ctu_dll_overflow
  input :ddr3_ctu_dll_lock
  input :ddr2_ctu_dll_overflow
  input :ddr2_ctu_dll_lock
  input :ddr1_ctu_dll_overflow
  input :ddr1_ctu_dll_lock
  input :ddr0_ctu_dll_overflow
  input :ddr0_ctu_dll_lock
  input :cmp_gclk_cts
  input :cmp_gclk
  input :afi_tsr_tsel, width: 8
  input :afi_tsr_div, width: 9
  input :afi_rt_valid
  input :afi_rt_read_write
  input :afi_rt_high_low
  input :afi_rt_data_in, width: 32
  input :afi_rt_addr_data
  input :afi_rng_ctl, width: 3
  input :afi_pll_div2, width: 6
  input :afi_pll_clamp_fltr
  input :afi_pll_char_mode
  input :afi_bypass_mode
  input :afi_bist_mode
  input :afi_pll_trst_l
  input :afi_tsr_mode
  input :io_j_clk, width: 2

  wire :clsp_bist_ctrl, width: 6
  wire :clsp_bist_dobist
  wire :clsp_bist_type
  wire :cmp_clk
  wire :cmp_gclk_int
  wire :cmp_grst_l
  wire :cmp_grst_pipe1_l
  wire :cmp_grst_pipe2_l
  wire :cmp_pre_rst_l
  wire :cmp_rst_l
  wire :ctu_ddr0_iodll_rst_l_tmp
  wire :ctu_ddr1_iodll_rst_l_tmp
  wire :ctu_ddr2_iodll_rst_l_tmp
  wire :ctu_ddr3_iodll_rst_l_tmp
  wire :ctu_dram_tx_sync_early
  wire :ctu_sel_cpu, width: 3
  wire :ctu_sel_dram, width: 3
  wire :ctu_sel_jbus, width: 3
  wire :dft_clsp_nstep_capture_l
  wire :dft_ctu_scan_disable
  wire :dft_pin_pscan_l
  wire :dft_pll_arst_l
  wire :dft_pll_clamp_fltr
  wire :dft_pll_div2, width: 6
  wire :dft_pll_testmode
  wire :dft_rng_rst_l
  wire :dft_rng_vctrl, width: 3
  wire :dft_tdo
  wire :dft_tsr_div, width: 9
  wire :dft_tsr_reset_l
  wire :dft_tsr_tsel, width: 8
  wire :dft_wake_thr
  wire :dram_gclk_int
  wire :jbus_clk
  wire :jbus_gclk_int
  wire :jbus_rst_l
  wire :jbus_rx_sync
  wire :jbus_tx_sync
  wire :jtag_clock_dr
  wire :jtag_clsp_force_cken_cmp
  wire :jtag_clsp_force_cken_dram
  wire :jtag_clsp_force_cken_jbus
  wire :jtag_clsp_ignore_wrm_rst
  wire :jtag_clsp_sel_tck2
  wire :jtag_clsp_stop_id, width: 6
  wire :jtag_clsp_stop_id_vld
  wire :jtag_id, width: 4
  wire :jtag_nstep_count, width: 4
  wire :jtag_nstep_domain, width: 3
  wire :jtag_nstep_vld
  wire :mask_major_id, width: 4
  wire :mask_minor_id, width: 4
  wire :pll_bypass
  wire :pll_clk_out
  wire :pll_clk_out_l
  wire :pll_clk_out_pre
  wire :pll_clk_out_pre_l
  wire :pll_raw_clk_out
  wire :pll_reset_ref_l
  wire :se
  wire :start_clk_early_jl
  wire :start_clk_jl
  wire :tck_cts
  wire :tck_l_cts
  wire :testmode_l
  wire :MT_long_chain_so_0
  wire :ctu_clsp_ctu_spc_const_maskid, width: 8
  wire :ctu_clsp_ctu_iob_resetstat, width: 3
  wire :ctu_clsp_ctu_dll3_byp_val, width: 5
  wire :ctu_clsp_ctu_dll2_byp_val, width: 5
  wire :ctu_clsp_ctu_dll1_byp_val, width: 5
  wire :ctu_clsp_ctu_dll0_byp_val, width: 5
  wire :ctu_clsp_ctu_ddr3_dll_delayctr, width: 3
  wire :ctu_clsp_ctu_ddr2_dll_delayctr, width: 3
  wire :ctu_clsp_ctu_ddr1_dll_delayctr, width: 3
  wire :ctu_clsp_ctu_ddr0_dll_delayctr, width: 3
  wire :ctu_clsp_clsp_iob_data, width: 4
  wire :ctu_clsp_clsp_bist_ctrl, width: 6
  wire :ctu_dft_tap_iob_data, width: 8
  wire :ctu_dft_rt_data_out, width: 32
  wire :ctu_dft_jtag_nstep_domain, width: 3
  wire :ctu_dft_jtag_nstep_count, width: 4
  wire :ctu_dft_jtag_clsp_stop_id, width: 6
  wire :ctu_dft_dft_tsr_tsel, width: 8
  wire :ctu_dft_dft_tsr_div, width: 9
  wire :ctu_dft_dft_rng_vctrl, width: 3
  wire :ctu_dft_dft_pll_div2, width: 6
  wire :ctu_dft_ctu_spc_sscan_tid, width: 4
  wire :ctu_dft_ctu_sel_jbus, width: 3
  wire :ctu_dft_ctu_sel_dram, width: 3
  wire :ctu_dft_ctu_sel_cpu, width: 3
  wire :ctu_dft_ctu_efc_rowaddr, width: 7
  wire :ctu_dft_ctu_efc_read_mode, width: 3
  wire :ctu_dft_ctu_efc_coladdr, width: 5
  wire :u_pll_pll_sys_clk, width: 2
  wire :u_pll_pll_div1, width: 6
  wire :u_pll_pll_div3, width: 6
  wire :u_pll_pll_char_out, width: 2
  wire :u_tsr_dout, width: 8
  wire :u_tsr_testio, width: 2
  wire :u_jbus_header_si
  wire :u_jbus_header_gdbginit_l
  wire :u_jbus_header_cluster_cken
  wire :u_jbus_header_adbginit_l
  wire :u_cmp_header_si
  wire :u_cmp_header_se
  wire :u_cmp_header_gdbginit_l
  wire :u_cmp_header_cluster_cken
  wire :u_cmp_header_adbginit_l
  wire :u_sync_header_si
  wire :u_revision_jtag_id, width: 4
  wire :u_revision_mask_major_id, width: 4
  wire :u_revision_mask_minor_id, width: 4

  instance :u_ctu_ddr0_iodll_rst_l_or2_ecobug, CtuOr2
  port [:u_ctu_ddr0_iodll_rst_l_or2_ecobug, :z] => :ctu_ddr0_iodll_rst_l
  port :ctu_ddr0_iodll_rst_l_tmp => [:u_ctu_ddr0_iodll_rst_l_or2_ecobug, :a]
  port :ctu_tst_scanmode => [:u_ctu_ddr0_iodll_rst_l_or2_ecobug, :b]

  instance :u_ctu_ddr1_iodll_rst_l_or2_ecobug, CtuOr2
  port [:u_ctu_ddr1_iodll_rst_l_or2_ecobug, :z] => :ctu_ddr1_iodll_rst_l
  port :ctu_ddr1_iodll_rst_l_tmp => [:u_ctu_ddr1_iodll_rst_l_or2_ecobug, :a]
  port :ctu_tst_scanmode => [:u_ctu_ddr1_iodll_rst_l_or2_ecobug, :b]

  instance :u_ctu_ddr2_iodll_rst_l_or2_ecobug, CtuOr2
  port [:u_ctu_ddr2_iodll_rst_l_or2_ecobug, :z] => :ctu_ddr2_iodll_rst_l
  port :ctu_ddr2_iodll_rst_l_tmp => [:u_ctu_ddr2_iodll_rst_l_or2_ecobug, :a]
  port :ctu_tst_scanmode => [:u_ctu_ddr2_iodll_rst_l_or2_ecobug, :b]

  instance :u_ctu_ddr3_iodll_rst_l_or2_ecobug, CtuOr2
  port [:u_ctu_ddr3_iodll_rst_l_or2_ecobug, :z] => :ctu_ddr3_iodll_rst_l
  port :ctu_ddr3_iodll_rst_l_tmp => [:u_ctu_ddr3_iodll_rst_l_or2_ecobug, :a]
  port :ctu_tst_scanmode => [:u_ctu_ddr3_iodll_rst_l_or2_ecobug, :b]

  instance :ctu_clsp, CtuClsp
  port :physical_accelerate => [:ctu_clsp, :physical_accelerate]
  port :physical_dram_queue_empty => [:ctu_clsp, :physical_dram_queue_empty]
  port [:ctu_clsp, :pll_reset_ref_l] => :pll_reset_ref_l
  port [:ctu_clsp, :jbus_grst_out_l] => :jbus_grst_out_l
  port [:ctu_clsp, :jbus_gdbginit_out_l] => :jbus_gdbginit_out_l
  port [:ctu_clsp, :jbus_gclk_out] => :jbus_gclk_out
  port [:ctu_clsp, :jbus_gclk_dup_out] => :jbus_gclk_dup_out
  port [:ctu_clsp, :jbus_arst_l] => :jbus_arst_l
  port [:ctu_clsp, :jbus_adbginit_l] => :jbus_adbginit_l
  port [:ctu_clsp, :dram_grst_out_l] => :dram_grst_out_l
  port [:ctu_clsp, :dram_gdbginit_out_l] => :dram_gdbginit_out_l
  port [:ctu_clsp, :dram_gclk_out] => :dram_gclk_out
  port [:ctu_clsp, :dram_arst_l] => :dram_arst_l
  port [:ctu_clsp, :dram_adbginit_l] => :dram_adbginit_l
  port [:ctu_clsp, :ctu_tst_pre_grst_l] => :ctu_tst_pre_grst_l
  port [:ctu_clsp, :ctu_spc_const_maskid] => :ctu_clsp_ctu_spc_const_maskid
  port [:ctu_clsp, :ctu_sparc7_cmp_cken] => :ctu_spc7_cmp_cken
  port [:ctu_clsp, :ctu_sparc6_cmp_cken] => :ctu_spc6_cmp_cken
  port [:ctu_clsp, :ctu_sparc5_cmp_cken] => :ctu_spc5_cmp_cken
  port [:ctu_clsp, :ctu_sparc4_cmp_cken] => :ctu_spc4_cmp_cken
  port [:ctu_clsp, :ctu_sparc3_cmp_cken] => :ctu_spc3_cmp_cken
  port [:ctu_clsp, :ctu_sparc2_cmp_cken] => :ctu_spc2_cmp_cken
  port [:ctu_clsp, :ctu_sparc1_cmp_cken] => :ctu_spc1_cmp_cken
  port [:ctu_clsp, :ctu_sparc0_cmp_cken] => :ctu_spc0_cmp_cken
  port [:ctu_clsp, :ctu_sctag3_cmp_cken] => :ctu_sctag3_cmp_cken
  port [:ctu_clsp, :ctu_sctag2_cmp_cken] => :ctu_sctag2_cmp_cken
  port [:ctu_clsp, :ctu_sctag1_cmp_cken] => :ctu_sctag1_cmp_cken
  port [:ctu_clsp, :ctu_sctag0_cmp_cken] => :ctu_sctag0_cmp_cken
  port [:ctu_clsp, :ctu_scdata3_cmp_cken] => :ctu_scdata3_cmp_cken
  port [:ctu_clsp, :ctu_scdata2_cmp_cken] => :ctu_scdata2_cmp_cken
  port [:ctu_clsp, :ctu_scdata1_cmp_cken] => :ctu_scdata1_cmp_cken
  port [:ctu_clsp, :ctu_scdata0_cmp_cken] => :ctu_scdata0_cmp_cken
  port [:ctu_clsp, :ctu_misc_jbus_cken] => :ctu_misc_jbus_cken
  port [:ctu_clsp, :ctu_jbusr_jbus_cken] => :ctu_jbusr_jbus_cken
  port [:ctu_clsp, :ctu_jbusl_jbus_cken] => :ctu_jbusl_jbus_cken
  port [:ctu_clsp, :ctu_jbus_tx_sync_out] => :ctu_jbus_tx_sync_out
  port [:ctu_clsp, :ctu_jbi_ssiclk] => :ctu_jbi_ssiclk
  port [:ctu_clsp, :ctu_jbi_jbus_cken] => :ctu_jbi_jbus_cken
  port [:ctu_clsp, :ctu_jbi_cmp_cken] => :ctu_jbi_cmp_cken
  port [:ctu_clsp, :ctu_iob_wake_thr] => :ctu_iob_wake_thr
  port [:ctu_clsp, :ctu_iob_resetstat_wr] => :ctu_iob_resetstat_wr
  port [:ctu_clsp, :ctu_iob_resetstat] => :ctu_clsp_ctu_iob_resetstat
  port [:ctu_clsp, :ctu_iob_jbus_cken] => :ctu_iob_jbus_cken
  port [:ctu_clsp, :ctu_iob_cmp_cken] => :ctu_iob_cmp_cken
  port [:ctu_clsp, :ctu_io_j_err] => :ctu_io_j_err
  port [:ctu_clsp, :ctu_fpu_cmp_cken] => :ctu_fpu_cmp_cken
  port [:ctu_clsp, :ctu_efc_read_start] => :ctu_efc_read_start
  port [:ctu_clsp, :ctu_efc_jbus_cken] => :ctu_efc_jbus_cken
  port [:ctu_clsp, :ctu_dram_tx_sync_out] => :ctu_dram_tx_sync_out
  port [:ctu_clsp, :ctu_dram_selfrsh] => :ctu_dram_selfrsh
  port [:ctu_clsp, :ctu_dram_rx_sync_out] => :ctu_dram_rx_sync_out
  port [:ctu_clsp, :ctu_dram13_jbus_cken] => :ctu_dram13_jbus_cken
  port [:ctu_clsp, :ctu_dram13_dram_cken] => :ctu_dram13_dram_cken
  port [:ctu_clsp, :ctu_dram13_cmp_cken] => :ctu_dram13_cmp_cken
  port [:ctu_clsp, :ctu_dram02_jbus_cken] => :ctu_dram02_jbus_cken
  port [:ctu_clsp, :ctu_dram02_dram_cken] => :ctu_dram02_dram_cken
  port [:ctu_clsp, :ctu_dram02_cmp_cken] => :ctu_dram02_cmp_cken
  port [:ctu_clsp, :ctu_dll3_byp_val] => :ctu_clsp_ctu_dll3_byp_val
  port [:ctu_clsp, :ctu_dll3_byp_l] => :ctu_dll3_byp_l
  port [:ctu_clsp, :ctu_dll2_byp_val] => :ctu_clsp_ctu_dll2_byp_val
  port [:ctu_clsp, :ctu_dll2_byp_l] => :ctu_dll2_byp_l
  port [:ctu_clsp, :ctu_dll1_byp_val] => :ctu_clsp_ctu_dll1_byp_val
  port [:ctu_clsp, :ctu_dll1_byp_l] => :ctu_dll1_byp_l
  port [:ctu_clsp, :ctu_dll0_byp_val] => :ctu_clsp_ctu_dll0_byp_val
  port [:ctu_clsp, :ctu_dll0_byp_l] => :ctu_dll0_byp_l
  port [:ctu_clsp, :ctu_ddr3_iodll_rst_l] => :ctu_ddr3_iodll_rst_l_tmp
  port [:ctu_clsp, :ctu_ddr3_dram_cken] => :ctu_ddr3_dram_cken
  port [:ctu_clsp, :ctu_ddr3_dll_delayctr] => :ctu_clsp_ctu_ddr3_dll_delayctr
  port [:ctu_clsp, :ctu_ddr2_iodll_rst_l] => :ctu_ddr2_iodll_rst_l_tmp
  port [:ctu_clsp, :ctu_ddr2_dram_cken] => :ctu_ddr2_dram_cken
  port [:ctu_clsp, :ctu_ddr2_dll_delayctr] => :ctu_clsp_ctu_ddr2_dll_delayctr
  port [:ctu_clsp, :ctu_ddr1_iodll_rst_l] => :ctu_ddr1_iodll_rst_l_tmp
  port [:ctu_clsp, :ctu_ddr1_dram_cken] => :ctu_ddr1_dram_cken
  port [:ctu_clsp, :ctu_ddr1_dll_delayctr] => :ctu_clsp_ctu_ddr1_dll_delayctr
  port [:ctu_clsp, :ctu_ddr0_dram_cken] => :ctu_ddr0_dram_cken
  port [:ctu_clsp, :ctu_ddr0_dll_delayctr] => :ctu_clsp_ctu_ddr0_dll_delayctr
  port [:ctu_clsp, :ctu_dbg_jbus_cken] => :ctu_dbg_jbus_cken
  port [:ctu_clsp, :ctu_ccx_cmp_cken] => :ctu_ccx_cmp_cken
  port [:ctu_clsp, :cmp_grst_out_l] => :cmp_grst_out_l
  port [:ctu_clsp, :cmp_gdbginit_out_l] => :cmp_gdbginit_out_l
  port [:ctu_clsp, :cmp_gclk_out] => :cmp_gclk_out
  port [:ctu_clsp, :cmp_arst_l] => :cmp_arst_l
  port [:ctu_clsp, :cmp_adbginit_l] => :cmp_adbginit_l
  port [:ctu_clsp, :clsp_iob_vld] => :clsp_iob_vld
  port [:ctu_clsp, :clsp_iob_stall] => :clsp_iob_stall
  port [:ctu_clsp, :clsp_iob_data] => :ctu_clsp_clsp_iob_data
  port [:ctu_clsp, :clsp_bist_type] => :clsp_bist_type
  port [:ctu_clsp, :clsp_bist_dobist] => :clsp_bist_dobist
  port [:ctu_clsp, :clsp_bist_ctrl] => :ctu_clsp_clsp_bist_ctrl
  port [:ctu_clsp, :ctu_ddr0_iodll_rst_l] => :ctu_ddr0_iodll_rst_l_tmp
  port [:ctu_clsp, :ctu_jbus_rx_sync_out] => :ctu_jbus_rx_sync_out
  port [:ctu_clsp, :start_clk_jl] => :start_clk_jl
  port [:ctu_clsp, :start_clk_early_jl] => :start_clk_early_jl
  port :testmode_l => [:ctu_clsp, :testmode_l]
  port :se => [:ctu_clsp, :se]
  port :sctag3_ctu_tr => [:ctu_clsp, :sctag3_ctu_tr]
  port :sctag2_ctu_tr => [:ctu_clsp, :sctag2_ctu_tr]
  port :sctag1_ctu_tr => [:ctu_clsp, :sctag1_ctu_tr]
  port :sctag0_ctu_tr => [:ctu_clsp, :sctag0_ctu_tr]
  port :pll_raw_clk_out => [:ctu_clsp, :pll_raw_clk_out]
  port :pll_clk_out_pre_l => [:ctu_clsp, :pll_clk_out_pre_l]
  port :pll_clk_out_pre => [:ctu_clsp, :pll_clk_out_pre]
  port :pll_clk_out_l => [:ctu_clsp, :pll_clk_out_l]
  port :pll_clk_out => [:ctu_clsp, :pll_clk_out]
  port :mask_minor_id => [:ctu_clsp, :mask_minor_id]
  port :mask_major_id => [:ctu_clsp, :mask_major_id]
  port :jtag_nstep_vld => [:ctu_clsp, :jtag_nstep_vld]
  port :jtag_nstep_domain => [:ctu_clsp, :jtag_nstep_domain]
  port :jtag_nstep_count => [:ctu_clsp, :jtag_nstep_count]
  port :jtag_clsp_stop_id_vld => [:ctu_clsp, :jtag_clsp_stop_id_vld]
  port :jtag_clsp_stop_id => [:ctu_clsp, :jtag_clsp_stop_id]
  port :jtag_clsp_sel_tck2 => [:ctu_clsp, :jtag_clsp_sel_tck2]
  port :ctu_sel_jbus => [:ctu_clsp, :jtag_clsp_sel_jbus]
  port :ctu_sel_dram => [:ctu_clsp, :jtag_clsp_sel_dram]
  port :ctu_sel_cpu => [:ctu_clsp, :jtag_clsp_sel_cpu]
  port :jtag_clsp_ignore_wrm_rst => [:ctu_clsp, :jtag_clsp_ignore_wrm_rst]
  port :jtag_clsp_force_cken_jbus => [:ctu_clsp, :jtag_clsp_force_cken_jbus]
  port :jtag_clsp_force_cken_dram => [:ctu_clsp, :jtag_clsp_force_cken_dram]
  port :jtag_clsp_force_cken_cmp => [:ctu_clsp, :jtag_clsp_force_cken_cmp]
  port :jtag_clock_dr => [:ctu_clsp, :jtag_clock_dr]
  port :jbus_tx_sync => [:ctu_clsp, :jbus_tx_sync]
  port :jbus_rx_sync => [:ctu_clsp, :jbus_rx_sync]
  port :jbus_rst_l => [:ctu_clsp, :jbus_rst_l]
  port :jbus_gclk_int => [:ctu_clsp, :jbus_gclk]
  port :jbus_clk => [:ctu_clsp, :jbus_clk]
  port :jbi_ctu_tr => [:ctu_clsp, :jbi_ctu_tr]
  port :iob_ctu_tr => [:ctu_clsp, :iob_ctu_tr]
  port :iob_ctu_l2_tr => [:ctu_clsp, :iob_ctu_l2_tr]
  port :iob_clsp_vld => [:ctu_clsp, :iob_clsp_vld]
  port :iob_clsp_stall => [:ctu_clsp, :iob_clsp_stall]
  port :iob_clsp_data => [:ctu_clsp, :iob_clsp_data]
  port :io_tck2 => [:ctu_clsp, :io_tck2]
  port :io_pwron_rst_l => [:ctu_clsp, :io_pwron_rst_l]
  port :io_pll_char_in => [:ctu_clsp, :io_pll_char_in]
  port :io_j_rst_l => [:ctu_clsp, :io_j_rst_l]
  port :io_do_bist => [:ctu_clsp, :io_do_bist]
  port :io_clk_stretch => [:ctu_clsp, :io_clk_stretch]
  port :dram_gclk_int => [:ctu_clsp, :dram_gclk]
  port :dram13_ctu_tr => [:ctu_clsp, :dram13_ctu_tr]
  port :dram02_ctu_tr => [:ctu_clsp, :dram02_ctu_tr]
  port :dll3_ctu_ctrl => [:ctu_clsp, :dll3_ctu_ctrl]
  port :dll2_ctu_ctrl => [:ctu_clsp, :dll2_ctu_ctrl]
  port :dll1_ctu_ctrl => [:ctu_clsp, :dll1_ctu_ctrl]
  port :dll0_ctu_ctrl => [:ctu_clsp, :dll0_ctu_ctrl]
  port :dft_wake_thr => [:ctu_clsp, :dft_wake_thr]
  port :dft_clsp_nstep_capture_l => [:ctu_clsp, :dft_clsp_nstep_capture_l]
  port :ddr3_ctu_dll_overflow => [:ctu_clsp, :ddr3_ctu_dll_overflow]
  port :ddr3_ctu_dll_lock => [:ctu_clsp, :ddr3_ctu_dll_lock]
  port :ddr2_ctu_dll_overflow => [:ctu_clsp, :ddr2_ctu_dll_overflow]
  port :ddr2_ctu_dll_lock => [:ctu_clsp, :ddr2_ctu_dll_lock]
  port :ddr1_ctu_dll_overflow => [:ctu_clsp, :ddr1_ctu_dll_overflow]
  port :ddr1_ctu_dll_lock => [:ctu_clsp, :ddr1_ctu_dll_lock]
  port :ddr0_ctu_dll_overflow => [:ctu_clsp, :ddr0_ctu_dll_overflow]
  port :ddr0_ctu_dll_lock => [:ctu_clsp, :ddr0_ctu_dll_lock]
  port :ctu_dram_tx_sync_early => [:ctu_clsp, :ctu_dram_tx_sync_early]
  port :cmp_gclk_int => [:ctu_clsp, :cmp_gclk]
  port :cmp_clk => [:ctu_clsp, :cmp_clk]

  instance :ctu_dft, CtuDft
  port [:ctu_dft, :testmode_l] => :testmode_l
  port [:ctu_dft, :tap_iob_vld] => :tap_iob_vld
  port [:ctu_dft, :tap_iob_stall] => :tap_iob_stall
  port [:ctu_dft, :tap_iob_data] => :ctu_dft_tap_iob_data
  port [:ctu_dft, :rt_data_out] => :ctu_dft_rt_data_out
  port [:ctu_dft, :rt_ack] => :afo_rt_ack
  port [:ctu_dft, :pscan_select] => :pscan_select
  port [:ctu_dft, :pll_bypass] => :pll_bypass
  port [:ctu_dft, :jtag_nstep_vld] => :jtag_nstep_vld
  port [:ctu_dft, :jtag_nstep_domain] => :ctu_dft_jtag_nstep_domain
  port [:ctu_dft, :jtag_nstep_count] => :ctu_dft_jtag_nstep_count
  port [:ctu_dft, :jtag_clsp_stop_id_vld] => :jtag_clsp_stop_id_vld
  port [:ctu_dft, :jtag_clsp_stop_id] => :ctu_dft_jtag_clsp_stop_id
  port [:ctu_dft, :jtag_clsp_sel_tck2] => :jtag_clsp_sel_tck2
  port [:ctu_dft, :jtag_clsp_ignore_wrm_rst] => :jtag_clsp_ignore_wrm_rst
  port [:ctu_dft, :jtag_clsp_force_cken_jbus] => :jtag_clsp_force_cken_jbus
  port [:ctu_dft, :jtag_clsp_force_cken_dram] => :jtag_clsp_force_cken_dram
  port [:ctu_dft, :jtag_clsp_force_cken_cmp] => :jtag_clsp_force_cken_cmp
  port [:ctu_dft, :jtag_clock_dr] => :jtag_clock_dr
  port [:ctu_dft, :io_tdo_en] => :ctu_io_tdo_en
  port [:ctu_dft, :global_shift_enable] => :global_shift_enable
  port [:ctu_dft, :global_scan_bypass_en] => :global_scan_bypass_en
  port [:ctu_dft, :dft_wake_thr] => :dft_wake_thr
  port [:ctu_dft, :dft_tsr_tsel] => :ctu_dft_dft_tsr_tsel
  port [:ctu_dft, :dft_tsr_reset_l] => :dft_tsr_reset_l
  port [:ctu_dft, :dft_tsr_div] => :ctu_dft_dft_tsr_div
  port [:ctu_dft, :dft_tdo] => :dft_tdo
  port [:ctu_dft, :dft_rng_vctrl] => :ctu_dft_dft_rng_vctrl
  port [:ctu_dft, :dft_rng_rst_l] => :dft_rng_rst_l
  port [:ctu_dft, :dft_pll_testmode] => :dft_pll_testmode
  port [:ctu_dft, :dft_pll_div2] => :ctu_dft_dft_pll_div2
  port [:ctu_dft, :dft_pll_clamp_fltr] => :dft_pll_clamp_fltr
  port [:ctu_dft, :dft_pll_arst_l] => :dft_pll_arst_l
  port [:ctu_dft, :dft_pin_pscan_l] => :dft_pin_pscan_l
  port [:ctu_dft, :dft_ctu_scan_disable] => :dft_ctu_scan_disable
  port [:ctu_dft, :dft_clsp_nstep_capture_l] => :dft_clsp_nstep_capture_l
  port [:ctu_dft, :ctu_tst_short_chain] => :ctu_tst_short_chain
  port [:ctu_dft, :ctu_tst_scanmode] => :ctu_tst_scanmode
  port [:ctu_dft, :ctu_tst_scan_disable] => :ctu_tst_scan_disable
  port [:ctu_dft, :ctu_tst_macrotest] => :ctu_tst_macrotest
  port [:ctu_dft, :ctu_spc_sscan_tid] => :ctu_dft_ctu_spc_sscan_tid
  port [:ctu_dft, :ctu_spc7_tck] => :ctu_spc7_tck
  port [:ctu_dft, :ctu_spc7_sscan_se] => :ctu_spc7_sscan_se
  port [:ctu_dft, :ctu_spc7_mbisten] => :ctu_spc7_mbisten
  port [:ctu_dft, :ctu_spc6_tck] => :ctu_spc6_tck
  port [:ctu_dft, :ctu_spc6_sscan_se] => :ctu_spc6_sscan_se
  port [:ctu_dft, :ctu_spc6_mbisten] => :ctu_spc6_mbisten
  port [:ctu_dft, :ctu_spc5_tck] => :ctu_spc5_tck
  port [:ctu_dft, :ctu_spc5_sscan_se] => :ctu_spc5_sscan_se
  port [:ctu_dft, :ctu_spc5_mbisten] => :ctu_spc5_mbisten
  port [:ctu_dft, :ctu_spc4_tck] => :ctu_spc4_tck
  port [:ctu_dft, :ctu_spc4_sscan_se] => :ctu_spc4_sscan_se
  port [:ctu_dft, :ctu_spc4_mbisten] => :ctu_spc4_mbisten
  port [:ctu_dft, :ctu_spc3_tck] => :ctu_spc3_tck
  port [:ctu_dft, :ctu_spc3_sscan_se] => :ctu_spc3_sscan_se
  port [:ctu_dft, :ctu_spc3_mbisten] => :ctu_spc3_mbisten
  port [:ctu_dft, :ctu_spc2_tck] => :ctu_spc2_tck
  port [:ctu_dft, :ctu_spc2_sscan_se] => :ctu_spc2_sscan_se
  port [:ctu_dft, :ctu_spc2_mbisten] => :ctu_spc2_mbisten
  port [:ctu_dft, :ctu_spc1_tck] => :ctu_spc1_tck
  port [:ctu_dft, :ctu_spc1_sscan_se] => :ctu_spc1_sscan_se
  port [:ctu_dft, :ctu_spc1_mbisten] => :ctu_spc1_mbisten
  port [:ctu_dft, :ctu_spc0_tck] => :ctu_spc0_tck
  port [:ctu_dft, :ctu_spc0_sscan_se] => :ctu_spc0_sscan_se
  port [:ctu_dft, :ctu_spc0_mbisten] => :ctu_spc0_mbisten
  port [:ctu_dft, :ctu_sel_jbus] => :ctu_dft_ctu_sel_jbus
  port [:ctu_dft, :ctu_sel_dram] => :ctu_dft_ctu_sel_dram
  port [:ctu_dft, :ctu_sel_cpu] => :ctu_dft_ctu_sel_cpu
  port [:ctu_dft, :ctu_sctag3_mbisten] => :ctu_sctag3_mbisten
  port [:ctu_dft, :ctu_sctag2_mbisten] => :ctu_sctag2_mbisten
  port [:ctu_dft, :ctu_sctag1_mbisten] => :ctu_sctag1_mbisten
  port [:ctu_dft, :ctu_sctag0_mbisten] => :ctu_sctag0_mbisten
  port [:ctu_dft, :ctu_pads_sscan_update] => :ctu_pads_sscan_update
  port [:ctu_dft, :ctu_pads_so] => :ctu_pads_so
  port [:ctu_dft, :ctu_pads_bso] => :ctu_pads_bso
  port [:ctu_dft, :ctu_misc_update_dr] => :ctu_misc_update_dr
  port [:ctu_dft, :ctu_misc_shift_dr] => :ctu_misc_shift_dr
  port [:ctu_dft, :ctu_misc_mode_ctl] => :ctu_misc_mode_ctl
  port [:ctu_dft, :ctu_misc_hiz_l] => :ctu_misc_hiz_l
  port [:ctu_dft, :ctu_misc_clock_dr] => :ctu_misc_clock_dr
  port [:ctu_dft, :ctu_jbusr_update_dr] => :ctu_jbusr_update_dr
  port [:ctu_dft, :ctu_jbusr_shift_dr] => :ctu_jbusr_shift_dr
  port [:ctu_dft, :ctu_jbusr_mode_ctl] => :ctu_jbusr_mode_ctl
  port [:ctu_dft, :ctu_jbusr_hiz_l] => :ctu_jbusr_hiz_l
  port [:ctu_dft, :ctu_jbusr_clock_dr] => :ctu_jbusr_clock_dr
  port [:ctu_dft, :ctu_jbusl_update_dr] => :ctu_jbusl_update_dr
  port [:ctu_dft, :ctu_jbusl_shift_dr] => :ctu_jbusl_shift_dr
  port [:ctu_dft, :ctu_jbusl_mode_ctl] => :ctu_jbusl_mode_ctl
  port [:ctu_dft, :ctu_jbusl_hiz_l] => :ctu_jbusl_hiz_l
  port [:ctu_dft, :ctu_jbusl_clock_dr] => :ctu_jbusl_clock_dr
  port [:ctu_dft, :ctu_global_snap] => :ctu_global_snap
  port [:ctu_dft, :ctu_fpu_so] => :ctu_fpu_so
  port [:ctu_dft, :ctu_efc_updatedr] => :ctu_efc_updatedr
  port [:ctu_dft, :ctu_efc_tck] => :ctu_efc_tck
  port [:ctu_dft, :ctu_efc_shiftdr] => :ctu_efc_shiftdr
  port [:ctu_dft, :ctu_efc_rowaddr] => :ctu_dft_ctu_efc_rowaddr
  port [:ctu_dft, :ctu_efc_read_mode] => :ctu_dft_ctu_efc_read_mode
  port [:ctu_dft, :ctu_efc_read_en] => :ctu_efc_read_en
  port [:ctu_dft, :ctu_efc_fuse_bypass] => :ctu_efc_fuse_bypass
  port [:ctu_dft, :ctu_efc_dest_sample] => :ctu_efc_dest_sample
  port [:ctu_dft, :ctu_efc_data_in] => :ctu_efc_data_in
  port [:ctu_dft, :ctu_efc_coladdr] => :ctu_dft_ctu_efc_coladdr
  port [:ctu_dft, :ctu_efc_capturedr] => :ctu_efc_capturedr
  port [:ctu_dft, :ctu_debug_update_dr] => :ctu_debug_update_dr
  port [:ctu_dft, :ctu_debug_shift_dr] => :ctu_debug_shift_dr
  port [:ctu_dft, :ctu_debug_mode_ctl] => :ctu_debug_mode_ctl
  port [:ctu_dft, :ctu_debug_hiz_l] => :ctu_debug_hiz_l
  port [:ctu_dft, :ctu_debug_clock_dr] => :ctu_debug_clock_dr
  port [:ctu_dft, :ctu_ddr_testmode_l] => :ctu_ddr_testmode_l
  port [:ctu_dft, :ctu_ddr3_update_dr] => :ctu_ddr3_update_dr
  port [:ctu_dft, :ctu_ddr3_shift_dr] => :ctu_ddr3_shift_dr
  port [:ctu_dft, :ctu_ddr3_mode_ctl] => :ctu_ddr3_mode_ctl
  port [:ctu_dft, :ctu_ddr3_hiz_l] => :ctu_ddr3_hiz_l
  port [:ctu_dft, :ctu_ddr3_clock_dr] => :ctu_ddr3_clock_dr
  port [:ctu_dft, :ctu_ddr2_update_dr] => :ctu_ddr2_update_dr
  port [:ctu_dft, :ctu_ddr2_shift_dr] => :ctu_ddr2_shift_dr
  port [:ctu_dft, :ctu_ddr2_mode_ctl] => :ctu_ddr2_mode_ctl
  port [:ctu_dft, :ctu_ddr2_hiz_l] => :ctu_ddr2_hiz_l
  port [:ctu_dft, :ctu_ddr2_clock_dr] => :ctu_ddr2_clock_dr
  port [:ctu_dft, :ctu_ddr1_update_dr] => :ctu_ddr1_update_dr
  port [:ctu_dft, :ctu_ddr1_shift_dr] => :ctu_ddr1_shift_dr
  port [:ctu_dft, :ctu_ddr1_mode_ctl] => :ctu_ddr1_mode_ctl
  port [:ctu_dft, :ctu_ddr1_hiz_l] => :ctu_ddr1_hiz_l
  port [:ctu_dft, :ctu_ddr1_clock_dr] => :ctu_ddr1_clock_dr
  port [:ctu_dft, :ctu_ddr0_update_dr] => :ctu_ddr0_update_dr
  port [:ctu_dft, :ctu_ddr0_shift_dr] => :ctu_ddr0_shift_dr
  port [:ctu_dft, :ctu_ddr0_mode_ctl] => :ctu_ddr0_mode_ctl
  port [:ctu_dft, :ctu_ddr0_hiz_l] => :ctu_ddr0_hiz_l
  port [:ctu_dft, :ctu_ddr0_clock_dr] => :ctu_ddr0_clock_dr
  port :io_test_mode => [:ctu_dft, :test_mode_pin]
  port :tck_l_cts => [:ctu_dft, :tck_l]
  port :start_clk_jl => [:ctu_dft, :start_clk_jl]
  port :spc7_ctu_sscan_out => [:ctu_dft, :spc7_ctu_sscan_out]
  port :spc7_ctu_mbisterr => [:ctu_dft, :spc7_ctu_mbisterr]
  port :spc7_ctu_mbistdone => [:ctu_dft, :spc7_ctu_mbistdone]
  port :spc6_ctu_sscan_out => [:ctu_dft, :spc6_ctu_sscan_out]
  port :spc6_ctu_mbisterr => [:ctu_dft, :spc6_ctu_mbisterr]
  port :spc6_ctu_mbistdone => [:ctu_dft, :spc6_ctu_mbistdone]
  port :spc5_ctu_sscan_out => [:ctu_dft, :spc5_ctu_sscan_out]
  port :spc5_ctu_mbisterr => [:ctu_dft, :spc5_ctu_mbisterr]
  port :spc5_ctu_mbistdone => [:ctu_dft, :spc5_ctu_mbistdone]
  port :spc4_ctu_sscan_out => [:ctu_dft, :spc4_ctu_sscan_out]
  port :spc4_ctu_mbisterr => [:ctu_dft, :spc4_ctu_mbisterr]
  port :spc4_ctu_mbistdone => [:ctu_dft, :spc4_ctu_mbistdone]
  port :spc3_ctu_sscan_out => [:ctu_dft, :spc3_ctu_sscan_out]
  port :spc3_ctu_mbisterr => [:ctu_dft, :spc3_ctu_mbisterr]
  port :spc3_ctu_mbistdone => [:ctu_dft, :spc3_ctu_mbistdone]
  port :spc2_ctu_sscan_out => [:ctu_dft, :spc2_ctu_sscan_out]
  port :spc2_ctu_mbisterr => [:ctu_dft, :spc2_ctu_mbisterr]
  port :spc2_ctu_mbistdone => [:ctu_dft, :spc2_ctu_mbistdone]
  port :spc1_ctu_sscan_out => [:ctu_dft, :spc1_ctu_sscan_out]
  port :spc1_ctu_mbisterr => [:ctu_dft, :spc1_ctu_mbisterr]
  port :spc1_ctu_mbistdone => [:ctu_dft, :spc1_ctu_mbistdone]
  port :spc0_ctu_sscan_out => [:ctu_dft, :spc0_ctu_sscan_out]
  port :spc0_ctu_mbisterr => [:ctu_dft, :spc0_ctu_mbisterr]
  port :spc0_ctu_mbistdone => [:ctu_dft, :spc0_ctu_mbistdone]
  port :sctag3_ctu_mbisterr => [:ctu_dft, :sctag3_ctu_mbisterr]
  port :sctag3_ctu_mbistdone => [:ctu_dft, :sctag3_ctu_mbistdone]
  port :sctag2_ctu_serial_scan_in => [:ctu_dft, :sctag2_ctu_serial_scan_in]
  port :sctag2_ctu_mbisterr => [:ctu_dft, :sctag2_ctu_mbisterr]
  port :sctag2_ctu_mbistdone => [:ctu_dft, :sctag2_ctu_mbistdone]
  port :sctag1_ctu_mbisterr => [:ctu_dft, :sctag1_ctu_mbisterr]
  port :sctag1_ctu_mbistdone => [:ctu_dft, :sctag1_ctu_mbistdone]
  port :sctag0_ctu_mbisterr => [:ctu_dft, :sctag0_ctu_mbisterr]
  port :sctag0_ctu_mbistdone => [:ctu_dft, :sctag0_ctu_mbistdone]
  port :afi_rt_valid => [:ctu_dft, :rt_valid]
  port :afi_rt_read_write => [:ctu_dft, :rt_read_write]
  port :afi_rt_high_low => [:ctu_dft, :rt_high_low]
  port :afi_rt_data_in => [:ctu_dft, :rt_data_in]
  port :afi_rt_addr_data => [:ctu_dft, :rt_addr_data]
  port :pll_reset_ref_l => [:ctu_dft, :pll_reset_ref_l]
  port :afi_bypass_mode => [:ctu_dft, :pll_bypass_pin]
  port :pads_ctu_si => [:ctu_dft, :pads_ctu_si]
  port :pads_ctu_bsi => [:ctu_dft, :pads_ctu_bsi]
  port :jtag_id => [:ctu_dft, :jtag_id]
  port :jbus_rst_l => [:ctu_dft, :jbus_rst_l]
  port :jbus_clk => [:ctu_dft, :jbus_clk]
  port :iob_tap_vld => [:ctu_dft, :iob_tap_vld]
  port :iob_tap_stall => [:ctu_dft, :iob_tap_stall]
  port :iob_tap_data => [:ctu_dft, :iob_tap_data]
  port :iob_ctu_coreavail => [:ctu_dft, :iob_ctu_coreavail]
  port :io_trst_l => [:ctu_dft, :io_trst_l]
  port :io_tms => [:ctu_dft, :io_tms]
  port :io_tdi => [:ctu_dft, :io_tdi]
  port :tck_cts => [:ctu_dft, :io_tck]
  port :io_pwron_rst_l => [:ctu_dft, :io_pwron_rst_l]
  port :efc_ctu_data_out => [:ctu_dft, :efc_ctu_data_out]
  port :jbus_tx_sync => [:ctu_dft, :cmp_tx_en]
  port :jbus_rx_sync => [:ctu_dft, :cmp_rx_en]
  port :cmp_rst_l => [:ctu_dft, :cmp_rst_l]
  port :cmp_clk => [:ctu_dft, :cmp_clk]
  port :clsp_bist_type => [:ctu_dft, :clsp_bist_type]
  port :clsp_bist_dobist => [:ctu_dft, :clsp_bist_dobist]
  port :clsp_bist_ctrl => [:ctu_dft, :clsp_bist_ctrl]
  port :afi_bist_mode => [:ctu_dft, :bist_mode_pin]
  port :afi_tsr_tsel => [:ctu_dft, :afi_tsr_tsel]
  port :afi_tsr_mode => [:ctu_dft, :afi_tsr_mode]
  port :afi_tsr_div => [:ctu_dft, :afi_tsr_div]
  port :afi_rng_ctl => [:ctu_dft, :afi_rng_ctl]
  port :afi_pll_trst_l => [:ctu_dft, :afi_pll_trst_l]
  port :afi_pll_div2 => [:ctu_dft, :afi_pll_div2]
  port :afi_pll_clamp_fltr => [:ctu_dft, :afi_pll_clamp_fltr]
  port :afi_pll_char_mode => [:ctu_dft, :afi_pll_char_mode]

  instance :u_rng, BwRng
  port :physical_rng_step => [:u_rng, :physical_rng_step]
  port [:u_rng, :rng_data] => :afo_rng_data
  port [:u_rng, :rng_clk] => :afo_rng_clk
  port :io_vdda_rng => [:u_rng, :vsup_rng_hv18]
  port :io_vreg_selbg_l => [:u_rng, :sel_bg_l]
  port :dft_rng_vctrl => [:u_rng, :vctrl]
  port :jbus_clk => [:u_rng, :clk_jbus]
  port :dft_rng_rst_l => [:u_rng, :rst_l]

  instance :u_pll, BwPll
  port :pll_raw_clock => [:u_pll, :pll_raw_clock]
  port :pll_vco_clock => [:u_pll, :pll_vco_clock]
  port [:u_pll, :pll_feedback] => :pll_feedback
  port [:u_pll, :pll_bypassed] => :pll_bypassed
  port [:u_pll, :pll_reset_n] => :pll_reset_n
  port :u_pll_pll_sys_clk => [:u_pll, :pll_sys_clk]
  port :pll_bypass => [:u_pll, :pll_bypass]
  port :dft_pll_arst_l => [:u_pll, :pll_arst_l]
  port :jbus_gclk_dup => [:u_pll, :l2clk]
  port :dft_pll_clamp_fltr => [:u_pll, :pll_clamp_fltr]
  port :u_pll_pll_div1 => [:u_pll, :pll_div1]
  port :dft_pll_div2 => [:u_pll, :pll_div2]
  port :u_pll_pll_div3 => [:u_pll, :pll_div3]
  port :io_vdda_pll => [:u_pll, :vdd_pll]
  port :io_pll_char_in => [:u_pll, :pll_char_in]
  port :dft_pll_testmode => [:u_pll, :testmode]
  port :io_vreg_selbg_l => [:u_pll, :vreg_seldb_l]
  port [:u_pll, :pll_raw_clk_out] => :pll_raw_clk_out
  port [:u_pll, :pll_clk_out] => :pll_clk_out_pre
  port [:u_pll, :pll_clk_out_l] => :pll_clk_out_pre_l
  port [:u_pll, :pll_char_out] => :u_pll_pll_char_out

  instance :u_tsr, BwTsr
  port :io_vdda_tsr => [:u_tsr, :vdd_tsr]
  port :dft_tsr_div => [:u_tsr, :div]
  port :jbus_clk => [:u_tsr, :clk]
  port :dft_tsr_reset_l => [:u_tsr, :reset_l]
  port :dft_tsr_tsel => [:u_tsr, :tsel]
  port [:u_tsr, :dout] => :u_tsr_dout
  port [:u_tsr, :testio] => :u_tsr_testio
  port :io_vreg_selbg_l => [:u_tsr, :vreg_selbg_l]

  instance :u_jbus_header, BwClkClCtuJbus
  port :phase_10ps => [:u_jbus_header, :phase_10ps]
  port [:u_jbus_header, :rclk] => :jbus_clk
  port [:u_jbus_header, :cluster_grst_l] => :jbus_rst_l
  port :u_jbus_header_si => [:u_jbus_header, :si]
  port :se => [:u_jbus_header, :se]
  port :jbus_grst_l => [:u_jbus_header, :grst_l]
  port :u_jbus_header_gdbginit_l => [:u_jbus_header, :gdbginit_l]
  port :jbus_gclk => [:u_jbus_header, :gclk]
  port :u_jbus_header_cluster_cken => [:u_jbus_header, :cluster_cken]
  port :io_pwron_rst_l => [:u_jbus_header, :arst_l]
  port :u_jbus_header_adbginit_l => [:u_jbus_header, :adbginit_l]

  instance :u_cmp_header, BwClkClCtuCmp
  port :phase_10ps => [:u_cmp_header, :phase_10ps]
  port [:u_cmp_header, :rclk] => :cmp_clk
  port [:u_cmp_header, :cluster_grst_l] => :cmp_pre_rst_l
  port :u_cmp_header_si => [:u_cmp_header, :si]
  port :u_cmp_header_se => [:u_cmp_header, :se]
  port :cmp_grst_l => [:u_cmp_header, :grst_l]
  port :u_cmp_header_gdbginit_l => [:u_cmp_header, :gdbginit_l]
  port :cmp_gclk => [:u_cmp_header, :gclk]
  port :u_cmp_header_cluster_cken => [:u_cmp_header, :cluster_cken]
  port :io_pwron_rst_l => [:u_cmp_header, :arst_l]
  port :u_cmp_header_adbginit_l => [:u_cmp_header, :adbginit_l]

  instance :u_cmp_header_cmp_rst_pipe1, DffNs, SIZE: 1
  port :cmp_grst_out_l => [:u_cmp_header_cmp_rst_pipe1, :din]
  port :cmp_gclk_int => [:u_cmp_header_cmp_rst_pipe1, :clk]
  port [:u_cmp_header_cmp_rst_pipe1, :q] => :cmp_grst_pipe1_l

  instance :u_cmp_header_cmp_rst_pipe2, DffNs, SIZE: 1
  port :cmp_grst_pipe1_l => [:u_cmp_header_cmp_rst_pipe2, :din]
  port :cmp_gclk_int => [:u_cmp_header_cmp_rst_pipe2, :clk]
  port [:u_cmp_header_cmp_rst_pipe2, :q] => :cmp_grst_pipe2_l

  instance :u_cmp_header_cmp_rst_pipe3, DffNs, SIZE: 1
  port :cmp_grst_pipe2_l => [:u_cmp_header_cmp_rst_pipe3, :din]
  port :cmp_gclk_int => [:u_cmp_header_cmp_rst_pipe3, :clk]
  port [:u_cmp_header_cmp_rst_pipe3, :q] => :cmp_grst_l

  instance :u_cmp_header_cmp_rst_l, DffrlAsyncNs, SIZE: 1
  port :cmp_pre_rst_l => [:u_cmp_header_cmp_rst_l, :din]
  port :cmp_clk => [:u_cmp_header_cmp_rst_l, :clk]
  port :io_pwron_rst_l => [:u_cmp_header_cmp_rst_l, :rst_l]
  port [:u_cmp_header_cmp_rst_l, :q] => :cmp_rst_l

  instance :u_sync_header, CtuSyncHeader
  port [:u_sync_header, :ctu_dram_tx_sync_early] => :ctu_dram_tx_sync_early
  port [:u_sync_header, :jbus_rx_sync] => :jbus_rx_sync
  port [:u_sync_header, :jbus_tx_sync] => :jbus_tx_sync
  port :cmp_clk => [:u_sync_header, :cmp_clk]
  port :cmp_gclk_int => [:u_sync_header, :cmp_gclk]
  port :ctu_dram_tx_sync_out => [:u_sync_header, :ctu_dram_tx_sync]
  port :ctu_jbus_rx_sync_out => [:u_sync_header, :ctu_jbus_rx_sync]
  port :ctu_jbus_tx_sync_out => [:u_sync_header, :ctu_jbus_tx_sync]
  port :se => [:u_sync_header, :se]
  port :u_sync_header_si => [:u_sync_header, :si]
  port :start_clk_early_jl => [:u_sync_header, :start_clk_early_jl]

  instance :u_tck_dr, BwU1Ckbuf30x
  port [:u_tck_dr, :clk] => :tck_cts
  port :io_tck => [:u_tck_dr, :rclk]

  instance :u_tck_l_dr, BwU1Inv30x
  port [:u_tck_l_dr, :z] => :tck_l_cts
  port :io_tck => [:u_tck_l_dr, :a]

  instance :u_cmp_gclk_dr, BwU1Ckbuf40x
  port [:u_cmp_gclk_dr, :clk] => :cmp_gclk_int
  port :cmp_gclk_cts => [:u_cmp_gclk_dr, :rclk]

  instance :u_jbus_gclk_dr, BwU1Ckbuf30x
  port [:u_jbus_gclk_dr, :clk] => :jbus_gclk_int
  port :jbus_gclk_cts => [:u_jbus_gclk_dr, :rclk]

  instance :u_dram_gclk_dr, BwU1Ckbuf30x
  port [:u_dram_gclk_dr, :clk] => :dram_gclk_int
  port :dram_gclk_cts => [:u_dram_gclk_dr, :rclk]

  instance :u_pll_clkdr0, BwClkClCtu2xcmp
  port [:u_pll_clkdr0, :bw_pll_2x_clk_local] => :pll_clk_out
  port :pll_clk_out_pre => [:u_pll_clkdr0, :bw_pll_2xclk]

  instance :u_pll_clkdr1, BwClkClCtu2xcmpB
  port [:u_pll_clkdr1, :bw_pll_2x_clk_local_b] => :pll_clk_out_l
  port :pll_clk_out_pre_l => [:u_pll_clkdr1, :bw_pll_2xclk_b]

  instance :u_test_stub, CtuTestStubScan
  port [:u_test_stub, :se] => :se
  port [:u_test_stub, :so_0] => :ctu_io_tdo
  port :global_shift_enable => [:u_test_stub, :global_shift_enable]
  port :dft_ctu_scan_disable => [:u_test_stub, :ctu_tst_scan_disable]
  port :dft_pin_pscan_l => [:u_test_stub, :ctu_tst_short_chain]
  port :MT_long_chain_so_0 => [:u_test_stub, :long_chain_so_0]
  port :dft_tdo => [:u_test_stub, :short_chain_so_0]

  instance :u_revision, CtuRevision
  port [:u_revision, :jtag_id] => :u_revision_jtag_id
  port [:u_revision, :mask_major_id] => :u_revision_mask_major_id
  port [:u_revision, :mask_minor_id] => :u_revision_mask_minor_id

  behavior do
    ctu_spc_const_maskid <= ctu_clsp_ctu_spc_const_maskid
    ctu_iob_resetstat <= ctu_clsp_ctu_iob_resetstat
    ctu_dll3_byp_val <= ctu_clsp_ctu_dll3_byp_val
    ctu_dll2_byp_val <= ctu_clsp_ctu_dll2_byp_val
    ctu_dll1_byp_val <= ctu_clsp_ctu_dll1_byp_val
    ctu_dll0_byp_val <= ctu_clsp_ctu_dll0_byp_val
    ctu_ddr3_dll_delayctr <= ctu_clsp_ctu_ddr3_dll_delayctr
    ctu_ddr2_dll_delayctr <= ctu_clsp_ctu_ddr2_dll_delayctr
    ctu_ddr1_dll_delayctr <= ctu_clsp_ctu_ddr1_dll_delayctr
    ctu_ddr0_dll_delayctr <= ctu_clsp_ctu_ddr0_dll_delayctr
    clsp_iob_data <= ctu_clsp_clsp_iob_data
    clsp_bist_ctrl <= ctu_clsp_clsp_bist_ctrl
    tap_iob_data <= ctu_dft_tap_iob_data
    afo_rt_data_out <= ctu_dft_rt_data_out
    jtag_nstep_domain <= ctu_dft_jtag_nstep_domain
    jtag_nstep_count <= ctu_dft_jtag_nstep_count
    jtag_clsp_stop_id <= ctu_dft_jtag_clsp_stop_id
    dft_tsr_tsel <= ctu_dft_dft_tsr_tsel
    dft_tsr_div <= ctu_dft_dft_tsr_div
    dft_rng_vctrl <= ctu_dft_dft_rng_vctrl
    dft_pll_div2 <= ctu_dft_dft_pll_div2
    ctu_spc_sscan_tid <= ctu_dft_ctu_spc_sscan_tid
    ctu_sel_jbus <= ctu_dft_ctu_sel_jbus
    ctu_sel_dram <= ctu_dft_ctu_sel_dram
    ctu_sel_cpu <= ctu_dft_ctu_sel_cpu
    ctu_efc_rowaddr <= ctu_dft_ctu_efc_rowaddr
    ctu_efc_read_mode <= ctu_dft_ctu_efc_read_mode
    ctu_efc_coladdr <= ctu_dft_ctu_efc_coladdr
    u_pll_pll_sys_clk <= cat(io_j_clk[1], io_j_clk[0])
    u_pll_pll_div1 <= lit(0, width: 6)
    u_pll_pll_div3 <= lit(0, width: 6)
    ctu_io_clkobs <= u_pll_pll_char_out
    afo_tsr_dout <= u_tsr_dout
    ctu_io_tsr_testio <= u_tsr_testio
    u_jbus_header_si <= lit(0, width: 1)
    u_jbus_header_gdbginit_l <= lit(1, width: 1)
    u_jbus_header_cluster_cken <= lit(1, width: 1)
    u_jbus_header_adbginit_l <= lit(1, width: 1)
    u_cmp_header_si <= lit(0, width: 1)
    u_cmp_header_se <= lit(0, width: 1)
    u_cmp_header_gdbginit_l <= lit(1, width: 1)
    u_cmp_header_cluster_cken <= lit(1, width: 1)
    u_cmp_header_adbginit_l <= lit(1, width: 1)
    u_sync_header_si <= lit(0, width: 1)
    jtag_id <= u_revision_jtag_id
    mask_major_id <= u_revision_mask_major_id
    mask_minor_id <= u_revision_mask_minor_id
    self.MT_long_chain_so_0 <= lit(0, width: 1)
  end
end
