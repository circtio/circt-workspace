# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_pad_pack12.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtl_pad_pack12.v:22 (fixed configuration)
class BwIoDtlPadPack12 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_pad_pack12"
  end

  input :se_buf, width: 2
  input :up_open_buf, width: 2
  input :down_25_buf, width: 2
  input :cbu1, width: 8
  input :sun_ref
  input :si
  input :clk
  input :vddo
  input :cbu0, width: 8
  input :cbd0, width: 8
  input :j_pack1, width: 3
  input :pack0_en
  input :rst_val_up_buf, width: 2
  input :pack1_en
  input :bsr_si
  input :j_pack0, width: 3
  input :jpack5_in, width: 3
  output :jpack5_out, width: 3
  output :jpack5_oe, width: 3
  output :jpack5_invalid, width: 3
  input :rst_val_dn_buf, width: 2
  output :pack5, width: 3
  output :so
  output :bso
  output :pack4, width: 3
  input :update_dr_buf, width: 2
  input :por_l_buf, width: 2
  input :rst_io_l_buf, width: 2
  input :hiz_l_buf, width: 2
  input :reset_l_buf, width: 2
  input :sel_bypass_buf, width: 2
  input :clock_dr_buf, width: 2
  input :cbd1, width: 8
  input :mode_ctl_buf, width: 2
  input :jpack4_in, width: 3
  output :jpack4_out, width: 3
  output :jpack4_oe, width: 3
  output :jpack4_invalid, width: 3
  input :jpack1_in, width: 3
  output :jpack1_out, width: 3
  output :jpack1_oe, width: 3
  output :jpack1_invalid, width: 3
  input :jpack0_in, width: 3
  output :jpack0_out, width: 3
  output :jpack0_oe, width: 3
  output :jpack0_invalid, width: 3
  input :shift_dr_buf, width: 2

  wire :jpack5, width: 3
  wire :jpack4, width: 3
  wire :jpack1, width: 3
  wire :jpack0, width: 3
  wire :vdd
  wire :vss
  wire :pack0out, width: 3
  wire :bscan, width: 11
  wire :pack1out, width: 3
  wire :scan, width: 11
  wire :net64, width: 6
  wire :net98, width: 3
  wire :net132, width: 3
  wire :ck0
  wire :ck1
  wire :ck2
  wire :ck3
  wire :I58_4__TERM
  wire :I61_2__TERM
  wire :I2_3__so
  wire :I2_3__por_l
  wire :I2_3__clock_dr
  wire :I2_3__update_dr
  wire :I2_3__reset_l
  wire :I2_3__hiz_l
  wire :I2_3__shift_dr
  wire :I2_3__rst_io_l
  wire :I2_3__rst_val_up
  wire :I2_3__bso
  wire :I2_3__serial_out
  wire :I2_3__bsr_si
  wire :I2_3__rst_val_dn
  wire :I2_3__mode_ctl
  wire :I2_3__si
  wire :I2_3__se
  wire :I2_3__up_open
  wire :I2_3__down_25
  wire :I2_3__to_core
  wire :I2_3__pad_in
  wire :I2_3__pad_out
  wire :I2_3__pad_oe
  wire :I2_3__pad_invalid
  wire :I2_3__sel_bypass
  wire :dtl0_2__so
  wire :dtl0_2__por_l
  wire :dtl0_2__clock_dr
  wire :dtl0_2__update_dr
  wire :dtl0_2__reset_l
  wire :dtl0_2__hiz_l
  wire :dtl0_2__shift_dr
  wire :dtl0_2__rst_io_l
  wire :dtl0_2__rst_val_up
  wire :dtl0_2__bso
  wire :dtl0_2__serial_out
  wire :dtl0_2__bsr_si
  wire :dtl0_2__rst_val_dn
  wire :dtl0_2__mode_ctl
  wire :dtl0_2__si
  wire :dtl0_2__data
  wire :dtl0_2__se
  wire :dtl0_2__up_open
  wire :dtl0_2__down_25
  wire :dtl0_2__to_core
  wire :dtl0_2__pad_in
  wire :dtl0_2__pad_out
  wire :dtl0_2__pad_oe
  wire :dtl0_2__pad_invalid
  wire :dtl0_2__sel_bypass
  wire :dtl1_0__por_l
  wire :dtl1_0__clock_dr
  wire :dtl1_0__update_dr
  wire :dtl1_0__reset_l
  wire :dtl1_0__hiz_l
  wire :dtl1_0__shift_dr
  wire :dtl1_0__rst_io_l
  wire :dtl1_0__rst_val_up
  wire :dtl1_0__serial_out
  wire :dtl1_0__bsr_si
  wire :dtl1_0__rst_val_dn
  wire :dtl1_0__mode_ctl
  wire :dtl1_0__si
  wire :dtl1_0__data
  wire :dtl1_0__se
  wire :dtl1_0__up_open
  wire :dtl1_0__down_25
  wire :dtl1_0__to_core
  wire :dtl1_0__pad_in
  wire :dtl1_0__pad_out
  wire :dtl1_0__pad_oe
  wire :dtl1_0__pad_invalid
  wire :dtl1_0__sel_bypass
  wire :I58_5__TERM
  wire :I2_4__so
  wire :I2_4__por_l
  wire :I2_4__clock_dr
  wire :I2_4__update_dr
  wire :I2_4__reset_l
  wire :I2_4__hiz_l
  wire :I2_4__shift_dr
  wire :I2_4__rst_io_l
  wire :I2_4__rst_val_up
  wire :I2_4__bso
  wire :I2_4__serial_out
  wire :I2_4__bsr_si
  wire :I2_4__rst_val_dn
  wire :I2_4__mode_ctl
  wire :I2_4__si
  wire :I2_4__se
  wire :I2_4__up_open
  wire :I2_4__down_25
  wire :I2_4__to_core
  wire :I2_4__pad_in
  wire :I2_4__pad_out
  wire :I2_4__pad_oe
  wire :I2_4__pad_invalid
  wire :I2_4__sel_bypass
  wire :dtl0_1__so
  wire :dtl0_1__por_l
  wire :dtl0_1__clock_dr
  wire :dtl0_1__update_dr
  wire :dtl0_1__reset_l
  wire :dtl0_1__hiz_l
  wire :dtl0_1__shift_dr
  wire :dtl0_1__rst_io_l
  wire :dtl0_1__rst_val_up
  wire :dtl0_1__bso
  wire :dtl0_1__serial_out
  wire :dtl0_1__bsr_si
  wire :dtl0_1__rst_val_dn
  wire :dtl0_1__mode_ctl
  wire :dtl0_1__si
  wire :dtl0_1__data
  wire :dtl0_1__se
  wire :dtl0_1__up_open
  wire :dtl0_1__down_25
  wire :dtl0_1__to_core
  wire :dtl0_1__pad_in
  wire :dtl0_1__pad_out
  wire :dtl0_1__pad_oe
  wire :dtl0_1__pad_invalid
  wire :dtl0_1__sel_bypass
  wire :I57_0__TERM
  wire :I2_5__so
  wire :I2_5__por_l
  wire :I2_5__clock_dr
  wire :I2_5__update_dr
  wire :I2_5__reset_l
  wire :I2_5__hiz_l
  wire :I2_5__shift_dr
  wire :I2_5__rst_io_l
  wire :I2_5__rst_val_up
  wire :I2_5__bso
  wire :I2_5__serial_out
  wire :I2_5__rst_val_dn
  wire :I2_5__mode_ctl
  wire :I2_5__se
  wire :I2_5__up_open
  wire :I2_5__down_25
  wire :I2_5__to_core
  wire :I2_5__pad_in
  wire :I2_5__pad_out
  wire :I2_5__pad_oe
  wire :I2_5__pad_invalid
  wire :I2_5__sel_bypass
  wire :dtl1_2__so
  wire :dtl1_2__por_l
  wire :dtl1_2__clock_dr
  wire :dtl1_2__update_dr
  wire :dtl1_2__reset_l
  wire :dtl1_2__hiz_l
  wire :dtl1_2__shift_dr
  wire :dtl1_2__rst_io_l
  wire :dtl1_2__rst_val_up
  wire :dtl1_2__bso
  wire :dtl1_2__serial_out
  wire :dtl1_2__bsr_si
  wire :dtl1_2__rst_val_dn
  wire :dtl1_2__mode_ctl
  wire :dtl1_2__si
  wire :dtl1_2__data
  wire :dtl1_2__se
  wire :dtl1_2__up_open
  wire :dtl1_2__down_25
  wire :dtl1_2__to_core
  wire :dtl1_2__pad_in
  wire :dtl1_2__pad_out
  wire :dtl1_2__pad_oe
  wire :dtl1_2__pad_invalid
  wire :dtl1_2__sel_bypass
  wire :I57_1__TERM
  wire :dtl1_1__so
  wire :dtl1_1__por_l
  wire :dtl1_1__clock_dr
  wire :dtl1_1__update_dr
  wire :dtl1_1__reset_l
  wire :dtl1_1__hiz_l
  wire :dtl1_1__shift_dr
  wire :dtl1_1__rst_io_l
  wire :dtl1_1__rst_val_up
  wire :dtl1_1__bso
  wire :dtl1_1__serial_out
  wire :dtl1_1__bsr_si
  wire :dtl1_1__rst_val_dn
  wire :dtl1_1__mode_ctl
  wire :dtl1_1__si
  wire :dtl1_1__data
  wire :dtl1_1__se
  wire :dtl1_1__up_open
  wire :dtl1_1__down_25
  wire :dtl1_1__to_core
  wire :dtl1_1__pad_in
  wire :dtl1_1__pad_out
  wire :dtl1_1__pad_oe
  wire :dtl1_1__pad_invalid
  wire :dtl1_1__sel_bypass
  wire :I58_0__TERM
  wire :I57_2__TERM
  wire :I58_1__TERM
  wire :I2_0__so
  wire :I2_0__por_l
  wire :I2_0__clock_dr
  wire :I2_0__update_dr
  wire :I2_0__reset_l
  wire :I2_0__hiz_l
  wire :I2_0__shift_dr
  wire :I2_0__rst_io_l
  wire :I2_0__rst_val_up
  wire :I2_0__bso
  wire :I2_0__serial_out
  wire :I2_0__bsr_si
  wire :I2_0__rst_val_dn
  wire :I2_0__mode_ctl
  wire :I2_0__si
  wire :I2_0__se
  wire :I2_0__up_open
  wire :I2_0__down_25
  wire :I2_0__to_core
  wire :I2_0__pad_in
  wire :I2_0__pad_out
  wire :I2_0__pad_oe
  wire :I2_0__pad_invalid
  wire :I2_0__sel_bypass
  wire :I58_2__TERM
  wire :I61_0__TERM
  wire :I2_1__so
  wire :I2_1__por_l
  wire :I2_1__clock_dr
  wire :I2_1__update_dr
  wire :I2_1__reset_l
  wire :I2_1__hiz_l
  wire :I2_1__shift_dr
  wire :I2_1__rst_io_l
  wire :I2_1__rst_val_up
  wire :I2_1__bso
  wire :I2_1__serial_out
  wire :I2_1__bsr_si
  wire :I2_1__rst_val_dn
  wire :I2_1__mode_ctl
  wire :I2_1__si
  wire :I2_1__se
  wire :I2_1__up_open
  wire :I2_1__down_25
  wire :I2_1__to_core
  wire :I2_1__pad_in
  wire :I2_1__pad_out
  wire :I2_1__pad_oe
  wire :I2_1__pad_invalid
  wire :I2_1__sel_bypass
  wire :dtl0_0__so
  wire :dtl0_0__por_l
  wire :dtl0_0__clock_dr
  wire :dtl0_0__update_dr
  wire :dtl0_0__reset_l
  wire :dtl0_0__hiz_l
  wire :dtl0_0__shift_dr
  wire :dtl0_0__rst_io_l
  wire :dtl0_0__rst_val_up
  wire :dtl0_0__bso
  wire :dtl0_0__serial_out
  wire :dtl0_0__bsr_si
  wire :dtl0_0__rst_val_dn
  wire :dtl0_0__mode_ctl
  wire :dtl0_0__si
  wire :dtl0_0__data
  wire :dtl0_0__se
  wire :dtl0_0__up_open
  wire :dtl0_0__down_25
  wire :dtl0_0__to_core
  wire :dtl0_0__pad_in
  wire :dtl0_0__pad_out
  wire :dtl0_0__pad_oe
  wire :dtl0_0__pad_invalid
  wire :dtl0_0__sel_bypass
  wire :I58_3__TERM
  wire :I61_1__TERM
  wire :I2_2__so
  wire :I2_2__por_l
  wire :I2_2__clock_dr
  wire :I2_2__update_dr
  wire :I2_2__reset_l
  wire :I2_2__hiz_l
  wire :I2_2__shift_dr
  wire :I2_2__rst_io_l
  wire :I2_2__rst_val_up
  wire :I2_2__bso
  wire :I2_2__serial_out
  wire :I2_2__bsr_si
  wire :I2_2__rst_val_dn
  wire :I2_2__mode_ctl
  wire :I2_2__si
  wire :I2_2__se
  wire :I2_2__up_open
  wire :I2_2__down_25
  wire :I2_2__to_core
  wire :I2_2__pad_in
  wire :I2_2__pad_out
  wire :I2_2__pad_oe
  wire :I2_2__pad_invalid
  wire :I2_2__sel_bypass
  wire :I122_TERM
  wire :I51_TERM
  wire :I52_TERM
  wire :I53_TERM
  wire :I54_TERM
  wire :I55_TERM

  instance :I58_4_, Terminator
  port :I58_4__TERM => [:I58_4_, :TERM]

  instance :I61_2_, Terminator
  port :I61_2__TERM => [:I61_2_, :TERM]

  instance :I2_3_, BwIoDtlPad
  port :vss => [:I2_3_, :bypass_enable]
  port [:I2_3_, :so] => :I2_3__so
  port :I2_3__por_l => [:I2_3_, :por_l]
  port :I2_3__clock_dr => [:I2_3_, :clock_dr]
  port :vss => [:I2_3_, :bypass_in]
  port :vss => [:I2_3_, :serial_in]
  port :I2_3__update_dr => [:I2_3_, :update_dr]
  port :ck0 => [:I2_3_, :clk]
  port :I2_3__reset_l => [:I2_3_, :reset_l]
  port :I2_3__hiz_l => [:I2_3_, :hiz_l]
  port :vss => [:I2_3_, :ps_select]
  port :vss => [:I2_3_, :out_type]
  port :I2_3__shift_dr => [:I2_3_, :shift_dr]
  port :I2_3__rst_io_l => [:I2_3_, :rst_io_l]
  port :I2_3__rst_val_up => [:I2_3_, :rst_val_up]
  port [:I2_3_, :bso] => :I2_3__bso
  port [:I2_3_, :serial_out] => :I2_3__serial_out
  port :I2_3__bsr_si => [:I2_3_, :bsr_si]
  port :I2_3__rst_val_dn => [:I2_3_, :rst_val_dn]
  port :I2_3__mode_ctl => [:I2_3_, :mode_ctl]
  port :I2_3__si => [:I2_3_, :si]
  port :vss => [:I2_3_, :oe]
  port :vdd => [:I2_3_, :data]
  port :I2_3__se => [:I2_3_, :se]
  port :I2_3__up_open => [:I2_3_, :up_open]
  port :I2_3__down_25 => [:I2_3_, :down_25]
  port [:I2_3_, :to_core] => :I2_3__to_core
  port :sun_ref => [:I2_3_, :sun_ref]
  port :I2_3__pad_in => [:I2_3_, :pad_in]
  port [:I2_3_, :pad_out] => :I2_3__pad_out
  port [:I2_3_, :pad_oe] => :I2_3__pad_oe
  port [:I2_3_, :pad_invalid] => :I2_3__pad_invalid
  port :vddo => [:I2_3_, :vddo]
  port :cbu0 => [:I2_3_, :cbu]
  port :cbd0 => [:I2_3_, :cbd]
  port :I2_3__sel_bypass => [:I2_3_, :sel_bypass]

  instance :dtl0_2_, BwIoDtlPad
  port :vss => [:dtl0_2_, :bypass_enable]
  port [:dtl0_2_, :so] => :dtl0_2__so
  port :dtl0_2__por_l => [:dtl0_2_, :por_l]
  port :dtl0_2__clock_dr => [:dtl0_2_, :clock_dr]
  port :vss => [:dtl0_2_, :bypass_in]
  port :vss => [:dtl0_2_, :serial_in]
  port :dtl0_2__update_dr => [:dtl0_2_, :update_dr]
  port :ck2 => [:dtl0_2_, :clk]
  port :dtl0_2__reset_l => [:dtl0_2_, :reset_l]
  port :dtl0_2__hiz_l => [:dtl0_2_, :hiz_l]
  port :vss => [:dtl0_2_, :ps_select]
  port :vss => [:dtl0_2_, :out_type]
  port :dtl0_2__shift_dr => [:dtl0_2_, :shift_dr]
  port :dtl0_2__rst_io_l => [:dtl0_2_, :rst_io_l]
  port :dtl0_2__rst_val_up => [:dtl0_2_, :rst_val_up]
  port [:dtl0_2_, :bso] => :dtl0_2__bso
  port [:dtl0_2_, :serial_out] => :dtl0_2__serial_out
  port :dtl0_2__bsr_si => [:dtl0_2_, :bsr_si]
  port :dtl0_2__rst_val_dn => [:dtl0_2_, :rst_val_dn]
  port :dtl0_2__mode_ctl => [:dtl0_2_, :mode_ctl]
  port :dtl0_2__si => [:dtl0_2_, :si]
  port :pack0_en => [:dtl0_2_, :oe]
  port :dtl0_2__data => [:dtl0_2_, :data]
  port :dtl0_2__se => [:dtl0_2_, :se]
  port :dtl0_2__up_open => [:dtl0_2_, :up_open]
  port :dtl0_2__down_25 => [:dtl0_2_, :down_25]
  port [:dtl0_2_, :to_core] => :dtl0_2__to_core
  port :sun_ref => [:dtl0_2_, :sun_ref]
  port :dtl0_2__pad_in => [:dtl0_2_, :pad_in]
  port [:dtl0_2_, :pad_out] => :dtl0_2__pad_out
  port [:dtl0_2_, :pad_oe] => :dtl0_2__pad_oe
  port [:dtl0_2_, :pad_invalid] => :dtl0_2__pad_invalid
  port :vddo => [:dtl0_2_, :vddo]
  port :cbu1 => [:dtl0_2_, :cbu]
  port :cbd1 => [:dtl0_2_, :cbd]
  port :dtl0_2__sel_bypass => [:dtl0_2_, :sel_bypass]

  instance :dtl1_0_, BwIoDtlPad
  port :vss => [:dtl1_0_, :bypass_enable]
  port [:dtl1_0_, :so] => :so
  port :dtl1_0__por_l => [:dtl1_0_, :por_l]
  port :dtl1_0__clock_dr => [:dtl1_0_, :clock_dr]
  port :vss => [:dtl1_0_, :bypass_in]
  port :vss => [:dtl1_0_, :serial_in]
  port :dtl1_0__update_dr => [:dtl1_0_, :update_dr]
  port :ck3 => [:dtl1_0_, :clk]
  port :dtl1_0__reset_l => [:dtl1_0_, :reset_l]
  port :dtl1_0__hiz_l => [:dtl1_0_, :hiz_l]
  port :vss => [:dtl1_0_, :ps_select]
  port :vss => [:dtl1_0_, :out_type]
  port :dtl1_0__shift_dr => [:dtl1_0_, :shift_dr]
  port :dtl1_0__rst_io_l => [:dtl1_0_, :rst_io_l]
  port :dtl1_0__rst_val_up => [:dtl1_0_, :rst_val_up]
  port [:dtl1_0_, :bso] => :bso
  port [:dtl1_0_, :serial_out] => :dtl1_0__serial_out
  port :dtl1_0__bsr_si => [:dtl1_0_, :bsr_si]
  port :dtl1_0__rst_val_dn => [:dtl1_0_, :rst_val_dn]
  port :dtl1_0__mode_ctl => [:dtl1_0_, :mode_ctl]
  port :dtl1_0__si => [:dtl1_0_, :si]
  port :pack1_en => [:dtl1_0_, :oe]
  port :dtl1_0__data => [:dtl1_0_, :data]
  port :dtl1_0__se => [:dtl1_0_, :se]
  port :dtl1_0__up_open => [:dtl1_0_, :up_open]
  port :dtl1_0__down_25 => [:dtl1_0_, :down_25]
  port [:dtl1_0_, :to_core] => :dtl1_0__to_core
  port :sun_ref => [:dtl1_0_, :sun_ref]
  port :dtl1_0__pad_in => [:dtl1_0_, :pad_in]
  port [:dtl1_0_, :pad_out] => :dtl1_0__pad_out
  port [:dtl1_0_, :pad_oe] => :dtl1_0__pad_oe
  port [:dtl1_0_, :pad_invalid] => :dtl1_0__pad_invalid
  port :vddo => [:dtl1_0_, :vddo]
  port :cbu1 => [:dtl1_0_, :cbu]
  port :cbd1 => [:dtl1_0_, :cbd]
  port :dtl1_0__sel_bypass => [:dtl1_0_, :sel_bypass]

  instance :I62, BwU1Ckbuf30x
  port [:I62, :clk] => :ck2
  port :clk => [:I62, :rclk]

  instance :I64, BwU1Ckbuf30x
  port [:I64, :clk] => :ck3
  port :clk => [:I64, :rclk]

  instance :I65, BwU1Ckbuf30x
  port [:I65, :clk] => :ck0
  port :clk => [:I65, :rclk]

  instance :I58_5_, Terminator
  port :I58_5__TERM => [:I58_5_, :TERM]

  instance :I2_4_, BwIoDtlPad
  port :vss => [:I2_4_, :bypass_enable]
  port [:I2_4_, :so] => :I2_4__so
  port :I2_4__por_l => [:I2_4_, :por_l]
  port :I2_4__clock_dr => [:I2_4_, :clock_dr]
  port :vss => [:I2_4_, :bypass_in]
  port :vss => [:I2_4_, :serial_in]
  port :I2_4__update_dr => [:I2_4_, :update_dr]
  port :ck0 => [:I2_4_, :clk]
  port :I2_4__reset_l => [:I2_4_, :reset_l]
  port :I2_4__hiz_l => [:I2_4_, :hiz_l]
  port :vss => [:I2_4_, :ps_select]
  port :vss => [:I2_4_, :out_type]
  port :I2_4__shift_dr => [:I2_4_, :shift_dr]
  port :I2_4__rst_io_l => [:I2_4_, :rst_io_l]
  port :I2_4__rst_val_up => [:I2_4_, :rst_val_up]
  port [:I2_4_, :bso] => :I2_4__bso
  port [:I2_4_, :serial_out] => :I2_4__serial_out
  port :I2_4__bsr_si => [:I2_4_, :bsr_si]
  port :I2_4__rst_val_dn => [:I2_4_, :rst_val_dn]
  port :I2_4__mode_ctl => [:I2_4_, :mode_ctl]
  port :I2_4__si => [:I2_4_, :si]
  port :vss => [:I2_4_, :oe]
  port :vdd => [:I2_4_, :data]
  port :I2_4__se => [:I2_4_, :se]
  port :I2_4__up_open => [:I2_4_, :up_open]
  port :I2_4__down_25 => [:I2_4_, :down_25]
  port [:I2_4_, :to_core] => :I2_4__to_core
  port :sun_ref => [:I2_4_, :sun_ref]
  port :I2_4__pad_in => [:I2_4_, :pad_in]
  port [:I2_4_, :pad_out] => :I2_4__pad_out
  port [:I2_4_, :pad_oe] => :I2_4__pad_oe
  port [:I2_4_, :pad_invalid] => :I2_4__pad_invalid
  port :vddo => [:I2_4_, :vddo]
  port :cbu0 => [:I2_4_, :cbu]
  port :cbd0 => [:I2_4_, :cbd]
  port :I2_4__sel_bypass => [:I2_4_, :sel_bypass]

  instance :dtl0_1_, BwIoDtlPad
  port :vss => [:dtl0_1_, :bypass_enable]
  port [:dtl0_1_, :so] => :dtl0_1__so
  port :dtl0_1__por_l => [:dtl0_1_, :por_l]
  port :dtl0_1__clock_dr => [:dtl0_1_, :clock_dr]
  port :vss => [:dtl0_1_, :bypass_in]
  port :vss => [:dtl0_1_, :serial_in]
  port :dtl0_1__update_dr => [:dtl0_1_, :update_dr]
  port :ck2 => [:dtl0_1_, :clk]
  port :dtl0_1__reset_l => [:dtl0_1_, :reset_l]
  port :dtl0_1__hiz_l => [:dtl0_1_, :hiz_l]
  port :vss => [:dtl0_1_, :ps_select]
  port :vss => [:dtl0_1_, :out_type]
  port :dtl0_1__shift_dr => [:dtl0_1_, :shift_dr]
  port :dtl0_1__rst_io_l => [:dtl0_1_, :rst_io_l]
  port :dtl0_1__rst_val_up => [:dtl0_1_, :rst_val_up]
  port [:dtl0_1_, :bso] => :dtl0_1__bso
  port [:dtl0_1_, :serial_out] => :dtl0_1__serial_out
  port :dtl0_1__bsr_si => [:dtl0_1_, :bsr_si]
  port :dtl0_1__rst_val_dn => [:dtl0_1_, :rst_val_dn]
  port :dtl0_1__mode_ctl => [:dtl0_1_, :mode_ctl]
  port :dtl0_1__si => [:dtl0_1_, :si]
  port :pack0_en => [:dtl0_1_, :oe]
  port :dtl0_1__data => [:dtl0_1_, :data]
  port :dtl0_1__se => [:dtl0_1_, :se]
  port :dtl0_1__up_open => [:dtl0_1_, :up_open]
  port :dtl0_1__down_25 => [:dtl0_1_, :down_25]
  port [:dtl0_1_, :to_core] => :dtl0_1__to_core
  port :sun_ref => [:dtl0_1_, :sun_ref]
  port :dtl0_1__pad_in => [:dtl0_1_, :pad_in]
  port [:dtl0_1_, :pad_out] => :dtl0_1__pad_out
  port [:dtl0_1_, :pad_oe] => :dtl0_1__pad_oe
  port [:dtl0_1_, :pad_invalid] => :dtl0_1__pad_invalid
  port :vddo => [:dtl0_1_, :vddo]
  port :cbu1 => [:dtl0_1_, :cbu]
  port :cbd1 => [:dtl0_1_, :cbd]
  port :dtl0_1__sel_bypass => [:dtl0_1_, :sel_bypass]

  instance :I57_0_, Terminator
  port :I57_0__TERM => [:I57_0_, :TERM]

  instance :I2_5_, BwIoDtlPad
  port :vss => [:I2_5_, :bypass_enable]
  port [:I2_5_, :so] => :I2_5__so
  port :I2_5__por_l => [:I2_5_, :por_l]
  port :I2_5__clock_dr => [:I2_5_, :clock_dr]
  port :vss => [:I2_5_, :bypass_in]
  port :vss => [:I2_5_, :serial_in]
  port :I2_5__update_dr => [:I2_5_, :update_dr]
  port :ck0 => [:I2_5_, :clk]
  port :I2_5__reset_l => [:I2_5_, :reset_l]
  port :I2_5__hiz_l => [:I2_5_, :hiz_l]
  port :vss => [:I2_5_, :ps_select]
  port :vss => [:I2_5_, :out_type]
  port :I2_5__shift_dr => [:I2_5_, :shift_dr]
  port :I2_5__rst_io_l => [:I2_5_, :rst_io_l]
  port :I2_5__rst_val_up => [:I2_5_, :rst_val_up]
  port [:I2_5_, :bso] => :I2_5__bso
  port [:I2_5_, :serial_out] => :I2_5__serial_out
  port :bsr_si => [:I2_5_, :bsr_si]
  port :I2_5__rst_val_dn => [:I2_5_, :rst_val_dn]
  port :I2_5__mode_ctl => [:I2_5_, :mode_ctl]
  port :si => [:I2_5_, :si]
  port :vss => [:I2_5_, :oe]
  port :vdd => [:I2_5_, :data]
  port :I2_5__se => [:I2_5_, :se]
  port :I2_5__up_open => [:I2_5_, :up_open]
  port :I2_5__down_25 => [:I2_5_, :down_25]
  port [:I2_5_, :to_core] => :I2_5__to_core
  port :sun_ref => [:I2_5_, :sun_ref]
  port :I2_5__pad_in => [:I2_5_, :pad_in]
  port [:I2_5_, :pad_out] => :I2_5__pad_out
  port [:I2_5_, :pad_oe] => :I2_5__pad_oe
  port [:I2_5_, :pad_invalid] => :I2_5__pad_invalid
  port :vddo => [:I2_5_, :vddo]
  port :cbu0 => [:I2_5_, :cbu]
  port :cbd0 => [:I2_5_, :cbd]
  port :I2_5__sel_bypass => [:I2_5_, :sel_bypass]

  instance :dtl1_2_, BwIoDtlPad
  port :vss => [:dtl1_2_, :bypass_enable]
  port [:dtl1_2_, :so] => :dtl1_2__so
  port :dtl1_2__por_l => [:dtl1_2_, :por_l]
  port :dtl1_2__clock_dr => [:dtl1_2_, :clock_dr]
  port :vss => [:dtl1_2_, :bypass_in]
  port :vss => [:dtl1_2_, :serial_in]
  port :dtl1_2__update_dr => [:dtl1_2_, :update_dr]
  port :ck3 => [:dtl1_2_, :clk]
  port :dtl1_2__reset_l => [:dtl1_2_, :reset_l]
  port :dtl1_2__hiz_l => [:dtl1_2_, :hiz_l]
  port :vss => [:dtl1_2_, :ps_select]
  port :vss => [:dtl1_2_, :out_type]
  port :dtl1_2__shift_dr => [:dtl1_2_, :shift_dr]
  port :dtl1_2__rst_io_l => [:dtl1_2_, :rst_io_l]
  port :dtl1_2__rst_val_up => [:dtl1_2_, :rst_val_up]
  port [:dtl1_2_, :bso] => :dtl1_2__bso
  port [:dtl1_2_, :serial_out] => :dtl1_2__serial_out
  port :dtl1_2__bsr_si => [:dtl1_2_, :bsr_si]
  port :dtl1_2__rst_val_dn => [:dtl1_2_, :rst_val_dn]
  port :dtl1_2__mode_ctl => [:dtl1_2_, :mode_ctl]
  port :dtl1_2__si => [:dtl1_2_, :si]
  port :pack1_en => [:dtl1_2_, :oe]
  port :dtl1_2__data => [:dtl1_2_, :data]
  port :dtl1_2__se => [:dtl1_2_, :se]
  port :dtl1_2__up_open => [:dtl1_2_, :up_open]
  port :dtl1_2__down_25 => [:dtl1_2_, :down_25]
  port [:dtl1_2_, :to_core] => :dtl1_2__to_core
  port :sun_ref => [:dtl1_2_, :sun_ref]
  port :dtl1_2__pad_in => [:dtl1_2_, :pad_in]
  port [:dtl1_2_, :pad_out] => :dtl1_2__pad_out
  port [:dtl1_2_, :pad_oe] => :dtl1_2__pad_oe
  port [:dtl1_2_, :pad_invalid] => :dtl1_2__pad_invalid
  port :vddo => [:dtl1_2_, :vddo]
  port :cbu1 => [:dtl1_2_, :cbu]
  port :cbd1 => [:dtl1_2_, :cbd]
  port :dtl1_2__sel_bypass => [:dtl1_2_, :sel_bypass]

  instance :I85, BwU1Ckbuf30x
  port [:I85, :clk] => :ck1
  port :clk => [:I85, :rclk]

  instance :I57_1_, Terminator
  port :I57_1__TERM => [:I57_1_, :TERM]

  instance :dtl1_1_, BwIoDtlPad
  port :vss => [:dtl1_1_, :bypass_enable]
  port [:dtl1_1_, :so] => :dtl1_1__so
  port :dtl1_1__por_l => [:dtl1_1_, :por_l]
  port :dtl1_1__clock_dr => [:dtl1_1_, :clock_dr]
  port :vss => [:dtl1_1_, :bypass_in]
  port :vss => [:dtl1_1_, :serial_in]
  port :dtl1_1__update_dr => [:dtl1_1_, :update_dr]
  port :ck3 => [:dtl1_1_, :clk]
  port :dtl1_1__reset_l => [:dtl1_1_, :reset_l]
  port :dtl1_1__hiz_l => [:dtl1_1_, :hiz_l]
  port :vss => [:dtl1_1_, :ps_select]
  port :vss => [:dtl1_1_, :out_type]
  port :dtl1_1__shift_dr => [:dtl1_1_, :shift_dr]
  port :dtl1_1__rst_io_l => [:dtl1_1_, :rst_io_l]
  port :dtl1_1__rst_val_up => [:dtl1_1_, :rst_val_up]
  port [:dtl1_1_, :bso] => :dtl1_1__bso
  port [:dtl1_1_, :serial_out] => :dtl1_1__serial_out
  port :dtl1_1__bsr_si => [:dtl1_1_, :bsr_si]
  port :dtl1_1__rst_val_dn => [:dtl1_1_, :rst_val_dn]
  port :dtl1_1__mode_ctl => [:dtl1_1_, :mode_ctl]
  port :dtl1_1__si => [:dtl1_1_, :si]
  port :pack1_en => [:dtl1_1_, :oe]
  port :dtl1_1__data => [:dtl1_1_, :data]
  port :dtl1_1__se => [:dtl1_1_, :se]
  port :dtl1_1__up_open => [:dtl1_1_, :up_open]
  port :dtl1_1__down_25 => [:dtl1_1_, :down_25]
  port [:dtl1_1_, :to_core] => :dtl1_1__to_core
  port :sun_ref => [:dtl1_1_, :sun_ref]
  port :dtl1_1__pad_in => [:dtl1_1_, :pad_in]
  port [:dtl1_1_, :pad_out] => :dtl1_1__pad_out
  port [:dtl1_1_, :pad_oe] => :dtl1_1__pad_oe
  port [:dtl1_1_, :pad_invalid] => :dtl1_1__pad_invalid
  port :vddo => [:dtl1_1_, :vddo]
  port :cbu1 => [:dtl1_1_, :cbu]
  port :cbd1 => [:dtl1_1_, :cbd]
  port :dtl1_1__sel_bypass => [:dtl1_1_, :sel_bypass]

  instance :I58_0_, Terminator
  port :I58_0__TERM => [:I58_0_, :TERM]

  instance :I57_2_, Terminator
  port :I57_2__TERM => [:I57_2_, :TERM]

  instance :I58_1_, Terminator
  port :I58_1__TERM => [:I58_1_, :TERM]

  instance :I2_0_, BwIoDtlPad
  port :vss => [:I2_0_, :bypass_enable]
  port [:I2_0_, :so] => :I2_0__so
  port :I2_0__por_l => [:I2_0_, :por_l]
  port :I2_0__clock_dr => [:I2_0_, :clock_dr]
  port :vss => [:I2_0_, :bypass_in]
  port :vss => [:I2_0_, :serial_in]
  port :I2_0__update_dr => [:I2_0_, :update_dr]
  port :ck1 => [:I2_0_, :clk]
  port :I2_0__reset_l => [:I2_0_, :reset_l]
  port :I2_0__hiz_l => [:I2_0_, :hiz_l]
  port :vss => [:I2_0_, :ps_select]
  port :vss => [:I2_0_, :out_type]
  port :I2_0__shift_dr => [:I2_0_, :shift_dr]
  port :I2_0__rst_io_l => [:I2_0_, :rst_io_l]
  port :I2_0__rst_val_up => [:I2_0_, :rst_val_up]
  port [:I2_0_, :bso] => :I2_0__bso
  port [:I2_0_, :serial_out] => :I2_0__serial_out
  port :I2_0__bsr_si => [:I2_0_, :bsr_si]
  port :I2_0__rst_val_dn => [:I2_0_, :rst_val_dn]
  port :I2_0__mode_ctl => [:I2_0_, :mode_ctl]
  port :I2_0__si => [:I2_0_, :si]
  port :vss => [:I2_0_, :oe]
  port :vdd => [:I2_0_, :data]
  port :I2_0__se => [:I2_0_, :se]
  port :I2_0__up_open => [:I2_0_, :up_open]
  port :I2_0__down_25 => [:I2_0_, :down_25]
  port [:I2_0_, :to_core] => :I2_0__to_core
  port :sun_ref => [:I2_0_, :sun_ref]
  port :I2_0__pad_in => [:I2_0_, :pad_in]
  port [:I2_0_, :pad_out] => :I2_0__pad_out
  port [:I2_0_, :pad_oe] => :I2_0__pad_oe
  port [:I2_0_, :pad_invalid] => :I2_0__pad_invalid
  port :vddo => [:I2_0_, :vddo]
  port :cbu0 => [:I2_0_, :cbu]
  port :cbd0 => [:I2_0_, :cbd]
  port :I2_0__sel_bypass => [:I2_0_, :sel_bypass]

  instance :I58_2_, Terminator
  port :I58_2__TERM => [:I58_2_, :TERM]

  instance :I61_0_, Terminator
  port :I61_0__TERM => [:I61_0_, :TERM]

  instance :I2_1_, BwIoDtlPad
  port :vss => [:I2_1_, :bypass_enable]
  port [:I2_1_, :so] => :I2_1__so
  port :I2_1__por_l => [:I2_1_, :por_l]
  port :I2_1__clock_dr => [:I2_1_, :clock_dr]
  port :vss => [:I2_1_, :bypass_in]
  port :vss => [:I2_1_, :serial_in]
  port :I2_1__update_dr => [:I2_1_, :update_dr]
  port :ck1 => [:I2_1_, :clk]
  port :I2_1__reset_l => [:I2_1_, :reset_l]
  port :I2_1__hiz_l => [:I2_1_, :hiz_l]
  port :vss => [:I2_1_, :ps_select]
  port :vss => [:I2_1_, :out_type]
  port :I2_1__shift_dr => [:I2_1_, :shift_dr]
  port :I2_1__rst_io_l => [:I2_1_, :rst_io_l]
  port :I2_1__rst_val_up => [:I2_1_, :rst_val_up]
  port [:I2_1_, :bso] => :I2_1__bso
  port [:I2_1_, :serial_out] => :I2_1__serial_out
  port :I2_1__bsr_si => [:I2_1_, :bsr_si]
  port :I2_1__rst_val_dn => [:I2_1_, :rst_val_dn]
  port :I2_1__mode_ctl => [:I2_1_, :mode_ctl]
  port :I2_1__si => [:I2_1_, :si]
  port :vss => [:I2_1_, :oe]
  port :vdd => [:I2_1_, :data]
  port :I2_1__se => [:I2_1_, :se]
  port :I2_1__up_open => [:I2_1_, :up_open]
  port :I2_1__down_25 => [:I2_1_, :down_25]
  port [:I2_1_, :to_core] => :I2_1__to_core
  port :sun_ref => [:I2_1_, :sun_ref]
  port :I2_1__pad_in => [:I2_1_, :pad_in]
  port [:I2_1_, :pad_out] => :I2_1__pad_out
  port [:I2_1_, :pad_oe] => :I2_1__pad_oe
  port [:I2_1_, :pad_invalid] => :I2_1__pad_invalid
  port :vddo => [:I2_1_, :vddo]
  port :cbu0 => [:I2_1_, :cbu]
  port :cbd0 => [:I2_1_, :cbd]
  port :I2_1__sel_bypass => [:I2_1_, :sel_bypass]

  instance :dtl0_0_, BwIoDtlPad
  port :vss => [:dtl0_0_, :bypass_enable]
  port [:dtl0_0_, :so] => :dtl0_0__so
  port :dtl0_0__por_l => [:dtl0_0_, :por_l]
  port :dtl0_0__clock_dr => [:dtl0_0_, :clock_dr]
  port :vss => [:dtl0_0_, :bypass_in]
  port :vss => [:dtl0_0_, :serial_in]
  port :dtl0_0__update_dr => [:dtl0_0_, :update_dr]
  port :ck2 => [:dtl0_0_, :clk]
  port :dtl0_0__reset_l => [:dtl0_0_, :reset_l]
  port :dtl0_0__hiz_l => [:dtl0_0_, :hiz_l]
  port :vss => [:dtl0_0_, :ps_select]
  port :vss => [:dtl0_0_, :out_type]
  port :dtl0_0__shift_dr => [:dtl0_0_, :shift_dr]
  port :dtl0_0__rst_io_l => [:dtl0_0_, :rst_io_l]
  port :dtl0_0__rst_val_up => [:dtl0_0_, :rst_val_up]
  port [:dtl0_0_, :bso] => :dtl0_0__bso
  port [:dtl0_0_, :serial_out] => :dtl0_0__serial_out
  port :dtl0_0__bsr_si => [:dtl0_0_, :bsr_si]
  port :dtl0_0__rst_val_dn => [:dtl0_0_, :rst_val_dn]
  port :dtl0_0__mode_ctl => [:dtl0_0_, :mode_ctl]
  port :dtl0_0__si => [:dtl0_0_, :si]
  port :pack0_en => [:dtl0_0_, :oe]
  port :dtl0_0__data => [:dtl0_0_, :data]
  port :dtl0_0__se => [:dtl0_0_, :se]
  port :dtl0_0__up_open => [:dtl0_0_, :up_open]
  port :dtl0_0__down_25 => [:dtl0_0_, :down_25]
  port [:dtl0_0_, :to_core] => :dtl0_0__to_core
  port :sun_ref => [:dtl0_0_, :sun_ref]
  port :dtl0_0__pad_in => [:dtl0_0_, :pad_in]
  port [:dtl0_0_, :pad_out] => :dtl0_0__pad_out
  port [:dtl0_0_, :pad_oe] => :dtl0_0__pad_oe
  port [:dtl0_0_, :pad_invalid] => :dtl0_0__pad_invalid
  port :vddo => [:dtl0_0_, :vddo]
  port :cbu1 => [:dtl0_0_, :cbu]
  port :cbd1 => [:dtl0_0_, :cbd]
  port :dtl0_0__sel_bypass => [:dtl0_0_, :sel_bypass]

  instance :I58_3_, Terminator
  port :I58_3__TERM => [:I58_3_, :TERM]

  instance :I61_1_, Terminator
  port :I61_1__TERM => [:I61_1_, :TERM]

  instance :I2_2_, BwIoDtlPad
  port :vss => [:I2_2_, :bypass_enable]
  port [:I2_2_, :so] => :I2_2__so
  port :I2_2__por_l => [:I2_2_, :por_l]
  port :I2_2__clock_dr => [:I2_2_, :clock_dr]
  port :vss => [:I2_2_, :bypass_in]
  port :vss => [:I2_2_, :serial_in]
  port :I2_2__update_dr => [:I2_2_, :update_dr]
  port :ck1 => [:I2_2_, :clk]
  port :I2_2__reset_l => [:I2_2_, :reset_l]
  port :I2_2__hiz_l => [:I2_2_, :hiz_l]
  port :vss => [:I2_2_, :ps_select]
  port :vss => [:I2_2_, :out_type]
  port :I2_2__shift_dr => [:I2_2_, :shift_dr]
  port :I2_2__rst_io_l => [:I2_2_, :rst_io_l]
  port :I2_2__rst_val_up => [:I2_2_, :rst_val_up]
  port [:I2_2_, :bso] => :I2_2__bso
  port [:I2_2_, :serial_out] => :I2_2__serial_out
  port :I2_2__bsr_si => [:I2_2_, :bsr_si]
  port :I2_2__rst_val_dn => [:I2_2_, :rst_val_dn]
  port :I2_2__mode_ctl => [:I2_2_, :mode_ctl]
  port :I2_2__si => [:I2_2_, :si]
  port :vss => [:I2_2_, :oe]
  port :vdd => [:I2_2_, :data]
  port :I2_2__se => [:I2_2_, :se]
  port :I2_2__up_open => [:I2_2_, :up_open]
  port :I2_2__down_25 => [:I2_2_, :down_25]
  port [:I2_2_, :to_core] => :I2_2__to_core
  port :sun_ref => [:I2_2_, :sun_ref]
  port :I2_2__pad_in => [:I2_2_, :pad_in]
  port [:I2_2_, :pad_out] => :I2_2__pad_out
  port [:I2_2_, :pad_oe] => :I2_2__pad_oe
  port [:I2_2_, :pad_invalid] => :I2_2__pad_invalid
  port :vddo => [:I2_2_, :vddo]
  port :cbu0 => [:I2_2_, :cbu]
  port :cbd0 => [:I2_2_, :cbd]
  port :I2_2__sel_bypass => [:I2_2_, :sel_bypass]

  instance :I122, Terminator
  port :I122_TERM => [:I122, :TERM]

  instance :I51, Terminator
  port :I51_TERM => [:I51, :TERM]

  instance :I52, Terminator
  port :I52_TERM => [:I52, :TERM]

  instance :I53, Terminator
  port :I53_TERM => [:I53, :TERM]

  instance :I54, Terminator
  port :I54_TERM => [:I54, :TERM]

  instance :I55, Terminator
  port :I55_TERM => [:I55, :TERM]

  behavior do
    jpack5 <= jpack5_in
    jpack4 <= jpack4_in
    jpack1 <= jpack1_in
    jpack0 <= jpack0_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I58_4__TERM <= self.I2_4__serial_out
    self.I61_2__TERM <= dtl1_2__serial_out
    self.I2_3__por_l <= por_l_buf[0]
    self.I2_3__clock_dr <= clock_dr_buf[0]
    self.I2_3__update_dr <= update_dr_buf[0]
    self.I2_3__reset_l <= reset_l_buf[0]
    self.I2_3__hiz_l <= hiz_l_buf[0]
    self.I2_3__shift_dr <= shift_dr_buf[0]
    self.I2_3__rst_io_l <= rst_io_l_buf[0]
    self.I2_3__rst_val_up <= rst_val_up_buf[0]
    self.I2_3__bsr_si <= self.I2_4__bso
    self.I2_3__rst_val_dn <= rst_val_dn_buf[0]
    self.I2_3__mode_ctl <= mode_ctl_buf[0]
    self.I2_3__si <= self.I2_4__so
    self.I2_3__se <= se_buf[0]
    self.I2_3__up_open <= up_open_buf[0]
    self.I2_3__down_25 <= down_25_buf[0]
    self.I2_3__pad_in <= jpack4[1]
    self.I2_3__sel_bypass <= sel_bypass_buf[0]
    dtl0_2__por_l <= por_l_buf[1]
    dtl0_2__clock_dr <= clock_dr_buf[1]
    dtl0_2__update_dr <= update_dr_buf[1]
    dtl0_2__reset_l <= reset_l_buf[1]
    dtl0_2__hiz_l <= hiz_l_buf[1]
    dtl0_2__shift_dr <= shift_dr_buf[1]
    dtl0_2__rst_io_l <= rst_io_l_buf[1]
    dtl0_2__rst_val_up <= rst_val_up_buf[1]
    dtl0_2__bsr_si <= self.I2_0__bso
    dtl0_2__rst_val_dn <= rst_val_dn_buf[1]
    dtl0_2__mode_ctl <= mode_ctl_buf[1]
    dtl0_2__si <= self.I2_0__so
    dtl0_2__data <= j_pack0[0]
    dtl0_2__se <= se_buf[1]
    dtl0_2__up_open <= up_open_buf[1]
    dtl0_2__down_25 <= down_25_buf[1]
    dtl0_2__pad_in <= jpack0[0]
    dtl0_2__sel_bypass <= sel_bypass_buf[1]
    dtl1_0__por_l <= por_l_buf[1]
    dtl1_0__clock_dr <= clock_dr_buf[1]
    dtl1_0__update_dr <= update_dr_buf[1]
    dtl1_0__reset_l <= reset_l_buf[1]
    dtl1_0__hiz_l <= hiz_l_buf[1]
    dtl1_0__shift_dr <= shift_dr_buf[1]
    dtl1_0__rst_io_l <= rst_io_l_buf[1]
    dtl1_0__rst_val_up <= rst_val_up_buf[1]
    dtl1_0__bsr_si <= dtl0_0__bso
    dtl1_0__rst_val_dn <= rst_val_dn_buf[1]
    dtl1_0__mode_ctl <= mode_ctl_buf[1]
    dtl1_0__si <= dtl0_0__so
    dtl1_0__data <= j_pack1[2]
    dtl1_0__se <= se_buf[1]
    dtl1_0__up_open <= up_open_buf[1]
    dtl1_0__down_25 <= down_25_buf[1]
    dtl1_0__pad_in <= jpack1[2]
    dtl1_0__sel_bypass <= sel_bypass_buf[1]
    self.I58_5__TERM <= self.I2_5__serial_out
    self.I2_4__por_l <= por_l_buf[0]
    self.I2_4__clock_dr <= clock_dr_buf[0]
    self.I2_4__update_dr <= update_dr_buf[0]
    self.I2_4__reset_l <= reset_l_buf[0]
    self.I2_4__hiz_l <= hiz_l_buf[0]
    self.I2_4__shift_dr <= shift_dr_buf[0]
    self.I2_4__rst_io_l <= rst_io_l_buf[0]
    self.I2_4__rst_val_up <= rst_val_up_buf[0]
    self.I2_4__bsr_si <= self.I2_5__bso
    self.I2_4__rst_val_dn <= rst_val_dn_buf[0]
    self.I2_4__mode_ctl <= mode_ctl_buf[0]
    self.I2_4__si <= self.I2_5__so
    self.I2_4__se <= se_buf[0]
    self.I2_4__up_open <= up_open_buf[0]
    self.I2_4__down_25 <= down_25_buf[0]
    self.I2_4__pad_in <= jpack5[0]
    self.I2_4__sel_bypass <= sel_bypass_buf[0]
    dtl0_1__por_l <= por_l_buf[1]
    dtl0_1__clock_dr <= clock_dr_buf[1]
    dtl0_1__update_dr <= update_dr_buf[1]
    dtl0_1__reset_l <= reset_l_buf[1]
    dtl0_1__hiz_l <= hiz_l_buf[1]
    dtl0_1__shift_dr <= shift_dr_buf[1]
    dtl0_1__rst_io_l <= rst_io_l_buf[1]
    dtl0_1__rst_val_up <= rst_val_up_buf[1]
    dtl0_1__bsr_si <= dtl1_2__bso
    dtl0_1__rst_val_dn <= rst_val_dn_buf[1]
    dtl0_1__mode_ctl <= mode_ctl_buf[1]
    dtl0_1__si <= dtl1_2__so
    dtl0_1__data <= j_pack0[1]
    dtl0_1__se <= se_buf[1]
    dtl0_1__up_open <= up_open_buf[1]
    dtl0_1__down_25 <= down_25_buf[1]
    dtl0_1__pad_in <= jpack0[1]
    dtl0_1__sel_bypass <= sel_bypass_buf[1]
    self.I57_0__TERM <= dtl0_0__serial_out
    self.I2_5__por_l <= por_l_buf[0]
    self.I2_5__clock_dr <= clock_dr_buf[0]
    self.I2_5__update_dr <= update_dr_buf[0]
    self.I2_5__reset_l <= reset_l_buf[0]
    self.I2_5__hiz_l <= hiz_l_buf[0]
    self.I2_5__shift_dr <= shift_dr_buf[0]
    self.I2_5__rst_io_l <= rst_io_l_buf[0]
    self.I2_5__rst_val_up <= rst_val_up_buf[0]
    self.I2_5__rst_val_dn <= rst_val_dn_buf[0]
    self.I2_5__mode_ctl <= mode_ctl_buf[0]
    self.I2_5__se <= se_buf[0]
    self.I2_5__up_open <= up_open_buf[0]
    self.I2_5__down_25 <= down_25_buf[0]
    self.I2_5__pad_in <= jpack4[0]
    self.I2_5__sel_bypass <= sel_bypass_buf[0]
    dtl1_2__por_l <= por_l_buf[1]
    dtl1_2__clock_dr <= clock_dr_buf[1]
    dtl1_2__update_dr <= update_dr_buf[1]
    dtl1_2__reset_l <= reset_l_buf[1]
    dtl1_2__hiz_l <= hiz_l_buf[1]
    dtl1_2__shift_dr <= shift_dr_buf[1]
    dtl1_2__rst_io_l <= rst_io_l_buf[1]
    dtl1_2__rst_val_up <= rst_val_up_buf[1]
    dtl1_2__bsr_si <= dtl0_2__bso
    dtl1_2__rst_val_dn <= rst_val_dn_buf[1]
    dtl1_2__mode_ctl <= mode_ctl_buf[1]
    dtl1_2__si <= dtl0_2__so
    dtl1_2__data <= j_pack1[0]
    dtl1_2__se <= se_buf[1]
    dtl1_2__up_open <= up_open_buf[1]
    dtl1_2__down_25 <= down_25_buf[1]
    dtl1_2__pad_in <= jpack1[0]
    dtl1_2__sel_bypass <= sel_bypass_buf[1]
    self.I57_1__TERM <= dtl0_1__serial_out
    dtl1_1__por_l <= por_l_buf[1]
    dtl1_1__clock_dr <= clock_dr_buf[1]
    dtl1_1__update_dr <= update_dr_buf[1]
    dtl1_1__reset_l <= reset_l_buf[1]
    dtl1_1__hiz_l <= hiz_l_buf[1]
    dtl1_1__shift_dr <= shift_dr_buf[1]
    dtl1_1__rst_io_l <= rst_io_l_buf[1]
    dtl1_1__rst_val_up <= rst_val_up_buf[1]
    dtl1_1__bsr_si <= dtl0_1__bso
    dtl1_1__rst_val_dn <= rst_val_dn_buf[1]
    dtl1_1__mode_ctl <= mode_ctl_buf[1]
    dtl1_1__si <= dtl0_1__so
    dtl1_1__data <= j_pack1[1]
    dtl1_1__se <= se_buf[1]
    dtl1_1__up_open <= up_open_buf[1]
    dtl1_1__down_25 <= down_25_buf[1]
    dtl1_1__pad_in <= jpack1[1]
    dtl1_1__sel_bypass <= sel_bypass_buf[1]
    self.I58_0__TERM <= self.I2_0__serial_out
    self.I57_2__TERM <= dtl0_2__serial_out
    self.I58_1__TERM <= self.I2_1__serial_out
    self.I2_0__por_l <= por_l_buf[0]
    self.I2_0__clock_dr <= clock_dr_buf[0]
    self.I2_0__update_dr <= update_dr_buf[0]
    self.I2_0__reset_l <= reset_l_buf[0]
    self.I2_0__hiz_l <= hiz_l_buf[0]
    self.I2_0__shift_dr <= shift_dr_buf[0]
    self.I2_0__rst_io_l <= rst_io_l_buf[0]
    self.I2_0__rst_val_up <= rst_val_up_buf[0]
    self.I2_0__bsr_si <= self.I2_1__bso
    self.I2_0__rst_val_dn <= rst_val_dn_buf[0]
    self.I2_0__mode_ctl <= mode_ctl_buf[0]
    self.I2_0__si <= self.I2_1__so
    self.I2_0__se <= se_buf[0]
    self.I2_0__up_open <= up_open_buf[0]
    self.I2_0__down_25 <= down_25_buf[0]
    self.I2_0__pad_in <= jpack5[2]
    self.I2_0__sel_bypass <= sel_bypass_buf[0]
    self.I58_2__TERM <= self.I2_2__serial_out
    self.I61_0__TERM <= dtl1_0__serial_out
    self.I2_1__por_l <= por_l_buf[0]
    self.I2_1__clock_dr <= clock_dr_buf[0]
    self.I2_1__update_dr <= update_dr_buf[0]
    self.I2_1__reset_l <= reset_l_buf[0]
    self.I2_1__hiz_l <= hiz_l_buf[0]
    self.I2_1__shift_dr <= shift_dr_buf[0]
    self.I2_1__rst_io_l <= rst_io_l_buf[0]
    self.I2_1__rst_val_up <= rst_val_up_buf[0]
    self.I2_1__bsr_si <= self.I2_2__bso
    self.I2_1__rst_val_dn <= rst_val_dn_buf[0]
    self.I2_1__mode_ctl <= mode_ctl_buf[0]
    self.I2_1__si <= self.I2_2__so
    self.I2_1__se <= se_buf[0]
    self.I2_1__up_open <= up_open_buf[0]
    self.I2_1__down_25 <= down_25_buf[0]
    self.I2_1__pad_in <= jpack4[2]
    self.I2_1__sel_bypass <= sel_bypass_buf[0]
    dtl0_0__por_l <= por_l_buf[1]
    dtl0_0__clock_dr <= clock_dr_buf[1]
    dtl0_0__update_dr <= update_dr_buf[1]
    dtl0_0__reset_l <= reset_l_buf[1]
    dtl0_0__hiz_l <= hiz_l_buf[1]
    dtl0_0__shift_dr <= shift_dr_buf[1]
    dtl0_0__rst_io_l <= rst_io_l_buf[1]
    dtl0_0__rst_val_up <= rst_val_up_buf[1]
    dtl0_0__bsr_si <= dtl1_1__bso
    dtl0_0__rst_val_dn <= rst_val_dn_buf[1]
    dtl0_0__mode_ctl <= mode_ctl_buf[1]
    dtl0_0__si <= dtl1_1__so
    dtl0_0__data <= j_pack0[2]
    dtl0_0__se <= se_buf[1]
    dtl0_0__up_open <= up_open_buf[1]
    dtl0_0__down_25 <= down_25_buf[1]
    dtl0_0__pad_in <= jpack0[2]
    dtl0_0__sel_bypass <= sel_bypass_buf[1]
    self.I58_3__TERM <= self.I2_3__serial_out
    self.I61_1__TERM <= dtl1_1__serial_out
    self.I2_2__por_l <= por_l_buf[0]
    self.I2_2__clock_dr <= clock_dr_buf[0]
    self.I2_2__update_dr <= update_dr_buf[0]
    self.I2_2__reset_l <= reset_l_buf[0]
    self.I2_2__hiz_l <= hiz_l_buf[0]
    self.I2_2__shift_dr <= shift_dr_buf[0]
    self.I2_2__rst_io_l <= rst_io_l_buf[0]
    self.I2_2__rst_val_up <= rst_val_up_buf[0]
    self.I2_2__bsr_si <= self.I2_3__bso
    self.I2_2__rst_val_dn <= rst_val_dn_buf[0]
    self.I2_2__mode_ctl <= mode_ctl_buf[0]
    self.I2_2__si <= self.I2_3__so
    self.I2_2__se <= se_buf[0]
    self.I2_2__up_open <= up_open_buf[0]
    self.I2_2__down_25 <= down_25_buf[0]
    self.I2_2__pad_in <= jpack5[1]
    self.I2_2__sel_bypass <= sel_bypass_buf[0]
    self.I122_TERM <= dtl0_0__to_core
    self.I51_TERM <= dtl0_1__to_core
    self.I52_TERM <= dtl0_2__to_core
    self.I53_TERM <= dtl1_0__to_core
    self.I54_TERM <= dtl1_1__to_core
    self.I55_TERM <= dtl1_2__to_core
    scan <= cat(
      dtl0_2__so, dtl1_2__so, dtl0_1__so, dtl1_1__so, dtl0_0__so, self.I2_5__so, self.I2_4__so,
      self.I2_3__so, self.I2_2__so, self.I2_1__so, self.I2_0__so
    )
    bscan <= cat(
      dtl0_2__bso, dtl1_2__bso, dtl0_1__bso, dtl1_1__bso, dtl0_0__bso, self.I2_5__bso, self.I2_4__bso,
      self.I2_3__bso, self.I2_2__bso, self.I2_1__bso, self.I2_0__bso
    )
    net64 <= cat(
      self.I2_0__serial_out, self.I2_1__serial_out, self.I2_2__serial_out, self.I2_3__serial_out,
      self.I2_4__serial_out, self.I2_5__serial_out
    )
    pack4 <= cat(self.I2_1__to_core, self.I2_3__to_core, self.I2_5__to_core)
    jpack4_out <= cat(self.I2_1__pad_out, self.I2_3__pad_out, self.I2_5__pad_out)
    jpack4_oe <= cat(self.I2_1__pad_oe, self.I2_3__pad_oe, self.I2_5__pad_oe)
    jpack4_invalid <= cat(self.I2_1__pad_invalid, self.I2_3__pad_invalid, self.I2_5__pad_invalid)
    net132 <= cat(dtl0_0__serial_out, dtl0_1__serial_out, dtl0_2__serial_out)
    pack0out <= cat(dtl0_0__to_core, dtl0_1__to_core, dtl0_2__to_core)
    jpack0_out <= cat(dtl0_0__pad_out, dtl0_1__pad_out, dtl0_2__pad_out)
    jpack0_oe <= cat(dtl0_0__pad_oe, dtl0_1__pad_oe, dtl0_2__pad_oe)
    jpack0_invalid <= cat(dtl0_0__pad_invalid, dtl0_1__pad_invalid, dtl0_2__pad_invalid)
    net98 <= cat(dtl1_0__serial_out, dtl1_1__serial_out, dtl1_2__serial_out)
    pack1out <= cat(dtl1_0__to_core, dtl1_1__to_core, dtl1_2__to_core)
    jpack1_out <= cat(dtl1_0__pad_out, dtl1_1__pad_out, dtl1_2__pad_out)
    jpack1_oe <= cat(dtl1_0__pad_oe, dtl1_1__pad_oe, dtl1_2__pad_oe)
    jpack1_invalid <= cat(dtl1_0__pad_invalid, dtl1_1__pad_invalid, dtl1_2__pad_invalid)
    pack5 <= cat(self.I2_0__to_core, self.I2_2__to_core, self.I2_4__to_core)
    jpack5_out <= cat(self.I2_0__pad_out, self.I2_2__pad_out, self.I2_4__pad_out)
    jpack5_oe <= cat(self.I2_0__pad_oe, self.I2_2__pad_oe, self.I2_4__pad_oe)
    jpack5_invalid <= cat(self.I2_0__pad_invalid, self.I2_2__pad_invalid, self.I2_4__pad_invalid)
  end
end
