# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_tlb_tl_64x59_cust.v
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

# libs/n2sram/tlbs/n2_tlb_tl_64x59_cust_l/n2_tlb_tl_64x59_cust/rtl/n2_tlb_tl_64x59_cust.v:35 (fixed configuration)
class N2TlbTl64x59Cust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_tlb_tl_64x59_cust"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :pce
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  input :tcu_array_wr_inhibit
  input :tcu_scan_en
  input :disable_clear_ubit
  output :scan_out
  input :tlb_bypass
  input :tlb_wr_vld
  input :tlb_rd_vld
  input :tlb_cam_vld
  input :tlb_rw_index, width: 6
  input :tlb_rw_index_vld
  input :tlb_demap
  input :tlb_demap_context
  input :tlb_demap_all
  input :tlb_demap_real
  input :tte_tag, width: 66
  input :tte_ubit
  input :tte_page_size_mask, width: 3
  input :tte_data, width: 38
  input :tlb_va, width: 2
  input :cache_ptag_w0, width: 29
  input :cache_ptag_w1, width: 29
  input :cache_ptag_w2, width: 29
  input :cache_ptag_w3, width: 29
  input :cache_ptag_w4, width: 29
  input :cache_ptag_w5, width: 29
  input :cache_ptag_w6, width: 29
  input :cache_ptag_w7, width: 29
  input :cache_set_vld, width: 8
  output :cache_way_hit, width: 8
  output :cache_hit
  output :tlb_cam_hit
  output :tlb_cam_mhit
  output :tlb_context0_hit
  output :tlb_pgnum_crit, width: 27
  output :tlb_pgnum, width: 27
  output :tlb_tte_data, width: 38
  output :tlb_tte_tag, width: 66
  output :tlb_tte_u_bit
  output :tlb_tte_data_parity

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk_in
  wire :l1clk_free
  wire :cam_ctl_lat_scanin, width: 74
  wire :cam_ctl_lat_scanout, width: 74
  wire :tte_tag_1, width: 66
  wire :tte_ubit_1
  wire :tlb_wr_1_in_unused
  wire :tlb_rd_1_unused
  wire :tlb_cam_1_in
  wire :demap_1_in
  wire :demap_context_1
  wire :demap_all_1
  wire :demap_real_1
  wire :lat_l_unused, width: 74
  wire :tte_tag_1_dout, width: 66
  wire :tte_ubit_1_unused
  wire :tlb_wr_1_in_dout
  wire :tlb_rd_1_in_dout
  wire :tlb_cam_1_in_dout
  wire :demap_1_in_unused
  wire :demap_context_1_unused
  wire :demap_all_1_unused
  wire :demap_real_1_unused
  wire :dout_l_unused, width: 74
  wire :demap_page_1_unused
  wire :wr_inhibit_
  wire :tlb_wr_1_dout
  wire :tlb_rd_1_dout
  wire :tlb_cam_1
  wire :tlb_cam_1_dout
  wire :demap_1
  wire :page_size_mask_reg_scanin, width: 3
  wire :page_size_mask_reg_scanout, width: 3
  wire :tte_page_size_mask_1, width: 3
  wire :disable_clear_ubit_reg_scanin
  wire :disable_clear_ubit_reg_scanout
  wire :disable_clear_ubit_1_in
  wire :disable_clear_ubit_1
  wire :tlb_bypass_reg_scanin
  wire :tlb_bypass_reg_scanout
  wire :tlb_bypass_1
  wire :vaddr_reg_scanin, width: 2
  wire :vaddr_reg_scanout, width: 2
  wire :va_1, width: 2
  wire :tte_data_reg_scanin, width: 38
  wire :tte_data_reg_scanout, width: 38
  wire :tte_data_1, width: 38
  wire :tlb_replacement_index, width: 6
  wire :rw_index_0, width: 6
  wire :rw_index_reg_scanin, width: 6
  wire :rw_index_reg_scanout, width: 6
  wire :rw_index_1, width: 6
  wire :rw_index_vld_reg_scanin
  wire :rw_index_vld_reg_scanout
  wire :rw_index_vld_unused
  wire :pa_1, width: 29
  wire :tlb_cam_hit_1
  wire :l1clk_out
  wire :tlb_cam_hit_reg_scanin, width: 3
  wire :tlb_cam_hit_reg_scanout, width: 3
  wire :multiple_match
  wire :context0_hit
  wire :tlb_cam_mhit_b
  wire :pa_reg_scanin, width: 27
  wire :pa_reg_scanout, width: 27
  wire :pa_2, width: 27
  wire :tte_data_out_reg_scanin, width: 38
  wire :tte_data_out_reg_scanout, width: 38
  wire :rd_tte_data, width: 38
  wire :rd_tte_tag, width: 66
  wire :rd_tte_tag_b, width: 66
  wire :tte_tag_out_reg_scanin, width: 66
  wire :tte_tag_out_reg_scanout, width: 66
  wire :tlb_tte_tag_b, width: 66
  wire :rd_tte_u_bit
  wire :rd_tte_u_bit_b
  wire :tte_u_bit_out_reg_scanin
  wire :tte_u_bit_out_reg_scanout
  wire :tlb_tte_u_bit_b
  wire :cache_way_hit_in, width: 8
  wire :cache_way_hit_in_b, width: 8
  wire :cache_way_hit_reg_scanin, width: 8
  wire :cache_way_hit_reg_scanout, width: 8
  wire :cache_way_hit_b, width: 8
  wire :data_parity_0
  wire :mm_debug_reg_scanin, width: 4
  wire :mm_debug_reg_scanout, width: 4
  wire :mm_debug, width: 4
  wire :tag_read_mux_control
  wire :vss
  wire :vdd
  wire :cam_ctl_lat_d, width: 74
  wire :cam_ctl_lat_mq, width: 74
  wire :cam_ctl_lat_mq_l, width: 74
  wire :cam_ctl_lat_scan_out, width: 74
  wire :cam_ctl_lat_q, width: 74
  wire :cam_ctl_lat_q_l, width: 74
  wire :page_size_mask_reg_dout, width: 3
  wire :page_size_mask_reg_scan_out, width: 3
  wire :vaddr_reg_dout, width: 2
  wire :vaddr_reg_scan_out, width: 2
  wire :tte_data_reg_dout, width: 38
  wire :tte_data_reg_scan_out, width: 38
  wire :rw_index_mux_dout, width: 6
  wire :rw_index_reg_dout, width: 6
  wire :rw_index_reg_scan_out, width: 6
  wire :array_pa, width: 29
  wire :array_rd_tte_data, width: 38
  wire :array_rd_tte_tag, width: 66
  wire :array_tlb_replacement_index, width: 6
  wire :tlb_cam_hit_reg_din, width: 3
  wire :tlb_cam_hit_reg_dout, width: 3
  wire :tlb_cam_hit_reg_scan_out, width: 3
  wire :pa_reg_din, width: 27
  wire :pa_reg_dout, width: 27
  wire :pa_reg_scan_out, width: 27
  wire :tte_data_out_reg_dout, width: 38
  wire :tte_data_out_reg_scan_out, width: 38
  wire :rd_tte_tag_b_inv_dout, width: 66
  wire :tte_tag_out_reg_dout, width: 66
  wire :tte_tag_out_reg_scan_out, width: 66
  wire :tlb_tte_tag_inv_dout, width: 66
  wire :way0_cmp_din0, width: 32
  wire :way0_cmp_din1, width: 32
  wire :way0_cmp_dout
  wire :way1_cmp_din0, width: 32
  wire :way1_cmp_din1, width: 32
  wire :way1_cmp_dout
  wire :way2_cmp_din0, width: 32
  wire :way2_cmp_din1, width: 32
  wire :way2_cmp_dout
  wire :way3_cmp_din0, width: 32
  wire :way3_cmp_din1, width: 32
  wire :way3_cmp_dout
  wire :way4_cmp_din0, width: 32
  wire :way4_cmp_din1, width: 32
  wire :way4_cmp_dout
  wire :way5_cmp_din0, width: 32
  wire :way5_cmp_din1, width: 32
  wire :way5_cmp_dout
  wire :way6_cmp_din0, width: 32
  wire :way6_cmp_din1, width: 32
  wire :way6_cmp_dout
  wire :way7_cmp_din0, width: 32
  wire :way7_cmp_din1, width: 32
  wire :way7_cmp_dout
  wire :cache_way_hit_in_b_inv_dout, width: 8
  wire :cache_way_hit_reg_dout, width: 8
  wire :cache_way_hit_reg_scan_out, width: 8
  wire :cache_way_hit_inv_dout, width: 8
  wire :cache_hit_or_din0
  wire :cache_hit_or_din1
  wire :cache_hit_or_din2
  wire :cache_hit_or_din3
  wire :cache_hit_or_din4
  wire :cache_hit_or_din5
  wire :cache_hit_or_din6
  wire :cache_hit_or_din7
  wire :dprty0_din, width: 32
  wire :dprty1_din, width: 8
  wire :mm_debug_reg_dout, width: 4
  wire :mm_debug_reg_scan_out, width: 4
  wire :tte_data_reg_scanin_37_1, width: 37
  wire :vaddr_reg_scanin_0_0
  wire :vaddr_reg_scanin_1_1
  wire :rw_index_reg_scanin_0_0
  wire :rw_index_reg_scanin_1_1
  wire :rw_index_reg_scanin_2_2
  wire :rw_index_reg_scanin_3_3
  wire :rw_index_reg_scanin_4_4
  wire :rw_index_reg_scanin_5_5
  wire :cam_ctl_lat_scanin_0_0
  wire :cam_ctl_lat_scanin_1_1
  wire :cam_ctl_lat_scanin_2_2
  wire :cam_ctl_lat_scanin_3_3
  wire :cam_ctl_lat_scanin_4_4
  wire :cam_ctl_lat_scanin_5_5
  wire :cam_ctl_lat_scanin_7_7
  wire :cam_ctl_lat_scanin_8_8
  wire :cam_ctl_lat_scanin_20_9, width: 12
  wire :cam_ctl_lat_scanin_21_21
  wire :cam_ctl_lat_scanin_26_22, width: 5
  wire :cam_ctl_lat_scanin_27_27
  wire :cam_ctl_lat_scanin_29_28, width: 2
  wire :cam_ctl_lat_scanin_31_31
  wire :cam_ctl_lat_scanin_33_32, width: 2
  wire :cam_ctl_lat_scanin_34_34
  wire :cam_ctl_lat_scanin_36_35, width: 2
  wire :cam_ctl_lat_scanin_37_37
  wire :cam_ctl_lat_scanin_56_38, width: 19
  wire :cam_ctl_lat_scanin_57_57
  wire :cam_ctl_lat_scanin_58_58
  wire :cam_ctl_lat_scanin_60_59, width: 2
  wire :cam_ctl_lat_scanin_61_61
  wire :cam_ctl_lat_scanin_73_62, width: 12
  wire :page_size_mask_reg_scanin_0_0
  wire :page_size_mask_reg_scanin_1_1
  wire :page_size_mask_reg_scanin_2_2
  wire :mm_debug_reg_scanin_2_0, width: 3
  wire :mm_debug_reg_scanin_3_3
  wire :tlb_cam_hit_reg_scanin_0_0
  wire :tlb_cam_hit_reg_scanin_1_1
  wire :tte_tag_out_reg_scanin_11_0, width: 12
  wire :tte_tag_out_reg_scanin_20_13, width: 8
  wire :tte_tag_out_reg_scanin_21_21
  wire :tte_tag_out_reg_scanin_22_22
  wire :tte_tag_out_reg_scanin_27_23, width: 5
  wire :tte_tag_out_reg_scanin_28_28
  wire :tte_tag_out_reg_scanin_47_29, width: 19
  wire :tte_tag_out_reg_scanin_48_48
  wire :tte_tag_out_reg_scanin_49_49
  wire :tte_tag_out_reg_scanin_51_50, width: 2
  wire :tte_tag_out_reg_scanin_52_52
  wire :tte_tag_out_reg_scanin_64_53, width: 12
  wire :tte_tag_out_reg_scanin_65_65
  wire :tte_data_out_reg_scanin_0_0
  wire :tte_data_out_reg_scanin_37_1, width: 37
  wire :cache_way_hit_reg_scanin_0_0
  wire :cache_way_hit_reg_scanin_7_1, width: 7
  wire :pa_reg_scanin_0_0
  wire :pa_reg_scanin_26_1, width: 26

  instance :in_clken, N2TlbTl64x59CustL1clkhdrCtlMacro
  port :l2clk => [:in_clken, :l2clk]
  port :pce => [:in_clken, :l1en]
  port :pce_ov => [:in_clken, :pce_ov]
  port :stop => [:in_clken, :stop]
  port :tcu_se_scancollar_in => [:in_clken, :se]
  port [:in_clken, :l1clk] => :l1clk_in

  instance :free_clken, N2TlbTl64x59CustL1clkhdrCtlMacro
  port :l2clk => [:free_clken, :l2clk]
  port :pce => [:free_clken, :l1en]
  port :pce_ov => [:free_clken, :pce_ov]
  port :stop => [:free_clken, :stop]
  port :se => [:free_clken, :se]
  port [:free_clken, :l1clk] => :l1clk_free

  instance :cam_ctl_lat, N2TlbTl64x59CustSramMsffMoMacroFs1Width74
  port :cam_ctl_lat_d => [:cam_ctl_lat, :d]
  port :cam_ctl_lat_scanin => [:cam_ctl_lat, :scan_in]
  port :l1clk_in => [:cam_ctl_lat, :l1clk]
  port :l1clk_free => [:cam_ctl_lat, :and_clk]
  port :siclk => [:cam_ctl_lat, :siclk]
  port :soclk => [:cam_ctl_lat, :soclk]
  port [:cam_ctl_lat, :mq] => :cam_ctl_lat_mq
  port [:cam_ctl_lat, :mq_l] => :cam_ctl_lat_mq_l
  port [:cam_ctl_lat, :scan_out] => :cam_ctl_lat_scan_out
  port [:cam_ctl_lat, :q] => :cam_ctl_lat_q
  port [:cam_ctl_lat, :q_l] => :cam_ctl_lat_q_l

  instance :wr_inhibit_b_inv, N2TlbTl64x59CustInvMacroWidth1
  port :tcu_array_wr_inhibit => [:wr_inhibit_b_inv, :din]
  port [:wr_inhibit_b_inv, :dout] => :wr_inhibit_

  instance :tlb_wr_dout_and, N2TlbTl64x59CustAndMacroPorts2Width1
  port :tlb_wr_1_in_dout => [:tlb_wr_dout_and, :din0]
  port :wr_inhibit_ => [:tlb_wr_dout_and, :din1]
  port [:tlb_wr_dout_and, :dout] => :tlb_wr_1_dout

  instance :tlb_rd_dout_and, N2TlbTl64x59CustAndMacroPorts2Width1
  port :tlb_rd_1_in_dout => [:tlb_rd_dout_and, :din0]
  port :wr_inhibit_ => [:tlb_rd_dout_and, :din1]
  port [:tlb_rd_dout_and, :dout] => :tlb_rd_1_dout

  instance :tlb_cam_and, N2TlbTl64x59CustAndMacroPorts2Width1
  port :tlb_cam_1_in => [:tlb_cam_and, :din0]
  port :wr_inhibit_ => [:tlb_cam_and, :din1]
  port [:tlb_cam_and, :dout] => :tlb_cam_1

  instance :tlb_cam_dout_and, N2TlbTl64x59CustAndMacroPorts2Width1
  port :tlb_cam_1_in_dout => [:tlb_cam_dout_and, :din0]
  port :wr_inhibit_ => [:tlb_cam_dout_and, :din1]
  port [:tlb_cam_dout_and, :dout] => :tlb_cam_1_dout

  instance :demap_and, N2TlbTl64x59CustAndMacroPorts2Width1
  port :demap_1_in => [:demap_and, :din0]
  port :wr_inhibit_ => [:demap_and, :din1]
  port [:demap_and, :dout] => :demap_1

  instance :page_size_mask_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width3
  port :tte_page_size_mask => [:page_size_mask_reg, :din]
  port :l1clk_in => [:page_size_mask_reg, :l1clk]
  port :page_size_mask_reg_scanin => [:page_size_mask_reg, :scan_in]
  port :siclk => [:page_size_mask_reg, :siclk]
  port :soclk => [:page_size_mask_reg, :soclk]
  port [:page_size_mask_reg, :dout] => :page_size_mask_reg_dout
  port [:page_size_mask_reg, :scan_out] => :page_size_mask_reg_scan_out

  instance :disable_clear_ubit_reg, N2TlbTl64x59CustMsffCtlMacroWidth1
  port :disable_clear_ubit => [:disable_clear_ubit_reg, :din]
  port :l1clk_in => [:disable_clear_ubit_reg, :l1clk]
  port :disable_clear_ubit_reg_scanin => [:disable_clear_ubit_reg, :scan_in]
  port :siclk => [:disable_clear_ubit_reg, :siclk]
  port :soclk => [:disable_clear_ubit_reg, :soclk]
  port [:disable_clear_ubit_reg, :dout] => :disable_clear_ubit_1_in
  port [:disable_clear_ubit_reg, :scan_out] => :disable_clear_ubit_reg_scanout

  instance :disable_clear_ubit_and, N2TlbTl64x59CustAndMacroPorts2Width1
  port :disable_clear_ubit_1_in => [:disable_clear_ubit_and, :din0]
  port :wr_inhibit_ => [:disable_clear_ubit_and, :din1]
  port [:disable_clear_ubit_and, :dout] => :disable_clear_ubit_1

  instance :tlb_bypass_reg, N2TlbTl64x59CustMsffCtlMacroWidth1
  port :tlb_bypass => [:tlb_bypass_reg, :din]
  port :l1clk_in => [:tlb_bypass_reg, :l1clk]
  port :tlb_bypass_reg_scanin => [:tlb_bypass_reg, :scan_in]
  port :siclk => [:tlb_bypass_reg, :siclk]
  port :soclk => [:tlb_bypass_reg, :soclk]
  port [:tlb_bypass_reg, :dout] => :tlb_bypass_1
  port [:tlb_bypass_reg, :scan_out] => :tlb_bypass_reg_scanout

  instance :vaddr_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width2
  port :tlb_va => [:vaddr_reg, :din]
  port :l1clk_in => [:vaddr_reg, :l1clk]
  port :vaddr_reg_scanin => [:vaddr_reg, :scan_in]
  port :siclk => [:vaddr_reg, :siclk]
  port :soclk => [:vaddr_reg, :soclk]
  port [:vaddr_reg, :dout] => :vaddr_reg_dout
  port [:vaddr_reg, :scan_out] => :vaddr_reg_scan_out

  instance :tte_data_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width38
  port :tte_data => [:tte_data_reg, :din]
  port :l1clk_in => [:tte_data_reg, :l1clk]
  port :tte_data_reg_scanin => [:tte_data_reg, :scan_in]
  port :siclk => [:tte_data_reg, :siclk]
  port :soclk => [:tte_data_reg, :soclk]
  port [:tte_data_reg, :dout] => :tte_data_reg_dout
  port [:tte_data_reg, :scan_out] => :tte_data_reg_scan_out

  instance :rw_index_mux, N2TlbTl64x59CustMuxMacroMuxAopePorts2Width6
  port :tlb_rw_index => [:rw_index_mux, :din0]
  port :tlb_replacement_index => [:rw_index_mux, :din1]
  port :tlb_rw_index_vld => [:rw_index_mux, :sel0]
  port [:rw_index_mux, :dout] => :rw_index_mux_dout

  instance :rw_index_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width6
  port :rw_index_0 => [:rw_index_reg, :din]
  port :l1clk_in => [:rw_index_reg, :l1clk]
  port :rw_index_reg_scanin => [:rw_index_reg, :scan_in]
  port :siclk => [:rw_index_reg, :siclk]
  port :soclk => [:rw_index_reg, :soclk]
  port [:rw_index_reg, :dout] => :rw_index_reg_dout
  port [:rw_index_reg, :scan_out] => :rw_index_reg_scan_out

  instance :rw_index_vld_reg, N2TlbTl64x59CustMsffCtlMacroWidth1
  port :tlb_rw_index_vld => [:rw_index_vld_reg, :din]
  port :l1clk_in => [:rw_index_vld_reg, :l1clk]
  port :rw_index_vld_reg_scanin => [:rw_index_vld_reg, :scan_in]
  port :siclk => [:rw_index_vld_reg, :siclk]
  port :soclk => [:rw_index_vld_reg, :soclk]
  port [:rw_index_vld_reg, :dout] => :rw_index_vld_unused
  port [:rw_index_vld_reg, :scan_out] => :rw_index_vld_reg_scanout

  instance :array, N2TlbTl64x59Array
  port :l1clk_free => [:array, :l1clk]
  port :disable_clear_ubit_1 => [:array, :disable_clear_ubit]
  port :tlb_bypass_1 => [:array, :tlb_bypass]
  port :tlb_wr_1_dout => [:array, :tlb_wr_flopped]
  port :tlb_rd_1_dout => [:array, :tlb_rd_flopped]
  port :rw_index_1 => [:array, :rw_index]
  port :tlb_cam_1 => [:array, :tlb_cam]
  port :tlb_cam_1_dout => [:array, :tlb_cam_flopped]
  port :demap_1 => [:array, :demap]
  port :demap_context_1 => [:array, :demap_context]
  port :demap_all_1 => [:array, :demap_all]
  port :demap_real_1 => [:array, :demap_real]
  port :tte_tag_1 => [:array, :tte_tag]
  port :tte_tag_1_dout => [:array, :tte_tag_flopped]
  port :tte_ubit_1 => [:array, :tte_ubit]
  port :tte_page_size_mask_1 => [:array, :tte_page_size_mask]
  port :tte_data_1 => [:array, :tte_data]
  port :va_1 => [:array, :va]
  port :tag_read_mux_control => [:array, :tag_read_mux_control]
  port [:array, :pa] => :array_pa
  port [:array, :tlb_cam_hit] => :tlb_cam_hit_1
  port [:array, :context0_hit] => :context0_hit
  port [:array, :multiple_match] => :multiple_match
  port [:array, :rd_tte_data] => :array_rd_tte_data
  port [:array, :rd_tte_tag] => :array_rd_tte_tag
  port [:array, :rd_tte_u_bit] => :rd_tte_u_bit
  port [:array, :tlb_replacement_index] => :array_tlb_replacement_index

  instance :out_clken, N2TlbTl64x59CustL1clkhdrCtlMacro
  port :l2clk => [:out_clken, :l2clk]
  port :pce => [:out_clken, :l1en]
  port :pce_ov => [:out_clken, :pce_ov]
  port :stop => [:out_clken, :stop]
  port :tcu_se_scancollar_out => [:out_clken, :se]
  port [:out_clken, :l1clk] => :l1clk_out

  instance :tlb_cam_hit_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width3
  port :tlb_cam_hit_reg_din => [:tlb_cam_hit_reg, :din]
  port :l1clk_out => [:tlb_cam_hit_reg, :l1clk]
  port :tlb_cam_hit_reg_scanin => [:tlb_cam_hit_reg, :scan_in]
  port :siclk => [:tlb_cam_hit_reg, :siclk]
  port :soclk => [:tlb_cam_hit_reg, :soclk]
  port [:tlb_cam_hit_reg, :dout] => :tlb_cam_hit_reg_dout
  port [:tlb_cam_hit_reg, :scan_out] => :tlb_cam_hit_reg_scan_out

  instance :tlb_cam_mhit_b_inv, N2TlbTl64x59CustInvMacroWidth1
  port :tlb_cam_mhit => [:tlb_cam_mhit_b_inv, :din]
  port [:tlb_cam_mhit_b_inv, :dout] => :tlb_cam_mhit_b

  instance :pa_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width27
  port :pa_reg_din => [:pa_reg, :din]
  port :l1clk_out => [:pa_reg, :l1clk]
  port :pa_reg_scanin => [:pa_reg, :scan_in]
  port :siclk => [:pa_reg, :siclk]
  port :soclk => [:pa_reg, :soclk]
  port [:pa_reg, :dout] => :pa_reg_dout
  port [:pa_reg, :scan_out] => :pa_reg_scan_out

  instance :tte_data_out_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width38
  port :rd_tte_data => [:tte_data_out_reg, :din]
  port :l1clk_out => [:tte_data_out_reg, :l1clk]
  port :tte_data_out_reg_scanin => [:tte_data_out_reg, :scan_in]
  port :siclk => [:tte_data_out_reg, :siclk]
  port :soclk => [:tte_data_out_reg, :soclk]
  port [:tte_data_out_reg, :dout] => :tte_data_out_reg_dout
  port [:tte_data_out_reg, :scan_out] => :tte_data_out_reg_scan_out

  instance :rd_tte_tag_b_inv, N2TlbTl64x59CustInvMacroStack66cWidth66
  port :rd_tte_tag => [:rd_tte_tag_b_inv, :din]
  port [:rd_tte_tag_b_inv, :dout] => :rd_tte_tag_b_inv_dout

  instance :tte_tag_out_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width66
  port :rd_tte_tag_b => [:tte_tag_out_reg, :din]
  port :l1clk_out => [:tte_tag_out_reg, :l1clk]
  port :tte_tag_out_reg_scanin => [:tte_tag_out_reg, :scan_in]
  port :siclk => [:tte_tag_out_reg, :siclk]
  port :soclk => [:tte_tag_out_reg, :soclk]
  port [:tte_tag_out_reg, :dout] => :tte_tag_out_reg_dout
  port [:tte_tag_out_reg, :scan_out] => :tte_tag_out_reg_scan_out

  instance :tlb_tte_tag_inv, N2TlbTl64x59CustInvMacroStack66cWidth66
  port :tlb_tte_tag_b => [:tlb_tte_tag_inv, :din]
  port [:tlb_tte_tag_inv, :dout] => :tlb_tte_tag_inv_dout

  instance :rd_tte_u_bit_b_inv, N2TlbTl64x59CustInvMacroWidth1
  port :rd_tte_u_bit => [:rd_tte_u_bit_b_inv, :din]
  port [:rd_tte_u_bit_b_inv, :dout] => :rd_tte_u_bit_b

  instance :tte_u_bit_out_reg, N2TlbTl64x59CustMsffCtlMacroWidth1
  port :rd_tte_u_bit_b => [:tte_u_bit_out_reg, :din]
  port :l1clk_out => [:tte_u_bit_out_reg, :l1clk]
  port :tte_u_bit_out_reg_scanin => [:tte_u_bit_out_reg, :scan_in]
  port :siclk => [:tte_u_bit_out_reg, :siclk]
  port :soclk => [:tte_u_bit_out_reg, :soclk]
  port [:tte_u_bit_out_reg, :dout] => :tlb_tte_u_bit_b
  port [:tte_u_bit_out_reg, :scan_out] => :tte_u_bit_out_reg_scanout

  instance :tlb_tte_u_bit_inv, N2TlbTl64x59CustInvMacroWidth1
  port :tlb_tte_u_bit_b => [:tlb_tte_u_bit_inv, :din]
  port [:tlb_tte_u_bit_inv, :dout] => :tlb_tte_u_bit

  instance :way0_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way0_cmp_din0 => [:way0_cmp, :din0]
  port :way0_cmp_din1 => [:way0_cmp, :din1]
  port [:way0_cmp, :dout] => :way0_cmp_dout

  instance :way1_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way1_cmp_din0 => [:way1_cmp, :din0]
  port :way1_cmp_din1 => [:way1_cmp, :din1]
  port [:way1_cmp, :dout] => :way1_cmp_dout

  instance :way2_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way2_cmp_din0 => [:way2_cmp, :din0]
  port :way2_cmp_din1 => [:way2_cmp, :din1]
  port [:way2_cmp, :dout] => :way2_cmp_dout

  instance :way3_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way3_cmp_din0 => [:way3_cmp, :din0]
  port :way3_cmp_din1 => [:way3_cmp, :din1]
  port [:way3_cmp, :dout] => :way3_cmp_dout

  instance :way4_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way4_cmp_din0 => [:way4_cmp, :din0]
  port :way4_cmp_din1 => [:way4_cmp, :din1]
  port [:way4_cmp, :dout] => :way4_cmp_dout

  instance :way5_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way5_cmp_din0 => [:way5_cmp, :din0]
  port :way5_cmp_din1 => [:way5_cmp, :din1]
  port [:way5_cmp, :dout] => :way5_cmp_dout

  instance :way6_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way6_cmp_din0 => [:way6_cmp, :din0]
  port :way6_cmp_din1 => [:way6_cmp, :din1]
  port [:way6_cmp, :dout] => :way6_cmp_dout

  instance :way7_cmp, N2TlbTl64x59CustCmpMacroWidth32
  port :way7_cmp_din0 => [:way7_cmp, :din0]
  port :way7_cmp_din1 => [:way7_cmp, :din1]
  port [:way7_cmp, :dout] => :way7_cmp_dout

  instance :cache_way_hit_in_b_inv, N2TlbTl64x59CustInvMacroWidth8
  port :cache_way_hit_in => [:cache_way_hit_in_b_inv, :din]
  port [:cache_way_hit_in_b_inv, :dout] => :cache_way_hit_in_b_inv_dout

  instance :cache_way_hit_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width8
  port :cache_way_hit_in_b => [:cache_way_hit_reg, :din]
  port :l1clk_out => [:cache_way_hit_reg, :l1clk]
  port :cache_way_hit_reg_scanin => [:cache_way_hit_reg, :scan_in]
  port :siclk => [:cache_way_hit_reg, :siclk]
  port :soclk => [:cache_way_hit_reg, :soclk]
  port [:cache_way_hit_reg, :dout] => :cache_way_hit_reg_dout
  port [:cache_way_hit_reg, :scan_out] => :cache_way_hit_reg_scan_out

  instance :cache_way_hit_inv, N2TlbTl64x59CustInvMacroWidth8
  port :cache_way_hit_b => [:cache_way_hit_inv, :din]
  port [:cache_way_hit_inv, :dout] => :cache_way_hit_inv_dout

  instance :cache_hit_or, N2TlbTl64x59CustMuxMacroMuxAonpePorts8Width1
  port :cache_hit_or_din0 => [:cache_hit_or, :din0]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel0]
  port :cache_hit_or_din1 => [:cache_hit_or, :din1]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel1]
  port :cache_hit_or_din2 => [:cache_hit_or, :din2]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel2]
  port :cache_hit_or_din3 => [:cache_hit_or, :din3]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel3]
  port :cache_hit_or_din4 => [:cache_hit_or, :din4]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel4]
  port :cache_hit_or_din5 => [:cache_hit_or, :din5]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel5]
  port :cache_hit_or_din6 => [:cache_hit_or, :din6]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel6]
  port :cache_hit_or_din7 => [:cache_hit_or, :din7]
  port :tlb_cam_mhit_b => [:cache_hit_or, :sel7]
  port [:cache_hit_or, :dout] => :cache_hit

  instance :dprty0, N2TlbTl64x59CustPrtyMacroWidth32
  port :dprty0_din => [:dprty0, :din]
  port [:dprty0, :dout] => :data_parity_0

  instance :dprty1, N2TlbTl64x59CustPrtyMacroWidth8
  port :dprty1_din => [:dprty1, :din]
  port [:dprty1, :dout] => :tlb_tte_data_parity

  instance :mm_debug_reg, N2TlbTl64x59CustMsffCtlMacroFs1Width4
  port :mm_debug => [:mm_debug_reg, :din]
  port :l1clk_in => [:mm_debug_reg, :l1clk]
  port :mm_debug_reg_scanin => [:mm_debug_reg, :scan_in]
  port :siclk => [:mm_debug_reg, :siclk]
  port :soclk => [:mm_debug_reg, :soclk]
  port [:mm_debug_reg, :dout] => :mm_debug_reg_dout
  port [:mm_debug_reg, :scan_out] => :mm_debug_reg_scan_out

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    se <= tcu_scan_en
    demap_page_1_unused <= (((demap_1_in_unused & (~demap_context_1_unused)) & (~demap_all_1_unused)) & (~demap_real_1_unused))
    tlb_pgnum_crit <= pa_1[28..2]
    tlb_pgnum <= pa_2
    tag_read_mux_control <= mm_debug[3]
    rw_index_vld_reg_scanin <= rw_index_reg_scanout[2]
    disable_clear_ubit_reg_scanin <= cam_ctl_lat_scanout[7]
    tlb_bypass_reg_scanin <= cam_ctl_lat_scanout[1]
    tte_u_bit_out_reg_scanin <= tte_tag_out_reg_scanout[22]
    scan_out <= tlb_cam_hit_reg_scanout[1]
    cam_ctl_lat_d <= cat(
      tte_tag, tte_ubit, tlb_wr_vld, tlb_rd_vld, tlb_cam_vld, tlb_demap, tlb_demap_context,
      tlb_demap_all, tlb_demap_real
    )
    demap_real_1 <= cam_ctl_lat_mq[0]
    demap_all_1 <= cam_ctl_lat_mq[1]
    demap_context_1 <= cam_ctl_lat_mq[2]
    demap_1_in <= cam_ctl_lat_mq[3]
    tlb_cam_1_in <= cam_ctl_lat_mq[4]
    tlb_rd_1_unused <= cam_ctl_lat_mq[5]
    tlb_wr_1_in_unused <= cam_ctl_lat_mq[6]
    tte_ubit_1 <= cam_ctl_lat_mq[7]
    tte_tag_1 <= cam_ctl_lat_mq[73..8]
    lat_l_unused <= cam_ctl_lat_mq_l
    cam_ctl_lat_scanout <= cam_ctl_lat_scan_out
    demap_real_1_unused <= cam_ctl_lat_q[0]
    demap_all_1_unused <= cam_ctl_lat_q[1]
    demap_context_1_unused <= cam_ctl_lat_q[2]
    demap_1_in_unused <= cam_ctl_lat_q[3]
    tlb_cam_1_in_dout <= cam_ctl_lat_q[4]
    tlb_rd_1_in_dout <= cam_ctl_lat_q[5]
    tlb_wr_1_in_dout <= cam_ctl_lat_q[6]
    tte_ubit_1_unused <= cam_ctl_lat_q[7]
    tte_tag_1_dout <= cam_ctl_lat_q[73..8]
    dout_l_unused <= cam_ctl_lat_q_l
    tte_page_size_mask_1 <= page_size_mask_reg_dout
    page_size_mask_reg_scanout <= page_size_mask_reg_scan_out
    va_1 <= vaddr_reg_dout
    vaddr_reg_scanout <= vaddr_reg_scan_out
    tte_data_1 <= tte_data_reg_dout
    tte_data_reg_scanout <= tte_data_reg_scan_out
    rw_index_0 <= rw_index_mux_dout
    rw_index_1 <= rw_index_reg_dout
    rw_index_reg_scanout <= rw_index_reg_scan_out
    pa_1 <= array_pa
    rd_tte_data <= array_rd_tte_data
    rd_tte_tag <= array_rd_tte_tag
    tlb_replacement_index <= array_tlb_replacement_index
    tlb_cam_hit_reg_din <= cat(tlb_cam_hit_1, multiple_match, context0_hit)
    tlb_context0_hit <= tlb_cam_hit_reg_dout[0]
    tlb_cam_mhit <= tlb_cam_hit_reg_dout[1]
    tlb_cam_hit <= tlb_cam_hit_reg_dout[2]
    tlb_cam_hit_reg_scanout <= tlb_cam_hit_reg_scan_out
    pa_reg_din <= pa_1[28..2]
    pa_2 <= pa_reg_dout
    pa_reg_scanout <= pa_reg_scan_out
    tlb_tte_data <= tte_data_out_reg_dout
    tte_data_out_reg_scanout <= tte_data_out_reg_scan_out
    rd_tte_tag_b <= rd_tte_tag_b_inv_dout
    tlb_tte_tag_b <= tte_tag_out_reg_dout
    tte_tag_out_reg_scanout <= tte_tag_out_reg_scan_out
    tlb_tte_tag <= tlb_tte_tag_inv_dout
    way0_cmp_din0 <= cat(cache_ptag_w0, cache_set_vld[0], lit(0, width: 1), lit(0, width: 1))
    way0_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    way1_cmp_din0 <= cat(cache_ptag_w1, cache_set_vld[1], lit(0, width: 1), lit(0, width: 1))
    way1_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    way2_cmp_din0 <= cat(cache_ptag_w2, cache_set_vld[2], lit(0, width: 1), lit(0, width: 1))
    way2_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    way3_cmp_din0 <= cat(cache_ptag_w3, cache_set_vld[3], lit(0, width: 1), lit(0, width: 1))
    way3_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    way4_cmp_din0 <= cat(cache_ptag_w4, cache_set_vld[4], lit(0, width: 1), lit(0, width: 1))
    way4_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    way5_cmp_din0 <= cat(cache_ptag_w5, cache_set_vld[5], lit(0, width: 1), lit(0, width: 1))
    way5_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    way6_cmp_din0 <= cat(cache_ptag_w6, cache_set_vld[6], lit(0, width: 1), lit(0, width: 1))
    way6_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    way7_cmp_din0 <= cat(cache_ptag_w7, cache_set_vld[7], lit(0, width: 1), lit(0, width: 1))
    way7_cmp_din1 <= cat(pa_1, lit(1, width: 1), lit(0, width: 1), lit(0, width: 1))
    cache_way_hit_in_b <= cache_way_hit_in_b_inv_dout
    cache_way_hit_b <= cache_way_hit_reg_dout
    cache_way_hit_reg_scanout <= cache_way_hit_reg_scan_out
    cache_way_hit <= cache_way_hit_inv_dout
    cache_hit_or_din0 <= cache_way_hit[0]
    cache_hit_or_din1 <= cache_way_hit[1]
    cache_hit_or_din2 <= cache_way_hit[2]
    cache_hit_or_din3 <= cache_way_hit[3]
    cache_hit_or_din4 <= cache_way_hit[4]
    cache_hit_or_din5 <= cache_way_hit[5]
    cache_hit_or_din6 <= cache_way_hit[6]
    cache_hit_or_din7 <= cache_way_hit[7]
    dprty0_din <= tlb_tte_data[31..0]
    dprty1_din <= cat(lit(0, width: 2), tlb_tte_data[36..32], data_parity_0)
    mm_debug <= mm_debug_reg_dout
    mm_debug_reg_scanout <= mm_debug_reg_scan_out
    tte_data_reg_scanin_37_1 <= tte_data_reg_scanout[36..0]
    tte_data_reg_scanin <= cat(tte_data_reg_scanin_37_1, scan_in)
    vaddr_reg_scanin_0_0 <= tte_data_reg_scanout[37]
    vaddr_reg_scanin_1_1 <= vaddr_reg_scanout[0]
    vaddr_reg_scanin <= cat(vaddr_reg_scanin_1_1, vaddr_reg_scanin_0_0)
    rw_index_reg_scanin_0_0 <= rw_index_reg_scanout[3]
    rw_index_reg_scanin_1_1 <= rw_index_reg_scanout[0]
    rw_index_reg_scanin_2_2 <= rw_index_reg_scanout[1]
    rw_index_reg_scanin_3_3 <= rw_index_reg_scanout[4]
    rw_index_reg_scanin_4_4 <= rw_index_reg_scanout[5]
    rw_index_reg_scanin_5_5 <= vaddr_reg_scanout[1]
    rw_index_reg_scanin <= cat(
      rw_index_reg_scanin_5_5, rw_index_reg_scanin_4_4, rw_index_reg_scanin_3_3,
      rw_index_reg_scanin_2_2, rw_index_reg_scanin_1_1, rw_index_reg_scanin_0_0
    )
    cam_ctl_lat_scanin_0_0 <= cam_ctl_lat_scanout[30]
    cam_ctl_lat_scanin_1_1 <= cam_ctl_lat_scanout[2]
    cam_ctl_lat_scanin_2_2 <= cam_ctl_lat_scanout[0]
    cam_ctl_lat_scanin_3_3 <= cam_ctl_lat_scanout[57]
    cam_ctl_lat_scanin_4_4 <= cam_ctl_lat_scanout[3]
    cam_ctl_lat_scanin_5_5 <= cam_ctl_lat_scanout[6]
    cam_ctl_lat_scanin_7_7 <= mm_debug_reg_scanout[0]
    cam_ctl_lat_scanin_8_8 <= cam_ctl_lat_scanout[73]
    cam_ctl_lat_scanin_20_9 <= cam_ctl_lat_scanout[19..8]
    cam_ctl_lat_scanin_21_21 <= page_size_mask_reg_scanout[0]
    cam_ctl_lat_scanin_26_22 <= cam_ctl_lat_scanout[25..21]
    cam_ctl_lat_scanin_27_27 <= page_size_mask_reg_scanout[1]
    cam_ctl_lat_scanin_29_28 <= cam_ctl_lat_scanout[28..27]
    cam_ctl_lat_scanin_31_31 <= cam_ctl_lat_scanout[29]
    cam_ctl_lat_scanin_33_32 <= cam_ctl_lat_scanout[32..31]
    cam_ctl_lat_scanin_34_34 <= page_size_mask_reg_scanout[2]
    cam_ctl_lat_scanin_36_35 <= cam_ctl_lat_scanout[35..34]
    cam_ctl_lat_scanin_37_37 <= cam_ctl_lat_scanout[60]
    cam_ctl_lat_scanin_56_38 <= cam_ctl_lat_scanout[55..37]
    cam_ctl_lat_scanin_57_57 <= cam_ctl_lat_scanout[36]
    cam_ctl_lat_scanin_58_58 <= cam_ctl_lat_scanout[5]
    cam_ctl_lat_scanin_60_59 <= cam_ctl_lat_scanout[59..58]
    cam_ctl_lat_scanin_61_61 <= cam_ctl_lat_scanout[4]
    cam_ctl_lat_scanin_73_62 <= cam_ctl_lat_scanout[72..61]
    cam_ctl_lat_scanin <= cat(
      cam_ctl_lat_scanin_73_62, cam_ctl_lat_scanin_61_61, cam_ctl_lat_scanin_60_59,
      cam_ctl_lat_scanin_58_58, cam_ctl_lat_scanin_57_57, cam_ctl_lat_scanin_56_38,
      cam_ctl_lat_scanin_37_37, cam_ctl_lat_scanin_36_35, cam_ctl_lat_scanin_34_34,
      cam_ctl_lat_scanin_33_32, cam_ctl_lat_scanin_31_31, disable_clear_ubit_reg_scanout,
      cam_ctl_lat_scanin_29_28, cam_ctl_lat_scanin_27_27, cam_ctl_lat_scanin_26_22,
      cam_ctl_lat_scanin_21_21, cam_ctl_lat_scanin_20_9, cam_ctl_lat_scanin_8_8,
      cam_ctl_lat_scanin_7_7, rw_index_vld_reg_scanout, cam_ctl_lat_scanin_5_5,
      cam_ctl_lat_scanin_4_4, cam_ctl_lat_scanin_3_3, cam_ctl_lat_scanin_2_2, cam_ctl_lat_scanin_1_1,
      cam_ctl_lat_scanin_0_0
    )
    page_size_mask_reg_scanin_0_0 <= cam_ctl_lat_scanout[56]
    page_size_mask_reg_scanin_1_1 <= cam_ctl_lat_scanout[26]
    page_size_mask_reg_scanin_2_2 <= cam_ctl_lat_scanout[33]
    page_size_mask_reg_scanin <= cat(
      page_size_mask_reg_scanin_2_2, page_size_mask_reg_scanin_1_1, page_size_mask_reg_scanin_0_0
    )
    mm_debug_reg_scanin_2_0 <= mm_debug_reg_scanout[3..1]
    mm_debug_reg_scanin_3_3 <= cam_ctl_lat_scanout[20]
    mm_debug_reg_scanin <= cat(mm_debug_reg_scanin_3_3, mm_debug_reg_scanin_2_0)
    tlb_cam_hit_reg_scanin_0_0 <= tlb_cam_hit_reg_scanout[2]
    tlb_cam_hit_reg_scanin_1_1 <= pa_reg_scanout[26]
    tlb_cam_hit_reg_scanin <= cat(tlb_bypass_reg_scanout, tlb_cam_hit_reg_scanin_1_1, tlb_cam_hit_reg_scanin_0_0)
    tte_tag_out_reg_scanin_11_0 <= tte_tag_out_reg_scanout[12..1]
    tte_tag_out_reg_scanin_20_13 <= tte_tag_out_reg_scanout[21..14]
    tte_tag_out_reg_scanin_21_21 <= tte_tag_out_reg_scanout[23]
    tte_tag_out_reg_scanin_22_22 <= tlb_cam_hit_reg_scanout[0]
    tte_tag_out_reg_scanin_27_23 <= tte_tag_out_reg_scanout[28..24]
    tte_tag_out_reg_scanin_28_28 <= tte_tag_out_reg_scanout[49]
    tte_tag_out_reg_scanin_47_29 <= tte_tag_out_reg_scanout[48..30]
    tte_tag_out_reg_scanin_48_48 <= tte_tag_out_reg_scanout[13]
    tte_tag_out_reg_scanin_49_49 <= tte_tag_out_reg_scanout[53]
    tte_tag_out_reg_scanin_51_50 <= tte_tag_out_reg_scanout[52..51]
    tte_tag_out_reg_scanin_52_52 <= tte_tag_out_reg_scanout[29]
    tte_tag_out_reg_scanin_64_53 <= tte_tag_out_reg_scanout[65..54]
    tte_tag_out_reg_scanin_65_65 <= tte_tag_out_reg_scanout[0]
    tte_tag_out_reg_scanin <= cat(
      tte_tag_out_reg_scanin_65_65, tte_tag_out_reg_scanin_64_53, tte_tag_out_reg_scanin_52_52,
      tte_tag_out_reg_scanin_51_50, tte_tag_out_reg_scanin_49_49, tte_tag_out_reg_scanin_48_48,
      tte_tag_out_reg_scanin_47_29, tte_tag_out_reg_scanin_28_28, tte_tag_out_reg_scanin_27_23,
      tte_tag_out_reg_scanin_22_22, tte_tag_out_reg_scanin_21_21, tte_tag_out_reg_scanin_20_13,
      tte_u_bit_out_reg_scanout, tte_tag_out_reg_scanin_11_0
    )
    tte_data_out_reg_scanin_0_0 <= tte_tag_out_reg_scanout[50]
    tte_data_out_reg_scanin_37_1 <= tte_data_out_reg_scanout[36..0]
    tte_data_out_reg_scanin <= cat(tte_data_out_reg_scanin_37_1, tte_data_out_reg_scanin_0_0)
    cache_way_hit_reg_scanin_0_0 <= tte_data_out_reg_scanout[37]
    cache_way_hit_reg_scanin_7_1 <= cache_way_hit_reg_scanout[6..0]
    cache_way_hit_reg_scanin <= cat(cache_way_hit_reg_scanin_7_1, cache_way_hit_reg_scanin_0_0)
    pa_reg_scanin_0_0 <= cache_way_hit_reg_scanout[7]
    pa_reg_scanin_26_1 <= pa_reg_scanout[25..0]
    pa_reg_scanin <= cat(pa_reg_scanin_26_1, pa_reg_scanin_0_0)
    cache_way_hit_in <= cat(
      way7_cmp_dout, way6_cmp_dout, way5_cmp_dout, way4_cmp_dout, way3_cmp_dout, way2_cmp_dout,
      way1_cmp_dout, way0_cmp_dout
    )
  end
end
