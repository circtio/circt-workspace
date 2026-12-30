# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_dq_pad.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_dq_pad.v:22 (fixed configuration)
class DramDqPad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_dq_pad"
  end

  output :serial_out
  output :io_dram_data_in_hi
  output :io_dram_data_in
  output :dq_pad_clk_so
  output :bso
  output :afi
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :vrefcode, width: 8
  input :vdd_h
  input :update_dr
  input :testmode_l
  input :test_mode
  input :shift_dr
  input :serial_in
  input :rst_l
  input :arst_l
  input :ps_select
  input :pad_pos_cnt, width: 2
  input :pad_neg_cnt, width: 2
  input :out_type
  input :mode_ctrl
  input :hiz_n
  input :dram_io_ptr_clk_inv, width: 2
  input :dram_io_pad_enable
  input :dram_io_drive_enable
  input :dqs_read
  input :dq_pad_clk_si
  input :dq_pad_clk_se
  input :data_pos
  input :data_neg
  input :clock_dr
  input :clk
  input :cbu, width: 8
  input :cbd, width: 8
  input :bypass_in
  input :bypass_enable
  input :burst_length_four
  input :bsi
  input :afo

  wire :pad
  wire :oe
  wire :to_core
  wire :to_pad
  wire :dq_edgelogic_dram_io_ptr_clk_inv
  wire :sstl_dq_pad_odt_enable_mask

  instance :dq_edgelogic, DramDqEdgelogic
  port [:dq_edgelogic, :io_dram_data_in_hi] => :io_dram_data_in_hi
  port [:dq_edgelogic, :io_dram_data_in] => :io_dram_data_in
  port [:dq_edgelogic, :dq_pad_clk_so] => :dq_pad_clk_so
  port [:dq_edgelogic, :to_pad] => :to_pad
  port [:dq_edgelogic, :oe] => :oe
  port [:dq_edgelogic, :afi] => :afi
  port :clk => [:dq_edgelogic, :clk]
  port :rst_l => [:dq_edgelogic, :rst_l]
  port :arst_l => [:dq_edgelogic, :arst_l]
  port :dq_pad_clk_se => [:dq_edgelogic, :dq_pad_clk_se]
  port :dq_pad_clk_si => [:dq_edgelogic, :dq_pad_clk_si]
  port :dqs_read => [:dq_edgelogic, :dqs_read]
  port :data_pos => [:dq_edgelogic, :data_pos]
  port :data_neg => [:dq_edgelogic, :data_neg]
  port :pad_pos_cnt => [:dq_edgelogic, :pad_pos_cnt]
  port :pad_neg_cnt => [:dq_edgelogic, :pad_neg_cnt]
  port :dram_io_drive_enable => [:dq_edgelogic, :dram_io_drive_enable]
  port :dram_io_pad_enable => [:dq_edgelogic, :dram_io_pad_enable]
  port :dq_edgelogic_dram_io_ptr_clk_inv => [:dq_edgelogic, :dram_io_ptr_clk_inv]
  port :burst_length_four => [:dq_edgelogic, :burst_length_four]
  port :to_core => [:dq_edgelogic, :to_core]
  port :testmode_l => [:dq_edgelogic, :testmode_l]
  port :test_mode => [:dq_edgelogic, :test_mode]
  port :out_type => [:dq_edgelogic, :tp_out_type]
  port :afo => [:dq_edgelogic, :afo]

  instance :sstl_dq_pad, DramSstlDqPad
  port [:sstl_dq_pad, :bso] => :bso
  port [:sstl_dq_pad, :to_core] => :to_core
  port [:sstl_dq_pad, :serial_out] => :serial_out
  port :pad => [:sstl_dq_pad, :pad_in]
  port [:sstl_dq_pad, :pad_out] => :pad_out
  port [:sstl_dq_pad, :pad_oe] => :pad_oe
  port [:sstl_dq_pad, :pad_invalid] => :pad_invalid
  port :test_mode => [:sstl_dq_pad, :test_mode]
  port :dq_pad_clk_se => [:sstl_dq_pad, :se]
  port :vrefcode => [:sstl_dq_pad, :vrefcode]
  port :bsi => [:sstl_dq_pad, :bsi]
  port :cbd => [:sstl_dq_pad, :cbd]
  port :cbu => [:sstl_dq_pad, :cbu]
  port :clock_dr => [:sstl_dq_pad, :clock_dr]
  port :to_pad => [:sstl_dq_pad, :data_in]
  port :hiz_n => [:sstl_dq_pad, :hiz_n]
  port :mode_ctrl => [:sstl_dq_pad, :mode_ctrl]
  port :oe => [:sstl_dq_pad, :oe]
  port :shift_dr => [:sstl_dq_pad, :shift_dr]
  port :update_dr => [:sstl_dq_pad, :update_dr]
  port :vdd_h => [:sstl_dq_pad, :vdd_h]
  port :sstl_dq_pad_odt_enable_mask => [:sstl_dq_pad, :odt_enable_mask]
  port :bypass_in => [:sstl_dq_pad, :bypass_in]
  port :serial_in => [:sstl_dq_pad, :serial_in]
  port :bypass_enable => [:sstl_dq_pad, :bypass_enable]
  port :ps_select => [:sstl_dq_pad, :ps_select]
  port :clk => [:sstl_dq_pad, :clk]
  port :out_type => [:sstl_dq_pad, :out_type]

  behavior do
    pad <= pad_in
    dq_edgelogic_dram_io_ptr_clk_inv <= dram_io_ptr_clk_inv[1]
    sstl_dq_pad_odt_enable_mask <= dram_io_ptr_clk_inv[0]
  end
end
