# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pad_ddr0.v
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

# design/sys/iop/pads/pad_ddr0/rtl/pad_ddr0.v:22 (fixed configuration)
class PadDdr0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pad_ddr0"
  end

  input :phase_10ps
  output :physical_clock_disagree
  input :bscan_mode_ctl_in
  input :spare_ddr0_paddata, width: 7
  input :ddr_si
  input :ddr0_dll_bypass_l
  input :ddr0_bypass_data, width: 5
  input :spare_ddr0_pin_in
  output :spare_ddr0_pin_out
  output :spare_ddr0_pin_oe
  output :spare_ddr0_pin_invalid
  input :clkobs_in, width: 2
  output :clkobs_out, width: 2
  output :clkobs_oe, width: 2
  output :clkobs_invalid, width: 2
  input :spare_ddr0_pindata
  input :ctu_io_clkobs, width: 2
  input :tck
  input :spare_ddr0_pad_in, width: 7
  output :spare_ddr0_pad_out, width: 7
  output :spare_ddr0_pad_oe, width: 7
  output :spare_ddr0_pad_invalid, width: 7
  input :ddr_testmode_l
  input :ddr_se
  input :ps_select
  output :ddr_so
  output :pad_ddr0_sscan_out
  input :afo, width: 144
  input :bypass_enable
  output :bscan_hiz_l_out
  output :bscan_shift_dr_out
  output :ps_select_out
  output :bscan_update_dr_out
  input :vdd18
  input :test_mode
  input :serial_in, width: 144
  output :bypass_enable_out
  output :bscan_clock_dr_out
  output :serial_out, width: 144
  output :afi, width: 144
  output :bscan_mode_ctl_out
  input :bscan_hiz_l_in
  input :dram0_dq_in, width: 128
  output :dram0_dq_out, width: 128
  output :dram0_dq_oe, width: 128
  output :dram0_dq_invalid, width: 128
  input :dram0_dqs_in, width: 36
  output :dram0_dqs_out, width: 36
  output :dram0_dqs_oe, width: 36
  output :dram0_dqs_invalid, width: 36
  output :dram0_dqs_delay_src, width: 36
  input :dram0_dqs_delayed, width: 36
  input :dram0_cb_in, width: 16
  output :dram0_cb_out, width: 16
  output :dram0_cb_oe, width: 16
  output :dram0_cb_invalid, width: 16
  input :dram0_addr_in, width: 15
  output :dram0_addr_out, width: 15
  output :dram0_addr_oe, width: 15
  output :dram0_addr_invalid, width: 15
  input :dram0_ba_in, width: 3
  output :dram0_ba_out, width: 3
  output :dram0_ba_oe, width: 3
  output :dram0_ba_invalid, width: 3
  input :dram0_cs_l_in, width: 4
  output :dram0_cs_l_out, width: 4
  output :dram0_cs_l_oe, width: 4
  output :dram0_cs_l_invalid, width: 4
  input :dram0_we_l_in
  output :dram0_we_l_out
  output :dram0_we_l_oe
  output :dram0_we_l_invalid
  input :dram0_cas_l_in
  output :dram0_cas_l_out
  output :dram0_cas_l_oe
  output :dram0_cas_l_invalid
  input :dram0_ras_l_in
  output :dram0_ras_l_out
  output :dram0_ras_l_oe
  output :dram0_ras_l_invalid
  input :dram0_cke_in
  output :dram0_cke_out
  output :dram0_cke_oe
  output :dram0_cke_invalid
  input :dram0_ck_n_in, width: 4
  output :dram0_ck_n_out, width: 4
  output :dram0_ck_n_oe, width: 4
  output :dram0_ck_n_invalid, width: 4
  input :dram0_ck_p_in, width: 4
  output :dram0_ck_p_out, width: 4
  output :dram0_ck_p_oe, width: 4
  output :dram0_ck_p_invalid, width: 4
  input :ctu_ddr0_iodll_rst_l
  input :dram_adbginit_l
  output :pad_ddr0_bso
  output :ddr0_ddr1_cbd, width: 8
  input :dram_arst_l
  input :dram_gdbginit_l
  input :bscan_clock_dr_in
  input :ctu_ddr0_dll_delayctr, width: 3
  input :pad_ddr0_bsi
  input :pad_ddr0_sscan_in
  input :ctu_io_sscan_se
  input :ctu_io_sscan_update
  input :ctu_global_snap
  input :dram01_p_ref_res
  output :dram01_p_ref_res_out
  output :dram01_p_ref_res_oe
  output :dram01_p_ref_res_invalid
  output :ddr0_ddr1_cbu, width: 8
  input :bscan_shift_dr_in
  input :dram01_n_ref_res
  output :dram01_n_ref_res_out
  output :dram01_n_ref_res_oe
  output :dram01_n_ref_res_invalid
  output :ddr0_ctu_dll_overflow
  input :bscan_update_dr_in
  input :dram0_io_ptr_clk_inv, width: 5
  input :dram_gclk, width: 2
  input :dram0_io_write_en_l
  input :dram0_io_ras_l
  input :dram0_io_cke
  output :io_dram0_data_in, width: 256
  input :dram0_io_drive_data
  input :dram0_io_addr, width: 15
  output :io_dram0_data_valid
  input :dram0_io_pad_enable
  output :io_dram0_ecc_in, width: 32
  input :dram0_io_data_out, width: 288
  input :dram0_io_drive_enable
  input :dram0_io_channel_disabled
  input :dram_grst_l
  input :clk_ddr0_cken
  input :dram0_io_cs_l, width: 4
  input :dram0_io_cas_l
  input :dram0_io_clk_enable
  input :dram0_io_bank, width: 3
  input :dram0_io_pad_clk_inv
  output :ddr0_ctu_dll_lock
  output :ddr0_lpf_code, width: 5

  wire :dram0_addr, width: 15
  wire :dram0_ba, width: 3
  wire :dram0_cs_l, width: 4
  wire :dram0_ck_n, width: 4
  wire :dram0_ck_p, width: 4
  wire :spare_ddr0_pin
  wire :clkobs, width: 2
  wire :spare_ddr0_pad, width: 7
  wire :dram0_dq, width: 128
  wire :dram0_dqs, width: 36
  wire :dram0_cb, width: 16
  wire :dram0_we_l
  wire :dram0_cas_l
  wire :dram0_ras_l
  wire :dram0_cke
  wire :vdd
  wire :vss
  wire :net223, width: 8
  wire :net243, width: 8
  wire :net191
  wire :clk_ddr0_cken_buf
  wire :strobe
  wire :rst_l
  wire :sscan0
  wire :net224
  wire :scan0
  wire :scan1
  wire :scan2
  wire :scan3
  wire :net244
  wire :ddr_se_buf
  wire :rclk
  wire :arst2_l
  wire :ddr_so_pre_latch
  wire :ddr0_lpf_code_pre, width: 5
  wire :scan3_pre
  wire :ddr0_ddr_ch_afi, width: 144
  wire :ddr0_ddr_ch_serial_out, width: 144
  wire :ddr0_ddr_ch_spare_ddr_pin_in, width: 10
  wire :ddr0_ddr_ch_spare_ddr_pin_out, width: 10
  wire :ddr0_ddr_ch_spare_ddr_pin_oe, width: 10
  wire :ddr0_ddr_ch_spare_ddr_pin_invalid, width: 10
  wire :ddr0_ddr_ch_spare_ddr_data, width: 10
  wire :ddr0_ddr_ch_io_dram_data_in, width: 256
  wire :ddr0_ddr_ch_io_dram_ecc_in, width: 32
  wire :ddr0_ddr_ch_dram_dq_out, width: 128
  wire :ddr0_ddr_ch_dram_dq_oe, width: 128
  wire :ddr0_ddr_ch_dram_dq_invalid, width: 128
  wire :ddr0_ddr_ch_dram_addr_out, width: 15
  wire :ddr0_ddr_ch_dram_addr_oe, width: 15
  wire :ddr0_ddr_ch_dram_addr_invalid, width: 15
  wire :ddr0_ddr_ch_dram_cb_out, width: 16
  wire :ddr0_ddr_ch_dram_cb_oe, width: 16
  wire :ddr0_ddr_ch_dram_cb_invalid, width: 16
  wire :ddr0_ddr_ch_dram_dqs_out, width: 36
  wire :ddr0_ddr_ch_dram_dqs_oe, width: 36
  wire :ddr0_ddr_ch_dram_dqs_invalid, width: 36
  wire :ddr0_ddr_ch_dram_dqs_delay_src, width: 36
  wire :ddr0_ddr_ch_dram_ba_out, width: 3
  wire :ddr0_ddr_ch_dram_ba_oe, width: 3
  wire :ddr0_ddr_ch_dram_ba_invalid, width: 3
  wire :ddr0_ddr_ch_dram_ck_n_out, width: 4
  wire :ddr0_ddr_ch_dram_ck_n_oe, width: 4
  wire :ddr0_ddr_ch_dram_ck_n_invalid, width: 4
  wire :ddr0_ddr_ch_dram_ck_p_out, width: 4
  wire :ddr0_ddr_ch_dram_ck_p_oe, width: 4
  wire :ddr0_ddr_ch_dram_ck_p_invalid, width: 4
  wire :ddr0_ddr_ch_dram_cs_l_out, width: 4
  wire :ddr0_ddr_ch_dram_cs_l_oe, width: 4
  wire :ddr0_ddr_ch_dram_cs_l_invalid, width: 4
  wire :ddr0_impctl_pulldown_z, width: 8
  wire :ddr0_impctl_pulldown_from_csr, width: 8
  wire :ddr0_impctl_pulldown_to_csr, width: 8
  wire :ddr0_iodll_code_adjust_s_percent_ctrl_out, width: 5
  wire :ddr0_master_dll_lpf_out, width: 5
  wire :ddr0_impctl_pullup_z, width: 8
  wire :ddr0_impctl_pullup_from_csr, width: 8
  wire :ddr0_impctl_pullup_to_csr, width: 8
  wire :net243_0_0
  wire :net243_1_1
  wire :net243_2_2
  wire :net243_3_3
  wire :net243_4_4
  wire :net243_5_5
  wire :net243_6_6
  wire :net243_7_7
  wire :net223_0_0
  wire :net223_1_1
  wire :net223_2_2
  wire :net223_3_3
  wire :net223_4_4
  wire :net223_5_5
  wire :net223_6_6
  wire :net223_7_7

  instance :pad_ddr0_header, BwClkClDdrDdr
  port :phase_10ps => [:pad_ddr0_header, :phase_10ps]
  port [:pad_ddr0_header, :physical_clock_disagree] => :physical_clock_disagree
  port [:pad_ddr0_header, :so] => :ddr_so_pre_latch
  port [:pad_ddr0_header, :rclk] => :rclk
  port [:pad_ddr0_header, :dbginit_l] => :net191
  port [:pad_ddr0_header, :cluster_grst_l] => :rst_l
  port :scan3 => [:pad_ddr0_header, :si]
  port :ddr_se_buf => [:pad_ddr0_header, :se]
  port :dram_grst_l => [:pad_ddr0_header, :grst_l]
  port :dram_gdbginit_l => [:pad_ddr0_header, :gdbginit_l]
  port :dram_gclk => [:pad_ddr0_header, :gclk]
  port :clk_ddr0_cken_buf => [:pad_ddr0_header, :cluster_cken]
  port :dram_arst_l => [:pad_ddr0_header, :arst_l]
  port :arst2_l => [:pad_ddr0_header, :arst2_l]
  port :dram_adbginit_l => [:pad_ddr0_header, :adbginit_l]
  port :rclk => [:pad_ddr0_header, :ddr_rclk]

  instance :ddr0_ddr_ch, DdrCh
  port :bscan_update_dr_in => [:ddr0_ddr_ch, :update_dr_in]
  port :bscan_mode_ctl_in => [:ddr0_ddr_ch, :mode_ctrl_in]
  port :bscan_shift_dr_in => [:ddr0_ddr_ch, :shift_dr_in]
  port :bscan_clock_dr_in => [:ddr0_ddr_ch, :clock_dr_in]
  port :bscan_hiz_l_in => [:ddr0_ddr_ch, :hiz_n_in]
  port :afo => [:ddr0_ddr_ch, :afo]
  port :serial_in => [:ddr0_ddr_ch, :serial_in]
  port [:ddr0_ddr_ch, :afi] => :ddr0_ddr_ch_afi
  port [:ddr0_ddr_ch, :serial_out] => :ddr0_ddr_ch_serial_out
  port :ddr_testmode_l => [:ddr0_ddr_ch, :testmode_l]
  port :test_mode => [:ddr0_ddr_ch, :test_mode]
  port [:ddr0_ddr_ch, :bypass_enable_out] => :bypass_enable_out
  port [:ddr0_ddr_ch, :ps_select_out] => :ps_select_out
  port :rclk => [:ddr0_ddr_ch, :rclk]
  port :ddr_se_buf => [:ddr0_ddr_ch, :se]
  port [:ddr0_ddr_ch, :pad_clk_so] => :scan0
  port :ddr_si => [:ddr0_ddr_ch, :pad_clk_si]
  port :dram0_io_data_out => [:ddr0_ddr_ch, :dram_io_data_out]
  port :ddr0_ddr_ch_spare_ddr_pin_in => [:ddr0_ddr_ch, :spare_ddr_pin_in]
  port [:ddr0_ddr_ch, :spare_ddr_pin_out] => :ddr0_ddr_ch_spare_ddr_pin_out
  port [:ddr0_ddr_ch, :spare_ddr_pin_oe] => :ddr0_ddr_ch_spare_ddr_pin_oe
  port [:ddr0_ddr_ch, :spare_ddr_pin_invalid] => :ddr0_ddr_ch_spare_ddr_pin_invalid
  port :ddr0_ddr_ch_spare_ddr_data => [:ddr0_ddr_ch, :spare_ddr_data]
  port [:ddr0_ddr_ch, :arst_l_out] => :arst2_l
  port :dram0_io_ptr_clk_inv => [:ddr0_ddr_ch, :dram_io_ptr_clk_inv]
  port [:ddr0_ddr_ch, :bso] => :pad_ddr0_bso
  port :pad_ddr0_bsi => [:ddr0_ddr_ch, :bsi]
  port [:ddr0_ddr_ch, :mode_ctrl_out] => :bscan_mode_ctl_out
  port [:ddr0_ddr_ch, :update_dr_out] => :bscan_update_dr_out
  port [:ddr0_ddr_ch, :shift_dr_out] => :bscan_shift_dr_out
  port [:ddr0_ddr_ch, :clock_dr_out] => :bscan_clock_dr_out
  port [:ddr0_ddr_ch, :hiz_n_out] => :bscan_hiz_l_out
  port :bypass_enable => [:ddr0_ddr_ch, :bypass_enable_in]
  port :ps_select => [:ddr0_ddr_ch, :ps_select_in]
  port :strobe => [:ddr0_ddr_ch, :strobe]
  port [:ddr0_ddr_ch, :io_dram_data_in] => :ddr0_ddr_ch_io_dram_data_in
  port [:ddr0_ddr_ch, :io_dram_ecc_in] => :ddr0_ddr_ch_io_dram_ecc_in
  port :dram0_io_addr => [:ddr0_ddr_ch, :dram_io_addr]
  port :dram0_io_clk_enable => [:ddr0_ddr_ch, :dram_io_clk_enable]
  port :dram0_io_cke => [:ddr0_ddr_ch, :dram_io_cke]
  port :dram0_io_bank => [:ddr0_ddr_ch, :dram_io_bank]
  port :dram0_io_ras_l => [:ddr0_ddr_ch, :dram_io_ras_l]
  port :dram0_io_write_en_l => [:ddr0_ddr_ch, :dram_io_write_en_l]
  port :dram0_io_cas_l => [:ddr0_ddr_ch, :dram_io_cas_l]
  port :dram0_io_cs_l => [:ddr0_ddr_ch, :dram_io_cs_l]
  port :dram0_dq => [:ddr0_ddr_ch, :dram_dq_in]
  port [:ddr0_ddr_ch, :dram_dq_out] => :ddr0_ddr_ch_dram_dq_out
  port [:ddr0_ddr_ch, :dram_dq_oe] => :ddr0_ddr_ch_dram_dq_oe
  port [:ddr0_ddr_ch, :dram_dq_invalid] => :ddr0_ddr_ch_dram_dq_invalid
  port :dram0_addr => [:ddr0_ddr_ch, :dram_addr_in]
  port [:ddr0_ddr_ch, :dram_addr_out] => :ddr0_ddr_ch_dram_addr_out
  port [:ddr0_ddr_ch, :dram_addr_oe] => :ddr0_ddr_ch_dram_addr_oe
  port [:ddr0_ddr_ch, :dram_addr_invalid] => :ddr0_ddr_ch_dram_addr_invalid
  port :dram0_cb => [:ddr0_ddr_ch, :dram_cb_in]
  port [:ddr0_ddr_ch, :dram_cb_out] => :ddr0_ddr_ch_dram_cb_out
  port [:ddr0_ddr_ch, :dram_cb_oe] => :ddr0_ddr_ch_dram_cb_oe
  port [:ddr0_ddr_ch, :dram_cb_invalid] => :ddr0_ddr_ch_dram_cb_invalid
  port :dram0_dqs => [:ddr0_ddr_ch, :dram_dqs_in]
  port [:ddr0_ddr_ch, :dram_dqs_out] => :ddr0_ddr_ch_dram_dqs_out
  port [:ddr0_ddr_ch, :dram_dqs_oe] => :ddr0_ddr_ch_dram_dqs_oe
  port [:ddr0_ddr_ch, :dram_dqs_invalid] => :ddr0_ddr_ch_dram_dqs_invalid
  port [:ddr0_ddr_ch, :dram_dqs_delay_src] => :ddr0_ddr_ch_dram_dqs_delay_src
  port :dram0_dqs_delayed => [:ddr0_ddr_ch, :dram_dqs_delayed]
  port :dram0_cke => [:ddr0_ddr_ch, :dram_cke_in]
  port [:ddr0_ddr_ch, :dram_cke_out] => :dram0_cke_out
  port [:ddr0_ddr_ch, :dram_cke_oe] => :dram0_cke_oe
  port [:ddr0_ddr_ch, :dram_cke_invalid] => :dram0_cke_invalid
  port :dram0_ba => [:ddr0_ddr_ch, :dram_ba_in]
  port [:ddr0_ddr_ch, :dram_ba_out] => :ddr0_ddr_ch_dram_ba_out
  port [:ddr0_ddr_ch, :dram_ba_oe] => :ddr0_ddr_ch_dram_ba_oe
  port [:ddr0_ddr_ch, :dram_ba_invalid] => :ddr0_ddr_ch_dram_ba_invalid
  port :dram0_ck_n => [:ddr0_ddr_ch, :dram_ck_n_in]
  port [:ddr0_ddr_ch, :dram_ck_n_out] => :ddr0_ddr_ch_dram_ck_n_out
  port [:ddr0_ddr_ch, :dram_ck_n_oe] => :ddr0_ddr_ch_dram_ck_n_oe
  port [:ddr0_ddr_ch, :dram_ck_n_invalid] => :ddr0_ddr_ch_dram_ck_n_invalid
  port :dram0_ck_p => [:ddr0_ddr_ch, :dram_ck_p_in]
  port [:ddr0_ddr_ch, :dram_ck_p_out] => :ddr0_ddr_ch_dram_ck_p_out
  port [:ddr0_ddr_ch, :dram_ck_p_oe] => :ddr0_ddr_ch_dram_ck_p_oe
  port [:ddr0_ddr_ch, :dram_ck_p_invalid] => :ddr0_ddr_ch_dram_ck_p_invalid
  port [:ddr0_ddr_ch, :io_dram_data_valid] => :io_dram0_data_valid
  port :dram0_ras_l => [:ddr0_ddr_ch, :dram_ras_l_in]
  port [:ddr0_ddr_ch, :dram_ras_l_out] => :dram0_ras_l_out
  port [:ddr0_ddr_ch, :dram_ras_l_oe] => :dram0_ras_l_oe
  port [:ddr0_ddr_ch, :dram_ras_l_invalid] => :dram0_ras_l_invalid
  port :dram0_we_l => [:ddr0_ddr_ch, :dram_we_l_in]
  port [:ddr0_ddr_ch, :dram_we_l_out] => :dram0_we_l_out
  port [:ddr0_ddr_ch, :dram_we_l_oe] => :dram0_we_l_oe
  port [:ddr0_ddr_ch, :dram_we_l_invalid] => :dram0_we_l_invalid
  port :dram0_cas_l => [:ddr0_ddr_ch, :dram_cas_l_in]
  port [:ddr0_ddr_ch, :dram_cas_l_out] => :dram0_cas_l_out
  port [:ddr0_ddr_ch, :dram_cas_l_oe] => :dram0_cas_l_oe
  port [:ddr0_ddr_ch, :dram_cas_l_invalid] => :dram0_cas_l_invalid
  port :dram0_cs_l => [:ddr0_ddr_ch, :dram_cs_l_in]
  port [:ddr0_ddr_ch, :dram_cs_l_out] => :ddr0_ddr_ch_dram_cs_l_out
  port [:ddr0_ddr_ch, :dram_cs_l_oe] => :ddr0_ddr_ch_dram_cs_l_oe
  port [:ddr0_ddr_ch, :dram_cs_l_invalid] => :ddr0_ddr_ch_dram_cs_l_invalid
  port :vdd => [:ddr0_ddr_ch, :burst_length_four]
  port :dram0_io_pad_clk_inv => [:ddr0_ddr_ch, :dram_io_pad_clk_inv]
  port :dram0_io_pad_enable => [:ddr0_ddr_ch, :dram_io_pad_enable]
  port :dram0_io_drive_enable => [:ddr0_ddr_ch, :dram_io_drive_enable]
  port :rst_l => [:ddr0_ddr_ch, :rst_l]
  port :ddr0_lpf_code => [:ddr0_ddr_ch, :lpf_code]
  port :dram0_io_channel_disabled => [:ddr0_ddr_ch, :dram_io_channel_disabled]
  port :dram0_io_drive_data => [:ddr0_ddr_ch, :dram_io_drive_data]
  port :ddr0_ddr1_cbu => [:ddr0_ddr_ch, :cbu]
  port :vdd18 => [:ddr0_ddr_ch, :vdd_h]
  port :ddr0_ddr1_cbd => [:ddr0_ddr_ch, :cbd]
  port :dram_arst_l => [:ddr0_ddr_ch, :dram_arst_l]

  instance :ddr0_impctl_pulldown, BwIoDdrImpctlPulldown
  port :tck => [:ddr0_impctl_pulldown, :tclk]
  port :ctu_global_snap => [:ddr0_impctl_pulldown, :ctu_global_snap]
  port :sscan0 => [:ddr0_impctl_pulldown, :ctu_io_sscan_in]
  port :ctu_io_sscan_se => [:ddr0_impctl_pulldown, :ctu_io_sscan_se]
  port :ctu_io_sscan_update => [:ddr0_impctl_pulldown, :ctu_io_sscan_update]
  port [:ddr0_impctl_pulldown, :ctu_io_sscan_out] => :pad_ddr0_sscan_out
  port :rclk => [:ddr0_impctl_pulldown, :rclk]
  port [:ddr0_impctl_pulldown, :z] => :ddr0_impctl_pulldown_z
  port [:ddr0_impctl_pulldown, :deltabit] => :net244
  port :rst_l => [:ddr0_impctl_pulldown, :hard_reset_n]
  port :clk_ddr0_cken_buf => [:ddr0_impctl_pulldown, :clk_dis_l]
  port :ddr0_impctl_pulldown_from_csr => [:ddr0_impctl_pulldown, :from_csr]
  port :vss => [:ddr0_impctl_pulldown, :we_csr]
  port :scan1 => [:ddr0_impctl_pulldown, :si]
  port :ddr_se_buf => [:ddr0_impctl_pulldown, :se]
  port :vdd18 => [:ddr0_impctl_pulldown, :vdd18]
  port :dram01_n_ref_res => [:ddr0_impctl_pulldown, :pad_in]
  port [:ddr0_impctl_pulldown, :pad_out] => :dram01_n_ref_res_out
  port [:ddr0_impctl_pulldown, :pad_oe] => :dram01_n_ref_res_oe
  port [:ddr0_impctl_pulldown, :pad_invalid] => :dram01_n_ref_res_invalid
  port [:ddr0_impctl_pulldown, :to_csr] => :ddr0_impctl_pulldown_to_csr
  port [:ddr0_impctl_pulldown, :so] => :scan2

  instance :ddr0_iodll_code_adjust, BwIodllCodeAdjust
  port [:ddr0_iodll_code_adjust, :s_percent_ctrl_out] => :ddr0_iodll_code_adjust_s_percent_ctrl_out
  port [:ddr0_iodll_code_adjust, :so] => :scan3
  port :ddr0_bypass_data => [:ddr0_iodll_code_adjust, :bypass_data]
  port :rclk => [:ddr0_iodll_code_adjust, :ddr_clk_in]
  port :ctu_ddr0_dll_delayctr => [:ddr0_iodll_code_adjust, :delay_ctrl]
  port :ddr0_dll_bypass_l => [:ddr0_iodll_code_adjust, :io_dll_bypass_l]
  port :ctu_ddr0_iodll_rst_l => [:ddr0_iodll_code_adjust, :iodll_reset_l]
  port :ddr0_lpf_code_pre => [:ddr0_iodll_code_adjust, :s_controller_out]
  port :ddr_se_buf => [:ddr0_iodll_code_adjust, :se]
  port :scan3_pre => [:ddr0_iodll_code_adjust, :si]

  instance :ddr0_master_dll, BwIodll
  port :ddr0_bypass_data => [:ddr0_master_dll, :bypass_data]
  port :rclk => [:ddr0_master_dll, :ddr_clk_in]
  port :ddr_testmode_l => [:ddr0_master_dll, :ddr_testmode_l]
  port :ctu_ddr0_dll_delayctr => [:ddr0_master_dll, :delay_ctrl]
  port :ddr0_dll_bypass_l => [:ddr0_master_dll, :io_dll_bypass_l]
  port :ctu_ddr0_iodll_rst_l => [:ddr0_master_dll, :io_dll_reset_l]
  port :ddr_se_buf => [:ddr0_master_dll, :se]
  port :scan2 => [:ddr0_master_dll, :si]
  port [:ddr0_master_dll, :iodll_lock] => :ddr0_ctu_dll_lock
  port [:ddr0_master_dll, :lpf_out] => :ddr0_master_dll_lpf_out
  port [:ddr0_master_dll, :overflow] => :ddr0_ctu_dll_overflow
  port [:ddr0_master_dll, :so] => :scan3_pre
  port [:ddr0_master_dll, :strobe] => :strobe

  instance :ddr0_impctl_pullup, BwIoDdrImpctlPullup
  port :rclk => [:ddr0_impctl_pullup, :rclk]
  port [:ddr0_impctl_pullup, :so] => :scan1
  port [:ddr0_impctl_pullup, :z] => :ddr0_impctl_pullup_z
  port [:ddr0_impctl_pullup, :deltabit] => :net224
  port :rst_l => [:ddr0_impctl_pullup, :hard_reset_n]
  port :clk_ddr0_cken_buf => [:ddr0_impctl_pullup, :clk_dis_l]
  port :ddr0_impctl_pullup_from_csr => [:ddr0_impctl_pullup, :from_csr]
  port :vss => [:ddr0_impctl_pullup, :we_csr]
  port :scan0 => [:ddr0_impctl_pullup, :si]
  port :ddr_se_buf => [:ddr0_impctl_pullup, :se]
  port :ctu_io_sscan_se => [:ddr0_impctl_pullup, :ctu_io_sscan_se]
  port :vdd18 => [:ddr0_impctl_pullup, :vdd18]
  port :pad_ddr0_sscan_in => [:ddr0_impctl_pullup, :ctu_io_sscan_in]
  port [:ddr0_impctl_pullup, :ctu_io_sscan_out] => :sscan0
  port :ctu_io_sscan_update => [:ddr0_impctl_pullup, :ctu_io_sscan_update]
  port :dram01_p_ref_res => [:ddr0_impctl_pullup, :pad_in]
  port [:ddr0_impctl_pullup, :pad_out] => :dram01_p_ref_res_out
  port [:ddr0_impctl_pullup, :pad_oe] => :dram01_p_ref_res_oe
  port [:ddr0_impctl_pullup, :pad_invalid] => :dram01_p_ref_res_invalid
  port [:ddr0_impctl_pullup, :to_csr] => :ddr0_impctl_pullup_to_csr
  port :ctu_global_snap => [:ddr0_impctl_pullup, :ctu_global_snap]
  port :tck => [:ddr0_impctl_pullup, :tclk]

  instance :I223, BwU1Buf40x
  port [:I223, :z] => :ddr_se_buf
  port :ddr_se => [:I223, :a]

  instance :I225, BwU1Buf40x
  port [:I225, :z] => :clk_ddr0_cken_buf
  port :clk_ddr0_cken => [:I225, :a]

  instance :lockup_latch, BwU1Scanl2x
  port [:lockup_latch, :so] => :ddr_so
  port :ddr_so_pre_latch => [:lockup_latch, :sd]
  port :rclk => [:lockup_latch, :ck]

  behavior do
    dram0_addr <= dram0_addr_in
    dram0_ba <= dram0_ba_in
    dram0_cs_l <= dram0_cs_l_in
    dram0_ck_n <= dram0_ck_n_in
    dram0_ck_p <= dram0_ck_p_in
    spare_ddr0_pin <= spare_ddr0_pin_in
    clkobs <= clkobs_in
    spare_ddr0_pad <= spare_ddr0_pad_in
    dram0_dq <= dram0_dq_in
    dram0_dqs <= dram0_dqs_in
    dram0_cb <= dram0_cb_in
    dram0_we_l <= dram0_we_l_in
    dram0_cas_l <= dram0_cas_l_in
    dram0_ras_l <= dram0_ras_l_in
    dram0_cke <= dram0_cke_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    afi <= ddr0_ddr_ch_afi
    serial_out <= ddr0_ddr_ch_serial_out
    ddr0_ddr_ch_spare_ddr_pin_in <= cat(spare_ddr0_pin, spare_ddr0_pad, clkobs)
    clkobs_out <= ddr0_ddr_ch_spare_ddr_pin_out[1..0]
    spare_ddr0_pad_out <= ddr0_ddr_ch_spare_ddr_pin_out[8..2]
    spare_ddr0_pin_out <= ddr0_ddr_ch_spare_ddr_pin_out[9]
    clkobs_oe <= ddr0_ddr_ch_spare_ddr_pin_oe[1..0]
    spare_ddr0_pad_oe <= ddr0_ddr_ch_spare_ddr_pin_oe[8..2]
    spare_ddr0_pin_oe <= ddr0_ddr_ch_spare_ddr_pin_oe[9]
    clkobs_invalid <= ddr0_ddr_ch_spare_ddr_pin_invalid[1..0]
    spare_ddr0_pad_invalid <= ddr0_ddr_ch_spare_ddr_pin_invalid[8..2]
    spare_ddr0_pin_invalid <= ddr0_ddr_ch_spare_ddr_pin_invalid[9]
    ddr0_ddr_ch_spare_ddr_data <= cat(spare_ddr0_pindata, spare_ddr0_paddata, ctu_io_clkobs)
    io_dram0_data_in <= ddr0_ddr_ch_io_dram_data_in
    io_dram0_ecc_in <= ddr0_ddr_ch_io_dram_ecc_in
    dram0_dq_out <= ddr0_ddr_ch_dram_dq_out
    dram0_dq_oe <= ddr0_ddr_ch_dram_dq_oe
    dram0_dq_invalid <= ddr0_ddr_ch_dram_dq_invalid
    dram0_addr_out <= ddr0_ddr_ch_dram_addr_out
    dram0_addr_oe <= ddr0_ddr_ch_dram_addr_oe
    dram0_addr_invalid <= ddr0_ddr_ch_dram_addr_invalid
    dram0_cb_out <= ddr0_ddr_ch_dram_cb_out
    dram0_cb_oe <= ddr0_ddr_ch_dram_cb_oe
    dram0_cb_invalid <= ddr0_ddr_ch_dram_cb_invalid
    dram0_dqs_out <= ddr0_ddr_ch_dram_dqs_out
    dram0_dqs_oe <= ddr0_ddr_ch_dram_dqs_oe
    dram0_dqs_invalid <= ddr0_ddr_ch_dram_dqs_invalid
    dram0_dqs_delay_src <= ddr0_ddr_ch_dram_dqs_delay_src
    dram0_ba_out <= ddr0_ddr_ch_dram_ba_out
    dram0_ba_oe <= ddr0_ddr_ch_dram_ba_oe
    dram0_ba_invalid <= ddr0_ddr_ch_dram_ba_invalid
    dram0_ck_n_out <= ddr0_ddr_ch_dram_ck_n_out
    dram0_ck_n_oe <= ddr0_ddr_ch_dram_ck_n_oe
    dram0_ck_n_invalid <= ddr0_ddr_ch_dram_ck_n_invalid
    dram0_ck_p_out <= ddr0_ddr_ch_dram_ck_p_out
    dram0_ck_p_oe <= ddr0_ddr_ch_dram_ck_p_oe
    dram0_ck_p_invalid <= ddr0_ddr_ch_dram_ck_p_invalid
    dram0_cs_l_out <= ddr0_ddr_ch_dram_cs_l_out
    dram0_cs_l_oe <= ddr0_ddr_ch_dram_cs_l_oe
    dram0_cs_l_invalid <= ddr0_ddr_ch_dram_cs_l_invalid
    ddr0_ddr1_cbd <= ddr0_impctl_pulldown_z
    ddr0_impctl_pulldown_from_csr <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
    ddr0_lpf_code <= ddr0_iodll_code_adjust_s_percent_ctrl_out
    ddr0_lpf_code_pre <= ddr0_master_dll_lpf_out
    ddr0_ddr1_cbu <= ddr0_impctl_pullup_z
    ddr0_impctl_pullup_from_csr <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
    net243_0_0 <= ddr0_impctl_pulldown_to_csr[7]
    net243_1_1 <= ddr0_impctl_pulldown_to_csr[6]
    net243_2_2 <= ddr0_impctl_pulldown_to_csr[5]
    net243_3_3 <= ddr0_impctl_pulldown_to_csr[4]
    net243_4_4 <= ddr0_impctl_pulldown_to_csr[3]
    net243_5_5 <= ddr0_impctl_pulldown_to_csr[2]
    net243_6_6 <= ddr0_impctl_pulldown_to_csr[1]
    net243_7_7 <= ddr0_impctl_pulldown_to_csr[0]
    net243 <= cat(
      net243_7_7, net243_6_6, net243_5_5, net243_4_4, net243_3_3, net243_2_2, net243_1_1, net243_0_0
    )
    net223_0_0 <= ddr0_impctl_pullup_to_csr[7]
    net223_1_1 <= ddr0_impctl_pullup_to_csr[6]
    net223_2_2 <= ddr0_impctl_pullup_to_csr[5]
    net223_3_3 <= ddr0_impctl_pullup_to_csr[4]
    net223_4_4 <= ddr0_impctl_pullup_to_csr[3]
    net223_5_5 <= ddr0_impctl_pullup_to_csr[2]
    net223_6_6 <= ddr0_impctl_pullup_to_csr[1]
    net223_7_7 <= ddr0_impctl_pullup_to_csr[0]
    net223 <= cat(
      net223_7_7, net223_6_6, net223_5_5, net223_4_4, net223_3_3, net223_2_2, net223_1_1, net223_0_0
    )
  end
end
