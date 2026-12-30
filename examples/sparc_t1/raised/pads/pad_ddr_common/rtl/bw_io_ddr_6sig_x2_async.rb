# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_6sig_x2_async.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_6sig_x2_async.v:22 (fixed configuration)
class BwIoDdr6sigX2Async < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_6sig_x2_async"
  end

  input :ps_select_i_l
  input :testmode_l_i_l
  input :test_mode_i_l
  input :testmode_l_i_r
  input :test_mode_i_r
  output :serial_out, width: 8
  input :serial_in, width: 8
  input :afo, width: 8
  output :pad_clk_so
  input :async_pad_0_in
  output :async_pad_0_out
  output :async_pad_0_oe
  output :async_pad_0_invalid
  input :async_pad_1_in
  output :async_pad_1_out
  output :async_pad_1_oe
  output :async_pad_1_invalid
  output :afi, width: 8
  input :vrefcode_i_l, width: 8
  input :vrefcode_i_r, width: 8
  input :dq_pad_in, width: 8
  output :dq_pad_out, width: 8
  output :dq_pad_oe, width: 8
  output :dq_pad_invalid, width: 8
  output :io_dram_data_in, width: 8
  output :io_dram_data_in_hi, width: 8
  input :data_neg, width: 8
  input :data_pos, width: 8
  input :dqs_pad_in, width: 2
  output :dqs_pad_out, width: 2
  output :dqs_pad_oe, width: 2
  output :dqs_pad_invalid, width: 2
  output :dqs_pad_delay_src, width: 2
  input :dqs_pad_delayed, width: 2
  input :ps_select_i_r
  output :bso
  input :ctl_data_0
  input :pad_clk_si
  input :bypass_enable_i_l
  input :vdd_h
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
  input :shift_dr_i_r
  input :clock_dr_i_r
  input :hiz_n_i_r
  input :update_dr_i_r
  input :strobe_i_l
  input :lpf_code_i_l, width: 5
  input :burst_length_four_i_l
  input :dram_io_ptr_clk_inv_i_l, width: 2
  input :dram_io_pad_enable_i_l
  input :dram_io_drive_enable_i_l
  input :ctl_data_1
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
  input :shift_dr_i_l
  input :clock_dr_i_l
  input :hiz_n_i_l
  input :update_dr_i_l
  input :rclk
  input :bypass_enable_i_r
  input :bsi

  wire :dq_pad, width: 8
  wire :dqs_pad, width: 2
  wire :async_pad_0
  wire :async_pad_1
  wire :clk_out0
  wire :clk_out1
  wire :dll_s0
  wire :dll_s1
  wire :bs0
  wire :strobe0
  wire :strobe1
  wire :dl_clk_in0
  wire :dl_clk_in1
  wire :pad_clk_s0
  wire :dl_clk_out0
  wire :dl_clk_out1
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
  wire :io_slave_dl0_delay_src
  wire :io_slave_dl0_delayed
  wire :io_slave_dl1_delay_src
  wire :io_slave_dl1_delayed

  instance :ddr_6sig0, BwIoDdr6sigAsync
  port :testmode_l_i_l => [:ddr_6sig0, :testmode_l]
  port :test_mode_i_l => [:ddr_6sig0, :test_mode]
  port [:ddr_6sig0, :serial_out] => :ddr_6sig0_serial_out
  port :async_pad_0 => [:ddr_6sig0, :async_pad_in]
  port [:ddr_6sig0, :async_pad_out] => :async_pad_0_out
  port [:ddr_6sig0, :async_pad_oe] => :async_pad_0_oe
  port [:ddr_6sig0, :async_pad_invalid] => :async_pad_0_invalid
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

  instance :ddr_6sig1, BwIoDdr6sigAsync
  port :testmode_l_i_r => [:ddr_6sig1, :testmode_l]
  port :test_mode_i_r => [:ddr_6sig1, :test_mode]
  port [:ddr_6sig1, :serial_out] => :ddr_6sig1_serial_out
  port :async_pad_1 => [:ddr_6sig1, :async_pad_in]
  port [:ddr_6sig1, :async_pad_out] => :async_pad_1_out
  port [:ddr_6sig1, :async_pad_oe] => :async_pad_1_oe
  port [:ddr_6sig1, :async_pad_invalid] => :async_pad_1_invalid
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
  port [:ddr_6sig1, :bso] => :bso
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
  port [:io_slave_dl1, :so] => :pad_clk_so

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

  behavior do
    dq_pad <= dq_pad_in
    dqs_pad <= dqs_pad_in
    async_pad_0 <= async_pad_0_in
    async_pad_1 <= async_pad_1_in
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
    io_slave_dl0_delayed <= dqs_pad_delayed[0]
    io_slave_dl1_delayed <= dqs_pad_delayed[1]
    serial_out <= cat(ddr_6sig1_serial_out, ddr_6sig0_serial_out)
    io_dram_data_in_hi <= cat(ddr_6sig1_io_dram_data_in_hi, ddr_6sig0_io_dram_data_in_hi)
    afi <= cat(ddr_6sig1_afi, ddr_6sig0_afi)
    dqs_pad_out <= cat(ddr_6sig1_dqs_pad_out, ddr_6sig0_dqs_pad_out)
    dqs_pad_oe <= cat(ddr_6sig1_dqs_pad_oe, ddr_6sig0_dqs_pad_oe)
    dqs_pad_invalid <= cat(ddr_6sig1_dqs_pad_invalid, ddr_6sig0_dqs_pad_invalid)
    dq_pad_out <= cat(ddr_6sig1_dq_pad_out, ddr_6sig0_dq_pad_out)
    dq_pad_oe <= cat(ddr_6sig1_dq_pad_oe, ddr_6sig0_dq_pad_oe)
    dq_pad_invalid <= cat(ddr_6sig1_dq_pad_invalid, ddr_6sig0_dq_pad_invalid)
    io_dram_data_in <= cat(ddr_6sig1_io_dram_data_in, ddr_6sig0_io_dram_data_in)
    dqs_pad_delay_src <= cat(io_slave_dl1_delay_src, io_slave_dl0_delay_src)
  end
end
