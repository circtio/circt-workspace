# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pad_ddr2.v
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

# design/sys/iop/pads/pad_ddr2/rtl/pad_ddr2.v:22 (fixed configuration)
class PadDdr2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pad_ddr2"
  end

  input :phase_10ps
  output :physical_clock_disagree
  input :ddr2_dll_bypass_l
  input :ddr2_bypass_data, width: 5
  input :clk_ddr2_cken
  input :spare_ddr2_pin_in, width: 3
  output :spare_ddr2_pin_out, width: 3
  output :spare_ddr2_pin_oe, width: 3
  output :spare_ddr2_pin_invalid, width: 3
  input :bscan_mode_ctl_in
  input :spare_ddr2_pad_in, width: 7
  output :spare_ddr2_pad_out, width: 7
  output :spare_ddr2_pad_oe, width: 7
  output :spare_ddr2_pad_invalid, width: 7
  input :bscan_hiz_l_in
  input :ddr_si
  input :tck
  output :pad_ddr2_sscan_out
  input :dram2_io_bank, width: 3
  input :dram2_dq_in, width: 128
  output :dram2_dq_out, width: 128
  output :dram2_dq_oe, width: 128
  output :dram2_dq_invalid, width: 128
  input :dram2_cb_in, width: 16
  output :dram2_cb_out, width: 16
  output :dram2_cb_oe, width: 16
  output :dram2_cb_invalid, width: 16
  input :dram2_ba_in, width: 3
  output :dram2_ba_out, width: 3
  output :dram2_ba_oe, width: 3
  output :dram2_ba_invalid, width: 3
  input :dram2_cas_l_in
  output :dram2_cas_l_out
  output :dram2_cas_l_oe
  output :dram2_cas_l_invalid
  input :dram2_ras_l_in
  output :dram2_ras_l_out
  output :dram2_ras_l_oe
  output :dram2_ras_l_invalid
  input :dram2_cke_in
  output :dram2_cke_out
  output :dram2_cke_oe
  output :dram2_cke_invalid
  input :pad_ddr2_sscan_in
  input :ddr_testmode_l
  input :ctu_ddr2_dll_delayctr, width: 3
  input :dram2_io_cs_l, width: 4
  input :afo, width: 144
  input :bypass_enable
  output :bypass_enable_out
  output :bscan_shift_dr_out
  output :bscan_clock_dr_out
  output :bscan_hiz_l_out
  output :ps_select_out
  output :bscan_update_dr_out
  output :serial_out, width: 144
  output :afi, width: 144
  input :vdd18
  output :ddr2_ctu_dll_overflow
  output :bscan_mode_ctl_out
  input :pad_ddr2_bsi
  input :dram_arst_l
  input :dram_grst_l
  input :dram_gclk, width: 2
  input :dram2_ck_p_in, width: 4
  output :dram2_ck_p_out, width: 4
  output :dram2_ck_p_oe, width: 4
  output :dram2_ck_p_invalid, width: 4
  input :ctu_global_snap
  input :dram_gdbginit_l
  input :ctu_ddr2_iodll_rst_l
  input :test_mode
  input :bscan_clock_dr_in
  input :serial_in, width: 144
  input :dram2_io_ptr_clk_inv, width: 5
  input :ctu_io_sscan_update
  input :ctu_io_sscan_se
  input :spare_ddr2_paddata, width: 7
  input :dram23_p_ref_res
  output :dram23_p_ref_res_out
  output :dram23_p_ref_res_oe
  output :dram23_p_ref_res_invalid
  output :ddr2_ddr3_cbd, width: 8
  output :ddr_so
  input :ps_select
  input :dram23_n_ref_res
  output :dram23_n_ref_res_out
  output :dram23_n_ref_res_oe
  output :dram23_n_ref_res_invalid
  input :dram2_dqs_in, width: 36
  output :dram2_dqs_out, width: 36
  output :dram2_dqs_oe, width: 36
  output :dram2_dqs_invalid, width: 36
  output :dram2_dqs_delay_src, width: 36
  input :dram2_dqs_delayed, width: 36
  output :pad_ddr2_bso
  input :ddr_se
  input :dram2_addr_in, width: 15
  output :dram2_addr_out, width: 15
  output :dram2_addr_oe, width: 15
  output :dram2_addr_invalid, width: 15
  input :dram2_we_l_in
  output :dram2_we_l_out
  output :dram2_we_l_oe
  output :dram2_we_l_invalid
  input :dram2_ck_n_in, width: 4
  output :dram2_ck_n_out, width: 4
  output :dram2_ck_n_oe, width: 4
  output :dram2_ck_n_invalid, width: 4
  input :dram_adbginit_l
  output :ddr2_ddr3_cbu, width: 8
  input :bscan_shift_dr_in
  output :ddr2_ctu_dll_lock
  input :dram2_io_pad_enable
  input :bscan_update_dr_in
  input :dram2_io_drive_enable
  input :dram2_io_write_en_l
  input :dram2_io_cas_l
  input :dram2_io_ras_l
  input :dram2_io_clk_enable
  output :io_dram2_data_valid
  input :dram2_io_addr, width: 15
  output :io_dram2_data_in, width: 256
  input :dram2_io_channel_disabled
  output :io_dram2_ecc_in, width: 32
  input :dram2_io_drive_data
  input :dram2_io_data_out, width: 288
  input :dram2_io_cke
  input :dram2_io_pad_clk_inv
  input :dram2_cs_l_in, width: 4
  output :dram2_cs_l_out, width: 4
  output :dram2_cs_l_oe, width: 4
  output :dram2_cs_l_invalid, width: 4
  input :spare_ddr2_pindata, width: 3
  output :ddr2_lpf_code, width: 5

  wire :dram2_ba, width: 3
  wire :dram2_ck_p, width: 4
  wire :dram2_addr, width: 15
  wire :dram2_ck_n, width: 4
  wire :dram2_cs_l, width: 4
  wire :spare_ddr2_pin, width: 3
  wire :spare_ddr2_pad, width: 7
  wire :dram2_dq, width: 128
  wire :dram2_cb, width: 16
  wire :dram2_dqs, width: 36
  wire :dram2_cas_l
  wire :dram2_ras_l
  wire :dram2_cke
  wire :dram2_we_l
  wire :vdd
  wire :vss
  wire :net227, width: 8
  wire :net246, width: 8
  wire :net0204
  wire :net196
  wire :rst_l
  wire :sscan0
  wire :net228
  wire :scan0
  wire :scan1
  wire :scan2
  wire :scan3
  wire :clk_ddr2_cken_buf
  wire :net247
  wire :ddr_se_buf
  wire :rclk
  wire :arst2_l
  wire :ddr2_lpf_code_pre, width: 5
  wire :scan3_pre
  wire :ddr_so_pre_latch
  wire :ddr2_impctl_pulldown_z, width: 8
  wire :ddr2_impctl_pulldown_from_csr, width: 8
  wire :ddr2_impctl_pulldown_to_csr, width: 8
  wire :ddr2_impctl_pullup_z, width: 8
  wire :ddr2_impctl_pullup_from_csr, width: 8
  wire :ddr2_impctl_pullup_to_csr, width: 8
  wire :ddr2_iodll_code_adjust_s_percent_ctrl_out, width: 5
  wire :ddr2_ddr_ch_afi, width: 144
  wire :ddr2_ddr_ch_serial_out, width: 144
  wire :ddr2_ddr_ch_spare_ddr_pin_in, width: 10
  wire :ddr2_ddr_ch_spare_ddr_pin_out, width: 10
  wire :ddr2_ddr_ch_spare_ddr_pin_oe, width: 10
  wire :ddr2_ddr_ch_spare_ddr_pin_invalid, width: 10
  wire :ddr2_ddr_ch_spare_ddr_data, width: 10
  wire :ddr2_ddr_ch_io_dram_data_in, width: 256
  wire :ddr2_ddr_ch_io_dram_ecc_in, width: 32
  wire :ddr2_ddr_ch_dram_dq_out, width: 128
  wire :ddr2_ddr_ch_dram_dq_oe, width: 128
  wire :ddr2_ddr_ch_dram_dq_invalid, width: 128
  wire :ddr2_ddr_ch_dram_addr_out, width: 15
  wire :ddr2_ddr_ch_dram_addr_oe, width: 15
  wire :ddr2_ddr_ch_dram_addr_invalid, width: 15
  wire :ddr2_ddr_ch_dram_cb_out, width: 16
  wire :ddr2_ddr_ch_dram_cb_oe, width: 16
  wire :ddr2_ddr_ch_dram_cb_invalid, width: 16
  wire :ddr2_ddr_ch_dram_dqs_out, width: 36
  wire :ddr2_ddr_ch_dram_dqs_oe, width: 36
  wire :ddr2_ddr_ch_dram_dqs_invalid, width: 36
  wire :ddr2_ddr_ch_dram_dqs_delay_src, width: 36
  wire :ddr2_ddr_ch_dram_ba_out, width: 3
  wire :ddr2_ddr_ch_dram_ba_oe, width: 3
  wire :ddr2_ddr_ch_dram_ba_invalid, width: 3
  wire :ddr2_ddr_ch_dram_ck_n_out, width: 4
  wire :ddr2_ddr_ch_dram_ck_n_oe, width: 4
  wire :ddr2_ddr_ch_dram_ck_n_invalid, width: 4
  wire :ddr2_ddr_ch_dram_ck_p_out, width: 4
  wire :ddr2_ddr_ch_dram_ck_p_oe, width: 4
  wire :ddr2_ddr_ch_dram_ck_p_invalid, width: 4
  wire :ddr2_ddr_ch_dram_cs_l_out, width: 4
  wire :ddr2_ddr_ch_dram_cs_l_oe, width: 4
  wire :ddr2_ddr_ch_dram_cs_l_invalid, width: 4
  wire :net246_0_0
  wire :net246_1_1
  wire :net246_2_2
  wire :net246_3_3
  wire :net246_4_4
  wire :net246_5_5
  wire :net246_6_6
  wire :net246_7_7
  wire :net227_0_0
  wire :net227_1_1
  wire :net227_2_2
  wire :net227_3_3
  wire :net227_4_4
  wire :net227_5_5
  wire :net227_6_6
  wire :net227_7_7
  wire :spare_ddr2_pin_out_1_0, width: 2
  wire :spare_ddr2_pin_out_2_2
  wire :spare_ddr2_pin_oe_1_0, width: 2
  wire :spare_ddr2_pin_oe_2_2
  wire :spare_ddr2_pin_invalid_1_0, width: 2
  wire :spare_ddr2_pin_invalid_2_2

  instance :ddr2_impctl_pulldown, BwIoDdrImpctlPulldown
  port :tck => [:ddr2_impctl_pulldown, :tclk]
  port :ctu_global_snap => [:ddr2_impctl_pulldown, :ctu_global_snap]
  port :sscan0 => [:ddr2_impctl_pulldown, :ctu_io_sscan_in]
  port :ctu_io_sscan_se => [:ddr2_impctl_pulldown, :ctu_io_sscan_se]
  port :ctu_io_sscan_update => [:ddr2_impctl_pulldown, :ctu_io_sscan_update]
  port [:ddr2_impctl_pulldown, :ctu_io_sscan_out] => :pad_ddr2_sscan_out
  port :rclk => [:ddr2_impctl_pulldown, :rclk]
  port [:ddr2_impctl_pulldown, :z] => :ddr2_impctl_pulldown_z
  port [:ddr2_impctl_pulldown, :deltabit] => :net247
  port :rst_l => [:ddr2_impctl_pulldown, :hard_reset_n]
  port :clk_ddr2_cken_buf => [:ddr2_impctl_pulldown, :clk_dis_l]
  port :ddr2_impctl_pulldown_from_csr => [:ddr2_impctl_pulldown, :from_csr]
  port :vss => [:ddr2_impctl_pulldown, :we_csr]
  port :scan1 => [:ddr2_impctl_pulldown, :si]
  port :ddr_se_buf => [:ddr2_impctl_pulldown, :se]
  port :vdd18 => [:ddr2_impctl_pulldown, :vdd18]
  port :dram23_n_ref_res => [:ddr2_impctl_pulldown, :pad_in]
  port [:ddr2_impctl_pulldown, :pad_out] => :dram23_n_ref_res_out
  port [:ddr2_impctl_pulldown, :pad_oe] => :dram23_n_ref_res_oe
  port [:ddr2_impctl_pulldown, :pad_invalid] => :dram23_n_ref_res_invalid
  port [:ddr2_impctl_pulldown, :to_csr] => :ddr2_impctl_pulldown_to_csr
  port [:ddr2_impctl_pulldown, :so] => :scan2

  instance :ddr2_impctl_pullup, BwIoDdrImpctlPullup
  port :rclk => [:ddr2_impctl_pullup, :rclk]
  port [:ddr2_impctl_pullup, :so] => :scan1
  port [:ddr2_impctl_pullup, :z] => :ddr2_impctl_pullup_z
  port [:ddr2_impctl_pullup, :deltabit] => :net228
  port :rst_l => [:ddr2_impctl_pullup, :hard_reset_n]
  port :clk_ddr2_cken_buf => [:ddr2_impctl_pullup, :clk_dis_l]
  port :ddr2_impctl_pullup_from_csr => [:ddr2_impctl_pullup, :from_csr]
  port :vss => [:ddr2_impctl_pullup, :we_csr]
  port :scan0 => [:ddr2_impctl_pullup, :si]
  port :ddr_se_buf => [:ddr2_impctl_pullup, :se]
  port :ctu_io_sscan_se => [:ddr2_impctl_pullup, :ctu_io_sscan_se]
  port :vdd18 => [:ddr2_impctl_pullup, :vdd18]
  port :pad_ddr2_sscan_in => [:ddr2_impctl_pullup, :ctu_io_sscan_in]
  port [:ddr2_impctl_pullup, :ctu_io_sscan_out] => :sscan0
  port :ctu_io_sscan_update => [:ddr2_impctl_pullup, :ctu_io_sscan_update]
  port :dram23_p_ref_res => [:ddr2_impctl_pullup, :pad_in]
  port [:ddr2_impctl_pullup, :pad_out] => :dram23_p_ref_res_out
  port [:ddr2_impctl_pullup, :pad_oe] => :dram23_p_ref_res_oe
  port [:ddr2_impctl_pullup, :pad_invalid] => :dram23_p_ref_res_invalid
  port [:ddr2_impctl_pullup, :to_csr] => :ddr2_impctl_pullup_to_csr
  port :ctu_global_snap => [:ddr2_impctl_pullup, :ctu_global_snap]
  port :tck => [:ddr2_impctl_pullup, :tclk]

  instance :ddr2_iodll_code_adjust, BwIodllCodeAdjust
  port [:ddr2_iodll_code_adjust, :s_percent_ctrl_out] => :ddr2_iodll_code_adjust_s_percent_ctrl_out
  port [:ddr2_iodll_code_adjust, :so] => :scan3
  port :ddr2_bypass_data => [:ddr2_iodll_code_adjust, :bypass_data]
  port :rclk => [:ddr2_iodll_code_adjust, :ddr_clk_in]
  port :ctu_ddr2_dll_delayctr => [:ddr2_iodll_code_adjust, :delay_ctrl]
  port :ddr2_dll_bypass_l => [:ddr2_iodll_code_adjust, :io_dll_bypass_l]
  port :ctu_ddr2_iodll_rst_l => [:ddr2_iodll_code_adjust, :iodll_reset_l]
  port :ddr2_lpf_code_pre => [:ddr2_iodll_code_adjust, :s_controller_out]
  port :ddr_se_buf => [:ddr2_iodll_code_adjust, :se]
  port :scan3_pre => [:ddr2_iodll_code_adjust, :si]

  instance :ddr2_master_dll, BwIodll
  port :ddr2_bypass_data => [:ddr2_master_dll, :bypass_data]
  port :rclk => [:ddr2_master_dll, :ddr_clk_in]
  port :ddr_testmode_l => [:ddr2_master_dll, :ddr_testmode_l]
  port :ctu_ddr2_dll_delayctr => [:ddr2_master_dll, :delay_ctrl]
  port :ddr2_dll_bypass_l => [:ddr2_master_dll, :io_dll_bypass_l]
  port :ctu_ddr2_iodll_rst_l => [:ddr2_master_dll, :io_dll_reset_l]
  port :ddr_se_buf => [:ddr2_master_dll, :se]
  port :scan2 => [:ddr2_master_dll, :si]
  port [:ddr2_master_dll, :iodll_lock] => :ddr2_ctu_dll_lock
  port [:ddr2_master_dll, :lpf_out] => :ddr2_lpf_code_pre
  port [:ddr2_master_dll, :overflow] => :ddr2_ctu_dll_overflow
  port [:ddr2_master_dll, :so] => :scan3_pre
  port [:ddr2_master_dll, :strobe] => :net0204

  instance :pad_ddr2_header, BwClkClDdrDdr
  port :phase_10ps => [:pad_ddr2_header, :phase_10ps]
  port [:pad_ddr2_header, :physical_clock_disagree] => :physical_clock_disagree
  port [:pad_ddr2_header, :so] => :ddr_so_pre_latch
  port [:pad_ddr2_header, :rclk] => :rclk
  port [:pad_ddr2_header, :dbginit_l] => :net196
  port [:pad_ddr2_header, :cluster_grst_l] => :rst_l
  port :scan3 => [:pad_ddr2_header, :si]
  port :ddr_se_buf => [:pad_ddr2_header, :se]
  port :dram_grst_l => [:pad_ddr2_header, :grst_l]
  port :dram_gdbginit_l => [:pad_ddr2_header, :gdbginit_l]
  port :dram_gclk => [:pad_ddr2_header, :gclk]
  port :clk_ddr2_cken_buf => [:pad_ddr2_header, :cluster_cken]
  port :dram_arst_l => [:pad_ddr2_header, :arst_l]
  port :arst2_l => [:pad_ddr2_header, :arst2_l]
  port :dram_adbginit_l => [:pad_ddr2_header, :adbginit_l]
  port :rclk => [:pad_ddr2_header, :ddr_rclk]

  instance :I223, BwU1Buf40x
  port [:I223, :z] => :ddr_se_buf
  port :ddr_se => [:I223, :a]

  instance :ddr2_ddr_ch, DdrCh
  port :bscan_update_dr_in => [:ddr2_ddr_ch, :update_dr_in]
  port :bscan_mode_ctl_in => [:ddr2_ddr_ch, :mode_ctrl_in]
  port :bscan_shift_dr_in => [:ddr2_ddr_ch, :shift_dr_in]
  port :bscan_clock_dr_in => [:ddr2_ddr_ch, :clock_dr_in]
  port :bscan_hiz_l_in => [:ddr2_ddr_ch, :hiz_n_in]
  port :afo => [:ddr2_ddr_ch, :afo]
  port :serial_in => [:ddr2_ddr_ch, :serial_in]
  port [:ddr2_ddr_ch, :afi] => :ddr2_ddr_ch_afi
  port [:ddr2_ddr_ch, :serial_out] => :ddr2_ddr_ch_serial_out
  port :ddr_testmode_l => [:ddr2_ddr_ch, :testmode_l]
  port :test_mode => [:ddr2_ddr_ch, :test_mode]
  port [:ddr2_ddr_ch, :bypass_enable_out] => :bypass_enable_out
  port [:ddr2_ddr_ch, :ps_select_out] => :ps_select_out
  port :rclk => [:ddr2_ddr_ch, :rclk]
  port :ddr_se_buf => [:ddr2_ddr_ch, :se]
  port [:ddr2_ddr_ch, :pad_clk_so] => :scan0
  port :ddr_si => [:ddr2_ddr_ch, :pad_clk_si]
  port :dram2_io_data_out => [:ddr2_ddr_ch, :dram_io_data_out]
  port :ddr2_ddr_ch_spare_ddr_pin_in => [:ddr2_ddr_ch, :spare_ddr_pin_in]
  port [:ddr2_ddr_ch, :spare_ddr_pin_out] => :ddr2_ddr_ch_spare_ddr_pin_out
  port [:ddr2_ddr_ch, :spare_ddr_pin_oe] => :ddr2_ddr_ch_spare_ddr_pin_oe
  port [:ddr2_ddr_ch, :spare_ddr_pin_invalid] => :ddr2_ddr_ch_spare_ddr_pin_invalid
  port :ddr2_ddr_ch_spare_ddr_data => [:ddr2_ddr_ch, :spare_ddr_data]
  port [:ddr2_ddr_ch, :arst_l_out] => :arst2_l
  port :dram2_io_ptr_clk_inv => [:ddr2_ddr_ch, :dram_io_ptr_clk_inv]
  port [:ddr2_ddr_ch, :bso] => :pad_ddr2_bso
  port :pad_ddr2_bsi => [:ddr2_ddr_ch, :bsi]
  port [:ddr2_ddr_ch, :mode_ctrl_out] => :bscan_mode_ctl_out
  port [:ddr2_ddr_ch, :update_dr_out] => :bscan_update_dr_out
  port [:ddr2_ddr_ch, :shift_dr_out] => :bscan_shift_dr_out
  port [:ddr2_ddr_ch, :clock_dr_out] => :bscan_clock_dr_out
  port [:ddr2_ddr_ch, :hiz_n_out] => :bscan_hiz_l_out
  port :bypass_enable => [:ddr2_ddr_ch, :bypass_enable_in]
  port :ps_select => [:ddr2_ddr_ch, :ps_select_in]
  port :net0204 => [:ddr2_ddr_ch, :strobe]
  port [:ddr2_ddr_ch, :io_dram_data_in] => :ddr2_ddr_ch_io_dram_data_in
  port [:ddr2_ddr_ch, :io_dram_ecc_in] => :ddr2_ddr_ch_io_dram_ecc_in
  port :dram2_io_addr => [:ddr2_ddr_ch, :dram_io_addr]
  port :dram2_io_clk_enable => [:ddr2_ddr_ch, :dram_io_clk_enable]
  port :dram2_io_cke => [:ddr2_ddr_ch, :dram_io_cke]
  port :dram2_io_bank => [:ddr2_ddr_ch, :dram_io_bank]
  port :dram2_io_ras_l => [:ddr2_ddr_ch, :dram_io_ras_l]
  port :dram2_io_write_en_l => [:ddr2_ddr_ch, :dram_io_write_en_l]
  port :dram2_io_cas_l => [:ddr2_ddr_ch, :dram_io_cas_l]
  port :dram2_io_cs_l => [:ddr2_ddr_ch, :dram_io_cs_l]
  port :dram2_dq => [:ddr2_ddr_ch, :dram_dq_in]
  port [:ddr2_ddr_ch, :dram_dq_out] => :ddr2_ddr_ch_dram_dq_out
  port [:ddr2_ddr_ch, :dram_dq_oe] => :ddr2_ddr_ch_dram_dq_oe
  port [:ddr2_ddr_ch, :dram_dq_invalid] => :ddr2_ddr_ch_dram_dq_invalid
  port :dram2_addr => [:ddr2_ddr_ch, :dram_addr_in]
  port [:ddr2_ddr_ch, :dram_addr_out] => :ddr2_ddr_ch_dram_addr_out
  port [:ddr2_ddr_ch, :dram_addr_oe] => :ddr2_ddr_ch_dram_addr_oe
  port [:ddr2_ddr_ch, :dram_addr_invalid] => :ddr2_ddr_ch_dram_addr_invalid
  port :dram2_cb => [:ddr2_ddr_ch, :dram_cb_in]
  port [:ddr2_ddr_ch, :dram_cb_out] => :ddr2_ddr_ch_dram_cb_out
  port [:ddr2_ddr_ch, :dram_cb_oe] => :ddr2_ddr_ch_dram_cb_oe
  port [:ddr2_ddr_ch, :dram_cb_invalid] => :ddr2_ddr_ch_dram_cb_invalid
  port :dram2_dqs => [:ddr2_ddr_ch, :dram_dqs_in]
  port [:ddr2_ddr_ch, :dram_dqs_out] => :ddr2_ddr_ch_dram_dqs_out
  port [:ddr2_ddr_ch, :dram_dqs_oe] => :ddr2_ddr_ch_dram_dqs_oe
  port [:ddr2_ddr_ch, :dram_dqs_invalid] => :ddr2_ddr_ch_dram_dqs_invalid
  port [:ddr2_ddr_ch, :dram_dqs_delay_src] => :ddr2_ddr_ch_dram_dqs_delay_src
  port :dram2_dqs_delayed => [:ddr2_ddr_ch, :dram_dqs_delayed]
  port :dram2_cke => [:ddr2_ddr_ch, :dram_cke_in]
  port [:ddr2_ddr_ch, :dram_cke_out] => :dram2_cke_out
  port [:ddr2_ddr_ch, :dram_cke_oe] => :dram2_cke_oe
  port [:ddr2_ddr_ch, :dram_cke_invalid] => :dram2_cke_invalid
  port :dram2_ba => [:ddr2_ddr_ch, :dram_ba_in]
  port [:ddr2_ddr_ch, :dram_ba_out] => :ddr2_ddr_ch_dram_ba_out
  port [:ddr2_ddr_ch, :dram_ba_oe] => :ddr2_ddr_ch_dram_ba_oe
  port [:ddr2_ddr_ch, :dram_ba_invalid] => :ddr2_ddr_ch_dram_ba_invalid
  port :dram2_ck_n => [:ddr2_ddr_ch, :dram_ck_n_in]
  port [:ddr2_ddr_ch, :dram_ck_n_out] => :ddr2_ddr_ch_dram_ck_n_out
  port [:ddr2_ddr_ch, :dram_ck_n_oe] => :ddr2_ddr_ch_dram_ck_n_oe
  port [:ddr2_ddr_ch, :dram_ck_n_invalid] => :ddr2_ddr_ch_dram_ck_n_invalid
  port :dram2_ck_p => [:ddr2_ddr_ch, :dram_ck_p_in]
  port [:ddr2_ddr_ch, :dram_ck_p_out] => :ddr2_ddr_ch_dram_ck_p_out
  port [:ddr2_ddr_ch, :dram_ck_p_oe] => :ddr2_ddr_ch_dram_ck_p_oe
  port [:ddr2_ddr_ch, :dram_ck_p_invalid] => :ddr2_ddr_ch_dram_ck_p_invalid
  port [:ddr2_ddr_ch, :io_dram_data_valid] => :io_dram2_data_valid
  port :dram2_ras_l => [:ddr2_ddr_ch, :dram_ras_l_in]
  port [:ddr2_ddr_ch, :dram_ras_l_out] => :dram2_ras_l_out
  port [:ddr2_ddr_ch, :dram_ras_l_oe] => :dram2_ras_l_oe
  port [:ddr2_ddr_ch, :dram_ras_l_invalid] => :dram2_ras_l_invalid
  port :dram2_we_l => [:ddr2_ddr_ch, :dram_we_l_in]
  port [:ddr2_ddr_ch, :dram_we_l_out] => :dram2_we_l_out
  port [:ddr2_ddr_ch, :dram_we_l_oe] => :dram2_we_l_oe
  port [:ddr2_ddr_ch, :dram_we_l_invalid] => :dram2_we_l_invalid
  port :dram2_cas_l => [:ddr2_ddr_ch, :dram_cas_l_in]
  port [:ddr2_ddr_ch, :dram_cas_l_out] => :dram2_cas_l_out
  port [:ddr2_ddr_ch, :dram_cas_l_oe] => :dram2_cas_l_oe
  port [:ddr2_ddr_ch, :dram_cas_l_invalid] => :dram2_cas_l_invalid
  port :dram2_cs_l => [:ddr2_ddr_ch, :dram_cs_l_in]
  port [:ddr2_ddr_ch, :dram_cs_l_out] => :ddr2_ddr_ch_dram_cs_l_out
  port [:ddr2_ddr_ch, :dram_cs_l_oe] => :ddr2_ddr_ch_dram_cs_l_oe
  port [:ddr2_ddr_ch, :dram_cs_l_invalid] => :ddr2_ddr_ch_dram_cs_l_invalid
  port :vdd => [:ddr2_ddr_ch, :burst_length_four]
  port :dram2_io_pad_clk_inv => [:ddr2_ddr_ch, :dram_io_pad_clk_inv]
  port :dram2_io_pad_enable => [:ddr2_ddr_ch, :dram_io_pad_enable]
  port :dram2_io_drive_enable => [:ddr2_ddr_ch, :dram_io_drive_enable]
  port :rst_l => [:ddr2_ddr_ch, :rst_l]
  port :ddr2_lpf_code => [:ddr2_ddr_ch, :lpf_code]
  port :dram2_io_channel_disabled => [:ddr2_ddr_ch, :dram_io_channel_disabled]
  port :dram2_io_drive_data => [:ddr2_ddr_ch, :dram_io_drive_data]
  port :ddr2_ddr3_cbu => [:ddr2_ddr_ch, :cbu]
  port :vdd18 => [:ddr2_ddr_ch, :vdd_h]
  port :ddr2_ddr3_cbd => [:ddr2_ddr_ch, :cbd]
  port :dram_arst_l => [:ddr2_ddr_ch, :dram_arst_l]

  instance :I225, BwU1Buf40x
  port [:I225, :z] => :clk_ddr2_cken_buf
  port :clk_ddr2_cken => [:I225, :a]

  instance :lockup_latch, BwU1Scanl2x
  port [:lockup_latch, :so] => :ddr_so
  port :ddr_so_pre_latch => [:lockup_latch, :sd]
  port :rclk => [:lockup_latch, :ck]

  behavior do
    dram2_ba <= dram2_ba_in
    dram2_ck_p <= dram2_ck_p_in
    dram2_addr <= dram2_addr_in
    dram2_ck_n <= dram2_ck_n_in
    dram2_cs_l <= dram2_cs_l_in
    spare_ddr2_pin <= spare_ddr2_pin_in
    spare_ddr2_pad <= spare_ddr2_pad_in
    dram2_dq <= dram2_dq_in
    dram2_cb <= dram2_cb_in
    dram2_dqs <= dram2_dqs_in
    dram2_cas_l <= dram2_cas_l_in
    dram2_ras_l <= dram2_ras_l_in
    dram2_cke <= dram2_cke_in
    dram2_we_l <= dram2_we_l_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    ddr2_ddr3_cbd <= ddr2_impctl_pulldown_z
    ddr2_impctl_pulldown_from_csr <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
    ddr2_ddr3_cbu <= ddr2_impctl_pullup_z
    ddr2_impctl_pullup_from_csr <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
    ddr2_lpf_code <= ddr2_iodll_code_adjust_s_percent_ctrl_out
    afi <= ddr2_ddr_ch_afi
    serial_out <= ddr2_ddr_ch_serial_out
    ddr2_ddr_ch_spare_ddr_pin_in <= cat(spare_ddr2_pin[2], spare_ddr2_pad, spare_ddr2_pin[1..0])
    spare_ddr2_pad_out <= ddr2_ddr_ch_spare_ddr_pin_out[8..2]
    spare_ddr2_pad_oe <= ddr2_ddr_ch_spare_ddr_pin_oe[8..2]
    spare_ddr2_pad_invalid <= ddr2_ddr_ch_spare_ddr_pin_invalid[8..2]
    ddr2_ddr_ch_spare_ddr_data <= cat(spare_ddr2_pindata[2], spare_ddr2_paddata, spare_ddr2_pindata[1..0])
    io_dram2_data_in <= ddr2_ddr_ch_io_dram_data_in
    io_dram2_ecc_in <= ddr2_ddr_ch_io_dram_ecc_in
    dram2_dq_out <= ddr2_ddr_ch_dram_dq_out
    dram2_dq_oe <= ddr2_ddr_ch_dram_dq_oe
    dram2_dq_invalid <= ddr2_ddr_ch_dram_dq_invalid
    dram2_addr_out <= ddr2_ddr_ch_dram_addr_out
    dram2_addr_oe <= ddr2_ddr_ch_dram_addr_oe
    dram2_addr_invalid <= ddr2_ddr_ch_dram_addr_invalid
    dram2_cb_out <= ddr2_ddr_ch_dram_cb_out
    dram2_cb_oe <= ddr2_ddr_ch_dram_cb_oe
    dram2_cb_invalid <= ddr2_ddr_ch_dram_cb_invalid
    dram2_dqs_out <= ddr2_ddr_ch_dram_dqs_out
    dram2_dqs_oe <= ddr2_ddr_ch_dram_dqs_oe
    dram2_dqs_invalid <= ddr2_ddr_ch_dram_dqs_invalid
    dram2_dqs_delay_src <= ddr2_ddr_ch_dram_dqs_delay_src
    dram2_ba_out <= ddr2_ddr_ch_dram_ba_out
    dram2_ba_oe <= ddr2_ddr_ch_dram_ba_oe
    dram2_ba_invalid <= ddr2_ddr_ch_dram_ba_invalid
    dram2_ck_n_out <= ddr2_ddr_ch_dram_ck_n_out
    dram2_ck_n_oe <= ddr2_ddr_ch_dram_ck_n_oe
    dram2_ck_n_invalid <= ddr2_ddr_ch_dram_ck_n_invalid
    dram2_ck_p_out <= ddr2_ddr_ch_dram_ck_p_out
    dram2_ck_p_oe <= ddr2_ddr_ch_dram_ck_p_oe
    dram2_ck_p_invalid <= ddr2_ddr_ch_dram_ck_p_invalid
    dram2_cs_l_out <= ddr2_ddr_ch_dram_cs_l_out
    dram2_cs_l_oe <= ddr2_ddr_ch_dram_cs_l_oe
    dram2_cs_l_invalid <= ddr2_ddr_ch_dram_cs_l_invalid
    net246_0_0 <= ddr2_impctl_pulldown_to_csr[7]
    net246_1_1 <= ddr2_impctl_pulldown_to_csr[6]
    net246_2_2 <= ddr2_impctl_pulldown_to_csr[5]
    net246_3_3 <= ddr2_impctl_pulldown_to_csr[4]
    net246_4_4 <= ddr2_impctl_pulldown_to_csr[3]
    net246_5_5 <= ddr2_impctl_pulldown_to_csr[2]
    net246_6_6 <= ddr2_impctl_pulldown_to_csr[1]
    net246_7_7 <= ddr2_impctl_pulldown_to_csr[0]
    net246 <= cat(
      net246_7_7, net246_6_6, net246_5_5, net246_4_4, net246_3_3, net246_2_2, net246_1_1, net246_0_0
    )
    net227_0_0 <= ddr2_impctl_pullup_to_csr[7]
    net227_1_1 <= ddr2_impctl_pullup_to_csr[6]
    net227_2_2 <= ddr2_impctl_pullup_to_csr[5]
    net227_3_3 <= ddr2_impctl_pullup_to_csr[4]
    net227_4_4 <= ddr2_impctl_pullup_to_csr[3]
    net227_5_5 <= ddr2_impctl_pullup_to_csr[2]
    net227_6_6 <= ddr2_impctl_pullup_to_csr[1]
    net227_7_7 <= ddr2_impctl_pullup_to_csr[0]
    net227 <= cat(
      net227_7_7, net227_6_6, net227_5_5, net227_4_4, net227_3_3, net227_2_2, net227_1_1, net227_0_0
    )
    spare_ddr2_pin_out_1_0 <= ddr2_ddr_ch_spare_ddr_pin_out[1..0]
    spare_ddr2_pin_out_2_2 <= ddr2_ddr_ch_spare_ddr_pin_out[9]
    spare_ddr2_pin_out <= cat(spare_ddr2_pin_out_2_2, spare_ddr2_pin_out_1_0)
    spare_ddr2_pin_oe_1_0 <= ddr2_ddr_ch_spare_ddr_pin_oe[1..0]
    spare_ddr2_pin_oe_2_2 <= ddr2_ddr_ch_spare_ddr_pin_oe[9]
    spare_ddr2_pin_oe <= cat(spare_ddr2_pin_oe_2_2, spare_ddr2_pin_oe_1_0)
    spare_ddr2_pin_invalid_1_0 <= ddr2_ddr_ch_spare_ddr_pin_invalid[1..0]
    spare_ddr2_pin_invalid_2_2 <= ddr2_ddr_ch_spare_ddr_pin_invalid[9]
    spare_ddr2_pin_invalid <= cat(spare_ddr2_pin_invalid_2_2, spare_ddr2_pin_invalid_1_0)
  end
end
