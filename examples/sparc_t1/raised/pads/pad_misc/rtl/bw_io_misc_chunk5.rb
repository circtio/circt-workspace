# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_misc_chunk5.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_misc_chunk5.v:22 (fixed configuration)
class BwIoMiscChunk5 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_misc_chunk5"
  end

  input :clk
  input :sel_bypass
  input :spare_misc_pad_in, width: 2
  output :spare_misc_pad_out, width: 2
  output :spare_misc_pad_oe, width: 2
  output :spare_misc_pad_invalid, width: 2
  input :spare_misc_paddata, width: 2
  input :obsel, width: 2
  input :io_tdo_en
  input :ckd
  input :vref
  input :vddo
  input :io_tdo
  input :rst_val_up
  output :io_tdi
  input :mode_ctl
  input :rst_val_dn
  output :io_trst_l
  input :bsi
  output :io_tck
  input :clock_dr
  input :tck_in
  output :tck_out
  output :tck_oe
  output :tck_invalid
  input :shift_dr
  input :trst_l_in
  output :trst_l_out
  output :trst_l_oe
  output :trst_l_invalid
  input :hiz_l
  input :tdi_in
  output :tdi_out
  output :tdi_oe
  output :tdi_invalid
  input :update_dr
  input :rst_io_l
  input :por_l
  input :tdo_in
  output :tdo_out
  output :tdo_oe
  output :tdo_invalid
  input :se
  input :si
  input :reset_l
  output :so
  output :bso
  input :spare_misc_padoe, width: 2
  output :spare_misc_pad_to_core, width: 2

  wire :spare_misc_pad, width: 2
  wire :tck
  wire :trst_l
  wire :tdi
  wire :tdo
  wire :vss
  wire :bscan_spare1_spare2
  wire :net133
  wire :bscan_spare2_spare1
  wire :net084
  wire :spare_misc_pad_2_pad_oe
  wire :spare_misc_pad_2_pad_data
  wire :spare_misc_pad_2_pad_to_core
  wire :spare_misc_pad_2_pad_pad_in
  wire :spare_misc_pad_2_pad_pad_out
  wire :spare_misc_pad_2_pad_pad_oe
  wire :spare_misc_pad_2_pad_pad_invalid
  wire :spare_misc_pad_1_pad_oe
  wire :spare_misc_pad_1_pad_data
  wire :spare_misc_pad_1_pad_to_core
  wire :spare_misc_pad_1_pad_pad_in
  wire :spare_misc_pad_1_pad_pad_out
  wire :spare_misc_pad_1_pad_pad_oe
  wire :spare_misc_pad_1_pad_pad_invalid

  instance :tdo_pad, BwIoCmos2Pad
  port :io_tdo_en => [:tdo_pad, :oe]
  port :io_tdo => [:tdo_pad, :data]
  port [:tdo_pad, :to_core] => :net133
  port :tdo => [:tdo_pad, :pad_in]
  port [:tdo_pad, :pad_out] => :tdo_out
  port [:tdo_pad, :pad_oe] => :tdo_oe
  port [:tdo_pad, :pad_invalid] => :tdo_invalid
  port :por_l => [:tdo_pad, :por_l]
  port :vddo => [:tdo_pad, :vddo]

  instance :Iclkbuf_5, BwU1Ckbuf40x
  port [:Iclkbuf_5, :clk] => :net084
  port :clk => [:Iclkbuf_5, :rclk]

  instance :spare_misc_pad_2_pad, BwIoHstlPad
  port [:spare_misc_pad_2_pad, :so] => :so
  port :obsel => [:spare_misc_pad_2_pad, :obsel]
  port :clock_dr => [:spare_misc_pad_2_pad, :clock_dr]
  port :vref => [:spare_misc_pad_2_pad, :vref]
  port :update_dr => [:spare_misc_pad_2_pad, :update_dr]
  port :net084 => [:spare_misc_pad_2_pad, :clk]
  port :reset_l => [:spare_misc_pad_2_pad, :reset_l]
  port :hiz_l => [:spare_misc_pad_2_pad, :hiz_l]
  port :shift_dr => [:spare_misc_pad_2_pad, :shift_dr]
  port :rst_io_l => [:spare_misc_pad_2_pad, :rst_io_l]
  port :rst_val_up => [:spare_misc_pad_2_pad, :rst_val_up]
  port [:spare_misc_pad_2_pad, :bso] => :bscan_spare2_spare1
  port :bsi => [:spare_misc_pad_2_pad, :bsr_si]
  port :rst_val_dn => [:spare_misc_pad_2_pad, :rst_val_dn]
  port :mode_ctl => [:spare_misc_pad_2_pad, :mode_ctl]
  port :bscan_spare1_spare2 => [:spare_misc_pad_2_pad, :si]
  port :spare_misc_pad_2_pad_oe => [:spare_misc_pad_2_pad, :oe]
  port :spare_misc_pad_2_pad_data => [:spare_misc_pad_2_pad, :data]
  port :se => [:spare_misc_pad_2_pad, :se]
  port [:spare_misc_pad_2_pad, :to_core] => :spare_misc_pad_2_pad_to_core
  port :por_l => [:spare_misc_pad_2_pad, :por_l]
  port :spare_misc_pad_2_pad_pad_in => [:spare_misc_pad_2_pad, :pad_in]
  port [:spare_misc_pad_2_pad, :pad_out] => :spare_misc_pad_2_pad_pad_out
  port [:spare_misc_pad_2_pad, :pad_oe] => :spare_misc_pad_2_pad_pad_oe
  port [:spare_misc_pad_2_pad, :pad_invalid] => :spare_misc_pad_2_pad_pad_invalid
  port :sel_bypass => [:spare_misc_pad_2_pad, :sel_bypass]
  port :ckd => [:spare_misc_pad_2_pad, :ckd]
  port :vddo => [:spare_misc_pad_2_pad, :vddo]

  instance :spare_misc_pad_1_pad, BwIoHstlPad
  port [:spare_misc_pad_1_pad, :so] => :bscan_spare1_spare2
  port :obsel => [:spare_misc_pad_1_pad, :obsel]
  port :clock_dr => [:spare_misc_pad_1_pad, :clock_dr]
  port :vref => [:spare_misc_pad_1_pad, :vref]
  port :update_dr => [:spare_misc_pad_1_pad, :update_dr]
  port :net084 => [:spare_misc_pad_1_pad, :clk]
  port :reset_l => [:spare_misc_pad_1_pad, :reset_l]
  port :hiz_l => [:spare_misc_pad_1_pad, :hiz_l]
  port :shift_dr => [:spare_misc_pad_1_pad, :shift_dr]
  port :rst_io_l => [:spare_misc_pad_1_pad, :rst_io_l]
  port :rst_val_up => [:spare_misc_pad_1_pad, :rst_val_up]
  port [:spare_misc_pad_1_pad, :bso] => :bso
  port :bscan_spare2_spare1 => [:spare_misc_pad_1_pad, :bsr_si]
  port :rst_val_dn => [:spare_misc_pad_1_pad, :rst_val_dn]
  port :mode_ctl => [:spare_misc_pad_1_pad, :mode_ctl]
  port :si => [:spare_misc_pad_1_pad, :si]
  port :spare_misc_pad_1_pad_oe => [:spare_misc_pad_1_pad, :oe]
  port :spare_misc_pad_1_pad_data => [:spare_misc_pad_1_pad, :data]
  port :se => [:spare_misc_pad_1_pad, :se]
  port [:spare_misc_pad_1_pad, :to_core] => :spare_misc_pad_1_pad_to_core
  port :por_l => [:spare_misc_pad_1_pad, :por_l]
  port :spare_misc_pad_1_pad_pad_in => [:spare_misc_pad_1_pad, :pad_in]
  port [:spare_misc_pad_1_pad, :pad_out] => :spare_misc_pad_1_pad_pad_out
  port [:spare_misc_pad_1_pad, :pad_oe] => :spare_misc_pad_1_pad_pad_oe
  port [:spare_misc_pad_1_pad, :pad_invalid] => :spare_misc_pad_1_pad_pad_invalid
  port :sel_bypass => [:spare_misc_pad_1_pad, :sel_bypass]
  port :ckd => [:spare_misc_pad_1_pad, :ckd]
  port :vddo => [:spare_misc_pad_1_pad, :vddo]

  instance :tck_pad, BwIoCmos2PadDn
  port :vss => [:tck_pad, :oe]
  port :vss => [:tck_pad, :data]
  port [:tck_pad, :to_core] => :io_tck
  port :tck => [:tck_pad, :pad_in]
  port [:tck_pad, :pad_out] => :tck_out
  port [:tck_pad, :pad_oe] => :tck_oe
  port [:tck_pad, :pad_invalid] => :tck_invalid
  port :por_l => [:tck_pad, :por_l]
  port :vddo => [:tck_pad, :vddo]

  instance :tdi_pad, BwIoCmos2PadUp
  port :vss => [:tdi_pad, :oe]
  port :vss => [:tdi_pad, :data]
  port [:tdi_pad, :to_core] => :io_tdi
  port :tdi => [:tdi_pad, :pad_in]
  port [:tdi_pad, :pad_out] => :tdi_out
  port [:tdi_pad, :pad_oe] => :tdi_oe
  port [:tdi_pad, :pad_invalid] => :tdi_invalid
  port :por_l => [:tdi_pad, :por_l]
  port :vddo => [:tdi_pad, :vddo]

  instance :trst_l_pad, BwIoCmos2PadUp
  port :vss => [:trst_l_pad, :oe]
  port :vss => [:trst_l_pad, :data]
  port [:trst_l_pad, :to_core] => :io_trst_l
  port :trst_l => [:trst_l_pad, :pad_in]
  port [:trst_l_pad, :pad_out] => :trst_l_out
  port [:trst_l_pad, :pad_oe] => :trst_l_oe
  port [:trst_l_pad, :pad_invalid] => :trst_l_invalid
  port :por_l => [:trst_l_pad, :por_l]
  port :vddo => [:trst_l_pad, :vddo]

  behavior do
    spare_misc_pad <= spare_misc_pad_in
    tck <= tck_in
    trst_l <= trst_l_in
    tdi <= tdi_in
    tdo <= tdo_in
    vss <= lit(0, width: 1)
    spare_misc_pad_2_pad_oe <= spare_misc_padoe[1]
    spare_misc_pad_2_pad_data <= spare_misc_paddata[1]
    spare_misc_pad_2_pad_pad_in <= spare_misc_pad[1]
    spare_misc_pad_1_pad_oe <= spare_misc_padoe[0]
    spare_misc_pad_1_pad_data <= spare_misc_paddata[0]
    spare_misc_pad_1_pad_pad_in <= spare_misc_pad[0]
    spare_misc_pad_to_core <= cat(spare_misc_pad_2_pad_to_core, spare_misc_pad_1_pad_to_core)
    spare_misc_pad_out <= cat(spare_misc_pad_2_pad_pad_out, spare_misc_pad_1_pad_pad_out)
    spare_misc_pad_oe <= cat(spare_misc_pad_2_pad_pad_oe, spare_misc_pad_1_pad_pad_oe)
    spare_misc_pad_invalid <= cat(spare_misc_pad_2_pad_pad_invalid, spare_misc_pad_1_pad_pad_invalid)
  end
end
