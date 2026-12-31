# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_sbd_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_sbd_dp.v:35 (fixed configuration)
class LsuSbdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_sbd_dp"
  end

  input :const_cpuid, width: 3
  input :lsu_va_m, width: 45
  input :exu_lsu_store_data_e, width: 64
  input :fgu_lsu_fst_data_fx1, width: 64
  input :tlb_pgnum_crit, width: 27
  input :tlb_tte_ie_b
  input :sbc_st_int_sel_m
  input :sbc_bst_offset, width: 3
  input :sbc_bst_in_prog_m
  input :sbc_load_bst_addr
  input :sec_st_sz_dw_std_le_b
  input :sec_st_sz_dw_le_not_ie_b
  input :sec_st_sz_dw_be_not_ie_b
  input :sec_st_sz_word_le_not_ie_b
  input :sec_st_sz_word_be_not_ie_b
  input :sec_st_sz_hw_le_not_ie_b
  input :sec_st_sz_hw_be_not_ie_b
  input :sec_st_sz_dw_le_if_ie_b
  input :sec_st_sz_dw_be_if_ie_b
  input :sec_st_sz_word_le_if_ie_b
  input :sec_st_sz_word_be_if_ie_b
  input :sec_st_sz_hw_le_if_ie_b
  input :sec_st_sz_hw_be_if_ie_b
  input :sec_st_sz_byte_b
  input :dcc_tid_m, width: 3
  input :dcc_asi_m, width: 8
  input :dcc_sbd_e_clken
  input :dcc_sbd_m_clken
  input :dcc_std_inst_m
  input :dcc_fp32b_sel_m
  input :dcc_asi_iomap_m
  input :dcc_cache_diag_wr_m
  input :dcc_demap_asi_m
  input :dcc_ldstub_inst_m
  input :stb_cam_data, width: 34
  input :dcs_memref_m
  input :mbi_run
  input :mbi_cambist_run
  input :mbi_wdata, width: 8
  input :mbi_ptag_data
  input :mbi_init_to_zero
  input :mbi_cambist_shift
  output :sbd_st_data_b, width: 64
  output :sbd_st_data2_b, width: 64
  output :sbd_st_datab_b, width: 64
  output :sbd_st_predata_b, width: 48
  output :sbd_st_addr_b, width: 37
  output :stb_st_addr_m, width: 37
  output :stb_st_addr_b, width: 27
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :dff_st_data_m_0_scanin
  wire :dff_st_data_m_0_scanout
  wire :pre_st_data_m, width: 64
  wire :dff_st_data_m_1_scanin
  wire :dff_st_data_m_1_scanout
  wire :ldstub_inst_m_0
  wire :ldstub_inst_m_1
  wire :pre_st_data2_m, width: 64
  wire :st_data_m, width: 64
  wire :dff_st_data_b_0_scanin
  wire :dff_st_data_b_0_scanout
  wire :st_data_b, width: 64
  wire :dff_st_data_b_1_scanin
  wire :dff_st_data_b_1_scanout
  wire :byte0, width: 8
  wire :byte1, width: 8
  wire :byte2, width: 8
  wire :byte3, width: 8
  wire :byte4, width: 8
  wire :byte5, width: 8
  wire :byte6, width: 8
  wire :byte7, width: 8
  wire :st_data_ie0_b, width: 64
  wire :st_data_ie1_b, width: 64
  wire :st_addr_b, width: 37
  wire :bist_data, width: 37
  wire :bst_addr, width: 34
  wire :st_addr_m, width: 37
  wire :dff_st_addr_scanin
  wire :dff_st_addr_scanout
  wire :dff_bst_addr_scanin
  wire :dff_bst_addr_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :dff_st_data_m_0_din0, width: 32
  wire :dff_st_data_m_0_din1, width: 32
  wire :dff_st_data_m_0_dout, width: 32
  wire :dff_st_data_m_1_din0, width: 32
  wire :dff_st_data_m_1_din1, width: 32
  wire :dff_st_data_m_1_dout, width: 32
  wire :ldstub_buf_din, width: 2
  wire :ldstub_buf_dout, width: 2
  wire :ldstub_or_0_din0, width: 32
  wire :ldstub_or_0_din1, width: 32
  wire :ldstub_or_0_dout, width: 32
  wire :ldstub_or_1_din0, width: 32
  wire :ldstub_or_1_din1, width: 32
  wire :ldstub_or_1_dout, width: 32
  wire :mx_data_m_0_din0, width: 32
  wire :mx_data_m_0_din1, width: 32
  wire :mx_data_m_0_din2, width: 32
  wire :mx_data_m_0_din3, width: 32
  wire :mx_data_m_0_dout, width: 32
  wire :mx_data_m_1_din0, width: 32
  wire :mx_data_m_1_din1, width: 32
  wire :mx_data_m_1_din2, width: 32
  wire :mx_data_m_1_din3, width: 32
  wire :mx_data_m_1_dout, width: 32
  wire :dff_st_data_b_0_din, width: 32
  wire :dff_st_data_b_0_dout, width: 32
  wire :dff_st_data_b_1_din, width: 32
  wire :dff_st_data_b_1_dout, width: 32
  wire :st_predata_buf_0_din, width: 16
  wire :st_predata_buf_0_dout, width: 16
  wire :st_predata_buf_1_din, width: 32
  wire :st_predata_buf_1_dout, width: 32
  wire :mx_ie0_0_din0, width: 32
  wire :mx_ie0_0_din1, width: 32
  wire :mx_ie0_0_din2, width: 32
  wire :mx_ie0_0_din3, width: 32
  wire :mx_ie0_0_din4, width: 32
  wire :mx_ie0_0_din5, width: 32
  wire :mx_ie0_0_din6, width: 32
  wire :mx_ie0_0_din7, width: 32
  wire :mx_ie0_0_dout, width: 32
  wire :mx_ie0_1_din0, width: 32
  wire :mx_ie0_1_din1, width: 32
  wire :mx_ie0_1_din2, width: 32
  wire :mx_ie0_1_din3, width: 32
  wire :mx_ie0_1_din4, width: 32
  wire :mx_ie0_1_din5, width: 32
  wire :mx_ie0_1_din6, width: 32
  wire :mx_ie0_1_din7, width: 32
  wire :mx_ie0_1_dout, width: 32
  wire :mx_ie1_0_din0, width: 32
  wire :mx_ie1_0_din1, width: 32
  wire :mx_ie1_0_din2, width: 32
  wire :mx_ie1_0_din3, width: 32
  wire :mx_ie1_0_din4, width: 32
  wire :mx_ie1_0_din5, width: 32
  wire :mx_ie1_0_din6, width: 32
  wire :mx_ie1_0_din7, width: 32
  wire :mx_ie1_0_dout, width: 32
  wire :mx_ie1_1_din0, width: 32
  wire :mx_ie1_1_din1, width: 32
  wire :mx_ie1_1_din2, width: 32
  wire :mx_ie1_1_din3, width: 32
  wire :mx_ie1_1_din4, width: 32
  wire :mx_ie1_1_din5, width: 32
  wire :mx_ie1_1_din6, width: 32
  wire :mx_ie1_1_din7, width: 32
  wire :mx_ie1_1_dout, width: 32
  wire :mx_endian_0_din0, width: 32
  wire :mx_endian_0_din1, width: 32
  wire :mx_endian_0_dout, width: 32
  wire :mx_endian_1_din0, width: 32
  wire :mx_endian_1_din1, width: 32
  wire :mx_endian_1_dout, width: 32
  wire :st_data_buf_0_din, width: 32
  wire :st_data_buf_0_dout, width: 32
  wire :st_data_buf_1_din, width: 32
  wire :st_data_buf_1_dout, width: 32
  wire :mx_bist_0_din0, width: 32
  wire :mx_bist_0_din1, width: 32
  wire :mx_bist_0_dout, width: 32
  wire :mx_bist_1_din0, width: 32
  wire :mx_bist_1_din1, width: 32
  wire :mx_bist_1_dout, width: 32
  wire :sbd_bist_mux_din0, width: 37
  wire :sbd_bist_mux_din1, width: 37
  wire :sbd_bist_mux_din2, width: 37
  wire :sbd_bist_mux_din3, width: 37
  wire :sbd_bist_mux_dout, width: 37
  wire :st_addr_mux_din1, width: 37
  wire :st_addr_mux_din2, width: 37
  wire :st_addr_mux_din3, width: 37
  wire :st_addr_mux_din4, width: 37
  wire :st_addr_mux_dout, width: 37
  wire :dff_st_addr_dout, width: 37
  wire :st_addr_b_buf_dout, width: 37
  wire :stb_st_addr_b_buf_din, width: 27
  wire :stb_st_addr_b_buf_dout, width: 27
  wire :dff_bst_addr_dout, width: 34

  instance :test_rep0, LsuSbdDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :dff_st_data_m_0, LsuSbdDpMsffMacroMuxAopePorts2Stack32cWidth32
  port :dff_st_data_m_0_din0 => [:dff_st_data_m_0, :din0]
  port :dff_st_data_m_0_din1 => [:dff_st_data_m_0, :din1]
  port :dcc_std_inst_m => [:dff_st_data_m_0, :sel0]
  port :l2clk => [:dff_st_data_m_0, :clk]
  port :dcc_sbd_e_clken => [:dff_st_data_m_0, :en]
  port :se => [:dff_st_data_m_0, :se]
  port :dff_st_data_m_0_scanin => [:dff_st_data_m_0, :scan_in]
  port :siclk => [:dff_st_data_m_0, :siclk]
  port :soclk => [:dff_st_data_m_0, :soclk]
  port :pce_ov => [:dff_st_data_m_0, :pce_ov]
  port :stop => [:dff_st_data_m_0, :stop]
  port [:dff_st_data_m_0, :dout] => :dff_st_data_m_0_dout
  port [:dff_st_data_m_0, :scan_out] => :dff_st_data_m_0_scanout

  instance :dff_st_data_m_1, LsuSbdDpMsffMacroMuxAopePorts2Stack32cWidth32
  port :dff_st_data_m_1_din0 => [:dff_st_data_m_1, :din0]
  port :dff_st_data_m_1_din1 => [:dff_st_data_m_1, :din1]
  port :dcc_std_inst_m => [:dff_st_data_m_1, :sel0]
  port :l2clk => [:dff_st_data_m_1, :clk]
  port :dcc_sbd_e_clken => [:dff_st_data_m_1, :en]
  port :se => [:dff_st_data_m_1, :se]
  port :dff_st_data_m_1_scanin => [:dff_st_data_m_1, :scan_in]
  port :siclk => [:dff_st_data_m_1, :siclk]
  port :soclk => [:dff_st_data_m_1, :soclk]
  port :pce_ov => [:dff_st_data_m_1, :pce_ov]
  port :stop => [:dff_st_data_m_1, :stop]
  port [:dff_st_data_m_1, :dout] => :dff_st_data_m_1_dout
  port [:dff_st_data_m_1, :scan_out] => :dff_st_data_m_1_scanout

  instance :ldstub_buf, LsuSbdDpBuffMacroRep1Width2
  port :ldstub_buf_din => [:ldstub_buf, :din]
  port [:ldstub_buf, :dout] => :ldstub_buf_dout

  instance :ldstub_or_0, LsuSbdDpOrMacroPorts2Stack32cWidth32
  port :ldstub_or_0_din0 => [:ldstub_or_0, :din0]
  port :ldstub_or_0_din1 => [:ldstub_or_0, :din1]
  port [:ldstub_or_0, :dout] => :ldstub_or_0_dout

  instance :ldstub_or_1, LsuSbdDpOrMacroPorts2Stack32cWidth32
  port :ldstub_or_1_din0 => [:ldstub_or_1, :din0]
  port :ldstub_or_1_din1 => [:ldstub_or_1, :din1]
  port [:ldstub_or_1, :dout] => :ldstub_or_1_dout

  instance :mx_data_m_0, LsuSbdDpMuxMacroMuxAopePorts4Stack32cWidth32
  port :mx_data_m_0_din0 => [:mx_data_m_0, :din0]
  port :mx_data_m_0_din1 => [:mx_data_m_0, :din1]
  port :mx_data_m_0_din2 => [:mx_data_m_0, :din2]
  port :mx_data_m_0_din3 => [:mx_data_m_0, :din3]
  port :dcc_demap_asi_m => [:mx_data_m_0, :sel0]
  port :sbc_st_int_sel_m => [:mx_data_m_0, :sel1]
  port :dcc_fp32b_sel_m => [:mx_data_m_0, :sel2]
  port [:mx_data_m_0, :dout] => :mx_data_m_0_dout

  instance :mx_data_m_1, LsuSbdDpMuxMacroMuxAopePorts4Stack32cWidth32
  port :mx_data_m_1_din0 => [:mx_data_m_1, :din0]
  port :mx_data_m_1_din1 => [:mx_data_m_1, :din1]
  port :mx_data_m_1_din2 => [:mx_data_m_1, :din2]
  port :mx_data_m_1_din3 => [:mx_data_m_1, :din3]
  port :dcc_demap_asi_m => [:mx_data_m_1, :sel0]
  port :sbc_st_int_sel_m => [:mx_data_m_1, :sel1]
  port :dcc_fp32b_sel_m => [:mx_data_m_1, :sel2]
  port [:mx_data_m_1, :dout] => :mx_data_m_1_dout

  instance :dff_st_data_b_0, LsuSbdDpMsffMacroStack32cWidth32
  port :dff_st_data_b_0_din => [:dff_st_data_b_0, :din]
  port :l2clk => [:dff_st_data_b_0, :clk]
  port :dcc_sbd_m_clken => [:dff_st_data_b_0, :en]
  port :se => [:dff_st_data_b_0, :se]
  port :dff_st_data_b_0_scanin => [:dff_st_data_b_0, :scan_in]
  port :siclk => [:dff_st_data_b_0, :siclk]
  port :soclk => [:dff_st_data_b_0, :soclk]
  port :pce_ov => [:dff_st_data_b_0, :pce_ov]
  port :stop => [:dff_st_data_b_0, :stop]
  port [:dff_st_data_b_0, :dout] => :dff_st_data_b_0_dout
  port [:dff_st_data_b_0, :scan_out] => :dff_st_data_b_0_scanout

  instance :dff_st_data_b_1, LsuSbdDpMsffMacroStack32cWidth32
  port :dff_st_data_b_1_din => [:dff_st_data_b_1, :din]
  port :l2clk => [:dff_st_data_b_1, :clk]
  port :dcc_sbd_m_clken => [:dff_st_data_b_1, :en]
  port :se => [:dff_st_data_b_1, :se]
  port :dff_st_data_b_1_scanin => [:dff_st_data_b_1, :scan_in]
  port :siclk => [:dff_st_data_b_1, :siclk]
  port :soclk => [:dff_st_data_b_1, :soclk]
  port :pce_ov => [:dff_st_data_b_1, :pce_ov]
  port :stop => [:dff_st_data_b_1, :stop]
  port [:dff_st_data_b_1, :dout] => :dff_st_data_b_1_dout
  port [:dff_st_data_b_1, :scan_out] => :dff_st_data_b_1_scanout

  instance :st_predata_buf_0, LsuSbdDpBuffMacroRep1Stack32cWidth16
  port :st_predata_buf_0_din => [:st_predata_buf_0, :din]
  port [:st_predata_buf_0, :dout] => :st_predata_buf_0_dout

  instance :st_predata_buf_1, LsuSbdDpBuffMacroRep1Stack32cWidth32
  port :st_predata_buf_1_din => [:st_predata_buf_1, :din]
  port [:st_predata_buf_1, :dout] => :st_predata_buf_1_dout

  instance :mx_ie0_0, LsuSbdDpMuxMacroMuxAonpePorts8Stack32cWidth32
  port :mx_ie0_0_din0 => [:mx_ie0_0, :din0]
  port :sec_st_sz_dw_std_le_b => [:mx_ie0_0, :sel0]
  port :mx_ie0_0_din1 => [:mx_ie0_0, :din1]
  port :sec_st_sz_dw_le_not_ie_b => [:mx_ie0_0, :sel1]
  port :mx_ie0_0_din2 => [:mx_ie0_0, :din2]
  port :sec_st_sz_dw_be_not_ie_b => [:mx_ie0_0, :sel2]
  port :mx_ie0_0_din3 => [:mx_ie0_0, :din3]
  port :sec_st_sz_word_le_not_ie_b => [:mx_ie0_0, :sel3]
  port :mx_ie0_0_din4 => [:mx_ie0_0, :din4]
  port :sec_st_sz_word_be_not_ie_b => [:mx_ie0_0, :sel4]
  port :mx_ie0_0_din5 => [:mx_ie0_0, :din5]
  port :sec_st_sz_hw_le_not_ie_b => [:mx_ie0_0, :sel5]
  port :mx_ie0_0_din6 => [:mx_ie0_0, :din6]
  port :sec_st_sz_hw_be_not_ie_b => [:mx_ie0_0, :sel6]
  port :mx_ie0_0_din7 => [:mx_ie0_0, :din7]
  port :sec_st_sz_byte_b => [:mx_ie0_0, :sel7]
  port [:mx_ie0_0, :dout] => :mx_ie0_0_dout

  instance :mx_ie0_1, LsuSbdDpMuxMacroMuxAonpePorts8Stack32cWidth32
  port :mx_ie0_1_din0 => [:mx_ie0_1, :din0]
  port :sec_st_sz_dw_std_le_b => [:mx_ie0_1, :sel0]
  port :mx_ie0_1_din1 => [:mx_ie0_1, :din1]
  port :sec_st_sz_dw_le_not_ie_b => [:mx_ie0_1, :sel1]
  port :mx_ie0_1_din2 => [:mx_ie0_1, :din2]
  port :sec_st_sz_dw_be_not_ie_b => [:mx_ie0_1, :sel2]
  port :mx_ie0_1_din3 => [:mx_ie0_1, :din3]
  port :sec_st_sz_word_le_not_ie_b => [:mx_ie0_1, :sel3]
  port :mx_ie0_1_din4 => [:mx_ie0_1, :din4]
  port :sec_st_sz_word_be_not_ie_b => [:mx_ie0_1, :sel4]
  port :mx_ie0_1_din5 => [:mx_ie0_1, :din5]
  port :sec_st_sz_hw_le_not_ie_b => [:mx_ie0_1, :sel5]
  port :mx_ie0_1_din6 => [:mx_ie0_1, :din6]
  port :sec_st_sz_hw_be_not_ie_b => [:mx_ie0_1, :sel6]
  port :mx_ie0_1_din7 => [:mx_ie0_1, :din7]
  port :sec_st_sz_byte_b => [:mx_ie0_1, :sel7]
  port [:mx_ie0_1, :dout] => :mx_ie0_1_dout

  instance :mx_ie1_0, LsuSbdDpMuxMacroMuxAonpePorts8Stack32cWidth32
  port :mx_ie1_0_din0 => [:mx_ie1_0, :din0]
  port :sec_st_sz_dw_std_le_b => [:mx_ie1_0, :sel0]
  port :mx_ie1_0_din1 => [:mx_ie1_0, :din1]
  port :sec_st_sz_dw_le_if_ie_b => [:mx_ie1_0, :sel1]
  port :mx_ie1_0_din2 => [:mx_ie1_0, :din2]
  port :sec_st_sz_dw_be_if_ie_b => [:mx_ie1_0, :sel2]
  port :mx_ie1_0_din3 => [:mx_ie1_0, :din3]
  port :sec_st_sz_word_le_if_ie_b => [:mx_ie1_0, :sel3]
  port :mx_ie1_0_din4 => [:mx_ie1_0, :din4]
  port :sec_st_sz_word_be_if_ie_b => [:mx_ie1_0, :sel4]
  port :mx_ie1_0_din5 => [:mx_ie1_0, :din5]
  port :sec_st_sz_hw_le_if_ie_b => [:mx_ie1_0, :sel5]
  port :mx_ie1_0_din6 => [:mx_ie1_0, :din6]
  port :sec_st_sz_hw_be_if_ie_b => [:mx_ie1_0, :sel6]
  port :mx_ie1_0_din7 => [:mx_ie1_0, :din7]
  port :sec_st_sz_byte_b => [:mx_ie1_0, :sel7]
  port [:mx_ie1_0, :dout] => :mx_ie1_0_dout

  instance :mx_ie1_1, LsuSbdDpMuxMacroMuxAonpePorts8Stack32cWidth32
  port :mx_ie1_1_din0 => [:mx_ie1_1, :din0]
  port :sec_st_sz_dw_std_le_b => [:mx_ie1_1, :sel0]
  port :mx_ie1_1_din1 => [:mx_ie1_1, :din1]
  port :sec_st_sz_dw_le_if_ie_b => [:mx_ie1_1, :sel1]
  port :mx_ie1_1_din2 => [:mx_ie1_1, :din2]
  port :sec_st_sz_dw_be_if_ie_b => [:mx_ie1_1, :sel2]
  port :mx_ie1_1_din3 => [:mx_ie1_1, :din3]
  port :sec_st_sz_word_le_if_ie_b => [:mx_ie1_1, :sel3]
  port :mx_ie1_1_din4 => [:mx_ie1_1, :din4]
  port :sec_st_sz_word_be_if_ie_b => [:mx_ie1_1, :sel4]
  port :mx_ie1_1_din5 => [:mx_ie1_1, :din5]
  port :sec_st_sz_hw_le_if_ie_b => [:mx_ie1_1, :sel5]
  port :mx_ie1_1_din6 => [:mx_ie1_1, :din6]
  port :sec_st_sz_hw_be_if_ie_b => [:mx_ie1_1, :sel6]
  port :mx_ie1_1_din7 => [:mx_ie1_1, :din7]
  port :sec_st_sz_byte_b => [:mx_ie1_1, :sel7]
  port [:mx_ie1_1, :dout] => :mx_ie1_1_dout

  instance :mx_endian_0, LsuSbdDpMuxMacroMuxPgpePorts2Stack32cWidth32
  port :mx_endian_0_din0 => [:mx_endian_0, :din0]
  port :mx_endian_0_din1 => [:mx_endian_0, :din1]
  port :tlb_tte_ie_b => [:mx_endian_0, :sel0]
  port [:mx_endian_0, :dout] => :mx_endian_0_dout

  instance :mx_endian_1, LsuSbdDpMuxMacroMuxPgpePorts2Stack32cWidth32
  port :mx_endian_1_din0 => [:mx_endian_1, :din0]
  port :mx_endian_1_din1 => [:mx_endian_1, :din1]
  port :tlb_tte_ie_b => [:mx_endian_1, :sel0]
  port [:mx_endian_1, :dout] => :mx_endian_1_dout

  instance :st_data_buf_0, LsuSbdDpBuffMacroDbuff16xRep1Stack32cWidth32
  port :st_data_buf_0_din => [:st_data_buf_0, :din]
  port [:st_data_buf_0, :dout] => :st_data_buf_0_dout

  instance :st_data_buf_1, LsuSbdDpBuffMacroDbuff16xRep1Stack32cWidth32
  port :st_data_buf_1_din => [:st_data_buf_1, :din]
  port [:st_data_buf_1, :dout] => :st_data_buf_1_dout

  instance :mx_bist_0, LsuSbdDpMuxMacroMuxAopePorts2Stack32cWidth32
  port :mx_bist_0_din0 => [:mx_bist_0, :din0]
  port :mx_bist_0_din1 => [:mx_bist_0, :din1]
  port :mbi_run => [:mx_bist_0, :sel0]
  port [:mx_bist_0, :dout] => :mx_bist_0_dout

  instance :mx_bist_1, LsuSbdDpMuxMacroMuxAopePorts2Stack32cWidth32
  port :mx_bist_1_din0 => [:mx_bist_1, :din0]
  port :mx_bist_1_din1 => [:mx_bist_1, :din1]
  port :mbi_run => [:mx_bist_1, :sel0]
  port [:mx_bist_1, :dout] => :mx_bist_1_dout

  instance :sbd_bist_mux, LsuSbdDpMuxMacroLeft1MuxAopePorts4Stack38lWidth37
  port :sbd_bist_mux_din0 => [:sbd_bist_mux, :din0]
  port :sbd_bist_mux_din1 => [:sbd_bist_mux, :din1]
  port :sbd_bist_mux_din2 => [:sbd_bist_mux, :din2]
  port :sbd_bist_mux_din3 => [:sbd_bist_mux, :din3]
  port :mbi_init_to_zero => [:sbd_bist_mux, :sel0]
  port :mbi_cambist_shift => [:sbd_bist_mux, :sel1]
  port :mbi_cambist_run => [:sbd_bist_mux, :sel2]
  port [:sbd_bist_mux, :dout] => :sbd_bist_mux_dout

  instance :st_addr_mux, LsuSbdDpMuxMacroDmux8xLeft1MuxAopePorts5Stack38lWidth37
  port :bist_data => [:st_addr_mux, :din0]
  port :st_addr_mux_din1 => [:st_addr_mux, :din1]
  port :st_addr_mux_din2 => [:st_addr_mux, :din2]
  port :st_addr_mux_din3 => [:st_addr_mux, :din3]
  port :st_addr_mux_din4 => [:st_addr_mux, :din4]
  port :mbi_run => [:st_addr_mux, :sel0]
  port :sbc_bst_in_prog_m => [:st_addr_mux, :sel1]
  port :dcc_asi_iomap_m => [:st_addr_mux, :sel2]
  port :dcc_cache_diag_wr_m => [:st_addr_mux, :sel3]
  port [:st_addr_mux, :dout] => :st_addr_mux_dout

  instance :dff_st_addr, LsuSbdDpMsffMacroLeft1Stack38lWidth37
  port :st_addr_m => [:dff_st_addr, :din]
  port :l2clk => [:dff_st_addr, :clk]
  port :dcs_memref_m => [:dff_st_addr, :en]
  port :se => [:dff_st_addr, :se]
  port :dff_st_addr_scanin => [:dff_st_addr, :scan_in]
  port :siclk => [:dff_st_addr, :siclk]
  port :soclk => [:dff_st_addr, :soclk]
  port :pce_ov => [:dff_st_addr, :pce_ov]
  port :stop => [:dff_st_addr, :stop]
  port [:dff_st_addr, :dout] => :dff_st_addr_dout
  port [:dff_st_addr, :scan_out] => :dff_st_addr_scanout

  instance :st_addr_b_buf, LsuSbdDpBuffMacroLeft1Rep1Stack38lWidth37
  port :st_addr_b => [:st_addr_b_buf, :din]
  port [:st_addr_b_buf, :dout] => :st_addr_b_buf_dout

  instance :stb_st_addr_b_buf, LsuSbdDpBuffMacroLeft10Rep1Stack40cWidth27
  port :stb_st_addr_b_buf_din => [:stb_st_addr_b_buf, :din]
  port [:stb_st_addr_b_buf, :dout] => :stb_st_addr_b_buf_dout

  instance :dff_bst_addr, LsuSbdDpMsffMacroLeft4Minbuff1Stack38lWidth34
  port :stb_cam_data => [:dff_bst_addr, :din]
  port :l2clk => [:dff_bst_addr, :clk]
  port :sbc_load_bst_addr => [:dff_bst_addr, :en]
  port :se => [:dff_bst_addr, :se]
  port :dff_bst_addr_scanin => [:dff_bst_addr, :scan_in]
  port :siclk => [:dff_bst_addr, :siclk]
  port :soclk => [:dff_bst_addr, :soclk]
  port :pce_ov => [:dff_bst_addr, :pce_ov]
  port :stop => [:dff_bst_addr, :stop]
  port [:dff_bst_addr, :dout] => :dff_bst_addr_dout
  port [:dff_bst_addr, :scan_out] => :dff_bst_addr_scanout

  behavior do
    stop <= lit(0, width: 1)
    byte0 <= dff_st_data_b_1_dout[7..0]
    byte1 <= dff_st_data_b_1_dout[15..8]
    byte2 <= dff_st_data_b_1_dout[23..16]
    byte3 <= dff_st_data_b_1_dout[31..24]
    byte4 <= dff_st_data_b_0_dout[7..0]
    byte5 <= dff_st_data_b_0_dout[15..8]
    byte6 <= dff_st_data_b_0_dout[23..16]
    byte7 <= dff_st_data_b_0_dout[31..24]
    stb_st_addr_m <= st_addr_m
    dff_st_data_m_0_scanin <= scan_in
    dff_st_data_m_1_scanin <= dff_st_data_m_0_scanout
    dff_st_data_b_0_scanin <= dff_st_data_m_1_scanout
    dff_st_data_b_1_scanin <= dff_st_data_b_0_scanout
    dff_st_addr_scanin <= dff_st_data_b_1_scanout
    dff_bst_addr_scanin <= dff_st_addr_scanout
    scan_out <= dff_bst_addr_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    dff_st_data_m_0_din0 <= dff_st_data_m_1_dout
    dff_st_data_m_0_din1 <= exu_lsu_store_data_e[63..32]
    dff_st_data_m_1_din0 <= exu_lsu_store_data_e[31..0]
    dff_st_data_m_1_din1 <= exu_lsu_store_data_e[31..0]
    ldstub_buf_din <= dcc_ldstub_inst_m.replicate(2)
    ldstub_inst_m_1 <= ldstub_buf_dout[0]
    ldstub_inst_m_0 <= ldstub_buf_dout[1]
    ldstub_or_0_din0 <= dff_st_data_m_0_dout
    ldstub_or_0_din1 <= ldstub_inst_m_0.replicate(32)
    ldstub_or_1_din0 <= dff_st_data_m_1_dout
    ldstub_or_1_din1 <= ldstub_inst_m_1.replicate(32)
    mx_data_m_0_din0 <= cat(lit(0, width: 16), lsu_va_m[44..29])
    mx_data_m_0_din1 <= ldstub_or_0_dout
    mx_data_m_0_din2 <= fgu_lsu_fst_data_fx1[63..32]
    mx_data_m_0_din3 <= fgu_lsu_fst_data_fx1[63..32]
    mx_data_m_1_din0 <= cat(lsu_va_m[28..0], lit(0, width: 3))
    mx_data_m_1_din1 <= ldstub_or_1_dout
    mx_data_m_1_din2 <= fgu_lsu_fst_data_fx1[63..32]
    mx_data_m_1_din3 <= fgu_lsu_fst_data_fx1[31..0]
    dff_st_data_b_0_din <= mx_data_m_0_dout
    dff_st_data_b_1_din <= mx_data_m_1_dout
    st_predata_buf_0_din <= dff_st_data_b_0_dout[15..0]
    st_predata_buf_1_din <= dff_st_data_b_1_dout
    mx_ie0_0_din0 <= cat(byte4, byte5, byte6, byte7)
    mx_ie0_0_din1 <= cat(byte0, byte1, byte2, byte3)
    mx_ie0_0_din2 <= cat(byte7, byte6, byte5, byte4)
    mx_ie0_0_din3 <= cat(byte0, byte1, byte2, byte3)
    mx_ie0_0_din4 <= cat(byte3, byte2, byte1, byte0)
    mx_ie0_0_din5 <= cat(byte0, byte1, byte0, byte1)
    mx_ie0_0_din6 <= cat(byte1, byte0, byte1, byte0)
    mx_ie0_0_din7 <= cat(byte0, byte0, byte0, byte0)
    mx_ie0_1_din0 <= cat(byte0, byte1, byte2, byte3)
    mx_ie0_1_din1 <= cat(byte4, byte5, byte6, byte7)
    mx_ie0_1_din2 <= cat(byte3, byte2, byte1, byte0)
    mx_ie0_1_din3 <= cat(byte0, byte1, byte2, byte3)
    mx_ie0_1_din4 <= cat(byte3, byte2, byte1, byte0)
    mx_ie0_1_din5 <= cat(byte0, byte1, byte0, byte1)
    mx_ie0_1_din6 <= cat(byte1, byte0, byte1, byte0)
    mx_ie0_1_din7 <= cat(byte0, byte0, byte0, byte0)
    mx_ie1_0_din0 <= cat(byte4, byte5, byte6, byte7)
    mx_ie1_0_din1 <= cat(byte0, byte1, byte2, byte3)
    mx_ie1_0_din2 <= cat(byte7, byte6, byte5, byte4)
    mx_ie1_0_din3 <= cat(byte0, byte1, byte2, byte3)
    mx_ie1_0_din4 <= cat(byte3, byte2, byte1, byte0)
    mx_ie1_0_din5 <= cat(byte0, byte1, byte0, byte1)
    mx_ie1_0_din6 <= cat(byte1, byte0, byte1, byte0)
    mx_ie1_0_din7 <= cat(byte0, byte0, byte0, byte0)
    mx_ie1_1_din0 <= cat(byte0, byte1, byte2, byte3)
    mx_ie1_1_din1 <= cat(byte4, byte5, byte6, byte7)
    mx_ie1_1_din2 <= cat(byte3, byte2, byte1, byte0)
    mx_ie1_1_din3 <= cat(byte0, byte1, byte2, byte3)
    mx_ie1_1_din4 <= cat(byte3, byte2, byte1, byte0)
    mx_ie1_1_din5 <= cat(byte0, byte1, byte0, byte1)
    mx_ie1_1_din6 <= cat(byte1, byte0, byte1, byte0)
    mx_ie1_1_din7 <= cat(byte0, byte0, byte0, byte0)
    mx_endian_0_din0 <= mx_ie1_0_dout
    mx_endian_0_din1 <= mx_ie0_0_dout
    mx_endian_1_din0 <= mx_ie1_1_dout
    mx_endian_1_din1 <= mx_ie0_1_dout
    st_data_buf_0_din <= mx_endian_0_dout
    st_data_buf_1_din <= mx_endian_1_dout
    mx_bist_0_din0 <= mbi_wdata.replicate(4)
    mx_bist_0_din1 <= st_data_buf_0_dout
    mx_bist_1_din0 <= mbi_wdata.replicate(4)
    mx_bist_1_din1 <= st_data_buf_1_dout
    sbd_bist_mux_din0 <= lit(1, width: 37)
    sbd_bist_mux_din1 <= cat(st_addr_b[35..0], lit(0, width: 1))
    sbd_bist_mux_din2 <= mbi_ptag_data.replicate(37)
    sbd_bist_mux_din3 <= cat(mbi_wdata.replicate(4), mbi_wdata[7..3])
    bist_data <= sbd_bist_mux_dout
    st_addr_mux_din1 <= cat(bst_addr, sbc_bst_offset)
    st_addr_mux_din2 <= cat(lit(144, width: 8), const_cpuid, dcc_tid_m, dcc_asi_m, lsu_va_m[14..0])
    st_addr_mux_din3 <= cat(dff_st_data_m_1_dout[30..2], lsu_va_m[7..0])
    st_addr_mux_din4 <= cat(tlb_pgnum_crit, lsu_va_m[9..0])
    st_addr_m <= st_addr_mux_dout
    st_addr_b <= dff_st_addr_dout
    sbd_st_addr_b <= st_addr_b_buf_dout
    stb_st_addr_b_buf_din <= st_addr_b[36..10]
    stb_st_addr_b <= stb_st_addr_b_buf_dout
    bst_addr <= dff_bst_addr_dout
    pre_st_data_m <= cat(dff_st_data_m_0_dout, dff_st_data_m_1_dout)
    pre_st_data2_m <= cat(ldstub_or_0_dout, ldstub_or_1_dout)
    st_data_m <= cat(mx_data_m_0_dout, mx_data_m_1_dout)
    st_data_b <= cat(dff_st_data_b_0_dout, dff_st_data_b_1_dout)
    sbd_st_predata_b <= cat(st_predata_buf_0_dout, st_predata_buf_1_dout)
    st_data_ie0_b <= cat(mx_ie0_0_dout, mx_ie0_1_dout)
    st_data_ie1_b <= cat(mx_ie1_0_dout, mx_ie1_1_dout)
    sbd_st_data_b <= cat(mx_endian_0_dout, mx_endian_1_dout)
    sbd_st_data2_b <= cat(st_data_buf_0_dout, st_data_buf_1_dout)
    sbd_st_datab_b <= cat(mx_bist_0_dout, mx_bist_1_dout)
  end
end
