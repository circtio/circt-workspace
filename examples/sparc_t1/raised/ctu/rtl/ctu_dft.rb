# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_dft.v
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

# design/sys/iop/ctu/rtl/ctu_dft.v:27 (fixed configuration)
class CtuDft < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_dft"
  end

  output :testmode_l
  output :tap_iob_vld
  output :tap_iob_stall
  output :tap_iob_data, width: 8
  output :rt_data_out, width: 32
  output :rt_ack
  output :pscan_select
  output :pll_bypass
  output :jtag_nstep_vld
  output :jtag_nstep_domain, width: 3
  output :jtag_nstep_count, width: 4
  output :jtag_clsp_stop_id_vld
  output :jtag_clsp_stop_id, width: 6
  output :jtag_clsp_sel_tck2
  output :jtag_clsp_ignore_wrm_rst
  output :jtag_clsp_force_cken_jbus
  output :jtag_clsp_force_cken_dram
  output :jtag_clsp_force_cken_cmp
  output :jtag_clock_dr
  output :io_tdo_en
  output :global_shift_enable
  output :global_scan_bypass_en
  output :dft_wake_thr
  output :dft_tsr_tsel, width: 8
  output :dft_tsr_reset_l
  output :dft_tsr_div, width: 9
  output :dft_tdo
  output :dft_rng_vctrl, width: 3
  output :dft_rng_rst_l
  output :dft_pll_testmode
  output :dft_pll_div2, width: 6
  output :dft_pll_clamp_fltr
  output :dft_pll_arst_l
  output :dft_pin_pscan_l
  output :dft_ctu_scan_disable
  output :dft_clsp_nstep_capture_l
  output :ctu_tst_short_chain
  output :ctu_tst_scanmode
  output :ctu_tst_scan_disable
  output :ctu_tst_macrotest
  output :ctu_spc_sscan_tid, width: 4
  output :ctu_spc7_tck
  output :ctu_spc7_sscan_se
  output :ctu_spc7_mbisten
  output :ctu_spc6_tck
  output :ctu_spc6_sscan_se
  output :ctu_spc6_mbisten
  output :ctu_spc5_tck
  output :ctu_spc5_sscan_se
  output :ctu_spc5_mbisten
  output :ctu_spc4_tck
  output :ctu_spc4_sscan_se
  output :ctu_spc4_mbisten
  output :ctu_spc3_tck
  output :ctu_spc3_sscan_se
  output :ctu_spc3_mbisten
  output :ctu_spc2_tck
  output :ctu_spc2_sscan_se
  output :ctu_spc2_mbisten
  output :ctu_spc1_tck
  output :ctu_spc1_sscan_se
  output :ctu_spc1_mbisten
  output :ctu_spc0_tck
  output :ctu_spc0_sscan_se
  output :ctu_spc0_mbisten
  output :ctu_sel_jbus, width: 3
  output :ctu_sel_dram, width: 3
  output :ctu_sel_cpu, width: 3
  output :ctu_sctag3_mbisten
  output :ctu_sctag2_mbisten
  output :ctu_sctag1_mbisten
  output :ctu_sctag0_mbisten
  output :ctu_pads_sscan_update
  output :ctu_pads_so
  output :ctu_pads_bso
  output :ctu_misc_update_dr
  output :ctu_misc_shift_dr
  output :ctu_misc_mode_ctl
  output :ctu_misc_hiz_l
  output :ctu_misc_clock_dr
  output :ctu_jbusr_update_dr
  output :ctu_jbusr_shift_dr
  output :ctu_jbusr_mode_ctl
  output :ctu_jbusr_hiz_l
  output :ctu_jbusr_clock_dr
  output :ctu_jbusl_update_dr
  output :ctu_jbusl_shift_dr
  output :ctu_jbusl_mode_ctl
  output :ctu_jbusl_hiz_l
  output :ctu_jbusl_clock_dr
  output :ctu_global_snap
  output :ctu_fpu_so
  output :ctu_efc_updatedr
  output :ctu_efc_tck
  output :ctu_efc_shiftdr
  output :ctu_efc_rowaddr, width: 7
  output :ctu_efc_read_mode, width: 3
  output :ctu_efc_read_en
  output :ctu_efc_fuse_bypass
  output :ctu_efc_dest_sample
  output :ctu_efc_data_in
  output :ctu_efc_coladdr, width: 5
  output :ctu_efc_capturedr
  output :ctu_debug_update_dr
  output :ctu_debug_shift_dr
  output :ctu_debug_mode_ctl
  output :ctu_debug_hiz_l
  output :ctu_debug_clock_dr
  output :ctu_ddr_testmode_l
  output :ctu_ddr3_update_dr
  output :ctu_ddr3_shift_dr
  output :ctu_ddr3_mode_ctl
  output :ctu_ddr3_hiz_l
  output :ctu_ddr3_clock_dr
  output :ctu_ddr2_update_dr
  output :ctu_ddr2_shift_dr
  output :ctu_ddr2_mode_ctl
  output :ctu_ddr2_hiz_l
  output :ctu_ddr2_clock_dr
  output :ctu_ddr1_update_dr
  output :ctu_ddr1_shift_dr
  output :ctu_ddr1_mode_ctl
  output :ctu_ddr1_hiz_l
  output :ctu_ddr1_clock_dr
  output :ctu_ddr0_update_dr
  output :ctu_ddr0_shift_dr
  output :ctu_ddr0_mode_ctl
  output :ctu_ddr0_hiz_l
  output :ctu_ddr0_clock_dr
  input :test_mode_pin
  input :tck_l
  input :start_clk_jl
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
  input :sctag3_ctu_mbisterr
  input :sctag3_ctu_mbistdone
  input :sctag2_ctu_serial_scan_in
  input :sctag2_ctu_mbisterr
  input :sctag2_ctu_mbistdone
  input :sctag1_ctu_mbisterr
  input :sctag1_ctu_mbistdone
  input :sctag0_ctu_mbisterr
  input :sctag0_ctu_mbistdone
  input :rt_valid
  input :rt_read_write
  input :rt_high_low
  input :rt_data_in, width: 32
  input :rt_addr_data
  input :pll_reset_ref_l
  input :pll_bypass_pin
  input :pads_ctu_si
  input :pads_ctu_bsi
  input :jtag_id, width: 4
  input :jbus_rst_l
  input :jbus_clk
  input :iob_tap_vld
  input :iob_tap_stall
  input :iob_tap_data, width: 8
  input :iob_ctu_coreavail, width: 8
  input :io_trst_l
  input :io_tms
  input :io_tdi
  input :io_tck
  input :io_pwron_rst_l
  input :efc_ctu_data_out
  input :cmp_tx_en
  input :cmp_rx_en
  input :cmp_rst_l
  input :cmp_clk
  input :clsp_bist_type
  input :clsp_bist_dobist
  input :clsp_bist_ctrl, width: 6
  input :bist_mode_pin
  input :afi_tsr_tsel, width: 8
  input :afi_tsr_mode
  input :afi_tsr_div, width: 9
  input :afi_rng_ctl, width: 3
  input :afi_pll_trst_l
  input :afi_pll_div2, width: 6
  input :afi_pll_clamp_fltr
  input :afi_pll_char_mode

  wire :bist_jtag_abort_done
  wire :bist_jtag_result, width: 24
  wire :creg_jtag_rdrtrn_data, width: 64
  wire :creg_jtag_rdrtrn_vld
  wire :creg_jtag_scratch_data, width: 64
  wire :jtag_bist_abort
  wire :jtag_bist_active, width: 12
  wire :jtag_bist_parallel
  wire :jtag_bist_serial
  wire :jtag_creg_addr, width: 40
  wire :jtag_creg_addr_en
  wire :jtag_creg_data, width: 64
  wire :jtag_creg_data_en
  wire :jtag_creg_rd_en
  wire :jtag_creg_rdrtrn_complete
  wire :jtag_creg_wr_en
  wire :u_jtag_jtag_creg_addr, width: 40
  wire :u_jtag_jtag_creg_data, width: 64
  wire :u_jtag_jtag_bist_active, width: 12
  wire :u_jtag_dft_pll_div2, width: 6
  wire :u_jtag_jtag_clsp_stop_id, width: 6
  wire :u_jtag_jtag_nstep_domain, width: 3
  wire :u_jtag_jtag_nstep_count, width: 4
  wire :u_jtag_ctu_sel_cpu, width: 3
  wire :u_jtag_ctu_sel_dram, width: 3
  wire :u_jtag_ctu_sel_jbus, width: 3
  wire :u_jtag_ctu_spc_sscan_tid, width: 4
  wire :u_jtag_ctu_efc_rowaddr, width: 7
  wire :u_jtag_ctu_efc_coladdr, width: 5
  wire :u_jtag_ctu_efc_read_mode, width: 3
  wire :u_jtag_dft_rng_vctrl, width: 3
  wire :u_jtag_dft_tsr_div, width: 9
  wire :u_jtag_dft_tsr_tsel, width: 8
  wire :u_bist_bist_jtag_result, width: 24
  wire :u_creg_creg_jtag_scratch_data, width: 64
  wire :u_creg_creg_jtag_rdrtrn_data, width: 64
  wire :u_creg_tap_iob_data, width: 8
  wire :u_creg_rt_data_out, width: 32

  instance :u_jtag, CtuDftJtag
  port [:u_jtag, :dft_tdo] => :dft_tdo
  port [:u_jtag, :io_tdo_en] => :io_tdo_en
  port [:u_jtag, :jtag_creg_addr] => :u_jtag_jtag_creg_addr
  port [:u_jtag, :jtag_creg_data] => :u_jtag_jtag_creg_data
  port [:u_jtag, :jtag_creg_rd_en] => :jtag_creg_rd_en
  port [:u_jtag, :jtag_creg_wr_en] => :jtag_creg_wr_en
  port [:u_jtag, :jtag_creg_addr_en] => :jtag_creg_addr_en
  port [:u_jtag, :jtag_creg_data_en] => :jtag_creg_data_en
  port [:u_jtag, :jtag_creg_rdrtrn_complete] => :jtag_creg_rdrtrn_complete
  port [:u_jtag, :jtag_bist_serial] => :jtag_bist_serial
  port [:u_jtag, :jtag_bist_parallel] => :jtag_bist_parallel
  port [:u_jtag, :jtag_bist_active] => :u_jtag_jtag_bist_active
  port [:u_jtag, :jtag_bist_abort] => :jtag_bist_abort
  port [:u_jtag, :dft_pll_div2] => :u_jtag_dft_pll_div2
  port [:u_jtag, :dft_pll_arst_l] => :dft_pll_arst_l
  port [:u_jtag, :dft_pll_testmode] => :dft_pll_testmode
  port [:u_jtag, :dft_pll_clamp_fltr] => :dft_pll_clamp_fltr
  port [:u_jtag, :jtag_clsp_stop_id_vld] => :jtag_clsp_stop_id_vld
  port [:u_jtag, :jtag_clsp_stop_id] => :u_jtag_jtag_clsp_stop_id
  port [:u_jtag, :jtag_nstep_vld] => :jtag_nstep_vld
  port [:u_jtag, :jtag_nstep_domain] => :u_jtag_jtag_nstep_domain
  port [:u_jtag, :jtag_nstep_count] => :u_jtag_jtag_nstep_count
  port [:u_jtag, :dft_clsp_nstep_capture_l] => :dft_clsp_nstep_capture_l
  port [:u_jtag, :jtag_clock_dr] => :jtag_clock_dr
  port [:u_jtag, :jtag_clsp_ignore_wrm_rst] => :jtag_clsp_ignore_wrm_rst
  port [:u_jtag, :jtag_clsp_sel_tck2] => :jtag_clsp_sel_tck2
  port [:u_jtag, :jtag_clsp_force_cken_cmp] => :jtag_clsp_force_cken_cmp
  port [:u_jtag, :jtag_clsp_force_cken_dram] => :jtag_clsp_force_cken_dram
  port [:u_jtag, :jtag_clsp_force_cken_jbus] => :jtag_clsp_force_cken_jbus
  port [:u_jtag, :pll_bypass] => :pll_bypass
  port [:u_jtag, :ctu_sel_cpu] => :u_jtag_ctu_sel_cpu
  port [:u_jtag, :ctu_sel_dram] => :u_jtag_ctu_sel_dram
  port [:u_jtag, :ctu_sel_jbus] => :u_jtag_ctu_sel_jbus
  port [:u_jtag, :ctu_spc0_sscan_se] => :ctu_spc0_sscan_se
  port [:u_jtag, :ctu_spc1_sscan_se] => :ctu_spc1_sscan_se
  port [:u_jtag, :ctu_spc2_sscan_se] => :ctu_spc2_sscan_se
  port [:u_jtag, :ctu_spc3_sscan_se] => :ctu_spc3_sscan_se
  port [:u_jtag, :ctu_spc4_sscan_se] => :ctu_spc4_sscan_se
  port [:u_jtag, :ctu_spc5_sscan_se] => :ctu_spc5_sscan_se
  port [:u_jtag, :ctu_spc6_sscan_se] => :ctu_spc6_sscan_se
  port [:u_jtag, :ctu_spc7_sscan_se] => :ctu_spc7_sscan_se
  port [:u_jtag, :ctu_spc0_tck] => :ctu_spc0_tck
  port [:u_jtag, :ctu_spc1_tck] => :ctu_spc1_tck
  port [:u_jtag, :ctu_spc2_tck] => :ctu_spc2_tck
  port [:u_jtag, :ctu_spc3_tck] => :ctu_spc3_tck
  port [:u_jtag, :ctu_spc4_tck] => :ctu_spc4_tck
  port [:u_jtag, :ctu_spc5_tck] => :ctu_spc5_tck
  port [:u_jtag, :ctu_spc6_tck] => :ctu_spc6_tck
  port [:u_jtag, :ctu_spc7_tck] => :ctu_spc7_tck
  port [:u_jtag, :ctu_spc_sscan_tid] => :u_jtag_ctu_spc_sscan_tid
  port [:u_jtag, :ctu_pads_sscan_update] => :ctu_pads_sscan_update
  port [:u_jtag, :ctu_global_snap] => :ctu_global_snap
  port [:u_jtag, :ctu_ddr0_mode_ctl] => :ctu_ddr0_mode_ctl
  port [:u_jtag, :ctu_ddr0_hiz_l] => :ctu_ddr0_hiz_l
  port [:u_jtag, :ctu_ddr0_update_dr] => :ctu_ddr0_update_dr
  port [:u_jtag, :ctu_ddr0_clock_dr] => :ctu_ddr0_clock_dr
  port [:u_jtag, :ctu_ddr0_shift_dr] => :ctu_ddr0_shift_dr
  port [:u_jtag, :ctu_ddr1_mode_ctl] => :ctu_ddr1_mode_ctl
  port [:u_jtag, :ctu_ddr1_hiz_l] => :ctu_ddr1_hiz_l
  port [:u_jtag, :ctu_ddr1_update_dr] => :ctu_ddr1_update_dr
  port [:u_jtag, :ctu_ddr1_clock_dr] => :ctu_ddr1_clock_dr
  port [:u_jtag, :ctu_ddr1_shift_dr] => :ctu_ddr1_shift_dr
  port [:u_jtag, :ctu_ddr2_mode_ctl] => :ctu_ddr2_mode_ctl
  port [:u_jtag, :ctu_ddr2_hiz_l] => :ctu_ddr2_hiz_l
  port [:u_jtag, :ctu_ddr2_update_dr] => :ctu_ddr2_update_dr
  port [:u_jtag, :ctu_ddr2_clock_dr] => :ctu_ddr2_clock_dr
  port [:u_jtag, :ctu_ddr2_shift_dr] => :ctu_ddr2_shift_dr
  port [:u_jtag, :ctu_ddr3_mode_ctl] => :ctu_ddr3_mode_ctl
  port [:u_jtag, :ctu_ddr3_hiz_l] => :ctu_ddr3_hiz_l
  port [:u_jtag, :ctu_ddr3_update_dr] => :ctu_ddr3_update_dr
  port [:u_jtag, :ctu_ddr3_clock_dr] => :ctu_ddr3_clock_dr
  port [:u_jtag, :ctu_ddr3_shift_dr] => :ctu_ddr3_shift_dr
  port [:u_jtag, :ctu_jbusl_mode_ctl] => :ctu_jbusl_mode_ctl
  port [:u_jtag, :ctu_jbusl_hiz_l] => :ctu_jbusl_hiz_l
  port [:u_jtag, :ctu_jbusl_update_dr] => :ctu_jbusl_update_dr
  port [:u_jtag, :ctu_jbusl_clock_dr] => :ctu_jbusl_clock_dr
  port [:u_jtag, :ctu_jbusl_shift_dr] => :ctu_jbusl_shift_dr
  port [:u_jtag, :ctu_jbusr_mode_ctl] => :ctu_jbusr_mode_ctl
  port [:u_jtag, :ctu_jbusr_hiz_l] => :ctu_jbusr_hiz_l
  port [:u_jtag, :ctu_jbusr_update_dr] => :ctu_jbusr_update_dr
  port [:u_jtag, :ctu_jbusr_clock_dr] => :ctu_jbusr_clock_dr
  port [:u_jtag, :ctu_jbusr_shift_dr] => :ctu_jbusr_shift_dr
  port [:u_jtag, :ctu_debug_mode_ctl] => :ctu_debug_mode_ctl
  port [:u_jtag, :ctu_debug_hiz_l] => :ctu_debug_hiz_l
  port [:u_jtag, :ctu_debug_update_dr] => :ctu_debug_update_dr
  port [:u_jtag, :ctu_debug_clock_dr] => :ctu_debug_clock_dr
  port [:u_jtag, :ctu_debug_shift_dr] => :ctu_debug_shift_dr
  port [:u_jtag, :ctu_misc_mode_ctl] => :ctu_misc_mode_ctl
  port [:u_jtag, :ctu_misc_hiz_l] => :ctu_misc_hiz_l
  port [:u_jtag, :ctu_misc_update_dr] => :ctu_misc_update_dr
  port [:u_jtag, :ctu_misc_clock_dr] => :ctu_misc_clock_dr
  port [:u_jtag, :ctu_misc_shift_dr] => :ctu_misc_shift_dr
  port [:u_jtag, :ctu_pads_bso] => :ctu_pads_bso
  port [:u_jtag, :global_shift_enable] => :global_shift_enable
  port [:u_jtag, :global_scan_bypass_en] => :global_scan_bypass_en
  port [:u_jtag, :dft_ctu_scan_disable] => :dft_ctu_scan_disable
  port [:u_jtag, :dft_pin_pscan_l] => :dft_pin_pscan_l
  port [:u_jtag, :ctu_pads_so] => :ctu_pads_so
  port [:u_jtag, :ctu_fpu_so] => :ctu_fpu_so
  port [:u_jtag, :pscan_select] => :pscan_select
  port [:u_jtag, :ctu_ddr_testmode_l] => :ctu_ddr_testmode_l
  port [:u_jtag, :ctu_tst_scanmode] => :ctu_tst_scanmode
  port [:u_jtag, :ctu_tst_macrotest] => :ctu_tst_macrotest
  port [:u_jtag, :ctu_tst_short_chain] => :ctu_tst_short_chain
  port [:u_jtag, :ctu_tst_scan_disable] => :ctu_tst_scan_disable
  port [:u_jtag, :ctu_efc_data_in] => :ctu_efc_data_in
  port [:u_jtag, :ctu_efc_updatedr] => :ctu_efc_updatedr
  port [:u_jtag, :ctu_efc_shiftdr] => :ctu_efc_shiftdr
  port [:u_jtag, :ctu_efc_capturedr] => :ctu_efc_capturedr
  port [:u_jtag, :ctu_efc_tck] => :ctu_efc_tck
  port [:u_jtag, :ctu_efc_rowaddr] => :u_jtag_ctu_efc_rowaddr
  port [:u_jtag, :ctu_efc_coladdr] => :u_jtag_ctu_efc_coladdr
  port [:u_jtag, :ctu_efc_read_en] => :ctu_efc_read_en
  port [:u_jtag, :ctu_efc_read_mode] => :u_jtag_ctu_efc_read_mode
  port [:u_jtag, :ctu_efc_fuse_bypass] => :ctu_efc_fuse_bypass
  port [:u_jtag, :ctu_efc_dest_sample] => :ctu_efc_dest_sample
  port [:u_jtag, :dft_rng_vctrl] => :u_jtag_dft_rng_vctrl
  port [:u_jtag, :dft_rng_rst_l] => :dft_rng_rst_l
  port [:u_jtag, :dft_tsr_div] => :u_jtag_dft_tsr_div
  port [:u_jtag, :dft_tsr_tsel] => :u_jtag_dft_tsr_tsel
  port [:u_jtag, :dft_tsr_reset_l] => :dft_tsr_reset_l
  port [:u_jtag, :testmode_l] => :testmode_l
  port :jbus_rst_l => [:u_jtag, :jbus_rst_l]
  port :io_tdi => [:u_jtag, :io_tdi]
  port :io_tms => [:u_jtag, :io_tms]
  port :io_trst_l => [:u_jtag, :io_trst_l]
  port :io_tck => [:u_jtag, :io_tck]
  port :tck_l => [:u_jtag, :tck_l]
  port :jtag_id => [:u_jtag, :jtag_id]
  port :test_mode_pin => [:u_jtag, :test_mode_pin]
  port :afi_rng_ctl => [:u_jtag, :afi_rng_ctl]
  port :afi_tsr_div => [:u_jtag, :afi_tsr_div]
  port :afi_tsr_mode => [:u_jtag, :afi_tsr_mode]
  port :afi_pll_char_mode => [:u_jtag, :afi_pll_char_mode]
  port :afi_pll_div2 => [:u_jtag, :afi_pll_div2]
  port :afi_pll_trst_l => [:u_jtag, :afi_pll_trst_l]
  port :afi_tsr_tsel => [:u_jtag, :afi_tsr_tsel]
  port :afi_pll_clamp_fltr => [:u_jtag, :afi_pll_clamp_fltr]
  port :creg_jtag_scratch_data => [:u_jtag, :creg_jtag_scratch_data]
  port :creg_jtag_rdrtrn_data => [:u_jtag, :creg_jtag_rdrtrn_data]
  port :creg_jtag_rdrtrn_vld => [:u_jtag, :creg_jtag_rdrtrn_vld]
  port :bist_jtag_result => [:u_jtag, :bist_jtag_result]
  port :bist_jtag_abort_done => [:u_jtag, :bist_jtag_abort_done]
  port :pll_bypass_pin => [:u_jtag, :pll_bypass_pin]
  port :pll_reset_ref_l => [:u_jtag, :pll_reset_ref_l]
  port :spc0_ctu_sscan_out => [:u_jtag, :spc0_ctu_sscan_out]
  port :spc1_ctu_sscan_out => [:u_jtag, :spc1_ctu_sscan_out]
  port :spc2_ctu_sscan_out => [:u_jtag, :spc2_ctu_sscan_out]
  port :spc3_ctu_sscan_out => [:u_jtag, :spc3_ctu_sscan_out]
  port :spc4_ctu_sscan_out => [:u_jtag, :spc4_ctu_sscan_out]
  port :spc5_ctu_sscan_out => [:u_jtag, :spc5_ctu_sscan_out]
  port :spc6_ctu_sscan_out => [:u_jtag, :spc6_ctu_sscan_out]
  port :spc7_ctu_sscan_out => [:u_jtag, :spc7_ctu_sscan_out]
  port :pads_ctu_bsi => [:u_jtag, :pads_ctu_bsi]
  port :pads_ctu_si => [:u_jtag, :pads_ctu_si]
  port :sctag2_ctu_serial_scan_in => [:u_jtag, :sctag2_ctu_serial_scan_in]
  port :efc_ctu_data_out => [:u_jtag, :efc_ctu_data_out]

  instance :u_bist, CtuDftBist
  port [:u_bist, :dft_wake_thr] => :dft_wake_thr
  port [:u_bist, :bist_jtag_result] => :u_bist_bist_jtag_result
  port [:u_bist, :bist_jtag_abort_done] => :bist_jtag_abort_done
  port [:u_bist, :ctu_sctag0_mbisten] => :ctu_sctag0_mbisten
  port [:u_bist, :ctu_sctag1_mbisten] => :ctu_sctag1_mbisten
  port [:u_bist, :ctu_sctag2_mbisten] => :ctu_sctag2_mbisten
  port [:u_bist, :ctu_sctag3_mbisten] => :ctu_sctag3_mbisten
  port [:u_bist, :ctu_spc7_mbisten] => :ctu_spc7_mbisten
  port [:u_bist, :ctu_spc6_mbisten] => :ctu_spc6_mbisten
  port [:u_bist, :ctu_spc5_mbisten] => :ctu_spc5_mbisten
  port [:u_bist, :ctu_spc4_mbisten] => :ctu_spc4_mbisten
  port [:u_bist, :ctu_spc3_mbisten] => :ctu_spc3_mbisten
  port [:u_bist, :ctu_spc2_mbisten] => :ctu_spc2_mbisten
  port [:u_bist, :ctu_spc1_mbisten] => :ctu_spc1_mbisten
  port [:u_bist, :ctu_spc0_mbisten] => :ctu_spc0_mbisten
  port :cmp_clk => [:u_bist, :cmp_clk]
  port :cmp_rst_l => [:u_bist, :cmp_rst_l]
  port :cmp_tx_en => [:u_bist, :cmp_tx_en]
  port :cmp_rx_en => [:u_bist, :cmp_rx_en]
  port :jbus_clk => [:u_bist, :jbus_clk]
  port :jbus_rst_l => [:u_bist, :jbus_rst_l]
  port :io_tck => [:u_bist, :io_tck]
  port :iob_ctu_coreavail => [:u_bist, :iob_ctu_coreavail]
  port :clsp_bist_dobist => [:u_bist, :clsp_bist_dobist]
  port :clsp_bist_type => [:u_bist, :clsp_bist_type]
  port :clsp_bist_ctrl => [:u_bist, :clsp_bist_ctrl]
  port :jtag_bist_serial => [:u_bist, :jtag_bist_serial]
  port :jtag_bist_parallel => [:u_bist, :jtag_bist_parallel]
  port :jtag_bist_active => [:u_bist, :jtag_bist_active]
  port :jtag_bist_abort => [:u_bist, :jtag_bist_abort]
  port :sctag0_ctu_mbistdone => [:u_bist, :sctag0_ctu_mbistdone]
  port :sctag1_ctu_mbistdone => [:u_bist, :sctag1_ctu_mbistdone]
  port :sctag2_ctu_mbistdone => [:u_bist, :sctag2_ctu_mbistdone]
  port :sctag3_ctu_mbistdone => [:u_bist, :sctag3_ctu_mbistdone]
  port :spc7_ctu_mbistdone => [:u_bist, :spc7_ctu_mbistdone]
  port :spc6_ctu_mbistdone => [:u_bist, :spc6_ctu_mbistdone]
  port :spc5_ctu_mbistdone => [:u_bist, :spc5_ctu_mbistdone]
  port :spc4_ctu_mbistdone => [:u_bist, :spc4_ctu_mbistdone]
  port :spc3_ctu_mbistdone => [:u_bist, :spc3_ctu_mbistdone]
  port :spc2_ctu_mbistdone => [:u_bist, :spc2_ctu_mbistdone]
  port :spc1_ctu_mbistdone => [:u_bist, :spc1_ctu_mbistdone]
  port :spc0_ctu_mbistdone => [:u_bist, :spc0_ctu_mbistdone]
  port :sctag0_ctu_mbisterr => [:u_bist, :sctag0_ctu_mbisterr]
  port :sctag1_ctu_mbisterr => [:u_bist, :sctag1_ctu_mbisterr]
  port :sctag2_ctu_mbisterr => [:u_bist, :sctag2_ctu_mbisterr]
  port :sctag3_ctu_mbisterr => [:u_bist, :sctag3_ctu_mbisterr]
  port :spc7_ctu_mbisterr => [:u_bist, :spc7_ctu_mbisterr]
  port :spc6_ctu_mbisterr => [:u_bist, :spc6_ctu_mbisterr]
  port :spc5_ctu_mbisterr => [:u_bist, :spc5_ctu_mbisterr]
  port :spc4_ctu_mbisterr => [:u_bist, :spc4_ctu_mbisterr]
  port :spc3_ctu_mbisterr => [:u_bist, :spc3_ctu_mbisterr]
  port :spc2_ctu_mbisterr => [:u_bist, :spc2_ctu_mbisterr]
  port :spc1_ctu_mbisterr => [:u_bist, :spc1_ctu_mbisterr]
  port :spc0_ctu_mbisterr => [:u_bist, :spc0_ctu_mbisterr]

  instance :u_creg, CtuDftCreg
  port [:u_creg, :creg_jtag_scratch_data] => :u_creg_creg_jtag_scratch_data
  port [:u_creg, :creg_jtag_rdrtrn_data] => :u_creg_creg_jtag_rdrtrn_data
  port [:u_creg, :creg_jtag_rdrtrn_vld] => :creg_jtag_rdrtrn_vld
  port [:u_creg, :tap_iob_stall] => :tap_iob_stall
  port [:u_creg, :tap_iob_vld] => :tap_iob_vld
  port [:u_creg, :tap_iob_data] => :u_creg_tap_iob_data
  port [:u_creg, :rt_ack] => :rt_ack
  port [:u_creg, :rt_data_out] => :u_creg_rt_data_out
  port :io_tck => [:u_creg, :io_tck]
  port :jbus_clk => [:u_creg, :jbus_clk]
  port :jbus_rst_l => [:u_creg, :jbus_rst_l]
  port :io_pwron_rst_l => [:u_creg, :io_pwron_rst_l]
  port :test_mode_pin => [:u_creg, :test_mode_pin]
  port :bist_mode_pin => [:u_creg, :bist_mode_pin]
  port :start_clk_jl => [:u_creg, :start_clk_jl]
  port :jtag_creg_addr => [:u_creg, :jtag_creg_addr]
  port :jtag_creg_data => [:u_creg, :jtag_creg_data]
  port :jtag_creg_rd_en => [:u_creg, :jtag_creg_rd_en]
  port :jtag_creg_wr_en => [:u_creg, :jtag_creg_wr_en]
  port :jtag_creg_addr_en => [:u_creg, :jtag_creg_addr_en]
  port :jtag_creg_data_en => [:u_creg, :jtag_creg_data_en]
  port :jtag_creg_rdrtrn_complete => [:u_creg, :jtag_creg_rdrtrn_complete]
  port :iob_tap_vld => [:u_creg, :iob_tap_vld]
  port :iob_tap_data => [:u_creg, :iob_tap_data]
  port :iob_tap_stall => [:u_creg, :iob_tap_stall]
  port :rt_valid => [:u_creg, :rt_valid]
  port :rt_addr_data => [:u_creg, :rt_addr_data]
  port :rt_read_write => [:u_creg, :rt_read_write]
  port :rt_high_low => [:u_creg, :rt_high_low]
  port :rt_data_in => [:u_creg, :rt_data_in]
  port :bist_jtag_result => [:u_creg, :bist_jtag_result]

  behavior do
    jtag_creg_addr <= u_jtag_jtag_creg_addr
    jtag_creg_data <= u_jtag_jtag_creg_data
    jtag_bist_active <= u_jtag_jtag_bist_active
    dft_pll_div2 <= u_jtag_dft_pll_div2
    jtag_clsp_stop_id <= u_jtag_jtag_clsp_stop_id
    jtag_nstep_domain <= u_jtag_jtag_nstep_domain
    jtag_nstep_count <= u_jtag_jtag_nstep_count
    ctu_sel_cpu <= u_jtag_ctu_sel_cpu
    ctu_sel_dram <= u_jtag_ctu_sel_dram
    ctu_sel_jbus <= u_jtag_ctu_sel_jbus
    ctu_spc_sscan_tid <= u_jtag_ctu_spc_sscan_tid
    ctu_efc_rowaddr <= u_jtag_ctu_efc_rowaddr
    ctu_efc_coladdr <= u_jtag_ctu_efc_coladdr
    ctu_efc_read_mode <= u_jtag_ctu_efc_read_mode
    dft_rng_vctrl <= u_jtag_dft_rng_vctrl
    dft_tsr_div <= u_jtag_dft_tsr_div
    dft_tsr_tsel <= u_jtag_dft_tsr_tsel
    bist_jtag_result <= u_bist_bist_jtag_result
    creg_jtag_scratch_data <= u_creg_creg_jtag_scratch_data
    creg_jtag_rdrtrn_data <= u_creg_creg_jtag_rdrtrn_data
    tap_iob_data <= u_creg_tap_iob_data
    rt_data_out <= u_creg_rt_data_out
  end
end
