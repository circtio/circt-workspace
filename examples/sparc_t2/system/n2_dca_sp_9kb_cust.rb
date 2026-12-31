# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_dca_sp_9kb_cust.v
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

# libs/tisram/core/n2_dca_sp_9kb_cust_l/n2_dca_sp_9kb_cust/rtl/n2_dca_sp_9kb_cust.v:4320 (fixed configuration)
class N2DcaSp9kbCust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_dca_sp_9kb_cust"
  end

  input :dcache_rd_addr_e, width: 8
  input :dcache_alt_addr_e, width: 8
  input :dcache_alt_addr_sel_e
  input :dcache_rvld_e
  input :dcache_wvld_e
  input :dcache_clk_en_e
  input :dcache_wclk_en_e
  input :dcache_rclk_en_m
  input :dcache_wdata_e, width: 144
  input :dcache_wr_way_e, width: 2
  input :dcache_byte_wr_en_e, width: 16
  input :dcache_alt_rsel_way_m, width: 4
  input :dcache_rsel_way_b, width: 4
  input :dcache_alt_way_sel_m
  input :lsu_l2fill_or_byp_data_m, width: 64
  input :dcache_bypass_e_
  output :dcache_rdata_b, width: 64
  output :dcache_rparity_b, width: 8
  output :dcache_perr_w0_b
  output :dcache_perr_w1_b
  output :dcache_perr_w2_b
  output :dcache_perr_w3_b
  output :dcache_rdata_msb_w0_b, width: 8
  output :dcache_rdata_msb_w1_b, width: 8
  output :dcache_rdata_msb_w2_b, width: 8
  output :dcache_rdata_msb_w3_b, width: 8
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_array_wr_inhibit
  input :tcu_scan_en
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  output :scan_out
  input :fuse_dca_repair_value, width: 6
  input :fuse_dca_repair_en, width: 2
  input :fuse_dca_rid, width: 2
  input :fuse_dca_wen
  input :fuse_red_reset
  output :dca_fuse_repair_value, width: 6
  output :dca_fuse_repair_en, width: 2
  input :vnw_ary

  wire :l1clk_in
  wire :l1clk_in_pm
  wire :l1clk_out_pm
  wire :l1clk_out
  wire :l1clk_free
  wire :l1clk_free_wpm
  wire :l1clk_red
  wire :dcache_rwaddr_e, width: 8
  wire :lat_addr_scanin, width: 8
  wire :lat_addr_scanout, width: 8
  wire :dcache_rwaddr_eb, width: 8
  wire :dcache_rwaddr_l_unused, width: 8
  wire :wr_way_dec_e, width: 4
  wire :lat_ctl_eb_scanin, width: 7
  wire :lat_ctl_eb_scanout, width: 7
  wire :dcache_rvld_top_eb
  wire :dcache_rvld_bot_eb
  wire :dcache_wvld_eb
  wire :wr_way_dec_eb, width: 4
  wire :lat_ctl_unused, width: 7
  wire :dff_ctl_m_0_scanin, width: 3
  wire :dff_ctl_m_0_scanout, width: 3
  wire :dcache_rvld_m
  wire :dcache_wvld_m
  wire :dcache_bypass_m_
  wire :dff_ctl_m_1_scanin, width: 16
  wire :dff_ctl_m_1_scanout, width: 16
  wire :byte_wr_en_eb, width: 16
  wire :dff_ctl_l_unused, width: 16
  wire :dff_ctl_b_scanin, width: 5
  wire :dff_ctl_b_scanout, width: 5
  wire :dcache_alt_way_sel_b
  wire :dcache_alt_rsel_way_b, width: 4
  wire :dff_wdata_m_scanin, width: 144
  wire :dff_wdata_m_scanout, width: 144
  wire :dcache_wparity_m, width: 16
  wire :dcache_wdata_m, width: 128
  wire :fuse_dca_repair_value_ff, width: 6
  wire :fuse_dca_repair_en_ff, width: 2
  wire :fuse_dca_rid_ff, width: 2
  wire :fuse_dca_wen_ff
  wire :fuse_red_reset_ff
  wire :dca_fuse_repair_value_pre, width: 6
  wire :dca_fuse_repair_en_pre, width: 2
  wire :dcache_rdata_w0_m, width: 64
  wire :rdata_w0_m, width: 64
  wire :rdata_w1_m, width: 64
  wire :dcache_rdata_w1_m, width: 64
  wire :rdata_w2_m, width: 64
  wire :dcache_rdata_w2_m, width: 64
  wire :rdata_w3_m, width: 64
  wire :dcache_rdata_w3_m, width: 64
  wire :dff_msb_w0_scanin, width: 8
  wire :dff_msb_w0_scanout, width: 8
  wire :dff_msb_w1_scanin, width: 8
  wire :dff_msb_w1_scanout, width: 8
  wire :dff_msb_w2_scanin, width: 8
  wire :dff_msb_w2_scanout, width: 8
  wire :dff_msb_w3_scanin, width: 8
  wire :dff_msb_w3_scanout, width: 8
  wire :dff_rdata_w0_m_scanin, width: 64
  wire :dff_rdata_w0_m_scanout, width: 64
  wire :rdata_w0_b, width: 64
  wire :dff_rparity_w0_m_scanin, width: 8
  wire :dff_rparity_w0_m_scanout, width: 8
  wire :rparity_w0_m, width: 8
  wire :rparity_w0_b, width: 8
  wire :dff_rdata_w1_m_scanin, width: 64
  wire :dff_rdata_w1_m_scanout, width: 64
  wire :rdata_w1_b, width: 64
  wire :dff_rparity_w1_m_scanin, width: 8
  wire :dff_rparity_w1_m_scanout, width: 8
  wire :rparity_w1_m, width: 8
  wire :rparity_w1_b, width: 8
  wire :dff_rdata_w2_m_scanin, width: 64
  wire :dff_rdata_w2_m_scanout, width: 64
  wire :rdata_w2_b, width: 64
  wire :dff_rparity_w2_m_scanin, width: 8
  wire :dff_rparity_w2_m_scanout, width: 8
  wire :rparity_w2_m, width: 8
  wire :rparity_w2_b, width: 8
  wire :dff_rdata_w3_m_scanin, width: 64
  wire :dff_rdata_w3_m_scanout, width: 64
  wire :rdata_w3_b, width: 64
  wire :dff_rparity_w3_m_scanin, width: 8
  wire :dff_rparity_w3_m_scanout, width: 8
  wire :rparity_w3_m, width: 8
  wire :rparity_w3_b, width: 8
  wire :dcache_rd_sel_way_b, width: 4
  wire :w0_p0_0
  wire :w0_p0_1
  wire :w0_p0_2
  wire :w0_parity_m, width: 8
  wire :w0_p1_0
  wire :w0_p1_1
  wire :w0_p1_2
  wire :w0_p2_0
  wire :w0_p2_1
  wire :w0_p2_2
  wire :w0_p3_0
  wire :w0_p3_1
  wire :w0_p3_2
  wire :w0_p4_0
  wire :w0_p4_1
  wire :w0_p4_2
  wire :w0_p5_0
  wire :w0_p5_1
  wire :w0_p5_2
  wire :w0_p6_0
  wire :w0_p6_1
  wire :w0_p6_2
  wire :w0_p7_0
  wire :w0_p7_1
  wire :w0_p7_2
  wire :w1_p0_0
  wire :w1_p0_1
  wire :w1_p0_2
  wire :w1_parity_m, width: 8
  wire :w1_p1_0
  wire :w1_p1_1
  wire :w1_p1_2
  wire :w1_p2_0
  wire :w1_p2_1
  wire :w1_p2_2
  wire :w1_p3_0
  wire :w1_p3_1
  wire :w1_p3_2
  wire :w1_p4_0
  wire :w1_p4_1
  wire :w1_p4_2
  wire :w1_p5_0
  wire :w1_p5_1
  wire :w1_p5_2
  wire :w1_p6_0
  wire :w1_p6_1
  wire :w1_p6_2
  wire :w1_p7_0
  wire :w1_p7_1
  wire :w1_p7_2
  wire :w2_p0_0
  wire :w2_p0_1
  wire :w2_p0_2
  wire :w2_parity_m, width: 8
  wire :w2_p1_0
  wire :w2_p1_1
  wire :w2_p1_2
  wire :w2_p2_0
  wire :w2_p2_1
  wire :w2_p2_2
  wire :w2_p3_0
  wire :w2_p3_1
  wire :w2_p3_2
  wire :w2_p4_0
  wire :w2_p4_1
  wire :w2_p4_2
  wire :w2_p5_0
  wire :w2_p5_1
  wire :w2_p5_2
  wire :w2_p6_0
  wire :w2_p6_1
  wire :w2_p6_2
  wire :w2_p7_0
  wire :w2_p7_1
  wire :w2_p7_2
  wire :w3_p0_0
  wire :w3_p0_1
  wire :w3_p0_2
  wire :w3_parity_m, width: 8
  wire :w3_p1_0
  wire :w3_p1_1
  wire :w3_p1_2
  wire :w3_p2_0
  wire :w3_p2_1
  wire :w3_p2_2
  wire :w3_p3_0
  wire :w3_p3_1
  wire :w3_p3_2
  wire :w3_p4_0
  wire :w3_p4_1
  wire :w3_p4_2
  wire :w3_p5_0
  wire :w3_p5_1
  wire :w3_p5_2
  wire :w3_p6_0
  wire :w3_p6_1
  wire :w3_p6_2
  wire :w3_p7_0
  wire :w3_p7_1
  wire :w3_p7_2
  wire :dff_byte_perr_w0_scanin, width: 8
  wire :dff_byte_perr_w0_scanout, width: 8
  wire :w0_parity_b, width: 8
  wire :dff_byte_perr_w1_scanin, width: 8
  wire :dff_byte_perr_w1_scanout, width: 8
  wire :w1_parity_b, width: 8
  wire :dff_byte_perr_w2_scanin, width: 8
  wire :dff_byte_perr_w2_scanout, width: 8
  wire :w2_parity_b, width: 8
  wire :dff_byte_perr_w3_scanin, width: 8
  wire :dff_byte_perr_w3_scanout, width: 8
  wire :w3_parity_b, width: 8
  wire :w0_parity_err_b
  wire :w1_parity_err_b
  wire :w2_parity_err_b
  wire :w3_parity_err_b
  wire :dff_red_in_scanin, width: 12
  wire :dff_red_in_scanout, width: 12
  wire :dff_red_out_scanin, width: 8
  wire :dff_red_out_scanout, width: 8
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :vss
  wire :vdd
  wire :l1ch_in_l1en
  wire :l1ch_in_pce_ov
  wire :l1ch_out_l1en
  wire :l1ch_out_pce_ov
  wire :l1ch_red_l1en
  wire :l1ch_red_pce_ov
  wire :l1ch_red_se
  wire :mx_addr_e_dout, width: 8
  wire :lat_addr_scan_out, width: 8
  wire :lat_addr_latout, width: 8
  wire :lat_addr_latout_l, width: 8
  wire :wr_way_decode_din0, width: 4
  wire :wr_way_decode_din1, width: 4
  wire :wr_way_decode_din2, width: 4
  wire :wr_way_decode_din3, width: 4
  wire :wr_way_decode_dout, width: 4
  wire :lat_ctl_eb_d, width: 7
  wire :lat_ctl_eb_scan_out, width: 7
  wire :lat_ctl_eb_latout, width: 7
  wire :lat_ctl_eb_latout_l, width: 7
  wire :dff_ctl_m_0_din, width: 3
  wire :dff_ctl_m_0_dout, width: 3
  wire :dff_ctl_m_0_scan_out, width: 3
  wire :dff_ctl_m_1_scan_out, width: 16
  wire :dff_ctl_m_1_latout, width: 16
  wire :dff_ctl_m_1_latout_l, width: 16
  wire :dff_ctl_b_din, width: 5
  wire :dff_ctl_b_dout, width: 5
  wire :dff_ctl_b_scan_out, width: 5
  wire :dff_wdata_m_dout, width: 144
  wire :dff_wdata_m_scan_out, width: 144
  wire :array_dcache_rdata_w0_m, width: 64
  wire :array_rparity_w0_m, width: 8
  wire :array_dcache_rdata_w1_m, width: 64
  wire :array_rparity_w1_m, width: 8
  wire :array_dcache_rdata_w2_m, width: 64
  wire :array_rparity_w2_m, width: 8
  wire :array_dcache_rdata_w3_m, width: 64
  wire :array_rparity_w3_m, width: 8
  wire :array_dca_fuse_repair_value, width: 6
  wire :array_dca_fuse_repair_en, width: 2
  wire :mx_way0_data_dout, width: 64
  wire :dff_msb_w0_din, width: 8
  wire :dff_msb_w0_dout, width: 8
  wire :dff_msb_w0_scan_out, width: 8
  wire :dff_msb_w1_din, width: 8
  wire :dff_msb_w1_dout, width: 8
  wire :dff_msb_w1_scan_out, width: 8
  wire :dff_msb_w2_din, width: 8
  wire :dff_msb_w2_dout, width: 8
  wire :dff_msb_w2_scan_out, width: 8
  wire :dff_msb_w3_din, width: 8
  wire :dff_msb_w3_dout, width: 8
  wire :dff_msb_w3_scan_out, width: 8
  wire :dff_rdata_w0_m_dout, width: 64
  wire :dff_rdata_w0_m_scan_out, width: 64
  wire :dff_rparity_w0_m_dout, width: 8
  wire :dff_rparity_w0_m_scan_out, width: 8
  wire :dff_rdata_w1_m_dout, width: 64
  wire :dff_rdata_w1_m_scan_out, width: 64
  wire :dff_rparity_w1_m_dout, width: 8
  wire :dff_rparity_w1_m_scan_out, width: 8
  wire :dff_rdata_w2_m_dout, width: 64
  wire :dff_rdata_w2_m_scan_out, width: 64
  wire :dff_rparity_w2_m_dout, width: 8
  wire :dff_rparity_w2_m_scan_out, width: 8
  wire :dff_rdata_w3_m_dout, width: 64
  wire :dff_rdata_w3_m_scan_out, width: 64
  wire :dff_rparity_w3_m_dout, width: 8
  wire :dff_rparity_w3_m_scan_out, width: 8
  wire :mx_sel_way_dout, width: 4
  wire :mx_rdata_b_sel0
  wire :mx_rdata_b_sel1
  wire :mx_rdata_b_sel2
  wire :mx_rdata_b_sel3
  wire :mx_rdata_b_dout, width: 64
  wire :mx_rparity_b_sel0
  wire :mx_rparity_b_sel1
  wire :mx_rparity_b_sel2
  wire :mx_rparity_b_sel3
  wire :mx_rparity_b_dout, width: 8
  wire :w0_par0_din0, width: 4
  wire :w0_par0_din1, width: 4
  wire :w0_par0_din2, width: 4
  wire :w0_par0_dout, width: 4
  wire :w0_par1_din0, width: 4
  wire :w0_par1_din1, width: 4
  wire :w0_par1_din2, width: 4
  wire :w0_par1_dout, width: 4
  wire :w0_par2_din0, width: 4
  wire :w0_par2_din1, width: 4
  wire :w0_par2_din2, width: 4
  wire :w0_par2_dout, width: 4
  wire :w0_par3_din0, width: 4
  wire :w0_par3_din1, width: 4
  wire :w0_par3_din2, width: 4
  wire :w0_par3_dout, width: 4
  wire :w0_par4_din0, width: 4
  wire :w0_par4_din1, width: 4
  wire :w0_par4_din2, width: 4
  wire :w0_par4_dout, width: 4
  wire :w0_par5_din0, width: 4
  wire :w0_par5_din1, width: 4
  wire :w0_par5_din2, width: 4
  wire :w0_par5_dout, width: 4
  wire :w0_par6_din0, width: 4
  wire :w0_par6_din1, width: 4
  wire :w0_par6_din2, width: 4
  wire :w0_par6_dout, width: 4
  wire :w0_par7_din0, width: 4
  wire :w0_par7_din1, width: 4
  wire :w0_par7_din2, width: 4
  wire :w0_par7_dout, width: 4
  wire :w1_par0_din0, width: 4
  wire :w1_par0_din1, width: 4
  wire :w1_par0_din2, width: 4
  wire :w1_par0_dout, width: 4
  wire :w1_par1_din0, width: 4
  wire :w1_par1_din1, width: 4
  wire :w1_par1_din2, width: 4
  wire :w1_par1_dout, width: 4
  wire :w1_par2_din0, width: 4
  wire :w1_par2_din1, width: 4
  wire :w1_par2_din2, width: 4
  wire :w1_par2_dout, width: 4
  wire :w1_par3_din0, width: 4
  wire :w1_par3_din1, width: 4
  wire :w1_par3_din2, width: 4
  wire :w1_par3_dout, width: 4
  wire :w1_par4_din0, width: 4
  wire :w1_par4_din1, width: 4
  wire :w1_par4_din2, width: 4
  wire :w1_par4_dout, width: 4
  wire :w1_par5_din0, width: 4
  wire :w1_par5_din1, width: 4
  wire :w1_par5_din2, width: 4
  wire :w1_par5_dout, width: 4
  wire :w1_par6_din0, width: 4
  wire :w1_par6_din1, width: 4
  wire :w1_par6_din2, width: 4
  wire :w1_par6_dout, width: 4
  wire :w1_par7_din0, width: 4
  wire :w1_par7_din1, width: 4
  wire :w1_par7_din2, width: 4
  wire :w1_par7_dout, width: 4
  wire :w2_par0_din0, width: 4
  wire :w2_par0_din1, width: 4
  wire :w2_par0_din2, width: 4
  wire :w2_par0_dout, width: 4
  wire :w2_par1_din0, width: 4
  wire :w2_par1_din1, width: 4
  wire :w2_par1_din2, width: 4
  wire :w2_par1_dout, width: 4
  wire :w2_par2_din0, width: 4
  wire :w2_par2_din1, width: 4
  wire :w2_par2_din2, width: 4
  wire :w2_par2_dout, width: 4
  wire :w2_par3_din0, width: 4
  wire :w2_par3_din1, width: 4
  wire :w2_par3_din2, width: 4
  wire :w2_par3_dout, width: 4
  wire :w2_par4_din0, width: 4
  wire :w2_par4_din1, width: 4
  wire :w2_par4_din2, width: 4
  wire :w2_par4_dout, width: 4
  wire :w2_par5_din0, width: 4
  wire :w2_par5_din1, width: 4
  wire :w2_par5_din2, width: 4
  wire :w2_par5_dout, width: 4
  wire :w2_par6_din0, width: 4
  wire :w2_par6_din1, width: 4
  wire :w2_par6_din2, width: 4
  wire :w2_par6_dout, width: 4
  wire :w2_par7_din0, width: 4
  wire :w2_par7_din1, width: 4
  wire :w2_par7_din2, width: 4
  wire :w2_par7_dout, width: 4
  wire :w3_par0_din0, width: 4
  wire :w3_par0_din1, width: 4
  wire :w3_par0_din2, width: 4
  wire :w3_par0_dout, width: 4
  wire :w3_par1_din0, width: 4
  wire :w3_par1_din1, width: 4
  wire :w3_par1_din2, width: 4
  wire :w3_par1_dout, width: 4
  wire :w3_par2_din0, width: 4
  wire :w3_par2_din1, width: 4
  wire :w3_par2_din2, width: 4
  wire :w3_par2_dout, width: 4
  wire :w3_par3_din0, width: 4
  wire :w3_par3_din1, width: 4
  wire :w3_par3_din2, width: 4
  wire :w3_par3_dout, width: 4
  wire :w3_par4_din0, width: 4
  wire :w3_par4_din1, width: 4
  wire :w3_par4_din2, width: 4
  wire :w3_par4_dout, width: 4
  wire :w3_par5_din0, width: 4
  wire :w3_par5_din1, width: 4
  wire :w3_par5_din2, width: 4
  wire :w3_par5_dout, width: 4
  wire :w3_par6_din0, width: 4
  wire :w3_par6_din1, width: 4
  wire :w3_par6_din2, width: 4
  wire :w3_par6_dout, width: 4
  wire :w3_par7_din0, width: 4
  wire :w3_par7_din1, width: 4
  wire :w3_par7_din2, width: 4
  wire :w3_par7_dout, width: 4
  wire :dff_byte_perr_w0_dout, width: 8
  wire :dff_byte_perr_w0_scan_out, width: 8
  wire :dff_byte_perr_w1_dout, width: 8
  wire :dff_byte_perr_w1_scan_out, width: 8
  wire :dff_byte_perr_w2_dout, width: 8
  wire :dff_byte_perr_w2_scan_out, width: 8
  wire :dff_byte_perr_w3_dout, width: 8
  wire :dff_byte_perr_w3_scan_out, width: 8
  wire :parity_w0_din0
  wire :parity_w0_sel0
  wire :parity_w0_din1
  wire :parity_w0_sel1
  wire :parity_w0_din2
  wire :parity_w0_sel2
  wire :parity_w0_din3
  wire :parity_w0_sel3
  wire :parity_w0_din4
  wire :parity_w0_sel4
  wire :parity_w0_din5
  wire :parity_w0_sel5
  wire :parity_w0_din6
  wire :parity_w0_sel6
  wire :parity_w0_din7
  wire :parity_w0_sel7
  wire :parity_w1_din0
  wire :parity_w1_sel0
  wire :parity_w1_din1
  wire :parity_w1_sel1
  wire :parity_w1_din2
  wire :parity_w1_sel2
  wire :parity_w1_din3
  wire :parity_w1_sel3
  wire :parity_w1_din4
  wire :parity_w1_sel4
  wire :parity_w1_din5
  wire :parity_w1_sel5
  wire :parity_w1_din6
  wire :parity_w1_sel6
  wire :parity_w1_din7
  wire :parity_w1_sel7
  wire :parity_w2_din0
  wire :parity_w2_sel0
  wire :parity_w2_din1
  wire :parity_w2_sel1
  wire :parity_w2_din2
  wire :parity_w2_sel2
  wire :parity_w2_din3
  wire :parity_w2_sel3
  wire :parity_w2_din4
  wire :parity_w2_sel4
  wire :parity_w2_din5
  wire :parity_w2_sel5
  wire :parity_w2_din6
  wire :parity_w2_sel6
  wire :parity_w2_din7
  wire :parity_w2_sel7
  wire :parity_w3_din0
  wire :parity_w3_sel0
  wire :parity_w3_din1
  wire :parity_w3_sel1
  wire :parity_w3_din2
  wire :parity_w3_sel2
  wire :parity_w3_din3
  wire :parity_w3_sel3
  wire :parity_w3_din4
  wire :parity_w3_sel4
  wire :parity_w3_din5
  wire :parity_w3_sel5
  wire :parity_w3_din6
  wire :parity_w3_sel6
  wire :parity_w3_din7
  wire :parity_w3_sel7
  wire :dff_red_in_din, width: 12
  wire :dff_red_in_dout, width: 12
  wire :dff_red_in_scan_out, width: 12
  wire :dff_red_out_din, width: 8
  wire :dff_red_out_dout, width: 8
  wire :dff_red_out_scan_out, width: 8
  wire :dff_byte_perr_w0_scanin_0_0
  wire :dff_byte_perr_w0_scanin_1_1
  wire :dff_byte_perr_w0_scanin_2_2
  wire :dff_byte_perr_w0_scanin_3_3
  wire :dff_byte_perr_w0_scanin_4_4
  wire :dff_byte_perr_w0_scanin_5_5
  wire :dff_byte_perr_w0_scanin_6_6
  wire :dff_byte_perr_w1_scanin_0_0
  wire :dff_byte_perr_w1_scanin_1_1
  wire :dff_byte_perr_w1_scanin_2_2
  wire :dff_byte_perr_w1_scanin_3_3
  wire :dff_byte_perr_w1_scanin_4_4
  wire :dff_byte_perr_w1_scanin_5_5
  wire :dff_byte_perr_w1_scanin_6_6
  wire :dff_byte_perr_w1_scanin_7_7
  wire :dff_wdata_m_scanin_0_0
  wire :dff_wdata_m_scanin_1_1
  wire :dff_wdata_m_scanin_2_2
  wire :dff_wdata_m_scanin_3_3
  wire :dff_wdata_m_scanin_4_4
  wire :dff_wdata_m_scanin_5_5
  wire :dff_wdata_m_scanin_6_6
  wire :dff_wdata_m_scanin_7_7
  wire :dff_wdata_m_scanin_8_8
  wire :dff_wdata_m_scanin_9_9
  wire :dff_wdata_m_scanin_10_10
  wire :dff_wdata_m_scanin_11_11
  wire :dff_wdata_m_scanin_12_12
  wire :dff_wdata_m_scanin_13_13
  wire :dff_wdata_m_scanin_14_14
  wire :dff_wdata_m_scanin_15_15
  wire :dff_wdata_m_scanin_16_16
  wire :dff_wdata_m_scanin_17_17
  wire :dff_wdata_m_scanin_18_18
  wire :dff_wdata_m_scanin_19_19
  wire :dff_wdata_m_scanin_20_20
  wire :dff_wdata_m_scanin_21_21
  wire :dff_wdata_m_scanin_22_22
  wire :dff_wdata_m_scanin_23_23
  wire :dff_wdata_m_scanin_24_24
  wire :dff_wdata_m_scanin_25_25
  wire :dff_wdata_m_scanin_26_26
  wire :dff_wdata_m_scanin_27_27
  wire :dff_wdata_m_scanin_28_28
  wire :dff_wdata_m_scanin_29_29
  wire :dff_wdata_m_scanin_30_30
  wire :dff_wdata_m_scanin_31_31
  wire :dff_wdata_m_scanin_32_32
  wire :dff_wdata_m_scanin_33_33
  wire :dff_wdata_m_scanin_34_34
  wire :dff_wdata_m_scanin_35_35
  wire :dff_wdata_m_scanin_36_36
  wire :dff_wdata_m_scanin_37_37
  wire :dff_wdata_m_scanin_38_38
  wire :dff_wdata_m_scanin_39_39
  wire :dff_wdata_m_scanin_40_40
  wire :dff_wdata_m_scanin_41_41
  wire :dff_wdata_m_scanin_42_42
  wire :dff_wdata_m_scanin_43_43
  wire :dff_wdata_m_scanin_44_44
  wire :dff_wdata_m_scanin_45_45
  wire :dff_wdata_m_scanin_46_46
  wire :dff_wdata_m_scanin_47_47
  wire :dff_wdata_m_scanin_48_48
  wire :dff_wdata_m_scanin_49_49
  wire :dff_wdata_m_scanin_50_50
  wire :dff_wdata_m_scanin_51_51
  wire :dff_wdata_m_scanin_52_52
  wire :dff_wdata_m_scanin_53_53
  wire :dff_wdata_m_scanin_54_54
  wire :dff_wdata_m_scanin_55_55
  wire :dff_wdata_m_scanin_56_56
  wire :dff_wdata_m_scanin_57_57
  wire :dff_wdata_m_scanin_58_58
  wire :dff_wdata_m_scanin_59_59
  wire :dff_wdata_m_scanin_60_60
  wire :dff_wdata_m_scanin_61_61
  wire :dff_wdata_m_scanin_62_62
  wire :dff_wdata_m_scanin_63_63
  wire :dff_wdata_m_scanin_64_64
  wire :dff_wdata_m_scanin_65_65
  wire :dff_wdata_m_scanin_66_66
  wire :dff_wdata_m_scanin_67_67
  wire :dff_wdata_m_scanin_68_68
  wire :dff_wdata_m_scanin_69_69
  wire :dff_wdata_m_scanin_70_70
  wire :dff_wdata_m_scanin_71_71
  wire :dff_wdata_m_scanin_72_72
  wire :dff_wdata_m_scanin_73_73
  wire :dff_wdata_m_scanin_74_74
  wire :dff_wdata_m_scanin_75_75
  wire :dff_wdata_m_scanin_76_76
  wire :dff_wdata_m_scanin_77_77
  wire :dff_wdata_m_scanin_78_78
  wire :dff_wdata_m_scanin_79_79
  wire :dff_wdata_m_scanin_80_80
  wire :dff_wdata_m_scanin_81_81
  wire :dff_wdata_m_scanin_82_82
  wire :dff_wdata_m_scanin_83_83
  wire :dff_wdata_m_scanin_84_84
  wire :dff_wdata_m_scanin_85_85
  wire :dff_wdata_m_scanin_86_86
  wire :dff_wdata_m_scanin_87_87
  wire :dff_wdata_m_scanin_88_88
  wire :dff_wdata_m_scanin_89_89
  wire :dff_wdata_m_scanin_90_90
  wire :dff_wdata_m_scanin_91_91
  wire :dff_wdata_m_scanin_92_92
  wire :dff_wdata_m_scanin_93_93
  wire :dff_wdata_m_scanin_94_94
  wire :dff_wdata_m_scanin_95_95
  wire :dff_wdata_m_scanin_96_96
  wire :dff_wdata_m_scanin_97_97
  wire :dff_wdata_m_scanin_98_98
  wire :dff_wdata_m_scanin_99_99
  wire :dff_wdata_m_scanin_100_100
  wire :dff_wdata_m_scanin_101_101
  wire :dff_wdata_m_scanin_102_102
  wire :dff_wdata_m_scanin_103_103
  wire :dff_wdata_m_scanin_104_104
  wire :dff_wdata_m_scanin_105_105
  wire :dff_wdata_m_scanin_106_106
  wire :dff_wdata_m_scanin_107_107
  wire :dff_wdata_m_scanin_108_108
  wire :dff_wdata_m_scanin_109_109
  wire :dff_wdata_m_scanin_110_110
  wire :dff_wdata_m_scanin_111_111
  wire :dff_wdata_m_scanin_112_112
  wire :dff_wdata_m_scanin_113_113
  wire :dff_wdata_m_scanin_114_114
  wire :dff_wdata_m_scanin_115_115
  wire :dff_wdata_m_scanin_116_116
  wire :dff_wdata_m_scanin_117_117
  wire :dff_wdata_m_scanin_118_118
  wire :dff_wdata_m_scanin_119_119
  wire :dff_wdata_m_scanin_120_120
  wire :dff_wdata_m_scanin_121_121
  wire :dff_wdata_m_scanin_122_122
  wire :dff_wdata_m_scanin_123_123
  wire :dff_wdata_m_scanin_124_124
  wire :dff_wdata_m_scanin_125_125
  wire :dff_wdata_m_scanin_126_126
  wire :dff_wdata_m_scanin_127_127
  wire :dff_wdata_m_scanin_128_128
  wire :dff_wdata_m_scanin_129_129
  wire :dff_wdata_m_scanin_130_130
  wire :dff_wdata_m_scanin_131_131
  wire :dff_wdata_m_scanin_132_132
  wire :dff_wdata_m_scanin_133_133
  wire :dff_wdata_m_scanin_134_134
  wire :dff_wdata_m_scanin_135_135
  wire :dff_wdata_m_scanin_136_136
  wire :dff_wdata_m_scanin_137_137
  wire :dff_wdata_m_scanin_138_138
  wire :dff_wdata_m_scanin_139_139
  wire :dff_wdata_m_scanin_140_140
  wire :dff_wdata_m_scanin_141_141
  wire :dff_wdata_m_scanin_142_142
  wire :dff_wdata_m_scanin_143_143
  wire :dff_rparity_w3_m_scanin_0_0
  wire :dff_rparity_w3_m_scanin_1_1
  wire :dff_rparity_w3_m_scanin_2_2
  wire :dff_rparity_w3_m_scanin_3_3
  wire :dff_rparity_w3_m_scanin_4_4
  wire :dff_rparity_w3_m_scanin_5_5
  wire :dff_rparity_w3_m_scanin_6_6
  wire :dff_rparity_w3_m_scanin_7_7
  wire :dff_rparity_w2_m_scanin_0_0
  wire :dff_rparity_w2_m_scanin_1_1
  wire :dff_rparity_w2_m_scanin_2_2
  wire :dff_rparity_w2_m_scanin_3_3
  wire :dff_rparity_w2_m_scanin_4_4
  wire :dff_rparity_w2_m_scanin_5_5
  wire :dff_rparity_w2_m_scanin_6_6
  wire :dff_rparity_w2_m_scanin_7_7
  wire :dff_rparity_w1_m_scanin_0_0
  wire :dff_rparity_w1_m_scanin_1_1
  wire :dff_rparity_w1_m_scanin_2_2
  wire :dff_rparity_w1_m_scanin_3_3
  wire :dff_rparity_w1_m_scanin_4_4
  wire :dff_rparity_w1_m_scanin_5_5
  wire :dff_rparity_w1_m_scanin_6_6
  wire :dff_rparity_w1_m_scanin_7_7
  wire :dff_rparity_w0_m_scanin_0_0
  wire :dff_rparity_w0_m_scanin_1_1
  wire :dff_rparity_w0_m_scanin_2_2
  wire :dff_rparity_w0_m_scanin_3_3
  wire :dff_rparity_w0_m_scanin_4_4
  wire :dff_rparity_w0_m_scanin_5_5
  wire :dff_rparity_w0_m_scanin_6_6
  wire :dff_rparity_w0_m_scanin_7_7
  wire :dff_rdata_w3_m_scanin_0_0
  wire :dff_rdata_w3_m_scanin_1_1
  wire :dff_rdata_w3_m_scanin_2_2
  wire :dff_rdata_w3_m_scanin_3_3
  wire :dff_rdata_w3_m_scanin_4_4
  wire :dff_rdata_w3_m_scanin_5_5
  wire :dff_rdata_w3_m_scanin_6_6
  wire :dff_rdata_w3_m_scanin_7_7
  wire :dff_rdata_w3_m_scanin_8_8
  wire :dff_rdata_w3_m_scanin_9_9
  wire :dff_rdata_w3_m_scanin_10_10
  wire :dff_rdata_w3_m_scanin_11_11
  wire :dff_rdata_w3_m_scanin_12_12
  wire :dff_rdata_w3_m_scanin_13_13
  wire :dff_rdata_w3_m_scanin_14_14
  wire :dff_rdata_w3_m_scanin_15_15
  wire :dff_rdata_w3_m_scanin_16_16
  wire :dff_rdata_w3_m_scanin_17_17
  wire :dff_rdata_w3_m_scanin_18_18
  wire :dff_rdata_w3_m_scanin_19_19
  wire :dff_rdata_w3_m_scanin_20_20
  wire :dff_rdata_w3_m_scanin_21_21
  wire :dff_rdata_w3_m_scanin_22_22
  wire :dff_rdata_w3_m_scanin_23_23
  wire :dff_rdata_w3_m_scanin_24_24
  wire :dff_rdata_w3_m_scanin_25_25
  wire :dff_rdata_w3_m_scanin_26_26
  wire :dff_rdata_w3_m_scanin_27_27
  wire :dff_rdata_w3_m_scanin_28_28
  wire :dff_rdata_w3_m_scanin_29_29
  wire :dff_rdata_w3_m_scanin_30_30
  wire :dff_rdata_w3_m_scanin_31_31
  wire :dff_rdata_w3_m_scanin_32_32
  wire :dff_rdata_w3_m_scanin_33_33
  wire :dff_rdata_w3_m_scanin_34_34
  wire :dff_rdata_w3_m_scanin_35_35
  wire :dff_rdata_w3_m_scanin_36_36
  wire :dff_rdata_w3_m_scanin_37_37
  wire :dff_rdata_w3_m_scanin_38_38
  wire :dff_rdata_w3_m_scanin_39_39
  wire :dff_rdata_w3_m_scanin_40_40
  wire :dff_rdata_w3_m_scanin_41_41
  wire :dff_rdata_w3_m_scanin_42_42
  wire :dff_rdata_w3_m_scanin_43_43
  wire :dff_rdata_w3_m_scanin_44_44
  wire :dff_rdata_w3_m_scanin_45_45
  wire :dff_rdata_w3_m_scanin_46_46
  wire :dff_rdata_w3_m_scanin_47_47
  wire :dff_rdata_w3_m_scanin_48_48
  wire :dff_rdata_w3_m_scanin_49_49
  wire :dff_rdata_w3_m_scanin_50_50
  wire :dff_rdata_w3_m_scanin_51_51
  wire :dff_rdata_w3_m_scanin_52_52
  wire :dff_rdata_w3_m_scanin_53_53
  wire :dff_rdata_w3_m_scanin_54_54
  wire :dff_rdata_w3_m_scanin_55_55
  wire :dff_rdata_w3_m_scanin_56_56
  wire :dff_rdata_w3_m_scanin_57_57
  wire :dff_rdata_w3_m_scanin_58_58
  wire :dff_rdata_w3_m_scanin_59_59
  wire :dff_rdata_w3_m_scanin_60_60
  wire :dff_rdata_w3_m_scanin_61_61
  wire :dff_rdata_w3_m_scanin_62_62
  wire :dff_rdata_w3_m_scanin_63_63
  wire :dff_rdata_w2_m_scanin_0_0
  wire :dff_rdata_w2_m_scanin_1_1
  wire :dff_rdata_w2_m_scanin_2_2
  wire :dff_rdata_w2_m_scanin_3_3
  wire :dff_rdata_w2_m_scanin_4_4
  wire :dff_rdata_w2_m_scanin_5_5
  wire :dff_rdata_w2_m_scanin_6_6
  wire :dff_rdata_w2_m_scanin_7_7
  wire :dff_rdata_w2_m_scanin_8_8
  wire :dff_rdata_w2_m_scanin_9_9
  wire :dff_rdata_w2_m_scanin_10_10
  wire :dff_rdata_w2_m_scanin_11_11
  wire :dff_rdata_w2_m_scanin_12_12
  wire :dff_rdata_w2_m_scanin_13_13
  wire :dff_rdata_w2_m_scanin_14_14
  wire :dff_rdata_w2_m_scanin_15_15
  wire :dff_rdata_w2_m_scanin_16_16
  wire :dff_rdata_w2_m_scanin_17_17
  wire :dff_rdata_w2_m_scanin_18_18
  wire :dff_rdata_w2_m_scanin_19_19
  wire :dff_rdata_w2_m_scanin_20_20
  wire :dff_rdata_w2_m_scanin_21_21
  wire :dff_rdata_w2_m_scanin_22_22
  wire :dff_rdata_w2_m_scanin_23_23
  wire :dff_rdata_w2_m_scanin_24_24
  wire :dff_rdata_w2_m_scanin_25_25
  wire :dff_rdata_w2_m_scanin_26_26
  wire :dff_rdata_w2_m_scanin_27_27
  wire :dff_rdata_w2_m_scanin_28_28
  wire :dff_rdata_w2_m_scanin_29_29
  wire :dff_rdata_w2_m_scanin_30_30
  wire :dff_rdata_w2_m_scanin_31_31
  wire :dff_rdata_w2_m_scanin_32_32
  wire :dff_rdata_w2_m_scanin_33_33
  wire :dff_rdata_w2_m_scanin_34_34
  wire :dff_rdata_w2_m_scanin_35_35
  wire :dff_rdata_w2_m_scanin_36_36
  wire :dff_rdata_w2_m_scanin_37_37
  wire :dff_rdata_w2_m_scanin_38_38
  wire :dff_rdata_w2_m_scanin_39_39
  wire :dff_rdata_w2_m_scanin_40_40
  wire :dff_rdata_w2_m_scanin_41_41
  wire :dff_rdata_w2_m_scanin_42_42
  wire :dff_rdata_w2_m_scanin_43_43
  wire :dff_rdata_w2_m_scanin_44_44
  wire :dff_rdata_w2_m_scanin_45_45
  wire :dff_rdata_w2_m_scanin_46_46
  wire :dff_rdata_w2_m_scanin_47_47
  wire :dff_rdata_w2_m_scanin_48_48
  wire :dff_rdata_w2_m_scanin_49_49
  wire :dff_rdata_w2_m_scanin_50_50
  wire :dff_rdata_w2_m_scanin_51_51
  wire :dff_rdata_w2_m_scanin_52_52
  wire :dff_rdata_w2_m_scanin_53_53
  wire :dff_rdata_w2_m_scanin_54_54
  wire :dff_rdata_w2_m_scanin_55_55
  wire :dff_rdata_w2_m_scanin_56_56
  wire :dff_rdata_w2_m_scanin_57_57
  wire :dff_rdata_w2_m_scanin_58_58
  wire :dff_rdata_w2_m_scanin_59_59
  wire :dff_rdata_w2_m_scanin_60_60
  wire :dff_rdata_w2_m_scanin_61_61
  wire :dff_rdata_w2_m_scanin_62_62
  wire :dff_rdata_w2_m_scanin_63_63
  wire :dff_rdata_w1_m_scanin_0_0
  wire :dff_rdata_w1_m_scanin_1_1
  wire :dff_rdata_w1_m_scanin_2_2
  wire :dff_rdata_w1_m_scanin_3_3
  wire :dff_rdata_w1_m_scanin_4_4
  wire :dff_rdata_w1_m_scanin_5_5
  wire :dff_rdata_w1_m_scanin_6_6
  wire :dff_rdata_w1_m_scanin_7_7
  wire :dff_rdata_w1_m_scanin_8_8
  wire :dff_rdata_w1_m_scanin_9_9
  wire :dff_rdata_w1_m_scanin_10_10
  wire :dff_rdata_w1_m_scanin_11_11
  wire :dff_rdata_w1_m_scanin_12_12
  wire :dff_rdata_w1_m_scanin_13_13
  wire :dff_rdata_w1_m_scanin_14_14
  wire :dff_rdata_w1_m_scanin_15_15
  wire :dff_rdata_w1_m_scanin_16_16
  wire :dff_rdata_w1_m_scanin_17_17
  wire :dff_rdata_w1_m_scanin_18_18
  wire :dff_rdata_w1_m_scanin_19_19
  wire :dff_rdata_w1_m_scanin_20_20
  wire :dff_rdata_w1_m_scanin_21_21
  wire :dff_rdata_w1_m_scanin_22_22
  wire :dff_rdata_w1_m_scanin_23_23
  wire :dff_rdata_w1_m_scanin_24_24
  wire :dff_rdata_w1_m_scanin_25_25
  wire :dff_rdata_w1_m_scanin_26_26
  wire :dff_rdata_w1_m_scanin_27_27
  wire :dff_rdata_w1_m_scanin_28_28
  wire :dff_rdata_w1_m_scanin_29_29
  wire :dff_rdata_w1_m_scanin_30_30
  wire :dff_rdata_w1_m_scanin_31_31
  wire :dff_rdata_w1_m_scanin_32_32
  wire :dff_rdata_w1_m_scanin_33_33
  wire :dff_rdata_w1_m_scanin_34_34
  wire :dff_rdata_w1_m_scanin_35_35
  wire :dff_rdata_w1_m_scanin_36_36
  wire :dff_rdata_w1_m_scanin_37_37
  wire :dff_rdata_w1_m_scanin_38_38
  wire :dff_rdata_w1_m_scanin_39_39
  wire :dff_rdata_w1_m_scanin_40_40
  wire :dff_rdata_w1_m_scanin_41_41
  wire :dff_rdata_w1_m_scanin_42_42
  wire :dff_rdata_w1_m_scanin_43_43
  wire :dff_rdata_w1_m_scanin_44_44
  wire :dff_rdata_w1_m_scanin_45_45
  wire :dff_rdata_w1_m_scanin_46_46
  wire :dff_rdata_w1_m_scanin_47_47
  wire :dff_rdata_w1_m_scanin_48_48
  wire :dff_rdata_w1_m_scanin_49_49
  wire :dff_rdata_w1_m_scanin_50_50
  wire :dff_rdata_w1_m_scanin_51_51
  wire :dff_rdata_w1_m_scanin_52_52
  wire :dff_rdata_w1_m_scanin_53_53
  wire :dff_rdata_w1_m_scanin_54_54
  wire :dff_rdata_w1_m_scanin_55_55
  wire :dff_rdata_w1_m_scanin_56_56
  wire :dff_rdata_w1_m_scanin_57_57
  wire :dff_rdata_w1_m_scanin_58_58
  wire :dff_rdata_w1_m_scanin_59_59
  wire :dff_rdata_w1_m_scanin_60_60
  wire :dff_rdata_w1_m_scanin_61_61
  wire :dff_rdata_w1_m_scanin_62_62
  wire :dff_rdata_w1_m_scanin_63_63
  wire :dff_rdata_w0_m_scanin_0_0
  wire :dff_rdata_w0_m_scanin_1_1
  wire :dff_rdata_w0_m_scanin_2_2
  wire :dff_rdata_w0_m_scanin_3_3
  wire :dff_rdata_w0_m_scanin_4_4
  wire :dff_rdata_w0_m_scanin_5_5
  wire :dff_rdata_w0_m_scanin_6_6
  wire :dff_rdata_w0_m_scanin_7_7
  wire :dff_rdata_w0_m_scanin_8_8
  wire :dff_rdata_w0_m_scanin_9_9
  wire :dff_rdata_w0_m_scanin_10_10
  wire :dff_rdata_w0_m_scanin_11_11
  wire :dff_rdata_w0_m_scanin_12_12
  wire :dff_rdata_w0_m_scanin_13_13
  wire :dff_rdata_w0_m_scanin_14_14
  wire :dff_rdata_w0_m_scanin_15_15
  wire :dff_rdata_w0_m_scanin_16_16
  wire :dff_rdata_w0_m_scanin_17_17
  wire :dff_rdata_w0_m_scanin_18_18
  wire :dff_rdata_w0_m_scanin_19_19
  wire :dff_rdata_w0_m_scanin_20_20
  wire :dff_rdata_w0_m_scanin_21_21
  wire :dff_rdata_w0_m_scanin_22_22
  wire :dff_rdata_w0_m_scanin_23_23
  wire :dff_rdata_w0_m_scanin_24_24
  wire :dff_rdata_w0_m_scanin_25_25
  wire :dff_rdata_w0_m_scanin_26_26
  wire :dff_rdata_w0_m_scanin_27_27
  wire :dff_rdata_w0_m_scanin_28_28
  wire :dff_rdata_w0_m_scanin_29_29
  wire :dff_rdata_w0_m_scanin_30_30
  wire :dff_rdata_w0_m_scanin_31_31
  wire :dff_rdata_w0_m_scanin_32_32
  wire :dff_rdata_w0_m_scanin_33_33
  wire :dff_rdata_w0_m_scanin_34_34
  wire :dff_rdata_w0_m_scanin_35_35
  wire :dff_rdata_w0_m_scanin_36_36
  wire :dff_rdata_w0_m_scanin_37_37
  wire :dff_rdata_w0_m_scanin_38_38
  wire :dff_rdata_w0_m_scanin_39_39
  wire :dff_rdata_w0_m_scanin_40_40
  wire :dff_rdata_w0_m_scanin_41_41
  wire :dff_rdata_w0_m_scanin_42_42
  wire :dff_rdata_w0_m_scanin_43_43
  wire :dff_rdata_w0_m_scanin_44_44
  wire :dff_rdata_w0_m_scanin_45_45
  wire :dff_rdata_w0_m_scanin_46_46
  wire :dff_rdata_w0_m_scanin_47_47
  wire :dff_rdata_w0_m_scanin_48_48
  wire :dff_rdata_w0_m_scanin_49_49
  wire :dff_rdata_w0_m_scanin_50_50
  wire :dff_rdata_w0_m_scanin_51_51
  wire :dff_rdata_w0_m_scanin_52_52
  wire :dff_rdata_w0_m_scanin_53_53
  wire :dff_rdata_w0_m_scanin_54_54
  wire :dff_rdata_w0_m_scanin_55_55
  wire :dff_rdata_w0_m_scanin_56_56
  wire :dff_rdata_w0_m_scanin_57_57
  wire :dff_rdata_w0_m_scanin_58_58
  wire :dff_rdata_w0_m_scanin_59_59
  wire :dff_rdata_w0_m_scanin_60_60
  wire :dff_rdata_w0_m_scanin_61_61
  wire :dff_rdata_w0_m_scanin_62_62
  wire :dff_rdata_w0_m_scanin_63_63
  wire :dff_ctl_m_1_scanin_0_0
  wire :dff_ctl_m_1_scanin_1_1
  wire :dff_ctl_m_1_scanin_2_2
  wire :dff_ctl_m_1_scanin_3_3
  wire :dff_ctl_m_1_scanin_4_4
  wire :dff_ctl_m_1_scanin_5_5
  wire :dff_ctl_m_1_scanin_6_6
  wire :dff_ctl_m_1_scanin_7_7
  wire :dff_ctl_m_1_scanin_8_8
  wire :dff_ctl_m_1_scanin_9_9
  wire :dff_ctl_m_1_scanin_10_10
  wire :dff_ctl_m_1_scanin_11_11
  wire :dff_ctl_m_1_scanin_12_12
  wire :dff_ctl_m_1_scanin_13_13
  wire :dff_ctl_m_1_scanin_14_14
  wire :dff_ctl_m_1_scanin_15_15
  wire :dff_byte_perr_w2_scanin_0_0
  wire :dff_byte_perr_w2_scanin_1_1
  wire :dff_byte_perr_w2_scanin_2_2
  wire :dff_byte_perr_w2_scanin_3_3
  wire :dff_byte_perr_w2_scanin_4_4
  wire :dff_byte_perr_w2_scanin_5_5
  wire :dff_byte_perr_w2_scanin_6_6
  wire :dff_byte_perr_w2_scanin_7_7
  wire :dff_byte_perr_w3_scanin_0_0
  wire :dff_byte_perr_w3_scanin_1_1
  wire :dff_byte_perr_w3_scanin_2_2
  wire :dff_byte_perr_w3_scanin_3_3
  wire :dff_byte_perr_w3_scanin_4_4
  wire :dff_byte_perr_w3_scanin_5_5
  wire :dff_byte_perr_w3_scanin_6_6
  wire :dff_byte_perr_w3_scanin_7_7
  wire :dff_ctl_m_0_scanin_0_0
  wire :dff_ctl_m_0_scanin_1_1
  wire :dff_ctl_m_0_scanin_2_2
  wire :dff_ctl_b_scanin_0_0
  wire :dff_ctl_b_scanin_1_1
  wire :dff_ctl_b_scanin_2_2
  wire :dff_ctl_b_scanin_3_3
  wire :dff_ctl_b_scanin_4_4
  wire :lat_ctl_eb_scanin_0_0
  wire :lat_ctl_eb_scanin_1_1
  wire :lat_ctl_eb_scanin_2_2
  wire :lat_ctl_eb_scanin_3_3
  wire :lat_ctl_eb_scanin_4_4
  wire :lat_ctl_eb_scanin_5_5
  wire :lat_ctl_eb_scanin_6_6
  wire :lat_addr_scanin_0_0
  wire :lat_addr_scanin_1_1
  wire :lat_addr_scanin_2_2
  wire :lat_addr_scanin_3_3
  wire :lat_addr_scanin_4_4
  wire :lat_addr_scanin_5_5
  wire :lat_addr_scanin_6_6
  wire :lat_addr_scanin_7_7
  wire :dff_msb_w3_scanin_0_0
  wire :dff_msb_w3_scanin_1_1
  wire :dff_msb_w3_scanin_2_2
  wire :dff_msb_w3_scanin_3_3
  wire :dff_msb_w3_scanin_4_4
  wire :dff_msb_w3_scanin_5_5
  wire :dff_msb_w3_scanin_6_6
  wire :dff_msb_w3_scanin_7_7
  wire :dff_msb_w2_scanin_0_0
  wire :dff_msb_w2_scanin_1_1
  wire :dff_msb_w2_scanin_2_2
  wire :dff_msb_w2_scanin_3_3
  wire :dff_msb_w2_scanin_4_4
  wire :dff_msb_w2_scanin_5_5
  wire :dff_msb_w2_scanin_6_6
  wire :dff_msb_w2_scanin_7_7
  wire :dff_msb_w1_scanin_0_0
  wire :dff_msb_w1_scanin_1_1
  wire :dff_msb_w1_scanin_2_2
  wire :dff_msb_w1_scanin_3_3
  wire :dff_msb_w1_scanin_4_4
  wire :dff_msb_w1_scanin_5_5
  wire :dff_msb_w1_scanin_6_6
  wire :dff_msb_w1_scanin_7_7
  wire :dff_msb_w0_scanin_0_0
  wire :dff_msb_w0_scanin_1_1
  wire :dff_msb_w0_scanin_2_2
  wire :dff_msb_w0_scanin_3_3
  wire :dff_msb_w0_scanin_4_4
  wire :dff_msb_w0_scanin_5_5
  wire :dff_msb_w0_scanin_6_6
  wire :dff_msb_w0_scanin_7_7
  wire :dff_red_out_scanin_0_0
  wire :dff_red_out_scanin_1_1
  wire :dff_red_out_scanin_2_2
  wire :dff_red_out_scanin_3_3
  wire :dff_red_out_scanin_4_4
  wire :dff_red_out_scanin_5_5
  wire :dff_red_out_scanin_6_6
  wire :dff_red_out_scanin_7_7
  wire :dff_red_in_scanin_0_0
  wire :dff_red_in_scanin_1_1
  wire :dff_red_in_scanin_2_2
  wire :dff_red_in_scanin_3_3
  wire :dff_red_in_scanin_4_4
  wire :dff_red_in_scanin_5_5
  wire :dff_red_in_scanin_6_6
  wire :dff_red_in_scanin_7_7
  wire :dff_red_in_scanin_8_8
  wire :dff_red_in_scanin_9_9
  wire :dff_red_in_scanin_10_10
  wire :dff_red_in_scanin_11_11
  wire :dcache_wdata_m_7_0, width: 8
  wire :dcache_wdata_m_15_8, width: 8
  wire :dcache_wdata_m_23_16, width: 8
  wire :dcache_wdata_m_31_24, width: 8
  wire :dcache_wdata_m_39_32, width: 8
  wire :dcache_wdata_m_47_40, width: 8
  wire :dcache_wdata_m_55_48, width: 8
  wire :dcache_wdata_m_63_56, width: 8
  wire :dcache_wdata_m_71_64, width: 8
  wire :dcache_wdata_m_79_72, width: 8
  wire :dcache_wdata_m_87_80, width: 8
  wire :dcache_wdata_m_95_88, width: 8
  wire :dcache_wdata_m_103_96, width: 8
  wire :dcache_wdata_m_111_104, width: 8
  wire :dcache_wdata_m_119_112, width: 8
  wire :dcache_wdata_m_127_120, width: 8
  wire :dcache_wparity_m_0_0
  wire :dcache_wparity_m_1_1
  wire :dcache_wparity_m_2_2
  wire :dcache_wparity_m_3_3
  wire :dcache_wparity_m_4_4
  wire :dcache_wparity_m_5_5
  wire :dcache_wparity_m_6_6
  wire :dcache_wparity_m_7_7
  wire :dcache_wparity_m_8_8
  wire :dcache_wparity_m_9_9
  wire :dcache_wparity_m_10_10
  wire :dcache_wparity_m_11_11
  wire :dcache_wparity_m_12_12
  wire :dcache_wparity_m_13_13
  wire :dcache_wparity_m_14_14
  wire :dcache_wparity_m_15_15
  wire :w0_parity_m_0_0
  wire :w0_parity_m_1_1
  wire :w0_parity_m_2_2
  wire :w0_parity_m_3_3
  wire :w0_parity_m_4_4
  wire :w0_parity_m_5_5
  wire :w0_parity_m_6_6
  wire :w0_parity_m_7_7
  wire :w1_parity_m_0_0
  wire :w1_parity_m_1_1
  wire :w1_parity_m_2_2
  wire :w1_parity_m_3_3
  wire :w1_parity_m_4_4
  wire :w1_parity_m_5_5
  wire :w1_parity_m_6_6
  wire :w1_parity_m_7_7
  wire :w2_parity_m_0_0
  wire :w2_parity_m_1_1
  wire :w2_parity_m_2_2
  wire :w2_parity_m_3_3
  wire :w2_parity_m_4_4
  wire :w2_parity_m_5_5
  wire :w2_parity_m_6_6
  wire :w2_parity_m_7_7
  wire :w3_parity_m_0_0
  wire :w3_parity_m_1_1
  wire :w3_parity_m_2_2
  wire :w3_parity_m_3_3
  wire :w3_parity_m_4_4
  wire :w3_parity_m_5_5
  wire :w3_parity_m_6_6
  wire :w3_parity_m_7_7

  instance :l1ch_in, L1clkhdrCtlMacro
  port :l2clk => [:l1ch_in, :l2clk]
  port :l1ch_in_l1en => [:l1ch_in, :l1en]
  port :l1ch_in_pce_ov => [:l1ch_in, :pce_ov]
  port :stop => [:l1ch_in, :stop]
  port :tcu_se_scancollar_in => [:l1ch_in, :se]
  port [:l1ch_in, :l1clk] => :l1clk_in

  instance :l1ch_in_pm, L1clkhdrCtlMacro
  port :l2clk => [:l1ch_in_pm, :l2clk]
  port :dcache_wclk_en_e => [:l1ch_in_pm, :l1en]
  port :pce_ov => [:l1ch_in_pm, :pce_ov]
  port :stop => [:l1ch_in_pm, :stop]
  port :tcu_se_scancollar_in => [:l1ch_in_pm, :se]
  port [:l1ch_in_pm, :l1clk] => :l1clk_in_pm

  instance :l1ch_out_pm, L1clkhdrCtlMacro
  port :l2clk => [:l1ch_out_pm, :l2clk]
  port :dcache_rclk_en_m => [:l1ch_out_pm, :l1en]
  port :pce_ov => [:l1ch_out_pm, :pce_ov]
  port :stop => [:l1ch_out_pm, :stop]
  port :tcu_se_scancollar_out => [:l1ch_out_pm, :se]
  port [:l1ch_out_pm, :l1clk] => :l1clk_out_pm

  instance :l1ch_out, L1clkhdrCtlMacro
  port :l2clk => [:l1ch_out, :l2clk]
  port :l1ch_out_l1en => [:l1ch_out, :l1en]
  port :l1ch_out_pce_ov => [:l1ch_out, :pce_ov]
  port :stop => [:l1ch_out, :stop]
  port :tcu_se_scancollar_out => [:l1ch_out, :se]
  port [:l1ch_out, :l1clk] => :l1clk_out

  instance :l1ch_free, L1clkhdrCtlMacro
  port :l2clk => [:l1ch_free, :l2clk]
  port :dcache_clk_en_e => [:l1ch_free, :l1en]
  port :pce_ov => [:l1ch_free, :pce_ov]
  port :stop => [:l1ch_free, :stop]
  port :tcu_scan_en => [:l1ch_free, :se]
  port [:l1ch_free, :l1clk] => :l1clk_free

  instance :l1ch_free_wpm, L1clkhdrCtlMacro
  port :l2clk => [:l1ch_free_wpm, :l2clk]
  port :dcache_wclk_en_e => [:l1ch_free_wpm, :l1en]
  port :pce_ov => [:l1ch_free_wpm, :pce_ov]
  port :stop => [:l1ch_free_wpm, :stop]
  port :tcu_scan_en => [:l1ch_free_wpm, :se]
  port [:l1ch_free_wpm, :l1clk] => :l1clk_free_wpm

  instance :l1ch_red, L1clkhdrCtlMacro
  port :l2clk => [:l1ch_red, :l2clk]
  port :l1ch_red_l1en => [:l1ch_red, :l1en]
  port :l1ch_red_pce_ov => [:l1ch_red, :pce_ov]
  port :stop => [:l1ch_red, :stop]
  port :l1ch_red_se => [:l1ch_red, :se]
  port [:l1ch_red, :l1clk] => :l1clk_red

  instance :mx_addr_e, MuxMacroMuxAopePorts2Width8
  port :dcache_alt_addr_e => [:mx_addr_e, :din0]
  port :dcache_rd_addr_e => [:mx_addr_e, :din1]
  port :dcache_alt_addr_sel_e => [:mx_addr_e, :sel0]
  port [:mx_addr_e, :dout] => :mx_addr_e_dout

  instance :lat_addr, TisramMsffMacroFs1Width8
  port :dcache_rwaddr_e => [:lat_addr, :d]
  port :lat_addr_scanin => [:lat_addr, :scan_in]
  port :l1clk_in => [:lat_addr, :l1clk]
  port :siclk => [:lat_addr, :siclk]
  port :soclk => [:lat_addr, :soclk]
  port [:lat_addr, :scan_out] => :lat_addr_scan_out
  port [:lat_addr, :latout] => :lat_addr_latout
  port [:lat_addr, :latout_l] => :lat_addr_latout_l

  instance :wr_way_decode, MuxMacroMuxAodecPorts4Width4
  port :wr_way_decode_din0 => [:wr_way_decode, :din0]
  port :wr_way_decode_din1 => [:wr_way_decode, :din1]
  port :wr_way_decode_din2 => [:wr_way_decode, :din2]
  port :wr_way_decode_din3 => [:wr_way_decode, :din3]
  port :dcache_wr_way_e => [:wr_way_decode, :sel]
  port [:wr_way_decode, :dout] => :wr_way_decode_dout

  instance :lat_ctl_eb, TisramMsffMacroFs1Width7
  port :lat_ctl_eb_d => [:lat_ctl_eb, :d]
  port :lat_ctl_eb_scanin => [:lat_ctl_eb, :scan_in]
  port :l1clk_in => [:lat_ctl_eb, :l1clk]
  port :siclk => [:lat_ctl_eb, :siclk]
  port :soclk => [:lat_ctl_eb, :soclk]
  port [:lat_ctl_eb, :scan_out] => :lat_ctl_eb_scan_out
  port [:lat_ctl_eb, :latout] => :lat_ctl_eb_latout
  port [:lat_ctl_eb, :latout_l] => :lat_ctl_eb_latout_l

  instance :dff_ctl_m_0, MsffCtlMacroFs1Width3
  port :dff_ctl_m_0_din => [:dff_ctl_m_0, :din]
  port :l1clk_in => [:dff_ctl_m_0, :l1clk]
  port :dff_ctl_m_0_scanin => [:dff_ctl_m_0, :scan_in]
  port :siclk => [:dff_ctl_m_0, :siclk]
  port :soclk => [:dff_ctl_m_0, :soclk]
  port [:dff_ctl_m_0, :dout] => :dff_ctl_m_0_dout
  port [:dff_ctl_m_0, :scan_out] => :dff_ctl_m_0_scan_out

  instance :dff_ctl_m_1, TisramMsffMacroFs1Width16
  port :dcache_byte_wr_en_e => [:dff_ctl_m_1, :d]
  port :dff_ctl_m_1_scanin => [:dff_ctl_m_1, :scan_in]
  port :l1clk_in_pm => [:dff_ctl_m_1, :l1clk]
  port :siclk => [:dff_ctl_m_1, :siclk]
  port :soclk => [:dff_ctl_m_1, :soclk]
  port [:dff_ctl_m_1, :scan_out] => :dff_ctl_m_1_scan_out
  port [:dff_ctl_m_1, :latout] => :dff_ctl_m_1_latout
  port [:dff_ctl_m_1, :latout_l] => :dff_ctl_m_1_latout_l

  instance :dff_ctl_b, MsffCtlMacroFs1Width5
  port :dff_ctl_b_din => [:dff_ctl_b, :din]
  port :l1clk_in => [:dff_ctl_b, :l1clk]
  port :dff_ctl_b_scanin => [:dff_ctl_b, :scan_in]
  port :siclk => [:dff_ctl_b, :siclk]
  port :soclk => [:dff_ctl_b, :soclk]
  port [:dff_ctl_b, :dout] => :dff_ctl_b_dout
  port [:dff_ctl_b, :scan_out] => :dff_ctl_b_scan_out

  instance :dff_wdata_m, MsffCtlMacroFs1Width144
  port :dcache_wdata_e => [:dff_wdata_m, :din]
  port :l1clk_in_pm => [:dff_wdata_m, :l1clk]
  port :dff_wdata_m_scanin => [:dff_wdata_m, :scan_in]
  port :siclk => [:dff_wdata_m, :siclk]
  port :soclk => [:dff_wdata_m, :soclk]
  port [:dff_wdata_m, :dout] => :dff_wdata_m_dout
  port [:dff_wdata_m, :scan_out] => :dff_wdata_m_scan_out

  instance :array, N2DcaSp9kbArray
  port :l1clk_free => [:array, :l1clk]
  port :l1clk_free_wpm => [:array, :l1clk_wr]
  port :l1clk_red => [:array, :l1clk_red]
  port :dcache_rvld_top_eb => [:array, :rd_en_top_b]
  port :dcache_rvld_bot_eb => [:array, :rd_en_bot_b]
  port :dcache_rvld_m => [:array, :rd_en_a]
  port :dcache_wvld_m => [:array, :wr_en_a]
  port :dcache_wvld_eb => [:array, :wr_en_b]
  port :tcu_array_wr_inhibit => [:array, :wr_inh_b]
  port :dcache_rwaddr_eb => [:array, :addr_b]
  port :byte_wr_en_eb => [:array, :byte_wr_en_b]
  port :wr_way_dec_eb => [:array, :wr_waysel_b]
  port :dcache_wdata_m => [:array, :dcache_wdata_m]
  port :dcache_wparity_m => [:array, :dcache_wparity_m]
  port [:array, :dcache_rdata_w0_m] => :array_dcache_rdata_w0_m
  port [:array, :rparity_w0_m] => :array_rparity_w0_m
  port [:array, :dcache_rdata_w1_m] => :array_dcache_rdata_w1_m
  port [:array, :rparity_w1_m] => :array_rparity_w1_m
  port [:array, :dcache_rdata_w2_m] => :array_dcache_rdata_w2_m
  port [:array, :rparity_w2_m] => :array_rparity_w2_m
  port [:array, :dcache_rdata_w3_m] => :array_dcache_rdata_w3_m
  port [:array, :rparity_w3_m] => :array_rparity_w3_m
  port :fuse_dca_repair_value_ff => [:array, :fuse_dca_repair_value]
  port :fuse_dca_repair_en_ff => [:array, :fuse_dca_repair_en]
  port :fuse_dca_rid_ff => [:array, :fuse_dca_rid]
  port :fuse_dca_wen_ff => [:array, :fuse_dca_wen]
  port :fuse_red_reset_ff => [:array, :fuse_red_reset]
  port [:array, :dca_fuse_repair_value] => :array_dca_fuse_repair_value
  port [:array, :dca_fuse_repair_en] => :array_dca_fuse_repair_en
  port :vnw_ary => [:array, :vnw_ary]

  instance :mx_way0_data, MuxMacroMuxAopePorts2Width64
  port :dcache_rdata_w0_m => [:mx_way0_data, :din0]
  port :lsu_l2fill_or_byp_data_m => [:mx_way0_data, :din1]
  port :dcache_bypass_m_ => [:mx_way0_data, :sel0]
  port [:mx_way0_data, :dout] => :mx_way0_data_dout

  instance :dff_msb_w0, MsffCtlMacroFs1Width8
  port :dff_msb_w0_din => [:dff_msb_w0, :din]
  port :l1clk_out_pm => [:dff_msb_w0, :l1clk]
  port :dff_msb_w0_scanin => [:dff_msb_w0, :scan_in]
  port :siclk => [:dff_msb_w0, :siclk]
  port :soclk => [:dff_msb_w0, :soclk]
  port [:dff_msb_w0, :dout] => :dff_msb_w0_dout
  port [:dff_msb_w0, :scan_out] => :dff_msb_w0_scan_out

  instance :dff_msb_w1, MsffCtlMacroFs1Width8
  port :dff_msb_w1_din => [:dff_msb_w1, :din]
  port :l1clk_out_pm => [:dff_msb_w1, :l1clk]
  port :dff_msb_w1_scanin => [:dff_msb_w1, :scan_in]
  port :siclk => [:dff_msb_w1, :siclk]
  port :soclk => [:dff_msb_w1, :soclk]
  port [:dff_msb_w1, :dout] => :dff_msb_w1_dout
  port [:dff_msb_w1, :scan_out] => :dff_msb_w1_scan_out

  instance :dff_msb_w2, MsffCtlMacroFs1Width8
  port :dff_msb_w2_din => [:dff_msb_w2, :din]
  port :l1clk_out_pm => [:dff_msb_w2, :l1clk]
  port :dff_msb_w2_scanin => [:dff_msb_w2, :scan_in]
  port :siclk => [:dff_msb_w2, :siclk]
  port :soclk => [:dff_msb_w2, :soclk]
  port [:dff_msb_w2, :dout] => :dff_msb_w2_dout
  port [:dff_msb_w2, :scan_out] => :dff_msb_w2_scan_out

  instance :dff_msb_w3, MsffCtlMacroFs1Width8
  port :dff_msb_w3_din => [:dff_msb_w3, :din]
  port :l1clk_out_pm => [:dff_msb_w3, :l1clk]
  port :dff_msb_w3_scanin => [:dff_msb_w3, :scan_in]
  port :siclk => [:dff_msb_w3, :siclk]
  port :soclk => [:dff_msb_w3, :soclk]
  port [:dff_msb_w3, :dout] => :dff_msb_w3_dout
  port [:dff_msb_w3, :scan_out] => :dff_msb_w3_scan_out

  instance :dff_rdata_w0_m, MsffCtlMacroFs1Width64
  port :rdata_w0_m => [:dff_rdata_w0_m, :din]
  port :l1clk_out_pm => [:dff_rdata_w0_m, :l1clk]
  port :dff_rdata_w0_m_scanin => [:dff_rdata_w0_m, :scan_in]
  port :siclk => [:dff_rdata_w0_m, :siclk]
  port :soclk => [:dff_rdata_w0_m, :soclk]
  port [:dff_rdata_w0_m, :dout] => :dff_rdata_w0_m_dout
  port [:dff_rdata_w0_m, :scan_out] => :dff_rdata_w0_m_scan_out

  instance :dff_rparity_w0_m, MsffCtlMacroFs1Width8
  port :rparity_w0_m => [:dff_rparity_w0_m, :din]
  port :l1clk_out_pm => [:dff_rparity_w0_m, :l1clk]
  port :dff_rparity_w0_m_scanin => [:dff_rparity_w0_m, :scan_in]
  port :siclk => [:dff_rparity_w0_m, :siclk]
  port :soclk => [:dff_rparity_w0_m, :soclk]
  port [:dff_rparity_w0_m, :dout] => :dff_rparity_w0_m_dout
  port [:dff_rparity_w0_m, :scan_out] => :dff_rparity_w0_m_scan_out

  instance :dff_rdata_w1_m, MsffCtlMacroFs1Width64
  port :rdata_w1_m => [:dff_rdata_w1_m, :din]
  port :l1clk_out_pm => [:dff_rdata_w1_m, :l1clk]
  port :dff_rdata_w1_m_scanin => [:dff_rdata_w1_m, :scan_in]
  port :siclk => [:dff_rdata_w1_m, :siclk]
  port :soclk => [:dff_rdata_w1_m, :soclk]
  port [:dff_rdata_w1_m, :dout] => :dff_rdata_w1_m_dout
  port [:dff_rdata_w1_m, :scan_out] => :dff_rdata_w1_m_scan_out

  instance :dff_rparity_w1_m, MsffCtlMacroFs1Width8
  port :rparity_w1_m => [:dff_rparity_w1_m, :din]
  port :l1clk_out_pm => [:dff_rparity_w1_m, :l1clk]
  port :dff_rparity_w1_m_scanin => [:dff_rparity_w1_m, :scan_in]
  port :siclk => [:dff_rparity_w1_m, :siclk]
  port :soclk => [:dff_rparity_w1_m, :soclk]
  port [:dff_rparity_w1_m, :dout] => :dff_rparity_w1_m_dout
  port [:dff_rparity_w1_m, :scan_out] => :dff_rparity_w1_m_scan_out

  instance :dff_rdata_w2_m, MsffCtlMacroFs1Width64
  port :rdata_w2_m => [:dff_rdata_w2_m, :din]
  port :l1clk_out_pm => [:dff_rdata_w2_m, :l1clk]
  port :dff_rdata_w2_m_scanin => [:dff_rdata_w2_m, :scan_in]
  port :siclk => [:dff_rdata_w2_m, :siclk]
  port :soclk => [:dff_rdata_w2_m, :soclk]
  port [:dff_rdata_w2_m, :dout] => :dff_rdata_w2_m_dout
  port [:dff_rdata_w2_m, :scan_out] => :dff_rdata_w2_m_scan_out

  instance :dff_rparity_w2_m, MsffCtlMacroFs1Width8
  port :rparity_w2_m => [:dff_rparity_w2_m, :din]
  port :l1clk_out_pm => [:dff_rparity_w2_m, :l1clk]
  port :dff_rparity_w2_m_scanin => [:dff_rparity_w2_m, :scan_in]
  port :siclk => [:dff_rparity_w2_m, :siclk]
  port :soclk => [:dff_rparity_w2_m, :soclk]
  port [:dff_rparity_w2_m, :dout] => :dff_rparity_w2_m_dout
  port [:dff_rparity_w2_m, :scan_out] => :dff_rparity_w2_m_scan_out

  instance :dff_rdata_w3_m, MsffCtlMacroFs1Width64
  port :rdata_w3_m => [:dff_rdata_w3_m, :din]
  port :l1clk_out_pm => [:dff_rdata_w3_m, :l1clk]
  port :dff_rdata_w3_m_scanin => [:dff_rdata_w3_m, :scan_in]
  port :siclk => [:dff_rdata_w3_m, :siclk]
  port :soclk => [:dff_rdata_w3_m, :soclk]
  port [:dff_rdata_w3_m, :dout] => :dff_rdata_w3_m_dout
  port [:dff_rdata_w3_m, :scan_out] => :dff_rdata_w3_m_scan_out

  instance :dff_rparity_w3_m, MsffCtlMacroFs1Width8
  port :rparity_w3_m => [:dff_rparity_w3_m, :din]
  port :l1clk_out_pm => [:dff_rparity_w3_m, :l1clk]
  port :dff_rparity_w3_m_scanin => [:dff_rparity_w3_m, :scan_in]
  port :siclk => [:dff_rparity_w3_m, :siclk]
  port :soclk => [:dff_rparity_w3_m, :soclk]
  port [:dff_rparity_w3_m, :dout] => :dff_rparity_w3_m_dout
  port [:dff_rparity_w3_m, :scan_out] => :dff_rparity_w3_m_scan_out

  instance :mx_sel_way, MuxMacroMuxAopePorts2Width4
  port :dcache_alt_rsel_way_b => [:mx_sel_way, :din0]
  port :dcache_rsel_way_b => [:mx_sel_way, :din1]
  port :dcache_alt_way_sel_b => [:mx_sel_way, :sel0]
  port [:mx_sel_way, :dout] => :mx_sel_way_dout

  instance :mx_rdata_b, MuxMacroMuxAonpePorts4Width64
  port :rdata_w0_b => [:mx_rdata_b, :din0]
  port :mx_rdata_b_sel0 => [:mx_rdata_b, :sel0]
  port :rdata_w1_b => [:mx_rdata_b, :din1]
  port :mx_rdata_b_sel1 => [:mx_rdata_b, :sel1]
  port :rdata_w2_b => [:mx_rdata_b, :din2]
  port :mx_rdata_b_sel2 => [:mx_rdata_b, :sel2]
  port :rdata_w3_b => [:mx_rdata_b, :din3]
  port :mx_rdata_b_sel3 => [:mx_rdata_b, :sel3]
  port [:mx_rdata_b, :dout] => :mx_rdata_b_dout

  instance :mx_rparity_b, MuxMacroMuxAonpePorts4Width8
  port :rparity_w0_b => [:mx_rparity_b, :din0]
  port :mx_rparity_b_sel0 => [:mx_rparity_b, :sel0]
  port :rparity_w1_b => [:mx_rparity_b, :din1]
  port :mx_rparity_b_sel1 => [:mx_rparity_b, :sel1]
  port :rparity_w2_b => [:mx_rparity_b, :din2]
  port :mx_rparity_b_sel2 => [:mx_rparity_b, :sel2]
  port :rparity_w3_b => [:mx_rparity_b, :din3]
  port :mx_rparity_b_sel3 => [:mx_rparity_b, :sel3]
  port [:mx_rparity_b, :dout] => :mx_rparity_b_dout

  instance :w0_par0, XorMacroPorts3Width4
  port :w0_par0_din0 => [:w0_par0, :din0]
  port :w0_par0_din1 => [:w0_par0, :din1]
  port :w0_par0_din2 => [:w0_par0, :din2]
  port [:w0_par0, :dout] => :w0_par0_dout

  instance :w0_par1, XorMacroPorts3Width4
  port :w0_par1_din0 => [:w0_par1, :din0]
  port :w0_par1_din1 => [:w0_par1, :din1]
  port :w0_par1_din2 => [:w0_par1, :din2]
  port [:w0_par1, :dout] => :w0_par1_dout

  instance :w0_par2, XorMacroPorts3Width4
  port :w0_par2_din0 => [:w0_par2, :din0]
  port :w0_par2_din1 => [:w0_par2, :din1]
  port :w0_par2_din2 => [:w0_par2, :din2]
  port [:w0_par2, :dout] => :w0_par2_dout

  instance :w0_par3, XorMacroPorts3Width4
  port :w0_par3_din0 => [:w0_par3, :din0]
  port :w0_par3_din1 => [:w0_par3, :din1]
  port :w0_par3_din2 => [:w0_par3, :din2]
  port [:w0_par3, :dout] => :w0_par3_dout

  instance :w0_par4, XorMacroPorts3Width4
  port :w0_par4_din0 => [:w0_par4, :din0]
  port :w0_par4_din1 => [:w0_par4, :din1]
  port :w0_par4_din2 => [:w0_par4, :din2]
  port [:w0_par4, :dout] => :w0_par4_dout

  instance :w0_par5, XorMacroPorts3Width4
  port :w0_par5_din0 => [:w0_par5, :din0]
  port :w0_par5_din1 => [:w0_par5, :din1]
  port :w0_par5_din2 => [:w0_par5, :din2]
  port [:w0_par5, :dout] => :w0_par5_dout

  instance :w0_par6, XorMacroPorts3Width4
  port :w0_par6_din0 => [:w0_par6, :din0]
  port :w0_par6_din1 => [:w0_par6, :din1]
  port :w0_par6_din2 => [:w0_par6, :din2]
  port [:w0_par6, :dout] => :w0_par6_dout

  instance :w0_par7, XorMacroPorts3Width4
  port :w0_par7_din0 => [:w0_par7, :din0]
  port :w0_par7_din1 => [:w0_par7, :din1]
  port :w0_par7_din2 => [:w0_par7, :din2]
  port [:w0_par7, :dout] => :w0_par7_dout

  instance :w1_par0, XorMacroPorts3Width4
  port :w1_par0_din0 => [:w1_par0, :din0]
  port :w1_par0_din1 => [:w1_par0, :din1]
  port :w1_par0_din2 => [:w1_par0, :din2]
  port [:w1_par0, :dout] => :w1_par0_dout

  instance :w1_par1, XorMacroPorts3Width4
  port :w1_par1_din0 => [:w1_par1, :din0]
  port :w1_par1_din1 => [:w1_par1, :din1]
  port :w1_par1_din2 => [:w1_par1, :din2]
  port [:w1_par1, :dout] => :w1_par1_dout

  instance :w1_par2, XorMacroPorts3Width4
  port :w1_par2_din0 => [:w1_par2, :din0]
  port :w1_par2_din1 => [:w1_par2, :din1]
  port :w1_par2_din2 => [:w1_par2, :din2]
  port [:w1_par2, :dout] => :w1_par2_dout

  instance :w1_par3, XorMacroPorts3Width4
  port :w1_par3_din0 => [:w1_par3, :din0]
  port :w1_par3_din1 => [:w1_par3, :din1]
  port :w1_par3_din2 => [:w1_par3, :din2]
  port [:w1_par3, :dout] => :w1_par3_dout

  instance :w1_par4, XorMacroPorts3Width4
  port :w1_par4_din0 => [:w1_par4, :din0]
  port :w1_par4_din1 => [:w1_par4, :din1]
  port :w1_par4_din2 => [:w1_par4, :din2]
  port [:w1_par4, :dout] => :w1_par4_dout

  instance :w1_par5, XorMacroPorts3Width4
  port :w1_par5_din0 => [:w1_par5, :din0]
  port :w1_par5_din1 => [:w1_par5, :din1]
  port :w1_par5_din2 => [:w1_par5, :din2]
  port [:w1_par5, :dout] => :w1_par5_dout

  instance :w1_par6, XorMacroPorts3Width4
  port :w1_par6_din0 => [:w1_par6, :din0]
  port :w1_par6_din1 => [:w1_par6, :din1]
  port :w1_par6_din2 => [:w1_par6, :din2]
  port [:w1_par6, :dout] => :w1_par6_dout

  instance :w1_par7, XorMacroPorts3Width4
  port :w1_par7_din0 => [:w1_par7, :din0]
  port :w1_par7_din1 => [:w1_par7, :din1]
  port :w1_par7_din2 => [:w1_par7, :din2]
  port [:w1_par7, :dout] => :w1_par7_dout

  instance :w2_par0, XorMacroPorts3Width4
  port :w2_par0_din0 => [:w2_par0, :din0]
  port :w2_par0_din1 => [:w2_par0, :din1]
  port :w2_par0_din2 => [:w2_par0, :din2]
  port [:w2_par0, :dout] => :w2_par0_dout

  instance :w2_par1, XorMacroPorts3Width4
  port :w2_par1_din0 => [:w2_par1, :din0]
  port :w2_par1_din1 => [:w2_par1, :din1]
  port :w2_par1_din2 => [:w2_par1, :din2]
  port [:w2_par1, :dout] => :w2_par1_dout

  instance :w2_par2, XorMacroPorts3Width4
  port :w2_par2_din0 => [:w2_par2, :din0]
  port :w2_par2_din1 => [:w2_par2, :din1]
  port :w2_par2_din2 => [:w2_par2, :din2]
  port [:w2_par2, :dout] => :w2_par2_dout

  instance :w2_par3, XorMacroPorts3Width4
  port :w2_par3_din0 => [:w2_par3, :din0]
  port :w2_par3_din1 => [:w2_par3, :din1]
  port :w2_par3_din2 => [:w2_par3, :din2]
  port [:w2_par3, :dout] => :w2_par3_dout

  instance :w2_par4, XorMacroPorts3Width4
  port :w2_par4_din0 => [:w2_par4, :din0]
  port :w2_par4_din1 => [:w2_par4, :din1]
  port :w2_par4_din2 => [:w2_par4, :din2]
  port [:w2_par4, :dout] => :w2_par4_dout

  instance :w2_par5, XorMacroPorts3Width4
  port :w2_par5_din0 => [:w2_par5, :din0]
  port :w2_par5_din1 => [:w2_par5, :din1]
  port :w2_par5_din2 => [:w2_par5, :din2]
  port [:w2_par5, :dout] => :w2_par5_dout

  instance :w2_par6, XorMacroPorts3Width4
  port :w2_par6_din0 => [:w2_par6, :din0]
  port :w2_par6_din1 => [:w2_par6, :din1]
  port :w2_par6_din2 => [:w2_par6, :din2]
  port [:w2_par6, :dout] => :w2_par6_dout

  instance :w2_par7, XorMacroPorts3Width4
  port :w2_par7_din0 => [:w2_par7, :din0]
  port :w2_par7_din1 => [:w2_par7, :din1]
  port :w2_par7_din2 => [:w2_par7, :din2]
  port [:w2_par7, :dout] => :w2_par7_dout

  instance :w3_par0, XorMacroPorts3Width4
  port :w3_par0_din0 => [:w3_par0, :din0]
  port :w3_par0_din1 => [:w3_par0, :din1]
  port :w3_par0_din2 => [:w3_par0, :din2]
  port [:w3_par0, :dout] => :w3_par0_dout

  instance :w3_par1, XorMacroPorts3Width4
  port :w3_par1_din0 => [:w3_par1, :din0]
  port :w3_par1_din1 => [:w3_par1, :din1]
  port :w3_par1_din2 => [:w3_par1, :din2]
  port [:w3_par1, :dout] => :w3_par1_dout

  instance :w3_par2, XorMacroPorts3Width4
  port :w3_par2_din0 => [:w3_par2, :din0]
  port :w3_par2_din1 => [:w3_par2, :din1]
  port :w3_par2_din2 => [:w3_par2, :din2]
  port [:w3_par2, :dout] => :w3_par2_dout

  instance :w3_par3, XorMacroPorts3Width4
  port :w3_par3_din0 => [:w3_par3, :din0]
  port :w3_par3_din1 => [:w3_par3, :din1]
  port :w3_par3_din2 => [:w3_par3, :din2]
  port [:w3_par3, :dout] => :w3_par3_dout

  instance :w3_par4, XorMacroPorts3Width4
  port :w3_par4_din0 => [:w3_par4, :din0]
  port :w3_par4_din1 => [:w3_par4, :din1]
  port :w3_par4_din2 => [:w3_par4, :din2]
  port [:w3_par4, :dout] => :w3_par4_dout

  instance :w3_par5, XorMacroPorts3Width4
  port :w3_par5_din0 => [:w3_par5, :din0]
  port :w3_par5_din1 => [:w3_par5, :din1]
  port :w3_par5_din2 => [:w3_par5, :din2]
  port [:w3_par5, :dout] => :w3_par5_dout

  instance :w3_par6, XorMacroPorts3Width4
  port :w3_par6_din0 => [:w3_par6, :din0]
  port :w3_par6_din1 => [:w3_par6, :din1]
  port :w3_par6_din2 => [:w3_par6, :din2]
  port [:w3_par6, :dout] => :w3_par6_dout

  instance :w3_par7, XorMacroPorts3Width4
  port :w3_par7_din0 => [:w3_par7, :din0]
  port :w3_par7_din1 => [:w3_par7, :din1]
  port :w3_par7_din2 => [:w3_par7, :din2]
  port [:w3_par7, :dout] => :w3_par7_dout

  instance :dff_byte_perr_w0, MsffCtlMacroFs1Width8
  port :w0_parity_m => [:dff_byte_perr_w0, :din]
  port :l1clk_out_pm => [:dff_byte_perr_w0, :l1clk]
  port :dff_byte_perr_w0_scanin => [:dff_byte_perr_w0, :scan_in]
  port :siclk => [:dff_byte_perr_w0, :siclk]
  port :soclk => [:dff_byte_perr_w0, :soclk]
  port [:dff_byte_perr_w0, :dout] => :dff_byte_perr_w0_dout
  port [:dff_byte_perr_w0, :scan_out] => :dff_byte_perr_w0_scan_out

  instance :dff_byte_perr_w1, MsffCtlMacroFs1Width8
  port :w1_parity_m => [:dff_byte_perr_w1, :din]
  port :l1clk_out_pm => [:dff_byte_perr_w1, :l1clk]
  port :dff_byte_perr_w1_scanin => [:dff_byte_perr_w1, :scan_in]
  port :siclk => [:dff_byte_perr_w1, :siclk]
  port :soclk => [:dff_byte_perr_w1, :soclk]
  port [:dff_byte_perr_w1, :dout] => :dff_byte_perr_w1_dout
  port [:dff_byte_perr_w1, :scan_out] => :dff_byte_perr_w1_scan_out

  instance :dff_byte_perr_w2, MsffCtlMacroFs1Width8
  port :w2_parity_m => [:dff_byte_perr_w2, :din]
  port :l1clk_out_pm => [:dff_byte_perr_w2, :l1clk]
  port :dff_byte_perr_w2_scanin => [:dff_byte_perr_w2, :scan_in]
  port :siclk => [:dff_byte_perr_w2, :siclk]
  port :soclk => [:dff_byte_perr_w2, :soclk]
  port [:dff_byte_perr_w2, :dout] => :dff_byte_perr_w2_dout
  port [:dff_byte_perr_w2, :scan_out] => :dff_byte_perr_w2_scan_out

  instance :dff_byte_perr_w3, MsffCtlMacroFs1Width8
  port :w3_parity_m => [:dff_byte_perr_w3, :din]
  port :l1clk_out_pm => [:dff_byte_perr_w3, :l1clk]
  port :dff_byte_perr_w3_scanin => [:dff_byte_perr_w3, :scan_in]
  port :siclk => [:dff_byte_perr_w3, :siclk]
  port :soclk => [:dff_byte_perr_w3, :soclk]
  port [:dff_byte_perr_w3, :dout] => :dff_byte_perr_w3_dout
  port [:dff_byte_perr_w3, :scan_out] => :dff_byte_perr_w3_scan_out

  instance :parity_w0, MuxMacroMuxAonpePorts8Width1
  port :parity_w0_din0 => [:parity_w0, :din0]
  port :parity_w0_sel0 => [:parity_w0, :sel0]
  port :parity_w0_din1 => [:parity_w0, :din1]
  port :parity_w0_sel1 => [:parity_w0, :sel1]
  port :parity_w0_din2 => [:parity_w0, :din2]
  port :parity_w0_sel2 => [:parity_w0, :sel2]
  port :parity_w0_din3 => [:parity_w0, :din3]
  port :parity_w0_sel3 => [:parity_w0, :sel3]
  port :parity_w0_din4 => [:parity_w0, :din4]
  port :parity_w0_sel4 => [:parity_w0, :sel4]
  port :parity_w0_din5 => [:parity_w0, :din5]
  port :parity_w0_sel5 => [:parity_w0, :sel5]
  port :parity_w0_din6 => [:parity_w0, :din6]
  port :parity_w0_sel6 => [:parity_w0, :sel6]
  port :parity_w0_din7 => [:parity_w0, :din7]
  port :parity_w0_sel7 => [:parity_w0, :sel7]
  port [:parity_w0, :dout] => :w0_parity_err_b

  instance :parity_w1, MuxMacroMuxAonpePorts8Width1
  port :parity_w1_din0 => [:parity_w1, :din0]
  port :parity_w1_sel0 => [:parity_w1, :sel0]
  port :parity_w1_din1 => [:parity_w1, :din1]
  port :parity_w1_sel1 => [:parity_w1, :sel1]
  port :parity_w1_din2 => [:parity_w1, :din2]
  port :parity_w1_sel2 => [:parity_w1, :sel2]
  port :parity_w1_din3 => [:parity_w1, :din3]
  port :parity_w1_sel3 => [:parity_w1, :sel3]
  port :parity_w1_din4 => [:parity_w1, :din4]
  port :parity_w1_sel4 => [:parity_w1, :sel4]
  port :parity_w1_din5 => [:parity_w1, :din5]
  port :parity_w1_sel5 => [:parity_w1, :sel5]
  port :parity_w1_din6 => [:parity_w1, :din6]
  port :parity_w1_sel6 => [:parity_w1, :sel6]
  port :parity_w1_din7 => [:parity_w1, :din7]
  port :parity_w1_sel7 => [:parity_w1, :sel7]
  port [:parity_w1, :dout] => :w1_parity_err_b

  instance :parity_w2, MuxMacroMuxAonpePorts8Width1
  port :parity_w2_din0 => [:parity_w2, :din0]
  port :parity_w2_sel0 => [:parity_w2, :sel0]
  port :parity_w2_din1 => [:parity_w2, :din1]
  port :parity_w2_sel1 => [:parity_w2, :sel1]
  port :parity_w2_din2 => [:parity_w2, :din2]
  port :parity_w2_sel2 => [:parity_w2, :sel2]
  port :parity_w2_din3 => [:parity_w2, :din3]
  port :parity_w2_sel3 => [:parity_w2, :sel3]
  port :parity_w2_din4 => [:parity_w2, :din4]
  port :parity_w2_sel4 => [:parity_w2, :sel4]
  port :parity_w2_din5 => [:parity_w2, :din5]
  port :parity_w2_sel5 => [:parity_w2, :sel5]
  port :parity_w2_din6 => [:parity_w2, :din6]
  port :parity_w2_sel6 => [:parity_w2, :sel6]
  port :parity_w2_din7 => [:parity_w2, :din7]
  port :parity_w2_sel7 => [:parity_w2, :sel7]
  port [:parity_w2, :dout] => :w2_parity_err_b

  instance :parity_w3, MuxMacroMuxAonpePorts8Width1
  port :parity_w3_din0 => [:parity_w3, :din0]
  port :parity_w3_sel0 => [:parity_w3, :sel0]
  port :parity_w3_din1 => [:parity_w3, :din1]
  port :parity_w3_sel1 => [:parity_w3, :sel1]
  port :parity_w3_din2 => [:parity_w3, :din2]
  port :parity_w3_sel2 => [:parity_w3, :sel2]
  port :parity_w3_din3 => [:parity_w3, :din3]
  port :parity_w3_sel3 => [:parity_w3, :sel3]
  port :parity_w3_din4 => [:parity_w3, :din4]
  port :parity_w3_sel4 => [:parity_w3, :sel4]
  port :parity_w3_din5 => [:parity_w3, :din5]
  port :parity_w3_sel5 => [:parity_w3, :sel5]
  port :parity_w3_din6 => [:parity_w3, :din6]
  port :parity_w3_sel6 => [:parity_w3, :sel6]
  port :parity_w3_din7 => [:parity_w3, :din7]
  port :parity_w3_sel7 => [:parity_w3, :sel7]
  port [:parity_w3, :dout] => :w3_parity_err_b

  instance :dff_red_in, MsffCtlMacroFs1Width12
  port :dff_red_in_din => [:dff_red_in, :din]
  port :l1clk_in => [:dff_red_in, :l1clk]
  port :dff_red_in_scanin => [:dff_red_in, :scan_in]
  port :siclk => [:dff_red_in, :siclk]
  port :soclk => [:dff_red_in, :soclk]
  port [:dff_red_in, :dout] => :dff_red_in_dout
  port [:dff_red_in, :scan_out] => :dff_red_in_scan_out

  instance :dff_red_out, MsffCtlMacroFs1Width8
  port :dff_red_out_din => [:dff_red_out, :din]
  port :l1clk_out => [:dff_red_out, :l1clk]
  port :dff_red_out_scanin => [:dff_red_out, :scan_in]
  port :siclk => [:dff_red_out, :siclk]
  port :soclk => [:dff_red_out, :soclk]
  port [:dff_red_out, :dout] => :dff_red_out_dout
  port [:dff_red_out, :scan_out] => :dff_red_out_scan_out

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    rdata_w1_m <= dcache_rdata_w1_m
    rdata_w2_m <= dcache_rdata_w2_m
    rdata_w3_m <= dcache_rdata_w3_m
    dcache_perr_w0_b <= w0_parity_err_b
    dcache_perr_w1_b <= w1_parity_err_b
    dcache_perr_w2_b <= w2_parity_err_b
    dcache_perr_w3_b <= w3_parity_err_b
    scan_out <= dff_red_in_scanout[5]
    l1ch_in_l1en <= lit(1, width: 1)
    l1ch_in_pce_ov <= lit(1, width: 1)
    l1ch_out_l1en <= lit(1, width: 1)
    l1ch_out_pce_ov <= lit(1, width: 1)
    l1ch_red_l1en <= lit(1, width: 1)
    l1ch_red_pce_ov <= lit(1, width: 1)
    l1ch_red_se <= lit(0, width: 1)
    dcache_rwaddr_e <= mx_addr_e_dout
    lat_addr_scanout <= lat_addr_scan_out
    dcache_rwaddr_eb <= lat_addr_latout
    dcache_rwaddr_l_unused <= lat_addr_latout_l
    wr_way_decode_din0 <= lit(1, width: 4)
    wr_way_decode_din1 <= lit(2, width: 4)
    wr_way_decode_din2 <= lit(4, width: 4)
    wr_way_decode_din3 <= lit(8, width: 4)
    wr_way_dec_e <= wr_way_decode_dout
    lat_ctl_eb_d <= cat(dcache_rvld_e, dcache_rvld_e, dcache_wvld_e, wr_way_dec_e)
    lat_ctl_eb_scanout <= lat_ctl_eb_scan_out
    wr_way_dec_eb <= lat_ctl_eb_latout[3..0]
    dcache_wvld_eb <= lat_ctl_eb_latout[4]
    dcache_rvld_bot_eb <= lat_ctl_eb_latout[5]
    dcache_rvld_top_eb <= lat_ctl_eb_latout[6]
    lat_ctl_unused <= lat_ctl_eb_latout_l
    dff_ctl_m_0_din <= cat(dcache_rvld_e, dcache_wvld_e, dcache_bypass_e_)
    dcache_bypass_m_ <= dff_ctl_m_0_dout[0]
    dcache_wvld_m <= dff_ctl_m_0_dout[1]
    dcache_rvld_m <= dff_ctl_m_0_dout[2]
    dff_ctl_m_0_scanout <= dff_ctl_m_0_scan_out
    dff_ctl_m_1_scanout <= dff_ctl_m_1_scan_out
    byte_wr_en_eb <= dff_ctl_m_1_latout
    dff_ctl_l_unused <= dff_ctl_m_1_latout_l
    dff_ctl_b_din <= cat(dcache_alt_way_sel_m, dcache_alt_rsel_way_m)
    dcache_alt_rsel_way_b <= dff_ctl_b_dout[3..0]
    dcache_alt_way_sel_b <= dff_ctl_b_dout[4]
    dff_ctl_b_scanout <= dff_ctl_b_scan_out
    dff_wdata_m_scanout <= dff_wdata_m_scan_out
    dcache_rdata_w0_m <= array_dcache_rdata_w0_m
    rparity_w0_m <= array_rparity_w0_m
    dcache_rdata_w1_m <= array_dcache_rdata_w1_m
    rparity_w1_m <= array_rparity_w1_m
    dcache_rdata_w2_m <= array_dcache_rdata_w2_m
    rparity_w2_m <= array_rparity_w2_m
    dcache_rdata_w3_m <= array_dcache_rdata_w3_m
    rparity_w3_m <= array_rparity_w3_m
    dca_fuse_repair_value_pre <= array_dca_fuse_repair_value
    dca_fuse_repair_en_pre <= array_dca_fuse_repair_en
    rdata_w0_m <= mx_way0_data_dout
    dff_msb_w0_din <= cat(
      dcache_rdata_w0_m[63], dcache_rdata_w0_m[55], dcache_rdata_w0_m[47], dcache_rdata_w0_m[39],
      dcache_rdata_w0_m[31], dcache_rdata_w0_m[23], dcache_rdata_w0_m[15], dcache_rdata_w0_m[7]
    )
    dcache_rdata_msb_w0_b <= dff_msb_w0_dout
    dff_msb_w0_scanout <= dff_msb_w0_scan_out
    dff_msb_w1_din <= cat(
      dcache_rdata_w1_m[63], dcache_rdata_w1_m[55], dcache_rdata_w1_m[47], dcache_rdata_w1_m[39],
      dcache_rdata_w1_m[31], dcache_rdata_w1_m[23], dcache_rdata_w1_m[15], dcache_rdata_w1_m[7]
    )
    dcache_rdata_msb_w1_b <= dff_msb_w1_dout
    dff_msb_w1_scanout <= dff_msb_w1_scan_out
    dff_msb_w2_din <= cat(
      dcache_rdata_w2_m[63], dcache_rdata_w2_m[55], dcache_rdata_w2_m[47], dcache_rdata_w2_m[39],
      dcache_rdata_w2_m[31], dcache_rdata_w2_m[23], dcache_rdata_w2_m[15], dcache_rdata_w2_m[7]
    )
    dcache_rdata_msb_w2_b <= dff_msb_w2_dout
    dff_msb_w2_scanout <= dff_msb_w2_scan_out
    dff_msb_w3_din <= cat(
      dcache_rdata_w3_m[63], dcache_rdata_w3_m[55], dcache_rdata_w3_m[47], dcache_rdata_w3_m[39],
      dcache_rdata_w3_m[31], dcache_rdata_w3_m[23], dcache_rdata_w3_m[15], dcache_rdata_w3_m[7]
    )
    dcache_rdata_msb_w3_b <= dff_msb_w3_dout
    dff_msb_w3_scanout <= dff_msb_w3_scan_out
    rdata_w0_b <= dff_rdata_w0_m_dout
    dff_rdata_w0_m_scanout <= dff_rdata_w0_m_scan_out
    rparity_w0_b <= dff_rparity_w0_m_dout
    dff_rparity_w0_m_scanout <= dff_rparity_w0_m_scan_out
    rdata_w1_b <= dff_rdata_w1_m_dout
    dff_rdata_w1_m_scanout <= dff_rdata_w1_m_scan_out
    rparity_w1_b <= dff_rparity_w1_m_dout
    dff_rparity_w1_m_scanout <= dff_rparity_w1_m_scan_out
    rdata_w2_b <= dff_rdata_w2_m_dout
    dff_rdata_w2_m_scanout <= dff_rdata_w2_m_scan_out
    rparity_w2_b <= dff_rparity_w2_m_dout
    dff_rparity_w2_m_scanout <= dff_rparity_w2_m_scan_out
    rdata_w3_b <= dff_rdata_w3_m_dout
    dff_rdata_w3_m_scanout <= dff_rdata_w3_m_scan_out
    rparity_w3_b <= dff_rparity_w3_m_dout
    dff_rparity_w3_m_scanout <= dff_rparity_w3_m_scan_out
    dcache_rd_sel_way_b <= mx_sel_way_dout
    mx_rdata_b_sel0 <= dcache_rd_sel_way_b[0]
    mx_rdata_b_sel1 <= dcache_rd_sel_way_b[1]
    mx_rdata_b_sel2 <= dcache_rd_sel_way_b[2]
    mx_rdata_b_sel3 <= dcache_rd_sel_way_b[3]
    dcache_rdata_b <= mx_rdata_b_dout
    mx_rparity_b_sel0 <= dcache_rd_sel_way_b[0]
    mx_rparity_b_sel1 <= dcache_rd_sel_way_b[1]
    mx_rparity_b_sel2 <= dcache_rd_sel_way_b[2]
    mx_rparity_b_sel3 <= dcache_rd_sel_way_b[3]
    dcache_rparity_b <= mx_rparity_b_dout
    w0_par0_din0 <= cat(dcache_rdata_w0_m[0], dcache_rdata_w0_m[3], dcache_rdata_w0_m[6], w0_p0_0)
    w0_par0_din1 <= cat(dcache_rdata_w0_m[1], dcache_rdata_w0_m[4], dcache_rdata_w0_m[7], w0_p0_1)
    w0_par0_din2 <= cat(dcache_rdata_w0_m[2], dcache_rdata_w0_m[5], rparity_w0_m[0], w0_p0_2)
    w0_p0_2 <= w0_par0_dout[1]
    w0_p0_1 <= w0_par0_dout[2]
    w0_p0_0 <= w0_par0_dout[3]
    w0_par1_din0 <= cat(dcache_rdata_w0_m[8], dcache_rdata_w0_m[11], dcache_rdata_w0_m[14], w0_p1_0)
    w0_par1_din1 <= cat(dcache_rdata_w0_m[9], dcache_rdata_w0_m[12], dcache_rdata_w0_m[15], w0_p1_1)
    w0_par1_din2 <= cat(dcache_rdata_w0_m[10], dcache_rdata_w0_m[13], rparity_w0_m[1], w0_p1_2)
    w0_p1_2 <= w0_par1_dout[1]
    w0_p1_1 <= w0_par1_dout[2]
    w0_p1_0 <= w0_par1_dout[3]
    w0_par2_din0 <= cat(dcache_rdata_w0_m[16], dcache_rdata_w0_m[19], dcache_rdata_w0_m[22], w0_p2_0)
    w0_par2_din1 <= cat(dcache_rdata_w0_m[17], dcache_rdata_w0_m[20], dcache_rdata_w0_m[23], w0_p2_1)
    w0_par2_din2 <= cat(dcache_rdata_w0_m[18], dcache_rdata_w0_m[21], rparity_w0_m[2], w0_p2_2)
    w0_p2_2 <= w0_par2_dout[1]
    w0_p2_1 <= w0_par2_dout[2]
    w0_p2_0 <= w0_par2_dout[3]
    w0_par3_din0 <= cat(dcache_rdata_w0_m[24], dcache_rdata_w0_m[27], dcache_rdata_w0_m[30], w0_p3_0)
    w0_par3_din1 <= cat(dcache_rdata_w0_m[25], dcache_rdata_w0_m[28], dcache_rdata_w0_m[31], w0_p3_1)
    w0_par3_din2 <= cat(dcache_rdata_w0_m[26], dcache_rdata_w0_m[29], rparity_w0_m[3], w0_p3_2)
    w0_p3_2 <= w0_par3_dout[1]
    w0_p3_1 <= w0_par3_dout[2]
    w0_p3_0 <= w0_par3_dout[3]
    w0_par4_din0 <= cat(dcache_rdata_w0_m[32], dcache_rdata_w0_m[35], dcache_rdata_w0_m[38], w0_p4_0)
    w0_par4_din1 <= cat(dcache_rdata_w0_m[33], dcache_rdata_w0_m[36], dcache_rdata_w0_m[39], w0_p4_1)
    w0_par4_din2 <= cat(dcache_rdata_w0_m[34], dcache_rdata_w0_m[37], rparity_w0_m[4], w0_p4_2)
    w0_p4_2 <= w0_par4_dout[1]
    w0_p4_1 <= w0_par4_dout[2]
    w0_p4_0 <= w0_par4_dout[3]
    w0_par5_din0 <= cat(dcache_rdata_w0_m[40], dcache_rdata_w0_m[43], dcache_rdata_w0_m[46], w0_p5_0)
    w0_par5_din1 <= cat(dcache_rdata_w0_m[41], dcache_rdata_w0_m[44], dcache_rdata_w0_m[47], w0_p5_1)
    w0_par5_din2 <= cat(dcache_rdata_w0_m[42], dcache_rdata_w0_m[45], rparity_w0_m[5], w0_p5_2)
    w0_p5_2 <= w0_par5_dout[1]
    w0_p5_1 <= w0_par5_dout[2]
    w0_p5_0 <= w0_par5_dout[3]
    w0_par6_din0 <= cat(dcache_rdata_w0_m[48], dcache_rdata_w0_m[51], dcache_rdata_w0_m[54], w0_p6_0)
    w0_par6_din1 <= cat(dcache_rdata_w0_m[49], dcache_rdata_w0_m[52], dcache_rdata_w0_m[55], w0_p6_1)
    w0_par6_din2 <= cat(dcache_rdata_w0_m[50], dcache_rdata_w0_m[53], rparity_w0_m[6], w0_p6_2)
    w0_p6_2 <= w0_par6_dout[1]
    w0_p6_1 <= w0_par6_dout[2]
    w0_p6_0 <= w0_par6_dout[3]
    w0_par7_din0 <= cat(dcache_rdata_w0_m[56], dcache_rdata_w0_m[59], dcache_rdata_w0_m[62], w0_p7_0)
    w0_par7_din1 <= cat(dcache_rdata_w0_m[57], dcache_rdata_w0_m[60], dcache_rdata_w0_m[63], w0_p7_1)
    w0_par7_din2 <= cat(dcache_rdata_w0_m[58], dcache_rdata_w0_m[61], rparity_w0_m[7], w0_p7_2)
    w0_p7_2 <= w0_par7_dout[1]
    w0_p7_1 <= w0_par7_dout[2]
    w0_p7_0 <= w0_par7_dout[3]
    w1_par0_din0 <= cat(dcache_rdata_w1_m[0], dcache_rdata_w1_m[3], dcache_rdata_w1_m[6], w1_p0_0)
    w1_par0_din1 <= cat(dcache_rdata_w1_m[1], dcache_rdata_w1_m[4], dcache_rdata_w1_m[7], w1_p0_1)
    w1_par0_din2 <= cat(dcache_rdata_w1_m[2], dcache_rdata_w1_m[5], rparity_w1_m[0], w1_p0_2)
    w1_p0_2 <= w1_par0_dout[1]
    w1_p0_1 <= w1_par0_dout[2]
    w1_p0_0 <= w1_par0_dout[3]
    w1_par1_din0 <= cat(dcache_rdata_w1_m[8], dcache_rdata_w1_m[11], dcache_rdata_w1_m[14], w1_p1_0)
    w1_par1_din1 <= cat(dcache_rdata_w1_m[9], dcache_rdata_w1_m[12], dcache_rdata_w1_m[15], w1_p1_1)
    w1_par1_din2 <= cat(dcache_rdata_w1_m[10], dcache_rdata_w1_m[13], rparity_w1_m[1], w1_p1_2)
    w1_p1_2 <= w1_par1_dout[1]
    w1_p1_1 <= w1_par1_dout[2]
    w1_p1_0 <= w1_par1_dout[3]
    w1_par2_din0 <= cat(dcache_rdata_w1_m[16], dcache_rdata_w1_m[19], dcache_rdata_w1_m[22], w1_p2_0)
    w1_par2_din1 <= cat(dcache_rdata_w1_m[17], dcache_rdata_w1_m[20], dcache_rdata_w1_m[23], w1_p2_1)
    w1_par2_din2 <= cat(dcache_rdata_w1_m[18], dcache_rdata_w1_m[21], rparity_w1_m[2], w1_p2_2)
    w1_p2_2 <= w1_par2_dout[1]
    w1_p2_1 <= w1_par2_dout[2]
    w1_p2_0 <= w1_par2_dout[3]
    w1_par3_din0 <= cat(dcache_rdata_w1_m[24], dcache_rdata_w1_m[27], dcache_rdata_w1_m[30], w1_p3_0)
    w1_par3_din1 <= cat(dcache_rdata_w1_m[25], dcache_rdata_w1_m[28], dcache_rdata_w1_m[31], w1_p3_1)
    w1_par3_din2 <= cat(dcache_rdata_w1_m[26], dcache_rdata_w1_m[29], rparity_w1_m[3], w1_p3_2)
    w1_p3_2 <= w1_par3_dout[1]
    w1_p3_1 <= w1_par3_dout[2]
    w1_p3_0 <= w1_par3_dout[3]
    w1_par4_din0 <= cat(dcache_rdata_w1_m[32], dcache_rdata_w1_m[35], dcache_rdata_w1_m[38], w1_p4_0)
    w1_par4_din1 <= cat(dcache_rdata_w1_m[33], dcache_rdata_w1_m[36], dcache_rdata_w1_m[39], w1_p4_1)
    w1_par4_din2 <= cat(dcache_rdata_w1_m[34], dcache_rdata_w1_m[37], rparity_w1_m[4], w1_p4_2)
    w1_p4_2 <= w1_par4_dout[1]
    w1_p4_1 <= w1_par4_dout[2]
    w1_p4_0 <= w1_par4_dout[3]
    w1_par5_din0 <= cat(dcache_rdata_w1_m[40], dcache_rdata_w1_m[43], dcache_rdata_w1_m[46], w1_p5_0)
    w1_par5_din1 <= cat(dcache_rdata_w1_m[41], dcache_rdata_w1_m[44], dcache_rdata_w1_m[47], w1_p5_1)
    w1_par5_din2 <= cat(dcache_rdata_w1_m[42], dcache_rdata_w1_m[45], rparity_w1_m[5], w1_p5_2)
    w1_p5_2 <= w1_par5_dout[1]
    w1_p5_1 <= w1_par5_dout[2]
    w1_p5_0 <= w1_par5_dout[3]
    w1_par6_din0 <= cat(dcache_rdata_w1_m[48], dcache_rdata_w1_m[51], dcache_rdata_w1_m[54], w1_p6_0)
    w1_par6_din1 <= cat(dcache_rdata_w1_m[49], dcache_rdata_w1_m[52], dcache_rdata_w1_m[55], w1_p6_1)
    w1_par6_din2 <= cat(dcache_rdata_w1_m[50], dcache_rdata_w1_m[53], rparity_w1_m[6], w1_p6_2)
    w1_p6_2 <= w1_par6_dout[1]
    w1_p6_1 <= w1_par6_dout[2]
    w1_p6_0 <= w1_par6_dout[3]
    w1_par7_din0 <= cat(dcache_rdata_w1_m[56], dcache_rdata_w1_m[59], dcache_rdata_w1_m[62], w1_p7_0)
    w1_par7_din1 <= cat(dcache_rdata_w1_m[57], dcache_rdata_w1_m[60], dcache_rdata_w1_m[63], w1_p7_1)
    w1_par7_din2 <= cat(dcache_rdata_w1_m[58], dcache_rdata_w1_m[61], rparity_w1_m[7], w1_p7_2)
    w1_p7_2 <= w1_par7_dout[1]
    w1_p7_1 <= w1_par7_dout[2]
    w1_p7_0 <= w1_par7_dout[3]
    w2_par0_din0 <= cat(dcache_rdata_w2_m[0], dcache_rdata_w2_m[3], dcache_rdata_w2_m[6], w2_p0_0)
    w2_par0_din1 <= cat(dcache_rdata_w2_m[1], dcache_rdata_w2_m[4], dcache_rdata_w2_m[7], w2_p0_1)
    w2_par0_din2 <= cat(dcache_rdata_w2_m[2], dcache_rdata_w2_m[5], rparity_w2_m[0], w2_p0_2)
    w2_p0_2 <= w2_par0_dout[1]
    w2_p0_1 <= w2_par0_dout[2]
    w2_p0_0 <= w2_par0_dout[3]
    w2_par1_din0 <= cat(dcache_rdata_w2_m[8], dcache_rdata_w2_m[11], dcache_rdata_w2_m[14], w2_p1_0)
    w2_par1_din1 <= cat(dcache_rdata_w2_m[9], dcache_rdata_w2_m[12], dcache_rdata_w2_m[15], w2_p1_1)
    w2_par1_din2 <= cat(dcache_rdata_w2_m[10], dcache_rdata_w2_m[13], rparity_w2_m[1], w2_p1_2)
    w2_p1_2 <= w2_par1_dout[1]
    w2_p1_1 <= w2_par1_dout[2]
    w2_p1_0 <= w2_par1_dout[3]
    w2_par2_din0 <= cat(dcache_rdata_w2_m[16], dcache_rdata_w2_m[19], dcache_rdata_w2_m[22], w2_p2_0)
    w2_par2_din1 <= cat(dcache_rdata_w2_m[17], dcache_rdata_w2_m[20], dcache_rdata_w2_m[23], w2_p2_1)
    w2_par2_din2 <= cat(dcache_rdata_w2_m[18], dcache_rdata_w2_m[21], rparity_w2_m[2], w2_p2_2)
    w2_p2_2 <= w2_par2_dout[1]
    w2_p2_1 <= w2_par2_dout[2]
    w2_p2_0 <= w2_par2_dout[3]
    w2_par3_din0 <= cat(dcache_rdata_w2_m[24], dcache_rdata_w2_m[27], dcache_rdata_w2_m[30], w2_p3_0)
    w2_par3_din1 <= cat(dcache_rdata_w2_m[25], dcache_rdata_w2_m[28], dcache_rdata_w2_m[31], w2_p3_1)
    w2_par3_din2 <= cat(dcache_rdata_w2_m[26], dcache_rdata_w2_m[29], rparity_w2_m[3], w2_p3_2)
    w2_p3_2 <= w2_par3_dout[1]
    w2_p3_1 <= w2_par3_dout[2]
    w2_p3_0 <= w2_par3_dout[3]
    w2_par4_din0 <= cat(dcache_rdata_w2_m[32], dcache_rdata_w2_m[35], dcache_rdata_w2_m[38], w2_p4_0)
    w2_par4_din1 <= cat(dcache_rdata_w2_m[33], dcache_rdata_w2_m[36], dcache_rdata_w2_m[39], w2_p4_1)
    w2_par4_din2 <= cat(dcache_rdata_w2_m[34], dcache_rdata_w2_m[37], rparity_w2_m[4], w2_p4_2)
    w2_p4_2 <= w2_par4_dout[1]
    w2_p4_1 <= w2_par4_dout[2]
    w2_p4_0 <= w2_par4_dout[3]
    w2_par5_din0 <= cat(dcache_rdata_w2_m[40], dcache_rdata_w2_m[43], dcache_rdata_w2_m[46], w2_p5_0)
    w2_par5_din1 <= cat(dcache_rdata_w2_m[41], dcache_rdata_w2_m[44], dcache_rdata_w2_m[47], w2_p5_1)
    w2_par5_din2 <= cat(dcache_rdata_w2_m[42], dcache_rdata_w2_m[45], rparity_w2_m[5], w2_p5_2)
    w2_p5_2 <= w2_par5_dout[1]
    w2_p5_1 <= w2_par5_dout[2]
    w2_p5_0 <= w2_par5_dout[3]
    w2_par6_din0 <= cat(dcache_rdata_w2_m[48], dcache_rdata_w2_m[51], dcache_rdata_w2_m[54], w2_p6_0)
    w2_par6_din1 <= cat(dcache_rdata_w2_m[49], dcache_rdata_w2_m[52], dcache_rdata_w2_m[55], w2_p6_1)
    w2_par6_din2 <= cat(dcache_rdata_w2_m[50], dcache_rdata_w2_m[53], rparity_w2_m[6], w2_p6_2)
    w2_p6_2 <= w2_par6_dout[1]
    w2_p6_1 <= w2_par6_dout[2]
    w2_p6_0 <= w2_par6_dout[3]
    w2_par7_din0 <= cat(dcache_rdata_w2_m[56], dcache_rdata_w2_m[59], dcache_rdata_w2_m[62], w2_p7_0)
    w2_par7_din1 <= cat(dcache_rdata_w2_m[57], dcache_rdata_w2_m[60], dcache_rdata_w2_m[63], w2_p7_1)
    w2_par7_din2 <= cat(dcache_rdata_w2_m[58], dcache_rdata_w2_m[61], rparity_w2_m[7], w2_p7_2)
    w2_p7_2 <= w2_par7_dout[1]
    w2_p7_1 <= w2_par7_dout[2]
    w2_p7_0 <= w2_par7_dout[3]
    w3_par0_din0 <= cat(dcache_rdata_w3_m[0], dcache_rdata_w3_m[3], dcache_rdata_w3_m[6], w3_p0_0)
    w3_par0_din1 <= cat(dcache_rdata_w3_m[1], dcache_rdata_w3_m[4], dcache_rdata_w3_m[7], w3_p0_1)
    w3_par0_din2 <= cat(dcache_rdata_w3_m[2], dcache_rdata_w3_m[5], rparity_w3_m[0], w3_p0_2)
    w3_p0_2 <= w3_par0_dout[1]
    w3_p0_1 <= w3_par0_dout[2]
    w3_p0_0 <= w3_par0_dout[3]
    w3_par1_din0 <= cat(dcache_rdata_w3_m[8], dcache_rdata_w3_m[11], dcache_rdata_w3_m[14], w3_p1_0)
    w3_par1_din1 <= cat(dcache_rdata_w3_m[9], dcache_rdata_w3_m[12], dcache_rdata_w3_m[15], w3_p1_1)
    w3_par1_din2 <= cat(dcache_rdata_w3_m[10], dcache_rdata_w3_m[13], rparity_w3_m[1], w3_p1_2)
    w3_p1_2 <= w3_par1_dout[1]
    w3_p1_1 <= w3_par1_dout[2]
    w3_p1_0 <= w3_par1_dout[3]
    w3_par2_din0 <= cat(dcache_rdata_w3_m[16], dcache_rdata_w3_m[19], dcache_rdata_w3_m[22], w3_p2_0)
    w3_par2_din1 <= cat(dcache_rdata_w3_m[17], dcache_rdata_w3_m[20], dcache_rdata_w3_m[23], w3_p2_1)
    w3_par2_din2 <= cat(dcache_rdata_w3_m[18], dcache_rdata_w3_m[21], rparity_w3_m[2], w3_p2_2)
    w3_p2_2 <= w3_par2_dout[1]
    w3_p2_1 <= w3_par2_dout[2]
    w3_p2_0 <= w3_par2_dout[3]
    w3_par3_din0 <= cat(dcache_rdata_w3_m[24], dcache_rdata_w3_m[27], dcache_rdata_w3_m[30], w3_p3_0)
    w3_par3_din1 <= cat(dcache_rdata_w3_m[25], dcache_rdata_w3_m[28], dcache_rdata_w3_m[31], w3_p3_1)
    w3_par3_din2 <= cat(dcache_rdata_w3_m[26], dcache_rdata_w3_m[29], rparity_w3_m[3], w3_p3_2)
    w3_p3_2 <= w3_par3_dout[1]
    w3_p3_1 <= w3_par3_dout[2]
    w3_p3_0 <= w3_par3_dout[3]
    w3_par4_din0 <= cat(dcache_rdata_w3_m[32], dcache_rdata_w3_m[35], dcache_rdata_w3_m[38], w3_p4_0)
    w3_par4_din1 <= cat(dcache_rdata_w3_m[33], dcache_rdata_w3_m[36], dcache_rdata_w3_m[39], w3_p4_1)
    w3_par4_din2 <= cat(dcache_rdata_w3_m[34], dcache_rdata_w3_m[37], rparity_w3_m[4], w3_p4_2)
    w3_p4_2 <= w3_par4_dout[1]
    w3_p4_1 <= w3_par4_dout[2]
    w3_p4_0 <= w3_par4_dout[3]
    w3_par5_din0 <= cat(dcache_rdata_w3_m[40], dcache_rdata_w3_m[43], dcache_rdata_w3_m[46], w3_p5_0)
    w3_par5_din1 <= cat(dcache_rdata_w3_m[41], dcache_rdata_w3_m[44], dcache_rdata_w3_m[47], w3_p5_1)
    w3_par5_din2 <= cat(dcache_rdata_w3_m[42], dcache_rdata_w3_m[45], rparity_w3_m[5], w3_p5_2)
    w3_p5_2 <= w3_par5_dout[1]
    w3_p5_1 <= w3_par5_dout[2]
    w3_p5_0 <= w3_par5_dout[3]
    w3_par6_din0 <= cat(dcache_rdata_w3_m[48], dcache_rdata_w3_m[51], dcache_rdata_w3_m[54], w3_p6_0)
    w3_par6_din1 <= cat(dcache_rdata_w3_m[49], dcache_rdata_w3_m[52], dcache_rdata_w3_m[55], w3_p6_1)
    w3_par6_din2 <= cat(dcache_rdata_w3_m[50], dcache_rdata_w3_m[53], rparity_w3_m[6], w3_p6_2)
    w3_p6_2 <= w3_par6_dout[1]
    w3_p6_1 <= w3_par6_dout[2]
    w3_p6_0 <= w3_par6_dout[3]
    w3_par7_din0 <= cat(dcache_rdata_w3_m[56], dcache_rdata_w3_m[59], dcache_rdata_w3_m[62], w3_p7_0)
    w3_par7_din1 <= cat(dcache_rdata_w3_m[57], dcache_rdata_w3_m[60], dcache_rdata_w3_m[63], w3_p7_1)
    w3_par7_din2 <= cat(dcache_rdata_w3_m[58], dcache_rdata_w3_m[61], rparity_w3_m[7], w3_p7_2)
    w3_p7_2 <= w3_par7_dout[1]
    w3_p7_1 <= w3_par7_dout[2]
    w3_p7_0 <= w3_par7_dout[3]
    w0_parity_b <= dff_byte_perr_w0_dout
    dff_byte_perr_w0_scanout <= dff_byte_perr_w0_scan_out
    w1_parity_b <= dff_byte_perr_w1_dout
    dff_byte_perr_w1_scanout <= dff_byte_perr_w1_scan_out
    w2_parity_b <= dff_byte_perr_w2_dout
    dff_byte_perr_w2_scanout <= dff_byte_perr_w2_scan_out
    w3_parity_b <= dff_byte_perr_w3_dout
    dff_byte_perr_w3_scanout <= dff_byte_perr_w3_scan_out
    parity_w0_din0 <= lit(1, width: 1)
    parity_w0_sel0 <= w0_parity_b[0]
    parity_w0_din1 <= lit(1, width: 1)
    parity_w0_sel1 <= w0_parity_b[1]
    parity_w0_din2 <= lit(1, width: 1)
    parity_w0_sel2 <= w0_parity_b[2]
    parity_w0_din3 <= lit(1, width: 1)
    parity_w0_sel3 <= w0_parity_b[3]
    parity_w0_din4 <= lit(1, width: 1)
    parity_w0_sel4 <= w0_parity_b[4]
    parity_w0_din5 <= lit(1, width: 1)
    parity_w0_sel5 <= w0_parity_b[5]
    parity_w0_din6 <= lit(1, width: 1)
    parity_w0_sel6 <= w0_parity_b[6]
    parity_w0_din7 <= lit(1, width: 1)
    parity_w0_sel7 <= w0_parity_b[7]
    parity_w1_din0 <= lit(1, width: 1)
    parity_w1_sel0 <= w1_parity_b[0]
    parity_w1_din1 <= lit(1, width: 1)
    parity_w1_sel1 <= w1_parity_b[1]
    parity_w1_din2 <= lit(1, width: 1)
    parity_w1_sel2 <= w1_parity_b[2]
    parity_w1_din3 <= lit(1, width: 1)
    parity_w1_sel3 <= w1_parity_b[3]
    parity_w1_din4 <= lit(1, width: 1)
    parity_w1_sel4 <= w1_parity_b[4]
    parity_w1_din5 <= lit(1, width: 1)
    parity_w1_sel5 <= w1_parity_b[5]
    parity_w1_din6 <= lit(1, width: 1)
    parity_w1_sel6 <= w1_parity_b[6]
    parity_w1_din7 <= lit(1, width: 1)
    parity_w1_sel7 <= w1_parity_b[7]
    parity_w2_din0 <= lit(1, width: 1)
    parity_w2_sel0 <= w2_parity_b[0]
    parity_w2_din1 <= lit(1, width: 1)
    parity_w2_sel1 <= w2_parity_b[1]
    parity_w2_din2 <= lit(1, width: 1)
    parity_w2_sel2 <= w2_parity_b[2]
    parity_w2_din3 <= lit(1, width: 1)
    parity_w2_sel3 <= w2_parity_b[3]
    parity_w2_din4 <= lit(1, width: 1)
    parity_w2_sel4 <= w2_parity_b[4]
    parity_w2_din5 <= lit(1, width: 1)
    parity_w2_sel5 <= w2_parity_b[5]
    parity_w2_din6 <= lit(1, width: 1)
    parity_w2_sel6 <= w2_parity_b[6]
    parity_w2_din7 <= lit(1, width: 1)
    parity_w2_sel7 <= w2_parity_b[7]
    parity_w3_din0 <= lit(1, width: 1)
    parity_w3_sel0 <= w3_parity_b[0]
    parity_w3_din1 <= lit(1, width: 1)
    parity_w3_sel1 <= w3_parity_b[1]
    parity_w3_din2 <= lit(1, width: 1)
    parity_w3_sel2 <= w3_parity_b[2]
    parity_w3_din3 <= lit(1, width: 1)
    parity_w3_sel3 <= w3_parity_b[3]
    parity_w3_din4 <= lit(1, width: 1)
    parity_w3_sel4 <= w3_parity_b[4]
    parity_w3_din5 <= lit(1, width: 1)
    parity_w3_sel5 <= w3_parity_b[5]
    parity_w3_din6 <= lit(1, width: 1)
    parity_w3_sel6 <= w3_parity_b[6]
    parity_w3_din7 <= lit(1, width: 1)
    parity_w3_sel7 <= w3_parity_b[7]
    dff_red_in_din <= cat(fuse_dca_repair_value, fuse_dca_repair_en, fuse_dca_rid, fuse_dca_wen, fuse_red_reset)
    fuse_red_reset_ff <= dff_red_in_dout[0]
    fuse_dca_wen_ff <= dff_red_in_dout[1]
    fuse_dca_rid_ff <= dff_red_in_dout[3..2]
    fuse_dca_repair_en_ff <= dff_red_in_dout[5..4]
    fuse_dca_repair_value_ff <= dff_red_in_dout[11..6]
    dff_red_in_scanout <= dff_red_in_scan_out
    dff_red_out_din <= cat(dca_fuse_repair_value_pre, dca_fuse_repair_en_pre)
    dca_fuse_repair_en <= dff_red_out_dout[1..0]
    dca_fuse_repair_value <= dff_red_out_dout[7..2]
    dff_red_out_scanout <= dff_red_out_scan_out
    dff_byte_perr_w0_scanin_0_0 <= lat_ctl_eb_scanout[5]
    dff_byte_perr_w0_scanin_1_1 <= dff_byte_perr_w1_scanout[1]
    dff_byte_perr_w0_scanin_2_2 <= dff_byte_perr_w0_scanout[1]
    dff_byte_perr_w0_scanin_3_3 <= dff_byte_perr_w1_scanout[3]
    dff_byte_perr_w0_scanin_4_4 <= dff_byte_perr_w1_scanout[4]
    dff_byte_perr_w0_scanin_5_5 <= dff_byte_perr_w0_scanout[6]
    dff_byte_perr_w0_scanin_6_6 <= dff_byte_perr_w1_scanout[6]
    dff_byte_perr_w0_scanin <= cat(
      scan_in, dff_byte_perr_w0_scanin_6_6, dff_byte_perr_w0_scanin_5_5, dff_byte_perr_w0_scanin_4_4,
      dff_byte_perr_w0_scanin_3_3, dff_byte_perr_w0_scanin_2_2, dff_byte_perr_w0_scanin_1_1,
      dff_byte_perr_w0_scanin_0_0
    )
    dff_byte_perr_w1_scanin_0_0 <= dff_byte_perr_w0_scanout[0]
    dff_byte_perr_w1_scanin_1_1 <= dff_byte_perr_w1_scanout[0]
    dff_byte_perr_w1_scanin_2_2 <= dff_byte_perr_w0_scanout[2]
    dff_byte_perr_w1_scanin_3_3 <= dff_byte_perr_w1_scanout[2]
    dff_byte_perr_w1_scanin_4_4 <= dff_byte_perr_w1_scanout[5]
    dff_byte_perr_w1_scanin_5_5 <= dff_byte_perr_w0_scanout[5]
    dff_byte_perr_w1_scanin_6_6 <= dff_byte_perr_w1_scanout[7]
    dff_byte_perr_w1_scanin_7_7 <= dff_byte_perr_w0_scanout[7]
    dff_byte_perr_w1_scanin <= cat(
      dff_byte_perr_w1_scanin_7_7, dff_byte_perr_w1_scanin_6_6, dff_byte_perr_w1_scanin_5_5,
      dff_byte_perr_w1_scanin_4_4, dff_byte_perr_w1_scanin_3_3, dff_byte_perr_w1_scanin_2_2,
      dff_byte_perr_w1_scanin_1_1, dff_byte_perr_w1_scanin_0_0
    )
    dff_wdata_m_scanin_0_0 <= dff_wdata_m_scanout[72]
    dff_wdata_m_scanin_1_1 <= dff_wdata_m_scanout[73]
    dff_wdata_m_scanin_2_2 <= dff_wdata_m_scanout[74]
    dff_wdata_m_scanin_3_3 <= dff_wdata_m_scanout[75]
    dff_wdata_m_scanin_4_4 <= dff_wdata_m_scanout[76]
    dff_wdata_m_scanin_5_5 <= dff_wdata_m_scanout[77]
    dff_wdata_m_scanin_6_6 <= dff_wdata_m_scanout[78]
    dff_wdata_m_scanin_7_7 <= dff_wdata_m_scanout[79]
    dff_wdata_m_scanin_8_8 <= dff_wdata_m_scanout[80]
    dff_wdata_m_scanin_9_9 <= dff_wdata_m_scanout[81]
    dff_wdata_m_scanin_10_10 <= dff_wdata_m_scanout[82]
    dff_wdata_m_scanin_11_11 <= dff_wdata_m_scanout[83]
    dff_wdata_m_scanin_12_12 <= dff_wdata_m_scanout[84]
    dff_wdata_m_scanin_13_13 <= dff_wdata_m_scanout[85]
    dff_wdata_m_scanin_14_14 <= dff_wdata_m_scanout[86]
    dff_wdata_m_scanin_15_15 <= dff_wdata_m_scanout[87]
    dff_wdata_m_scanin_16_16 <= dff_wdata_m_scanout[88]
    dff_wdata_m_scanin_17_17 <= dff_wdata_m_scanout[89]
    dff_wdata_m_scanin_18_18 <= dff_wdata_m_scanout[90]
    dff_wdata_m_scanin_19_19 <= dff_wdata_m_scanout[91]
    dff_wdata_m_scanin_20_20 <= dff_wdata_m_scanout[92]
    dff_wdata_m_scanin_21_21 <= dff_wdata_m_scanout[93]
    dff_wdata_m_scanin_22_22 <= dff_wdata_m_scanout[94]
    dff_wdata_m_scanin_23_23 <= dff_wdata_m_scanout[95]
    dff_wdata_m_scanin_24_24 <= dff_wdata_m_scanout[96]
    dff_wdata_m_scanin_25_25 <= dff_wdata_m_scanout[97]
    dff_wdata_m_scanin_26_26 <= dff_wdata_m_scanout[98]
    dff_wdata_m_scanin_27_27 <= dff_wdata_m_scanout[99]
    dff_wdata_m_scanin_28_28 <= dff_wdata_m_scanout[100]
    dff_wdata_m_scanin_29_29 <= dff_wdata_m_scanout[101]
    dff_wdata_m_scanin_30_30 <= dff_wdata_m_scanout[102]
    dff_wdata_m_scanin_31_31 <= dff_wdata_m_scanout[103]
    dff_wdata_m_scanin_32_32 <= dff_wdata_m_scanout[104]
    dff_wdata_m_scanin_33_33 <= dff_wdata_m_scanout[105]
    dff_wdata_m_scanin_34_34 <= dff_wdata_m_scanout[106]
    dff_wdata_m_scanin_35_35 <= dff_wdata_m_scanout[107]
    dff_wdata_m_scanin_36_36 <= dff_wdata_m_scanout[108]
    dff_wdata_m_scanin_37_37 <= dff_wdata_m_scanout[109]
    dff_wdata_m_scanin_38_38 <= dff_wdata_m_scanout[110]
    dff_wdata_m_scanin_39_39 <= dff_wdata_m_scanout[111]
    dff_wdata_m_scanin_40_40 <= dff_wdata_m_scanout[112]
    dff_wdata_m_scanin_41_41 <= dff_wdata_m_scanout[113]
    dff_wdata_m_scanin_42_42 <= dff_wdata_m_scanout[114]
    dff_wdata_m_scanin_43_43 <= dff_wdata_m_scanout[115]
    dff_wdata_m_scanin_44_44 <= dff_wdata_m_scanout[116]
    dff_wdata_m_scanin_45_45 <= dff_wdata_m_scanout[117]
    dff_wdata_m_scanin_46_46 <= dff_wdata_m_scanout[118]
    dff_wdata_m_scanin_47_47 <= dff_wdata_m_scanout[119]
    dff_wdata_m_scanin_48_48 <= dff_wdata_m_scanout[120]
    dff_wdata_m_scanin_49_49 <= dff_wdata_m_scanout[121]
    dff_wdata_m_scanin_50_50 <= dff_wdata_m_scanout[122]
    dff_wdata_m_scanin_51_51 <= dff_wdata_m_scanout[123]
    dff_wdata_m_scanin_52_52 <= dff_wdata_m_scanout[124]
    dff_wdata_m_scanin_53_53 <= dff_wdata_m_scanout[125]
    dff_wdata_m_scanin_54_54 <= dff_wdata_m_scanout[126]
    dff_wdata_m_scanin_55_55 <= dff_wdata_m_scanout[127]
    dff_wdata_m_scanin_56_56 <= dff_wdata_m_scanout[128]
    dff_wdata_m_scanin_57_57 <= dff_wdata_m_scanout[129]
    dff_wdata_m_scanin_58_58 <= dff_wdata_m_scanout[130]
    dff_wdata_m_scanin_59_59 <= dff_wdata_m_scanout[131]
    dff_wdata_m_scanin_60_60 <= dff_wdata_m_scanout[132]
    dff_wdata_m_scanin_61_61 <= dff_wdata_m_scanout[133]
    dff_wdata_m_scanin_62_62 <= dff_wdata_m_scanout[134]
    dff_wdata_m_scanin_63_63 <= dff_wdata_m_scanout[135]
    dff_wdata_m_scanin_64_64 <= dff_wdata_m_scanout[136]
    dff_wdata_m_scanin_65_65 <= dff_wdata_m_scanout[137]
    dff_wdata_m_scanin_66_66 <= dff_wdata_m_scanout[138]
    dff_wdata_m_scanin_67_67 <= dff_wdata_m_scanout[139]
    dff_wdata_m_scanin_68_68 <= dff_wdata_m_scanout[140]
    dff_wdata_m_scanin_69_69 <= dff_wdata_m_scanout[141]
    dff_wdata_m_scanin_70_70 <= dff_wdata_m_scanout[142]
    dff_wdata_m_scanin_71_71 <= dff_wdata_m_scanout[143]
    dff_wdata_m_scanin_72_72 <= dff_rparity_w0_m_scanout[1]
    dff_wdata_m_scanin_73_73 <= dff_rdata_w0_m_scanout[8]
    dff_wdata_m_scanin_74_74 <= dff_rdata_w0_m_scanout[9]
    dff_wdata_m_scanin_75_75 <= dff_rdata_w0_m_scanout[10]
    dff_wdata_m_scanin_76_76 <= dff_rdata_w0_m_scanout[11]
    dff_wdata_m_scanin_77_77 <= dff_rdata_w0_m_scanout[12]
    dff_wdata_m_scanin_78_78 <= dff_rdata_w0_m_scanout[13]
    dff_wdata_m_scanin_79_79 <= dff_rdata_w0_m_scanout[14]
    dff_wdata_m_scanin_80_80 <= dff_byte_perr_w0_scanout[3]
    dff_wdata_m_scanin_81_81 <= dff_rdata_w0_m_scanout[0]
    dff_wdata_m_scanin_82_82 <= dff_rdata_w0_m_scanout[1]
    dff_wdata_m_scanin_83_83 <= dff_rdata_w0_m_scanout[2]
    dff_wdata_m_scanin_84_84 <= dff_rdata_w0_m_scanout[3]
    dff_wdata_m_scanin_85_85 <= dff_rdata_w0_m_scanout[4]
    dff_wdata_m_scanin_86_86 <= dff_rdata_w0_m_scanout[5]
    dff_wdata_m_scanin_87_87 <= dff_rdata_w0_m_scanout[6]
    dff_wdata_m_scanin_88_88 <= dff_rdata_w0_m_scanout[7]
    dff_wdata_m_scanin_89_89 <= dff_rparity_w0_m_scanout[0]
    dff_wdata_m_scanin_90_90 <= dff_rparity_w0_m_scanout[3]
    dff_wdata_m_scanin_91_91 <= dff_rdata_w0_m_scanout[24]
    dff_wdata_m_scanin_92_92 <= dff_rdata_w0_m_scanout[25]
    dff_wdata_m_scanin_93_93 <= dff_rdata_w0_m_scanout[26]
    dff_wdata_m_scanin_94_94 <= dff_rdata_w0_m_scanout[27]
    dff_wdata_m_scanin_95_95 <= dff_rdata_w0_m_scanout[28]
    dff_wdata_m_scanin_96_96 <= dff_rdata_w0_m_scanout[29]
    dff_wdata_m_scanin_97_97 <= dff_rdata_w0_m_scanout[30]
    dff_wdata_m_scanin_98_98 <= dff_rdata_w0_m_scanout[15]
    dff_wdata_m_scanin_99_99 <= dff_rdata_w0_m_scanout[16]
    dff_wdata_m_scanin_100_100 <= dff_rdata_w0_m_scanout[17]
    dff_wdata_m_scanin_101_101 <= dff_rdata_w0_m_scanout[18]
    dff_wdata_m_scanin_102_102 <= dff_rdata_w0_m_scanout[19]
    dff_wdata_m_scanin_103_103 <= dff_rdata_w0_m_scanout[20]
    dff_wdata_m_scanin_104_104 <= dff_rdata_w0_m_scanout[21]
    dff_wdata_m_scanin_105_105 <= dff_rdata_w0_m_scanout[22]
    dff_wdata_m_scanin_106_106 <= dff_rdata_w0_m_scanout[23]
    dff_wdata_m_scanin_107_107 <= dff_rparity_w0_m_scanout[2]
    dff_wdata_m_scanin_108_108 <= dff_rdata_w0_m_scanout[40]
    dff_wdata_m_scanin_109_109 <= dff_rdata_w0_m_scanout[41]
    dff_wdata_m_scanin_110_110 <= dff_rdata_w0_m_scanout[42]
    dff_wdata_m_scanin_111_111 <= dff_rdata_w0_m_scanout[43]
    dff_wdata_m_scanin_112_112 <= dff_rdata_w0_m_scanout[44]
    dff_wdata_m_scanin_113_113 <= dff_rdata_w0_m_scanout[45]
    dff_wdata_m_scanin_114_114 <= dff_rdata_w0_m_scanout[46]
    dff_wdata_m_scanin_115_115 <= dff_rdata_w0_m_scanout[47]
    dff_wdata_m_scanin_116_116 <= dff_rparity_w0_m_scanout[5]
    dff_wdata_m_scanin_117_117 <= dff_rdata_w0_m_scanout[33]
    dff_wdata_m_scanin_118_118 <= dff_rdata_w0_m_scanout[34]
    dff_wdata_m_scanin_119_119 <= dff_rdata_w0_m_scanout[35]
    dff_wdata_m_scanin_120_120 <= dff_rdata_w0_m_scanout[36]
    dff_wdata_m_scanin_121_121 <= dff_rdata_w0_m_scanout[37]
    dff_wdata_m_scanin_122_122 <= dff_rdata_w0_m_scanout[38]
    dff_wdata_m_scanin_123_123 <= dff_rdata_w0_m_scanout[39]
    dff_wdata_m_scanin_124_124 <= dff_rparity_w0_m_scanout[4]
    dff_wdata_m_scanin_125_125 <= dff_rdata_w0_m_scanout[48]
    dff_wdata_m_scanin_126_126 <= dff_rdata_w0_m_scanout[56]
    dff_wdata_m_scanin_127_127 <= dff_rdata_w0_m_scanout[57]
    dff_wdata_m_scanin_128_128 <= dff_rdata_w0_m_scanout[58]
    dff_wdata_m_scanin_129_129 <= dff_rdata_w0_m_scanout[59]
    dff_wdata_m_scanin_130_130 <= dff_rdata_w0_m_scanout[60]
    dff_wdata_m_scanin_131_131 <= dff_rdata_w0_m_scanout[61]
    dff_wdata_m_scanin_132_132 <= dff_rdata_w0_m_scanout[62]
    dff_wdata_m_scanin_133_133 <= dff_rdata_w0_m_scanout[63]
    dff_wdata_m_scanin_134_134 <= dff_rparity_w0_m_scanout[7]
    dff_wdata_m_scanin_135_135 <= dff_rdata_w0_m_scanout[49]
    dff_wdata_m_scanin_136_136 <= dff_rdata_w0_m_scanout[50]
    dff_wdata_m_scanin_137_137 <= dff_rdata_w0_m_scanout[51]
    dff_wdata_m_scanin_138_138 <= dff_rdata_w0_m_scanout[52]
    dff_wdata_m_scanin_139_139 <= dff_rdata_w0_m_scanout[53]
    dff_wdata_m_scanin_140_140 <= dff_rdata_w0_m_scanout[54]
    dff_wdata_m_scanin_141_141 <= dff_rdata_w0_m_scanout[55]
    dff_wdata_m_scanin_142_142 <= dff_rparity_w0_m_scanout[6]
    dff_wdata_m_scanin_143_143 <= dff_byte_perr_w0_scanout[4]
    dff_wdata_m_scanin <= cat(
      dff_wdata_m_scanin_143_143, dff_wdata_m_scanin_142_142, dff_wdata_m_scanin_141_141,
      dff_wdata_m_scanin_140_140, dff_wdata_m_scanin_139_139, dff_wdata_m_scanin_138_138,
      dff_wdata_m_scanin_137_137, dff_wdata_m_scanin_136_136, dff_wdata_m_scanin_135_135,
      dff_wdata_m_scanin_134_134, dff_wdata_m_scanin_133_133, dff_wdata_m_scanin_132_132,
      dff_wdata_m_scanin_131_131, dff_wdata_m_scanin_130_130, dff_wdata_m_scanin_129_129,
      dff_wdata_m_scanin_128_128, dff_wdata_m_scanin_127_127, dff_wdata_m_scanin_126_126,
      dff_wdata_m_scanin_125_125, dff_wdata_m_scanin_124_124, dff_wdata_m_scanin_123_123,
      dff_wdata_m_scanin_122_122, dff_wdata_m_scanin_121_121, dff_wdata_m_scanin_120_120,
      dff_wdata_m_scanin_119_119, dff_wdata_m_scanin_118_118, dff_wdata_m_scanin_117_117,
      dff_wdata_m_scanin_116_116, dff_wdata_m_scanin_115_115, dff_wdata_m_scanin_114_114,
      dff_wdata_m_scanin_113_113, dff_wdata_m_scanin_112_112, dff_wdata_m_scanin_111_111,
      dff_wdata_m_scanin_110_110, dff_wdata_m_scanin_109_109, dff_wdata_m_scanin_108_108,
      dff_wdata_m_scanin_107_107, dff_wdata_m_scanin_106_106, dff_wdata_m_scanin_105_105,
      dff_wdata_m_scanin_104_104, dff_wdata_m_scanin_103_103, dff_wdata_m_scanin_102_102,
      dff_wdata_m_scanin_101_101, dff_wdata_m_scanin_100_100, dff_wdata_m_scanin_99_99,
      dff_wdata_m_scanin_98_98, dff_wdata_m_scanin_97_97, dff_wdata_m_scanin_96_96,
      dff_wdata_m_scanin_95_95, dff_wdata_m_scanin_94_94, dff_wdata_m_scanin_93_93,
      dff_wdata_m_scanin_92_92, dff_wdata_m_scanin_91_91, dff_wdata_m_scanin_90_90,
      dff_wdata_m_scanin_89_89, dff_wdata_m_scanin_88_88, dff_wdata_m_scanin_87_87,
      dff_wdata_m_scanin_86_86, dff_wdata_m_scanin_85_85, dff_wdata_m_scanin_84_84,
      dff_wdata_m_scanin_83_83, dff_wdata_m_scanin_82_82, dff_wdata_m_scanin_81_81,
      dff_wdata_m_scanin_80_80, dff_wdata_m_scanin_79_79, dff_wdata_m_scanin_78_78,
      dff_wdata_m_scanin_77_77, dff_wdata_m_scanin_76_76, dff_wdata_m_scanin_75_75,
      dff_wdata_m_scanin_74_74, dff_wdata_m_scanin_73_73, dff_wdata_m_scanin_72_72,
      dff_wdata_m_scanin_71_71, dff_wdata_m_scanin_70_70, dff_wdata_m_scanin_69_69,
      dff_wdata_m_scanin_68_68, dff_wdata_m_scanin_67_67, dff_wdata_m_scanin_66_66,
      dff_wdata_m_scanin_65_65, dff_wdata_m_scanin_64_64, dff_wdata_m_scanin_63_63,
      dff_wdata_m_scanin_62_62, dff_wdata_m_scanin_61_61, dff_wdata_m_scanin_60_60,
      dff_wdata_m_scanin_59_59, dff_wdata_m_scanin_58_58, dff_wdata_m_scanin_57_57,
      dff_wdata_m_scanin_56_56, dff_wdata_m_scanin_55_55, dff_wdata_m_scanin_54_54,
      dff_wdata_m_scanin_53_53, dff_wdata_m_scanin_52_52, dff_wdata_m_scanin_51_51,
      dff_wdata_m_scanin_50_50, dff_wdata_m_scanin_49_49, dff_wdata_m_scanin_48_48,
      dff_wdata_m_scanin_47_47, dff_wdata_m_scanin_46_46, dff_wdata_m_scanin_45_45,
      dff_wdata_m_scanin_44_44, dff_wdata_m_scanin_43_43, dff_wdata_m_scanin_42_42,
      dff_wdata_m_scanin_41_41, dff_wdata_m_scanin_40_40, dff_wdata_m_scanin_39_39,
      dff_wdata_m_scanin_38_38, dff_wdata_m_scanin_37_37, dff_wdata_m_scanin_36_36,
      dff_wdata_m_scanin_35_35, dff_wdata_m_scanin_34_34, dff_wdata_m_scanin_33_33,
      dff_wdata_m_scanin_32_32, dff_wdata_m_scanin_31_31, dff_wdata_m_scanin_30_30,
      dff_wdata_m_scanin_29_29, dff_wdata_m_scanin_28_28, dff_wdata_m_scanin_27_27,
      dff_wdata_m_scanin_26_26, dff_wdata_m_scanin_25_25, dff_wdata_m_scanin_24_24,
      dff_wdata_m_scanin_23_23, dff_wdata_m_scanin_22_22, dff_wdata_m_scanin_21_21,
      dff_wdata_m_scanin_20_20, dff_wdata_m_scanin_19_19, dff_wdata_m_scanin_18_18,
      dff_wdata_m_scanin_17_17, dff_wdata_m_scanin_16_16, dff_wdata_m_scanin_15_15,
      dff_wdata_m_scanin_14_14, dff_wdata_m_scanin_13_13, dff_wdata_m_scanin_12_12,
      dff_wdata_m_scanin_11_11, dff_wdata_m_scanin_10_10, dff_wdata_m_scanin_9_9,
      dff_wdata_m_scanin_8_8, dff_wdata_m_scanin_7_7, dff_wdata_m_scanin_6_6, dff_wdata_m_scanin_5_5,
      dff_wdata_m_scanin_4_4, dff_wdata_m_scanin_3_3, dff_wdata_m_scanin_2_2, dff_wdata_m_scanin_1_1,
      dff_wdata_m_scanin_0_0
    )
    dff_rparity_w3_m_scanin_0_0 <= dff_wdata_m_scanout[8]
    dff_rparity_w3_m_scanin_1_1 <= dff_wdata_m_scanout[17]
    dff_rparity_w3_m_scanin_2_2 <= dff_wdata_m_scanout[26]
    dff_rparity_w3_m_scanin_3_3 <= dff_wdata_m_scanout[35]
    dff_rparity_w3_m_scanin_4_4 <= dff_wdata_m_scanout[44]
    dff_rparity_w3_m_scanin_5_5 <= dff_wdata_m_scanout[53]
    dff_rparity_w3_m_scanin_6_6 <= dff_wdata_m_scanout[62]
    dff_rparity_w3_m_scanin_7_7 <= dff_wdata_m_scanout[71]
    dff_rparity_w3_m_scanin <= cat(
      dff_rparity_w3_m_scanin_7_7, dff_rparity_w3_m_scanin_6_6, dff_rparity_w3_m_scanin_5_5,
      dff_rparity_w3_m_scanin_4_4, dff_rparity_w3_m_scanin_3_3, dff_rparity_w3_m_scanin_2_2,
      dff_rparity_w3_m_scanin_1_1, dff_rparity_w3_m_scanin_0_0
    )
    dff_rparity_w2_m_scanin_0_0 <= dff_rparity_w3_m_scanout[0]
    dff_rparity_w2_m_scanin_1_1 <= dff_rparity_w3_m_scanout[1]
    dff_rparity_w2_m_scanin_2_2 <= dff_rparity_w3_m_scanout[2]
    dff_rparity_w2_m_scanin_3_3 <= dff_rparity_w3_m_scanout[3]
    dff_rparity_w2_m_scanin_4_4 <= dff_rparity_w3_m_scanout[4]
    dff_rparity_w2_m_scanin_5_5 <= dff_rparity_w3_m_scanout[5]
    dff_rparity_w2_m_scanin_6_6 <= dff_rparity_w3_m_scanout[6]
    dff_rparity_w2_m_scanin_7_7 <= dff_rparity_w3_m_scanout[7]
    dff_rparity_w2_m_scanin <= cat(
      dff_rparity_w2_m_scanin_7_7, dff_rparity_w2_m_scanin_6_6, dff_rparity_w2_m_scanin_5_5,
      dff_rparity_w2_m_scanin_4_4, dff_rparity_w2_m_scanin_3_3, dff_rparity_w2_m_scanin_2_2,
      dff_rparity_w2_m_scanin_1_1, dff_rparity_w2_m_scanin_0_0
    )
    dff_rparity_w1_m_scanin_0_0 <= dff_rparity_w2_m_scanout[0]
    dff_rparity_w1_m_scanin_1_1 <= dff_rparity_w2_m_scanout[1]
    dff_rparity_w1_m_scanin_2_2 <= dff_rparity_w2_m_scanout[2]
    dff_rparity_w1_m_scanin_3_3 <= dff_rparity_w2_m_scanout[3]
    dff_rparity_w1_m_scanin_4_4 <= dff_rparity_w2_m_scanout[4]
    dff_rparity_w1_m_scanin_5_5 <= dff_rparity_w2_m_scanout[5]
    dff_rparity_w1_m_scanin_6_6 <= dff_rparity_w2_m_scanout[6]
    dff_rparity_w1_m_scanin_7_7 <= dff_rparity_w2_m_scanout[7]
    dff_rparity_w1_m_scanin <= cat(
      dff_rparity_w1_m_scanin_7_7, dff_rparity_w1_m_scanin_6_6, dff_rparity_w1_m_scanin_5_5,
      dff_rparity_w1_m_scanin_4_4, dff_rparity_w1_m_scanin_3_3, dff_rparity_w1_m_scanin_2_2,
      dff_rparity_w1_m_scanin_1_1, dff_rparity_w1_m_scanin_0_0
    )
    dff_rparity_w0_m_scanin_0_0 <= dff_rparity_w1_m_scanout[0]
    dff_rparity_w0_m_scanin_1_1 <= dff_rparity_w1_m_scanout[1]
    dff_rparity_w0_m_scanin_2_2 <= dff_rparity_w1_m_scanout[2]
    dff_rparity_w0_m_scanin_3_3 <= dff_rparity_w1_m_scanout[3]
    dff_rparity_w0_m_scanin_4_4 <= dff_rparity_w1_m_scanout[4]
    dff_rparity_w0_m_scanin_5_5 <= dff_rparity_w1_m_scanout[5]
    dff_rparity_w0_m_scanin_6_6 <= dff_rparity_w1_m_scanout[6]
    dff_rparity_w0_m_scanin_7_7 <= dff_rparity_w1_m_scanout[7]
    dff_rparity_w0_m_scanin <= cat(
      dff_rparity_w0_m_scanin_7_7, dff_rparity_w0_m_scanin_6_6, dff_rparity_w0_m_scanin_5_5,
      dff_rparity_w0_m_scanin_4_4, dff_rparity_w0_m_scanin_3_3, dff_rparity_w0_m_scanin_2_2,
      dff_rparity_w0_m_scanin_1_1, dff_rparity_w0_m_scanin_0_0
    )
    dff_rdata_w3_m_scanin_0_0 <= dff_wdata_m_scanout[0]
    dff_rdata_w3_m_scanin_1_1 <= dff_wdata_m_scanout[1]
    dff_rdata_w3_m_scanin_2_2 <= dff_wdata_m_scanout[2]
    dff_rdata_w3_m_scanin_3_3 <= dff_wdata_m_scanout[3]
    dff_rdata_w3_m_scanin_4_4 <= dff_wdata_m_scanout[4]
    dff_rdata_w3_m_scanin_5_5 <= dff_wdata_m_scanout[5]
    dff_rdata_w3_m_scanin_6_6 <= dff_wdata_m_scanout[6]
    dff_rdata_w3_m_scanin_7_7 <= dff_wdata_m_scanout[7]
    dff_rdata_w3_m_scanin_8_8 <= dff_wdata_m_scanout[9]
    dff_rdata_w3_m_scanin_9_9 <= dff_wdata_m_scanout[10]
    dff_rdata_w3_m_scanin_10_10 <= dff_wdata_m_scanout[11]
    dff_rdata_w3_m_scanin_11_11 <= dff_wdata_m_scanout[12]
    dff_rdata_w3_m_scanin_12_12 <= dff_wdata_m_scanout[13]
    dff_rdata_w3_m_scanin_13_13 <= dff_wdata_m_scanout[14]
    dff_rdata_w3_m_scanin_14_14 <= dff_wdata_m_scanout[15]
    dff_rdata_w3_m_scanin_15_15 <= dff_wdata_m_scanout[16]
    dff_rdata_w3_m_scanin_16_16 <= dff_wdata_m_scanout[18]
    dff_rdata_w3_m_scanin_17_17 <= dff_wdata_m_scanout[19]
    dff_rdata_w3_m_scanin_18_18 <= dff_wdata_m_scanout[20]
    dff_rdata_w3_m_scanin_19_19 <= dff_wdata_m_scanout[21]
    dff_rdata_w3_m_scanin_20_20 <= dff_wdata_m_scanout[22]
    dff_rdata_w3_m_scanin_21_21 <= dff_wdata_m_scanout[23]
    dff_rdata_w3_m_scanin_22_22 <= dff_wdata_m_scanout[24]
    dff_rdata_w3_m_scanin_23_23 <= dff_wdata_m_scanout[25]
    dff_rdata_w3_m_scanin_24_24 <= dff_wdata_m_scanout[27]
    dff_rdata_w3_m_scanin_25_25 <= dff_wdata_m_scanout[28]
    dff_rdata_w3_m_scanin_26_26 <= dff_wdata_m_scanout[29]
    dff_rdata_w3_m_scanin_27_27 <= dff_wdata_m_scanout[30]
    dff_rdata_w3_m_scanin_28_28 <= dff_wdata_m_scanout[31]
    dff_rdata_w3_m_scanin_29_29 <= dff_wdata_m_scanout[32]
    dff_rdata_w3_m_scanin_30_30 <= dff_wdata_m_scanout[33]
    dff_rdata_w3_m_scanin_31_31 <= dff_wdata_m_scanout[34]
    dff_rdata_w3_m_scanin_32_32 <= dff_wdata_m_scanout[36]
    dff_rdata_w3_m_scanin_33_33 <= dff_wdata_m_scanout[37]
    dff_rdata_w3_m_scanin_34_34 <= dff_wdata_m_scanout[38]
    dff_rdata_w3_m_scanin_35_35 <= dff_wdata_m_scanout[39]
    dff_rdata_w3_m_scanin_36_36 <= dff_wdata_m_scanout[40]
    dff_rdata_w3_m_scanin_37_37 <= dff_wdata_m_scanout[41]
    dff_rdata_w3_m_scanin_38_38 <= dff_wdata_m_scanout[42]
    dff_rdata_w3_m_scanin_39_39 <= dff_wdata_m_scanout[43]
    dff_rdata_w3_m_scanin_40_40 <= dff_wdata_m_scanout[45]
    dff_rdata_w3_m_scanin_41_41 <= dff_wdata_m_scanout[46]
    dff_rdata_w3_m_scanin_42_42 <= dff_wdata_m_scanout[47]
    dff_rdata_w3_m_scanin_43_43 <= dff_wdata_m_scanout[48]
    dff_rdata_w3_m_scanin_44_44 <= dff_wdata_m_scanout[49]
    dff_rdata_w3_m_scanin_45_45 <= dff_wdata_m_scanout[50]
    dff_rdata_w3_m_scanin_46_46 <= dff_wdata_m_scanout[51]
    dff_rdata_w3_m_scanin_47_47 <= dff_wdata_m_scanout[52]
    dff_rdata_w3_m_scanin_48_48 <= dff_wdata_m_scanout[54]
    dff_rdata_w3_m_scanin_49_49 <= dff_wdata_m_scanout[55]
    dff_rdata_w3_m_scanin_50_50 <= dff_wdata_m_scanout[56]
    dff_rdata_w3_m_scanin_51_51 <= dff_wdata_m_scanout[57]
    dff_rdata_w3_m_scanin_52_52 <= dff_wdata_m_scanout[58]
    dff_rdata_w3_m_scanin_53_53 <= dff_wdata_m_scanout[59]
    dff_rdata_w3_m_scanin_54_54 <= dff_wdata_m_scanout[60]
    dff_rdata_w3_m_scanin_55_55 <= dff_wdata_m_scanout[61]
    dff_rdata_w3_m_scanin_56_56 <= dff_wdata_m_scanout[63]
    dff_rdata_w3_m_scanin_57_57 <= dff_wdata_m_scanout[64]
    dff_rdata_w3_m_scanin_58_58 <= dff_wdata_m_scanout[65]
    dff_rdata_w3_m_scanin_59_59 <= dff_wdata_m_scanout[66]
    dff_rdata_w3_m_scanin_60_60 <= dff_wdata_m_scanout[67]
    dff_rdata_w3_m_scanin_61_61 <= dff_wdata_m_scanout[68]
    dff_rdata_w3_m_scanin_62_62 <= dff_wdata_m_scanout[69]
    dff_rdata_w3_m_scanin_63_63 <= dff_wdata_m_scanout[70]
    dff_rdata_w3_m_scanin <= cat(
      dff_rdata_w3_m_scanin_63_63, dff_rdata_w3_m_scanin_62_62, dff_rdata_w3_m_scanin_61_61,
      dff_rdata_w3_m_scanin_60_60, dff_rdata_w3_m_scanin_59_59, dff_rdata_w3_m_scanin_58_58,
      dff_rdata_w3_m_scanin_57_57, dff_rdata_w3_m_scanin_56_56, dff_rdata_w3_m_scanin_55_55,
      dff_rdata_w3_m_scanin_54_54, dff_rdata_w3_m_scanin_53_53, dff_rdata_w3_m_scanin_52_52,
      dff_rdata_w3_m_scanin_51_51, dff_rdata_w3_m_scanin_50_50, dff_rdata_w3_m_scanin_49_49,
      dff_rdata_w3_m_scanin_48_48, dff_rdata_w3_m_scanin_47_47, dff_rdata_w3_m_scanin_46_46,
      dff_rdata_w3_m_scanin_45_45, dff_rdata_w3_m_scanin_44_44, dff_rdata_w3_m_scanin_43_43,
      dff_rdata_w3_m_scanin_42_42, dff_rdata_w3_m_scanin_41_41, dff_rdata_w3_m_scanin_40_40,
      dff_rdata_w3_m_scanin_39_39, dff_rdata_w3_m_scanin_38_38, dff_rdata_w3_m_scanin_37_37,
      dff_rdata_w3_m_scanin_36_36, dff_rdata_w3_m_scanin_35_35, dff_rdata_w3_m_scanin_34_34,
      dff_rdata_w3_m_scanin_33_33, dff_rdata_w3_m_scanin_32_32, dff_rdata_w3_m_scanin_31_31,
      dff_rdata_w3_m_scanin_30_30, dff_rdata_w3_m_scanin_29_29, dff_rdata_w3_m_scanin_28_28,
      dff_rdata_w3_m_scanin_27_27, dff_rdata_w3_m_scanin_26_26, dff_rdata_w3_m_scanin_25_25,
      dff_rdata_w3_m_scanin_24_24, dff_rdata_w3_m_scanin_23_23, dff_rdata_w3_m_scanin_22_22,
      dff_rdata_w3_m_scanin_21_21, dff_rdata_w3_m_scanin_20_20, dff_rdata_w3_m_scanin_19_19,
      dff_rdata_w3_m_scanin_18_18, dff_rdata_w3_m_scanin_17_17, dff_rdata_w3_m_scanin_16_16,
      dff_rdata_w3_m_scanin_15_15, dff_rdata_w3_m_scanin_14_14, dff_rdata_w3_m_scanin_13_13,
      dff_rdata_w3_m_scanin_12_12, dff_rdata_w3_m_scanin_11_11, dff_rdata_w3_m_scanin_10_10,
      dff_rdata_w3_m_scanin_9_9, dff_rdata_w3_m_scanin_8_8, dff_rdata_w3_m_scanin_7_7,
      dff_rdata_w3_m_scanin_6_6, dff_rdata_w3_m_scanin_5_5, dff_rdata_w3_m_scanin_4_4,
      dff_rdata_w3_m_scanin_3_3, dff_rdata_w3_m_scanin_2_2, dff_rdata_w3_m_scanin_1_1,
      dff_rdata_w3_m_scanin_0_0
    )
    dff_rdata_w2_m_scanin_0_0 <= dff_rdata_w3_m_scanout[0]
    dff_rdata_w2_m_scanin_1_1 <= dff_rdata_w3_m_scanout[1]
    dff_rdata_w2_m_scanin_2_2 <= dff_rdata_w3_m_scanout[2]
    dff_rdata_w2_m_scanin_3_3 <= dff_rdata_w3_m_scanout[3]
    dff_rdata_w2_m_scanin_4_4 <= dff_rdata_w3_m_scanout[4]
    dff_rdata_w2_m_scanin_5_5 <= dff_rdata_w3_m_scanout[5]
    dff_rdata_w2_m_scanin_6_6 <= dff_rdata_w3_m_scanout[6]
    dff_rdata_w2_m_scanin_7_7 <= dff_rdata_w3_m_scanout[7]
    dff_rdata_w2_m_scanin_8_8 <= dff_rdata_w3_m_scanout[8]
    dff_rdata_w2_m_scanin_9_9 <= dff_rdata_w3_m_scanout[9]
    dff_rdata_w2_m_scanin_10_10 <= dff_rdata_w3_m_scanout[10]
    dff_rdata_w2_m_scanin_11_11 <= dff_rdata_w3_m_scanout[11]
    dff_rdata_w2_m_scanin_12_12 <= dff_rdata_w3_m_scanout[12]
    dff_rdata_w2_m_scanin_13_13 <= dff_rdata_w3_m_scanout[13]
    dff_rdata_w2_m_scanin_14_14 <= dff_rdata_w3_m_scanout[14]
    dff_rdata_w2_m_scanin_15_15 <= dff_rdata_w3_m_scanout[15]
    dff_rdata_w2_m_scanin_16_16 <= dff_rdata_w3_m_scanout[16]
    dff_rdata_w2_m_scanin_17_17 <= dff_rdata_w3_m_scanout[17]
    dff_rdata_w2_m_scanin_18_18 <= dff_rdata_w3_m_scanout[18]
    dff_rdata_w2_m_scanin_19_19 <= dff_rdata_w3_m_scanout[19]
    dff_rdata_w2_m_scanin_20_20 <= dff_rdata_w3_m_scanout[20]
    dff_rdata_w2_m_scanin_21_21 <= dff_rdata_w3_m_scanout[21]
    dff_rdata_w2_m_scanin_22_22 <= dff_rdata_w3_m_scanout[22]
    dff_rdata_w2_m_scanin_23_23 <= dff_rdata_w3_m_scanout[23]
    dff_rdata_w2_m_scanin_24_24 <= dff_rdata_w3_m_scanout[24]
    dff_rdata_w2_m_scanin_25_25 <= dff_rdata_w3_m_scanout[25]
    dff_rdata_w2_m_scanin_26_26 <= dff_rdata_w3_m_scanout[26]
    dff_rdata_w2_m_scanin_27_27 <= dff_rdata_w3_m_scanout[27]
    dff_rdata_w2_m_scanin_28_28 <= dff_rdata_w3_m_scanout[28]
    dff_rdata_w2_m_scanin_29_29 <= dff_rdata_w3_m_scanout[29]
    dff_rdata_w2_m_scanin_30_30 <= dff_rdata_w3_m_scanout[30]
    dff_rdata_w2_m_scanin_31_31 <= dff_rdata_w3_m_scanout[31]
    dff_rdata_w2_m_scanin_32_32 <= dff_rdata_w3_m_scanout[32]
    dff_rdata_w2_m_scanin_33_33 <= dff_rdata_w3_m_scanout[33]
    dff_rdata_w2_m_scanin_34_34 <= dff_rdata_w3_m_scanout[34]
    dff_rdata_w2_m_scanin_35_35 <= dff_rdata_w3_m_scanout[35]
    dff_rdata_w2_m_scanin_36_36 <= dff_rdata_w3_m_scanout[36]
    dff_rdata_w2_m_scanin_37_37 <= dff_rdata_w3_m_scanout[37]
    dff_rdata_w2_m_scanin_38_38 <= dff_rdata_w3_m_scanout[38]
    dff_rdata_w2_m_scanin_39_39 <= dff_rdata_w3_m_scanout[39]
    dff_rdata_w2_m_scanin_40_40 <= dff_rdata_w3_m_scanout[40]
    dff_rdata_w2_m_scanin_41_41 <= dff_rdata_w3_m_scanout[41]
    dff_rdata_w2_m_scanin_42_42 <= dff_rdata_w3_m_scanout[42]
    dff_rdata_w2_m_scanin_43_43 <= dff_rdata_w3_m_scanout[43]
    dff_rdata_w2_m_scanin_44_44 <= dff_rdata_w3_m_scanout[44]
    dff_rdata_w2_m_scanin_45_45 <= dff_rdata_w3_m_scanout[45]
    dff_rdata_w2_m_scanin_46_46 <= dff_rdata_w3_m_scanout[46]
    dff_rdata_w2_m_scanin_47_47 <= dff_rdata_w3_m_scanout[47]
    dff_rdata_w2_m_scanin_48_48 <= dff_rdata_w3_m_scanout[48]
    dff_rdata_w2_m_scanin_49_49 <= dff_rdata_w3_m_scanout[49]
    dff_rdata_w2_m_scanin_50_50 <= dff_rdata_w3_m_scanout[50]
    dff_rdata_w2_m_scanin_51_51 <= dff_rdata_w3_m_scanout[51]
    dff_rdata_w2_m_scanin_52_52 <= dff_rdata_w3_m_scanout[52]
    dff_rdata_w2_m_scanin_53_53 <= dff_rdata_w3_m_scanout[53]
    dff_rdata_w2_m_scanin_54_54 <= dff_rdata_w3_m_scanout[54]
    dff_rdata_w2_m_scanin_55_55 <= dff_rdata_w3_m_scanout[55]
    dff_rdata_w2_m_scanin_56_56 <= dff_rdata_w3_m_scanout[56]
    dff_rdata_w2_m_scanin_57_57 <= dff_rdata_w3_m_scanout[57]
    dff_rdata_w2_m_scanin_58_58 <= dff_rdata_w3_m_scanout[58]
    dff_rdata_w2_m_scanin_59_59 <= dff_rdata_w3_m_scanout[59]
    dff_rdata_w2_m_scanin_60_60 <= dff_rdata_w3_m_scanout[60]
    dff_rdata_w2_m_scanin_61_61 <= dff_rdata_w3_m_scanout[61]
    dff_rdata_w2_m_scanin_62_62 <= dff_rdata_w3_m_scanout[62]
    dff_rdata_w2_m_scanin_63_63 <= dff_rdata_w3_m_scanout[63]
    dff_rdata_w2_m_scanin <= cat(
      dff_rdata_w2_m_scanin_63_63, dff_rdata_w2_m_scanin_62_62, dff_rdata_w2_m_scanin_61_61,
      dff_rdata_w2_m_scanin_60_60, dff_rdata_w2_m_scanin_59_59, dff_rdata_w2_m_scanin_58_58,
      dff_rdata_w2_m_scanin_57_57, dff_rdata_w2_m_scanin_56_56, dff_rdata_w2_m_scanin_55_55,
      dff_rdata_w2_m_scanin_54_54, dff_rdata_w2_m_scanin_53_53, dff_rdata_w2_m_scanin_52_52,
      dff_rdata_w2_m_scanin_51_51, dff_rdata_w2_m_scanin_50_50, dff_rdata_w2_m_scanin_49_49,
      dff_rdata_w2_m_scanin_48_48, dff_rdata_w2_m_scanin_47_47, dff_rdata_w2_m_scanin_46_46,
      dff_rdata_w2_m_scanin_45_45, dff_rdata_w2_m_scanin_44_44, dff_rdata_w2_m_scanin_43_43,
      dff_rdata_w2_m_scanin_42_42, dff_rdata_w2_m_scanin_41_41, dff_rdata_w2_m_scanin_40_40,
      dff_rdata_w2_m_scanin_39_39, dff_rdata_w2_m_scanin_38_38, dff_rdata_w2_m_scanin_37_37,
      dff_rdata_w2_m_scanin_36_36, dff_rdata_w2_m_scanin_35_35, dff_rdata_w2_m_scanin_34_34,
      dff_rdata_w2_m_scanin_33_33, dff_rdata_w2_m_scanin_32_32, dff_rdata_w2_m_scanin_31_31,
      dff_rdata_w2_m_scanin_30_30, dff_rdata_w2_m_scanin_29_29, dff_rdata_w2_m_scanin_28_28,
      dff_rdata_w2_m_scanin_27_27, dff_rdata_w2_m_scanin_26_26, dff_rdata_w2_m_scanin_25_25,
      dff_rdata_w2_m_scanin_24_24, dff_rdata_w2_m_scanin_23_23, dff_rdata_w2_m_scanin_22_22,
      dff_rdata_w2_m_scanin_21_21, dff_rdata_w2_m_scanin_20_20, dff_rdata_w2_m_scanin_19_19,
      dff_rdata_w2_m_scanin_18_18, dff_rdata_w2_m_scanin_17_17, dff_rdata_w2_m_scanin_16_16,
      dff_rdata_w2_m_scanin_15_15, dff_rdata_w2_m_scanin_14_14, dff_rdata_w2_m_scanin_13_13,
      dff_rdata_w2_m_scanin_12_12, dff_rdata_w2_m_scanin_11_11, dff_rdata_w2_m_scanin_10_10,
      dff_rdata_w2_m_scanin_9_9, dff_rdata_w2_m_scanin_8_8, dff_rdata_w2_m_scanin_7_7,
      dff_rdata_w2_m_scanin_6_6, dff_rdata_w2_m_scanin_5_5, dff_rdata_w2_m_scanin_4_4,
      dff_rdata_w2_m_scanin_3_3, dff_rdata_w2_m_scanin_2_2, dff_rdata_w2_m_scanin_1_1,
      dff_rdata_w2_m_scanin_0_0
    )
    dff_rdata_w1_m_scanin_0_0 <= dff_rdata_w2_m_scanout[0]
    dff_rdata_w1_m_scanin_1_1 <= dff_rdata_w2_m_scanout[1]
    dff_rdata_w1_m_scanin_2_2 <= dff_rdata_w2_m_scanout[2]
    dff_rdata_w1_m_scanin_3_3 <= dff_rdata_w2_m_scanout[3]
    dff_rdata_w1_m_scanin_4_4 <= dff_rdata_w2_m_scanout[4]
    dff_rdata_w1_m_scanin_5_5 <= dff_rdata_w2_m_scanout[5]
    dff_rdata_w1_m_scanin_6_6 <= dff_rdata_w2_m_scanout[6]
    dff_rdata_w1_m_scanin_7_7 <= dff_rdata_w2_m_scanout[7]
    dff_rdata_w1_m_scanin_8_8 <= dff_rdata_w2_m_scanout[8]
    dff_rdata_w1_m_scanin_9_9 <= dff_rdata_w2_m_scanout[9]
    dff_rdata_w1_m_scanin_10_10 <= dff_rdata_w2_m_scanout[10]
    dff_rdata_w1_m_scanin_11_11 <= dff_rdata_w2_m_scanout[11]
    dff_rdata_w1_m_scanin_12_12 <= dff_rdata_w2_m_scanout[12]
    dff_rdata_w1_m_scanin_13_13 <= dff_rdata_w2_m_scanout[13]
    dff_rdata_w1_m_scanin_14_14 <= dff_rdata_w2_m_scanout[14]
    dff_rdata_w1_m_scanin_15_15 <= dff_rdata_w2_m_scanout[15]
    dff_rdata_w1_m_scanin_16_16 <= dff_rdata_w2_m_scanout[16]
    dff_rdata_w1_m_scanin_17_17 <= dff_rdata_w2_m_scanout[17]
    dff_rdata_w1_m_scanin_18_18 <= dff_rdata_w2_m_scanout[18]
    dff_rdata_w1_m_scanin_19_19 <= dff_rdata_w2_m_scanout[19]
    dff_rdata_w1_m_scanin_20_20 <= dff_rdata_w2_m_scanout[20]
    dff_rdata_w1_m_scanin_21_21 <= dff_rdata_w2_m_scanout[21]
    dff_rdata_w1_m_scanin_22_22 <= dff_rdata_w2_m_scanout[22]
    dff_rdata_w1_m_scanin_23_23 <= dff_rdata_w2_m_scanout[23]
    dff_rdata_w1_m_scanin_24_24 <= dff_rdata_w2_m_scanout[24]
    dff_rdata_w1_m_scanin_25_25 <= dff_rdata_w2_m_scanout[25]
    dff_rdata_w1_m_scanin_26_26 <= dff_rdata_w2_m_scanout[26]
    dff_rdata_w1_m_scanin_27_27 <= dff_rdata_w2_m_scanout[27]
    dff_rdata_w1_m_scanin_28_28 <= dff_rdata_w2_m_scanout[28]
    dff_rdata_w1_m_scanin_29_29 <= dff_rdata_w2_m_scanout[29]
    dff_rdata_w1_m_scanin_30_30 <= dff_rdata_w2_m_scanout[30]
    dff_rdata_w1_m_scanin_31_31 <= dff_rdata_w2_m_scanout[31]
    dff_rdata_w1_m_scanin_32_32 <= dff_rdata_w2_m_scanout[32]
    dff_rdata_w1_m_scanin_33_33 <= dff_rdata_w2_m_scanout[33]
    dff_rdata_w1_m_scanin_34_34 <= dff_rdata_w2_m_scanout[34]
    dff_rdata_w1_m_scanin_35_35 <= dff_rdata_w2_m_scanout[35]
    dff_rdata_w1_m_scanin_36_36 <= dff_rdata_w2_m_scanout[36]
    dff_rdata_w1_m_scanin_37_37 <= dff_rdata_w2_m_scanout[37]
    dff_rdata_w1_m_scanin_38_38 <= dff_rdata_w2_m_scanout[38]
    dff_rdata_w1_m_scanin_39_39 <= dff_rdata_w2_m_scanout[39]
    dff_rdata_w1_m_scanin_40_40 <= dff_rdata_w2_m_scanout[40]
    dff_rdata_w1_m_scanin_41_41 <= dff_rdata_w2_m_scanout[41]
    dff_rdata_w1_m_scanin_42_42 <= dff_rdata_w2_m_scanout[42]
    dff_rdata_w1_m_scanin_43_43 <= dff_rdata_w2_m_scanout[43]
    dff_rdata_w1_m_scanin_44_44 <= dff_rdata_w2_m_scanout[44]
    dff_rdata_w1_m_scanin_45_45 <= dff_rdata_w2_m_scanout[45]
    dff_rdata_w1_m_scanin_46_46 <= dff_rdata_w2_m_scanout[46]
    dff_rdata_w1_m_scanin_47_47 <= dff_rdata_w2_m_scanout[47]
    dff_rdata_w1_m_scanin_48_48 <= dff_rdata_w2_m_scanout[48]
    dff_rdata_w1_m_scanin_49_49 <= dff_rdata_w2_m_scanout[49]
    dff_rdata_w1_m_scanin_50_50 <= dff_rdata_w2_m_scanout[50]
    dff_rdata_w1_m_scanin_51_51 <= dff_rdata_w2_m_scanout[51]
    dff_rdata_w1_m_scanin_52_52 <= dff_rdata_w2_m_scanout[52]
    dff_rdata_w1_m_scanin_53_53 <= dff_rdata_w2_m_scanout[53]
    dff_rdata_w1_m_scanin_54_54 <= dff_rdata_w2_m_scanout[54]
    dff_rdata_w1_m_scanin_55_55 <= dff_rdata_w2_m_scanout[55]
    dff_rdata_w1_m_scanin_56_56 <= dff_rdata_w2_m_scanout[56]
    dff_rdata_w1_m_scanin_57_57 <= dff_rdata_w2_m_scanout[57]
    dff_rdata_w1_m_scanin_58_58 <= dff_rdata_w2_m_scanout[58]
    dff_rdata_w1_m_scanin_59_59 <= dff_rdata_w2_m_scanout[59]
    dff_rdata_w1_m_scanin_60_60 <= dff_rdata_w2_m_scanout[60]
    dff_rdata_w1_m_scanin_61_61 <= dff_rdata_w2_m_scanout[61]
    dff_rdata_w1_m_scanin_62_62 <= dff_rdata_w2_m_scanout[62]
    dff_rdata_w1_m_scanin_63_63 <= dff_rdata_w2_m_scanout[63]
    dff_rdata_w1_m_scanin <= cat(
      dff_rdata_w1_m_scanin_63_63, dff_rdata_w1_m_scanin_62_62, dff_rdata_w1_m_scanin_61_61,
      dff_rdata_w1_m_scanin_60_60, dff_rdata_w1_m_scanin_59_59, dff_rdata_w1_m_scanin_58_58,
      dff_rdata_w1_m_scanin_57_57, dff_rdata_w1_m_scanin_56_56, dff_rdata_w1_m_scanin_55_55,
      dff_rdata_w1_m_scanin_54_54, dff_rdata_w1_m_scanin_53_53, dff_rdata_w1_m_scanin_52_52,
      dff_rdata_w1_m_scanin_51_51, dff_rdata_w1_m_scanin_50_50, dff_rdata_w1_m_scanin_49_49,
      dff_rdata_w1_m_scanin_48_48, dff_rdata_w1_m_scanin_47_47, dff_rdata_w1_m_scanin_46_46,
      dff_rdata_w1_m_scanin_45_45, dff_rdata_w1_m_scanin_44_44, dff_rdata_w1_m_scanin_43_43,
      dff_rdata_w1_m_scanin_42_42, dff_rdata_w1_m_scanin_41_41, dff_rdata_w1_m_scanin_40_40,
      dff_rdata_w1_m_scanin_39_39, dff_rdata_w1_m_scanin_38_38, dff_rdata_w1_m_scanin_37_37,
      dff_rdata_w1_m_scanin_36_36, dff_rdata_w1_m_scanin_35_35, dff_rdata_w1_m_scanin_34_34,
      dff_rdata_w1_m_scanin_33_33, dff_rdata_w1_m_scanin_32_32, dff_rdata_w1_m_scanin_31_31,
      dff_rdata_w1_m_scanin_30_30, dff_rdata_w1_m_scanin_29_29, dff_rdata_w1_m_scanin_28_28,
      dff_rdata_w1_m_scanin_27_27, dff_rdata_w1_m_scanin_26_26, dff_rdata_w1_m_scanin_25_25,
      dff_rdata_w1_m_scanin_24_24, dff_rdata_w1_m_scanin_23_23, dff_rdata_w1_m_scanin_22_22,
      dff_rdata_w1_m_scanin_21_21, dff_rdata_w1_m_scanin_20_20, dff_rdata_w1_m_scanin_19_19,
      dff_rdata_w1_m_scanin_18_18, dff_rdata_w1_m_scanin_17_17, dff_rdata_w1_m_scanin_16_16,
      dff_rdata_w1_m_scanin_15_15, dff_rdata_w1_m_scanin_14_14, dff_rdata_w1_m_scanin_13_13,
      dff_rdata_w1_m_scanin_12_12, dff_rdata_w1_m_scanin_11_11, dff_rdata_w1_m_scanin_10_10,
      dff_rdata_w1_m_scanin_9_9, dff_rdata_w1_m_scanin_8_8, dff_rdata_w1_m_scanin_7_7,
      dff_rdata_w1_m_scanin_6_6, dff_rdata_w1_m_scanin_5_5, dff_rdata_w1_m_scanin_4_4,
      dff_rdata_w1_m_scanin_3_3, dff_rdata_w1_m_scanin_2_2, dff_rdata_w1_m_scanin_1_1,
      dff_rdata_w1_m_scanin_0_0
    )
    dff_rdata_w0_m_scanin_0_0 <= dff_rdata_w1_m_scanout[0]
    dff_rdata_w0_m_scanin_1_1 <= dff_rdata_w1_m_scanout[1]
    dff_rdata_w0_m_scanin_2_2 <= dff_rdata_w1_m_scanout[2]
    dff_rdata_w0_m_scanin_3_3 <= dff_rdata_w1_m_scanout[3]
    dff_rdata_w0_m_scanin_4_4 <= dff_rdata_w1_m_scanout[4]
    dff_rdata_w0_m_scanin_5_5 <= dff_rdata_w1_m_scanout[5]
    dff_rdata_w0_m_scanin_6_6 <= dff_rdata_w1_m_scanout[6]
    dff_rdata_w0_m_scanin_7_7 <= dff_rdata_w1_m_scanout[7]
    dff_rdata_w0_m_scanin_8_8 <= dff_rdata_w1_m_scanout[8]
    dff_rdata_w0_m_scanin_9_9 <= dff_rdata_w1_m_scanout[9]
    dff_rdata_w0_m_scanin_10_10 <= dff_rdata_w1_m_scanout[10]
    dff_rdata_w0_m_scanin_11_11 <= dff_rdata_w1_m_scanout[11]
    dff_rdata_w0_m_scanin_12_12 <= dff_rdata_w1_m_scanout[12]
    dff_rdata_w0_m_scanin_13_13 <= dff_rdata_w1_m_scanout[13]
    dff_rdata_w0_m_scanin_14_14 <= dff_rdata_w1_m_scanout[14]
    dff_rdata_w0_m_scanin_15_15 <= dff_rdata_w1_m_scanout[15]
    dff_rdata_w0_m_scanin_16_16 <= dff_rdata_w1_m_scanout[16]
    dff_rdata_w0_m_scanin_17_17 <= dff_rdata_w1_m_scanout[17]
    dff_rdata_w0_m_scanin_18_18 <= dff_rdata_w1_m_scanout[18]
    dff_rdata_w0_m_scanin_19_19 <= dff_rdata_w1_m_scanout[19]
    dff_rdata_w0_m_scanin_20_20 <= dff_rdata_w1_m_scanout[20]
    dff_rdata_w0_m_scanin_21_21 <= dff_rdata_w1_m_scanout[21]
    dff_rdata_w0_m_scanin_22_22 <= dff_rdata_w1_m_scanout[22]
    dff_rdata_w0_m_scanin_23_23 <= dff_rdata_w1_m_scanout[23]
    dff_rdata_w0_m_scanin_24_24 <= dff_rdata_w1_m_scanout[24]
    dff_rdata_w0_m_scanin_25_25 <= dff_rdata_w1_m_scanout[25]
    dff_rdata_w0_m_scanin_26_26 <= dff_rdata_w1_m_scanout[26]
    dff_rdata_w0_m_scanin_27_27 <= dff_rdata_w1_m_scanout[27]
    dff_rdata_w0_m_scanin_28_28 <= dff_rdata_w1_m_scanout[28]
    dff_rdata_w0_m_scanin_29_29 <= dff_rdata_w1_m_scanout[29]
    dff_rdata_w0_m_scanin_30_30 <= dff_rdata_w1_m_scanout[30]
    dff_rdata_w0_m_scanin_31_31 <= dff_rdata_w1_m_scanout[31]
    dff_rdata_w0_m_scanin_32_32 <= dff_rdata_w1_m_scanout[32]
    dff_rdata_w0_m_scanin_33_33 <= dff_rdata_w1_m_scanout[33]
    dff_rdata_w0_m_scanin_34_34 <= dff_rdata_w1_m_scanout[34]
    dff_rdata_w0_m_scanin_35_35 <= dff_rdata_w1_m_scanout[35]
    dff_rdata_w0_m_scanin_36_36 <= dff_rdata_w1_m_scanout[36]
    dff_rdata_w0_m_scanin_37_37 <= dff_rdata_w1_m_scanout[37]
    dff_rdata_w0_m_scanin_38_38 <= dff_rdata_w1_m_scanout[38]
    dff_rdata_w0_m_scanin_39_39 <= dff_rdata_w1_m_scanout[39]
    dff_rdata_w0_m_scanin_40_40 <= dff_rdata_w1_m_scanout[40]
    dff_rdata_w0_m_scanin_41_41 <= dff_rdata_w1_m_scanout[41]
    dff_rdata_w0_m_scanin_42_42 <= dff_rdata_w1_m_scanout[42]
    dff_rdata_w0_m_scanin_43_43 <= dff_rdata_w1_m_scanout[43]
    dff_rdata_w0_m_scanin_44_44 <= dff_rdata_w1_m_scanout[44]
    dff_rdata_w0_m_scanin_45_45 <= dff_rdata_w1_m_scanout[45]
    dff_rdata_w0_m_scanin_46_46 <= dff_rdata_w1_m_scanout[46]
    dff_rdata_w0_m_scanin_47_47 <= dff_rdata_w1_m_scanout[47]
    dff_rdata_w0_m_scanin_48_48 <= dff_rdata_w1_m_scanout[48]
    dff_rdata_w0_m_scanin_49_49 <= dff_rdata_w1_m_scanout[49]
    dff_rdata_w0_m_scanin_50_50 <= dff_rdata_w1_m_scanout[50]
    dff_rdata_w0_m_scanin_51_51 <= dff_rdata_w1_m_scanout[51]
    dff_rdata_w0_m_scanin_52_52 <= dff_rdata_w1_m_scanout[52]
    dff_rdata_w0_m_scanin_53_53 <= dff_rdata_w1_m_scanout[53]
    dff_rdata_w0_m_scanin_54_54 <= dff_rdata_w1_m_scanout[54]
    dff_rdata_w0_m_scanin_55_55 <= dff_rdata_w1_m_scanout[55]
    dff_rdata_w0_m_scanin_56_56 <= dff_rdata_w1_m_scanout[56]
    dff_rdata_w0_m_scanin_57_57 <= dff_rdata_w1_m_scanout[57]
    dff_rdata_w0_m_scanin_58_58 <= dff_rdata_w1_m_scanout[58]
    dff_rdata_w0_m_scanin_59_59 <= dff_rdata_w1_m_scanout[59]
    dff_rdata_w0_m_scanin_60_60 <= dff_rdata_w1_m_scanout[60]
    dff_rdata_w0_m_scanin_61_61 <= dff_rdata_w1_m_scanout[61]
    dff_rdata_w0_m_scanin_62_62 <= dff_rdata_w1_m_scanout[62]
    dff_rdata_w0_m_scanin_63_63 <= dff_rdata_w1_m_scanout[63]
    dff_rdata_w0_m_scanin <= cat(
      dff_rdata_w0_m_scanin_63_63, dff_rdata_w0_m_scanin_62_62, dff_rdata_w0_m_scanin_61_61,
      dff_rdata_w0_m_scanin_60_60, dff_rdata_w0_m_scanin_59_59, dff_rdata_w0_m_scanin_58_58,
      dff_rdata_w0_m_scanin_57_57, dff_rdata_w0_m_scanin_56_56, dff_rdata_w0_m_scanin_55_55,
      dff_rdata_w0_m_scanin_54_54, dff_rdata_w0_m_scanin_53_53, dff_rdata_w0_m_scanin_52_52,
      dff_rdata_w0_m_scanin_51_51, dff_rdata_w0_m_scanin_50_50, dff_rdata_w0_m_scanin_49_49,
      dff_rdata_w0_m_scanin_48_48, dff_rdata_w0_m_scanin_47_47, dff_rdata_w0_m_scanin_46_46,
      dff_rdata_w0_m_scanin_45_45, dff_rdata_w0_m_scanin_44_44, dff_rdata_w0_m_scanin_43_43,
      dff_rdata_w0_m_scanin_42_42, dff_rdata_w0_m_scanin_41_41, dff_rdata_w0_m_scanin_40_40,
      dff_rdata_w0_m_scanin_39_39, dff_rdata_w0_m_scanin_38_38, dff_rdata_w0_m_scanin_37_37,
      dff_rdata_w0_m_scanin_36_36, dff_rdata_w0_m_scanin_35_35, dff_rdata_w0_m_scanin_34_34,
      dff_rdata_w0_m_scanin_33_33, dff_rdata_w0_m_scanin_32_32, dff_rdata_w0_m_scanin_31_31,
      dff_rdata_w0_m_scanin_30_30, dff_rdata_w0_m_scanin_29_29, dff_rdata_w0_m_scanin_28_28,
      dff_rdata_w0_m_scanin_27_27, dff_rdata_w0_m_scanin_26_26, dff_rdata_w0_m_scanin_25_25,
      dff_rdata_w0_m_scanin_24_24, dff_rdata_w0_m_scanin_23_23, dff_rdata_w0_m_scanin_22_22,
      dff_rdata_w0_m_scanin_21_21, dff_rdata_w0_m_scanin_20_20, dff_rdata_w0_m_scanin_19_19,
      dff_rdata_w0_m_scanin_18_18, dff_rdata_w0_m_scanin_17_17, dff_rdata_w0_m_scanin_16_16,
      dff_rdata_w0_m_scanin_15_15, dff_rdata_w0_m_scanin_14_14, dff_rdata_w0_m_scanin_13_13,
      dff_rdata_w0_m_scanin_12_12, dff_rdata_w0_m_scanin_11_11, dff_rdata_w0_m_scanin_10_10,
      dff_rdata_w0_m_scanin_9_9, dff_rdata_w0_m_scanin_8_8, dff_rdata_w0_m_scanin_7_7,
      dff_rdata_w0_m_scanin_6_6, dff_rdata_w0_m_scanin_5_5, dff_rdata_w0_m_scanin_4_4,
      dff_rdata_w0_m_scanin_3_3, dff_rdata_w0_m_scanin_2_2, dff_rdata_w0_m_scanin_1_1,
      dff_rdata_w0_m_scanin_0_0
    )
    dff_ctl_m_1_scanin_0_0 <= dff_ctl_m_1_scanout[8]
    dff_ctl_m_1_scanin_1_1 <= dff_ctl_m_1_scanout[9]
    dff_ctl_m_1_scanin_2_2 <= dff_ctl_m_1_scanout[10]
    dff_ctl_m_1_scanin_3_3 <= dff_ctl_m_1_scanout[11]
    dff_ctl_m_1_scanin_4_4 <= dff_ctl_m_1_scanout[12]
    dff_ctl_m_1_scanin_5_5 <= dff_ctl_m_1_scanout[13]
    dff_ctl_m_1_scanin_6_6 <= dff_ctl_m_1_scanout[14]
    dff_ctl_m_1_scanin_7_7 <= dff_ctl_m_1_scanout[15]
    dff_ctl_m_1_scanin_8_8 <= dff_rdata_w0_m_scanout[31]
    dff_ctl_m_1_scanin_9_9 <= dff_ctl_m_1_scanout[0]
    dff_ctl_m_1_scanin_10_10 <= dff_ctl_m_1_scanout[1]
    dff_ctl_m_1_scanin_11_11 <= dff_ctl_m_1_scanout[2]
    dff_ctl_m_1_scanin_12_12 <= dff_ctl_m_1_scanout[5]
    dff_ctl_m_1_scanin_13_13 <= dff_ctl_m_1_scanout[6]
    dff_ctl_m_1_scanin_14_14 <= dff_ctl_m_1_scanout[7]
    dff_ctl_m_1_scanin_15_15 <= dff_rdata_w0_m_scanout[32]
    dff_ctl_m_1_scanin <= cat(
      dff_ctl_m_1_scanin_15_15, dff_ctl_m_1_scanin_14_14, dff_ctl_m_1_scanin_13_13,
      dff_ctl_m_1_scanin_12_12, dff_ctl_m_1_scanin_11_11, dff_ctl_m_1_scanin_10_10,
      dff_ctl_m_1_scanin_9_9, dff_ctl_m_1_scanin_8_8, dff_ctl_m_1_scanin_7_7, dff_ctl_m_1_scanin_6_6,
      dff_ctl_m_1_scanin_5_5, dff_ctl_m_1_scanin_4_4, dff_ctl_m_1_scanin_3_3, dff_ctl_m_1_scanin_2_2,
      dff_ctl_m_1_scanin_1_1, dff_ctl_m_1_scanin_0_0
    )
    dff_byte_perr_w2_scanin_0_0 <= dff_ctl_m_1_scanout[3]
    dff_byte_perr_w2_scanin_1_1 <= dff_byte_perr_w3_scanout[1]
    dff_byte_perr_w2_scanin_2_2 <= dff_byte_perr_w2_scanout[1]
    dff_byte_perr_w2_scanin_3_3 <= dff_byte_perr_w3_scanout[3]
    dff_byte_perr_w2_scanin_4_4 <= dff_byte_perr_w3_scanout[4]
    dff_byte_perr_w2_scanin_5_5 <= dff_byte_perr_w2_scanout[6]
    dff_byte_perr_w2_scanin_6_6 <= dff_byte_perr_w3_scanout[6]
    dff_byte_perr_w2_scanin_7_7 <= dff_ctl_m_1_scanout[4]
    dff_byte_perr_w2_scanin <= cat(
      dff_byte_perr_w2_scanin_7_7, dff_byte_perr_w2_scanin_6_6, dff_byte_perr_w2_scanin_5_5,
      dff_byte_perr_w2_scanin_4_4, dff_byte_perr_w2_scanin_3_3, dff_byte_perr_w2_scanin_2_2,
      dff_byte_perr_w2_scanin_1_1, dff_byte_perr_w2_scanin_0_0
    )
    dff_byte_perr_w3_scanin_0_0 <= dff_byte_perr_w2_scanout[0]
    dff_byte_perr_w3_scanin_1_1 <= dff_byte_perr_w3_scanout[0]
    dff_byte_perr_w3_scanin_2_2 <= dff_byte_perr_w2_scanout[2]
    dff_byte_perr_w3_scanin_3_3 <= dff_byte_perr_w3_scanout[2]
    dff_byte_perr_w3_scanin_4_4 <= dff_byte_perr_w3_scanout[5]
    dff_byte_perr_w3_scanin_5_5 <= dff_byte_perr_w2_scanout[5]
    dff_byte_perr_w3_scanin_6_6 <= dff_byte_perr_w3_scanout[7]
    dff_byte_perr_w3_scanin_7_7 <= dff_byte_perr_w2_scanout[7]
    dff_byte_perr_w3_scanin <= cat(
      dff_byte_perr_w3_scanin_7_7, dff_byte_perr_w3_scanin_6_6, dff_byte_perr_w3_scanin_5_5,
      dff_byte_perr_w3_scanin_4_4, dff_byte_perr_w3_scanin_3_3, dff_byte_perr_w3_scanin_2_2,
      dff_byte_perr_w3_scanin_1_1, dff_byte_perr_w3_scanin_0_0
    )
    dff_ctl_m_0_scanin_0_0 <= dff_byte_perr_w2_scanout[4]
    dff_ctl_m_0_scanin_1_1 <= lat_ctl_eb_scanout[4]
    dff_ctl_m_0_scanin_2_2 <= dff_ctl_m_0_scanout[1]
    dff_ctl_m_0_scanin <= cat(dff_ctl_m_0_scanin_2_2, dff_ctl_m_0_scanin_1_1, dff_ctl_m_0_scanin_0_0)
    dff_ctl_b_scanin_0_0 <= dff_ctl_b_scanout[4]
    dff_ctl_b_scanin_1_1 <= dff_ctl_b_scanout[0]
    dff_ctl_b_scanin_2_2 <= dff_ctl_b_scanout[1]
    dff_ctl_b_scanin_3_3 <= dff_ctl_b_scanout[2]
    dff_ctl_b_scanin_4_4 <= dff_ctl_m_0_scanout[0]
    dff_ctl_b_scanin <= cat(
      dff_ctl_b_scanin_4_4, dff_ctl_b_scanin_3_3, dff_ctl_b_scanin_2_2, dff_ctl_b_scanin_1_1,
      dff_ctl_b_scanin_0_0
    )
    lat_ctl_eb_scanin_0_0 <= lat_ctl_eb_scanout[1]
    lat_ctl_eb_scanin_1_1 <= lat_ctl_eb_scanout[6]
    lat_ctl_eb_scanin_2_2 <= lat_ctl_eb_scanout[0]
    lat_ctl_eb_scanin_3_3 <= lat_ctl_eb_scanout[2]
    lat_ctl_eb_scanin_4_4 <= lat_addr_scanout[2]
    lat_ctl_eb_scanin_5_5 <= dff_ctl_m_0_scanout[2]
    lat_ctl_eb_scanin_6_6 <= dff_ctl_b_scanout[3]
    lat_ctl_eb_scanin <= cat(
      lat_ctl_eb_scanin_6_6, lat_ctl_eb_scanin_5_5, lat_ctl_eb_scanin_4_4, lat_ctl_eb_scanin_3_3,
      lat_ctl_eb_scanin_2_2, lat_ctl_eb_scanin_1_1, lat_ctl_eb_scanin_0_0
    )
    lat_addr_scanin_0_0 <= lat_addr_scanout[1]
    lat_addr_scanin_1_1 <= lat_ctl_eb_scanout[3]
    lat_addr_scanin_2_2 <= lat_addr_scanout[3]
    lat_addr_scanin_3_3 <= lat_addr_scanout[4]
    lat_addr_scanin_4_4 <= lat_addr_scanout[5]
    lat_addr_scanin_5_5 <= lat_addr_scanout[6]
    lat_addr_scanin_6_6 <= lat_addr_scanout[7]
    lat_addr_scanin_7_7 <= lat_addr_scanout[0]
    lat_addr_scanin <= cat(
      lat_addr_scanin_7_7, lat_addr_scanin_6_6, lat_addr_scanin_5_5, lat_addr_scanin_4_4,
      lat_addr_scanin_3_3, lat_addr_scanin_2_2, lat_addr_scanin_1_1, lat_addr_scanin_0_0
    )
    dff_msb_w3_scanin_0_0 <= dff_msb_w0_scanout[4]
    dff_msb_w3_scanin_1_1 <= dff_msb_w0_scanout[0]
    dff_msb_w3_scanin_2_2 <= dff_msb_w0_scanout[1]
    dff_msb_w3_scanin_3_3 <= dff_msb_w0_scanout[2]
    dff_msb_w3_scanin_4_4 <= dff_msb_w0_scanout[5]
    dff_msb_w3_scanin_5_5 <= dff_msb_w0_scanout[6]
    dff_msb_w3_scanin_6_6 <= dff_msb_w0_scanout[7]
    dff_msb_w3_scanin_7_7 <= dff_byte_perr_w2_scanout[3]
    dff_msb_w3_scanin <= cat(
      dff_msb_w3_scanin_7_7, dff_msb_w3_scanin_6_6, dff_msb_w3_scanin_5_5, dff_msb_w3_scanin_4_4,
      dff_msb_w3_scanin_3_3, dff_msb_w3_scanin_2_2, dff_msb_w3_scanin_1_1, dff_msb_w3_scanin_0_0
    )
    dff_msb_w2_scanin_0_0 <= dff_msb_w3_scanout[0]
    dff_msb_w2_scanin_1_1 <= dff_msb_w3_scanout[1]
    dff_msb_w2_scanin_2_2 <= dff_msb_w3_scanout[2]
    dff_msb_w2_scanin_3_3 <= dff_msb_w3_scanout[3]
    dff_msb_w2_scanin_4_4 <= dff_msb_w3_scanout[4]
    dff_msb_w2_scanin_5_5 <= dff_msb_w3_scanout[5]
    dff_msb_w2_scanin_6_6 <= dff_msb_w3_scanout[6]
    dff_msb_w2_scanin_7_7 <= dff_msb_w3_scanout[7]
    dff_msb_w2_scanin <= cat(
      dff_msb_w2_scanin_7_7, dff_msb_w2_scanin_6_6, dff_msb_w2_scanin_5_5, dff_msb_w2_scanin_4_4,
      dff_msb_w2_scanin_3_3, dff_msb_w2_scanin_2_2, dff_msb_w2_scanin_1_1, dff_msb_w2_scanin_0_0
    )
    dff_msb_w1_scanin_0_0 <= dff_msb_w2_scanout[0]
    dff_msb_w1_scanin_1_1 <= dff_msb_w2_scanout[1]
    dff_msb_w1_scanin_2_2 <= dff_msb_w2_scanout[2]
    dff_msb_w1_scanin_3_3 <= dff_msb_w2_scanout[3]
    dff_msb_w1_scanin_4_4 <= dff_msb_w2_scanout[4]
    dff_msb_w1_scanin_5_5 <= dff_msb_w2_scanout[5]
    dff_msb_w1_scanin_6_6 <= dff_msb_w2_scanout[6]
    dff_msb_w1_scanin_7_7 <= dff_msb_w2_scanout[7]
    dff_msb_w1_scanin <= cat(
      dff_msb_w1_scanin_7_7, dff_msb_w1_scanin_6_6, dff_msb_w1_scanin_5_5, dff_msb_w1_scanin_4_4,
      dff_msb_w1_scanin_3_3, dff_msb_w1_scanin_2_2, dff_msb_w1_scanin_1_1, dff_msb_w1_scanin_0_0
    )
    dff_msb_w0_scanin_0_0 <= dff_msb_w1_scanout[0]
    dff_msb_w0_scanin_1_1 <= dff_msb_w1_scanout[1]
    dff_msb_w0_scanin_2_2 <= dff_msb_w1_scanout[2]
    dff_msb_w0_scanin_3_3 <= dff_msb_w1_scanout[3]
    dff_msb_w0_scanin_4_4 <= dff_msb_w1_scanout[4]
    dff_msb_w0_scanin_5_5 <= dff_msb_w1_scanout[5]
    dff_msb_w0_scanin_6_6 <= dff_msb_w1_scanout[6]
    dff_msb_w0_scanin_7_7 <= dff_msb_w1_scanout[7]
    dff_msb_w0_scanin <= cat(
      dff_msb_w0_scanin_7_7, dff_msb_w0_scanin_6_6, dff_msb_w0_scanin_5_5, dff_msb_w0_scanin_4_4,
      dff_msb_w0_scanin_3_3, dff_msb_w0_scanin_2_2, dff_msb_w0_scanin_1_1, dff_msb_w0_scanin_0_0
    )
    dff_red_out_scanin_0_0 <= dff_red_out_scanout[7]
    dff_red_out_scanin_1_1 <= dff_red_out_scanout[0]
    dff_red_out_scanin_2_2 <= dff_msb_w0_scanout[3]
    dff_red_out_scanin_3_3 <= dff_red_out_scanout[2]
    dff_red_out_scanin_4_4 <= dff_red_out_scanout[3]
    dff_red_out_scanin_5_5 <= dff_red_out_scanout[4]
    dff_red_out_scanin_6_6 <= dff_red_out_scanout[5]
    dff_red_out_scanin_7_7 <= dff_red_out_scanout[6]
    dff_red_out_scanin <= cat(
      dff_red_out_scanin_7_7, dff_red_out_scanin_6_6, dff_red_out_scanin_5_5, dff_red_out_scanin_4_4,
      dff_red_out_scanin_3_3, dff_red_out_scanin_2_2, dff_red_out_scanin_1_1, dff_red_out_scanin_0_0
    )
    dff_red_in_scanin_0_0 <= dff_red_in_scanout[1]
    dff_red_in_scanin_1_1 <= dff_red_in_scanout[3]
    dff_red_in_scanin_2_2 <= dff_red_out_scanout[1]
    dff_red_in_scanin_3_3 <= dff_red_in_scanout[2]
    dff_red_in_scanin_4_4 <= dff_red_in_scanout[11]
    dff_red_in_scanin_5_5 <= dff_red_in_scanout[4]
    dff_red_in_scanin_6_6 <= dff_red_in_scanout[0]
    dff_red_in_scanin_7_7 <= dff_red_in_scanout[6]
    dff_red_in_scanin_8_8 <= dff_red_in_scanout[7]
    dff_red_in_scanin_9_9 <= dff_red_in_scanout[8]
    dff_red_in_scanin_10_10 <= dff_red_in_scanout[9]
    dff_red_in_scanin_11_11 <= dff_red_in_scanout[10]
    dff_red_in_scanin <= cat(
      dff_red_in_scanin_11_11, dff_red_in_scanin_10_10, dff_red_in_scanin_9_9, dff_red_in_scanin_8_8,
      dff_red_in_scanin_7_7, dff_red_in_scanin_6_6, dff_red_in_scanin_5_5, dff_red_in_scanin_4_4,
      dff_red_in_scanin_3_3, dff_red_in_scanin_2_2, dff_red_in_scanin_1_1, dff_red_in_scanin_0_0
    )
    dcache_wdata_m_7_0 <= dff_wdata_m_dout[7..0]
    dcache_wdata_m_15_8 <= dff_wdata_m_dout[16..9]
    dcache_wdata_m_23_16 <= dff_wdata_m_dout[25..18]
    dcache_wdata_m_31_24 <= dff_wdata_m_dout[34..27]
    dcache_wdata_m_39_32 <= dff_wdata_m_dout[43..36]
    dcache_wdata_m_47_40 <= dff_wdata_m_dout[52..45]
    dcache_wdata_m_55_48 <= dff_wdata_m_dout[61..54]
    dcache_wdata_m_63_56 <= dff_wdata_m_dout[70..63]
    dcache_wdata_m_71_64 <= dff_wdata_m_dout[79..72]
    dcache_wdata_m_79_72 <= dff_wdata_m_dout[88..81]
    dcache_wdata_m_87_80 <= dff_wdata_m_dout[97..90]
    dcache_wdata_m_95_88 <= dff_wdata_m_dout[106..99]
    dcache_wdata_m_103_96 <= dff_wdata_m_dout[115..108]
    dcache_wdata_m_111_104 <= dff_wdata_m_dout[124..117]
    dcache_wdata_m_119_112 <= dff_wdata_m_dout[133..126]
    dcache_wdata_m_127_120 <= dff_wdata_m_dout[142..135]
    dcache_wdata_m <= cat(
      dcache_wdata_m_127_120, dcache_wdata_m_119_112, dcache_wdata_m_111_104, dcache_wdata_m_103_96,
      dcache_wdata_m_95_88, dcache_wdata_m_87_80, dcache_wdata_m_79_72, dcache_wdata_m_71_64,
      dcache_wdata_m_63_56, dcache_wdata_m_55_48, dcache_wdata_m_47_40, dcache_wdata_m_39_32,
      dcache_wdata_m_31_24, dcache_wdata_m_23_16, dcache_wdata_m_15_8, dcache_wdata_m_7_0
    )
    dcache_wparity_m_0_0 <= dff_wdata_m_dout[8]
    dcache_wparity_m_1_1 <= dff_wdata_m_dout[17]
    dcache_wparity_m_2_2 <= dff_wdata_m_dout[26]
    dcache_wparity_m_3_3 <= dff_wdata_m_dout[35]
    dcache_wparity_m_4_4 <= dff_wdata_m_dout[44]
    dcache_wparity_m_5_5 <= dff_wdata_m_dout[53]
    dcache_wparity_m_6_6 <= dff_wdata_m_dout[62]
    dcache_wparity_m_7_7 <= dff_wdata_m_dout[71]
    dcache_wparity_m_8_8 <= dff_wdata_m_dout[80]
    dcache_wparity_m_9_9 <= dff_wdata_m_dout[89]
    dcache_wparity_m_10_10 <= dff_wdata_m_dout[98]
    dcache_wparity_m_11_11 <= dff_wdata_m_dout[107]
    dcache_wparity_m_12_12 <= dff_wdata_m_dout[116]
    dcache_wparity_m_13_13 <= dff_wdata_m_dout[125]
    dcache_wparity_m_14_14 <= dff_wdata_m_dout[134]
    dcache_wparity_m_15_15 <= dff_wdata_m_dout[143]
    dcache_wparity_m <= cat(
      dcache_wparity_m_15_15, dcache_wparity_m_14_14, dcache_wparity_m_13_13, dcache_wparity_m_12_12,
      dcache_wparity_m_11_11, dcache_wparity_m_10_10, dcache_wparity_m_9_9, dcache_wparity_m_8_8,
      dcache_wparity_m_7_7, dcache_wparity_m_6_6, dcache_wparity_m_5_5, dcache_wparity_m_4_4,
      dcache_wparity_m_3_3, dcache_wparity_m_2_2, dcache_wparity_m_1_1, dcache_wparity_m_0_0
    )
    w0_parity_m_0_0 <= w0_par0_dout[0]
    w0_parity_m_1_1 <= w0_par1_dout[0]
    w0_parity_m_2_2 <= w0_par2_dout[0]
    w0_parity_m_3_3 <= w0_par3_dout[0]
    w0_parity_m_4_4 <= w0_par4_dout[0]
    w0_parity_m_5_5 <= w0_par5_dout[0]
    w0_parity_m_6_6 <= w0_par6_dout[0]
    w0_parity_m_7_7 <= w0_par7_dout[0]
    w0_parity_m <= cat(
      w0_parity_m_7_7, w0_parity_m_6_6, w0_parity_m_5_5, w0_parity_m_4_4, w0_parity_m_3_3,
      w0_parity_m_2_2, w0_parity_m_1_1, w0_parity_m_0_0
    )
    w1_parity_m_0_0 <= w1_par0_dout[0]
    w1_parity_m_1_1 <= w1_par1_dout[0]
    w1_parity_m_2_2 <= w1_par2_dout[0]
    w1_parity_m_3_3 <= w1_par3_dout[0]
    w1_parity_m_4_4 <= w1_par4_dout[0]
    w1_parity_m_5_5 <= w1_par5_dout[0]
    w1_parity_m_6_6 <= w1_par6_dout[0]
    w1_parity_m_7_7 <= w1_par7_dout[0]
    w1_parity_m <= cat(
      w1_parity_m_7_7, w1_parity_m_6_6, w1_parity_m_5_5, w1_parity_m_4_4, w1_parity_m_3_3,
      w1_parity_m_2_2, w1_parity_m_1_1, w1_parity_m_0_0
    )
    w2_parity_m_0_0 <= w2_par0_dout[0]
    w2_parity_m_1_1 <= w2_par1_dout[0]
    w2_parity_m_2_2 <= w2_par2_dout[0]
    w2_parity_m_3_3 <= w2_par3_dout[0]
    w2_parity_m_4_4 <= w2_par4_dout[0]
    w2_parity_m_5_5 <= w2_par5_dout[0]
    w2_parity_m_6_6 <= w2_par6_dout[0]
    w2_parity_m_7_7 <= w2_par7_dout[0]
    w2_parity_m <= cat(
      w2_parity_m_7_7, w2_parity_m_6_6, w2_parity_m_5_5, w2_parity_m_4_4, w2_parity_m_3_3,
      w2_parity_m_2_2, w2_parity_m_1_1, w2_parity_m_0_0
    )
    w3_parity_m_0_0 <= w3_par0_dout[0]
    w3_parity_m_1_1 <= w3_par1_dout[0]
    w3_parity_m_2_2 <= w3_par2_dout[0]
    w3_parity_m_3_3 <= w3_par3_dout[0]
    w3_parity_m_4_4 <= w3_par4_dout[0]
    w3_parity_m_5_5 <= w3_par5_dout[0]
    w3_parity_m_6_6 <= w3_par6_dout[0]
    w3_parity_m_7_7 <= w3_par7_dout[0]
    w3_parity_m <= cat(
      w3_parity_m_7_7, w3_parity_m_6_6, w3_parity_m_5_5, w3_parity_m_4_4, w3_parity_m_3_3,
      w3_parity_m_2_2, w3_parity_m_1_1, w3_parity_m_0_0
    )
  end
end
