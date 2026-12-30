# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_misc_chunk2.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_misc_chunk2.v:22 (fixed configuration)
class BwIoMiscChunk2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_misc_chunk2"
  end

  output :io_pll_char_in
  input :sel_bypass
  input :tck2_in
  output :tck2_out
  output :tck2_oe
  output :tck2_invalid
  output :io_tck2
  input :pll_char_in_in
  output :pll_char_in_out
  output :pll_char_in_oe
  output :pll_char_in_invalid
  input :ssi_mosi_in
  output :ssi_mosi_out
  output :ssi_mosi_oe
  output :ssi_mosi_invalid
  input :jbi_io_ssi_mosi
  input :ssi_miso_in
  output :ssi_miso_out
  output :ssi_miso_oe
  output :ssi_miso_invalid
  output :io_jbi_ssi_miso
  input :obsel, width: 2
  input :vddo
  input :vref
  input :ckd
  output :so
  output :bso
  input :rst_val_up
  input :rst_val_dn
  input :reset_l
  input :si
  input :se
  input :bsi
  input :rst_io_l
  input :hiz_l
  input :shift_dr
  input :update_dr
  input :clock_dr
  input :mode_ctl
  input :clk
  input :por_l

  wire :tck2
  wire :pll_char_in
  wire :ssi_mosi
  wire :ssi_miso
  wire :vdd
  wire :vss
  wire :bscan_ssi_miso_ssi_mosi
  wire :net36
  wire :net066
  wire :scan_ssi_mosi_ssi_miso

  instance :Iclkbuf_2, BwU1Ckbuf40x
  port [:Iclkbuf_2, :clk] => :net066
  port :clk => [:Iclkbuf_2, :rclk]

  instance :ssi_miso_pad, BwIoHstlPad
  port [:ssi_miso_pad, :so] => :so
  port :obsel => [:ssi_miso_pad, :obsel]
  port :clock_dr => [:ssi_miso_pad, :clock_dr]
  port :vref => [:ssi_miso_pad, :vref]
  port :update_dr => [:ssi_miso_pad, :update_dr]
  port :net066 => [:ssi_miso_pad, :clk]
  port :reset_l => [:ssi_miso_pad, :reset_l]
  port :hiz_l => [:ssi_miso_pad, :hiz_l]
  port :shift_dr => [:ssi_miso_pad, :shift_dr]
  port :rst_io_l => [:ssi_miso_pad, :rst_io_l]
  port :rst_val_up => [:ssi_miso_pad, :rst_val_up]
  port [:ssi_miso_pad, :bso] => :bscan_ssi_miso_ssi_mosi
  port :bsi => [:ssi_miso_pad, :bsr_si]
  port :rst_val_dn => [:ssi_miso_pad, :rst_val_dn]
  port :mode_ctl => [:ssi_miso_pad, :mode_ctl]
  port :scan_ssi_mosi_ssi_miso => [:ssi_miso_pad, :si]
  port :vss => [:ssi_miso_pad, :oe]
  port :vss => [:ssi_miso_pad, :data]
  port :se => [:ssi_miso_pad, :se]
  port [:ssi_miso_pad, :to_core] => :io_jbi_ssi_miso
  port :por_l => [:ssi_miso_pad, :por_l]
  port :ssi_miso => [:ssi_miso_pad, :pad_in]
  port [:ssi_miso_pad, :pad_out] => :ssi_miso_out
  port [:ssi_miso_pad, :pad_oe] => :ssi_miso_oe
  port [:ssi_miso_pad, :pad_invalid] => :ssi_miso_invalid
  port :sel_bypass => [:ssi_miso_pad, :sel_bypass]
  port :ckd => [:ssi_miso_pad, :ckd]
  port :vddo => [:ssi_miso_pad, :vddo]

  instance :pll_char_in_pad, BwIoCmos2Pad
  port :vss => [:pll_char_in_pad, :oe]
  port :vss => [:pll_char_in_pad, :data]
  port [:pll_char_in_pad, :to_core] => :io_pll_char_in
  port :pll_char_in => [:pll_char_in_pad, :pad_in]
  port [:pll_char_in_pad, :pad_out] => :pll_char_in_out
  port [:pll_char_in_pad, :pad_oe] => :pll_char_in_oe
  port [:pll_char_in_pad, :pad_invalid] => :pll_char_in_invalid
  port :por_l => [:pll_char_in_pad, :por_l]
  port :vddo => [:pll_char_in_pad, :vddo]

  instance :tck2_pad, BwIoCmos2Pad
  port :vss => [:tck2_pad, :oe]
  port :vss => [:tck2_pad, :data]
  port [:tck2_pad, :to_core] => :io_tck2
  port :tck2 => [:tck2_pad, :pad_in]
  port [:tck2_pad, :pad_out] => :tck2_out
  port [:tck2_pad, :pad_oe] => :tck2_oe
  port [:tck2_pad, :pad_invalid] => :tck2_invalid
  port :por_l => [:tck2_pad, :por_l]
  port :vddo => [:tck2_pad, :vddo]

  instance :ssi_mosi_pad, BwIoHstlPad
  port [:ssi_mosi_pad, :so] => :scan_ssi_mosi_ssi_miso
  port :obsel => [:ssi_mosi_pad, :obsel]
  port :clock_dr => [:ssi_mosi_pad, :clock_dr]
  port :vref => [:ssi_mosi_pad, :vref]
  port :update_dr => [:ssi_mosi_pad, :update_dr]
  port :net066 => [:ssi_mosi_pad, :clk]
  port :reset_l => [:ssi_mosi_pad, :reset_l]
  port :hiz_l => [:ssi_mosi_pad, :hiz_l]
  port :shift_dr => [:ssi_mosi_pad, :shift_dr]
  port :rst_io_l => [:ssi_mosi_pad, :rst_io_l]
  port :rst_val_up => [:ssi_mosi_pad, :rst_val_up]
  port [:ssi_mosi_pad, :bso] => :bso
  port :bscan_ssi_miso_ssi_mosi => [:ssi_mosi_pad, :bsr_si]
  port :rst_val_dn => [:ssi_mosi_pad, :rst_val_dn]
  port :mode_ctl => [:ssi_mosi_pad, :mode_ctl]
  port :si => [:ssi_mosi_pad, :si]
  port :vdd => [:ssi_mosi_pad, :oe]
  port :jbi_io_ssi_mosi => [:ssi_mosi_pad, :data]
  port :se => [:ssi_mosi_pad, :se]
  port [:ssi_mosi_pad, :to_core] => :net36
  port :por_l => [:ssi_mosi_pad, :por_l]
  port :ssi_mosi => [:ssi_mosi_pad, :pad_in]
  port [:ssi_mosi_pad, :pad_out] => :ssi_mosi_out
  port [:ssi_mosi_pad, :pad_oe] => :ssi_mosi_oe
  port [:ssi_mosi_pad, :pad_invalid] => :ssi_mosi_invalid
  port :sel_bypass => [:ssi_mosi_pad, :sel_bypass]
  port :ckd => [:ssi_mosi_pad, :ckd]
  port :vddo => [:ssi_mosi_pad, :vddo]

  behavior do
    tck2 <= tck2_in
    pll_char_in <= pll_char_in_in
    ssi_mosi <= ssi_mosi_in
    ssi_miso <= ssi_miso_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
  end
end
