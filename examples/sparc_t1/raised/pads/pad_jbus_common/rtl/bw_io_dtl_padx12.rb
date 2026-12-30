# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_padx12.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtl_padx12.v:22 (fixed configuration)
class BwIoDtlPadx12 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_padx12"
  end

  input :ps_select_buf, width: 2
  input :bypass_en_buf, width: 2
  output :serial_out, width: 12
  input :serial_in, width: 12
  output :bso
  output :to_core, width: 12
  output :so
  input :pad_in, width: 12
  output :pad_out, width: 12
  output :pad_oe, width: 12
  output :pad_invalid, width: 12
  input :por_l_buf, width: 2
  input :oe_buf, width: 2
  input :reset_l_buf, width: 2
  input :update_dr_buf, width: 2
  input :cbu1, width: 8
  input :cbd1, width: 8
  input :up_open_buf, width: 2
  input :bsr_si
  input :mode_ctl_buf, width: 2
  input :se_buf, width: 2
  input :shift_dr_buf, width: 2
  input :hiz_l_buf, width: 2
  input :si
  input :rst_val_dn_buf, width: 2
  input :down_25_buf, width: 2
  input :clk
  input :data, width: 12
  input :clock_dr_buf, width: 2
  input :rst_val_up_buf, width: 2
  input :sel_bypass_buf, width: 2
  input :vddo
  input :cbu0, width: 8
  input :cbd0, width: 8
  input :sun_ref
  input :rst_io_l_buf, width: 2

  wire :pad, width: 12
  wire :vdd
  wire :vss
  wire :bscan, width: 11
  wire :scan, width: 11
  wire :ck0
  wire :ck1
  wire :ck2
  wire :ck3
  wire :DTL_0__bypass_enable
  wire :DTL_0__so
  wire :DTL_0__por_l
  wire :DTL_0__clock_dr
  wire :DTL_0__bypass_in
  wire :DTL_0__serial_in
  wire :DTL_0__update_dr
  wire :DTL_0__reset_l
  wire :DTL_0__hiz_l
  wire :DTL_0__ps_select
  wire :DTL_0__shift_dr
  wire :DTL_0__rst_io_l
  wire :DTL_0__rst_val_up
  wire :DTL_0__bso
  wire :DTL_0__serial_out
  wire :DTL_0__bsr_si
  wire :DTL_0__rst_val_dn
  wire :DTL_0__mode_ctl
  wire :DTL_0__si
  wire :DTL_0__oe
  wire :DTL_0__data
  wire :DTL_0__se
  wire :DTL_0__up_open
  wire :DTL_0__down_25
  wire :DTL_0__to_core
  wire :DTL_0__pad_in
  wire :DTL_0__pad_out
  wire :DTL_0__pad_oe
  wire :DTL_0__pad_invalid
  wire :DTL_0__sel_bypass
  wire :DTL_8__bypass_enable
  wire :DTL_8__so
  wire :DTL_8__por_l
  wire :DTL_8__clock_dr
  wire :DTL_8__bypass_in
  wire :DTL_8__serial_in
  wire :DTL_8__update_dr
  wire :DTL_8__reset_l
  wire :DTL_8__hiz_l
  wire :DTL_8__ps_select
  wire :DTL_8__shift_dr
  wire :DTL_8__rst_io_l
  wire :DTL_8__rst_val_up
  wire :DTL_8__bso
  wire :DTL_8__serial_out
  wire :DTL_8__bsr_si
  wire :DTL_8__rst_val_dn
  wire :DTL_8__mode_ctl
  wire :DTL_8__si
  wire :DTL_8__oe
  wire :DTL_8__data
  wire :DTL_8__se
  wire :DTL_8__up_open
  wire :DTL_8__down_25
  wire :DTL_8__to_core
  wire :DTL_8__pad_in
  wire :DTL_8__pad_out
  wire :DTL_8__pad_oe
  wire :DTL_8__pad_invalid
  wire :DTL_8__sel_bypass
  wire :DTL_1__bypass_enable
  wire :DTL_1__por_l
  wire :DTL_1__clock_dr
  wire :DTL_1__serial_in
  wire :DTL_1__update_dr
  wire :DTL_1__reset_l
  wire :DTL_1__hiz_l
  wire :DTL_1__ps_select
  wire :DTL_1__shift_dr
  wire :DTL_1__rst_io_l
  wire :DTL_1__rst_val_up
  wire :DTL_1__serial_out
  wire :DTL_1__bsr_si
  wire :DTL_1__rst_val_dn
  wire :DTL_1__mode_ctl
  wire :DTL_1__si
  wire :DTL_1__oe
  wire :DTL_1__data
  wire :DTL_1__se
  wire :DTL_1__up_open
  wire :DTL_1__down_25
  wire :DTL_1__to_core
  wire :DTL_1__pad_in
  wire :DTL_1__pad_out
  wire :DTL_1__pad_oe
  wire :DTL_1__pad_invalid
  wire :DTL_1__sel_bypass
  wire :DTL_9__bypass_enable
  wire :DTL_9__so
  wire :DTL_9__por_l
  wire :DTL_9__clock_dr
  wire :DTL_9__serial_in
  wire :DTL_9__update_dr
  wire :DTL_9__reset_l
  wire :DTL_9__hiz_l
  wire :DTL_9__ps_select
  wire :DTL_9__shift_dr
  wire :DTL_9__rst_io_l
  wire :DTL_9__rst_val_up
  wire :DTL_9__bso
  wire :DTL_9__serial_out
  wire :DTL_9__bsr_si
  wire :DTL_9__rst_val_dn
  wire :DTL_9__mode_ctl
  wire :DTL_9__si
  wire :DTL_9__oe
  wire :DTL_9__data
  wire :DTL_9__se
  wire :DTL_9__up_open
  wire :DTL_9__down_25
  wire :DTL_9__to_core
  wire :DTL_9__pad_in
  wire :DTL_9__pad_out
  wire :DTL_9__pad_oe
  wire :DTL_9__pad_invalid
  wire :DTL_9__sel_bypass
  wire :DTL_2__bypass_enable
  wire :DTL_2__so
  wire :DTL_2__por_l
  wire :DTL_2__clock_dr
  wire :DTL_2__bypass_in
  wire :DTL_2__serial_in
  wire :DTL_2__update_dr
  wire :DTL_2__reset_l
  wire :DTL_2__hiz_l
  wire :DTL_2__ps_select
  wire :DTL_2__shift_dr
  wire :DTL_2__rst_io_l
  wire :DTL_2__rst_val_up
  wire :DTL_2__bso
  wire :DTL_2__serial_out
  wire :DTL_2__bsr_si
  wire :DTL_2__rst_val_dn
  wire :DTL_2__mode_ctl
  wire :DTL_2__si
  wire :DTL_2__oe
  wire :DTL_2__data
  wire :DTL_2__se
  wire :DTL_2__up_open
  wire :DTL_2__down_25
  wire :DTL_2__to_core
  wire :DTL_2__pad_in
  wire :DTL_2__pad_out
  wire :DTL_2__pad_oe
  wire :DTL_2__pad_invalid
  wire :DTL_2__sel_bypass
  wire :DTL_3__bypass_enable
  wire :DTL_3__so
  wire :DTL_3__por_l
  wire :DTL_3__clock_dr
  wire :DTL_3__serial_in
  wire :DTL_3__update_dr
  wire :DTL_3__reset_l
  wire :DTL_3__hiz_l
  wire :DTL_3__ps_select
  wire :DTL_3__shift_dr
  wire :DTL_3__rst_io_l
  wire :DTL_3__rst_val_up
  wire :DTL_3__bso
  wire :DTL_3__serial_out
  wire :DTL_3__bsr_si
  wire :DTL_3__rst_val_dn
  wire :DTL_3__mode_ctl
  wire :DTL_3__si
  wire :DTL_3__oe
  wire :DTL_3__data
  wire :DTL_3__se
  wire :DTL_3__up_open
  wire :DTL_3__down_25
  wire :DTL_3__to_core
  wire :DTL_3__pad_in
  wire :DTL_3__pad_out
  wire :DTL_3__pad_oe
  wire :DTL_3__pad_invalid
  wire :DTL_3__sel_bypass
  wire :DTL_11__bypass_enable
  wire :DTL_11__so
  wire :DTL_11__por_l
  wire :DTL_11__clock_dr
  wire :DTL_11__serial_in
  wire :DTL_11__update_dr
  wire :DTL_11__reset_l
  wire :DTL_11__hiz_l
  wire :DTL_11__ps_select
  wire :DTL_11__shift_dr
  wire :DTL_11__rst_io_l
  wire :DTL_11__rst_val_up
  wire :DTL_11__bso
  wire :DTL_11__serial_out
  wire :DTL_11__bsr_si
  wire :DTL_11__rst_val_dn
  wire :DTL_11__mode_ctl
  wire :DTL_11__si
  wire :DTL_11__oe
  wire :DTL_11__data
  wire :DTL_11__se
  wire :DTL_11__up_open
  wire :DTL_11__down_25
  wire :DTL_11__to_core
  wire :DTL_11__pad_in
  wire :DTL_11__pad_out
  wire :DTL_11__pad_oe
  wire :DTL_11__pad_invalid
  wire :DTL_11__sel_bypass
  wire :DTL_4__bypass_enable
  wire :DTL_4__so
  wire :DTL_4__por_l
  wire :DTL_4__clock_dr
  wire :DTL_4__bypass_in
  wire :DTL_4__serial_in
  wire :DTL_4__update_dr
  wire :DTL_4__reset_l
  wire :DTL_4__hiz_l
  wire :DTL_4__ps_select
  wire :DTL_4__shift_dr
  wire :DTL_4__rst_io_l
  wire :DTL_4__rst_val_up
  wire :DTL_4__bso
  wire :DTL_4__serial_out
  wire :DTL_4__bsr_si
  wire :DTL_4__rst_val_dn
  wire :DTL_4__mode_ctl
  wire :DTL_4__si
  wire :DTL_4__oe
  wire :DTL_4__data
  wire :DTL_4__se
  wire :DTL_4__up_open
  wire :DTL_4__down_25
  wire :DTL_4__to_core
  wire :DTL_4__pad_in
  wire :DTL_4__pad_out
  wire :DTL_4__pad_oe
  wire :DTL_4__pad_invalid
  wire :DTL_4__sel_bypass
  wire :DTL_10__bypass_enable
  wire :DTL_10__so
  wire :DTL_10__por_l
  wire :DTL_10__clock_dr
  wire :DTL_10__bypass_in
  wire :DTL_10__serial_in
  wire :DTL_10__update_dr
  wire :DTL_10__reset_l
  wire :DTL_10__hiz_l
  wire :DTL_10__ps_select
  wire :DTL_10__shift_dr
  wire :DTL_10__rst_io_l
  wire :DTL_10__rst_val_up
  wire :DTL_10__bso
  wire :DTL_10__serial_out
  wire :DTL_10__rst_val_dn
  wire :DTL_10__mode_ctl
  wire :DTL_10__oe
  wire :DTL_10__data
  wire :DTL_10__se
  wire :DTL_10__up_open
  wire :DTL_10__down_25
  wire :DTL_10__to_core
  wire :DTL_10__pad_in
  wire :DTL_10__pad_out
  wire :DTL_10__pad_oe
  wire :DTL_10__pad_invalid
  wire :DTL_10__sel_bypass
  wire :DTL_5__bypass_enable
  wire :DTL_5__so
  wire :DTL_5__por_l
  wire :DTL_5__clock_dr
  wire :DTL_5__serial_in
  wire :DTL_5__update_dr
  wire :DTL_5__reset_l
  wire :DTL_5__hiz_l
  wire :DTL_5__ps_select
  wire :DTL_5__shift_dr
  wire :DTL_5__rst_io_l
  wire :DTL_5__rst_val_up
  wire :DTL_5__bso
  wire :DTL_5__serial_out
  wire :DTL_5__bsr_si
  wire :DTL_5__rst_val_dn
  wire :DTL_5__mode_ctl
  wire :DTL_5__si
  wire :DTL_5__oe
  wire :DTL_5__data
  wire :DTL_5__se
  wire :DTL_5__up_open
  wire :DTL_5__down_25
  wire :DTL_5__to_core
  wire :DTL_5__pad_in
  wire :DTL_5__pad_out
  wire :DTL_5__pad_oe
  wire :DTL_5__pad_invalid
  wire :DTL_5__sel_bypass
  wire :DTL_6__bypass_enable
  wire :DTL_6__so
  wire :DTL_6__por_l
  wire :DTL_6__clock_dr
  wire :DTL_6__bypass_in
  wire :DTL_6__serial_in
  wire :DTL_6__update_dr
  wire :DTL_6__reset_l
  wire :DTL_6__hiz_l
  wire :DTL_6__ps_select
  wire :DTL_6__shift_dr
  wire :DTL_6__rst_io_l
  wire :DTL_6__rst_val_up
  wire :DTL_6__bso
  wire :DTL_6__serial_out
  wire :DTL_6__bsr_si
  wire :DTL_6__rst_val_dn
  wire :DTL_6__mode_ctl
  wire :DTL_6__si
  wire :DTL_6__oe
  wire :DTL_6__data
  wire :DTL_6__se
  wire :DTL_6__up_open
  wire :DTL_6__down_25
  wire :DTL_6__to_core
  wire :DTL_6__pad_in
  wire :DTL_6__pad_out
  wire :DTL_6__pad_oe
  wire :DTL_6__pad_invalid
  wire :DTL_6__sel_bypass
  wire :DTL_7__bypass_enable
  wire :DTL_7__so
  wire :DTL_7__por_l
  wire :DTL_7__clock_dr
  wire :DTL_7__serial_in
  wire :DTL_7__update_dr
  wire :DTL_7__reset_l
  wire :DTL_7__hiz_l
  wire :DTL_7__ps_select
  wire :DTL_7__shift_dr
  wire :DTL_7__rst_io_l
  wire :DTL_7__rst_val_up
  wire :DTL_7__bso
  wire :DTL_7__serial_out
  wire :DTL_7__bsr_si
  wire :DTL_7__rst_val_dn
  wire :DTL_7__mode_ctl
  wire :DTL_7__si
  wire :DTL_7__oe
  wire :DTL_7__data
  wire :DTL_7__se
  wire :DTL_7__up_open
  wire :DTL_7__down_25
  wire :DTL_7__to_core
  wire :DTL_7__pad_in
  wire :DTL_7__pad_out
  wire :DTL_7__pad_oe
  wire :DTL_7__pad_invalid
  wire :DTL_7__sel_bypass

  instance :DTL_0_, BwIoDtlPad
  port :DTL_0__bypass_enable => [:DTL_0_, :bypass_enable]
  port [:DTL_0_, :so] => :DTL_0__so
  port :DTL_0__por_l => [:DTL_0_, :por_l]
  port :DTL_0__clock_dr => [:DTL_0_, :clock_dr]
  port :DTL_0__bypass_in => [:DTL_0_, :bypass_in]
  port :DTL_0__serial_in => [:DTL_0_, :serial_in]
  port :DTL_0__update_dr => [:DTL_0_, :update_dr]
  port :ck3 => [:DTL_0_, :clk]
  port :DTL_0__reset_l => [:DTL_0_, :reset_l]
  port :DTL_0__hiz_l => [:DTL_0_, :hiz_l]
  port :DTL_0__ps_select => [:DTL_0_, :ps_select]
  port :vdd => [:DTL_0_, :out_type]
  port :DTL_0__shift_dr => [:DTL_0_, :shift_dr]
  port :DTL_0__rst_io_l => [:DTL_0_, :rst_io_l]
  port :DTL_0__rst_val_up => [:DTL_0_, :rst_val_up]
  port [:DTL_0_, :bso] => :DTL_0__bso
  port [:DTL_0_, :serial_out] => :DTL_0__serial_out
  port :DTL_0__bsr_si => [:DTL_0_, :bsr_si]
  port :DTL_0__rst_val_dn => [:DTL_0_, :rst_val_dn]
  port :DTL_0__mode_ctl => [:DTL_0_, :mode_ctl]
  port :DTL_0__si => [:DTL_0_, :si]
  port :DTL_0__oe => [:DTL_0_, :oe]
  port :DTL_0__data => [:DTL_0_, :data]
  port :DTL_0__se => [:DTL_0_, :se]
  port :DTL_0__up_open => [:DTL_0_, :up_open]
  port :DTL_0__down_25 => [:DTL_0_, :down_25]
  port [:DTL_0_, :to_core] => :DTL_0__to_core
  port :sun_ref => [:DTL_0_, :sun_ref]
  port :DTL_0__pad_in => [:DTL_0_, :pad_in]
  port [:DTL_0_, :pad_out] => :DTL_0__pad_out
  port [:DTL_0_, :pad_oe] => :DTL_0__pad_oe
  port [:DTL_0_, :pad_invalid] => :DTL_0__pad_invalid
  port :vddo => [:DTL_0_, :vddo]
  port :cbu1 => [:DTL_0_, :cbu]
  port :cbd1 => [:DTL_0_, :cbd]
  port :DTL_0__sel_bypass => [:DTL_0_, :sel_bypass]

  instance :DTL_8_, BwIoDtlPad
  port :DTL_8__bypass_enable => [:DTL_8_, :bypass_enable]
  port [:DTL_8_, :so] => :DTL_8__so
  port :DTL_8__por_l => [:DTL_8_, :por_l]
  port :DTL_8__clock_dr => [:DTL_8_, :clock_dr]
  port :DTL_8__bypass_in => [:DTL_8_, :bypass_in]
  port :DTL_8__serial_in => [:DTL_8_, :serial_in]
  port :DTL_8__update_dr => [:DTL_8_, :update_dr]
  port :ck2 => [:DTL_8_, :clk]
  port :DTL_8__reset_l => [:DTL_8_, :reset_l]
  port :DTL_8__hiz_l => [:DTL_8_, :hiz_l]
  port :DTL_8__ps_select => [:DTL_8_, :ps_select]
  port :vdd => [:DTL_8_, :out_type]
  port :DTL_8__shift_dr => [:DTL_8_, :shift_dr]
  port :DTL_8__rst_io_l => [:DTL_8_, :rst_io_l]
  port :DTL_8__rst_val_up => [:DTL_8_, :rst_val_up]
  port [:DTL_8_, :bso] => :DTL_8__bso
  port [:DTL_8_, :serial_out] => :DTL_8__serial_out
  port :DTL_8__bsr_si => [:DTL_8_, :bsr_si]
  port :DTL_8__rst_val_dn => [:DTL_8_, :rst_val_dn]
  port :DTL_8__mode_ctl => [:DTL_8_, :mode_ctl]
  port :DTL_8__si => [:DTL_8_, :si]
  port :DTL_8__oe => [:DTL_8_, :oe]
  port :DTL_8__data => [:DTL_8_, :data]
  port :DTL_8__se => [:DTL_8_, :se]
  port :DTL_8__up_open => [:DTL_8_, :up_open]
  port :DTL_8__down_25 => [:DTL_8_, :down_25]
  port [:DTL_8_, :to_core] => :DTL_8__to_core
  port :sun_ref => [:DTL_8_, :sun_ref]
  port :DTL_8__pad_in => [:DTL_8_, :pad_in]
  port [:DTL_8_, :pad_out] => :DTL_8__pad_out
  port [:DTL_8_, :pad_oe] => :DTL_8__pad_oe
  port [:DTL_8_, :pad_invalid] => :DTL_8__pad_invalid
  port :vddo => [:DTL_8_, :vddo]
  port :cbu1 => [:DTL_8_, :cbu]
  port :cbd1 => [:DTL_8_, :cbd]
  port :DTL_8__sel_bypass => [:DTL_8_, :sel_bypass]

  instance :DTL_1_, BwIoDtlPad
  port :DTL_1__bypass_enable => [:DTL_1_, :bypass_enable]
  port [:DTL_1_, :so] => :so
  port :DTL_1__por_l => [:DTL_1_, :por_l]
  port :DTL_1__clock_dr => [:DTL_1_, :clock_dr]
  port :vss => [:DTL_1_, :bypass_in]
  port :DTL_1__serial_in => [:DTL_1_, :serial_in]
  port :DTL_1__update_dr => [:DTL_1_, :update_dr]
  port :ck3 => [:DTL_1_, :clk]
  port :DTL_1__reset_l => [:DTL_1_, :reset_l]
  port :DTL_1__hiz_l => [:DTL_1_, :hiz_l]
  port :DTL_1__ps_select => [:DTL_1_, :ps_select]
  port :vss => [:DTL_1_, :out_type]
  port :DTL_1__shift_dr => [:DTL_1_, :shift_dr]
  port :DTL_1__rst_io_l => [:DTL_1_, :rst_io_l]
  port :DTL_1__rst_val_up => [:DTL_1_, :rst_val_up]
  port [:DTL_1_, :bso] => :bso
  port [:DTL_1_, :serial_out] => :DTL_1__serial_out
  port :DTL_1__bsr_si => [:DTL_1_, :bsr_si]
  port :DTL_1__rst_val_dn => [:DTL_1_, :rst_val_dn]
  port :DTL_1__mode_ctl => [:DTL_1_, :mode_ctl]
  port :DTL_1__si => [:DTL_1_, :si]
  port :DTL_1__oe => [:DTL_1_, :oe]
  port :DTL_1__data => [:DTL_1_, :data]
  port :DTL_1__se => [:DTL_1_, :se]
  port :DTL_1__up_open => [:DTL_1_, :up_open]
  port :DTL_1__down_25 => [:DTL_1_, :down_25]
  port [:DTL_1_, :to_core] => :DTL_1__to_core
  port :sun_ref => [:DTL_1_, :sun_ref]
  port :DTL_1__pad_in => [:DTL_1_, :pad_in]
  port [:DTL_1_, :pad_out] => :DTL_1__pad_out
  port [:DTL_1_, :pad_oe] => :DTL_1__pad_oe
  port [:DTL_1_, :pad_invalid] => :DTL_1__pad_invalid
  port :vddo => [:DTL_1_, :vddo]
  port :cbu1 => [:DTL_1_, :cbu]
  port :cbd1 => [:DTL_1_, :cbd]
  port :DTL_1__sel_bypass => [:DTL_1_, :sel_bypass]

  instance :DTL_9_, BwIoDtlPad
  port :DTL_9__bypass_enable => [:DTL_9_, :bypass_enable]
  port [:DTL_9_, :so] => :DTL_9__so
  port :DTL_9__por_l => [:DTL_9_, :por_l]
  port :DTL_9__clock_dr => [:DTL_9_, :clock_dr]
  port :vss => [:DTL_9_, :bypass_in]
  port :DTL_9__serial_in => [:DTL_9_, :serial_in]
  port :DTL_9__update_dr => [:DTL_9_, :update_dr]
  port :ck2 => [:DTL_9_, :clk]
  port :DTL_9__reset_l => [:DTL_9_, :reset_l]
  port :DTL_9__hiz_l => [:DTL_9_, :hiz_l]
  port :DTL_9__ps_select => [:DTL_9_, :ps_select]
  port :vss => [:DTL_9_, :out_type]
  port :DTL_9__shift_dr => [:DTL_9_, :shift_dr]
  port :DTL_9__rst_io_l => [:DTL_9_, :rst_io_l]
  port :DTL_9__rst_val_up => [:DTL_9_, :rst_val_up]
  port [:DTL_9_, :bso] => :DTL_9__bso
  port [:DTL_9_, :serial_out] => :DTL_9__serial_out
  port :DTL_9__bsr_si => [:DTL_9_, :bsr_si]
  port :DTL_9__rst_val_dn => [:DTL_9_, :rst_val_dn]
  port :DTL_9__mode_ctl => [:DTL_9_, :mode_ctl]
  port :DTL_9__si => [:DTL_9_, :si]
  port :DTL_9__oe => [:DTL_9_, :oe]
  port :DTL_9__data => [:DTL_9_, :data]
  port :DTL_9__se => [:DTL_9_, :se]
  port :DTL_9__up_open => [:DTL_9_, :up_open]
  port :DTL_9__down_25 => [:DTL_9_, :down_25]
  port [:DTL_9_, :to_core] => :DTL_9__to_core
  port :sun_ref => [:DTL_9_, :sun_ref]
  port :DTL_9__pad_in => [:DTL_9_, :pad_in]
  port [:DTL_9_, :pad_out] => :DTL_9__pad_out
  port [:DTL_9_, :pad_oe] => :DTL_9__pad_oe
  port [:DTL_9_, :pad_invalid] => :DTL_9__pad_invalid
  port :vddo => [:DTL_9_, :vddo]
  port :cbu1 => [:DTL_9_, :cbu]
  port :cbd1 => [:DTL_9_, :cbd]
  port :DTL_9__sel_bypass => [:DTL_9_, :sel_bypass]

  instance :DTL_2_, BwIoDtlPad
  port :DTL_2__bypass_enable => [:DTL_2_, :bypass_enable]
  port [:DTL_2_, :so] => :DTL_2__so
  port :DTL_2__por_l => [:DTL_2_, :por_l]
  port :DTL_2__clock_dr => [:DTL_2_, :clock_dr]
  port :DTL_2__bypass_in => [:DTL_2_, :bypass_in]
  port :DTL_2__serial_in => [:DTL_2_, :serial_in]
  port :DTL_2__update_dr => [:DTL_2_, :update_dr]
  port :ck1 => [:DTL_2_, :clk]
  port :DTL_2__reset_l => [:DTL_2_, :reset_l]
  port :DTL_2__hiz_l => [:DTL_2_, :hiz_l]
  port :DTL_2__ps_select => [:DTL_2_, :ps_select]
  port :vdd => [:DTL_2_, :out_type]
  port :DTL_2__shift_dr => [:DTL_2_, :shift_dr]
  port :DTL_2__rst_io_l => [:DTL_2_, :rst_io_l]
  port :DTL_2__rst_val_up => [:DTL_2_, :rst_val_up]
  port [:DTL_2_, :bso] => :DTL_2__bso
  port [:DTL_2_, :serial_out] => :DTL_2__serial_out
  port :DTL_2__bsr_si => [:DTL_2_, :bsr_si]
  port :DTL_2__rst_val_dn => [:DTL_2_, :rst_val_dn]
  port :DTL_2__mode_ctl => [:DTL_2_, :mode_ctl]
  port :DTL_2__si => [:DTL_2_, :si]
  port :DTL_2__oe => [:DTL_2_, :oe]
  port :DTL_2__data => [:DTL_2_, :data]
  port :DTL_2__se => [:DTL_2_, :se]
  port :DTL_2__up_open => [:DTL_2_, :up_open]
  port :DTL_2__down_25 => [:DTL_2_, :down_25]
  port [:DTL_2_, :to_core] => :DTL_2__to_core
  port :sun_ref => [:DTL_2_, :sun_ref]
  port :DTL_2__pad_in => [:DTL_2_, :pad_in]
  port [:DTL_2_, :pad_out] => :DTL_2__pad_out
  port [:DTL_2_, :pad_oe] => :DTL_2__pad_oe
  port [:DTL_2_, :pad_invalid] => :DTL_2__pad_invalid
  port :vddo => [:DTL_2_, :vddo]
  port :cbu0 => [:DTL_2_, :cbu]
  port :cbd0 => [:DTL_2_, :cbd]
  port :DTL_2__sel_bypass => [:DTL_2_, :sel_bypass]

  instance :DTL_3_, BwIoDtlPad
  port :DTL_3__bypass_enable => [:DTL_3_, :bypass_enable]
  port [:DTL_3_, :so] => :DTL_3__so
  port :DTL_3__por_l => [:DTL_3_, :por_l]
  port :DTL_3__clock_dr => [:DTL_3_, :clock_dr]
  port :vss => [:DTL_3_, :bypass_in]
  port :DTL_3__serial_in => [:DTL_3_, :serial_in]
  port :DTL_3__update_dr => [:DTL_3_, :update_dr]
  port :ck1 => [:DTL_3_, :clk]
  port :DTL_3__reset_l => [:DTL_3_, :reset_l]
  port :DTL_3__hiz_l => [:DTL_3_, :hiz_l]
  port :DTL_3__ps_select => [:DTL_3_, :ps_select]
  port :vss => [:DTL_3_, :out_type]
  port :DTL_3__shift_dr => [:DTL_3_, :shift_dr]
  port :DTL_3__rst_io_l => [:DTL_3_, :rst_io_l]
  port :DTL_3__rst_val_up => [:DTL_3_, :rst_val_up]
  port [:DTL_3_, :bso] => :DTL_3__bso
  port [:DTL_3_, :serial_out] => :DTL_3__serial_out
  port :DTL_3__bsr_si => [:DTL_3_, :bsr_si]
  port :DTL_3__rst_val_dn => [:DTL_3_, :rst_val_dn]
  port :DTL_3__mode_ctl => [:DTL_3_, :mode_ctl]
  port :DTL_3__si => [:DTL_3_, :si]
  port :DTL_3__oe => [:DTL_3_, :oe]
  port :DTL_3__data => [:DTL_3_, :data]
  port :DTL_3__se => [:DTL_3_, :se]
  port :DTL_3__up_open => [:DTL_3_, :up_open]
  port :DTL_3__down_25 => [:DTL_3_, :down_25]
  port [:DTL_3_, :to_core] => :DTL_3__to_core
  port :sun_ref => [:DTL_3_, :sun_ref]
  port :DTL_3__pad_in => [:DTL_3_, :pad_in]
  port [:DTL_3_, :pad_out] => :DTL_3__pad_out
  port [:DTL_3_, :pad_oe] => :DTL_3__pad_oe
  port [:DTL_3_, :pad_invalid] => :DTL_3__pad_invalid
  port :vddo => [:DTL_3_, :vddo]
  port :cbu0 => [:DTL_3_, :cbu]
  port :cbd0 => [:DTL_3_, :cbd]
  port :DTL_3__sel_bypass => [:DTL_3_, :sel_bypass]

  instance :DTL_11_, BwIoDtlPad
  port :DTL_11__bypass_enable => [:DTL_11_, :bypass_enable]
  port [:DTL_11_, :so] => :DTL_11__so
  port :DTL_11__por_l => [:DTL_11_, :por_l]
  port :DTL_11__clock_dr => [:DTL_11_, :clock_dr]
  port :vss => [:DTL_11_, :bypass_in]
  port :DTL_11__serial_in => [:DTL_11_, :serial_in]
  port :DTL_11__update_dr => [:DTL_11_, :update_dr]
  port :ck0 => [:DTL_11_, :clk]
  port :DTL_11__reset_l => [:DTL_11_, :reset_l]
  port :DTL_11__hiz_l => [:DTL_11_, :hiz_l]
  port :DTL_11__ps_select => [:DTL_11_, :ps_select]
  port :vss => [:DTL_11_, :out_type]
  port :DTL_11__shift_dr => [:DTL_11_, :shift_dr]
  port :DTL_11__rst_io_l => [:DTL_11_, :rst_io_l]
  port :DTL_11__rst_val_up => [:DTL_11_, :rst_val_up]
  port [:DTL_11_, :bso] => :DTL_11__bso
  port [:DTL_11_, :serial_out] => :DTL_11__serial_out
  port :DTL_11__bsr_si => [:DTL_11_, :bsr_si]
  port :DTL_11__rst_val_dn => [:DTL_11_, :rst_val_dn]
  port :DTL_11__mode_ctl => [:DTL_11_, :mode_ctl]
  port :DTL_11__si => [:DTL_11_, :si]
  port :DTL_11__oe => [:DTL_11_, :oe]
  port :DTL_11__data => [:DTL_11_, :data]
  port :DTL_11__se => [:DTL_11_, :se]
  port :DTL_11__up_open => [:DTL_11_, :up_open]
  port :DTL_11__down_25 => [:DTL_11_, :down_25]
  port [:DTL_11_, :to_core] => :DTL_11__to_core
  port :sun_ref => [:DTL_11_, :sun_ref]
  port :DTL_11__pad_in => [:DTL_11_, :pad_in]
  port [:DTL_11_, :pad_out] => :DTL_11__pad_out
  port [:DTL_11_, :pad_oe] => :DTL_11__pad_oe
  port [:DTL_11_, :pad_invalid] => :DTL_11__pad_invalid
  port :vddo => [:DTL_11_, :vddo]
  port :cbu0 => [:DTL_11_, :cbu]
  port :cbd0 => [:DTL_11_, :cbd]
  port :DTL_11__sel_bypass => [:DTL_11_, :sel_bypass]

  instance :DTL_4_, BwIoDtlPad
  port :DTL_4__bypass_enable => [:DTL_4_, :bypass_enable]
  port [:DTL_4_, :so] => :DTL_4__so
  port :DTL_4__por_l => [:DTL_4_, :por_l]
  port :DTL_4__clock_dr => [:DTL_4_, :clock_dr]
  port :DTL_4__bypass_in => [:DTL_4_, :bypass_in]
  port :DTL_4__serial_in => [:DTL_4_, :serial_in]
  port :DTL_4__update_dr => [:DTL_4_, :update_dr]
  port :ck3 => [:DTL_4_, :clk]
  port :DTL_4__reset_l => [:DTL_4_, :reset_l]
  port :DTL_4__hiz_l => [:DTL_4_, :hiz_l]
  port :DTL_4__ps_select => [:DTL_4_, :ps_select]
  port :vdd => [:DTL_4_, :out_type]
  port :DTL_4__shift_dr => [:DTL_4_, :shift_dr]
  port :DTL_4__rst_io_l => [:DTL_4_, :rst_io_l]
  port :DTL_4__rst_val_up => [:DTL_4_, :rst_val_up]
  port [:DTL_4_, :bso] => :DTL_4__bso
  port [:DTL_4_, :serial_out] => :DTL_4__serial_out
  port :DTL_4__bsr_si => [:DTL_4_, :bsr_si]
  port :DTL_4__rst_val_dn => [:DTL_4_, :rst_val_dn]
  port :DTL_4__mode_ctl => [:DTL_4_, :mode_ctl]
  port :DTL_4__si => [:DTL_4_, :si]
  port :DTL_4__oe => [:DTL_4_, :oe]
  port :DTL_4__data => [:DTL_4_, :data]
  port :DTL_4__se => [:DTL_4_, :se]
  port :DTL_4__up_open => [:DTL_4_, :up_open]
  port :DTL_4__down_25 => [:DTL_4_, :down_25]
  port [:DTL_4_, :to_core] => :DTL_4__to_core
  port :sun_ref => [:DTL_4_, :sun_ref]
  port :DTL_4__pad_in => [:DTL_4_, :pad_in]
  port [:DTL_4_, :pad_out] => :DTL_4__pad_out
  port [:DTL_4_, :pad_oe] => :DTL_4__pad_oe
  port [:DTL_4_, :pad_invalid] => :DTL_4__pad_invalid
  port :vddo => [:DTL_4_, :vddo]
  port :cbu1 => [:DTL_4_, :cbu]
  port :cbd1 => [:DTL_4_, :cbd]
  port :DTL_4__sel_bypass => [:DTL_4_, :sel_bypass]

  instance :DTL_10_, BwIoDtlPad
  port :DTL_10__bypass_enable => [:DTL_10_, :bypass_enable]
  port [:DTL_10_, :so] => :DTL_10__so
  port :DTL_10__por_l => [:DTL_10_, :por_l]
  port :DTL_10__clock_dr => [:DTL_10_, :clock_dr]
  port :DTL_10__bypass_in => [:DTL_10_, :bypass_in]
  port :DTL_10__serial_in => [:DTL_10_, :serial_in]
  port :DTL_10__update_dr => [:DTL_10_, :update_dr]
  port :ck0 => [:DTL_10_, :clk]
  port :DTL_10__reset_l => [:DTL_10_, :reset_l]
  port :DTL_10__hiz_l => [:DTL_10_, :hiz_l]
  port :DTL_10__ps_select => [:DTL_10_, :ps_select]
  port :vdd => [:DTL_10_, :out_type]
  port :DTL_10__shift_dr => [:DTL_10_, :shift_dr]
  port :DTL_10__rst_io_l => [:DTL_10_, :rst_io_l]
  port :DTL_10__rst_val_up => [:DTL_10_, :rst_val_up]
  port [:DTL_10_, :bso] => :DTL_10__bso
  port [:DTL_10_, :serial_out] => :DTL_10__serial_out
  port :bsr_si => [:DTL_10_, :bsr_si]
  port :DTL_10__rst_val_dn => [:DTL_10_, :rst_val_dn]
  port :DTL_10__mode_ctl => [:DTL_10_, :mode_ctl]
  port :si => [:DTL_10_, :si]
  port :DTL_10__oe => [:DTL_10_, :oe]
  port :DTL_10__data => [:DTL_10_, :data]
  port :DTL_10__se => [:DTL_10_, :se]
  port :DTL_10__up_open => [:DTL_10_, :up_open]
  port :DTL_10__down_25 => [:DTL_10_, :down_25]
  port [:DTL_10_, :to_core] => :DTL_10__to_core
  port :sun_ref => [:DTL_10_, :sun_ref]
  port :DTL_10__pad_in => [:DTL_10_, :pad_in]
  port [:DTL_10_, :pad_out] => :DTL_10__pad_out
  port [:DTL_10_, :pad_oe] => :DTL_10__pad_oe
  port [:DTL_10_, :pad_invalid] => :DTL_10__pad_invalid
  port :vddo => [:DTL_10_, :vddo]
  port :cbu0 => [:DTL_10_, :cbu]
  port :cbd0 => [:DTL_10_, :cbd]
  port :DTL_10__sel_bypass => [:DTL_10_, :sel_bypass]

  instance :DTL_5_, BwIoDtlPad
  port :DTL_5__bypass_enable => [:DTL_5_, :bypass_enable]
  port [:DTL_5_, :so] => :DTL_5__so
  port :DTL_5__por_l => [:DTL_5_, :por_l]
  port :DTL_5__clock_dr => [:DTL_5_, :clock_dr]
  port :vss => [:DTL_5_, :bypass_in]
  port :DTL_5__serial_in => [:DTL_5_, :serial_in]
  port :DTL_5__update_dr => [:DTL_5_, :update_dr]
  port :ck2 => [:DTL_5_, :clk]
  port :DTL_5__reset_l => [:DTL_5_, :reset_l]
  port :DTL_5__hiz_l => [:DTL_5_, :hiz_l]
  port :DTL_5__ps_select => [:DTL_5_, :ps_select]
  port :vss => [:DTL_5_, :out_type]
  port :DTL_5__shift_dr => [:DTL_5_, :shift_dr]
  port :DTL_5__rst_io_l => [:DTL_5_, :rst_io_l]
  port :DTL_5__rst_val_up => [:DTL_5_, :rst_val_up]
  port [:DTL_5_, :bso] => :DTL_5__bso
  port [:DTL_5_, :serial_out] => :DTL_5__serial_out
  port :DTL_5__bsr_si => [:DTL_5_, :bsr_si]
  port :DTL_5__rst_val_dn => [:DTL_5_, :rst_val_dn]
  port :DTL_5__mode_ctl => [:DTL_5_, :mode_ctl]
  port :DTL_5__si => [:DTL_5_, :si]
  port :DTL_5__oe => [:DTL_5_, :oe]
  port :DTL_5__data => [:DTL_5_, :data]
  port :DTL_5__se => [:DTL_5_, :se]
  port :DTL_5__up_open => [:DTL_5_, :up_open]
  port :DTL_5__down_25 => [:DTL_5_, :down_25]
  port [:DTL_5_, :to_core] => :DTL_5__to_core
  port :sun_ref => [:DTL_5_, :sun_ref]
  port :DTL_5__pad_in => [:DTL_5_, :pad_in]
  port [:DTL_5_, :pad_out] => :DTL_5__pad_out
  port [:DTL_5_, :pad_oe] => :DTL_5__pad_oe
  port [:DTL_5_, :pad_invalid] => :DTL_5__pad_invalid
  port :vddo => [:DTL_5_, :vddo]
  port :cbu1 => [:DTL_5_, :cbu]
  port :cbd1 => [:DTL_5_, :cbd]
  port :DTL_5__sel_bypass => [:DTL_5_, :sel_bypass]

  instance :DTL_6_, BwIoDtlPad
  port :DTL_6__bypass_enable => [:DTL_6_, :bypass_enable]
  port [:DTL_6_, :so] => :DTL_6__so
  port :DTL_6__por_l => [:DTL_6_, :por_l]
  port :DTL_6__clock_dr => [:DTL_6_, :clock_dr]
  port :DTL_6__bypass_in => [:DTL_6_, :bypass_in]
  port :DTL_6__serial_in => [:DTL_6_, :serial_in]
  port :DTL_6__update_dr => [:DTL_6_, :update_dr]
  port :ck1 => [:DTL_6_, :clk]
  port :DTL_6__reset_l => [:DTL_6_, :reset_l]
  port :DTL_6__hiz_l => [:DTL_6_, :hiz_l]
  port :DTL_6__ps_select => [:DTL_6_, :ps_select]
  port :vdd => [:DTL_6_, :out_type]
  port :DTL_6__shift_dr => [:DTL_6_, :shift_dr]
  port :DTL_6__rst_io_l => [:DTL_6_, :rst_io_l]
  port :DTL_6__rst_val_up => [:DTL_6_, :rst_val_up]
  port [:DTL_6_, :bso] => :DTL_6__bso
  port [:DTL_6_, :serial_out] => :DTL_6__serial_out
  port :DTL_6__bsr_si => [:DTL_6_, :bsr_si]
  port :DTL_6__rst_val_dn => [:DTL_6_, :rst_val_dn]
  port :DTL_6__mode_ctl => [:DTL_6_, :mode_ctl]
  port :DTL_6__si => [:DTL_6_, :si]
  port :DTL_6__oe => [:DTL_6_, :oe]
  port :DTL_6__data => [:DTL_6_, :data]
  port :DTL_6__se => [:DTL_6_, :se]
  port :DTL_6__up_open => [:DTL_6_, :up_open]
  port :DTL_6__down_25 => [:DTL_6_, :down_25]
  port [:DTL_6_, :to_core] => :DTL_6__to_core
  port :sun_ref => [:DTL_6_, :sun_ref]
  port :DTL_6__pad_in => [:DTL_6_, :pad_in]
  port [:DTL_6_, :pad_out] => :DTL_6__pad_out
  port [:DTL_6_, :pad_oe] => :DTL_6__pad_oe
  port [:DTL_6_, :pad_invalid] => :DTL_6__pad_invalid
  port :vddo => [:DTL_6_, :vddo]
  port :cbu0 => [:DTL_6_, :cbu]
  port :cbd0 => [:DTL_6_, :cbd]
  port :DTL_6__sel_bypass => [:DTL_6_, :sel_bypass]

  instance :I46, BwU1Ckbuf30x
  port [:I46, :clk] => :ck0
  port :clk => [:I46, :rclk]

  instance :I47, BwU1Ckbuf30x
  port [:I47, :clk] => :ck2
  port :clk => [:I47, :rclk]

  instance :I48, BwU1Ckbuf30x
  port [:I48, :clk] => :ck3
  port :clk => [:I48, :rclk]

  instance :I49, BwU1Ckbuf30x
  port [:I49, :clk] => :ck1
  port :clk => [:I49, :rclk]

  instance :DTL_7_, BwIoDtlPad
  port :DTL_7__bypass_enable => [:DTL_7_, :bypass_enable]
  port [:DTL_7_, :so] => :DTL_7__so
  port :DTL_7__por_l => [:DTL_7_, :por_l]
  port :DTL_7__clock_dr => [:DTL_7_, :clock_dr]
  port :vss => [:DTL_7_, :bypass_in]
  port :DTL_7__serial_in => [:DTL_7_, :serial_in]
  port :DTL_7__update_dr => [:DTL_7_, :update_dr]
  port :ck0 => [:DTL_7_, :clk]
  port :DTL_7__reset_l => [:DTL_7_, :reset_l]
  port :DTL_7__hiz_l => [:DTL_7_, :hiz_l]
  port :DTL_7__ps_select => [:DTL_7_, :ps_select]
  port :vss => [:DTL_7_, :out_type]
  port :DTL_7__shift_dr => [:DTL_7_, :shift_dr]
  port :DTL_7__rst_io_l => [:DTL_7_, :rst_io_l]
  port :DTL_7__rst_val_up => [:DTL_7_, :rst_val_up]
  port [:DTL_7_, :bso] => :DTL_7__bso
  port [:DTL_7_, :serial_out] => :DTL_7__serial_out
  port :DTL_7__bsr_si => [:DTL_7_, :bsr_si]
  port :DTL_7__rst_val_dn => [:DTL_7_, :rst_val_dn]
  port :DTL_7__mode_ctl => [:DTL_7_, :mode_ctl]
  port :DTL_7__si => [:DTL_7_, :si]
  port :DTL_7__oe => [:DTL_7_, :oe]
  port :DTL_7__data => [:DTL_7_, :data]
  port :DTL_7__se => [:DTL_7_, :se]
  port :DTL_7__up_open => [:DTL_7_, :up_open]
  port :DTL_7__down_25 => [:DTL_7_, :down_25]
  port [:DTL_7_, :to_core] => :DTL_7__to_core
  port :sun_ref => [:DTL_7_, :sun_ref]
  port :DTL_7__pad_in => [:DTL_7_, :pad_in]
  port [:DTL_7_, :pad_out] => :DTL_7__pad_out
  port [:DTL_7_, :pad_oe] => :DTL_7__pad_oe
  port [:DTL_7_, :pad_invalid] => :DTL_7__pad_invalid
  port :vddo => [:DTL_7_, :vddo]
  port :cbu0 => [:DTL_7_, :cbu]
  port :cbd0 => [:DTL_7_, :cbd]
  port :DTL_7__sel_bypass => [:DTL_7_, :sel_bypass]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.DTL_0__bypass_enable <= bypass_en_buf[1]
    self.DTL_0__por_l <= por_l_buf[1]
    self.DTL_0__clock_dr <= clock_dr_buf[1]
    self.DTL_0__bypass_in <= self.DTL_1__serial_out
    self.DTL_0__serial_in <= serial_in[0]
    self.DTL_0__update_dr <= update_dr_buf[1]
    self.DTL_0__reset_l <= reset_l_buf[1]
    self.DTL_0__hiz_l <= hiz_l_buf[1]
    self.DTL_0__ps_select <= ps_select_buf[1]
    self.DTL_0__shift_dr <= shift_dr_buf[1]
    self.DTL_0__rst_io_l <= rst_io_l_buf[1]
    self.DTL_0__rst_val_up <= rst_val_up_buf[1]
    self.DTL_0__bsr_si <= self.DTL_5__bso
    self.DTL_0__rst_val_dn <= rst_val_dn_buf[1]
    self.DTL_0__mode_ctl <= mode_ctl_buf[1]
    self.DTL_0__si <= self.DTL_5__so
    self.DTL_0__oe <= oe_buf[1]
    self.DTL_0__data <= data[0]
    self.DTL_0__se <= se_buf[1]
    self.DTL_0__up_open <= up_open_buf[1]
    self.DTL_0__down_25 <= down_25_buf[1]
    self.DTL_0__pad_in <= pad[0]
    self.DTL_0__sel_bypass <= sel_bypass_buf[1]
    self.DTL_8__bypass_enable <= bypass_en_buf[1]
    self.DTL_8__por_l <= por_l_buf[1]
    self.DTL_8__clock_dr <= clock_dr_buf[1]
    self.DTL_8__bypass_in <= self.DTL_9__serial_out
    self.DTL_8__serial_in <= serial_in[8]
    self.DTL_8__update_dr <= update_dr_buf[1]
    self.DTL_8__reset_l <= reset_l_buf[1]
    self.DTL_8__hiz_l <= hiz_l_buf[1]
    self.DTL_8__ps_select <= ps_select_buf[1]
    self.DTL_8__shift_dr <= shift_dr_buf[1]
    self.DTL_8__rst_io_l <= rst_io_l_buf[1]
    self.DTL_8__rst_val_up <= rst_val_up_buf[1]
    self.DTL_8__bsr_si <= self.DTL_3__bso
    self.DTL_8__rst_val_dn <= rst_val_dn_buf[1]
    self.DTL_8__mode_ctl <= mode_ctl_buf[1]
    self.DTL_8__si <= self.DTL_3__so
    self.DTL_8__oe <= oe_buf[1]
    self.DTL_8__data <= data[8]
    self.DTL_8__se <= se_buf[1]
    self.DTL_8__up_open <= up_open_buf[1]
    self.DTL_8__down_25 <= down_25_buf[1]
    self.DTL_8__pad_in <= pad[8]
    self.DTL_8__sel_bypass <= sel_bypass_buf[1]
    self.DTL_1__bypass_enable <= bypass_en_buf[1]
    self.DTL_1__por_l <= por_l_buf[1]
    self.DTL_1__clock_dr <= clock_dr_buf[1]
    self.DTL_1__serial_in <= serial_in[1]
    self.DTL_1__update_dr <= update_dr_buf[1]
    self.DTL_1__reset_l <= reset_l_buf[1]
    self.DTL_1__hiz_l <= hiz_l_buf[1]
    self.DTL_1__ps_select <= ps_select_buf[1]
    self.DTL_1__shift_dr <= shift_dr_buf[1]
    self.DTL_1__rst_io_l <= rst_io_l_buf[1]
    self.DTL_1__rst_val_up <= rst_val_up_buf[1]
    self.DTL_1__bsr_si <= self.DTL_0__bso
    self.DTL_1__rst_val_dn <= rst_val_dn_buf[1]
    self.DTL_1__mode_ctl <= mode_ctl_buf[1]
    self.DTL_1__si <= self.DTL_0__so
    self.DTL_1__oe <= oe_buf[1]
    self.DTL_1__data <= data[1]
    self.DTL_1__se <= se_buf[1]
    self.DTL_1__up_open <= up_open_buf[1]
    self.DTL_1__down_25 <= down_25_buf[1]
    self.DTL_1__pad_in <= pad[1]
    self.DTL_1__sel_bypass <= sel_bypass_buf[1]
    self.DTL_9__bypass_enable <= bypass_en_buf[1]
    self.DTL_9__por_l <= por_l_buf[1]
    self.DTL_9__clock_dr <= clock_dr_buf[1]
    self.DTL_9__serial_in <= serial_in[9]
    self.DTL_9__update_dr <= update_dr_buf[1]
    self.DTL_9__reset_l <= reset_l_buf[1]
    self.DTL_9__hiz_l <= hiz_l_buf[1]
    self.DTL_9__ps_select <= ps_select_buf[1]
    self.DTL_9__shift_dr <= shift_dr_buf[1]
    self.DTL_9__rst_io_l <= rst_io_l_buf[1]
    self.DTL_9__rst_val_up <= rst_val_up_buf[1]
    self.DTL_9__bsr_si <= self.DTL_8__bso
    self.DTL_9__rst_val_dn <= rst_val_dn_buf[1]
    self.DTL_9__mode_ctl <= mode_ctl_buf[1]
    self.DTL_9__si <= self.DTL_8__so
    self.DTL_9__oe <= oe_buf[1]
    self.DTL_9__data <= data[9]
    self.DTL_9__se <= se_buf[1]
    self.DTL_9__up_open <= up_open_buf[1]
    self.DTL_9__down_25 <= down_25_buf[1]
    self.DTL_9__pad_in <= pad[9]
    self.DTL_9__sel_bypass <= sel_bypass_buf[1]
    self.DTL_2__bypass_enable <= bypass_en_buf[0]
    self.DTL_2__por_l <= por_l_buf[0]
    self.DTL_2__clock_dr <= clock_dr_buf[0]
    self.DTL_2__bypass_in <= self.DTL_3__serial_out
    self.DTL_2__serial_in <= serial_in[2]
    self.DTL_2__update_dr <= update_dr_buf[0]
    self.DTL_2__reset_l <= reset_l_buf[0]
    self.DTL_2__hiz_l <= hiz_l_buf[0]
    self.DTL_2__ps_select <= ps_select_buf[0]
    self.DTL_2__shift_dr <= shift_dr_buf[0]
    self.DTL_2__rst_io_l <= rst_io_l_buf[0]
    self.DTL_2__rst_val_up <= rst_val_up_buf[0]
    self.DTL_2__bsr_si <= self.DTL_7__bso
    self.DTL_2__rst_val_dn <= rst_val_dn_buf[0]
    self.DTL_2__mode_ctl <= mode_ctl_buf[0]
    self.DTL_2__si <= self.DTL_7__so
    self.DTL_2__oe <= oe_buf[0]
    self.DTL_2__data <= data[2]
    self.DTL_2__se <= se_buf[0]
    self.DTL_2__up_open <= up_open_buf[0]
    self.DTL_2__down_25 <= down_25_buf[0]
    self.DTL_2__pad_in <= pad[2]
    self.DTL_2__sel_bypass <= sel_bypass_buf[0]
    self.DTL_3__bypass_enable <= bypass_en_buf[0]
    self.DTL_3__por_l <= por_l_buf[0]
    self.DTL_3__clock_dr <= clock_dr_buf[0]
    self.DTL_3__serial_in <= serial_in[3]
    self.DTL_3__update_dr <= update_dr_buf[0]
    self.DTL_3__reset_l <= reset_l_buf[0]
    self.DTL_3__hiz_l <= hiz_l_buf[0]
    self.DTL_3__ps_select <= ps_select_buf[0]
    self.DTL_3__shift_dr <= shift_dr_buf[0]
    self.DTL_3__rst_io_l <= rst_io_l_buf[0]
    self.DTL_3__rst_val_up <= rst_val_up_buf[0]
    self.DTL_3__bsr_si <= self.DTL_2__bso
    self.DTL_3__rst_val_dn <= rst_val_dn_buf[0]
    self.DTL_3__mode_ctl <= mode_ctl_buf[0]
    self.DTL_3__si <= self.DTL_2__so
    self.DTL_3__oe <= oe_buf[0]
    self.DTL_3__data <= data[3]
    self.DTL_3__se <= se_buf[0]
    self.DTL_3__up_open <= up_open_buf[0]
    self.DTL_3__down_25 <= down_25_buf[0]
    self.DTL_3__pad_in <= pad[3]
    self.DTL_3__sel_bypass <= sel_bypass_buf[0]
    self.DTL_11__bypass_enable <= bypass_en_buf[0]
    self.DTL_11__por_l <= por_l_buf[0]
    self.DTL_11__clock_dr <= clock_dr_buf[0]
    self.DTL_11__serial_in <= serial_in[11]
    self.DTL_11__update_dr <= update_dr_buf[0]
    self.DTL_11__reset_l <= reset_l_buf[0]
    self.DTL_11__hiz_l <= hiz_l_buf[0]
    self.DTL_11__ps_select <= ps_select_buf[0]
    self.DTL_11__shift_dr <= shift_dr_buf[0]
    self.DTL_11__rst_io_l <= rst_io_l_buf[0]
    self.DTL_11__rst_val_up <= rst_val_up_buf[0]
    self.DTL_11__bsr_si <= self.DTL_10__bso
    self.DTL_11__rst_val_dn <= rst_val_dn_buf[0]
    self.DTL_11__mode_ctl <= mode_ctl_buf[0]
    self.DTL_11__si <= self.DTL_10__so
    self.DTL_11__oe <= oe_buf[0]
    self.DTL_11__data <= data[11]
    self.DTL_11__se <= se_buf[0]
    self.DTL_11__up_open <= up_open_buf[0]
    self.DTL_11__down_25 <= down_25_buf[0]
    self.DTL_11__pad_in <= pad[11]
    self.DTL_11__sel_bypass <= sel_bypass_buf[0]
    self.DTL_4__bypass_enable <= bypass_en_buf[1]
    self.DTL_4__por_l <= por_l_buf[1]
    self.DTL_4__clock_dr <= clock_dr_buf[1]
    self.DTL_4__bypass_in <= self.DTL_5__serial_out
    self.DTL_4__serial_in <= serial_in[4]
    self.DTL_4__update_dr <= update_dr_buf[1]
    self.DTL_4__reset_l <= reset_l_buf[1]
    self.DTL_4__hiz_l <= hiz_l_buf[1]
    self.DTL_4__ps_select <= ps_select_buf[1]
    self.DTL_4__shift_dr <= shift_dr_buf[1]
    self.DTL_4__rst_io_l <= rst_io_l_buf[1]
    self.DTL_4__rst_val_up <= rst_val_up_buf[1]
    self.DTL_4__bsr_si <= self.DTL_9__bso
    self.DTL_4__rst_val_dn <= rst_val_dn_buf[1]
    self.DTL_4__mode_ctl <= mode_ctl_buf[1]
    self.DTL_4__si <= self.DTL_9__so
    self.DTL_4__oe <= oe_buf[1]
    self.DTL_4__data <= data[4]
    self.DTL_4__se <= se_buf[1]
    self.DTL_4__up_open <= up_open_buf[1]
    self.DTL_4__down_25 <= down_25_buf[1]
    self.DTL_4__pad_in <= pad[4]
    self.DTL_4__sel_bypass <= sel_bypass_buf[1]
    self.DTL_10__bypass_enable <= bypass_en_buf[0]
    self.DTL_10__por_l <= por_l_buf[0]
    self.DTL_10__clock_dr <= clock_dr_buf[0]
    self.DTL_10__bypass_in <= self.DTL_11__serial_out
    self.DTL_10__serial_in <= serial_in[10]
    self.DTL_10__update_dr <= update_dr_buf[0]
    self.DTL_10__reset_l <= reset_l_buf[0]
    self.DTL_10__hiz_l <= hiz_l_buf[0]
    self.DTL_10__ps_select <= ps_select_buf[0]
    self.DTL_10__shift_dr <= shift_dr_buf[0]
    self.DTL_10__rst_io_l <= rst_io_l_buf[0]
    self.DTL_10__rst_val_up <= rst_val_up_buf[0]
    self.DTL_10__rst_val_dn <= rst_val_dn_buf[0]
    self.DTL_10__mode_ctl <= mode_ctl_buf[0]
    self.DTL_10__oe <= oe_buf[0]
    self.DTL_10__data <= data[10]
    self.DTL_10__se <= se_buf[0]
    self.DTL_10__up_open <= up_open_buf[0]
    self.DTL_10__down_25 <= down_25_buf[0]
    self.DTL_10__pad_in <= pad[10]
    self.DTL_10__sel_bypass <= sel_bypass_buf[0]
    self.DTL_5__bypass_enable <= bypass_en_buf[1]
    self.DTL_5__por_l <= por_l_buf[1]
    self.DTL_5__clock_dr <= clock_dr_buf[1]
    self.DTL_5__serial_in <= serial_in[5]
    self.DTL_5__update_dr <= update_dr_buf[1]
    self.DTL_5__reset_l <= reset_l_buf[1]
    self.DTL_5__hiz_l <= hiz_l_buf[1]
    self.DTL_5__ps_select <= ps_select_buf[1]
    self.DTL_5__shift_dr <= shift_dr_buf[1]
    self.DTL_5__rst_io_l <= rst_io_l_buf[1]
    self.DTL_5__rst_val_up <= rst_val_up_buf[1]
    self.DTL_5__bsr_si <= self.DTL_4__bso
    self.DTL_5__rst_val_dn <= rst_val_dn_buf[1]
    self.DTL_5__mode_ctl <= mode_ctl_buf[1]
    self.DTL_5__si <= self.DTL_4__so
    self.DTL_5__oe <= oe_buf[1]
    self.DTL_5__data <= data[5]
    self.DTL_5__se <= se_buf[1]
    self.DTL_5__up_open <= up_open_buf[1]
    self.DTL_5__down_25 <= down_25_buf[1]
    self.DTL_5__pad_in <= pad[5]
    self.DTL_5__sel_bypass <= sel_bypass_buf[1]
    self.DTL_6__bypass_enable <= bypass_en_buf[0]
    self.DTL_6__por_l <= por_l_buf[0]
    self.DTL_6__clock_dr <= clock_dr_buf[0]
    self.DTL_6__bypass_in <= self.DTL_7__serial_out
    self.DTL_6__serial_in <= serial_in[6]
    self.DTL_6__update_dr <= update_dr_buf[0]
    self.DTL_6__reset_l <= reset_l_buf[0]
    self.DTL_6__hiz_l <= hiz_l_buf[0]
    self.DTL_6__ps_select <= ps_select_buf[0]
    self.DTL_6__shift_dr <= shift_dr_buf[0]
    self.DTL_6__rst_io_l <= rst_io_l_buf[0]
    self.DTL_6__rst_val_up <= rst_val_up_buf[0]
    self.DTL_6__bsr_si <= self.DTL_11__bso
    self.DTL_6__rst_val_dn <= rst_val_dn_buf[0]
    self.DTL_6__mode_ctl <= mode_ctl_buf[0]
    self.DTL_6__si <= self.DTL_11__so
    self.DTL_6__oe <= oe_buf[0]
    self.DTL_6__data <= data[6]
    self.DTL_6__se <= se_buf[0]
    self.DTL_6__up_open <= up_open_buf[0]
    self.DTL_6__down_25 <= down_25_buf[0]
    self.DTL_6__pad_in <= pad[6]
    self.DTL_6__sel_bypass <= sel_bypass_buf[0]
    self.DTL_7__bypass_enable <= bypass_en_buf[0]
    self.DTL_7__por_l <= por_l_buf[0]
    self.DTL_7__clock_dr <= clock_dr_buf[0]
    self.DTL_7__serial_in <= serial_in[7]
    self.DTL_7__update_dr <= update_dr_buf[0]
    self.DTL_7__reset_l <= reset_l_buf[0]
    self.DTL_7__hiz_l <= hiz_l_buf[0]
    self.DTL_7__ps_select <= ps_select_buf[0]
    self.DTL_7__shift_dr <= shift_dr_buf[0]
    self.DTL_7__rst_io_l <= rst_io_l_buf[0]
    self.DTL_7__rst_val_up <= rst_val_up_buf[0]
    self.DTL_7__bsr_si <= self.DTL_6__bso
    self.DTL_7__rst_val_dn <= rst_val_dn_buf[0]
    self.DTL_7__mode_ctl <= mode_ctl_buf[0]
    self.DTL_7__si <= self.DTL_6__so
    self.DTL_7__oe <= oe_buf[0]
    self.DTL_7__data <= data[7]
    self.DTL_7__se <= se_buf[0]
    self.DTL_7__up_open <= up_open_buf[0]
    self.DTL_7__down_25 <= down_25_buf[0]
    self.DTL_7__pad_in <= pad[7]
    self.DTL_7__sel_bypass <= sel_bypass_buf[0]
    scan <= cat(
      self.DTL_11__so, self.DTL_10__so, self.DTL_9__so, self.DTL_8__so, self.DTL_7__so,
      self.DTL_6__so, self.DTL_5__so, self.DTL_4__so, self.DTL_3__so, self.DTL_2__so, self.DTL_0__so
    )
    bscan <= cat(
      self.DTL_11__bso, self.DTL_10__bso, self.DTL_9__bso, self.DTL_8__bso, self.DTL_7__bso,
      self.DTL_6__bso, self.DTL_5__bso, self.DTL_4__bso, self.DTL_3__bso, self.DTL_2__bso,
      self.DTL_0__bso
    )
    serial_out <= cat(
      self.DTL_11__serial_out, self.DTL_10__serial_out, self.DTL_9__serial_out,
      self.DTL_8__serial_out, self.DTL_7__serial_out, self.DTL_6__serial_out, self.DTL_5__serial_out,
      self.DTL_4__serial_out, self.DTL_3__serial_out, self.DTL_2__serial_out, self.DTL_1__serial_out,
      self.DTL_0__serial_out
    )
    to_core <= cat(
      self.DTL_11__to_core, self.DTL_10__to_core, self.DTL_9__to_core, self.DTL_8__to_core,
      self.DTL_7__to_core, self.DTL_6__to_core, self.DTL_5__to_core, self.DTL_4__to_core,
      self.DTL_3__to_core, self.DTL_2__to_core, self.DTL_1__to_core, self.DTL_0__to_core
    )
    pad_out <= cat(
      self.DTL_11__pad_out, self.DTL_10__pad_out, self.DTL_9__pad_out, self.DTL_8__pad_out,
      self.DTL_7__pad_out, self.DTL_6__pad_out, self.DTL_5__pad_out, self.DTL_4__pad_out,
      self.DTL_3__pad_out, self.DTL_2__pad_out, self.DTL_1__pad_out, self.DTL_0__pad_out
    )
    pad_oe <= cat(
      self.DTL_11__pad_oe, self.DTL_10__pad_oe, self.DTL_9__pad_oe, self.DTL_8__pad_oe,
      self.DTL_7__pad_oe, self.DTL_6__pad_oe, self.DTL_5__pad_oe, self.DTL_4__pad_oe,
      self.DTL_3__pad_oe, self.DTL_2__pad_oe, self.DTL_1__pad_oe, self.DTL_0__pad_oe
    )
    pad_invalid <= cat(
      self.DTL_11__pad_invalid, self.DTL_10__pad_invalid, self.DTL_9__pad_invalid,
      self.DTL_8__pad_invalid, self.DTL_7__pad_invalid, self.DTL_6__pad_invalid,
      self.DTL_5__pad_invalid, self.DTL_4__pad_invalid, self.DTL_3__pad_invalid,
      self.DTL_2__pad_invalid, self.DTL_1__pad_invalid, self.DTL_0__pad_invalid
    )
  end
end
