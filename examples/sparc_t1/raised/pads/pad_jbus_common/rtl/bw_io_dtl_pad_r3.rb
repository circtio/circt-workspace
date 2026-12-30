# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_pad_r3.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtl_pad_r3.v:22 (fixed configuration)
class BwIoDtlPadR3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_pad_r3"
  end

  input :j_ad_in
  output :j_ad_out
  output :j_ad_oe
  output :j_ad_invalid
  input :req1_oe
  input :cbu0, width: 8
  input :j_rst_l_in
  output :j_rst_l_out
  output :j_rst_l_oe
  output :j_rst_l_invalid
  input :cbu1, width: 8
  input :j_req1_i
  input :j_par_data
  input :serial_in
  output :spare_core_out, width: 2
  input :j_par_en
  output :serial_out
  input :ps_select
  input :bypass_enable
  output :bso
  input :down_25_buf, width: 2
  input :cbd0, width: 8
  input :j_err_i
  output :jad32
  output :jpar_o
  output :j_rst_l_o
  output :so
  input :j_req5_in
  output :j_req5_out
  output :j_req5_oe
  output :j_req5_invalid
  input :cbd1, width: 8
  output :req5_l
  input :j_req0_in
  output :j_req0_out
  output :j_req0_oe
  output :j_req0_invalid
  input :j_err_in
  output :j_err_out
  output :j_err_oe
  output :j_err_invalid
  input :j_req4_in
  output :j_req4_out
  output :j_req4_oe
  output :j_req4_invalid
  input :jpar_in
  output :jpar_out
  output :jpar_oe
  output :jpar_invalid
  input :spare_core_in
  input :por_l_buf, width: 2
  input :j_req0_i
  input :j_req0_en
  input :vddo
  input :rst_io_l_buf, width: 2
  input :bsr_si
  input :sun_ref
  input :shift_dr_buf, width: 2
  input :hiz_l_buf, width: 2
  input :rst_val_dn_buf, width: 2
  input :update_dr_buf, width: 2
  output :req4_l
  input :jad32_en
  input :jad32_data
  input :spare_en
  input :se_buf, width: 2
  input :up_open_buf, width: 2
  input :si
  input :clk
  input :mode_ctl_buf, width: 2
  input :rst_val_up_buf, width: 2
  input :reset_l_buf, width: 2
  input :clock_dr_buf, width: 2
  input :spare_in, width: 2
  output :spare_out, width: 2
  output :spare_oe, width: 2
  output :spare_invalid, width: 2
  input :sel_bypass_buf, width: 2

  wire :spare, width: 2
  wire :j_ad
  wire :j_rst_l
  wire :j_req5
  wire :j_req0
  wire :j_err
  wire :j_req4
  wire :jpar
  wire :vdd
  wire :vss
  wire :bscan, width: 8
  wire :scan, width: 8
  wire :net109, width: 2
  wire :net0186, width: 2
  wire :net0118, width: 2
  wire :ck0
  wire :ck2
  wire :ck3
  wire :net245
  wire :j_req0_o
  wire :req1_in
  wire :net177
  wire :j_err_o
  wire :I166_0__TERM
  wire :I143_1__so
  wire :I143_1__por_l
  wire :I143_1__clock_dr
  wire :I143_1__update_dr
  wire :I143_1__reset_l
  wire :I143_1__hiz_l
  wire :I143_1__shift_dr
  wire :I143_1__rst_io_l
  wire :I143_1__rst_val_up
  wire :I143_1__bso
  wire :I143_1__serial_out
  wire :I143_1__bsr_si
  wire :I143_1__rst_val_dn
  wire :I143_1__mode_ctl
  wire :I143_1__si
  wire :I143_1__se
  wire :I143_1__sel_bypass
  wire :I2_so
  wire :I2_por_l
  wire :I2_clock_dr
  wire :I2_update_dr
  wire :I2_reset_l
  wire :I2_hiz_l
  wire :I2_shift_dr
  wire :I2_rst_io_l
  wire :I2_rst_val_up
  wire :I2_bso
  wire :I2_bsr_si
  wire :I2_rst_val_dn
  wire :I2_mode_ctl
  wire :I2_si
  wire :I2_se
  wire :I2_up_open
  wire :I2_down_25
  wire :I2_sel_bypass
  wire :I167_1__TERM
  wire :I143_0__so
  wire :I143_0__por_l
  wire :I143_0__clock_dr
  wire :I143_0__update_dr
  wire :I143_0__reset_l
  wire :I143_0__hiz_l
  wire :I143_0__shift_dr
  wire :I143_0__rst_io_l
  wire :I143_0__rst_val_up
  wire :I143_0__bso
  wire :I143_0__serial_out
  wire :I143_0__bsr_si
  wire :I143_0__rst_val_dn
  wire :I143_0__mode_ctl
  wire :I143_0__si
  wire :I143_0__se
  wire :I143_0__sel_bypass
  wire :I120_1__so
  wire :I120_1__por_l
  wire :I120_1__clock_dr
  wire :I120_1__update_dr
  wire :I120_1__reset_l
  wire :I120_1__hiz_l
  wire :I120_1__shift_dr
  wire :I120_1__rst_io_l
  wire :I120_1__rst_val_up
  wire :I120_1__bso
  wire :I120_1__serial_out
  wire :I120_1__bsr_si
  wire :I120_1__rst_val_dn
  wire :I120_1__mode_ctl
  wire :I120_1__si
  wire :I120_1__se
  wire :I120_1__sel_bypass
  wire :I167_0__TERM
  wire :I120_0__por_l
  wire :I120_0__clock_dr
  wire :I120_0__update_dr
  wire :I120_0__reset_l
  wire :I120_0__hiz_l
  wire :I120_0__shift_dr
  wire :I120_0__rst_io_l
  wire :I120_0__rst_val_up
  wire :I120_0__serial_out
  wire :I120_0__bsr_si
  wire :I120_0__rst_val_dn
  wire :I120_0__mode_ctl
  wire :I120_0__si
  wire :I120_0__se
  wire :I120_0__sel_bypass
  wire :I41_2__so
  wire :I41_2__por_l
  wire :I41_2__clock_dr
  wire :I41_2__update_dr
  wire :I41_2__reset_l
  wire :I41_2__hiz_l
  wire :I41_2__shift_dr
  wire :I41_2__rst_io_l
  wire :I41_2__rst_val_up
  wire :I41_2__bso
  wire :I41_2__serial_out
  wire :I41_2__bsr_si
  wire :I41_2__rst_val_dn
  wire :I41_2__mode_ctl
  wire :I41_2__si
  wire :I41_2__se
  wire :I41_2__up_open
  wire :I41_2__down_25
  wire :I41_2__sel_bypass
  wire :I41_3__so
  wire :I41_3__por_l
  wire :I41_3__clock_dr
  wire :I41_3__update_dr
  wire :I41_3__reset_l
  wire :I41_3__hiz_l
  wire :I41_3__shift_dr
  wire :I41_3__rst_io_l
  wire :I41_3__rst_val_up
  wire :I41_3__bso
  wire :I41_3__serial_out
  wire :I41_3__bsr_si
  wire :I41_3__rst_val_dn
  wire :I41_3__mode_ctl
  wire :I41_3__si
  wire :I41_3__se
  wire :I41_3__up_open
  wire :I41_3__down_25
  wire :I41_3__sel_bypass
  wire :I163_5__TERM
  wire :I163_4__TERM
  wire :I43_so
  wire :I43_por_l
  wire :I43_clock_dr
  wire :I43_update_dr
  wire :I43_reset_l
  wire :I43_hiz_l
  wire :I43_shift_dr
  wire :I43_rst_io_l
  wire :I43_rst_val_up
  wire :I43_bso
  wire :I43_rst_val_dn
  wire :I43_mode_ctl
  wire :I43_se
  wire :I43_to_core
  wire :I43_pad_in
  wire :I43_pad_out
  wire :I43_pad_oe
  wire :I43_pad_invalid
  wire :I43_sel_bypass
  wire :I119_so
  wire :I119_por_l
  wire :I119_clock_dr
  wire :I119_update_dr
  wire :I119_reset_l
  wire :I119_hiz_l
  wire :I119_shift_dr
  wire :I119_rst_io_l
  wire :I119_rst_val_up
  wire :I119_bso
  wire :I119_bsr_si
  wire :I119_rst_val_dn
  wire :I119_mode_ctl
  wire :I119_si
  wire :I119_se
  wire :I119_up_open
  wire :I119_down_25
  wire :I119_to_core
  wire :I119_pad_in
  wire :I119_pad_out
  wire :I119_pad_oe
  wire :I119_pad_invalid
  wire :I119_sel_bypass
  wire :I166_1__TERM

  instance :I166_0_, Terminator
  port :I166_0__TERM => [:I166_0_, :TERM]

  instance :I143_1_, BwIoDtlPad
  port :vss => [:I143_1_, :bypass_enable]
  port [:I143_1_, :so] => :I143_1__so
  port :I143_1__por_l => [:I143_1_, :por_l]
  port :I143_1__clock_dr => [:I143_1_, :clock_dr]
  port :vss => [:I143_1_, :bypass_in]
  port :vss => [:I143_1_, :serial_in]
  port :I143_1__update_dr => [:I143_1_, :update_dr]
  port :ck0 => [:I143_1_, :clk]
  port :I143_1__reset_l => [:I143_1_, :reset_l]
  port :I143_1__hiz_l => [:I143_1_, :hiz_l]
  port :vss => [:I143_1_, :ps_select]
  port :vss => [:I143_1_, :out_type]
  port :I143_1__shift_dr => [:I143_1_, :shift_dr]
  port :I143_1__rst_io_l => [:I143_1_, :rst_io_l]
  port :I143_1__rst_val_up => [:I143_1_, :rst_val_up]
  port [:I143_1_, :bso] => :I143_1__bso
  port [:I143_1_, :serial_out] => :I143_1__serial_out
  port :I143_1__bsr_si => [:I143_1_, :bsr_si]
  port :I143_1__rst_val_dn => [:I143_1_, :rst_val_dn]
  port :I143_1__mode_ctl => [:I143_1_, :mode_ctl]
  port :I143_1__si => [:I143_1_, :si]
  port :vdd => [:I143_1_, :oe]
  port :j_err_i => [:I143_1_, :data]
  port :I143_1__se => [:I143_1_, :se]
  port :vss => [:I143_1_, :up_open]
  port :vss => [:I143_1_, :down_25]
  port [:I143_1_, :to_core] => :j_err_o
  port :sun_ref => [:I143_1_, :sun_ref]
  port :j_err => [:I143_1_, :pad_in]
  port [:I143_1_, :pad_out] => :j_err_out
  port [:I143_1_, :pad_oe] => :j_err_oe
  port [:I143_1_, :pad_invalid] => :j_err_invalid
  port :vddo => [:I143_1_, :vddo]
  port :cbu0 => [:I143_1_, :cbu]
  port :cbd0 => [:I143_1_, :cbd]
  port :I143_1__sel_bypass => [:I143_1_, :sel_bypass]

  instance :I2, BwIoDtlPad
  port :bypass_enable => [:I2, :bypass_enable]
  port [:I2, :so] => :I2_so
  port :I2_por_l => [:I2, :por_l]
  port :I2_clock_dr => [:I2, :clock_dr]
  port :vss => [:I2, :bypass_in]
  port :serial_in => [:I2, :serial_in]
  port :I2_update_dr => [:I2, :update_dr]
  port :ck0 => [:I2, :clk]
  port :I2_reset_l => [:I2, :reset_l]
  port :I2_hiz_l => [:I2, :hiz_l]
  port :ps_select => [:I2, :ps_select]
  port :vss => [:I2, :out_type]
  port :I2_shift_dr => [:I2, :shift_dr]
  port :I2_rst_io_l => [:I2, :rst_io_l]
  port :I2_rst_val_up => [:I2, :rst_val_up]
  port [:I2, :bso] => :I2_bso
  port [:I2, :serial_out] => :serial_out
  port :I2_bsr_si => [:I2, :bsr_si]
  port :I2_rst_val_dn => [:I2, :rst_val_dn]
  port :I2_mode_ctl => [:I2, :mode_ctl]
  port :I2_si => [:I2, :si]
  port :jad32_en => [:I2, :oe]
  port :jad32_data => [:I2, :data]
  port :I2_se => [:I2, :se]
  port :I2_up_open => [:I2, :up_open]
  port :I2_down_25 => [:I2, :down_25]
  port [:I2, :to_core] => :jad32
  port :sun_ref => [:I2, :sun_ref]
  port :j_ad => [:I2, :pad_in]
  port [:I2, :pad_out] => :j_ad_out
  port [:I2, :pad_oe] => :j_ad_oe
  port [:I2, :pad_invalid] => :j_ad_invalid
  port :vddo => [:I2, :vddo]
  port :cbu0 => [:I2, :cbu]
  port :cbd0 => [:I2, :cbd]
  port :I2_sel_bypass => [:I2, :sel_bypass]

  instance :I167_1_, Terminator
  port :I167_1__TERM => [:I167_1_, :TERM]

  instance :I141, Terminator
  port :j_req0_o => [:I141, :TERM]

  instance :I143_0_, BwIoDtlPad
  port :vss => [:I143_0_, :bypass_enable]
  port [:I143_0_, :so] => :I143_0__so
  port :I143_0__por_l => [:I143_0_, :por_l]
  port :I143_0__clock_dr => [:I143_0_, :clock_dr]
  port :vss => [:I143_0_, :bypass_in]
  port :vss => [:I143_0_, :serial_in]
  port :I143_0__update_dr => [:I143_0_, :update_dr]
  port :ck0 => [:I143_0_, :clk]
  port :I143_0__reset_l => [:I143_0_, :reset_l]
  port :I143_0__hiz_l => [:I143_0_, :hiz_l]
  port :vss => [:I143_0_, :ps_select]
  port :vss => [:I143_0_, :out_type]
  port :I143_0__shift_dr => [:I143_0_, :shift_dr]
  port :I143_0__rst_io_l => [:I143_0_, :rst_io_l]
  port :I143_0__rst_val_up => [:I143_0_, :rst_val_up]
  port [:I143_0_, :bso] => :I143_0__bso
  port [:I143_0_, :serial_out] => :I143_0__serial_out
  port :I143_0__bsr_si => [:I143_0_, :bsr_si]
  port :I143_0__rst_val_dn => [:I143_0_, :rst_val_dn]
  port :I143_0__mode_ctl => [:I143_0_, :mode_ctl]
  port :I143_0__si => [:I143_0_, :si]
  port :j_req0_en => [:I143_0_, :oe]
  port :j_req0_i => [:I143_0_, :data]
  port :I143_0__se => [:I143_0_, :se]
  port :vss => [:I143_0_, :up_open]
  port :vss => [:I143_0_, :down_25]
  port [:I143_0_, :to_core] => :j_req0_o
  port :sun_ref => [:I143_0_, :sun_ref]
  port :j_req0 => [:I143_0_, :pad_in]
  port [:I143_0_, :pad_out] => :j_req0_out
  port [:I143_0_, :pad_oe] => :j_req0_oe
  port [:I143_0_, :pad_invalid] => :j_req0_invalid
  port :vddo => [:I143_0_, :vddo]
  port :cbu0 => [:I143_0_, :cbu]
  port :cbd0 => [:I143_0_, :cbd]
  port :I143_0__sel_bypass => [:I143_0_, :sel_bypass]

  instance :I142, Terminator
  port :j_err_o => [:I142, :TERM]

  instance :I120_1_, BwIoDtlPad
  port :vss => [:I120_1_, :bypass_enable]
  port [:I120_1_, :so] => :I120_1__so
  port :I120_1__por_l => [:I120_1_, :por_l]
  port :I120_1__clock_dr => [:I120_1_, :clock_dr]
  port :vss => [:I120_1_, :bypass_in]
  port :vss => [:I120_1_, :serial_in]
  port :I120_1__update_dr => [:I120_1_, :update_dr]
  port :ck3 => [:I120_1_, :clk]
  port :I120_1__reset_l => [:I120_1_, :reset_l]
  port :I120_1__hiz_l => [:I120_1_, :hiz_l]
  port :vss => [:I120_1_, :ps_select]
  port :vss => [:I120_1_, :out_type]
  port :I120_1__shift_dr => [:I120_1_, :shift_dr]
  port :I120_1__rst_io_l => [:I120_1_, :rst_io_l]
  port :I120_1__rst_val_up => [:I120_1_, :rst_val_up]
  port [:I120_1_, :bso] => :I120_1__bso
  port [:I120_1_, :serial_out] => :I120_1__serial_out
  port :I120_1__bsr_si => [:I120_1_, :bsr_si]
  port :I120_1__rst_val_dn => [:I120_1_, :rst_val_dn]
  port :I120_1__mode_ctl => [:I120_1_, :mode_ctl]
  port :I120_1__si => [:I120_1_, :si]
  port :vss => [:I120_1_, :oe]
  port :vdd => [:I120_1_, :data]
  port :I120_1__se => [:I120_1_, :se]
  port :vss => [:I120_1_, :up_open]
  port :vss => [:I120_1_, :down_25]
  port [:I120_1_, :to_core] => :req5_l
  port :sun_ref => [:I120_1_, :sun_ref]
  port :j_req5 => [:I120_1_, :pad_in]
  port [:I120_1_, :pad_out] => :j_req5_out
  port [:I120_1_, :pad_oe] => :j_req5_oe
  port [:I120_1_, :pad_invalid] => :j_req5_invalid
  port :vddo => [:I120_1_, :vddo]
  port :cbu1 => [:I120_1_, :cbu]
  port :cbd1 => [:I120_1_, :cbd]
  port :I120_1__sel_bypass => [:I120_1_, :sel_bypass]

  instance :I167_0_, Terminator
  port :I167_0__TERM => [:I167_0_, :TERM]

  instance :I120_0_, BwIoDtlPad
  port :vss => [:I120_0_, :bypass_enable]
  port [:I120_0_, :so] => :so
  port :I120_0__por_l => [:I120_0_, :por_l]
  port :I120_0__clock_dr => [:I120_0_, :clock_dr]
  port :vss => [:I120_0_, :bypass_in]
  port :vss => [:I120_0_, :serial_in]
  port :I120_0__update_dr => [:I120_0_, :update_dr]
  port :ck3 => [:I120_0_, :clk]
  port :I120_0__reset_l => [:I120_0_, :reset_l]
  port :I120_0__hiz_l => [:I120_0_, :hiz_l]
  port :vss => [:I120_0_, :ps_select]
  port :vss => [:I120_0_, :out_type]
  port :I120_0__shift_dr => [:I120_0_, :shift_dr]
  port :I120_0__rst_io_l => [:I120_0_, :rst_io_l]
  port :I120_0__rst_val_up => [:I120_0_, :rst_val_up]
  port [:I120_0_, :bso] => :bso
  port [:I120_0_, :serial_out] => :I120_0__serial_out
  port :I120_0__bsr_si => [:I120_0_, :bsr_si]
  port :I120_0__rst_val_dn => [:I120_0_, :rst_val_dn]
  port :I120_0__mode_ctl => [:I120_0_, :mode_ctl]
  port :I120_0__si => [:I120_0_, :si]
  port :vss => [:I120_0_, :oe]
  port :vdd => [:I120_0_, :data]
  port :I120_0__se => [:I120_0_, :se]
  port :vss => [:I120_0_, :up_open]
  port :vss => [:I120_0_, :down_25]
  port [:I120_0_, :to_core] => :req4_l
  port :sun_ref => [:I120_0_, :sun_ref]
  port :j_req4 => [:I120_0_, :pad_in]
  port [:I120_0_, :pad_out] => :j_req4_out
  port [:I120_0_, :pad_oe] => :j_req4_oe
  port [:I120_0_, :pad_invalid] => :j_req4_invalid
  port :vddo => [:I120_0_, :vddo]
  port :cbu1 => [:I120_0_, :cbu]
  port :cbd1 => [:I120_0_, :cbd]
  port :I120_0__sel_bypass => [:I120_0_, :sel_bypass]

  instance :I164, Terminator
  port :net177 => [:I164, :TERM]

  instance :I165, Terminator
  port :net245 => [:I165, :TERM]

  instance :I41_2_, BwIoDtlPad
  port :vss => [:I41_2_, :bypass_enable]
  port [:I41_2_, :so] => :I41_2__so
  port :I41_2__por_l => [:I41_2_, :por_l]
  port :I41_2__clock_dr => [:I41_2_, :clock_dr]
  port :vss => [:I41_2_, :bypass_in]
  port :vss => [:I41_2_, :serial_in]
  port :I41_2__update_dr => [:I41_2_, :update_dr]
  port :ck2 => [:I41_2_, :clk]
  port :I41_2__reset_l => [:I41_2_, :reset_l]
  port :I41_2__hiz_l => [:I41_2_, :hiz_l]
  port :vss => [:I41_2_, :ps_select]
  port :vss => [:I41_2_, :out_type]
  port :I41_2__shift_dr => [:I41_2_, :shift_dr]
  port :I41_2__rst_io_l => [:I41_2_, :rst_io_l]
  port :I41_2__rst_val_up => [:I41_2_, :rst_val_up]
  port [:I41_2_, :bso] => :I41_2__bso
  port [:I41_2_, :serial_out] => :I41_2__serial_out
  port :I41_2__bsr_si => [:I41_2_, :bsr_si]
  port :I41_2__rst_val_dn => [:I41_2_, :rst_val_dn]
  port :I41_2__mode_ctl => [:I41_2_, :mode_ctl]
  port :I41_2__si => [:I41_2_, :si]
  port :vss => [:I41_2_, :oe]
  port :vdd => [:I41_2_, :data]
  port :I41_2__se => [:I41_2_, :se]
  port :I41_2__up_open => [:I41_2_, :up_open]
  port :I41_2__down_25 => [:I41_2_, :down_25]
  port [:I41_2_, :to_core] => :j_rst_l_o
  port :sun_ref => [:I41_2_, :sun_ref]
  port :j_rst_l => [:I41_2_, :pad_in]
  port [:I41_2_, :pad_out] => :j_rst_l_out
  port [:I41_2_, :pad_oe] => :j_rst_l_oe
  port [:I41_2_, :pad_invalid] => :j_rst_l_invalid
  port :vddo => [:I41_2_, :vddo]
  port :cbu1 => [:I41_2_, :cbu]
  port :cbd1 => [:I41_2_, :cbd]
  port :I41_2__sel_bypass => [:I41_2_, :sel_bypass]

  instance :I41_3_, BwIoDtlPad
  port :vss => [:I41_3_, :bypass_enable]
  port [:I41_3_, :so] => :I41_3__so
  port :I41_3__por_l => [:I41_3_, :por_l]
  port :I41_3__clock_dr => [:I41_3_, :clock_dr]
  port :vss => [:I41_3_, :bypass_in]
  port :vss => [:I41_3_, :serial_in]
  port :I41_3__update_dr => [:I41_3_, :update_dr]
  port :ck2 => [:I41_3_, :clk]
  port :I41_3__reset_l => [:I41_3_, :reset_l]
  port :I41_3__hiz_l => [:I41_3_, :hiz_l]
  port :vss => [:I41_3_, :ps_select]
  port :vss => [:I41_3_, :out_type]
  port :I41_3__shift_dr => [:I41_3_, :shift_dr]
  port :I41_3__rst_io_l => [:I41_3_, :rst_io_l]
  port :I41_3__rst_val_up => [:I41_3_, :rst_val_up]
  port [:I41_3_, :bso] => :I41_3__bso
  port [:I41_3_, :serial_out] => :I41_3__serial_out
  port :I41_3__bsr_si => [:I41_3_, :bsr_si]
  port :I41_3__rst_val_dn => [:I41_3_, :rst_val_dn]
  port :I41_3__mode_ctl => [:I41_3_, :mode_ctl]
  port :I41_3__si => [:I41_3_, :si]
  port :j_par_en => [:I41_3_, :oe]
  port :j_par_data => [:I41_3_, :data]
  port :I41_3__se => [:I41_3_, :se]
  port :I41_3__up_open => [:I41_3_, :up_open]
  port :I41_3__down_25 => [:I41_3_, :down_25]
  port [:I41_3_, :to_core] => :jpar_o
  port :sun_ref => [:I41_3_, :sun_ref]
  port :jpar => [:I41_3_, :pad_in]
  port [:I41_3_, :pad_out] => :jpar_out
  port [:I41_3_, :pad_oe] => :jpar_oe
  port [:I41_3_, :pad_invalid] => :jpar_invalid
  port :vddo => [:I41_3_, :vddo]
  port :cbu1 => [:I41_3_, :cbu]
  port :cbd1 => [:I41_3_, :cbd]
  port :I41_3__sel_bypass => [:I41_3_, :sel_bypass]

  instance :I163_5_, Terminator
  port :I163_5__TERM => [:I163_5_, :TERM]

  instance :I163_4_, Terminator
  port :I163_4__TERM => [:I163_4_, :TERM]

  instance :I190, BwU1Ckbuf30x
  port [:I190, :clk] => :ck2
  port :clk => [:I190, :rclk]

  instance :I191, BwU1Ckbuf28x
  port [:I191, :clk] => :ck3
  port :clk => [:I191, :rclk]

  instance :I43, BwIoDtlPad
  port :vss => [:I43, :bypass_enable]
  port [:I43, :so] => :I43_so
  port :I43_por_l => [:I43, :por_l]
  port :I43_clock_dr => [:I43, :clock_dr]
  port :vss => [:I43, :bypass_in]
  port :vss => [:I43, :serial_in]
  port :I43_update_dr => [:I43, :update_dr]
  port :ck0 => [:I43, :clk]
  port :I43_reset_l => [:I43, :reset_l]
  port :I43_hiz_l => [:I43, :hiz_l]
  port :vss => [:I43, :ps_select]
  port :vss => [:I43, :out_type]
  port :I43_shift_dr => [:I43, :shift_dr]
  port :I43_rst_io_l => [:I43, :rst_io_l]
  port :I43_rst_val_up => [:I43, :rst_val_up]
  port [:I43, :bso] => :I43_bso
  port [:I43, :serial_out] => :net177
  port :bsr_si => [:I43, :bsr_si]
  port :I43_rst_val_dn => [:I43, :rst_val_dn]
  port :I43_mode_ctl => [:I43, :mode_ctl]
  port :si => [:I43, :si]
  port :req1_oe => [:I43, :oe]
  port :req1_in => [:I43, :data]
  port :I43_se => [:I43, :se]
  port :vss => [:I43, :up_open]
  port :vss => [:I43, :down_25]
  port [:I43, :to_core] => :I43_to_core
  port :sun_ref => [:I43, :sun_ref]
  port :I43_pad_in => [:I43, :pad_in]
  port [:I43, :pad_out] => :I43_pad_out
  port [:I43, :pad_oe] => :I43_pad_oe
  port [:I43, :pad_invalid] => :I43_pad_invalid
  port :vddo => [:I43, :vddo]
  port :cbu0 => [:I43, :cbu]
  port :cbd0 => [:I43, :cbd]
  port :I43_sel_bypass => [:I43, :sel_bypass]

  instance :I119, BwIoDtlPad
  port :vss => [:I119, :bypass_enable]
  port [:I119, :so] => :I119_so
  port :I119_por_l => [:I119, :por_l]
  port :I119_clock_dr => [:I119, :clock_dr]
  port :vss => [:I119, :bypass_in]
  port :vss => [:I119, :serial_in]
  port :I119_update_dr => [:I119, :update_dr]
  port :ck2 => [:I119, :clk]
  port :I119_reset_l => [:I119, :reset_l]
  port :I119_hiz_l => [:I119, :hiz_l]
  port :vss => [:I119, :ps_select]
  port :vss => [:I119, :out_type]
  port :I119_shift_dr => [:I119, :shift_dr]
  port :I119_rst_io_l => [:I119, :rst_io_l]
  port :I119_rst_val_up => [:I119, :rst_val_up]
  port [:I119, :bso] => :I119_bso
  port [:I119, :serial_out] => :net245
  port :I119_bsr_si => [:I119, :bsr_si]
  port :I119_rst_val_dn => [:I119, :rst_val_dn]
  port :I119_mode_ctl => [:I119, :mode_ctl]
  port :I119_si => [:I119, :si]
  port :spare_en => [:I119, :oe]
  port :spare_core_in => [:I119, :data]
  port :I119_se => [:I119, :se]
  port :I119_up_open => [:I119, :up_open]
  port :I119_down_25 => [:I119, :down_25]
  port [:I119, :to_core] => :I119_to_core
  port :sun_ref => [:I119, :sun_ref]
  port :I119_pad_in => [:I119, :pad_in]
  port [:I119, :pad_out] => :I119_pad_out
  port [:I119, :pad_oe] => :I119_pad_oe
  port [:I119, :pad_invalid] => :I119_pad_invalid
  port :vddo => [:I119, :vddo]
  port :cbu1 => [:I119, :cbu]
  port :cbd1 => [:I119, :cbd]
  port :I119_sel_bypass => [:I119, :sel_bypass]

  instance :I166_1_, Terminator
  port :I166_1__TERM => [:I166_1_, :TERM]

  instance :I47, BwU1Ckbuf33x
  port [:I47, :clk] => :ck0
  port :clk => [:I47, :rclk]

  behavior do
    spare <= spare_in
    j_ad <= j_ad_in
    j_rst_l <= j_rst_l_in
    j_req5 <= j_req5_in
    j_req0 <= j_req0_in
    j_err <= j_err_in
    j_req4 <= j_req4_in
    jpar <= jpar_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    req1_in <= j_req1_i
    self.I166_0__TERM <= self.I41_2__serial_out
    self.I143_1__por_l <= por_l_buf[0]
    self.I143_1__clock_dr <= clock_dr_buf[0]
    self.I143_1__update_dr <= update_dr_buf[0]
    self.I143_1__reset_l <= reset_l_buf[0]
    self.I143_1__hiz_l <= hiz_l_buf[0]
    self.I143_1__shift_dr <= shift_dr_buf[0]
    self.I143_1__rst_io_l <= rst_io_l_buf[0]
    self.I143_1__rst_val_up <= rst_val_up_buf[0]
    self.I143_1__bsr_si <= self.I43_bso
    self.I143_1__rst_val_dn <= rst_val_dn_buf[0]
    self.I143_1__mode_ctl <= mode_ctl_buf[0]
    self.I143_1__si <= self.I43_so
    self.I143_1__se <= se_buf[0]
    self.I143_1__sel_bypass <= sel_bypass_buf[0]
    self.I2_por_l <= por_l_buf[0]
    self.I2_clock_dr <= clock_dr_buf[0]
    self.I2_update_dr <= update_dr_buf[0]
    self.I2_reset_l <= reset_l_buf[0]
    self.I2_hiz_l <= hiz_l_buf[0]
    self.I2_shift_dr <= shift_dr_buf[0]
    self.I2_rst_io_l <= rst_io_l_buf[0]
    self.I2_rst_val_up <= rst_val_up_buf[0]
    self.I2_bsr_si <= self.I143_0__bso
    self.I2_rst_val_dn <= rst_val_dn_buf[0]
    self.I2_mode_ctl <= mode_ctl_buf[0]
    self.I2_si <= self.I143_0__so
    self.I2_se <= se_buf[0]
    self.I2_up_open <= up_open_buf[0]
    self.I2_down_25 <= down_25_buf[0]
    self.I2_sel_bypass <= sel_bypass_buf[0]
    self.I167_1__TERM <= self.I120_1__serial_out
    self.I143_0__por_l <= por_l_buf[0]
    self.I143_0__clock_dr <= clock_dr_buf[0]
    self.I143_0__update_dr <= update_dr_buf[0]
    self.I143_0__reset_l <= reset_l_buf[0]
    self.I143_0__hiz_l <= hiz_l_buf[0]
    self.I143_0__shift_dr <= shift_dr_buf[0]
    self.I143_0__rst_io_l <= rst_io_l_buf[0]
    self.I143_0__rst_val_up <= rst_val_up_buf[0]
    self.I143_0__bsr_si <= self.I143_1__bso
    self.I143_0__rst_val_dn <= rst_val_dn_buf[0]
    self.I143_0__mode_ctl <= mode_ctl_buf[0]
    self.I143_0__si <= self.I143_1__so
    self.I143_0__se <= se_buf[0]
    self.I143_0__sel_bypass <= sel_bypass_buf[0]
    self.I120_1__por_l <= por_l_buf[1]
    self.I120_1__clock_dr <= clock_dr_buf[1]
    self.I120_1__update_dr <= update_dr_buf[1]
    self.I120_1__reset_l <= reset_l_buf[1]
    self.I120_1__hiz_l <= hiz_l_buf[1]
    self.I120_1__shift_dr <= shift_dr_buf[1]
    self.I120_1__rst_io_l <= rst_io_l_buf[1]
    self.I120_1__rst_val_up <= rst_val_up_buf[1]
    self.I120_1__bsr_si <= self.I41_2__bso
    self.I120_1__rst_val_dn <= rst_val_dn_buf[1]
    self.I120_1__mode_ctl <= mode_ctl_buf[1]
    self.I120_1__si <= self.I41_2__so
    self.I120_1__se <= se_buf[1]
    self.I120_1__sel_bypass <= sel_bypass_buf[1]
    self.I167_0__TERM <= self.I120_0__serial_out
    self.I120_0__por_l <= por_l_buf[1]
    self.I120_0__clock_dr <= clock_dr_buf[1]
    self.I120_0__update_dr <= update_dr_buf[1]
    self.I120_0__reset_l <= reset_l_buf[1]
    self.I120_0__hiz_l <= hiz_l_buf[1]
    self.I120_0__shift_dr <= shift_dr_buf[1]
    self.I120_0__rst_io_l <= rst_io_l_buf[1]
    self.I120_0__rst_val_up <= rst_val_up_buf[1]
    self.I120_0__bsr_si <= self.I120_1__bso
    self.I120_0__rst_val_dn <= rst_val_dn_buf[1]
    self.I120_0__mode_ctl <= mode_ctl_buf[1]
    self.I120_0__si <= self.I120_1__so
    self.I120_0__se <= se_buf[1]
    self.I120_0__sel_bypass <= sel_bypass_buf[1]
    self.I41_2__por_l <= por_l_buf[1]
    self.I41_2__clock_dr <= clock_dr_buf[1]
    self.I41_2__update_dr <= update_dr_buf[1]
    self.I41_2__reset_l <= reset_l_buf[1]
    self.I41_2__hiz_l <= hiz_l_buf[1]
    self.I41_2__shift_dr <= shift_dr_buf[1]
    self.I41_2__rst_io_l <= rst_io_l_buf[1]
    self.I41_2__rst_val_up <= rst_val_up_buf[1]
    self.I41_2__bsr_si <= self.I41_3__bso
    self.I41_2__rst_val_dn <= rst_val_dn_buf[1]
    self.I41_2__mode_ctl <= mode_ctl_buf[1]
    self.I41_2__si <= self.I41_3__so
    self.I41_2__se <= se_buf[1]
    self.I41_2__up_open <= up_open_buf[1]
    self.I41_2__down_25 <= down_25_buf[1]
    self.I41_2__sel_bypass <= sel_bypass_buf[1]
    self.I41_3__por_l <= por_l_buf[1]
    self.I41_3__clock_dr <= clock_dr_buf[1]
    self.I41_3__update_dr <= update_dr_buf[1]
    self.I41_3__reset_l <= reset_l_buf[1]
    self.I41_3__hiz_l <= hiz_l_buf[1]
    self.I41_3__shift_dr <= shift_dr_buf[1]
    self.I41_3__rst_io_l <= rst_io_l_buf[1]
    self.I41_3__rst_val_up <= rst_val_up_buf[1]
    self.I41_3__bsr_si <= self.I119_bso
    self.I41_3__rst_val_dn <= rst_val_dn_buf[1]
    self.I41_3__mode_ctl <= mode_ctl_buf[1]
    self.I41_3__si <= self.I119_so
    self.I41_3__se <= se_buf[1]
    self.I41_3__up_open <= up_open_buf[1]
    self.I41_3__down_25 <= down_25_buf[1]
    self.I41_3__sel_bypass <= sel_bypass_buf[1]
    self.I163_5__TERM <= self.I143_1__serial_out
    self.I163_4__TERM <= self.I143_0__serial_out
    self.I43_por_l <= por_l_buf[0]
    self.I43_clock_dr <= clock_dr_buf[0]
    self.I43_update_dr <= update_dr_buf[0]
    self.I43_reset_l <= reset_l_buf[0]
    self.I43_hiz_l <= hiz_l_buf[0]
    self.I43_shift_dr <= shift_dr_buf[0]
    self.I43_rst_io_l <= rst_io_l_buf[0]
    self.I43_rst_val_up <= rst_val_up_buf[0]
    self.I43_rst_val_dn <= rst_val_dn_buf[0]
    self.I43_mode_ctl <= mode_ctl_buf[0]
    self.I43_se <= se_buf[0]
    self.I43_pad_in <= spare[1]
    self.I43_sel_bypass <= sel_bypass_buf[0]
    self.I119_por_l <= por_l_buf[1]
    self.I119_clock_dr <= clock_dr_buf[1]
    self.I119_update_dr <= update_dr_buf[1]
    self.I119_reset_l <= reset_l_buf[1]
    self.I119_hiz_l <= hiz_l_buf[1]
    self.I119_shift_dr <= shift_dr_buf[1]
    self.I119_rst_io_l <= rst_io_l_buf[1]
    self.I119_rst_val_up <= rst_val_up_buf[1]
    self.I119_bsr_si <= self.I2_bso
    self.I119_rst_val_dn <= rst_val_dn_buf[1]
    self.I119_mode_ctl <= mode_ctl_buf[1]
    self.I119_si <= self.I2_so
    self.I119_se <= se_buf[1]
    self.I119_up_open <= up_open_buf[1]
    self.I119_down_25 <= down_25_buf[1]
    self.I119_pad_in <= spare[0]
    self.I119_sel_bypass <= sel_bypass_buf[1]
    self.I166_1__TERM <= self.I41_3__serial_out
    scan <= cat(
      self.I43_so, self.I119_so, self.I41_3__so, self.I41_2__so, self.I143_1__so, self.I143_0__so,
      self.I2_so, self.I120_1__so
    )
    bscan <= cat(
      self.I43_bso, self.I119_bso, self.I41_3__bso, self.I41_2__bso, self.I143_1__bso,
      self.I143_0__bso, self.I2_bso, self.I120_1__bso
    )
    net109 <= cat(self.I143_0__serial_out, self.I143_1__serial_out)
    net0118 <= cat(self.I120_0__serial_out, self.I120_1__serial_out)
    net0186 <= cat(self.I41_2__serial_out, self.I41_3__serial_out)
    spare_core_out <= cat(self.I43_to_core, self.I119_to_core)
    spare_out <= cat(self.I43_pad_out, self.I119_pad_out)
    spare_oe <= cat(self.I43_pad_oe, self.I119_pad_oe)
    spare_invalid <= cat(self.I43_pad_invalid, self.I119_pad_invalid)
  end
end
