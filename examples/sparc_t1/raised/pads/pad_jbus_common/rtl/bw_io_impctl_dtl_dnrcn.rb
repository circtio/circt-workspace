# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_dtl_dnrcn.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_impctl_dtl_dnrcn.v:22 (fixed configuration)
class BwIoImpctlDtlDnrcn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_dtl_dnrcn"
  end

  output :above
  input :global_reset_n
  input :cbd, width: 8
  input :sclk
  input :se
  input :vddo
  input :si_l
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :clk
  output :so_l

  wire :pad
  wire :vdd
  wire :vss
  wire :net102
  wire :net103
  wire :net104
  wire :net105
  wire :net106
  wire :net71
  wire :net73
  wire :net111
  wire :sclk1
  wire :sclk2
  wire :net115
  wire :srcv
  wire :bsr_dn_l
  wire :si
  wire :scan1
  wire :net95
  wire :bsr_dn25_l
  wire :net064
  wire :bsr_up
  wire :net56
  wire :net57
  wire :abvref
  wire :net65
  wire :net68
  wire :net101
  wire :I227_cbu, width: 8

  instance :I227, BwIoDtlDrvZctl
  port [:I227, :pad_out] => :pad_out
  port [:I227, :pad_oe] => :pad_oe
  port [:I227, :pad_invalid] => :pad_invalid
  port :I227_cbu => [:I227, :cbu]
  port :cbd => [:I227, :cbd]
  port :vss => [:I227, :sel_data_n]
  port :net111 => [:I227, :pad_up]
  port :net101 => [:I227, :pad_dn_l]
  port :net102 => [:I227, :pad_dn25_l]
  port :net115 => [:I227, :por]
  port :bsr_up => [:I227, :bsr_up]
  port :bsr_dn_l => [:I227, :bsr_dn_l]
  port :bsr_dn25_l => [:I227, :bsr_dn25_l]
  port :vddo => [:I227, :vddo]

  instance :I1, BwIoDtlhstlRcv
  port [:I1, :out] => :abvref
  port [:I1, :so] => :srcv
  port :net95 => [:I1, :pad]
  port :net064 => [:I1, :sun_ref]
  port :clk => [:I1, :clk]
  port :net103 => [:I1, :pad_clk_en_l]
  port :net104 => [:I1, :cmsi_clk_en_l]
  port :net105 => [:I1, :cmsi_l]
  port :net106 => [:I1, :se_buf]
  port :vddo => [:I1, :vddo]

  instance :I257, BwU1Soff4x
  port [:I257, :q] => :sclk1
  port [:I257, :so] => :net56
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
  port :net56 => [:I260, :sd]
  port :global_reset_n => [:I260, :r_l]

  instance :I263, BwU1Soffr4x
  port [:I263, :q] => :above
  port [:I263, :so] => :net57
  port :clk => [:I263, :ck]
  port :net71 => [:I263, :d]
  port :se => [:I263, :se]
  port :scan1 => [:I263, :sd]
  port :global_reset_n => [:I263, :r_l]

  instance :I268, BwU1Inv4x
  port [:I268, :z] => :net73
  port :sclk2 => [:I268, :a]

  instance :I269, BwU1Nand24x
  port [:I269, :z] => :net71
  port :net65 => [:I269, :a]
  port :net68 => [:I269, :b]

  instance :I270, BwU1Nand24x
  port [:I270, :z] => :net68
  port :net73 => [:I270, :a]
  port :above => [:I270, :b]

  instance :I271, BwU1Nand24x
  port [:I271, :z] => :net65
  port :abvref => [:I271, :a]
  port :sclk2 => [:I271, :b]

  instance :I304, BwU1Inv4x
  port [:I304, :z] => :si
  port :si_l => [:I304, :a]

  instance :I305, BwU1Inv4x
  port [:I305, :z] => :so_l
  port :net57 => [:I305, :a]

  instance :I306, BwIoDtlEdgelogic
  port [:I306, :pad_up] => :net111
  port [:I306, :pad_dn_l] => :net101
  port [:I306, :pad_dn25_l] => :net102
  port [:I306, :pad_clk_en_l] => :net103
  port [:I306, :cmsi_clk_en_l] => :net104
  port [:I306, :cmsi_l] => :net105
  port [:I306, :se_buf] => :net106
  port [:I306, :bsr_up] => :bsr_up
  port [:I306, :bsr_dn_l] => :bsr_dn_l
  port [:I306, :bsr_dn25_l] => :bsr_dn25_l
  port [:I306, :por] => :net115
  port :vss => [:I306, :data]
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
  port [:I310, :torcvr] => :net95
  port :pad => [:I310, :topad]
  port :vddo => [:I310, :vddo]

  instance :I313, BwIoDtlVref
  port [:I313, :vref_impctl] => :net064
  port :vddo => [:I313, :vddo]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I227_cbu <= cat(vss, vss, vss, vss, vss, vss, vss, vss)
  end
end
