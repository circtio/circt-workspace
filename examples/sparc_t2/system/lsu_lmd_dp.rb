# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_lmd_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_lmd_dp.v:35 (fixed configuration)
class LsuLmdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_lmd_dp"
  end

  input :lmc_lmq_enable_b, width: 8
  input :lmc_lmq_bypass_en, width: 8
  input :lmc_pcx_sel_p4, width: 8
  input :lmc_byp_sel_e, width: 8
  input :lmc_thrd_byp_sel_m, width: 8
  input :lmc_lmq0_byp_sel, width: 5
  input :lmc_lmq1_byp_sel, width: 5
  input :lmc_lmq2_byp_sel, width: 5
  input :lmc_lmq3_byp_sel, width: 5
  input :lmc_lmq4_byp_sel, width: 5
  input :lmc_lmq5_byp_sel, width: 5
  input :lmc_lmq6_byp_sel, width: 5
  input :lmc_lmq7_byp_sel, width: 5
  input :lmc_bld_addr54, width: 2
  input :lmc_bld_req
  input :lmc_bld_req_
  input :lmc_lmd_ncache_b
  input :lmc_rd_update, width: 8
  input :lmc_ld_unfilled, width: 8
  input :lmc_bist_or_diag_e
  input :lmc_byp_data_hi
  input :lmc_byp_data_enable
  input :dcc_ld_miss_ctl, width: 21
  input :dcc_perr_enc_b, width: 2
  input :dcc_l2fill_vld_m
  input :dcc_cache_diag_wr_b
  input :stb_ram_data, width: 64
  input :ard_pid_data, width: 64
  input :stb_st_addr_b, width: 27
  input :sbd_st_addr_b, width: 2
  input :sbd_st_data_b, width: 64
  input :stb_ldxa_asi_data_w, width: 64
  input :lsu_va_b, width: 13
  input :lsu_va_w, width: 10
  input :cid_fill_data_e, width: 128
  input :cid_st_data_sel
  input :cid_tid, width: 3
  input :lsu_cpx_cpkt, width: 3
  input :dcs_ldxa_asi_data_w, width: 64
  input :cic_diag_data_sel_e
  input :mbi_wdata, width: 8
  input :lmc_mbi_run
  output :lmd_addrb2
  output :lmd_asi_ld, width: 8
  output :lmd_asi_indet, width: 8
  output :lmd_sec_cmp_b, width: 8
  output :lmd_ld_addr_m, width: 3
  output :lmd_fill_sz_b0_e
  output :lmd_bendian_m
  output :lmd_sxt_fsr_m
  output :lmd_fill_way_e, width: 2
  output :lmd_fill_way_m, width: 2
  output :lmd_sz_m, width: 2
  output :lmd_fpld_m
  output :lmd_rd_e, width: 2
  output :lmd_rd_m, width: 5
  output :lmd_fpodd32b_m
  output :lmd_fp32b_m
  output :lmd_bypass_data_m, width: 64
  output :lmd_fill_data_e, width: 128
  output :lmd_fill_or_byp_data_m, width: 64
  output :lmd_misc_msb_m, width: 8
  output :lmd_fill_addr_e, width: 37
  output :lmd_fill_addr_m, width: 7
  output :lmd_wrtag_parity_e
  output :lmd_pcx_rqtyp, width: 3
  output :lmd_pcx_nc
  output :lmd_pcx_pref
  output :lmd_pcx_rway, width: 2
  output :lmd_pcx_addr, width: 40
  output :lmd_asi_rngf
  output :lmd_asi_type, width: 2
  output :lmd_asi_asi, width: 8
  output :lmd_sz_b1
  output :lmd_sz_b0
  output :lmd_ldbl
  output :lmd_dc_err_e, width: 2
  output :lsu_ifu_ld_index, width: 6
  output :lsu_ext_int_type, width: 2
  output :lsu_ext_int_vec, width: 6
  output :lsu_ext_int_tid, width: 3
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
  wire :ld_addr_b, width: 40
  wire :lsu_va_b_unused, width: 2
  wire :wrtag_parity_b
  wire :ld_miss_pkt, width: 64
  wire :ctl_unused
  wire :lmq7_pkt, width: 64
  wire :lmq6_pkt, width: 64
  wire :lmq5_pkt, width: 64
  wire :lmq4_pkt, width: 64
  wire :lmq3_pkt, width: 64
  wire :lmq2_pkt, width: 64
  wire :lmq1_pkt, width: 64
  wire :lmq0_pkt, width: 64
  wire :rd7_plus1, width: 3
  wire :rd6_plus1, width: 3
  wire :rd5_plus1, width: 3
  wire :rd4_plus1, width: 3
  wire :rd3_plus1, width: 3
  wire :rd2_plus1, width: 3
  wire :rd1_plus1, width: 3
  wire :rd0_plus1, width: 3
  wire :rd_update_pkt0, width: 64
  wire :rd_update_pkt1, width: 64
  wire :rd_update_pkt2, width: 64
  wire :rd_update_pkt3, width: 64
  wire :rd_update_pkt4, width: 64
  wire :rd_update_pkt5, width: 64
  wire :rd_update_pkt6, width: 64
  wire :rd_update_pkt7, width: 64
  wire :dff_lmq0_scanin
  wire :dff_lmq0_scanout
  wire :dff_lmq1_scanin
  wire :dff_lmq1_scanout
  wire :dff_lmq2_scanin
  wire :dff_lmq2_scanout
  wire :dff_lmq3_scanin
  wire :dff_lmq3_scanout
  wire :dff_lmq4_scanin
  wire :dff_lmq4_scanout
  wire :dff_lmq5_scanin
  wire :dff_lmq5_scanout
  wire :dff_lmq6_scanin
  wire :dff_lmq6_scanout
  wire :dff_lmq7_scanin
  wire :dff_lmq7_scanout
  wire :ifu_ld_index, width: 6
  wire :cmp_addr, width: 36
  wire :sec_cmp_lo, width: 8
  wire :sec_cmp_hi, width: 8
  wire :pcx_pkt_b55
  wire :pcx_pkt, width: 50
  wire :pcx_addr, width: 2
  wire :lmd_pcx_pkt, width: 50
  wire :lmd_fpodd32b_e
  wire :lmd_fp32b_e
  wire :lmd_fpld_e
  wire :lmd_sxt_fsr_e
  wire :lmd_bendian_e
  wire :rd_e, width: 5
  wire :lmd_sz_e, width: 2
  wire :ld_addr_e, width: 3
  wire :lmq0_or_diag, width: 45
  wire :lmd_muxdata_e, width: 45
  wire :diag_data_w_buf, width: 29
  wire :diag_addr_e, width: 29
  wire :wrtag_parity_w
  wire :dff_lmq_data_m_scanin
  wire :dff_lmq_data_m_scanout
  wire :st_data_b, width: 64
  wire :stb_ram_data_buf, width: 64
  wire :stb_ldxa_asi_data_w_buf, width: 64
  wire :ard_pid_data_buf, width: 64
  wire :dcs_ldxa_asi_data_w_buf, width: 64
  wire :dff_ldbyp0_scanin
  wire :dff_ldbyp0_scanout
  wire :lmq0_bypass_data, width: 64
  wire :dff_ldbyp1_scanin
  wire :dff_ldbyp1_scanout
  wire :lmq1_bypass_data, width: 64
  wire :dff_ldbyp2_scanin
  wire :dff_ldbyp2_scanout
  wire :lmq2_bypass_data, width: 64
  wire :dff_ldbyp3_scanin
  wire :dff_ldbyp3_scanout
  wire :lmq3_bypass_data, width: 64
  wire :dff_ldbyp4_scanin
  wire :dff_ldbyp4_scanout
  wire :lmq4_bypass_data, width: 64
  wire :dff_ldbyp5_scanin
  wire :dff_ldbyp5_scanout
  wire :lmq5_bypass_data, width: 64
  wire :dff_ldbyp6_scanin
  wire :dff_ldbyp6_scanout
  wire :lmq6_bypass_data, width: 64
  wire :dff_ldbyp7_scanin
  wire :dff_ldbyp7_scanout
  wire :lmq7_bypass_data, width: 64
  wire :bypass_data_m, width: 64
  wire :dff_st_data_w_scanin
  wire :dff_st_data_w_scanout
  wire :diag_data_w, width: 64
  wire :fill_data_e, width: 128
  wire :byp_half_sel_scanin
  wire :byp_half_sel_scanout
  wire :fill_data_m, width: 64
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :ld_addr_buf_din, width: 40
  wire :ld_addr_buf_dout, width: 40
  wire :miss_pkt_buf_din, width: 24
  wire :miss_pkt_buf_dout, width: 24
  wire :wrtag_prty_din, width: 32
  wire :rd_incr0_din, width: 8
  wire :rd_incr0_dout, width: 8
  wire :rd_incr1_din0, width: 8
  wire :rd_incr1_din1, width: 8
  wire :rd_incr1_dout, width: 8
  wire :rd_incr2_0_din0
  wire :rd_incr2_0_sel0
  wire :rd_incr2_0_din1
  wire :rd_incr2_0_sel1
  wire :rd_incr2_0_dout
  wire :rd_incr2_1_din0
  wire :rd_incr2_1_sel0
  wire :rd_incr2_1_din1
  wire :rd_incr2_1_sel1
  wire :rd_incr2_1_dout
  wire :rd_incr2_2_din0
  wire :rd_incr2_2_sel0
  wire :rd_incr2_2_din1
  wire :rd_incr2_2_sel1
  wire :rd_incr2_2_dout
  wire :rd_incr2_3_din0
  wire :rd_incr2_3_sel0
  wire :rd_incr2_3_din1
  wire :rd_incr2_3_sel1
  wire :rd_incr2_3_dout
  wire :rd_incr2_4_din0
  wire :rd_incr2_4_sel0
  wire :rd_incr2_4_din1
  wire :rd_incr2_4_sel1
  wire :rd_incr2_4_dout
  wire :rd_incr2_5_din0
  wire :rd_incr2_5_sel0
  wire :rd_incr2_5_din1
  wire :rd_incr2_5_sel1
  wire :rd_incr2_5_dout
  wire :rd_incr2_6_din0
  wire :rd_incr2_6_sel0
  wire :rd_incr2_6_din1
  wire :rd_incr2_6_sel1
  wire :rd_incr2_6_dout
  wire :rd_incr2_7_din0
  wire :rd_incr2_7_sel0
  wire :rd_incr2_7_din1
  wire :rd_incr2_7_sel1
  wire :rd_incr2_7_dout
  wire :dff_lmq0_sel0
  wire :dff_lmq0_en
  wire :dff_lmq0_dout, width: 64
  wire :dff_lmq1_sel0
  wire :dff_lmq1_en
  wire :dff_lmq1_dout, width: 64
  wire :dff_lmq2_sel0
  wire :dff_lmq2_en
  wire :dff_lmq2_dout, width: 64
  wire :dff_lmq3_sel0
  wire :dff_lmq3_en
  wire :dff_lmq3_dout, width: 64
  wire :dff_lmq4_sel0
  wire :dff_lmq4_en
  wire :dff_lmq4_dout, width: 64
  wire :dff_lmq5_sel0
  wire :dff_lmq5_en
  wire :dff_lmq5_dout, width: 64
  wire :dff_lmq6_sel0
  wire :dff_lmq6_en
  wire :dff_lmq6_dout, width: 64
  wire :dff_lmq7_sel0
  wire :dff_lmq7_en
  wire :dff_lmq7_dout, width: 64
  wire :asi_ld_buf_din, width: 8
  wire :asi_ld_buf_dout, width: 8
  wire :asi_indet_buf_din, width: 8
  wire :asi_indet_buf_dout, width: 8
  wire :xinval_indx_mx_din0, width: 6
  wire :xinval_indx_mx_din1, width: 6
  wire :xinval_indx_mx_din2, width: 6
  wire :xinval_indx_mx_din3, width: 6
  wire :xinval_indx_mx_din4, width: 6
  wire :xinval_indx_mx_din5, width: 6
  wire :xinval_indx_mx_din6, width: 6
  wire :xinval_indx_mx_din7, width: 6
  wire :xinval_indx_mx_dout, width: 6
  wire :xinval_indx_buf_dout, width: 6
  wire :cmp_sec_lo_0_din0, width: 32
  wire :cmp_sec_lo_0_din1, width: 32
  wire :cmp_sec_lo_0_dout
  wire :cmp_sec_hi_0_din0, width: 8
  wire :cmp_sec_hi_0_din1, width: 8
  wire :cmp_sec_hi_0_dout
  wire :cmp_sec_cmp_0_din0
  wire :cmp_sec_cmp_0_din1
  wire :cmp_sec_cmp_0_din2
  wire :cmp_sec_cmp_0_dout
  wire :cmp_sec_lo_1_din0, width: 32
  wire :cmp_sec_lo_1_din1, width: 32
  wire :cmp_sec_lo_1_dout
  wire :cmp_sec_hi_1_din0, width: 8
  wire :cmp_sec_hi_1_din1, width: 8
  wire :cmp_sec_hi_1_dout
  wire :cmp_sec_cmp_1_din0
  wire :cmp_sec_cmp_1_din1
  wire :cmp_sec_cmp_1_din2
  wire :cmp_sec_cmp_1_dout
  wire :cmp_sec_lo_2_din0, width: 32
  wire :cmp_sec_lo_2_din1, width: 32
  wire :cmp_sec_lo_2_dout
  wire :cmp_sec_hi_2_din0, width: 8
  wire :cmp_sec_hi_2_din1, width: 8
  wire :cmp_sec_hi_2_dout
  wire :cmp_sec_cmp_2_din0
  wire :cmp_sec_cmp_2_din1
  wire :cmp_sec_cmp_2_din2
  wire :cmp_sec_cmp_2_dout
  wire :cmp_sec_lo_3_din0, width: 32
  wire :cmp_sec_lo_3_din1, width: 32
  wire :cmp_sec_lo_3_dout
  wire :cmp_sec_hi_3_din0, width: 8
  wire :cmp_sec_hi_3_din1, width: 8
  wire :cmp_sec_hi_3_dout
  wire :cmp_sec_cmp_3_din0
  wire :cmp_sec_cmp_3_din1
  wire :cmp_sec_cmp_3_din2
  wire :cmp_sec_cmp_3_dout
  wire :cmp_sec_lo_4_din0, width: 32
  wire :cmp_sec_lo_4_din1, width: 32
  wire :cmp_sec_lo_4_dout
  wire :cmp_sec_hi_4_din0, width: 8
  wire :cmp_sec_hi_4_din1, width: 8
  wire :cmp_sec_hi_4_dout
  wire :cmp_sec_cmp_4_din0
  wire :cmp_sec_cmp_4_din1
  wire :cmp_sec_cmp_4_din2
  wire :cmp_sec_cmp_4_dout
  wire :cmp_sec_lo_5_din0, width: 32
  wire :cmp_sec_lo_5_din1, width: 32
  wire :cmp_sec_lo_5_dout
  wire :cmp_sec_hi_5_din0, width: 8
  wire :cmp_sec_hi_5_din1, width: 8
  wire :cmp_sec_hi_5_dout
  wire :cmp_sec_cmp_5_din0
  wire :cmp_sec_cmp_5_din1
  wire :cmp_sec_cmp_5_din2
  wire :cmp_sec_cmp_5_dout
  wire :cmp_sec_lo_6_din0, width: 32
  wire :cmp_sec_lo_6_din1, width: 32
  wire :cmp_sec_lo_6_dout
  wire :cmp_sec_hi_6_din0, width: 8
  wire :cmp_sec_hi_6_din1, width: 8
  wire :cmp_sec_hi_6_dout
  wire :cmp_sec_cmp_6_din0
  wire :cmp_sec_cmp_6_din1
  wire :cmp_sec_cmp_6_din2
  wire :cmp_sec_cmp_6_dout
  wire :cmp_sec_lo_7_din0, width: 32
  wire :cmp_sec_lo_7_din1, width: 32
  wire :cmp_sec_lo_7_dout
  wire :cmp_sec_hi_7_din0, width: 8
  wire :cmp_sec_hi_7_din1, width: 8
  wire :cmp_sec_hi_7_dout
  wire :cmp_sec_cmp_7_din0
  wire :cmp_sec_cmp_7_din1
  wire :cmp_sec_cmp_7_din2
  wire :cmp_sec_cmp_7_dout
  wire :lmq_pcx_mux_din0, width: 51
  wire :lmq_pcx_mux_sel0
  wire :lmq_pcx_mux_din1, width: 51
  wire :lmq_pcx_mux_sel1
  wire :lmq_pcx_mux_din2, width: 51
  wire :lmq_pcx_mux_sel2
  wire :lmq_pcx_mux_din3, width: 51
  wire :lmq_pcx_mux_sel3
  wire :lmq_pcx_mux_din4, width: 51
  wire :lmq_pcx_mux_sel4
  wire :lmq_pcx_mux_din5, width: 51
  wire :lmq_pcx_mux_sel5
  wire :lmq_pcx_mux_din6, width: 51
  wire :lmq_pcx_mux_sel6
  wire :lmq_pcx_mux_din7, width: 51
  wire :lmq_pcx_mux_sel7
  wire :lmq_pcx_mux_dout, width: 51
  wire :lmq_pcx_buf_din, width: 51
  wire :lmq_pcx_buf_dout, width: 51
  wire :bld_addr_mux_dout, width: 2
  wire :lmq_data_mux_e_din0, width: 15
  wire :lmq_data_mux_e_sel0
  wire :lmq_data_mux_e_din1, width: 15
  wire :lmq_data_mux_e_sel1
  wire :lmq_data_mux_e_din2, width: 15
  wire :lmq_data_mux_e_sel2
  wire :lmq_data_mux_e_din3, width: 15
  wire :lmq_data_mux_e_sel3
  wire :lmq_data_mux_e_din4, width: 15
  wire :lmq_data_mux_e_sel4
  wire :lmq_data_mux_e_din5, width: 15
  wire :lmq_data_mux_e_sel5
  wire :lmq_data_mux_e_din6, width: 15
  wire :lmq_data_mux_e_sel6
  wire :lmq_data_mux_e_din7, width: 15
  wire :lmq_data_mux_e_sel7
  wire :lmq_data_mux_e_dout, width: 15
  wire :lmq_mux_e_din1, width: 45
  wire :lmq_mux_e_din2, width: 45
  wire :lmq_mux_e_din3, width: 45
  wire :lmq_mux_e_din4, width: 45
  wire :lmq_mux_e_din5, width: 45
  wire :lmq_mux_e_din6, width: 45
  wire :lmq_mux_e_din7, width: 45
  wire :lmq_mux_e_dout, width: 45
  wire :bist_mx_din0, width: 29
  wire :bist_mx_dout, width: 29
  wire :diag_mx_din0, width: 40
  wire :diag_mx_din1, width: 40
  wire :diag_mx_dout, width: 40
  wire :lmq_buf_e_dout, width: 45
  wire :dff_lmq_data_m_din, width: 25
  wire :dff_lmq_data_m_en
  wire :dff_lmq_data_m_dout, width: 25
  wire :st_data_buf_dout, width: 64
  wire :buf_stb_ram_data_dout, width: 64
  wire :buf_stb_asi_data_dout, width: 64
  wire :buf_ard_pid_data_dout, width: 64
  wire :buf_dcs_asi_data_dout, width: 64
  wire :dff_ldbyp0_sel0
  wire :dff_ldbyp0_sel1
  wire :dff_ldbyp0_sel2
  wire :dff_ldbyp0_sel3
  wire :dff_ldbyp0_sel4
  wire :dff_ldbyp0_en
  wire :dff_ldbyp0_dout, width: 64
  wire :dff_ldbyp1_sel0
  wire :dff_ldbyp1_sel1
  wire :dff_ldbyp1_sel2
  wire :dff_ldbyp1_sel3
  wire :dff_ldbyp1_sel4
  wire :dff_ldbyp1_en
  wire :dff_ldbyp1_dout, width: 64
  wire :dff_ldbyp2_sel0
  wire :dff_ldbyp2_sel1
  wire :dff_ldbyp2_sel2
  wire :dff_ldbyp2_sel3
  wire :dff_ldbyp2_sel4
  wire :dff_ldbyp2_en
  wire :dff_ldbyp2_dout, width: 64
  wire :dff_ldbyp3_sel0
  wire :dff_ldbyp3_sel1
  wire :dff_ldbyp3_sel2
  wire :dff_ldbyp3_sel3
  wire :dff_ldbyp3_sel4
  wire :dff_ldbyp3_en
  wire :dff_ldbyp3_dout, width: 64
  wire :dff_ldbyp4_sel0
  wire :dff_ldbyp4_sel1
  wire :dff_ldbyp4_sel2
  wire :dff_ldbyp4_sel3
  wire :dff_ldbyp4_sel4
  wire :dff_ldbyp4_en
  wire :dff_ldbyp4_dout, width: 64
  wire :dff_ldbyp5_sel0
  wire :dff_ldbyp5_sel1
  wire :dff_ldbyp5_sel2
  wire :dff_ldbyp5_sel3
  wire :dff_ldbyp5_sel4
  wire :dff_ldbyp5_en
  wire :dff_ldbyp5_dout, width: 64
  wire :dff_ldbyp6_sel0
  wire :dff_ldbyp6_sel1
  wire :dff_ldbyp6_sel2
  wire :dff_ldbyp6_sel3
  wire :dff_ldbyp6_sel4
  wire :dff_ldbyp6_en
  wire :dff_ldbyp6_dout, width: 64
  wire :dff_ldbyp7_sel0
  wire :dff_ldbyp7_sel1
  wire :dff_ldbyp7_sel2
  wire :dff_ldbyp7_sel3
  wire :dff_ldbyp7_sel4
  wire :dff_ldbyp7_en
  wire :dff_ldbyp7_dout, width: 64
  wire :ldbyp_data_mux_sel0
  wire :ldbyp_data_mux_sel1
  wire :ldbyp_data_mux_sel2
  wire :ldbyp_data_mux_sel3
  wire :ldbyp_data_mux_sel4
  wire :ldbyp_data_mux_sel5
  wire :ldbyp_data_mux_sel6
  wire :ldbyp_data_mux_sel7
  wire :ldbyp_data_mux_dout, width: 64
  wire :ldbyp_data_buf_dout, width: 64
  wire :dff_st_data_w_dout, width: 64
  wire :diag_data_buf_din, width: 29
  wire :diag_data_buf_dout, width: 29
  wire :mx_fill_data_hi_din1, width: 64
  wire :mx_fill_data_hi_din2, width: 64
  wire :mx_fill_data_hi_dout, width: 64
  wire :buf_fill_data_hi_din, width: 64
  wire :buf_fill_data_hi_dout, width: 64
  wire :mx_fill_data_lo_din1, width: 64
  wire :mx_fill_data_lo_dout, width: 64
  wire :buf_fill_data_lo_din, width: 64
  wire :buf_fill_data_lo_dout, width: 64
  wire :byp_half_sel_din0, width: 64
  wire :byp_half_sel_din1, width: 64
  wire :byp_half_sel_dout, width: 64
  wire :int_buf_din, width: 11
  wire :int_buf_dout, width: 11
  wire :stgb_l2fd_dout, width: 64
  wire :msb_buf_din, width: 8
  wire :msb_buf_dout, width: 8
  wire :lmq0_or_diag_38_0, width: 39
  wire :lmq0_or_diag_41_39, width: 3
  wire :lmq0_or_diag_42_42
  wire :lmq0_or_diag_44_43, width: 2
  wire :rd0_plus1_0_0
  wire :rd0_plus1_1_1
  wire :rd1_plus1_0_0
  wire :rd1_plus1_1_1
  wire :rd2_plus1_0_0
  wire :rd2_plus1_1_1
  wire :rd3_plus1_0_0
  wire :rd3_plus1_1_1
  wire :rd4_plus1_0_0
  wire :rd4_plus1_1_1
  wire :rd5_plus1_0_0
  wire :rd5_plus1_1_1
  wire :rd6_plus1_0_0
  wire :rd6_plus1_1_1
  wire :rd7_plus1_0_0
  wire :rd7_plus1_1_1
  wire :pcx_pkt_3_0, width: 4
  wire :pcx_pkt_49_6, width: 44

  instance :test_rep0, LsuLmdDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :ld_addr_buf, LsuLmdDpBuffMacroRep1Stack64cWidth40
  port :ld_addr_buf_din => [:ld_addr_buf, :din]
  port [:ld_addr_buf, :dout] => :ld_addr_buf_dout

  instance :miss_pkt_buf, LsuLmdDpBuffMacroDbuff32xRep1Stack24cWidth24
  port :miss_pkt_buf_din => [:miss_pkt_buf, :din]
  port [:miss_pkt_buf, :dout] => :miss_pkt_buf_dout

  instance :wrtag_prty, LsuLmdDpPrtyMacroWidth32
  port :wrtag_prty_din => [:wrtag_prty, :din]
  port [:wrtag_prty, :dout] => :wrtag_parity_b

  instance :rd_incr0, LsuLmdDpInvMacroWidth8
  port :rd_incr0_din => [:rd_incr0, :din]
  port [:rd_incr0, :dout] => :rd_incr0_dout

  instance :rd_incr1, LsuLmdDpXorMacroPorts2Width8
  port :rd_incr1_din0 => [:rd_incr1, :din0]
  port :rd_incr1_din1 => [:rd_incr1, :din1]
  port [:rd_incr1, :dout] => :rd_incr1_dout

  instance :rd_incr2_0, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_0_din0 => [:rd_incr2_0, :din0]
  port :rd_incr2_0_sel0 => [:rd_incr2_0, :sel0]
  port :rd_incr2_0_din1 => [:rd_incr2_0, :din1]
  port :rd_incr2_0_sel1 => [:rd_incr2_0, :sel1]
  port [:rd_incr2_0, :dout] => :rd_incr2_0_dout

  instance :rd_incr2_1, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_1_din0 => [:rd_incr2_1, :din0]
  port :rd_incr2_1_sel0 => [:rd_incr2_1, :sel0]
  port :rd_incr2_1_din1 => [:rd_incr2_1, :din1]
  port :rd_incr2_1_sel1 => [:rd_incr2_1, :sel1]
  port [:rd_incr2_1, :dout] => :rd_incr2_1_dout

  instance :rd_incr2_2, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_2_din0 => [:rd_incr2_2, :din0]
  port :rd_incr2_2_sel0 => [:rd_incr2_2, :sel0]
  port :rd_incr2_2_din1 => [:rd_incr2_2, :din1]
  port :rd_incr2_2_sel1 => [:rd_incr2_2, :sel1]
  port [:rd_incr2_2, :dout] => :rd_incr2_2_dout

  instance :rd_incr2_3, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_3_din0 => [:rd_incr2_3, :din0]
  port :rd_incr2_3_sel0 => [:rd_incr2_3, :sel0]
  port :rd_incr2_3_din1 => [:rd_incr2_3, :din1]
  port :rd_incr2_3_sel1 => [:rd_incr2_3, :sel1]
  port [:rd_incr2_3, :dout] => :rd_incr2_3_dout

  instance :rd_incr2_4, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_4_din0 => [:rd_incr2_4, :din0]
  port :rd_incr2_4_sel0 => [:rd_incr2_4, :sel0]
  port :rd_incr2_4_din1 => [:rd_incr2_4, :din1]
  port :rd_incr2_4_sel1 => [:rd_incr2_4, :sel1]
  port [:rd_incr2_4, :dout] => :rd_incr2_4_dout

  instance :rd_incr2_5, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_5_din0 => [:rd_incr2_5, :din0]
  port :rd_incr2_5_sel0 => [:rd_incr2_5, :sel0]
  port :rd_incr2_5_din1 => [:rd_incr2_5, :din1]
  port :rd_incr2_5_sel1 => [:rd_incr2_5, :sel1]
  port [:rd_incr2_5, :dout] => :rd_incr2_5_dout

  instance :rd_incr2_6, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_6_din0 => [:rd_incr2_6, :din0]
  port :rd_incr2_6_sel0 => [:rd_incr2_6, :sel0]
  port :rd_incr2_6_din1 => [:rd_incr2_6, :din1]
  port :rd_incr2_6_sel1 => [:rd_incr2_6, :sel1]
  port [:rd_incr2_6, :dout] => :rd_incr2_6_dout

  instance :rd_incr2_7, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :rd_incr2_7_din0 => [:rd_incr2_7, :din0]
  port :rd_incr2_7_sel0 => [:rd_incr2_7, :sel0]
  port :rd_incr2_7_din1 => [:rd_incr2_7, :din1]
  port :rd_incr2_7_sel1 => [:rd_incr2_7, :sel1]
  port [:rd_incr2_7, :dout] => :rd_incr2_7_dout

  instance :dff_lmq0, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt0 => [:dff_lmq0, :din0]
  port :ld_miss_pkt => [:dff_lmq0, :din1]
  port :dff_lmq0_sel0 => [:dff_lmq0, :sel0]
  port :l2clk => [:dff_lmq0, :clk]
  port :dff_lmq0_en => [:dff_lmq0, :en]
  port :se => [:dff_lmq0, :se]
  port :dff_lmq0_scanin => [:dff_lmq0, :scan_in]
  port :siclk => [:dff_lmq0, :siclk]
  port :soclk => [:dff_lmq0, :soclk]
  port :pce_ov => [:dff_lmq0, :pce_ov]
  port :stop => [:dff_lmq0, :stop]
  port [:dff_lmq0, :dout] => :dff_lmq0_dout
  port [:dff_lmq0, :scan_out] => :dff_lmq0_scanout

  instance :dff_lmq1, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt1 => [:dff_lmq1, :din0]
  port :ld_miss_pkt => [:dff_lmq1, :din1]
  port :dff_lmq1_sel0 => [:dff_lmq1, :sel0]
  port :l2clk => [:dff_lmq1, :clk]
  port :dff_lmq1_en => [:dff_lmq1, :en]
  port :se => [:dff_lmq1, :se]
  port :dff_lmq1_scanin => [:dff_lmq1, :scan_in]
  port :siclk => [:dff_lmq1, :siclk]
  port :soclk => [:dff_lmq1, :soclk]
  port :pce_ov => [:dff_lmq1, :pce_ov]
  port :stop => [:dff_lmq1, :stop]
  port [:dff_lmq1, :dout] => :dff_lmq1_dout
  port [:dff_lmq1, :scan_out] => :dff_lmq1_scanout

  instance :dff_lmq2, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt2 => [:dff_lmq2, :din0]
  port :ld_miss_pkt => [:dff_lmq2, :din1]
  port :dff_lmq2_sel0 => [:dff_lmq2, :sel0]
  port :l2clk => [:dff_lmq2, :clk]
  port :dff_lmq2_en => [:dff_lmq2, :en]
  port :se => [:dff_lmq2, :se]
  port :dff_lmq2_scanin => [:dff_lmq2, :scan_in]
  port :siclk => [:dff_lmq2, :siclk]
  port :soclk => [:dff_lmq2, :soclk]
  port :pce_ov => [:dff_lmq2, :pce_ov]
  port :stop => [:dff_lmq2, :stop]
  port [:dff_lmq2, :dout] => :dff_lmq2_dout
  port [:dff_lmq2, :scan_out] => :dff_lmq2_scanout

  instance :dff_lmq3, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt3 => [:dff_lmq3, :din0]
  port :ld_miss_pkt => [:dff_lmq3, :din1]
  port :dff_lmq3_sel0 => [:dff_lmq3, :sel0]
  port :l2clk => [:dff_lmq3, :clk]
  port :dff_lmq3_en => [:dff_lmq3, :en]
  port :se => [:dff_lmq3, :se]
  port :dff_lmq3_scanin => [:dff_lmq3, :scan_in]
  port :siclk => [:dff_lmq3, :siclk]
  port :soclk => [:dff_lmq3, :soclk]
  port :pce_ov => [:dff_lmq3, :pce_ov]
  port :stop => [:dff_lmq3, :stop]
  port [:dff_lmq3, :dout] => :dff_lmq3_dout
  port [:dff_lmq3, :scan_out] => :dff_lmq3_scanout

  instance :dff_lmq4, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt4 => [:dff_lmq4, :din0]
  port :ld_miss_pkt => [:dff_lmq4, :din1]
  port :dff_lmq4_sel0 => [:dff_lmq4, :sel0]
  port :l2clk => [:dff_lmq4, :clk]
  port :dff_lmq4_en => [:dff_lmq4, :en]
  port :se => [:dff_lmq4, :se]
  port :dff_lmq4_scanin => [:dff_lmq4, :scan_in]
  port :siclk => [:dff_lmq4, :siclk]
  port :soclk => [:dff_lmq4, :soclk]
  port :pce_ov => [:dff_lmq4, :pce_ov]
  port :stop => [:dff_lmq4, :stop]
  port [:dff_lmq4, :dout] => :dff_lmq4_dout
  port [:dff_lmq4, :scan_out] => :dff_lmq4_scanout

  instance :dff_lmq5, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt5 => [:dff_lmq5, :din0]
  port :ld_miss_pkt => [:dff_lmq5, :din1]
  port :dff_lmq5_sel0 => [:dff_lmq5, :sel0]
  port :l2clk => [:dff_lmq5, :clk]
  port :dff_lmq5_en => [:dff_lmq5, :en]
  port :se => [:dff_lmq5, :se]
  port :dff_lmq5_scanin => [:dff_lmq5, :scan_in]
  port :siclk => [:dff_lmq5, :siclk]
  port :soclk => [:dff_lmq5, :soclk]
  port :pce_ov => [:dff_lmq5, :pce_ov]
  port :stop => [:dff_lmq5, :stop]
  port [:dff_lmq5, :dout] => :dff_lmq5_dout
  port [:dff_lmq5, :scan_out] => :dff_lmq5_scanout

  instance :dff_lmq6, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt6 => [:dff_lmq6, :din0]
  port :ld_miss_pkt => [:dff_lmq6, :din1]
  port :dff_lmq6_sel0 => [:dff_lmq6, :sel0]
  port :l2clk => [:dff_lmq6, :clk]
  port :dff_lmq6_en => [:dff_lmq6, :en]
  port :se => [:dff_lmq6, :se]
  port :dff_lmq6_scanin => [:dff_lmq6, :scan_in]
  port :siclk => [:dff_lmq6, :siclk]
  port :soclk => [:dff_lmq6, :soclk]
  port :pce_ov => [:dff_lmq6, :pce_ov]
  port :stop => [:dff_lmq6, :stop]
  port [:dff_lmq6, :dout] => :dff_lmq6_dout
  port [:dff_lmq6, :scan_out] => :dff_lmq6_scanout

  instance :dff_lmq7, LsuLmdDpMsffMacroMuxAopePorts2Stack64cWidth64
  port :rd_update_pkt7 => [:dff_lmq7, :din0]
  port :ld_miss_pkt => [:dff_lmq7, :din1]
  port :dff_lmq7_sel0 => [:dff_lmq7, :sel0]
  port :l2clk => [:dff_lmq7, :clk]
  port :dff_lmq7_en => [:dff_lmq7, :en]
  port :se => [:dff_lmq7, :se]
  port :dff_lmq7_scanin => [:dff_lmq7, :scan_in]
  port :siclk => [:dff_lmq7, :siclk]
  port :soclk => [:dff_lmq7, :soclk]
  port :pce_ov => [:dff_lmq7, :pce_ov]
  port :stop => [:dff_lmq7, :stop]
  port [:dff_lmq7, :dout] => :dff_lmq7_dout
  port [:dff_lmq7, :scan_out] => :dff_lmq7_scanout

  instance :asi_ld_buf, LsuLmdDpBuffMacroWidth8
  port :asi_ld_buf_din => [:asi_ld_buf, :din]
  port [:asi_ld_buf, :dout] => :asi_ld_buf_dout

  instance :asi_indet_buf, LsuLmdDpBuffMacroWidth8
  port :asi_indet_buf_din => [:asi_indet_buf, :din]
  port [:asi_indet_buf, :dout] => :asi_indet_buf_dout

  instance :xinval_indx_mx, LsuLmdDpMuxMacroMuxAodecPorts8Stack6lWidth6
  port :xinval_indx_mx_din0 => [:xinval_indx_mx, :din0]
  port :xinval_indx_mx_din1 => [:xinval_indx_mx, :din1]
  port :xinval_indx_mx_din2 => [:xinval_indx_mx, :din2]
  port :xinval_indx_mx_din3 => [:xinval_indx_mx, :din3]
  port :xinval_indx_mx_din4 => [:xinval_indx_mx, :din4]
  port :xinval_indx_mx_din5 => [:xinval_indx_mx, :din5]
  port :xinval_indx_mx_din6 => [:xinval_indx_mx, :din6]
  port :xinval_indx_mx_din7 => [:xinval_indx_mx, :din7]
  port :lsu_cpx_cpkt => [:xinval_indx_mx, :sel]
  port [:xinval_indx_mx, :dout] => :xinval_indx_mx_dout

  instance :xinval_indx_buf, LsuLmdDpBuffMacroStack6lWidth6
  port :ifu_ld_index => [:xinval_indx_buf, :din]
  port [:xinval_indx_buf, :dout] => :xinval_indx_buf_dout

  instance :cmp_sec_lo_0, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_0_din0 => [:cmp_sec_lo_0, :din0]
  port :cmp_sec_lo_0_din1 => [:cmp_sec_lo_0, :din1]
  port [:cmp_sec_lo_0, :dout] => :cmp_sec_lo_0_dout

  instance :cmp_sec_hi_0, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_0_din0 => [:cmp_sec_hi_0, :din0]
  port :cmp_sec_hi_0_din1 => [:cmp_sec_hi_0, :din1]
  port [:cmp_sec_hi_0, :dout] => :cmp_sec_hi_0_dout

  instance :cmp_sec_cmp_0, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_0_din0 => [:cmp_sec_cmp_0, :din0]
  port :cmp_sec_cmp_0_din1 => [:cmp_sec_cmp_0, :din1]
  port :cmp_sec_cmp_0_din2 => [:cmp_sec_cmp_0, :din2]
  port [:cmp_sec_cmp_0, :dout] => :cmp_sec_cmp_0_dout

  instance :cmp_sec_lo_1, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_1_din0 => [:cmp_sec_lo_1, :din0]
  port :cmp_sec_lo_1_din1 => [:cmp_sec_lo_1, :din1]
  port [:cmp_sec_lo_1, :dout] => :cmp_sec_lo_1_dout

  instance :cmp_sec_hi_1, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_1_din0 => [:cmp_sec_hi_1, :din0]
  port :cmp_sec_hi_1_din1 => [:cmp_sec_hi_1, :din1]
  port [:cmp_sec_hi_1, :dout] => :cmp_sec_hi_1_dout

  instance :cmp_sec_cmp_1, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_1_din0 => [:cmp_sec_cmp_1, :din0]
  port :cmp_sec_cmp_1_din1 => [:cmp_sec_cmp_1, :din1]
  port :cmp_sec_cmp_1_din2 => [:cmp_sec_cmp_1, :din2]
  port [:cmp_sec_cmp_1, :dout] => :cmp_sec_cmp_1_dout

  instance :cmp_sec_lo_2, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_2_din0 => [:cmp_sec_lo_2, :din0]
  port :cmp_sec_lo_2_din1 => [:cmp_sec_lo_2, :din1]
  port [:cmp_sec_lo_2, :dout] => :cmp_sec_lo_2_dout

  instance :cmp_sec_hi_2, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_2_din0 => [:cmp_sec_hi_2, :din0]
  port :cmp_sec_hi_2_din1 => [:cmp_sec_hi_2, :din1]
  port [:cmp_sec_hi_2, :dout] => :cmp_sec_hi_2_dout

  instance :cmp_sec_cmp_2, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_2_din0 => [:cmp_sec_cmp_2, :din0]
  port :cmp_sec_cmp_2_din1 => [:cmp_sec_cmp_2, :din1]
  port :cmp_sec_cmp_2_din2 => [:cmp_sec_cmp_2, :din2]
  port [:cmp_sec_cmp_2, :dout] => :cmp_sec_cmp_2_dout

  instance :cmp_sec_lo_3, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_3_din0 => [:cmp_sec_lo_3, :din0]
  port :cmp_sec_lo_3_din1 => [:cmp_sec_lo_3, :din1]
  port [:cmp_sec_lo_3, :dout] => :cmp_sec_lo_3_dout

  instance :cmp_sec_hi_3, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_3_din0 => [:cmp_sec_hi_3, :din0]
  port :cmp_sec_hi_3_din1 => [:cmp_sec_hi_3, :din1]
  port [:cmp_sec_hi_3, :dout] => :cmp_sec_hi_3_dout

  instance :cmp_sec_cmp_3, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_3_din0 => [:cmp_sec_cmp_3, :din0]
  port :cmp_sec_cmp_3_din1 => [:cmp_sec_cmp_3, :din1]
  port :cmp_sec_cmp_3_din2 => [:cmp_sec_cmp_3, :din2]
  port [:cmp_sec_cmp_3, :dout] => :cmp_sec_cmp_3_dout

  instance :cmp_sec_lo_4, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_4_din0 => [:cmp_sec_lo_4, :din0]
  port :cmp_sec_lo_4_din1 => [:cmp_sec_lo_4, :din1]
  port [:cmp_sec_lo_4, :dout] => :cmp_sec_lo_4_dout

  instance :cmp_sec_hi_4, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_4_din0 => [:cmp_sec_hi_4, :din0]
  port :cmp_sec_hi_4_din1 => [:cmp_sec_hi_4, :din1]
  port [:cmp_sec_hi_4, :dout] => :cmp_sec_hi_4_dout

  instance :cmp_sec_cmp_4, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_4_din0 => [:cmp_sec_cmp_4, :din0]
  port :cmp_sec_cmp_4_din1 => [:cmp_sec_cmp_4, :din1]
  port :cmp_sec_cmp_4_din2 => [:cmp_sec_cmp_4, :din2]
  port [:cmp_sec_cmp_4, :dout] => :cmp_sec_cmp_4_dout

  instance :cmp_sec_lo_5, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_5_din0 => [:cmp_sec_lo_5, :din0]
  port :cmp_sec_lo_5_din1 => [:cmp_sec_lo_5, :din1]
  port [:cmp_sec_lo_5, :dout] => :cmp_sec_lo_5_dout

  instance :cmp_sec_hi_5, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_5_din0 => [:cmp_sec_hi_5, :din0]
  port :cmp_sec_hi_5_din1 => [:cmp_sec_hi_5, :din1]
  port [:cmp_sec_hi_5, :dout] => :cmp_sec_hi_5_dout

  instance :cmp_sec_cmp_5, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_5_din0 => [:cmp_sec_cmp_5, :din0]
  port :cmp_sec_cmp_5_din1 => [:cmp_sec_cmp_5, :din1]
  port :cmp_sec_cmp_5_din2 => [:cmp_sec_cmp_5, :din2]
  port [:cmp_sec_cmp_5, :dout] => :cmp_sec_cmp_5_dout

  instance :cmp_sec_lo_6, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_6_din0 => [:cmp_sec_lo_6, :din0]
  port :cmp_sec_lo_6_din1 => [:cmp_sec_lo_6, :din1]
  port [:cmp_sec_lo_6, :dout] => :cmp_sec_lo_6_dout

  instance :cmp_sec_hi_6, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_6_din0 => [:cmp_sec_hi_6, :din0]
  port :cmp_sec_hi_6_din1 => [:cmp_sec_hi_6, :din1]
  port [:cmp_sec_hi_6, :dout] => :cmp_sec_hi_6_dout

  instance :cmp_sec_cmp_6, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_6_din0 => [:cmp_sec_cmp_6, :din0]
  port :cmp_sec_cmp_6_din1 => [:cmp_sec_cmp_6, :din1]
  port :cmp_sec_cmp_6_din2 => [:cmp_sec_cmp_6, :din2]
  port [:cmp_sec_cmp_6, :dout] => :cmp_sec_cmp_6_dout

  instance :cmp_sec_lo_7, LsuLmdDpCmpMacroWidth32
  port :cmp_sec_lo_7_din0 => [:cmp_sec_lo_7, :din0]
  port :cmp_sec_lo_7_din1 => [:cmp_sec_lo_7, :din1]
  port [:cmp_sec_lo_7, :dout] => :cmp_sec_lo_7_dout

  instance :cmp_sec_hi_7, LsuLmdDpCmpMacroWidth8
  port :cmp_sec_hi_7_din0 => [:cmp_sec_hi_7, :din0]
  port :cmp_sec_hi_7_din1 => [:cmp_sec_hi_7, :din1]
  port [:cmp_sec_hi_7, :dout] => :cmp_sec_hi_7_dout

  instance :cmp_sec_cmp_7, LsuLmdDpAndMacroPorts3Width1
  port :cmp_sec_cmp_7_din0 => [:cmp_sec_cmp_7, :din0]
  port :cmp_sec_cmp_7_din1 => [:cmp_sec_cmp_7, :din1]
  port :cmp_sec_cmp_7_din2 => [:cmp_sec_cmp_7, :din2]
  port [:cmp_sec_cmp_7, :dout] => :cmp_sec_cmp_7_dout

  instance :lmq_pcx_mux, LsuLmdDpMuxMacroMuxAonpePorts8Stack64cWidth51
  port :lmq_pcx_mux_din0 => [:lmq_pcx_mux, :din0]
  port :lmq_pcx_mux_sel0 => [:lmq_pcx_mux, :sel0]
  port :lmq_pcx_mux_din1 => [:lmq_pcx_mux, :din1]
  port :lmq_pcx_mux_sel1 => [:lmq_pcx_mux, :sel1]
  port :lmq_pcx_mux_din2 => [:lmq_pcx_mux, :din2]
  port :lmq_pcx_mux_sel2 => [:lmq_pcx_mux, :sel2]
  port :lmq_pcx_mux_din3 => [:lmq_pcx_mux, :din3]
  port :lmq_pcx_mux_sel3 => [:lmq_pcx_mux, :sel3]
  port :lmq_pcx_mux_din4 => [:lmq_pcx_mux, :din4]
  port :lmq_pcx_mux_sel4 => [:lmq_pcx_mux, :sel4]
  port :lmq_pcx_mux_din5 => [:lmq_pcx_mux, :din5]
  port :lmq_pcx_mux_sel5 => [:lmq_pcx_mux, :sel5]
  port :lmq_pcx_mux_din6 => [:lmq_pcx_mux, :din6]
  port :lmq_pcx_mux_sel6 => [:lmq_pcx_mux, :sel6]
  port :lmq_pcx_mux_din7 => [:lmq_pcx_mux, :din7]
  port :lmq_pcx_mux_sel7 => [:lmq_pcx_mux, :sel7]
  port [:lmq_pcx_mux, :dout] => :lmq_pcx_mux_dout

  instance :lmq_pcx_buf, LsuLmdDpBuffMacroStack64cWidth51
  port :lmq_pcx_buf_din => [:lmq_pcx_buf, :din]
  port [:lmq_pcx_buf, :dout] => :lmq_pcx_buf_dout

  instance :bld_addr_mux, LsuLmdDpMuxMacroBuffselNoneMuxAonpePorts2Stack64cWidth2
  port :lmc_bld_addr54 => [:bld_addr_mux, :din0]
  port :lmc_bld_req => [:bld_addr_mux, :sel0]
  port :pcx_addr => [:bld_addr_mux, :din1]
  port :lmc_bld_req_ => [:bld_addr_mux, :sel1]
  port [:bld_addr_mux, :dout] => :bld_addr_mux_dout

  instance :lmq_data_mux_e, LsuLmdDpMuxMacroDbuff32xDmux4xMuxAonpePorts8Stack64cWidth15
  port :lmq_data_mux_e_din0 => [:lmq_data_mux_e, :din0]
  port :lmq_data_mux_e_sel0 => [:lmq_data_mux_e, :sel0]
  port :lmq_data_mux_e_din1 => [:lmq_data_mux_e, :din1]
  port :lmq_data_mux_e_sel1 => [:lmq_data_mux_e, :sel1]
  port :lmq_data_mux_e_din2 => [:lmq_data_mux_e, :din2]
  port :lmq_data_mux_e_sel2 => [:lmq_data_mux_e, :sel2]
  port :lmq_data_mux_e_din3 => [:lmq_data_mux_e, :din3]
  port :lmq_data_mux_e_sel3 => [:lmq_data_mux_e, :sel3]
  port :lmq_data_mux_e_din4 => [:lmq_data_mux_e, :din4]
  port :lmq_data_mux_e_sel4 => [:lmq_data_mux_e, :sel4]
  port :lmq_data_mux_e_din5 => [:lmq_data_mux_e, :din5]
  port :lmq_data_mux_e_sel5 => [:lmq_data_mux_e, :sel5]
  port :lmq_data_mux_e_din6 => [:lmq_data_mux_e, :din6]
  port :lmq_data_mux_e_sel6 => [:lmq_data_mux_e, :sel6]
  port :lmq_data_mux_e_din7 => [:lmq_data_mux_e, :din7]
  port :lmq_data_mux_e_sel7 => [:lmq_data_mux_e, :sel7]
  port [:lmq_data_mux_e, :dout] => :lmq_data_mux_e_dout

  instance :lmq_mux_e, LsuLmdDpMuxMacroMuxAodecPorts8Width45
  port :lmq0_or_diag => [:lmq_mux_e, :din0]
  port :lmq_mux_e_din1 => [:lmq_mux_e, :din1]
  port :lmq_mux_e_din2 => [:lmq_mux_e, :din2]
  port :lmq_mux_e_din3 => [:lmq_mux_e, :din3]
  port :lmq_mux_e_din4 => [:lmq_mux_e, :din4]
  port :lmq_mux_e_din5 => [:lmq_mux_e, :din5]
  port :lmq_mux_e_din6 => [:lmq_mux_e, :din6]
  port :lmq_mux_e_din7 => [:lmq_mux_e, :din7]
  port :cid_tid => [:lmq_mux_e, :sel]
  port [:lmq_mux_e, :dout] => :lmq_mux_e_dout

  instance :bist_mx, LsuLmdDpMuxMacroLeft11MuxAopePorts2Stack64cWidth29
  port :bist_mx_din0 => [:bist_mx, :din0]
  port :diag_data_w_buf => [:bist_mx, :din1]
  port :lmc_mbi_run => [:bist_mx, :sel0]
  port [:bist_mx, :dout] => :bist_mx_dout

  instance :diag_mx, LsuLmdDpMuxMacroLeft3MuxAopePorts2Stack64cWidth40
  port :diag_mx_din0 => [:diag_mx, :din0]
  port :diag_mx_din1 => [:diag_mx, :din1]
  port :lmc_bist_or_diag_e => [:diag_mx, :sel0]
  port [:diag_mx, :dout] => :diag_mx_dout

  instance :lmq_buf_e, LsuLmdDpBuffMacroWidth45
  port :lmd_muxdata_e => [:lmq_buf_e, :din]
  port [:lmq_buf_e, :dout] => :lmq_buf_e_dout

  instance :dff_lmq_data_m, LsuLmdDpMsffMacroStack64cWidth25
  port :dff_lmq_data_m_din => [:dff_lmq_data_m, :din]
  port :l2clk => [:dff_lmq_data_m, :clk]
  port :dff_lmq_data_m_en => [:dff_lmq_data_m, :en]
  port :se => [:dff_lmq_data_m, :se]
  port :dff_lmq_data_m_scanin => [:dff_lmq_data_m, :scan_in]
  port :siclk => [:dff_lmq_data_m, :siclk]
  port :soclk => [:dff_lmq_data_m, :soclk]
  port :pce_ov => [:dff_lmq_data_m, :pce_ov]
  port :stop => [:dff_lmq_data_m, :stop]
  port [:dff_lmq_data_m, :dout] => :dff_lmq_data_m_dout
  port [:dff_lmq_data_m, :scan_out] => :dff_lmq_data_m_scanout

  instance :st_data_buf, LsuLmdDpBuffMacroRep1Width64
  port :sbd_st_data_b => [:st_data_buf, :din]
  port [:st_data_buf, :dout] => :st_data_buf_dout

  instance :buf_stb_ram_data, LsuLmdDpBuffMacroRep1Width64
  port :stb_ram_data => [:buf_stb_ram_data, :din]
  port [:buf_stb_ram_data, :dout] => :buf_stb_ram_data_dout

  instance :buf_stb_asi_data, LsuLmdDpBuffMacroRep1Width64
  port :stb_ldxa_asi_data_w => [:buf_stb_asi_data, :din]
  port [:buf_stb_asi_data, :dout] => :buf_stb_asi_data_dout

  instance :buf_ard_pid_data, LsuLmdDpBuffMacroRep1Width64
  port :ard_pid_data => [:buf_ard_pid_data, :din]
  port [:buf_ard_pid_data, :dout] => :buf_ard_pid_data_dout

  instance :buf_dcs_asi_data, LsuLmdDpBuffMacroRep1Width64
  port :dcs_ldxa_asi_data_w => [:buf_dcs_asi_data, :din]
  port [:buf_dcs_asi_data, :dout] => :buf_dcs_asi_data_dout

  instance :dff_ldbyp0, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp0, :din0]
  port :dff_ldbyp0_sel0 => [:dff_ldbyp0, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp0, :din1]
  port :dff_ldbyp0_sel1 => [:dff_ldbyp0, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp0, :din2]
  port :dff_ldbyp0_sel2 => [:dff_ldbyp0, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp0, :din3]
  port :dff_ldbyp0_sel3 => [:dff_ldbyp0, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp0, :din4]
  port :dff_ldbyp0_sel4 => [:dff_ldbyp0, :sel4]
  port :l2clk => [:dff_ldbyp0, :clk]
  port :dff_ldbyp0_en => [:dff_ldbyp0, :en]
  port :se => [:dff_ldbyp0, :se]
  port :dff_ldbyp0_scanin => [:dff_ldbyp0, :scan_in]
  port :siclk => [:dff_ldbyp0, :siclk]
  port :soclk => [:dff_ldbyp0, :soclk]
  port :pce_ov => [:dff_ldbyp0, :pce_ov]
  port :stop => [:dff_ldbyp0, :stop]
  port [:dff_ldbyp0, :dout] => :dff_ldbyp0_dout
  port [:dff_ldbyp0, :scan_out] => :dff_ldbyp0_scanout

  instance :dff_ldbyp1, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp1, :din0]
  port :dff_ldbyp1_sel0 => [:dff_ldbyp1, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp1, :din1]
  port :dff_ldbyp1_sel1 => [:dff_ldbyp1, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp1, :din2]
  port :dff_ldbyp1_sel2 => [:dff_ldbyp1, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp1, :din3]
  port :dff_ldbyp1_sel3 => [:dff_ldbyp1, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp1, :din4]
  port :dff_ldbyp1_sel4 => [:dff_ldbyp1, :sel4]
  port :l2clk => [:dff_ldbyp1, :clk]
  port :dff_ldbyp1_en => [:dff_ldbyp1, :en]
  port :se => [:dff_ldbyp1, :se]
  port :dff_ldbyp1_scanin => [:dff_ldbyp1, :scan_in]
  port :siclk => [:dff_ldbyp1, :siclk]
  port :soclk => [:dff_ldbyp1, :soclk]
  port :pce_ov => [:dff_ldbyp1, :pce_ov]
  port :stop => [:dff_ldbyp1, :stop]
  port [:dff_ldbyp1, :dout] => :dff_ldbyp1_dout
  port [:dff_ldbyp1, :scan_out] => :dff_ldbyp1_scanout

  instance :dff_ldbyp2, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp2, :din0]
  port :dff_ldbyp2_sel0 => [:dff_ldbyp2, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp2, :din1]
  port :dff_ldbyp2_sel1 => [:dff_ldbyp2, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp2, :din2]
  port :dff_ldbyp2_sel2 => [:dff_ldbyp2, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp2, :din3]
  port :dff_ldbyp2_sel3 => [:dff_ldbyp2, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp2, :din4]
  port :dff_ldbyp2_sel4 => [:dff_ldbyp2, :sel4]
  port :l2clk => [:dff_ldbyp2, :clk]
  port :dff_ldbyp2_en => [:dff_ldbyp2, :en]
  port :se => [:dff_ldbyp2, :se]
  port :dff_ldbyp2_scanin => [:dff_ldbyp2, :scan_in]
  port :siclk => [:dff_ldbyp2, :siclk]
  port :soclk => [:dff_ldbyp2, :soclk]
  port :pce_ov => [:dff_ldbyp2, :pce_ov]
  port :stop => [:dff_ldbyp2, :stop]
  port [:dff_ldbyp2, :dout] => :dff_ldbyp2_dout
  port [:dff_ldbyp2, :scan_out] => :dff_ldbyp2_scanout

  instance :dff_ldbyp3, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp3, :din0]
  port :dff_ldbyp3_sel0 => [:dff_ldbyp3, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp3, :din1]
  port :dff_ldbyp3_sel1 => [:dff_ldbyp3, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp3, :din2]
  port :dff_ldbyp3_sel2 => [:dff_ldbyp3, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp3, :din3]
  port :dff_ldbyp3_sel3 => [:dff_ldbyp3, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp3, :din4]
  port :dff_ldbyp3_sel4 => [:dff_ldbyp3, :sel4]
  port :l2clk => [:dff_ldbyp3, :clk]
  port :dff_ldbyp3_en => [:dff_ldbyp3, :en]
  port :se => [:dff_ldbyp3, :se]
  port :dff_ldbyp3_scanin => [:dff_ldbyp3, :scan_in]
  port :siclk => [:dff_ldbyp3, :siclk]
  port :soclk => [:dff_ldbyp3, :soclk]
  port :pce_ov => [:dff_ldbyp3, :pce_ov]
  port :stop => [:dff_ldbyp3, :stop]
  port [:dff_ldbyp3, :dout] => :dff_ldbyp3_dout
  port [:dff_ldbyp3, :scan_out] => :dff_ldbyp3_scanout

  instance :dff_ldbyp4, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp4, :din0]
  port :dff_ldbyp4_sel0 => [:dff_ldbyp4, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp4, :din1]
  port :dff_ldbyp4_sel1 => [:dff_ldbyp4, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp4, :din2]
  port :dff_ldbyp4_sel2 => [:dff_ldbyp4, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp4, :din3]
  port :dff_ldbyp4_sel3 => [:dff_ldbyp4, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp4, :din4]
  port :dff_ldbyp4_sel4 => [:dff_ldbyp4, :sel4]
  port :l2clk => [:dff_ldbyp4, :clk]
  port :dff_ldbyp4_en => [:dff_ldbyp4, :en]
  port :se => [:dff_ldbyp4, :se]
  port :dff_ldbyp4_scanin => [:dff_ldbyp4, :scan_in]
  port :siclk => [:dff_ldbyp4, :siclk]
  port :soclk => [:dff_ldbyp4, :soclk]
  port :pce_ov => [:dff_ldbyp4, :pce_ov]
  port :stop => [:dff_ldbyp4, :stop]
  port [:dff_ldbyp4, :dout] => :dff_ldbyp4_dout
  port [:dff_ldbyp4, :scan_out] => :dff_ldbyp4_scanout

  instance :dff_ldbyp5, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp5, :din0]
  port :dff_ldbyp5_sel0 => [:dff_ldbyp5, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp5, :din1]
  port :dff_ldbyp5_sel1 => [:dff_ldbyp5, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp5, :din2]
  port :dff_ldbyp5_sel2 => [:dff_ldbyp5, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp5, :din3]
  port :dff_ldbyp5_sel3 => [:dff_ldbyp5, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp5, :din4]
  port :dff_ldbyp5_sel4 => [:dff_ldbyp5, :sel4]
  port :l2clk => [:dff_ldbyp5, :clk]
  port :dff_ldbyp5_en => [:dff_ldbyp5, :en]
  port :se => [:dff_ldbyp5, :se]
  port :dff_ldbyp5_scanin => [:dff_ldbyp5, :scan_in]
  port :siclk => [:dff_ldbyp5, :siclk]
  port :soclk => [:dff_ldbyp5, :soclk]
  port :pce_ov => [:dff_ldbyp5, :pce_ov]
  port :stop => [:dff_ldbyp5, :stop]
  port [:dff_ldbyp5, :dout] => :dff_ldbyp5_dout
  port [:dff_ldbyp5, :scan_out] => :dff_ldbyp5_scanout

  instance :dff_ldbyp6, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp6, :din0]
  port :dff_ldbyp6_sel0 => [:dff_ldbyp6, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp6, :din1]
  port :dff_ldbyp6_sel1 => [:dff_ldbyp6, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp6, :din2]
  port :dff_ldbyp6_sel2 => [:dff_ldbyp6, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp6, :din3]
  port :dff_ldbyp6_sel3 => [:dff_ldbyp6, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp6, :din4]
  port :dff_ldbyp6_sel4 => [:dff_ldbyp6, :sel4]
  port :l2clk => [:dff_ldbyp6, :clk]
  port :dff_ldbyp6_en => [:dff_ldbyp6, :en]
  port :se => [:dff_ldbyp6, :se]
  port :dff_ldbyp6_scanin => [:dff_ldbyp6, :scan_in]
  port :siclk => [:dff_ldbyp6, :siclk]
  port :soclk => [:dff_ldbyp6, :soclk]
  port :pce_ov => [:dff_ldbyp6, :pce_ov]
  port :stop => [:dff_ldbyp6, :stop]
  port [:dff_ldbyp6, :dout] => :dff_ldbyp6_dout
  port [:dff_ldbyp6, :scan_out] => :dff_ldbyp6_scanout

  instance :dff_ldbyp7, LsuLmdDpMsffMacroMuxAonpePorts5Stack64cWidth64
  port :st_data_b => [:dff_ldbyp7, :din0]
  port :dff_ldbyp7_sel0 => [:dff_ldbyp7, :sel0]
  port :ard_pid_data_buf => [:dff_ldbyp7, :din1]
  port :dff_ldbyp7_sel1 => [:dff_ldbyp7, :sel1]
  port :stb_ram_data_buf => [:dff_ldbyp7, :din2]
  port :dff_ldbyp7_sel2 => [:dff_ldbyp7, :sel2]
  port :dcs_ldxa_asi_data_w_buf => [:dff_ldbyp7, :din3]
  port :dff_ldbyp7_sel3 => [:dff_ldbyp7, :sel3]
  port :stb_ldxa_asi_data_w_buf => [:dff_ldbyp7, :din4]
  port :dff_ldbyp7_sel4 => [:dff_ldbyp7, :sel4]
  port :l2clk => [:dff_ldbyp7, :clk]
  port :dff_ldbyp7_en => [:dff_ldbyp7, :en]
  port :se => [:dff_ldbyp7, :se]
  port :dff_ldbyp7_scanin => [:dff_ldbyp7, :scan_in]
  port :siclk => [:dff_ldbyp7, :siclk]
  port :soclk => [:dff_ldbyp7, :soclk]
  port :pce_ov => [:dff_ldbyp7, :pce_ov]
  port :stop => [:dff_ldbyp7, :stop]
  port [:dff_ldbyp7, :dout] => :dff_ldbyp7_dout
  port [:dff_ldbyp7, :scan_out] => :dff_ldbyp7_scanout

  instance :ldbyp_data_mux, LsuLmdDpMuxMacroDmux4xMuxAonpePorts8Stack64cWidth64
  port :lmq0_bypass_data => [:ldbyp_data_mux, :din0]
  port :ldbyp_data_mux_sel0 => [:ldbyp_data_mux, :sel0]
  port :lmq1_bypass_data => [:ldbyp_data_mux, :din1]
  port :ldbyp_data_mux_sel1 => [:ldbyp_data_mux, :sel1]
  port :lmq2_bypass_data => [:ldbyp_data_mux, :din2]
  port :ldbyp_data_mux_sel2 => [:ldbyp_data_mux, :sel2]
  port :lmq3_bypass_data => [:ldbyp_data_mux, :din3]
  port :ldbyp_data_mux_sel3 => [:ldbyp_data_mux, :sel3]
  port :lmq4_bypass_data => [:ldbyp_data_mux, :din4]
  port :ldbyp_data_mux_sel4 => [:ldbyp_data_mux, :sel4]
  port :lmq5_bypass_data => [:ldbyp_data_mux, :din5]
  port :ldbyp_data_mux_sel5 => [:ldbyp_data_mux, :sel5]
  port :lmq6_bypass_data => [:ldbyp_data_mux, :din6]
  port :ldbyp_data_mux_sel6 => [:ldbyp_data_mux, :sel6]
  port :lmq7_bypass_data => [:ldbyp_data_mux, :din7]
  port :ldbyp_data_mux_sel7 => [:ldbyp_data_mux, :sel7]
  port [:ldbyp_data_mux, :dout] => :ldbyp_data_mux_dout

  instance :ldbyp_data_buf, LsuLmdDpBuffMacroRep1Stack64cWidth64
  port :bypass_data_m => [:ldbyp_data_buf, :din]
  port [:ldbyp_data_buf, :dout] => :ldbyp_data_buf_dout

  instance :dff_st_data_w, LsuLmdDpMsffMacroWidth64
  port :st_data_b => [:dff_st_data_w, :din]
  port :l2clk => [:dff_st_data_w, :clk]
  port :dcc_cache_diag_wr_b => [:dff_st_data_w, :en]
  port :se => [:dff_st_data_w, :se]
  port :dff_st_data_w_scanin => [:dff_st_data_w, :scan_in]
  port :siclk => [:dff_st_data_w, :siclk]
  port :soclk => [:dff_st_data_w, :soclk]
  port :pce_ov => [:dff_st_data_w, :pce_ov]
  port :stop => [:dff_st_data_w, :stop]
  port [:dff_st_data_w, :dout] => :dff_st_data_w_dout
  port [:dff_st_data_w, :scan_out] => :dff_st_data_w_scanout

  instance :diag_data_buf, LsuLmdDpBuffMacroLeft11Rep1Stack64cWidth29
  port :diag_data_buf_din => [:diag_data_buf, :din]
  port [:diag_data_buf, :dout] => :diag_data_buf_dout

  instance :mx_fill_data_hi, LsuLmdDpMuxMacroMuxAopePorts3Width64
  port :diag_data_w => [:mx_fill_data_hi, :din0]
  port :mx_fill_data_hi_din1 => [:mx_fill_data_hi, :din1]
  port :mx_fill_data_hi_din2 => [:mx_fill_data_hi, :din2]
  port :cic_diag_data_sel_e => [:mx_fill_data_hi, :sel0]
  port :cid_st_data_sel => [:mx_fill_data_hi, :sel1]
  port [:mx_fill_data_hi, :dout] => :mx_fill_data_hi_dout

  instance :buf_fill_data_hi, LsuLmdDpBuffMacroRep1Width64
  port :buf_fill_data_hi_din => [:buf_fill_data_hi, :din]
  port [:buf_fill_data_hi, :dout] => :buf_fill_data_hi_dout

  instance :mx_fill_data_lo, LsuLmdDpMuxMacroMuxAopePorts2Width64
  port :diag_data_w => [:mx_fill_data_lo, :din0]
  port :mx_fill_data_lo_din1 => [:mx_fill_data_lo, :din1]
  port :cic_diag_data_sel_e => [:mx_fill_data_lo, :sel0]
  port [:mx_fill_data_lo, :dout] => :mx_fill_data_lo_dout

  instance :buf_fill_data_lo, LsuLmdDpBuffMacroRep1Width64
  port :buf_fill_data_lo_din => [:buf_fill_data_lo, :din]
  port [:buf_fill_data_lo, :dout] => :buf_fill_data_lo_dout

  instance :byp_half_sel, LsuLmdDpMsffMacroMuxAopePorts2Width64
  port :byp_half_sel_din0 => [:byp_half_sel, :din0]
  port :byp_half_sel_din1 => [:byp_half_sel, :din1]
  port :lmc_byp_data_hi => [:byp_half_sel, :sel0]
  port :l2clk => [:byp_half_sel, :clk]
  port :lmc_byp_data_enable => [:byp_half_sel, :en]
  port :se => [:byp_half_sel, :se]
  port :byp_half_sel_scanin => [:byp_half_sel, :scan_in]
  port :siclk => [:byp_half_sel, :siclk]
  port :soclk => [:byp_half_sel, :soclk]
  port :pce_ov => [:byp_half_sel, :pce_ov]
  port :stop => [:byp_half_sel, :stop]
  port [:byp_half_sel, :dout] => :byp_half_sel_dout
  port [:byp_half_sel, :scan_out] => :byp_half_sel_scanout

  instance :int_buf, LsuLmdDpBuffMacroWidth11
  port :int_buf_din => [:int_buf, :din]
  port [:int_buf, :dout] => :int_buf_dout

  instance :stgb_l2fd, LsuLmdDpMuxMacroMuxPgpePorts2Width64
  port :fill_data_m => [:stgb_l2fd, :din0]
  port :lmd_bypass_data_m => [:stgb_l2fd, :din1]
  port :dcc_l2fill_vld_m => [:stgb_l2fd, :sel0]
  port [:stgb_l2fd, :dout] => :stgb_l2fd_dout

  instance :msb_buf, LsuLmdDpBuffMacroWidth8
  port :msb_buf_din => [:msb_buf, :din]
  port [:msb_buf, :dout] => :msb_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    lsu_va_b_unused <= lsu_va_b[12..11]
    ctl_unused <= dcc_ld_miss_ctl[3]
    rd_update_pkt0 <= cat(lmq0_pkt[63..53], rd0_plus1, lmq0_pkt[49..0])
    rd_update_pkt1 <= cat(lmq1_pkt[63..53], rd1_plus1, lmq1_pkt[49..0])
    rd_update_pkt2 <= cat(lmq2_pkt[63..53], rd2_plus1, lmq2_pkt[49..0])
    rd_update_pkt3 <= cat(lmq3_pkt[63..53], rd3_plus1, lmq3_pkt[49..0])
    rd_update_pkt4 <= cat(lmq4_pkt[63..53], rd4_plus1, lmq4_pkt[49..0])
    rd_update_pkt5 <= cat(lmq5_pkt[63..53], rd5_plus1, lmq5_pkt[49..0])
    rd_update_pkt6 <= cat(lmq6_pkt[63..53], rd6_plus1, lmq6_pkt[49..0])
    rd_update_pkt7 <= cat(lmq7_pkt[63..53], rd7_plus1, lmq7_pkt[49..0])
    cmp_addr <= ld_addr_b[39..4]
    lmd_pcx_rqtyp <= lmd_pcx_pkt[46..44]
    lmd_pcx_nc <= lmd_pcx_pkt[43]
    lmd_pcx_pref <= lmd_pcx_pkt[42]
    lmd_pcx_rway <= lmd_pcx_pkt[41..40]
    lmd_pcx_addr <= lmd_pcx_pkt[39..0]
    lmd_asi_type <= lmd_pcx_pkt[49..48]
    lmd_ldbl <= lmd_pcx_pkt[49]
    lmd_asi_asi <= lmd_pcx_pkt[47..40]
    lmd_sz_b1 <= lmd_pcx_pkt[48]
    lmd_sz_b0 <= lmd_pcx_pkt[47]
    lmd_addrb2 <= lmd_pcx_pkt[2]
    dff_lmq0_scanin <= scan_in
    dff_lmq1_scanin <= dff_lmq0_scanout
    dff_lmq2_scanin <= dff_lmq1_scanout
    dff_lmq3_scanin <= dff_lmq2_scanout
    dff_lmq4_scanin <= dff_lmq3_scanout
    dff_lmq5_scanin <= dff_lmq4_scanout
    dff_lmq6_scanin <= dff_lmq5_scanout
    dff_lmq7_scanin <= dff_lmq6_scanout
    dff_lmq_data_m_scanin <= dff_lmq7_scanout
    dff_ldbyp0_scanin <= dff_lmq_data_m_scanout
    dff_ldbyp1_scanin <= dff_ldbyp0_scanout
    dff_ldbyp2_scanin <= dff_ldbyp1_scanout
    dff_ldbyp3_scanin <= dff_ldbyp2_scanout
    dff_ldbyp4_scanin <= dff_ldbyp3_scanout
    dff_ldbyp5_scanin <= dff_ldbyp4_scanout
    dff_ldbyp6_scanin <= dff_ldbyp5_scanout
    dff_ldbyp7_scanin <= dff_ldbyp6_scanout
    dff_st_data_w_scanin <= dff_ldbyp7_scanout
    byp_half_sel_scanin <= dff_st_data_w_scanout
    scan_out <= byp_half_sel_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    ld_addr_buf_din <= cat(stb_st_addr_b, sbd_st_addr_b, lsu_va_b[10..0])
    ld_addr_b <= ld_addr_buf_dout
    miss_pkt_buf_din <= cat(
      dcc_perr_enc_b, wrtag_parity_b, dcc_ld_miss_ctl[20..4], lmc_lmd_ncache_b, dcc_ld_miss_ctl[2..0]
    )
    wrtag_prty_din <= cat(ld_addr_b[39..32], lit(0, width: 3), ld_addr_b[31..11])
    rd_incr0_din <= cat(
      lmq7_pkt[50], lmq6_pkt[50], lmq5_pkt[50], lmq4_pkt[50], lmq3_pkt[50], lmq2_pkt[50],
      lmq1_pkt[50], lmq0_pkt[50]
    )
    rd_incr1_din0 <= cat(
      lmq7_pkt[50], lmq6_pkt[50], lmq5_pkt[50], lmq4_pkt[50], lmq3_pkt[50], lmq2_pkt[50],
      lmq1_pkt[50], lmq0_pkt[50]
    )
    rd_incr1_din1 <= cat(
      lmq7_pkt[51], lmq6_pkt[51], lmq5_pkt[51], lmq4_pkt[51], lmq3_pkt[51], lmq2_pkt[51],
      lmq1_pkt[51], lmq0_pkt[51]
    )
    rd_incr2_0_din0 <= lmq0_pkt[50]
    rd_incr2_0_sel0 <= lmq0_pkt[51]
    rd_incr2_0_din1 <= lmq0_pkt[52]
    rd_incr2_0_sel1 <= lit(1, width: 1)
    rd_incr2_1_din0 <= lmq1_pkt[50]
    rd_incr2_1_sel0 <= lmq1_pkt[51]
    rd_incr2_1_din1 <= lmq1_pkt[52]
    rd_incr2_1_sel1 <= lit(1, width: 1)
    rd_incr2_2_din0 <= lmq2_pkt[50]
    rd_incr2_2_sel0 <= lmq2_pkt[51]
    rd_incr2_2_din1 <= lmq2_pkt[52]
    rd_incr2_2_sel1 <= lit(1, width: 1)
    rd_incr2_3_din0 <= lmq3_pkt[50]
    rd_incr2_3_sel0 <= lmq3_pkt[51]
    rd_incr2_3_din1 <= lmq3_pkt[52]
    rd_incr2_3_sel1 <= lit(1, width: 1)
    rd_incr2_4_din0 <= lmq4_pkt[50]
    rd_incr2_4_sel0 <= lmq4_pkt[51]
    rd_incr2_4_din1 <= lmq4_pkt[52]
    rd_incr2_4_sel1 <= lit(1, width: 1)
    rd_incr2_5_din0 <= lmq5_pkt[50]
    rd_incr2_5_sel0 <= lmq5_pkt[51]
    rd_incr2_5_din1 <= lmq5_pkt[52]
    rd_incr2_5_sel1 <= lit(1, width: 1)
    rd_incr2_6_din0 <= lmq6_pkt[50]
    rd_incr2_6_sel0 <= lmq6_pkt[51]
    rd_incr2_6_din1 <= lmq6_pkt[52]
    rd_incr2_6_sel1 <= lit(1, width: 1)
    rd_incr2_7_din0 <= lmq7_pkt[50]
    rd_incr2_7_sel0 <= lmq7_pkt[51]
    rd_incr2_7_din1 <= lmq7_pkt[52]
    rd_incr2_7_sel1 <= lit(1, width: 1)
    dff_lmq0_sel0 <= lmc_rd_update[0]
    dff_lmq0_en <= lmc_lmq_enable_b[0]
    lmq0_pkt <= dff_lmq0_dout
    dff_lmq1_sel0 <= lmc_rd_update[1]
    dff_lmq1_en <= lmc_lmq_enable_b[1]
    lmq1_pkt <= dff_lmq1_dout
    dff_lmq2_sel0 <= lmc_rd_update[2]
    dff_lmq2_en <= lmc_lmq_enable_b[2]
    lmq2_pkt <= dff_lmq2_dout
    dff_lmq3_sel0 <= lmc_rd_update[3]
    dff_lmq3_en <= lmc_lmq_enable_b[3]
    lmq3_pkt <= dff_lmq3_dout
    dff_lmq4_sel0 <= lmc_rd_update[4]
    dff_lmq4_en <= lmc_lmq_enable_b[4]
    lmq4_pkt <= dff_lmq4_dout
    dff_lmq5_sel0 <= lmc_rd_update[5]
    dff_lmq5_en <= lmc_lmq_enable_b[5]
    lmq5_pkt <= dff_lmq5_dout
    dff_lmq6_sel0 <= lmc_rd_update[6]
    dff_lmq6_en <= lmc_lmq_enable_b[6]
    lmq6_pkt <= dff_lmq6_dout
    dff_lmq7_sel0 <= lmc_rd_update[7]
    dff_lmq7_en <= lmc_lmq_enable_b[7]
    lmq7_pkt <= dff_lmq7_dout
    asi_ld_buf_din <= cat(
      lmq7_pkt[60], lmq6_pkt[60], lmq5_pkt[60], lmq4_pkt[60], lmq3_pkt[60], lmq2_pkt[60],
      lmq1_pkt[60], lmq0_pkt[60]
    )
    lmd_asi_ld <= asi_ld_buf_dout
    asi_indet_buf_din <= cat(
      lmq7_pkt[56], lmq6_pkt[56], lmq5_pkt[56], lmq4_pkt[56], lmq3_pkt[56], lmq2_pkt[56],
      lmq1_pkt[56], lmq0_pkt[56]
    )
    lmd_asi_indet <= asi_indet_buf_dout
    xinval_indx_mx_din0 <= lmq0_pkt[10..5]
    xinval_indx_mx_din1 <= lmq1_pkt[10..5]
    xinval_indx_mx_din2 <= lmq2_pkt[10..5]
    xinval_indx_mx_din3 <= lmq3_pkt[10..5]
    xinval_indx_mx_din4 <= lmq4_pkt[10..5]
    xinval_indx_mx_din5 <= lmq5_pkt[10..5]
    xinval_indx_mx_din6 <= lmq6_pkt[10..5]
    xinval_indx_mx_din7 <= lmq7_pkt[10..5]
    ifu_ld_index <= xinval_indx_mx_dout
    lsu_ifu_ld_index <= xinval_indx_buf_dout
    cmp_sec_lo_0_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_0_din1 <= cat(lit(0, width: 4), lmq0_pkt[31..4])
    cmp_sec_hi_0_din0 <= cmp_addr[35..28]
    cmp_sec_hi_0_din1 <= lmq0_pkt[39..32]
    cmp_sec_cmp_0_din0 <= cmp_sec_lo_0_dout
    cmp_sec_cmp_0_din1 <= cmp_sec_hi_0_dout
    cmp_sec_cmp_0_din2 <= lmc_ld_unfilled[0]
    cmp_sec_lo_1_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_1_din1 <= cat(lit(0, width: 4), lmq1_pkt[31..4])
    cmp_sec_hi_1_din0 <= cmp_addr[35..28]
    cmp_sec_hi_1_din1 <= lmq1_pkt[39..32]
    cmp_sec_cmp_1_din0 <= cmp_sec_lo_1_dout
    cmp_sec_cmp_1_din1 <= cmp_sec_hi_1_dout
    cmp_sec_cmp_1_din2 <= lmc_ld_unfilled[1]
    cmp_sec_lo_2_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_2_din1 <= cat(lit(0, width: 4), lmq2_pkt[31..4])
    cmp_sec_hi_2_din0 <= cmp_addr[35..28]
    cmp_sec_hi_2_din1 <= lmq2_pkt[39..32]
    cmp_sec_cmp_2_din0 <= cmp_sec_lo_2_dout
    cmp_sec_cmp_2_din1 <= cmp_sec_hi_2_dout
    cmp_sec_cmp_2_din2 <= lmc_ld_unfilled[2]
    cmp_sec_lo_3_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_3_din1 <= cat(lit(0, width: 4), lmq3_pkt[31..4])
    cmp_sec_hi_3_din0 <= cmp_addr[35..28]
    cmp_sec_hi_3_din1 <= lmq3_pkt[39..32]
    cmp_sec_cmp_3_din0 <= cmp_sec_lo_3_dout
    cmp_sec_cmp_3_din1 <= cmp_sec_hi_3_dout
    cmp_sec_cmp_3_din2 <= lmc_ld_unfilled[3]
    cmp_sec_lo_4_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_4_din1 <= cat(lit(0, width: 4), lmq4_pkt[31..4])
    cmp_sec_hi_4_din0 <= cmp_addr[35..28]
    cmp_sec_hi_4_din1 <= lmq4_pkt[39..32]
    cmp_sec_cmp_4_din0 <= cmp_sec_lo_4_dout
    cmp_sec_cmp_4_din1 <= cmp_sec_hi_4_dout
    cmp_sec_cmp_4_din2 <= lmc_ld_unfilled[4]
    cmp_sec_lo_5_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_5_din1 <= cat(lit(0, width: 4), lmq5_pkt[31..4])
    cmp_sec_hi_5_din0 <= cmp_addr[35..28]
    cmp_sec_hi_5_din1 <= lmq5_pkt[39..32]
    cmp_sec_cmp_5_din0 <= cmp_sec_lo_5_dout
    cmp_sec_cmp_5_din1 <= cmp_sec_hi_5_dout
    cmp_sec_cmp_5_din2 <= lmc_ld_unfilled[5]
    cmp_sec_lo_6_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_6_din1 <= cat(lit(0, width: 4), lmq6_pkt[31..4])
    cmp_sec_hi_6_din0 <= cmp_addr[35..28]
    cmp_sec_hi_6_din1 <= lmq6_pkt[39..32]
    cmp_sec_cmp_6_din0 <= cmp_sec_lo_6_dout
    cmp_sec_cmp_6_din1 <= cmp_sec_hi_6_dout
    cmp_sec_cmp_6_din2 <= lmc_ld_unfilled[6]
    cmp_sec_lo_7_din0 <= cat(lit(0, width: 4), cmp_addr[27..0])
    cmp_sec_lo_7_din1 <= cat(lit(0, width: 4), lmq7_pkt[31..4])
    cmp_sec_hi_7_din0 <= cmp_addr[35..28]
    cmp_sec_hi_7_din1 <= lmq7_pkt[39..32]
    cmp_sec_cmp_7_din0 <= cmp_sec_lo_7_dout
    cmp_sec_cmp_7_din1 <= cmp_sec_hi_7_dout
    cmp_sec_cmp_7_din2 <= lmc_ld_unfilled[7]
    lmq_pcx_mux_din0 <= cat(lmq0_pkt[55], lmq0_pkt[49..0])
    lmq_pcx_mux_sel0 <= lmc_pcx_sel_p4[0]
    lmq_pcx_mux_din1 <= cat(lmq1_pkt[55], lmq1_pkt[49..0])
    lmq_pcx_mux_sel1 <= lmc_pcx_sel_p4[1]
    lmq_pcx_mux_din2 <= cat(lmq2_pkt[55], lmq2_pkt[49..0])
    lmq_pcx_mux_sel2 <= lmc_pcx_sel_p4[2]
    lmq_pcx_mux_din3 <= cat(lmq3_pkt[55], lmq3_pkt[49..0])
    lmq_pcx_mux_sel3 <= lmc_pcx_sel_p4[3]
    lmq_pcx_mux_din4 <= cat(lmq4_pkt[55], lmq4_pkt[49..0])
    lmq_pcx_mux_sel4 <= lmc_pcx_sel_p4[4]
    lmq_pcx_mux_din5 <= cat(lmq5_pkt[55], lmq5_pkt[49..0])
    lmq_pcx_mux_sel5 <= lmc_pcx_sel_p4[5]
    lmq_pcx_mux_din6 <= cat(lmq6_pkt[55], lmq6_pkt[49..0])
    lmq_pcx_mux_sel6 <= lmc_pcx_sel_p4[6]
    lmq_pcx_mux_din7 <= cat(lmq7_pkt[55], lmq7_pkt[49..0])
    lmq_pcx_mux_sel7 <= lmc_pcx_sel_p4[7]
    pcx_addr <= lmq_pcx_mux_dout[5..4]
    pcx_pkt_b55 <= lmq_pcx_mux_dout[50]
    lmq_pcx_buf_din <= cat(pcx_pkt_b55, pcx_pkt)
    lmd_pcx_pkt <= lmq_pcx_buf_dout[49..0]
    lmd_asi_rngf <= lmq_pcx_buf_dout[50]
    lmq_data_mux_e_din0 <= cat(lmq0_pkt[59..50], lmq0_pkt[48..47], lmq0_pkt[2..0])
    lmq_data_mux_e_sel0 <= lmc_byp_sel_e[0]
    lmq_data_mux_e_din1 <= cat(lmq1_pkt[59..50], lmq1_pkt[48..47], lmq1_pkt[2..0])
    lmq_data_mux_e_sel1 <= lmc_byp_sel_e[1]
    lmq_data_mux_e_din2 <= cat(lmq2_pkt[59..50], lmq2_pkt[48..47], lmq2_pkt[2..0])
    lmq_data_mux_e_sel2 <= lmc_byp_sel_e[2]
    lmq_data_mux_e_din3 <= cat(lmq3_pkt[59..50], lmq3_pkt[48..47], lmq3_pkt[2..0])
    lmq_data_mux_e_sel3 <= lmc_byp_sel_e[3]
    lmq_data_mux_e_din4 <= cat(lmq4_pkt[59..50], lmq4_pkt[48..47], lmq4_pkt[2..0])
    lmq_data_mux_e_sel4 <= lmc_byp_sel_e[4]
    lmq_data_mux_e_din5 <= cat(lmq5_pkt[59..50], lmq5_pkt[48..47], lmq5_pkt[2..0])
    lmq_data_mux_e_sel5 <= lmc_byp_sel_e[5]
    lmq_data_mux_e_din6 <= cat(lmq6_pkt[59..50], lmq6_pkt[48..47], lmq6_pkt[2..0])
    lmq_data_mux_e_sel6 <= lmc_byp_sel_e[6]
    lmq_data_mux_e_din7 <= cat(lmq7_pkt[59..50], lmq7_pkt[48..47], lmq7_pkt[2..0])
    lmq_data_mux_e_sel7 <= lmc_byp_sel_e[7]
    ld_addr_e <= lmq_data_mux_e_dout[2..0]
    lmd_sz_e <= lmq_data_mux_e_dout[4..3]
    rd_e <= lmq_data_mux_e_dout[9..5]
    lmd_bendian_e <= lmq_data_mux_e_dout[10]
    lmd_sxt_fsr_e <= lmq_data_mux_e_dout[11]
    lmd_fpld_e <= lmq_data_mux_e_dout[12]
    lmd_fp32b_e <= lmq_data_mux_e_dout[13]
    lmd_fpodd32b_e <= lmq_data_mux_e_dout[14]
    lmq_mux_e_din1 <= cat(
      lmq1_pkt[63..62], lmq1_pkt[61], lmq1_pkt[52..51], lmq1_pkt[47], lmq1_pkt[41..40],
      lmq1_pkt[39..3]
    )
    lmq_mux_e_din2 <= cat(
      lmq2_pkt[63..62], lmq2_pkt[61], lmq2_pkt[52..51], lmq2_pkt[47], lmq2_pkt[41..40],
      lmq2_pkt[39..3]
    )
    lmq_mux_e_din3 <= cat(
      lmq3_pkt[63..62], lmq3_pkt[61], lmq3_pkt[52..51], lmq3_pkt[47], lmq3_pkt[41..40],
      lmq3_pkt[39..3]
    )
    lmq_mux_e_din4 <= cat(
      lmq4_pkt[63..62], lmq4_pkt[61], lmq4_pkt[52..51], lmq4_pkt[47], lmq4_pkt[41..40],
      lmq4_pkt[39..3]
    )
    lmq_mux_e_din5 <= cat(
      lmq5_pkt[63..62], lmq5_pkt[61], lmq5_pkt[52..51], lmq5_pkt[47], lmq5_pkt[41..40],
      lmq5_pkt[39..3]
    )
    lmq_mux_e_din6 <= cat(
      lmq6_pkt[63..62], lmq6_pkt[61], lmq6_pkt[52..51], lmq6_pkt[47], lmq6_pkt[41..40],
      lmq6_pkt[39..3]
    )
    lmq_mux_e_din7 <= cat(
      lmq7_pkt[63..62], lmq7_pkt[61], lmq7_pkt[52..51], lmq7_pkt[47], lmq7_pkt[41..40],
      lmq7_pkt[39..3]
    )
    lmd_muxdata_e <= lmq_mux_e_dout
    bist_mx_din0 <= cat(mbi_wdata[4..0], mbi_wdata.replicate(3))
    diag_addr_e <= bist_mx_dout
    diag_mx_din0 <= cat(wrtag_parity_w, lsu_va_w[9..8], diag_addr_e, lsu_va_w[7..0])
    diag_mx_din1 <= cat(lmq0_pkt[61], lmq0_pkt[41..40], lmq0_pkt[39..3])
    lmd_fill_addr_e <= lmq_buf_e_dout[36..0]
    lmd_fill_way_e <= lmq_buf_e_dout[38..37]
    lmd_fill_sz_b0_e <= lmq_buf_e_dout[39]
    lmd_rd_e <= lmq_buf_e_dout[41..40]
    lmd_wrtag_parity_e <= lmq_buf_e_dout[42]
    lmd_dc_err_e <= lmq_buf_e_dout[44..43]
    dff_lmq_data_m_din <= cat(
      wrtag_parity_b, lmd_fpodd32b_e, lmd_fp32b_e, lmd_fpld_e, lmd_sxt_fsr_e, lmd_bendian_e, rd_e,
      lmd_sz_e, lmd_fill_way_e, lmd_fill_addr_e[7..1], ld_addr_e
    )
    dff_lmq_data_m_en <= lit(1, width: 1)
    lmd_ld_addr_m <= dff_lmq_data_m_dout[2..0]
    lmd_fill_addr_m <= dff_lmq_data_m_dout[9..3]
    lmd_fill_way_m <= dff_lmq_data_m_dout[11..10]
    lmd_sz_m <= dff_lmq_data_m_dout[13..12]
    lmd_rd_m <= dff_lmq_data_m_dout[18..14]
    lmd_bendian_m <= dff_lmq_data_m_dout[19]
    lmd_sxt_fsr_m <= dff_lmq_data_m_dout[20]
    lmd_fpld_m <= dff_lmq_data_m_dout[21]
    lmd_fp32b_m <= dff_lmq_data_m_dout[22]
    lmd_fpodd32b_m <= dff_lmq_data_m_dout[23]
    wrtag_parity_w <= dff_lmq_data_m_dout[24]
    st_data_b <= st_data_buf_dout
    stb_ram_data_buf <= buf_stb_ram_data_dout
    stb_ldxa_asi_data_w_buf <= buf_stb_asi_data_dout
    ard_pid_data_buf <= buf_ard_pid_data_dout
    dcs_ldxa_asi_data_w_buf <= buf_dcs_asi_data_dout
    dff_ldbyp0_sel0 <= lmc_lmq0_byp_sel[0]
    dff_ldbyp0_sel1 <= lmc_lmq0_byp_sel[1]
    dff_ldbyp0_sel2 <= lmc_lmq0_byp_sel[2]
    dff_ldbyp0_sel3 <= lmc_lmq0_byp_sel[3]
    dff_ldbyp0_sel4 <= lmc_lmq0_byp_sel[4]
    dff_ldbyp0_en <= lmc_lmq_bypass_en[0]
    lmq0_bypass_data <= dff_ldbyp0_dout
    dff_ldbyp1_sel0 <= lmc_lmq1_byp_sel[0]
    dff_ldbyp1_sel1 <= lmc_lmq1_byp_sel[1]
    dff_ldbyp1_sel2 <= lmc_lmq1_byp_sel[2]
    dff_ldbyp1_sel3 <= lmc_lmq1_byp_sel[3]
    dff_ldbyp1_sel4 <= lmc_lmq1_byp_sel[4]
    dff_ldbyp1_en <= lmc_lmq_bypass_en[1]
    lmq1_bypass_data <= dff_ldbyp1_dout
    dff_ldbyp2_sel0 <= lmc_lmq2_byp_sel[0]
    dff_ldbyp2_sel1 <= lmc_lmq2_byp_sel[1]
    dff_ldbyp2_sel2 <= lmc_lmq2_byp_sel[2]
    dff_ldbyp2_sel3 <= lmc_lmq2_byp_sel[3]
    dff_ldbyp2_sel4 <= lmc_lmq2_byp_sel[4]
    dff_ldbyp2_en <= lmc_lmq_bypass_en[2]
    lmq2_bypass_data <= dff_ldbyp2_dout
    dff_ldbyp3_sel0 <= lmc_lmq3_byp_sel[0]
    dff_ldbyp3_sel1 <= lmc_lmq3_byp_sel[1]
    dff_ldbyp3_sel2 <= lmc_lmq3_byp_sel[2]
    dff_ldbyp3_sel3 <= lmc_lmq3_byp_sel[3]
    dff_ldbyp3_sel4 <= lmc_lmq3_byp_sel[4]
    dff_ldbyp3_en <= lmc_lmq_bypass_en[3]
    lmq3_bypass_data <= dff_ldbyp3_dout
    dff_ldbyp4_sel0 <= lmc_lmq4_byp_sel[0]
    dff_ldbyp4_sel1 <= lmc_lmq4_byp_sel[1]
    dff_ldbyp4_sel2 <= lmc_lmq4_byp_sel[2]
    dff_ldbyp4_sel3 <= lmc_lmq4_byp_sel[3]
    dff_ldbyp4_sel4 <= lmc_lmq4_byp_sel[4]
    dff_ldbyp4_en <= lmc_lmq_bypass_en[4]
    lmq4_bypass_data <= dff_ldbyp4_dout
    dff_ldbyp5_sel0 <= lmc_lmq5_byp_sel[0]
    dff_ldbyp5_sel1 <= lmc_lmq5_byp_sel[1]
    dff_ldbyp5_sel2 <= lmc_lmq5_byp_sel[2]
    dff_ldbyp5_sel3 <= lmc_lmq5_byp_sel[3]
    dff_ldbyp5_sel4 <= lmc_lmq5_byp_sel[4]
    dff_ldbyp5_en <= lmc_lmq_bypass_en[5]
    lmq5_bypass_data <= dff_ldbyp5_dout
    dff_ldbyp6_sel0 <= lmc_lmq6_byp_sel[0]
    dff_ldbyp6_sel1 <= lmc_lmq6_byp_sel[1]
    dff_ldbyp6_sel2 <= lmc_lmq6_byp_sel[2]
    dff_ldbyp6_sel3 <= lmc_lmq6_byp_sel[3]
    dff_ldbyp6_sel4 <= lmc_lmq6_byp_sel[4]
    dff_ldbyp6_en <= lmc_lmq_bypass_en[6]
    lmq6_bypass_data <= dff_ldbyp6_dout
    dff_ldbyp7_sel0 <= lmc_lmq7_byp_sel[0]
    dff_ldbyp7_sel1 <= lmc_lmq7_byp_sel[1]
    dff_ldbyp7_sel2 <= lmc_lmq7_byp_sel[2]
    dff_ldbyp7_sel3 <= lmc_lmq7_byp_sel[3]
    dff_ldbyp7_sel4 <= lmc_lmq7_byp_sel[4]
    dff_ldbyp7_en <= lmc_lmq_bypass_en[7]
    lmq7_bypass_data <= dff_ldbyp7_dout
    ldbyp_data_mux_sel0 <= lmc_thrd_byp_sel_m[0]
    ldbyp_data_mux_sel1 <= lmc_thrd_byp_sel_m[1]
    ldbyp_data_mux_sel2 <= lmc_thrd_byp_sel_m[2]
    ldbyp_data_mux_sel3 <= lmc_thrd_byp_sel_m[3]
    ldbyp_data_mux_sel4 <= lmc_thrd_byp_sel_m[4]
    ldbyp_data_mux_sel5 <= lmc_thrd_byp_sel_m[5]
    ldbyp_data_mux_sel6 <= lmc_thrd_byp_sel_m[6]
    ldbyp_data_mux_sel7 <= lmc_thrd_byp_sel_m[7]
    bypass_data_m <= ldbyp_data_mux_dout
    lmd_bypass_data_m <= ldbyp_data_buf_dout
    diag_data_w <= dff_st_data_w_dout
    diag_data_buf_din <= diag_data_w[30..2]
    diag_data_w_buf <= diag_data_buf_dout
    mx_fill_data_hi_din1 <= cid_fill_data_e[63..0]
    mx_fill_data_hi_din2 <= cid_fill_data_e[127..64]
    buf_fill_data_hi_din <= mx_fill_data_hi_dout
    mx_fill_data_lo_din1 <= cid_fill_data_e[63..0]
    buf_fill_data_lo_din <= mx_fill_data_lo_dout
    byp_half_sel_din0 <= cid_fill_data_e[127..64]
    byp_half_sel_din1 <= cid_fill_data_e[63..0]
    fill_data_m <= byp_half_sel_dout
    int_buf_din <= cat(fill_data_m[15..14], fill_data_m[10..8], fill_data_m[5..0])
    lsu_ext_int_vec <= int_buf_dout[5..0]
    lsu_ext_int_tid <= int_buf_dout[8..6]
    lsu_ext_int_type <= int_buf_dout[10..9]
    lmd_fill_or_byp_data_m <= stgb_l2fd_dout
    msb_buf_din <= cat(
      lmd_fill_or_byp_data_m[63], lmd_fill_or_byp_data_m[55], lmd_fill_or_byp_data_m[47],
      lmd_fill_or_byp_data_m[39], lmd_fill_or_byp_data_m[31], lmd_fill_or_byp_data_m[23],
      lmd_fill_or_byp_data_m[15], lmd_fill_or_byp_data_m[7]
    )
    lmd_misc_msb_m <= msb_buf_dout
    ld_miss_pkt <= cat(miss_pkt_buf_dout, ld_addr_b)
    lmq0_or_diag_38_0 <= diag_mx_dout[38..0]
    lmq0_or_diag_41_39 <= cat(lmq0_pkt[52..51], lmq0_pkt[47])
    lmq0_or_diag_42_42 <= diag_mx_dout[39]
    lmq0_or_diag_44_43 <= lmq0_pkt[63..62]
    lmq0_or_diag <= cat(lmq0_or_diag_44_43, lmq0_or_diag_42_42, lmq0_or_diag_41_39, lmq0_or_diag_38_0)
    rd0_plus1_0_0 <= rd_incr0_dout[0]
    rd0_plus1_1_1 <= rd_incr1_dout[0]
    rd0_plus1 <= cat(rd_incr2_0_dout, rd0_plus1_1_1, rd0_plus1_0_0)
    rd1_plus1_0_0 <= rd_incr0_dout[1]
    rd1_plus1_1_1 <= rd_incr1_dout[1]
    rd1_plus1 <= cat(rd_incr2_1_dout, rd1_plus1_1_1, rd1_plus1_0_0)
    rd2_plus1_0_0 <= rd_incr0_dout[2]
    rd2_plus1_1_1 <= rd_incr1_dout[2]
    rd2_plus1 <= cat(rd_incr2_2_dout, rd2_plus1_1_1, rd2_plus1_0_0)
    rd3_plus1_0_0 <= rd_incr0_dout[3]
    rd3_plus1_1_1 <= rd_incr1_dout[3]
    rd3_plus1 <= cat(rd_incr2_3_dout, rd3_plus1_1_1, rd3_plus1_0_0)
    rd4_plus1_0_0 <= rd_incr0_dout[4]
    rd4_plus1_1_1 <= rd_incr1_dout[4]
    rd4_plus1 <= cat(rd_incr2_4_dout, rd4_plus1_1_1, rd4_plus1_0_0)
    rd5_plus1_0_0 <= rd_incr0_dout[5]
    rd5_plus1_1_1 <= rd_incr1_dout[5]
    rd5_plus1 <= cat(rd_incr2_5_dout, rd5_plus1_1_1, rd5_plus1_0_0)
    rd6_plus1_0_0 <= rd_incr0_dout[6]
    rd6_plus1_1_1 <= rd_incr1_dout[6]
    rd6_plus1 <= cat(rd_incr2_6_dout, rd6_plus1_1_1, rd6_plus1_0_0)
    rd7_plus1_0_0 <= rd_incr0_dout[7]
    rd7_plus1_1_1 <= rd_incr1_dout[7]
    rd7_plus1 <= cat(rd_incr2_7_dout, rd7_plus1_1_1, rd7_plus1_0_0)
    sec_cmp_lo <= cat(
      cmp_sec_lo_7_dout, cmp_sec_lo_6_dout, cmp_sec_lo_5_dout, cmp_sec_lo_4_dout, cmp_sec_lo_3_dout,
      cmp_sec_lo_2_dout, cmp_sec_lo_1_dout, cmp_sec_lo_0_dout
    )
    sec_cmp_hi <= cat(
      cmp_sec_hi_7_dout, cmp_sec_hi_6_dout, cmp_sec_hi_5_dout, cmp_sec_hi_4_dout, cmp_sec_hi_3_dout,
      cmp_sec_hi_2_dout, cmp_sec_hi_1_dout, cmp_sec_hi_0_dout
    )
    lmd_sec_cmp_b <= cat(
      cmp_sec_cmp_7_dout, cmp_sec_cmp_6_dout, cmp_sec_cmp_5_dout, cmp_sec_cmp_4_dout,
      cmp_sec_cmp_3_dout, cmp_sec_cmp_2_dout, cmp_sec_cmp_1_dout, cmp_sec_cmp_0_dout
    )
    pcx_pkt_3_0 <= lmq_pcx_mux_dout[3..0]
    pcx_pkt_49_6 <= lmq_pcx_mux_dout[49..6]
    pcx_pkt <= cat(pcx_pkt_49_6, bld_addr_mux_dout, pcx_pkt_3_0)
    fill_data_e <= cat(mx_fill_data_hi_dout, mx_fill_data_lo_dout)
    lmd_fill_data_e <= cat(buf_fill_data_hi_dout, buf_fill_data_lo_dout)
  end
end
