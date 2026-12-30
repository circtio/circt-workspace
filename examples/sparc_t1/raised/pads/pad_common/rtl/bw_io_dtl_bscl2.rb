# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_bscl2.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_dtl_bscl2.v:22 (fixed configuration)
class BwIoDtlBscl2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_bscl2"
  end

  input :scan_mode
  input :mode_ctl
  input :out_type
  input :rst_val_dn
  input :bscan_oe
  output :sel_data_n
  output :q25_dn_mux_l
  input :down_25
  input :rst_io_l
  input :ps_select
  output :q_dn_mux_l
  input :up_open
  input :bscan_d
  input :hiz_l
  output :q_up_mux
  input :ps_data
  input :rst_val_up

  wire :vdd
  wire :net186
  wire :net106
  wire :net188
  wire :q_up_log2
  wire :uo_n
  wire :net191
  wire :net194
  wire :net197
  wire :net118
  wire :n1
  wire :n2
  wire :bsoe
  wire :rmd
  wire :q_dn_log2
  wire :bsoe_n
  wire :rmd25
  wire :net136
  wire :q25_dn_log2
  wire :rmu
  wire :a1b
  wire :bsd_n
  wire :net149
  wire :rin_n
  wire :net153
  wire :net157
  wire :n1b
  wire :net163
  wire :net166
  wire :bsd
  wire :hiz
  wire :net178
  wire :hz_n
  wire :net182

  instance :I63, BwU1Inv8x
  port [:I63, :z] => :sel_data_n
  port :net118 => [:I63, :a]

  instance :inv1x_rst, BwU1Inv1x
  port [:inv1x_rst, :z] => :rin_n
  port :rst_io_l => [:inv1x_rst, :a]

  instance :I64, BwU1Inv3x
  port [:I64, :z] => :net118
  port :net163 => [:I64, :a]

  instance :I66, BwU1Nor21x
  port [:I66, :z] => :net194
  port :rin_n => [:I66, :a]
  port :mode_ctl => [:I66, :b]

  instance :I67, BwU1Nor21x
  port [:I67, :z] => :net197
  port :ps_select => [:I67, :a]
  port :scan_mode => [:I67, :b]

  instance :rst_mux_dn, BwU1Muxi211x
  port [:rst_mux_dn, :z] => :net149
  port :q_dn_log2 => [:rst_mux_dn, :d0]
  port :rst_val_dn => [:rst_mux_dn, :d1]
  port :net191 => [:rst_mux_dn, :s]

  instance :inv2x_bmc, BwU1Inv4x
  port [:inv2x_bmc, :z] => :net188
  port :net136 => [:inv2x_bmc, :a]

  instance :oe_inv2x, BwU1Inv2x
  port [:oe_inv2x, :z] => :bsoe_n
  port :bscan_oe => [:oe_inv2x, :a]

  instance :boe_inv2x, BwU1Inv2x
  port [:boe_inv2x, :z] => :bsoe
  port :bsoe_n => [:boe_inv2x, :a]

  instance :hiz_inv1x, BwU1Inv1x
  port [:hiz_inv1x, :z] => :hiz
  port :hiz_l => [:hiz_inv1x, :a]

  instance :nor2_rst, BwU1Nor22x
  port [:nor2_rst, :z] => :net191
  port :mode_ctl => [:nor2_rst, :a]
  port :rst_io_l => [:nor2_rst, :b]

  instance :inv8x_1, BwU1Inv8x
  port [:inv8x_1, :z] => :q_up_mux
  port :net178 => [:inv8x_1, :a]

  instance :inv8x_2, BwU1Inv8x
  port [:inv8x_2, :z] => :q_dn_mux_l
  port :net186 => [:inv8x_2, :a]

  instance :inv8x_3, BwU1Inv8x
  port [:inv8x_3, :z] => :q25_dn_mux_l
  port :net182 => [:inv8x_3, :a]

  instance :nand2_bmc, BwU1Nand21x
  port [:nand2_bmc, :z] => :net163
  port :net194 => [:nand2_bmc, :a]
  port :net197 => [:nand2_bmc, :b]

  instance :scn_mx_up, BwU1Muxi212x
  port [:scn_mx_up, :z] => :net178
  port :rmu => [:scn_mx_up, :d0]
  port :a1b => [:scn_mx_up, :d1]
  port :net188 => [:scn_mx_up, :s]

  instance :scn_mx_dn25, BwU1Muxi212x
  port [:scn_mx_dn25, :z] => :net182
  port :rmd25 => [:scn_mx_dn25, :d0]
  port :vdd => [:scn_mx_dn25, :d1]
  port :net188 => [:scn_mx_dn25, :s]

  instance :pd_inv1x, BwU1Inv1x
  port [:pd_inv1x, :z] => :net106
  port :ps_data => [:pd_inv1x, :a]

  instance :open_inv1x, BwU1Inv1x
  port [:open_inv1x, :z] => :uo_n
  port :up_open => [:open_inv1x, :a]

  instance :hiz_inv3x, BwU1Inv3x
  port [:hiz_inv3x, :z] => :hz_n
  port :hiz => [:hiz_inv3x, :a]

  instance :inv1x_1, BwU1Inv1x
  port [:inv1x_1, :z] => :rmu
  port :net153 => [:inv1x_1, :a]

  instance :inv1x_2, BwU1Inv1x
  port [:inv1x_2, :z] => :rmd
  port :net149 => [:inv1x_2, :a]

  instance :inv1x_3, BwU1Inv1x
  port [:inv1x_3, :z] => :rmd25
  port :net157 => [:inv1x_3, :a]

  instance :nand2_pd, BwU1Nand21x
  port [:nand2_pd, :z] => :n1b
  port :out_type => [:nand2_pd, :a]
  port :net106 => [:nand2_pd, :b]

  instance :bs_inv1x, BwU1Inv1x
  port [:bs_inv1x, :z] => :bsd
  port :bsd_n => [:bs_inv1x, :a]

  instance :scn_mx_dn, BwU1Muxi212x
  port [:scn_mx_dn, :z] => :net186
  port :rmd => [:scn_mx_dn, :d0]
  port :n1b => [:scn_mx_dn, :d1]
  port :net188 => [:scn_mx_dn, :s]

  instance :qup_inv1x, BwU1Inv1x
  port [:qup_inv1x, :z] => :a1b
  port :net166 => [:qup_inv1x, :a]

  instance :rst_mux_up, BwU1Muxi211x
  port [:rst_mux_up, :z] => :net153
  port :q_up_log2 => [:rst_mux_up, :d0]
  port :rst_val_up => [:rst_mux_up, :d1]
  port :net191 => [:rst_mux_up, :s]

  instance :nand2_1, BwU1Nand22x
  port [:nand2_1, :z] => :q_up_log2
  port :n1 => [:nand2_1, :a]
  port :n2 => [:nand2_1, :b]

  instance :nand3_1, BwU1Nand31x
  port [:nand3_1, :z] => :n1
  port :hz_n => [:nand3_1, :a]
  port :bsoe => [:nand3_1, :b]
  port :bsd => [:nand3_1, :c]

  instance :nand2_4, BwU1Nand21x
  port [:nand2_4, :z] => :net166
  port :ps_data => [:nand2_4, :a]
  port :out_type => [:nand2_4, :b]

  instance :nand2_sm, BwU1Nand22x
  port [:nand2_sm, :z] => :net136
  port :ps_select => [:nand2_sm, :a]
  port :scan_mode => [:nand2_sm, :b]

  instance :nand3_2, BwU1Nand31x
  port [:nand3_2, :z] => :n2
  port :hz_n => [:nand3_2, :a]
  port :bsoe_n => [:nand3_2, :b]
  port :uo_n => [:nand3_2, :c]

  instance :nand4_1, BwU1Nand42x
  port [:nand4_1, :z] => :q25_dn_log2
  port :hz_n => [:nand4_1, :a]
  port :bsoe => [:nand4_1, :b]
  port :bsd_n => [:nand4_1, :c]
  port :down_25 => [:nand4_1, :d]

  instance :nand3_3, BwU1Nand32x
  port [:nand3_3, :z] => :q_dn_log2
  port :hz_n => [:nand3_3, :a]
  port :bsoe => [:nand3_3, :b]
  port :bsd_n => [:nand3_3, :c]

  instance :rst_mux_dn25, BwU1Muxi211x
  port [:rst_mux_dn25, :z] => :net157
  port :q25_dn_log2 => [:rst_mux_dn25, :d0]
  port :rst_val_dn => [:rst_mux_dn25, :d1]
  port :net191 => [:rst_mux_dn25, :s]

  instance :bs_inv3x, BwU1Inv3x
  port [:bs_inv3x, :z] => :bsd_n
  port :bscan_d => [:bs_inv3x, :a]

  behavior do
    vdd <= lit(1, width: 1)
  end
end
