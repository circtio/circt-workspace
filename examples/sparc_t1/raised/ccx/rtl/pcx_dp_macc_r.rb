# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_dp_macc_r.v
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

# design/sys/iop/ccx/rtl/pcx_dp_macc_r.v:39 (fixed configuration)
class PcxDpMaccR < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_dp_macc_r"
  end

  output :data_out_px_l, width: 130
  output :scan_out
  output :shiftenable_buf
  input :arb_pcxdp_qsel1_pa
  input :arb_pcxdp_qsel0_pa
  input :arb_pcxdp_grant_pa
  input :arb_pcxdp_shift_px
  input :arb_pcxdp_q0_hold_pa
  input :src_pcx_data_pa, width: 130
  input :data_crit_px_l, width: 130
  input :data_ncrit_px_l, width: 130
  input :rclk
  input :scan_in
  input :shiftenable

  wire :grant_px
  wire :q0_datain_pa, width: 130
  wire :q1_dataout, width: 130
  wire :q0_dataout, width: 130
  wire :data_px_l, width: 130
  wire :clkq0
  wire :clkq1
  wire :clkenq0
  wire :clkenq1
  wire :se_l
  wire :ck0_enb_l
  wire :ck1_enb_l
  wire :dff_pcx_grin_r_se
  wire :dff_pcx_grin_r_si
  wire :dff_pcx_datain_q1_q, width: 130
  wire :dff_pcx_datain_q1_se
  wire :dff_pcx_datain_q1_si, width: 130
  wire :dff_pcx_datain_q0_q, width: 130
  wire :dff_pcx_datain_q0_se
  wire :dff_pcx_datain_q0_si, width: 130

  instance :ck0, ClkenBuf
  port [:ck0, :clk] => :clkq0
  port :rclk => [:ck0, :rclk]
  port :ck0_enb_l => [:ck0, :enb_l]
  port :se_l => [:ck0, :tmb_l]

  instance :ck1, ClkenBuf
  port [:ck1, :clk] => :clkq1
  port :rclk => [:ck1, :rclk]
  port :ck1_enb_l => [:ck1, :enb_l]
  port :se_l => [:ck1, :tmb_l]

  instance :dff_pcx_grin_r, DffS0, SIZE: 1
  port :arb_pcxdp_grant_pa => [:dff_pcx_grin_r, :din]
  port :rclk => [:dff_pcx_grin_r, :clk]
  port [:dff_pcx_grin_r, :q] => :grant_px
  port :dff_pcx_grin_r_se => [:dff_pcx_grin_r, :se]
  port :dff_pcx_grin_r_si => [:dff_pcx_grin_r, :si]

  instance :dff_pcx_datain_q1, DffS470, SIZE: 130
  port :src_pcx_data_pa => [:dff_pcx_datain_q1, :din]
  port :clkq1 => [:dff_pcx_datain_q1, :clk]
  port [:dff_pcx_datain_q1, :q] => :dff_pcx_datain_q1_q
  port :dff_pcx_datain_q1_se => [:dff_pcx_datain_q1, :se]
  port :dff_pcx_datain_q1_si => [:dff_pcx_datain_q1, :si]

  instance :dff_pcx_datain_q0, DffS470, SIZE: 130
  port :q0_datain_pa => [:dff_pcx_datain_q0, :din]
  port :clkq0 => [:dff_pcx_datain_q0, :clk]
  port [:dff_pcx_datain_q0, :q] => :dff_pcx_datain_q0_q
  port :dff_pcx_datain_q0_se => [:dff_pcx_datain_q0, :se]
  port :dff_pcx_datain_q0_si => [:dff_pcx_datain_q0, :si]

  behavior do
    shiftenable_buf <= shiftenable
    se_l <= (~shiftenable)
    q0_datain_pa <= (mux(arb_pcxdp_qsel0_pa, src_pcx_data_pa, lit(0, width: 130)) | mux(arb_pcxdp_shift_px, q1_dataout, lit(0, width: 130)))
    data_px_l <= (~mux(grant_px, q0_dataout, lit(0, width: 130)))
    data_out_px_l <= ((data_px_l & data_crit_px_l) & data_ncrit_px_l)
    ck0_enb_l <= (~arb_pcxdp_q0_hold_pa)
    ck1_enb_l <= (~arb_pcxdp_qsel1_pa)
    dff_pcx_grin_r_se <= lit(0, width: 1)
    dff_pcx_grin_r_si <= lit(0, width: 1)
    q1_dataout <= dff_pcx_datain_q1_q
    dff_pcx_datain_q1_se <= lit(0, width: 1)
    dff_pcx_datain_q1_si <= lit(0, width: 130)
    q0_dataout <= dff_pcx_datain_q0_q
    dff_pcx_datain_q0_se <= lit(0, width: 1)
    dff_pcx_datain_q0_si <= lit(0, width: 130)
    scan_out <= lit(0, width: 1)
  end
end
