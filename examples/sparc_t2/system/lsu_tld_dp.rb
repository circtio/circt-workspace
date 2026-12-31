# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_tld_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_tld_dp.v:35 (fixed configuration)
class LsuTldDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_tld_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :tcu_se_scancollar_in
  input :spc_aclk
  input :spc_bclk
  input :exu_lsu_address_e, width: 48
  input :default_tag, width: 43
  input :tlc_sel_write_tag
  input :tlc_sel_dm_tag
  input :tlc_sel_wr_dm_bist
  input :tlc_write_next
  input :tlc_tte0_clken
  input :tlc_tte1_clken
  input :tlc_tag_error_inj
  input :tlc_data_error_inj
  input :tlu_tte, width: 55
  input :tlc_mbi_run
  input :mbi_wdata, width: 8
  input :mbi_addr, width: 7
  input :mbi_cambist_run
  input :mbi_cambist_shift
  input :mbi_init_to_zero
  input :mbi_dtb_write_en
  input :mbi_repl_write
  input :mbi_dis_clr_ubit
  input :mbi_dtb_demap_en
  input :mbi_demap_type, width: 2
  output :tld_mbi_dtb_write_en
  output :tld_mbi_repl_write
  output :tld_mbi_dis_clr_ubit
  output :tld_mbi_dtb_demap_en
  output :tld_mbi_demap_type, width: 2
  input :tgd_tag_c0, width: 13
  input :tgd_tag_c1, width: 13
  output :scan_out
  output :tld_ubit
  output :tld_tag_pid, width: 3
  output :tld_tag_c0, width: 13
  output :tld_tag_c1, width: 13
  output :tld_tag_real
  output :tld_tag_valid
  output :tld_tag_mask, width: 3
  output :tld_data, width: 38
  output :tld_demap_control0, width: 3
  output :tld_demap_control1, width: 4
  output :tld_use_secondary_context0
  output :tld_tid, width: 3
  output :tld_index_valid
  output :tld_rw_index, width: 7
  output :tld_prty_256m
  output :tld_prty_4m
  output :tld_prty_64k
  output :tld_prty_8k
  output :tld_prty_ctxt0
  output :tld_prty_ctxt1
  output :tld_va_m_eq_zero
  output :lsu_va_m, width: 48
  output :lsu_mmu_va_m, width: 48
  output :lsu_exu_address_e, width: 35

  wire :stop
  wire :en
  wire :clk
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :tte0_lat_scanin
  wire :tte0_lat_scanout
  wire :tte0, width: 55
  wire :context_to_write, width: 13
  wire :tte1_lat_scanin
  wire :tte1_lat_scanout
  wire :tte1, width: 55
  wire :tte2_lat_scanin
  wire :tte2_lat_scanout
  wire :partition_id1, width: 3
  wire :tte2_lat_out, width: 52
  wire :tte2, width: 55
  wire :partition_id2, width: 3
  wire :wrdata_sel
  wire :wrdata_sel_
  wire :access_tag_m, width: 69
  wire :tag_to_demap_d, width: 69
  wire :tag_to_write, width: 69
  wire :bist_data_0, width: 8
  wire :mbist_wdata, width: 70
  wire :test_data_mux_scanin
  wire :test_data_mux_scanout
  wire :bist_wdata, width: 70
  wire :tld_mbi_cambist_run
  wire :tag0, width: 28
  wire :tld_tag_0, width: 43
  wire :default_unused
  wire :tld_mbi_addr, width: 7
  wire :mask_va_27_22_
  wire :mask_va_21_16_
  wire :mask_va_15_13_
  wire :mask_context_
  wire :masked_va, width: 15
  wire :masked_ctxt, width: 13
  wire :va_m, width: 48
  wire :tag_for_parity, width: 52
  wire :tag_parity_unmasked
  wire :tag_parity_masked
  wire :tag_parity_unmasked_
  wire :tag_parity_masked_
  wire :tag_parity
  wire :prty_256m
  wire :prty_8k_lower
  wire :prty_va_27_22
  wire :prty_4m
  wire :prty_va_27_16
  wire :prty_64k
  wire :prty_8k
  wire :prty_ctxt0
  wire :prty_ctxt1
  wire :wr_data, width: 37
  wire :data_parity
  wire :bist_data_1, width: 8
  wire :data_parity_0
  wire :data_parity_1
  wire :va_m_lat_scanin
  wire :va_m_lat_scanout
  wire :bist_lat_scanin
  wire :bist_lat_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :tte0_lat_dout, width: 55
  wire :context_to_write_mux_din1, width: 13
  wire :context_to_write_mux_dout, width: 13
  wire :tte1_lat_din, width: 55
  wire :tte1_lat_dout, width: 55
  wire :tte2_lat_din0, width: 52
  wire :tte2_lat_din1, width: 52
  wire :tte2_lat_dout, width: 52
  wire :buf_mbi_wdata_dout, width: 8
  wire :test_data_mux_din0, width: 70
  wire :test_data_mux_din1, width: 70
  wire :test_data_mux_din2, width: 70
  wire :test_data_mux_dout, width: 70
  wire :mx_tag0_d_din0, width: 28
  wire :mx_tag0_d_din1, width: 28
  wire :mx_tag0_d_din2, width: 28
  wire :mx_tag0_d_dout, width: 28
  wire :tag0_buf_dout, width: 28
  wire :mx_tag1_d_din0, width: 42
  wire :mx_tag1_d_din1, width: 42
  wire :mx_tag1_d_din2, width: 42
  wire :mx_tag1_d_dout, width: 42
  wire :exu_addr_buf_din, width: 35
  wire :exu_addr_buf_dout, width: 35
  wire :mx_tag2_d_din0, width: 7
  wire :mx_tag2_d_din1, width: 7
  wire :mx_tag2_d_dout, width: 7
  wire :mx_index_din1, width: 7
  wire :mx_index_din2, width: 7
  wire :mx_index_dout, width: 7
  wire :pg_mask_va_din, width: 3
  wire :pg_mask_va_dout, width: 3
  wire :pg_mask_ctxt_din
  wire :mask_tag_din0, width: 28
  wire :mask_tag_din1, width: 28
  wire :mask_tag_dout, width: 28
  wire :parity_mux_din0, width: 52
  wire :parity_mux_din1, width: 52
  wire :parity_mux_dout, width: 52
  wire :tag_pgen0_din, width: 32
  wire :tag_pgen1_din, width: 32
  wire :inv_tag_par_din, width: 2
  wire :inv_tag_par_dout, width: 2
  wire :pgen_256m_din, width: 2
  wire :pgen_256m_dout, width: 2
  wire :pgen_va_27_22_din, width: 8
  wire :pgen_va_27_16_din, width: 16
  wire :pgen_ctxt0_din, width: 16
  wire :pgen_ctxt1_din, width: 16
  wire :prty_buf_din, width: 6
  wire :prty_buf_dout, width: 6
  wire :mx_data_odd_din0, width: 19
  wire :mx_data_odd_din1, width: 19
  wire :mx_data_odd_din2, width: 19
  wire :mx_data_odd_dout, width: 19
  wire :mx_data_even_din0, width: 19
  wire :mx_data_even_din1, width: 19
  wire :mx_data_even_din2, width: 19
  wire :mx_data_even_dout, width: 19
  wire :dprty0_din, width: 16
  wire :dprty1_din, width: 16
  wire :dprty2_din, width: 8
  wire :va_m_lat_dout, width: 48
  wire :va_m_zdt_din, width: 32
  wire :lsu_va_m_buf_dout, width: 48
  wire :lsu_mmu_va_m_buf_dout, width: 48
  wire :bist_lat_din, width: 22
  wire :bist_lat_dout, width: 22
  wire :tte2_5_0, width: 6
  wire :tte2_34_7, width: 28
  wire :tte2_42_38, width: 5
  wire :tte2_54_47, width: 8
  wire :access_tag_m_12_0, width: 13
  wire :access_tag_m_55_52, width: 4
  wire :access_tag_m_68_56, width: 13
  wire :tld_tag_0_10_0, width: 11
  wire :tld_tag_0_18_12, width: 7
  wire :tld_tag_0_38_19, width: 20
  wire :tld_tag_0_39_39
  wire :tld_tag_0_42_40, width: 3
  wire :tld_tag_mask_0_0
  wire :tld_tag_mask_1_1
  wire :tld_tag_mask_2_2
  wire :masked_va_2_0, width: 3
  wire :masked_va_8_3, width: 6
  wire :masked_va_14_9, width: 6
  wire :tld_data_0_0
  wire :tld_data_1_1
  wire :tld_data_2_2
  wire :tld_data_3_3
  wire :tld_data_4_4
  wire :tld_data_5_5
  wire :tld_data_6_6
  wire :tld_data_7_7
  wire :tld_data_8_8
  wire :tld_data_9_9
  wire :tld_data_10_10
  wire :tld_data_11_11
  wire :tld_data_12_12
  wire :tld_data_13_13
  wire :tld_data_14_14
  wire :tld_data_15_15
  wire :tld_data_16_16
  wire :tld_data_17_17
  wire :tld_data_18_18
  wire :tld_data_19_19
  wire :tld_data_20_20
  wire :tld_data_21_21
  wire :tld_data_22_22
  wire :tld_data_23_23
  wire :tld_data_24_24
  wire :tld_data_25_25
  wire :tld_data_26_26
  wire :tld_data_27_27
  wire :tld_data_28_28
  wire :tld_data_29_29
  wire :tld_data_30_30
  wire :tld_data_31_31
  wire :tld_data_32_32
  wire :tld_data_33_33
  wire :tld_data_34_34
  wire :tld_data_35_35
  wire :tld_data_36_36
  wire :tld_data_37_37

  instance :test_rep0, LsuTldDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :tte0_lat, LsuTldDpMsffMacroStack70cWidth55
  port :tlu_tte => [:tte0_lat, :din]
  port :clk => [:tte0_lat, :clk]
  port :tlc_tte0_clken => [:tte0_lat, :en]
  port :se => [:tte0_lat, :se]
  port :tte0_lat_scanin => [:tte0_lat, :scan_in]
  port :siclk => [:tte0_lat, :siclk]
  port :soclk => [:tte0_lat, :soclk]
  port :pce_ov => [:tte0_lat, :pce_ov]
  port :stop => [:tte0_lat, :stop]
  port [:tte0_lat, :dout] => :tte0_lat_dout
  port [:tte0_lat, :scan_out] => :tte0_lat_scanout

  instance :context_to_write_mux, LsuTldDpMuxMacroMuxAopePorts2Stack70cWidth13
  port :tgd_tag_c0 => [:context_to_write_mux, :din0]
  port :context_to_write_mux_din1 => [:context_to_write_mux, :din1]
  port :tlc_write_next => [:context_to_write_mux, :sel0]
  port [:context_to_write_mux, :dout] => :context_to_write_mux_dout

  instance :tte1_lat, LsuTldDpMsffMacroStack70cWidth55
  port :tte1_lat_din => [:tte1_lat, :din]
  port :clk => [:tte1_lat, :clk]
  port :tlc_tte1_clken => [:tte1_lat, :en]
  port :se => [:tte1_lat, :se]
  port :tte1_lat_scanin => [:tte1_lat, :scan_in]
  port :siclk => [:tte1_lat, :siclk]
  port :soclk => [:tte1_lat, :soclk]
  port :pce_ov => [:tte1_lat, :pce_ov]
  port :stop => [:tte1_lat, :stop]
  port [:tte1_lat, :dout] => :tte1_lat_dout
  port [:tte1_lat, :scan_out] => :tte1_lat_scanout

  instance :tte2_lat, LsuTldDpMsffMacroMuxAopePorts2Stack70cWidth52
  port :tte2_lat_din0 => [:tte2_lat, :din0]
  port :tte2_lat_din1 => [:tte2_lat, :din1]
  port :tlc_write_next => [:tte2_lat, :sel0]
  port :clk => [:tte2_lat, :clk]
  port :en => [:tte2_lat, :en]
  port :se => [:tte2_lat, :se]
  port :tte2_lat_scanin => [:tte2_lat, :scan_in]
  port :siclk => [:tte2_lat, :siclk]
  port :soclk => [:tte2_lat, :soclk]
  port :pce_ov => [:tte2_lat, :pce_ov]
  port :stop => [:tte2_lat, :stop]
  port [:tte2_lat, :dout] => :tte2_lat_dout
  port [:tte2_lat, :scan_out] => :tte2_lat_scanout

  instance :buf_mbi_wdata, LsuTldDpBuffMacroDbuff32xRep1StackNoneWidth8
  port :mbi_wdata => [:buf_mbi_wdata, :din]
  port [:buf_mbi_wdata, :dout] => :buf_mbi_wdata_dout

  instance :test_data_mux, LsuTldDpMsffMacroMuxAopePorts4Stack70cWidth70
  port :test_data_mux_din0 => [:test_data_mux, :din0]
  port :test_data_mux_din1 => [:test_data_mux, :din1]
  port :test_data_mux_din2 => [:test_data_mux, :din2]
  port :mbist_wdata => [:test_data_mux, :din3]
  port :mbi_init_to_zero => [:test_data_mux, :sel0]
  port :mbi_cambist_shift => [:test_data_mux, :sel1]
  port :tld_mbi_cambist_run => [:test_data_mux, :sel2]
  port :clk => [:test_data_mux, :clk]
  port :tlc_mbi_run => [:test_data_mux, :en]
  port :se => [:test_data_mux, :se]
  port :test_data_mux_scanin => [:test_data_mux, :scan_in]
  port :siclk => [:test_data_mux, :siclk]
  port :soclk => [:test_data_mux, :soclk]
  port :pce_ov => [:test_data_mux, :pce_ov]
  port :stop => [:test_data_mux, :stop]
  port [:test_data_mux, :dout] => :test_data_mux_dout
  port [:test_data_mux, :scan_out] => :test_data_mux_scanout

  instance :mx_tag0_d, LsuTldDpMuxMacroMuxAonpePorts3Stack28lWidth28
  port :mx_tag0_d_din0 => [:mx_tag0_d, :din0]
  port :tlc_mbi_run => [:mx_tag0_d, :sel0]
  port :mx_tag0_d_din1 => [:mx_tag0_d, :din1]
  port :tlc_sel_write_tag => [:mx_tag0_d, :sel1]
  port :mx_tag0_d_din2 => [:mx_tag0_d, :din2]
  port :tlc_sel_dm_tag => [:mx_tag0_d, :sel2]
  port [:mx_tag0_d, :dout] => :mx_tag0_d_dout

  instance :tag0_buf, LsuTldDpBuffMacroWidth28
  port :tag0 => [:tag0_buf, :din]
  port [:tag0_buf, :dout] => :tag0_buf_dout

  instance :mx_tag1_d, LsuTldDpMuxMacroMuxAonpePorts3Stack42lWidth42
  port :mx_tag1_d_din0 => [:mx_tag1_d, :din0]
  port :tlc_mbi_run => [:mx_tag1_d, :sel0]
  port :mx_tag1_d_din1 => [:mx_tag1_d, :din1]
  port :tlc_sel_write_tag => [:mx_tag1_d, :sel1]
  port :mx_tag1_d_din2 => [:mx_tag1_d, :din2]
  port :tlc_sel_dm_tag => [:mx_tag1_d, :sel2]
  port [:mx_tag1_d, :dout] => :mx_tag1_d_dout

  instance :exu_addr_buf, LsuTldDpBuffMacroDbuff32xStackNoneWidth35
  port :exu_addr_buf_din => [:exu_addr_buf, :din]
  port [:exu_addr_buf, :dout] => :exu_addr_buf_dout

  instance :mx_tag2_d, LsuTldDpMuxMacroMuxPgpePorts2Stack42rWidth7
  port :mx_tag2_d_din0 => [:mx_tag2_d, :din0]
  port :mx_tag2_d_din1 => [:mx_tag2_d, :din1]
  port :tlc_sel_wr_dm_bist => [:mx_tag2_d, :sel0]
  port [:mx_tag2_d, :dout] => :mx_tag2_d_dout

  instance :mx_index, LsuTldDpMuxMacroMuxAopePorts3Stack8lWidth7
  port :tld_mbi_addr => [:mx_index, :din0]
  port :mx_index_din1 => [:mx_index, :din1]
  port :mx_index_din2 => [:mx_index, :din2]
  port :tlc_mbi_run => [:mx_index, :sel0]
  port :tlc_sel_write_tag => [:mx_index, :sel1]
  port [:mx_index, :dout] => :mx_index_dout

  instance :pg_mask_va, LsuTldDpInvMacroWidth3
  port :pg_mask_va_din => [:pg_mask_va, :din]
  port [:pg_mask_va, :dout] => :pg_mask_va_dout

  instance :pg_mask_ctxt, LsuTldDpInvMacroWidth1
  port :pg_mask_ctxt_din => [:pg_mask_ctxt, :din]
  port [:pg_mask_ctxt, :dout] => :mask_context_

  instance :mask_tag, LsuTldDpAndMacroPorts2Stack28lWidth28
  port :mask_tag_din0 => [:mask_tag, :din0]
  port :mask_tag_din1 => [:mask_tag, :din1]
  port [:mask_tag, :dout] => :mask_tag_dout

  instance :parity_mux, LsuTldDpMuxMacroLeft6MuxAonpePorts2Stack70cWidth52
  port :parity_mux_din0 => [:parity_mux, :din0]
  port :wrdata_sel => [:parity_mux, :sel0]
  port :parity_mux_din1 => [:parity_mux, :din1]
  port :wrdata_sel_ => [:parity_mux, :sel1]
  port [:parity_mux, :dout] => :parity_mux_dout

  instance :tag_pgen0, LsuTldDpPrtyMacroWidth32
  port :tag_pgen0_din => [:tag_pgen0, :din]
  port [:tag_pgen0, :dout] => :tag_parity_unmasked

  instance :tag_pgen1, LsuTldDpPrtyMacroWidth32
  port :tag_pgen1_din => [:tag_pgen1, :din]
  port [:tag_pgen1, :dout] => :tag_parity_masked

  instance :inv_tag_par, LsuTldDpInvMacroWidth2
  port :inv_tag_par_din => [:inv_tag_par, :din]
  port [:inv_tag_par, :dout] => :inv_tag_par_dout

  instance :pgen_tag, LsuTldDpXorMacroPorts2Width1
  port :tag_parity_unmasked_ => [:pgen_tag, :din0]
  port :tag_parity_masked_ => [:pgen_tag, :din1]
  port [:pgen_tag, :dout] => :tag_parity

  instance :pgen_256m, LsuTldDpInvMacroWidth2
  port :pgen_256m_din => [:pgen_256m, :din]
  port [:pgen_256m, :dout] => :pgen_256m_dout

  instance :pgen_va_27_22, LsuTldDpPrtyMacroWidth8
  port :pgen_va_27_22_din => [:pgen_va_27_22, :din]
  port [:pgen_va_27_22, :dout] => :prty_va_27_22

  instance :pgen_4m, LsuTldDpXorMacroPorts2Width1
  port :prty_256m => [:pgen_4m, :din0]
  port :prty_va_27_22 => [:pgen_4m, :din1]
  port [:pgen_4m, :dout] => :prty_4m

  instance :pgen_va_27_16, LsuTldDpPrtyMacroWidth16
  port :pgen_va_27_16_din => [:pgen_va_27_16, :din]
  port [:pgen_va_27_16, :dout] => :prty_va_27_16

  instance :pgen_64k, LsuTldDpXorMacroPorts2Width1
  port :prty_256m => [:pgen_64k, :din0]
  port :prty_va_27_16 => [:pgen_64k, :din1]
  port [:pgen_64k, :dout] => :prty_64k

  instance :pgen_8k, LsuTldDpXorMacroPorts2Width1
  port :prty_256m => [:pgen_8k, :din0]
  port :prty_8k_lower => [:pgen_8k, :din1]
  port [:pgen_8k, :dout] => :prty_8k

  instance :pgen_ctxt0, LsuTldDpPrtyMacroWidth16
  port :pgen_ctxt0_din => [:pgen_ctxt0, :din]
  port [:pgen_ctxt0, :dout] => :prty_ctxt0

  instance :pgen_ctxt1, LsuTldDpPrtyMacroWidth16
  port :pgen_ctxt1_din => [:pgen_ctxt1, :din]
  port [:pgen_ctxt1, :dout] => :prty_ctxt1

  instance :prty_buf, LsuTldDpBuffMacroWidth6
  port :prty_buf_din => [:prty_buf, :din]
  port [:prty_buf, :dout] => :prty_buf_dout

  instance :mx_data_odd, LsuTldDpMuxMacroMuxAopePorts3Stack20rWidth19
  port :mx_data_odd_din0 => [:mx_data_odd, :din0]
  port :mx_data_odd_din1 => [:mx_data_odd, :din1]
  port :mx_data_odd_din2 => [:mx_data_odd, :din2]
  port :tld_mbi_cambist_run => [:mx_data_odd, :sel0]
  port :tlc_mbi_run => [:mx_data_odd, :sel1]
  port [:mx_data_odd, :dout] => :mx_data_odd_dout

  instance :mx_data_even, LsuTldDpMuxMacroMuxAopePorts3Stack20rWidth19
  port :mx_data_even_din0 => [:mx_data_even, :din0]
  port :mx_data_even_din1 => [:mx_data_even, :din1]
  port :mx_data_even_din2 => [:mx_data_even, :din2]
  port :tld_mbi_cambist_run => [:mx_data_even, :sel0]
  port :tlc_mbi_run => [:mx_data_even, :sel1]
  port [:mx_data_even, :dout] => :mx_data_even_dout

  instance :dprty0, LsuTldDpPrtyMacroWidth16
  port :dprty0_din => [:dprty0, :din]
  port [:dprty0, :dout] => :data_parity_0

  instance :dprty1, LsuTldDpPrtyMacroWidth16
  port :dprty1_din => [:dprty1, :din]
  port [:dprty1, :dout] => :data_parity_1

  instance :dprty2, LsuTldDpPrtyMacroWidth8
  port :dprty2_din => [:dprty2, :din]
  port [:dprty2, :dout] => :data_parity

  instance :va_m_lat, LsuTldDpMsffMacroStack48cWidth48
  port :exu_lsu_address_e => [:va_m_lat, :din]
  port :clk => [:va_m_lat, :clk]
  port :en => [:va_m_lat, :en]
  port :tcu_se_scancollar_in => [:va_m_lat, :se]
  port :va_m_lat_scanin => [:va_m_lat, :scan_in]
  port :siclk => [:va_m_lat, :siclk]
  port :soclk => [:va_m_lat, :soclk]
  port :pce_ov => [:va_m_lat, :pce_ov]
  port :stop => [:va_m_lat, :stop]
  port [:va_m_lat, :dout] => :va_m_lat_dout
  port [:va_m_lat, :scan_out] => :va_m_lat_scanout

  instance :va_m_zdt, LsuTldDpZeroMacroWidth32
  port :va_m_zdt_din => [:va_m_zdt, :din]
  port [:va_m_zdt, :dout] => :tld_va_m_eq_zero

  instance :lsu_va_m_buf, LsuTldDpBuffMacroRep1Stack48cWidth48
  port :va_m => [:lsu_va_m_buf, :din]
  port [:lsu_va_m_buf, :dout] => :lsu_va_m_buf_dout

  instance :lsu_mmu_va_m_buf, LsuTldDpBuffMacroRep1Stack48cWidth48
  port :va_m => [:lsu_mmu_va_m_buf, :din]
  port [:lsu_mmu_va_m_buf, :dout] => :lsu_mmu_va_m_buf_dout

  instance :bist_lat, LsuTldDpMsffMacroStack22rWidth22
  port :bist_lat_din => [:bist_lat, :din]
  port :clk => [:bist_lat, :clk]
  port :tlc_mbi_run => [:bist_lat, :en]
  port :se => [:bist_lat, :se]
  port :bist_lat_scanin => [:bist_lat, :scan_in]
  port :siclk => [:bist_lat, :siclk]
  port :soclk => [:bist_lat, :soclk]
  port :pce_ov => [:bist_lat, :pce_ov]
  port :stop => [:bist_lat, :stop]
  port [:bist_lat, :dout] => :bist_lat_dout
  port [:bist_lat, :scan_out] => :bist_lat_scanout

  behavior do
    stop <= lit(0, width: 1)
    en <= lit(1, width: 1)
    clk <= l2clk
    tld_tid <= tte0[37..35]
    tld_use_secondary_context0 <= tte0[46]
    wrdata_sel_ <= tte2_lat_out[34]
    wrdata_sel <= tte2_lat_out[35]
    partition_id2 <= tte2_lat_out[43..41]
    tld_index_valid <= tte2_lat_out[51]
    partition_id1 <= default_tag[42..40]
    tag_to_demap_d <= cat(
      tte0[12..0], partition_id1, tte1[34], tte0[47..28], tte0[27..22], tte0[21], tte0[20],
      tte0[18..13], tte1[42], tte1[41..39], tte1[38], tte0[12..0]
    )
    tag_to_write <= cat(
      tte1[12..0], partition_id2, tte2_lat_out[33], tte1[47..28], tte1[27..22], tte1[21], tte1[20],
      tte1[18..13], tte2_lat_out[40], tte2_lat_out[39..37], tte2_lat_out[36], tte1[12..0]
    )
    mbist_wdata <= cat(
      bist_data_0[0], bist_data_0, bist_data_0[7..3], bist_data_0[4..2], lit(0, width: 1),
      bist_data_0[0], bist_data_0.replicate(3), bist_data_0[7], lit(0, width: 1), bist_data_0[6..0],
      lit(0, width: 1), bist_data_0[7..5], lit(0, width: 1), bist_data_0[4..0], bist_data_0
    )
    default_unused <= default_tag[11]
    wr_data <= cat(
      data_parity, tte2_lat_out[32..21], tte2_lat_out[20..15], tte1[21], tte2_lat_out[14..9],
      tte2_lat_out[40], tte2_lat_out[8..6], tte2_lat_out[36], tte2_5_0
    )
    tld_demap_control0 <= tte0[45..43]
    tld_demap_control1 <= tte1[46..43]
    tte0_lat_scanin <= scan_in
    tte1_lat_scanin <= tte0_lat_scanout
    tte2_lat_scanin <= tte1_lat_scanout
    test_data_mux_scanin <= tte2_lat_scanout
    va_m_lat_scanin <= test_data_mux_scanout
    bist_lat_scanin <= va_m_lat_scanout
    scan_out <= bist_lat_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    tte0 <= tte0_lat_dout
    context_to_write_mux_din1 <= tte0[12..0]
    context_to_write <= context_to_write_mux_dout
    tte1_lat_din <= cat(tte0[54..13], context_to_write)
    tte1 <= tte1_lat_dout
    tte2_lat_din0 <= cat(
      tte1[54..47], partition_id1, tte1[42..38], lit(1, width: 1), lit(0, width: 1), tte1[34..7],
      tte1[5..0]
    )
    tte2_lat_din1 <= cat(
      tld_tag_pid, tld_tag_real, lit(0, width: 12), lit(0, width: 1), lit(1, width: 1),
      lit(0, width: 7), tgd_tag_c1, tgd_tag_c0, lit(0, width: 1)
    )
    tte2_lat_out <= tte2_lat_dout
    bist_data_0 <= buf_mbi_wdata_dout
    test_data_mux_din0 <= lit(0x100000000000001, width: 70)
    test_data_mux_din1 <= cat(
      lit(1, width: 1), bist_wdata[67..56], lit(0, width: 1), bist_wdata[54..26], bist_wdata[23],
      lit(0, width: 1), lit(1, width: 1), bist_wdata[22..18], bist_wdata[16], lit(0, width: 1),
      bist_wdata[15..14], bist_wdata[12], lit(0, width: 1), bist_wdata[11..0], lit(0, width: 1)
    )
    test_data_mux_din2 <= cat(
      bist_data_0[6], bist_data_0[2].replicate(13), bist_data_0[1].replicate(3), bist_data_0[5],
      bist_data_0[0].replicate(26), lit(0, width: 1), bist_data_0[4], bist_data_0[0].replicate(6),
      lit(0, width: 1), bist_data_0[0].replicate(3), lit(0, width: 1), bist_data_0[3].replicate(13)
    )
    bist_wdata <= test_data_mux_dout
    mx_tag0_d_din0 <= cat(bist_wdata[69], bist_wdata[24], bist_wdata[12..0], bist_wdata[68..56])
    mx_tag0_d_din1 <= cat(lit(1, width: 1), tte1[20], tte1[12..0], tte1[12..0])
    mx_tag0_d_din2 <= cat(lit(1, width: 1), tag_to_demap_d[24], tag_to_demap_d[12..0], tag_to_demap_d[68..56])
    tag0 <= mx_tag0_d_dout
    tld_tag_c1 <= tag0_buf_dout[12..0]
    tld_tag_c0 <= tag0_buf_dout[25..13]
    tld_tag_valid <= tag0_buf_dout[26]
    tld_ubit <= tag0_buf_dout[27]
    mx_tag1_d_din0 <= cat(
      bist_wdata[52], bist_wdata[31..25], bist_wdata[23..13], bist_wdata[51..32], bist_wdata[55..53]
    )
    mx_tag1_d_din1 <= cat(
      tte2_lat_out[33], cat(tte1[27..22], tte1[21]),
      cat(tte1[18..13], tte2_lat_out[40], tte2_lat_out[39..37], tte2_lat_out[36]), tte1[47..28],
      partition_id2
    )
    mx_tag1_d_din2 <= cat(
      tag_to_demap_d[52], tag_to_demap_d[31..25], tag_to_demap_d[23..13], tag_to_demap_d[51..32],
      tag_to_demap_d[55..53]
    )
    exu_addr_buf_din <= cat(
      cat(tld_tag_0_38_19, mx_tag1_d_dout[40..35]), mx_tag1_d_dout[33..28], mx_tag1_d_dout[26..24]
    )
    lsu_exu_address_e <= exu_addr_buf_dout
    mx_tag2_d_din0 <= cat(
      tld_tag_0_39_39, mx_tag1_d_dout[34], mx_tag1_d_dout[27], mx_tag1_d_dout[23], tld_tag_0_42_40
    )
    mx_tag2_d_din1 <= cat(default_tag[39], default_tag[12], default_tag[4], default_tag[0], default_tag[42..40])
    tld_tag_pid <= mx_tag2_d_dout[2..0]
    tld_tag_real <= mx_tag2_d_dout[6]
    mx_index_din1 <= tte2_lat_out[50..44]
    mx_index_din2 <= exu_lsu_address_e[9..3]
    tld_rw_index <= mx_index_dout
    pg_mask_va_din <= cat(tte1[21], tte2_lat_out[40], tte2_lat_out[36])
    mask_va_15_13_ <= pg_mask_va_dout[0]
    mask_va_21_16_ <= pg_mask_va_dout[1]
    mask_va_27_22_ <= pg_mask_va_dout[2]
    pg_mask_ctxt_din <= tte2_lat_out[33]
    mask_tag_din0 <= cat(tte1[27..22], tte1[18..13], tte2_lat_out[39..37], tte1[12..0])
    mask_tag_din1 <= cat(
      mask_va_27_22_.replicate(6), mask_va_21_16_.replicate(6), mask_va_15_13_.replicate(3),
      mask_context_.replicate(13)
    )
    masked_ctxt <= mask_tag_dout[12..0]
    parity_mux_din0 <= cat(
      partition_id2, tte2_lat_out[33], tte1[47..28], masked_va_14_9, masked_va_8_3, masked_va_2_0,
      masked_ctxt
    )
    parity_mux_din1 <= cat(
      tte2_lat_out[51..49], tte2_lat_out[48], va_m[47..22], va_m[21..16], va_m[15..13],
      lit(0, width: 13)
    )
    tag_for_parity <= parity_mux_dout
    tag_pgen0_din <= cat(tlc_tag_error_inj, lit(0, width: 1), tag_for_parity[51..28], lit(0, width: 6))
    tag_pgen1_din <= cat(lit(0, width: 2), tag_for_parity[27..0], lit(0, width: 2))
    inv_tag_par_din <= cat(tag_parity_unmasked, tag_parity_masked)
    tag_parity_masked_ <= inv_tag_par_dout[0]
    tag_parity_unmasked_ <= inv_tag_par_dout[1]
    pgen_256m_din <= cat(tag_parity_unmasked_, tag_parity_masked_)
    prty_8k_lower <= pgen_256m_dout[0]
    prty_256m <= pgen_256m_dout[1]
    pgen_va_27_22_din <= cat(va_m[27..22], lit(0, width: 2))
    pgen_va_27_16_din <= cat(va_m[27..22], lit(0, width: 4), va_m[21..16])
    pgen_ctxt0_din <= cat(access_tag_m_12_0, lit(0, width: 3))
    pgen_ctxt1_din <= cat(lit(0, width: 3), access_tag_m_68_56)
    prty_buf_din <= cat(prty_256m, prty_4m, prty_64k, prty_8k, prty_ctxt1, prty_ctxt0)
    tld_prty_ctxt0 <= prty_buf_dout[0]
    tld_prty_ctxt1 <= prty_buf_dout[1]
    tld_prty_8k <= prty_buf_dout[2]
    tld_prty_64k <= prty_buf_dout[3]
    tld_prty_4m <= prty_buf_dout[4]
    tld_prty_256m <= prty_buf_dout[5]
    mx_data_odd_din0 <= cat(lit(0, width: 16), tld_mbi_addr[5], tld_mbi_addr[3], tld_mbi_addr[1])
    mx_data_odd_din1 <= cat(
      bist_data_1[5], bist_data_1[3], bist_data_1[1],
      cat(bist_data_1[7], bist_data_1[5], bist_data_1[3], bist_data_1[1]).replicate(4)
    )
    mx_data_odd_din2 <= cat(
      tag_parity, tte2_lat_out[32], tte2_lat_out[30], tte2_lat_out[28], tte2_lat_out[26],
      tte2_lat_out[24], tte2_lat_out[22], tte2_lat_out[20], tte2_lat_out[18], tte2_lat_out[16],
      tte1[21], tte2_lat_out[13], tte2_lat_out[11], tte2_lat_out[9], tte2_lat_out[8], tte2_lat_out[6],
      tte2_5_0[5], tte2_5_0[3], tte2_5_0[1]
    )
    mx_data_even_din0 <= cat(lit(0, width: 15), tld_mbi_addr[6], tld_mbi_addr[4], tld_mbi_addr[2], tld_mbi_addr[0])
    mx_data_even_din1 <= cat(
      bist_data_1[4], bist_data_1[2], bist_data_1[0],
      cat(bist_data_1[6], bist_data_1[4], bist_data_1[2], bist_data_1[0]).replicate(4)
    )
    mx_data_even_din2 <= cat(
      data_parity, tte2_lat_out[31], tte2_lat_out[29], tte2_lat_out[27], tte2_lat_out[25],
      tte2_lat_out[23], tte2_lat_out[21], tte2_lat_out[19], tte2_lat_out[17], tte2_lat_out[15],
      tte2_lat_out[14], tte2_lat_out[12], tte2_lat_out[10], tte2_lat_out[40], tte2_lat_out[7],
      tte2_lat_out[36], tte2_5_0[4], tte2_5_0[2], tte2_5_0[0]
    )
    dprty0_din <= cat(
      tlc_data_error_inj, tte2_lat_out[40], cat(tte2_lat_out[6], tte2_lat_out[36]), lit(0, width: 1),
      tte2_lat_out[32..22]
    )
    dprty1_din <= cat(tte2_lat_out[21], tte1[21], tte2_lat_out[20..15], tte2_lat_out[14..9], tte2_lat_out[8..7])
    dprty2_din <= cat(tte2_5_0, data_parity_0, data_parity_1)
    va_m <= va_m_lat_dout
    va_m_zdt_din <= va_m[47..16]
    lsu_va_m <= lsu_va_m_buf_dout
    lsu_mmu_va_m <= lsu_mmu_va_m_buf_dout
    bist_lat_din <= cat(
      bist_data_0, mbi_addr, mbi_dtb_write_en, mbi_cambist_run, mbi_repl_write, mbi_dis_clr_ubit,
      mbi_dtb_demap_en, mbi_demap_type
    )
    tld_mbi_demap_type <= bist_lat_dout[1..0]
    tld_mbi_dtb_demap_en <= bist_lat_dout[2]
    tld_mbi_dis_clr_ubit <= bist_lat_dout[3]
    tld_mbi_repl_write <= bist_lat_dout[4]
    tld_mbi_cambist_run <= bist_lat_dout[5]
    tld_mbi_dtb_write_en <= bist_lat_dout[6]
    tld_mbi_addr <= bist_lat_dout[13..7]
    bist_data_1 <= bist_lat_dout[21..14]
    tte2_5_0 <= tte2_lat_out[5..0]
    tte2_34_7 <= tte2_lat_out[33..6]
    tte2_42_38 <= tte2_lat_out[40..36]
    tte2_54_47 <= tte2_lat_out[51..44]
    tte2 <= cat(
      tte2_54_47, lit(0, width: 4), tte2_42_38, lit(0, width: 3), tte2_34_7, lit(0, width: 1),
      tte2_5_0
    )
    access_tag_m_12_0 <= tte2_lat_out[13..1]
    access_tag_m_55_52 <= tte2_lat_out[51..48]
    access_tag_m_68_56 <= tte2_lat_out[26..14]
    access_tag_m <= cat(access_tag_m_68_56, access_tag_m_55_52, lit(0, width: 39), access_tag_m_12_0)
    tld_tag_0_10_0 <= mx_tag1_d_dout[33..23]
    tld_tag_0_18_12 <= mx_tag1_d_dout[40..34]
    tld_tag_0_38_19 <= mx_tag1_d_dout[22..3]
    tld_tag_0_39_39 <= mx_tag1_d_dout[41]
    tld_tag_0_42_40 <= mx_tag1_d_dout[2..0]
    tld_tag_0 <= cat(
      tld_tag_0_42_40, tld_tag_0_39_39, tld_tag_0_38_19, tld_tag_0_18_12, lit(0, width: 1),
      tld_tag_0_10_0
    )
    tld_tag_mask_0_0 <= mx_tag2_d_dout[3]
    tld_tag_mask_1_1 <= mx_tag2_d_dout[4]
    tld_tag_mask_2_2 <= mx_tag2_d_dout[5]
    tld_tag_mask <= cat(tld_tag_mask_2_2, tld_tag_mask_1_1, tld_tag_mask_0_0)
    masked_va_2_0 <= mask_tag_dout[15..13]
    masked_va_8_3 <= mask_tag_dout[21..16]
    masked_va_14_9 <= mask_tag_dout[27..22]
    masked_va <= cat(masked_va_14_9, masked_va_8_3, masked_va_2_0)
    tld_data_0_0 <= mx_data_even_dout[0]
    tld_data_1_1 <= mx_data_odd_dout[0]
    tld_data_2_2 <= mx_data_even_dout[1]
    tld_data_3_3 <= mx_data_odd_dout[1]
    tld_data_4_4 <= mx_data_even_dout[2]
    tld_data_5_5 <= mx_data_odd_dout[2]
    tld_data_6_6 <= mx_data_even_dout[3]
    tld_data_7_7 <= mx_data_odd_dout[3]
    tld_data_8_8 <= mx_data_even_dout[4]
    tld_data_9_9 <= mx_data_odd_dout[4]
    tld_data_10_10 <= mx_data_even_dout[5]
    tld_data_11_11 <= mx_data_odd_dout[5]
    tld_data_12_12 <= mx_data_even_dout[6]
    tld_data_13_13 <= mx_data_odd_dout[6]
    tld_data_14_14 <= mx_data_even_dout[7]
    tld_data_15_15 <= mx_data_odd_dout[7]
    tld_data_16_16 <= mx_data_even_dout[8]
    tld_data_17_17 <= mx_data_odd_dout[8]
    tld_data_18_18 <= mx_data_even_dout[9]
    tld_data_19_19 <= mx_data_odd_dout[9]
    tld_data_20_20 <= mx_data_even_dout[10]
    tld_data_21_21 <= mx_data_odd_dout[10]
    tld_data_22_22 <= mx_data_even_dout[11]
    tld_data_23_23 <= mx_data_odd_dout[11]
    tld_data_24_24 <= mx_data_even_dout[12]
    tld_data_25_25 <= mx_data_odd_dout[12]
    tld_data_26_26 <= mx_data_even_dout[13]
    tld_data_27_27 <= mx_data_odd_dout[13]
    tld_data_28_28 <= mx_data_even_dout[14]
    tld_data_29_29 <= mx_data_odd_dout[14]
    tld_data_30_30 <= mx_data_even_dout[15]
    tld_data_31_31 <= mx_data_odd_dout[15]
    tld_data_32_32 <= mx_data_even_dout[16]
    tld_data_33_33 <= mx_data_odd_dout[16]
    tld_data_34_34 <= mx_data_even_dout[17]
    tld_data_35_35 <= mx_data_odd_dout[17]
    tld_data_36_36 <= mx_data_even_dout[18]
    tld_data_37_37 <= mx_data_odd_dout[18]
    tld_data <= cat(
      tld_data_37_37, tld_data_36_36, tld_data_35_35, tld_data_34_34, tld_data_33_33, tld_data_32_32,
      tld_data_31_31, tld_data_30_30, tld_data_29_29, tld_data_28_28, tld_data_27_27, tld_data_26_26,
      tld_data_25_25, tld_data_24_24, tld_data_23_23, tld_data_22_22, tld_data_21_21, tld_data_20_20,
      tld_data_19_19, tld_data_18_18, tld_data_17_17, tld_data_16_16, tld_data_15_15, tld_data_14_14,
      tld_data_13_13, tld_data_12_12, tld_data_11_11, tld_data_10_10, tld_data_9_9, tld_data_8_8,
      tld_data_7_7, tld_data_6_6, tld_data_5_5, tld_data_4_4, tld_data_3_3, tld_data_2_2,
      tld_data_1_1, tld_data_0_0
    )
  end
end
