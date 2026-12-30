# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_cmos2_pad_up.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_cmos2_pad_up.v:29 (fixed configuration)
class BwIoCmos2PadUp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_cmos2_pad_up"
  end

  input :oe
  input :data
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
  wire :rcvr_data
  wire :por
  wire :pad_up
  wire :net58
  wire :net59
  wire :pad_dn_l
  wire :I3_cbu, width: 8
  wire :I3_cbd, width: 8

  instance :I2, BwIoCmosEdgelogic
  port [:I2, :to_core] => :to_core
  port [:I2, :por] => :por
  port [:I2, :pad_up] => :pad_up
  port [:I2, :bsr_up] => :net58
  port [:I2, :pad_dn_l] => :pad_dn_l
  port [:I2, :bsr_dn_l] => :net59
  port :data => [:I2, :data]
  port :oe => [:I2, :oe]
  port :vss => [:I2, :bsr_mode]
  port :por_l => [:I2, :por_l]
  port :vss => [:I2, :bsr_data_to_core]
  port :vss => [:I2, :se]
  port :rcvr_data => [:I2, :rcvr_data]

  instance :I3, BwIoHstlDrv
  port [:I3, :pad_out] => :pad_out
  port [:I3, :pad_oe] => :pad_oe
  port [:I3, :pad_invalid] => :pad_invalid
  port :vss => [:I3, :sel_data_n]
  port :pad_up => [:I3, :pad_up]
  port :pad_dn_l => [:I3, :pad_dn_l]
  port :por => [:I3, :por]
  port :vss => [:I3, :bsr_up]
  port :vss => [:I3, :bsr_dn_l]
  port :I3_cbu => [:I3, :cbu]
  port :I3_cbd => [:I3, :cbd]
  port :vddo => [:I3, :vddo]

  instance :I41, BwIoSchmitt
  port [:I41, :out] => :rcvr_data
  port :pad => [:I41, :_in]
  port :vddo => [:I41, :vddo]

  instance :I18, BwIoCmos2TermUp
  port :vddo => [:I18, :vddo]
  port :pad => [:I18, :out]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I3_cbu <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
    self.I3_cbd <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
  end
end
