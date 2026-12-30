# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_mclk_pad.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_mclk_pad.v:22 (fixed configuration)
class DramMclkPad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_mclk_pad"
  end

  output :to_core
  output :bso
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :vrefcode, width: 8
  input :vdd_h
  input :update_dr
  input :shift_dr
  input :oe
  input :odt_enable_mask
  input :mode_ctrl
  input :hiz_n
  input :data_in
  input :clock_dr
  input :cbu, width: 8
  input :cbd, width: 8
  input :bsi

  wire :pad
  wire :bscan_oe
  wire :data_out
  wire :odt_enable
  wire :rx_out

  instance :bw_io_ddr_mclk_txrx, BwIoDdrMclkTxrx
  port [:bw_io_ddr_mclk_txrx, :out] => :rx_out
  port :pad => [:bw_io_ddr_mclk_txrx, :pad_in]
  port [:bw_io_ddr_mclk_txrx, :pad_out] => :pad_out
  port [:bw_io_ddr_mclk_txrx, :pad_oe] => :pad_oe
  port [:bw_io_ddr_mclk_txrx, :pad_invalid] => :pad_invalid
  port :vrefcode => [:bw_io_ddr_mclk_txrx, :vrefcode]
  port :vdd_h => [:bw_io_ddr_mclk_txrx, :vdd_h]
  port :cbu => [:bw_io_ddr_mclk_txrx, :cbu]
  port :cbd => [:bw_io_ddr_mclk_txrx, :cbd]
  port :data_out => [:bw_io_ddr_mclk_txrx, :data]
  port :bscan_oe => [:bw_io_ddr_mclk_txrx, :oe]
  port :odt_enable => [:bw_io_ddr_mclk_txrx, :odt_enable]

  instance :bw_io_sstl_bscan, BwIoSstlBscan
  port :hiz_n => [:bw_io_sstl_bscan, :hiz_l]
  port [:bw_io_sstl_bscan, :odt_enable] => :odt_enable
  port :odt_enable_mask => [:bw_io_sstl_bscan, :odt_enable_mask]
  port [:bw_io_sstl_bscan, :to_core] => :to_core
  port :oe => [:bw_io_sstl_bscan, :drv_oe]
  port :rx_out => [:bw_io_sstl_bscan, :rcv_in]
  port [:bw_io_sstl_bscan, :data_out] => :data_out
  port [:bw_io_sstl_bscan, :bso] => :bso
  port [:bw_io_sstl_bscan, :oe] => :bscan_oe
  port :data_in => [:bw_io_sstl_bscan, :data_in]
  port :mode_ctrl => [:bw_io_sstl_bscan, :mode_ctrl]
  port :bsi => [:bw_io_sstl_bscan, :bsi]
  port :clock_dr => [:bw_io_sstl_bscan, :clock_dr]
  port :update_dr => [:bw_io_sstl_bscan, :update_dr]
  port :shift_dr => [:bw_io_sstl_bscan, :shift_dr]

  behavior do
    pad <= pad_in
  end
end
