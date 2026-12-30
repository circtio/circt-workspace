# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_misc_chunk1.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_misc_chunk1.v:22 (fixed configuration)
class BwIoMiscChunk1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_misc_chunk1"
  end

  output :io_ext_int_l
  input :spare_misc_pinoe
  input :sel_bypass
  input :vss_sense
  input :vdd_sense
  input :test_mode_in
  output :test_mode_out
  output :test_mode_oe
  output :test_mode_invalid
  input :ext_int_l_in
  output :ext_int_l_out
  output :ext_int_l_oe
  output :ext_int_l_invalid
  input :temp_trig_in
  output :temp_trig_out
  output :temp_trig_oe
  output :temp_trig_invalid
  input :spare_misc_pindata
  input :ckd
  input :vref
  input :vddo
  input :clk_stretch_in
  output :clk_stretch_out
  output :clk_stretch_oe
  output :clk_stretch_invalid
  input :hiz_l
  input :rst_val_dn
  input :rst_val_up
  input :reset_l
  input :mode_ctl
  input :update_dr
  output :io_test_mode
  input :shift_dr
  input :clock_dr
  output :io_clk_stretch
  input :por_l
  input :rst_io_l
  input :bsi
  input :se
  input :si
  output :so
  output :bso
  input :clk
  output :io_pgrm_en
  output :io_burnin
  input :burnin_in
  output :burnin_out
  output :burnin_oe
  output :burnin_invalid
  input :obsel, width: 2
  input :pgrm_en_in
  output :pgrm_en_out
  output :pgrm_en_oe
  output :pgrm_en_invalid
  output :io_temp_trig
  input :pwron_rst_l_in
  output :pwron_rst_l_out
  output :pwron_rst_l_oe
  output :pwron_rst_l_invalid
  output :io_pwron_rst_l
  input :spare_misc_pin_in
  output :spare_misc_pin_out
  output :spare_misc_pin_oe
  output :spare_misc_pin_invalid
  output :spare_misc_pin_to_core

  wire :test_mode
  wire :ext_int_l
  wire :temp_trig
  wire :clk_stretch
  wire :burnin
  wire :pgrm_en
  wire :pwron_rst_l
  wire :spare_misc_pin
  wire :vdd
  wire :vss
  wire :net107
  wire :scan_clk_stretch_spare0
  wire :bscan_temp_trig_ext_int_l
  wire :bscan_test_mode_por
  wire :bscan_ext_int_l_spare0
  wire :bscan_spare0_clk_stretch
  wire :bscan_por_temp_trig
  wire :scan_ext_int_l_temp_trig
  wire :scan_spare0_ext_int_l

  instance :Iclkbuf_1, BwU1Ckbuf40x
  port [:Iclkbuf_1, :clk] => :net107
  port :clk => [:Iclkbuf_1, :rclk]

  instance :burnin_pad, BwIoCmos2Pad
  port :vss => [:burnin_pad, :oe]
  port :vss => [:burnin_pad, :data]
  port [:burnin_pad, :to_core] => :io_burnin
  port :burnin => [:burnin_pad, :pad_in]
  port [:burnin_pad, :pad_out] => :burnin_out
  port [:burnin_pad, :pad_oe] => :burnin_oe
  port [:burnin_pad, :pad_invalid] => :burnin_invalid
  port :por_l => [:burnin_pad, :por_l]
  port :vddo => [:burnin_pad, :vddo]

  instance :test_mode_pad, BwIoCmosPad
  port :vss => [:test_mode_pad, :oe]
  port :bsi => [:test_mode_pad, :bsr_si]
  port :reset_l => [:test_mode_pad, :rst_io_l]
  port :vdd => [:test_mode_pad, :se]
  port :rst_val_up => [:test_mode_pad, :rst_val_up]
  port :vss => [:test_mode_pad, :data]
  port :mode_ctl => [:test_mode_pad, :mode_ctl]
  port :clock_dr => [:test_mode_pad, :clock_dr]
  port :update_dr => [:test_mode_pad, :update_dr]
  port :rst_val_dn => [:test_mode_pad, :rst_val_dn]
  port :hiz_l => [:test_mode_pad, :hiz_l]
  port :shift_dr => [:test_mode_pad, :shift_dr]
  port [:test_mode_pad, :bso] => :bscan_test_mode_por
  port [:test_mode_pad, :to_core] => :io_test_mode
  port :test_mode => [:test_mode_pad, :pad_in]
  port [:test_mode_pad, :pad_out] => :test_mode_out
  port [:test_mode_pad, :pad_oe] => :test_mode_oe
  port [:test_mode_pad, :pad_invalid] => :test_mode_invalid
  port :vss => [:test_mode_pad, :por_l]
  port :vddo => [:test_mode_pad, :vddo]

  instance :temp_trig_pad, BwIoHstlPad
  port [:temp_trig_pad, :so] => :so
  port :obsel => [:temp_trig_pad, :obsel]
  port :clock_dr => [:temp_trig_pad, :clock_dr]
  port :vref => [:temp_trig_pad, :vref]
  port :update_dr => [:temp_trig_pad, :update_dr]
  port :net107 => [:temp_trig_pad, :clk]
  port :reset_l => [:temp_trig_pad, :reset_l]
  port :hiz_l => [:temp_trig_pad, :hiz_l]
  port :shift_dr => [:temp_trig_pad, :shift_dr]
  port :rst_io_l => [:temp_trig_pad, :rst_io_l]
  port :rst_val_up => [:temp_trig_pad, :rst_val_up]
  port [:temp_trig_pad, :bso] => :bscan_temp_trig_ext_int_l
  port :bscan_por_temp_trig => [:temp_trig_pad, :bsr_si]
  port :rst_val_dn => [:temp_trig_pad, :rst_val_dn]
  port :mode_ctl => [:temp_trig_pad, :mode_ctl]
  port :scan_ext_int_l_temp_trig => [:temp_trig_pad, :si]
  port :vss => [:temp_trig_pad, :oe]
  port :vss => [:temp_trig_pad, :data]
  port :se => [:temp_trig_pad, :se]
  port [:temp_trig_pad, :to_core] => :io_temp_trig
  port :por_l => [:temp_trig_pad, :por_l]
  port :temp_trig => [:temp_trig_pad, :pad_in]
  port [:temp_trig_pad, :pad_out] => :temp_trig_out
  port [:temp_trig_pad, :pad_oe] => :temp_trig_oe
  port [:temp_trig_pad, :pad_invalid] => :temp_trig_invalid
  port :sel_bypass => [:temp_trig_pad, :sel_bypass]
  port :ckd => [:temp_trig_pad, :ckd]
  port :vddo => [:temp_trig_pad, :vddo]

  instance :ext_int_l_pad, BwIoHstlPad
  port [:ext_int_l_pad, :so] => :scan_ext_int_l_temp_trig
  port :obsel => [:ext_int_l_pad, :obsel]
  port :clock_dr => [:ext_int_l_pad, :clock_dr]
  port :vref => [:ext_int_l_pad, :vref]
  port :update_dr => [:ext_int_l_pad, :update_dr]
  port :net107 => [:ext_int_l_pad, :clk]
  port :reset_l => [:ext_int_l_pad, :reset_l]
  port :hiz_l => [:ext_int_l_pad, :hiz_l]
  port :shift_dr => [:ext_int_l_pad, :shift_dr]
  port :rst_io_l => [:ext_int_l_pad, :rst_io_l]
  port :rst_val_up => [:ext_int_l_pad, :rst_val_up]
  port [:ext_int_l_pad, :bso] => :bscan_ext_int_l_spare0
  port :bscan_temp_trig_ext_int_l => [:ext_int_l_pad, :bsr_si]
  port :rst_val_dn => [:ext_int_l_pad, :rst_val_dn]
  port :mode_ctl => [:ext_int_l_pad, :mode_ctl]
  port :scan_spare0_ext_int_l => [:ext_int_l_pad, :si]
  port :vss => [:ext_int_l_pad, :oe]
  port :vss => [:ext_int_l_pad, :data]
  port :se => [:ext_int_l_pad, :se]
  port [:ext_int_l_pad, :to_core] => :io_ext_int_l
  port :por_l => [:ext_int_l_pad, :por_l]
  port :ext_int_l => [:ext_int_l_pad, :pad_in]
  port [:ext_int_l_pad, :pad_out] => :ext_int_l_out
  port [:ext_int_l_pad, :pad_oe] => :ext_int_l_oe
  port [:ext_int_l_pad, :pad_invalid] => :ext_int_l_invalid
  port :sel_bypass => [:ext_int_l_pad, :sel_bypass]
  port :ckd => [:ext_int_l_pad, :ckd]
  port :vddo => [:ext_int_l_pad, :vddo]

  instance :pwron_rst_l_pad, BwIoCmosPad
  port :vss => [:pwron_rst_l_pad, :oe]
  port :bscan_test_mode_por => [:pwron_rst_l_pad, :bsr_si]
  port :reset_l => [:pwron_rst_l_pad, :rst_io_l]
  port :vdd => [:pwron_rst_l_pad, :se]
  port :rst_val_up => [:pwron_rst_l_pad, :rst_val_up]
  port :vss => [:pwron_rst_l_pad, :data]
  port :mode_ctl => [:pwron_rst_l_pad, :mode_ctl]
  port :clock_dr => [:pwron_rst_l_pad, :clock_dr]
  port :update_dr => [:pwron_rst_l_pad, :update_dr]
  port :rst_val_dn => [:pwron_rst_l_pad, :rst_val_dn]
  port :hiz_l => [:pwron_rst_l_pad, :hiz_l]
  port :shift_dr => [:pwron_rst_l_pad, :shift_dr]
  port [:pwron_rst_l_pad, :bso] => :bscan_por_temp_trig
  port [:pwron_rst_l_pad, :to_core] => :io_pwron_rst_l
  port :pwron_rst_l => [:pwron_rst_l_pad, :pad_in]
  port [:pwron_rst_l_pad, :pad_out] => :pwron_rst_l_out
  port [:pwron_rst_l_pad, :pad_oe] => :pwron_rst_l_oe
  port [:pwron_rst_l_pad, :pad_invalid] => :pwron_rst_l_invalid
  port :vss => [:pwron_rst_l_pad, :por_l]
  port :vddo => [:pwron_rst_l_pad, :vddo]

  instance :pgrm_en_pad, BwIoCmos2Pad
  port :vss => [:pgrm_en_pad, :oe]
  port :vss => [:pgrm_en_pad, :data]
  port [:pgrm_en_pad, :to_core] => :io_pgrm_en
  port :pgrm_en => [:pgrm_en_pad, :pad_in]
  port [:pgrm_en_pad, :pad_out] => :pgrm_en_out
  port [:pgrm_en_pad, :pad_oe] => :pgrm_en_oe
  port [:pgrm_en_pad, :pad_invalid] => :pgrm_en_invalid
  port :por_l => [:pgrm_en_pad, :por_l]
  port :vddo => [:pgrm_en_pad, :vddo]

  instance :spare_misc_pin_0_pad, BwIoHstlPad
  port [:spare_misc_pin_0_pad, :so] => :scan_spare0_ext_int_l
  port :obsel => [:spare_misc_pin_0_pad, :obsel]
  port :clock_dr => [:spare_misc_pin_0_pad, :clock_dr]
  port :vref => [:spare_misc_pin_0_pad, :vref]
  port :update_dr => [:spare_misc_pin_0_pad, :update_dr]
  port :net107 => [:spare_misc_pin_0_pad, :clk]
  port :reset_l => [:spare_misc_pin_0_pad, :reset_l]
  port :hiz_l => [:spare_misc_pin_0_pad, :hiz_l]
  port :shift_dr => [:spare_misc_pin_0_pad, :shift_dr]
  port :rst_io_l => [:spare_misc_pin_0_pad, :rst_io_l]
  port :rst_val_up => [:spare_misc_pin_0_pad, :rst_val_up]
  port [:spare_misc_pin_0_pad, :bso] => :bscan_spare0_clk_stretch
  port :bscan_ext_int_l_spare0 => [:spare_misc_pin_0_pad, :bsr_si]
  port :rst_val_dn => [:spare_misc_pin_0_pad, :rst_val_dn]
  port :mode_ctl => [:spare_misc_pin_0_pad, :mode_ctl]
  port :scan_clk_stretch_spare0 => [:spare_misc_pin_0_pad, :si]
  port :spare_misc_pinoe => [:spare_misc_pin_0_pad, :oe]
  port :spare_misc_pindata => [:spare_misc_pin_0_pad, :data]
  port :se => [:spare_misc_pin_0_pad, :se]
  port [:spare_misc_pin_0_pad, :to_core] => :spare_misc_pin_to_core
  port :por_l => [:spare_misc_pin_0_pad, :por_l]
  port :spare_misc_pin => [:spare_misc_pin_0_pad, :pad_in]
  port [:spare_misc_pin_0_pad, :pad_out] => :spare_misc_pin_out
  port [:spare_misc_pin_0_pad, :pad_oe] => :spare_misc_pin_oe
  port [:spare_misc_pin_0_pad, :pad_invalid] => :spare_misc_pin_invalid
  port :sel_bypass => [:spare_misc_pin_0_pad, :sel_bypass]
  port :ckd => [:spare_misc_pin_0_pad, :ckd]
  port :vddo => [:spare_misc_pin_0_pad, :vddo]

  instance :clk_stretch_pad, BwIoHstlPad
  port [:clk_stretch_pad, :so] => :scan_clk_stretch_spare0
  port :obsel => [:clk_stretch_pad, :obsel]
  port :clock_dr => [:clk_stretch_pad, :clock_dr]
  port :vref => [:clk_stretch_pad, :vref]
  port :update_dr => [:clk_stretch_pad, :update_dr]
  port :net107 => [:clk_stretch_pad, :clk]
  port :reset_l => [:clk_stretch_pad, :reset_l]
  port :hiz_l => [:clk_stretch_pad, :hiz_l]
  port :shift_dr => [:clk_stretch_pad, :shift_dr]
  port :rst_io_l => [:clk_stretch_pad, :rst_io_l]
  port :rst_val_up => [:clk_stretch_pad, :rst_val_up]
  port [:clk_stretch_pad, :bso] => :bso
  port :bscan_spare0_clk_stretch => [:clk_stretch_pad, :bsr_si]
  port :rst_val_dn => [:clk_stretch_pad, :rst_val_dn]
  port :mode_ctl => [:clk_stretch_pad, :mode_ctl]
  port :si => [:clk_stretch_pad, :si]
  port :vss => [:clk_stretch_pad, :oe]
  port :vss => [:clk_stretch_pad, :data]
  port :se => [:clk_stretch_pad, :se]
  port [:clk_stretch_pad, :to_core] => :io_clk_stretch
  port :por_l => [:clk_stretch_pad, :por_l]
  port :clk_stretch => [:clk_stretch_pad, :pad_in]
  port [:clk_stretch_pad, :pad_out] => :clk_stretch_out
  port [:clk_stretch_pad, :pad_oe] => :clk_stretch_oe
  port [:clk_stretch_pad, :pad_invalid] => :clk_stretch_invalid
  port :sel_bypass => [:clk_stretch_pad, :sel_bypass]
  port :ckd => [:clk_stretch_pad, :ckd]
  port :vddo => [:clk_stretch_pad, :vddo]

  behavior do
    test_mode <= test_mode_in
    ext_int_l <= ext_int_l_in
    temp_trig <= temp_trig_in
    clk_stretch <= clk_stretch_in
    burnin <= burnin_in
    pgrm_en <= pgrm_en_in
    pwron_rst_l <= pwron_rst_l_in
    spare_misc_pin <= spare_misc_pin_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
  end
end
