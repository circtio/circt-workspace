# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_hstl_pad.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_hstl_pad.v:30 (fixed configuration)
class BwIoHstlPad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_hstl_pad"
  end

  output :so
  input :obsel, width: 2
  input :clock_dr
  input :vref
  input :update_dr
  input :clk
  input :reset_l
  input :hiz_l
  input :shift_dr
  input :rst_io_l
  input :rst_val_up
  output :bso
  input :bsr_si
  input :rst_val_dn
  input :mode_ctl
  input :si
  input :oe
  input :data
  input :se
  output :to_core
  input :por_l
  input :pad_in
  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :sel_bypass
  input :ckd
  input :vddo

  wire :pad
  wire :vdd
  wire :vss
  wire :cmsi_clk_en_l
  wire :se_buf
  wire :net199
  wire :q_up_pad
  wire :bsr_dn_l
  wire :q_dn_pad_l
  wire :rcvr_data_to_bsr
  wire :pad_clk_en_l
  wire :por
  wire :bsr_data_to_core
  wire :sel_data_n
  wire :cmsi_l
  wire :pad_up
  wire :bsr_up
  wire :pad_dn_l
  wire :I3_cbu, width: 8
  wire :I3_cbd, width: 8

  instance :I1, BwIoDtlhstlRcv
  port [:I1, :out] => :to_core
  port [:I1, :so] => :so
  port :pad => [:I1, :pad]
  port :vref => [:I1, :sun_ref]
  port :clk => [:I1, :clk]
  port :pad_clk_en_l => [:I1, :pad_clk_en_l]
  port :cmsi_clk_en_l => [:I1, :cmsi_clk_en_l]
  port :cmsi_l => [:I1, :cmsi_l]
  port :se_buf => [:I1, :se_buf]
  port :vddo => [:I1, :vddo]

  instance :I2, BwIoHstlEdgelogic
  port [:I2, :pad_up] => :pad_up
  port [:I2, :pad_dn_l] => :pad_dn_l
  port [:I2, :pad_clk_en_l] => :pad_clk_en_l
  port [:I2, :cmsi_clk_en_l] => :cmsi_clk_en_l
  port [:I2, :cmsi_l] => :cmsi_l
  port [:I2, :se_buf] => :se_buf
  port [:I2, :bsr_up] => :q_up_pad
  port [:I2, :bsr_dn_l] => :q_dn_pad_l
  port [:I2, :por] => :por
  port :data => [:I2, :data]
  port :oe => [:I2, :oe]
  port :si => [:I2, :si]
  port :reset_l => [:I2, :reset_l]
  port :sel_bypass => [:I2, :sel_bypass]
  port :clk => [:I2, :clk]
  port :mode_ctl => [:I2, :bsr_mode]
  port :por_l => [:I2, :por_l]
  port :se => [:I2, :se]
  port :bsr_data_to_core => [:I2, :bsr_data_to_core]
  port :obsel => [:I2, :obsel]
  port :ckd => [:I2, :ckd]

  instance :I3, BwIoHstlDrv
  port [:I3, :pad_out] => :pad_out
  port [:I3, :pad_oe] => :pad_oe
  port [:I3, :pad_invalid] => :pad_invalid
  port :sel_data_n => [:I3, :sel_data_n]
  port :pad_up => [:I3, :pad_up]
  port :pad_dn_l => [:I3, :pad_dn_l]
  port :por => [:I3, :por]
  port :bsr_up => [:I3, :bsr_up]
  port :bsr_dn_l => [:I3, :bsr_dn_l]
  port :I3_cbu => [:I3, :cbu]
  port :I3_cbd => [:I3, :cbd]
  port :vddo => [:I3, :vddo]

  instance :bscan, BwIoDtlBscan
  port [:bscan, :q_dn_mux_l] => :bsr_dn_l
  port :rst_val_up => [:bscan, :rst_val_up]
  port :mode_ctl => [:bscan, :mode_ctl]
  port [:bscan, :bsr_so] => :bso
  port :bsr_si => [:bscan, :bsr_si]
  port :se => [:bscan, :se]
  port :vdd => [:bscan, :q25_dn_pad_l]
  port :q_up_pad => [:bscan, :q_up_pad]
  port :update_dr => [:bscan, :update_dr]
  port :vss => [:bscan, :out_type]
  port [:bscan, :q25_dn_mux_l] => :net199
  port [:bscan, :bsr_data_to_core] => :bsr_data_to_core
  port :rcvr_data_to_bsr => [:bscan, :rcvr_data_to_bsr]
  port :shift_dr => [:bscan, :shift_dr]
  port :vdd => [:bscan, :up_open]
  port :vss => [:bscan, :ps_select]
  port :q_dn_pad_l => [:bscan, :q_dn_pad_l]
  port [:bscan, :sel_data_n] => :sel_data_n
  port :vss => [:bscan, :bypass_enable]
  port [:bscan, :q_up_mux] => :bsr_up
  port :vss => [:bscan, :down_25]
  port :rst_val_dn => [:bscan, :rst_val_dn]
  port :vss => [:bscan, :clk]
  port :vss => [:bscan, :serial_in]
  port :hiz_l => [:bscan, :hiz_l]
  port :rst_io_l => [:bscan, :rst_io_l]
  port :clock_dr => [:bscan, :clock_dr]
  port :vss => [:bscan, :bypass_in]

  instance :I41, BwIoSchmitt
  port [:I41, :out] => :rcvr_data_to_bsr
  port :pad => [:I41, :_in]
  port :vddo => [:I41, :vddo]

  behavior do
    pad <= pad_in
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    self.I3_cbu <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
    self.I3_cbd <= cat(vss, vss, vss, vss, vdd, vdd, vdd, vdd)
  end
end
