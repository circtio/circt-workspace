# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_sstl_dq_pad.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_sstl_dq_pad.v:22 (fixed configuration)
class DramSstlDqPad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_sstl_dq_pad"
  end

  output :bso
  output :to_core
  output :serial_out
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :test_mode
  input :se
  input :vrefcode, width: 8
  input :bsi
  input :cbd, width: 8
  input :cbu, width: 8
  input :clock_dr
  input :data_in
  input :hiz_n
  input :mode_ctrl
  input :oe
  input :shift_dr
  input :update_dr
  input :vdd_h
  input :odt_enable_mask
  input :bypass_in
  input :serial_in
  input :bypass_enable
  input :ps_select
  input :clk
  input :out_type

  wire :pad
  wire :bscan_oe
  wire :data_out
  wire :odt_enable
  wire :rx_out

  instance :bw_io_ddr_pad_txrx, BwIoDdrPadTxrx
  port [:bw_io_ddr_pad_txrx, :out] => :rx_out
  port :pad => [:bw_io_ddr_pad_txrx, :pad_in]
  port [:bw_io_ddr_pad_txrx, :pad_out] => :pad_out
  port [:bw_io_ddr_pad_txrx, :pad_oe] => :pad_oe
  port [:bw_io_ddr_pad_txrx, :pad_invalid] => :pad_invalid
  port :vrefcode => [:bw_io_ddr_pad_txrx, :vrefcode]
  port :vdd_h => [:bw_io_ddr_pad_txrx, :vdd_h]
  port :cbu => [:bw_io_ddr_pad_txrx, :cbu]
  port :cbd => [:bw_io_ddr_pad_txrx, :cbd]
  port :data_out => [:bw_io_ddr_pad_txrx, :data]
  port :bscan_oe => [:bw_io_ddr_pad_txrx, :oe]
  port :odt_enable => [:bw_io_ddr_pad_txrx, :odt_enable]

  instance :bw_io_sstl_dq_bscan, BwIoSstlDqBscan
  port :update_dr => [:bw_io_sstl_dq_bscan, :update_dr]
  port [:bw_io_sstl_dq_bscan, :data_out] => :data_out
  port :out_type => [:bw_io_sstl_dq_bscan, :out_type]
  port [:bw_io_sstl_dq_bscan, :serial_out] => :serial_out
  port [:bw_io_sstl_dq_bscan, :bso] => :bso
  port [:bw_io_sstl_dq_bscan, :odt_enable] => :odt_enable
  port [:bw_io_sstl_dq_bscan, :oe] => :bscan_oe
  port :clk => [:bw_io_sstl_dq_bscan, :clk]
  port :shift_dr => [:bw_io_sstl_dq_bscan, :shift_dr]
  port :bypass_in => [:bw_io_sstl_dq_bscan, :bypass_in]
  port :serial_in => [:bw_io_sstl_dq_bscan, :serial_in]
  port :bypass_enable => [:bw_io_sstl_dq_bscan, :bypass_enable]
  port :data_in => [:bw_io_sstl_dq_bscan, :data_in]
  port :ps_select => [:bw_io_sstl_dq_bscan, :ps_select]
  port :rx_out => [:bw_io_sstl_dq_bscan, :rcv_in]
  port :oe => [:bw_io_sstl_dq_bscan, :drv_oe]
  port :odt_enable_mask => [:bw_io_sstl_dq_bscan, :odt_enable_mask]
  port :se => [:bw_io_sstl_dq_bscan, :se]
  port :test_mode => [:bw_io_sstl_dq_bscan, :test_mode]
  port [:bw_io_sstl_dq_bscan, :to_core] => :to_core
  port :hiz_n => [:bw_io_sstl_dq_bscan, :hiz_l]
  port :clock_dr => [:bw_io_sstl_dq_bscan, :clock_dr]
  port :bsi => [:bw_io_sstl_dq_bscan, :bsi]
  port :mode_ctrl => [:bw_io_sstl_dq_bscan, :mode_ctrl]

  behavior do
    pad <= pad_in
  end
end
