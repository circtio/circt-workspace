# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pad_ddr3.v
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

# design/sys/iop/pads/pad_ddr3/rtl/pad_ddr3.v:22 (fixed configuration)
class PadDdr3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pad_ddr3"
  end

  input :phase_10ps
  output :physical_clock_disagree
  input :ps_select
  input :bscan_mode_ctl_in
  input :spare_ddr3_pad_in, width: 7
  output :spare_ddr3_pad_out, width: 7
  output :spare_ddr3_pad_oe, width: 7
  output :spare_ddr3_pad_invalid, width: 7
  input :spare_ddr3_paddata, width: 7
  input :ddr_testmode_l
  input :bscan_clock_dr_in
  input :ddr3_bypass_data, width: 5
  input :ddr3_dll_bypass_l
  input :spare_ddr3_pindata, width: 3
  input :spare_ddr3_pin_in, width: 3
  output :spare_ddr3_pin_out, width: 3
  output :spare_ddr3_pin_oe, width: 3
  output :spare_ddr3_pin_invalid, width: 3
  output :bscan_mode_ctl_out
  output :pad_ddr3_bso
  input :dram_adbginit_l
  input :dram_gclk, width: 2
  input :ddr2_ddr3_cbd, width: 8
  input :dram3_dq_in, width: 128
  output :dram3_dq_out, width: 128
  output :dram3_dq_oe, width: 128
  output :dram3_dq_invalid, width: 128
  input :clk_ddr3_cken
  input :dram3_cb_in, width: 16
  output :dram3_cb_out, width: 16
  output :dram3_cb_oe, width: 16
  output :dram3_cb_invalid, width: 16
  input :dram3_ck_p_in, width: 4
  output :dram3_ck_p_out, width: 4
  output :dram3_ck_p_oe, width: 4
  output :dram3_ck_p_invalid, width: 4
  input :dram_arst_l
  input :dram_gdbginit_l
  input :dram3_ba_in, width: 3
  output :dram3_ba_out, width: 3
  output :dram3_ba_oe, width: 3
  output :dram3_ba_invalid, width: 3
  input :dram3_cas_l_in
  output :dram3_cas_l_out
  output :dram3_cas_l_oe
  output :dram3_cas_l_invalid
  input :dram3_ras_l_in
  output :dram3_ras_l_out
  output :dram3_ras_l_oe
  output :dram3_ras_l_invalid
  input :dram3_cke_in
  output :dram3_cke_out
  output :dram3_cke_oe
  output :dram3_cke_invalid
  input :ctu_ddr3_dll_delayctr, width: 3
  output :bscan_hiz_l_out
  output :bypass_enable_out
  output :bscan_shift_dr_out
  input :dram3_io_bank, width: 3
  input :bscan_hiz_l_in
  output :bscan_clock_dr_out
  output :bscan_update_dr_out
  output :serial_out, width: 144
  output :ddr_so
  input :dram3_io_pad_enable
  output :ps_select_out
  input :vdd18
  input :ctu_ddr3_iodll_rst_l
  input :dram3_io_ptr_clk_inv, width: 5
  output :afi, width: 144
  input :bypass_enable
  input :serial_in, width: 144
  input :pad_ddr3_bsi
  input :test_mode
  output :ddr3_ctu_dll_lock
  input :ddr_si
  input :dram_grst_l
  input :ddr_se
  input :dram3_dqs_in, width: 36
  output :dram3_dqs_out, width: 36
  output :dram3_dqs_oe, width: 36
  output :dram3_dqs_invalid, width: 36
  output :dram3_dqs_delay_src, width: 36
  input :dram3_dqs_delayed, width: 36
  input :dram3_addr_in, width: 15
  output :dram3_addr_out, width: 15
  output :dram3_addr_oe, width: 15
  output :dram3_addr_invalid, width: 15
  input :dram3_we_l_in
  output :dram3_we_l_out
  output :dram3_we_l_oe
  output :dram3_we_l_invalid
  input :dram3_ck_n_in, width: 4
  output :dram3_ck_n_out, width: 4
  output :dram3_ck_n_oe, width: 4
  output :dram3_ck_n_invalid, width: 4
  input :dram3_io_cs_l, width: 4
  input :afo, width: 144
  input :bscan_shift_dr_in
  input :dram3_io_write_en_l
  input :bscan_update_dr_in
  input :dram3_io_drive_enable
  output :ddr3_ctu_dll_overflow
  input :dram3_io_cas_l
  input :dram3_io_ras_l
  input :dram3_io_clk_enable
  output :io_dram3_data_valid
  input :dram3_io_addr, width: 15
  output :io_dram3_data_in, width: 256
  input :ddr2_ddr3_cbu, width: 8
  input :dram3_io_channel_disabled
  output :io_dram3_ecc_in, width: 32
  input :dram3_io_drive_data
  input :dram3_io_data_out, width: 288
  input :dram3_io_cke
  input :dram3_io_pad_clk_inv
  input :dram3_cs_l_in, width: 4
  output :dram3_cs_l_out, width: 4
  output :dram3_cs_l_oe, width: 4
  output :dram3_cs_l_invalid, width: 4
  output :ddr3_lpf_code, width: 5

  wire :dram3_ck_p, width: 4
  wire :dram3_ba, width: 3
  wire :dram3_addr, width: 15
  wire :dram3_ck_n, width: 4
  wire :dram3_cs_l, width: 4
  wire :spare_ddr3_pad, width: 7
  wire :spare_ddr3_pin, width: 3
  wire :dram3_dq, width: 128
  wire :dram3_cb, width: 16
  wire :dram3_dqs, width: 36
  wire :dram3_cas_l
  wire :dram3_ras_l
  wire :dram3_cke
  wire :dram3_we_l
  wire :vdd
  wire :strobe
  wire :rst_l
  wire :scan0
  wire :scan1
  wire :net157
  wire :rclk
  wire :arst2_l
  wire :ddr_so_pre_latch
  wire :ddr3_lpf_code_pre, width: 5
  wire :scan1_pre
  wire :ddr3_ddr_ch_b_afi, width: 144
  wire :ddr3_ddr_ch_b_serial_out, width: 144
  wire :ddr3_ddr_ch_b_spare_ddr_pin_in, width: 10
  wire :ddr3_ddr_ch_b_spare_ddr_pin_out, width: 10
  wire :ddr3_ddr_ch_b_spare_ddr_pin_oe, width: 10
  wire :ddr3_ddr_ch_b_spare_ddr_pin_invalid, width: 10
  wire :ddr3_ddr_ch_b_spare_ddr_data, width: 10
  wire :ddr3_ddr_ch_b_io_dram_data_in, width: 256
  wire :ddr3_ddr_ch_b_io_dram_ecc_in, width: 32
  wire :ddr3_ddr_ch_b_dram_dq_out, width: 128
  wire :ddr3_ddr_ch_b_dram_dq_oe, width: 128
  wire :ddr3_ddr_ch_b_dram_dq_invalid, width: 128
  wire :ddr3_ddr_ch_b_dram_addr_out, width: 15
  wire :ddr3_ddr_ch_b_dram_addr_oe, width: 15
  wire :ddr3_ddr_ch_b_dram_addr_invalid, width: 15
  wire :ddr3_ddr_ch_b_dram_cb_out, width: 16
  wire :ddr3_ddr_ch_b_dram_cb_oe, width: 16
  wire :ddr3_ddr_ch_b_dram_cb_invalid, width: 16
  wire :ddr3_ddr_ch_b_dram_dqs_out, width: 36
  wire :ddr3_ddr_ch_b_dram_dqs_oe, width: 36
  wire :ddr3_ddr_ch_b_dram_dqs_invalid, width: 36
  wire :ddr3_ddr_ch_b_dram_dqs_delay_src, width: 36
  wire :ddr3_ddr_ch_b_dram_ba_out, width: 3
  wire :ddr3_ddr_ch_b_dram_ba_oe, width: 3
  wire :ddr3_ddr_ch_b_dram_ba_invalid, width: 3
  wire :ddr3_ddr_ch_b_dram_ck_n_out, width: 4
  wire :ddr3_ddr_ch_b_dram_ck_n_oe, width: 4
  wire :ddr3_ddr_ch_b_dram_ck_n_invalid, width: 4
  wire :ddr3_ddr_ch_b_dram_ck_p_out, width: 4
  wire :ddr3_ddr_ch_b_dram_ck_p_oe, width: 4
  wire :ddr3_ddr_ch_b_dram_ck_p_invalid, width: 4
  wire :ddr3_ddr_ch_b_dram_cs_l_out, width: 4
  wire :ddr3_ddr_ch_b_dram_cs_l_oe, width: 4
  wire :ddr3_ddr_ch_b_dram_cs_l_invalid, width: 4
  wire :ddr3_iodll_code_adjust_s_percent_ctrl_out, width: 5
  wire :ddr3_master_dll_lpf_out, width: 5
  wire :spare_ddr3_pin_out_1_0, width: 2
  wire :spare_ddr3_pin_out_2_2
  wire :spare_ddr3_pin_oe_1_0, width: 2
  wire :spare_ddr3_pin_oe_2_2
  wire :spare_ddr3_pin_invalid_1_0, width: 2
  wire :spare_ddr3_pin_invalid_2_2

  instance :ddr3_ddr_ch_b, DdrChB
  port :afo => [:ddr3_ddr_ch_b, :afo]
  port :serial_in => [:ddr3_ddr_ch_b, :serial_in]
  port [:ddr3_ddr_ch_b, :afi] => :ddr3_ddr_ch_b_afi
  port [:ddr3_ddr_ch_b, :serial_out] => :ddr3_ddr_ch_b_serial_out
  port :ddr_si => [:ddr3_ddr_ch_b, :pad_clk_si]
  port :ddr_testmode_l => [:ddr3_ddr_ch_b, :testmode_l]
  port :test_mode => [:ddr3_ddr_ch_b, :test_mode]
  port [:ddr3_ddr_ch_b, :bypass_enable_out] => :bypass_enable_out
  port [:ddr3_ddr_ch_b, :ps_select_out] => :ps_select_out
  port :rclk => [:ddr3_ddr_ch_b, :rclk]
  port :ddr_se => [:ddr3_ddr_ch_b, :se]
  port [:ddr3_ddr_ch_b, :pad_clk_so] => :scan0
  port :bscan_update_dr_in => [:ddr3_ddr_ch_b, :update_dr_in]
  port :dram3_io_data_out => [:ddr3_ddr_ch_b, :dram_io_data_out]
  port :ddr3_ddr_ch_b_spare_ddr_pin_in => [:ddr3_ddr_ch_b, :spare_ddr_pin_in]
  port [:ddr3_ddr_ch_b, :spare_ddr_pin_out] => :ddr3_ddr_ch_b_spare_ddr_pin_out
  port [:ddr3_ddr_ch_b, :spare_ddr_pin_oe] => :ddr3_ddr_ch_b_spare_ddr_pin_oe
  port [:ddr3_ddr_ch_b, :spare_ddr_pin_invalid] => :ddr3_ddr_ch_b_spare_ddr_pin_invalid
  port :ddr3_ddr_ch_b_spare_ddr_data => [:ddr3_ddr_ch_b, :spare_ddr_data]
  port :dram3_io_ptr_clk_inv => [:ddr3_ddr_ch_b, :dram_io_ptr_clk_inv]
  port [:ddr3_ddr_ch_b, :bso] => :pad_ddr3_bso
  port :pad_ddr3_bsi => [:ddr3_ddr_ch_b, :bsi]
  port :bypass_enable => [:ddr3_ddr_ch_b, :bypass_enable_in]
  port [:ddr3_ddr_ch_b, :mode_ctrl_out] => :bscan_mode_ctl_out
  port [:ddr3_ddr_ch_b, :update_dr_out] => :bscan_update_dr_out
  port [:ddr3_ddr_ch_b, :shift_dr_out] => :bscan_shift_dr_out
  port [:ddr3_ddr_ch_b, :clock_dr_out] => :bscan_clock_dr_out
  port [:ddr3_ddr_ch_b, :hiz_n_out] => :bscan_hiz_l_out
  port :ps_select => [:ddr3_ddr_ch_b, :ps_select_in]
  port :bscan_mode_ctl_in => [:ddr3_ddr_ch_b, :mode_ctrl_in]
  port :bscan_shift_dr_in => [:ddr3_ddr_ch_b, :shift_dr_in]
  port :bscan_clock_dr_in => [:ddr3_ddr_ch_b, :clock_dr_in]
  port :bscan_hiz_l_in => [:ddr3_ddr_ch_b, :hiz_n_in]
  port :strobe => [:ddr3_ddr_ch_b, :strobe]
  port [:ddr3_ddr_ch_b, :arst_l_out] => :arst2_l
  port [:ddr3_ddr_ch_b, :io_dram_data_in] => :ddr3_ddr_ch_b_io_dram_data_in
  port [:ddr3_ddr_ch_b, :io_dram_ecc_in] => :ddr3_ddr_ch_b_io_dram_ecc_in
  port :dram3_io_addr => [:ddr3_ddr_ch_b, :dram_io_addr]
  port :dram3_io_clk_enable => [:ddr3_ddr_ch_b, :dram_io_clk_enable]
  port :dram3_io_cke => [:ddr3_ddr_ch_b, :dram_io_cke]
  port :dram3_io_bank => [:ddr3_ddr_ch_b, :dram_io_bank]
  port :dram3_io_ras_l => [:ddr3_ddr_ch_b, :dram_io_ras_l]
  port :dram3_io_write_en_l => [:ddr3_ddr_ch_b, :dram_io_write_en_l]
  port :dram3_io_cas_l => [:ddr3_ddr_ch_b, :dram_io_cas_l]
  port :dram3_io_cs_l => [:ddr3_ddr_ch_b, :dram_io_cs_l]
  port :dram3_dq => [:ddr3_ddr_ch_b, :dram_dq_in]
  port [:ddr3_ddr_ch_b, :dram_dq_out] => :ddr3_ddr_ch_b_dram_dq_out
  port [:ddr3_ddr_ch_b, :dram_dq_oe] => :ddr3_ddr_ch_b_dram_dq_oe
  port [:ddr3_ddr_ch_b, :dram_dq_invalid] => :ddr3_ddr_ch_b_dram_dq_invalid
  port :dram3_addr => [:ddr3_ddr_ch_b, :dram_addr_in]
  port [:ddr3_ddr_ch_b, :dram_addr_out] => :ddr3_ddr_ch_b_dram_addr_out
  port [:ddr3_ddr_ch_b, :dram_addr_oe] => :ddr3_ddr_ch_b_dram_addr_oe
  port [:ddr3_ddr_ch_b, :dram_addr_invalid] => :ddr3_ddr_ch_b_dram_addr_invalid
  port :dram3_cb => [:ddr3_ddr_ch_b, :dram_cb_in]
  port [:ddr3_ddr_ch_b, :dram_cb_out] => :ddr3_ddr_ch_b_dram_cb_out
  port [:ddr3_ddr_ch_b, :dram_cb_oe] => :ddr3_ddr_ch_b_dram_cb_oe
  port [:ddr3_ddr_ch_b, :dram_cb_invalid] => :ddr3_ddr_ch_b_dram_cb_invalid
  port :dram3_dqs => [:ddr3_ddr_ch_b, :dram_dqs_in]
  port [:ddr3_ddr_ch_b, :dram_dqs_out] => :ddr3_ddr_ch_b_dram_dqs_out
  port [:ddr3_ddr_ch_b, :dram_dqs_oe] => :ddr3_ddr_ch_b_dram_dqs_oe
  port [:ddr3_ddr_ch_b, :dram_dqs_invalid] => :ddr3_ddr_ch_b_dram_dqs_invalid
  port [:ddr3_ddr_ch_b, :dram_dqs_delay_src] => :ddr3_ddr_ch_b_dram_dqs_delay_src
  port :dram3_dqs_delayed => [:ddr3_ddr_ch_b, :dram_dqs_delayed]
  port :dram3_cke => [:ddr3_ddr_ch_b, :dram_cke_in]
  port [:ddr3_ddr_ch_b, :dram_cke_out] => :dram3_cke_out
  port [:ddr3_ddr_ch_b, :dram_cke_oe] => :dram3_cke_oe
  port [:ddr3_ddr_ch_b, :dram_cke_invalid] => :dram3_cke_invalid
  port :dram3_ba => [:ddr3_ddr_ch_b, :dram_ba_in]
  port [:ddr3_ddr_ch_b, :dram_ba_out] => :ddr3_ddr_ch_b_dram_ba_out
  port [:ddr3_ddr_ch_b, :dram_ba_oe] => :ddr3_ddr_ch_b_dram_ba_oe
  port [:ddr3_ddr_ch_b, :dram_ba_invalid] => :ddr3_ddr_ch_b_dram_ba_invalid
  port :dram3_ck_n => [:ddr3_ddr_ch_b, :dram_ck_n_in]
  port [:ddr3_ddr_ch_b, :dram_ck_n_out] => :ddr3_ddr_ch_b_dram_ck_n_out
  port [:ddr3_ddr_ch_b, :dram_ck_n_oe] => :ddr3_ddr_ch_b_dram_ck_n_oe
  port [:ddr3_ddr_ch_b, :dram_ck_n_invalid] => :ddr3_ddr_ch_b_dram_ck_n_invalid
  port :dram3_ck_p => [:ddr3_ddr_ch_b, :dram_ck_p_in]
  port [:ddr3_ddr_ch_b, :dram_ck_p_out] => :ddr3_ddr_ch_b_dram_ck_p_out
  port [:ddr3_ddr_ch_b, :dram_ck_p_oe] => :ddr3_ddr_ch_b_dram_ck_p_oe
  port [:ddr3_ddr_ch_b, :dram_ck_p_invalid] => :ddr3_ddr_ch_b_dram_ck_p_invalid
  port [:ddr3_ddr_ch_b, :io_dram_data_valid] => :io_dram3_data_valid
  port :dram3_ras_l => [:ddr3_ddr_ch_b, :dram_ras_l_in]
  port [:ddr3_ddr_ch_b, :dram_ras_l_out] => :dram3_ras_l_out
  port [:ddr3_ddr_ch_b, :dram_ras_l_oe] => :dram3_ras_l_oe
  port [:ddr3_ddr_ch_b, :dram_ras_l_invalid] => :dram3_ras_l_invalid
  port :dram3_we_l => [:ddr3_ddr_ch_b, :dram_we_l_in]
  port [:ddr3_ddr_ch_b, :dram_we_l_out] => :dram3_we_l_out
  port [:ddr3_ddr_ch_b, :dram_we_l_oe] => :dram3_we_l_oe
  port [:ddr3_ddr_ch_b, :dram_we_l_invalid] => :dram3_we_l_invalid
  port :dram3_cas_l => [:ddr3_ddr_ch_b, :dram_cas_l_in]
  port [:ddr3_ddr_ch_b, :dram_cas_l_out] => :dram3_cas_l_out
  port [:ddr3_ddr_ch_b, :dram_cas_l_oe] => :dram3_cas_l_oe
  port [:ddr3_ddr_ch_b, :dram_cas_l_invalid] => :dram3_cas_l_invalid
  port :dram3_cs_l => [:ddr3_ddr_ch_b, :dram_cs_l_in]
  port [:ddr3_ddr_ch_b, :dram_cs_l_out] => :ddr3_ddr_ch_b_dram_cs_l_out
  port [:ddr3_ddr_ch_b, :dram_cs_l_oe] => :ddr3_ddr_ch_b_dram_cs_l_oe
  port [:ddr3_ddr_ch_b, :dram_cs_l_invalid] => :ddr3_ddr_ch_b_dram_cs_l_invalid
  port :vdd => [:ddr3_ddr_ch_b, :burst_length_four]
  port :dram3_io_pad_clk_inv => [:ddr3_ddr_ch_b, :dram_io_pad_clk_inv]
  port :dram3_io_pad_enable => [:ddr3_ddr_ch_b, :dram_io_pad_enable]
  port :dram3_io_drive_enable => [:ddr3_ddr_ch_b, :dram_io_drive_enable]
  port :rst_l => [:ddr3_ddr_ch_b, :rst_l]
  port :ddr3_lpf_code => [:ddr3_ddr_ch_b, :lpf_code]
  port :dram3_io_channel_disabled => [:ddr3_ddr_ch_b, :dram_io_channel_disabled]
  port :dram3_io_drive_data => [:ddr3_ddr_ch_b, :dram_io_drive_data]
  port :ddr2_ddr3_cbu => [:ddr3_ddr_ch_b, :cbu]
  port :vdd18 => [:ddr3_ddr_ch_b, :vdd_h]
  port :ddr2_ddr3_cbd => [:ddr3_ddr_ch_b, :cbd]
  port :dram_arst_l => [:ddr3_ddr_ch_b, :dram_arst_l]

  instance :pad_ddr3_header, BwClkClDdrDdr
  port :phase_10ps => [:pad_ddr3_header, :phase_10ps]
  port [:pad_ddr3_header, :physical_clock_disagree] => :physical_clock_disagree
  port [:pad_ddr3_header, :so] => :ddr_so_pre_latch
  port [:pad_ddr3_header, :rclk] => :rclk
  port [:pad_ddr3_header, :dbginit_l] => :net157
  port [:pad_ddr3_header, :cluster_grst_l] => :rst_l
  port :scan1 => [:pad_ddr3_header, :si]
  port :ddr_se => [:pad_ddr3_header, :se]
  port :dram_grst_l => [:pad_ddr3_header, :grst_l]
  port :dram_gdbginit_l => [:pad_ddr3_header, :gdbginit_l]
  port :dram_gclk => [:pad_ddr3_header, :gclk]
  port :clk_ddr3_cken => [:pad_ddr3_header, :cluster_cken]
  port :dram_arst_l => [:pad_ddr3_header, :arst_l]
  port :arst2_l => [:pad_ddr3_header, :arst2_l]
  port :dram_adbginit_l => [:pad_ddr3_header, :adbginit_l]
  port :rclk => [:pad_ddr3_header, :ddr_rclk]

  instance :ddr3_iodll_code_adjust, BwIodllCodeAdjust
  port [:ddr3_iodll_code_adjust, :s_percent_ctrl_out] => :ddr3_iodll_code_adjust_s_percent_ctrl_out
  port [:ddr3_iodll_code_adjust, :so] => :scan1
  port :ddr3_bypass_data => [:ddr3_iodll_code_adjust, :bypass_data]
  port :rclk => [:ddr3_iodll_code_adjust, :ddr_clk_in]
  port :ctu_ddr3_dll_delayctr => [:ddr3_iodll_code_adjust, :delay_ctrl]
  port :ddr3_dll_bypass_l => [:ddr3_iodll_code_adjust, :io_dll_bypass_l]
  port :ctu_ddr3_iodll_rst_l => [:ddr3_iodll_code_adjust, :iodll_reset_l]
  port :ddr3_lpf_code_pre => [:ddr3_iodll_code_adjust, :s_controller_out]
  port :ddr_se => [:ddr3_iodll_code_adjust, :se]
  port :scan1_pre => [:ddr3_iodll_code_adjust, :si]

  instance :ddr3_master_dll, BwIodll
  port :ddr3_bypass_data => [:ddr3_master_dll, :bypass_data]
  port :rclk => [:ddr3_master_dll, :ddr_clk_in]
  port :ddr_testmode_l => [:ddr3_master_dll, :ddr_testmode_l]
  port :ctu_ddr3_dll_delayctr => [:ddr3_master_dll, :delay_ctrl]
  port :ddr3_dll_bypass_l => [:ddr3_master_dll, :io_dll_bypass_l]
  port :ctu_ddr3_iodll_rst_l => [:ddr3_master_dll, :io_dll_reset_l]
  port :ddr_se => [:ddr3_master_dll, :se]
  port :scan0 => [:ddr3_master_dll, :si]
  port [:ddr3_master_dll, :iodll_lock] => :ddr3_ctu_dll_lock
  port [:ddr3_master_dll, :lpf_out] => :ddr3_master_dll_lpf_out
  port [:ddr3_master_dll, :overflow] => :ddr3_ctu_dll_overflow
  port [:ddr3_master_dll, :so] => :scan1_pre
  port [:ddr3_master_dll, :strobe] => :strobe

  instance :lockup_latch, BwU1Scanl2x
  port [:lockup_latch, :so] => :ddr_so
  port :ddr_so_pre_latch => [:lockup_latch, :sd]
  port :rclk => [:lockup_latch, :ck]

  behavior do
    dram3_ck_p <= dram3_ck_p_in
    dram3_ba <= dram3_ba_in
    dram3_addr <= dram3_addr_in
    dram3_ck_n <= dram3_ck_n_in
    dram3_cs_l <= dram3_cs_l_in
    spare_ddr3_pad <= spare_ddr3_pad_in
    spare_ddr3_pin <= spare_ddr3_pin_in
    dram3_dq <= dram3_dq_in
    dram3_cb <= dram3_cb_in
    dram3_dqs <= dram3_dqs_in
    dram3_cas_l <= dram3_cas_l_in
    dram3_ras_l <= dram3_ras_l_in
    dram3_cke <= dram3_cke_in
    dram3_we_l <= dram3_we_l_in
    vdd <= lit(1, width: 1)
    afi <= ddr3_ddr_ch_b_afi
    serial_out <= ddr3_ddr_ch_b_serial_out
    ddr3_ddr_ch_b_spare_ddr_pin_in <= cat(spare_ddr3_pin[2], spare_ddr3_pad, spare_ddr3_pin[1..0])
    spare_ddr3_pad_out <= ddr3_ddr_ch_b_spare_ddr_pin_out[8..2]
    spare_ddr3_pad_oe <= ddr3_ddr_ch_b_spare_ddr_pin_oe[8..2]
    spare_ddr3_pad_invalid <= ddr3_ddr_ch_b_spare_ddr_pin_invalid[8..2]
    ddr3_ddr_ch_b_spare_ddr_data <= cat(spare_ddr3_pindata[2], spare_ddr3_paddata, spare_ddr3_pindata[1..0])
    io_dram3_data_in <= ddr3_ddr_ch_b_io_dram_data_in
    io_dram3_ecc_in <= ddr3_ddr_ch_b_io_dram_ecc_in
    dram3_dq_out <= ddr3_ddr_ch_b_dram_dq_out
    dram3_dq_oe <= ddr3_ddr_ch_b_dram_dq_oe
    dram3_dq_invalid <= ddr3_ddr_ch_b_dram_dq_invalid
    dram3_addr_out <= ddr3_ddr_ch_b_dram_addr_out
    dram3_addr_oe <= ddr3_ddr_ch_b_dram_addr_oe
    dram3_addr_invalid <= ddr3_ddr_ch_b_dram_addr_invalid
    dram3_cb_out <= ddr3_ddr_ch_b_dram_cb_out
    dram3_cb_oe <= ddr3_ddr_ch_b_dram_cb_oe
    dram3_cb_invalid <= ddr3_ddr_ch_b_dram_cb_invalid
    dram3_dqs_out <= ddr3_ddr_ch_b_dram_dqs_out
    dram3_dqs_oe <= ddr3_ddr_ch_b_dram_dqs_oe
    dram3_dqs_invalid <= ddr3_ddr_ch_b_dram_dqs_invalid
    dram3_dqs_delay_src <= ddr3_ddr_ch_b_dram_dqs_delay_src
    dram3_ba_out <= ddr3_ddr_ch_b_dram_ba_out
    dram3_ba_oe <= ddr3_ddr_ch_b_dram_ba_oe
    dram3_ba_invalid <= ddr3_ddr_ch_b_dram_ba_invalid
    dram3_ck_n_out <= ddr3_ddr_ch_b_dram_ck_n_out
    dram3_ck_n_oe <= ddr3_ddr_ch_b_dram_ck_n_oe
    dram3_ck_n_invalid <= ddr3_ddr_ch_b_dram_ck_n_invalid
    dram3_ck_p_out <= ddr3_ddr_ch_b_dram_ck_p_out
    dram3_ck_p_oe <= ddr3_ddr_ch_b_dram_ck_p_oe
    dram3_ck_p_invalid <= ddr3_ddr_ch_b_dram_ck_p_invalid
    dram3_cs_l_out <= ddr3_ddr_ch_b_dram_cs_l_out
    dram3_cs_l_oe <= ddr3_ddr_ch_b_dram_cs_l_oe
    dram3_cs_l_invalid <= ddr3_ddr_ch_b_dram_cs_l_invalid
    ddr3_lpf_code <= ddr3_iodll_code_adjust_s_percent_ctrl_out
    ddr3_lpf_code_pre <= ddr3_master_dll_lpf_out
    spare_ddr3_pin_out_1_0 <= ddr3_ddr_ch_b_spare_ddr_pin_out[1..0]
    spare_ddr3_pin_out_2_2 <= ddr3_ddr_ch_b_spare_ddr_pin_out[9]
    spare_ddr3_pin_out <= cat(spare_ddr3_pin_out_2_2, spare_ddr3_pin_out_1_0)
    spare_ddr3_pin_oe_1_0 <= ddr3_ddr_ch_b_spare_ddr_pin_oe[1..0]
    spare_ddr3_pin_oe_2_2 <= ddr3_ddr_ch_b_spare_ddr_pin_oe[9]
    spare_ddr3_pin_oe <= cat(spare_ddr3_pin_oe_2_2, spare_ddr3_pin_oe_1_0)
    spare_ddr3_pin_invalid_1_0 <= ddr3_ddr_ch_b_spare_ddr_pin_invalid[1..0]
    spare_ddr3_pin_invalid_2_2 <= ddr3_ddr_ch_b_spare_ddr_pin_invalid[9]
    spare_ddr3_pin_invalid <= cat(spare_ddr3_pin_invalid_2_2, spare_ddr3_pin_invalid_1_0)
  end
end
