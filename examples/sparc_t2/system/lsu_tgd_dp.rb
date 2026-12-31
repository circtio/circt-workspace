# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_tgd_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_tgd_dp.v:35 (fixed configuration)
class LsuTgdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_tgd_dp"
  end

  input :dta_rdata_w0_m, width: 30
  input :dta_rdata_w1_m, width: 30
  input :dta_rdata_w2_m, width: 30
  input :dta_rdata_w3_m, width: 30
  input :tgc_cache_way_vld_m, width: 4
  input :tgc_cache_way_vld2_m, width: 4
  input :tgc_way_sel_m, width: 2
  input :dcs_watchpoint_m, width: 45
  input :dcs_context0_e, width: 13
  input :dcs_context1_e, width: 13
  input :dcc_rd_dt_diag_m
  input :dcc_rd_dt_diag_b
  input :dcc_tlb_tag0_read_b
  input :dcc_tlb_tag1_read_b
  input :dcc_tlb_data_read_b
  input :dcc_ld_inst_vld_m
  input :dcc_ldst_m_clken
  input :tlb_pgnum, width: 27
  input :tlb_tte_data, width: 38
  input :tlb_tte_tag, width: 66
  input :tlb_tte_u_bit
  input :tlb_cam_hit
  input :tlb_context0_hit
  input :tlb_cam_mhit
  input :tld_prty_256m
  input :tld_prty_4m
  input :tld_prty_64k
  input :tld_prty_8k
  input :tld_prty_ctxt0
  input :tld_prty_ctxt1
  input :tld_tag_c0, width: 13
  input :tld_tag_c1, width: 13
  input :tlc_sel_tte_tag
  input :tlc_sel_demap_tag_c0
  input :tlc_sel_demap_tag_c1
  input :bist_cmp_data, width: 8
  input :bist_dta_cmp_en
  input :bist_cmpsel_2
  input :lsu_va_m, width: 45
  output :tgd_w0_parity_b
  output :tgd_w1_parity_b
  output :tgd_w2_parity_b
  output :tgd_w3_parity_b
  output :dta_rdata_w0_rep, width: 29
  output :dta_rdata_w1_rep, width: 29
  output :dta_rdata_w2_rep, width: 29
  output :dta_rdata_w3_rep, width: 29
  output :tgd_prty_256m_b
  output :tgd_prty_4m_b
  output :tgd_prty_64k_b
  output :tgd_prty_8k_b
  output :tgd_prty_ctxt0_b
  output :tgd_prty_ctxt1_b
  output :tgd_va_wp_47_16
  output :tgd_va_wp_15_3
  output :tgd_pa_wp_39_16
  output :tgd_pa_wp_15_3
  output :tgd_tag_c0, width: 13
  output :tgd_tag_c1, width: 13
  output :tlb_tag_parity
  output :tlb_pgsize, width: 3
  output :tlb_tte_nfo_b
  output :tlb_tte_ie_b
  output :tlb_tte_cp_b
  output :tlb_tte_ebit_b
  output :tlb_tte_pbit_b
  output :tlb_tte_wbit_b
  output :tgd_ldxa_asi_data_b, width: 64
  output :tgd_bist_compare
  output :lsu_mbi_tlb_data_cmp
  output :lsu_mbi_tlb_cam_hit
  output :lsu_mbi_tlb_cam_mhit
  output :lsu_mbi_tlb_ctxt0_hit
  output :lsu_mbi_tlb_valid
  output :lsu_mbi_tlb_used
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :spc_aclk
  input :spc_bclk
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :clk
  wire :w0_16b_parity_m, width: 2
  wire :w1_16b_parity_m, width: 2
  wire :w2_16b_parity_m, width: 2
  wire :w3_16b_parity_m, width: 2
  wire :dff_16b_prty_w01_scanin
  wire :dff_16b_prty_w01_scanout
  wire :w0_16b_parity_b, width: 2
  wire :w1_16b_parity_b, width: 2
  wire :dff_16b_prty_w23_scanin
  wire :dff_16b_prty_w23_scanout
  wire :w2_16b_parity_b, width: 2
  wire :w3_16b_parity_b, width: 2
  wire :tag_parity_b, width: 4
  wire :tgd_diag_tag01_m, width: 32
  wire :tgd_diag_tag23_m, width: 32
  wire :dff_diag_tag_scanin
  wire :dff_diag_tag_scanout
  wire :tgd_diag_tag_b, width: 32
  wire :tte_data_va_27_22_v_
  wire :tte_data_sz_1
  wire :tag_c0, width: 13
  wire :tag_c1, width: 13
  wire :ldxa_asi_data_b, width: 64
  wire :va_m_buf, width: 45
  wire :dff_va_b_scanin
  wire :dff_va_b_scanout
  wire :va_b, width: 45
  wire :dff_wpt_b_scanin
  wire :dff_wpt_b_scanout
  wire :watchpoint_b, width: 45
  wire :va_wp_47_16
  wire :va_wp_15_3
  wire :pa_wp_39_16
  wire :pa_wp_15_3
  wire :bist_mux_data, width: 64
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :w0_16b_p1_din, width: 16
  wire :w0_16b_p1_dout
  wire :w0_16b_p0_din, width: 16
  wire :w0_16b_p0_dout
  wire :w1_16b_p1_din, width: 16
  wire :w1_16b_p1_dout
  wire :w1_16b_p0_din, width: 16
  wire :w1_16b_p0_dout
  wire :w2_16b_p1_din, width: 16
  wire :w2_16b_p1_dout
  wire :w2_16b_p0_din, width: 16
  wire :w2_16b_p0_dout
  wire :w3_16b_p1_din, width: 16
  wire :w3_16b_p1_dout
  wire :w3_16b_p0_din, width: 16
  wire :w3_16b_p0_dout
  wire :dff_16b_prty_w01_din, width: 4
  wire :dff_16b_prty_w01_dout, width: 4
  wire :dff_16b_prty_w23_din, width: 4
  wire :dff_16b_prty_w23_dout, width: 4
  wire :prty_xor_din0, width: 4
  wire :prty_xor_din1, width: 4
  wire :prty_xor_dout, width: 4
  wire :prty_buf_dout, width: 4
  wire :mx_tag_way01_din0, width: 32
  wire :mx_tag_way01_din1, width: 32
  wire :mx_tag_way01_sel0
  wire :mx_tag_way01_dout, width: 32
  wire :mx_tag_way23_din0, width: 32
  wire :mx_tag_way23_din1, width: 32
  wire :mx_tag_way23_sel0
  wire :mx_tag_way23_dout, width: 32
  wire :dff_diag_tag_sel0
  wire :dff_diag_tag_dout, width: 32
  wire :buf_tag_w0_din, width: 29
  wire :buf_tag_w0_dout, width: 29
  wire :buf_tag_w1_din, width: 29
  wire :buf_tag_w1_dout, width: 29
  wire :buf_tag_w2_din, width: 29
  wire :buf_tag_w2_dout, width: 29
  wire :buf_tag_w3_din, width: 29
  wire :buf_tag_w3_dout, width: 29
  wire :inv_sz_mux_din
  wire :and_sz_din0
  wire :mx_tag_c0_dout, width: 13
  wire :buf_tag_c0_dout, width: 13
  wire :mx_tag_c1_dout, width: 13
  wire :buf_tag_c1_dout, width: 13
  wire :mx_asi_b_din0, width: 64
  wire :mx_asi_b_din1, width: 64
  wire :mx_asi_b_din2, width: 64
  wire :mx_asi_b_din3, width: 64
  wire :mx_asi_b_dout, width: 64
  wire :buf_asi_b_dout, width: 64
  wire :va_minbuf_dout, width: 45
  wire :dff_va_b_din, width: 51
  wire :dff_va_b_dout, width: 51
  wire :dff_wpt_b_dout, width: 45
  wire :cmp_va_47_16_din0, width: 32
  wire :cmp_va_47_16_din1, width: 32
  wire :cmp_va_15_3_din0, width: 16
  wire :cmp_va_15_3_din1, width: 16
  wire :cmp_pa_39_16_din0, width: 32
  wire :cmp_pa_39_16_din1, width: 32
  wire :cmp_pa_15_3_din0, width: 16
  wire :cmp_pa_15_3_din1, width: 16
  wire :wpt_buf_din, width: 4
  wire :wpt_buf_dout, width: 4
  wire :tte_buf_din, width: 10
  wire :tte_buf_dout, width: 10
  wire :bist_mx_din0, width: 64
  wire :bist_mx_din1, width: 64
  wire :bist_mx_din2, width: 64
  wire :bist_mx_dout, width: 64
  wire :bist_cmp_din0, width: 64
  wire :cambist_cmp_din0, width: 8
  wire :cambist_cmp_din1, width: 8
  wire :cambist_buf_din, width: 5
  wire :cambist_buf_dout, width: 5

  instance :test_rep0, LsuTgdDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :w0_16b_p1, LsuTgdDpPrtyMacroWidth16
  port :w0_16b_p1_din => [:w0_16b_p1, :din]
  port [:w0_16b_p1, :dout] => :w0_16b_p1_dout

  instance :w0_16b_p0, LsuTgdDpPrtyMacroWidth16
  port :w0_16b_p0_din => [:w0_16b_p0, :din]
  port [:w0_16b_p0, :dout] => :w0_16b_p0_dout

  instance :w1_16b_p1, LsuTgdDpPrtyMacroWidth16
  port :w1_16b_p1_din => [:w1_16b_p1, :din]
  port [:w1_16b_p1, :dout] => :w1_16b_p1_dout

  instance :w1_16b_p0, LsuTgdDpPrtyMacroWidth16
  port :w1_16b_p0_din => [:w1_16b_p0, :din]
  port [:w1_16b_p0, :dout] => :w1_16b_p0_dout

  instance :w2_16b_p1, LsuTgdDpPrtyMacroWidth16
  port :w2_16b_p1_din => [:w2_16b_p1, :din]
  port [:w2_16b_p1, :dout] => :w2_16b_p1_dout

  instance :w2_16b_p0, LsuTgdDpPrtyMacroWidth16
  port :w2_16b_p0_din => [:w2_16b_p0, :din]
  port [:w2_16b_p0, :dout] => :w2_16b_p0_dout

  instance :w3_16b_p1, LsuTgdDpPrtyMacroWidth16
  port :w3_16b_p1_din => [:w3_16b_p1, :din]
  port [:w3_16b_p1, :dout] => :w3_16b_p1_dout

  instance :w3_16b_p0, LsuTgdDpPrtyMacroWidth16
  port :w3_16b_p0_din => [:w3_16b_p0, :din]
  port [:w3_16b_p0, :dout] => :w3_16b_p0_dout

  instance :dff_16b_prty_w01, LsuTgdDpMsffMacroWidth4
  port :dff_16b_prty_w01_din => [:dff_16b_prty_w01, :din]
  port :clk => [:dff_16b_prty_w01, :clk]
  port :dcc_ld_inst_vld_m => [:dff_16b_prty_w01, :en]
  port :tcu_se_scancollar_out => [:dff_16b_prty_w01, :se]
  port :dff_16b_prty_w01_scanin => [:dff_16b_prty_w01, :scan_in]
  port :siclk => [:dff_16b_prty_w01, :siclk]
  port :soclk => [:dff_16b_prty_w01, :soclk]
  port :pce_ov => [:dff_16b_prty_w01, :pce_ov]
  port :stop => [:dff_16b_prty_w01, :stop]
  port [:dff_16b_prty_w01, :dout] => :dff_16b_prty_w01_dout
  port [:dff_16b_prty_w01, :scan_out] => :dff_16b_prty_w01_scanout

  instance :dff_16b_prty_w23, LsuTgdDpMsffMacroWidth4
  port :dff_16b_prty_w23_din => [:dff_16b_prty_w23, :din]
  port :clk => [:dff_16b_prty_w23, :clk]
  port :dcc_ld_inst_vld_m => [:dff_16b_prty_w23, :en]
  port :tcu_se_scancollar_out => [:dff_16b_prty_w23, :se]
  port :dff_16b_prty_w23_scanin => [:dff_16b_prty_w23, :scan_in]
  port :siclk => [:dff_16b_prty_w23, :siclk]
  port :soclk => [:dff_16b_prty_w23, :soclk]
  port :pce_ov => [:dff_16b_prty_w23, :pce_ov]
  port :stop => [:dff_16b_prty_w23, :stop]
  port [:dff_16b_prty_w23, :dout] => :dff_16b_prty_w23_dout
  port [:dff_16b_prty_w23, :scan_out] => :dff_16b_prty_w23_scanout

  instance :prty_xor, LsuTgdDpXorMacroWidth4
  port :prty_xor_din0 => [:prty_xor, :din0]
  port :prty_xor_din1 => [:prty_xor, :din1]
  port [:prty_xor, :dout] => :prty_xor_dout

  instance :prty_buf, LsuTgdDpBuffMacroWidth4
  port :tag_parity_b => [:prty_buf, :din]
  port [:prty_buf, :dout] => :prty_buf_dout

  instance :mx_tag_way01, LsuTgdDpMuxMacroMuxPgpePorts2Stack32cWidth32
  port :mx_tag_way01_din0 => [:mx_tag_way01, :din0]
  port :mx_tag_way01_din1 => [:mx_tag_way01, :din1]
  port :mx_tag_way01_sel0 => [:mx_tag_way01, :sel0]
  port [:mx_tag_way01, :dout] => :mx_tag_way01_dout

  instance :mx_tag_way23, LsuTgdDpMuxMacroMuxPgpePorts2Stack32cWidth32
  port :mx_tag_way23_din0 => [:mx_tag_way23, :din0]
  port :mx_tag_way23_din1 => [:mx_tag_way23, :din1]
  port :mx_tag_way23_sel0 => [:mx_tag_way23, :sel0]
  port [:mx_tag_way23, :dout] => :mx_tag_way23_dout

  instance :dff_diag_tag, LsuTgdDpMsffMacroMuxPgpePorts2Stack32lWidth32
  port :tgd_diag_tag23_m => [:dff_diag_tag, :din0]
  port :tgd_diag_tag01_m => [:dff_diag_tag, :din1]
  port :dff_diag_tag_sel0 => [:dff_diag_tag, :sel0]
  port :clk => [:dff_diag_tag, :clk]
  port :dcc_rd_dt_diag_m => [:dff_diag_tag, :en]
  port :tcu_se_scancollar_out => [:dff_diag_tag, :se]
  port :dff_diag_tag_scanin => [:dff_diag_tag, :scan_in]
  port :siclk => [:dff_diag_tag, :siclk]
  port :soclk => [:dff_diag_tag, :soclk]
  port :pce_ov => [:dff_diag_tag, :pce_ov]
  port :stop => [:dff_diag_tag, :stop]
  port [:dff_diag_tag, :dout] => :dff_diag_tag_dout
  port [:dff_diag_tag, :scan_out] => :dff_diag_tag_scanout

  instance :buf_tag_w0, LsuTgdDpBuffMacroLeft2Rep1Stack32cWidth29
  port :buf_tag_w0_din => [:buf_tag_w0, :din]
  port [:buf_tag_w0, :dout] => :buf_tag_w0_dout

  instance :buf_tag_w1, LsuTgdDpBuffMacroLeft2Rep1Stack32cWidth29
  port :buf_tag_w1_din => [:buf_tag_w1, :din]
  port [:buf_tag_w1, :dout] => :buf_tag_w1_dout

  instance :buf_tag_w2, LsuTgdDpBuffMacroLeft2Rep1Stack32cWidth29
  port :buf_tag_w2_din => [:buf_tag_w2, :din]
  port [:buf_tag_w2, :dout] => :buf_tag_w2_dout

  instance :buf_tag_w3, LsuTgdDpBuffMacroLeft2Rep1Stack32cWidth29
  port :buf_tag_w3_din => [:buf_tag_w3, :din]
  port [:buf_tag_w3, :dout] => :buf_tag_w3_dout

  instance :inv_sz_mux, LsuTgdDpInvMacroWidth1
  port :inv_sz_mux_din => [:inv_sz_mux, :din]
  port [:inv_sz_mux, :dout] => :tte_data_va_27_22_v_

  instance :and_sz, LsuTgdDpAndMacroPorts2Width1
  port :and_sz_din0 => [:and_sz, :din0]
  port :tte_data_va_27_22_v_ => [:and_sz, :din1]
  port [:and_sz, :dout] => :tte_data_sz_1

  instance :mx_tag_c0, LsuTgdDpMuxMacroMuxAopePorts3Stack14lWidth13
  port :tld_tag_c0 => [:mx_tag_c0, :din0]
  port :dcs_context1_e => [:mx_tag_c0, :din1]
  port :dcs_context0_e => [:mx_tag_c0, :din2]
  port :tlc_sel_tte_tag => [:mx_tag_c0, :sel0]
  port :tlc_sel_demap_tag_c1 => [:mx_tag_c0, :sel1]
  port [:mx_tag_c0, :dout] => :mx_tag_c0_dout

  instance :buf_tag_c0, LsuTgdDpBuffMacroStack14lWidth13
  port :tag_c0 => [:buf_tag_c0, :din]
  port [:buf_tag_c0, :dout] => :buf_tag_c0_dout

  instance :mx_tag_c1, LsuTgdDpMuxMacroMuxAopePorts3Stack14rWidth13
  port :tld_tag_c1 => [:mx_tag_c1, :din0]
  port :dcs_context0_e => [:mx_tag_c1, :din1]
  port :dcs_context1_e => [:mx_tag_c1, :din2]
  port :tlc_sel_tte_tag => [:mx_tag_c1, :sel0]
  port :tlc_sel_demap_tag_c0 => [:mx_tag_c1, :sel1]
  port [:mx_tag_c1, :dout] => :mx_tag_c1_dout

  instance :buf_tag_c1, LsuTgdDpBuffMacroStack14rWidth13
  port :tag_c1 => [:buf_tag_c1, :din]
  port [:buf_tag_c1, :dout] => :buf_tag_c1_dout

  instance :mx_asi_b, LsuTgdDpMuxMacroMuxAonpePorts4Stack64cWidth64
  port :mx_asi_b_din0 => [:mx_asi_b, :din0]
  port :dcc_rd_dt_diag_b => [:mx_asi_b, :sel0]
  port :mx_asi_b_din1 => [:mx_asi_b, :din1]
  port :dcc_tlb_data_read_b => [:mx_asi_b, :sel1]
  port :mx_asi_b_din2 => [:mx_asi_b, :din2]
  port :dcc_tlb_tag0_read_b => [:mx_asi_b, :sel2]
  port :mx_asi_b_din3 => [:mx_asi_b, :din3]
  port :dcc_tlb_tag1_read_b => [:mx_asi_b, :sel3]
  port [:mx_asi_b, :dout] => :mx_asi_b_dout

  instance :buf_asi_b, LsuTgdDpBuffMacroRep1Stack64cWidth64
  port :ldxa_asi_data_b => [:buf_asi_b, :din]
  port [:buf_asi_b, :dout] => :buf_asi_b_dout

  instance :va_minbuf, LsuTgdDpBuffMacroLeft19Minbuff1Stack64cWidth45
  port :lsu_va_m => [:va_minbuf, :din]
  port [:va_minbuf, :dout] => :va_minbuf_dout

  instance :dff_va_b, LsuTgdDpMsffMacroLeft13Stack64cWidth51
  port :dff_va_b_din => [:dff_va_b, :din]
  port :clk => [:dff_va_b, :clk]
  port :dcc_ldst_m_clken => [:dff_va_b, :en]
  port :se => [:dff_va_b, :se]
  port :dff_va_b_scanin => [:dff_va_b, :scan_in]
  port :siclk => [:dff_va_b, :siclk]
  port :soclk => [:dff_va_b, :soclk]
  port :pce_ov => [:dff_va_b, :pce_ov]
  port :stop => [:dff_va_b, :stop]
  port [:dff_va_b, :dout] => :dff_va_b_dout
  port [:dff_va_b, :scan_out] => :dff_va_b_scanout

  instance :dff_wpt_b, LsuTgdDpMsffMacroLeft19Stack64cWidth45
  port :dcs_watchpoint_m => [:dff_wpt_b, :din]
  port :clk => [:dff_wpt_b, :clk]
  port :dcc_ldst_m_clken => [:dff_wpt_b, :en]
  port :se => [:dff_wpt_b, :se]
  port :dff_wpt_b_scanin => [:dff_wpt_b, :scan_in]
  port :siclk => [:dff_wpt_b, :siclk]
  port :soclk => [:dff_wpt_b, :soclk]
  port :pce_ov => [:dff_wpt_b, :pce_ov]
  port :stop => [:dff_wpt_b, :stop]
  port [:dff_wpt_b, :dout] => :dff_wpt_b_dout
  port [:dff_wpt_b, :scan_out] => :dff_wpt_b_scanout

  instance :cmp_va_47_16, LsuTgdDpCmpMacroWidth32
  port :cmp_va_47_16_din0 => [:cmp_va_47_16, :din0]
  port :cmp_va_47_16_din1 => [:cmp_va_47_16, :din1]
  port [:cmp_va_47_16, :dout] => :va_wp_47_16

  instance :cmp_va_15_3, LsuTgdDpCmpMacroWidth16
  port :cmp_va_15_3_din0 => [:cmp_va_15_3, :din0]
  port :cmp_va_15_3_din1 => [:cmp_va_15_3, :din1]
  port [:cmp_va_15_3, :dout] => :va_wp_15_3

  instance :cmp_pa_39_16, LsuTgdDpCmpMacroWidth32
  port :cmp_pa_39_16_din0 => [:cmp_pa_39_16, :din0]
  port :cmp_pa_39_16_din1 => [:cmp_pa_39_16, :din1]
  port [:cmp_pa_39_16, :dout] => :pa_wp_39_16

  instance :cmp_pa_15_3, LsuTgdDpCmpMacroWidth16
  port :cmp_pa_15_3_din0 => [:cmp_pa_15_3, :din0]
  port :cmp_pa_15_3_din1 => [:cmp_pa_15_3, :din1]
  port [:cmp_pa_15_3, :dout] => :pa_wp_15_3

  instance :wpt_buf, LsuTgdDpBuffMacroWidth4
  port :wpt_buf_din => [:wpt_buf, :din]
  port [:wpt_buf, :dout] => :wpt_buf_dout

  instance :tte_buf, LsuTgdDpBuffMacroRep1Width10
  port :tte_buf_din => [:tte_buf, :din]
  port [:tte_buf, :dout] => :tte_buf_dout

  instance :bist_mx, LsuTgdDpMuxMacroMuxAopePorts3Stack64cWidth64
  port :bist_mx_din0 => [:bist_mx, :din0]
  port :bist_mx_din1 => [:bist_mx, :din1]
  port :bist_mx_din2 => [:bist_mx, :din2]
  port :bist_dta_cmp_en => [:bist_mx, :sel0]
  port :bist_cmpsel_2 => [:bist_mx, :sel1]
  port [:bist_mx, :dout] => :bist_mx_dout

  instance :bist_cmp, LsuTgdDpCmpMacroWidth64
  port :bist_cmp_din0 => [:bist_cmp, :din0]
  port :bist_mux_data => [:bist_cmp, :din1]
  port [:bist_cmp, :dout] => :tgd_bist_compare

  instance :cambist_cmp, LsuTgdDpCmpMacroWidth8
  port :cambist_cmp_din0 => [:cambist_cmp, :din0]
  port :cambist_cmp_din1 => [:cambist_cmp, :din1]
  port [:cambist_cmp, :dout] => :lsu_mbi_tlb_data_cmp

  instance :cambist_buf, LsuTgdDpBuffMacroWidth5
  port :cambist_buf_din => [:cambist_buf, :din]
  port [:cambist_buf, :dout] => :cambist_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    clk <= l2clk
    dff_16b_prty_w01_scanin <= scan_in
    dff_16b_prty_w23_scanin <= dff_16b_prty_w01_scanout
    dff_diag_tag_scanin <= dff_16b_prty_w23_scanout
    dff_va_b_scanin <= dff_diag_tag_scanout
    dff_wpt_b_scanin <= dff_va_b_scanout
    scan_out <= dff_wpt_b_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    w0_16b_p1_din <= cat(lit(0, width: 2), dta_rdata_w0_m[29..16])
    w0_16b_p0_din <= dta_rdata_w0_m[15..0]
    w1_16b_p1_din <= cat(lit(0, width: 2), dta_rdata_w1_m[29..16])
    w1_16b_p0_din <= dta_rdata_w1_m[15..0]
    w2_16b_p1_din <= cat(lit(0, width: 2), dta_rdata_w2_m[29..16])
    w2_16b_p0_din <= dta_rdata_w2_m[15..0]
    w3_16b_p1_din <= cat(lit(0, width: 2), dta_rdata_w3_m[29..16])
    w3_16b_p0_din <= dta_rdata_w3_m[15..0]
    dff_16b_prty_w01_din <= cat(w0_16b_parity_m, w1_16b_parity_m)
    w1_16b_parity_b <= dff_16b_prty_w01_dout[1..0]
    w0_16b_parity_b <= dff_16b_prty_w01_dout[3..2]
    dff_16b_prty_w23_din <= cat(w2_16b_parity_m, w3_16b_parity_m)
    w3_16b_parity_b <= dff_16b_prty_w23_dout[1..0]
    w2_16b_parity_b <= dff_16b_prty_w23_dout[3..2]
    prty_xor_din0 <= cat(w3_16b_parity_b[0], w2_16b_parity_b[0], w1_16b_parity_b[0], w0_16b_parity_b[0])
    prty_xor_din1 <= cat(w3_16b_parity_b[1], w2_16b_parity_b[1], w1_16b_parity_b[1], w0_16b_parity_b[1])
    tag_parity_b <= prty_xor_dout
    tgd_w0_parity_b <= prty_buf_dout[0]
    tgd_w1_parity_b <= prty_buf_dout[1]
    tgd_w2_parity_b <= prty_buf_dout[2]
    tgd_w3_parity_b <= prty_buf_dout[3]
    mx_tag_way01_din0 <= cat(dta_rdata_w1_m, tgc_cache_way_vld_m[1], tgc_cache_way_vld2_m[1])
    mx_tag_way01_din1 <= cat(dta_rdata_w0_m, tgc_cache_way_vld_m[0], tgc_cache_way_vld2_m[0])
    mx_tag_way01_sel0 <= tgc_way_sel_m[0]
    tgd_diag_tag01_m <= mx_tag_way01_dout
    mx_tag_way23_din0 <= cat(dta_rdata_w3_m, tgc_cache_way_vld_m[3], tgc_cache_way_vld2_m[3])
    mx_tag_way23_din1 <= cat(dta_rdata_w2_m, tgc_cache_way_vld_m[2], tgc_cache_way_vld2_m[2])
    mx_tag_way23_sel0 <= tgc_way_sel_m[0]
    tgd_diag_tag23_m <= mx_tag_way23_dout
    dff_diag_tag_sel0 <= tgc_way_sel_m[1]
    tgd_diag_tag_b <= dff_diag_tag_dout
    buf_tag_w0_din <= dta_rdata_w0_m[28..0]
    dta_rdata_w0_rep <= buf_tag_w0_dout
    buf_tag_w1_din <= dta_rdata_w1_m[28..0]
    dta_rdata_w1_rep <= buf_tag_w1_dout
    buf_tag_w2_din <= dta_rdata_w2_m[28..0]
    dta_rdata_w2_rep <= buf_tag_w2_dout
    buf_tag_w3_din <= dta_rdata_w3_m[28..0]
    dta_rdata_w3_rep <= buf_tag_w3_dout
    inv_sz_mux_din <= tlb_tte_data[17]
    and_sz_din0 <= tlb_tte_data[10]
    tag_c0 <= mx_tag_c0_dout
    tgd_tag_c0 <= buf_tag_c0_dout
    tag_c1 <= mx_tag_c1_dout
    tgd_tag_c1 <= buf_tag_c1_dout
    mx_asi_b_din0 <= cat(lit(0, width: 32), tgd_diag_tag_b)
    mx_asi_b_din1 <= cat(
      tlb_tte_tag[22], tlb_tte_data[5], tlb_tte_data[36], lit(0, width: 5), lit(0, width: 16),
      tlb_tte_data[35..24], tlb_tte_data[23..18], tlb_tte_data[16..11], tlb_tte_data[9..7],
      tlb_tte_data[4], tlb_tte_data[2], tlb_tte_data[3], lit(0, width: 1), tlb_tte_data[1],
      lit(0, width: 1), tlb_tte_data[0], lit(0, width: 3), tlb_tte_data[17], tte_data_sz_1,
      tlb_tte_data[6]
    )
    mx_asi_b_din2 <= cat(
      tlb_tte_tag[52..50], tlb_tte_tag[49], tlb_tte_data[37], tlb_tte_u_bit, lit(0, width: 10),
      tlb_tte_tag[48..23], tlb_tte_tag[21..16], tlb_tte_tag[15..13], tlb_tte_tag[12..0]
    )
    mx_asi_b_din3 <= cat(
      tlb_tte_tag[52..50], tlb_tte_tag[49], tlb_tte_data[37], tlb_tte_u_bit, lit(0, width: 10),
      tlb_tte_tag[48..23], tlb_tte_tag[21..16], tlb_tte_tag[15..13], tlb_tte_tag[65..53]
    )
    ldxa_asi_data_b <= mx_asi_b_dout
    tgd_ldxa_asi_data_b <= buf_asi_b_dout
    va_m_buf <= va_minbuf_dout
    dff_va_b_din <= cat(
      va_m_buf, tld_prty_256m, tld_prty_4m, tld_prty_64k, tld_prty_8k, tld_prty_ctxt0, tld_prty_ctxt1
    )
    tgd_prty_ctxt1_b <= dff_va_b_dout[0]
    tgd_prty_ctxt0_b <= dff_va_b_dout[1]
    tgd_prty_8k_b <= dff_va_b_dout[2]
    tgd_prty_64k_b <= dff_va_b_dout[3]
    tgd_prty_4m_b <= dff_va_b_dout[4]
    tgd_prty_256m_b <= dff_va_b_dout[5]
    va_b <= dff_va_b_dout[50..6]
    watchpoint_b <= dff_wpt_b_dout
    cmp_va_47_16_din0 <= watchpoint_b[44..13]
    cmp_va_47_16_din1 <= va_b[44..13]
    cmp_va_15_3_din0 <= cat(lit(0, width: 3), watchpoint_b[12..0])
    cmp_va_15_3_din1 <= cat(lit(0, width: 3), va_b[12..0])
    cmp_pa_39_16_din0 <= cat(lit(0, width: 8), watchpoint_b[36..13])
    cmp_pa_39_16_din1 <= cat(lit(0, width: 8), tlb_pgnum[26..3])
    cmp_pa_15_3_din0 <= cat(lit(0, width: 3), watchpoint_b[12..0])
    cmp_pa_15_3_din1 <= cat(lit(0, width: 3), tlb_pgnum[2..0], va_b[9..0])
    wpt_buf_din <= cat(va_wp_47_16, pa_wp_39_16, va_wp_15_3, pa_wp_15_3)
    tgd_pa_wp_15_3 <= wpt_buf_dout[0]
    tgd_va_wp_15_3 <= wpt_buf_dout[1]
    tgd_pa_wp_39_16 <= wpt_buf_dout[2]
    tgd_va_wp_47_16 <= wpt_buf_dout[3]
    tte_buf_din <= cat(tlb_tte_data[37], tlb_tte_data[17], tlb_tte_data[10], tlb_tte_data[6], tlb_tte_data[5..0])
    tlb_tte_wbit_b <= tte_buf_dout[0]
    tlb_tte_pbit_b <= tte_buf_dout[1]
    tlb_tte_ebit_b <= tte_buf_dout[2]
    tlb_tte_cp_b <= tte_buf_dout[3]
    tlb_tte_ie_b <= tte_buf_dout[4]
    tlb_tte_nfo_b <= tte_buf_dout[5]
    tlb_pgsize <= tte_buf_dout[8..6]
    tlb_tag_parity <= tte_buf_dout[9]
    bist_mx_din0 <= cat(bist_cmp_data.replicate(4), bist_cmp_data[7..6], tgd_diag_tag_b[31..2])
    bist_mx_din1 <= cat(
      bist_cmp_data[7..1], tlb_tte_u_bit, bist_cmp_data[7..5], tlb_tte_tag[52..50], bist_cmp_data[1],
      tlb_tte_tag[48..0]
    )
    bist_mx_din2 <= cat(tlb_tte_tag[65..53], bist_cmp_data[2..0], bist_cmp_data, bist_cmp_data[7..6], tlb_tte_data)
    bist_mux_data <= bist_mx_dout
    bist_cmp_din0 <= bist_cmp_data.replicate(8)
    cambist_cmp_din0 <= cat(lit(0, width: 1), bist_cmp_data[6..0])
    cambist_cmp_din1 <= cat(lit(0, width: 1), tlb_tte_data[6..0])
    cambist_buf_din <= cat(tlb_cam_hit, tlb_context0_hit, tlb_cam_mhit, tlb_tte_u_bit, tlb_tte_tag[22])
    lsu_mbi_tlb_valid <= cambist_buf_dout[0]
    lsu_mbi_tlb_used <= cambist_buf_dout[1]
    lsu_mbi_tlb_cam_mhit <= cambist_buf_dout[2]
    lsu_mbi_tlb_ctxt0_hit <= cambist_buf_dout[3]
    lsu_mbi_tlb_cam_hit <= cambist_buf_dout[4]
    w0_16b_parity_m <= cat(w0_16b_p1_dout, w0_16b_p0_dout)
    w1_16b_parity_m <= cat(w1_16b_p1_dout, w1_16b_p0_dout)
    w2_16b_parity_m <= cat(w2_16b_p1_dout, w2_16b_p0_dout)
    w3_16b_parity_m <= cat(w3_16b_p1_dout, w3_16b_p0_dout)
  end
end
