# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_dqs_edgelogic.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_dqs_edgelogic.v:21 (fixed configuration)
class DramDqsEdgelogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_dqs_edgelogic"
  end

  output :clk_sel
  output :dqs_pad_clk_so
  output :to_pad
  output :oe
  input :clk
  input :dqs_pad_clk_se
  input :dqs_pad_clk_si
  input :dram_io_drive_enable
  input :dram_io_drive_data
  input :dram_io_channel_disabled
  input :to_core
  input :testmode_l

  wire :tclk
  wire :enable_q
  wire :dqs_pad_clk_si1
  wire :ch_disabled
  wire :dqs_pad_clk_si2
  wire :drive_dqs_q

  instance :flop_enable, DffS0, SIZE: 1
  port :dram_io_drive_enable => [:flop_enable, :din]
  port :clk => [:flop_enable, :clk]
  port [:flop_enable, :q] => :enable_q
  port :dqs_pad_clk_se => [:flop_enable, :se]
  port :dqs_pad_clk_si => [:flop_enable, :si]
  port [:flop_enable, :so] => :dqs_pad_clk_si1

  instance :flop_ch_enable, DffS0, SIZE: 1
  port :dram_io_channel_disabled => [:flop_ch_enable, :din]
  port :clk => [:flop_ch_enable, :clk]
  port [:flop_ch_enable, :q] => :ch_disabled
  port :dqs_pad_clk_se => [:flop_ch_enable, :se]
  port :dqs_pad_clk_si1 => [:flop_ch_enable, :si]
  port [:flop_ch_enable, :so] => :dqs_pad_clk_si2

  instance :flop_drive_dqs, DffS0, SIZE: 1
  port :dram_io_drive_data => [:flop_drive_dqs, :din]
  port :tclk => [:flop_drive_dqs, :clk]
  port [:flop_drive_dqs, :q] => :drive_dqs_q
  port :dqs_pad_clk_se => [:flop_drive_dqs, :se]
  port :dqs_pad_clk_si2 => [:flop_drive_dqs, :si]
  port [:flop_drive_dqs, :so] => :dqs_pad_clk_so

  behavior do
    tclk <= mux(testmode_l, (~clk), clk)
    clk_sel <= mux((enable_q | (~testmode_l)), clk, to_core)
    oe <= enable_q
    to_pad <= ((clk & drive_dqs_q) & (~ch_disabled))
  end
end
