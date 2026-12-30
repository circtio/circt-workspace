# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_padx11.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtl_padx11.v:22 (fixed configuration)
class BwIoDtlPadx11 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_padx11"
  end

  input :serial_in, width: 11
  output :serial_out, width: 11
  input :serial_out11
  input :ps_select_buf, width: 2
  input :bypass_en_buf, width: 2
  input :oe_buf, width: 2
  input :clk
  input :vddo
  input :cbu0, width: 8
  input :cbd0, width: 8
  input :si
  input :bsr_si
  input :data, width: 11
  input :cbd1, width: 8
  input :cbu1, width: 8
  input :pad_in, width: 11
  output :pad_out, width: 11
  output :pad_oe, width: 11
  output :pad_invalid, width: 11
  output :to_core, width: 11
  output :bso
  output :so
  input :rst_val_dn_buf, width: 2
  input :hiz_l_buf, width: 2
  input :down_25_buf, width: 2
  input :up_open_buf, width: 2
  input :se_buf, width: 2
  input :rst_val_up_buf, width: 2
  input :clock_dr_buf, width: 2
  input :sel_bypass_buf, width: 2
  input :mode_ctl_buf, width: 2
  input :reset_l_buf, width: 2
  input :rst_io_l_buf, width: 2
  input :shift_dr_buf, width: 2
  input :por_l_buf, width: 2
  input :update_dr_buf, width: 2
  input :sun_ref

  wire :pad, width: 11
  wire :vdd
  wire :vss
  wire :bscan, width: 10
  wire :scan, width: 10
  wire :ck0
  wire :ck1
  wire :ck2
  wire :ck3
  wire :dtl_7__bypass_enable
  wire :dtl_7__so
  wire :dtl_7__por_l
  wire :dtl_7__clock_dr
  wire :dtl_7__serial_in
  wire :dtl_7__update_dr
  wire :dtl_7__reset_l
  wire :dtl_7__hiz_l
  wire :dtl_7__ps_select
  wire :dtl_7__shift_dr
  wire :dtl_7__rst_io_l
  wire :dtl_7__rst_val_up
  wire :dtl_7__bso
  wire :dtl_7__serial_out
  wire :dtl_7__bsr_si
  wire :dtl_7__rst_val_dn
  wire :dtl_7__mode_ctl
  wire :dtl_7__si
  wire :dtl_7__oe
  wire :dtl_7__data
  wire :dtl_7__se
  wire :dtl_7__up_open
  wire :dtl_7__down_25
  wire :dtl_7__to_core
  wire :dtl_7__pad_in
  wire :dtl_7__pad_out
  wire :dtl_7__pad_oe
  wire :dtl_7__pad_invalid
  wire :dtl_7__sel_bypass
  wire :dtl_0__bypass_enable
  wire :dtl_0__so
  wire :dtl_0__por_l
  wire :dtl_0__clock_dr
  wire :dtl_0__bypass_in
  wire :dtl_0__serial_in
  wire :dtl_0__update_dr
  wire :dtl_0__reset_l
  wire :dtl_0__hiz_l
  wire :dtl_0__ps_select
  wire :dtl_0__shift_dr
  wire :dtl_0__rst_io_l
  wire :dtl_0__rst_val_up
  wire :dtl_0__bso
  wire :dtl_0__serial_out
  wire :dtl_0__bsr_si
  wire :dtl_0__rst_val_dn
  wire :dtl_0__mode_ctl
  wire :dtl_0__si
  wire :dtl_0__oe
  wire :dtl_0__data
  wire :dtl_0__se
  wire :dtl_0__up_open
  wire :dtl_0__down_25
  wire :dtl_0__to_core
  wire :dtl_0__pad_in
  wire :dtl_0__pad_out
  wire :dtl_0__pad_oe
  wire :dtl_0__pad_invalid
  wire :dtl_0__sel_bypass
  wire :dtl_8__bypass_enable
  wire :dtl_8__so
  wire :dtl_8__por_l
  wire :dtl_8__clock_dr
  wire :dtl_8__bypass_in
  wire :dtl_8__serial_in
  wire :dtl_8__update_dr
  wire :dtl_8__reset_l
  wire :dtl_8__hiz_l
  wire :dtl_8__ps_select
  wire :dtl_8__shift_dr
  wire :dtl_8__rst_io_l
  wire :dtl_8__rst_val_up
  wire :dtl_8__bso
  wire :dtl_8__serial_out
  wire :dtl_8__bsr_si
  wire :dtl_8__rst_val_dn
  wire :dtl_8__mode_ctl
  wire :dtl_8__si
  wire :dtl_8__oe
  wire :dtl_8__data
  wire :dtl_8__se
  wire :dtl_8__up_open
  wire :dtl_8__down_25
  wire :dtl_8__to_core
  wire :dtl_8__pad_in
  wire :dtl_8__pad_out
  wire :dtl_8__pad_oe
  wire :dtl_8__pad_invalid
  wire :dtl_8__sel_bypass
  wire :dtl_1__bypass_enable
  wire :dtl_1__por_l
  wire :dtl_1__clock_dr
  wire :dtl_1__serial_in
  wire :dtl_1__update_dr
  wire :dtl_1__reset_l
  wire :dtl_1__hiz_l
  wire :dtl_1__ps_select
  wire :dtl_1__shift_dr
  wire :dtl_1__rst_io_l
  wire :dtl_1__rst_val_up
  wire :dtl_1__serial_out
  wire :dtl_1__bsr_si
  wire :dtl_1__rst_val_dn
  wire :dtl_1__mode_ctl
  wire :dtl_1__si
  wire :dtl_1__oe
  wire :dtl_1__data
  wire :dtl_1__se
  wire :dtl_1__up_open
  wire :dtl_1__down_25
  wire :dtl_1__to_core
  wire :dtl_1__pad_in
  wire :dtl_1__pad_out
  wire :dtl_1__pad_oe
  wire :dtl_1__pad_invalid
  wire :dtl_1__sel_bypass
  wire :dtl_9__bypass_enable
  wire :dtl_9__so
  wire :dtl_9__por_l
  wire :dtl_9__clock_dr
  wire :dtl_9__bypass_in
  wire :dtl_9__update_dr
  wire :dtl_9__reset_l
  wire :dtl_9__hiz_l
  wire :dtl_9__ps_select
  wire :dtl_9__shift_dr
  wire :dtl_9__rst_io_l
  wire :dtl_9__rst_val_up
  wire :dtl_9__bso
  wire :dtl_9__serial_out
  wire :dtl_9__rst_val_dn
  wire :dtl_9__mode_ctl
  wire :dtl_9__oe
  wire :dtl_9__data
  wire :dtl_9__se
  wire :dtl_9__up_open
  wire :dtl_9__down_25
  wire :dtl_9__to_core
  wire :dtl_9__pad_in
  wire :dtl_9__pad_out
  wire :dtl_9__pad_oe
  wire :dtl_9__pad_invalid
  wire :dtl_9__sel_bypass
  wire :dtl_2__bypass_enable
  wire :dtl_2__so
  wire :dtl_2__por_l
  wire :dtl_2__clock_dr
  wire :dtl_2__bypass_in
  wire :dtl_2__serial_in
  wire :dtl_2__update_dr
  wire :dtl_2__reset_l
  wire :dtl_2__hiz_l
  wire :dtl_2__ps_select
  wire :dtl_2__shift_dr
  wire :dtl_2__rst_io_l
  wire :dtl_2__rst_val_up
  wire :dtl_2__bso
  wire :dtl_2__serial_out
  wire :dtl_2__bsr_si
  wire :dtl_2__rst_val_dn
  wire :dtl_2__mode_ctl
  wire :dtl_2__si
  wire :dtl_2__oe
  wire :dtl_2__data
  wire :dtl_2__se
  wire :dtl_2__up_open
  wire :dtl_2__down_25
  wire :dtl_2__to_core
  wire :dtl_2__pad_in
  wire :dtl_2__pad_out
  wire :dtl_2__pad_oe
  wire :dtl_2__pad_invalid
  wire :dtl_2__sel_bypass
  wire :dtl_3__bypass_enable
  wire :dtl_3__so
  wire :dtl_3__por_l
  wire :dtl_3__clock_dr
  wire :dtl_3__serial_in
  wire :dtl_3__update_dr
  wire :dtl_3__reset_l
  wire :dtl_3__hiz_l
  wire :dtl_3__ps_select
  wire :dtl_3__shift_dr
  wire :dtl_3__rst_io_l
  wire :dtl_3__rst_val_up
  wire :dtl_3__bso
  wire :dtl_3__serial_out
  wire :dtl_3__bsr_si
  wire :dtl_3__rst_val_dn
  wire :dtl_3__mode_ctl
  wire :dtl_3__si
  wire :dtl_3__oe
  wire :dtl_3__data
  wire :dtl_3__se
  wire :dtl_3__up_open
  wire :dtl_3__down_25
  wire :dtl_3__to_core
  wire :dtl_3__pad_in
  wire :dtl_3__pad_out
  wire :dtl_3__pad_oe
  wire :dtl_3__pad_invalid
  wire :dtl_3__sel_bypass
  wire :dtl_4__bypass_enable
  wire :dtl_4__so
  wire :dtl_4__por_l
  wire :dtl_4__clock_dr
  wire :dtl_4__bypass_in
  wire :dtl_4__serial_in
  wire :dtl_4__update_dr
  wire :dtl_4__reset_l
  wire :dtl_4__hiz_l
  wire :dtl_4__ps_select
  wire :dtl_4__shift_dr
  wire :dtl_4__rst_io_l
  wire :dtl_4__rst_val_up
  wire :dtl_4__bso
  wire :dtl_4__serial_out
  wire :dtl_4__bsr_si
  wire :dtl_4__rst_val_dn
  wire :dtl_4__mode_ctl
  wire :dtl_4__si
  wire :dtl_4__oe
  wire :dtl_4__data
  wire :dtl_4__se
  wire :dtl_4__up_open
  wire :dtl_4__down_25
  wire :dtl_4__to_core
  wire :dtl_4__pad_in
  wire :dtl_4__pad_out
  wire :dtl_4__pad_oe
  wire :dtl_4__pad_invalid
  wire :dtl_4__sel_bypass
  wire :dtl_5__bypass_enable
  wire :dtl_5__so
  wire :dtl_5__por_l
  wire :dtl_5__clock_dr
  wire :dtl_5__serial_in
  wire :dtl_5__update_dr
  wire :dtl_5__reset_l
  wire :dtl_5__hiz_l
  wire :dtl_5__ps_select
  wire :dtl_5__shift_dr
  wire :dtl_5__rst_io_l
  wire :dtl_5__rst_val_up
  wire :dtl_5__bso
  wire :dtl_5__serial_out
  wire :dtl_5__bsr_si
  wire :dtl_5__rst_val_dn
  wire :dtl_5__mode_ctl
  wire :dtl_5__si
  wire :dtl_5__oe
  wire :dtl_5__data
  wire :dtl_5__se
  wire :dtl_5__up_open
  wire :dtl_5__down_25
  wire :dtl_5__to_core
  wire :dtl_5__pad_in
  wire :dtl_5__pad_out
  wire :dtl_5__pad_oe
  wire :dtl_5__pad_invalid
  wire :dtl_5__sel_bypass
  wire :dtl_10__bypass_enable
  wire :dtl_10__so
  wire :dtl_10__por_l
  wire :dtl_10__clock_dr
  wire :dtl_10__bypass_in
  wire :dtl_10__update_dr
  wire :dtl_10__reset_l
  wire :dtl_10__hiz_l
  wire :dtl_10__ps_select
  wire :dtl_10__shift_dr
  wire :dtl_10__rst_io_l
  wire :dtl_10__rst_val_up
  wire :dtl_10__bso
  wire :dtl_10__serial_out
  wire :dtl_10__bsr_si
  wire :dtl_10__rst_val_dn
  wire :dtl_10__mode_ctl
  wire :dtl_10__si
  wire :dtl_10__oe
  wire :dtl_10__data
  wire :dtl_10__se
  wire :dtl_10__up_open
  wire :dtl_10__down_25
  wire :dtl_10__to_core
  wire :dtl_10__pad_in
  wire :dtl_10__pad_out
  wire :dtl_10__pad_oe
  wire :dtl_10__pad_invalid
  wire :dtl_10__sel_bypass
  wire :dtl_6__bypass_enable
  wire :dtl_6__so
  wire :dtl_6__por_l
  wire :dtl_6__clock_dr
  wire :dtl_6__bypass_in
  wire :dtl_6__serial_in
  wire :dtl_6__update_dr
  wire :dtl_6__reset_l
  wire :dtl_6__hiz_l
  wire :dtl_6__ps_select
  wire :dtl_6__shift_dr
  wire :dtl_6__rst_io_l
  wire :dtl_6__rst_val_up
  wire :dtl_6__bso
  wire :dtl_6__serial_out
  wire :dtl_6__bsr_si
  wire :dtl_6__rst_val_dn
  wire :dtl_6__mode_ctl
  wire :dtl_6__si
  wire :dtl_6__oe
  wire :dtl_6__data
  wire :dtl_6__se
  wire :dtl_6__up_open
  wire :dtl_6__down_25
  wire :dtl_6__to_core
  wire :dtl_6__pad_in
  wire :dtl_6__pad_out
  wire :dtl_6__pad_oe
  wire :dtl_6__pad_invalid
  wire :dtl_6__sel_bypass

  instance :dtl_7_, BwIoDtlPad
  port :dtl_7__bypass_enable => [:dtl_7_, :bypass_enable]
  port [:dtl_7_, :so] => :dtl_7__so
  port :dtl_7__por_l => [:dtl_7_, :por_l]
  port :dtl_7__clock_dr => [:dtl_7_, :clock_dr]
  port :vss => [:dtl_7_, :bypass_in]
  port :dtl_7__serial_in => [:dtl_7_, :serial_in]
  port :dtl_7__update_dr => [:dtl_7_, :update_dr]
  port :ck2 => [:dtl_7_, :clk]
  port :dtl_7__reset_l => [:dtl_7_, :reset_l]
  port :dtl_7__hiz_l => [:dtl_7_, :hiz_l]
  port :dtl_7__ps_select => [:dtl_7_, :ps_select]
  port :vss => [:dtl_7_, :out_type]
  port :dtl_7__shift_dr => [:dtl_7_, :shift_dr]
  port :dtl_7__rst_io_l => [:dtl_7_, :rst_io_l]
  port :dtl_7__rst_val_up => [:dtl_7_, :rst_val_up]
  port [:dtl_7_, :bso] => :dtl_7__bso
  port [:dtl_7_, :serial_out] => :dtl_7__serial_out
  port :dtl_7__bsr_si => [:dtl_7_, :bsr_si]
  port :dtl_7__rst_val_dn => [:dtl_7_, :rst_val_dn]
  port :dtl_7__mode_ctl => [:dtl_7_, :mode_ctl]
  port :dtl_7__si => [:dtl_7_, :si]
  port :dtl_7__oe => [:dtl_7_, :oe]
  port :dtl_7__data => [:dtl_7_, :data]
  port :dtl_7__se => [:dtl_7_, :se]
  port :dtl_7__up_open => [:dtl_7_, :up_open]
  port :dtl_7__down_25 => [:dtl_7_, :down_25]
  port [:dtl_7_, :to_core] => :dtl_7__to_core
  port :sun_ref => [:dtl_7_, :sun_ref]
  port :dtl_7__pad_in => [:dtl_7_, :pad_in]
  port [:dtl_7_, :pad_out] => :dtl_7__pad_out
  port [:dtl_7_, :pad_oe] => :dtl_7__pad_oe
  port [:dtl_7_, :pad_invalid] => :dtl_7__pad_invalid
  port :vddo => [:dtl_7_, :vddo]
  port :cbu1 => [:dtl_7_, :cbu]
  port :cbd1 => [:dtl_7_, :cbd]
  port :dtl_7__sel_bypass => [:dtl_7_, :sel_bypass]

  instance :dtl_0_, BwIoDtlPad
  port :dtl_0__bypass_enable => [:dtl_0_, :bypass_enable]
  port [:dtl_0_, :so] => :dtl_0__so
  port :dtl_0__por_l => [:dtl_0_, :por_l]
  port :dtl_0__clock_dr => [:dtl_0_, :clock_dr]
  port :dtl_0__bypass_in => [:dtl_0_, :bypass_in]
  port :dtl_0__serial_in => [:dtl_0_, :serial_in]
  port :dtl_0__update_dr => [:dtl_0_, :update_dr]
  port :ck3 => [:dtl_0_, :clk]
  port :dtl_0__reset_l => [:dtl_0_, :reset_l]
  port :dtl_0__hiz_l => [:dtl_0_, :hiz_l]
  port :dtl_0__ps_select => [:dtl_0_, :ps_select]
  port :vdd => [:dtl_0_, :out_type]
  port :dtl_0__shift_dr => [:dtl_0_, :shift_dr]
  port :dtl_0__rst_io_l => [:dtl_0_, :rst_io_l]
  port :dtl_0__rst_val_up => [:dtl_0_, :rst_val_up]
  port [:dtl_0_, :bso] => :dtl_0__bso
  port [:dtl_0_, :serial_out] => :dtl_0__serial_out
  port :dtl_0__bsr_si => [:dtl_0_, :bsr_si]
  port :dtl_0__rst_val_dn => [:dtl_0_, :rst_val_dn]
  port :dtl_0__mode_ctl => [:dtl_0_, :mode_ctl]
  port :dtl_0__si => [:dtl_0_, :si]
  port :dtl_0__oe => [:dtl_0_, :oe]
  port :dtl_0__data => [:dtl_0_, :data]
  port :dtl_0__se => [:dtl_0_, :se]
  port :dtl_0__up_open => [:dtl_0_, :up_open]
  port :dtl_0__down_25 => [:dtl_0_, :down_25]
  port [:dtl_0_, :to_core] => :dtl_0__to_core
  port :sun_ref => [:dtl_0_, :sun_ref]
  port :dtl_0__pad_in => [:dtl_0_, :pad_in]
  port [:dtl_0_, :pad_out] => :dtl_0__pad_out
  port [:dtl_0_, :pad_oe] => :dtl_0__pad_oe
  port [:dtl_0_, :pad_invalid] => :dtl_0__pad_invalid
  port :vddo => [:dtl_0_, :vddo]
  port :cbu1 => [:dtl_0_, :cbu]
  port :cbd1 => [:dtl_0_, :cbd]
  port :dtl_0__sel_bypass => [:dtl_0_, :sel_bypass]

  instance :dtl_8_, BwIoDtlPad
  port :dtl_8__bypass_enable => [:dtl_8_, :bypass_enable]
  port [:dtl_8_, :so] => :dtl_8__so
  port :dtl_8__por_l => [:dtl_8_, :por_l]
  port :dtl_8__clock_dr => [:dtl_8_, :clock_dr]
  port :dtl_8__bypass_in => [:dtl_8_, :bypass_in]
  port :dtl_8__serial_in => [:dtl_8_, :serial_in]
  port :dtl_8__update_dr => [:dtl_8_, :update_dr]
  port :ck2 => [:dtl_8_, :clk]
  port :dtl_8__reset_l => [:dtl_8_, :reset_l]
  port :dtl_8__hiz_l => [:dtl_8_, :hiz_l]
  port :dtl_8__ps_select => [:dtl_8_, :ps_select]
  port :vdd => [:dtl_8_, :out_type]
  port :dtl_8__shift_dr => [:dtl_8_, :shift_dr]
  port :dtl_8__rst_io_l => [:dtl_8_, :rst_io_l]
  port :dtl_8__rst_val_up => [:dtl_8_, :rst_val_up]
  port [:dtl_8_, :bso] => :dtl_8__bso
  port [:dtl_8_, :serial_out] => :dtl_8__serial_out
  port :dtl_8__bsr_si => [:dtl_8_, :bsr_si]
  port :dtl_8__rst_val_dn => [:dtl_8_, :rst_val_dn]
  port :dtl_8__mode_ctl => [:dtl_8_, :mode_ctl]
  port :dtl_8__si => [:dtl_8_, :si]
  port :dtl_8__oe => [:dtl_8_, :oe]
  port :dtl_8__data => [:dtl_8_, :data]
  port :dtl_8__se => [:dtl_8_, :se]
  port :dtl_8__up_open => [:dtl_8_, :up_open]
  port :dtl_8__down_25 => [:dtl_8_, :down_25]
  port [:dtl_8_, :to_core] => :dtl_8__to_core
  port :sun_ref => [:dtl_8_, :sun_ref]
  port :dtl_8__pad_in => [:dtl_8_, :pad_in]
  port [:dtl_8_, :pad_out] => :dtl_8__pad_out
  port [:dtl_8_, :pad_oe] => :dtl_8__pad_oe
  port [:dtl_8_, :pad_invalid] => :dtl_8__pad_invalid
  port :vddo => [:dtl_8_, :vddo]
  port :cbu1 => [:dtl_8_, :cbu]
  port :cbd1 => [:dtl_8_, :cbd]
  port :dtl_8__sel_bypass => [:dtl_8_, :sel_bypass]

  instance :dtl_1_, BwIoDtlPad
  port :dtl_1__bypass_enable => [:dtl_1_, :bypass_enable]
  port [:dtl_1_, :so] => :so
  port :dtl_1__por_l => [:dtl_1_, :por_l]
  port :dtl_1__clock_dr => [:dtl_1_, :clock_dr]
  port :vss => [:dtl_1_, :bypass_in]
  port :dtl_1__serial_in => [:dtl_1_, :serial_in]
  port :dtl_1__update_dr => [:dtl_1_, :update_dr]
  port :ck3 => [:dtl_1_, :clk]
  port :dtl_1__reset_l => [:dtl_1_, :reset_l]
  port :dtl_1__hiz_l => [:dtl_1_, :hiz_l]
  port :dtl_1__ps_select => [:dtl_1_, :ps_select]
  port :vss => [:dtl_1_, :out_type]
  port :dtl_1__shift_dr => [:dtl_1_, :shift_dr]
  port :dtl_1__rst_io_l => [:dtl_1_, :rst_io_l]
  port :dtl_1__rst_val_up => [:dtl_1_, :rst_val_up]
  port [:dtl_1_, :bso] => :bso
  port [:dtl_1_, :serial_out] => :dtl_1__serial_out
  port :dtl_1__bsr_si => [:dtl_1_, :bsr_si]
  port :dtl_1__rst_val_dn => [:dtl_1_, :rst_val_dn]
  port :dtl_1__mode_ctl => [:dtl_1_, :mode_ctl]
  port :dtl_1__si => [:dtl_1_, :si]
  port :dtl_1__oe => [:dtl_1_, :oe]
  port :dtl_1__data => [:dtl_1_, :data]
  port :dtl_1__se => [:dtl_1_, :se]
  port :dtl_1__up_open => [:dtl_1_, :up_open]
  port :dtl_1__down_25 => [:dtl_1_, :down_25]
  port [:dtl_1_, :to_core] => :dtl_1__to_core
  port :sun_ref => [:dtl_1_, :sun_ref]
  port :dtl_1__pad_in => [:dtl_1_, :pad_in]
  port [:dtl_1_, :pad_out] => :dtl_1__pad_out
  port [:dtl_1_, :pad_oe] => :dtl_1__pad_oe
  port [:dtl_1_, :pad_invalid] => :dtl_1__pad_invalid
  port :vddo => [:dtl_1_, :vddo]
  port :cbu1 => [:dtl_1_, :cbu]
  port :cbd1 => [:dtl_1_, :cbd]
  port :dtl_1__sel_bypass => [:dtl_1_, :sel_bypass]

  instance :dtl_9_, BwIoDtlPad
  port :dtl_9__bypass_enable => [:dtl_9_, :bypass_enable]
  port [:dtl_9_, :so] => :dtl_9__so
  port :dtl_9__por_l => [:dtl_9_, :por_l]
  port :dtl_9__clock_dr => [:dtl_9_, :clock_dr]
  port :dtl_9__bypass_in => [:dtl_9_, :bypass_in]
  port :vss => [:dtl_9_, :serial_in]
  port :dtl_9__update_dr => [:dtl_9_, :update_dr]
  port :ck0 => [:dtl_9_, :clk]
  port :dtl_9__reset_l => [:dtl_9_, :reset_l]
  port :dtl_9__hiz_l => [:dtl_9_, :hiz_l]
  port :dtl_9__ps_select => [:dtl_9_, :ps_select]
  port :vss => [:dtl_9_, :out_type]
  port :dtl_9__shift_dr => [:dtl_9_, :shift_dr]
  port :dtl_9__rst_io_l => [:dtl_9_, :rst_io_l]
  port :dtl_9__rst_val_up => [:dtl_9_, :rst_val_up]
  port [:dtl_9_, :bso] => :dtl_9__bso
  port [:dtl_9_, :serial_out] => :dtl_9__serial_out
  port :bsr_si => [:dtl_9_, :bsr_si]
  port :dtl_9__rst_val_dn => [:dtl_9_, :rst_val_dn]
  port :dtl_9__mode_ctl => [:dtl_9_, :mode_ctl]
  port :si => [:dtl_9_, :si]
  port :dtl_9__oe => [:dtl_9_, :oe]
  port :dtl_9__data => [:dtl_9_, :data]
  port :dtl_9__se => [:dtl_9_, :se]
  port :dtl_9__up_open => [:dtl_9_, :up_open]
  port :dtl_9__down_25 => [:dtl_9_, :down_25]
  port [:dtl_9_, :to_core] => :dtl_9__to_core
  port :sun_ref => [:dtl_9_, :sun_ref]
  port :dtl_9__pad_in => [:dtl_9_, :pad_in]
  port [:dtl_9_, :pad_out] => :dtl_9__pad_out
  port [:dtl_9_, :pad_oe] => :dtl_9__pad_oe
  port [:dtl_9_, :pad_invalid] => :dtl_9__pad_invalid
  port :vddo => [:dtl_9_, :vddo]
  port :cbu0 => [:dtl_9_, :cbu]
  port :cbd0 => [:dtl_9_, :cbd]
  port :dtl_9__sel_bypass => [:dtl_9_, :sel_bypass]

  instance :dtl_2_, BwIoDtlPad
  port :dtl_2__bypass_enable => [:dtl_2_, :bypass_enable]
  port [:dtl_2_, :so] => :dtl_2__so
  port :dtl_2__por_l => [:dtl_2_, :por_l]
  port :dtl_2__clock_dr => [:dtl_2_, :clock_dr]
  port :dtl_2__bypass_in => [:dtl_2_, :bypass_in]
  port :dtl_2__serial_in => [:dtl_2_, :serial_in]
  port :dtl_2__update_dr => [:dtl_2_, :update_dr]
  port :ck1 => [:dtl_2_, :clk]
  port :dtl_2__reset_l => [:dtl_2_, :reset_l]
  port :dtl_2__hiz_l => [:dtl_2_, :hiz_l]
  port :dtl_2__ps_select => [:dtl_2_, :ps_select]
  port :vdd => [:dtl_2_, :out_type]
  port :dtl_2__shift_dr => [:dtl_2_, :shift_dr]
  port :dtl_2__rst_io_l => [:dtl_2_, :rst_io_l]
  port :dtl_2__rst_val_up => [:dtl_2_, :rst_val_up]
  port [:dtl_2_, :bso] => :dtl_2__bso
  port [:dtl_2_, :serial_out] => :dtl_2__serial_out
  port :dtl_2__bsr_si => [:dtl_2_, :bsr_si]
  port :dtl_2__rst_val_dn => [:dtl_2_, :rst_val_dn]
  port :dtl_2__mode_ctl => [:dtl_2_, :mode_ctl]
  port :dtl_2__si => [:dtl_2_, :si]
  port :dtl_2__oe => [:dtl_2_, :oe]
  port :dtl_2__data => [:dtl_2_, :data]
  port :dtl_2__se => [:dtl_2_, :se]
  port :dtl_2__up_open => [:dtl_2_, :up_open]
  port :dtl_2__down_25 => [:dtl_2_, :down_25]
  port [:dtl_2_, :to_core] => :dtl_2__to_core
  port :sun_ref => [:dtl_2_, :sun_ref]
  port :dtl_2__pad_in => [:dtl_2_, :pad_in]
  port [:dtl_2_, :pad_out] => :dtl_2__pad_out
  port [:dtl_2_, :pad_oe] => :dtl_2__pad_oe
  port [:dtl_2_, :pad_invalid] => :dtl_2__pad_invalid
  port :vddo => [:dtl_2_, :vddo]
  port :cbu0 => [:dtl_2_, :cbu]
  port :cbd0 => [:dtl_2_, :cbd]
  port :dtl_2__sel_bypass => [:dtl_2_, :sel_bypass]

  instance :dtl_3_, BwIoDtlPad
  port :dtl_3__bypass_enable => [:dtl_3_, :bypass_enable]
  port [:dtl_3_, :so] => :dtl_3__so
  port :dtl_3__por_l => [:dtl_3_, :por_l]
  port :dtl_3__clock_dr => [:dtl_3_, :clock_dr]
  port :vss => [:dtl_3_, :bypass_in]
  port :dtl_3__serial_in => [:dtl_3_, :serial_in]
  port :dtl_3__update_dr => [:dtl_3_, :update_dr]
  port :ck1 => [:dtl_3_, :clk]
  port :dtl_3__reset_l => [:dtl_3_, :reset_l]
  port :dtl_3__hiz_l => [:dtl_3_, :hiz_l]
  port :dtl_3__ps_select => [:dtl_3_, :ps_select]
  port :vss => [:dtl_3_, :out_type]
  port :dtl_3__shift_dr => [:dtl_3_, :shift_dr]
  port :dtl_3__rst_io_l => [:dtl_3_, :rst_io_l]
  port :dtl_3__rst_val_up => [:dtl_3_, :rst_val_up]
  port [:dtl_3_, :bso] => :dtl_3__bso
  port [:dtl_3_, :serial_out] => :dtl_3__serial_out
  port :dtl_3__bsr_si => [:dtl_3_, :bsr_si]
  port :dtl_3__rst_val_dn => [:dtl_3_, :rst_val_dn]
  port :dtl_3__mode_ctl => [:dtl_3_, :mode_ctl]
  port :dtl_3__si => [:dtl_3_, :si]
  port :dtl_3__oe => [:dtl_3_, :oe]
  port :dtl_3__data => [:dtl_3_, :data]
  port :dtl_3__se => [:dtl_3_, :se]
  port :dtl_3__up_open => [:dtl_3_, :up_open]
  port :dtl_3__down_25 => [:dtl_3_, :down_25]
  port [:dtl_3_, :to_core] => :dtl_3__to_core
  port :sun_ref => [:dtl_3_, :sun_ref]
  port :dtl_3__pad_in => [:dtl_3_, :pad_in]
  port [:dtl_3_, :pad_out] => :dtl_3__pad_out
  port [:dtl_3_, :pad_oe] => :dtl_3__pad_oe
  port [:dtl_3_, :pad_invalid] => :dtl_3__pad_invalid
  port :vddo => [:dtl_3_, :vddo]
  port :cbu0 => [:dtl_3_, :cbu]
  port :cbd0 => [:dtl_3_, :cbd]
  port :dtl_3__sel_bypass => [:dtl_3_, :sel_bypass]

  instance :dtl_4_, BwIoDtlPad
  port :dtl_4__bypass_enable => [:dtl_4_, :bypass_enable]
  port [:dtl_4_, :so] => :dtl_4__so
  port :dtl_4__por_l => [:dtl_4_, :por_l]
  port :dtl_4__clock_dr => [:dtl_4_, :clock_dr]
  port :dtl_4__bypass_in => [:dtl_4_, :bypass_in]
  port :dtl_4__serial_in => [:dtl_4_, :serial_in]
  port :dtl_4__update_dr => [:dtl_4_, :update_dr]
  port :ck2 => [:dtl_4_, :clk]
  port :dtl_4__reset_l => [:dtl_4_, :reset_l]
  port :dtl_4__hiz_l => [:dtl_4_, :hiz_l]
  port :dtl_4__ps_select => [:dtl_4_, :ps_select]
  port :vdd => [:dtl_4_, :out_type]
  port :dtl_4__shift_dr => [:dtl_4_, :shift_dr]
  port :dtl_4__rst_io_l => [:dtl_4_, :rst_io_l]
  port :dtl_4__rst_val_up => [:dtl_4_, :rst_val_up]
  port [:dtl_4_, :bso] => :dtl_4__bso
  port [:dtl_4_, :serial_out] => :dtl_4__serial_out
  port :dtl_4__bsr_si => [:dtl_4_, :bsr_si]
  port :dtl_4__rst_val_dn => [:dtl_4_, :rst_val_dn]
  port :dtl_4__mode_ctl => [:dtl_4_, :mode_ctl]
  port :dtl_4__si => [:dtl_4_, :si]
  port :dtl_4__oe => [:dtl_4_, :oe]
  port :dtl_4__data => [:dtl_4_, :data]
  port :dtl_4__se => [:dtl_4_, :se]
  port :dtl_4__up_open => [:dtl_4_, :up_open]
  port :dtl_4__down_25 => [:dtl_4_, :down_25]
  port [:dtl_4_, :to_core] => :dtl_4__to_core
  port :sun_ref => [:dtl_4_, :sun_ref]
  port :dtl_4__pad_in => [:dtl_4_, :pad_in]
  port [:dtl_4_, :pad_out] => :dtl_4__pad_out
  port [:dtl_4_, :pad_oe] => :dtl_4__pad_oe
  port [:dtl_4_, :pad_invalid] => :dtl_4__pad_invalid
  port :vddo => [:dtl_4_, :vddo]
  port :cbu1 => [:dtl_4_, :cbu]
  port :cbd1 => [:dtl_4_, :cbd]
  port :dtl_4__sel_bypass => [:dtl_4_, :sel_bypass]

  instance :I43, BwU1Ckbuf28x
  port [:I43, :clk] => :ck3
  port :clk => [:I43, :rclk]

  instance :dtl_5_, BwIoDtlPad
  port :dtl_5__bypass_enable => [:dtl_5_, :bypass_enable]
  port [:dtl_5_, :so] => :dtl_5__so
  port :dtl_5__por_l => [:dtl_5_, :por_l]
  port :dtl_5__clock_dr => [:dtl_5_, :clock_dr]
  port :vss => [:dtl_5_, :bypass_in]
  port :dtl_5__serial_in => [:dtl_5_, :serial_in]
  port :dtl_5__update_dr => [:dtl_5_, :update_dr]
  port :ck1 => [:dtl_5_, :clk]
  port :dtl_5__reset_l => [:dtl_5_, :reset_l]
  port :dtl_5__hiz_l => [:dtl_5_, :hiz_l]
  port :dtl_5__ps_select => [:dtl_5_, :ps_select]
  port :vss => [:dtl_5_, :out_type]
  port :dtl_5__shift_dr => [:dtl_5_, :shift_dr]
  port :dtl_5__rst_io_l => [:dtl_5_, :rst_io_l]
  port :dtl_5__rst_val_up => [:dtl_5_, :rst_val_up]
  port [:dtl_5_, :bso] => :dtl_5__bso
  port [:dtl_5_, :serial_out] => :dtl_5__serial_out
  port :dtl_5__bsr_si => [:dtl_5_, :bsr_si]
  port :dtl_5__rst_val_dn => [:dtl_5_, :rst_val_dn]
  port :dtl_5__mode_ctl => [:dtl_5_, :mode_ctl]
  port :dtl_5__si => [:dtl_5_, :si]
  port :dtl_5__oe => [:dtl_5_, :oe]
  port :dtl_5__data => [:dtl_5_, :data]
  port :dtl_5__se => [:dtl_5_, :se]
  port :dtl_5__up_open => [:dtl_5_, :up_open]
  port :dtl_5__down_25 => [:dtl_5_, :down_25]
  port [:dtl_5_, :to_core] => :dtl_5__to_core
  port :sun_ref => [:dtl_5_, :sun_ref]
  port :dtl_5__pad_in => [:dtl_5_, :pad_in]
  port [:dtl_5_, :pad_out] => :dtl_5__pad_out
  port [:dtl_5_, :pad_oe] => :dtl_5__pad_oe
  port [:dtl_5_, :pad_invalid] => :dtl_5__pad_invalid
  port :vddo => [:dtl_5_, :vddo]
  port :cbu0 => [:dtl_5_, :cbu]
  port :cbd0 => [:dtl_5_, :cbd]
  port :dtl_5__sel_bypass => [:dtl_5_, :sel_bypass]

  instance :I46, BwU1Ckbuf30x
  port [:I46, :clk] => :ck1
  port :clk => [:I46, :rclk]

  instance :I47, BwU1Ckbuf30x
  port [:I47, :clk] => :ck2
  port :clk => [:I47, :rclk]

  instance :I48, BwU1Ckbuf30x
  port [:I48, :clk] => :ck0
  port :clk => [:I48, :rclk]

  instance :dtl_10_, BwIoDtlPad
  port :dtl_10__bypass_enable => [:dtl_10_, :bypass_enable]
  port [:dtl_10_, :so] => :dtl_10__so
  port :dtl_10__por_l => [:dtl_10_, :por_l]
  port :dtl_10__clock_dr => [:dtl_10_, :clock_dr]
  port :dtl_10__bypass_in => [:dtl_10_, :bypass_in]
  port :serial_out11 => [:dtl_10_, :serial_in]
  port :dtl_10__update_dr => [:dtl_10_, :update_dr]
  port :ck0 => [:dtl_10_, :clk]
  port :dtl_10__reset_l => [:dtl_10_, :reset_l]
  port :dtl_10__hiz_l => [:dtl_10_, :hiz_l]
  port :dtl_10__ps_select => [:dtl_10_, :ps_select]
  port :vdd => [:dtl_10_, :out_type]
  port :dtl_10__shift_dr => [:dtl_10_, :shift_dr]
  port :dtl_10__rst_io_l => [:dtl_10_, :rst_io_l]
  port :dtl_10__rst_val_up => [:dtl_10_, :rst_val_up]
  port [:dtl_10_, :bso] => :dtl_10__bso
  port [:dtl_10_, :serial_out] => :dtl_10__serial_out
  port :dtl_10__bsr_si => [:dtl_10_, :bsr_si]
  port :dtl_10__rst_val_dn => [:dtl_10_, :rst_val_dn]
  port :dtl_10__mode_ctl => [:dtl_10_, :mode_ctl]
  port :dtl_10__si => [:dtl_10_, :si]
  port :dtl_10__oe => [:dtl_10_, :oe]
  port :dtl_10__data => [:dtl_10_, :data]
  port :dtl_10__se => [:dtl_10_, :se]
  port :dtl_10__up_open => [:dtl_10_, :up_open]
  port :dtl_10__down_25 => [:dtl_10_, :down_25]
  port [:dtl_10_, :to_core] => :dtl_10__to_core
  port :sun_ref => [:dtl_10_, :sun_ref]
  port :dtl_10__pad_in => [:dtl_10_, :pad_in]
  port [:dtl_10_, :pad_out] => :dtl_10__pad_out
  port [:dtl_10_, :pad_oe] => :dtl_10__pad_oe
  port [:dtl_10_, :pad_invalid] => :dtl_10__pad_invalid
  port :vddo => [:dtl_10_, :vddo]
  port :cbu0 => [:dtl_10_, :cbu]
  port :cbd0 => [:dtl_10_, :cbd]
  port :dtl_10__sel_bypass => [:dtl_10_, :sel_bypass]

  instance :dtl_6_, BwIoDtlPad
  port :dtl_6__bypass_enable => [:dtl_6_, :bypass_enable]
  port [:dtl_6_, :so] => :dtl_6__so
  port :dtl_6__por_l => [:dtl_6_, :por_l]
  port :dtl_6__clock_dr => [:dtl_6_, :clock_dr]
  port :dtl_6__bypass_in => [:dtl_6_, :bypass_in]
  port :dtl_6__serial_in => [:dtl_6_, :serial_in]
  port :dtl_6__update_dr => [:dtl_6_, :update_dr]
  port :ck0 => [:dtl_6_, :clk]
  port :dtl_6__reset_l => [:dtl_6_, :reset_l]
  port :dtl_6__hiz_l => [:dtl_6_, :hiz_l]
  port :dtl_6__ps_select => [:dtl_6_, :ps_select]
  port :vdd => [:dtl_6_, :out_type]
  port :dtl_6__shift_dr => [:dtl_6_, :shift_dr]
  port :dtl_6__rst_io_l => [:dtl_6_, :rst_io_l]
  port :dtl_6__rst_val_up => [:dtl_6_, :rst_val_up]
  port [:dtl_6_, :bso] => :dtl_6__bso
  port [:dtl_6_, :serial_out] => :dtl_6__serial_out
  port :dtl_6__bsr_si => [:dtl_6_, :bsr_si]
  port :dtl_6__rst_val_dn => [:dtl_6_, :rst_val_dn]
  port :dtl_6__mode_ctl => [:dtl_6_, :mode_ctl]
  port :dtl_6__si => [:dtl_6_, :si]
  port :dtl_6__oe => [:dtl_6_, :oe]
  port :dtl_6__data => [:dtl_6_, :data]
  port :dtl_6__se => [:dtl_6_, :se]
  port :dtl_6__up_open => [:dtl_6_, :up_open]
  port :dtl_6__down_25 => [:dtl_6_, :down_25]
  port [:dtl_6_, :to_core] => :dtl_6__to_core
  port :sun_ref => [:dtl_6_, :sun_ref]
  port :dtl_6__pad_in => [:dtl_6_, :pad_in]
  port [:dtl_6_, :pad_out] => :dtl_6__pad_out
  port [:dtl_6_, :pad_oe] => :dtl_6__pad_oe
  port [:dtl_6_, :pad_invalid] => :dtl_6__pad_invalid
  port :vddo => [:dtl_6_, :vddo]
  port :cbu0 => [:dtl_6_, :cbu]
  port :cbd0 => [:dtl_6_, :cbd]
  port :dtl_6__sel_bypass => [:dtl_6_, :sel_bypass]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    dtl_7__bypass_enable <= bypass_en_buf[1]
    dtl_7__por_l <= por_l_buf[1]
    dtl_7__clock_dr <= clock_dr_buf[1]
    dtl_7__serial_in <= serial_in[7]
    dtl_7__update_dr <= update_dr_buf[1]
    dtl_7__reset_l <= reset_l_buf[1]
    dtl_7__hiz_l <= hiz_l_buf[1]
    dtl_7__ps_select <= ps_select_buf[1]
    dtl_7__shift_dr <= shift_dr_buf[1]
    dtl_7__rst_io_l <= rst_io_l_buf[1]
    dtl_7__rst_val_up <= rst_val_up_buf[1]
    dtl_7__bsr_si <= dtl_3__bso
    dtl_7__rst_val_dn <= rst_val_dn_buf[1]
    dtl_7__mode_ctl <= mode_ctl_buf[1]
    dtl_7__si <= dtl_3__so
    dtl_7__oe <= oe_buf[1]
    dtl_7__data <= data[7]
    dtl_7__se <= se_buf[1]
    dtl_7__up_open <= up_open_buf[1]
    dtl_7__down_25 <= down_25_buf[1]
    dtl_7__pad_in <= pad[7]
    dtl_7__sel_bypass <= sel_bypass_buf[1]
    dtl_0__bypass_enable <= bypass_en_buf[1]
    dtl_0__por_l <= por_l_buf[1]
    dtl_0__clock_dr <= clock_dr_buf[1]
    dtl_0__bypass_in <= dtl_1__serial_out
    dtl_0__serial_in <= serial_in[0]
    dtl_0__update_dr <= update_dr_buf[1]
    dtl_0__reset_l <= reset_l_buf[1]
    dtl_0__hiz_l <= hiz_l_buf[1]
    dtl_0__ps_select <= ps_select_buf[1]
    dtl_0__shift_dr <= shift_dr_buf[1]
    dtl_0__rst_io_l <= rst_io_l_buf[1]
    dtl_0__rst_val_up <= rst_val_up_buf[1]
    dtl_0__bsr_si <= dtl_4__bso
    dtl_0__rst_val_dn <= rst_val_dn_buf[1]
    dtl_0__mode_ctl <= mode_ctl_buf[1]
    dtl_0__si <= dtl_4__so
    dtl_0__oe <= oe_buf[1]
    dtl_0__data <= data[0]
    dtl_0__se <= se_buf[1]
    dtl_0__up_open <= up_open_buf[1]
    dtl_0__down_25 <= down_25_buf[1]
    dtl_0__pad_in <= pad[0]
    dtl_0__sel_bypass <= sel_bypass_buf[1]
    dtl_8__bypass_enable <= bypass_en_buf[1]
    dtl_8__por_l <= por_l_buf[1]
    dtl_8__clock_dr <= clock_dr_buf[1]
    dtl_8__bypass_in <= dtl_9__serial_out
    dtl_8__serial_in <= serial_in[8]
    dtl_8__update_dr <= update_dr_buf[1]
    dtl_8__reset_l <= reset_l_buf[1]
    dtl_8__hiz_l <= hiz_l_buf[1]
    dtl_8__ps_select <= ps_select_buf[1]
    dtl_8__shift_dr <= shift_dr_buf[1]
    dtl_8__rst_io_l <= rst_io_l_buf[1]
    dtl_8__rst_val_up <= rst_val_up_buf[1]
    dtl_8__bsr_si <= dtl_7__bso
    dtl_8__rst_val_dn <= rst_val_dn_buf[1]
    dtl_8__mode_ctl <= mode_ctl_buf[1]
    dtl_8__si <= dtl_7__so
    dtl_8__oe <= oe_buf[1]
    dtl_8__data <= data[8]
    dtl_8__se <= se_buf[1]
    dtl_8__up_open <= up_open_buf[1]
    dtl_8__down_25 <= down_25_buf[1]
    dtl_8__pad_in <= pad[8]
    dtl_8__sel_bypass <= sel_bypass_buf[1]
    dtl_1__bypass_enable <= bypass_en_buf[1]
    dtl_1__por_l <= por_l_buf[1]
    dtl_1__clock_dr <= clock_dr_buf[1]
    dtl_1__serial_in <= serial_in[1]
    dtl_1__update_dr <= update_dr_buf[1]
    dtl_1__reset_l <= reset_l_buf[1]
    dtl_1__hiz_l <= hiz_l_buf[1]
    dtl_1__ps_select <= ps_select_buf[1]
    dtl_1__shift_dr <= shift_dr_buf[1]
    dtl_1__rst_io_l <= rst_io_l_buf[1]
    dtl_1__rst_val_up <= rst_val_up_buf[1]
    dtl_1__bsr_si <= dtl_0__bso
    dtl_1__rst_val_dn <= rst_val_dn_buf[1]
    dtl_1__mode_ctl <= mode_ctl_buf[1]
    dtl_1__si <= dtl_0__so
    dtl_1__oe <= oe_buf[1]
    dtl_1__data <= data[1]
    dtl_1__se <= se_buf[1]
    dtl_1__up_open <= up_open_buf[1]
    dtl_1__down_25 <= down_25_buf[1]
    dtl_1__pad_in <= pad[1]
    dtl_1__sel_bypass <= sel_bypass_buf[1]
    dtl_9__bypass_enable <= bypass_en_buf[0]
    dtl_9__por_l <= por_l_buf[0]
    dtl_9__clock_dr <= clock_dr_buf[0]
    dtl_9__bypass_in <= serial_in[9]
    dtl_9__update_dr <= update_dr_buf[0]
    dtl_9__reset_l <= reset_l_buf[0]
    dtl_9__hiz_l <= hiz_l_buf[0]
    dtl_9__ps_select <= ps_select_buf[0]
    dtl_9__shift_dr <= shift_dr_buf[0]
    dtl_9__rst_io_l <= rst_io_l_buf[0]
    dtl_9__rst_val_up <= rst_val_up_buf[0]
    dtl_9__rst_val_dn <= rst_val_dn_buf[0]
    dtl_9__mode_ctl <= mode_ctl_buf[0]
    dtl_9__oe <= oe_buf[0]
    dtl_9__data <= data[9]
    dtl_9__se <= se_buf[0]
    dtl_9__up_open <= up_open_buf[0]
    dtl_9__down_25 <= down_25_buf[0]
    dtl_9__pad_in <= pad[9]
    dtl_9__sel_bypass <= sel_bypass_buf[0]
    dtl_2__bypass_enable <= bypass_en_buf[0]
    dtl_2__por_l <= por_l_buf[0]
    dtl_2__clock_dr <= clock_dr_buf[0]
    dtl_2__bypass_in <= dtl_3__serial_out
    dtl_2__serial_in <= serial_in[2]
    dtl_2__update_dr <= update_dr_buf[0]
    dtl_2__reset_l <= reset_l_buf[0]
    dtl_2__hiz_l <= hiz_l_buf[0]
    dtl_2__ps_select <= ps_select_buf[0]
    dtl_2__shift_dr <= shift_dr_buf[0]
    dtl_2__rst_io_l <= rst_io_l_buf[0]
    dtl_2__rst_val_up <= rst_val_up_buf[0]
    dtl_2__bsr_si <= dtl_6__bso
    dtl_2__rst_val_dn <= rst_val_dn_buf[0]
    dtl_2__mode_ctl <= mode_ctl_buf[0]
    dtl_2__si <= dtl_6__so
    dtl_2__oe <= oe_buf[0]
    dtl_2__data <= data[2]
    dtl_2__se <= se_buf[0]
    dtl_2__up_open <= up_open_buf[0]
    dtl_2__down_25 <= down_25_buf[0]
    dtl_2__pad_in <= pad[2]
    dtl_2__sel_bypass <= sel_bypass_buf[0]
    dtl_3__bypass_enable <= bypass_en_buf[0]
    dtl_3__por_l <= por_l_buf[0]
    dtl_3__clock_dr <= clock_dr_buf[0]
    dtl_3__serial_in <= serial_in[3]
    dtl_3__update_dr <= update_dr_buf[0]
    dtl_3__reset_l <= reset_l_buf[0]
    dtl_3__hiz_l <= hiz_l_buf[0]
    dtl_3__ps_select <= ps_select_buf[0]
    dtl_3__shift_dr <= shift_dr_buf[0]
    dtl_3__rst_io_l <= rst_io_l_buf[0]
    dtl_3__rst_val_up <= rst_val_up_buf[0]
    dtl_3__bsr_si <= dtl_2__bso
    dtl_3__rst_val_dn <= rst_val_dn_buf[0]
    dtl_3__mode_ctl <= mode_ctl_buf[0]
    dtl_3__si <= dtl_2__so
    dtl_3__oe <= oe_buf[0]
    dtl_3__data <= data[3]
    dtl_3__se <= se_buf[0]
    dtl_3__up_open <= up_open_buf[0]
    dtl_3__down_25 <= down_25_buf[0]
    dtl_3__pad_in <= pad[3]
    dtl_3__sel_bypass <= sel_bypass_buf[0]
    dtl_4__bypass_enable <= bypass_en_buf[1]
    dtl_4__por_l <= por_l_buf[1]
    dtl_4__clock_dr <= clock_dr_buf[1]
    dtl_4__bypass_in <= dtl_5__serial_out
    dtl_4__serial_in <= serial_in[4]
    dtl_4__update_dr <= update_dr_buf[1]
    dtl_4__reset_l <= reset_l_buf[1]
    dtl_4__hiz_l <= hiz_l_buf[1]
    dtl_4__ps_select <= ps_select_buf[1]
    dtl_4__shift_dr <= shift_dr_buf[1]
    dtl_4__rst_io_l <= rst_io_l_buf[1]
    dtl_4__rst_val_up <= rst_val_up_buf[1]
    dtl_4__bsr_si <= dtl_8__bso
    dtl_4__rst_val_dn <= rst_val_dn_buf[1]
    dtl_4__mode_ctl <= mode_ctl_buf[1]
    dtl_4__si <= dtl_8__so
    dtl_4__oe <= oe_buf[1]
    dtl_4__data <= data[4]
    dtl_4__se <= se_buf[1]
    dtl_4__up_open <= up_open_buf[1]
    dtl_4__down_25 <= down_25_buf[1]
    dtl_4__pad_in <= pad[4]
    dtl_4__sel_bypass <= sel_bypass_buf[1]
    dtl_5__bypass_enable <= bypass_en_buf[0]
    dtl_5__por_l <= por_l_buf[0]
    dtl_5__clock_dr <= clock_dr_buf[0]
    dtl_5__serial_in <= serial_in[5]
    dtl_5__update_dr <= update_dr_buf[0]
    dtl_5__reset_l <= reset_l_buf[0]
    dtl_5__hiz_l <= hiz_l_buf[0]
    dtl_5__ps_select <= ps_select_buf[0]
    dtl_5__shift_dr <= shift_dr_buf[0]
    dtl_5__rst_io_l <= rst_io_l_buf[0]
    dtl_5__rst_val_up <= rst_val_up_buf[0]
    dtl_5__bsr_si <= dtl_10__bso
    dtl_5__rst_val_dn <= rst_val_dn_buf[0]
    dtl_5__mode_ctl <= mode_ctl_buf[0]
    dtl_5__si <= dtl_10__so
    dtl_5__oe <= oe_buf[0]
    dtl_5__data <= data[5]
    dtl_5__se <= se_buf[0]
    dtl_5__up_open <= up_open_buf[0]
    dtl_5__down_25 <= down_25_buf[0]
    dtl_5__pad_in <= pad[5]
    dtl_5__sel_bypass <= sel_bypass_buf[0]
    dtl_10__bypass_enable <= bypass_en_buf[0]
    dtl_10__por_l <= por_l_buf[0]
    dtl_10__clock_dr <= clock_dr_buf[0]
    dtl_10__bypass_in <= serial_in[10]
    dtl_10__update_dr <= update_dr_buf[0]
    dtl_10__reset_l <= reset_l_buf[0]
    dtl_10__hiz_l <= hiz_l_buf[0]
    dtl_10__ps_select <= ps_select_buf[0]
    dtl_10__shift_dr <= shift_dr_buf[0]
    dtl_10__rst_io_l <= rst_io_l_buf[0]
    dtl_10__rst_val_up <= rst_val_up_buf[0]
    dtl_10__bsr_si <= dtl_9__bso
    dtl_10__rst_val_dn <= rst_val_dn_buf[0]
    dtl_10__mode_ctl <= mode_ctl_buf[0]
    dtl_10__si <= dtl_9__so
    dtl_10__oe <= oe_buf[0]
    dtl_10__data <= data[10]
    dtl_10__se <= se_buf[0]
    dtl_10__up_open <= up_open_buf[0]
    dtl_10__down_25 <= down_25_buf[0]
    dtl_10__pad_in <= pad[10]
    dtl_10__sel_bypass <= sel_bypass_buf[0]
    dtl_6__bypass_enable <= bypass_en_buf[0]
    dtl_6__por_l <= por_l_buf[0]
    dtl_6__clock_dr <= clock_dr_buf[0]
    dtl_6__bypass_in <= dtl_7__serial_out
    dtl_6__serial_in <= serial_in[6]
    dtl_6__update_dr <= update_dr_buf[0]
    dtl_6__reset_l <= reset_l_buf[0]
    dtl_6__hiz_l <= hiz_l_buf[0]
    dtl_6__ps_select <= ps_select_buf[0]
    dtl_6__shift_dr <= shift_dr_buf[0]
    dtl_6__rst_io_l <= rst_io_l_buf[0]
    dtl_6__rst_val_up <= rst_val_up_buf[0]
    dtl_6__bsr_si <= dtl_5__bso
    dtl_6__rst_val_dn <= rst_val_dn_buf[0]
    dtl_6__mode_ctl <= mode_ctl_buf[0]
    dtl_6__si <= dtl_5__so
    dtl_6__oe <= oe_buf[0]
    dtl_6__data <= data[6]
    dtl_6__se <= se_buf[0]
    dtl_6__up_open <= up_open_buf[0]
    dtl_6__down_25 <= down_25_buf[0]
    dtl_6__pad_in <= pad[6]
    dtl_6__sel_bypass <= sel_bypass_buf[0]
    scan <= cat(
      dtl_10__so, dtl_9__so, dtl_8__so, dtl_7__so, dtl_6__so, dtl_5__so, dtl_4__so, dtl_3__so,
      dtl_2__so, dtl_0__so
    )
    bscan <= cat(
      dtl_10__bso, dtl_9__bso, dtl_8__bso, dtl_7__bso, dtl_6__bso, dtl_5__bso, dtl_4__bso, dtl_3__bso,
      dtl_2__bso, dtl_0__bso
    )
    serial_out <= cat(
      dtl_10__serial_out, dtl_9__serial_out, dtl_8__serial_out, dtl_7__serial_out, dtl_6__serial_out,
      dtl_5__serial_out, dtl_4__serial_out, dtl_3__serial_out, dtl_2__serial_out, dtl_1__serial_out,
      dtl_0__serial_out
    )
    to_core <= cat(
      dtl_10__to_core, dtl_9__to_core, dtl_8__to_core, dtl_7__to_core, dtl_6__to_core, dtl_5__to_core,
      dtl_4__to_core, dtl_3__to_core, dtl_2__to_core, dtl_1__to_core, dtl_0__to_core
    )
    pad_out <= cat(
      dtl_10__pad_out, dtl_9__pad_out, dtl_8__pad_out, dtl_7__pad_out, dtl_6__pad_out, dtl_5__pad_out,
      dtl_4__pad_out, dtl_3__pad_out, dtl_2__pad_out, dtl_1__pad_out, dtl_0__pad_out
    )
    pad_oe <= cat(
      dtl_10__pad_oe, dtl_9__pad_oe, dtl_8__pad_oe, dtl_7__pad_oe, dtl_6__pad_oe, dtl_5__pad_oe,
      dtl_4__pad_oe, dtl_3__pad_oe, dtl_2__pad_oe, dtl_1__pad_oe, dtl_0__pad_oe
    )
    pad_invalid <= cat(
      dtl_10__pad_invalid, dtl_9__pad_invalid, dtl_8__pad_invalid, dtl_7__pad_invalid,
      dtl_6__pad_invalid, dtl_5__pad_invalid, dtl_4__pad_invalid, dtl_3__pad_invalid,
      dtl_2__pad_invalid, dtl_1__pad_invalid, dtl_0__pad_invalid
    )
  end
end
