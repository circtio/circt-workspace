# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pad_ddr1.v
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

# design/sys/iop/pads/pad_ddr1/rtl/pad_ddr1.v:22 (fixed configuration)
class PadDdr1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pad_ddr1"
  end

  input :phase_10ps
  output :physical_clock_disagree
  input :ddr1_bypass_data, width: 5
  input :spare_ddr1_pindata, width: 3
  input :spare_ddr1_pin_in, width: 3
  output :spare_ddr1_pin_out, width: 3
  output :spare_ddr1_pin_oe, width: 3
  output :spare_ddr1_pin_invalid, width: 3
  input :ddr_testmode_l
  input :ddr1_dll_bypass_l
  input :bscan_mode_ctl_in
  input :spare_ddr1_pad_in, width: 7
  output :spare_ddr1_pad_out, width: 7
  output :spare_ddr1_pad_oe, width: 7
  output :spare_ddr1_pad_invalid, width: 7
  input :spare_ddr1_paddata, width: 7
  input :ps_select
  input :ddr_se
  output :ddr_so
  input :ddr_si
  input :bscan_hiz_l_in
  input :test_mode
  input :serial_in, width: 144
  input :afo, width: 144
  input :bypass_enable
  output :serial_out, width: 144
  output :afi, width: 144
  output :bscan_update_dr_out
  output :bscan_shift_dr_out
  output :bscan_clock_dr_out
  output :bscan_hiz_l_out
  output :bypass_enable_out
  output :ps_select_out
  output :bscan_mode_ctl_out
  output :pad_ddr1_bso
  input :dram_arst_l
  input :dram_gdbginit_l
  input :ddr0_ddr1_cbu, width: 8
  input :dram1_io_ptr_clk_inv, width: 5
  input :dram1_io_bank, width: 3
  input :dram1_dq_in, width: 128
  output :dram1_dq_out, width: 128
  output :dram1_dq_oe, width: 128
  output :dram1_dq_invalid, width: 128
  input :dram_gclk, width: 2
  input :clk_ddr1_cken
  input :dram1_cb_in, width: 16
  output :dram1_cb_out, width: 16
  output :dram1_cb_oe, width: 16
  output :dram1_cb_invalid, width: 16
  input :dram1_ck_p_in, width: 4
  output :dram1_ck_p_out, width: 4
  output :dram1_ck_p_oe, width: 4
  output :dram1_ck_p_invalid, width: 4
  input :ddr0_ddr1_cbd, width: 8
  input :dram_grst_l
  input :dram1_ba_in, width: 3
  output :dram1_ba_out, width: 3
  output :dram1_ba_oe, width: 3
  output :dram1_ba_invalid, width: 3
  input :dram1_cas_l_in
  output :dram1_cas_l_out
  output :dram1_cas_l_oe
  output :dram1_cas_l_invalid
  input :dram1_ras_l_in
  output :dram1_ras_l_out
  output :dram1_ras_l_oe
  output :dram1_ras_l_invalid
  input :dram1_cke_in
  output :dram1_cke_out
  output :dram1_cke_oe
  output :dram1_cke_invalid
  input :vdd18
  input :ctu_ddr1_dll_delayctr, width: 3
  input :bscan_clock_dr_in
  input :ctu_ddr1_iodll_rst_l
  input :dram1_io_pad_enable
  input :pad_ddr1_bsi
  output :ddr1_ctu_dll_lock
  input :dram_adbginit_l
  input :dram1_dqs_in, width: 36
  output :dram1_dqs_out, width: 36
  output :dram1_dqs_oe, width: 36
  output :dram1_dqs_invalid, width: 36
  output :dram1_dqs_delay_src, width: 36
  input :dram1_dqs_delayed, width: 36
  input :dram1_addr_in, width: 15
  output :dram1_addr_out, width: 15
  output :dram1_addr_oe, width: 15
  output :dram1_addr_invalid, width: 15
  input :dram1_we_l_in
  output :dram1_we_l_out
  output :dram1_we_l_oe
  output :dram1_we_l_invalid
  input :dram1_ck_n_in, width: 4
  output :dram1_ck_n_out, width: 4
  output :dram1_ck_n_oe, width: 4
  output :dram1_ck_n_invalid, width: 4
  input :dram1_io_cs_l, width: 4
  input :bscan_shift_dr_in
  input :dram1_io_write_en_l
  input :bscan_update_dr_in
  input :dram1_io_drive_enable
  output :ddr1_ctu_dll_overflow
  input :dram1_io_cas_l
  input :dram1_io_ras_l
  input :dram1_io_clk_enable
  output :io_dram1_data_valid
  input :dram1_io_addr, width: 15
  output :io_dram1_data_in, width: 256
  input :dram1_io_channel_disabled
  output :io_dram1_ecc_in, width: 32
  input :dram1_io_drive_data
  input :dram1_io_data_out, width: 288
  input :dram1_io_cke
  input :dram1_io_pad_clk_inv
  input :dram1_cs_l_in, width: 4
  output :dram1_cs_l_out, width: 4
  output :dram1_cs_l_oe, width: 4
  output :dram1_cs_l_invalid, width: 4
  output :ddr1_lpf_code, width: 5

  wire :dram1_ck_p, width: 4
  wire :dram1_ba, width: 3
  wire :dram1_addr, width: 15
  wire :dram1_ck_n, width: 4
  wire :dram1_cs_l, width: 4
  wire :spare_ddr1_pin, width: 3
  wire :spare_ddr1_pad, width: 7
  wire :dram1_dq, width: 128
  wire :dram1_cb, width: 16
  wire :dram1_dqs, width: 36
  wire :dram1_cas_l
  wire :dram1_ras_l
  wire :dram1_cke
  wire :dram1_we_l
  wire :vdd
  wire :strobe
  wire :rst_l
  wire :scan0
  wire :scan1
  wire :net147
  wire :rclk
  wire :arst2_l
  wire :ddr1_lpf_code_pre, width: 5
  wire :scan1_pre
  wire :ddr_so_pre_latch
  wire :ddr1_ddr_ch_b_afi, width: 144
  wire :ddr1_ddr_ch_b_serial_out, width: 144
  wire :ddr1_ddr_ch_b_spare_ddr_pin_in, width: 10
  wire :ddr1_ddr_ch_b_spare_ddr_pin_out, width: 10
  wire :ddr1_ddr_ch_b_spare_ddr_pin_oe, width: 10
  wire :ddr1_ddr_ch_b_spare_ddr_pin_invalid, width: 10
  wire :ddr1_ddr_ch_b_spare_ddr_data, width: 10
  wire :ddr1_ddr_ch_b_io_dram_data_in, width: 256
  wire :ddr1_ddr_ch_b_io_dram_ecc_in, width: 32
  wire :ddr1_ddr_ch_b_dram_dq_out, width: 128
  wire :ddr1_ddr_ch_b_dram_dq_oe, width: 128
  wire :ddr1_ddr_ch_b_dram_dq_invalid, width: 128
  wire :ddr1_ddr_ch_b_dram_addr_out, width: 15
  wire :ddr1_ddr_ch_b_dram_addr_oe, width: 15
  wire :ddr1_ddr_ch_b_dram_addr_invalid, width: 15
  wire :ddr1_ddr_ch_b_dram_cb_out, width: 16
  wire :ddr1_ddr_ch_b_dram_cb_oe, width: 16
  wire :ddr1_ddr_ch_b_dram_cb_invalid, width: 16
  wire :ddr1_ddr_ch_b_dram_dqs_out, width: 36
  wire :ddr1_ddr_ch_b_dram_dqs_oe, width: 36
  wire :ddr1_ddr_ch_b_dram_dqs_invalid, width: 36
  wire :ddr1_ddr_ch_b_dram_dqs_delay_src, width: 36
  wire :ddr1_ddr_ch_b_dram_ba_out, width: 3
  wire :ddr1_ddr_ch_b_dram_ba_oe, width: 3
  wire :ddr1_ddr_ch_b_dram_ba_invalid, width: 3
  wire :ddr1_ddr_ch_b_dram_ck_n_out, width: 4
  wire :ddr1_ddr_ch_b_dram_ck_n_oe, width: 4
  wire :ddr1_ddr_ch_b_dram_ck_n_invalid, width: 4
  wire :ddr1_ddr_ch_b_dram_ck_p_out, width: 4
  wire :ddr1_ddr_ch_b_dram_ck_p_oe, width: 4
  wire :ddr1_ddr_ch_b_dram_ck_p_invalid, width: 4
  wire :ddr1_ddr_ch_b_dram_cs_l_out, width: 4
  wire :ddr1_ddr_ch_b_dram_cs_l_oe, width: 4
  wire :ddr1_ddr_ch_b_dram_cs_l_invalid, width: 4
  wire :ddr1_iodll_code_adjust_s_percent_ctrl_out, width: 5
  wire :ddr1_master_dll_lpf_out, width: 5
  wire :spare_ddr1_pin_out_1_0, width: 2
  wire :spare_ddr1_pin_out_2_2
  wire :spare_ddr1_pin_oe_1_0, width: 2
  wire :spare_ddr1_pin_oe_2_2
  wire :spare_ddr1_pin_invalid_1_0, width: 2
  wire :spare_ddr1_pin_invalid_2_2

  instance :ddr1_ddr_ch_b, DdrChB
  port :afo => [:ddr1_ddr_ch_b, :afo]
  port :serial_in => [:ddr1_ddr_ch_b, :serial_in]
  port [:ddr1_ddr_ch_b, :afi] => :ddr1_ddr_ch_b_afi
  port [:ddr1_ddr_ch_b, :serial_out] => :ddr1_ddr_ch_b_serial_out
  port :ddr_si => [:ddr1_ddr_ch_b, :pad_clk_si]
  port :ddr_testmode_l => [:ddr1_ddr_ch_b, :testmode_l]
  port :test_mode => [:ddr1_ddr_ch_b, :test_mode]
  port [:ddr1_ddr_ch_b, :bypass_enable_out] => :bypass_enable_out
  port [:ddr1_ddr_ch_b, :ps_select_out] => :ps_select_out
  port :rclk => [:ddr1_ddr_ch_b, :rclk]
  port :ddr_se => [:ddr1_ddr_ch_b, :se]
  port [:ddr1_ddr_ch_b, :pad_clk_so] => :scan0
  port :bscan_update_dr_in => [:ddr1_ddr_ch_b, :update_dr_in]
  port :dram1_io_data_out => [:ddr1_ddr_ch_b, :dram_io_data_out]
  port :ddr1_ddr_ch_b_spare_ddr_pin_in => [:ddr1_ddr_ch_b, :spare_ddr_pin_in]
  port [:ddr1_ddr_ch_b, :spare_ddr_pin_out] => :ddr1_ddr_ch_b_spare_ddr_pin_out
  port [:ddr1_ddr_ch_b, :spare_ddr_pin_oe] => :ddr1_ddr_ch_b_spare_ddr_pin_oe
  port [:ddr1_ddr_ch_b, :spare_ddr_pin_invalid] => :ddr1_ddr_ch_b_spare_ddr_pin_invalid
  port :ddr1_ddr_ch_b_spare_ddr_data => [:ddr1_ddr_ch_b, :spare_ddr_data]
  port :dram1_io_ptr_clk_inv => [:ddr1_ddr_ch_b, :dram_io_ptr_clk_inv]
  port [:ddr1_ddr_ch_b, :bso] => :pad_ddr1_bso
  port :pad_ddr1_bsi => [:ddr1_ddr_ch_b, :bsi]
  port :bypass_enable => [:ddr1_ddr_ch_b, :bypass_enable_in]
  port [:ddr1_ddr_ch_b, :mode_ctrl_out] => :bscan_mode_ctl_out
  port [:ddr1_ddr_ch_b, :update_dr_out] => :bscan_update_dr_out
  port [:ddr1_ddr_ch_b, :shift_dr_out] => :bscan_shift_dr_out
  port [:ddr1_ddr_ch_b, :clock_dr_out] => :bscan_clock_dr_out
  port [:ddr1_ddr_ch_b, :hiz_n_out] => :bscan_hiz_l_out
  port :ps_select => [:ddr1_ddr_ch_b, :ps_select_in]
  port :bscan_mode_ctl_in => [:ddr1_ddr_ch_b, :mode_ctrl_in]
  port :bscan_shift_dr_in => [:ddr1_ddr_ch_b, :shift_dr_in]
  port :bscan_clock_dr_in => [:ddr1_ddr_ch_b, :clock_dr_in]
  port :bscan_hiz_l_in => [:ddr1_ddr_ch_b, :hiz_n_in]
  port :strobe => [:ddr1_ddr_ch_b, :strobe]
  port [:ddr1_ddr_ch_b, :arst_l_out] => :arst2_l
  port [:ddr1_ddr_ch_b, :io_dram_data_in] => :ddr1_ddr_ch_b_io_dram_data_in
  port [:ddr1_ddr_ch_b, :io_dram_ecc_in] => :ddr1_ddr_ch_b_io_dram_ecc_in
  port :dram1_io_addr => [:ddr1_ddr_ch_b, :dram_io_addr]
  port :dram1_io_clk_enable => [:ddr1_ddr_ch_b, :dram_io_clk_enable]
  port :dram1_io_cke => [:ddr1_ddr_ch_b, :dram_io_cke]
  port :dram1_io_bank => [:ddr1_ddr_ch_b, :dram_io_bank]
  port :dram1_io_ras_l => [:ddr1_ddr_ch_b, :dram_io_ras_l]
  port :dram1_io_write_en_l => [:ddr1_ddr_ch_b, :dram_io_write_en_l]
  port :dram1_io_cas_l => [:ddr1_ddr_ch_b, :dram_io_cas_l]
  port :dram1_io_cs_l => [:ddr1_ddr_ch_b, :dram_io_cs_l]
  port :dram1_dq => [:ddr1_ddr_ch_b, :dram_dq_in]
  port [:ddr1_ddr_ch_b, :dram_dq_out] => :ddr1_ddr_ch_b_dram_dq_out
  port [:ddr1_ddr_ch_b, :dram_dq_oe] => :ddr1_ddr_ch_b_dram_dq_oe
  port [:ddr1_ddr_ch_b, :dram_dq_invalid] => :ddr1_ddr_ch_b_dram_dq_invalid
  port :dram1_addr => [:ddr1_ddr_ch_b, :dram_addr_in]
  port [:ddr1_ddr_ch_b, :dram_addr_out] => :ddr1_ddr_ch_b_dram_addr_out
  port [:ddr1_ddr_ch_b, :dram_addr_oe] => :ddr1_ddr_ch_b_dram_addr_oe
  port [:ddr1_ddr_ch_b, :dram_addr_invalid] => :ddr1_ddr_ch_b_dram_addr_invalid
  port :dram1_cb => [:ddr1_ddr_ch_b, :dram_cb_in]
  port [:ddr1_ddr_ch_b, :dram_cb_out] => :ddr1_ddr_ch_b_dram_cb_out
  port [:ddr1_ddr_ch_b, :dram_cb_oe] => :ddr1_ddr_ch_b_dram_cb_oe
  port [:ddr1_ddr_ch_b, :dram_cb_invalid] => :ddr1_ddr_ch_b_dram_cb_invalid
  port :dram1_dqs => [:ddr1_ddr_ch_b, :dram_dqs_in]
  port [:ddr1_ddr_ch_b, :dram_dqs_out] => :ddr1_ddr_ch_b_dram_dqs_out
  port [:ddr1_ddr_ch_b, :dram_dqs_oe] => :ddr1_ddr_ch_b_dram_dqs_oe
  port [:ddr1_ddr_ch_b, :dram_dqs_invalid] => :ddr1_ddr_ch_b_dram_dqs_invalid
  port [:ddr1_ddr_ch_b, :dram_dqs_delay_src] => :ddr1_ddr_ch_b_dram_dqs_delay_src
  port :dram1_dqs_delayed => [:ddr1_ddr_ch_b, :dram_dqs_delayed]
  port :dram1_cke => [:ddr1_ddr_ch_b, :dram_cke_in]
  port [:ddr1_ddr_ch_b, :dram_cke_out] => :dram1_cke_out
  port [:ddr1_ddr_ch_b, :dram_cke_oe] => :dram1_cke_oe
  port [:ddr1_ddr_ch_b, :dram_cke_invalid] => :dram1_cke_invalid
  port :dram1_ba => [:ddr1_ddr_ch_b, :dram_ba_in]
  port [:ddr1_ddr_ch_b, :dram_ba_out] => :ddr1_ddr_ch_b_dram_ba_out
  port [:ddr1_ddr_ch_b, :dram_ba_oe] => :ddr1_ddr_ch_b_dram_ba_oe
  port [:ddr1_ddr_ch_b, :dram_ba_invalid] => :ddr1_ddr_ch_b_dram_ba_invalid
  port :dram1_ck_n => [:ddr1_ddr_ch_b, :dram_ck_n_in]
  port [:ddr1_ddr_ch_b, :dram_ck_n_out] => :ddr1_ddr_ch_b_dram_ck_n_out
  port [:ddr1_ddr_ch_b, :dram_ck_n_oe] => :ddr1_ddr_ch_b_dram_ck_n_oe
  port [:ddr1_ddr_ch_b, :dram_ck_n_invalid] => :ddr1_ddr_ch_b_dram_ck_n_invalid
  port :dram1_ck_p => [:ddr1_ddr_ch_b, :dram_ck_p_in]
  port [:ddr1_ddr_ch_b, :dram_ck_p_out] => :ddr1_ddr_ch_b_dram_ck_p_out
  port [:ddr1_ddr_ch_b, :dram_ck_p_oe] => :ddr1_ddr_ch_b_dram_ck_p_oe
  port [:ddr1_ddr_ch_b, :dram_ck_p_invalid] => :ddr1_ddr_ch_b_dram_ck_p_invalid
  port [:ddr1_ddr_ch_b, :io_dram_data_valid] => :io_dram1_data_valid
  port :dram1_ras_l => [:ddr1_ddr_ch_b, :dram_ras_l_in]
  port [:ddr1_ddr_ch_b, :dram_ras_l_out] => :dram1_ras_l_out
  port [:ddr1_ddr_ch_b, :dram_ras_l_oe] => :dram1_ras_l_oe
  port [:ddr1_ddr_ch_b, :dram_ras_l_invalid] => :dram1_ras_l_invalid
  port :dram1_we_l => [:ddr1_ddr_ch_b, :dram_we_l_in]
  port [:ddr1_ddr_ch_b, :dram_we_l_out] => :dram1_we_l_out
  port [:ddr1_ddr_ch_b, :dram_we_l_oe] => :dram1_we_l_oe
  port [:ddr1_ddr_ch_b, :dram_we_l_invalid] => :dram1_we_l_invalid
  port :dram1_cas_l => [:ddr1_ddr_ch_b, :dram_cas_l_in]
  port [:ddr1_ddr_ch_b, :dram_cas_l_out] => :dram1_cas_l_out
  port [:ddr1_ddr_ch_b, :dram_cas_l_oe] => :dram1_cas_l_oe
  port [:ddr1_ddr_ch_b, :dram_cas_l_invalid] => :dram1_cas_l_invalid
  port :dram1_cs_l => [:ddr1_ddr_ch_b, :dram_cs_l_in]
  port [:ddr1_ddr_ch_b, :dram_cs_l_out] => :ddr1_ddr_ch_b_dram_cs_l_out
  port [:ddr1_ddr_ch_b, :dram_cs_l_oe] => :ddr1_ddr_ch_b_dram_cs_l_oe
  port [:ddr1_ddr_ch_b, :dram_cs_l_invalid] => :ddr1_ddr_ch_b_dram_cs_l_invalid
  port :vdd => [:ddr1_ddr_ch_b, :burst_length_four]
  port :dram1_io_pad_clk_inv => [:ddr1_ddr_ch_b, :dram_io_pad_clk_inv]
  port :dram1_io_pad_enable => [:ddr1_ddr_ch_b, :dram_io_pad_enable]
  port :dram1_io_drive_enable => [:ddr1_ddr_ch_b, :dram_io_drive_enable]
  port :rst_l => [:ddr1_ddr_ch_b, :rst_l]
  port :ddr1_lpf_code => [:ddr1_ddr_ch_b, :lpf_code]
  port :dram1_io_channel_disabled => [:ddr1_ddr_ch_b, :dram_io_channel_disabled]
  port :dram1_io_drive_data => [:ddr1_ddr_ch_b, :dram_io_drive_data]
  port :ddr0_ddr1_cbu => [:ddr1_ddr_ch_b, :cbu]
  port :vdd18 => [:ddr1_ddr_ch_b, :vdd_h]
  port :ddr0_ddr1_cbd => [:ddr1_ddr_ch_b, :cbd]
  port :dram_arst_l => [:ddr1_ddr_ch_b, :dram_arst_l]

  instance :ddr1_iodll_code_adjust, BwIodllCodeAdjust
  port [:ddr1_iodll_code_adjust, :s_percent_ctrl_out] => :ddr1_iodll_code_adjust_s_percent_ctrl_out
  port [:ddr1_iodll_code_adjust, :so] => :scan1
  port :ddr1_bypass_data => [:ddr1_iodll_code_adjust, :bypass_data]
  port :rclk => [:ddr1_iodll_code_adjust, :ddr_clk_in]
  port :ctu_ddr1_dll_delayctr => [:ddr1_iodll_code_adjust, :delay_ctrl]
  port :ddr1_dll_bypass_l => [:ddr1_iodll_code_adjust, :io_dll_bypass_l]
  port :ctu_ddr1_iodll_rst_l => [:ddr1_iodll_code_adjust, :iodll_reset_l]
  port :ddr1_lpf_code_pre => [:ddr1_iodll_code_adjust, :s_controller_out]
  port :ddr_se => [:ddr1_iodll_code_adjust, :se]
  port :scan1_pre => [:ddr1_iodll_code_adjust, :si]

  instance :ddr1_master_dll, BwIodll
  port :ddr1_bypass_data => [:ddr1_master_dll, :bypass_data]
  port :rclk => [:ddr1_master_dll, :ddr_clk_in]
  port :ddr_testmode_l => [:ddr1_master_dll, :ddr_testmode_l]
  port :ctu_ddr1_dll_delayctr => [:ddr1_master_dll, :delay_ctrl]
  port :ddr1_dll_bypass_l => [:ddr1_master_dll, :io_dll_bypass_l]
  port :ctu_ddr1_iodll_rst_l => [:ddr1_master_dll, :io_dll_reset_l]
  port :ddr_se => [:ddr1_master_dll, :se]
  port :scan0 => [:ddr1_master_dll, :si]
  port [:ddr1_master_dll, :iodll_lock] => :ddr1_ctu_dll_lock
  port [:ddr1_master_dll, :lpf_out] => :ddr1_master_dll_lpf_out
  port [:ddr1_master_dll, :overflow] => :ddr1_ctu_dll_overflow
  port [:ddr1_master_dll, :so] => :scan1_pre
  port [:ddr1_master_dll, :strobe] => :strobe

  instance :pad_ddr1_header, BwClkClDdrDdr
  port :phase_10ps => [:pad_ddr1_header, :phase_10ps]
  port [:pad_ddr1_header, :physical_clock_disagree] => :physical_clock_disagree
  port [:pad_ddr1_header, :so] => :ddr_so_pre_latch
  port [:pad_ddr1_header, :rclk] => :rclk
  port [:pad_ddr1_header, :dbginit_l] => :net147
  port [:pad_ddr1_header, :cluster_grst_l] => :rst_l
  port :scan1 => [:pad_ddr1_header, :si]
  port :ddr_se => [:pad_ddr1_header, :se]
  port :dram_grst_l => [:pad_ddr1_header, :grst_l]
  port :dram_gdbginit_l => [:pad_ddr1_header, :gdbginit_l]
  port :dram_gclk => [:pad_ddr1_header, :gclk]
  port :clk_ddr1_cken => [:pad_ddr1_header, :cluster_cken]
  port :dram_arst_l => [:pad_ddr1_header, :arst_l]
  port :arst2_l => [:pad_ddr1_header, :arst2_l]
  port :dram_adbginit_l => [:pad_ddr1_header, :adbginit_l]
  port :rclk => [:pad_ddr1_header, :ddr_rclk]

  instance :lockup_latch, BwU1Scanl2x
  port [:lockup_latch, :so] => :ddr_so
  port :ddr_so_pre_latch => [:lockup_latch, :sd]
  port :rclk => [:lockup_latch, :ck]

  behavior do
    dram1_ck_p <= dram1_ck_p_in
    dram1_ba <= dram1_ba_in
    dram1_addr <= dram1_addr_in
    dram1_ck_n <= dram1_ck_n_in
    dram1_cs_l <= dram1_cs_l_in
    spare_ddr1_pin <= spare_ddr1_pin_in
    spare_ddr1_pad <= spare_ddr1_pad_in
    dram1_dq <= dram1_dq_in
    dram1_cb <= dram1_cb_in
    dram1_dqs <= dram1_dqs_in
    dram1_cas_l <= dram1_cas_l_in
    dram1_ras_l <= dram1_ras_l_in
    dram1_cke <= dram1_cke_in
    dram1_we_l <= dram1_we_l_in
    vdd <= lit(1, width: 1)
    afi <= ddr1_ddr_ch_b_afi
    serial_out <= ddr1_ddr_ch_b_serial_out
    ddr1_ddr_ch_b_spare_ddr_pin_in <= cat(spare_ddr1_pin[2], spare_ddr1_pad, spare_ddr1_pin[1..0])
    spare_ddr1_pad_out <= ddr1_ddr_ch_b_spare_ddr_pin_out[8..2]
    spare_ddr1_pad_oe <= ddr1_ddr_ch_b_spare_ddr_pin_oe[8..2]
    spare_ddr1_pad_invalid <= ddr1_ddr_ch_b_spare_ddr_pin_invalid[8..2]
    ddr1_ddr_ch_b_spare_ddr_data <= cat(spare_ddr1_pindata[2], spare_ddr1_paddata, spare_ddr1_pindata[1..0])
    io_dram1_data_in <= ddr1_ddr_ch_b_io_dram_data_in
    io_dram1_ecc_in <= ddr1_ddr_ch_b_io_dram_ecc_in
    dram1_dq_out <= ddr1_ddr_ch_b_dram_dq_out
    dram1_dq_oe <= ddr1_ddr_ch_b_dram_dq_oe
    dram1_dq_invalid <= ddr1_ddr_ch_b_dram_dq_invalid
    dram1_addr_out <= ddr1_ddr_ch_b_dram_addr_out
    dram1_addr_oe <= ddr1_ddr_ch_b_dram_addr_oe
    dram1_addr_invalid <= ddr1_ddr_ch_b_dram_addr_invalid
    dram1_cb_out <= ddr1_ddr_ch_b_dram_cb_out
    dram1_cb_oe <= ddr1_ddr_ch_b_dram_cb_oe
    dram1_cb_invalid <= ddr1_ddr_ch_b_dram_cb_invalid
    dram1_dqs_out <= ddr1_ddr_ch_b_dram_dqs_out
    dram1_dqs_oe <= ddr1_ddr_ch_b_dram_dqs_oe
    dram1_dqs_invalid <= ddr1_ddr_ch_b_dram_dqs_invalid
    dram1_dqs_delay_src <= ddr1_ddr_ch_b_dram_dqs_delay_src
    dram1_ba_out <= ddr1_ddr_ch_b_dram_ba_out
    dram1_ba_oe <= ddr1_ddr_ch_b_dram_ba_oe
    dram1_ba_invalid <= ddr1_ddr_ch_b_dram_ba_invalid
    dram1_ck_n_out <= ddr1_ddr_ch_b_dram_ck_n_out
    dram1_ck_n_oe <= ddr1_ddr_ch_b_dram_ck_n_oe
    dram1_ck_n_invalid <= ddr1_ddr_ch_b_dram_ck_n_invalid
    dram1_ck_p_out <= ddr1_ddr_ch_b_dram_ck_p_out
    dram1_ck_p_oe <= ddr1_ddr_ch_b_dram_ck_p_oe
    dram1_ck_p_invalid <= ddr1_ddr_ch_b_dram_ck_p_invalid
    dram1_cs_l_out <= ddr1_ddr_ch_b_dram_cs_l_out
    dram1_cs_l_oe <= ddr1_ddr_ch_b_dram_cs_l_oe
    dram1_cs_l_invalid <= ddr1_ddr_ch_b_dram_cs_l_invalid
    ddr1_lpf_code <= ddr1_iodll_code_adjust_s_percent_ctrl_out
    ddr1_lpf_code_pre <= ddr1_master_dll_lpf_out
    spare_ddr1_pin_out_1_0 <= ddr1_ddr_ch_b_spare_ddr_pin_out[1..0]
    spare_ddr1_pin_out_2_2 <= ddr1_ddr_ch_b_spare_ddr_pin_out[9]
    spare_ddr1_pin_out <= cat(spare_ddr1_pin_out_2_2, spare_ddr1_pin_out_1_0)
    spare_ddr1_pin_oe_1_0 <= ddr1_ddr_ch_b_spare_ddr_pin_oe[1..0]
    spare_ddr1_pin_oe_2_2 <= ddr1_ddr_ch_b_spare_ddr_pin_oe[9]
    spare_ddr1_pin_oe <= cat(spare_ddr1_pin_oe_2_2, spare_ddr1_pin_oe_1_0)
    spare_ddr1_pin_invalid_1_0 <= ddr1_ddr_ch_b_spare_ddr_pin_invalid[1..0]
    spare_ddr1_pin_invalid_2_2 <= ddr1_ddr_ch_b_spare_ddr_pin_invalid[9]
    spare_ddr1_pin_invalid <= cat(spare_ddr1_pin_invalid_2_2, spare_ddr1_pin_invalid_1_0)
  end
end
