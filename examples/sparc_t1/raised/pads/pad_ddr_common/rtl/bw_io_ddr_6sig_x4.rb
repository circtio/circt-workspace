# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_6sig_x4.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_6sig_x4.v:22 (fixed configuration)
class BwIoDdr6sigX4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_6sig_x4"
  end

  input :serial_in, width: 16
  input :afo, width: 16
  output :serial_out, width: 16
  output :afi, width: 16
  input :bypass_enable_i_r
  input :ps_select_i_r
  input :test_mode_i_l
  input :testmode_l_i_l
  input :vrefcode_i_l, width: 8
  input :vrefcode_i_r, width: 8
  input :data_neg, width: 16
  input :data_pos, width: 16
  output :io_dram_data_in, width: 16
  output :io_dram_data_in_hi, width: 16
  input :rclk
  input :vdd_h
  input :dq_pad_in, width: 16
  output :dq_pad_out, width: 16
  output :dq_pad_oe, width: 16
  output :dq_pad_invalid, width: 16
  input :test_mode_i_r
  input :strobe_i_r
  input :lpf_code_i_r, width: 5
  input :burst_length_four_i_r
  input :dram_io_ptr_clk_inv_i_r, width: 2
  input :dram_io_pad_enable_i_r
  input :dram_io_drive_enable_i_r
  input :rst_l_i_r
  input :arst_l_i_r
  input :pad_pos_cnt_i_r, width: 2
  input :pad_neg_cnt_i_r, width: 2
  input :dram_io_channel_disabled_i_r
  input :dram_io_drive_data_i_r
  input :cbu_i_r, width: 8
  input :cbd_i_r, width: 8
  input :se_i_r
  input :mode_ctrl_i_r
  input :update_dr_i_r
  input :shift_dr_i_r
  input :clock_dr_i_r
  input :hiz_n_i_r
  input :pad_clk_si
  output :pad_clk_so
  input :dqs_pad_in, width: 4
  output :dqs_pad_out, width: 4
  output :dqs_pad_oe, width: 4
  output :dqs_pad_invalid, width: 4
  output :dqs_pad_delay_src, width: 4
  input :dqs_pad_delayed, width: 4
  input :ctl_pad_0_in
  output :ctl_pad_0_out
  output :ctl_pad_0_oe
  output :ctl_pad_0_invalid
  input :ctl_pad_1_in
  output :ctl_pad_1_out
  output :ctl_pad_1_oe
  output :ctl_pad_1_invalid
  input :ctl_pad_3_in
  output :ctl_pad_3_out
  output :ctl_pad_3_oe
  output :ctl_pad_3_invalid
  input :ctl_pad_2_in
  output :ctl_pad_2_out
  output :ctl_pad_2_oe
  output :ctl_pad_2_invalid
  input :ctl_data_0
  input :ctl_data_1
  input :ctl_data_2
  input :ctl_data_3
  input :bsi
  output :bso
  input :strobe_i_l
  input :lpf_code_i_l, width: 5
  input :burst_length_four_i_l
  input :dram_io_ptr_clk_inv_i_l, width: 2
  input :dram_io_pad_enable_i_l
  input :dram_io_drive_enable_i_l
  input :rst_l_i_l
  input :arst_l_i_l
  input :pad_pos_cnt_i_l, width: 2
  input :pad_neg_cnt_i_l, width: 2
  input :dram_io_channel_disabled_i_l
  input :dram_io_drive_data_i_l
  input :cbu_i_l, width: 8
  input :cbd_i_l, width: 8
  input :se_i_l
  input :mode_ctrl_i_l
  input :ps_select_i_l
  input :shift_dr_i_l
  input :clock_dr_i_l
  input :testmode_l_i_r
  input :hiz_n_i_l
  input :bypass_enable_i_l
  input :update_dr_i_l

  wire :dq_pad, width: 16
  wire :dqs_pad, width: 4
  wire :ctl_pad_0
  wire :ctl_pad_1
  wire :ctl_pad_3
  wire :ctl_pad_2
  wire :dl_clk_out3
  wire :clk_out0
  wire :clk_out1
  wire :clk_out2
  wire :clk_out3
  wire :dll_s0
  wire :dll_s1
  wire :dll_s2
  wire :dll_s3
  wire :bs0
  wire :bs1
  wire :bs2
  wire :strobe0
  wire :strobe1
  wire :strobe2
  wire :strobe3
  wire :dl_clk_in0
  wire :dl_clk_in1
  wire :dl_clk_in2
  wire :dl_clk_in3
  wire :pad_clk_s0
  wire :pad_clk_s1
  wire :pad_clk_s2
  wire :dl_clk_out0
  wire :dl_clk_out1
  wire :dl_clk_out2
  wire :ddr_6sig0_serial_out, width: 4
  wire :ddr_6sig0_serial_in, width: 4
  wire :ddr_6sig0_io_dram_data_in_hi, width: 4
  wire :ddr_6sig0_afo, width: 4
  wire :ddr_6sig0_afi, width: 4
  wire :ddr_6sig0_dqs_pad_in
  wire :ddr_6sig0_dqs_pad_out
  wire :ddr_6sig0_dqs_pad_oe
  wire :ddr_6sig0_dqs_pad_invalid
  wire :ddr_6sig0_dq_pad_in, width: 4
  wire :ddr_6sig0_dq_pad_out, width: 4
  wire :ddr_6sig0_dq_pad_oe, width: 4
  wire :ddr_6sig0_dq_pad_invalid, width: 4
  wire :ddr_6sig0_io_dram_data_in, width: 4
  wire :ddr_6sig0_data_pos, width: 4
  wire :ddr_6sig0_data_neg, width: 4
  wire :ddr_6sig1_serial_out, width: 4
  wire :ddr_6sig1_serial_in, width: 4
  wire :ddr_6sig1_io_dram_data_in_hi, width: 4
  wire :ddr_6sig1_afo, width: 4
  wire :ddr_6sig1_afi, width: 4
  wire :ddr_6sig1_dqs_pad_in
  wire :ddr_6sig1_dqs_pad_out
  wire :ddr_6sig1_dqs_pad_oe
  wire :ddr_6sig1_dqs_pad_invalid
  wire :ddr_6sig1_dq_pad_in, width: 4
  wire :ddr_6sig1_dq_pad_out, width: 4
  wire :ddr_6sig1_dq_pad_oe, width: 4
  wire :ddr_6sig1_dq_pad_invalid, width: 4
  wire :ddr_6sig1_io_dram_data_in, width: 4
  wire :ddr_6sig1_data_pos, width: 4
  wire :ddr_6sig1_data_neg, width: 4
  wire :ddr_6sig2_serial_out, width: 4
  wire :ddr_6sig2_serial_in, width: 4
  wire :ddr_6sig2_io_dram_data_in_hi, width: 4
  wire :ddr_6sig2_afo, width: 4
  wire :ddr_6sig2_afi, width: 4
  wire :ddr_6sig2_dqs_pad_in
  wire :ddr_6sig2_dqs_pad_out
  wire :ddr_6sig2_dqs_pad_oe
  wire :ddr_6sig2_dqs_pad_invalid
  wire :ddr_6sig2_dq_pad_in, width: 4
  wire :ddr_6sig2_dq_pad_out, width: 4
  wire :ddr_6sig2_dq_pad_oe, width: 4
  wire :ddr_6sig2_dq_pad_invalid, width: 4
  wire :ddr_6sig2_io_dram_data_in, width: 4
  wire :ddr_6sig2_data_pos, width: 4
  wire :ddr_6sig2_data_neg, width: 4
  wire :ddr_6sig3_serial_out, width: 4
  wire :ddr_6sig3_serial_in, width: 4
  wire :ddr_6sig3_io_dram_data_in_hi, width: 4
  wire :ddr_6sig3_afo, width: 4
  wire :ddr_6sig3_afi, width: 4
  wire :ddr_6sig3_dqs_pad_in
  wire :ddr_6sig3_dqs_pad_out
  wire :ddr_6sig3_dqs_pad_oe
  wire :ddr_6sig3_dqs_pad_invalid
  wire :ddr_6sig3_dq_pad_in, width: 4
  wire :ddr_6sig3_dq_pad_out, width: 4
  wire :ddr_6sig3_dq_pad_oe, width: 4
  wire :ddr_6sig3_dq_pad_invalid, width: 4
  wire :ddr_6sig3_io_dram_data_in, width: 4
  wire :ddr_6sig3_data_pos, width: 4
  wire :ddr_6sig3_data_neg, width: 4
  wire :io_slave_dl0_delay_src
  wire :io_slave_dl0_delayed
  wire :io_slave_dl1_delay_src
  wire :io_slave_dl1_delayed
  wire :io_slave_dl2_delay_src
  wire :io_slave_dl2_delayed
  wire :io_slave_dl3_delay_src
  wire :io_slave_dl3_delayed

  instance :ddr_6sig0, BwIoDdr6sig
  port :testmode_l_i_l => [:ddr_6sig0, :testmode_l]
  port :test_mode_i_l => [:ddr_6sig0, :test_mode]
  port [:ddr_6sig0, :serial_out] => :ddr_6sig0_serial_out
  port :ddr_6sig0_serial_in => [:ddr_6sig0, :serial_in]
  port [:ddr_6sig0, :clk_out] => :clk_out0
  port :mode_ctrl_i_l => [:ddr_6sig0, :mode_ctrl]
  port :pad_clk_si => [:ddr_6sig0, :pad_clk_si]
  port :vrefcode_i_l => [:ddr_6sig0, :vrefcode]
  port :rclk => [:ddr_6sig0, :rclk]
  port [:ddr_6sig0, :pad_clk_so] => :dll_s0
  port [:ddr_6sig0, :io_dram_data_in_hi] => :ddr_6sig0_io_dram_data_in_hi
  port :bypass_enable_i_l => [:ddr_6sig0, :bypass_enable]
  port :ps_select_i_l => [:ddr_6sig0, :ps_select]
  port :ddr_6sig0_afo => [:ddr_6sig0, :afo]
  port [:ddr_6sig0, :afi] => :ddr_6sig0_afi
  port :dram_io_ptr_clk_inv_i_l => [:ddr_6sig0, :dram_io_ptr_clk_inv]
  port :ctl_pad_0 => [:ddr_6sig0, :ctl_pad_in]
  port [:ddr_6sig0, :ctl_pad_out] => :ctl_pad_0_out
  port [:ddr_6sig0, :ctl_pad_oe] => :ctl_pad_0_oe
  port [:ddr_6sig0, :ctl_pad_invalid] => :ctl_pad_0_invalid
  port :ddr_6sig0_dqs_pad_in => [:ddr_6sig0, :dqs_pad_in]
  port [:ddr_6sig0, :dqs_pad_out] => :ddr_6sig0_dqs_pad_out
  port [:ddr_6sig0, :dqs_pad_oe] => :ddr_6sig0_dqs_pad_oe
  port [:ddr_6sig0, :dqs_pad_invalid] => :ddr_6sig0_dqs_pad_invalid
  port :ddr_6sig0_dq_pad_in => [:ddr_6sig0, :dq_pad_in]
  port [:ddr_6sig0, :dq_pad_out] => :ddr_6sig0_dq_pad_out
  port [:ddr_6sig0, :dq_pad_oe] => :ddr_6sig0_dq_pad_oe
  port [:ddr_6sig0, :dq_pad_invalid] => :ddr_6sig0_dq_pad_invalid
  port [:ddr_6sig0, :clk_sel] => :dl_clk_in0
  port [:ddr_6sig0, :io_dram_data_in] => :ddr_6sig0_io_dram_data_in
  port :vdd_h => [:ddr_6sig0, :vdd_h]
  port :se_i_l => [:ddr_6sig0, :se]
  port [:ddr_6sig0, :bso] => :bs0
  port :bsi => [:ddr_6sig0, :bsi]
  port :hiz_n_i_l => [:ddr_6sig0, :hiz_n]
  port :clock_dr_i_l => [:ddr_6sig0, :clock_dr]
  port :shift_dr_i_l => [:ddr_6sig0, :shift_dr]
  port :ctl_data_0 => [:ddr_6sig0, :data]
  port :dram_io_drive_data_i_l => [:ddr_6sig0, :dram_io_drive_data]
  port :dram_io_channel_disabled_i_l => [:ddr_6sig0, :dram_io_channel_disabled]
  port :ddr_6sig0_data_pos => [:ddr_6sig0, :data_pos]
  port :ddr_6sig0_data_neg => [:ddr_6sig0, :data_neg]
  port :update_dr_i_l => [:ddr_6sig0, :update_dr]
  port :rst_l_i_l => [:ddr_6sig0, :rst_l]
  port :arst_l_i_l => [:ddr_6sig0, :arst_l]
  port :pad_neg_cnt_i_l => [:ddr_6sig0, :pad_neg_cnt]
  port :pad_pos_cnt_i_l => [:ddr_6sig0, :pad_pos_cnt]
  port :dram_io_pad_enable_i_l => [:ddr_6sig0, :dram_io_pad_enable]
  port :dram_io_drive_enable_i_l => [:ddr_6sig0, :dram_io_drive_enable]
  port :dl_clk_out0 => [:ddr_6sig0, :dqs_read]
  port :cbu_i_l => [:ddr_6sig0, :cbu]
  port :cbd_i_l => [:ddr_6sig0, :cbd]
  port :burst_length_four_i_l => [:ddr_6sig0, :burst_length_four]

  instance :ddr_6sig1, BwIoDdr6sig
  port :testmode_l_i_r => [:ddr_6sig1, :testmode_l]
  port :test_mode_i_r => [:ddr_6sig1, :test_mode]
  port [:ddr_6sig1, :serial_out] => :ddr_6sig1_serial_out
  port :ddr_6sig1_serial_in => [:ddr_6sig1, :serial_in]
  port [:ddr_6sig1, :clk_out] => :clk_out1
  port :mode_ctrl_i_r => [:ddr_6sig1, :mode_ctrl]
  port :pad_clk_s0 => [:ddr_6sig1, :pad_clk_si]
  port :vrefcode_i_r => [:ddr_6sig1, :vrefcode]
  port :rclk => [:ddr_6sig1, :rclk]
  port [:ddr_6sig1, :pad_clk_so] => :dll_s1
  port [:ddr_6sig1, :io_dram_data_in_hi] => :ddr_6sig1_io_dram_data_in_hi
  port :bypass_enable_i_r => [:ddr_6sig1, :bypass_enable]
  port :ps_select_i_r => [:ddr_6sig1, :ps_select]
  port :ddr_6sig1_afo => [:ddr_6sig1, :afo]
  port [:ddr_6sig1, :afi] => :ddr_6sig1_afi
  port :dram_io_ptr_clk_inv_i_r => [:ddr_6sig1, :dram_io_ptr_clk_inv]
  port :ctl_pad_1 => [:ddr_6sig1, :ctl_pad_in]
  port [:ddr_6sig1, :ctl_pad_out] => :ctl_pad_1_out
  port [:ddr_6sig1, :ctl_pad_oe] => :ctl_pad_1_oe
  port [:ddr_6sig1, :ctl_pad_invalid] => :ctl_pad_1_invalid
  port :ddr_6sig1_dqs_pad_in => [:ddr_6sig1, :dqs_pad_in]
  port [:ddr_6sig1, :dqs_pad_out] => :ddr_6sig1_dqs_pad_out
  port [:ddr_6sig1, :dqs_pad_oe] => :ddr_6sig1_dqs_pad_oe
  port [:ddr_6sig1, :dqs_pad_invalid] => :ddr_6sig1_dqs_pad_invalid
  port :ddr_6sig1_dq_pad_in => [:ddr_6sig1, :dq_pad_in]
  port [:ddr_6sig1, :dq_pad_out] => :ddr_6sig1_dq_pad_out
  port [:ddr_6sig1, :dq_pad_oe] => :ddr_6sig1_dq_pad_oe
  port [:ddr_6sig1, :dq_pad_invalid] => :ddr_6sig1_dq_pad_invalid
  port [:ddr_6sig1, :clk_sel] => :dl_clk_in1
  port [:ddr_6sig1, :io_dram_data_in] => :ddr_6sig1_io_dram_data_in
  port :vdd_h => [:ddr_6sig1, :vdd_h]
  port :se_i_r => [:ddr_6sig1, :se]
  port [:ddr_6sig1, :bso] => :bs1
  port :bs0 => [:ddr_6sig1, :bsi]
  port :hiz_n_i_r => [:ddr_6sig1, :hiz_n]
  port :clock_dr_i_r => [:ddr_6sig1, :clock_dr]
  port :shift_dr_i_r => [:ddr_6sig1, :shift_dr]
  port :ctl_data_1 => [:ddr_6sig1, :data]
  port :dram_io_drive_data_i_r => [:ddr_6sig1, :dram_io_drive_data]
  port :dram_io_channel_disabled_i_r => [:ddr_6sig1, :dram_io_channel_disabled]
  port :ddr_6sig1_data_pos => [:ddr_6sig1, :data_pos]
  port :ddr_6sig1_data_neg => [:ddr_6sig1, :data_neg]
  port :update_dr_i_r => [:ddr_6sig1, :update_dr]
  port :rst_l_i_r => [:ddr_6sig1, :rst_l]
  port :arst_l_i_r => [:ddr_6sig1, :arst_l]
  port :pad_neg_cnt_i_r => [:ddr_6sig1, :pad_neg_cnt]
  port :pad_pos_cnt_i_r => [:ddr_6sig1, :pad_pos_cnt]
  port :dram_io_pad_enable_i_r => [:ddr_6sig1, :dram_io_pad_enable]
  port :dram_io_drive_enable_i_r => [:ddr_6sig1, :dram_io_drive_enable]
  port :dl_clk_out1 => [:ddr_6sig1, :dqs_read]
  port :cbu_i_r => [:ddr_6sig1, :cbu]
  port :cbd_i_r => [:ddr_6sig1, :cbd]
  port :burst_length_four_i_r => [:ddr_6sig1, :burst_length_four]

  instance :ddr_6sig2, BwIoDdr6sig
  port :testmode_l_i_l => [:ddr_6sig2, :testmode_l]
  port :test_mode_i_l => [:ddr_6sig2, :test_mode]
  port [:ddr_6sig2, :serial_out] => :ddr_6sig2_serial_out
  port :ddr_6sig2_serial_in => [:ddr_6sig2, :serial_in]
  port [:ddr_6sig2, :clk_out] => :clk_out2
  port :mode_ctrl_i_l => [:ddr_6sig2, :mode_ctrl]
  port :pad_clk_s2 => [:ddr_6sig2, :pad_clk_si]
  port :vrefcode_i_l => [:ddr_6sig2, :vrefcode]
  port :rclk => [:ddr_6sig2, :rclk]
  port [:ddr_6sig2, :pad_clk_so] => :dll_s3
  port [:ddr_6sig2, :io_dram_data_in_hi] => :ddr_6sig2_io_dram_data_in_hi
  port :bypass_enable_i_l => [:ddr_6sig2, :bypass_enable]
  port :ps_select_i_l => [:ddr_6sig2, :ps_select]
  port :ddr_6sig2_afo => [:ddr_6sig2, :afo]
  port [:ddr_6sig2, :afi] => :ddr_6sig2_afi
  port :dram_io_ptr_clk_inv_i_l => [:ddr_6sig2, :dram_io_ptr_clk_inv]
  port :ctl_pad_2 => [:ddr_6sig2, :ctl_pad_in]
  port [:ddr_6sig2, :ctl_pad_out] => :ctl_pad_2_out
  port [:ddr_6sig2, :ctl_pad_oe] => :ctl_pad_2_oe
  port [:ddr_6sig2, :ctl_pad_invalid] => :ctl_pad_2_invalid
  port :ddr_6sig2_dqs_pad_in => [:ddr_6sig2, :dqs_pad_in]
  port [:ddr_6sig2, :dqs_pad_out] => :ddr_6sig2_dqs_pad_out
  port [:ddr_6sig2, :dqs_pad_oe] => :ddr_6sig2_dqs_pad_oe
  port [:ddr_6sig2, :dqs_pad_invalid] => :ddr_6sig2_dqs_pad_invalid
  port :ddr_6sig2_dq_pad_in => [:ddr_6sig2, :dq_pad_in]
  port [:ddr_6sig2, :dq_pad_out] => :ddr_6sig2_dq_pad_out
  port [:ddr_6sig2, :dq_pad_oe] => :ddr_6sig2_dq_pad_oe
  port [:ddr_6sig2, :dq_pad_invalid] => :ddr_6sig2_dq_pad_invalid
  port [:ddr_6sig2, :clk_sel] => :dl_clk_in2
  port [:ddr_6sig2, :io_dram_data_in] => :ddr_6sig2_io_dram_data_in
  port :vdd_h => [:ddr_6sig2, :vdd_h]
  port :se_i_l => [:ddr_6sig2, :se]
  port [:ddr_6sig2, :bso] => :bso
  port :bs2 => [:ddr_6sig2, :bsi]
  port :hiz_n_i_l => [:ddr_6sig2, :hiz_n]
  port :clock_dr_i_l => [:ddr_6sig2, :clock_dr]
  port :shift_dr_i_l => [:ddr_6sig2, :shift_dr]
  port :ctl_data_2 => [:ddr_6sig2, :data]
  port :dram_io_drive_data_i_l => [:ddr_6sig2, :dram_io_drive_data]
  port :dram_io_channel_disabled_i_l => [:ddr_6sig2, :dram_io_channel_disabled]
  port :ddr_6sig2_data_pos => [:ddr_6sig2, :data_pos]
  port :ddr_6sig2_data_neg => [:ddr_6sig2, :data_neg]
  port :update_dr_i_l => [:ddr_6sig2, :update_dr]
  port :rst_l_i_l => [:ddr_6sig2, :rst_l]
  port :arst_l_i_l => [:ddr_6sig2, :arst_l]
  port :pad_neg_cnt_i_l => [:ddr_6sig2, :pad_neg_cnt]
  port :pad_pos_cnt_i_l => [:ddr_6sig2, :pad_pos_cnt]
  port :dram_io_pad_enable_i_l => [:ddr_6sig2, :dram_io_pad_enable]
  port :dram_io_drive_enable_i_l => [:ddr_6sig2, :dram_io_drive_enable]
  port :dl_clk_out2 => [:ddr_6sig2, :dqs_read]
  port :cbu_i_l => [:ddr_6sig2, :cbu]
  port :cbd_i_l => [:ddr_6sig2, :cbd]
  port :burst_length_four_i_l => [:ddr_6sig2, :burst_length_four]

  instance :ddr_6sig3, BwIoDdr6sig
  port :testmode_l_i_r => [:ddr_6sig3, :testmode_l]
  port :test_mode_i_r => [:ddr_6sig3, :test_mode]
  port [:ddr_6sig3, :serial_out] => :ddr_6sig3_serial_out
  port :ddr_6sig3_serial_in => [:ddr_6sig3, :serial_in]
  port [:ddr_6sig3, :clk_out] => :clk_out3
  port :mode_ctrl_i_r => [:ddr_6sig3, :mode_ctrl]
  port :pad_clk_s1 => [:ddr_6sig3, :pad_clk_si]
  port :vrefcode_i_r => [:ddr_6sig3, :vrefcode]
  port :rclk => [:ddr_6sig3, :rclk]
  port [:ddr_6sig3, :pad_clk_so] => :dll_s2
  port [:ddr_6sig3, :io_dram_data_in_hi] => :ddr_6sig3_io_dram_data_in_hi
  port :bypass_enable_i_r => [:ddr_6sig3, :bypass_enable]
  port :ps_select_i_r => [:ddr_6sig3, :ps_select]
  port :ddr_6sig3_afo => [:ddr_6sig3, :afo]
  port [:ddr_6sig3, :afi] => :ddr_6sig3_afi
  port :dram_io_ptr_clk_inv_i_r => [:ddr_6sig3, :dram_io_ptr_clk_inv]
  port :ctl_pad_3 => [:ddr_6sig3, :ctl_pad_in]
  port [:ddr_6sig3, :ctl_pad_out] => :ctl_pad_3_out
  port [:ddr_6sig3, :ctl_pad_oe] => :ctl_pad_3_oe
  port [:ddr_6sig3, :ctl_pad_invalid] => :ctl_pad_3_invalid
  port :ddr_6sig3_dqs_pad_in => [:ddr_6sig3, :dqs_pad_in]
  port [:ddr_6sig3, :dqs_pad_out] => :ddr_6sig3_dqs_pad_out
  port [:ddr_6sig3, :dqs_pad_oe] => :ddr_6sig3_dqs_pad_oe
  port [:ddr_6sig3, :dqs_pad_invalid] => :ddr_6sig3_dqs_pad_invalid
  port :ddr_6sig3_dq_pad_in => [:ddr_6sig3, :dq_pad_in]
  port [:ddr_6sig3, :dq_pad_out] => :ddr_6sig3_dq_pad_out
  port [:ddr_6sig3, :dq_pad_oe] => :ddr_6sig3_dq_pad_oe
  port [:ddr_6sig3, :dq_pad_invalid] => :ddr_6sig3_dq_pad_invalid
  port [:ddr_6sig3, :clk_sel] => :dl_clk_in3
  port [:ddr_6sig3, :io_dram_data_in] => :ddr_6sig3_io_dram_data_in
  port :vdd_h => [:ddr_6sig3, :vdd_h]
  port :se_i_r => [:ddr_6sig3, :se]
  port [:ddr_6sig3, :bso] => :bs2
  port :bs1 => [:ddr_6sig3, :bsi]
  port :hiz_n_i_r => [:ddr_6sig3, :hiz_n]
  port :clock_dr_i_r => [:ddr_6sig3, :clock_dr]
  port :shift_dr_i_r => [:ddr_6sig3, :shift_dr]
  port :ctl_data_3 => [:ddr_6sig3, :data]
  port :dram_io_drive_data_i_r => [:ddr_6sig3, :dram_io_drive_data]
  port :dram_io_channel_disabled_i_r => [:ddr_6sig3, :dram_io_channel_disabled]
  port :ddr_6sig3_data_pos => [:ddr_6sig3, :data_pos]
  port :ddr_6sig3_data_neg => [:ddr_6sig3, :data_neg]
  port :update_dr_i_r => [:ddr_6sig3, :update_dr]
  port :rst_l_i_r => [:ddr_6sig3, :rst_l]
  port :arst_l_i_r => [:ddr_6sig3, :arst_l]
  port :pad_neg_cnt_i_r => [:ddr_6sig3, :pad_neg_cnt]
  port :pad_pos_cnt_i_r => [:ddr_6sig3, :pad_pos_cnt]
  port :dram_io_pad_enable_i_r => [:ddr_6sig3, :dram_io_pad_enable]
  port :dram_io_drive_enable_i_r => [:ddr_6sig3, :dram_io_drive_enable]
  port :dl_clk_out3 => [:ddr_6sig3, :dqs_read]
  port :cbu_i_r => [:ddr_6sig3, :cbu]
  port :cbd_i_r => [:ddr_6sig3, :cbd]
  port :burst_length_four_i_r => [:ddr_6sig3, :burst_length_four]

  instance :io_slave_dl0, BwIoslaveDl
  port [:io_slave_dl0, :delay_src] => :io_slave_dl0_delay_src
  port :io_slave_dl0_delayed => [:io_slave_dl0, :delayed]
  port :dl_clk_in0 => [:io_slave_dl0, :dqs_in]
  port :lpf_code_i_l => [:io_slave_dl0, :lpf_out]
  port :se_i_l => [:io_slave_dl0, :se]
  port :dll_s0 => [:io_slave_dl0, :si]
  port :strobe0 => [:io_slave_dl0, :strobe]
  port [:io_slave_dl0, :dqs_out] => :dl_clk_out0
  port [:io_slave_dl0, :so] => :pad_clk_s0

  instance :io_slave_dl1, BwIoslaveDl
  port [:io_slave_dl1, :delay_src] => :io_slave_dl1_delay_src
  port :io_slave_dl1_delayed => [:io_slave_dl1, :delayed]
  port :dl_clk_in1 => [:io_slave_dl1, :dqs_in]
  port :lpf_code_i_r => [:io_slave_dl1, :lpf_out]
  port :se_i_r => [:io_slave_dl1, :se]
  port :dll_s1 => [:io_slave_dl1, :si]
  port :strobe1 => [:io_slave_dl1, :strobe]
  port [:io_slave_dl1, :dqs_out] => :dl_clk_out1
  port [:io_slave_dl1, :so] => :pad_clk_s1

  instance :io_slave_dl2, BwIoslaveDl
  port [:io_slave_dl2, :delay_src] => :io_slave_dl2_delay_src
  port :io_slave_dl2_delayed => [:io_slave_dl2, :delayed]
  port :dl_clk_in2 => [:io_slave_dl2, :dqs_in]
  port :lpf_code_i_l => [:io_slave_dl2, :lpf_out]
  port :se_i_l => [:io_slave_dl2, :se]
  port :dll_s3 => [:io_slave_dl2, :si]
  port :strobe2 => [:io_slave_dl2, :strobe]
  port [:io_slave_dl2, :dqs_out] => :dl_clk_out2
  port [:io_slave_dl2, :so] => :pad_clk_so

  instance :io_slave_dl3, BwIoslaveDl
  port [:io_slave_dl3, :delay_src] => :io_slave_dl3_delay_src
  port :io_slave_dl3_delayed => [:io_slave_dl3, :delayed]
  port :dl_clk_in3 => [:io_slave_dl3, :dqs_in]
  port :lpf_code_i_r => [:io_slave_dl3, :lpf_out]
  port :se_i_r => [:io_slave_dl3, :se]
  port :dll_s2 => [:io_slave_dl3, :si]
  port :strobe3 => [:io_slave_dl3, :strobe]
  port [:io_slave_dl3, :dqs_out] => :dl_clk_out3
  port [:io_slave_dl3, :so] => :pad_clk_s2

  instance :testmux0, BwIoDdrTestmux
  port [:testmux0, :strobe_out] => :strobe0
  port :clk_out0 => [:testmux0, :clk]
  port :testmode_l_i_l => [:testmux0, :testmode_l]
  port :strobe_i_l => [:testmux0, :strobe]

  instance :testmux1, BwIoDdrTestmux
  port [:testmux1, :strobe_out] => :strobe1
  port :clk_out1 => [:testmux1, :clk]
  port :testmode_l_i_r => [:testmux1, :testmode_l]
  port :strobe_i_r => [:testmux1, :strobe]

  instance :testmux2, BwIoDdrTestmux
  port [:testmux2, :strobe_out] => :strobe2
  port :clk_out2 => [:testmux2, :clk]
  port :testmode_l_i_l => [:testmux2, :testmode_l]
  port :strobe_i_l => [:testmux2, :strobe]

  instance :testmux3, BwIoDdrTestmux
  port [:testmux3, :strobe_out] => :strobe3
  port :clk_out3 => [:testmux3, :clk]
  port :testmode_l_i_r => [:testmux3, :testmode_l]
  port :strobe_i_r => [:testmux3, :strobe]

  behavior do
    dq_pad <= dq_pad_in
    dqs_pad <= dqs_pad_in
    ctl_pad_0 <= ctl_pad_0_in
    ctl_pad_1 <= ctl_pad_1_in
    ctl_pad_3 <= ctl_pad_3_in
    ctl_pad_2 <= ctl_pad_2_in
    ddr_6sig0_serial_in <= serial_in[3..0]
    ddr_6sig0_afo <= afo[3..0]
    ddr_6sig0_dqs_pad_in <= dqs_pad[0]
    ddr_6sig0_dq_pad_in <= dq_pad[3..0]
    ddr_6sig0_data_pos <= data_pos[3..0]
    ddr_6sig0_data_neg <= data_neg[3..0]
    ddr_6sig1_serial_in <= serial_in[7..4]
    ddr_6sig1_afo <= afo[7..4]
    ddr_6sig1_dqs_pad_in <= dqs_pad[1]
    ddr_6sig1_dq_pad_in <= dq_pad[7..4]
    ddr_6sig1_data_pos <= data_pos[7..4]
    ddr_6sig1_data_neg <= data_neg[7..4]
    ddr_6sig2_serial_in <= serial_in[11..8]
    ddr_6sig2_afo <= afo[11..8]
    ddr_6sig2_dqs_pad_in <= dqs_pad[2]
    ddr_6sig2_dq_pad_in <= dq_pad[11..8]
    ddr_6sig2_data_pos <= data_pos[11..8]
    ddr_6sig2_data_neg <= data_neg[11..8]
    ddr_6sig3_serial_in <= serial_in[15..12]
    ddr_6sig3_afo <= afo[15..12]
    ddr_6sig3_dqs_pad_in <= dqs_pad[3]
    ddr_6sig3_dq_pad_in <= dq_pad[15..12]
    ddr_6sig3_data_pos <= data_pos[15..12]
    ddr_6sig3_data_neg <= data_neg[15..12]
    io_slave_dl0_delayed <= dqs_pad_delayed[0]
    io_slave_dl1_delayed <= dqs_pad_delayed[1]
    io_slave_dl2_delayed <= dqs_pad_delayed[2]
    io_slave_dl3_delayed <= dqs_pad_delayed[3]
    serial_out <= cat(ddr_6sig3_serial_out, ddr_6sig2_serial_out, ddr_6sig1_serial_out, ddr_6sig0_serial_out)
    io_dram_data_in_hi <= cat(
      ddr_6sig3_io_dram_data_in_hi, ddr_6sig2_io_dram_data_in_hi, ddr_6sig1_io_dram_data_in_hi,
      ddr_6sig0_io_dram_data_in_hi
    )
    afi <= cat(ddr_6sig3_afi, ddr_6sig2_afi, ddr_6sig1_afi, ddr_6sig0_afi)
    dqs_pad_out <= cat(ddr_6sig3_dqs_pad_out, ddr_6sig2_dqs_pad_out, ddr_6sig1_dqs_pad_out, ddr_6sig0_dqs_pad_out)
    dqs_pad_oe <= cat(ddr_6sig3_dqs_pad_oe, ddr_6sig2_dqs_pad_oe, ddr_6sig1_dqs_pad_oe, ddr_6sig0_dqs_pad_oe)
    dqs_pad_invalid <= cat(
      ddr_6sig3_dqs_pad_invalid, ddr_6sig2_dqs_pad_invalid, ddr_6sig1_dqs_pad_invalid,
      ddr_6sig0_dqs_pad_invalid
    )
    dq_pad_out <= cat(ddr_6sig3_dq_pad_out, ddr_6sig2_dq_pad_out, ddr_6sig1_dq_pad_out, ddr_6sig0_dq_pad_out)
    dq_pad_oe <= cat(ddr_6sig3_dq_pad_oe, ddr_6sig2_dq_pad_oe, ddr_6sig1_dq_pad_oe, ddr_6sig0_dq_pad_oe)
    dq_pad_invalid <= cat(
      ddr_6sig3_dq_pad_invalid, ddr_6sig2_dq_pad_invalid, ddr_6sig1_dq_pad_invalid,
      ddr_6sig0_dq_pad_invalid
    )
    io_dram_data_in <= cat(
      ddr_6sig3_io_dram_data_in, ddr_6sig2_io_dram_data_in, ddr_6sig1_io_dram_data_in,
      ddr_6sig0_io_dram_data_in
    )
    dqs_pad_delay_src <= cat(
      io_slave_dl3_delay_src, io_slave_dl2_delay_src, io_slave_dl1_delay_src, io_slave_dl0_delay_src
    )
  end
end
