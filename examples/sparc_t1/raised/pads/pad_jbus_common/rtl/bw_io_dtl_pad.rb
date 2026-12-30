# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_pad.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtl_pad.v:22 (fixed configuration)
class BwIoDtlPad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_pad"
  end

  input :bypass_enable
  output :so
  input :por_l
  input :clock_dr
  input :bypass_in
  input :serial_in
  input :update_dr
  input :clk
  input :reset_l
  input :hiz_l
  input :ps_select
  input :out_type
  input :shift_dr
  input :rst_io_l
  input :rst_val_up
  output :bso
  output :serial_out
  input :bsr_si
  input :rst_val_dn
  input :mode_ctl
  input :si
  input :oe
  input :data
  input :se
  input :up_open
  input :down_25
  output :to_core
  input :sun_ref
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :vddo
  input :cbu, width: 8
  input :cbd, width: 8
  input :sel_bypass

  wire :pad
  wire :pad_dn25_l
  wire :cmsi_clk_en_l
  wire :se_buf
  wire :q_up_pad
  wire :net82
  wire :bsr_dn_l
  wire :so_bscan
  wire :q_dn_pad_l
  wire :rcvr_data_to_bsr
  wire :pad_clk_en_l
  wire :por
  wire :bsr_data_to_core
  wire :q_dn25_pad_l
  wire :cmsi_l
  wire :bsr_dn25_l
  wire :pad_up
  wire :bsr_up
  wire :pad_dn_l

  instance :dtlhstl_rcv, BwIoDtlhstlRcv
  port [:dtlhstl_rcv, :out] => :to_core
  port [:dtlhstl_rcv, :so] => :so
  port :pad => [:dtlhstl_rcv, :pad]
  port :sun_ref => [:dtlhstl_rcv, :sun_ref]
  port :clk => [:dtlhstl_rcv, :clk]
  port :pad_clk_en_l => [:dtlhstl_rcv, :pad_clk_en_l]
  port :cmsi_clk_en_l => [:dtlhstl_rcv, :cmsi_clk_en_l]
  port :cmsi_l => [:dtlhstl_rcv, :cmsi_l]
  port :se_buf => [:dtlhstl_rcv, :se_buf]
  port :vddo => [:dtlhstl_rcv, :vddo]

  instance :dtl_edge, BwIoDtlEdgelogic
  port [:dtl_edge, :pad_up] => :pad_up
  port [:dtl_edge, :pad_dn_l] => :pad_dn_l
  port [:dtl_edge, :pad_dn25_l] => :pad_dn25_l
  port [:dtl_edge, :pad_clk_en_l] => :pad_clk_en_l
  port [:dtl_edge, :cmsi_clk_en_l] => :cmsi_clk_en_l
  port [:dtl_edge, :cmsi_l] => :cmsi_l
  port [:dtl_edge, :se_buf] => :se_buf
  port [:dtl_edge, :bsr_up] => :q_up_pad
  port [:dtl_edge, :bsr_dn_l] => :q_dn_pad_l
  port [:dtl_edge, :bsr_dn25_l] => :q_dn25_pad_l
  port [:dtl_edge, :por] => :por
  port :data => [:dtl_edge, :data]
  port :oe => [:dtl_edge, :oe]
  port :so_bscan => [:dtl_edge, :si]
  port :reset_l => [:dtl_edge, :reset_l]
  port :sel_bypass => [:dtl_edge, :sel_bypass]
  port :clk => [:dtl_edge, :clk]
  port :mode_ctl => [:dtl_edge, :bsr_mode]
  port :up_open => [:dtl_edge, :up_open]
  port :down_25 => [:dtl_edge, :down_25]
  port :por_l => [:dtl_edge, :por_l]
  port :se => [:dtl_edge, :se]
  port :bsr_data_to_core => [:dtl_edge, :bsr_data_to_core]

  instance :bscan, BwIoDtlBscan
  port [:bscan, :q_dn_mux_l] => :bsr_dn_l
  port :rst_val_up => [:bscan, :rst_val_up]
  port :mode_ctl => [:bscan, :mode_ctl]
  port [:bscan, :serial_out] => :serial_out
  port [:bscan, :bsr_so] => :bso
  port :bsr_si => [:bscan, :bsr_si]
  port :se => [:bscan, :se]
  port :q_dn25_pad_l => [:bscan, :q25_dn_pad_l]
  port :q_up_pad => [:bscan, :q_up_pad]
  port :update_dr => [:bscan, :update_dr]
  port :out_type => [:bscan, :out_type]
  port [:bscan, :q25_dn_mux_l] => :bsr_dn25_l
  port [:bscan, :bsr_data_to_core] => :bsr_data_to_core
  port :rcvr_data_to_bsr => [:bscan, :rcvr_data_to_bsr]
  port :shift_dr => [:bscan, :shift_dr]
  port :up_open => [:bscan, :up_open]
  port :ps_select => [:bscan, :ps_select]
  port :q_dn_pad_l => [:bscan, :q_dn_pad_l]
  port [:bscan, :sel_data_n] => :net82
  port :bypass_enable => [:bscan, :bypass_enable]
  port [:bscan, :q_up_mux] => :bsr_up
  port :down_25 => [:bscan, :down_25]
  port :rst_val_dn => [:bscan, :rst_val_dn]
  port :clk => [:bscan, :clk]
  port :serial_in => [:bscan, :serial_in]
  port :hiz_l => [:bscan, :hiz_l]
  port :rst_io_l => [:bscan, :rst_io_l]
  port :clock_dr => [:bscan, :clock_dr]
  port :bypass_in => [:bscan, :bypass_in]

  instance :dtl_drv, BwIoDtlDrv
  port [:dtl_drv, :pad_out] => :pad_out
  port [:dtl_drv, :pad_oe] => :pad_oe
  port [:dtl_drv, :pad_invalid] => :pad_invalid
  port :vddo => [:dtl_drv, :vddo]
  port :cbu => [:dtl_drv, :cbu]
  port :cbd => [:dtl_drv, :cbd]
  port :net82 => [:dtl_drv, :sel_data_n]
  port :pad_up => [:dtl_drv, :pad_up]
  port :pad_dn_l => [:dtl_drv, :pad_dn_l]
  port :pad_dn25_l => [:dtl_drv, :pad_dn25_l]
  port :por => [:dtl_drv, :por]
  port :bsr_up => [:dtl_drv, :bsr_up]
  port :bsr_dn_l => [:dtl_drv, :bsr_dn_l]
  port :bsr_dn25_l => [:dtl_drv, :bsr_dn25_l]

  instance :dc_rcv, BwIoDtlRcvDc
  port [:dc_rcv, :so] => :rcvr_data_to_bsr
  port :pad => [:dc_rcv, :pad]
  port :sun_ref => [:dc_rcv, :sun_ref]
  port :vddo => [:dc_rcv, :vddo]

  behavior do
    pad <= pad_in
    so_bscan <= lit(0, width: 1)
  end
end
