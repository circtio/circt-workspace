# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_dtl_uprcn.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_impctl_dtl_uprcn.v:22 (fixed configuration)
class BwIoImpctlDtlUprcn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_dtl_uprcn"
  end

  input :si_l
  output :so_l
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :sclk
  input :vddo
  input :cbu, width: 8
  output :above
  input :clk
  input :se
  input :global_reset_n

  wire :pad
  wire :vdd
  wire :vss
  wire :net093
  wire :net0103
  wire :sclk1
  wire :sclk2
  wire :srcv
  wire :net0153
  wire :bsr_dn_l
  wire :si
  wire :scan1
  wire :net0130
  wire :net0135
  wire :net0139
  wire :net051
  wire :net056
  wire :net059
  wire :net062
  wire :bsr_dn25_l
  wire :net067
  wire :bsr_up
  wire :net073
  wire :net0125
  wire :net0126
  wire :net0127
  wire :net0129
  wire :abvref
  wire :I227_cbd, width: 8

  instance :I227, BwIoDtlDrvZctl
  port [:I227, :pad_out] => :pad_out
  port [:I227, :pad_oe] => :pad_oe
  port [:I227, :pad_invalid] => :pad_invalid
  port :cbu => [:I227, :cbu]
  port :I227_cbd => [:I227, :cbd]
  port :vss => [:I227, :sel_data_n]
  port :net0135 => [:I227, :pad_up]
  port :net0125 => [:I227, :pad_dn_l]
  port :net0126 => [:I227, :pad_dn25_l]
  port :net0139 => [:I227, :por]
  port :bsr_up => [:I227, :bsr_up]
  port :bsr_dn_l => [:I227, :bsr_dn_l]
  port :bsr_dn25_l => [:I227, :bsr_dn25_l]
  port :vddo => [:I227, :vddo]

  instance :I1, BwIoDtlhstlRcv
  port [:I1, :out] => :abvref
  port [:I1, :so] => :srcv
  port :net0103 => [:I1, :pad]
  port :net067 => [:I1, :sun_ref]
  port :clk => [:I1, :clk]
  port :net0127 => [:I1, :pad_clk_en_l]
  port :net0153 => [:I1, :cmsi_clk_en_l]
  port :net0129 => [:I1, :cmsi_l]
  port :net0130 => [:I1, :se_buf]
  port :vddo => [:I1, :vddo]

  instance :I257, BwU1Soff4x
  port [:I257, :q] => :sclk1
  port [:I257, :so] => :net093
  port :clk => [:I257, :ck]
  port :sclk => [:I257, :d]
  port :se => [:I257, :se]
  port :srcv => [:I257, :sd]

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
  port [:I263, :so] => :net073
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

  instance :I304, BwU1Inv4x
  port [:I304, :z] => :si
  port :si_l => [:I304, :a]

  instance :I305, BwU1Inv4x
  port [:I305, :z] => :so_l
  port :net073 => [:I305, :a]

  instance :I306, BwIoDtlEdgelogic
  port [:I306, :pad_up] => :net0135
  port [:I306, :pad_dn_l] => :net0125
  port [:I306, :pad_dn25_l] => :net0126
  port [:I306, :pad_clk_en_l] => :net0127
  port [:I306, :cmsi_clk_en_l] => :net0153
  port [:I306, :cmsi_l] => :net0129
  port [:I306, :se_buf] => :net0130
  port [:I306, :bsr_up] => :bsr_up
  port [:I306, :bsr_dn_l] => :bsr_dn_l
  port [:I306, :bsr_dn25_l] => :bsr_dn25_l
  port [:I306, :por] => :net0139
  port :vdd => [:I306, :data]
  port :vdd => [:I306, :oe]
  port :si => [:I306, :si]
  port :vdd => [:I306, :reset_l]
  port :vss => [:I306, :sel_bypass]
  port :clk => [:I306, :clk]
  port :vss => [:I306, :bsr_mode]
  port :vss => [:I306, :up_open]
  port :vss => [:I306, :down_25]
  port :vdd => [:I306, :por_l]
  port :se => [:I306, :se]
  port :vss => [:I306, :bsr_data_to_core]

  instance :I310, BwIoIcFilter
  port [:I310, :torcvr] => :net0103
  port :pad => [:I310, :topad]
  port :vddo => [:I310, :vddo]

  instance :I313, BwIoDtlVref
  port [:I313, :vref_impctl] => :net067
  port :vddo => [:I313, :vddo]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I227_cbd <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
  end
end
