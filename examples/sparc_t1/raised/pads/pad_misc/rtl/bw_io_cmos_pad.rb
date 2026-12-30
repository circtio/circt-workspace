# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_cmos_pad.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_cmos_pad.v:30 (fixed configuration)
class BwIoCmosPad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_cmos_pad"
  end

  input :oe
  input :bsr_si
  input :rst_io_l
  input :se
  input :rst_val_up
  input :data
  input :mode_ctl
  input :clock_dr
  input :update_dr
  input :rst_val_dn
  input :hiz_l
  input :shift_dr
  output :bso
  output :to_core
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :por_l
  input :vddo

  wire :pad
  wire :vdd
  wire :vss
  wire :q_up_pad
  wire :net84
  wire :rcvr_data
  wire :bsr_dn_l
  wire :q_dn_pad_l
  wire :por
  wire :bsr_data_to_core
  wire :sel_data_n
  wire :pad_up
  wire :bsr_up
  wire :pad_dn_l
  wire :I3_cbu, width: 8
  wire :I3_cbd, width: 8

  instance :I2, BwIoCmosEdgelogic
  port [:I2, :to_core] => :to_core
  port [:I2, :por] => :por
  port [:I2, :pad_up] => :pad_up
  port [:I2, :bsr_up] => :q_up_pad
  port [:I2, :pad_dn_l] => :pad_dn_l
  port [:I2, :bsr_dn_l] => :q_dn_pad_l
  port :data => [:I2, :data]
  port :oe => [:I2, :oe]
  port :mode_ctl => [:I2, :bsr_mode]
  port :por_l => [:I2, :por_l]
  port :bsr_data_to_core => [:I2, :bsr_data_to_core]
  port :se => [:I2, :se]
  port :rcvr_data => [:I2, :rcvr_data]

  instance :I3, BwIoHstlDrv
  port [:I3, :pad_out] => :pad_out
  port [:I3, :pad_oe] => :pad_oe
  port [:I3, :pad_invalid] => :pad_invalid
  port :sel_data_n => [:I3, :sel_data_n]
  port :pad_up => [:I3, :pad_up]
  port :pad_dn_l => [:I3, :pad_dn_l]
  port :por => [:I3, :por]
  port :bsr_up => [:I3, :bsr_up]
  port :bsr_dn_l => [:I3, :bsr_dn_l]
  port :I3_cbu => [:I3, :cbu]
  port :I3_cbd => [:I3, :cbd]
  port :vddo => [:I3, :vddo]

  instance :bscan, BwIoDtlBscan
  port [:bscan, :q_dn_mux_l] => :bsr_dn_l
  port :rst_val_up => [:bscan, :rst_val_up]
  port :mode_ctl => [:bscan, :mode_ctl]
  port [:bscan, :bsr_so] => :bso
  port :bsr_si => [:bscan, :bsr_si]
  port :se => [:bscan, :se]
  port :vdd => [:bscan, :q25_dn_pad_l]
  port :q_up_pad => [:bscan, :q_up_pad]
  port :update_dr => [:bscan, :update_dr]
  port :vss => [:bscan, :out_type]
  port [:bscan, :q25_dn_mux_l] => :net84
  port [:bscan, :bsr_data_to_core] => :bsr_data_to_core
  port :rcvr_data => [:bscan, :rcvr_data_to_bsr]
  port :shift_dr => [:bscan, :shift_dr]
  port :vdd => [:bscan, :up_open]
  port :vss => [:bscan, :ps_select]
  port :q_dn_pad_l => [:bscan, :q_dn_pad_l]
  port [:bscan, :sel_data_n] => :sel_data_n
  port :vss => [:bscan, :bypass_enable]
  port [:bscan, :q_up_mux] => :bsr_up
  port :vss => [:bscan, :down_25]
  port :rst_val_dn => [:bscan, :rst_val_dn]
  port :vss => [:bscan, :clk]
  port :vss => [:bscan, :serial_in]
  port :hiz_l => [:bscan, :hiz_l]
  port :rst_io_l => [:bscan, :rst_io_l]
  port :clock_dr => [:bscan, :clock_dr]
  port :vss => [:bscan, :bypass_in]

  instance :I41, BwIoSchmitt
  port [:I41, :out] => :rcvr_data
  port :pad => [:I41, :_in]
  port :vddo => [:I41, :vddo]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I3_cbu <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
    self.I3_cbd <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
  end
end
