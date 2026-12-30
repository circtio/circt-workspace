# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_bscan.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_dtl_bscan.v:21 (fixed configuration)
class BwIoDtlBscan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_bscan"
  end

  output :q_dn_mux_l
  input :rst_val_up
  input :mode_ctl
  output :serial_out
  output :bsr_so
  input :bsr_si
  input :se
  input :q25_dn_pad_l
  input :q_up_pad
  input :update_dr
  input :out_type
  output :q25_dn_mux_l
  output :bsr_data_to_core
  input :rcvr_data_to_bsr
  input :shift_dr
  input :up_open
  input :ps_select
  input :q_dn_pad_l
  output :sel_data_n
  input :bypass_enable
  output :q_up_mux
  input :down_25
  input :rst_val_dn
  input :clk
  input :serial_in
  input :hiz_l
  input :rst_io_l
  input :clock_dr
  input :bypass_in

  wire :doe, width: 2
  wire :tf, width: 2
  wire :q, width: 3
  wire :net110
  wire :net117
  wire :net119
  wire :net123
  wire :bypass
  wire :net127
  wire :sd_n
  wire :se_n
  wire :net137
  wire :net140
  wire :bsr_to_core
  wire :bso_n
  wire :se_in
  wire :three_flps_q, width: 3
  wire :three_flps_d, width: 3
  wire :ps_nand2_a
  wire :three_latches_q, width: 3
  wire :comb_lgc_1_intest_oe
  wire :comb_lgc_1_intest_d
  wire :comb_lgc_2_bscan_oe
  wire :comb_lgc_2_bscan_d

  instance :so_inv8x, BwU1Inv8x
  port [:so_inv8x, :z] => :bsr_so
  port :bso_n => [:so_inv8x, :a]

  instance :three_flps, BwIoDtlFlps
  port [:three_flps, :q] => :three_flps_q
  port [:three_flps, :so] => :net110
  port :three_flps_d => [:three_flps, :d]
  port :clock_dr => [:three_flps, :clk]
  port :bsr_si => [:three_flps, :si]
  port :net117 => [:three_flps, :se]

  instance :ud_inv1x, BwU1Inv1x
  port [:ud_inv1x, :z] => :net137
  port :update_dr => [:ud_inv1x, :a]

  instance :bc_inv5x, BwU1Inv5x
  port [:bc_inv5x, :z] => :bsr_data_to_core
  port :net127 => [:bc_inv5x, :a]

  instance :ps_inv1, BwU1Inv1x
  port [:ps_inv1, :z] => :bypass
  port :net140 => [:ps_inv1, :a]

  instance :shfdr_inv3x, BwU1Inv3x
  port [:shfdr_inv3x, :z] => :net117
  port :sd_n => [:shfdr_inv3x, :a]

  instance :ps_nand2, BwU1Nand21x
  port [:ps_nand2, :z] => :net140
  port :ps_nand2_a => [:ps_nand2, :a]
  port :bypass_enable => [:ps_nand2, :b]

  instance :shfdr_inv1x, BwU1Inv1x
  port [:shfdr_inv1x, :z] => :sd_n
  port :shift_dr => [:shfdr_inv1x, :a]

  instance :so_inv4x, BwU1Inv4x
  port [:so_inv4x, :z] => :bso_n
  port :net110 => [:so_inv4x, :a]

  instance :pscan, BwIoDqPscan
  port :serial_in => [:pscan, :serial_in]
  port [:pscan, :serial_out] => :serial_out
  port :bypass_in => [:pscan, :bypass_in]
  port :out_type => [:pscan, :out_type]
  port :clk => [:pscan, :clk]
  port :bypass => [:pscan, :bypass]
  port :ps_select => [:pscan, :ps_select]
  port :rcvr_data_to_bsr => [:pscan, :rcv_in]

  instance :bc_inv2x, BwU1Inv2x
  port [:bc_inv2x, :z] => :net127
  port :bsr_to_core => [:bc_inv2x, :a]

  instance :three_latches, BwIoBsFsdq2x
  port [:three_latches, :q] => :three_latches_q
  port :q => [:three_latches, :d]
  port :net119 => [:three_latches, :up_dr]

  instance :comb_lgc_1, BwIoDtlBscl1
  port [:comb_lgc_1, :intest_oe] => :comb_lgc_1_intest_oe
  port [:comb_lgc_1, :intest_d] => :comb_lgc_1_intest_d
  port :q_dn_pad_l => [:comb_lgc_1, :q_dn_pad]
  port :q25_dn_pad_l => [:comb_lgc_1, :q25_dn_pad]
  port :q_up_pad => [:comb_lgc_1, :q_up_pad]

  instance :comb_lgc_2, BwIoDtlBscl2
  port :se_in => [:comb_lgc_2, :scan_mode]
  port :mode_ctl => [:comb_lgc_2, :mode_ctl]
  port :out_type => [:comb_lgc_2, :out_type]
  port :rst_val_dn => [:comb_lgc_2, :rst_val_dn]
  port :comb_lgc_2_bscan_oe => [:comb_lgc_2, :bscan_oe]
  port [:comb_lgc_2, :sel_data_n] => :sel_data_n
  port [:comb_lgc_2, :q25_dn_mux_l] => :q25_dn_mux_l
  port :down_25 => [:comb_lgc_2, :down_25]
  port :rst_io_l => [:comb_lgc_2, :rst_io_l]
  port :ps_select => [:comb_lgc_2, :ps_select]
  port [:comb_lgc_2, :q_dn_mux_l] => :q_dn_mux_l
  port :up_open => [:comb_lgc_2, :up_open]
  port :comb_lgc_2_bscan_d => [:comb_lgc_2, :bscan_d]
  port :hiz_l => [:comb_lgc_2, :hiz_l]
  port [:comb_lgc_2, :q_up_mux] => :q_up_mux
  port :serial_out => [:comb_lgc_2, :ps_data]
  port :rst_val_up => [:comb_lgc_2, :rst_val_up]

  instance :se_inv2x, BwU1Inv2x
  port [:se_inv2x, :z] => :se_in
  port :se_n => [:se_inv2x, :a]

  instance :ud_inv3x, BwU1Inv3x
  port [:ud_inv3x, :z] => :net119
  port :net123 => [:ud_inv3x, :a]

  instance :se_inv1x, BwU1Inv1x
  port [:se_inv1x, :z] => :se_n
  port :se => [:se_inv1x, :a]

  instance :ud_inv2x, BwU1Inv2x
  port [:ud_inv2x, :z] => :net123
  port :net137 => [:ud_inv2x, :a]

  behavior do
    q <= three_flps_q
    three_flps_d <= cat(rcvr_data_to_bsr, doe)
    ps_nand2_a <= tf[1]
    tf <= three_latches_q[1..0]
    bsr_to_core <= three_latches_q[2]
    comb_lgc_2_bscan_oe <= tf[0]
    comb_lgc_2_bscan_d <= tf[1]
    doe <= cat(comb_lgc_1_intest_d, comb_lgc_1_intest_oe)
  end
end
