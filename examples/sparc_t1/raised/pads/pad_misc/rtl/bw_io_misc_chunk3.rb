# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_misc_chunk3.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_misc_chunk3.v:22 (fixed configuration)
class BwIoMiscChunk3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_misc_chunk3"
  end

  input :spare_misc_pad_in
  output :spare_misc_pad_out
  output :spare_misc_pad_oe
  output :spare_misc_pad_invalid
  input :ssi_sck_in
  output :ssi_sck_out
  output :ssi_sck_oe
  output :ssi_sck_invalid
  input :jbi_io_ssi_sck
  input :spare_misc_paddata
  output :spare_misc_pad_to_core
  input :trigin_in
  output :trigin_out
  output :trigin_oe
  output :trigin_invalid
  output :io_trigin
  output :io_tms
  output :io_vreg_selbg_l
  input :clk
  input :ckd
  input :vref
  input :vddo
  input :rst_val_up
  input :tms_in
  output :tms_out
  output :tms_oe
  output :tms_invalid
  input :obsel, width: 2
  input :sel_bypass
  input :mode_ctl
  input :rst_val_dn
  input :bsi
  input :clock_dr
  input :shift_dr
  input :hiz_l
  input :update_dr
  input :rst_io_l
  input :por_l
  input :se
  input :si
  input :reset_l
  output :so
  output :bso
  input :hstl_vref
  input :vreg_selbg_l_in
  output :vreg_selbg_l_out
  output :vreg_selbg_l_oe
  output :vreg_selbg_l_invalid
  input :spare_misc_padoe

  wire :spare_misc_pad
  wire :ssi_sck
  wire :trigin
  wire :tms
  wire :vreg_selbg_l
  wire :vdd
  wire :vss
  wire :scan_trigin_sck_spare0
  wire :bscan_sck_trigin
  wire :net155
  wire :scan_trigin_sck
  wire :bscan_trigin_sck_spare0
  wire :net082
  wire :spare_misc_pad_0_pad_to_core
  wire :spare_misc_pad_0_pad_pad_out
  wire :spare_misc_pad_0_pad_pad_oe
  wire :spare_misc_pad_0_pad_pad_invalid

  instance :ssi_sck_pad, BwIoHstlPad
  port [:ssi_sck_pad, :so] => :so
  port :obsel => [:ssi_sck_pad, :obsel]
  port :clock_dr => [:ssi_sck_pad, :clock_dr]
  port :vref => [:ssi_sck_pad, :vref]
  port :update_dr => [:ssi_sck_pad, :update_dr]
  port :net082 => [:ssi_sck_pad, :clk]
  port :reset_l => [:ssi_sck_pad, :reset_l]
  port :hiz_l => [:ssi_sck_pad, :hiz_l]
  port :shift_dr => [:ssi_sck_pad, :shift_dr]
  port :rst_io_l => [:ssi_sck_pad, :rst_io_l]
  port :rst_val_up => [:ssi_sck_pad, :rst_val_up]
  port [:ssi_sck_pad, :bso] => :bscan_sck_trigin
  port :bsi => [:ssi_sck_pad, :bsr_si]
  port :rst_val_dn => [:ssi_sck_pad, :rst_val_dn]
  port :mode_ctl => [:ssi_sck_pad, :mode_ctl]
  port :scan_trigin_sck => [:ssi_sck_pad, :si]
  port :vdd => [:ssi_sck_pad, :oe]
  port :jbi_io_ssi_sck => [:ssi_sck_pad, :data]
  port :se => [:ssi_sck_pad, :se]
  port [:ssi_sck_pad, :to_core] => :net155
  port :por_l => [:ssi_sck_pad, :por_l]
  port :ssi_sck => [:ssi_sck_pad, :pad_in]
  port [:ssi_sck_pad, :pad_out] => :ssi_sck_out
  port [:ssi_sck_pad, :pad_oe] => :ssi_sck_oe
  port [:ssi_sck_pad, :pad_invalid] => :ssi_sck_invalid
  port :sel_bypass => [:ssi_sck_pad, :sel_bypass]
  port :ckd => [:ssi_sck_pad, :ckd]
  port :vddo => [:ssi_sck_pad, :vddo]

  instance :Iclkbuf_3, BwU1Ckbuf40x
  port [:Iclkbuf_3, :clk] => :net082
  port :clk => [:Iclkbuf_3, :rclk]

  instance :spare_misc_pad_0_pad, BwIoHstlPad
  port [:spare_misc_pad_0_pad, :so] => :scan_trigin_sck_spare0
  port :obsel => [:spare_misc_pad_0_pad, :obsel]
  port :clock_dr => [:spare_misc_pad_0_pad, :clock_dr]
  port :vref => [:spare_misc_pad_0_pad, :vref]
  port :update_dr => [:spare_misc_pad_0_pad, :update_dr]
  port :net082 => [:spare_misc_pad_0_pad, :clk]
  port :reset_l => [:spare_misc_pad_0_pad, :reset_l]
  port :hiz_l => [:spare_misc_pad_0_pad, :hiz_l]
  port :shift_dr => [:spare_misc_pad_0_pad, :shift_dr]
  port :rst_io_l => [:spare_misc_pad_0_pad, :rst_io_l]
  port :rst_val_up => [:spare_misc_pad_0_pad, :rst_val_up]
  port [:spare_misc_pad_0_pad, :bso] => :bso
  port :bscan_trigin_sck_spare0 => [:spare_misc_pad_0_pad, :bsr_si]
  port :rst_val_dn => [:spare_misc_pad_0_pad, :rst_val_dn]
  port :mode_ctl => [:spare_misc_pad_0_pad, :mode_ctl]
  port :si => [:spare_misc_pad_0_pad, :si]
  port :spare_misc_padoe => [:spare_misc_pad_0_pad, :oe]
  port :spare_misc_paddata => [:spare_misc_pad_0_pad, :data]
  port :se => [:spare_misc_pad_0_pad, :se]
  port [:spare_misc_pad_0_pad, :to_core] => :spare_misc_pad_0_pad_to_core
  port :por_l => [:spare_misc_pad_0_pad, :por_l]
  port :spare_misc_pad => [:spare_misc_pad_0_pad, :pad_in]
  port [:spare_misc_pad_0_pad, :pad_out] => :spare_misc_pad_0_pad_pad_out
  port [:spare_misc_pad_0_pad, :pad_oe] => :spare_misc_pad_0_pad_pad_oe
  port [:spare_misc_pad_0_pad, :pad_invalid] => :spare_misc_pad_0_pad_pad_invalid
  port :sel_bypass => [:spare_misc_pad_0_pad, :sel_bypass]
  port :ckd => [:spare_misc_pad_0_pad, :ckd]
  port :vddo => [:spare_misc_pad_0_pad, :vddo]

  instance :vreg_selbg_l_pad, BwIoCmos2Pad
  port :vss => [:vreg_selbg_l_pad, :oe]
  port :vss => [:vreg_selbg_l_pad, :data]
  port [:vreg_selbg_l_pad, :to_core] => :io_vreg_selbg_l
  port :vreg_selbg_l => [:vreg_selbg_l_pad, :pad_in]
  port [:vreg_selbg_l_pad, :pad_out] => :vreg_selbg_l_out
  port [:vreg_selbg_l_pad, :pad_oe] => :vreg_selbg_l_oe
  port [:vreg_selbg_l_pad, :pad_invalid] => :vreg_selbg_l_invalid
  port :por_l => [:vreg_selbg_l_pad, :por_l]
  port :vddo => [:vreg_selbg_l_pad, :vddo]

  instance :trigin_pad, BwIoHstlPad
  port [:trigin_pad, :so] => :scan_trigin_sck
  port :obsel => [:trigin_pad, :obsel]
  port :clock_dr => [:trigin_pad, :clock_dr]
  port :vref => [:trigin_pad, :vref]
  port :update_dr => [:trigin_pad, :update_dr]
  port :net082 => [:trigin_pad, :clk]
  port :reset_l => [:trigin_pad, :reset_l]
  port :hiz_l => [:trigin_pad, :hiz_l]
  port :shift_dr => [:trigin_pad, :shift_dr]
  port :rst_io_l => [:trigin_pad, :rst_io_l]
  port :rst_val_up => [:trigin_pad, :rst_val_up]
  port [:trigin_pad, :bso] => :bscan_trigin_sck_spare0
  port :bscan_sck_trigin => [:trigin_pad, :bsr_si]
  port :rst_val_dn => [:trigin_pad, :rst_val_dn]
  port :mode_ctl => [:trigin_pad, :mode_ctl]
  port :scan_trigin_sck_spare0 => [:trigin_pad, :si]
  port :vss => [:trigin_pad, :oe]
  port :vss => [:trigin_pad, :data]
  port :se => [:trigin_pad, :se]
  port [:trigin_pad, :to_core] => :io_trigin
  port :por_l => [:trigin_pad, :por_l]
  port :trigin => [:trigin_pad, :pad_in]
  port [:trigin_pad, :pad_out] => :trigin_out
  port [:trigin_pad, :pad_oe] => :trigin_oe
  port [:trigin_pad, :pad_invalid] => :trigin_invalid
  port :sel_bypass => [:trigin_pad, :sel_bypass]
  port :ckd => [:trigin_pad, :ckd]
  port :vddo => [:trigin_pad, :vddo]

  instance :tms_pad, BwIoCmos2PadUp
  port :vss => [:tms_pad, :oe]
  port :vss => [:tms_pad, :data]
  port [:tms_pad, :to_core] => :io_tms
  port :tms => [:tms_pad, :pad_in]
  port [:tms_pad, :pad_out] => :tms_out
  port [:tms_pad, :pad_oe] => :tms_oe
  port [:tms_pad, :pad_invalid] => :tms_invalid
  port :por_l => [:tms_pad, :por_l]
  port :vddo => [:tms_pad, :vddo]

  behavior do
    spare_misc_pad <= spare_misc_pad_in
    ssi_sck <= ssi_sck_in
    trigin <= trigin_in
    tms <= tms_in
    vreg_selbg_l <= vreg_selbg_l_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    spare_misc_pad_to_core <= spare_misc_pad_0_pad_to_core
    spare_misc_pad_out <= spare_misc_pad_0_pad_pad_out
    spare_misc_pad_oe <= spare_misc_pad_0_pad_pad_oe
    spare_misc_pad_invalid <= spare_misc_pad_0_pad_pad_invalid
  end
end
