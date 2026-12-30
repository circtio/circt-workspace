# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_ddr_dnrcn.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_impctl_ddr_dnrcn.v:22 (fixed configuration)
class BwIoImpctlDdrDnrcn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_ddr_dnrcn"
  end

  input :si
  input :vdd18
  input :cbd, width: 8
  output :so
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :sclk
  input :oe
  output :above
  input :clk
  input :se
  input :global_reset_n

  wire :pad
  wire :vss
  wire :net093
  wire :sclk1
  wire :sclk2
  wire :scan1
  wire :net051
  wire :net056
  wire :net059
  wire :vf
  wire :net062
  wire :abvref
  wire :I304_vrefcode, width: 8
  wire :I304_cbu, width: 8

  instance :I257, BwU1Soff4x
  port [:I257, :q] => :sclk1
  port [:I257, :so] => :net093
  port :clk => [:I257, :ck]
  port :sclk => [:I257, :d]
  port :se => [:I257, :se]
  port :si => [:I257, :sd]

  instance :I260, BwU1Soffr4x
  port [:I260, :q] => :sclk2
  port [:I260, :so] => :scan1
  port :clk => [:I260, :ck]
  port :sclk1 => [:I260, :d]
  port :se => [:I260, :se]
  port :net093 => [:I260, :sd]
  port :global_reset_n => [:I260, :r_l]

  instance :I263, BwU1Soffr4x
  port [:I263, :q] => :above
  port [:I263, :so] => :so
  port :clk => [:I263, :ck]
  port :net062 => [:I263, :d]
  port :se => [:I263, :se]
  port :scan1 => [:I263, :sd]
  port :global_reset_n => [:I263, :r_l]

  instance :I268, BwU1Inv4x
  port [:I268, :z] => :net051
  port :sclk2 => [:I268, :a]

  instance :I269, BwU1Nand24x
  port [:I269, :z] => :net062
  port :net056 => [:I269, :a]
  port :net059 => [:I269, :b]

  instance :I270, BwU1Nand24x
  port [:I270, :z] => :net059
  port :net051 => [:I270, :a]
  port :above => [:I270, :b]

  instance :I271, BwU1Nand24x
  port [:I271, :z] => :net056
  port :abvref => [:I271, :a]
  port :sclk2 => [:I271, :b]

  instance :I304, BwIoDdrPadTxrxZctl
  port [:I304, :out] => :abvref
  port :pad => [:I304, :pad_in]
  port [:I304, :pad_out] => :pad_out
  port [:I304, :pad_oe] => :pad_oe
  port [:I304, :pad_invalid] => :pad_invalid
  port :I304_vrefcode => [:I304, :vrefcode]
  port :vdd18 => [:I304, :vdd_h]
  port :I304_cbu => [:I304, :cbu]
  port :cbd => [:I304, :cbd]
  port :vss => [:I304, :data]
  port :oe => [:I304, :oe]
  port :vss => [:I304, :odt_enable]

  instance :I319, BwIoDdrRptrVddcom
  port :vdd18 => [:I319, :vdd18]
  port [:I319, :vdd_com] => :vf

  behavior do
    pad <= pad_in
    vss <= lit(0, width: 1)
    self.I304_vrefcode <= cat(vf.replicate(4), vss, vss, vss, vss)
    self.I304_cbu <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
  end
end
