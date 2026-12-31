# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_asd_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_asd_dp.v:35 (fixed configuration)
class MmuAsdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_asd_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_scan_en_wmr
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :thread_group
  input :ase_lsu_va_w, width: 35
  input :ase_lsu_context_w, width: 13
  input :asi_mra_rd_en_last
  input :asi_rd_immu_tag_target, width: 4
  input :asi_rd_immu_tag_access, width: 4
  input :asi_rd_dmmu_tag_target, width: 4
  input :asi_rd_dmmu_tag_access, width: 4
  input :asi_rd_i_access_target
  input :asi_rd_d_access_target
  input :asi_rd_access_target
  input :asi_rd_itte_tag, width: 4
  input :asi_rd_itte_data, width: 4
  input :asi_rd_dtte, width: 3
  input :asi_wr_data, width: 64
  input :asi_wr_immu_tag_access, width: 4
  input :asi_i_tag_access_en, width: 4
  input :asi_wr_itlb_data_in, width: 4
  input :asi_wr_itlb_data_access, width: 4
  input :asi_wr_immu_demap, width: 4
  input :asi_wr_immu_demap_p, width: 4
  input :asi_wr_immu_demap_n, width: 4
  input :asi_i_data_in_en, width: 4
  input :asi_wr_dmmu_tag_access, width: 4
  input :asi_d_tag_access_en, width: 4
  input :asi_wr_dtlb_data_in, width: 4
  input :asi_wr_dtlb_data_access, width: 4
  input :asi_wr_dmmu_demap, width: 4
  input :asi_wr_dmmu_demap_p, width: 4
  input :asi_wr_dmmu_demap_s_n, width: 4
  input :asi_d_data_in_en, width: 4
  input :asi_dmmu_demap_s
  input :asi_wr_p_context_0, width: 4
  input :asi_p_context_0_en
  input :asi_data_in_real
  input :asi_tag_access_sel, width: 3
  input :asi_mra_wr_data, width: 40
  input :asi_demap_r_bit
  input :asi_mra_rd_addr_bit_1
  input :asi_rd_tsb_ptr_
  input :mra_data, width: 82
  input :tlu_pc_w, width: 35
  input :tlu_load_i_tag_access_p, width: 4
  input :tlu_load_i_tag_access_n, width: 4
  input :tlu_load_d_tag_access, width: 4
  input :tlu_load_d_tag_access_r, width: 4
  input :htd_tagaccess_din, width: 48
  input :htd_tlbdatain_din, width: 39
  input :htc_wr_itlb_data_in, width: 4
  input :htc_wr_dtlb_data_in, width: 4
  input :mmu_use_context_0
  input :mmu_use_context_1
  input :mmu_sec_context
  output :scan_out
  output :wmr_scan_out
  output :asd_rd_data, width: 82
  output :asd_asi_rd_data, width: 64
  output :asd_dtte_tag, width: 48
  output :asd_dtte_data, width: 55
  output :asd_itte_tag_data_, width: 48
  output :asd_itte_index, width: 7
  output :asd_iht_p_ctx_0_0, width: 13
  output :asd_iht_p_ctx_0_1, width: 13
  output :asd_iht_p_ctx_0_2, width: 13
  output :asd_iht_p_ctx_0_3, width: 13
  output :asd_tag_access, width: 48
  output :asd_zero_context
  output :asd_asi_zero_context
  output :asd_mra_rd_addr_bit_1
  output :asd_pc_w, width: 35

  wire :htc_wr_itlb_tag_access, width: 4
  wire :htc_wr_dtlb_tag_access, width: 4
  wire :wr_data_unused, width: 13
  wire :mra_wr_data_unused, width: 13
  wire :clk
  wire :stop
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :mra_read_1_lat_scanin
  wire :mra_read_1_lat_scanout
  wire :mra_rd_data, width: 82
  wire :mra_read_0_lat_scanin
  wire :mra_read_0_lat_scanout
  wire :p_context_lat_wmr_scanin
  wire :p_context_lat_wmr_scanout
  wire :p_context_0_3, width: 13
  wire :p_context_0_2, width: 13
  wire :p_context_0_1, width: 13
  wire :p_context_0_0, width: 13
  wire :immu_tag_access_3_lat_wmr_scanin
  wire :immu_tag_access_3_lat_wmr_scanout
  wire :immu_tag_access_3, width: 48
  wire :immu_tag_access_2_lat_wmr_scanin
  wire :immu_tag_access_2_lat_wmr_scanout
  wire :immu_tag_access_2, width: 48
  wire :immu_tag_access_1_lat_wmr_scanin
  wire :immu_tag_access_1_lat_wmr_scanout
  wire :immu_tag_access_1, width: 48
  wire :immu_tag_access_0_lat_wmr_scanin
  wire :immu_tag_access_0_lat_wmr_scanout
  wire :immu_tag_access_0, width: 48
  wire :immu_access_target, width: 62
  wire :dmmu_tag_access_3_lat_wmr_scanin
  wire :dmmu_tag_access_3_lat_wmr_scanout
  wire :dmmu_tag_access_3, width: 48
  wire :dmmu_tag_access_2_lat_wmr_scanin
  wire :dmmu_tag_access_2_lat_wmr_scanout
  wire :dmmu_tag_access_2, width: 48
  wire :dmmu_tag_access_1_lat_wmr_scanin
  wire :dmmu_tag_access_1_lat_wmr_scanout
  wire :dmmu_tag_access_1, width: 48
  wire :dmmu_tag_access_0_lat_wmr_scanin
  wire :dmmu_tag_access_0_lat_wmr_scanout
  wire :dmmu_tag_access_0, width: 48
  wire :dmmu_access_target, width: 62
  wire :tag_access, width: 48
  wire :tag_access_sel, width: 3
  wire :zero_context
  wire :bit1
  wire :asi_rd_mux_scanin
  wire :asi_rd_mux_scanout
  wire :itlb_data_in_0, width: 49
  wire :itlb_data_in_1, width: 49
  wire :itlb_data_in_2, width: 49
  wire :itlb_data_in_3, width: 49
  wire :dtlb_data_in_0, width: 51
  wire :dtlb_data_in_1, width: 51
  wire :dtlb_data_in_2, width: 51
  wire :dtlb_data_in_3, width: 51
  wire :itlb_ps_eq_256m_0
  wire :itlb_ps_eq_256m_1
  wire :itlb_ps_eq_256m_2
  wire :itlb_ps_eq_256m_3
  wire :dtlb_ps_eq_256m_0
  wire :dtlb_ps_eq_256m_1
  wire :dtlb_ps_eq_256m_2
  wire :dtlb_ps_eq_256m_3
  wire :itlb_ps_gt_64k_0
  wire :itlb_ps_gt_64k_1
  wire :itlb_ps_gt_64k_2
  wire :itlb_ps_gt_64k_3
  wire :dtlb_ps_gt_64k_0
  wire :dtlb_ps_gt_64k_1
  wire :dtlb_ps_gt_64k_2
  wire :dtlb_ps_gt_64k_3
  wire :itlb_ps_gt_8k_0
  wire :itlb_ps_gt_8k_1
  wire :itlb_ps_gt_8k_2
  wire :itlb_ps_gt_8k_3
  wire :dtlb_ps_gt_8k_0
  wire :dtlb_ps_gt_8k_1
  wire :dtlb_ps_gt_8k_2
  wire :dtlb_ps_gt_8k_3
  wire :itte_tag, width: 48
  wire :dtte_tag, width: 48
  wire :data_in, width: 39
  wire :itlb_data_in_3_lat_scanin
  wire :itlb_data_in_3_lat_scanout
  wire :itlb_data_in_2_lat_scanin
  wire :itlb_data_in_2_lat_scanout
  wire :itlb_data_in_1_lat_scanin
  wire :itlb_data_in_1_lat_scanout
  wire :itlb_data_in_0_lat_scanin
  wire :itlb_data_in_0_lat_scanout
  wire :dtlb_data_in_3_lat_scanin
  wire :dtlb_data_in_3_lat_scanout
  wire :dtlb_data_in_2_lat_scanin
  wire :dtlb_data_in_2_lat_scanout
  wire :dtlb_data_in_1_lat_scanin
  wire :dtlb_data_in_1_lat_scanout
  wire :dtlb_data_in_0_lat_scanin
  wire :dtlb_data_in_0_lat_scanout
  wire :itte_data, width: 46
  wire :dtte_data, width: 55
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :mra_read_1_lat_din, width: 24
  wire :mra_read_1_lat_dout, width: 24
  wire :mra_read_0_lat_din, width: 58
  wire :mra_read_0_lat_dout, width: 58
  wire :p_context_lat_din0, width: 52
  wire :p_context_lat_sel0
  wire :p_context_lat_din1, width: 52
  wire :p_context_lat_sel1
  wire :p_context_lat_din2, width: 52
  wire :p_context_lat_sel2
  wire :p_context_lat_din3, width: 52
  wire :p_context_lat_sel3
  wire :p_context_lat_dout, width: 52
  wire :pc_w_buf_dout, width: 35
  wire :immu_tag_access_3_lat_din0, width: 48
  wire :immu_tag_access_3_lat_din1, width: 48
  wire :immu_tag_access_3_lat_din2, width: 48
  wire :immu_tag_access_3_lat_din3, width: 48
  wire :immu_tag_access_3_lat_din4, width: 48
  wire :immu_tag_access_3_lat_sel0
  wire :immu_tag_access_3_lat_sel1
  wire :immu_tag_access_3_lat_sel2
  wire :immu_tag_access_3_lat_sel3
  wire :immu_tag_access_3_lat_sel4
  wire :immu_tag_access_3_lat_sel5
  wire :immu_tag_access_3_lat_en
  wire :immu_tag_access_3_lat_dout, width: 48
  wire :immu_tag_access_2_lat_din0, width: 48
  wire :immu_tag_access_2_lat_din1, width: 48
  wire :immu_tag_access_2_lat_din2, width: 48
  wire :immu_tag_access_2_lat_din3, width: 48
  wire :immu_tag_access_2_lat_din4, width: 48
  wire :immu_tag_access_2_lat_sel0
  wire :immu_tag_access_2_lat_sel1
  wire :immu_tag_access_2_lat_sel2
  wire :immu_tag_access_2_lat_sel3
  wire :immu_tag_access_2_lat_sel4
  wire :immu_tag_access_2_lat_sel5
  wire :immu_tag_access_2_lat_en
  wire :immu_tag_access_2_lat_dout, width: 48
  wire :immu_tag_access_1_lat_din0, width: 48
  wire :immu_tag_access_1_lat_din1, width: 48
  wire :immu_tag_access_1_lat_din2, width: 48
  wire :immu_tag_access_1_lat_din3, width: 48
  wire :immu_tag_access_1_lat_din4, width: 48
  wire :immu_tag_access_1_lat_sel0
  wire :immu_tag_access_1_lat_sel1
  wire :immu_tag_access_1_lat_sel2
  wire :immu_tag_access_1_lat_sel3
  wire :immu_tag_access_1_lat_sel4
  wire :immu_tag_access_1_lat_sel5
  wire :immu_tag_access_1_lat_en
  wire :immu_tag_access_1_lat_dout, width: 48
  wire :immu_tag_access_0_lat_din0, width: 48
  wire :immu_tag_access_0_lat_din1, width: 48
  wire :immu_tag_access_0_lat_din2, width: 48
  wire :immu_tag_access_0_lat_din3, width: 48
  wire :immu_tag_access_0_lat_din4, width: 48
  wire :immu_tag_access_0_lat_sel0
  wire :immu_tag_access_0_lat_sel1
  wire :immu_tag_access_0_lat_sel2
  wire :immu_tag_access_0_lat_sel3
  wire :immu_tag_access_0_lat_sel4
  wire :immu_tag_access_0_lat_sel5
  wire :immu_tag_access_0_lat_en
  wire :immu_tag_access_0_lat_dout, width: 48
  wire :immu_access_target_mux_din0, width: 62
  wire :immu_access_target_mux_sel0
  wire :immu_access_target_mux_din1, width: 62
  wire :immu_access_target_mux_sel1
  wire :immu_access_target_mux_din2, width: 62
  wire :immu_access_target_mux_sel2
  wire :immu_access_target_mux_din3, width: 62
  wire :immu_access_target_mux_sel3
  wire :immu_access_target_mux_din4, width: 62
  wire :immu_access_target_mux_sel4
  wire :immu_access_target_mux_din5, width: 62
  wire :immu_access_target_mux_sel5
  wire :immu_access_target_mux_din6, width: 62
  wire :immu_access_target_mux_sel6
  wire :immu_access_target_mux_din7, width: 62
  wire :immu_access_target_mux_sel7
  wire :immu_access_target_mux_dout, width: 62
  wire :dmmu_tag_access_3_lat_din0, width: 48
  wire :dmmu_tag_access_3_lat_din1, width: 48
  wire :dmmu_tag_access_3_lat_din2, width: 48
  wire :dmmu_tag_access_3_lat_din3, width: 48
  wire :dmmu_tag_access_3_lat_din4, width: 48
  wire :dmmu_tag_access_3_lat_sel0
  wire :dmmu_tag_access_3_lat_sel1
  wire :dmmu_tag_access_3_lat_sel2
  wire :dmmu_tag_access_3_lat_sel3
  wire :dmmu_tag_access_3_lat_sel4
  wire :dmmu_tag_access_3_lat_sel5
  wire :dmmu_tag_access_3_lat_en
  wire :dmmu_tag_access_3_lat_dout, width: 48
  wire :dmmu_tag_access_2_lat_din0, width: 48
  wire :dmmu_tag_access_2_lat_din1, width: 48
  wire :dmmu_tag_access_2_lat_din2, width: 48
  wire :dmmu_tag_access_2_lat_din3, width: 48
  wire :dmmu_tag_access_2_lat_din4, width: 48
  wire :dmmu_tag_access_2_lat_sel0
  wire :dmmu_tag_access_2_lat_sel1
  wire :dmmu_tag_access_2_lat_sel2
  wire :dmmu_tag_access_2_lat_sel3
  wire :dmmu_tag_access_2_lat_sel4
  wire :dmmu_tag_access_2_lat_sel5
  wire :dmmu_tag_access_2_lat_en
  wire :dmmu_tag_access_2_lat_dout, width: 48
  wire :dmmu_tag_access_1_lat_din0, width: 48
  wire :dmmu_tag_access_1_lat_din1, width: 48
  wire :dmmu_tag_access_1_lat_din2, width: 48
  wire :dmmu_tag_access_1_lat_din3, width: 48
  wire :dmmu_tag_access_1_lat_din4, width: 48
  wire :dmmu_tag_access_1_lat_sel0
  wire :dmmu_tag_access_1_lat_sel1
  wire :dmmu_tag_access_1_lat_sel2
  wire :dmmu_tag_access_1_lat_sel3
  wire :dmmu_tag_access_1_lat_sel4
  wire :dmmu_tag_access_1_lat_sel5
  wire :dmmu_tag_access_1_lat_en
  wire :dmmu_tag_access_1_lat_dout, width: 48
  wire :dmmu_tag_access_0_lat_din0, width: 48
  wire :dmmu_tag_access_0_lat_din1, width: 48
  wire :dmmu_tag_access_0_lat_din2, width: 48
  wire :dmmu_tag_access_0_lat_din3, width: 48
  wire :dmmu_tag_access_0_lat_din4, width: 48
  wire :dmmu_tag_access_0_lat_sel0
  wire :dmmu_tag_access_0_lat_sel1
  wire :dmmu_tag_access_0_lat_sel2
  wire :dmmu_tag_access_0_lat_sel3
  wire :dmmu_tag_access_0_lat_sel4
  wire :dmmu_tag_access_0_lat_sel5
  wire :dmmu_tag_access_0_lat_en
  wire :dmmu_tag_access_0_lat_dout, width: 48
  wire :dmmu_access_target_mux_din0, width: 62
  wire :dmmu_access_target_mux_sel0
  wire :dmmu_access_target_mux_din1, width: 62
  wire :dmmu_access_target_mux_sel1
  wire :dmmu_access_target_mux_din2, width: 62
  wire :dmmu_access_target_mux_sel2
  wire :dmmu_access_target_mux_din3, width: 62
  wire :dmmu_access_target_mux_sel3
  wire :dmmu_access_target_mux_din4, width: 62
  wire :dmmu_access_target_mux_sel4
  wire :dmmu_access_target_mux_din5, width: 62
  wire :dmmu_access_target_mux_sel5
  wire :dmmu_access_target_mux_din6, width: 62
  wire :dmmu_access_target_mux_sel6
  wire :dmmu_access_target_mux_din7, width: 62
  wire :dmmu_access_target_mux_sel7
  wire :dmmu_access_target_mux_dout, width: 62
  wire :tag_access_crit_mux_din0, width: 13
  wire :tag_access_crit_mux_din1, width: 13
  wire :tag_access_crit_mux_din2, width: 13
  wire :tag_access_crit_mux_din3, width: 13
  wire :tag_access_crit_mux_din4, width: 13
  wire :tag_access_crit_mux_din5, width: 13
  wire :tag_access_crit_mux_din6, width: 13
  wire :tag_access_crit_mux_din7, width: 13
  wire :tag_access_crit_mux_dout, width: 13
  wire :tag_access_sel_buf_dout, width: 3
  wire :tag_access_mux_din0, width: 35
  wire :tag_access_mux_din1, width: 35
  wire :tag_access_mux_din2, width: 35
  wire :tag_access_mux_din3, width: 35
  wire :tag_access_mux_din4, width: 35
  wire :tag_access_mux_din5, width: 35
  wire :tag_access_mux_din6, width: 35
  wire :tag_access_mux_din7, width: 35
  wire :tag_access_mux_dout, width: 35
  wire :tag_access_buf_dout, width: 48
  wire :zero_context_cmp_din, width: 16
  wire :zero_context_buf_din, width: 2
  wire :zero_context_buf_dout, width: 2
  wire :asi_rd_mux_dout, width: 62
  wire :ps_eq_256m_and_din0, width: 8
  wire :ps_eq_256m_and_din1, width: 8
  wire :ps_eq_256m_and_dout, width: 8
  wire :ps_gt_64k_or_din0, width: 8
  wire :ps_gt_64k_or_din1, width: 8
  wire :ps_gt_64k_or_dout, width: 8
  wire :ps_gt_8k_or_din0, width: 8
  wire :ps_gt_8k_or_din1, width: 8
  wire :ps_gt_8k_or_din2, width: 8
  wire :ps_gt_8k_or_dout, width: 8
  wire :itte_tag_mux_din0, width: 48
  wire :itte_tag_mux_sel0
  wire :itte_tag_mux_din1, width: 48
  wire :itte_tag_mux_sel1
  wire :itte_tag_mux_din2, width: 48
  wire :itte_tag_mux_sel2
  wire :itte_tag_mux_din3, width: 48
  wire :itte_tag_mux_sel3
  wire :itte_tag_mux_dout, width: 48
  wire :dtte_tag_mux_din0, width: 48
  wire :dtte_tag_mux_din1, width: 48
  wire :dtte_tag_mux_din2, width: 48
  wire :dtte_tag_mux_din3, width: 48
  wire :dtte_tag_mux_sel0
  wire :dtte_tag_mux_sel1
  wire :dtte_tag_mux_sel2
  wire :dtte_tag_mux_dout, width: 48
  wire :dtte_tag_buf_dout, width: 48
  wire :itlb_data_in_3_lat_din0, width: 49
  wire :itlb_data_in_3_lat_din1, width: 49
  wire :itlb_data_in_3_lat_din2, width: 49
  wire :itlb_data_in_3_lat_din3, width: 49
  wire :itlb_data_in_3_lat_sel0
  wire :itlb_data_in_3_lat_sel1
  wire :itlb_data_in_3_lat_sel2
  wire :itlb_data_in_3_lat_sel3
  wire :itlb_data_in_3_lat_en
  wire :itlb_data_in_3_lat_dout, width: 49
  wire :itlb_data_in_2_lat_din0, width: 49
  wire :itlb_data_in_2_lat_din1, width: 49
  wire :itlb_data_in_2_lat_din2, width: 49
  wire :itlb_data_in_2_lat_din3, width: 49
  wire :itlb_data_in_2_lat_sel0
  wire :itlb_data_in_2_lat_sel1
  wire :itlb_data_in_2_lat_sel2
  wire :itlb_data_in_2_lat_sel3
  wire :itlb_data_in_2_lat_en
  wire :itlb_data_in_2_lat_dout, width: 49
  wire :itlb_data_in_1_lat_din0, width: 49
  wire :itlb_data_in_1_lat_din1, width: 49
  wire :itlb_data_in_1_lat_din2, width: 49
  wire :itlb_data_in_1_lat_din3, width: 49
  wire :itlb_data_in_1_lat_sel0
  wire :itlb_data_in_1_lat_sel1
  wire :itlb_data_in_1_lat_sel2
  wire :itlb_data_in_1_lat_sel3
  wire :itlb_data_in_1_lat_en
  wire :itlb_data_in_1_lat_dout, width: 49
  wire :itlb_data_in_0_lat_din0, width: 49
  wire :itlb_data_in_0_lat_din1, width: 49
  wire :itlb_data_in_0_lat_din2, width: 49
  wire :itlb_data_in_0_lat_din3, width: 49
  wire :itlb_data_in_0_lat_sel0
  wire :itlb_data_in_0_lat_sel1
  wire :itlb_data_in_0_lat_sel2
  wire :itlb_data_in_0_lat_sel3
  wire :itlb_data_in_0_lat_en
  wire :itlb_data_in_0_lat_dout, width: 49
  wire :dtlb_data_in_3_lat_din0, width: 51
  wire :dtlb_data_in_3_lat_din1, width: 51
  wire :dtlb_data_in_3_lat_din2, width: 51
  wire :dtlb_data_in_3_lat_din3, width: 51
  wire :dtlb_data_in_3_lat_sel0
  wire :dtlb_data_in_3_lat_sel1
  wire :dtlb_data_in_3_lat_sel2
  wire :dtlb_data_in_3_lat_sel3
  wire :dtlb_data_in_3_lat_en
  wire :dtlb_data_in_3_lat_dout, width: 51
  wire :dtlb_data_in_2_lat_din0, width: 51
  wire :dtlb_data_in_2_lat_din1, width: 51
  wire :dtlb_data_in_2_lat_din2, width: 51
  wire :dtlb_data_in_2_lat_din3, width: 51
  wire :dtlb_data_in_2_lat_sel0
  wire :dtlb_data_in_2_lat_sel1
  wire :dtlb_data_in_2_lat_sel2
  wire :dtlb_data_in_2_lat_sel3
  wire :dtlb_data_in_2_lat_en
  wire :dtlb_data_in_2_lat_dout, width: 51
  wire :dtlb_data_in_1_lat_din0, width: 51
  wire :dtlb_data_in_1_lat_din1, width: 51
  wire :dtlb_data_in_1_lat_din2, width: 51
  wire :dtlb_data_in_1_lat_din3, width: 51
  wire :dtlb_data_in_1_lat_sel0
  wire :dtlb_data_in_1_lat_sel1
  wire :dtlb_data_in_1_lat_sel2
  wire :dtlb_data_in_1_lat_sel3
  wire :dtlb_data_in_1_lat_en
  wire :dtlb_data_in_1_lat_dout, width: 51
  wire :dtlb_data_in_0_lat_din0, width: 51
  wire :dtlb_data_in_0_lat_din1, width: 51
  wire :dtlb_data_in_0_lat_din2, width: 51
  wire :dtlb_data_in_0_lat_din3, width: 51
  wire :dtlb_data_in_0_lat_sel0
  wire :dtlb_data_in_0_lat_sel1
  wire :dtlb_data_in_0_lat_sel2
  wire :dtlb_data_in_0_lat_sel3
  wire :dtlb_data_in_0_lat_en
  wire :dtlb_data_in_0_lat_dout, width: 51
  wire :itte_data_mux_din0, width: 53
  wire :itte_data_mux_sel0
  wire :itte_data_mux_din1, width: 53
  wire :itte_data_mux_sel1
  wire :itte_data_mux_din2, width: 53
  wire :itte_data_mux_sel2
  wire :itte_data_mux_din3, width: 53
  wire :itte_data_mux_sel3
  wire :itte_data_mux_dout, width: 53
  wire :itte_tag_data_b_nor_din1, width: 48
  wire :itte_tag_data_b_nor_dout, width: 48
  wire :dtte_data_mux_din0, width: 55
  wire :dtte_data_mux_din1, width: 55
  wire :dtte_data_mux_din2, width: 55
  wire :dtte_data_mux_din3, width: 55
  wire :dtte_data_mux_sel0
  wire :dtte_data_mux_sel1
  wire :dtte_data_mux_sel2
  wire :dtte_data_mux_dout, width: 55
  wire :dtte_data_buf_dout, width: 55
  wire :mra_wr_data_unused_2_0, width: 3
  wire :mra_wr_data_unused_12_10, width: 3
  wire :asd_asi_rd_data_63_62, width: 2

  instance :clk_control_buf, MmuAsdDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :mra_read_1_lat, MmuAsdDpMsffMacroMinbuff1Stack58cWidth24
  port :mra_read_1_lat_din => [:mra_read_1_lat, :din]
  port :clk => [:mra_read_1_lat, :clk]
  port :asi_mra_rd_en_last => [:mra_read_1_lat, :en]
  port :se => [:mra_read_1_lat, :se]
  port :mra_read_1_lat_scanin => [:mra_read_1_lat, :scan_in]
  port :siclk => [:mra_read_1_lat, :siclk]
  port :soclk => [:mra_read_1_lat, :soclk]
  port :pce_ov => [:mra_read_1_lat, :pce_ov]
  port :stop => [:mra_read_1_lat, :stop]
  port [:mra_read_1_lat, :dout] => :mra_read_1_lat_dout
  port [:mra_read_1_lat, :scan_out] => :mra_read_1_lat_scanout

  instance :mra_read_0_lat, MmuAsdDpMsffMacroMinbuff1Stack58cWidth58
  port :mra_read_0_lat_din => [:mra_read_0_lat, :din]
  port :clk => [:mra_read_0_lat, :clk]
  port :asi_mra_rd_en_last => [:mra_read_0_lat, :en]
  port :se => [:mra_read_0_lat, :se]
  port :mra_read_0_lat_scanin => [:mra_read_0_lat, :scan_in]
  port :siclk => [:mra_read_0_lat, :siclk]
  port :soclk => [:mra_read_0_lat, :soclk]
  port :pce_ov => [:mra_read_0_lat, :pce_ov]
  port :stop => [:mra_read_0_lat, :stop]
  port [:mra_read_0_lat, :dout] => :mra_read_0_lat_dout
  port [:mra_read_0_lat, :scan_out] => :mra_read_0_lat_scanout

  instance :p_context_lat, MmuAsdDpMsffMacroMuxAonpePorts4Stack58cWidth52
  port :p_context_lat_din0 => [:p_context_lat, :din0]
  port :p_context_lat_sel0 => [:p_context_lat, :sel0]
  port :p_context_lat_din1 => [:p_context_lat, :din1]
  port :p_context_lat_sel1 => [:p_context_lat, :sel1]
  port :p_context_lat_din2 => [:p_context_lat, :din2]
  port :p_context_lat_sel2 => [:p_context_lat, :sel2]
  port :p_context_lat_din3 => [:p_context_lat, :din3]
  port :p_context_lat_sel3 => [:p_context_lat, :sel3]
  port :clk => [:p_context_lat, :clk]
  port :asi_p_context_0_en => [:p_context_lat, :en]
  port :tcu_scan_en_wmr => [:p_context_lat, :se]
  port :p_context_lat_wmr_scanin => [:p_context_lat, :scan_in]
  port :spc_aclk_wmr => [:p_context_lat, :siclk]
  port :soclk => [:p_context_lat, :soclk]
  port :pce_ov => [:p_context_lat, :pce_ov]
  port :stop => [:p_context_lat, :stop]
  port [:p_context_lat, :dout] => :p_context_lat_dout
  port [:p_context_lat, :scan_out] => :p_context_lat_wmr_scanout

  instance :pc_w_buf, MmuAsdDpBuffMacroLeft13Stack58cWidth35
  port :tlu_pc_w => [:pc_w_buf, :din]
  port [:pc_w_buf, :dout] => :pc_w_buf_dout

  instance :immu_tag_access_3_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :immu_tag_access_3_lat_din0 => [:immu_tag_access_3_lat, :din0]
  port :immu_tag_access_3_lat_din1 => [:immu_tag_access_3_lat, :din1]
  port :immu_tag_access_3_lat_din2 => [:immu_tag_access_3_lat, :din2]
  port :immu_tag_access_3_lat_din3 => [:immu_tag_access_3_lat, :din3]
  port :immu_tag_access_3_lat_din4 => [:immu_tag_access_3_lat, :din4]
  port :htd_tagaccess_din => [:immu_tag_access_3_lat, :din5]
  port :immu_tag_access_3 => [:immu_tag_access_3_lat, :din6]
  port :immu_tag_access_3_lat_sel0 => [:immu_tag_access_3_lat, :sel0]
  port :immu_tag_access_3_lat_sel1 => [:immu_tag_access_3_lat, :sel1]
  port :immu_tag_access_3_lat_sel2 => [:immu_tag_access_3_lat, :sel2]
  port :immu_tag_access_3_lat_sel3 => [:immu_tag_access_3_lat, :sel3]
  port :immu_tag_access_3_lat_sel4 => [:immu_tag_access_3_lat, :sel4]
  port :immu_tag_access_3_lat_sel5 => [:immu_tag_access_3_lat, :sel5]
  port :clk => [:immu_tag_access_3_lat, :clk]
  port :immu_tag_access_3_lat_en => [:immu_tag_access_3_lat, :en]
  port :tcu_scan_en_wmr => [:immu_tag_access_3_lat, :se]
  port :immu_tag_access_3_lat_wmr_scanin => [:immu_tag_access_3_lat, :scan_in]
  port :spc_aclk_wmr => [:immu_tag_access_3_lat, :siclk]
  port :soclk => [:immu_tag_access_3_lat, :soclk]
  port :pce_ov => [:immu_tag_access_3_lat, :pce_ov]
  port :stop => [:immu_tag_access_3_lat, :stop]
  port [:immu_tag_access_3_lat, :dout] => :immu_tag_access_3_lat_dout
  port [:immu_tag_access_3_lat, :scan_out] => :immu_tag_access_3_lat_wmr_scanout

  instance :immu_tag_access_2_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :immu_tag_access_2_lat_din0 => [:immu_tag_access_2_lat, :din0]
  port :immu_tag_access_2_lat_din1 => [:immu_tag_access_2_lat, :din1]
  port :immu_tag_access_2_lat_din2 => [:immu_tag_access_2_lat, :din2]
  port :immu_tag_access_2_lat_din3 => [:immu_tag_access_2_lat, :din3]
  port :immu_tag_access_2_lat_din4 => [:immu_tag_access_2_lat, :din4]
  port :htd_tagaccess_din => [:immu_tag_access_2_lat, :din5]
  port :immu_tag_access_2 => [:immu_tag_access_2_lat, :din6]
  port :immu_tag_access_2_lat_sel0 => [:immu_tag_access_2_lat, :sel0]
  port :immu_tag_access_2_lat_sel1 => [:immu_tag_access_2_lat, :sel1]
  port :immu_tag_access_2_lat_sel2 => [:immu_tag_access_2_lat, :sel2]
  port :immu_tag_access_2_lat_sel3 => [:immu_tag_access_2_lat, :sel3]
  port :immu_tag_access_2_lat_sel4 => [:immu_tag_access_2_lat, :sel4]
  port :immu_tag_access_2_lat_sel5 => [:immu_tag_access_2_lat, :sel5]
  port :clk => [:immu_tag_access_2_lat, :clk]
  port :immu_tag_access_2_lat_en => [:immu_tag_access_2_lat, :en]
  port :tcu_scan_en_wmr => [:immu_tag_access_2_lat, :se]
  port :immu_tag_access_2_lat_wmr_scanin => [:immu_tag_access_2_lat, :scan_in]
  port :spc_aclk_wmr => [:immu_tag_access_2_lat, :siclk]
  port :soclk => [:immu_tag_access_2_lat, :soclk]
  port :pce_ov => [:immu_tag_access_2_lat, :pce_ov]
  port :stop => [:immu_tag_access_2_lat, :stop]
  port [:immu_tag_access_2_lat, :dout] => :immu_tag_access_2_lat_dout
  port [:immu_tag_access_2_lat, :scan_out] => :immu_tag_access_2_lat_wmr_scanout

  instance :immu_tag_access_1_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :immu_tag_access_1_lat_din0 => [:immu_tag_access_1_lat, :din0]
  port :immu_tag_access_1_lat_din1 => [:immu_tag_access_1_lat, :din1]
  port :immu_tag_access_1_lat_din2 => [:immu_tag_access_1_lat, :din2]
  port :immu_tag_access_1_lat_din3 => [:immu_tag_access_1_lat, :din3]
  port :immu_tag_access_1_lat_din4 => [:immu_tag_access_1_lat, :din4]
  port :htd_tagaccess_din => [:immu_tag_access_1_lat, :din5]
  port :immu_tag_access_1 => [:immu_tag_access_1_lat, :din6]
  port :immu_tag_access_1_lat_sel0 => [:immu_tag_access_1_lat, :sel0]
  port :immu_tag_access_1_lat_sel1 => [:immu_tag_access_1_lat, :sel1]
  port :immu_tag_access_1_lat_sel2 => [:immu_tag_access_1_lat, :sel2]
  port :immu_tag_access_1_lat_sel3 => [:immu_tag_access_1_lat, :sel3]
  port :immu_tag_access_1_lat_sel4 => [:immu_tag_access_1_lat, :sel4]
  port :immu_tag_access_1_lat_sel5 => [:immu_tag_access_1_lat, :sel5]
  port :clk => [:immu_tag_access_1_lat, :clk]
  port :immu_tag_access_1_lat_en => [:immu_tag_access_1_lat, :en]
  port :tcu_scan_en_wmr => [:immu_tag_access_1_lat, :se]
  port :immu_tag_access_1_lat_wmr_scanin => [:immu_tag_access_1_lat, :scan_in]
  port :spc_aclk_wmr => [:immu_tag_access_1_lat, :siclk]
  port :soclk => [:immu_tag_access_1_lat, :soclk]
  port :pce_ov => [:immu_tag_access_1_lat, :pce_ov]
  port :stop => [:immu_tag_access_1_lat, :stop]
  port [:immu_tag_access_1_lat, :dout] => :immu_tag_access_1_lat_dout
  port [:immu_tag_access_1_lat, :scan_out] => :immu_tag_access_1_lat_wmr_scanout

  instance :immu_tag_access_0_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :immu_tag_access_0_lat_din0 => [:immu_tag_access_0_lat, :din0]
  port :immu_tag_access_0_lat_din1 => [:immu_tag_access_0_lat, :din1]
  port :immu_tag_access_0_lat_din2 => [:immu_tag_access_0_lat, :din2]
  port :immu_tag_access_0_lat_din3 => [:immu_tag_access_0_lat, :din3]
  port :immu_tag_access_0_lat_din4 => [:immu_tag_access_0_lat, :din4]
  port :htd_tagaccess_din => [:immu_tag_access_0_lat, :din5]
  port :immu_tag_access_0 => [:immu_tag_access_0_lat, :din6]
  port :immu_tag_access_0_lat_sel0 => [:immu_tag_access_0_lat, :sel0]
  port :immu_tag_access_0_lat_sel1 => [:immu_tag_access_0_lat, :sel1]
  port :immu_tag_access_0_lat_sel2 => [:immu_tag_access_0_lat, :sel2]
  port :immu_tag_access_0_lat_sel3 => [:immu_tag_access_0_lat, :sel3]
  port :immu_tag_access_0_lat_sel4 => [:immu_tag_access_0_lat, :sel4]
  port :immu_tag_access_0_lat_sel5 => [:immu_tag_access_0_lat, :sel5]
  port :clk => [:immu_tag_access_0_lat, :clk]
  port :immu_tag_access_0_lat_en => [:immu_tag_access_0_lat, :en]
  port :tcu_scan_en_wmr => [:immu_tag_access_0_lat, :se]
  port :immu_tag_access_0_lat_wmr_scanin => [:immu_tag_access_0_lat, :scan_in]
  port :spc_aclk_wmr => [:immu_tag_access_0_lat, :siclk]
  port :soclk => [:immu_tag_access_0_lat, :soclk]
  port :pce_ov => [:immu_tag_access_0_lat, :pce_ov]
  port :stop => [:immu_tag_access_0_lat, :stop]
  port [:immu_tag_access_0_lat, :dout] => :immu_tag_access_0_lat_dout
  port [:immu_tag_access_0_lat, :scan_out] => :immu_tag_access_0_lat_wmr_scanout

  instance :immu_access_target_mux, MmuAsdDpMuxMacroMuxAonpePorts8Width62
  port :immu_access_target_mux_din0 => [:immu_access_target_mux, :din0]
  port :immu_access_target_mux_sel0 => [:immu_access_target_mux, :sel0]
  port :immu_access_target_mux_din1 => [:immu_access_target_mux, :din1]
  port :immu_access_target_mux_sel1 => [:immu_access_target_mux, :sel1]
  port :immu_access_target_mux_din2 => [:immu_access_target_mux, :din2]
  port :immu_access_target_mux_sel2 => [:immu_access_target_mux, :sel2]
  port :immu_access_target_mux_din3 => [:immu_access_target_mux, :din3]
  port :immu_access_target_mux_sel3 => [:immu_access_target_mux, :sel3]
  port :immu_access_target_mux_din4 => [:immu_access_target_mux, :din4]
  port :immu_access_target_mux_sel4 => [:immu_access_target_mux, :sel4]
  port :immu_access_target_mux_din5 => [:immu_access_target_mux, :din5]
  port :immu_access_target_mux_sel5 => [:immu_access_target_mux, :sel5]
  port :immu_access_target_mux_din6 => [:immu_access_target_mux, :din6]
  port :immu_access_target_mux_sel6 => [:immu_access_target_mux, :sel6]
  port :immu_access_target_mux_din7 => [:immu_access_target_mux, :din7]
  port :immu_access_target_mux_sel7 => [:immu_access_target_mux, :sel7]
  port [:immu_access_target_mux, :dout] => :immu_access_target_mux_dout

  instance :dmmu_tag_access_3_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :dmmu_tag_access_3_lat_din0 => [:dmmu_tag_access_3_lat, :din0]
  port :dmmu_tag_access_3_lat_din1 => [:dmmu_tag_access_3_lat, :din1]
  port :dmmu_tag_access_3_lat_din2 => [:dmmu_tag_access_3_lat, :din2]
  port :dmmu_tag_access_3_lat_din3 => [:dmmu_tag_access_3_lat, :din3]
  port :dmmu_tag_access_3_lat_din4 => [:dmmu_tag_access_3_lat, :din4]
  port :htd_tagaccess_din => [:dmmu_tag_access_3_lat, :din5]
  port :dmmu_tag_access_3 => [:dmmu_tag_access_3_lat, :din6]
  port :dmmu_tag_access_3_lat_sel0 => [:dmmu_tag_access_3_lat, :sel0]
  port :dmmu_tag_access_3_lat_sel1 => [:dmmu_tag_access_3_lat, :sel1]
  port :dmmu_tag_access_3_lat_sel2 => [:dmmu_tag_access_3_lat, :sel2]
  port :dmmu_tag_access_3_lat_sel3 => [:dmmu_tag_access_3_lat, :sel3]
  port :dmmu_tag_access_3_lat_sel4 => [:dmmu_tag_access_3_lat, :sel4]
  port :dmmu_tag_access_3_lat_sel5 => [:dmmu_tag_access_3_lat, :sel5]
  port :clk => [:dmmu_tag_access_3_lat, :clk]
  port :dmmu_tag_access_3_lat_en => [:dmmu_tag_access_3_lat, :en]
  port :tcu_scan_en_wmr => [:dmmu_tag_access_3_lat, :se]
  port :dmmu_tag_access_3_lat_wmr_scanin => [:dmmu_tag_access_3_lat, :scan_in]
  port :spc_aclk_wmr => [:dmmu_tag_access_3_lat, :siclk]
  port :soclk => [:dmmu_tag_access_3_lat, :soclk]
  port :pce_ov => [:dmmu_tag_access_3_lat, :pce_ov]
  port :stop => [:dmmu_tag_access_3_lat, :stop]
  port [:dmmu_tag_access_3_lat, :dout] => :dmmu_tag_access_3_lat_dout
  port [:dmmu_tag_access_3_lat, :scan_out] => :dmmu_tag_access_3_lat_wmr_scanout

  instance :dmmu_tag_access_2_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :dmmu_tag_access_2_lat_din0 => [:dmmu_tag_access_2_lat, :din0]
  port :dmmu_tag_access_2_lat_din1 => [:dmmu_tag_access_2_lat, :din1]
  port :dmmu_tag_access_2_lat_din2 => [:dmmu_tag_access_2_lat, :din2]
  port :dmmu_tag_access_2_lat_din3 => [:dmmu_tag_access_2_lat, :din3]
  port :dmmu_tag_access_2_lat_din4 => [:dmmu_tag_access_2_lat, :din4]
  port :htd_tagaccess_din => [:dmmu_tag_access_2_lat, :din5]
  port :dmmu_tag_access_2 => [:dmmu_tag_access_2_lat, :din6]
  port :dmmu_tag_access_2_lat_sel0 => [:dmmu_tag_access_2_lat, :sel0]
  port :dmmu_tag_access_2_lat_sel1 => [:dmmu_tag_access_2_lat, :sel1]
  port :dmmu_tag_access_2_lat_sel2 => [:dmmu_tag_access_2_lat, :sel2]
  port :dmmu_tag_access_2_lat_sel3 => [:dmmu_tag_access_2_lat, :sel3]
  port :dmmu_tag_access_2_lat_sel4 => [:dmmu_tag_access_2_lat, :sel4]
  port :dmmu_tag_access_2_lat_sel5 => [:dmmu_tag_access_2_lat, :sel5]
  port :clk => [:dmmu_tag_access_2_lat, :clk]
  port :dmmu_tag_access_2_lat_en => [:dmmu_tag_access_2_lat, :en]
  port :tcu_scan_en_wmr => [:dmmu_tag_access_2_lat, :se]
  port :dmmu_tag_access_2_lat_wmr_scanin => [:dmmu_tag_access_2_lat, :scan_in]
  port :spc_aclk_wmr => [:dmmu_tag_access_2_lat, :siclk]
  port :soclk => [:dmmu_tag_access_2_lat, :soclk]
  port :pce_ov => [:dmmu_tag_access_2_lat, :pce_ov]
  port :stop => [:dmmu_tag_access_2_lat, :stop]
  port [:dmmu_tag_access_2_lat, :dout] => :dmmu_tag_access_2_lat_dout
  port [:dmmu_tag_access_2_lat, :scan_out] => :dmmu_tag_access_2_lat_wmr_scanout

  instance :dmmu_tag_access_1_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :dmmu_tag_access_1_lat_din0 => [:dmmu_tag_access_1_lat, :din0]
  port :dmmu_tag_access_1_lat_din1 => [:dmmu_tag_access_1_lat, :din1]
  port :dmmu_tag_access_1_lat_din2 => [:dmmu_tag_access_1_lat, :din2]
  port :dmmu_tag_access_1_lat_din3 => [:dmmu_tag_access_1_lat, :din3]
  port :dmmu_tag_access_1_lat_din4 => [:dmmu_tag_access_1_lat, :din4]
  port :htd_tagaccess_din => [:dmmu_tag_access_1_lat, :din5]
  port :dmmu_tag_access_1 => [:dmmu_tag_access_1_lat, :din6]
  port :dmmu_tag_access_1_lat_sel0 => [:dmmu_tag_access_1_lat, :sel0]
  port :dmmu_tag_access_1_lat_sel1 => [:dmmu_tag_access_1_lat, :sel1]
  port :dmmu_tag_access_1_lat_sel2 => [:dmmu_tag_access_1_lat, :sel2]
  port :dmmu_tag_access_1_lat_sel3 => [:dmmu_tag_access_1_lat, :sel3]
  port :dmmu_tag_access_1_lat_sel4 => [:dmmu_tag_access_1_lat, :sel4]
  port :dmmu_tag_access_1_lat_sel5 => [:dmmu_tag_access_1_lat, :sel5]
  port :clk => [:dmmu_tag_access_1_lat, :clk]
  port :dmmu_tag_access_1_lat_en => [:dmmu_tag_access_1_lat, :en]
  port :tcu_scan_en_wmr => [:dmmu_tag_access_1_lat, :se]
  port :dmmu_tag_access_1_lat_wmr_scanin => [:dmmu_tag_access_1_lat, :scan_in]
  port :spc_aclk_wmr => [:dmmu_tag_access_1_lat, :siclk]
  port :soclk => [:dmmu_tag_access_1_lat, :soclk]
  port :pce_ov => [:dmmu_tag_access_1_lat, :pce_ov]
  port :stop => [:dmmu_tag_access_1_lat, :stop]
  port [:dmmu_tag_access_1_lat, :dout] => :dmmu_tag_access_1_lat_dout
  port [:dmmu_tag_access_1_lat, :scan_out] => :dmmu_tag_access_1_lat_wmr_scanout

  instance :dmmu_tag_access_0_lat, MmuAsdDpMsffMacroMuxAopePorts7Stack58cWidth48
  port :dmmu_tag_access_0_lat_din0 => [:dmmu_tag_access_0_lat, :din0]
  port :dmmu_tag_access_0_lat_din1 => [:dmmu_tag_access_0_lat, :din1]
  port :dmmu_tag_access_0_lat_din2 => [:dmmu_tag_access_0_lat, :din2]
  port :dmmu_tag_access_0_lat_din3 => [:dmmu_tag_access_0_lat, :din3]
  port :dmmu_tag_access_0_lat_din4 => [:dmmu_tag_access_0_lat, :din4]
  port :htd_tagaccess_din => [:dmmu_tag_access_0_lat, :din5]
  port :dmmu_tag_access_0 => [:dmmu_tag_access_0_lat, :din6]
  port :dmmu_tag_access_0_lat_sel0 => [:dmmu_tag_access_0_lat, :sel0]
  port :dmmu_tag_access_0_lat_sel1 => [:dmmu_tag_access_0_lat, :sel1]
  port :dmmu_tag_access_0_lat_sel2 => [:dmmu_tag_access_0_lat, :sel2]
  port :dmmu_tag_access_0_lat_sel3 => [:dmmu_tag_access_0_lat, :sel3]
  port :dmmu_tag_access_0_lat_sel4 => [:dmmu_tag_access_0_lat, :sel4]
  port :dmmu_tag_access_0_lat_sel5 => [:dmmu_tag_access_0_lat, :sel5]
  port :clk => [:dmmu_tag_access_0_lat, :clk]
  port :dmmu_tag_access_0_lat_en => [:dmmu_tag_access_0_lat, :en]
  port :tcu_scan_en_wmr => [:dmmu_tag_access_0_lat, :se]
  port :dmmu_tag_access_0_lat_wmr_scanin => [:dmmu_tag_access_0_lat, :scan_in]
  port :spc_aclk_wmr => [:dmmu_tag_access_0_lat, :siclk]
  port :soclk => [:dmmu_tag_access_0_lat, :soclk]
  port :pce_ov => [:dmmu_tag_access_0_lat, :pce_ov]
  port :stop => [:dmmu_tag_access_0_lat, :stop]
  port [:dmmu_tag_access_0_lat, :dout] => :dmmu_tag_access_0_lat_dout
  port [:dmmu_tag_access_0_lat, :scan_out] => :dmmu_tag_access_0_lat_wmr_scanout

  instance :dmmu_access_target_mux, MmuAsdDpMuxMacroMuxAonpePorts8Width62
  port :dmmu_access_target_mux_din0 => [:dmmu_access_target_mux, :din0]
  port :dmmu_access_target_mux_sel0 => [:dmmu_access_target_mux, :sel0]
  port :dmmu_access_target_mux_din1 => [:dmmu_access_target_mux, :din1]
  port :dmmu_access_target_mux_sel1 => [:dmmu_access_target_mux, :sel1]
  port :dmmu_access_target_mux_din2 => [:dmmu_access_target_mux, :din2]
  port :dmmu_access_target_mux_sel2 => [:dmmu_access_target_mux, :sel2]
  port :dmmu_access_target_mux_din3 => [:dmmu_access_target_mux, :din3]
  port :dmmu_access_target_mux_sel3 => [:dmmu_access_target_mux, :sel3]
  port :dmmu_access_target_mux_din4 => [:dmmu_access_target_mux, :din4]
  port :dmmu_access_target_mux_sel4 => [:dmmu_access_target_mux, :sel4]
  port :dmmu_access_target_mux_din5 => [:dmmu_access_target_mux, :din5]
  port :dmmu_access_target_mux_sel5 => [:dmmu_access_target_mux, :sel5]
  port :dmmu_access_target_mux_din6 => [:dmmu_access_target_mux, :din6]
  port :dmmu_access_target_mux_sel6 => [:dmmu_access_target_mux, :sel6]
  port :dmmu_access_target_mux_din7 => [:dmmu_access_target_mux, :din7]
  port :dmmu_access_target_mux_sel7 => [:dmmu_access_target_mux, :sel7]
  port [:dmmu_access_target_mux, :dout] => :dmmu_access_target_mux_dout

  instance :tag_access_crit_mux, MmuAsdDpMuxMacroMuxAodecPorts8Stack58cWidth13
  port :tag_access_crit_mux_din0 => [:tag_access_crit_mux, :din0]
  port :tag_access_crit_mux_din1 => [:tag_access_crit_mux, :din1]
  port :tag_access_crit_mux_din2 => [:tag_access_crit_mux, :din2]
  port :tag_access_crit_mux_din3 => [:tag_access_crit_mux, :din3]
  port :tag_access_crit_mux_din4 => [:tag_access_crit_mux, :din4]
  port :tag_access_crit_mux_din5 => [:tag_access_crit_mux, :din5]
  port :tag_access_crit_mux_din6 => [:tag_access_crit_mux, :din6]
  port :tag_access_crit_mux_din7 => [:tag_access_crit_mux, :din7]
  port :asi_tag_access_sel => [:tag_access_crit_mux, :sel]
  port [:tag_access_crit_mux, :dout] => :tag_access_crit_mux_dout

  instance :tag_access_sel_buf, MmuAsdDpBuffMacroStack58cWidth3
  port :asi_tag_access_sel => [:tag_access_sel_buf, :din]
  port [:tag_access_sel_buf, :dout] => :tag_access_sel_buf_dout

  instance :tag_access_mux, MmuAsdDpMuxMacroLeft13MuxAodecPorts8Stack58cWidth35
  port :tag_access_mux_din0 => [:tag_access_mux, :din0]
  port :tag_access_mux_din1 => [:tag_access_mux, :din1]
  port :tag_access_mux_din2 => [:tag_access_mux, :din2]
  port :tag_access_mux_din3 => [:tag_access_mux, :din3]
  port :tag_access_mux_din4 => [:tag_access_mux, :din4]
  port :tag_access_mux_din5 => [:tag_access_mux, :din5]
  port :tag_access_mux_din6 => [:tag_access_mux, :din6]
  port :tag_access_mux_din7 => [:tag_access_mux, :din7]
  port :tag_access_sel => [:tag_access_mux, :sel]
  port [:tag_access_mux, :dout] => :tag_access_mux_dout

  instance :tag_access_buf, MmuAsdDpBuffMacroRep1Stack58cWidth48
  port :tag_access => [:tag_access_buf, :din]
  port [:tag_access_buf, :dout] => :tag_access_buf_dout

  instance :zero_context_cmp, MmuAsdDpZeroMacroWidth16
  port :zero_context_cmp_din => [:zero_context_cmp, :din]
  port [:zero_context_cmp, :dout] => :zero_context

  instance :bit1_nor, MmuAsdDpNorMacroPorts2Width1
  port :zero_context => [:bit1_nor, :din0]
  port :asi_rd_tsb_ptr_ => [:bit1_nor, :din1]
  port [:bit1_nor, :dout] => :bit1

  instance :bit1_or, MmuAsdDpOrMacroPorts2Width1
  port :bit1 => [:bit1_or, :din0]
  port :asi_mra_rd_addr_bit_1 => [:bit1_or, :din1]
  port [:bit1_or, :dout] => :asd_mra_rd_addr_bit_1

  instance :zero_context_buf, MmuAsdDpBuffMacroRep1Width2
  port :zero_context_buf_din => [:zero_context_buf, :din]
  port [:zero_context_buf, :dout] => :zero_context_buf_dout

  instance :asi_rd_mux, MmuAsdDpMsffMacroMuxAonpePorts2Width62
  port :immu_access_target => [:asi_rd_mux, :din0]
  port :asi_rd_i_access_target => [:asi_rd_mux, :sel0]
  port :dmmu_access_target => [:asi_rd_mux, :din1]
  port :asi_rd_d_access_target => [:asi_rd_mux, :sel1]
  port :clk => [:asi_rd_mux, :clk]
  port :asi_rd_access_target => [:asi_rd_mux, :en]
  port :se => [:asi_rd_mux, :se]
  port :asi_rd_mux_scanin => [:asi_rd_mux, :scan_in]
  port :siclk => [:asi_rd_mux, :siclk]
  port :soclk => [:asi_rd_mux, :soclk]
  port :pce_ov => [:asi_rd_mux, :pce_ov]
  port :stop => [:asi_rd_mux, :stop]
  port [:asi_rd_mux, :dout] => :asi_rd_mux_dout
  port [:asi_rd_mux, :scan_out] => :asi_rd_mux_scanout

  instance :ps_eq_256m_and, MmuAsdDpAndMacroPorts2Stack58cWidth8
  port :ps_eq_256m_and_din0 => [:ps_eq_256m_and, :din0]
  port :ps_eq_256m_and_din1 => [:ps_eq_256m_and, :din1]
  port [:ps_eq_256m_and, :dout] => :ps_eq_256m_and_dout

  instance :ps_gt_64k_or, MmuAsdDpOrMacroPorts2Stack58cWidth8
  port :ps_gt_64k_or_din0 => [:ps_gt_64k_or, :din0]
  port :ps_gt_64k_or_din1 => [:ps_gt_64k_or, :din1]
  port [:ps_gt_64k_or, :dout] => :ps_gt_64k_or_dout

  instance :ps_gt_8k_or, MmuAsdDpOrMacroPorts3Stack58cWidth8
  port :ps_gt_8k_or_din0 => [:ps_gt_8k_or, :din0]
  port :ps_gt_8k_or_din1 => [:ps_gt_8k_or, :din1]
  port :ps_gt_8k_or_din2 => [:ps_gt_8k_or, :din2]
  port [:ps_gt_8k_or, :dout] => :ps_gt_8k_or_dout

  instance :itte_tag_mux, MmuAsdDpMuxMacroMuxAonpePorts4Stack58cWidth48
  port :itte_tag_mux_din0 => [:itte_tag_mux, :din0]
  port :itte_tag_mux_sel0 => [:itte_tag_mux, :sel0]
  port :itte_tag_mux_din1 => [:itte_tag_mux, :din1]
  port :itte_tag_mux_sel1 => [:itte_tag_mux, :sel1]
  port :itte_tag_mux_din2 => [:itte_tag_mux, :din2]
  port :itte_tag_mux_sel2 => [:itte_tag_mux, :sel2]
  port :itte_tag_mux_din3 => [:itte_tag_mux, :din3]
  port :itte_tag_mux_sel3 => [:itte_tag_mux, :sel3]
  port [:itte_tag_mux, :dout] => :itte_tag_mux_dout

  instance :dtte_tag_mux, MmuAsdDpMuxMacroDmux8xMuxAopePorts4Stack58cWidth48
  port :dtte_tag_mux_din0 => [:dtte_tag_mux, :din0]
  port :dtte_tag_mux_din1 => [:dtte_tag_mux, :din1]
  port :dtte_tag_mux_din2 => [:dtte_tag_mux, :din2]
  port :dtte_tag_mux_din3 => [:dtte_tag_mux, :din3]
  port :dtte_tag_mux_sel0 => [:dtte_tag_mux, :sel0]
  port :dtte_tag_mux_sel1 => [:dtte_tag_mux, :sel1]
  port :dtte_tag_mux_sel2 => [:dtte_tag_mux, :sel2]
  port [:dtte_tag_mux, :dout] => :dtte_tag_mux_dout

  instance :dtte_tag_buf, MmuAsdDpBuffMacroRep1Stack58cWidth48
  port :dtte_tag => [:dtte_tag_buf, :din]
  port [:dtte_tag_buf, :dout] => :dtte_tag_buf_dout

  instance :itlb_data_in_3_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth49
  port :itlb_data_in_3_lat_din0 => [:itlb_data_in_3_lat, :din0]
  port :itlb_data_in_3_lat_din1 => [:itlb_data_in_3_lat, :din1]
  port :itlb_data_in_3_lat_din2 => [:itlb_data_in_3_lat, :din2]
  port :itlb_data_in_3_lat_din3 => [:itlb_data_in_3_lat, :din3]
  port :itlb_data_in_3 => [:itlb_data_in_3_lat, :din4]
  port :itlb_data_in_3_lat_sel0 => [:itlb_data_in_3_lat, :sel0]
  port :itlb_data_in_3_lat_sel1 => [:itlb_data_in_3_lat, :sel1]
  port :itlb_data_in_3_lat_sel2 => [:itlb_data_in_3_lat, :sel2]
  port :itlb_data_in_3_lat_sel3 => [:itlb_data_in_3_lat, :sel3]
  port :clk => [:itlb_data_in_3_lat, :clk]
  port :itlb_data_in_3_lat_en => [:itlb_data_in_3_lat, :en]
  port :se => [:itlb_data_in_3_lat, :se]
  port :itlb_data_in_3_lat_scanin => [:itlb_data_in_3_lat, :scan_in]
  port :siclk => [:itlb_data_in_3_lat, :siclk]
  port :soclk => [:itlb_data_in_3_lat, :soclk]
  port :pce_ov => [:itlb_data_in_3_lat, :pce_ov]
  port :stop => [:itlb_data_in_3_lat, :stop]
  port [:itlb_data_in_3_lat, :dout] => :itlb_data_in_3_lat_dout
  port [:itlb_data_in_3_lat, :scan_out] => :itlb_data_in_3_lat_scanout

  instance :itlb_data_in_2_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth49
  port :itlb_data_in_2_lat_din0 => [:itlb_data_in_2_lat, :din0]
  port :itlb_data_in_2_lat_din1 => [:itlb_data_in_2_lat, :din1]
  port :itlb_data_in_2_lat_din2 => [:itlb_data_in_2_lat, :din2]
  port :itlb_data_in_2_lat_din3 => [:itlb_data_in_2_lat, :din3]
  port :itlb_data_in_2 => [:itlb_data_in_2_lat, :din4]
  port :itlb_data_in_2_lat_sel0 => [:itlb_data_in_2_lat, :sel0]
  port :itlb_data_in_2_lat_sel1 => [:itlb_data_in_2_lat, :sel1]
  port :itlb_data_in_2_lat_sel2 => [:itlb_data_in_2_lat, :sel2]
  port :itlb_data_in_2_lat_sel3 => [:itlb_data_in_2_lat, :sel3]
  port :clk => [:itlb_data_in_2_lat, :clk]
  port :itlb_data_in_2_lat_en => [:itlb_data_in_2_lat, :en]
  port :se => [:itlb_data_in_2_lat, :se]
  port :itlb_data_in_2_lat_scanin => [:itlb_data_in_2_lat, :scan_in]
  port :siclk => [:itlb_data_in_2_lat, :siclk]
  port :soclk => [:itlb_data_in_2_lat, :soclk]
  port :pce_ov => [:itlb_data_in_2_lat, :pce_ov]
  port :stop => [:itlb_data_in_2_lat, :stop]
  port [:itlb_data_in_2_lat, :dout] => :itlb_data_in_2_lat_dout
  port [:itlb_data_in_2_lat, :scan_out] => :itlb_data_in_2_lat_scanout

  instance :itlb_data_in_1_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth49
  port :itlb_data_in_1_lat_din0 => [:itlb_data_in_1_lat, :din0]
  port :itlb_data_in_1_lat_din1 => [:itlb_data_in_1_lat, :din1]
  port :itlb_data_in_1_lat_din2 => [:itlb_data_in_1_lat, :din2]
  port :itlb_data_in_1_lat_din3 => [:itlb_data_in_1_lat, :din3]
  port :itlb_data_in_1 => [:itlb_data_in_1_lat, :din4]
  port :itlb_data_in_1_lat_sel0 => [:itlb_data_in_1_lat, :sel0]
  port :itlb_data_in_1_lat_sel1 => [:itlb_data_in_1_lat, :sel1]
  port :itlb_data_in_1_lat_sel2 => [:itlb_data_in_1_lat, :sel2]
  port :itlb_data_in_1_lat_sel3 => [:itlb_data_in_1_lat, :sel3]
  port :clk => [:itlb_data_in_1_lat, :clk]
  port :itlb_data_in_1_lat_en => [:itlb_data_in_1_lat, :en]
  port :se => [:itlb_data_in_1_lat, :se]
  port :itlb_data_in_1_lat_scanin => [:itlb_data_in_1_lat, :scan_in]
  port :siclk => [:itlb_data_in_1_lat, :siclk]
  port :soclk => [:itlb_data_in_1_lat, :soclk]
  port :pce_ov => [:itlb_data_in_1_lat, :pce_ov]
  port :stop => [:itlb_data_in_1_lat, :stop]
  port [:itlb_data_in_1_lat, :dout] => :itlb_data_in_1_lat_dout
  port [:itlb_data_in_1_lat, :scan_out] => :itlb_data_in_1_lat_scanout

  instance :itlb_data_in_0_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth49
  port :itlb_data_in_0_lat_din0 => [:itlb_data_in_0_lat, :din0]
  port :itlb_data_in_0_lat_din1 => [:itlb_data_in_0_lat, :din1]
  port :itlb_data_in_0_lat_din2 => [:itlb_data_in_0_lat, :din2]
  port :itlb_data_in_0_lat_din3 => [:itlb_data_in_0_lat, :din3]
  port :itlb_data_in_0 => [:itlb_data_in_0_lat, :din4]
  port :itlb_data_in_0_lat_sel0 => [:itlb_data_in_0_lat, :sel0]
  port :itlb_data_in_0_lat_sel1 => [:itlb_data_in_0_lat, :sel1]
  port :itlb_data_in_0_lat_sel2 => [:itlb_data_in_0_lat, :sel2]
  port :itlb_data_in_0_lat_sel3 => [:itlb_data_in_0_lat, :sel3]
  port :clk => [:itlb_data_in_0_lat, :clk]
  port :itlb_data_in_0_lat_en => [:itlb_data_in_0_lat, :en]
  port :se => [:itlb_data_in_0_lat, :se]
  port :itlb_data_in_0_lat_scanin => [:itlb_data_in_0_lat, :scan_in]
  port :siclk => [:itlb_data_in_0_lat, :siclk]
  port :soclk => [:itlb_data_in_0_lat, :soclk]
  port :pce_ov => [:itlb_data_in_0_lat, :pce_ov]
  port :stop => [:itlb_data_in_0_lat, :stop]
  port [:itlb_data_in_0_lat, :dout] => :itlb_data_in_0_lat_dout
  port [:itlb_data_in_0_lat, :scan_out] => :itlb_data_in_0_lat_scanout

  instance :dtlb_data_in_3_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth51
  port :dtlb_data_in_3_lat_din0 => [:dtlb_data_in_3_lat, :din0]
  port :dtlb_data_in_3_lat_din1 => [:dtlb_data_in_3_lat, :din1]
  port :dtlb_data_in_3_lat_din2 => [:dtlb_data_in_3_lat, :din2]
  port :dtlb_data_in_3_lat_din3 => [:dtlb_data_in_3_lat, :din3]
  port :dtlb_data_in_3 => [:dtlb_data_in_3_lat, :din4]
  port :dtlb_data_in_3_lat_sel0 => [:dtlb_data_in_3_lat, :sel0]
  port :dtlb_data_in_3_lat_sel1 => [:dtlb_data_in_3_lat, :sel1]
  port :dtlb_data_in_3_lat_sel2 => [:dtlb_data_in_3_lat, :sel2]
  port :dtlb_data_in_3_lat_sel3 => [:dtlb_data_in_3_lat, :sel3]
  port :clk => [:dtlb_data_in_3_lat, :clk]
  port :dtlb_data_in_3_lat_en => [:dtlb_data_in_3_lat, :en]
  port :se => [:dtlb_data_in_3_lat, :se]
  port :dtlb_data_in_3_lat_scanin => [:dtlb_data_in_3_lat, :scan_in]
  port :siclk => [:dtlb_data_in_3_lat, :siclk]
  port :soclk => [:dtlb_data_in_3_lat, :soclk]
  port :pce_ov => [:dtlb_data_in_3_lat, :pce_ov]
  port :stop => [:dtlb_data_in_3_lat, :stop]
  port [:dtlb_data_in_3_lat, :dout] => :dtlb_data_in_3_lat_dout
  port [:dtlb_data_in_3_lat, :scan_out] => :dtlb_data_in_3_lat_scanout

  instance :dtlb_data_in_2_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth51
  port :dtlb_data_in_2_lat_din0 => [:dtlb_data_in_2_lat, :din0]
  port :dtlb_data_in_2_lat_din1 => [:dtlb_data_in_2_lat, :din1]
  port :dtlb_data_in_2_lat_din2 => [:dtlb_data_in_2_lat, :din2]
  port :dtlb_data_in_2_lat_din3 => [:dtlb_data_in_2_lat, :din3]
  port :dtlb_data_in_2 => [:dtlb_data_in_2_lat, :din4]
  port :dtlb_data_in_2_lat_sel0 => [:dtlb_data_in_2_lat, :sel0]
  port :dtlb_data_in_2_lat_sel1 => [:dtlb_data_in_2_lat, :sel1]
  port :dtlb_data_in_2_lat_sel2 => [:dtlb_data_in_2_lat, :sel2]
  port :dtlb_data_in_2_lat_sel3 => [:dtlb_data_in_2_lat, :sel3]
  port :clk => [:dtlb_data_in_2_lat, :clk]
  port :dtlb_data_in_2_lat_en => [:dtlb_data_in_2_lat, :en]
  port :se => [:dtlb_data_in_2_lat, :se]
  port :dtlb_data_in_2_lat_scanin => [:dtlb_data_in_2_lat, :scan_in]
  port :siclk => [:dtlb_data_in_2_lat, :siclk]
  port :soclk => [:dtlb_data_in_2_lat, :soclk]
  port :pce_ov => [:dtlb_data_in_2_lat, :pce_ov]
  port :stop => [:dtlb_data_in_2_lat, :stop]
  port [:dtlb_data_in_2_lat, :dout] => :dtlb_data_in_2_lat_dout
  port [:dtlb_data_in_2_lat, :scan_out] => :dtlb_data_in_2_lat_scanout

  instance :dtlb_data_in_1_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth51
  port :dtlb_data_in_1_lat_din0 => [:dtlb_data_in_1_lat, :din0]
  port :dtlb_data_in_1_lat_din1 => [:dtlb_data_in_1_lat, :din1]
  port :dtlb_data_in_1_lat_din2 => [:dtlb_data_in_1_lat, :din2]
  port :dtlb_data_in_1_lat_din3 => [:dtlb_data_in_1_lat, :din3]
  port :dtlb_data_in_1 => [:dtlb_data_in_1_lat, :din4]
  port :dtlb_data_in_1_lat_sel0 => [:dtlb_data_in_1_lat, :sel0]
  port :dtlb_data_in_1_lat_sel1 => [:dtlb_data_in_1_lat, :sel1]
  port :dtlb_data_in_1_lat_sel2 => [:dtlb_data_in_1_lat, :sel2]
  port :dtlb_data_in_1_lat_sel3 => [:dtlb_data_in_1_lat, :sel3]
  port :clk => [:dtlb_data_in_1_lat, :clk]
  port :dtlb_data_in_1_lat_en => [:dtlb_data_in_1_lat, :en]
  port :se => [:dtlb_data_in_1_lat, :se]
  port :dtlb_data_in_1_lat_scanin => [:dtlb_data_in_1_lat, :scan_in]
  port :siclk => [:dtlb_data_in_1_lat, :siclk]
  port :soclk => [:dtlb_data_in_1_lat, :soclk]
  port :pce_ov => [:dtlb_data_in_1_lat, :pce_ov]
  port :stop => [:dtlb_data_in_1_lat, :stop]
  port [:dtlb_data_in_1_lat, :dout] => :dtlb_data_in_1_lat_dout
  port [:dtlb_data_in_1_lat, :scan_out] => :dtlb_data_in_1_lat_scanout

  instance :dtlb_data_in_0_lat, MmuAsdDpMsffMacroMuxAopePorts5Stack58cWidth51
  port :dtlb_data_in_0_lat_din0 => [:dtlb_data_in_0_lat, :din0]
  port :dtlb_data_in_0_lat_din1 => [:dtlb_data_in_0_lat, :din1]
  port :dtlb_data_in_0_lat_din2 => [:dtlb_data_in_0_lat, :din2]
  port :dtlb_data_in_0_lat_din3 => [:dtlb_data_in_0_lat, :din3]
  port :dtlb_data_in_0 => [:dtlb_data_in_0_lat, :din4]
  port :dtlb_data_in_0_lat_sel0 => [:dtlb_data_in_0_lat, :sel0]
  port :dtlb_data_in_0_lat_sel1 => [:dtlb_data_in_0_lat, :sel1]
  port :dtlb_data_in_0_lat_sel2 => [:dtlb_data_in_0_lat, :sel2]
  port :dtlb_data_in_0_lat_sel3 => [:dtlb_data_in_0_lat, :sel3]
  port :clk => [:dtlb_data_in_0_lat, :clk]
  port :dtlb_data_in_0_lat_en => [:dtlb_data_in_0_lat, :en]
  port :se => [:dtlb_data_in_0_lat, :se]
  port :dtlb_data_in_0_lat_scanin => [:dtlb_data_in_0_lat, :scan_in]
  port :siclk => [:dtlb_data_in_0_lat, :siclk]
  port :soclk => [:dtlb_data_in_0_lat, :soclk]
  port :pce_ov => [:dtlb_data_in_0_lat, :pce_ov]
  port :stop => [:dtlb_data_in_0_lat, :stop]
  port [:dtlb_data_in_0_lat, :dout] => :dtlb_data_in_0_lat_dout
  port [:dtlb_data_in_0_lat, :scan_out] => :dtlb_data_in_0_lat_scanout

  instance :itte_data_mux, MmuAsdDpMuxMacroDmux8xMuxAonpePorts4Stack58cWidth53
  port :itte_data_mux_din0 => [:itte_data_mux, :din0]
  port :itte_data_mux_sel0 => [:itte_data_mux, :sel0]
  port :itte_data_mux_din1 => [:itte_data_mux, :din1]
  port :itte_data_mux_sel1 => [:itte_data_mux, :sel1]
  port :itte_data_mux_din2 => [:itte_data_mux, :din2]
  port :itte_data_mux_sel2 => [:itte_data_mux, :sel2]
  port :itte_data_mux_din3 => [:itte_data_mux, :din3]
  port :itte_data_mux_sel3 => [:itte_data_mux, :sel3]
  port [:itte_data_mux, :dout] => :itte_data_mux_dout

  instance :itte_tag_data_b_nor, MmuAsdDpNorMacroPorts2Stack58cWidth48
  port :itte_tag => [:itte_tag_data_b_nor, :din0]
  port :itte_tag_data_b_nor_din1 => [:itte_tag_data_b_nor, :din1]
  port [:itte_tag_data_b_nor, :dout] => :itte_tag_data_b_nor_dout

  instance :dtte_data_mux, MmuAsdDpMuxMacroMuxAopePorts4Stack58cWidth55
  port :dtte_data_mux_din0 => [:dtte_data_mux, :din0]
  port :dtte_data_mux_din1 => [:dtte_data_mux, :din1]
  port :dtte_data_mux_din2 => [:dtte_data_mux, :din2]
  port :dtte_data_mux_din3 => [:dtte_data_mux, :din3]
  port :dtte_data_mux_sel0 => [:dtte_data_mux, :sel0]
  port :dtte_data_mux_sel1 => [:dtte_data_mux, :sel1]
  port :dtte_data_mux_sel2 => [:dtte_data_mux, :sel2]
  port [:dtte_data_mux, :dout] => :dtte_data_mux_dout

  instance :dtte_data_buf, MmuAsdDpBuffMacroRep1Stack58cWidth55
  port :dtte_data => [:dtte_data_buf, :din]
  port [:dtte_data_buf, :dout] => :dtte_data_buf_dout

  behavior do
    htc_wr_itlb_tag_access <= htc_wr_itlb_data_in
    htc_wr_dtlb_tag_access <= htc_wr_dtlb_data_in
    wr_data_unused <= asi_wr_data[60..48]
    clk <= l2clk
    stop <= lit(0, width: 1)
    asd_rd_data <= mra_rd_data
    data_in <= cat(
      asi_wr_data[63], asi_wr_data[62], asi_data_in_real, asi_wr_data[61], asi_wr_data[39..13],
      asi_wr_data[12], asi_wr_data[11], asi_wr_data[10], asi_wr_data[8], asi_wr_data[6],
      asi_wr_data[2..0]
    )
    asd_iht_p_ctx_0_0 <= p_context_0_0
    asd_iht_p_ctx_0_1 <= p_context_0_1
    asd_iht_p_ctx_0_2 <= p_context_0_2
    asd_iht_p_ctx_0_3 <= p_context_0_3
    mra_read_1_lat_scanin <= scan_in
    mra_read_0_lat_scanin <= mra_read_1_lat_scanout
    asi_rd_mux_scanin <= mra_read_0_lat_scanout
    itlb_data_in_3_lat_scanin <= asi_rd_mux_scanout
    itlb_data_in_2_lat_scanin <= itlb_data_in_3_lat_scanout
    itlb_data_in_1_lat_scanin <= itlb_data_in_2_lat_scanout
    itlb_data_in_0_lat_scanin <= itlb_data_in_1_lat_scanout
    dtlb_data_in_3_lat_scanin <= itlb_data_in_0_lat_scanout
    dtlb_data_in_2_lat_scanin <= dtlb_data_in_3_lat_scanout
    dtlb_data_in_1_lat_scanin <= dtlb_data_in_2_lat_scanout
    dtlb_data_in_0_lat_scanin <= dtlb_data_in_1_lat_scanout
    scan_out <= dtlb_data_in_0_lat_scanout
    p_context_lat_wmr_scanin <= wmr_scan_in
    immu_tag_access_3_lat_wmr_scanin <= p_context_lat_wmr_scanout
    immu_tag_access_2_lat_wmr_scanin <= immu_tag_access_3_lat_wmr_scanout
    immu_tag_access_1_lat_wmr_scanin <= immu_tag_access_2_lat_wmr_scanout
    immu_tag_access_0_lat_wmr_scanin <= immu_tag_access_1_lat_wmr_scanout
    dmmu_tag_access_3_lat_wmr_scanin <= immu_tag_access_0_lat_wmr_scanout
    dmmu_tag_access_2_lat_wmr_scanin <= dmmu_tag_access_3_lat_wmr_scanout
    dmmu_tag_access_1_lat_wmr_scanin <= dmmu_tag_access_2_lat_wmr_scanout
    dmmu_tag_access_0_lat_wmr_scanin <= dmmu_tag_access_1_lat_wmr_scanout
    wmr_scan_out <= dmmu_tag_access_0_lat_wmr_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    mra_read_1_lat_din <= mra_data[81..58]
    mra_read_0_lat_din <= mra_data[57..0]
    p_context_lat_din0 <= cat(p_context_0_3, p_context_0_2, p_context_0_1, asi_wr_data[12..0])
    p_context_lat_sel0 <= asi_wr_p_context_0[0]
    p_context_lat_din1 <= cat(p_context_0_3, p_context_0_2, asi_wr_data[12..0], p_context_0_0)
    p_context_lat_sel1 <= asi_wr_p_context_0[1]
    p_context_lat_din2 <= cat(p_context_0_3, asi_wr_data[12..0], p_context_0_1, p_context_0_0)
    p_context_lat_sel2 <= asi_wr_p_context_0[2]
    p_context_lat_din3 <= cat(asi_wr_data[12..0], p_context_0_2, p_context_0_1, p_context_0_0)
    p_context_lat_sel3 <= asi_wr_p_context_0[3]
    p_context_0_0 <= p_context_lat_dout[12..0]
    p_context_0_1 <= p_context_lat_dout[25..13]
    p_context_0_2 <= p_context_lat_dout[38..26]
    p_context_0_3 <= p_context_lat_dout[51..39]
    asd_pc_w <= pc_w_buf_dout
    immu_tag_access_3_lat_din0 <= cat(asd_pc_w, p_context_0_3)
    immu_tag_access_3_lat_din1 <= cat(asd_pc_w, lit(0, width: 1).replicate(13))
    immu_tag_access_3_lat_din2 <= asi_wr_data[47..0]
    immu_tag_access_3_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_3)
    immu_tag_access_3_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    immu_tag_access_3_lat_sel0 <= tlu_load_i_tag_access_p[3]
    immu_tag_access_3_lat_sel1 <= tlu_load_i_tag_access_n[3]
    immu_tag_access_3_lat_sel2 <= asi_wr_immu_tag_access[3]
    immu_tag_access_3_lat_sel3 <= asi_wr_immu_demap_p[3]
    immu_tag_access_3_lat_sel4 <= asi_wr_immu_demap_n[3]
    immu_tag_access_3_lat_sel5 <= htc_wr_itlb_tag_access[3]
    immu_tag_access_3_lat_en <= asi_i_tag_access_en[3]
    immu_tag_access_3 <= immu_tag_access_3_lat_dout
    immu_tag_access_2_lat_din0 <= cat(asd_pc_w, p_context_0_2)
    immu_tag_access_2_lat_din1 <= cat(asd_pc_w, lit(0, width: 1).replicate(13))
    immu_tag_access_2_lat_din2 <= asi_wr_data[47..0]
    immu_tag_access_2_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_2)
    immu_tag_access_2_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    immu_tag_access_2_lat_sel0 <= tlu_load_i_tag_access_p[2]
    immu_tag_access_2_lat_sel1 <= tlu_load_i_tag_access_n[2]
    immu_tag_access_2_lat_sel2 <= asi_wr_immu_tag_access[2]
    immu_tag_access_2_lat_sel3 <= asi_wr_immu_demap_p[2]
    immu_tag_access_2_lat_sel4 <= asi_wr_immu_demap_n[2]
    immu_tag_access_2_lat_sel5 <= htc_wr_itlb_tag_access[2]
    immu_tag_access_2_lat_en <= asi_i_tag_access_en[2]
    immu_tag_access_2 <= immu_tag_access_2_lat_dout
    immu_tag_access_1_lat_din0 <= cat(asd_pc_w, p_context_0_1)
    immu_tag_access_1_lat_din1 <= cat(asd_pc_w, lit(0, width: 1).replicate(13))
    immu_tag_access_1_lat_din2 <= asi_wr_data[47..0]
    immu_tag_access_1_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_1)
    immu_tag_access_1_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    immu_tag_access_1_lat_sel0 <= tlu_load_i_tag_access_p[1]
    immu_tag_access_1_lat_sel1 <= tlu_load_i_tag_access_n[1]
    immu_tag_access_1_lat_sel2 <= asi_wr_immu_tag_access[1]
    immu_tag_access_1_lat_sel3 <= asi_wr_immu_demap_p[1]
    immu_tag_access_1_lat_sel4 <= asi_wr_immu_demap_n[1]
    immu_tag_access_1_lat_sel5 <= htc_wr_itlb_tag_access[1]
    immu_tag_access_1_lat_en <= asi_i_tag_access_en[1]
    immu_tag_access_1 <= immu_tag_access_1_lat_dout
    immu_tag_access_0_lat_din0 <= cat(asd_pc_w, p_context_0_0)
    immu_tag_access_0_lat_din1 <= cat(asd_pc_w, lit(0, width: 1).replicate(13))
    immu_tag_access_0_lat_din2 <= asi_wr_data[47..0]
    immu_tag_access_0_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_0)
    immu_tag_access_0_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    immu_tag_access_0_lat_sel0 <= tlu_load_i_tag_access_p[0]
    immu_tag_access_0_lat_sel1 <= tlu_load_i_tag_access_n[0]
    immu_tag_access_0_lat_sel2 <= asi_wr_immu_tag_access[0]
    immu_tag_access_0_lat_sel3 <= asi_wr_immu_demap_p[0]
    immu_tag_access_0_lat_sel4 <= asi_wr_immu_demap_n[0]
    immu_tag_access_0_lat_sel5 <= htc_wr_itlb_tag_access[0]
    immu_tag_access_0_lat_en <= asi_i_tag_access_en[0]
    immu_tag_access_0 <= immu_tag_access_0_lat_dout
    immu_access_target_mux_din0 <= cat(immu_tag_access_0[47].replicate(14), immu_tag_access_0)
    immu_access_target_mux_sel0 <= asi_rd_immu_tag_access[0]
    immu_access_target_mux_din1 <= cat(immu_tag_access_1[47].replicate(14), immu_tag_access_1)
    immu_access_target_mux_sel1 <= asi_rd_immu_tag_access[1]
    immu_access_target_mux_din2 <= cat(immu_tag_access_2[47].replicate(14), immu_tag_access_2)
    immu_access_target_mux_sel2 <= asi_rd_immu_tag_access[2]
    immu_access_target_mux_din3 <= cat(immu_tag_access_3[47].replicate(14), immu_tag_access_3)
    immu_access_target_mux_sel3 <= asi_rd_immu_tag_access[3]
    immu_access_target_mux_din4 <= cat(
      lit(0, width: 1), immu_tag_access_0[12..0], lit(0, width: 1).replicate(6),
      immu_tag_access_0[47].replicate(16), immu_tag_access_0[47..22]
    )
    immu_access_target_mux_sel4 <= asi_rd_immu_tag_target[0]
    immu_access_target_mux_din5 <= cat(
      lit(0, width: 1), immu_tag_access_1[12..0], lit(0, width: 1).replicate(6),
      immu_tag_access_1[47].replicate(16), immu_tag_access_1[47..22]
    )
    immu_access_target_mux_sel5 <= asi_rd_immu_tag_target[1]
    immu_access_target_mux_din6 <= cat(
      lit(0, width: 1), immu_tag_access_2[12..0], lit(0, width: 1).replicate(6),
      immu_tag_access_2[47].replicate(16), immu_tag_access_2[47..22]
    )
    immu_access_target_mux_sel6 <= asi_rd_immu_tag_target[2]
    immu_access_target_mux_din7 <= cat(
      lit(0, width: 1), immu_tag_access_3[12..0], lit(0, width: 1).replicate(6),
      immu_tag_access_3[47].replicate(16), immu_tag_access_3[47..22]
    )
    immu_access_target_mux_sel7 <= asi_rd_immu_tag_target[3]
    immu_access_target <= immu_access_target_mux_dout
    dmmu_tag_access_3_lat_din0 <= cat(ase_lsu_va_w, ase_lsu_context_w)
    dmmu_tag_access_3_lat_din1 <= cat(ase_lsu_va_w, lit(0, width: 1).replicate(13))
    dmmu_tag_access_3_lat_din2 <= asi_wr_data[47..0]
    dmmu_tag_access_3_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_3)
    dmmu_tag_access_3_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    dmmu_tag_access_3_lat_sel0 <= tlu_load_d_tag_access[3]
    dmmu_tag_access_3_lat_sel1 <= tlu_load_d_tag_access_r[3]
    dmmu_tag_access_3_lat_sel2 <= asi_wr_dmmu_tag_access[3]
    dmmu_tag_access_3_lat_sel3 <= asi_wr_dmmu_demap_p[3]
    dmmu_tag_access_3_lat_sel4 <= asi_wr_dmmu_demap_s_n[3]
    dmmu_tag_access_3_lat_sel5 <= htc_wr_dtlb_tag_access[3]
    dmmu_tag_access_3_lat_en <= asi_d_tag_access_en[3]
    dmmu_tag_access_3 <= dmmu_tag_access_3_lat_dout
    dmmu_tag_access_2_lat_din0 <= cat(ase_lsu_va_w, ase_lsu_context_w)
    dmmu_tag_access_2_lat_din1 <= cat(ase_lsu_va_w, lit(0, width: 1).replicate(13))
    dmmu_tag_access_2_lat_din2 <= asi_wr_data[47..0]
    dmmu_tag_access_2_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_2)
    dmmu_tag_access_2_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    dmmu_tag_access_2_lat_sel0 <= tlu_load_d_tag_access[2]
    dmmu_tag_access_2_lat_sel1 <= tlu_load_d_tag_access_r[2]
    dmmu_tag_access_2_lat_sel2 <= asi_wr_dmmu_tag_access[2]
    dmmu_tag_access_2_lat_sel3 <= asi_wr_dmmu_demap_p[2]
    dmmu_tag_access_2_lat_sel4 <= asi_wr_dmmu_demap_s_n[2]
    dmmu_tag_access_2_lat_sel5 <= htc_wr_dtlb_tag_access[2]
    dmmu_tag_access_2_lat_en <= asi_d_tag_access_en[2]
    dmmu_tag_access_2 <= dmmu_tag_access_2_lat_dout
    dmmu_tag_access_1_lat_din0 <= cat(ase_lsu_va_w, ase_lsu_context_w)
    dmmu_tag_access_1_lat_din1 <= cat(ase_lsu_va_w, lit(0, width: 1).replicate(13))
    dmmu_tag_access_1_lat_din2 <= asi_wr_data[47..0]
    dmmu_tag_access_1_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_1)
    dmmu_tag_access_1_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    dmmu_tag_access_1_lat_sel0 <= tlu_load_d_tag_access[1]
    dmmu_tag_access_1_lat_sel1 <= tlu_load_d_tag_access_r[1]
    dmmu_tag_access_1_lat_sel2 <= asi_wr_dmmu_tag_access[1]
    dmmu_tag_access_1_lat_sel3 <= asi_wr_dmmu_demap_p[1]
    dmmu_tag_access_1_lat_sel4 <= asi_wr_dmmu_demap_s_n[1]
    dmmu_tag_access_1_lat_sel5 <= htc_wr_dtlb_tag_access[1]
    dmmu_tag_access_1_lat_en <= asi_d_tag_access_en[1]
    dmmu_tag_access_1 <= dmmu_tag_access_1_lat_dout
    dmmu_tag_access_0_lat_din0 <= cat(ase_lsu_va_w, ase_lsu_context_w)
    dmmu_tag_access_0_lat_din1 <= cat(ase_lsu_va_w, lit(0, width: 1).replicate(13))
    dmmu_tag_access_0_lat_din2 <= asi_wr_data[47..0]
    dmmu_tag_access_0_lat_din3 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], p_context_0_0)
    dmmu_tag_access_0_lat_din4 <= cat(asi_wr_data[47..40], asi_mra_wr_data[39..13], lit(0, width: 1).replicate(13))
    dmmu_tag_access_0_lat_sel0 <= tlu_load_d_tag_access[0]
    dmmu_tag_access_0_lat_sel1 <= tlu_load_d_tag_access_r[0]
    dmmu_tag_access_0_lat_sel2 <= asi_wr_dmmu_tag_access[0]
    dmmu_tag_access_0_lat_sel3 <= asi_wr_dmmu_demap_p[0]
    dmmu_tag_access_0_lat_sel4 <= asi_wr_dmmu_demap_s_n[0]
    dmmu_tag_access_0_lat_sel5 <= htc_wr_dtlb_tag_access[0]
    dmmu_tag_access_0_lat_en <= asi_d_tag_access_en[0]
    dmmu_tag_access_0 <= dmmu_tag_access_0_lat_dout
    dmmu_access_target_mux_din0 <= cat(dmmu_tag_access_0[47].replicate(14), dmmu_tag_access_0)
    dmmu_access_target_mux_sel0 <= asi_rd_dmmu_tag_access[0]
    dmmu_access_target_mux_din1 <= cat(dmmu_tag_access_1[47].replicate(14), dmmu_tag_access_1)
    dmmu_access_target_mux_sel1 <= asi_rd_dmmu_tag_access[1]
    dmmu_access_target_mux_din2 <= cat(dmmu_tag_access_2[47].replicate(14), dmmu_tag_access_2)
    dmmu_access_target_mux_sel2 <= asi_rd_dmmu_tag_access[2]
    dmmu_access_target_mux_din3 <= cat(dmmu_tag_access_3[47].replicate(14), dmmu_tag_access_3)
    dmmu_access_target_mux_sel3 <= asi_rd_dmmu_tag_access[3]
    dmmu_access_target_mux_din4 <= cat(
      lit(0, width: 1), dmmu_tag_access_0[12..0], lit(0, width: 1).replicate(6),
      dmmu_tag_access_0[47].replicate(16), dmmu_tag_access_0[47..22]
    )
    dmmu_access_target_mux_sel4 <= asi_rd_dmmu_tag_target[0]
    dmmu_access_target_mux_din5 <= cat(
      lit(0, width: 1), dmmu_tag_access_1[12..0], lit(0, width: 1).replicate(6),
      dmmu_tag_access_1[47].replicate(16), dmmu_tag_access_1[47..22]
    )
    dmmu_access_target_mux_sel5 <= asi_rd_dmmu_tag_target[1]
    dmmu_access_target_mux_din6 <= cat(
      lit(0, width: 1), dmmu_tag_access_2[12..0], lit(0, width: 1).replicate(6),
      dmmu_tag_access_2[47].replicate(16), dmmu_tag_access_2[47..22]
    )
    dmmu_access_target_mux_sel6 <= asi_rd_dmmu_tag_target[2]
    dmmu_access_target_mux_din7 <= cat(
      lit(0, width: 1), dmmu_tag_access_3[12..0], lit(0, width: 1).replicate(6),
      dmmu_tag_access_3[47].replicate(16), dmmu_tag_access_3[47..22]
    )
    dmmu_access_target_mux_sel7 <= asi_rd_dmmu_tag_target[3]
    dmmu_access_target <= dmmu_access_target_mux_dout
    tag_access_crit_mux_din0 <= immu_tag_access_0[12..0]
    tag_access_crit_mux_din1 <= immu_tag_access_1[12..0]
    tag_access_crit_mux_din2 <= immu_tag_access_2[12..0]
    tag_access_crit_mux_din3 <= immu_tag_access_3[12..0]
    tag_access_crit_mux_din4 <= dmmu_tag_access_0[12..0]
    tag_access_crit_mux_din5 <= dmmu_tag_access_1[12..0]
    tag_access_crit_mux_din6 <= dmmu_tag_access_2[12..0]
    tag_access_crit_mux_din7 <= dmmu_tag_access_3[12..0]
    tag_access_sel <= tag_access_sel_buf_dout
    tag_access_mux_din0 <= immu_tag_access_0[47..13]
    tag_access_mux_din1 <= immu_tag_access_1[47..13]
    tag_access_mux_din2 <= immu_tag_access_2[47..13]
    tag_access_mux_din3 <= immu_tag_access_3[47..13]
    tag_access_mux_din4 <= dmmu_tag_access_0[47..13]
    tag_access_mux_din5 <= dmmu_tag_access_1[47..13]
    tag_access_mux_din6 <= dmmu_tag_access_2[47..13]
    tag_access_mux_din7 <= dmmu_tag_access_3[47..13]
    asd_tag_access <= tag_access_buf_dout
    zero_context_cmp_din <= cat(lit(0, width: 1).replicate(3), tag_access_crit_mux_dout)
    zero_context_buf_din <= zero_context.replicate(2)
    asd_asi_zero_context <= zero_context_buf_dout[0]
    asd_zero_context <= zero_context_buf_dout[1]
    ps_eq_256m_and_din0 <= cat(
      itlb_data_in_0[2], itlb_data_in_1[2], itlb_data_in_2[2], itlb_data_in_3[2], dtlb_data_in_0[2],
      dtlb_data_in_1[2], dtlb_data_in_2[2], dtlb_data_in_3[2]
    )
    ps_eq_256m_and_din1 <= cat(
      itlb_data_in_0[0], itlb_data_in_1[0], itlb_data_in_2[0], itlb_data_in_3[0], dtlb_data_in_0[0],
      dtlb_data_in_1[0], dtlb_data_in_2[0], dtlb_data_in_3[0]
    )
    dtlb_ps_eq_256m_3 <= ps_eq_256m_and_dout[0]
    dtlb_ps_eq_256m_2 <= ps_eq_256m_and_dout[1]
    dtlb_ps_eq_256m_1 <= ps_eq_256m_and_dout[2]
    dtlb_ps_eq_256m_0 <= ps_eq_256m_and_dout[3]
    itlb_ps_eq_256m_3 <= ps_eq_256m_and_dout[4]
    itlb_ps_eq_256m_2 <= ps_eq_256m_and_dout[5]
    itlb_ps_eq_256m_1 <= ps_eq_256m_and_dout[6]
    itlb_ps_eq_256m_0 <= ps_eq_256m_and_dout[7]
    ps_gt_64k_or_din0 <= cat(
      itlb_data_in_0[2], itlb_data_in_1[2], itlb_data_in_2[2], itlb_data_in_3[2], dtlb_data_in_0[2],
      dtlb_data_in_1[2], dtlb_data_in_2[2], dtlb_data_in_3[2]
    )
    ps_gt_64k_or_din1 <= cat(
      itlb_data_in_0[1], itlb_data_in_1[1], itlb_data_in_2[1], itlb_data_in_3[1], dtlb_data_in_0[1],
      dtlb_data_in_1[1], dtlb_data_in_2[1], dtlb_data_in_3[1]
    )
    dtlb_ps_gt_64k_3 <= ps_gt_64k_or_dout[0]
    dtlb_ps_gt_64k_2 <= ps_gt_64k_or_dout[1]
    dtlb_ps_gt_64k_1 <= ps_gt_64k_or_dout[2]
    dtlb_ps_gt_64k_0 <= ps_gt_64k_or_dout[3]
    itlb_ps_gt_64k_3 <= ps_gt_64k_or_dout[4]
    itlb_ps_gt_64k_2 <= ps_gt_64k_or_dout[5]
    itlb_ps_gt_64k_1 <= ps_gt_64k_or_dout[6]
    itlb_ps_gt_64k_0 <= ps_gt_64k_or_dout[7]
    ps_gt_8k_or_din0 <= cat(
      itlb_data_in_0[2], itlb_data_in_1[2], itlb_data_in_2[2], itlb_data_in_3[2], dtlb_data_in_0[2],
      dtlb_data_in_1[2], dtlb_data_in_2[2], dtlb_data_in_3[2]
    )
    ps_gt_8k_or_din1 <= cat(
      itlb_data_in_0[1], itlb_data_in_1[1], itlb_data_in_2[1], itlb_data_in_3[1], dtlb_data_in_0[1],
      dtlb_data_in_1[1], dtlb_data_in_2[1], dtlb_data_in_3[1]
    )
    ps_gt_8k_or_din2 <= cat(
      itlb_data_in_0[0], itlb_data_in_1[0], itlb_data_in_2[0], itlb_data_in_3[0], dtlb_data_in_0[0],
      dtlb_data_in_1[0], dtlb_data_in_2[0], dtlb_data_in_3[0]
    )
    dtlb_ps_gt_8k_3 <= ps_gt_8k_or_dout[0]
    dtlb_ps_gt_8k_2 <= ps_gt_8k_or_dout[1]
    dtlb_ps_gt_8k_1 <= ps_gt_8k_or_dout[2]
    dtlb_ps_gt_8k_0 <= ps_gt_8k_or_dout[3]
    itlb_ps_gt_8k_3 <= ps_gt_8k_or_dout[4]
    itlb_ps_gt_8k_2 <= ps_gt_8k_or_dout[5]
    itlb_ps_gt_8k_1 <= ps_gt_8k_or_dout[6]
    itlb_ps_gt_8k_0 <= ps_gt_8k_or_dout[7]
    itte_tag_mux_din0 <= cat(
      immu_tag_access_0[47..28], immu_tag_access_0[27..22], itlb_ps_eq_256m_0, itlb_data_in_0[38],
      itlb_data_in_0[35], immu_tag_access_0[21..16], immu_tag_access_0[12..0]
    )
    itte_tag_mux_sel0 <= asi_rd_itte_tag[0]
    itte_tag_mux_din1 <= cat(
      immu_tag_access_1[47..28], immu_tag_access_1[27..22], itlb_ps_eq_256m_1, itlb_data_in_1[38],
      itlb_data_in_1[35], immu_tag_access_1[21..16], immu_tag_access_1[12..0]
    )
    itte_tag_mux_sel1 <= asi_rd_itte_tag[1]
    itte_tag_mux_din2 <= cat(
      immu_tag_access_2[47..28], immu_tag_access_2[27..22], itlb_ps_eq_256m_2, itlb_data_in_2[38],
      itlb_data_in_2[35], immu_tag_access_2[21..16], immu_tag_access_2[12..0]
    )
    itte_tag_mux_sel2 <= asi_rd_itte_tag[2]
    itte_tag_mux_din3 <= cat(
      immu_tag_access_3[47..28], immu_tag_access_3[27..22], itlb_ps_eq_256m_3, itlb_data_in_3[38],
      itlb_data_in_3[35], immu_tag_access_3[21..16], immu_tag_access_3[12..0]
    )
    itte_tag_mux_sel3 <= asi_rd_itte_tag[3]
    itte_tag <= itte_tag_mux_dout
    dtte_tag_mux_din0 <= cat(
      dmmu_tag_access_0[47..28], dmmu_tag_access_0[27..22], dtlb_ps_eq_256m_0, dtlb_data_in_0[38],
      dtlb_data_in_0[35], dmmu_tag_access_0[21..16], dmmu_tag_access_0[12..0]
    )
    dtte_tag_mux_din1 <= cat(
      dmmu_tag_access_1[47..28], dmmu_tag_access_1[27..22], dtlb_ps_eq_256m_1, dtlb_data_in_1[38],
      dtlb_data_in_1[35], dmmu_tag_access_1[21..16], dmmu_tag_access_1[12..0]
    )
    dtte_tag_mux_din2 <= cat(
      dmmu_tag_access_2[47..28], dmmu_tag_access_2[27..22], dtlb_ps_eq_256m_2, dtlb_data_in_2[38],
      dtlb_data_in_2[35], dmmu_tag_access_2[21..16], dmmu_tag_access_2[12..0]
    )
    dtte_tag_mux_din3 <= cat(
      dmmu_tag_access_3[47..28], dmmu_tag_access_3[27..22], dtlb_ps_eq_256m_3, dtlb_data_in_3[38],
      dtlb_data_in_3[35], dmmu_tag_access_3[21..16], dmmu_tag_access_3[12..0]
    )
    dtte_tag_mux_sel0 <= asi_rd_dtte[0]
    dtte_tag_mux_sel1 <= asi_rd_dtte[1]
    dtte_tag_mux_sel2 <= asi_rd_dtte[2]
    dtte_tag <= dtte_tag_mux_dout
    asd_dtte_tag <= dtte_tag_buf_dout
    itlb_data_in_3_lat_din0 <= cat(lit(0, width: 1).replicate(7), lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_3_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[8..3], lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_3_lat_din2 <= cat(
      lit(0, width: 1).replicate(7), lit(1, width: 1), asi_mra_wr_data[7..6], itlb_data_in_3[38..37],
      asi_demap_r_bit, itlb_data_in_3[35..0]
    )
    itlb_data_in_3_lat_din3 <= cat(
      lit(0, width: 1).replicate(7), lit(0, width: 1), mmu_use_context_1, mmu_use_context_0,
      htd_tlbdatain_din
    )
    itlb_data_in_3_lat_sel0 <= asi_wr_itlb_data_in[3]
    itlb_data_in_3_lat_sel1 <= asi_wr_itlb_data_access[3]
    itlb_data_in_3_lat_sel2 <= asi_wr_immu_demap[3]
    itlb_data_in_3_lat_sel3 <= htc_wr_itlb_data_in[3]
    itlb_data_in_3_lat_en <= asi_i_data_in_en[3]
    itlb_data_in_3 <= itlb_data_in_3_lat_dout
    itlb_data_in_2_lat_din0 <= cat(lit(0, width: 1).replicate(7), lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_2_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[8..3], lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_2_lat_din2 <= cat(
      lit(0, width: 1).replicate(7), lit(1, width: 1), asi_mra_wr_data[7..6], itlb_data_in_2[38..37],
      asi_demap_r_bit, itlb_data_in_2[35..0]
    )
    itlb_data_in_2_lat_din3 <= cat(
      lit(0, width: 1).replicate(7), lit(0, width: 1), mmu_use_context_1, mmu_use_context_0,
      htd_tlbdatain_din
    )
    itlb_data_in_2_lat_sel0 <= asi_wr_itlb_data_in[2]
    itlb_data_in_2_lat_sel1 <= asi_wr_itlb_data_access[2]
    itlb_data_in_2_lat_sel2 <= asi_wr_immu_demap[2]
    itlb_data_in_2_lat_sel3 <= htc_wr_itlb_data_in[2]
    itlb_data_in_2_lat_en <= asi_i_data_in_en[2]
    itlb_data_in_2 <= itlb_data_in_2_lat_dout
    itlb_data_in_1_lat_din0 <= cat(lit(0, width: 1).replicate(7), lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_1_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[8..3], lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_1_lat_din2 <= cat(
      lit(0, width: 1).replicate(7), lit(1, width: 1), asi_mra_wr_data[7..6], itlb_data_in_1[38..37],
      asi_demap_r_bit, itlb_data_in_1[35..0]
    )
    itlb_data_in_1_lat_din3 <= cat(
      lit(0, width: 1).replicate(7), lit(0, width: 1), mmu_use_context_1, mmu_use_context_0,
      htd_tlbdatain_din
    )
    itlb_data_in_1_lat_sel0 <= asi_wr_itlb_data_in[1]
    itlb_data_in_1_lat_sel1 <= asi_wr_itlb_data_access[1]
    itlb_data_in_1_lat_sel2 <= asi_wr_immu_demap[1]
    itlb_data_in_1_lat_sel3 <= htc_wr_itlb_data_in[1]
    itlb_data_in_1_lat_en <= asi_i_data_in_en[1]
    itlb_data_in_1 <= itlb_data_in_1_lat_dout
    itlb_data_in_0_lat_din0 <= cat(lit(0, width: 1).replicate(7), lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_0_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[8..3], lit(0, width: 1).replicate(3), data_in)
    itlb_data_in_0_lat_din2 <= cat(
      lit(0, width: 1).replicate(7), lit(1, width: 1), asi_mra_wr_data[7..6], itlb_data_in_0[38..37],
      asi_demap_r_bit, itlb_data_in_0[35..0]
    )
    itlb_data_in_0_lat_din3 <= cat(
      lit(0, width: 1).replicate(7), lit(0, width: 1), mmu_use_context_1, mmu_use_context_0,
      htd_tlbdatain_din
    )
    itlb_data_in_0_lat_sel0 <= asi_wr_itlb_data_in[0]
    itlb_data_in_0_lat_sel1 <= asi_wr_itlb_data_access[0]
    itlb_data_in_0_lat_sel2 <= asi_wr_immu_demap[0]
    itlb_data_in_0_lat_sel3 <= htc_wr_itlb_data_in[0]
    itlb_data_in_0_lat_en <= asi_i_data_in_en[0]
    itlb_data_in_0 <= itlb_data_in_0_lat_dout
    dtlb_data_in_3_lat_din0 <= cat(lit(0, width: 1).replicate(8), lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_3_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[9..3], lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_3_lat_din2 <= cat(
      lit(0, width: 1).replicate(8), asi_dmmu_demap_s, lit(1, width: 1), asi_mra_wr_data[7..6],
      dtlb_data_in_3[38..37], asi_demap_r_bit, dtlb_data_in_3[35..0]
    )
    dtlb_data_in_3_lat_din3 <= cat(
      lit(0, width: 1).replicate(8), mmu_sec_context, lit(0, width: 1), mmu_use_context_1,
      mmu_use_context_0, htd_tlbdatain_din
    )
    dtlb_data_in_3_lat_sel0 <= asi_wr_dtlb_data_in[3]
    dtlb_data_in_3_lat_sel1 <= asi_wr_dtlb_data_access[3]
    dtlb_data_in_3_lat_sel2 <= asi_wr_dmmu_demap[3]
    dtlb_data_in_3_lat_sel3 <= htc_wr_dtlb_data_in[3]
    dtlb_data_in_3_lat_en <= asi_d_data_in_en[3]
    dtlb_data_in_3 <= dtlb_data_in_3_lat_dout
    dtlb_data_in_2_lat_din0 <= cat(lit(0, width: 1).replicate(8), lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_2_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[9..3], lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_2_lat_din2 <= cat(
      lit(0, width: 1).replicate(8), asi_dmmu_demap_s, lit(1, width: 1), asi_mra_wr_data[7..6],
      dtlb_data_in_2[38..37], asi_demap_r_bit, dtlb_data_in_2[35..0]
    )
    dtlb_data_in_2_lat_din3 <= cat(
      lit(0, width: 1).replicate(8), mmu_sec_context, lit(0, width: 1), mmu_use_context_1,
      mmu_use_context_0, htd_tlbdatain_din
    )
    dtlb_data_in_2_lat_sel0 <= asi_wr_dtlb_data_in[2]
    dtlb_data_in_2_lat_sel1 <= asi_wr_dtlb_data_access[2]
    dtlb_data_in_2_lat_sel2 <= asi_wr_dmmu_demap[2]
    dtlb_data_in_2_lat_sel3 <= htc_wr_dtlb_data_in[2]
    dtlb_data_in_2_lat_en <= asi_d_data_in_en[2]
    dtlb_data_in_2 <= dtlb_data_in_2_lat_dout
    dtlb_data_in_1_lat_din0 <= cat(lit(0, width: 1).replicate(8), lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_1_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[9..3], lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_1_lat_din2 <= cat(
      lit(0, width: 1).replicate(8), asi_dmmu_demap_s, lit(1, width: 1), asi_mra_wr_data[7..6],
      dtlb_data_in_1[38..37], asi_demap_r_bit, dtlb_data_in_1[35..0]
    )
    dtlb_data_in_1_lat_din3 <= cat(
      lit(0, width: 1).replicate(8), mmu_sec_context, lit(0, width: 1), mmu_use_context_1,
      mmu_use_context_0, htd_tlbdatain_din
    )
    dtlb_data_in_1_lat_sel0 <= asi_wr_dtlb_data_in[1]
    dtlb_data_in_1_lat_sel1 <= asi_wr_dtlb_data_access[1]
    dtlb_data_in_1_lat_sel2 <= asi_wr_dmmu_demap[1]
    dtlb_data_in_1_lat_sel3 <= htc_wr_dtlb_data_in[1]
    dtlb_data_in_1_lat_en <= asi_d_data_in_en[1]
    dtlb_data_in_1 <= dtlb_data_in_1_lat_dout
    dtlb_data_in_0_lat_din0 <= cat(lit(0, width: 1).replicate(8), lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_0_lat_din1 <= cat(lit(1, width: 1), asi_mra_wr_data[9..3], lit(0, width: 1).replicate(4), data_in)
    dtlb_data_in_0_lat_din2 <= cat(
      lit(0, width: 1).replicate(8), asi_dmmu_demap_s, lit(1, width: 1), asi_mra_wr_data[7..6],
      dtlb_data_in_0[38..37], asi_demap_r_bit, dtlb_data_in_0[35..0]
    )
    dtlb_data_in_0_lat_din3 <= cat(
      lit(0, width: 1).replicate(8), mmu_sec_context, lit(0, width: 1), mmu_use_context_1,
      mmu_use_context_0, htd_tlbdatain_din
    )
    dtlb_data_in_0_lat_sel0 <= asi_wr_dtlb_data_in[0]
    dtlb_data_in_0_lat_sel1 <= asi_wr_dtlb_data_access[0]
    dtlb_data_in_0_lat_sel2 <= asi_wr_dmmu_demap[0]
    dtlb_data_in_0_lat_sel3 <= htc_wr_dtlb_data_in[0]
    dtlb_data_in_0_lat_en <= asi_d_data_in_en[0]
    dtlb_data_in_0 <= dtlb_data_in_0_lat_dout
    itte_data_mux_din0 <= cat(
      itlb_data_in_0[48..39], itlb_ps_gt_64k_0, immu_tag_access_0[15..13], itlb_ps_gt_8k_0,
      thread_group, lit(0, width: 2), itlb_data_in_0[36], itlb_data_in_0[34..23],
      itlb_data_in_0[22..17], itlb_data_in_0[16..11], itlb_data_in_0[10..8], itlb_data_in_0[38],
      itlb_data_in_0[37], itlb_data_in_0[7], itlb_data_in_0[5], itlb_data_in_0[6], itlb_data_in_0[4],
      itlb_data_in_0[3]
    )
    itte_data_mux_sel0 <= asi_rd_itte_data[0]
    itte_data_mux_din1 <= cat(
      itlb_data_in_1[48..39], itlb_ps_gt_64k_1, immu_tag_access_1[15..13], itlb_ps_gt_8k_1,
      thread_group, lit(1, width: 2), itlb_data_in_1[36], itlb_data_in_1[34..23],
      itlb_data_in_1[22..17], itlb_data_in_1[16..11], itlb_data_in_1[10..8], itlb_data_in_1[38],
      itlb_data_in_1[37], itlb_data_in_1[7], itlb_data_in_1[5], itlb_data_in_1[6], itlb_data_in_1[4],
      itlb_data_in_1[3]
    )
    itte_data_mux_sel1 <= asi_rd_itte_data[1]
    itte_data_mux_din2 <= cat(
      itlb_data_in_2[48..39], itlb_ps_gt_64k_2, immu_tag_access_2[15..13], itlb_ps_gt_8k_2,
      thread_group, lit(2, width: 2), itlb_data_in_2[36], itlb_data_in_2[34..23],
      itlb_data_in_2[22..17], itlb_data_in_2[16..11], itlb_data_in_2[10..8], itlb_data_in_2[38],
      itlb_data_in_2[37], itlb_data_in_2[7], itlb_data_in_2[5], itlb_data_in_2[6], itlb_data_in_2[4],
      itlb_data_in_2[3]
    )
    itte_data_mux_sel2 <= asi_rd_itte_data[2]
    itte_data_mux_din3 <= cat(
      itlb_data_in_3[48..39], itlb_ps_gt_64k_3, immu_tag_access_3[15..13], itlb_ps_gt_8k_3,
      thread_group, lit(3, width: 2), itlb_data_in_3[36], itlb_data_in_3[34..23],
      itlb_data_in_3[22..17], itlb_data_in_3[16..11], itlb_data_in_3[10..8], itlb_data_in_3[38],
      itlb_data_in_3[37], itlb_data_in_3[7], itlb_data_in_3[5], itlb_data_in_3[6], itlb_data_in_3[4],
      itlb_data_in_3[3]
    )
    itte_data_mux_sel3 <= asi_rd_itte_data[3]
    itte_data <= itte_data_mux_dout[45..0]
    asd_itte_index <= itte_data_mux_dout[52..46]
    itte_tag_data_b_nor_din1 <= cat(lit(0, width: 2), itte_data)
    asd_itte_tag_data_ <= itte_tag_data_b_nor_dout
    dtte_data_mux_din0 <= cat(
      dtlb_data_in_0[50..39], dtlb_ps_gt_64k_0, dmmu_tag_access_0[15..13], dtlb_ps_gt_8k_0,
      thread_group, lit(0, width: 2), dtlb_data_in_0[36], dtlb_data_in_0[34..23],
      dtlb_data_in_0[22..17], dtlb_data_in_0[16..11], dtlb_data_in_0[10..8], dtlb_data_in_0[38],
      dtlb_data_in_0[37], dtlb_data_in_0[7], dtlb_data_in_0[5], dtlb_data_in_0[6], dtlb_data_in_0[4],
      dtlb_data_in_0[3]
    )
    dtte_data_mux_din1 <= cat(
      dtlb_data_in_1[50..39], dtlb_ps_gt_64k_1, dmmu_tag_access_1[15..13], dtlb_ps_gt_8k_1,
      thread_group, lit(1, width: 2), dtlb_data_in_1[36], dtlb_data_in_1[34..23],
      dtlb_data_in_1[22..17], dtlb_data_in_1[16..11], dtlb_data_in_1[10..8], dtlb_data_in_1[38],
      dtlb_data_in_1[37], dtlb_data_in_1[7], dtlb_data_in_1[5], dtlb_data_in_1[6], dtlb_data_in_1[4],
      dtlb_data_in_1[3]
    )
    dtte_data_mux_din2 <= cat(
      dtlb_data_in_2[50..39], dtlb_ps_gt_64k_2, dmmu_tag_access_2[15..13], dtlb_ps_gt_8k_2,
      thread_group, lit(2, width: 2), dtlb_data_in_2[36], dtlb_data_in_2[34..23],
      dtlb_data_in_2[22..17], dtlb_data_in_2[16..11], dtlb_data_in_2[10..8], dtlb_data_in_2[38],
      dtlb_data_in_2[37], dtlb_data_in_2[7], dtlb_data_in_2[5], dtlb_data_in_2[6], dtlb_data_in_2[4],
      dtlb_data_in_2[3]
    )
    dtte_data_mux_din3 <= cat(
      dtlb_data_in_3[50..39], dtlb_ps_gt_64k_3, dmmu_tag_access_3[15..13], dtlb_ps_gt_8k_3,
      thread_group, lit(3, width: 2), dtlb_data_in_3[36], dtlb_data_in_3[34..23],
      dtlb_data_in_3[22..17], dtlb_data_in_3[16..11], dtlb_data_in_3[10..8], dtlb_data_in_3[38],
      dtlb_data_in_3[37], dtlb_data_in_3[7], dtlb_data_in_3[5], dtlb_data_in_3[6], dtlb_data_in_3[4],
      dtlb_data_in_3[3]
    )
    dtte_data_mux_sel0 <= asi_rd_dtte[0]
    dtte_data_mux_sel1 <= asi_rd_dtte[1]
    dtte_data_mux_sel2 <= asi_rd_dtte[2]
    dtte_data <= dtte_data_mux_dout
    asd_dtte_data <= dtte_data_buf_dout
    mra_wr_data_unused_2_0 <= asi_mra_wr_data[2..0]
    mra_wr_data_unused_12_10 <= asi_mra_wr_data[12..10]
    mra_wr_data_unused <= cat(mra_wr_data_unused_12_10, lit(0, width: 7), mra_wr_data_unused_2_0)
    asd_asi_rd_data_63_62 <= asi_rd_mux_dout[61].replicate(2)
    asd_asi_rd_data <= cat(asd_asi_rd_data_63_62, asi_rd_mux_dout)
    mra_rd_data <= cat(mra_read_1_lat_dout, mra_read_0_lat_dout)
    tag_access <= cat(tag_access_mux_dout, tag_access_crit_mux_dout)
  end
end
