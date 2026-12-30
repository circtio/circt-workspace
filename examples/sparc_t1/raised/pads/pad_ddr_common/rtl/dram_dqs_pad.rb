# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_dqs_pad.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_dqs_pad.v:22 (fixed configuration)
class DramDqsPad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_dqs_pad"
  end

  output :dqs_pad_clk_so
  output :clk_sel
  output :bso
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :vrefcode, width: 8
  input :vdd_h
  input :update_dr
  input :testmode_l
  input :shift_dr
  input :odt_enable_mask
  input :mode_ctrl
  input :hiz_n
  input :dram_io_drive_enable
  input :dram_io_drive_data
  input :dram_io_channel_disabled
  input :dqs_pad_clk_si
  input :dqs_pad_clk_se
  input :clock_dr
  input :clk
  input :cbu, width: 8
  input :cbd, width: 8
  input :bsi

  wire :pad
  wire :oe
  wire :to_core
  wire :to_pad

  instance :dqs_edgelogic, DramDqsEdgelogic
  port [:dqs_edgelogic, :clk_sel] => :clk_sel
  port [:dqs_edgelogic, :dqs_pad_clk_so] => :dqs_pad_clk_so
  port [:dqs_edgelogic, :to_pad] => :to_pad
  port [:dqs_edgelogic, :oe] => :oe
  port :clk => [:dqs_edgelogic, :clk]
  port :dqs_pad_clk_se => [:dqs_edgelogic, :dqs_pad_clk_se]
  port :dqs_pad_clk_si => [:dqs_edgelogic, :dqs_pad_clk_si]
  port :dram_io_drive_enable => [:dqs_edgelogic, :dram_io_drive_enable]
  port :dram_io_drive_data => [:dqs_edgelogic, :dram_io_drive_data]
  port :dram_io_channel_disabled => [:dqs_edgelogic, :dram_io_channel_disabled]
  port :to_core => [:dqs_edgelogic, :to_core]
  port :testmode_l => [:dqs_edgelogic, :testmode_l]

  instance :sstl_pad, DramSstlPad
  port [:sstl_pad, :to_core] => :to_core
  port [:sstl_pad, :bso] => :bso
  port :pad => [:sstl_pad, :pad_in]
  port [:sstl_pad, :pad_out] => :pad_out
  port [:sstl_pad, :pad_oe] => :pad_oe
  port [:sstl_pad, :pad_invalid] => :pad_invalid
  port :vrefcode => [:sstl_pad, :vrefcode]
  port :vdd_h => [:sstl_pad, :vdd_h]
  port :update_dr => [:sstl_pad, :update_dr]
  port :shift_dr => [:sstl_pad, :shift_dr]
  port :oe => [:sstl_pad, :oe]
  port :odt_enable_mask => [:sstl_pad, :odt_enable_mask]
  port :mode_ctrl => [:sstl_pad, :mode_ctrl]
  port :hiz_n => [:sstl_pad, :hiz_n]
  port :to_pad => [:sstl_pad, :data_in]
  port :clock_dr => [:sstl_pad, :clock_dr]
  port :cbu => [:sstl_pad, :cbu]
  port :cbd => [:sstl_pad, :cbd]
  port :bsi => [:sstl_pad, :bsi]

  behavior do
    pad <= pad_in
  end
end
