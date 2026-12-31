# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_agd_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_agd_dp.v:35 (fixed configuration)
class IfuFtuAgdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_agd_dp"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_muxtest
  input :mbi_addr, width: 6
  input :mbi_cmpsel, width: 3
  input :mbi_wdata, width: 8
  input :mbi_icv_read_en
  input :ftp_thr0_trprdpc_sel_bf, width: 3
  input :ftp_thr1_trprdpc_sel_bf, width: 3
  input :ftp_thr2_trprdpc_sel_bf, width: 3
  input :ftp_thr3_trprdpc_sel_bf, width: 3
  input :ftp_thr4_trprdpc_sel_bf, width: 3
  input :ftp_thr5_trprdpc_sel_bf, width: 3
  input :ftp_thr6_trprdpc_sel_bf, width: 3
  input :ftp_thr7_trprdpc_sel_bf, width: 3
  input :agc_thr0_pcf_sel_bf, width: 4
  input :agc_thr1_pcf_sel_bf, width: 4
  input :agc_thr2_pcf_sel_bf, width: 4
  input :agc_thr3_pcf_sel_bf, width: 4
  input :agc_thr4_pcf_sel_bf, width: 4
  input :agc_thr5_pcf_sel_bf, width: 4
  input :agc_thr6_pcf_sel_bf, width: 4
  input :agc_thr7_pcf_sel_bf, width: 4
  input :agc_thr0_pcf_sel_last_bf, width: 2
  input :agc_thr1_pcf_sel_last_bf, width: 2
  input :agc_thr2_pcf_sel_last_bf, width: 2
  input :agc_thr3_pcf_sel_last_bf, width: 2
  input :agc_thr4_pcf_sel_last_bf, width: 2
  input :agc_thr5_pcf_sel_last_bf, width: 2
  input :agc_thr6_pcf_sel_last_bf, width: 2
  input :agc_thr7_pcf_sel_last_bf, width: 2
  input :ftp_thr0_sel_br_bf
  input :ftp_thr1_sel_br_bf
  input :ftp_thr2_sel_br_bf
  input :ftp_thr3_sel_br_bf
  input :ftp_thr4_sel_br_bf
  input :ftp_thr5_sel_br_bf
  input :ftp_thr6_sel_br_bf
  input :ftp_thr7_sel_br_bf
  input :agc_sel_inv_index, width: 4
  input :agc_pc_sel_for_c, width: 4
  input :icv_valid_f, width: 32
  input :asi_addr_bf, width: 37
  input :agc_thr0_byp_incr_bit5
  input :agc_thr1_byp_incr_bit5
  input :agc_thr2_byp_incr_bit5
  input :agc_thr3_byp_incr_bit5
  input :agc_thr4_byp_incr_bit5
  input :agc_thr5_byp_incr_bit5
  input :agc_thr6_byp_incr_bit5
  input :agc_thr7_byp_incr_bit5
  input :agc_thr0_byp_pc_update_bf, width: 3
  input :agc_thr1_byp_pc_update_bf, width: 3
  input :agc_thr2_byp_pc_update_bf, width: 3
  input :agc_thr3_byp_pc_update_bf, width: 3
  input :agc_thr4_byp_pc_update_bf, width: 3
  input :agc_thr5_byp_pc_update_bf, width: 3
  input :agc_thr6_byp_pc_update_bf, width: 3
  input :agc_thr7_byp_pc_update_bf, width: 3
  input :ftp_new_thr_sel_bf, width: 8
  input :ftp_ict_data_sel_bf, width: 3
  input :ftp_pc_sel_am, width: 6
  input :ftp_pc_sel_tag_part1, width: 3
  input :ftp_pc_sel_tag_part2, width: 4
  input :ftp_pc_sel_tag_pc_bot, width: 2
  input :ftp_pc_sel_tag_pc_top, width: 2
  input :ftp_any_thr_clken
  input :ftp_sel_icv_mbist_addr
  input :ftp_icaddr_sel_first_mux, width: 5
  input :tlu_trap_pc_0, width: 46
  input :tlu_trap_pc_1, width: 46
  input :itc_va, width: 35
  input :exu_address0_e, width: 48
  input :exu_address1_e, width: 48
  input :tlu_npc_w, width: 46
  input :cmu_fill_paddr, width: 35
  input :asi_wr_data, width: 33
  input :cmu_icache_invalidate_index, width: 5
  input :cmu_thr0_data_ready
  input :cmu_thr1_data_ready
  input :cmu_thr2_data_ready
  input :cmu_thr3_data_ready
  input :cmu_thr4_data_ready
  input :cmu_thr5_data_ready
  input :cmu_thr6_data_ready
  input :cmu_thr7_data_ready
  output :agd_direct_map_rep_way, width: 3
  output :agd_itlb_valid_f, width: 8
  output :agd_itlb_valid_fast_f, width: 8
  output :agd_itlb_valid_dupl_f, width: 8
  output :ifu_agd_pc_bf, width: 48
  output :agd_ict_index_bf, width: 6
  output :agd_ic_index_bf, width: 9
  output :agd_icv_windex_bf, width: 5
  output :ifu_agd_pc_f, width: 46
  output :agd_thr0_pc_4_2_f, width: 3
  output :agd_thr1_pc_4_2_f, width: 3
  output :agd_thr2_pc_4_2_f, width: 3
  output :agd_thr3_pc_4_2_f, width: 3
  output :agd_thr4_pc_4_2_f, width: 3
  output :agd_thr5_pc_4_2_f, width: 3
  output :agd_thr6_pc_4_2_f, width: 3
  output :agd_thr7_pc_4_2_f, width: 3
  output :agd_ict_wrtag_bf, width: 30
  output :agd_asi_bist_wrdata, width: 33
  output :agd_mbist_wdata_bf, width: 8
  output :ftu_paddr, width: 13
  output :ftu_mbi_icv_fail
  output :agd_va_hole_excp_f
  output :agd_address0_m, width: 3
  output :agd_address1_m, width: 3
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :br_address0_m_reg0_scanin
  wire :br_address0_m_reg0_scanout
  wire :address0_m, width: 48
  wire :br_address0_m_reg1_scanin
  wire :br_address0_m_reg1_scanout
  wire :address0_m_rep0, width: 48
  wire :br_address1_m_reg0_scanin
  wire :br_address1_m_reg0_scanout
  wire :address1_m, width: 48
  wire :br_address1_m_reg1_scanin
  wire :br_address1_m_reg1_scanout
  wire :address1_m_rep0, width: 48
  wire :pc_c, width: 49
  wire :thr0_trap_rd_pc_bf, width: 49
  wire :thr1_trap_rd_pc_bf, width: 49
  wire :thr2_trap_rd_pc_bf, width: 49
  wire :thr3_trap_rd_pc_bf, width: 49
  wire :thr4_trap_rd_pc_bf, width: 49
  wire :thr5_trap_rd_pc_bf, width: 49
  wire :thr6_trap_rd_pc_bf, width: 49
  wire :thr7_trap_rd_pc_bf, width: 49
  wire :curr_thr_pc_bf, width: 49
  wire :by_pass_pc_update_bf, width: 49
  wire :thr0_pc_f, width: 49
  wire :thr0_pc_before_last_bf, width: 49
  wire :next_thr0_pc_bf, width: 49
  wire :thr1_pc_f, width: 49
  wire :thr1_pc_before_last_bf, width: 49
  wire :next_thr1_pc_bf, width: 49
  wire :thr2_pc_f, width: 49
  wire :thr2_pc_before_last_bf, width: 49
  wire :next_thr2_pc_bf, width: 49
  wire :thr3_pc_f, width: 49
  wire :thr3_pc_before_last_bf, width: 49
  wire :next_thr3_pc_bf, width: 49
  wire :thr4_pc_f, width: 49
  wire :thr4_pc_before_last_bf, width: 49
  wire :next_thr4_pc_bf, width: 49
  wire :thr5_pc_f, width: 49
  wire :thr5_pc_before_last_bf, width: 49
  wire :next_thr5_pc_bf, width: 49
  wire :thr6_pc_f, width: 49
  wire :thr6_pc_before_last_bf, width: 49
  wire :next_thr6_pc_bf, width: 49
  wire :thr7_pc_f, width: 49
  wire :thr7_pc_before_last_bf, width: 49
  wire :next_thr7_pc_bf, width: 49
  wire :thr0_pc_f_reg_scanin
  wire :thr0_pc_f_reg_scanout
  wire :thr1_pc_f_reg_scanin
  wire :thr1_pc_f_reg_scanout
  wire :thr2_pc_f_reg_scanin
  wire :thr2_pc_f_reg_scanout
  wire :thr3_pc_f_reg_scanin
  wire :thr3_pc_f_reg_scanout
  wire :thr4_pc_f_reg_scanin
  wire :thr4_pc_f_reg_scanout
  wire :thr5_pc_f_reg_scanin
  wire :thr5_pc_f_reg_scanout
  wire :thr6_pc_f_reg_scanin
  wire :thr6_pc_f_reg_scanout
  wire :thr7_pc_f_reg_scanin
  wire :thr7_pc_f_reg_scanout
  wire :inc_pc_bf, width: 47
  wire :curr_thr_pc_crit_bf, width: 6
  wire :inc_pc_crit_bf, width: 6
  wire :thr0_pc_muxed_f, width: 49
  wire :thr1_pc_muxed_f, width: 49
  wire :thr2_pc_muxed_f, width: 49
  wire :thr3_pc_muxed_f, width: 49
  wire :thr4_pc_muxed_f, width: 49
  wire :thr5_pc_muxed_f, width: 49
  wire :thr6_pc_muxed_f, width: 49
  wire :thr7_pc_muxed_f, width: 49
  wire :new_thr_pc_bf, width: 49
  wire :tcu_muxtest_rep1
  wire :next_pc_bf, width: 49
  wire :pc_tag_1, width: 35
  wire :pc_tag, width: 35
  wire :pc_tag_buf, width: 35
  wire :pc_f_reg_scanin
  wire :pc_f_reg_scanout
  wire :pc_f, width: 49
  wire :pc_f_unused, width: 2
  wire :pc_f_incr
  wire :inc_pc_f_top_data
  wire :nc_crit_unused, width: 2
  wire :inc_crit_cout_unused
  wire :pc_f_1_unused, width: 5
  wire :inc_pc_bf_top_inc, width: 12
  wire :pc_f_2_unused
  wire :pc_f_
  wire :pc_f_3_unused, width: 4
  wire :by_pass_pc_addr_to_buf, width: 47
  wire :by_pass_pc_addr_bf_incr_to_buf
  wire :by_pass_inc_pc_bf, width: 47
  wire :inc_by_pass_pc_addr_bf_top_data
  wire :by_pass_pc_addr_bf_1_unused, width: 5
  wire :by_pass_inc_pc_bf_top_inc, width: 12
  wire :by_pass_pc_addr_bf_2_unused
  wire :by_pass_pc_addr_bf, width: 47
  wire :by_pass_pc_addr_bf_
  wire :by_pass_pc_addr_bf_3_unused, width: 4
  wire :agd_mbist_addr_bf, width: 6
  wire :agd_mbist_cmpsel_bf, width: 3
  wire :mbist_addr_muxed, width: 11
  wire :tcu_muxtest_rep2
  wire :curr_thr_pc_bf_del, width: 9
  wire :phys_addr_bf, width: 35
  wire :agd_ic_index_bf_unused, width: 2
  wire :tcu_muxtest_rep4
  wire :mbist_in_reg_scanin
  wire :mbist_in_reg_scanout
  wire :agd_mbist_wdata_f, width: 8
  wire :mbi_icv_read_en_bf
  wire :mbi_icv_read_en_f
  wire :agd_mbist_wdata_c, width: 8
  wire :mbi_icv_read_en_c
  wire :inv_addr_bf, width: 5
  wire :pc_wo_by_pass_c, width: 49
  wire :by_pass_pc_addr_f, width: 47
  wire :by_pass_pc_addr_c, width: 47
  wire :pc_c_to_buf, width: 47
  wire :pc_wo_by_pass_c_reg_scanin
  wire :pc_wo_by_pass_c_reg_scanout
  wire :by_pass_sel_reg_scanin
  wire :by_pass_sel_reg_scanout
  wire :by_pass_sel_bf, width: 8
  wire :by_pass_inc_pc_to_buf, width: 3
  wire :by_pass_pc_f_reg_scanin
  wire :by_pass_pc_f_reg_scanout
  wire :by_pass_pc_c_reg_scanin
  wire :by_pass_pc_c_reg_scanout
  wire :phys_addr_bf_reg_scanin
  wire :phys_addr_bf_reg_scanout
  wire :tag_parity, width: 4
  wire :ic_tag_parity
  wire :inv_addr_bf_reg_scanin
  wire :inv_addr_bf_reg_scanout
  wire :agd_ic_index_f
  wire :itlb_valid_dupl_f, width: 8
  wire :tcu_muxtest_rep3
  wire :tag_data_29_nand_0
  wire :tag_data_29_nand_1
  wire :tag_data_29_nand_2
  wire :tag_data_29
  wire :valid_c_reg_a_scanin
  wire :valid_c_reg_a_scanout
  wire :icv_valid_c, width: 32
  wire :valid_c_reg_b_scanin
  wire :valid_c_reg_b_scanout
  wire :agd_icv_fail_l
  wire :agd_icv_fail
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :br_address0_m_reg0_din, width: 24
  wire :br_address0_m_reg0_en
  wire :br_address0_m_reg0_dout, width: 24
  wire :br_address0_m_reg1_din, width: 24
  wire :br_address0_m_reg1_en
  wire :br_address0_m_reg1_dout, width: 24
  wire :br_address0_m_rep0_dout, width: 48
  wire :br_address1_m_reg0_din, width: 24
  wire :br_address1_m_reg0_en
  wire :br_address1_m_reg0_dout, width: 24
  wire :br_address1_m_reg1_din, width: 24
  wire :br_address1_m_reg1_en
  wire :br_address1_m_reg1_dout, width: 24
  wire :br_address1_m_rep0_dout, width: 48
  wire :thr0_trp_rd_pc_mux_din0, width: 49
  wire :thr0_trp_rd_pc_mux_sel0
  wire :thr0_trp_rd_pc_mux_din1, width: 49
  wire :thr0_trp_rd_pc_mux_sel1
  wire :thr0_trp_rd_pc_mux_sel2
  wire :thr0_trp_rd_pc_mux_dout, width: 49
  wire :thr1_trp_rd_pc_mux_din0, width: 49
  wire :thr1_trp_rd_pc_mux_sel0
  wire :thr1_trp_rd_pc_mux_din1, width: 49
  wire :thr1_trp_rd_pc_mux_sel1
  wire :thr1_trp_rd_pc_mux_sel2
  wire :thr1_trp_rd_pc_mux_dout, width: 49
  wire :thr2_trp_rd_pc_mux_din0, width: 49
  wire :thr2_trp_rd_pc_mux_sel0
  wire :thr2_trp_rd_pc_mux_din1, width: 49
  wire :thr2_trp_rd_pc_mux_sel1
  wire :thr2_trp_rd_pc_mux_sel2
  wire :thr2_trp_rd_pc_mux_dout, width: 49
  wire :thr3_trp_rd_pc_mux_din0, width: 49
  wire :thr3_trp_rd_pc_mux_sel0
  wire :thr3_trp_rd_pc_mux_din1, width: 49
  wire :thr3_trp_rd_pc_mux_sel1
  wire :thr3_trp_rd_pc_mux_sel2
  wire :thr3_trp_rd_pc_mux_dout, width: 49
  wire :thr4_trp_rd_pc_mux_din0, width: 49
  wire :thr4_trp_rd_pc_mux_sel0
  wire :thr4_trp_rd_pc_mux_din1, width: 49
  wire :thr4_trp_rd_pc_mux_sel1
  wire :thr4_trp_rd_pc_mux_sel2
  wire :thr4_trp_rd_pc_mux_dout, width: 49
  wire :thr5_trp_rd_pc_mux_din0, width: 49
  wire :thr5_trp_rd_pc_mux_sel0
  wire :thr5_trp_rd_pc_mux_din1, width: 49
  wire :thr5_trp_rd_pc_mux_sel1
  wire :thr5_trp_rd_pc_mux_sel2
  wire :thr5_trp_rd_pc_mux_dout, width: 49
  wire :thr6_trp_rd_pc_mux_din0, width: 49
  wire :thr6_trp_rd_pc_mux_sel0
  wire :thr6_trp_rd_pc_mux_din1, width: 49
  wire :thr6_trp_rd_pc_mux_sel1
  wire :thr6_trp_rd_pc_mux_sel2
  wire :thr6_trp_rd_pc_mux_dout, width: 49
  wire :thr7_trp_rd_pc_mux_din0, width: 49
  wire :thr7_trp_rd_pc_mux_sel0
  wire :thr7_trp_rd_pc_mux_din1, width: 49
  wire :thr7_trp_rd_pc_mux_sel1
  wire :thr7_trp_rd_pc_mux_sel2
  wire :thr7_trp_rd_pc_mux_dout, width: 49
  wire :thr0_pc_bf_mux_sel0
  wire :thr0_pc_bf_mux_sel1
  wire :thr0_pc_bf_mux_sel2
  wire :thr0_pc_bf_mux_sel3
  wire :thr0_pc_bf_mux_dout, width: 49
  wire :thr0_pc_bf_last_mux_din0, width: 49
  wire :thr0_pc_bf_last_mux_sel0
  wire :thr0_pc_bf_last_mux_sel1
  wire :thr0_pc_bf_last_mux_dout, width: 49
  wire :thr1_pc_bf_mux_sel0
  wire :thr1_pc_bf_mux_sel1
  wire :thr1_pc_bf_mux_sel2
  wire :thr1_pc_bf_mux_sel3
  wire :thr1_pc_bf_mux_dout, width: 49
  wire :thr1_pc_bf_last_mux_din0, width: 49
  wire :thr1_pc_bf_last_mux_sel0
  wire :thr1_pc_bf_last_mux_sel1
  wire :thr1_pc_bf_last_mux_dout, width: 49
  wire :thr2_pc_bf_mux_sel0
  wire :thr2_pc_bf_mux_sel1
  wire :thr2_pc_bf_mux_sel2
  wire :thr2_pc_bf_mux_sel3
  wire :thr2_pc_bf_mux_dout, width: 49
  wire :thr2_pc_bf_last_mux_din0, width: 49
  wire :thr2_pc_bf_last_mux_sel0
  wire :thr2_pc_bf_last_mux_sel1
  wire :thr2_pc_bf_last_mux_dout, width: 49
  wire :thr3_pc_bf_mux_sel0
  wire :thr3_pc_bf_mux_sel1
  wire :thr3_pc_bf_mux_sel2
  wire :thr3_pc_bf_mux_sel3
  wire :thr3_pc_bf_mux_dout, width: 49
  wire :thr3_pc_bf_last_mux_din0, width: 49
  wire :thr3_pc_bf_last_mux_sel0
  wire :thr3_pc_bf_last_mux_sel1
  wire :thr3_pc_bf_last_mux_dout, width: 49
  wire :thr4_pc_bf_mux_sel0
  wire :thr4_pc_bf_mux_sel1
  wire :thr4_pc_bf_mux_sel2
  wire :thr4_pc_bf_mux_sel3
  wire :thr4_pc_bf_mux_dout, width: 49
  wire :thr4_pc_bf_last_mux_din0, width: 49
  wire :thr4_pc_bf_last_mux_sel0
  wire :thr4_pc_bf_last_mux_sel1
  wire :thr4_pc_bf_last_mux_dout, width: 49
  wire :thr5_pc_bf_mux_sel0
  wire :thr5_pc_bf_mux_sel1
  wire :thr5_pc_bf_mux_sel2
  wire :thr5_pc_bf_mux_sel3
  wire :thr5_pc_bf_mux_dout, width: 49
  wire :thr5_pc_bf_last_mux_din0, width: 49
  wire :thr5_pc_bf_last_mux_sel0
  wire :thr5_pc_bf_last_mux_sel1
  wire :thr5_pc_bf_last_mux_dout, width: 49
  wire :thr6_pc_bf_mux_sel0
  wire :thr6_pc_bf_mux_sel1
  wire :thr6_pc_bf_mux_sel2
  wire :thr6_pc_bf_mux_sel3
  wire :thr6_pc_bf_mux_dout, width: 49
  wire :thr6_pc_bf_last_mux_din0, width: 49
  wire :thr6_pc_bf_last_mux_sel0
  wire :thr6_pc_bf_last_mux_sel1
  wire :thr6_pc_bf_last_mux_dout, width: 49
  wire :thr7_pc_bf_mux_sel0
  wire :thr7_pc_bf_mux_sel1
  wire :thr7_pc_bf_mux_sel2
  wire :thr7_pc_bf_mux_sel3
  wire :thr7_pc_bf_mux_dout, width: 49
  wire :thr7_pc_bf_last_mux_din0, width: 49
  wire :thr7_pc_bf_last_mux_sel0
  wire :thr7_pc_bf_last_mux_sel1
  wire :thr7_pc_bf_last_mux_dout, width: 49
  wire :thr0_pc_f_reg_dout, width: 49
  wire :thr1_pc_f_reg_dout, width: 49
  wire :thr2_pc_f_reg_dout, width: 49
  wire :thr3_pc_f_reg_dout, width: 49
  wire :thr4_pc_f_reg_dout, width: 49
  wire :thr5_pc_f_reg_dout, width: 49
  wire :thr6_pc_f_reg_dout, width: 49
  wire :thr7_pc_f_reg_dout, width: 49
  wire :thr0_pc_reg_mux_din0, width: 49
  wire :thr0_pc_reg_mux_dout, width: 49
  wire :thr1_pc_reg_mux_din0, width: 49
  wire :thr1_pc_reg_mux_dout, width: 49
  wire :thr2_pc_reg_mux_din0, width: 49
  wire :thr2_pc_reg_mux_dout, width: 49
  wire :thr3_pc_reg_mux_din0, width: 49
  wire :thr3_pc_reg_mux_dout, width: 49
  wire :thr4_pc_reg_mux_din0, width: 49
  wire :thr4_pc_reg_mux_dout, width: 49
  wire :thr5_pc_reg_mux_din0, width: 49
  wire :thr5_pc_reg_mux_dout, width: 49
  wire :thr6_pc_reg_mux_din0, width: 49
  wire :thr6_pc_reg_mux_dout, width: 49
  wire :thr7_pc_reg_mux_din0, width: 49
  wire :thr7_pc_reg_mux_dout, width: 49
  wire :new_thr_pc_mux_sel0
  wire :new_thr_pc_mux_sel1
  wire :new_thr_pc_mux_sel2
  wire :new_thr_pc_mux_sel3
  wire :new_thr_pc_mux_sel4
  wire :new_thr_pc_mux_sel5
  wire :new_thr_pc_mux_sel6
  wire :new_thr_pc_mux_sel7
  wire :new_thr_pc_mux_dout, width: 49
  wire :pc_f_am_mux_sel0
  wire :pc_f_am_mux_sel1
  wire :pc_f_am_mux_din2, width: 49
  wire :pc_f_am_mux_sel2
  wire :pc_f_am_mux_din3, width: 49
  wire :pc_f_am_mux_sel3
  wire :pc_f_am_mux_din4, width: 49
  wire :pc_f_am_mux_sel4
  wire :pc_f_am_mux_din5, width: 49
  wire :pc_f_am_mux_sel5
  wire :pc_f_am_mux_dout, width: 49
  wire :pc_bf_to_itb_part1_din0, width: 19
  wire :pc_bf_to_itb_part1_sel0
  wire :pc_bf_to_itb_part1_din1, width: 19
  wire :pc_bf_to_itb_part1_sel1
  wire :pc_bf_to_itb_part1_din2, width: 19
  wire :pc_bf_to_itb_part1_sel2
  wire :pc_bf_to_itb_part1_dout, width: 19
  wire :pc_bf_to_itb_part2_din0, width: 16
  wire :pc_bf_to_itb_part2_sel0
  wire :pc_bf_to_itb_part2_din1, width: 16
  wire :pc_bf_to_itb_part2_sel1
  wire :pc_bf_to_itb_part2_din2, width: 16
  wire :pc_bf_to_itb_part2_sel2
  wire :pc_bf_to_itb_part2_din3, width: 16
  wire :pc_bf_to_itb_part2_sel3
  wire :pc_bf_to_itb_part2_dout, width: 16
  wire :pc_bf_to_itb_bot_din0, width: 19
  wire :pc_bf_to_itb_bot_sel0
  wire :pc_bf_to_itb_bot_din1, width: 19
  wire :pc_bf_to_itb_bot_sel1
  wire :pc_bf_to_itb_bot_dout, width: 19
  wire :pc_bf_to_itb_top_din0, width: 16
  wire :pc_bf_to_itb_top_sel0
  wire :pc_bf_to_itb_top_din1, width: 16
  wire :pc_bf_to_itb_top_sel1
  wire :pc_bf_to_itb_top_dout, width: 16
  wire :pc_tag_buffer_dout, width: 35
  wire :pc_f_reg_dout, width: 49
  wire :pc_f_incr_b4_din
  wire :pc_f_incr_b4_dout
  wire :pc_f_incr_b3_din0
  wire :pc_f_incr_b3_din1
  wire :pc_f_incr_b3_dout
  wire :pc_f_incr_b2_din0
  wire :pc_f_incr_b2_din1
  wire :pc_f_incr_b2_dout
  wire :pc_f_data_32b_inc_din, width: 32
  wire :pc_f_data_32b_inc_dout, width: 32
  wire :pc_f_data_8b_crit_inc_din, width: 8
  wire :pc_f_data_8b_crit_inc_dout, width: 8
  wire :pc_f_plus_4_16b_at_f_din, width: 16
  wire :pc_f_plus_4_16b_at_f_cin
  wire :pc_f_plus_4_16b_at_f_dout, width: 16
  wire :pc_f_b47_l_din
  wire :pc_f_b47_l_dout
  wire :pc_f_incr_b48_din1
  wire :pc_f_incr_b48_dout
  wire :pc_f_p_plus4_mux_din0, width: 16
  wire :pc_f_p_plus4_mux_din1, width: 16
  wire :pc_f_p_plus4_mux_dout, width: 16
  wire :by_p_data_32b_inc_din, width: 32
  wire :by_p_data_32b_inc_dout, width: 32
  wire :by_p_pc_plus_4_16b_at_bf_din, width: 16
  wire :by_p_pc_plus_4_16b_at_bf_cin
  wire :by_p_pc_plus_4_16b_at_bf_dout, width: 16
  wire :by_pass_pc_f_b47_l_din
  wire :by_pass_pc_f_b47_l_dout
  wire :by_pass_pc_f_incr_b48_din1
  wire :by_pass_pc_f_incr_b48_dout
  wire :by_p_pc_p_plus4_mux_din0, width: 16
  wire :by_p_pc_p_plus4_mux_din1, width: 16
  wire :by_p_pc_p_plus4_mux_dout, width: 16
  wire :by_pass_inc_pc_reg_buf_din, width: 49
  wire :by_pass_inc_pc_reg_buf_dout, width: 49
  wire :mbist_addr_mux_din0, width: 11
  wire :mbist_addr_mux_din1, width: 11
  wire :mbist_addr_mux_dout, width: 11
  wire :curr_thr_pc_bf_minbuf_din, width: 9
  wire :curr_thr_pc_bf_minbuf_dout, width: 9
  wire :icaddr_first_mux_din0, width: 11
  wire :icaddr_first_mux_sel0
  wire :icaddr_first_mux_din1, width: 11
  wire :icaddr_first_mux_sel1
  wire :icaddr_first_mux_din2, width: 11
  wire :icaddr_first_mux_sel2
  wire :icaddr_first_mux_din3, width: 11
  wire :icaddr_first_mux_sel3
  wire :icaddr_first_mux_sel4
  wire :icaddr_first_mux_dout, width: 11
  wire :ict_addr_first_mux_din0, width: 6
  wire :ict_addr_first_mux_sel0
  wire :ict_addr_first_mux_sel1
  wire :ict_addr_first_mux_din2, width: 6
  wire :ict_addr_first_mux_sel2
  wire :ict_addr_first_mux_din3, width: 6
  wire :ict_addr_first_mux_sel3
  wire :ict_addr_first_mux_sel4
  wire :ict_addr_first_mux_dout, width: 6
  wire :mbist_in_reg_din, width: 36
  wire :mbist_in_reg_en
  wire :mbist_in_reg_dout, width: 36
  wire :icv_indx_mux_din0, width: 5
  wire :icv_indx_mux_sel0
  wire :icv_indx_mux_sel1
  wire :icv_indx_mux_din2, width: 5
  wire :icv_indx_mux_sel2
  wire :icv_indx_mux_din3, width: 5
  wire :icv_indx_mux_sel3
  wire :icv_indx_mux_dout, width: 5
  wire :pc_c_mux_din0, width: 47
  wire :pc_c_mux_sel0
  wire :pc_c_mux_sel1
  wire :pc_c_mux_sel2
  wire :pc_c_mux_sel3
  wire :pc_c_mux_dout, width: 47
  wire :pc_c_mux_buf_dout, width: 47
  wire :pc_wo_by_pass_c_reg_din, width: 49
  wire :pc_wo_by_pass_c_reg_dout, width: 49
  wire :by_pass_sel_reg_din, width: 8
  wire :by_pass_sel_reg_dout, width: 8
  wire :by_pass_pc_mux_din0, width: 51
  wire :by_pass_pc_mux_sel0
  wire :by_pass_pc_mux_din1, width: 51
  wire :by_pass_pc_mux_sel1
  wire :by_pass_pc_mux_din2, width: 51
  wire :by_pass_pc_mux_sel2
  wire :by_pass_pc_mux_din3, width: 51
  wire :by_pass_pc_mux_sel3
  wire :by_pass_pc_mux_din4, width: 51
  wire :by_pass_pc_mux_sel4
  wire :by_pass_pc_mux_din5, width: 51
  wire :by_pass_pc_mux_sel5
  wire :by_pass_pc_mux_din6, width: 51
  wire :by_pass_pc_mux_sel6
  wire :by_pass_pc_mux_din7, width: 51
  wire :by_pass_pc_mux_sel7
  wire :by_pass_pc_mux_dout, width: 51
  wire :by_pass_pc_mux_buf_din, width: 50
  wire :by_pass_pc_mux_buf_dout, width: 50
  wire :by_pass_pc_f_reg_dout, width: 47
  wire :by_pass_pc_c_reg_dout, width: 47
  wire :phys_addr_bf_reg_en
  wire :phys_addr_bf_reg_dout, width: 35
  wire :tag_parity_0_gen_din, width: 8
  wire :tag_parity_0_gen_dout
  wire :tag_parity_1_gen_din, width: 8
  wire :tag_parity_1_gen_dout
  wire :tag_parity_2_gen_din, width: 8
  wire :tag_parity_2_gen_dout
  wire :tag_parity_3_gen_din, width: 8
  wire :tag_parity_3_gen_dout
  wire :inv_addr_bf_reg_din, width: 6
  wire :inv_addr_bf_reg_en
  wire :inv_addr_bf_reg_dout, width: 6
  wire :icv_valid_f_mux_din0, width: 8
  wire :icv_valid_f_mux_din1, width: 8
  wire :icv_valid_f_mux_dout, width: 8
  wire :icv_valid_f_below_icv_mux_din0, width: 8
  wire :icv_valid_f_below_icv_mux_din1, width: 8
  wire :icv_valid_f_below_icv_mux_dout, width: 8
  wire :icv_valid_f_2_mux_din0, width: 8
  wire :icv_valid_f_2_mux_din1, width: 8
  wire :icv_valid_f_2_mux_dout, width: 8
  wire :tag_data_mux_29_nand0_din1
  wire :tag_data_mux_29_nand1_din0
  wire :tag_data_mux_29_nand1_din1
  wire :tag_data_mux_29_nand2_din0
  wire :tag_data_mux_29_nand2_din1
  wire :tag_data_mux_din0, width: 33
  wire :tag_data_mux_sel0
  wire :tag_data_mux_sel1
  wire :tag_data_mux_din2, width: 33
  wire :tag_data_mux_sel2
  wire :tag_data_mux_dout, width: 33
  wire :valid_c_reg_a_din, width: 16
  wire :valid_c_reg_a_dout, width: 16
  wire :valid_c_reg_b_din, width: 16
  wire :valid_c_reg_b_dout, width: 16
  wire :mbi_icv_fail_cmp_din1, width: 32
  wire :inc_pc_bf_46_35, width: 12
  wire :inc_pc_bf_top_inc_10_0, width: 11
  wire :by_pass_inc_pc_bf_2_0, width: 3
  wire :by_pass_inc_pc_bf_46_35, width: 12
  wire :by_pass_inc_pc_bf_top_inc_10_0, width: 11

  instance :test_rep0, IfuFtuAgdDpBuffMacroDbuff32xStackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :br_address0_m_reg0, IfuFtuAgdDpMsffMacroStack24lWidth24
  port :br_address0_m_reg0_din => [:br_address0_m_reg0, :din]
  port :l2clk => [:br_address0_m_reg0, :clk]
  port :br_address0_m_reg0_en => [:br_address0_m_reg0, :en]
  port :se => [:br_address0_m_reg0, :se]
  port :br_address0_m_reg0_scanin => [:br_address0_m_reg0, :scan_in]
  port :siclk => [:br_address0_m_reg0, :siclk]
  port :soclk => [:br_address0_m_reg0, :soclk]
  port :pce_ov => [:br_address0_m_reg0, :pce_ov]
  port :stop => [:br_address0_m_reg0, :stop]
  port [:br_address0_m_reg0, :dout] => :br_address0_m_reg0_dout
  port [:br_address0_m_reg0, :scan_out] => :br_address0_m_reg0_scanout

  instance :br_address0_m_reg1, IfuFtuAgdDpMsffMacroStack24lWidth24
  port :br_address0_m_reg1_din => [:br_address0_m_reg1, :din]
  port :l2clk => [:br_address0_m_reg1, :clk]
  port :br_address0_m_reg1_en => [:br_address0_m_reg1, :en]
  port :se => [:br_address0_m_reg1, :se]
  port :br_address0_m_reg1_scanin => [:br_address0_m_reg1, :scan_in]
  port :siclk => [:br_address0_m_reg1, :siclk]
  port :soclk => [:br_address0_m_reg1, :soclk]
  port :pce_ov => [:br_address0_m_reg1, :pce_ov]
  port :stop => [:br_address0_m_reg1, :stop]
  port [:br_address0_m_reg1, :dout] => :br_address0_m_reg1_dout
  port [:br_address0_m_reg1, :scan_out] => :br_address0_m_reg1_scanout

  instance :br_address0_m_rep0, IfuFtuAgdDpBuffMacroDbuff48xRep1Stack50cWidth48
  port :address0_m => [:br_address0_m_rep0, :din]
  port [:br_address0_m_rep0, :dout] => :br_address0_m_rep0_dout

  instance :br_address1_m_reg0, IfuFtuAgdDpMsffMacroStack24lWidth24
  port :br_address1_m_reg0_din => [:br_address1_m_reg0, :din]
  port :l2clk => [:br_address1_m_reg0, :clk]
  port :br_address1_m_reg0_en => [:br_address1_m_reg0, :en]
  port :se => [:br_address1_m_reg0, :se]
  port :br_address1_m_reg0_scanin => [:br_address1_m_reg0, :scan_in]
  port :siclk => [:br_address1_m_reg0, :siclk]
  port :soclk => [:br_address1_m_reg0, :soclk]
  port :pce_ov => [:br_address1_m_reg0, :pce_ov]
  port :stop => [:br_address1_m_reg0, :stop]
  port [:br_address1_m_reg0, :dout] => :br_address1_m_reg0_dout
  port [:br_address1_m_reg0, :scan_out] => :br_address1_m_reg0_scanout

  instance :br_address1_m_reg1, IfuFtuAgdDpMsffMacroStack24lWidth24
  port :br_address1_m_reg1_din => [:br_address1_m_reg1, :din]
  port :l2clk => [:br_address1_m_reg1, :clk]
  port :br_address1_m_reg1_en => [:br_address1_m_reg1, :en]
  port :se => [:br_address1_m_reg1, :se]
  port :br_address1_m_reg1_scanin => [:br_address1_m_reg1, :scan_in]
  port :siclk => [:br_address1_m_reg1, :siclk]
  port :soclk => [:br_address1_m_reg1, :soclk]
  port :pce_ov => [:br_address1_m_reg1, :pce_ov]
  port :stop => [:br_address1_m_reg1, :stop]
  port [:br_address1_m_reg1, :dout] => :br_address1_m_reg1_dout
  port [:br_address1_m_reg1, :scan_out] => :br_address1_m_reg1_scanout

  instance :br_address1_m_rep0, IfuFtuAgdDpBuffMacroDbuff48xRep1Stack50cWidth48
  port :address1_m => [:br_address1_m_rep0, :din]
  port [:br_address1_m_rep0, :dout] => :br_address1_m_rep0_dout

  instance :thr0_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr0_trp_rd_pc_mux_din0 => [:thr0_trp_rd_pc_mux, :din0]
  port :thr0_trp_rd_pc_mux_sel0 => [:thr0_trp_rd_pc_mux, :sel0]
  port :thr0_trp_rd_pc_mux_din1 => [:thr0_trp_rd_pc_mux, :din1]
  port :thr0_trp_rd_pc_mux_sel1 => [:thr0_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr0_trp_rd_pc_mux, :din2]
  port :thr0_trp_rd_pc_mux_sel2 => [:thr0_trp_rd_pc_mux, :sel2]
  port [:thr0_trp_rd_pc_mux, :dout] => :thr0_trp_rd_pc_mux_dout

  instance :thr1_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr1_trp_rd_pc_mux_din0 => [:thr1_trp_rd_pc_mux, :din0]
  port :thr1_trp_rd_pc_mux_sel0 => [:thr1_trp_rd_pc_mux, :sel0]
  port :thr1_trp_rd_pc_mux_din1 => [:thr1_trp_rd_pc_mux, :din1]
  port :thr1_trp_rd_pc_mux_sel1 => [:thr1_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr1_trp_rd_pc_mux, :din2]
  port :thr1_trp_rd_pc_mux_sel2 => [:thr1_trp_rd_pc_mux, :sel2]
  port [:thr1_trp_rd_pc_mux, :dout] => :thr1_trp_rd_pc_mux_dout

  instance :thr2_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr2_trp_rd_pc_mux_din0 => [:thr2_trp_rd_pc_mux, :din0]
  port :thr2_trp_rd_pc_mux_sel0 => [:thr2_trp_rd_pc_mux, :sel0]
  port :thr2_trp_rd_pc_mux_din1 => [:thr2_trp_rd_pc_mux, :din1]
  port :thr2_trp_rd_pc_mux_sel1 => [:thr2_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr2_trp_rd_pc_mux, :din2]
  port :thr2_trp_rd_pc_mux_sel2 => [:thr2_trp_rd_pc_mux, :sel2]
  port [:thr2_trp_rd_pc_mux, :dout] => :thr2_trp_rd_pc_mux_dout

  instance :thr3_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr3_trp_rd_pc_mux_din0 => [:thr3_trp_rd_pc_mux, :din0]
  port :thr3_trp_rd_pc_mux_sel0 => [:thr3_trp_rd_pc_mux, :sel0]
  port :thr3_trp_rd_pc_mux_din1 => [:thr3_trp_rd_pc_mux, :din1]
  port :thr3_trp_rd_pc_mux_sel1 => [:thr3_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr3_trp_rd_pc_mux, :din2]
  port :thr3_trp_rd_pc_mux_sel2 => [:thr3_trp_rd_pc_mux, :sel2]
  port [:thr3_trp_rd_pc_mux, :dout] => :thr3_trp_rd_pc_mux_dout

  instance :thr4_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr4_trp_rd_pc_mux_din0 => [:thr4_trp_rd_pc_mux, :din0]
  port :thr4_trp_rd_pc_mux_sel0 => [:thr4_trp_rd_pc_mux, :sel0]
  port :thr4_trp_rd_pc_mux_din1 => [:thr4_trp_rd_pc_mux, :din1]
  port :thr4_trp_rd_pc_mux_sel1 => [:thr4_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr4_trp_rd_pc_mux, :din2]
  port :thr4_trp_rd_pc_mux_sel2 => [:thr4_trp_rd_pc_mux, :sel2]
  port [:thr4_trp_rd_pc_mux, :dout] => :thr4_trp_rd_pc_mux_dout

  instance :thr5_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr5_trp_rd_pc_mux_din0 => [:thr5_trp_rd_pc_mux, :din0]
  port :thr5_trp_rd_pc_mux_sel0 => [:thr5_trp_rd_pc_mux, :sel0]
  port :thr5_trp_rd_pc_mux_din1 => [:thr5_trp_rd_pc_mux, :din1]
  port :thr5_trp_rd_pc_mux_sel1 => [:thr5_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr5_trp_rd_pc_mux, :din2]
  port :thr5_trp_rd_pc_mux_sel2 => [:thr5_trp_rd_pc_mux, :sel2]
  port [:thr5_trp_rd_pc_mux, :dout] => :thr5_trp_rd_pc_mux_dout

  instance :thr6_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr6_trp_rd_pc_mux_din0 => [:thr6_trp_rd_pc_mux, :din0]
  port :thr6_trp_rd_pc_mux_sel0 => [:thr6_trp_rd_pc_mux, :sel0]
  port :thr6_trp_rd_pc_mux_din1 => [:thr6_trp_rd_pc_mux, :din1]
  port :thr6_trp_rd_pc_mux_sel1 => [:thr6_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr6_trp_rd_pc_mux, :din2]
  port :thr6_trp_rd_pc_mux_sel2 => [:thr6_trp_rd_pc_mux, :sel2]
  port [:thr6_trp_rd_pc_mux, :dout] => :thr6_trp_rd_pc_mux_dout

  instance :thr7_trp_rd_pc_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack50cWidth49
  port :thr7_trp_rd_pc_mux_din0 => [:thr7_trp_rd_pc_mux, :din0]
  port :thr7_trp_rd_pc_mux_sel0 => [:thr7_trp_rd_pc_mux, :sel0]
  port :thr7_trp_rd_pc_mux_din1 => [:thr7_trp_rd_pc_mux, :din1]
  port :thr7_trp_rd_pc_mux_sel1 => [:thr7_trp_rd_pc_mux, :sel1]
  port :pc_c => [:thr7_trp_rd_pc_mux, :din2]
  port :thr7_trp_rd_pc_mux_sel2 => [:thr7_trp_rd_pc_mux, :sel2]
  port [:thr7_trp_rd_pc_mux, :dout] => :thr7_trp_rd_pc_mux_dout

  instance :thr0_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr0_trap_rd_pc_bf => [:thr0_pc_bf_mux, :din0]
  port :thr0_pc_bf_mux_sel0 => [:thr0_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr0_pc_bf_mux, :din1]
  port :thr0_pc_bf_mux_sel1 => [:thr0_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr0_pc_bf_mux, :din2]
  port :thr0_pc_bf_mux_sel2 => [:thr0_pc_bf_mux, :sel2]
  port :thr0_pc_f => [:thr0_pc_bf_mux, :din3]
  port :thr0_pc_bf_mux_sel3 => [:thr0_pc_bf_mux, :sel3]
  port [:thr0_pc_bf_mux, :dout] => :thr0_pc_bf_mux_dout

  instance :thr0_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr0_pc_bf_last_mux_din0 => [:thr0_pc_bf_last_mux, :din0]
  port :thr0_pc_bf_last_mux_sel0 => [:thr0_pc_bf_last_mux, :sel0]
  port :thr0_pc_before_last_bf => [:thr0_pc_bf_last_mux, :din1]
  port :thr0_pc_bf_last_mux_sel1 => [:thr0_pc_bf_last_mux, :sel1]
  port [:thr0_pc_bf_last_mux, :dout] => :thr0_pc_bf_last_mux_dout

  instance :thr1_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr1_trap_rd_pc_bf => [:thr1_pc_bf_mux, :din0]
  port :thr1_pc_bf_mux_sel0 => [:thr1_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr1_pc_bf_mux, :din1]
  port :thr1_pc_bf_mux_sel1 => [:thr1_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr1_pc_bf_mux, :din2]
  port :thr1_pc_bf_mux_sel2 => [:thr1_pc_bf_mux, :sel2]
  port :thr1_pc_f => [:thr1_pc_bf_mux, :din3]
  port :thr1_pc_bf_mux_sel3 => [:thr1_pc_bf_mux, :sel3]
  port [:thr1_pc_bf_mux, :dout] => :thr1_pc_bf_mux_dout

  instance :thr1_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr1_pc_bf_last_mux_din0 => [:thr1_pc_bf_last_mux, :din0]
  port :thr1_pc_bf_last_mux_sel0 => [:thr1_pc_bf_last_mux, :sel0]
  port :thr1_pc_before_last_bf => [:thr1_pc_bf_last_mux, :din1]
  port :thr1_pc_bf_last_mux_sel1 => [:thr1_pc_bf_last_mux, :sel1]
  port [:thr1_pc_bf_last_mux, :dout] => :thr1_pc_bf_last_mux_dout

  instance :thr2_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr2_trap_rd_pc_bf => [:thr2_pc_bf_mux, :din0]
  port :thr2_pc_bf_mux_sel0 => [:thr2_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr2_pc_bf_mux, :din1]
  port :thr2_pc_bf_mux_sel1 => [:thr2_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr2_pc_bf_mux, :din2]
  port :thr2_pc_bf_mux_sel2 => [:thr2_pc_bf_mux, :sel2]
  port :thr2_pc_f => [:thr2_pc_bf_mux, :din3]
  port :thr2_pc_bf_mux_sel3 => [:thr2_pc_bf_mux, :sel3]
  port [:thr2_pc_bf_mux, :dout] => :thr2_pc_bf_mux_dout

  instance :thr2_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr2_pc_bf_last_mux_din0 => [:thr2_pc_bf_last_mux, :din0]
  port :thr2_pc_bf_last_mux_sel0 => [:thr2_pc_bf_last_mux, :sel0]
  port :thr2_pc_before_last_bf => [:thr2_pc_bf_last_mux, :din1]
  port :thr2_pc_bf_last_mux_sel1 => [:thr2_pc_bf_last_mux, :sel1]
  port [:thr2_pc_bf_last_mux, :dout] => :thr2_pc_bf_last_mux_dout

  instance :thr3_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr3_trap_rd_pc_bf => [:thr3_pc_bf_mux, :din0]
  port :thr3_pc_bf_mux_sel0 => [:thr3_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr3_pc_bf_mux, :din1]
  port :thr3_pc_bf_mux_sel1 => [:thr3_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr3_pc_bf_mux, :din2]
  port :thr3_pc_bf_mux_sel2 => [:thr3_pc_bf_mux, :sel2]
  port :thr3_pc_f => [:thr3_pc_bf_mux, :din3]
  port :thr3_pc_bf_mux_sel3 => [:thr3_pc_bf_mux, :sel3]
  port [:thr3_pc_bf_mux, :dout] => :thr3_pc_bf_mux_dout

  instance :thr3_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr3_pc_bf_last_mux_din0 => [:thr3_pc_bf_last_mux, :din0]
  port :thr3_pc_bf_last_mux_sel0 => [:thr3_pc_bf_last_mux, :sel0]
  port :thr3_pc_before_last_bf => [:thr3_pc_bf_last_mux, :din1]
  port :thr3_pc_bf_last_mux_sel1 => [:thr3_pc_bf_last_mux, :sel1]
  port [:thr3_pc_bf_last_mux, :dout] => :thr3_pc_bf_last_mux_dout

  instance :thr4_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr4_trap_rd_pc_bf => [:thr4_pc_bf_mux, :din0]
  port :thr4_pc_bf_mux_sel0 => [:thr4_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr4_pc_bf_mux, :din1]
  port :thr4_pc_bf_mux_sel1 => [:thr4_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr4_pc_bf_mux, :din2]
  port :thr4_pc_bf_mux_sel2 => [:thr4_pc_bf_mux, :sel2]
  port :thr4_pc_f => [:thr4_pc_bf_mux, :din3]
  port :thr4_pc_bf_mux_sel3 => [:thr4_pc_bf_mux, :sel3]
  port [:thr4_pc_bf_mux, :dout] => :thr4_pc_bf_mux_dout

  instance :thr4_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr4_pc_bf_last_mux_din0 => [:thr4_pc_bf_last_mux, :din0]
  port :thr4_pc_bf_last_mux_sel0 => [:thr4_pc_bf_last_mux, :sel0]
  port :thr4_pc_before_last_bf => [:thr4_pc_bf_last_mux, :din1]
  port :thr4_pc_bf_last_mux_sel1 => [:thr4_pc_bf_last_mux, :sel1]
  port [:thr4_pc_bf_last_mux, :dout] => :thr4_pc_bf_last_mux_dout

  instance :thr5_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr5_trap_rd_pc_bf => [:thr5_pc_bf_mux, :din0]
  port :thr5_pc_bf_mux_sel0 => [:thr5_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr5_pc_bf_mux, :din1]
  port :thr5_pc_bf_mux_sel1 => [:thr5_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr5_pc_bf_mux, :din2]
  port :thr5_pc_bf_mux_sel2 => [:thr5_pc_bf_mux, :sel2]
  port :thr5_pc_f => [:thr5_pc_bf_mux, :din3]
  port :thr5_pc_bf_mux_sel3 => [:thr5_pc_bf_mux, :sel3]
  port [:thr5_pc_bf_mux, :dout] => :thr5_pc_bf_mux_dout

  instance :thr5_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr5_pc_bf_last_mux_din0 => [:thr5_pc_bf_last_mux, :din0]
  port :thr5_pc_bf_last_mux_sel0 => [:thr5_pc_bf_last_mux, :sel0]
  port :thr5_pc_before_last_bf => [:thr5_pc_bf_last_mux, :din1]
  port :thr5_pc_bf_last_mux_sel1 => [:thr5_pc_bf_last_mux, :sel1]
  port [:thr5_pc_bf_last_mux, :dout] => :thr5_pc_bf_last_mux_dout

  instance :thr6_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr6_trap_rd_pc_bf => [:thr6_pc_bf_mux, :din0]
  port :thr6_pc_bf_mux_sel0 => [:thr6_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr6_pc_bf_mux, :din1]
  port :thr6_pc_bf_mux_sel1 => [:thr6_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr6_pc_bf_mux, :din2]
  port :thr6_pc_bf_mux_sel2 => [:thr6_pc_bf_mux, :sel2]
  port :thr6_pc_f => [:thr6_pc_bf_mux, :din3]
  port :thr6_pc_bf_mux_sel3 => [:thr6_pc_bf_mux, :sel3]
  port [:thr6_pc_bf_mux, :dout] => :thr6_pc_bf_mux_dout

  instance :thr6_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr6_pc_bf_last_mux_din0 => [:thr6_pc_bf_last_mux, :din0]
  port :thr6_pc_bf_last_mux_sel0 => [:thr6_pc_bf_last_mux, :sel0]
  port :thr6_pc_before_last_bf => [:thr6_pc_bf_last_mux, :din1]
  port :thr6_pc_bf_last_mux_sel1 => [:thr6_pc_bf_last_mux, :sel1]
  port [:thr6_pc_bf_last_mux, :dout] => :thr6_pc_bf_last_mux_dout

  instance :thr7_pc_bf_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth49
  port :thr7_trap_rd_pc_bf => [:thr7_pc_bf_mux, :din0]
  port :thr7_pc_bf_mux_sel0 => [:thr7_pc_bf_mux, :sel0]
  port :curr_thr_pc_bf => [:thr7_pc_bf_mux, :din1]
  port :thr7_pc_bf_mux_sel1 => [:thr7_pc_bf_mux, :sel1]
  port :by_pass_pc_update_bf => [:thr7_pc_bf_mux, :din2]
  port :thr7_pc_bf_mux_sel2 => [:thr7_pc_bf_mux, :sel2]
  port :thr7_pc_f => [:thr7_pc_bf_mux, :din3]
  port :thr7_pc_bf_mux_sel3 => [:thr7_pc_bf_mux, :sel3]
  port [:thr7_pc_bf_mux, :dout] => :thr7_pc_bf_mux_dout

  instance :thr7_pc_bf_last_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack50cWidth49
  port :thr7_pc_bf_last_mux_din0 => [:thr7_pc_bf_last_mux, :din0]
  port :thr7_pc_bf_last_mux_sel0 => [:thr7_pc_bf_last_mux, :sel0]
  port :thr7_pc_before_last_bf => [:thr7_pc_bf_last_mux, :din1]
  port :thr7_pc_bf_last_mux_sel1 => [:thr7_pc_bf_last_mux, :sel1]
  port [:thr7_pc_bf_last_mux, :dout] => :thr7_pc_bf_last_mux_dout

  instance :thr0_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr0_pc_bf => [:thr0_pc_f_reg, :din]
  port :l2clk => [:thr0_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr0_pc_f_reg, :en]
  port :se => [:thr0_pc_f_reg, :se]
  port :thr0_pc_f_reg_scanin => [:thr0_pc_f_reg, :scan_in]
  port :siclk => [:thr0_pc_f_reg, :siclk]
  port :soclk => [:thr0_pc_f_reg, :soclk]
  port :pce_ov => [:thr0_pc_f_reg, :pce_ov]
  port :stop => [:thr0_pc_f_reg, :stop]
  port [:thr0_pc_f_reg, :dout] => :thr0_pc_f_reg_dout
  port [:thr0_pc_f_reg, :scan_out] => :thr0_pc_f_reg_scanout

  instance :thr1_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr1_pc_bf => [:thr1_pc_f_reg, :din]
  port :l2clk => [:thr1_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr1_pc_f_reg, :en]
  port :se => [:thr1_pc_f_reg, :se]
  port :thr1_pc_f_reg_scanin => [:thr1_pc_f_reg, :scan_in]
  port :siclk => [:thr1_pc_f_reg, :siclk]
  port :soclk => [:thr1_pc_f_reg, :soclk]
  port :pce_ov => [:thr1_pc_f_reg, :pce_ov]
  port :stop => [:thr1_pc_f_reg, :stop]
  port [:thr1_pc_f_reg, :dout] => :thr1_pc_f_reg_dout
  port [:thr1_pc_f_reg, :scan_out] => :thr1_pc_f_reg_scanout

  instance :thr2_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr2_pc_bf => [:thr2_pc_f_reg, :din]
  port :l2clk => [:thr2_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr2_pc_f_reg, :en]
  port :se => [:thr2_pc_f_reg, :se]
  port :thr2_pc_f_reg_scanin => [:thr2_pc_f_reg, :scan_in]
  port :siclk => [:thr2_pc_f_reg, :siclk]
  port :soclk => [:thr2_pc_f_reg, :soclk]
  port :pce_ov => [:thr2_pc_f_reg, :pce_ov]
  port :stop => [:thr2_pc_f_reg, :stop]
  port [:thr2_pc_f_reg, :dout] => :thr2_pc_f_reg_dout
  port [:thr2_pc_f_reg, :scan_out] => :thr2_pc_f_reg_scanout

  instance :thr3_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr3_pc_bf => [:thr3_pc_f_reg, :din]
  port :l2clk => [:thr3_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr3_pc_f_reg, :en]
  port :se => [:thr3_pc_f_reg, :se]
  port :thr3_pc_f_reg_scanin => [:thr3_pc_f_reg, :scan_in]
  port :siclk => [:thr3_pc_f_reg, :siclk]
  port :soclk => [:thr3_pc_f_reg, :soclk]
  port :pce_ov => [:thr3_pc_f_reg, :pce_ov]
  port :stop => [:thr3_pc_f_reg, :stop]
  port [:thr3_pc_f_reg, :dout] => :thr3_pc_f_reg_dout
  port [:thr3_pc_f_reg, :scan_out] => :thr3_pc_f_reg_scanout

  instance :thr4_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr4_pc_bf => [:thr4_pc_f_reg, :din]
  port :l2clk => [:thr4_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr4_pc_f_reg, :en]
  port :se => [:thr4_pc_f_reg, :se]
  port :thr4_pc_f_reg_scanin => [:thr4_pc_f_reg, :scan_in]
  port :siclk => [:thr4_pc_f_reg, :siclk]
  port :soclk => [:thr4_pc_f_reg, :soclk]
  port :pce_ov => [:thr4_pc_f_reg, :pce_ov]
  port :stop => [:thr4_pc_f_reg, :stop]
  port [:thr4_pc_f_reg, :dout] => :thr4_pc_f_reg_dout
  port [:thr4_pc_f_reg, :scan_out] => :thr4_pc_f_reg_scanout

  instance :thr5_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr5_pc_bf => [:thr5_pc_f_reg, :din]
  port :l2clk => [:thr5_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr5_pc_f_reg, :en]
  port :se => [:thr5_pc_f_reg, :se]
  port :thr5_pc_f_reg_scanin => [:thr5_pc_f_reg, :scan_in]
  port :siclk => [:thr5_pc_f_reg, :siclk]
  port :soclk => [:thr5_pc_f_reg, :soclk]
  port :pce_ov => [:thr5_pc_f_reg, :pce_ov]
  port :stop => [:thr5_pc_f_reg, :stop]
  port [:thr5_pc_f_reg, :dout] => :thr5_pc_f_reg_dout
  port [:thr5_pc_f_reg, :scan_out] => :thr5_pc_f_reg_scanout

  instance :thr6_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr6_pc_bf => [:thr6_pc_f_reg, :din]
  port :l2clk => [:thr6_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr6_pc_f_reg, :en]
  port :se => [:thr6_pc_f_reg, :se]
  port :thr6_pc_f_reg_scanin => [:thr6_pc_f_reg, :scan_in]
  port :siclk => [:thr6_pc_f_reg, :siclk]
  port :soclk => [:thr6_pc_f_reg, :soclk]
  port :pce_ov => [:thr6_pc_f_reg, :pce_ov]
  port :stop => [:thr6_pc_f_reg, :stop]
  port [:thr6_pc_f_reg, :dout] => :thr6_pc_f_reg_dout
  port [:thr6_pc_f_reg, :scan_out] => :thr6_pc_f_reg_scanout

  instance :thr7_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_thr7_pc_bf => [:thr7_pc_f_reg, :din]
  port :l2clk => [:thr7_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:thr7_pc_f_reg, :en]
  port :se => [:thr7_pc_f_reg, :se]
  port :thr7_pc_f_reg_scanin => [:thr7_pc_f_reg, :scan_in]
  port :siclk => [:thr7_pc_f_reg, :siclk]
  port :soclk => [:thr7_pc_f_reg, :soclk]
  port :pce_ov => [:thr7_pc_f_reg, :pce_ov]
  port :stop => [:thr7_pc_f_reg, :stop]
  port [:thr7_pc_f_reg, :dout] => :thr7_pc_f_reg_dout
  port [:thr7_pc_f_reg, :scan_out] => :thr7_pc_f_reg_scanout

  instance :thr0_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr0_pc_reg_mux_din0 => [:thr0_pc_reg_mux, :din0]
  port :thr0_pc_f => [:thr0_pc_reg_mux, :din1]
  port :ftp_thr0_sel_br_bf => [:thr0_pc_reg_mux, :sel0]
  port [:thr0_pc_reg_mux, :dout] => :thr0_pc_reg_mux_dout

  instance :thr1_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr1_pc_reg_mux_din0 => [:thr1_pc_reg_mux, :din0]
  port :thr1_pc_f => [:thr1_pc_reg_mux, :din1]
  port :ftp_thr1_sel_br_bf => [:thr1_pc_reg_mux, :sel0]
  port [:thr1_pc_reg_mux, :dout] => :thr1_pc_reg_mux_dout

  instance :thr2_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr2_pc_reg_mux_din0 => [:thr2_pc_reg_mux, :din0]
  port :thr2_pc_f => [:thr2_pc_reg_mux, :din1]
  port :ftp_thr2_sel_br_bf => [:thr2_pc_reg_mux, :sel0]
  port [:thr2_pc_reg_mux, :dout] => :thr2_pc_reg_mux_dout

  instance :thr3_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr3_pc_reg_mux_din0 => [:thr3_pc_reg_mux, :din0]
  port :thr3_pc_f => [:thr3_pc_reg_mux, :din1]
  port :ftp_thr3_sel_br_bf => [:thr3_pc_reg_mux, :sel0]
  port [:thr3_pc_reg_mux, :dout] => :thr3_pc_reg_mux_dout

  instance :thr4_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr4_pc_reg_mux_din0 => [:thr4_pc_reg_mux, :din0]
  port :thr4_pc_f => [:thr4_pc_reg_mux, :din1]
  port :ftp_thr4_sel_br_bf => [:thr4_pc_reg_mux, :sel0]
  port [:thr4_pc_reg_mux, :dout] => :thr4_pc_reg_mux_dout

  instance :thr5_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr5_pc_reg_mux_din0 => [:thr5_pc_reg_mux, :din0]
  port :thr5_pc_f => [:thr5_pc_reg_mux, :din1]
  port :ftp_thr5_sel_br_bf => [:thr5_pc_reg_mux, :sel0]
  port [:thr5_pc_reg_mux, :dout] => :thr5_pc_reg_mux_dout

  instance :thr6_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr6_pc_reg_mux_din0 => [:thr6_pc_reg_mux, :din0]
  port :thr6_pc_f => [:thr6_pc_reg_mux, :din1]
  port :ftp_thr6_sel_br_bf => [:thr6_pc_reg_mux, :sel0]
  port [:thr6_pc_reg_mux, :dout] => :thr6_pc_reg_mux_dout

  instance :thr7_pc_reg_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack50cWidth49
  port :thr7_pc_reg_mux_din0 => [:thr7_pc_reg_mux, :din0]
  port :thr7_pc_f => [:thr7_pc_reg_mux, :din1]
  port :ftp_thr7_sel_br_bf => [:thr7_pc_reg_mux, :sel0]
  port [:thr7_pc_reg_mux, :dout] => :thr7_pc_reg_mux_dout

  instance :new_thr_pc_mux, IfuFtuAgdDpMuxMacroDmux8xMuxAonpePorts8Stack50cWidth49
  port :thr0_pc_muxed_f => [:new_thr_pc_mux, :din0]
  port :new_thr_pc_mux_sel0 => [:new_thr_pc_mux, :sel0]
  port :thr1_pc_muxed_f => [:new_thr_pc_mux, :din1]
  port :new_thr_pc_mux_sel1 => [:new_thr_pc_mux, :sel1]
  port :thr2_pc_muxed_f => [:new_thr_pc_mux, :din2]
  port :new_thr_pc_mux_sel2 => [:new_thr_pc_mux, :sel2]
  port :thr3_pc_muxed_f => [:new_thr_pc_mux, :din3]
  port :new_thr_pc_mux_sel3 => [:new_thr_pc_mux, :sel3]
  port :thr4_pc_muxed_f => [:new_thr_pc_mux, :din4]
  port :new_thr_pc_mux_sel4 => [:new_thr_pc_mux, :sel4]
  port :thr5_pc_muxed_f => [:new_thr_pc_mux, :din5]
  port :new_thr_pc_mux_sel5 => [:new_thr_pc_mux, :sel5]
  port :thr6_pc_muxed_f => [:new_thr_pc_mux, :din6]
  port :new_thr_pc_mux_sel6 => [:new_thr_pc_mux, :sel6]
  port :thr7_pc_muxed_f => [:new_thr_pc_mux, :din7]
  port :new_thr_pc_mux_sel7 => [:new_thr_pc_mux, :sel7]
  port [:new_thr_pc_mux, :dout] => :new_thr_pc_mux_dout

  instance :tst_mux_rep1, IfuFtuAgdDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep1, :din]
  port [:tst_mux_rep1, :dout] => :tcu_muxtest_rep1

  instance :pc_f_am_mux, IfuFtuAgdDpMuxMacroMuxPgnpePorts6Stack50cWidth49
  port :new_thr_pc_bf => [:pc_f_am_mux, :din0]
  port :pc_f_am_mux_sel0 => [:pc_f_am_mux, :sel0]
  port :curr_thr_pc_bf => [:pc_f_am_mux, :din1]
  port :pc_f_am_mux_sel1 => [:pc_f_am_mux, :sel1]
  port :pc_f_am_mux_din2 => [:pc_f_am_mux, :din2]
  port :pc_f_am_mux_sel2 => [:pc_f_am_mux, :sel2]
  port :pc_f_am_mux_din3 => [:pc_f_am_mux, :din3]
  port :pc_f_am_mux_sel3 => [:pc_f_am_mux, :sel3]
  port :pc_f_am_mux_din4 => [:pc_f_am_mux, :din4]
  port :pc_f_am_mux_sel4 => [:pc_f_am_mux, :sel4]
  port :pc_f_am_mux_din5 => [:pc_f_am_mux, :din5]
  port :pc_f_am_mux_sel5 => [:pc_f_am_mux, :sel5]
  port :tcu_muxtest_rep1 => [:pc_f_am_mux, :muxtst]
  port [:pc_f_am_mux, :dout] => :pc_f_am_mux_dout

  instance :pc_bf_to_itb_part1, IfuFtuAgdDpMuxMacroMuxAonpePorts3Stack20rWidth19
  port :pc_bf_to_itb_part1_din0 => [:pc_bf_to_itb_part1, :din0]
  port :pc_bf_to_itb_part1_sel0 => [:pc_bf_to_itb_part1, :sel0]
  port :pc_bf_to_itb_part1_din1 => [:pc_bf_to_itb_part1, :din1]
  port :pc_bf_to_itb_part1_sel1 => [:pc_bf_to_itb_part1, :sel1]
  port :pc_bf_to_itb_part1_din2 => [:pc_bf_to_itb_part1, :din2]
  port :pc_bf_to_itb_part1_sel2 => [:pc_bf_to_itb_part1, :sel2]
  port [:pc_bf_to_itb_part1, :dout] => :pc_bf_to_itb_part1_dout

  instance :pc_bf_to_itb_part2, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack20cWidth16
  port :pc_bf_to_itb_part2_din0 => [:pc_bf_to_itb_part2, :din0]
  port :pc_bf_to_itb_part2_sel0 => [:pc_bf_to_itb_part2, :sel0]
  port :pc_bf_to_itb_part2_din1 => [:pc_bf_to_itb_part2, :din1]
  port :pc_bf_to_itb_part2_sel1 => [:pc_bf_to_itb_part2, :sel1]
  port :pc_bf_to_itb_part2_din2 => [:pc_bf_to_itb_part2, :din2]
  port :pc_bf_to_itb_part2_sel2 => [:pc_bf_to_itb_part2, :sel2]
  port :pc_bf_to_itb_part2_din3 => [:pc_bf_to_itb_part2, :din3]
  port :pc_bf_to_itb_part2_sel3 => [:pc_bf_to_itb_part2, :sel3]
  port [:pc_bf_to_itb_part2, :dout] => :pc_bf_to_itb_part2_dout

  instance :pc_bf_to_itb_bot, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack20cWidth19
  port :pc_bf_to_itb_bot_din0 => [:pc_bf_to_itb_bot, :din0]
  port :pc_bf_to_itb_bot_sel0 => [:pc_bf_to_itb_bot, :sel0]
  port :pc_bf_to_itb_bot_din1 => [:pc_bf_to_itb_bot, :din1]
  port :pc_bf_to_itb_bot_sel1 => [:pc_bf_to_itb_bot, :sel1]
  port [:pc_bf_to_itb_bot, :dout] => :pc_bf_to_itb_bot_dout

  instance :pc_bf_to_itb_top, IfuFtuAgdDpMuxMacroMuxAonpePorts2Stack16cWidth16
  port :pc_bf_to_itb_top_din0 => [:pc_bf_to_itb_top, :din0]
  port :pc_bf_to_itb_top_sel0 => [:pc_bf_to_itb_top, :sel0]
  port :pc_bf_to_itb_top_din1 => [:pc_bf_to_itb_top, :din1]
  port :pc_bf_to_itb_top_sel1 => [:pc_bf_to_itb_top, :sel1]
  port [:pc_bf_to_itb_top, :dout] => :pc_bf_to_itb_top_dout

  instance :pc_tag_buffer, IfuFtuAgdDpBuffMacroDbuff40xRep1Width35
  port :pc_tag => [:pc_tag_buffer, :din]
  port [:pc_tag_buffer, :dout] => :pc_tag_buffer_dout

  instance :pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth49
  port :next_pc_bf => [:pc_f_reg, :din]
  port :l2clk => [:pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:pc_f_reg, :en]
  port :se => [:pc_f_reg, :se]
  port :pc_f_reg_scanin => [:pc_f_reg, :scan_in]
  port :siclk => [:pc_f_reg, :siclk]
  port :soclk => [:pc_f_reg, :soclk]
  port :pce_ov => [:pc_f_reg, :pce_ov]
  port :stop => [:pc_f_reg, :stop]
  port [:pc_f_reg, :dout] => :pc_f_reg_dout
  port [:pc_f_reg, :scan_out] => :pc_f_reg_scanout

  instance :pc_f_incr_b4, IfuFtuAgdDpInvMacroStack2cWidth1
  port :pc_f_incr_b4_din => [:pc_f_incr_b4, :din]
  port [:pc_f_incr_b4, :dout] => :pc_f_incr_b4_dout

  instance :pc_f_incr_b3, IfuFtuAgdDpAndMacroPorts2Stack2cWidth1
  port :pc_f_incr_b3_din0 => [:pc_f_incr_b3, :din0]
  port :pc_f_incr_b3_din1 => [:pc_f_incr_b3, :din1]
  port [:pc_f_incr_b3, :dout] => :pc_f_incr_b3_dout

  instance :pc_f_incr_b2, IfuFtuAgdDpAndMacroPorts2Stack2cWidth1
  port :pc_f_incr_b2_din0 => [:pc_f_incr_b2, :din0]
  port :pc_f_incr_b2_din1 => [:pc_f_incr_b2, :din1]
  port [:pc_f_incr_b2, :dout] => :pc_f_incr_b2_dout

  instance :pc_f_data_32b_inc, IfuFtuAgdDpIncrementMacroDincr8xWidth32
  port :pc_f_data_32b_inc_din => [:pc_f_data_32b_inc, :din]
  port :pc_f_incr => [:pc_f_data_32b_inc, :cin]
  port [:pc_f_data_32b_inc, :dout] => :pc_f_data_32b_inc_dout
  port [:pc_f_data_32b_inc, :cout] => :inc_pc_f_top_data

  instance :pc_f_data_8b_crit_inc, IfuFtuAgdDpIncrementMacroDincr8xWidth8
  port :pc_f_data_8b_crit_inc_din => [:pc_f_data_8b_crit_inc, :din]
  port :pc_f_incr => [:pc_f_data_8b_crit_inc, :cin]
  port [:pc_f_data_8b_crit_inc, :dout] => :pc_f_data_8b_crit_inc_dout
  port [:pc_f_data_8b_crit_inc, :cout] => :inc_crit_cout_unused

  instance :pc_f_plus_4_16b_at_f, IfuFtuAgdDpIncrementMacroDincr8xWidth16
  port :pc_f_plus_4_16b_at_f_din => [:pc_f_plus_4_16b_at_f, :din]
  port :pc_f_plus_4_16b_at_f_cin => [:pc_f_plus_4_16b_at_f, :cin]
  port [:pc_f_plus_4_16b_at_f, :dout] => :pc_f_plus_4_16b_at_f_dout
  port [:pc_f_plus_4_16b_at_f, :cout] => :pc_f_2_unused

  instance :pc_f_b47_l, IfuFtuAgdDpInvMacroStack2cWidth1
  port :pc_f_b47_l_din => [:pc_f_b47_l, :din]
  port [:pc_f_b47_l, :dout] => :pc_f_b47_l_dout

  instance :pc_f_incr_b48, IfuFtuAgdDpAndMacroPorts2Stack2cWidth1
  port :pc_f_ => [:pc_f_incr_b48, :din0]
  port :pc_f_incr_b48_din1 => [:pc_f_incr_b48, :din1]
  port [:pc_f_incr_b48, :dout] => :pc_f_incr_b48_dout

  instance :pc_f_p_plus4_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack16cWidth16
  port :pc_f_p_plus4_mux_din0 => [:pc_f_p_plus4_mux, :din0]
  port :pc_f_p_plus4_mux_din1 => [:pc_f_p_plus4_mux, :din1]
  port :inc_pc_f_top_data => [:pc_f_p_plus4_mux, :sel0]
  port [:pc_f_p_plus4_mux, :dout] => :pc_f_p_plus4_mux_dout

  instance :by_p_data_32b_inc, IfuFtuAgdDpIncrementMacroDincr8xWidth32
  port :by_p_data_32b_inc_din => [:by_p_data_32b_inc, :din]
  port :by_pass_pc_addr_bf_incr_to_buf => [:by_p_data_32b_inc, :cin]
  port [:by_p_data_32b_inc, :dout] => :by_p_data_32b_inc_dout
  port [:by_p_data_32b_inc, :cout] => :inc_by_pass_pc_addr_bf_top_data

  instance :by_p_pc_plus_4_16b_at_bf, IfuFtuAgdDpIncrementMacroDincr8xWidth16
  port :by_p_pc_plus_4_16b_at_bf_din => [:by_p_pc_plus_4_16b_at_bf, :din]
  port :by_p_pc_plus_4_16b_at_bf_cin => [:by_p_pc_plus_4_16b_at_bf, :cin]
  port [:by_p_pc_plus_4_16b_at_bf, :dout] => :by_p_pc_plus_4_16b_at_bf_dout
  port [:by_p_pc_plus_4_16b_at_bf, :cout] => :by_pass_pc_addr_bf_2_unused

  instance :by_pass_pc_f_b47_l, IfuFtuAgdDpInvMacroStack2cWidth1
  port :by_pass_pc_f_b47_l_din => [:by_pass_pc_f_b47_l, :din]
  port [:by_pass_pc_f_b47_l, :dout] => :by_pass_pc_f_b47_l_dout

  instance :by_pass_pc_f_incr_b48, IfuFtuAgdDpAndMacroPorts2Stack2cWidth1
  port :by_pass_pc_addr_bf_ => [:by_pass_pc_f_incr_b48, :din0]
  port :by_pass_pc_f_incr_b48_din1 => [:by_pass_pc_f_incr_b48, :din1]
  port [:by_pass_pc_f_incr_b48, :dout] => :by_pass_pc_f_incr_b48_dout

  instance :by_p_pc_p_plus4_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack16cWidth16
  port :by_p_pc_p_plus4_mux_din0 => [:by_p_pc_p_plus4_mux, :din0]
  port :by_p_pc_p_plus4_mux_din1 => [:by_p_pc_p_plus4_mux, :din1]
  port :inc_by_pass_pc_addr_bf_top_data => [:by_p_pc_p_plus4_mux, :sel0]
  port [:by_p_pc_p_plus4_mux, :dout] => :by_p_pc_p_plus4_mux_dout

  instance :by_pass_inc_pc_reg_buf, IfuFtuAgdDpBuffMacroDbuff32xRep1Stack50cWidth49
  port :by_pass_inc_pc_reg_buf_din => [:by_pass_inc_pc_reg_buf, :din]
  port [:by_pass_inc_pc_reg_buf, :dout] => :by_pass_inc_pc_reg_buf_dout

  instance :mbist_addr_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack12cWidth11
  port :mbist_addr_mux_din0 => [:mbist_addr_mux, :din0]
  port :mbist_addr_mux_din1 => [:mbist_addr_mux, :din1]
  port :ftp_sel_icv_mbist_addr => [:mbist_addr_mux, :sel0]
  port [:mbist_addr_mux, :dout] => :mbist_addr_mux_dout

  instance :tst_mux_rep2, IfuFtuAgdDpBuffMacroDbuff24xWidth1
  port :tcu_muxtest => [:tst_mux_rep2, :din]
  port [:tst_mux_rep2, :dout] => :tcu_muxtest_rep2

  instance :curr_thr_pc_bf_minbuf, IfuFtuAgdDpBuffMacroMinbuff1Width9
  port :curr_thr_pc_bf_minbuf_din => [:curr_thr_pc_bf_minbuf, :din]
  port [:curr_thr_pc_bf_minbuf, :dout] => :curr_thr_pc_bf_minbuf_dout

  instance :icaddr_first_mux, IfuFtuAgdDpMuxMacroMuxPgnpePorts5Stack12cWidth11
  port :icaddr_first_mux_din0 => [:icaddr_first_mux, :din0]
  port :icaddr_first_mux_sel0 => [:icaddr_first_mux, :sel0]
  port :icaddr_first_mux_din1 => [:icaddr_first_mux, :din1]
  port :icaddr_first_mux_sel1 => [:icaddr_first_mux, :sel1]
  port :icaddr_first_mux_din2 => [:icaddr_first_mux, :din2]
  port :icaddr_first_mux_sel2 => [:icaddr_first_mux, :sel2]
  port :icaddr_first_mux_din3 => [:icaddr_first_mux, :din3]
  port :icaddr_first_mux_sel3 => [:icaddr_first_mux, :sel3]
  port :mbist_addr_muxed => [:icaddr_first_mux, :din4]
  port :icaddr_first_mux_sel4 => [:icaddr_first_mux, :sel4]
  port :tcu_muxtest_rep2 => [:icaddr_first_mux, :muxtst]
  port [:icaddr_first_mux, :dout] => :icaddr_first_mux_dout

  instance :tst_mux_rep4, IfuFtuAgdDpBuffMacroDbuff24xWidth1
  port :tcu_muxtest => [:tst_mux_rep4, :din]
  port [:tst_mux_rep4, :dout] => :tcu_muxtest_rep4

  instance :ict_addr_first_mux, IfuFtuAgdDpMuxMacroMuxPgnpePorts5Stack6lWidth6
  port :ict_addr_first_mux_din0 => [:ict_addr_first_mux, :din0]
  port :ict_addr_first_mux_sel0 => [:ict_addr_first_mux, :sel0]
  port :curr_thr_pc_crit_bf => [:ict_addr_first_mux, :din1]
  port :ict_addr_first_mux_sel1 => [:ict_addr_first_mux, :sel1]
  port :ict_addr_first_mux_din2 => [:ict_addr_first_mux, :din2]
  port :ict_addr_first_mux_sel2 => [:ict_addr_first_mux, :sel2]
  port :ict_addr_first_mux_din3 => [:ict_addr_first_mux, :din3]
  port :ict_addr_first_mux_sel3 => [:ict_addr_first_mux, :sel3]
  port :agd_mbist_addr_bf => [:ict_addr_first_mux, :din4]
  port :ict_addr_first_mux_sel4 => [:ict_addr_first_mux, :sel4]
  port :tcu_muxtest_rep4 => [:ict_addr_first_mux, :muxtst]
  port [:ict_addr_first_mux, :dout] => :ict_addr_first_mux_dout

  instance :mbist_in_reg, IfuFtuAgdDpMsffMacroStack50cWidth36
  port :mbist_in_reg_din => [:mbist_in_reg, :din]
  port :l2clk => [:mbist_in_reg, :clk]
  port :mbist_in_reg_en => [:mbist_in_reg, :en]
  port :se => [:mbist_in_reg, :se]
  port :mbist_in_reg_scanin => [:mbist_in_reg, :scan_in]
  port :siclk => [:mbist_in_reg, :siclk]
  port :soclk => [:mbist_in_reg, :soclk]
  port :pce_ov => [:mbist_in_reg, :pce_ov]
  port :stop => [:mbist_in_reg, :stop]
  port [:mbist_in_reg, :dout] => :mbist_in_reg_dout
  port [:mbist_in_reg, :scan_out] => :mbist_in_reg_scanout

  instance :icv_indx_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack12cWidth5
  port :icv_indx_mux_din0 => [:icv_indx_mux, :din0]
  port :icv_indx_mux_sel0 => [:icv_indx_mux, :sel0]
  port :inv_addr_bf => [:icv_indx_mux, :din1]
  port :icv_indx_mux_sel1 => [:icv_indx_mux, :sel1]
  port :icv_indx_mux_din2 => [:icv_indx_mux, :din2]
  port :icv_indx_mux_sel2 => [:icv_indx_mux, :sel2]
  port :icv_indx_mux_din3 => [:icv_indx_mux, :din3]
  port :icv_indx_mux_sel3 => [:icv_indx_mux, :sel3]
  port [:icv_indx_mux, :dout] => :icv_indx_mux_dout

  instance :pc_c_mux, IfuFtuAgdDpMuxMacroMuxAonpePorts4Stack50cWidth47
  port :pc_c_mux_din0 => [:pc_c_mux, :din0]
  port :pc_c_mux_sel0 => [:pc_c_mux, :sel0]
  port :by_pass_pc_addr_bf => [:pc_c_mux, :din1]
  port :pc_c_mux_sel1 => [:pc_c_mux, :sel1]
  port :by_pass_pc_addr_f => [:pc_c_mux, :din2]
  port :pc_c_mux_sel2 => [:pc_c_mux, :sel2]
  port :by_pass_pc_addr_c => [:pc_c_mux, :din3]
  port :pc_c_mux_sel3 => [:pc_c_mux, :sel3]
  port [:pc_c_mux, :dout] => :pc_c_mux_dout

  instance :pc_c_mux_buf, IfuFtuAgdDpBuffMacroStack50cWidth47
  port :pc_c_to_buf => [:pc_c_mux_buf, :din]
  port [:pc_c_mux_buf, :dout] => :pc_c_mux_buf_dout

  instance :pc_wo_by_pass_c_reg, IfuFtuAgdDpMsffMacroMinbuff1Stack50cWidth49
  port :pc_wo_by_pass_c_reg_din => [:pc_wo_by_pass_c_reg, :din]
  port :l2clk => [:pc_wo_by_pass_c_reg, :clk]
  port :ftp_any_thr_clken => [:pc_wo_by_pass_c_reg, :en]
  port :se => [:pc_wo_by_pass_c_reg, :se]
  port :pc_wo_by_pass_c_reg_scanin => [:pc_wo_by_pass_c_reg, :scan_in]
  port :siclk => [:pc_wo_by_pass_c_reg, :siclk]
  port :soclk => [:pc_wo_by_pass_c_reg, :soclk]
  port :pce_ov => [:pc_wo_by_pass_c_reg, :pce_ov]
  port :stop => [:pc_wo_by_pass_c_reg, :stop]
  port [:pc_wo_by_pass_c_reg, :dout] => :pc_wo_by_pass_c_reg_dout
  port [:pc_wo_by_pass_c_reg, :scan_out] => :pc_wo_by_pass_c_reg_scanout

  instance :by_pass_sel_reg, IfuFtuAgdDpMsffMacroStack8cWidth8
  port :by_pass_sel_reg_din => [:by_pass_sel_reg, :din]
  port :l2clk => [:by_pass_sel_reg, :clk]
  port :ftp_any_thr_clken => [:by_pass_sel_reg, :en]
  port :se => [:by_pass_sel_reg, :se]
  port :by_pass_sel_reg_scanin => [:by_pass_sel_reg, :scan_in]
  port :siclk => [:by_pass_sel_reg, :siclk]
  port :soclk => [:by_pass_sel_reg, :soclk]
  port :pce_ov => [:by_pass_sel_reg, :pce_ov]
  port :stop => [:by_pass_sel_reg, :stop]
  port [:by_pass_sel_reg, :dout] => :by_pass_sel_reg_dout
  port [:by_pass_sel_reg, :scan_out] => :by_pass_sel_reg_scanout

  instance :by_pass_pc_mux, IfuFtuAgdDpMuxMacroDmux8xMuxAonpePorts8Stack52cWidth51
  port :by_pass_pc_mux_din0 => [:by_pass_pc_mux, :din0]
  port :by_pass_pc_mux_sel0 => [:by_pass_pc_mux, :sel0]
  port :by_pass_pc_mux_din1 => [:by_pass_pc_mux, :din1]
  port :by_pass_pc_mux_sel1 => [:by_pass_pc_mux, :sel1]
  port :by_pass_pc_mux_din2 => [:by_pass_pc_mux, :din2]
  port :by_pass_pc_mux_sel2 => [:by_pass_pc_mux, :sel2]
  port :by_pass_pc_mux_din3 => [:by_pass_pc_mux, :din3]
  port :by_pass_pc_mux_sel3 => [:by_pass_pc_mux, :sel3]
  port :by_pass_pc_mux_din4 => [:by_pass_pc_mux, :din4]
  port :by_pass_pc_mux_sel4 => [:by_pass_pc_mux, :sel4]
  port :by_pass_pc_mux_din5 => [:by_pass_pc_mux, :din5]
  port :by_pass_pc_mux_sel5 => [:by_pass_pc_mux, :sel5]
  port :by_pass_pc_mux_din6 => [:by_pass_pc_mux, :din6]
  port :by_pass_pc_mux_sel6 => [:by_pass_pc_mux, :sel6]
  port :by_pass_pc_mux_din7 => [:by_pass_pc_mux, :din7]
  port :by_pass_pc_mux_sel7 => [:by_pass_pc_mux, :sel7]
  port [:by_pass_pc_mux, :dout] => :by_pass_pc_mux_dout

  instance :by_pass_pc_mux_buf, IfuFtuAgdDpBuffMacroStack52cWidth50
  port :by_pass_pc_mux_buf_din => [:by_pass_pc_mux_buf, :din]
  port [:by_pass_pc_mux_buf, :dout] => :by_pass_pc_mux_buf_dout

  instance :by_pass_pc_f_reg, IfuFtuAgdDpMsffMacroStack50cWidth47
  port :by_pass_pc_addr_bf => [:by_pass_pc_f_reg, :din]
  port :l2clk => [:by_pass_pc_f_reg, :clk]
  port :ftp_any_thr_clken => [:by_pass_pc_f_reg, :en]
  port :se => [:by_pass_pc_f_reg, :se]
  port :by_pass_pc_f_reg_scanin => [:by_pass_pc_f_reg, :scan_in]
  port :siclk => [:by_pass_pc_f_reg, :siclk]
  port :soclk => [:by_pass_pc_f_reg, :soclk]
  port :pce_ov => [:by_pass_pc_f_reg, :pce_ov]
  port :stop => [:by_pass_pc_f_reg, :stop]
  port [:by_pass_pc_f_reg, :dout] => :by_pass_pc_f_reg_dout
  port [:by_pass_pc_f_reg, :scan_out] => :by_pass_pc_f_reg_scanout

  instance :by_pass_pc_c_reg, IfuFtuAgdDpMsffMacroStack50cWidth47
  port :by_pass_pc_addr_f => [:by_pass_pc_c_reg, :din]
  port :l2clk => [:by_pass_pc_c_reg, :clk]
  port :ftp_any_thr_clken => [:by_pass_pc_c_reg, :en]
  port :se => [:by_pass_pc_c_reg, :se]
  port :by_pass_pc_c_reg_scanin => [:by_pass_pc_c_reg, :scan_in]
  port :siclk => [:by_pass_pc_c_reg, :siclk]
  port :soclk => [:by_pass_pc_c_reg, :soclk]
  port :pce_ov => [:by_pass_pc_c_reg, :pce_ov]
  port :stop => [:by_pass_pc_c_reg, :stop]
  port [:by_pass_pc_c_reg, :dout] => :by_pass_pc_c_reg_dout
  port [:by_pass_pc_c_reg, :scan_out] => :by_pass_pc_c_reg_scanout

  instance :phys_addr_bf_reg, IfuFtuAgdDpMsffMacroStack50cWidth35
  port :cmu_fill_paddr => [:phys_addr_bf_reg, :din]
  port :l2clk => [:phys_addr_bf_reg, :clk]
  port :phys_addr_bf_reg_en => [:phys_addr_bf_reg, :en]
  port :se => [:phys_addr_bf_reg, :se]
  port :phys_addr_bf_reg_scanin => [:phys_addr_bf_reg, :scan_in]
  port :siclk => [:phys_addr_bf_reg, :siclk]
  port :soclk => [:phys_addr_bf_reg, :soclk]
  port :pce_ov => [:phys_addr_bf_reg, :pce_ov]
  port :stop => [:phys_addr_bf_reg, :stop]
  port [:phys_addr_bf_reg, :dout] => :phys_addr_bf_reg_dout
  port [:phys_addr_bf_reg, :scan_out] => :phys_addr_bf_reg_scanout

  instance :tag_parity_0_gen, IfuFtuAgdDpPrtyMacroWidth8
  port :tag_parity_0_gen_din => [:tag_parity_0_gen, :din]
  port [:tag_parity_0_gen, :dout] => :tag_parity_0_gen_dout

  instance :tag_parity_1_gen, IfuFtuAgdDpPrtyMacroWidth8
  port :tag_parity_1_gen_din => [:tag_parity_1_gen, :din]
  port [:tag_parity_1_gen, :dout] => :tag_parity_1_gen_dout

  instance :tag_parity_2_gen, IfuFtuAgdDpPrtyMacroWidth8
  port :tag_parity_2_gen_din => [:tag_parity_2_gen, :din]
  port [:tag_parity_2_gen, :dout] => :tag_parity_2_gen_dout

  instance :tag_parity_3_gen, IfuFtuAgdDpPrtyMacroWidth8
  port :tag_parity_3_gen_din => [:tag_parity_3_gen, :din]
  port [:tag_parity_3_gen, :dout] => :tag_parity_3_gen_dout

  instance :tag_parity_gen, IfuFtuAgdDpPrtyMacroWidth4
  port :tag_parity => [:tag_parity_gen, :din]
  port [:tag_parity_gen, :dout] => :ic_tag_parity

  instance :inv_addr_bf_reg, IfuFtuAgdDpMsffMacroStack12cWidth6
  port :inv_addr_bf_reg_din => [:inv_addr_bf_reg, :din]
  port :l2clk => [:inv_addr_bf_reg, :clk]
  port :inv_addr_bf_reg_en => [:inv_addr_bf_reg, :en]
  port :se => [:inv_addr_bf_reg, :se]
  port :inv_addr_bf_reg_scanin => [:inv_addr_bf_reg, :scan_in]
  port :siclk => [:inv_addr_bf_reg, :siclk]
  port :soclk => [:inv_addr_bf_reg, :soclk]
  port :pce_ov => [:inv_addr_bf_reg, :pce_ov]
  port :stop => [:inv_addr_bf_reg, :stop]
  port [:inv_addr_bf_reg, :dout] => :inv_addr_bf_reg_dout
  port [:inv_addr_bf_reg, :scan_out] => :inv_addr_bf_reg_scanout

  instance :icv_valid_f_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack8rWidth8
  port :icv_valid_f_mux_din0 => [:icv_valid_f_mux, :din0]
  port :icv_valid_f_mux_din1 => [:icv_valid_f_mux, :din1]
  port :agd_ic_index_f => [:icv_valid_f_mux, :sel0]
  port [:icv_valid_f_mux, :dout] => :icv_valid_f_mux_dout

  instance :icv_valid_f_below_icv_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack8rWidth8
  port :icv_valid_f_below_icv_mux_din0 => [:icv_valid_f_below_icv_mux, :din0]
  port :icv_valid_f_below_icv_mux_din1 => [:icv_valid_f_below_icv_mux, :din1]
  port :agd_ic_index_f => [:icv_valid_f_below_icv_mux, :sel0]
  port [:icv_valid_f_below_icv_mux, :dout] => :icv_valid_f_below_icv_mux_dout

  instance :icv_valid_f_2_mux, IfuFtuAgdDpMuxMacroMuxPgpePorts2Stack8rWidth8
  port :icv_valid_f_2_mux_din0 => [:icv_valid_f_2_mux, :din0]
  port :icv_valid_f_2_mux_din1 => [:icv_valid_f_2_mux, :din1]
  port :agd_ic_index_f => [:icv_valid_f_2_mux, :sel0]
  port [:icv_valid_f_2_mux, :dout] => :icv_valid_f_2_mux_dout

  instance :tst_mux_rep3, IfuFtuAgdDpBuffMacroDbuff32xWidth1
  port :tcu_muxtest => [:tst_mux_rep3, :din]
  port [:tst_mux_rep3, :dout] => :tcu_muxtest_rep3

  instance :tag_data_mux_29_nand0, IfuFtuAgdDpNandMacroWidth1
  port :ic_tag_parity => [:tag_data_mux_29_nand0, :din0]
  port :tag_data_mux_29_nand0_din1 => [:tag_data_mux_29_nand0, :din1]
  port [:tag_data_mux_29_nand0, :dout] => :tag_data_29_nand_0

  instance :tag_data_mux_29_nand1, IfuFtuAgdDpNandMacroWidth1
  port :tag_data_mux_29_nand1_din0 => [:tag_data_mux_29_nand1, :din0]
  port :tag_data_mux_29_nand1_din1 => [:tag_data_mux_29_nand1, :din1]
  port [:tag_data_mux_29_nand1, :dout] => :tag_data_29_nand_1

  instance :tag_data_mux_29_nand2, IfuFtuAgdDpNandMacroWidth1
  port :tag_data_mux_29_nand2_din0 => [:tag_data_mux_29_nand2, :din0]
  port :tag_data_mux_29_nand2_din1 => [:tag_data_mux_29_nand2, :din1]
  port [:tag_data_mux_29_nand2, :dout] => :tag_data_29_nand_2

  instance :tag_data_mux_29_nand3, IfuFtuAgdDpNandMacroPorts3Width1
  port :tag_data_29_nand_0 => [:tag_data_mux_29_nand3, :din0]
  port :tag_data_29_nand_1 => [:tag_data_mux_29_nand3, :din1]
  port :tag_data_29_nand_2 => [:tag_data_mux_29_nand3, :din2]
  port [:tag_data_mux_29_nand3, :dout] => :tag_data_29

  instance :tag_data_mux, IfuFtuAgdDpMuxMacroMuxPgnpePorts3Stack50cWidth33
  port :tag_data_mux_din0 => [:tag_data_mux, :din0]
  port :tag_data_mux_sel0 => [:tag_data_mux, :sel0]
  port :asi_wr_data => [:tag_data_mux, :din1]
  port :tag_data_mux_sel1 => [:tag_data_mux, :sel1]
  port :tag_data_mux_din2 => [:tag_data_mux, :din2]
  port :tag_data_mux_sel2 => [:tag_data_mux, :sel2]
  port :tcu_muxtest_rep3 => [:tag_data_mux, :muxtst]
  port [:tag_data_mux, :dout] => :tag_data_mux_dout

  instance :valid_c_reg_a, IfuFtuAgdDpMsffMacroMinbuff1Stack16cWidth16
  port :valid_c_reg_a_din => [:valid_c_reg_a, :din]
  port :l2clk => [:valid_c_reg_a, :clk]
  port :ftp_any_thr_clken => [:valid_c_reg_a, :en]
  port :se => [:valid_c_reg_a, :se]
  port :valid_c_reg_a_scanin => [:valid_c_reg_a, :scan_in]
  port :siclk => [:valid_c_reg_a, :siclk]
  port :soclk => [:valid_c_reg_a, :soclk]
  port :pce_ov => [:valid_c_reg_a, :pce_ov]
  port :stop => [:valid_c_reg_a, :stop]
  port [:valid_c_reg_a, :dout] => :valid_c_reg_a_dout
  port [:valid_c_reg_a, :scan_out] => :valid_c_reg_a_scanout

  instance :valid_c_reg_b, IfuFtuAgdDpMsffMacroMinbuff1Stack16cWidth16
  port :valid_c_reg_b_din => [:valid_c_reg_b, :din]
  port :l2clk => [:valid_c_reg_b, :clk]
  port :ftp_any_thr_clken => [:valid_c_reg_b, :en]
  port :se => [:valid_c_reg_b, :se]
  port :valid_c_reg_b_scanin => [:valid_c_reg_b, :scan_in]
  port :siclk => [:valid_c_reg_b, :siclk]
  port :soclk => [:valid_c_reg_b, :soclk]
  port :pce_ov => [:valid_c_reg_b, :pce_ov]
  port :stop => [:valid_c_reg_b, :stop]
  port [:valid_c_reg_b, :dout] => :valid_c_reg_b_dout
  port [:valid_c_reg_b, :scan_out] => :valid_c_reg_b_scanout

  instance :mbi_icv_fail_cmp, IfuFtuAgdDpCmpMacroDcmp8xWidth32
  port :icv_valid_c => [:mbi_icv_fail_cmp, :din0]
  port :mbi_icv_fail_cmp_din1 => [:mbi_icv_fail_cmp, :din1]
  port [:mbi_icv_fail_cmp, :dout] => :agd_icv_fail_l

  instance :icv_fail_inv_macro, IfuFtuAgdDpInvMacroWidth1
  port :agd_icv_fail_l => [:icv_fail_inv_macro, :din]
  port [:icv_fail_inv_macro, :dout] => :agd_icv_fail

  instance :icv_fail_and_qual, IfuFtuAgdDpAndMacroWidth1
  port :agd_icv_fail => [:icv_fail_and_qual, :din0]
  port :mbi_icv_read_en_c => [:icv_fail_and_qual, :din1]
  port [:icv_fail_and_qual, :dout] => :ftu_mbi_icv_fail

  behavior do
    stop <= lit(0, width: 1)
    agd_address0_m <= address0_m_rep0[4..2]
    agd_address1_m <= address1_m_rep0[4..2]
    agd_thr0_pc_4_2_f <= thr0_pc_f[4..2]
    agd_thr1_pc_4_2_f <= thr1_pc_f[4..2]
    agd_thr2_pc_4_2_f <= thr2_pc_f[4..2]
    agd_thr3_pc_4_2_f <= thr3_pc_f[4..2]
    agd_thr4_pc_4_2_f <= thr4_pc_f[4..2]
    agd_thr5_pc_4_2_f <= thr5_pc_f[4..2]
    agd_thr6_pc_4_2_f <= thr6_pc_f[4..2]
    agd_thr7_pc_4_2_f <= thr7_pc_f[4..2]
    curr_thr_pc_bf <= cat(inc_pc_bf, lit(0, width: 2))
    curr_thr_pc_crit_bf <= inc_pc_crit_bf
    ifu_agd_pc_bf <= cat(pc_tag_buf, next_pc_bf[12..0])
    ifu_agd_pc_f <= pc_f[47..2]
    pc_f_unused <= pc_f[1..0]
    agd_direct_map_rep_way <= pc_f[13..11]
    pc_f_incr <= pc_f[4]
    ftu_paddr <= pc_wo_by_pass_c[12..0]
    agd_va_hole_excp_f <= pc_f[48]
    agd_itlb_valid_dupl_f <= itlb_valid_dupl_f
    agd_ict_wrtag_bf <= cat(tag_data_29, agd_asi_bist_wrdata[28..0])
    br_address0_m_reg0_scanin <= scan_in
    br_address0_m_reg1_scanin <= br_address0_m_reg0_scanout
    br_address1_m_reg0_scanin <= br_address0_m_reg1_scanout
    br_address1_m_reg1_scanin <= br_address1_m_reg0_scanout
    thr0_pc_f_reg_scanin <= br_address1_m_reg1_scanout
    thr1_pc_f_reg_scanin <= thr0_pc_f_reg_scanout
    thr2_pc_f_reg_scanin <= thr1_pc_f_reg_scanout
    thr3_pc_f_reg_scanin <= thr2_pc_f_reg_scanout
    thr4_pc_f_reg_scanin <= thr3_pc_f_reg_scanout
    thr5_pc_f_reg_scanin <= thr4_pc_f_reg_scanout
    thr6_pc_f_reg_scanin <= thr5_pc_f_reg_scanout
    thr7_pc_f_reg_scanin <= thr6_pc_f_reg_scanout
    pc_f_reg_scanin <= thr7_pc_f_reg_scanout
    mbist_in_reg_scanin <= pc_f_reg_scanout
    pc_wo_by_pass_c_reg_scanin <= mbist_in_reg_scanout
    by_pass_sel_reg_scanin <= pc_wo_by_pass_c_reg_scanout
    by_pass_pc_f_reg_scanin <= by_pass_sel_reg_scanout
    by_pass_pc_c_reg_scanin <= by_pass_pc_f_reg_scanout
    phys_addr_bf_reg_scanin <= by_pass_pc_c_reg_scanout
    inv_addr_bf_reg_scanin <= phys_addr_bf_reg_scanout
    valid_c_reg_a_scanin <= inv_addr_bf_reg_scanout
    valid_c_reg_b_scanin <= valid_c_reg_a_scanout
    scan_out <= valid_c_reg_b_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    br_address0_m_reg0_din <= exu_address0_e[47..24]
    br_address0_m_reg0_en <= lit(1, width: 1)
    br_address0_m_reg1_din <= exu_address0_e[23..0]
    br_address0_m_reg1_en <= lit(1, width: 1)
    address0_m_rep0 <= br_address0_m_rep0_dout
    br_address1_m_reg0_din <= exu_address1_e[47..24]
    br_address1_m_reg0_en <= lit(1, width: 1)
    br_address1_m_reg1_din <= exu_address1_e[23..0]
    br_address1_m_reg1_en <= lit(1, width: 1)
    address1_m_rep0 <= br_address1_m_rep0_dout
    thr0_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_0, lit(0, width: 2))
    thr0_trp_rd_pc_mux_sel0 <= ftp_thr0_trprdpc_sel_bf[0]
    thr0_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr0_trp_rd_pc_mux_sel1 <= ftp_thr0_trprdpc_sel_bf[1]
    thr0_trp_rd_pc_mux_sel2 <= ftp_thr0_trprdpc_sel_bf[2]
    thr0_trap_rd_pc_bf <= thr0_trp_rd_pc_mux_dout
    thr1_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_0, lit(0, width: 2))
    thr1_trp_rd_pc_mux_sel0 <= ftp_thr1_trprdpc_sel_bf[0]
    thr1_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr1_trp_rd_pc_mux_sel1 <= ftp_thr1_trprdpc_sel_bf[1]
    thr1_trp_rd_pc_mux_sel2 <= ftp_thr1_trprdpc_sel_bf[2]
    thr1_trap_rd_pc_bf <= thr1_trp_rd_pc_mux_dout
    thr2_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_0, lit(0, width: 2))
    thr2_trp_rd_pc_mux_sel0 <= ftp_thr2_trprdpc_sel_bf[0]
    thr2_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr2_trp_rd_pc_mux_sel1 <= ftp_thr2_trprdpc_sel_bf[1]
    thr2_trp_rd_pc_mux_sel2 <= ftp_thr2_trprdpc_sel_bf[2]
    thr2_trap_rd_pc_bf <= thr2_trp_rd_pc_mux_dout
    thr3_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_0, lit(0, width: 2))
    thr3_trp_rd_pc_mux_sel0 <= ftp_thr3_trprdpc_sel_bf[0]
    thr3_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr3_trp_rd_pc_mux_sel1 <= ftp_thr3_trprdpc_sel_bf[1]
    thr3_trp_rd_pc_mux_sel2 <= ftp_thr3_trprdpc_sel_bf[2]
    thr3_trap_rd_pc_bf <= thr3_trp_rd_pc_mux_dout
    thr4_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_1, lit(0, width: 2))
    thr4_trp_rd_pc_mux_sel0 <= ftp_thr4_trprdpc_sel_bf[0]
    thr4_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr4_trp_rd_pc_mux_sel1 <= ftp_thr4_trprdpc_sel_bf[1]
    thr4_trp_rd_pc_mux_sel2 <= ftp_thr4_trprdpc_sel_bf[2]
    thr4_trap_rd_pc_bf <= thr4_trp_rd_pc_mux_dout
    thr5_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_1, lit(0, width: 2))
    thr5_trp_rd_pc_mux_sel0 <= ftp_thr5_trprdpc_sel_bf[0]
    thr5_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr5_trp_rd_pc_mux_sel1 <= ftp_thr5_trprdpc_sel_bf[1]
    thr5_trp_rd_pc_mux_sel2 <= ftp_thr5_trprdpc_sel_bf[2]
    thr5_trap_rd_pc_bf <= thr5_trp_rd_pc_mux_dout
    thr6_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_1, lit(0, width: 2))
    thr6_trp_rd_pc_mux_sel0 <= ftp_thr6_trprdpc_sel_bf[0]
    thr6_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr6_trp_rd_pc_mux_sel1 <= ftp_thr6_trprdpc_sel_bf[1]
    thr6_trp_rd_pc_mux_sel2 <= ftp_thr6_trprdpc_sel_bf[2]
    thr6_trap_rd_pc_bf <= thr6_trp_rd_pc_mux_dout
    thr7_trp_rd_pc_mux_din0 <= cat(lit(0, width: 1), tlu_trap_pc_1, lit(0, width: 2))
    thr7_trp_rd_pc_mux_sel0 <= ftp_thr7_trprdpc_sel_bf[0]
    thr7_trp_rd_pc_mux_din1 <= cat(lit(0, width: 1), tlu_npc_w, lit(0, width: 2))
    thr7_trp_rd_pc_mux_sel1 <= ftp_thr7_trprdpc_sel_bf[1]
    thr7_trp_rd_pc_mux_sel2 <= ftp_thr7_trprdpc_sel_bf[2]
    thr7_trap_rd_pc_bf <= thr7_trp_rd_pc_mux_dout
    thr0_pc_bf_mux_sel0 <= agc_thr0_pcf_sel_bf[0]
    thr0_pc_bf_mux_sel1 <= agc_thr0_pcf_sel_bf[1]
    thr0_pc_bf_mux_sel2 <= agc_thr0_pcf_sel_bf[2]
    thr0_pc_bf_mux_sel3 <= agc_thr0_pcf_sel_bf[3]
    thr0_pc_before_last_bf <= thr0_pc_bf_mux_dout
    thr0_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr0_pc_bf_last_mux_sel0 <= agc_thr0_pcf_sel_last_bf[0]
    thr0_pc_bf_last_mux_sel1 <= agc_thr0_pcf_sel_last_bf[1]
    next_thr0_pc_bf <= thr0_pc_bf_last_mux_dout
    thr1_pc_bf_mux_sel0 <= agc_thr1_pcf_sel_bf[0]
    thr1_pc_bf_mux_sel1 <= agc_thr1_pcf_sel_bf[1]
    thr1_pc_bf_mux_sel2 <= agc_thr1_pcf_sel_bf[2]
    thr1_pc_bf_mux_sel3 <= agc_thr1_pcf_sel_bf[3]
    thr1_pc_before_last_bf <= thr1_pc_bf_mux_dout
    thr1_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr1_pc_bf_last_mux_sel0 <= agc_thr1_pcf_sel_last_bf[0]
    thr1_pc_bf_last_mux_sel1 <= agc_thr1_pcf_sel_last_bf[1]
    next_thr1_pc_bf <= thr1_pc_bf_last_mux_dout
    thr2_pc_bf_mux_sel0 <= agc_thr2_pcf_sel_bf[0]
    thr2_pc_bf_mux_sel1 <= agc_thr2_pcf_sel_bf[1]
    thr2_pc_bf_mux_sel2 <= agc_thr2_pcf_sel_bf[2]
    thr2_pc_bf_mux_sel3 <= agc_thr2_pcf_sel_bf[3]
    thr2_pc_before_last_bf <= thr2_pc_bf_mux_dout
    thr2_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr2_pc_bf_last_mux_sel0 <= agc_thr2_pcf_sel_last_bf[0]
    thr2_pc_bf_last_mux_sel1 <= agc_thr2_pcf_sel_last_bf[1]
    next_thr2_pc_bf <= thr2_pc_bf_last_mux_dout
    thr3_pc_bf_mux_sel0 <= agc_thr3_pcf_sel_bf[0]
    thr3_pc_bf_mux_sel1 <= agc_thr3_pcf_sel_bf[1]
    thr3_pc_bf_mux_sel2 <= agc_thr3_pcf_sel_bf[2]
    thr3_pc_bf_mux_sel3 <= agc_thr3_pcf_sel_bf[3]
    thr3_pc_before_last_bf <= thr3_pc_bf_mux_dout
    thr3_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr3_pc_bf_last_mux_sel0 <= agc_thr3_pcf_sel_last_bf[0]
    thr3_pc_bf_last_mux_sel1 <= agc_thr3_pcf_sel_last_bf[1]
    next_thr3_pc_bf <= thr3_pc_bf_last_mux_dout
    thr4_pc_bf_mux_sel0 <= agc_thr4_pcf_sel_bf[0]
    thr4_pc_bf_mux_sel1 <= agc_thr4_pcf_sel_bf[1]
    thr4_pc_bf_mux_sel2 <= agc_thr4_pcf_sel_bf[2]
    thr4_pc_bf_mux_sel3 <= agc_thr4_pcf_sel_bf[3]
    thr4_pc_before_last_bf <= thr4_pc_bf_mux_dout
    thr4_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr4_pc_bf_last_mux_sel0 <= agc_thr4_pcf_sel_last_bf[0]
    thr4_pc_bf_last_mux_sel1 <= agc_thr4_pcf_sel_last_bf[1]
    next_thr4_pc_bf <= thr4_pc_bf_last_mux_dout
    thr5_pc_bf_mux_sel0 <= agc_thr5_pcf_sel_bf[0]
    thr5_pc_bf_mux_sel1 <= agc_thr5_pcf_sel_bf[1]
    thr5_pc_bf_mux_sel2 <= agc_thr5_pcf_sel_bf[2]
    thr5_pc_bf_mux_sel3 <= agc_thr5_pcf_sel_bf[3]
    thr5_pc_before_last_bf <= thr5_pc_bf_mux_dout
    thr5_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr5_pc_bf_last_mux_sel0 <= agc_thr5_pcf_sel_last_bf[0]
    thr5_pc_bf_last_mux_sel1 <= agc_thr5_pcf_sel_last_bf[1]
    next_thr5_pc_bf <= thr5_pc_bf_last_mux_dout
    thr6_pc_bf_mux_sel0 <= agc_thr6_pcf_sel_bf[0]
    thr6_pc_bf_mux_sel1 <= agc_thr6_pcf_sel_bf[1]
    thr6_pc_bf_mux_sel2 <= agc_thr6_pcf_sel_bf[2]
    thr6_pc_bf_mux_sel3 <= agc_thr6_pcf_sel_bf[3]
    thr6_pc_before_last_bf <= thr6_pc_bf_mux_dout
    thr6_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr6_pc_bf_last_mux_sel0 <= agc_thr6_pcf_sel_last_bf[0]
    thr6_pc_bf_last_mux_sel1 <= agc_thr6_pcf_sel_last_bf[1]
    next_thr6_pc_bf <= thr6_pc_bf_last_mux_dout
    thr7_pc_bf_mux_sel0 <= agc_thr7_pcf_sel_bf[0]
    thr7_pc_bf_mux_sel1 <= agc_thr7_pcf_sel_bf[1]
    thr7_pc_bf_mux_sel2 <= agc_thr7_pcf_sel_bf[2]
    thr7_pc_bf_mux_sel3 <= agc_thr7_pcf_sel_bf[3]
    thr7_pc_before_last_bf <= thr7_pc_bf_mux_dout
    thr7_pc_bf_last_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr7_pc_bf_last_mux_sel0 <= agc_thr7_pcf_sel_last_bf[0]
    thr7_pc_bf_last_mux_sel1 <= agc_thr7_pcf_sel_last_bf[1]
    next_thr7_pc_bf <= thr7_pc_bf_last_mux_dout
    thr0_pc_f <= thr0_pc_f_reg_dout
    thr1_pc_f <= thr1_pc_f_reg_dout
    thr2_pc_f <= thr2_pc_f_reg_dout
    thr3_pc_f <= thr3_pc_f_reg_dout
    thr4_pc_f <= thr4_pc_f_reg_dout
    thr5_pc_f <= thr5_pc_f_reg_dout
    thr6_pc_f <= thr6_pc_f_reg_dout
    thr7_pc_f <= thr7_pc_f_reg_dout
    thr0_pc_reg_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr0_pc_muxed_f <= thr0_pc_reg_mux_dout
    thr1_pc_reg_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr1_pc_muxed_f <= thr1_pc_reg_mux_dout
    thr2_pc_reg_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr2_pc_muxed_f <= thr2_pc_reg_mux_dout
    thr3_pc_reg_mux_din0 <= cat(lit(0, width: 1), address0_m_rep0)
    thr3_pc_muxed_f <= thr3_pc_reg_mux_dout
    thr4_pc_reg_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr4_pc_muxed_f <= thr4_pc_reg_mux_dout
    thr5_pc_reg_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr5_pc_muxed_f <= thr5_pc_reg_mux_dout
    thr6_pc_reg_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr6_pc_muxed_f <= thr6_pc_reg_mux_dout
    thr7_pc_reg_mux_din0 <= cat(lit(0, width: 1), address1_m_rep0)
    thr7_pc_muxed_f <= thr7_pc_reg_mux_dout
    new_thr_pc_mux_sel0 <= ftp_new_thr_sel_bf[0]
    new_thr_pc_mux_sel1 <= ftp_new_thr_sel_bf[1]
    new_thr_pc_mux_sel2 <= ftp_new_thr_sel_bf[2]
    new_thr_pc_mux_sel3 <= ftp_new_thr_sel_bf[3]
    new_thr_pc_mux_sel4 <= ftp_new_thr_sel_bf[4]
    new_thr_pc_mux_sel5 <= ftp_new_thr_sel_bf[5]
    new_thr_pc_mux_sel6 <= ftp_new_thr_sel_bf[6]
    new_thr_pc_mux_sel7 <= ftp_new_thr_sel_bf[7]
    new_thr_pc_bf <= new_thr_pc_mux_dout
    pc_f_am_mux_sel0 <= ftp_pc_sel_am[0]
    pc_f_am_mux_sel1 <= ftp_pc_sel_am[1]
    pc_f_am_mux_din2 <= cat(lit(0, width: 17), new_thr_pc_bf[31..0])
    pc_f_am_mux_sel2 <= ftp_pc_sel_am[2]
    pc_f_am_mux_din3 <= cat(lit(0, width: 17), cat(inc_pc_bf[29..0], lit(0, width: 2)))
    pc_f_am_mux_sel3 <= ftp_pc_sel_am[3]
    pc_f_am_mux_din4 <= cat(lit(0, width: 1), itc_va, lit(0, width: 13))
    pc_f_am_mux_sel4 <= ftp_pc_sel_am[4]
    pc_f_am_mux_din5 <= cat(lit(0, width: 1), asi_addr_bf[36..2], lit(0, width: 13))
    pc_f_am_mux_sel5 <= ftp_pc_sel_am[5]
    next_pc_bf <= pc_f_am_mux_dout
    pc_bf_to_itb_part1_din0 <= inc_pc_bf[29..11]
    pc_bf_to_itb_part1_sel0 <= ftp_pc_sel_tag_part1[0]
    pc_bf_to_itb_part1_din1 <= itc_va[18..0]
    pc_bf_to_itb_part1_sel1 <= ftp_pc_sel_tag_part1[1]
    pc_bf_to_itb_part1_din2 <= asi_addr_bf[20..2]
    pc_bf_to_itb_part1_sel2 <= ftp_pc_sel_tag_part1[2]
    pc_bf_to_itb_part2_din0 <= inc_pc_bf[45..30]
    pc_bf_to_itb_part2_sel0 <= ftp_pc_sel_tag_part2[0]
    pc_bf_to_itb_part2_din1 <= itc_va[34..19]
    pc_bf_to_itb_part2_sel1 <= ftp_pc_sel_tag_part2[1]
    pc_bf_to_itb_part2_din2 <= asi_addr_bf[36..21]
    pc_bf_to_itb_part2_sel2 <= ftp_pc_sel_tag_part2[2]
    pc_bf_to_itb_part2_din3 <= lit(0, width: 16)
    pc_bf_to_itb_part2_sel3 <= ftp_pc_sel_tag_part2[3]
    pc_bf_to_itb_bot_din0 <= new_thr_pc_bf[31..13]
    pc_bf_to_itb_bot_sel0 <= ftp_pc_sel_tag_pc_bot[0]
    pc_bf_to_itb_bot_din1 <= pc_bf_to_itb_part1_dout
    pc_bf_to_itb_bot_sel1 <= ftp_pc_sel_tag_pc_bot[1]
    pc_bf_to_itb_top_din0 <= new_thr_pc_bf[47..32]
    pc_bf_to_itb_top_sel0 <= ftp_pc_sel_tag_pc_top[0]
    pc_bf_to_itb_top_din1 <= pc_bf_to_itb_part2_dout
    pc_bf_to_itb_top_sel1 <= ftp_pc_sel_tag_pc_top[1]
    pc_tag_buf <= pc_tag_buffer_dout
    pc_f <= pc_f_reg_dout
    pc_f_incr_b4_din <= pc_f[4]
    pc_f_incr_b3_din0 <= pc_f_incr_b4_dout
    pc_f_incr_b3_din1 <= pc_f[3]
    pc_f_incr_b2_din0 <= pc_f_incr_b4_dout
    pc_f_incr_b2_din1 <= pc_f[2]
    pc_f_data_32b_inc_din <= pc_f[36..5]
    pc_f_data_8b_crit_inc_din <= cat(lit(0, width: 2), pc_f[10..5])
    inc_pc_crit_bf <= pc_f_data_8b_crit_inc_dout[5..0]
    nc_crit_unused <= pc_f_data_8b_crit_inc_dout[7..6]
    pc_f_plus_4_16b_at_f_din <= cat(lit(0, width: 5), pc_f[47..37])
    pc_f_plus_4_16b_at_f_cin <= lit(1, width: 1)
    pc_f_1_unused <= pc_f_plus_4_16b_at_f_dout[15..11]
    pc_f_b47_l_din <= pc_f[47]
    pc_f_ <= pc_f_b47_l_dout
    pc_f_incr_b48_din1 <= pc_f_plus_4_16b_at_f_dout[10]
    pc_f_p_plus4_mux_din0 <= cat(lit(0, width: 4), inc_pc_bf_top_inc)
    pc_f_p_plus4_mux_din1 <= cat(lit(0, width: 4), pc_f[48..37])
    pc_f_3_unused <= pc_f_p_plus4_mux_dout[15..12]
    by_p_data_32b_inc_din <= by_pass_pc_addr_to_buf[34..3]
    by_p_pc_plus_4_16b_at_bf_din <= cat(lit(0, width: 5), by_pass_pc_addr_to_buf[45..35])
    by_p_pc_plus_4_16b_at_bf_cin <= lit(1, width: 1)
    by_pass_pc_addr_bf_1_unused <= by_p_pc_plus_4_16b_at_bf_dout[15..11]
    by_pass_pc_f_b47_l_din <= by_pass_pc_addr_bf[45]
    by_pass_pc_addr_bf_ <= by_pass_pc_f_b47_l_dout
    by_pass_pc_f_incr_b48_din1 <= by_p_pc_plus_4_16b_at_bf_dout[10]
    by_p_pc_p_plus4_mux_din0 <= cat(lit(0, width: 4), by_pass_inc_pc_bf_top_inc)
    by_p_pc_p_plus4_mux_din1 <= cat(lit(0, width: 5), by_pass_pc_addr_bf[45..35])
    by_pass_pc_addr_bf_3_unused <= by_p_pc_p_plus4_mux_dout[15..12]
    by_pass_inc_pc_reg_buf_din <= cat(by_pass_inc_pc_bf, lit(0, width: 2))
    by_pass_pc_update_bf <= by_pass_inc_pc_reg_buf_dout
    mbist_addr_mux_din0 <= cat(agd_mbist_addr_bf[4..0], lit(0, width: 6))
    mbist_addr_mux_din1 <= cat(agd_mbist_addr_bf, agd_mbist_cmpsel_bf, lit(0, width: 2))
    mbist_addr_muxed <= mbist_addr_mux_dout
    curr_thr_pc_bf_minbuf_din <= inc_pc_bf[8..0]
    curr_thr_pc_bf_del <= curr_thr_pc_bf_minbuf_dout
    icaddr_first_mux_din0 <= new_thr_pc_bf[10..0]
    icaddr_first_mux_sel0 <= ftp_icaddr_sel_first_mux[0]
    icaddr_first_mux_din1 <= cat(curr_thr_pc_bf_del, lit(0, width: 2))
    icaddr_first_mux_sel1 <= ftp_icaddr_sel_first_mux[1]
    icaddr_first_mux_din2 <= cat(phys_addr_bf[5..0], lit(0, width: 5))
    icaddr_first_mux_sel2 <= ftp_icaddr_sel_first_mux[2]
    icaddr_first_mux_din3 <= cat(asi_addr_bf[8..0], lit(0, width: 2))
    icaddr_first_mux_sel3 <= ftp_icaddr_sel_first_mux[3]
    icaddr_first_mux_sel4 <= ftp_icaddr_sel_first_mux[4]
    agd_ic_index_bf_unused <= icaddr_first_mux_dout[1..0]
    agd_ic_index_bf <= icaddr_first_mux_dout[10..2]
    ict_addr_first_mux_din0 <= new_thr_pc_bf[10..5]
    ict_addr_first_mux_sel0 <= ftp_icaddr_sel_first_mux[0]
    ict_addr_first_mux_sel1 <= ftp_icaddr_sel_first_mux[1]
    ict_addr_first_mux_din2 <= phys_addr_bf[5..0]
    ict_addr_first_mux_sel2 <= ftp_icaddr_sel_first_mux[2]
    ict_addr_first_mux_din3 <= asi_addr_bf[8..3]
    ict_addr_first_mux_sel3 <= ftp_icaddr_sel_first_mux[3]
    ict_addr_first_mux_sel4 <= ftp_icaddr_sel_first_mux[4]
    agd_ict_index_bf <= ict_addr_first_mux_dout
    mbist_in_reg_din <= cat(
      mbi_addr, mbi_cmpsel, mbi_wdata, agd_mbist_wdata_bf, agd_mbist_wdata_f, mbi_icv_read_en,
      mbi_icv_read_en_bf, mbi_icv_read_en_f
    )
    mbist_in_reg_en <= lit(1, width: 1)
    mbi_icv_read_en_c <= mbist_in_reg_dout[0]
    mbi_icv_read_en_f <= mbist_in_reg_dout[1]
    mbi_icv_read_en_bf <= mbist_in_reg_dout[2]
    agd_mbist_wdata_c <= mbist_in_reg_dout[10..3]
    agd_mbist_wdata_f <= mbist_in_reg_dout[18..11]
    agd_mbist_wdata_bf <= mbist_in_reg_dout[26..19]
    agd_mbist_cmpsel_bf <= mbist_in_reg_dout[29..27]
    agd_mbist_addr_bf <= mbist_in_reg_dout[35..30]
    icv_indx_mux_din0 <= phys_addr_bf[5..1]
    icv_indx_mux_sel0 <= agc_sel_inv_index[0]
    icv_indx_mux_sel1 <= agc_sel_inv_index[1]
    icv_indx_mux_din2 <= asi_addr_bf[8..4]
    icv_indx_mux_sel2 <= agc_sel_inv_index[2]
    icv_indx_mux_din3 <= agd_mbist_addr_bf[4..0]
    icv_indx_mux_sel3 <= agc_sel_inv_index[3]
    agd_icv_windex_bf <= icv_indx_mux_dout
    pc_c_mux_din0 <= pc_wo_by_pass_c[48..2]
    pc_c_mux_sel0 <= agc_pc_sel_for_c[0]
    pc_c_mux_sel1 <= agc_pc_sel_for_c[1]
    pc_c_mux_sel2 <= agc_pc_sel_for_c[2]
    pc_c_mux_sel3 <= agc_pc_sel_for_c[3]
    pc_c_to_buf <= pc_c_mux_dout
    pc_wo_by_pass_c_reg_din <= cat(pc_f[48..2], lit(0, width: 2))
    pc_wo_by_pass_c <= pc_wo_by_pass_c_reg_dout
    by_pass_sel_reg_din <= cat(
      cmu_thr7_data_ready, cmu_thr6_data_ready, cmu_thr5_data_ready, cmu_thr4_data_ready,
      cmu_thr3_data_ready, cmu_thr2_data_ready, cmu_thr1_data_ready, cmu_thr0_data_ready
    )
    by_pass_sel_bf <= by_pass_sel_reg_dout
    by_pass_pc_mux_din0 <= cat(thr0_pc_f[48..2], agc_thr0_byp_pc_update_bf, agc_thr0_byp_incr_bit5)
    by_pass_pc_mux_sel0 <= by_pass_sel_bf[0]
    by_pass_pc_mux_din1 <= cat(thr1_pc_f[48..2], agc_thr1_byp_pc_update_bf, agc_thr1_byp_incr_bit5)
    by_pass_pc_mux_sel1 <= by_pass_sel_bf[1]
    by_pass_pc_mux_din2 <= cat(thr2_pc_f[48..2], agc_thr2_byp_pc_update_bf, agc_thr2_byp_incr_bit5)
    by_pass_pc_mux_sel2 <= by_pass_sel_bf[2]
    by_pass_pc_mux_din3 <= cat(thr3_pc_f[48..2], agc_thr3_byp_pc_update_bf, agc_thr3_byp_incr_bit5)
    by_pass_pc_mux_sel3 <= by_pass_sel_bf[3]
    by_pass_pc_mux_din4 <= cat(thr4_pc_f[48..2], agc_thr4_byp_pc_update_bf, agc_thr4_byp_incr_bit5)
    by_pass_pc_mux_sel4 <= by_pass_sel_bf[4]
    by_pass_pc_mux_din5 <= cat(thr5_pc_f[48..2], agc_thr5_byp_pc_update_bf, agc_thr5_byp_incr_bit5)
    by_pass_pc_mux_sel5 <= by_pass_sel_bf[5]
    by_pass_pc_mux_din6 <= cat(thr6_pc_f[48..2], agc_thr6_byp_pc_update_bf, agc_thr6_byp_incr_bit5)
    by_pass_pc_mux_sel6 <= by_pass_sel_bf[6]
    by_pass_pc_mux_din7 <= cat(thr7_pc_f[48..2], agc_thr7_byp_pc_update_bf, agc_thr7_byp_incr_bit5)
    by_pass_pc_mux_sel7 <= by_pass_sel_bf[7]
    by_pass_pc_addr_bf_incr_to_buf <= by_pass_pc_mux_dout[0]
    by_pass_inc_pc_to_buf <= by_pass_pc_mux_dout[3..1]
    by_pass_pc_addr_to_buf <= by_pass_pc_mux_dout[50..4]
    by_pass_pc_mux_buf_din <= cat(by_pass_pc_addr_to_buf, by_pass_inc_pc_to_buf)
    by_pass_pc_addr_bf <= by_pass_pc_mux_buf_dout[49..3]
    by_pass_pc_addr_f <= by_pass_pc_f_reg_dout
    by_pass_pc_addr_c <= by_pass_pc_c_reg_dout
    phys_addr_bf_reg_en <= lit(1, width: 1)
    phys_addr_bf <= phys_addr_bf_reg_dout
    tag_parity_0_gen_din <= phys_addr_bf[13..6]
    tag_parity_1_gen_din <= phys_addr_bf[21..14]
    tag_parity_2_gen_din <= phys_addr_bf[29..22]
    tag_parity_3_gen_din <= cat(lit(0, width: 3), phys_addr_bf[34..30])
    inv_addr_bf_reg_din <= cat(cmu_icache_invalidate_index, agd_ic_index_bf[3])
    inv_addr_bf_reg_en <= lit(1, width: 1)
    agd_ic_index_f <= inv_addr_bf_reg_dout[0]
    inv_addr_bf <= inv_addr_bf_reg_dout[5..1]
    icv_valid_f_mux_din0 <= icv_valid_f[15..8]
    icv_valid_f_mux_din1 <= icv_valid_f[7..0]
    agd_itlb_valid_f <= icv_valid_f_mux_dout
    icv_valid_f_below_icv_mux_din0 <= icv_valid_f[15..8]
    icv_valid_f_below_icv_mux_din1 <= icv_valid_f[7..0]
    agd_itlb_valid_fast_f <= icv_valid_f_below_icv_mux_dout
    icv_valid_f_2_mux_din0 <= icv_valid_f[31..24]
    icv_valid_f_2_mux_din1 <= icv_valid_f[23..16]
    itlb_valid_dupl_f <= icv_valid_f_2_mux_dout
    tag_data_mux_29_nand0_din1 <= ftp_ict_data_sel_bf[0]
    tag_data_mux_29_nand1_din0 <= asi_wr_data[29]
    tag_data_mux_29_nand1_din1 <= ftp_ict_data_sel_bf[1]
    tag_data_mux_29_nand2_din0 <= agd_mbist_wdata_bf[5]
    tag_data_mux_29_nand2_din1 <= ftp_ict_data_sel_bf[2]
    tag_data_mux_din0 <= cat(lit(0, width: 4), phys_addr_bf[34..6])
    tag_data_mux_sel0 <= ftp_ict_data_sel_bf[0]
    tag_data_mux_sel1 <= ftp_ict_data_sel_bf[1]
    tag_data_mux_din2 <= cat(
      agd_mbist_wdata_bf[0], agd_mbist_wdata_bf, agd_mbist_wdata_bf, agd_mbist_wdata_bf,
      agd_mbist_wdata_bf
    )
    tag_data_mux_sel2 <= ftp_ict_data_sel_bf[2]
    agd_asi_bist_wrdata <= tag_data_mux_dout
    valid_c_reg_a_din <= icv_valid_f[31..16]
    valid_c_reg_b_din <= icv_valid_f[15..0]
    mbi_icv_fail_cmp_din1 <= cat(agd_mbist_wdata_c, agd_mbist_wdata_c, agd_mbist_wdata_c, agd_mbist_wdata_c)
    pc_c <= cat(pc_c_mux_buf_dout, lit(0, width: 2))
    address0_m <= cat(br_address0_m_reg0_dout, br_address0_m_reg1_dout)
    address1_m <= cat(br_address1_m_reg0_dout, br_address1_m_reg1_dout)
    pc_tag_1 <= cat(pc_bf_to_itb_part2_dout, pc_bf_to_itb_part1_dout)
    pc_tag <= cat(pc_bf_to_itb_top_dout, pc_bf_to_itb_bot_dout)
    inc_pc_bf_46_35 <= pc_f_p_plus4_mux_dout[11..0]
    inc_pc_bf <= cat(
      inc_pc_bf_46_35, pc_f_data_32b_inc_dout, pc_f_incr_b4_dout, pc_f_incr_b3_dout,
      pc_f_incr_b2_dout
    )
    inc_pc_bf_top_inc_10_0 <= pc_f_plus_4_16b_at_f_dout[10..0]
    inc_pc_bf_top_inc <= cat(pc_f_incr_b48_dout, inc_pc_bf_top_inc_10_0)
    by_pass_inc_pc_bf_2_0 <= by_pass_pc_mux_buf_dout[2..0]
    by_pass_inc_pc_bf_46_35 <= by_p_pc_p_plus4_mux_dout[11..0]
    by_pass_inc_pc_bf <= cat(by_pass_inc_pc_bf_46_35, by_p_data_32b_inc_dout, by_pass_inc_pc_bf_2_0)
    by_pass_inc_pc_bf_top_inc_10_0 <= by_p_pc_plus_4_16b_at_bf_dout[10..0]
    by_pass_inc_pc_bf_top_inc <= cat(by_pass_pc_f_incr_b48_dout, by_pass_inc_pc_bf_top_inc_10_0)
    tag_parity <= cat(tag_parity_3_gen_dout, tag_parity_2_gen_dout, tag_parity_1_gen_dout, tag_parity_0_gen_dout)
    icv_valid_c <= cat(valid_c_reg_a_dout, valid_c_reg_b_dout)
  end
end
