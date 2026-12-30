# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_6sig.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_6sig.v:22 (fixed configuration)
class BwIoDdr6sig < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_6sig"
  end

  input :testmode_l
  input :test_mode
  output :serial_out, width: 4
  input :serial_in, width: 4
  output :clk_out
  input :mode_ctrl
  input :pad_clk_si
  input :vrefcode, width: 8
  input :rclk
  output :pad_clk_so
  output :io_dram_data_in_hi, width: 4
  input :bypass_enable
  input :ps_select
  input :afo, width: 4
  output :afi, width: 4
  input :dram_io_ptr_clk_inv, width: 2
  input :ctl_pad_in
  output :ctl_pad_out
  output :ctl_pad_oe
  output :ctl_pad_invalid
  input :dqs_pad_in
  output :dqs_pad_out
  output :dqs_pad_oe
  output :dqs_pad_invalid
  input :dq_pad_in, width: 4
  output :dq_pad_out, width: 4
  output :dq_pad_oe, width: 4
  output :dq_pad_invalid, width: 4
  output :clk_sel
  output :io_dram_data_in, width: 4
  input :vdd_h
  input :se
  output :bso
  input :bsi
  input :hiz_n
  input :clock_dr
  input :shift_dr
  input :data
  input :dram_io_drive_data
  input :dram_io_channel_disabled
  input :data_pos, width: 4
  input :data_neg, width: 4
  input :update_dr
  input :rst_l
  input :arst_l
  input :pad_neg_cnt, width: 2
  input :pad_pos_cnt, width: 2
  input :dram_io_pad_enable
  input :dram_io_drive_enable
  input :dqs_read
  input :cbu, width: 8
  input :cbd, width: 8
  input :burst_length_four

  wire :dq_pad, width: 4
  wire :ctl_pad
  wire :dqs_pad
  wire :vdd
  wire :vss
  wire :dq2_bso_dq3_bsi
  wire :net201
  wire :dq1_bso_dq2_bsi
  wire :dq0_bso_dq1_bsi
  wire :pad_clk_so1_si2
  wire :pad_clk_so2_si3
  wire :pad_clk_so0_si1
  wire :dqs_bso_ctl_bsi
  wire :pad_clk_so3_si4
  wire :pad_clk_so4_si5
  wire :dq3_bso_dqs_bsi
  wire :dq_pad0_serial_out
  wire :dq_pad0_io_dram_data_in_hi
  wire :dq_pad0_io_dram_data_in
  wire :dq_pad0_afi
  wire :dq_pad0_pad_in
  wire :dq_pad0_pad_out
  wire :dq_pad0_pad_oe
  wire :dq_pad0_pad_invalid
  wire :dq_pad0_serial_in
  wire :dq_pad0_data_pos
  wire :dq_pad0_data_neg
  wire :dq_pad0_afo
  wire :dq_pad1_serial_out
  wire :dq_pad1_io_dram_data_in_hi
  wire :dq_pad1_io_dram_data_in
  wire :dq_pad1_afi
  wire :dq_pad1_pad_in
  wire :dq_pad1_pad_out
  wire :dq_pad1_pad_oe
  wire :dq_pad1_pad_invalid
  wire :dq_pad1_serial_in
  wire :dq_pad1_data_pos
  wire :dq_pad1_data_neg
  wire :dq_pad1_bypass_in
  wire :dq_pad1_afo
  wire :dq_pad2_serial_out
  wire :dq_pad2_io_dram_data_in_hi
  wire :dq_pad2_io_dram_data_in
  wire :dq_pad2_afi
  wire :dq_pad2_pad_in
  wire :dq_pad2_pad_out
  wire :dq_pad2_pad_oe
  wire :dq_pad2_pad_invalid
  wire :dq_pad2_serial_in
  wire :dq_pad2_data_pos
  wire :dq_pad2_data_neg
  wire :dq_pad2_afo
  wire :dq_pad3_serial_out
  wire :dq_pad3_io_dram_data_in_hi
  wire :dq_pad3_io_dram_data_in
  wire :dq_pad3_afi
  wire :dq_pad3_pad_in
  wire :dq_pad3_pad_out
  wire :dq_pad3_pad_oe
  wire :dq_pad3_pad_invalid
  wire :dq_pad3_serial_in
  wire :dq_pad3_data_pos
  wire :dq_pad3_data_neg
  wire :dq_pad3_bypass_in
  wire :dq_pad3_afo
  wire :dqs_pad0_odt_enable_mask

  instance :dq_pad0, DramDqPad
  port [:dq_pad0, :serial_out] => :dq_pad0_serial_out
  port [:dq_pad0, :io_dram_data_in_hi] => :dq_pad0_io_dram_data_in_hi
  port [:dq_pad0, :io_dram_data_in] => :dq_pad0_io_dram_data_in
  port [:dq_pad0, :dq_pad_clk_so] => :pad_clk_so0_si1
  port [:dq_pad0, :bso] => :dq0_bso_dq1_bsi
  port [:dq_pad0, :afi] => :dq_pad0_afi
  port :dq_pad0_pad_in => [:dq_pad0, :pad_in]
  port [:dq_pad0, :pad_out] => :dq_pad0_pad_out
  port [:dq_pad0, :pad_oe] => :dq_pad0_pad_oe
  port [:dq_pad0, :pad_invalid] => :dq_pad0_pad_invalid
  port :vrefcode => [:dq_pad0, :vrefcode]
  port :vdd_h => [:dq_pad0, :vdd_h]
  port :update_dr => [:dq_pad0, :update_dr]
  port :testmode_l => [:dq_pad0, :testmode_l]
  port :test_mode => [:dq_pad0, :test_mode]
  port :shift_dr => [:dq_pad0, :shift_dr]
  port :dq_pad0_serial_in => [:dq_pad0, :serial_in]
  port :rst_l => [:dq_pad0, :rst_l]
  port :arst_l => [:dq_pad0, :arst_l]
  port :ps_select => [:dq_pad0, :ps_select]
  port :pad_pos_cnt => [:dq_pad0, :pad_pos_cnt]
  port :pad_neg_cnt => [:dq_pad0, :pad_neg_cnt]
  port :vss => [:dq_pad0, :out_type]
  port :mode_ctrl => [:dq_pad0, :mode_ctrl]
  port :hiz_n => [:dq_pad0, :hiz_n]
  port :dram_io_ptr_clk_inv => [:dq_pad0, :dram_io_ptr_clk_inv]
  port :dram_io_pad_enable => [:dq_pad0, :dram_io_pad_enable]
  port :dram_io_drive_enable => [:dq_pad0, :dram_io_drive_enable]
  port :dqs_read => [:dq_pad0, :dqs_read]
  port :pad_clk_si => [:dq_pad0, :dq_pad_clk_si]
  port :se => [:dq_pad0, :dq_pad_clk_se]
  port :dq_pad0_data_pos => [:dq_pad0, :data_pos]
  port :dq_pad0_data_neg => [:dq_pad0, :data_neg]
  port :clock_dr => [:dq_pad0, :clock_dr]
  port :net201 => [:dq_pad0, :clk]
  port :cbu => [:dq_pad0, :cbu]
  port :cbd => [:dq_pad0, :cbd]
  port :vss => [:dq_pad0, :bypass_in]
  port :bypass_enable => [:dq_pad0, :bypass_enable]
  port :burst_length_four => [:dq_pad0, :burst_length_four]
  port :bsi => [:dq_pad0, :bsi]
  port :dq_pad0_afo => [:dq_pad0, :afo]

  instance :dq_pad1, DramDqPad
  port [:dq_pad1, :serial_out] => :dq_pad1_serial_out
  port [:dq_pad1, :io_dram_data_in_hi] => :dq_pad1_io_dram_data_in_hi
  port [:dq_pad1, :io_dram_data_in] => :dq_pad1_io_dram_data_in
  port [:dq_pad1, :dq_pad_clk_so] => :pad_clk_so1_si2
  port [:dq_pad1, :bso] => :dq1_bso_dq2_bsi
  port [:dq_pad1, :afi] => :dq_pad1_afi
  port :dq_pad1_pad_in => [:dq_pad1, :pad_in]
  port [:dq_pad1, :pad_out] => :dq_pad1_pad_out
  port [:dq_pad1, :pad_oe] => :dq_pad1_pad_oe
  port [:dq_pad1, :pad_invalid] => :dq_pad1_pad_invalid
  port :vrefcode => [:dq_pad1, :vrefcode]
  port :vdd_h => [:dq_pad1, :vdd_h]
  port :update_dr => [:dq_pad1, :update_dr]
  port :testmode_l => [:dq_pad1, :testmode_l]
  port :test_mode => [:dq_pad1, :test_mode]
  port :shift_dr => [:dq_pad1, :shift_dr]
  port :dq_pad1_serial_in => [:dq_pad1, :serial_in]
  port :rst_l => [:dq_pad1, :rst_l]
  port :arst_l => [:dq_pad1, :arst_l]
  port :ps_select => [:dq_pad1, :ps_select]
  port :pad_pos_cnt => [:dq_pad1, :pad_pos_cnt]
  port :pad_neg_cnt => [:dq_pad1, :pad_neg_cnt]
  port :vdd => [:dq_pad1, :out_type]
  port :mode_ctrl => [:dq_pad1, :mode_ctrl]
  port :hiz_n => [:dq_pad1, :hiz_n]
  port :dram_io_ptr_clk_inv => [:dq_pad1, :dram_io_ptr_clk_inv]
  port :dram_io_pad_enable => [:dq_pad1, :dram_io_pad_enable]
  port :dram_io_drive_enable => [:dq_pad1, :dram_io_drive_enable]
  port :dqs_read => [:dq_pad1, :dqs_read]
  port :pad_clk_so0_si1 => [:dq_pad1, :dq_pad_clk_si]
  port :se => [:dq_pad1, :dq_pad_clk_se]
  port :dq_pad1_data_pos => [:dq_pad1, :data_pos]
  port :dq_pad1_data_neg => [:dq_pad1, :data_neg]
  port :clock_dr => [:dq_pad1, :clock_dr]
  port :net201 => [:dq_pad1, :clk]
  port :cbu => [:dq_pad1, :cbu]
  port :cbd => [:dq_pad1, :cbd]
  port :dq_pad1_bypass_in => [:dq_pad1, :bypass_in]
  port :bypass_enable => [:dq_pad1, :bypass_enable]
  port :burst_length_four => [:dq_pad1, :burst_length_four]
  port :dq0_bso_dq1_bsi => [:dq_pad1, :bsi]
  port :dq_pad1_afo => [:dq_pad1, :afo]

  instance :dq_pad2, DramDqPad
  port [:dq_pad2, :serial_out] => :dq_pad2_serial_out
  port [:dq_pad2, :io_dram_data_in_hi] => :dq_pad2_io_dram_data_in_hi
  port [:dq_pad2, :io_dram_data_in] => :dq_pad2_io_dram_data_in
  port [:dq_pad2, :dq_pad_clk_so] => :pad_clk_so2_si3
  port [:dq_pad2, :bso] => :dq2_bso_dq3_bsi
  port [:dq_pad2, :afi] => :dq_pad2_afi
  port :dq_pad2_pad_in => [:dq_pad2, :pad_in]
  port [:dq_pad2, :pad_out] => :dq_pad2_pad_out
  port [:dq_pad2, :pad_oe] => :dq_pad2_pad_oe
  port [:dq_pad2, :pad_invalid] => :dq_pad2_pad_invalid
  port :vrefcode => [:dq_pad2, :vrefcode]
  port :vdd_h => [:dq_pad2, :vdd_h]
  port :update_dr => [:dq_pad2, :update_dr]
  port :testmode_l => [:dq_pad2, :testmode_l]
  port :test_mode => [:dq_pad2, :test_mode]
  port :shift_dr => [:dq_pad2, :shift_dr]
  port :dq_pad2_serial_in => [:dq_pad2, :serial_in]
  port :rst_l => [:dq_pad2, :rst_l]
  port :arst_l => [:dq_pad2, :arst_l]
  port :ps_select => [:dq_pad2, :ps_select]
  port :pad_pos_cnt => [:dq_pad2, :pad_pos_cnt]
  port :pad_neg_cnt => [:dq_pad2, :pad_neg_cnt]
  port :vss => [:dq_pad2, :out_type]
  port :mode_ctrl => [:dq_pad2, :mode_ctrl]
  port :hiz_n => [:dq_pad2, :hiz_n]
  port :dram_io_ptr_clk_inv => [:dq_pad2, :dram_io_ptr_clk_inv]
  port :dram_io_pad_enable => [:dq_pad2, :dram_io_pad_enable]
  port :dram_io_drive_enable => [:dq_pad2, :dram_io_drive_enable]
  port :dqs_read => [:dq_pad2, :dqs_read]
  port :pad_clk_so1_si2 => [:dq_pad2, :dq_pad_clk_si]
  port :se => [:dq_pad2, :dq_pad_clk_se]
  port :dq_pad2_data_pos => [:dq_pad2, :data_pos]
  port :dq_pad2_data_neg => [:dq_pad2, :data_neg]
  port :clock_dr => [:dq_pad2, :clock_dr]
  port :net201 => [:dq_pad2, :clk]
  port :cbu => [:dq_pad2, :cbu]
  port :cbd => [:dq_pad2, :cbd]
  port :vss => [:dq_pad2, :bypass_in]
  port :bypass_enable => [:dq_pad2, :bypass_enable]
  port :burst_length_four => [:dq_pad2, :burst_length_four]
  port :dq1_bso_dq2_bsi => [:dq_pad2, :bsi]
  port :dq_pad2_afo => [:dq_pad2, :afo]

  instance :dq_pad3, DramDqPad
  port [:dq_pad3, :serial_out] => :dq_pad3_serial_out
  port [:dq_pad3, :io_dram_data_in_hi] => :dq_pad3_io_dram_data_in_hi
  port [:dq_pad3, :io_dram_data_in] => :dq_pad3_io_dram_data_in
  port [:dq_pad3, :dq_pad_clk_so] => :pad_clk_so3_si4
  port [:dq_pad3, :bso] => :dq3_bso_dqs_bsi
  port [:dq_pad3, :afi] => :dq_pad3_afi
  port :dq_pad3_pad_in => [:dq_pad3, :pad_in]
  port [:dq_pad3, :pad_out] => :dq_pad3_pad_out
  port [:dq_pad3, :pad_oe] => :dq_pad3_pad_oe
  port [:dq_pad3, :pad_invalid] => :dq_pad3_pad_invalid
  port :vrefcode => [:dq_pad3, :vrefcode]
  port :vdd_h => [:dq_pad3, :vdd_h]
  port :update_dr => [:dq_pad3, :update_dr]
  port :testmode_l => [:dq_pad3, :testmode_l]
  port :test_mode => [:dq_pad3, :test_mode]
  port :shift_dr => [:dq_pad3, :shift_dr]
  port :dq_pad3_serial_in => [:dq_pad3, :serial_in]
  port :rst_l => [:dq_pad3, :rst_l]
  port :arst_l => [:dq_pad3, :arst_l]
  port :ps_select => [:dq_pad3, :ps_select]
  port :pad_pos_cnt => [:dq_pad3, :pad_pos_cnt]
  port :pad_neg_cnt => [:dq_pad3, :pad_neg_cnt]
  port :vdd => [:dq_pad3, :out_type]
  port :mode_ctrl => [:dq_pad3, :mode_ctrl]
  port :hiz_n => [:dq_pad3, :hiz_n]
  port :dram_io_ptr_clk_inv => [:dq_pad3, :dram_io_ptr_clk_inv]
  port :dram_io_pad_enable => [:dq_pad3, :dram_io_pad_enable]
  port :dram_io_drive_enable => [:dq_pad3, :dram_io_drive_enable]
  port :dqs_read => [:dq_pad3, :dqs_read]
  port :pad_clk_so2_si3 => [:dq_pad3, :dq_pad_clk_si]
  port :se => [:dq_pad3, :dq_pad_clk_se]
  port :dq_pad3_data_pos => [:dq_pad3, :data_pos]
  port :dq_pad3_data_neg => [:dq_pad3, :data_neg]
  port :clock_dr => [:dq_pad3, :clock_dr]
  port :clk_out => [:dq_pad3, :clk]
  port :cbu => [:dq_pad3, :cbu]
  port :cbd => [:dq_pad3, :cbd]
  port :dq_pad3_bypass_in => [:dq_pad3, :bypass_in]
  port :bypass_enable => [:dq_pad3, :bypass_enable]
  port :burst_length_four => [:dq_pad3, :burst_length_four]
  port :dq2_bso_dq3_bsi => [:dq_pad3, :bsi]
  port :dq_pad3_afo => [:dq_pad3, :afo]

  instance :I95, BwU1Ckbuf19x
  port [:I95, :clk] => :net201
  port :rclk => [:I95, :rclk]

  instance :I96, BwU1Ckbuf11x
  port [:I96, :clk] => :clk_out
  port :rclk => [:I96, :rclk]

  instance :ctl_pad0, DramCtlPad
  port [:ctl_pad0, :ctl_pad_clk_so] => :pad_clk_so
  port [:ctl_pad0, :bso] => :bso
  port :ctl_pad => [:ctl_pad0, :pad_in]
  port [:ctl_pad0, :pad_out] => :ctl_pad_out
  port [:ctl_pad0, :pad_oe] => :ctl_pad_oe
  port [:ctl_pad0, :pad_invalid] => :ctl_pad_invalid
  port :vrefcode => [:ctl_pad0, :vrefcode]
  port :vdd_h => [:ctl_pad0, :vdd_h]
  port :update_dr => [:ctl_pad0, :update_dr]
  port :testmode_l => [:ctl_pad0, :testmode_l]
  port :shift_dr => [:ctl_pad0, :shift_dr]
  port :rst_l => [:ctl_pad0, :rst_l]
  port :mode_ctrl => [:ctl_pad0, :mode_ctrl]
  port :hiz_n => [:ctl_pad0, :hiz_n]
  port :data => [:ctl_pad0, :data]
  port :pad_clk_so4_si5 => [:ctl_pad0, :ctl_pad_clk_si]
  port :se => [:ctl_pad0, :ctl_pad_clk_se]
  port :clock_dr => [:ctl_pad0, :clock_dr]
  port :clk_out => [:ctl_pad0, :clk]
  port :cbu => [:ctl_pad0, :cbu]
  port :cbd => [:ctl_pad0, :cbd]
  port :dqs_bso_ctl_bsi => [:ctl_pad0, :bsi]

  instance :dqs_pad0, DramDqsPad
  port [:dqs_pad0, :dqs_pad_clk_so] => :pad_clk_so4_si5
  port [:dqs_pad0, :clk_sel] => :clk_sel
  port [:dqs_pad0, :bso] => :dqs_bso_ctl_bsi
  port :dqs_pad => [:dqs_pad0, :pad_in]
  port [:dqs_pad0, :pad_out] => :dqs_pad_out
  port [:dqs_pad0, :pad_oe] => :dqs_pad_oe
  port [:dqs_pad0, :pad_invalid] => :dqs_pad_invalid
  port :vrefcode => [:dqs_pad0, :vrefcode]
  port :vdd_h => [:dqs_pad0, :vdd_h]
  port :update_dr => [:dqs_pad0, :update_dr]
  port :testmode_l => [:dqs_pad0, :testmode_l]
  port :shift_dr => [:dqs_pad0, :shift_dr]
  port :dqs_pad0_odt_enable_mask => [:dqs_pad0, :odt_enable_mask]
  port :mode_ctrl => [:dqs_pad0, :mode_ctrl]
  port :hiz_n => [:dqs_pad0, :hiz_n]
  port :dram_io_drive_enable => [:dqs_pad0, :dram_io_drive_enable]
  port :dram_io_drive_data => [:dqs_pad0, :dram_io_drive_data]
  port :dram_io_channel_disabled => [:dqs_pad0, :dram_io_channel_disabled]
  port :pad_clk_so3_si4 => [:dqs_pad0, :dqs_pad_clk_si]
  port :se => [:dqs_pad0, :dqs_pad_clk_se]
  port :clock_dr => [:dqs_pad0, :clock_dr]
  port :clk_out => [:dqs_pad0, :clk]
  port :cbu => [:dqs_pad0, :cbu]
  port :cbd => [:dqs_pad0, :cbd]
  port :dq3_bso_dqs_bsi => [:dqs_pad0, :bsi]

  behavior do
    dq_pad <= dq_pad_in
    ctl_pad <= ctl_pad_in
    dqs_pad <= dqs_pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    dq_pad0_pad_in <= dq_pad[0]
    dq_pad0_serial_in <= serial_in[0]
    dq_pad0_data_pos <= data_pos[0]
    dq_pad0_data_neg <= data_neg[0]
    dq_pad0_afo <= afo[0]
    dq_pad1_pad_in <= dq_pad[1]
    dq_pad1_serial_in <= serial_in[1]
    dq_pad1_data_pos <= data_pos[1]
    dq_pad1_data_neg <= data_neg[1]
    dq_pad1_bypass_in <= dq_pad0_serial_out
    dq_pad1_afo <= afo[1]
    dq_pad2_pad_in <= dq_pad[2]
    dq_pad2_serial_in <= serial_in[2]
    dq_pad2_data_pos <= data_pos[2]
    dq_pad2_data_neg <= data_neg[2]
    dq_pad2_afo <= afo[2]
    dq_pad3_pad_in <= dq_pad[3]
    dq_pad3_serial_in <= serial_in[3]
    dq_pad3_data_pos <= data_pos[3]
    dq_pad3_data_neg <= data_neg[3]
    dq_pad3_bypass_in <= dq_pad2_serial_out
    dq_pad3_afo <= afo[3]
    dqs_pad0_odt_enable_mask <= dram_io_ptr_clk_inv[0]
    serial_out <= cat(dq_pad3_serial_out, dq_pad2_serial_out, dq_pad1_serial_out, dq_pad0_serial_out)
    io_dram_data_in_hi <= cat(
      dq_pad3_io_dram_data_in_hi, dq_pad2_io_dram_data_in_hi, dq_pad1_io_dram_data_in_hi,
      dq_pad0_io_dram_data_in_hi
    )
    io_dram_data_in <= cat(
      dq_pad3_io_dram_data_in, dq_pad2_io_dram_data_in, dq_pad1_io_dram_data_in,
      dq_pad0_io_dram_data_in
    )
    afi <= cat(dq_pad3_afi, dq_pad2_afi, dq_pad1_afi, dq_pad0_afi)
    dq_pad_out <= cat(dq_pad3_pad_out, dq_pad2_pad_out, dq_pad1_pad_out, dq_pad0_pad_out)
    dq_pad_oe <= cat(dq_pad3_pad_oe, dq_pad2_pad_oe, dq_pad1_pad_oe, dq_pad0_pad_oe)
    dq_pad_invalid <= cat(dq_pad3_pad_invalid, dq_pad2_pad_invalid, dq_pad1_pad_invalid, dq_pad0_pad_invalid)
  end
end
