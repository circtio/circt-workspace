# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_sed_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/lsu/rtl/lsu_sed_dp.v:35 (fixed configuration)
class LsuSedDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_sed_dp"
  end

  input :sbc_ramout_clken
  input :sbc_diag_wptr_w3, width: 3
  input :sbc_inv_ecc, width: 7
  input :stb_ram_rd_data, width: 64
  input :sec_corr_bit, width: 64
  input :stb_ram_rd_ecc, width: 14
  input :stb_ram_rd_cparity
  input :stb_ram_rd_ctl, width: 3
  input :sbd_st_data_b, width: 64
  input :stb_cam_data, width: 45
  input :dcc_stb_data_rd_w3
  input :dcc_stb_ecc_rd_w3
  input :dcc_stb_ctl_rd_w3
  input :dcc_stb_addr_sel_w3
  input :dcc_stb_ptr_rd_w3
  input :mbi_run
  input :mbi_wdata, width: 8
  input :bist_cmp_data, width: 8
  output :stb_ram_data, width: 64
  output :stb_ram_data_corr, width: 64
  output :stb_ram_ctl, width: 3
  output :stb_ram_cparity
  output :sed_ecc_b, width: 14
  output :sed_c1_lo, width: 2
  output :sed_c1_hi, width: 2
  output :sed_c2_lo, width: 2
  output :sed_c2_hi, width: 2
  output :sed_c4_lo, width: 2
  output :sed_c4_hi, width: 2
  output :sed_c8_lo, width: 2
  output :sed_c8_hi, width: 2
  output :sed_c16_lo, width: 2
  output :sed_c16_hi, width: 2
  output :sed_cf_lo, width: 3
  output :sed_cf_hi, width: 3
  output :sed_c32_hi
  output :sed_c32_lo
  output :stb_ldxa_asi_data_w, width: 64
  output :sed_bist_cmp_0
  output :sed_bist_cmp_1
  output :sed_bist_cmp_2
  output :sed_bist_cmp_3
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_se_scancollar_out
  input :spc_aclk
  input :spc_bclk
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :wdh, width: 32
  wire :wdl, width: 32
  wire :inv, width: 7
  wire :p1_hi_l
  wire :p1_hi_r
  wire :p1_hi
  wire :p2_hi_l
  wire :p2_hi_r
  wire :p2_hi
  wire :p4_hi_l
  wire :p4_hi_r
  wire :p4_hi
  wire :p8_hi_l
  wire :p8_hi_r
  wire :p8_hi
  wire :p16_hi_l
  wire :p16_hi_r
  wire :p16_hi
  wire :p32_hi_l
  wire :p32_hi
  wire :pf_hi_l
  wire :pf_hi_r
  wire :pf_hi
  wire :p1_lo_l
  wire :p1_lo_r
  wire :p1_lo
  wire :p2_lo_l
  wire :p2_lo_r
  wire :p2_lo
  wire :p4_lo_l
  wire :p4_lo_r
  wire :p4_lo
  wire :p8_lo_l
  wire :p8_lo_r
  wire :p8_lo
  wire :p16_lo_l
  wire :p16_lo_r
  wire :p16_lo
  wire :p32_lo_l
  wire :p32_lo
  wire :pf_lo_l
  wire :pf_lo_r
  wire :pf_lo
  wire :mbi_run_
  wire :mbi_run_local
  wire :rdh, width: 32
  wire :rdl, width: 32
  wire :ecc, width: 14
  wire :c1_hi_l
  wire :c1_hi_r
  wire :c2_hi_l
  wire :c2_hi_r
  wire :c4_hi_l
  wire :c4_hi_r
  wire :c8_hi_l
  wire :c8_hi_r
  wire :c16_hi_r
  wire :c32_hi_l
  wire :cf_hi_l
  wire :cf_hi_r
  wire :cf_hi_c
  wire :c1_lo_l
  wire :c1_lo_r
  wire :c2_lo_l
  wire :c2_lo_r
  wire :c4_lo_l
  wire :c4_lo_r
  wire :c8_lo_l
  wire :c8_lo_r
  wire :c16_lo_r
  wire :c32_lo_l
  wire :cf_lo_l
  wire :cf_lo_r
  wire :cf_lo_c
  wire :dff_prty_bits_scanin
  wire :dff_prty_bits_scanout
  wire :dff_rd_data_0_scanin
  wire :dff_rd_data_0_scanout
  wire :stb_ram_ecc, width: 14
  wire :unused, width: 2
  wire :dff_rd_data_1_scanin
  wire :dff_rd_data_1_scanout
  wire :stb_ram_data_corr_, width: 64
  wire :def_value, width: 32
  wire :stb_diag_rd_data, width: 64
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :pgen1_hi_l_din, width: 16
  wire :pgen1_hi_r_din, width: 16
  wire :pgen2_hi_l_din, width: 16
  wire :pgen2_hi_r_din, width: 16
  wire :pgen4_hi_l_din, width: 16
  wire :pgen4_hi_r_din, width: 16
  wire :pgen8_hi_l_din, width: 8
  wire :pgen8_hi_r_din, width: 8
  wire :pgen16_hi_r_din, width: 8
  wire :pgen32_hi_l_din, width: 8
  wire :pgenf_hi_l_din, width: 16
  wire :pgenf_hi_r_din, width: 16
  wire :pgen1_lo_l_din, width: 16
  wire :pgen1_lo_r_din, width: 16
  wire :pgen2_lo_l_din, width: 16
  wire :pgen2_lo_r_din, width: 16
  wire :pgen4_lo_l_din, width: 16
  wire :pgen4_lo_r_din, width: 16
  wire :pgen8_lo_l_din, width: 8
  wire :pgen8_lo_r_din, width: 8
  wire :pgen16_lo_r_din, width: 8
  wire :pgen32_lo_l_din, width: 8
  wire :pgenf_lo_l_din, width: 16
  wire :pgenf_lo_r_din, width: 16
  wire :mbi_run_buf_din, width: 2
  wire :mbi_run_buf_dout, width: 2
  wire :bist_ecc_mx_din0, width: 14
  wire :bist_ecc_mx_din1, width: 14
  wire :bist_ecc_mx_dout, width: 14
  wire :pchk1_hi_l_din, width: 16
  wire :pchk1_hi_r_din, width: 16
  wire :pchk2_hi_l_din, width: 16
  wire :pchk2_hi_r_din, width: 16
  wire :pchk4_hi_l_din, width: 16
  wire :pchk4_hi_r_din, width: 16
  wire :pchk8_hi_l_din, width: 8
  wire :pchk8_hi_r_din, width: 8
  wire :pchk16_hi_r_din, width: 8
  wire :pchk32_hi_l_din, width: 8
  wire :pchkf_hi_l_din, width: 16
  wire :pchkf_hi_r_din, width: 16
  wire :pchkf_hi_c_din, width: 8
  wire :pchk1_lo_l_din, width: 16
  wire :pchk1_lo_r_din, width: 16
  wire :pchk2_lo_l_din, width: 16
  wire :pchk2_lo_r_din, width: 16
  wire :pchk4_lo_l_din, width: 16
  wire :pchk4_lo_r_din, width: 16
  wire :pchk8_lo_l_din, width: 8
  wire :pchk8_lo_r_din, width: 8
  wire :pchk16_lo_r_din, width: 8
  wire :pchk32_lo_l_din, width: 8
  wire :pchkf_lo_l_din, width: 16
  wire :pchkf_lo_r_din, width: 16
  wire :pchkf_lo_c_din, width: 8
  wire :dff_prty_bits_din, width: 26
  wire :dff_prty_bits_dout, width: 26
  wire :dff_rd_data_0_din, width: 42
  wire :dff_rd_data_0_dout, width: 42
  wire :dff_rd_data_1_din, width: 42
  wire :dff_rd_data_1_dout, width: 42
  wire :ecc_xnor_0_din0, width: 32
  wire :ecc_xnor_0_din1, width: 32
  wire :ecc_xnor_0_dout, width: 32
  wire :ecc_inv_0_din, width: 32
  wire :ecc_inv_0_dout, width: 32
  wire :ecc_xnor_1_din0, width: 32
  wire :ecc_xnor_1_din1, width: 32
  wire :ecc_xnor_1_dout, width: 32
  wire :ecc_inv_1_din, width: 32
  wire :ecc_inv_1_dout, width: 32
  wire :def_value_mx_din0, width: 32
  wire :def_value_mx_din1, width: 32
  wire :def_value_mx_dout, width: 32
  wire :stb_diag_mux1_0_din0, width: 32
  wire :stb_diag_mux1_0_din1, width: 32
  wire :stb_diag_mux1_0_dout, width: 32
  wire :stb_diag_mux1_1_din0, width: 32
  wire :stb_diag_mux1_1_din1, width: 32
  wire :stb_diag_mux1_1_din2, width: 32
  wire :stb_diag_mux1_1_din3, width: 32
  wire :stb_diag_mux1_1_din4, width: 32
  wire :stb_diag_mux1_1_dout, width: 32
  wire :bist_cmp_0_din0, width: 16
  wire :bist_cmp_0_din1, width: 16
  wire :bist_cmp_1_din0, width: 16
  wire :bist_cmp_1_din1, width: 16
  wire :bist_cmp_2_din0, width: 16
  wire :bist_cmp_2_din1, width: 16
  wire :bist_cmp_3_din0, width: 16
  wire :bist_cmp_3_din1, width: 16
  wire :ldxa_asi_data_buf_0_din, width: 32
  wire :ldxa_asi_data_buf_0_dout, width: 32
  wire :ldxa_asi_data_buf_1_din, width: 32
  wire :ldxa_asi_data_buf_1_dout, width: 32
  wire :sed_c16_hi_0_0
  wire :sed_c16_hi_1_1
  wire :sed_c16_lo_0_0
  wire :sed_c16_lo_1_1
  wire :sed_cf_lo_0_0
  wire :sed_cf_lo_1_1
  wire :sed_cf_lo_2_2
  wire :sed_cf_hi_0_0
  wire :sed_cf_hi_1_1
  wire :sed_cf_hi_2_2
  wire :sed_c8_lo_0_0
  wire :sed_c8_lo_1_1
  wire :sed_c8_hi_0_0
  wire :sed_c8_hi_1_1
  wire :sed_c4_lo_0_0
  wire :sed_c4_lo_1_1
  wire :sed_c4_hi_0_0
  wire :sed_c4_hi_1_1
  wire :sed_c2_lo_0_0
  wire :sed_c2_lo_1_1
  wire :sed_c2_hi_0_0
  wire :sed_c2_hi_1_1
  wire :sed_c1_lo_0_0
  wire :sed_c1_lo_1_1
  wire :sed_c1_hi_0_0
  wire :sed_c1_hi_1_1
  wire :stb_ram_data_15_0, width: 16
  wire :stb_ram_data_31_16, width: 16
  wire :stb_ram_data_47_32, width: 16
  wire :stb_ram_data_63_48, width: 16
  wire :unused_0_0
  wire :unused_1_1
  wire :stb_ram_ecc_6_0, width: 7
  wire :stb_ram_ecc_13_7, width: 7
  wire :stb_ram_ctl_1_0, width: 2
  wire :stb_ram_ctl_2_2

  instance :test_rep0, LsuSedDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :pgen1_hi_l, LsuSedDpPrtyMacroWidth16
  port :pgen1_hi_l_din => [:pgen1_hi_l, :din]
  port [:pgen1_hi_l, :dout] => :p1_hi_l

  instance :pgen1_hi_r, LsuSedDpPrtyMacroWidth16
  port :pgen1_hi_r_din => [:pgen1_hi_r, :din]
  port [:pgen1_hi_r, :dout] => :p1_hi_r

  instance :pgen1_hi, LsuSedDpXorMacroPorts2Width1
  port :p1_hi_l => [:pgen1_hi, :din0]
  port :p1_hi_r => [:pgen1_hi, :din1]
  port [:pgen1_hi, :dout] => :p1_hi

  instance :pgen2_hi_l, LsuSedDpPrtyMacroWidth16
  port :pgen2_hi_l_din => [:pgen2_hi_l, :din]
  port [:pgen2_hi_l, :dout] => :p2_hi_l

  instance :pgen2_hi_r, LsuSedDpPrtyMacroWidth16
  port :pgen2_hi_r_din => [:pgen2_hi_r, :din]
  port [:pgen2_hi_r, :dout] => :p2_hi_r

  instance :pgen2_hi, LsuSedDpXorMacroPorts2Width1
  port :p2_hi_l => [:pgen2_hi, :din0]
  port :p2_hi_r => [:pgen2_hi, :din1]
  port [:pgen2_hi, :dout] => :p2_hi

  instance :pgen4_hi_l, LsuSedDpPrtyMacroWidth16
  port :pgen4_hi_l_din => [:pgen4_hi_l, :din]
  port [:pgen4_hi_l, :dout] => :p4_hi_l

  instance :pgen4_hi_r, LsuSedDpPrtyMacroWidth16
  port :pgen4_hi_r_din => [:pgen4_hi_r, :din]
  port [:pgen4_hi_r, :dout] => :p4_hi_r

  instance :pgen4_hi, LsuSedDpXorMacroPorts2Width1
  port :p4_hi_l => [:pgen4_hi, :din0]
  port :p4_hi_r => [:pgen4_hi, :din1]
  port [:pgen4_hi, :dout] => :p4_hi

  instance :pgen8_hi_l, LsuSedDpPrtyMacroWidth8
  port :pgen8_hi_l_din => [:pgen8_hi_l, :din]
  port [:pgen8_hi_l, :dout] => :p8_hi_l

  instance :pgen8_hi_r, LsuSedDpPrtyMacroWidth8
  port :pgen8_hi_r_din => [:pgen8_hi_r, :din]
  port [:pgen8_hi_r, :dout] => :p8_hi_r

  instance :pgen8_hi, LsuSedDpXorMacroPorts2Width1
  port :p8_hi_l => [:pgen8_hi, :din0]
  port :p8_hi_r => [:pgen8_hi, :din1]
  port [:pgen8_hi, :dout] => :p8_hi

  instance :pgen16_hi_r, LsuSedDpPrtyMacroWidth8
  port :pgen16_hi_r_din => [:pgen16_hi_r, :din]
  port [:pgen16_hi_r, :dout] => :p16_hi_r

  instance :pgen16_hi, LsuSedDpXorMacroPorts2Width1
  port :p16_hi_l => [:pgen16_hi, :din0]
  port :p16_hi_r => [:pgen16_hi, :din1]
  port [:pgen16_hi, :dout] => :p16_hi

  instance :pgen32_hi_l, LsuSedDpPrtyMacroWidth8
  port :pgen32_hi_l_din => [:pgen32_hi_l, :din]
  port [:pgen32_hi_l, :dout] => :p32_hi_l

  instance :pgen32_hi, LsuSedDpBuffMacroWidth1
  port :p32_hi_l => [:pgen32_hi, :din]
  port [:pgen32_hi, :dout] => :p32_hi

  instance :pgenf_hi_l, LsuSedDpPrtyMacroWidth16
  port :pgenf_hi_l_din => [:pgenf_hi_l, :din]
  port [:pgenf_hi_l, :dout] => :pf_hi_l

  instance :pgenf_hi_r, LsuSedDpPrtyMacroWidth16
  port :pgenf_hi_r_din => [:pgenf_hi_r, :din]
  port [:pgenf_hi_r, :dout] => :pf_hi_r

  instance :pgenf_hi, LsuSedDpXorMacroPorts2Width1
  port :pf_hi_l => [:pgenf_hi, :din0]
  port :pf_hi_r => [:pgenf_hi, :din1]
  port [:pgenf_hi, :dout] => :pf_hi

  instance :pgen1_lo_l, LsuSedDpPrtyMacroWidth16
  port :pgen1_lo_l_din => [:pgen1_lo_l, :din]
  port [:pgen1_lo_l, :dout] => :p1_lo_l

  instance :pgen1_lo_r, LsuSedDpPrtyMacroWidth16
  port :pgen1_lo_r_din => [:pgen1_lo_r, :din]
  port [:pgen1_lo_r, :dout] => :p1_lo_r

  instance :pgen1_lo, LsuSedDpXorMacroPorts2Width1
  port :p1_lo_l => [:pgen1_lo, :din0]
  port :p1_lo_r => [:pgen1_lo, :din1]
  port [:pgen1_lo, :dout] => :p1_lo

  instance :pgen2_lo_l, LsuSedDpPrtyMacroWidth16
  port :pgen2_lo_l_din => [:pgen2_lo_l, :din]
  port [:pgen2_lo_l, :dout] => :p2_lo_l

  instance :pgen2_lo_r, LsuSedDpPrtyMacroWidth16
  port :pgen2_lo_r_din => [:pgen2_lo_r, :din]
  port [:pgen2_lo_r, :dout] => :p2_lo_r

  instance :pgen2_lo, LsuSedDpXorMacroPorts2Width1
  port :p2_lo_l => [:pgen2_lo, :din0]
  port :p2_lo_r => [:pgen2_lo, :din1]
  port [:pgen2_lo, :dout] => :p2_lo

  instance :pgen4_lo_l, LsuSedDpPrtyMacroWidth16
  port :pgen4_lo_l_din => [:pgen4_lo_l, :din]
  port [:pgen4_lo_l, :dout] => :p4_lo_l

  instance :pgen4_lo_r, LsuSedDpPrtyMacroWidth16
  port :pgen4_lo_r_din => [:pgen4_lo_r, :din]
  port [:pgen4_lo_r, :dout] => :p4_lo_r

  instance :pgen4_lo, LsuSedDpXorMacroPorts2Width1
  port :p4_lo_l => [:pgen4_lo, :din0]
  port :p4_lo_r => [:pgen4_lo, :din1]
  port [:pgen4_lo, :dout] => :p4_lo

  instance :pgen8_lo_l, LsuSedDpPrtyMacroWidth8
  port :pgen8_lo_l_din => [:pgen8_lo_l, :din]
  port [:pgen8_lo_l, :dout] => :p8_lo_l

  instance :pgen8_lo_r, LsuSedDpPrtyMacroWidth8
  port :pgen8_lo_r_din => [:pgen8_lo_r, :din]
  port [:pgen8_lo_r, :dout] => :p8_lo_r

  instance :pgen8_lo, LsuSedDpXorMacroPorts2Width1
  port :p8_lo_l => [:pgen8_lo, :din0]
  port :p8_lo_r => [:pgen8_lo, :din1]
  port [:pgen8_lo, :dout] => :p8_lo

  instance :pgen16_lo_r, LsuSedDpPrtyMacroWidth8
  port :pgen16_lo_r_din => [:pgen16_lo_r, :din]
  port [:pgen16_lo_r, :dout] => :p16_lo_r

  instance :pgen16_lo, LsuSedDpXorMacroPorts2Width1
  port :p16_lo_l => [:pgen16_lo, :din0]
  port :p16_lo_r => [:pgen16_lo, :din1]
  port [:pgen16_lo, :dout] => :p16_lo

  instance :pgen32_lo_l, LsuSedDpPrtyMacroWidth8
  port :pgen32_lo_l_din => [:pgen32_lo_l, :din]
  port [:pgen32_lo_l, :dout] => :p32_lo_l

  instance :pgen32_lo, LsuSedDpBuffMacroWidth1
  port :p32_lo_l => [:pgen32_lo, :din]
  port [:pgen32_lo, :dout] => :p32_lo

  instance :pgenf_lo_l, LsuSedDpPrtyMacroWidth16
  port :pgenf_lo_l_din => [:pgenf_lo_l, :din]
  port [:pgenf_lo_l, :dout] => :pf_lo_l

  instance :pgenf_lo_r, LsuSedDpPrtyMacroWidth16
  port :pgenf_lo_r_din => [:pgenf_lo_r, :din]
  port [:pgenf_lo_r, :dout] => :pf_lo_r

  instance :pgenf_lo, LsuSedDpXorMacroPorts2Width1
  port :pf_lo_l => [:pgenf_lo, :din0]
  port :pf_lo_r => [:pgenf_lo, :din1]
  port [:pgenf_lo, :dout] => :pf_lo

  instance :mbi_run_buf, LsuSedDpInvMacroWidth2
  port :mbi_run_buf_din => [:mbi_run_buf, :din]
  port [:mbi_run_buf, :dout] => :mbi_run_buf_dout

  instance :bist_ecc_mx, LsuSedDpMuxMacroBuffselNoneDmux4xMuxAonpePorts2Width14
  port :bist_ecc_mx_din0 => [:bist_ecc_mx, :din0]
  port :mbi_run_local => [:bist_ecc_mx, :sel0]
  port :bist_ecc_mx_din1 => [:bist_ecc_mx, :din1]
  port :mbi_run_ => [:bist_ecc_mx, :sel1]
  port [:bist_ecc_mx, :dout] => :bist_ecc_mx_dout

  instance :pchk1_hi_l, LsuSedDpPrtyMacroWidth16
  port :pchk1_hi_l_din => [:pchk1_hi_l, :din]
  port [:pchk1_hi_l, :dout] => :c1_hi_l

  instance :pchk1_hi_r, LsuSedDpPrtyMacroWidth16
  port :pchk1_hi_r_din => [:pchk1_hi_r, :din]
  port [:pchk1_hi_r, :dout] => :c1_hi_r

  instance :pchk2_hi_l, LsuSedDpPrtyMacroWidth16
  port :pchk2_hi_l_din => [:pchk2_hi_l, :din]
  port [:pchk2_hi_l, :dout] => :c2_hi_l

  instance :pchk2_hi_r, LsuSedDpPrtyMacroWidth16
  port :pchk2_hi_r_din => [:pchk2_hi_r, :din]
  port [:pchk2_hi_r, :dout] => :c2_hi_r

  instance :pchk4_hi_l, LsuSedDpPrtyMacroWidth16
  port :pchk4_hi_l_din => [:pchk4_hi_l, :din]
  port [:pchk4_hi_l, :dout] => :c4_hi_l

  instance :pchk4_hi_r, LsuSedDpPrtyMacroWidth16
  port :pchk4_hi_r_din => [:pchk4_hi_r, :din]
  port [:pchk4_hi_r, :dout] => :c4_hi_r

  instance :pchk8_hi_l, LsuSedDpPrtyMacroWidth8
  port :pchk8_hi_l_din => [:pchk8_hi_l, :din]
  port [:pchk8_hi_l, :dout] => :c8_hi_l

  instance :pchk8_hi_r, LsuSedDpPrtyMacroWidth8
  port :pchk8_hi_r_din => [:pchk8_hi_r, :din]
  port [:pchk8_hi_r, :dout] => :c8_hi_r

  instance :pchk16_hi_r, LsuSedDpPrtyMacroWidth8
  port :pchk16_hi_r_din => [:pchk16_hi_r, :din]
  port [:pchk16_hi_r, :dout] => :c16_hi_r

  instance :pchk32_hi_l, LsuSedDpPrtyMacroWidth8
  port :pchk32_hi_l_din => [:pchk32_hi_l, :din]
  port [:pchk32_hi_l, :dout] => :c32_hi_l

  instance :pchkf_hi_l, LsuSedDpPrtyMacroWidth16
  port :pchkf_hi_l_din => [:pchkf_hi_l, :din]
  port [:pchkf_hi_l, :dout] => :cf_hi_l

  instance :pchkf_hi_r, LsuSedDpPrtyMacroWidth16
  port :pchkf_hi_r_din => [:pchkf_hi_r, :din]
  port [:pchkf_hi_r, :dout] => :cf_hi_r

  instance :pchkf_hi_c, LsuSedDpPrtyMacroWidth8
  port :pchkf_hi_c_din => [:pchkf_hi_c, :din]
  port [:pchkf_hi_c, :dout] => :cf_hi_c

  instance :pchk1_lo_l, LsuSedDpPrtyMacroWidth16
  port :pchk1_lo_l_din => [:pchk1_lo_l, :din]
  port [:pchk1_lo_l, :dout] => :c1_lo_l

  instance :pchk1_lo_r, LsuSedDpPrtyMacroWidth16
  port :pchk1_lo_r_din => [:pchk1_lo_r, :din]
  port [:pchk1_lo_r, :dout] => :c1_lo_r

  instance :pchk2_lo_l, LsuSedDpPrtyMacroWidth16
  port :pchk2_lo_l_din => [:pchk2_lo_l, :din]
  port [:pchk2_lo_l, :dout] => :c2_lo_l

  instance :pchk2_lo_r, LsuSedDpPrtyMacroWidth16
  port :pchk2_lo_r_din => [:pchk2_lo_r, :din]
  port [:pchk2_lo_r, :dout] => :c2_lo_r

  instance :pchk4_lo_l, LsuSedDpPrtyMacroWidth16
  port :pchk4_lo_l_din => [:pchk4_lo_l, :din]
  port [:pchk4_lo_l, :dout] => :c4_lo_l

  instance :pchk4_lo_r, LsuSedDpPrtyMacroWidth16
  port :pchk4_lo_r_din => [:pchk4_lo_r, :din]
  port [:pchk4_lo_r, :dout] => :c4_lo_r

  instance :pchk8_lo_l, LsuSedDpPrtyMacroWidth8
  port :pchk8_lo_l_din => [:pchk8_lo_l, :din]
  port [:pchk8_lo_l, :dout] => :c8_lo_l

  instance :pchk8_lo_r, LsuSedDpPrtyMacroWidth8
  port :pchk8_lo_r_din => [:pchk8_lo_r, :din]
  port [:pchk8_lo_r, :dout] => :c8_lo_r

  instance :pchk16_lo_r, LsuSedDpPrtyMacroWidth8
  port :pchk16_lo_r_din => [:pchk16_lo_r, :din]
  port [:pchk16_lo_r, :dout] => :c16_lo_r

  instance :pchk32_lo_l, LsuSedDpPrtyMacroWidth8
  port :pchk32_lo_l_din => [:pchk32_lo_l, :din]
  port [:pchk32_lo_l, :dout] => :c32_lo_l

  instance :pchkf_lo_l, LsuSedDpPrtyMacroWidth16
  port :pchkf_lo_l_din => [:pchkf_lo_l, :din]
  port [:pchkf_lo_l, :dout] => :cf_lo_l

  instance :pchkf_lo_r, LsuSedDpPrtyMacroWidth16
  port :pchkf_lo_r_din => [:pchkf_lo_r, :din]
  port [:pchkf_lo_r, :dout] => :cf_lo_r

  instance :pchkf_lo_c, LsuSedDpPrtyMacroWidth8
  port :pchkf_lo_c_din => [:pchkf_lo_c, :din]
  port [:pchkf_lo_c, :dout] => :cf_lo_c

  instance :dff_prty_bits, LsuSedDpMsffMacroStack42lWidth26
  port :dff_prty_bits_din => [:dff_prty_bits, :din]
  port :l2clk => [:dff_prty_bits, :clk]
  port :sbc_ramout_clken => [:dff_prty_bits, :en]
  port :se => [:dff_prty_bits, :se]
  port :dff_prty_bits_scanin => [:dff_prty_bits, :scan_in]
  port :siclk => [:dff_prty_bits, :siclk]
  port :soclk => [:dff_prty_bits, :soclk]
  port :pce_ov => [:dff_prty_bits, :pce_ov]
  port :stop => [:dff_prty_bits, :stop]
  port [:dff_prty_bits, :dout] => :dff_prty_bits_dout
  port [:dff_prty_bits, :scan_out] => :dff_prty_bits_scanout

  instance :dff_rd_data_0, LsuSedDpMsffMacroMinbuff1Stack42lWidth42
  port :dff_rd_data_0_din => [:dff_rd_data_0, :din]
  port :l2clk => [:dff_rd_data_0, :clk]
  port :sbc_ramout_clken => [:dff_rd_data_0, :en]
  port :se => [:dff_rd_data_0, :se]
  port :dff_rd_data_0_scanin => [:dff_rd_data_0, :scan_in]
  port :siclk => [:dff_rd_data_0, :siclk]
  port :soclk => [:dff_rd_data_0, :soclk]
  port :pce_ov => [:dff_rd_data_0, :pce_ov]
  port :stop => [:dff_rd_data_0, :stop]
  port [:dff_rd_data_0, :dout] => :dff_rd_data_0_dout
  port [:dff_rd_data_0, :scan_out] => :dff_rd_data_0_scanout

  instance :dff_rd_data_1, LsuSedDpMsffMacroMinbuff1Stack42lWidth42
  port :dff_rd_data_1_din => [:dff_rd_data_1, :din]
  port :l2clk => [:dff_rd_data_1, :clk]
  port :sbc_ramout_clken => [:dff_rd_data_1, :en]
  port :se => [:dff_rd_data_1, :se]
  port :dff_rd_data_1_scanin => [:dff_rd_data_1, :scan_in]
  port :siclk => [:dff_rd_data_1, :siclk]
  port :soclk => [:dff_rd_data_1, :soclk]
  port :pce_ov => [:dff_rd_data_1, :pce_ov]
  port :stop => [:dff_rd_data_1, :stop]
  port [:dff_rd_data_1, :dout] => :dff_rd_data_1_dout
  port [:dff_rd_data_1, :scan_out] => :dff_rd_data_1_scanout

  instance :ecc_xnor_0, LsuSedDpXnorMacroStack32cWidth32
  port :ecc_xnor_0_din0 => [:ecc_xnor_0, :din0]
  port :ecc_xnor_0_din1 => [:ecc_xnor_0, :din1]
  port [:ecc_xnor_0, :dout] => :ecc_xnor_0_dout

  instance :ecc_inv_0, LsuSedDpInvMacroStack32cWidth32
  port :ecc_inv_0_din => [:ecc_inv_0, :din]
  port [:ecc_inv_0, :dout] => :ecc_inv_0_dout

  instance :ecc_xnor_1, LsuSedDpXnorMacroStack32cWidth32
  port :ecc_xnor_1_din0 => [:ecc_xnor_1, :din0]
  port :ecc_xnor_1_din1 => [:ecc_xnor_1, :din1]
  port [:ecc_xnor_1, :dout] => :ecc_xnor_1_dout

  instance :ecc_inv_1, LsuSedDpInvMacroStack32cWidth32
  port :ecc_inv_1_din => [:ecc_inv_1, :din]
  port [:ecc_inv_1, :dout] => :ecc_inv_1_dout

  instance :def_value_mx, LsuSedDpAndMacroPorts2Stack32cWidth32
  port :def_value_mx_din0 => [:def_value_mx, :din0]
  port :def_value_mx_din1 => [:def_value_mx, :din1]
  port [:def_value_mx, :dout] => :def_value_mx_dout

  instance :stb_diag_mux1_0, LsuSedDpMuxMacroMuxAopePorts3Stack32cWidth32
  port :stb_diag_mux1_0_din0 => [:stb_diag_mux1_0, :din0]
  port :stb_diag_mux1_0_din1 => [:stb_diag_mux1_0, :din1]
  port :def_value => [:stb_diag_mux1_0, :din2]
  port :dcc_stb_data_rd_w3 => [:stb_diag_mux1_0, :sel0]
  port :dcc_stb_addr_sel_w3 => [:stb_diag_mux1_0, :sel1]
  port [:stb_diag_mux1_0, :dout] => :stb_diag_mux1_0_dout

  instance :stb_diag_mux1_1, LsuSedDpMuxMacroMuxAonpePorts5Stack32cWidth32
  port :stb_diag_mux1_1_din0 => [:stb_diag_mux1_1, :din0]
  port :dcc_stb_data_rd_w3 => [:stb_diag_mux1_1, :sel0]
  port :stb_diag_mux1_1_din1 => [:stb_diag_mux1_1, :din1]
  port :dcc_stb_ecc_rd_w3 => [:stb_diag_mux1_1, :sel1]
  port :stb_diag_mux1_1_din2 => [:stb_diag_mux1_1, :din2]
  port :dcc_stb_ctl_rd_w3 => [:stb_diag_mux1_1, :sel2]
  port :stb_diag_mux1_1_din3 => [:stb_diag_mux1_1, :din3]
  port :dcc_stb_addr_sel_w3 => [:stb_diag_mux1_1, :sel3]
  port :stb_diag_mux1_1_din4 => [:stb_diag_mux1_1, :din4]
  port :dcc_stb_ptr_rd_w3 => [:stb_diag_mux1_1, :sel4]
  port [:stb_diag_mux1_1, :dout] => :stb_diag_mux1_1_dout

  instance :bist_cmp_0, LsuSedDpCmpMacroWidth16
  port :bist_cmp_0_din0 => [:bist_cmp_0, :din0]
  port :bist_cmp_0_din1 => [:bist_cmp_0, :din1]
  port [:bist_cmp_0, :dout] => :sed_bist_cmp_0

  instance :bist_cmp_1, LsuSedDpCmpMacroWidth16
  port :bist_cmp_1_din0 => [:bist_cmp_1, :din0]
  port :bist_cmp_1_din1 => [:bist_cmp_1, :din1]
  port [:bist_cmp_1, :dout] => :sed_bist_cmp_1

  instance :bist_cmp_2, LsuSedDpCmpMacroWidth16
  port :bist_cmp_2_din0 => [:bist_cmp_2, :din0]
  port :bist_cmp_2_din1 => [:bist_cmp_2, :din1]
  port [:bist_cmp_2, :dout] => :sed_bist_cmp_2

  instance :bist_cmp_3, LsuSedDpCmpMacroWidth16
  port :bist_cmp_3_din0 => [:bist_cmp_3, :din0]
  port :bist_cmp_3_din1 => [:bist_cmp_3, :din1]
  port [:bist_cmp_3, :dout] => :sed_bist_cmp_3

  instance :ldxa_asi_data_buf_0, LsuSedDpBuffMacroStack32cWidth32
  port :ldxa_asi_data_buf_0_din => [:ldxa_asi_data_buf_0, :din]
  port [:ldxa_asi_data_buf_0, :dout] => :ldxa_asi_data_buf_0_dout

  instance :ldxa_asi_data_buf_1, LsuSedDpBuffMacroStack32cWidth32
  port :ldxa_asi_data_buf_1_din => [:ldxa_asi_data_buf_1, :din]
  port [:ldxa_asi_data_buf_1, :dout] => :ldxa_asi_data_buf_1_dout

  behavior do
    stop <= lit(0, width: 1)
    wdl <= sbd_st_data_b[31..0]
    wdh <= sbd_st_data_b[63..32]
    inv <= sbc_inv_ecc
    p16_hi_l <= p8_hi_l
    p16_lo_l <= p8_lo_l
    rdl <= stb_ram_rd_data[31..0]
    rdh <= stb_ram_rd_data[63..32]
    ecc <= stb_ram_rd_ecc
    dff_prty_bits_scanin <= scan_in
    dff_rd_data_0_scanin <= dff_prty_bits_scanout
    dff_rd_data_1_scanin <= dff_rd_data_0_scanout
    scan_out <= dff_rd_data_1_scanout
    test_rep0_din <= cat(tcu_se_scancollar_out, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    pgen1_hi_l_din <= cat(
      inv[0], wdh[30], lit(0, width: 1), wdh[28], lit(0, width: 1), wdh[26], wdh[25],
      lit(0, width: 1), wdh[23], lit(0, width: 1), wdh[21], lit(0, width: 1), wdh[19],
      lit(0, width: 1), wdh[17], lit(0, width: 1)
    )
    pgen1_hi_r_din <= cat(
      wdh[15], lit(0, width: 1), wdh[13], lit(0, width: 1), wdh[11], wdh[10], lit(0, width: 1),
      wdh[8], lit(0, width: 1), wdh[6], lit(0, width: 1), wdh[4], wdh[3], lit(0, width: 1), wdh[1],
      wdh[0]
    )
    pgen2_hi_l_din <= cat(
      wdh[31], inv[1], lit(0, width: 1), wdh[28], wdh[27], lit(0, width: 1), wdh[25], wdh[24],
      lit(0, width: 1), lit(0, width: 1), wdh[21], wdh[20], lit(0, width: 1), lit(0, width: 1),
      wdh[17], wdh[16]
    )
    pgen2_hi_r_din <= cat(
      lit(0, width: 1), lit(0, width: 1), wdh[13], wdh[12], lit(0, width: 1), wdh[10], wdh[9],
      lit(0, width: 1), lit(0, width: 1), wdh[6], wdh[5], lit(0, width: 1), wdh[3], wdh[2],
      lit(0, width: 1), wdh[0]
    )
    pgen4_hi_l_din <= cat(
      wdh[31], wdh[30], wdh[29], inv[2], lit(0, width: 1), lit(0, width: 1), wdh[25], wdh[24],
      wdh[23], wdh[22], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      wdh[17], wdh[16]
    )
    pgen4_hi_r_din <= cat(
      wdh[15], wdh[14], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), wdh[10], wdh[9], wdh[8],
      wdh[7], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), wdh[3], wdh[2], wdh[1],
      lit(0, width: 1)
    )
    pgen8_hi_l_din <= cat(wdh[25], wdh[24], wdh[23], wdh[22], wdh[21], wdh[20], wdh[19], wdh[18])
    pgen8_hi_r_din <= cat(inv[3], wdh[10], wdh[9], wdh[8], wdh[7], wdh[6], wdh[5], wdh[4])
    pgen16_hi_r_din <= cat(wdh[17], wdh[16], wdh[15], wdh[14], wdh[13], wdh[12], wdh[11], inv[4])
    pgen32_hi_l_din <= cat(wdh[31], wdh[30], wdh[29], wdh[28], wdh[27], wdh[26], inv[5], lit(0, width: 1))
    pgenf_hi_l_din <= cat(
      inv[6], lit(0, width: 1), wdh[29], lit(0, width: 1), wdh[27], wdh[26], lit(0, width: 1),
      wdh[24], wdh[23], lit(0, width: 1), wdh[21], lit(0, width: 1), lit(0, width: 1), wdh[18],
      wdh[17], lit(0, width: 1)
    )
    pgenf_hi_r_din <= cat(
      lit(0, width: 1), wdh[14], lit(0, width: 1), wdh[12], wdh[11], wdh[10], lit(0, width: 1),
      lit(0, width: 1), wdh[7], lit(0, width: 1), wdh[5], wdh[4], lit(0, width: 1), wdh[2], wdh[1],
      wdh[0]
    )
    pgen1_lo_l_din <= cat(
      lit(0, width: 1), wdl[30], lit(0, width: 1), wdl[28], lit(0, width: 1), wdl[26], wdl[25],
      lit(0, width: 1), wdl[23], lit(0, width: 1), wdl[21], lit(0, width: 1), wdl[19],
      lit(0, width: 1), wdl[17], lit(0, width: 1)
    )
    pgen1_lo_r_din <= cat(
      wdl[15], lit(0, width: 1), wdl[13], lit(0, width: 1), wdl[11], wdl[10], lit(0, width: 1),
      wdl[8], lit(0, width: 1), wdl[6], lit(0, width: 1), wdl[4], wdl[3], lit(0, width: 1), wdl[1],
      wdl[0]
    )
    pgen2_lo_l_din <= cat(
      wdl[31], lit(0, width: 1), lit(0, width: 1), wdl[28], wdl[27], lit(0, width: 1), wdl[25],
      wdl[24], lit(0, width: 1), lit(0, width: 1), wdl[21], wdl[20], lit(0, width: 1),
      lit(0, width: 1), wdl[17], wdl[16]
    )
    pgen2_lo_r_din <= cat(
      lit(0, width: 1), lit(0, width: 1), wdl[13], wdl[12], lit(0, width: 1), wdl[10], wdl[9],
      lit(0, width: 1), lit(0, width: 1), wdl[6], wdl[5], lit(0, width: 1), wdl[3], wdl[2],
      lit(0, width: 1), wdl[0]
    )
    pgen4_lo_l_din <= cat(
      wdl[31], wdl[30], wdl[29], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), wdl[25],
      wdl[24], wdl[23], wdl[22], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), wdl[17], wdl[16]
    )
    pgen4_lo_r_din <= cat(
      wdl[15], wdl[14], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), wdl[10], wdl[9], wdl[8],
      wdl[7], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), wdl[3], wdl[2], wdl[1],
      lit(0, width: 1)
    )
    pgen8_lo_l_din <= cat(wdl[25], wdl[24], wdl[23], wdl[22], wdl[21], wdl[20], wdl[19], wdl[18])
    pgen8_lo_r_din <= cat(lit(0, width: 1), wdl[10], wdl[9], wdl[8], wdl[7], wdl[6], wdl[5], wdl[4])
    pgen16_lo_r_din <= cat(wdl[17], wdl[16], wdl[15], wdl[14], wdl[13], wdl[12], wdl[11], lit(0, width: 1))
    pgen32_lo_l_din <= cat(wdl[31], wdl[30], wdl[29], wdl[28], wdl[27], wdl[26], lit(0, width: 1), lit(0, width: 1))
    pgenf_lo_l_din <= cat(
      lit(0, width: 1), lit(0, width: 1), wdl[29], lit(0, width: 1), wdl[27], wdl[26],
      lit(0, width: 1), wdl[24], wdl[23], lit(0, width: 1), wdl[21], lit(0, width: 1),
      lit(0, width: 1), wdl[18], wdl[17], lit(0, width: 1)
    )
    pgenf_lo_r_din <= cat(
      lit(0, width: 1), wdl[14], lit(0, width: 1), wdl[12], wdl[11], wdl[10], lit(0, width: 1),
      lit(0, width: 1), wdl[7], lit(0, width: 1), wdl[5], wdl[4], lit(0, width: 1), wdl[2], wdl[1],
      wdl[0]
    )
    mbi_run_buf_din <= cat(mbi_run, mbi_run_)
    mbi_run_local <= mbi_run_buf_dout[0]
    mbi_run_ <= mbi_run_buf_dout[1]
    bist_ecc_mx_din0 <= cat(mbi_wdata[5..0], mbi_wdata)
    bist_ecc_mx_din1 <= cat(
      pf_hi, p32_hi, p16_hi, p8_hi, p4_hi, p2_hi, p1_hi, pf_lo, p32_lo, p16_lo, p8_lo, p4_lo, p2_lo,
      p1_lo
    )
    sed_ecc_b <= bist_ecc_mx_dout
    pchk1_hi_l_din <= cat(
      lit(0, width: 1), rdh[30], lit(0, width: 1), rdh[28], lit(0, width: 1), rdh[26], rdh[25],
      lit(0, width: 1), rdh[23], lit(0, width: 1), rdh[21], lit(0, width: 1), rdh[19],
      lit(0, width: 1), rdh[17], ecc[7]
    )
    pchk1_hi_r_din <= cat(
      rdh[15], lit(0, width: 1), rdh[13], lit(0, width: 1), rdh[11], rdh[10], lit(0, width: 1),
      rdh[8], lit(0, width: 1), rdh[6], lit(0, width: 1), rdh[4], rdh[3], lit(0, width: 1), rdh[1],
      rdh[0]
    )
    pchk2_hi_l_din <= cat(
      rdh[31], lit(0, width: 1), lit(0, width: 1), rdh[28], rdh[27], lit(0, width: 1), rdh[25],
      rdh[24], lit(0, width: 1), lit(0, width: 1), rdh[21], rdh[20], lit(0, width: 1),
      lit(0, width: 1), rdh[17], rdh[16]
    )
    pchk2_hi_r_din <= cat(
      ecc[8], lit(0, width: 1), rdh[13], rdh[12], lit(0, width: 1), rdh[10], rdh[9], lit(0, width: 1),
      lit(0, width: 1), rdh[6], rdh[5], lit(0, width: 1), rdh[3], rdh[2], lit(0, width: 1), rdh[0]
    )
    pchk4_hi_l_din <= cat(
      rdh[31], rdh[30], rdh[29], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), rdh[25],
      rdh[24], rdh[23], rdh[22], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), rdh[17], rdh[16]
    )
    pchk4_hi_r_din <= cat(
      rdh[15], rdh[14], ecc[9], lit(0, width: 1), lit(0, width: 1), rdh[10], rdh[9], rdh[8], rdh[7],
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), rdh[3], rdh[2], rdh[1], lit(0, width: 1)
    )
    pchk8_hi_l_din <= cat(rdh[25], rdh[24], rdh[23], rdh[22], rdh[21], rdh[20], rdh[19], rdh[18])
    pchk8_hi_r_din <= cat(ecc[10], rdh[10], rdh[9], rdh[8], rdh[7], rdh[6], rdh[5], rdh[4])
    pchk16_hi_r_din <= cat(rdh[17], rdh[16], rdh[15], rdh[14], rdh[13], rdh[12], rdh[11], ecc[11])
    pchk32_hi_l_din <= cat(rdh[31], rdh[30], rdh[29], rdh[28], rdh[27], rdh[26], lit(0, width: 1), ecc[12])
    pchkf_hi_l_din <= cat(
      rdh[31], rdh[30], rdh[29], rdh[28], rdh[27], rdh[26], rdh[25], rdh[24], rdh[23], rdh[22],
      rdh[21], rdh[20], rdh[19], rdh[18], rdh[17], rdh[16]
    )
    pchkf_hi_r_din <= cat(
      rdh[15], rdh[14], rdh[13], rdh[12], rdh[11], rdh[10], rdh[9], rdh[8], rdh[7], rdh[6], rdh[5],
      rdh[4], rdh[3], rdh[2], rdh[1], rdh[0]
    )
    pchkf_hi_c_din <= cat(ecc[13], ecc[12], ecc[11], ecc[10], ecc[9], ecc[8], ecc[7], lit(0, width: 1))
    pchk1_lo_l_din <= cat(
      lit(0, width: 1), rdl[30], lit(0, width: 1), rdl[28], lit(0, width: 1), rdl[26], rdl[25],
      lit(0, width: 1), rdl[23], lit(0, width: 1), rdl[21], lit(0, width: 1), rdl[19],
      lit(0, width: 1), rdl[17], lit(0, width: 1)
    )
    pchk1_lo_r_din <= cat(
      rdl[15], ecc[0], rdl[13], lit(0, width: 1), rdl[11], rdl[10], lit(0, width: 1), rdl[8],
      lit(0, width: 1), rdl[6], lit(0, width: 1), rdl[4], rdl[3], lit(0, width: 1), rdl[1], rdl[0]
    )
    pchk2_lo_l_din <= cat(
      rdl[31], lit(0, width: 1), lit(0, width: 1), rdl[28], rdl[27], lit(0, width: 1), rdl[25],
      rdl[24], lit(0, width: 1), lit(0, width: 1), rdl[21], rdl[20], lit(0, width: 1),
      lit(0, width: 1), rdl[17], rdl[16]
    )
    pchk2_lo_r_din <= cat(
      ecc[1], lit(0, width: 1), rdl[13], rdl[12], lit(0, width: 1), rdl[10], rdl[9], lit(0, width: 1),
      lit(0, width: 1), rdl[6], rdl[5], lit(0, width: 1), rdl[3], rdl[2], lit(0, width: 1), rdl[0]
    )
    pchk4_lo_l_din <= cat(
      rdl[31], rdl[30], rdl[29], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), rdl[25],
      rdl[24], rdl[23], rdl[22], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), rdl[17], rdl[16]
    )
    pchk4_lo_r_din <= cat(
      rdl[15], rdl[14], ecc[2], lit(0, width: 1), lit(0, width: 1), rdl[10], rdl[9], rdl[8], rdl[7],
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), rdl[3], rdl[2], rdl[1], lit(0, width: 1)
    )
    pchk8_lo_l_din <= cat(rdl[25], rdl[24], rdl[23], rdl[22], rdl[21], rdl[20], rdl[19], rdl[18])
    pchk8_lo_r_din <= cat(ecc[3], rdl[10], rdl[9], rdl[8], rdl[7], rdl[6], rdl[5], rdl[4])
    pchk16_lo_r_din <= cat(ecc[4], rdl[17], rdl[16], rdl[15], rdl[14], rdl[13], rdl[12], rdl[11])
    pchk32_lo_l_din <= cat(rdl[31], rdl[30], rdl[29], rdl[28], rdl[27], rdl[26], lit(0, width: 1), ecc[5])
    pchkf_lo_l_din <= cat(
      rdl[31], rdl[30], rdl[29], rdl[28], rdl[27], rdl[26], rdl[25], rdl[24], rdl[23], rdl[22],
      rdl[21], rdl[20], rdl[19], rdl[18], rdl[17], rdl[16]
    )
    pchkf_lo_r_din <= cat(
      rdl[15], rdl[14], rdl[13], rdl[12], rdl[11], rdl[10], rdl[9], rdl[8], rdl[7], rdl[6], rdl[5],
      rdl[4], rdl[3], rdl[2], rdl[1], rdl[0]
    )
    pchkf_lo_c_din <= cat(ecc[6], ecc[5], ecc[4], ecc[3], ecc[2], ecc[1], ecc[0], lit(0, width: 1))
    dff_prty_bits_din <= cat(
      c32_hi_l, c32_lo_l, c1_hi_l, c1_lo_l, c2_hi_l, c2_lo_l, c4_hi_l, c4_lo_l, cf_hi_l, cf_lo_l,
      c8_hi_l, c8_lo_l, cf_hi_c, cf_lo_c, c16_hi_r, c16_lo_r, c1_hi_r, c1_lo_r, c2_hi_r, c2_lo_r,
      c4_hi_r, c4_lo_r, c8_hi_r, c8_lo_r, cf_hi_r, cf_lo_r
    )
    sed_c32_lo <= dff_prty_bits_dout[24]
    sed_c32_hi <= dff_prty_bits_dout[25]
    dff_rd_data_0_din <= cat(
      stb_ram_rd_cparity, stb_ram_rd_ctl[2], stb_ram_rd_data[63..48], stb_ram_rd_ecc[13..7],
      lit(0, width: 1), stb_ram_rd_data[47..32]
    )
    stb_ram_cparity <= dff_rd_data_0_dout[41]
    dff_rd_data_1_din <= cat(
      stb_ram_rd_ctl[1..0], stb_ram_rd_data[31..16], stb_ram_rd_ecc[6..0], lit(0, width: 1),
      stb_ram_rd_data[15..0]
    )
    ecc_xnor_0_din0 <= cat(stb_ram_data_63_48, stb_ram_data_47_32)
    ecc_xnor_0_din1 <= sec_corr_bit[63..32]
    ecc_inv_0_din <= ecc_xnor_0_dout
    ecc_xnor_1_din0 <= cat(stb_ram_data_31_16, stb_ram_data_15_0)
    ecc_xnor_1_din1 <= sec_corr_bit[31..0]
    ecc_inv_1_din <= ecc_xnor_1_dout
    def_value_mx_din0 <= bist_cmp_data.replicate(4)
    def_value_mx_din1 <= mbi_run.replicate(32)
    def_value <= def_value_mx_dout
    stb_diag_mux1_0_din0 <= cat(stb_ram_data_63_48, stb_ram_data_47_32)
    stb_diag_mux1_0_din1 <= cat(def_value[31..16], stb_cam_data[7..0], stb_cam_data[44..37])
    stb_diag_mux1_1_din0 <= cat(stb_ram_data_31_16, stb_ram_data_15_0)
    stb_diag_mux1_1_din1 <= cat(def_value[31..14], stb_ram_ecc)
    stb_diag_mux1_1_din2 <= cat(def_value[31..4], stb_ram_cparity, stb_ram_ctl)
    stb_diag_mux1_1_din3 <= cat(stb_cam_data[36..8], def_value[2..0])
    stb_diag_mux1_1_din4 <= cat(def_value[31..3], sbc_diag_wptr_w3)
    bist_cmp_0_din0 <= bist_cmp_data.replicate(2)
    bist_cmp_0_din1 <= stb_diag_mux1_0_dout[31..16]
    bist_cmp_1_din0 <= bist_cmp_data.replicate(2)
    bist_cmp_1_din1 <= stb_diag_mux1_0_dout[15..0]
    bist_cmp_2_din0 <= bist_cmp_data.replicate(2)
    bist_cmp_2_din1 <= stb_diag_mux1_1_dout[31..16]
    bist_cmp_3_din0 <= bist_cmp_data.replicate(2)
    bist_cmp_3_din1 <= stb_diag_mux1_1_dout[15..0]
    ldxa_asi_data_buf_0_din <= stb_diag_mux1_0_dout
    ldxa_asi_data_buf_1_din <= stb_diag_mux1_1_dout
    sed_c16_hi_0_0 <= dff_prty_bits_dout[11]
    sed_c16_hi_1_1 <= sed_c8_hi_1_1
    sed_c16_hi <= cat(sed_c16_hi_1_1, sed_c16_hi_0_0)
    sed_c16_lo_0_0 <= dff_prty_bits_dout[10]
    sed_c16_lo_1_1 <= sed_c8_lo_1_1
    sed_c16_lo <= cat(sed_c16_lo_1_1, sed_c16_lo_0_0)
    sed_cf_lo_0_0 <= dff_prty_bits_dout[0]
    sed_cf_lo_1_1 <= dff_prty_bits_dout[16]
    sed_cf_lo_2_2 <= dff_prty_bits_dout[12]
    sed_cf_lo <= cat(sed_cf_lo_2_2, sed_cf_lo_1_1, sed_cf_lo_0_0)
    sed_cf_hi_0_0 <= dff_prty_bits_dout[1]
    sed_cf_hi_1_1 <= dff_prty_bits_dout[17]
    sed_cf_hi_2_2 <= dff_prty_bits_dout[13]
    sed_cf_hi <= cat(sed_cf_hi_2_2, sed_cf_hi_1_1, sed_cf_hi_0_0)
    sed_c8_lo_0_0 <= dff_prty_bits_dout[2]
    sed_c8_lo_1_1 <= dff_prty_bits_dout[14]
    sed_c8_lo <= cat(sed_c8_lo_1_1, sed_c8_lo_0_0)
    sed_c8_hi_0_0 <= dff_prty_bits_dout[3]
    sed_c8_hi_1_1 <= dff_prty_bits_dout[15]
    sed_c8_hi <= cat(sed_c8_hi_1_1, sed_c8_hi_0_0)
    sed_c4_lo_0_0 <= dff_prty_bits_dout[4]
    sed_c4_lo_1_1 <= dff_prty_bits_dout[18]
    sed_c4_lo <= cat(sed_c4_lo_1_1, sed_c4_lo_0_0)
    sed_c4_hi_0_0 <= dff_prty_bits_dout[5]
    sed_c4_hi_1_1 <= dff_prty_bits_dout[19]
    sed_c4_hi <= cat(sed_c4_hi_1_1, sed_c4_hi_0_0)
    sed_c2_lo_0_0 <= dff_prty_bits_dout[6]
    sed_c2_lo_1_1 <= dff_prty_bits_dout[20]
    sed_c2_lo <= cat(sed_c2_lo_1_1, sed_c2_lo_0_0)
    sed_c2_hi_0_0 <= dff_prty_bits_dout[7]
    sed_c2_hi_1_1 <= dff_prty_bits_dout[21]
    sed_c2_hi <= cat(sed_c2_hi_1_1, sed_c2_hi_0_0)
    sed_c1_lo_0_0 <= dff_prty_bits_dout[8]
    sed_c1_lo_1_1 <= dff_prty_bits_dout[22]
    sed_c1_lo <= cat(sed_c1_lo_1_1, sed_c1_lo_0_0)
    sed_c1_hi_0_0 <= dff_prty_bits_dout[9]
    sed_c1_hi_1_1 <= dff_prty_bits_dout[23]
    sed_c1_hi <= cat(sed_c1_hi_1_1, sed_c1_hi_0_0)
    stb_ram_data_15_0 <= dff_rd_data_1_dout[15..0]
    stb_ram_data_31_16 <= dff_rd_data_1_dout[39..24]
    stb_ram_data_47_32 <= dff_rd_data_0_dout[15..0]
    stb_ram_data_63_48 <= dff_rd_data_0_dout[39..24]
    stb_ram_data <= cat(stb_ram_data_63_48, stb_ram_data_47_32, stb_ram_data_31_16, stb_ram_data_15_0)
    unused_0_0 <= dff_rd_data_0_dout[16]
    unused_1_1 <= dff_rd_data_1_dout[16]
    unused <= cat(unused_1_1, unused_0_0)
    stb_ram_ecc_6_0 <= dff_rd_data_1_dout[23..17]
    stb_ram_ecc_13_7 <= dff_rd_data_0_dout[23..17]
    stb_ram_ecc <= cat(stb_ram_ecc_13_7, stb_ram_ecc_6_0)
    stb_ram_ctl_1_0 <= dff_rd_data_1_dout[41..40]
    stb_ram_ctl_2_2 <= dff_rd_data_0_dout[40]
    stb_ram_ctl <= cat(stb_ram_ctl_2_2, stb_ram_ctl_1_0)
    stb_ram_data_corr_ <= cat(ecc_xnor_0_dout, ecc_xnor_1_dout)
    stb_ram_data_corr <= cat(ecc_inv_0_dout, ecc_inv_1_dout)
    stb_diag_rd_data <= cat(stb_diag_mux1_0_dout, stb_diag_mux1_1_dout)
    stb_ldxa_asi_data_w <= cat(ldxa_asi_data_buf_0_dout, ldxa_asi_data_buf_1_dout)
  end
end
