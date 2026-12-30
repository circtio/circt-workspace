# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_ddr_uprcn.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_impctl_ddr_uprcn.v:22 (fixed configuration)
class BwIoImpctlDdrUprcn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_ddr_uprcn"
  end

  input :oe
  input :vdd18
  input :si_l
  output :so_l
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :sclk
  input :cbu, width: 8
  output :above
  input :clk
  input :se
  input :global_reset_n

  wire :pad
  wire :vdd
  wire :vss
  wire :net76
  wire :net77
  wire :sclk1
  wire :sclk2
  wire :scan1
  wire :vf
  wire :net55
  wire :net59
  wire :net62
  wire :abvref
  wire :net65
  wire :net68
  wire :I309_vrefcode, width: 8
  wire :I309_cbd, width: 8

  instance :I257, BwU1Soff4x
  port [:I257, :q] => :sclk1
  port [:I257, :so] => :net76
  port :clk => [:I257, :ck]
  port :sclk => [:I257, :d]
  port :se => [:I257, :se]
  port :net55 => [:I257, :sd]

  instance :I260, BwU1Soffr4x
  port [:I260, :q] => :sclk2
  port [:I260, :so] => :scan1
  port :clk => [:I260, :ck]
  port :sclk1 => [:I260, :d]
  port :se => [:I260, :se]
  port :net76 => [:I260, :sd]
  port :global_reset_n => [:I260, :r_l]

  instance :I263, BwU1Soffr4x
  port [:I263, :q] => :above
  port [:I263, :so] => :net77
  port :clk => [:I263, :ck]
  port :net62 => [:I263, :d]
  port :se => [:I263, :se]
  port :scan1 => [:I263, :sd]
  port :global_reset_n => [:I263, :r_l]

  instance :I268, BwU1Inv4x
  port [:I268, :z] => :net59
  port :sclk2 => [:I268, :a]

  instance :I269, BwU1Nand24x
  port [:I269, :z] => :net62
  port :net68 => [:I269, :a]
  port :net65 => [:I269, :b]

  instance :I270, BwU1Nand24x
  port [:I270, :z] => :net65
  port :net59 => [:I270, :a]
  port :above => [:I270, :b]

  instance :I271, BwU1Nand24x
  port [:I271, :z] => :net68
  port :abvref => [:I271, :a]
  port :sclk2 => [:I271, :b]

  instance :I304, BwU1Inv4x
  port [:I304, :z] => :net55
  port :si_l => [:I304, :a]

  instance :I305, BwU1Inv4x
  port [:I305, :z] => :so_l
  port :net77 => [:I305, :a]

  instance :I309, BwIoDdrPadTxrxZctl
  port [:I309, :out] => :abvref
  port :pad => [:I309, :pad_in]
  port [:I309, :pad_out] => :pad_out
  port [:I309, :pad_oe] => :pad_oe
  port [:I309, :pad_invalid] => :pad_invalid
  port :I309_vrefcode => [:I309, :vrefcode]
  port :vdd18 => [:I309, :vdd_h]
  port :cbu => [:I309, :cbu]
  port :I309_cbd => [:I309, :cbd]
  port :vdd => [:I309, :data]
  port :oe => [:I309, :oe]
  port :vss => [:I309, :odt_enable]

  instance :I319, BwIoDdrRptrVddcom
  port :vdd18 => [:I319, :vdd18]
  port [:I319, :vdd_com] => :vf

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I309_vrefcode <= cat(vf.replicate(4), vss, vss, vss, vss)
    self.I309_cbd <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
  end
end
