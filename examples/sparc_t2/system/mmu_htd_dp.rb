# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_htd_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_htd_dp.v:35 (fixed configuration)
class MmuHtdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_htd_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_muxtest
  input :tcu_dectest
  output :scan_out
  input :htc_core_running, width: 8
  input :htc_m1_clken
  input :htc_hw3_clken
  input :htc_hw4_clken
  input :asd0_tag_access, width: 48
  input :asd1_tag_access, width: 48
  input :htc_tsbrd_valid_m0, width: 8
  input :asi_data_in_real
  input :ase_lsu_va_w, width: 35
  input :lsu_context_b, width: 13
  input :lsu_tlu_dsfsr_ct_b, width: 2
  input :l15_spc_data1, width: 128
  input :l15_mmu_cpkt, width: 6
  input :l15_mmu_grant
  input :htc_zero_ctx_m2
  input :htc_ranotpa_hw4
  input :htc_pid0_m0, width: 3
  input :htc_pid1_m0, width: 3
  input :htc_thr_prevalid_hw3, width: 8
  input :htc_va_rd_m2_in, width: 8
  input :htc_l15_en
  input :htc_vld_tsbptr_m2, width: 8
  input :trs_null_st, width: 8
  input :htc_mra_sel_0
  input :htc_sel_mra_lo
  input :mra0_data, width: 82
  input :mra1_data, width: 82
  input :htc_conf_index_m2, width: 2
  input :htc_upd_pred_idx_hw2, width: 3
  input :htc_upd_grp, width: 8
  input :htc_upd_grp_x, width: 8
  input :htc_new_pred_bit, width: 2
  input :htc_wrpred0_hw2
  input :htc_wrpred1_hw2
  input :htc_wrpred2_hw2
  input :htc_wrpred3_hw2
  input :htc_wr_q0new_nogrant
  input :htc_wr_q0new_grant
  input :htc_wr_q1new
  input :htc_shift_q1_grant
  input :htc_wr_m3new
  input :htc_wr_m3q0
  input :htc_rd_tteq, width: 8
  input :tlu_iht_request, width: 8
  input :tlu_dht_request, width: 8
  input :tlu_mmu_tl_gt_0, width: 8
  input :tlu_pc_0_w, width: 35
  input :tlu_pc_1_w, width: 35
  input :asd_i_p_ctx_0_0, width: 13
  input :asd_i_p_ctx_0_1, width: 13
  input :asd_i_p_ctx_0_2, width: 13
  input :asd_i_p_ctx_0_3, width: 13
  input :asd_i_p_ctx_0_4, width: 13
  input :asd_i_p_ctx_0_5, width: 13
  input :asd_i_p_ctx_0_6, width: 13
  input :asd_i_p_ctx_0_7, width: 13
  output :htd_range_en_hw4
  output :htd_zeroctx_hw1
  output :htd_usectx0_hw1
  output :htd_usectx1_hw1
  output :htd_ranotpa_hw1
  output :htd_ptr_hit0_hw1
  output :htd_ptr_hit1_hw1
  output :htd_ptr_hit2_hw1
  output :htd_ctx_hit_hw1
  output :htd_tte_ep_hw1
  output :htd_dmiss_hw1
  output :htd_ra2pa_lower_hit_hw4
  output :htd_ra2pa_upper_hit_hw4
  output :htd_razero_hw4
  output :htd_tagaccess_din, width: 48
  output :htd_tlbdatain_din, width: 39
  output :mmu_l15_addr, width: 36
  output :htd_dmiss, width: 8
  output :htd_sec_ctx, width: 8
  output :htd_pred0_idx_m0, width: 6
  output :htd_pred1_idx_m0, width: 6
  output :htd_pred0_m0, width: 16
  output :htd_pred1_m0, width: 16
  output :htd_tsbptr, width: 36
  output :htd_zeroctx_m0, width: 8

  wire :stop
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :tlu_mmu_tl_gt_0_, width: 8
  wire :tlb_miss_m, width: 8
  wire :reg_tlbmiss_w30_scanin
  wire :reg_tlbmiss_w30_scanout
  wire :va_rd_m2, width: 8
  wire :tlb_miss_m0, width: 8
  wire :lsu_sec_ctx_w
  wire :lsu_context_w, width: 13
  wire :i_context_0, width: 13
  wire :i_context_1, width: 13
  wire :i_context_2, width: 13
  wire :i_context_3, width: 13
  wire :i_context_4, width: 13
  wire :i_context_5, width: 13
  wire :i_context_6, width: 13
  wire :i_context_7, width: 13
  wire :reg0_vactx_w50_scanin
  wire :reg0_vactx_w50_scanout
  wire :thr0_va_ff, width: 35
  wire :htd_thr0_ctx_ff, width: 13
  wire :reg1_vactx_w50_scanin
  wire :reg1_vactx_w50_scanout
  wire :thr1_va_ff, width: 35
  wire :htd_thr1_ctx_ff, width: 13
  wire :reg2_vactx_w50_scanin
  wire :reg2_vactx_w50_scanout
  wire :thr2_va_ff, width: 35
  wire :htd_thr2_ctx_ff, width: 13
  wire :reg3_vactx_w50_scanin
  wire :reg3_vactx_w50_scanout
  wire :thr3_va_ff, width: 35
  wire :htd_thr3_ctx_ff, width: 13
  wire :reg4_vactx_w50_scanin
  wire :reg4_vactx_w50_scanout
  wire :thr4_va_ff, width: 35
  wire :htd_thr4_ctx_ff, width: 13
  wire :reg5_vactx_w50_scanin
  wire :reg5_vactx_w50_scanout
  wire :thr5_va_ff, width: 35
  wire :htd_thr5_ctx_ff, width: 13
  wire :reg6_vactx_w50_scanin
  wire :reg6_vactx_w50_scanout
  wire :thr6_va_ff, width: 35
  wire :htd_thr6_ctx_ff, width: 13
  wire :reg7_vactx_w50_scanin
  wire :reg7_vactx_w50_scanout
  wire :thr7_va_ff, width: 35
  wire :htd_thr7_ctx_ff, width: 13
  wire :htd_zeroctx_m0_prebuf, width: 8
  wire :va0_m0, width: 20
  wire :ctx0_m0, width: 13
  wire :va1_m0, width: 20
  wire :ctx1_m0, width: 13
  wire :pid0_m0, width: 3
  wire :pid1_m0, width: 3
  wire :prty0_5_1
  wire :prty0_5_0
  wire :prty0_4_1
  wire :prty0_4_0
  wire :prty0_3_1
  wire :prty0_3_0
  wire :prty0_2_1
  wire :prty0_2_0
  wire :prty0_1_1
  wire :prty0_1_0
  wire :prty0_0_1
  wire :prty0_0_0
  wire :prty1_5_1
  wire :prty1_5_0
  wire :prty1_4_1
  wire :prty1_4_0
  wire :prty1_3_1
  wire :prty1_3_0
  wire :prty1_2_1
  wire :prty1_2_0
  wire :prty1_1_1
  wire :prty1_1_0
  wire :prty1_0_1
  wire :prty1_0_0
  wire :mra_data, width: 82
  wire :tsb_conf, width: 64
  wire :reg_tsbconf_m2_w39_scanin
  wire :reg_tsbconf_m2_w39_scanout
  wire :tsb_conf_m2, width: 64
  wire :sun4v_unused
  wire :hwtwen_unused
  wire :cfg_ctlpkt_m2, width: 7
  wire :thrx_cfg3_ctlpkt, width: 7
  wire :thrx_cfg2_ctlpkt, width: 7
  wire :thrx_cfg1_ctlpkt, width: 7
  wire :thrx_cfg0_ctlpkt, width: 7
  wire :thrx_cfg3_ctlpkt_in, width: 7
  wire :thrx_cfg2_ctlpkt_in, width: 7
  wire :thrx_cfg1_ctlpkt_in, width: 7
  wire :thrx_cfg0_ctlpkt_in, width: 7
  wire :reg0_tsbcfg_w28_scanin
  wire :reg0_tsbcfg_w28_scanout
  wire :thr0_cfg3_ctlpkt, width: 7
  wire :thr0_cfg2_ctlpkt, width: 7
  wire :thr0_cfg1_ctlpkt, width: 7
  wire :thr0_cfg0_ctlpkt, width: 7
  wire :reg1_tsbcfg_w28_scanin
  wire :reg1_tsbcfg_w28_scanout
  wire :thr1_cfg3_ctlpkt, width: 7
  wire :thr1_cfg2_ctlpkt, width: 7
  wire :thr1_cfg1_ctlpkt, width: 7
  wire :thr1_cfg0_ctlpkt, width: 7
  wire :reg2_tsbcfg_w28_scanin
  wire :reg2_tsbcfg_w28_scanout
  wire :thr2_cfg3_ctlpkt, width: 7
  wire :thr2_cfg2_ctlpkt, width: 7
  wire :thr2_cfg1_ctlpkt, width: 7
  wire :thr2_cfg0_ctlpkt, width: 7
  wire :reg3_tsbcfg_w28_scanin
  wire :reg3_tsbcfg_w28_scanout
  wire :thr3_cfg3_ctlpkt, width: 7
  wire :thr3_cfg2_ctlpkt, width: 7
  wire :thr3_cfg1_ctlpkt, width: 7
  wire :thr3_cfg0_ctlpkt, width: 7
  wire :reg4_tsbcfg_w28_scanin
  wire :reg4_tsbcfg_w28_scanout
  wire :thr4_cfg3_ctlpkt, width: 7
  wire :thr4_cfg2_ctlpkt, width: 7
  wire :thr4_cfg1_ctlpkt, width: 7
  wire :thr4_cfg0_ctlpkt, width: 7
  wire :reg5_tsbcfg_w28_scanin
  wire :reg5_tsbcfg_w28_scanout
  wire :thr5_cfg3_ctlpkt, width: 7
  wire :thr5_cfg2_ctlpkt, width: 7
  wire :thr5_cfg1_ctlpkt, width: 7
  wire :thr5_cfg0_ctlpkt, width: 7
  wire :reg6_tsbcfg_w28_scanin
  wire :reg6_tsbcfg_w28_scanout
  wire :thr6_cfg3_ctlpkt, width: 7
  wire :thr6_cfg2_ctlpkt, width: 7
  wire :thr6_cfg1_ctlpkt, width: 7
  wire :thr6_cfg0_ctlpkt, width: 7
  wire :reg7_tsbcfg_w28_scanin
  wire :reg7_tsbcfg_w28_scanout
  wire :thr7_cfg3_ctlpkt, width: 7
  wire :thr7_cfg2_ctlpkt, width: 7
  wire :thr7_cfg1_ctlpkt, width: 7
  wire :thr7_cfg0_ctlpkt, width: 7
  wire :htd_va_prebuf, width: 35
  wire :htd_va, width: 35
  wire :htd_cfg_tsbbase, width: 27
  wire :htd_pgsz_m2, width: 3
  wire :htd_tsbsz_m2, width: 4
  wire :vpn_m2, width: 24
  wire :tsbptr0, width: 36
  wire :tsbptr1, width: 36
  wire :htd_tsbptr_m2, width: 36
  wire :l15_addr, width: 36
  wire :reg_q1addr_w36_scanin
  wire :reg_q1addr_w36_scanout
  wire :q1_addr, width: 36
  wire :q0_addr, width: 36
  wire :q0_addr_in_nogrant, width: 36
  wire :reg_q0addr_ng_w36_scanin
  wire :reg_q0addr_ng_w36_scanout
  wire :q0_addr_nogrant, width: 36
  wire :q0_addr_in_grant, width: 36
  wire :reg_q0addr_g_w36_scanin
  wire :reg_q0addr_g_w36_scanout
  wire :l15_mmu_grant_lat
  wire :q0_addr_grant, width: 36
  wire :mmu_l15_addr_in, width: 36
  wire :reg_l15addr_w36_scanin
  wire :reg_l15addr_w36_scanout
  wire :tcu_muxtest_rep0
  wire :htd_dmiss_hw0
  wire :va_hw0, width: 26
  wire :ctx_hw0, width: 13
  wire :reg_vpn_w40_scanin
  wire :reg_vpn_w40_scanout
  wire :va_hw1, width: 26
  wire :ctx_hw1, width: 13
  wire :tcu_muxtest_rep1
  wire :cfg3_ctlpkt_hw0, width: 7
  wire :cfg2_ctlpkt_hw0, width: 7
  wire :cfg1_ctlpkt_hw0, width: 7
  wire :cfg0_ctlpkt_hw0, width: 7
  wire :reg_tsbcfg_hw1_w30_scanin
  wire :reg_tsbcfg_hw1_w30_scanout
  wire :l15_mmu_cpkt_hw1, width: 2
  wire :cfg3_ctlpkt_hw1, width: 7
  wire :cfg2_ctlpkt_hw1, width: 7
  wire :cfg1_ctlpkt_hw1, width: 7
  wire :cfg0_ctlpkt_hw1, width: 7
  wire :tcu_muxtest_rep2
  wire :cfg_ctlpkt_hw1, width: 7
  wire :reg_l15vahw1_w36_scanin
  wire :reg_l15vahw1_w36_scanout
  wire :htd_tte_data_hw1, width: 64
  wire :htd_tte_tag_ptr_hw1, width: 42
  wire :reg_l15ctx_w34_scanin
  wire :reg_l15ctx_w34_scanout
  wire :htd_tte_rsvd0_hw1, width: 3
  wire :htd_tte_rsvd1_hw1, width: 6
  wire :htd_tte_tag_ctx_hw1, width: 13
  wire :reg_l15data_w49_scanin
  wire :reg_l15data_w49_scanout
  wire :tte_data_valid
  wire :tte_pgsz_hw1, width: 4
  wire :tsb_pgsz_hw1, width: 3
  wire :tte_data_hw1, width: 39
  wire :thrx_vpn_hw1, width: 26
  wire :tte_tag_hw1, width: 42
  wire :tte_rsvdx, width: 3
  wire :tte_rsvd
  wire :tte_pgsz_hw1_, width: 4
  wire :pgsize_illegal_
  wire :pgsize_illegal, width: 3
  wire :pg_illegal_1_0
  wire :pg_illegal_1_1
  wire :pg_illegal_1_2
  wire :pg_illegal_0_0
  wire :pg_illegal_0_1
  wire :htd_razero_hw1
  wire :minbuf_tte_data_hw1, width: 39
  wire :e0_tte_reg_w40_scanin
  wire :e0_tte_reg_w40_scanout
  wire :thr0_tte_data_hw2, width: 40
  wire :e1_tte_reg_w40_scanin
  wire :e1_tte_reg_w40_scanout
  wire :thr1_tte_data_hw2, width: 40
  wire :e2_tte_reg_w40_scanin
  wire :e2_tte_reg_w40_scanout
  wire :thr2_tte_data_hw2, width: 40
  wire :e3_tte_reg_w40_scanin
  wire :e3_tte_reg_w40_scanout
  wire :thr3_tte_data_hw2, width: 40
  wire :e4_tte_reg_w40_scanin
  wire :e4_tte_reg_w40_scanout
  wire :thr4_tte_data_hw2, width: 40
  wire :e5_tte_reg_w40_scanin
  wire :e5_tte_reg_w40_scanout
  wire :thr5_tte_data_hw2, width: 40
  wire :e6_tte_reg_w40_scanin
  wire :e6_tte_reg_w40_scanout
  wire :thr6_tte_data_hw2, width: 40
  wire :e7_tte_reg_w40_scanin
  wire :e7_tte_reg_w40_scanout
  wire :thr7_tte_data_hw2, width: 40
  wire :pred_row0_w32_scanin
  wire :pred_row0_w32_scanout
  wire :htd_newpred_hw2, width: 32
  wire :pred_row0, width: 32
  wire :pred_row1_w32_scanin
  wire :pred_row1_w32_scanout
  wire :pred_row1, width: 32
  wire :pred_row2_w32_scanin
  wire :pred_row2_w32_scanout
  wire :pred_row2, width: 32
  wire :pred_row3_w32_scanin
  wire :pred_row3_w32_scanout
  wire :pred_row3, width: 32
  wire :htd_pred0_m0_prebuf, width: 16
  wire :htd_pred1_m0_prebuf, width: 16
  wire :htd_pred_hw2, width: 32
  wire :new_row, width: 32
  wire :old_row, width: 32
  wire :new_pred_row, width: 32
  wire :tte_data_hw3, width: 40
  wire :ra_mask_hw3, width: 15
  wire :reg_ramaskhw4_w15_scanin
  wire :reg_ramaskhw4_w15_scanout
  wire :htc_ra_mask_hw4, width: 15
  wire :reg_ttedatahw4_w40_scanin
  wire :reg_ttedatahw4_w40_scanout
  wire :tte_data_hw4, width: 40
  wire :reg_offsethw4_w27_scanin
  wire :reg_offsethw4_w27_scanout
  wire :offset0_hw4, width: 27
  wire :reg_rangehw4_w55_scanin
  wire :reg_rangehw4_w55_scanout
  wire :range0_hw4, width: 64
  wire :ra_mask_hw4, width: 27
  wire :ra_mask_hw4_, width: 27
  wire :tte_lo, width: 27
  wire :tte_hi, width: 27
  wire :ra_to_pa_upper_hit_
  wire :tte_lo_, width: 27
  wire :ra_to_pa_lower_hit_
  wire :rg0_hi_, width: 27
  wire :rg0_lo, width: 27
  wire :sum0_unused, width: 32
  wire :sum1_unused, width: 32
  wire :cout0
  wire :pa_0_din, width: 27
  wire :carry0_unused
  wire :sum_unused
  wire :htd_tlbdatain, width: 27
  wire :htd_tlbdatain_hw4, width: 39
  wire :reg_tlbdatainhw5_w39_scanin
  wire :reg_tlbdatainhw5_w39_scanout
  wire :htd_tlbdatain_hw5, width: 39
  wire :htd_tagaccess_din_prebuf, width: 48
  wire :lsu_tlu_dsfsr_ct_b_1_unused
  wire :l15_spc_data1_unused, width: 26
  wire :l15_mmu_cpkt_unused
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :inv_tgt_z_w8_dout, width: 8
  wire :or1_w8_dout, width: 8
  wire :reg_tlbmiss_w30_din, width: 30
  wire :reg_tlbmiss_w30_en
  wire :reg_tlbmiss_w30_dout, width: 30
  wire :and_ictx0_w13_din1, width: 13
  wire :and_ictx0_w13_dout, width: 13
  wire :and_ictx1_w13_din1, width: 13
  wire :and_ictx1_w13_dout, width: 13
  wire :and_ictx2_w13_din1, width: 13
  wire :and_ictx2_w13_dout, width: 13
  wire :and_ictx3_w13_din1, width: 13
  wire :and_ictx3_w13_dout, width: 13
  wire :and_ictx4_w13_din1, width: 13
  wire :and_ictx4_w13_dout, width: 13
  wire :and_ictx5_w13_din1, width: 13
  wire :and_ictx5_w13_dout, width: 13
  wire :and_ictx6_w13_din1, width: 13
  wire :and_ictx6_w13_dout, width: 13
  wire :and_ictx7_w13_din1, width: 13
  wire :and_ictx7_w13_dout, width: 13
  wire :reg0_vactx_w50_din0, width: 50
  wire :reg0_vactx_w50_din1, width: 50
  wire :reg0_vactx_w50_din2, width: 50
  wire :reg0_vactx_w50_din3, width: 50
  wire :reg0_vactx_w50_sel0
  wire :reg0_vactx_w50_sel1
  wire :reg0_vactx_w50_sel2
  wire :reg0_vactx_w50_en
  wire :reg0_vactx_w50_dout, width: 50
  wire :reg1_vactx_w50_din0, width: 50
  wire :reg1_vactx_w50_din1, width: 50
  wire :reg1_vactx_w50_din2, width: 50
  wire :reg1_vactx_w50_din3, width: 50
  wire :reg1_vactx_w50_sel0
  wire :reg1_vactx_w50_sel1
  wire :reg1_vactx_w50_sel2
  wire :reg1_vactx_w50_en
  wire :reg1_vactx_w50_dout, width: 50
  wire :reg2_vactx_w50_din0, width: 50
  wire :reg2_vactx_w50_din1, width: 50
  wire :reg2_vactx_w50_din2, width: 50
  wire :reg2_vactx_w50_din3, width: 50
  wire :reg2_vactx_w50_sel0
  wire :reg2_vactx_w50_sel1
  wire :reg2_vactx_w50_sel2
  wire :reg2_vactx_w50_en
  wire :reg2_vactx_w50_dout, width: 50
  wire :reg3_vactx_w50_din0, width: 50
  wire :reg3_vactx_w50_din1, width: 50
  wire :reg3_vactx_w50_din2, width: 50
  wire :reg3_vactx_w50_din3, width: 50
  wire :reg3_vactx_w50_sel0
  wire :reg3_vactx_w50_sel1
  wire :reg3_vactx_w50_sel2
  wire :reg3_vactx_w50_en
  wire :reg3_vactx_w50_dout, width: 50
  wire :reg4_vactx_w50_din0, width: 50
  wire :reg4_vactx_w50_din1, width: 50
  wire :reg4_vactx_w50_din2, width: 50
  wire :reg4_vactx_w50_din3, width: 50
  wire :reg4_vactx_w50_sel0
  wire :reg4_vactx_w50_sel1
  wire :reg4_vactx_w50_sel2
  wire :reg4_vactx_w50_en
  wire :reg4_vactx_w50_dout, width: 50
  wire :reg5_vactx_w50_din0, width: 50
  wire :reg5_vactx_w50_din1, width: 50
  wire :reg5_vactx_w50_din2, width: 50
  wire :reg5_vactx_w50_din3, width: 50
  wire :reg5_vactx_w50_sel0
  wire :reg5_vactx_w50_sel1
  wire :reg5_vactx_w50_sel2
  wire :reg5_vactx_w50_en
  wire :reg5_vactx_w50_dout, width: 50
  wire :reg6_vactx_w50_din0, width: 50
  wire :reg6_vactx_w50_din1, width: 50
  wire :reg6_vactx_w50_din2, width: 50
  wire :reg6_vactx_w50_din3, width: 50
  wire :reg6_vactx_w50_sel0
  wire :reg6_vactx_w50_sel1
  wire :reg6_vactx_w50_sel2
  wire :reg6_vactx_w50_en
  wire :reg6_vactx_w50_dout, width: 50
  wire :reg7_vactx_w50_din0, width: 50
  wire :reg7_vactx_w50_din1, width: 50
  wire :reg7_vactx_w50_din2, width: 50
  wire :reg7_vactx_w50_din3, width: 50
  wire :reg7_vactx_w50_sel0
  wire :reg7_vactx_w50_sel1
  wire :reg7_vactx_w50_sel2
  wire :reg7_vactx_w50_en
  wire :reg7_vactx_w50_dout, width: 50
  wire :ctx0_zd_cmp_din, width: 16
  wire :ctx0_zd_cmp_dout
  wire :ctx1_zd_cmp_din, width: 16
  wire :ctx1_zd_cmp_dout
  wire :ctx2_zd_cmp_din, width: 16
  wire :ctx2_zd_cmp_dout
  wire :ctx3_zd_cmp_din, width: 16
  wire :ctx3_zd_cmp_dout
  wire :ctx4_zd_cmp_din, width: 16
  wire :ctx4_zd_cmp_dout
  wire :ctx5_zd_cmp_din, width: 16
  wire :ctx5_zd_cmp_dout
  wire :ctx6_zd_cmp_din, width: 16
  wire :ctx6_zd_cmp_dout
  wire :ctx7_zd_cmp_din, width: 16
  wire :ctx7_zd_cmp_dout
  wire :buf_ctx0_w8_dout, width: 8
  wire :mux_va_m00_w33_din0, width: 33
  wire :mux_va_m00_w33_sel0
  wire :mux_va_m00_w33_din1, width: 33
  wire :mux_va_m00_w33_sel1
  wire :mux_va_m00_w33_din2, width: 33
  wire :mux_va_m00_w33_sel2
  wire :mux_va_m00_w33_din3, width: 33
  wire :mux_va_m00_w33_sel3
  wire :mux_va_m00_w33_dout, width: 33
  wire :mux_va_m01_w33_din0, width: 33
  wire :mux_va_m01_w33_sel0
  wire :mux_va_m01_w33_din1, width: 33
  wire :mux_va_m01_w33_sel1
  wire :mux_va_m01_w33_din2, width: 33
  wire :mux_va_m01_w33_sel2
  wire :mux_va_m01_w33_din3, width: 33
  wire :mux_va_m01_w33_sel3
  wire :mux_va_m01_w33_dout, width: 33
  wire :xor0_0_w12_din0, width: 12
  wire :xor0_0_w12_din1, width: 12
  wire :xor0_0_w12_din2, width: 12
  wire :xor0_0_w12_dout, width: 12
  wire :xor0_1_w6_din0, width: 6
  wire :xor0_1_w6_din1, width: 6
  wire :xor0_1_w6_dout, width: 6
  wire :xor1_0_w12_din0, width: 12
  wire :xor1_0_w12_din1, width: 12
  wire :xor1_0_w12_din2, width: 12
  wire :xor1_0_w12_dout, width: 12
  wire :xor1_1_w6_din0, width: 6
  wire :xor1_1_w6_din1, width: 6
  wire :xor1_1_w6_dout, width: 6
  wire :mux0_mra_data_w40_din0, width: 40
  wire :mux0_mra_data_w40_din1, width: 40
  wire :mux0_mra_data_w40_dout, width: 40
  wire :mux1_mra_data_w42_din0, width: 42
  wire :mux1_mra_data_w42_din1, width: 42
  wire :mux1_mra_data_w42_dout, width: 42
  wire :mux3_mra_data_w39_din0, width: 39
  wire :mux3_mra_data_w39_din1, width: 39
  wire :mux3_mra_data_w39_dout, width: 39
  wire :reg_tsbconf_m2_w39_din, width: 39
  wire :reg_tsbconf_m2_w39_dout, width: 39
  wire :mux_tsb_ctlpkt_w28_din0, width: 28
  wire :mux_tsb_ctlpkt_w28_din1, width: 28
  wire :mux_tsb_ctlpkt_w28_din2, width: 28
  wire :mux_tsb_ctlpkt_w28_din3, width: 28
  wire :mux_tsb_ctlpkt_w28_dout, width: 28
  wire :reg0_tsbcfg_w28_din, width: 28
  wire :reg0_tsbcfg_w28_en
  wire :reg0_tsbcfg_w28_dout, width: 28
  wire :reg1_tsbcfg_w28_din, width: 28
  wire :reg1_tsbcfg_w28_en
  wire :reg1_tsbcfg_w28_dout, width: 28
  wire :reg2_tsbcfg_w28_din, width: 28
  wire :reg2_tsbcfg_w28_en
  wire :reg2_tsbcfg_w28_dout, width: 28
  wire :reg3_tsbcfg_w28_din, width: 28
  wire :reg3_tsbcfg_w28_en
  wire :reg3_tsbcfg_w28_dout, width: 28
  wire :reg4_tsbcfg_w28_din, width: 28
  wire :reg4_tsbcfg_w28_en
  wire :reg4_tsbcfg_w28_dout, width: 28
  wire :reg5_tsbcfg_w28_din, width: 28
  wire :reg5_tsbcfg_w28_en
  wire :reg5_tsbcfg_w28_dout, width: 28
  wire :reg6_tsbcfg_w28_din, width: 28
  wire :reg6_tsbcfg_w28_en
  wire :reg6_tsbcfg_w28_dout, width: 28
  wire :reg7_tsbcfg_w28_din, width: 28
  wire :reg7_tsbcfg_w28_en
  wire :reg7_tsbcfg_w28_dout, width: 28
  wire :mux_tsbcfg_m2_w28_din0, width: 28
  wire :mux_tsbcfg_m2_w28_sel0
  wire :mux_tsbcfg_m2_w28_din1, width: 28
  wire :mux_tsbcfg_m2_w28_sel1
  wire :mux_tsbcfg_m2_w28_din2, width: 28
  wire :mux_tsbcfg_m2_w28_sel2
  wire :mux_tsbcfg_m2_w28_din3, width: 28
  wire :mux_tsbcfg_m2_w28_sel3
  wire :mux_tsbcfg_m2_w28_din4, width: 28
  wire :mux_tsbcfg_m2_w28_sel4
  wire :mux_tsbcfg_m2_w28_din5, width: 28
  wire :mux_tsbcfg_m2_w28_sel5
  wire :mux_tsbcfg_m2_w28_din6, width: 28
  wire :mux_tsbcfg_m2_w28_sel6
  wire :mux_tsbcfg_m2_w28_din7, width: 28
  wire :mux_tsbcfg_m2_w28_sel7
  wire :mux_tsbcfg_m2_w28_dout, width: 28
  wire :mux_va_m2_w35_sel0
  wire :mux_va_m2_w35_sel1
  wire :mux_va_m2_w35_sel2
  wire :mux_va_m2_w35_sel3
  wire :mux_va_m2_w35_sel4
  wire :mux_va_m2_w35_sel5
  wire :mux_va_m2_w35_sel6
  wire :mux_va_m2_w35_sel7
  wire :mux_va_m2_w35_dout, width: 35
  wire :buf_va_m2_w35_dout, width: 35
  wire :mux_vpn_w24_din0, width: 24
  wire :mux_vpn_w24_din1, width: 24
  wire :mux_vpn_w24_din2, width: 24
  wire :mux_vpn_w24_din3, width: 24
  wire :mux_vpn_w24_sel0
  wire :mux_vpn_w24_sel1
  wire :mux_vpn_w24_sel2
  wire :mux_vpn_w24_dout, width: 24
  wire :mux_tsb0_7_w36_din0, width: 36
  wire :mux_tsb0_7_w36_din1, width: 36
  wire :mux_tsb0_7_w36_din2, width: 36
  wire :mux_tsb0_7_w36_din3, width: 36
  wire :mux_tsb0_7_w36_din4, width: 36
  wire :mux_tsb0_7_w36_din5, width: 36
  wire :mux_tsb0_7_w36_din6, width: 36
  wire :mux_tsb0_7_w36_din7, width: 36
  wire :mux_tsb0_7_w36_sel, width: 3
  wire :mux_tsb0_7_w36_dout, width: 36
  wire :mux_tsb8_15_w36_din0, width: 36
  wire :mux_tsb8_15_w36_din1, width: 36
  wire :mux_tsb8_15_w36_din2, width: 36
  wire :mux_tsb8_15_w36_din3, width: 36
  wire :mux_tsb8_15_w36_din4, width: 36
  wire :mux_tsb8_15_w36_din5, width: 36
  wire :mux_tsb8_15_w36_din6, width: 36
  wire :mux_tsb8_15_w36_din7, width: 36
  wire :mux_tsb8_15_w36_sel, width: 3
  wire :mux_tsb8_15_w36_dout, width: 36
  wire :mux_tsb_w36_sel0
  wire :mux_tsb_w36_dout, width: 36
  wire :reg_q1addr_w36_dout, width: 36
  wire :mux_q0addr_ng_w36_dout, width: 36
  wire :reg_q0addr_ng_w36_en
  wire :reg_q0addr_ng_w36_dout, width: 36
  wire :mux_q0addr_g_w36_dout, width: 36
  wire :reg_q0addr_g_w36_din, width: 37
  wire :reg_q0addr_g_w36_en
  wire :reg_q0addr_g_w36_dout, width: 37
  wire :mux_q0addr_w36_dout, width: 36
  wire :mux_l15addr_w36_dout, width: 36
  wire :reg_l15addr_w36_dout, width: 36
  wire :mux_vpn_hw0_w40_din0, width: 40
  wire :mux_vpn_hw0_w40_din1, width: 40
  wire :mux_vpn_hw0_w40_din2, width: 40
  wire :mux_vpn_hw0_w40_din3, width: 40
  wire :mux_vpn_hw0_w40_din4, width: 40
  wire :mux_vpn_hw0_w40_din5, width: 40
  wire :mux_vpn_hw0_w40_din6, width: 40
  wire :mux_vpn_hw0_w40_din7, width: 40
  wire :mux_vpn_hw0_w40_sel, width: 3
  wire :mux_vpn_hw0_w40_dout, width: 40
  wire :reg_vpn_w40_din, width: 40
  wire :reg_vpn_w40_en
  wire :reg_vpn_w40_dout, width: 40
  wire :mux_tsbcfg_hw0_w28_din0, width: 28
  wire :mux_tsbcfg_hw0_w28_din1, width: 28
  wire :mux_tsbcfg_hw0_w28_din2, width: 28
  wire :mux_tsbcfg_hw0_w28_din3, width: 28
  wire :mux_tsbcfg_hw0_w28_din4, width: 28
  wire :mux_tsbcfg_hw0_w28_din5, width: 28
  wire :mux_tsbcfg_hw0_w28_din6, width: 28
  wire :mux_tsbcfg_hw0_w28_din7, width: 28
  wire :mux_tsbcfg_hw0_w28_sel, width: 3
  wire :mux_tsbcfg_hw0_w28_dout, width: 28
  wire :reg_tsbcfg_hw1_w30_din, width: 30
  wire :reg_tsbcfg_hw1_w30_en
  wire :reg_tsbcfg_hw1_w30_dout, width: 30
  wire :mux_tsbcfg_hw1_w7_dout, width: 7
  wire :reg_l15vahw1_w36_din, width: 36
  wire :reg_l15vahw1_w36_en
  wire :reg_l15vahw1_w36_dout, width: 36
  wire :reg_l15ctx_w34_din, width: 34
  wire :reg_l15ctx_w34_en
  wire :reg_l15ctx_w34_dout, width: 34
  wire :reg_l15data_w49_din, width: 49
  wire :reg_l15data_w49_en
  wire :reg_l15data_w49_dout, width: 49
  wire :mux1_vpn_hw1_w32_din0, width: 32
  wire :mux1_vpn_hw1_w32_din1, width: 32
  wire :mux1_vpn_hw1_w32_sel0
  wire :mux1_vpn_hw1_w32_dout, width: 32
  wire :ptr_cmp0_din0, width: 16
  wire :ptr_cmp0_din1, width: 16
  wire :ctx_cmp_din0, width: 16
  wire :ctx_cmp_din1, width: 16
  wire :rsvd_nor1_din1, width: 3
  wire :rsvd_nor1_din2, width: 3
  wire :rsvd_nor1_dout, width: 3
  wire :rsvd_nand1_din0
  wire :rsvd_nand1_din1
  wire :rsvd_nand1_din2
  wire :pgsz_inv1_dout, width: 4
  wire :pgsz_nand1_din0
  wire :pgsz_nand1_din1
  wire :pgsz_nand1_din2
  wire :pgsz_nand1_dout
  wire :pgsz_inv2_dout
  wire :pgsz_nand2_din0, width: 5
  wire :pgsz_nand2_din1, width: 5
  wire :pgsz_nand2_dout, width: 5
  wire :pgsz_nand3_din0, width: 2
  wire :pgsz_nand3_din1, width: 2
  wire :pgsz_nand3_din2, width: 2
  wire :pgsz_nand3_dout, width: 2
  wire :ptr_cmp1_din0, width: 16
  wire :ptr_cmp1_din1, width: 16
  wire :ptr_cmp2_din0, width: 16
  wire :ptr_cmp2_din1, width: 16
  wire :ra_zero_din, width: 16
  wire :minbuf_tte_data_w39_dout, width: 39
  wire :e0_tte_reg_w40_din, width: 40
  wire :e0_tte_reg_w40_en
  wire :e0_tte_reg_w40_dout, width: 40
  wire :e1_tte_reg_w40_din, width: 40
  wire :e1_tte_reg_w40_en
  wire :e1_tte_reg_w40_dout, width: 40
  wire :e2_tte_reg_w40_din, width: 40
  wire :e2_tte_reg_w40_en
  wire :e2_tte_reg_w40_dout, width: 40
  wire :e3_tte_reg_w40_din, width: 40
  wire :e3_tte_reg_w40_en
  wire :e3_tte_reg_w40_dout, width: 40
  wire :e4_tte_reg_w40_din, width: 40
  wire :e4_tte_reg_w40_en
  wire :e4_tte_reg_w40_dout, width: 40
  wire :e5_tte_reg_w40_din, width: 40
  wire :e5_tte_reg_w40_en
  wire :e5_tte_reg_w40_dout, width: 40
  wire :e6_tte_reg_w40_din, width: 40
  wire :e6_tte_reg_w40_en
  wire :e6_tte_reg_w40_dout, width: 40
  wire :e7_tte_reg_w40_din, width: 40
  wire :e7_tte_reg_w40_en
  wire :e7_tte_reg_w40_dout, width: 40
  wire :pred_row0_w32_dout, width: 32
  wire :pred_row1_w32_dout, width: 32
  wire :pred_row2_w32_dout, width: 32
  wire :pred_row3_w32_dout, width: 32
  wire :mux_pred0_m0_w16_din0, width: 16
  wire :mux_pred0_m0_w16_din1, width: 16
  wire :mux_pred0_m0_w16_din2, width: 16
  wire :mux_pred0_m0_w16_din3, width: 16
  wire :mux_pred0_m0_w16_din4, width: 16
  wire :mux_pred0_m0_w16_din5, width: 16
  wire :mux_pred0_m0_w16_din6, width: 16
  wire :mux_pred0_m0_w16_din7, width: 16
  wire :mux_pred0_m0_w16_sel, width: 3
  wire :mux_pred0_m0_w16_dout, width: 16
  wire :buf_pred0_m0_w16_dout, width: 16
  wire :mux_pred1_m0_w16_din0, width: 16
  wire :mux_pred1_m0_w16_din1, width: 16
  wire :mux_pred1_m0_w16_din2, width: 16
  wire :mux_pred1_m0_w16_din3, width: 16
  wire :mux_pred1_m0_w16_din4, width: 16
  wire :mux_pred1_m0_w16_din5, width: 16
  wire :mux_pred1_m0_w16_din6, width: 16
  wire :mux_pred1_m0_w16_din7, width: 16
  wire :mux_pred1_m0_w16_sel, width: 3
  wire :mux_pred1_m0_w16_dout, width: 16
  wire :buf_pred1_m0_w16_dout, width: 16
  wire :mux_predhw2_w32_sel, width: 2
  wire :mux_predhw2_w32_dout, width: 32
  wire :nand_newpredrow_w32_din0, width: 32
  wire :nand_newpredrow_w32_din1, width: 32
  wire :nand_newpredrow_w32_dout, width: 32
  wire :nand_oldpredrow_w32_din1, width: 32
  wire :nand_oldpredrow_w32_dout, width: 32
  wire :nand_predrow_w32_dout, width: 32
  wire :mux_predrow_w32_din0, width: 32
  wire :mux_predrow_w32_din1, width: 32
  wire :mux_predrow_w32_sel0
  wire :mux_predrow_w32_dout, width: 32
  wire :mux_ttedata_hw3_w40_sel0
  wire :mux_ttedata_hw3_w40_sel1
  wire :mux_ttedata_hw3_w40_sel2
  wire :mux_ttedata_hw3_w40_sel3
  wire :mux_ttedata_hw3_w40_sel4
  wire :mux_ttedata_hw3_w40_sel5
  wire :mux_ttedata_hw3_w40_sel6
  wire :mux_ttedata_hw3_w40_sel7
  wire :mux_ttedata_hw3_w40_dout, width: 40
  wire :mux_ramask_w15_din0, width: 15
  wire :mux_ramask_w15_din1, width: 15
  wire :mux_ramask_w15_din2, width: 15
  wire :mux_ramask_w15_din3, width: 15
  wire :mux_ramask_w15_sel0
  wire :mux_ramask_w15_sel1
  wire :mux_ramask_w15_sel2
  wire :mux_ramask_w15_dout, width: 15
  wire :reg_ramaskhw4_w15_dout, width: 15
  wire :reg_ttedatahw4_w40_dout, width: 40
  wire :reg_offsethw4_w27_din, width: 27
  wire :reg_offsethw4_w27_dout, width: 27
  wire :reg_rangehw4_w55_din, width: 55
  wire :reg_rangehw4_w55_dout, width: 55
  wire :inv1_w27_dout, width: 27
  wire :and1_w27_din0, width: 27
  wire :and1_w27_dout, width: 27
  wire :or1_w27_din0, width: 27
  wire :or1_w27_dout, width: 27
  wire :inv2_w28_din, width: 28
  wire :inv2_w28_dout, width: 28
  wire :inv3_w28_din, width: 28
  wire :inv3_w28_dout, width: 28
  wire :gt_lb_cla_rg0_cin
  wire :gt_lb_cla_rg0_din0, width: 32
  wire :gt_lb_cla_rg0_din1, width: 32
  wire :gt_lb_cla_rg0_dout, width: 32
  wire :lt_ub_cla_rg0_cin
  wire :lt_ub_cla_rg0_din0, width: 32
  wire :lt_ub_cla_rg0_din1, width: 32
  wire :lt_ub_cla_rg0_dout, width: 32
  wire :cla0_ratopa_cin
  wire :cla0_ratopa_din0, width: 12
  wire :cla0_ratopa_din1, width: 12
  wire :cla0_ratopa_dout, width: 12
  wire :cla1_ratopa_din0, width: 16
  wire :cla1_ratopa_din1, width: 16
  wire :cla1_ratopa_dout, width: 16
  wire :mux_tlbdatainhw4_w27_din1, width: 27
  wire :mux_tlbdatainhw4_w27_dout, width: 27
  wire :reg_tlbdatainhw5_w39_dout, width: 39
  wire :mux_vactx_w48_din0, width: 48
  wire :mux_vactx_w48_sel0
  wire :mux_vactx_w48_din1, width: 48
  wire :mux_vactx_w48_sel1
  wire :mux_vactx_w48_din2, width: 48
  wire :mux_vactx_w48_sel2
  wire :mux_vactx_w48_din3, width: 48
  wire :mux_vactx_w48_sel3
  wire :mux_vactx_w48_din4, width: 48
  wire :mux_vactx_w48_sel4
  wire :mux_vactx_w48_din5, width: 48
  wire :mux_vactx_w48_sel5
  wire :mux_vactx_w48_din6, width: 48
  wire :mux_vactx_w48_sel6
  wire :mux_vactx_w48_din7, width: 48
  wire :mux_vactx_w48_sel7
  wire :mux_vactx_w48_dout, width: 48
  wire :buf_vactx_w48_dout, width: 48
  wire :thrx_vpn_hw1_15_0, width: 16
  wire :thrx_vpn_hw1_25_16, width: 10
  wire :tte_tag_hw1_15_0, width: 16
  wire :tte_tag_hw1_41_16, width: 26
  wire :htd_dmiss_0_0
  wire :htd_dmiss_1_1
  wire :htd_dmiss_2_2
  wire :htd_dmiss_3_3
  wire :htd_dmiss_4_4
  wire :htd_dmiss_5_5
  wire :htd_dmiss_6_6
  wire :htd_dmiss_7_7
  wire :htd_sec_ctx_0_0
  wire :htd_sec_ctx_1_1
  wire :htd_sec_ctx_2_2
  wire :htd_sec_ctx_3_3
  wire :htd_sec_ctx_4_4
  wire :htd_sec_ctx_5_5
  wire :htd_sec_ctx_6_6
  wire :htd_sec_ctx_7_7
  wire :tsb_conf_8_0, width: 9
  wire :tsb_conf_39_13, width: 27
  wire :tsb_conf_63_61, width: 3
  wire :tsb_conf_m2_8_0, width: 9
  wire :tsb_conf_m2_39_13, width: 27
  wire :tsb_conf_m2_63_61, width: 3
  wire :htd_tte_tag_ptr_hw1_15_0, width: 16
  wire :htd_tte_tag_ptr_hw1_25_16, width: 10
  wire :htd_tte_tag_ptr_hw1_41_26, width: 16
  wire :htd_tte_data_hw1_3_0, width: 4
  wire :htd_tte_data_hw1_8_6, width: 3
  wire :htd_tte_data_hw1_12_10, width: 3
  wire :htd_tte_data_hw1_55_13, width: 43
  wire :htd_tte_data_hw1_63_62, width: 2
  wire :pgsize_illegal_0_0
  wire :pgsize_illegal_1_1
  wire :range0_hw4_53_0, width: 54
  wire :range0_hw4_63_63
  wire :pa_0_din_26_12, width: 15

  instance :test_rep0, MmuHtdDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :inv_tgt_z_w8, MmuHtdDpInvMacroWidth8
  port :tlu_mmu_tl_gt_0 => [:inv_tgt_z_w8, :din]
  port [:inv_tgt_z_w8, :dout] => :inv_tgt_z_w8_dout

  instance :or1_w8, MmuHtdDpOrMacroPorts2Width8
  port :tlu_iht_request => [:or1_w8, :din0]
  port :tlu_dht_request => [:or1_w8, :din1]
  port [:or1_w8, :dout] => :or1_w8_dout

  instance :reg_tlbmiss_w30, MmuHtdDpMsffMacroStack50cWidth30
  port :reg_tlbmiss_w30_din => [:reg_tlbmiss_w30, :din]
  port :l2clk => [:reg_tlbmiss_w30, :clk]
  port :reg_tlbmiss_w30_en => [:reg_tlbmiss_w30, :en]
  port :se => [:reg_tlbmiss_w30, :se]
  port :reg_tlbmiss_w30_scanin => [:reg_tlbmiss_w30, :scan_in]
  port :siclk => [:reg_tlbmiss_w30, :siclk]
  port :soclk => [:reg_tlbmiss_w30, :soclk]
  port :pce_ov => [:reg_tlbmiss_w30, :pce_ov]
  port :stop => [:reg_tlbmiss_w30, :stop]
  port [:reg_tlbmiss_w30, :dout] => :reg_tlbmiss_w30_dout
  port [:reg_tlbmiss_w30, :scan_out] => :reg_tlbmiss_w30_scanout

  instance :and_ictx0_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_0 => [:and_ictx0_w13, :din0]
  port :and_ictx0_w13_din1 => [:and_ictx0_w13, :din1]
  port [:and_ictx0_w13, :dout] => :and_ictx0_w13_dout

  instance :and_ictx1_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_1 => [:and_ictx1_w13, :din0]
  port :and_ictx1_w13_din1 => [:and_ictx1_w13, :din1]
  port [:and_ictx1_w13, :dout] => :and_ictx1_w13_dout

  instance :and_ictx2_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_2 => [:and_ictx2_w13, :din0]
  port :and_ictx2_w13_din1 => [:and_ictx2_w13, :din1]
  port [:and_ictx2_w13, :dout] => :and_ictx2_w13_dout

  instance :and_ictx3_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_3 => [:and_ictx3_w13, :din0]
  port :and_ictx3_w13_din1 => [:and_ictx3_w13, :din1]
  port [:and_ictx3_w13, :dout] => :and_ictx3_w13_dout

  instance :and_ictx4_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_4 => [:and_ictx4_w13, :din0]
  port :and_ictx4_w13_din1 => [:and_ictx4_w13, :din1]
  port [:and_ictx4_w13, :dout] => :and_ictx4_w13_dout

  instance :and_ictx5_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_5 => [:and_ictx5_w13, :din0]
  port :and_ictx5_w13_din1 => [:and_ictx5_w13, :din1]
  port [:and_ictx5_w13, :dout] => :and_ictx5_w13_dout

  instance :and_ictx6_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_6 => [:and_ictx6_w13, :din0]
  port :and_ictx6_w13_din1 => [:and_ictx6_w13, :din1]
  port [:and_ictx6_w13, :dout] => :and_ictx6_w13_dout

  instance :and_ictx7_w13, MmuHtdDpAndMacroStack50cWidth13
  port :asd_i_p_ctx_0_7 => [:and_ictx7_w13, :din0]
  port :and_ictx7_w13_din1 => [:and_ictx7_w13, :din1]
  port [:and_ictx7_w13, :dout] => :and_ictx7_w13_dout

  instance :reg0_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg0_vactx_w50_din0 => [:reg0_vactx_w50, :din0]
  port :reg0_vactx_w50_din1 => [:reg0_vactx_w50, :din1]
  port :reg0_vactx_w50_din2 => [:reg0_vactx_w50, :din2]
  port :reg0_vactx_w50_din3 => [:reg0_vactx_w50, :din3]
  port :reg0_vactx_w50_sel0 => [:reg0_vactx_w50, :sel0]
  port :reg0_vactx_w50_sel1 => [:reg0_vactx_w50, :sel1]
  port :reg0_vactx_w50_sel2 => [:reg0_vactx_w50, :sel2]
  port :l2clk => [:reg0_vactx_w50, :clk]
  port :reg0_vactx_w50_en => [:reg0_vactx_w50, :en]
  port :se => [:reg0_vactx_w50, :se]
  port :reg0_vactx_w50_scanin => [:reg0_vactx_w50, :scan_in]
  port :siclk => [:reg0_vactx_w50, :siclk]
  port :soclk => [:reg0_vactx_w50, :soclk]
  port :pce_ov => [:reg0_vactx_w50, :pce_ov]
  port :stop => [:reg0_vactx_w50, :stop]
  port [:reg0_vactx_w50, :dout] => :reg0_vactx_w50_dout
  port [:reg0_vactx_w50, :scan_out] => :reg0_vactx_w50_scanout

  instance :reg1_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg1_vactx_w50_din0 => [:reg1_vactx_w50, :din0]
  port :reg1_vactx_w50_din1 => [:reg1_vactx_w50, :din1]
  port :reg1_vactx_w50_din2 => [:reg1_vactx_w50, :din2]
  port :reg1_vactx_w50_din3 => [:reg1_vactx_w50, :din3]
  port :reg1_vactx_w50_sel0 => [:reg1_vactx_w50, :sel0]
  port :reg1_vactx_w50_sel1 => [:reg1_vactx_w50, :sel1]
  port :reg1_vactx_w50_sel2 => [:reg1_vactx_w50, :sel2]
  port :l2clk => [:reg1_vactx_w50, :clk]
  port :reg1_vactx_w50_en => [:reg1_vactx_w50, :en]
  port :se => [:reg1_vactx_w50, :se]
  port :reg1_vactx_w50_scanin => [:reg1_vactx_w50, :scan_in]
  port :siclk => [:reg1_vactx_w50, :siclk]
  port :soclk => [:reg1_vactx_w50, :soclk]
  port :pce_ov => [:reg1_vactx_w50, :pce_ov]
  port :stop => [:reg1_vactx_w50, :stop]
  port [:reg1_vactx_w50, :dout] => :reg1_vactx_w50_dout
  port [:reg1_vactx_w50, :scan_out] => :reg1_vactx_w50_scanout

  instance :reg2_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg2_vactx_w50_din0 => [:reg2_vactx_w50, :din0]
  port :reg2_vactx_w50_din1 => [:reg2_vactx_w50, :din1]
  port :reg2_vactx_w50_din2 => [:reg2_vactx_w50, :din2]
  port :reg2_vactx_w50_din3 => [:reg2_vactx_w50, :din3]
  port :reg2_vactx_w50_sel0 => [:reg2_vactx_w50, :sel0]
  port :reg2_vactx_w50_sel1 => [:reg2_vactx_w50, :sel1]
  port :reg2_vactx_w50_sel2 => [:reg2_vactx_w50, :sel2]
  port :l2clk => [:reg2_vactx_w50, :clk]
  port :reg2_vactx_w50_en => [:reg2_vactx_w50, :en]
  port :se => [:reg2_vactx_w50, :se]
  port :reg2_vactx_w50_scanin => [:reg2_vactx_w50, :scan_in]
  port :siclk => [:reg2_vactx_w50, :siclk]
  port :soclk => [:reg2_vactx_w50, :soclk]
  port :pce_ov => [:reg2_vactx_w50, :pce_ov]
  port :stop => [:reg2_vactx_w50, :stop]
  port [:reg2_vactx_w50, :dout] => :reg2_vactx_w50_dout
  port [:reg2_vactx_w50, :scan_out] => :reg2_vactx_w50_scanout

  instance :reg3_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg3_vactx_w50_din0 => [:reg3_vactx_w50, :din0]
  port :reg3_vactx_w50_din1 => [:reg3_vactx_w50, :din1]
  port :reg3_vactx_w50_din2 => [:reg3_vactx_w50, :din2]
  port :reg3_vactx_w50_din3 => [:reg3_vactx_w50, :din3]
  port :reg3_vactx_w50_sel0 => [:reg3_vactx_w50, :sel0]
  port :reg3_vactx_w50_sel1 => [:reg3_vactx_w50, :sel1]
  port :reg3_vactx_w50_sel2 => [:reg3_vactx_w50, :sel2]
  port :l2clk => [:reg3_vactx_w50, :clk]
  port :reg3_vactx_w50_en => [:reg3_vactx_w50, :en]
  port :se => [:reg3_vactx_w50, :se]
  port :reg3_vactx_w50_scanin => [:reg3_vactx_w50, :scan_in]
  port :siclk => [:reg3_vactx_w50, :siclk]
  port :soclk => [:reg3_vactx_w50, :soclk]
  port :pce_ov => [:reg3_vactx_w50, :pce_ov]
  port :stop => [:reg3_vactx_w50, :stop]
  port [:reg3_vactx_w50, :dout] => :reg3_vactx_w50_dout
  port [:reg3_vactx_w50, :scan_out] => :reg3_vactx_w50_scanout

  instance :reg4_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg4_vactx_w50_din0 => [:reg4_vactx_w50, :din0]
  port :reg4_vactx_w50_din1 => [:reg4_vactx_w50, :din1]
  port :reg4_vactx_w50_din2 => [:reg4_vactx_w50, :din2]
  port :reg4_vactx_w50_din3 => [:reg4_vactx_w50, :din3]
  port :reg4_vactx_w50_sel0 => [:reg4_vactx_w50, :sel0]
  port :reg4_vactx_w50_sel1 => [:reg4_vactx_w50, :sel1]
  port :reg4_vactx_w50_sel2 => [:reg4_vactx_w50, :sel2]
  port :l2clk => [:reg4_vactx_w50, :clk]
  port :reg4_vactx_w50_en => [:reg4_vactx_w50, :en]
  port :se => [:reg4_vactx_w50, :se]
  port :reg4_vactx_w50_scanin => [:reg4_vactx_w50, :scan_in]
  port :siclk => [:reg4_vactx_w50, :siclk]
  port :soclk => [:reg4_vactx_w50, :soclk]
  port :pce_ov => [:reg4_vactx_w50, :pce_ov]
  port :stop => [:reg4_vactx_w50, :stop]
  port [:reg4_vactx_w50, :dout] => :reg4_vactx_w50_dout
  port [:reg4_vactx_w50, :scan_out] => :reg4_vactx_w50_scanout

  instance :reg5_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg5_vactx_w50_din0 => [:reg5_vactx_w50, :din0]
  port :reg5_vactx_w50_din1 => [:reg5_vactx_w50, :din1]
  port :reg5_vactx_w50_din2 => [:reg5_vactx_w50, :din2]
  port :reg5_vactx_w50_din3 => [:reg5_vactx_w50, :din3]
  port :reg5_vactx_w50_sel0 => [:reg5_vactx_w50, :sel0]
  port :reg5_vactx_w50_sel1 => [:reg5_vactx_w50, :sel1]
  port :reg5_vactx_w50_sel2 => [:reg5_vactx_w50, :sel2]
  port :l2clk => [:reg5_vactx_w50, :clk]
  port :reg5_vactx_w50_en => [:reg5_vactx_w50, :en]
  port :se => [:reg5_vactx_w50, :se]
  port :reg5_vactx_w50_scanin => [:reg5_vactx_w50, :scan_in]
  port :siclk => [:reg5_vactx_w50, :siclk]
  port :soclk => [:reg5_vactx_w50, :soclk]
  port :pce_ov => [:reg5_vactx_w50, :pce_ov]
  port :stop => [:reg5_vactx_w50, :stop]
  port [:reg5_vactx_w50, :dout] => :reg5_vactx_w50_dout
  port [:reg5_vactx_w50, :scan_out] => :reg5_vactx_w50_scanout

  instance :reg6_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg6_vactx_w50_din0 => [:reg6_vactx_w50, :din0]
  port :reg6_vactx_w50_din1 => [:reg6_vactx_w50, :din1]
  port :reg6_vactx_w50_din2 => [:reg6_vactx_w50, :din2]
  port :reg6_vactx_w50_din3 => [:reg6_vactx_w50, :din3]
  port :reg6_vactx_w50_sel0 => [:reg6_vactx_w50, :sel0]
  port :reg6_vactx_w50_sel1 => [:reg6_vactx_w50, :sel1]
  port :reg6_vactx_w50_sel2 => [:reg6_vactx_w50, :sel2]
  port :l2clk => [:reg6_vactx_w50, :clk]
  port :reg6_vactx_w50_en => [:reg6_vactx_w50, :en]
  port :se => [:reg6_vactx_w50, :se]
  port :reg6_vactx_w50_scanin => [:reg6_vactx_w50, :scan_in]
  port :siclk => [:reg6_vactx_w50, :siclk]
  port :soclk => [:reg6_vactx_w50, :soclk]
  port :pce_ov => [:reg6_vactx_w50, :pce_ov]
  port :stop => [:reg6_vactx_w50, :stop]
  port [:reg6_vactx_w50, :dout] => :reg6_vactx_w50_dout
  port [:reg6_vactx_w50, :scan_out] => :reg6_vactx_w50_scanout

  instance :reg7_vactx_w50, MmuHtdDpMsffMacroMuxAopePorts4Stack50cWidth50
  port :reg7_vactx_w50_din0 => [:reg7_vactx_w50, :din0]
  port :reg7_vactx_w50_din1 => [:reg7_vactx_w50, :din1]
  port :reg7_vactx_w50_din2 => [:reg7_vactx_w50, :din2]
  port :reg7_vactx_w50_din3 => [:reg7_vactx_w50, :din3]
  port :reg7_vactx_w50_sel0 => [:reg7_vactx_w50, :sel0]
  port :reg7_vactx_w50_sel1 => [:reg7_vactx_w50, :sel1]
  port :reg7_vactx_w50_sel2 => [:reg7_vactx_w50, :sel2]
  port :l2clk => [:reg7_vactx_w50, :clk]
  port :reg7_vactx_w50_en => [:reg7_vactx_w50, :en]
  port :se => [:reg7_vactx_w50, :se]
  port :reg7_vactx_w50_scanin => [:reg7_vactx_w50, :scan_in]
  port :siclk => [:reg7_vactx_w50, :siclk]
  port :soclk => [:reg7_vactx_w50, :soclk]
  port :pce_ov => [:reg7_vactx_w50, :pce_ov]
  port :stop => [:reg7_vactx_w50, :stop]
  port [:reg7_vactx_w50, :dout] => :reg7_vactx_w50_dout
  port [:reg7_vactx_w50, :scan_out] => :reg7_vactx_w50_scanout

  instance :ctx0_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx0_zd_cmp_din => [:ctx0_zd_cmp, :din]
  port [:ctx0_zd_cmp, :dout] => :ctx0_zd_cmp_dout

  instance :ctx1_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx1_zd_cmp_din => [:ctx1_zd_cmp, :din]
  port [:ctx1_zd_cmp, :dout] => :ctx1_zd_cmp_dout

  instance :ctx2_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx2_zd_cmp_din => [:ctx2_zd_cmp, :din]
  port [:ctx2_zd_cmp, :dout] => :ctx2_zd_cmp_dout

  instance :ctx3_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx3_zd_cmp_din => [:ctx3_zd_cmp, :din]
  port [:ctx3_zd_cmp, :dout] => :ctx3_zd_cmp_dout

  instance :ctx4_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx4_zd_cmp_din => [:ctx4_zd_cmp, :din]
  port [:ctx4_zd_cmp, :dout] => :ctx4_zd_cmp_dout

  instance :ctx5_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx5_zd_cmp_din => [:ctx5_zd_cmp, :din]
  port [:ctx5_zd_cmp, :dout] => :ctx5_zd_cmp_dout

  instance :ctx6_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx6_zd_cmp_din => [:ctx6_zd_cmp, :din]
  port [:ctx6_zd_cmp, :dout] => :ctx6_zd_cmp_dout

  instance :ctx7_zd_cmp, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ctx7_zd_cmp_din => [:ctx7_zd_cmp, :din]
  port [:ctx7_zd_cmp, :dout] => :ctx7_zd_cmp_dout

  instance :buf_ctx0_w8, MmuHtdDpBuffMacroStack50cWidth8
  port :htd_zeroctx_m0_prebuf => [:buf_ctx0_w8, :din]
  port [:buf_ctx0_w8, :dout] => :buf_ctx0_w8_dout

  instance :mux_va_m00_w33, MmuHtdDpMuxMacroDmux8xMuxAonpePorts4Stack58cWidth33
  port :mux_va_m00_w33_din0 => [:mux_va_m00_w33, :din0]
  port :mux_va_m00_w33_sel0 => [:mux_va_m00_w33, :sel0]
  port :mux_va_m00_w33_din1 => [:mux_va_m00_w33, :din1]
  port :mux_va_m00_w33_sel1 => [:mux_va_m00_w33, :sel1]
  port :mux_va_m00_w33_din2 => [:mux_va_m00_w33, :din2]
  port :mux_va_m00_w33_sel2 => [:mux_va_m00_w33, :sel2]
  port :mux_va_m00_w33_din3 => [:mux_va_m00_w33, :din3]
  port :mux_va_m00_w33_sel3 => [:mux_va_m00_w33, :sel3]
  port [:mux_va_m00_w33, :dout] => :mux_va_m00_w33_dout

  instance :mux_va_m01_w33, MmuHtdDpMuxMacroDmux8xMuxAonpePorts4Stack58cWidth33
  port :mux_va_m01_w33_din0 => [:mux_va_m01_w33, :din0]
  port :mux_va_m01_w33_sel0 => [:mux_va_m01_w33, :sel0]
  port :mux_va_m01_w33_din1 => [:mux_va_m01_w33, :din1]
  port :mux_va_m01_w33_sel1 => [:mux_va_m01_w33, :sel1]
  port :mux_va_m01_w33_din2 => [:mux_va_m01_w33, :din2]
  port :mux_va_m01_w33_sel2 => [:mux_va_m01_w33, :sel2]
  port :mux_va_m01_w33_din3 => [:mux_va_m01_w33, :din3]
  port :mux_va_m01_w33_sel3 => [:mux_va_m01_w33, :sel3]
  port [:mux_va_m01_w33, :dout] => :mux_va_m01_w33_dout

  instance :xor0_0_w12, MmuHtdDpXorMacroPorts3Stack64cWidth12
  port :xor0_0_w12_din0 => [:xor0_0_w12, :din0]
  port :xor0_0_w12_din1 => [:xor0_0_w12, :din1]
  port :xor0_0_w12_din2 => [:xor0_0_w12, :din2]
  port [:xor0_0_w12, :dout] => :xor0_0_w12_dout

  instance :xor0_1_w6, MmuHtdDpXorMacroPorts2Stack64cWidth6
  port :xor0_1_w6_din0 => [:xor0_1_w6, :din0]
  port :xor0_1_w6_din1 => [:xor0_1_w6, :din1]
  port [:xor0_1_w6, :dout] => :xor0_1_w6_dout

  instance :xor1_0_w12, MmuHtdDpXorMacroPorts3Stack64cWidth12
  port :xor1_0_w12_din0 => [:xor1_0_w12, :din0]
  port :xor1_0_w12_din1 => [:xor1_0_w12, :din1]
  port :xor1_0_w12_din2 => [:xor1_0_w12, :din2]
  port [:xor1_0_w12, :dout] => :xor1_0_w12_dout

  instance :xor1_1_w6, MmuHtdDpXorMacroPorts2Stack64cWidth6
  port :xor1_1_w6_din0 => [:xor1_1_w6, :din0]
  port :xor1_1_w6_din1 => [:xor1_1_w6, :din1]
  port [:xor1_1_w6, :dout] => :xor1_1_w6_dout

  instance :mux0_mra_data_w40, MmuHtdDpMuxMacroMuxPgpePorts2Stack58cWidth40
  port :mux0_mra_data_w40_din0 => [:mux0_mra_data_w40, :din0]
  port :mux0_mra_data_w40_din1 => [:mux0_mra_data_w40, :din1]
  port :htc_mra_sel_0 => [:mux0_mra_data_w40, :sel0]
  port [:mux0_mra_data_w40, :dout] => :mux0_mra_data_w40_dout

  instance :mux1_mra_data_w42, MmuHtdDpMuxMacroMuxPgpePorts2Stack58cWidth42
  port :mux1_mra_data_w42_din0 => [:mux1_mra_data_w42, :din0]
  port :mux1_mra_data_w42_din1 => [:mux1_mra_data_w42, :din1]
  port :htc_mra_sel_0 => [:mux1_mra_data_w42, :sel0]
  port [:mux1_mra_data_w42, :dout] => :mux1_mra_data_w42_dout

  instance :mux3_mra_data_w39, MmuHtdDpMuxMacroMuxPgpePorts2Stack58cWidth39
  port :mux3_mra_data_w39_din0 => [:mux3_mra_data_w39, :din0]
  port :mux3_mra_data_w39_din1 => [:mux3_mra_data_w39, :din1]
  port :htc_sel_mra_lo => [:mux3_mra_data_w39, :sel0]
  port [:mux3_mra_data_w39, :dout] => :mux3_mra_data_w39_dout

  instance :reg_tsbconf_m2_w39, MmuHtdDpMsffMacroStack58cWidth39
  port :reg_tsbconf_m2_w39_din => [:reg_tsbconf_m2_w39, :din]
  port :l2clk => [:reg_tsbconf_m2_w39, :clk]
  port :htc_m1_clken => [:reg_tsbconf_m2_w39, :en]
  port :se => [:reg_tsbconf_m2_w39, :se]
  port :reg_tsbconf_m2_w39_scanin => [:reg_tsbconf_m2_w39, :scan_in]
  port :siclk => [:reg_tsbconf_m2_w39, :siclk]
  port :soclk => [:reg_tsbconf_m2_w39, :soclk]
  port :pce_ov => [:reg_tsbconf_m2_w39, :pce_ov]
  port :stop => [:reg_tsbconf_m2_w39, :stop]
  port [:reg_tsbconf_m2_w39, :dout] => :reg_tsbconf_m2_w39_dout
  port [:reg_tsbconf_m2_w39, :scan_out] => :reg_tsbconf_m2_w39_scanout

  instance :mux_tsb_ctlpkt_w28, MmuHtdDpMuxMacroMuxAodecPorts4Stack50cWidth28
  port :mux_tsb_ctlpkt_w28_din0 => [:mux_tsb_ctlpkt_w28, :din0]
  port :mux_tsb_ctlpkt_w28_din1 => [:mux_tsb_ctlpkt_w28, :din1]
  port :mux_tsb_ctlpkt_w28_din2 => [:mux_tsb_ctlpkt_w28, :din2]
  port :mux_tsb_ctlpkt_w28_din3 => [:mux_tsb_ctlpkt_w28, :din3]
  port :htc_conf_index_m2 => [:mux_tsb_ctlpkt_w28, :sel]
  port [:mux_tsb_ctlpkt_w28, :dout] => :mux_tsb_ctlpkt_w28_dout

  instance :reg0_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg0_tsbcfg_w28_din => [:reg0_tsbcfg_w28, :din]
  port :l2clk => [:reg0_tsbcfg_w28, :clk]
  port :reg0_tsbcfg_w28_en => [:reg0_tsbcfg_w28, :en]
  port :se => [:reg0_tsbcfg_w28, :se]
  port :reg0_tsbcfg_w28_scanin => [:reg0_tsbcfg_w28, :scan_in]
  port :siclk => [:reg0_tsbcfg_w28, :siclk]
  port :soclk => [:reg0_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg0_tsbcfg_w28, :pce_ov]
  port :stop => [:reg0_tsbcfg_w28, :stop]
  port [:reg0_tsbcfg_w28, :dout] => :reg0_tsbcfg_w28_dout
  port [:reg0_tsbcfg_w28, :scan_out] => :reg0_tsbcfg_w28_scanout

  instance :reg1_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg1_tsbcfg_w28_din => [:reg1_tsbcfg_w28, :din]
  port :l2clk => [:reg1_tsbcfg_w28, :clk]
  port :reg1_tsbcfg_w28_en => [:reg1_tsbcfg_w28, :en]
  port :se => [:reg1_tsbcfg_w28, :se]
  port :reg1_tsbcfg_w28_scanin => [:reg1_tsbcfg_w28, :scan_in]
  port :siclk => [:reg1_tsbcfg_w28, :siclk]
  port :soclk => [:reg1_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg1_tsbcfg_w28, :pce_ov]
  port :stop => [:reg1_tsbcfg_w28, :stop]
  port [:reg1_tsbcfg_w28, :dout] => :reg1_tsbcfg_w28_dout
  port [:reg1_tsbcfg_w28, :scan_out] => :reg1_tsbcfg_w28_scanout

  instance :reg2_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg2_tsbcfg_w28_din => [:reg2_tsbcfg_w28, :din]
  port :l2clk => [:reg2_tsbcfg_w28, :clk]
  port :reg2_tsbcfg_w28_en => [:reg2_tsbcfg_w28, :en]
  port :se => [:reg2_tsbcfg_w28, :se]
  port :reg2_tsbcfg_w28_scanin => [:reg2_tsbcfg_w28, :scan_in]
  port :siclk => [:reg2_tsbcfg_w28, :siclk]
  port :soclk => [:reg2_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg2_tsbcfg_w28, :pce_ov]
  port :stop => [:reg2_tsbcfg_w28, :stop]
  port [:reg2_tsbcfg_w28, :dout] => :reg2_tsbcfg_w28_dout
  port [:reg2_tsbcfg_w28, :scan_out] => :reg2_tsbcfg_w28_scanout

  instance :reg3_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg3_tsbcfg_w28_din => [:reg3_tsbcfg_w28, :din]
  port :l2clk => [:reg3_tsbcfg_w28, :clk]
  port :reg3_tsbcfg_w28_en => [:reg3_tsbcfg_w28, :en]
  port :se => [:reg3_tsbcfg_w28, :se]
  port :reg3_tsbcfg_w28_scanin => [:reg3_tsbcfg_w28, :scan_in]
  port :siclk => [:reg3_tsbcfg_w28, :siclk]
  port :soclk => [:reg3_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg3_tsbcfg_w28, :pce_ov]
  port :stop => [:reg3_tsbcfg_w28, :stop]
  port [:reg3_tsbcfg_w28, :dout] => :reg3_tsbcfg_w28_dout
  port [:reg3_tsbcfg_w28, :scan_out] => :reg3_tsbcfg_w28_scanout

  instance :reg4_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg4_tsbcfg_w28_din => [:reg4_tsbcfg_w28, :din]
  port :l2clk => [:reg4_tsbcfg_w28, :clk]
  port :reg4_tsbcfg_w28_en => [:reg4_tsbcfg_w28, :en]
  port :se => [:reg4_tsbcfg_w28, :se]
  port :reg4_tsbcfg_w28_scanin => [:reg4_tsbcfg_w28, :scan_in]
  port :siclk => [:reg4_tsbcfg_w28, :siclk]
  port :soclk => [:reg4_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg4_tsbcfg_w28, :pce_ov]
  port :stop => [:reg4_tsbcfg_w28, :stop]
  port [:reg4_tsbcfg_w28, :dout] => :reg4_tsbcfg_w28_dout
  port [:reg4_tsbcfg_w28, :scan_out] => :reg4_tsbcfg_w28_scanout

  instance :reg5_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg5_tsbcfg_w28_din => [:reg5_tsbcfg_w28, :din]
  port :l2clk => [:reg5_tsbcfg_w28, :clk]
  port :reg5_tsbcfg_w28_en => [:reg5_tsbcfg_w28, :en]
  port :se => [:reg5_tsbcfg_w28, :se]
  port :reg5_tsbcfg_w28_scanin => [:reg5_tsbcfg_w28, :scan_in]
  port :siclk => [:reg5_tsbcfg_w28, :siclk]
  port :soclk => [:reg5_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg5_tsbcfg_w28, :pce_ov]
  port :stop => [:reg5_tsbcfg_w28, :stop]
  port [:reg5_tsbcfg_w28, :dout] => :reg5_tsbcfg_w28_dout
  port [:reg5_tsbcfg_w28, :scan_out] => :reg5_tsbcfg_w28_scanout

  instance :reg6_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg6_tsbcfg_w28_din => [:reg6_tsbcfg_w28, :din]
  port :l2clk => [:reg6_tsbcfg_w28, :clk]
  port :reg6_tsbcfg_w28_en => [:reg6_tsbcfg_w28, :en]
  port :se => [:reg6_tsbcfg_w28, :se]
  port :reg6_tsbcfg_w28_scanin => [:reg6_tsbcfg_w28, :scan_in]
  port :siclk => [:reg6_tsbcfg_w28, :siclk]
  port :soclk => [:reg6_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg6_tsbcfg_w28, :pce_ov]
  port :stop => [:reg6_tsbcfg_w28, :stop]
  port [:reg6_tsbcfg_w28, :dout] => :reg6_tsbcfg_w28_dout
  port [:reg6_tsbcfg_w28, :scan_out] => :reg6_tsbcfg_w28_scanout

  instance :reg7_tsbcfg_w28, MmuHtdDpMsffMacroStack50cWidth28
  port :reg7_tsbcfg_w28_din => [:reg7_tsbcfg_w28, :din]
  port :l2clk => [:reg7_tsbcfg_w28, :clk]
  port :reg7_tsbcfg_w28_en => [:reg7_tsbcfg_w28, :en]
  port :se => [:reg7_tsbcfg_w28, :se]
  port :reg7_tsbcfg_w28_scanin => [:reg7_tsbcfg_w28, :scan_in]
  port :siclk => [:reg7_tsbcfg_w28, :siclk]
  port :soclk => [:reg7_tsbcfg_w28, :soclk]
  port :pce_ov => [:reg7_tsbcfg_w28, :pce_ov]
  port :stop => [:reg7_tsbcfg_w28, :stop]
  port [:reg7_tsbcfg_w28, :dout] => :reg7_tsbcfg_w28_dout
  port [:reg7_tsbcfg_w28, :scan_out] => :reg7_tsbcfg_w28_scanout

  instance :mux_tsbcfg_m2_w28, MmuHtdDpMuxMacroMuxAonpePorts8Stack50cWidth28
  port :mux_tsbcfg_m2_w28_din0 => [:mux_tsbcfg_m2_w28, :din0]
  port :mux_tsbcfg_m2_w28_sel0 => [:mux_tsbcfg_m2_w28, :sel0]
  port :mux_tsbcfg_m2_w28_din1 => [:mux_tsbcfg_m2_w28, :din1]
  port :mux_tsbcfg_m2_w28_sel1 => [:mux_tsbcfg_m2_w28, :sel1]
  port :mux_tsbcfg_m2_w28_din2 => [:mux_tsbcfg_m2_w28, :din2]
  port :mux_tsbcfg_m2_w28_sel2 => [:mux_tsbcfg_m2_w28, :sel2]
  port :mux_tsbcfg_m2_w28_din3 => [:mux_tsbcfg_m2_w28, :din3]
  port :mux_tsbcfg_m2_w28_sel3 => [:mux_tsbcfg_m2_w28, :sel3]
  port :mux_tsbcfg_m2_w28_din4 => [:mux_tsbcfg_m2_w28, :din4]
  port :mux_tsbcfg_m2_w28_sel4 => [:mux_tsbcfg_m2_w28, :sel4]
  port :mux_tsbcfg_m2_w28_din5 => [:mux_tsbcfg_m2_w28, :din5]
  port :mux_tsbcfg_m2_w28_sel5 => [:mux_tsbcfg_m2_w28, :sel5]
  port :mux_tsbcfg_m2_w28_din6 => [:mux_tsbcfg_m2_w28, :din6]
  port :mux_tsbcfg_m2_w28_sel6 => [:mux_tsbcfg_m2_w28, :sel6]
  port :mux_tsbcfg_m2_w28_din7 => [:mux_tsbcfg_m2_w28, :din7]
  port :mux_tsbcfg_m2_w28_sel7 => [:mux_tsbcfg_m2_w28, :sel7]
  port [:mux_tsbcfg_m2_w28, :dout] => :mux_tsbcfg_m2_w28_dout

  instance :mux_va_m2_w35, MmuHtdDpMuxMacroLeft13MuxAonpePorts8Stack50cWidth35
  port :thr0_va_ff => [:mux_va_m2_w35, :din0]
  port :mux_va_m2_w35_sel0 => [:mux_va_m2_w35, :sel0]
  port :thr1_va_ff => [:mux_va_m2_w35, :din1]
  port :mux_va_m2_w35_sel1 => [:mux_va_m2_w35, :sel1]
  port :thr2_va_ff => [:mux_va_m2_w35, :din2]
  port :mux_va_m2_w35_sel2 => [:mux_va_m2_w35, :sel2]
  port :thr3_va_ff => [:mux_va_m2_w35, :din3]
  port :mux_va_m2_w35_sel3 => [:mux_va_m2_w35, :sel3]
  port :thr4_va_ff => [:mux_va_m2_w35, :din4]
  port :mux_va_m2_w35_sel4 => [:mux_va_m2_w35, :sel4]
  port :thr5_va_ff => [:mux_va_m2_w35, :din5]
  port :mux_va_m2_w35_sel5 => [:mux_va_m2_w35, :sel5]
  port :thr6_va_ff => [:mux_va_m2_w35, :din6]
  port :mux_va_m2_w35_sel6 => [:mux_va_m2_w35, :sel6]
  port :thr7_va_ff => [:mux_va_m2_w35, :din7]
  port :mux_va_m2_w35_sel7 => [:mux_va_m2_w35, :sel7]
  port [:mux_va_m2_w35, :dout] => :mux_va_m2_w35_dout

  instance :buf_va_m2_w35, MmuHtdDpBuffMacroLeft13Stack50cWidth35
  port :htd_va_prebuf => [:buf_va_m2_w35, :din]
  port [:buf_va_m2_w35, :dout] => :buf_va_m2_w35_dout

  instance :mux_vpn_w24, MmuHtdDpMuxMacroMuxAopePorts4Stack50cWidth24
  port :mux_vpn_w24_din0 => [:mux_vpn_w24, :din0]
  port :mux_vpn_w24_din1 => [:mux_vpn_w24, :din1]
  port :mux_vpn_w24_din2 => [:mux_vpn_w24, :din2]
  port :mux_vpn_w24_din3 => [:mux_vpn_w24, :din3]
  port :mux_vpn_w24_sel0 => [:mux_vpn_w24, :sel0]
  port :mux_vpn_w24_sel1 => [:mux_vpn_w24, :sel1]
  port :mux_vpn_w24_sel2 => [:mux_vpn_w24, :sel2]
  port [:mux_vpn_w24, :dout] => :mux_vpn_w24_dout

  instance :mux_tsb0_7_w36, MmuHtdDpMuxMacroMuxAodecPorts8Stack50cWidth36
  port :mux_tsb0_7_w36_din0 => [:mux_tsb0_7_w36, :din0]
  port :mux_tsb0_7_w36_din1 => [:mux_tsb0_7_w36, :din1]
  port :mux_tsb0_7_w36_din2 => [:mux_tsb0_7_w36, :din2]
  port :mux_tsb0_7_w36_din3 => [:mux_tsb0_7_w36, :din3]
  port :mux_tsb0_7_w36_din4 => [:mux_tsb0_7_w36, :din4]
  port :mux_tsb0_7_w36_din5 => [:mux_tsb0_7_w36, :din5]
  port :mux_tsb0_7_w36_din6 => [:mux_tsb0_7_w36, :din6]
  port :mux_tsb0_7_w36_din7 => [:mux_tsb0_7_w36, :din7]
  port :mux_tsb0_7_w36_sel => [:mux_tsb0_7_w36, :sel]
  port [:mux_tsb0_7_w36, :dout] => :mux_tsb0_7_w36_dout

  instance :mux_tsb8_15_w36, MmuHtdDpMuxMacroMuxAodecPorts8Stack50cWidth36
  port :mux_tsb8_15_w36_din0 => [:mux_tsb8_15_w36, :din0]
  port :mux_tsb8_15_w36_din1 => [:mux_tsb8_15_w36, :din1]
  port :mux_tsb8_15_w36_din2 => [:mux_tsb8_15_w36, :din2]
  port :mux_tsb8_15_w36_din3 => [:mux_tsb8_15_w36, :din3]
  port :mux_tsb8_15_w36_din4 => [:mux_tsb8_15_w36, :din4]
  port :mux_tsb8_15_w36_din5 => [:mux_tsb8_15_w36, :din5]
  port :mux_tsb8_15_w36_din6 => [:mux_tsb8_15_w36, :din6]
  port :mux_tsb8_15_w36_din7 => [:mux_tsb8_15_w36, :din7]
  port :mux_tsb8_15_w36_sel => [:mux_tsb8_15_w36, :sel]
  port [:mux_tsb8_15_w36, :dout] => :mux_tsb8_15_w36_dout

  instance :mux_tsb_w36, MmuHtdDpMuxMacroMuxPgpePorts2Stack50cWidth36
  port :tsbptr1 => [:mux_tsb_w36, :din0]
  port :tsbptr0 => [:mux_tsb_w36, :din1]
  port :mux_tsb_w36_sel0 => [:mux_tsb_w36, :sel0]
  port [:mux_tsb_w36, :dout] => :mux_tsb_w36_dout

  instance :reg_q1addr_w36, MmuHtdDpMsffMacroStack50cWidth36
  port :l15_addr => [:reg_q1addr_w36, :din]
  port :l2clk => [:reg_q1addr_w36, :clk]
  port :htc_wr_q1new => [:reg_q1addr_w36, :en]
  port :se => [:reg_q1addr_w36, :se]
  port :reg_q1addr_w36_scanin => [:reg_q1addr_w36, :scan_in]
  port :siclk => [:reg_q1addr_w36, :siclk]
  port :soclk => [:reg_q1addr_w36, :soclk]
  port :pce_ov => [:reg_q1addr_w36, :pce_ov]
  port :stop => [:reg_q1addr_w36, :stop]
  port [:reg_q1addr_w36, :dout] => :reg_q1addr_w36_dout
  port [:reg_q1addr_w36, :scan_out] => :reg_q1addr_w36_scanout

  instance :mux_q0addr_ng_w36, MmuHtdDpMuxMacroMuxAopePorts2Stack50cWidth36
  port :l15_addr => [:mux_q0addr_ng_w36, :din0]
  port :q0_addr => [:mux_q0addr_ng_w36, :din1]
  port :htc_wr_q0new_nogrant => [:mux_q0addr_ng_w36, :sel0]
  port [:mux_q0addr_ng_w36, :dout] => :mux_q0addr_ng_w36_dout

  instance :reg_q0addr_ng_w36, MmuHtdDpMsffMacroStack50cWidth36
  port :q0_addr_in_nogrant => [:reg_q0addr_ng_w36, :din]
  port :l2clk => [:reg_q0addr_ng_w36, :clk]
  port :reg_q0addr_ng_w36_en => [:reg_q0addr_ng_w36, :en]
  port :se => [:reg_q0addr_ng_w36, :se]
  port :reg_q0addr_ng_w36_scanin => [:reg_q0addr_ng_w36, :scan_in]
  port :siclk => [:reg_q0addr_ng_w36, :siclk]
  port :soclk => [:reg_q0addr_ng_w36, :soclk]
  port :pce_ov => [:reg_q0addr_ng_w36, :pce_ov]
  port :stop => [:reg_q0addr_ng_w36, :stop]
  port [:reg_q0addr_ng_w36, :dout] => :reg_q0addr_ng_w36_dout
  port [:reg_q0addr_ng_w36, :scan_out] => :reg_q0addr_ng_w36_scanout

  instance :mux_q0addr_g_w36, MmuHtdDpMuxMacroMuxAopePorts3Stack50cWidth36
  port :l15_addr => [:mux_q0addr_g_w36, :din0]
  port :q1_addr => [:mux_q0addr_g_w36, :din1]
  port :q0_addr => [:mux_q0addr_g_w36, :din2]
  port :htc_wr_q0new_grant => [:mux_q0addr_g_w36, :sel0]
  port :htc_shift_q1_grant => [:mux_q0addr_g_w36, :sel1]
  port [:mux_q0addr_g_w36, :dout] => :mux_q0addr_g_w36_dout

  instance :reg_q0addr_g_w36, MmuHtdDpMsffMacroStack50cWidth37
  port :reg_q0addr_g_w36_din => [:reg_q0addr_g_w36, :din]
  port :l2clk => [:reg_q0addr_g_w36, :clk]
  port :reg_q0addr_g_w36_en => [:reg_q0addr_g_w36, :en]
  port :se => [:reg_q0addr_g_w36, :se]
  port :reg_q0addr_g_w36_scanin => [:reg_q0addr_g_w36, :scan_in]
  port :siclk => [:reg_q0addr_g_w36, :siclk]
  port :soclk => [:reg_q0addr_g_w36, :soclk]
  port :pce_ov => [:reg_q0addr_g_w36, :pce_ov]
  port :stop => [:reg_q0addr_g_w36, :stop]
  port [:reg_q0addr_g_w36, :dout] => :reg_q0addr_g_w36_dout
  port [:reg_q0addr_g_w36, :scan_out] => :reg_q0addr_g_w36_scanout

  instance :mux_q0addr_w36, MmuHtdDpMuxMacroMuxAopePorts2Stack50cWidth36
  port :q0_addr_grant => [:mux_q0addr_w36, :din0]
  port :q0_addr_nogrant => [:mux_q0addr_w36, :din1]
  port :l15_mmu_grant_lat => [:mux_q0addr_w36, :sel0]
  port [:mux_q0addr_w36, :dout] => :mux_q0addr_w36_dout

  instance :mux_l15addr_w36, MmuHtdDpMuxMacroMuxAonpePorts2Stack50cWidth36
  port :l15_addr => [:mux_l15addr_w36, :din0]
  port :htc_wr_m3new => [:mux_l15addr_w36, :sel0]
  port :q0_addr => [:mux_l15addr_w36, :din1]
  port :htc_wr_m3q0 => [:mux_l15addr_w36, :sel1]
  port [:mux_l15addr_w36, :dout] => :mux_l15addr_w36_dout

  instance :reg_l15addr_w36, MmuHtdDpMsffMacroStack50cWidth36
  port :mmu_l15_addr_in => [:reg_l15addr_w36, :din]
  port :l2clk => [:reg_l15addr_w36, :clk]
  port :htc_l15_en => [:reg_l15addr_w36, :en]
  port :se => [:reg_l15addr_w36, :se]
  port :reg_l15addr_w36_scanin => [:reg_l15addr_w36, :scan_in]
  port :siclk => [:reg_l15addr_w36, :siclk]
  port :soclk => [:reg_l15addr_w36, :soclk]
  port :pce_ov => [:reg_l15addr_w36, :pce_ov]
  port :stop => [:reg_l15addr_w36, :stop]
  port [:reg_l15addr_w36, :dout] => :reg_l15addr_w36_dout
  port [:reg_l15addr_w36, :scan_out] => :reg_l15addr_w36_scanout

  instance :tst_mux_rep0, MmuHtdDpBuffMacroDbuff48xRep1Width1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :mux_vpn_hw0_w40, MmuHtdDpMuxMacroMuxPgdecPorts8Stack50cWidth40
  port :mux_vpn_hw0_w40_din0 => [:mux_vpn_hw0_w40, :din0]
  port :mux_vpn_hw0_w40_din1 => [:mux_vpn_hw0_w40, :din1]
  port :mux_vpn_hw0_w40_din2 => [:mux_vpn_hw0_w40, :din2]
  port :mux_vpn_hw0_w40_din3 => [:mux_vpn_hw0_w40, :din3]
  port :mux_vpn_hw0_w40_din4 => [:mux_vpn_hw0_w40, :din4]
  port :mux_vpn_hw0_w40_din5 => [:mux_vpn_hw0_w40, :din5]
  port :mux_vpn_hw0_w40_din6 => [:mux_vpn_hw0_w40, :din6]
  port :mux_vpn_hw0_w40_din7 => [:mux_vpn_hw0_w40, :din7]
  port :mux_vpn_hw0_w40_sel => [:mux_vpn_hw0_w40, :sel]
  port :tcu_muxtest_rep0 => [:mux_vpn_hw0_w40, :muxtst]
  port :test => [:mux_vpn_hw0_w40, :test]
  port [:mux_vpn_hw0_w40, :dout] => :mux_vpn_hw0_w40_dout

  instance :reg_vpn_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :reg_vpn_w40_din => [:reg_vpn_w40, :din]
  port :l2clk => [:reg_vpn_w40, :clk]
  port :reg_vpn_w40_en => [:reg_vpn_w40, :en]
  port :se => [:reg_vpn_w40, :se]
  port :reg_vpn_w40_scanin => [:reg_vpn_w40, :scan_in]
  port :siclk => [:reg_vpn_w40, :siclk]
  port :soclk => [:reg_vpn_w40, :soclk]
  port :pce_ov => [:reg_vpn_w40, :pce_ov]
  port :stop => [:reg_vpn_w40, :stop]
  port [:reg_vpn_w40, :dout] => :reg_vpn_w40_dout
  port [:reg_vpn_w40, :scan_out] => :reg_vpn_w40_scanout

  instance :tst_mux_rep1, MmuHtdDpBuffMacroDbuff32xRep1Width1
  port :tcu_muxtest => [:tst_mux_rep1, :din]
  port [:tst_mux_rep1, :dout] => :tcu_muxtest_rep1

  instance :mux_tsbcfg_hw0_w28, MmuHtdDpMuxMacroMuxPgdecPorts8Stack50cWidth28
  port :mux_tsbcfg_hw0_w28_din0 => [:mux_tsbcfg_hw0_w28, :din0]
  port :mux_tsbcfg_hw0_w28_din1 => [:mux_tsbcfg_hw0_w28, :din1]
  port :mux_tsbcfg_hw0_w28_din2 => [:mux_tsbcfg_hw0_w28, :din2]
  port :mux_tsbcfg_hw0_w28_din3 => [:mux_tsbcfg_hw0_w28, :din3]
  port :mux_tsbcfg_hw0_w28_din4 => [:mux_tsbcfg_hw0_w28, :din4]
  port :mux_tsbcfg_hw0_w28_din5 => [:mux_tsbcfg_hw0_w28, :din5]
  port :mux_tsbcfg_hw0_w28_din6 => [:mux_tsbcfg_hw0_w28, :din6]
  port :mux_tsbcfg_hw0_w28_din7 => [:mux_tsbcfg_hw0_w28, :din7]
  port :mux_tsbcfg_hw0_w28_sel => [:mux_tsbcfg_hw0_w28, :sel]
  port :tcu_muxtest_rep1 => [:mux_tsbcfg_hw0_w28, :muxtst]
  port :test => [:mux_tsbcfg_hw0_w28, :test]
  port [:mux_tsbcfg_hw0_w28, :dout] => :mux_tsbcfg_hw0_w28_dout

  instance :reg_tsbcfg_hw1_w30, MmuHtdDpMsffMacroStack50cWidth30
  port :reg_tsbcfg_hw1_w30_din => [:reg_tsbcfg_hw1_w30, :din]
  port :l2clk => [:reg_tsbcfg_hw1_w30, :clk]
  port :reg_tsbcfg_hw1_w30_en => [:reg_tsbcfg_hw1_w30, :en]
  port :se => [:reg_tsbcfg_hw1_w30, :se]
  port :reg_tsbcfg_hw1_w30_scanin => [:reg_tsbcfg_hw1_w30, :scan_in]
  port :siclk => [:reg_tsbcfg_hw1_w30, :siclk]
  port :soclk => [:reg_tsbcfg_hw1_w30, :soclk]
  port :pce_ov => [:reg_tsbcfg_hw1_w30, :pce_ov]
  port :stop => [:reg_tsbcfg_hw1_w30, :stop]
  port [:reg_tsbcfg_hw1_w30, :dout] => :reg_tsbcfg_hw1_w30_dout
  port [:reg_tsbcfg_hw1_w30, :scan_out] => :reg_tsbcfg_hw1_w30_scanout

  instance :tst_mux_rep2, MmuHtdDpBuffMacroDbuff32xRep1Width1
  port :tcu_muxtest => [:tst_mux_rep2, :din]
  port [:tst_mux_rep2, :dout] => :tcu_muxtest_rep2

  instance :mux_tsbcfg_hw1_w7, MmuHtdDpMuxMacroMuxPgdecPorts4Stack50cWidth7
  port :cfg0_ctlpkt_hw1 => [:mux_tsbcfg_hw1_w7, :din0]
  port :cfg1_ctlpkt_hw1 => [:mux_tsbcfg_hw1_w7, :din1]
  port :cfg2_ctlpkt_hw1 => [:mux_tsbcfg_hw1_w7, :din2]
  port :cfg3_ctlpkt_hw1 => [:mux_tsbcfg_hw1_w7, :din3]
  port :l15_mmu_cpkt_hw1 => [:mux_tsbcfg_hw1_w7, :sel]
  port :tcu_muxtest_rep2 => [:mux_tsbcfg_hw1_w7, :muxtst]
  port :test => [:mux_tsbcfg_hw1_w7, :test]
  port [:mux_tsbcfg_hw1_w7, :dout] => :mux_tsbcfg_hw1_w7_dout

  instance :reg_l15vahw1_w36, MmuHtdDpMsffMacroStack50cWidth36
  port :reg_l15vahw1_w36_din => [:reg_l15vahw1_w36, :din]
  port :l2clk => [:reg_l15vahw1_w36, :clk]
  port :reg_l15vahw1_w36_en => [:reg_l15vahw1_w36, :en]
  port :se => [:reg_l15vahw1_w36, :se]
  port :reg_l15vahw1_w36_scanin => [:reg_l15vahw1_w36, :scan_in]
  port :siclk => [:reg_l15vahw1_w36, :siclk]
  port :soclk => [:reg_l15vahw1_w36, :soclk]
  port :pce_ov => [:reg_l15vahw1_w36, :pce_ov]
  port :stop => [:reg_l15vahw1_w36, :stop]
  port [:reg_l15vahw1_w36, :dout] => :reg_l15vahw1_w36_dout
  port [:reg_l15vahw1_w36, :scan_out] => :reg_l15vahw1_w36_scanout

  instance :reg_l15ctx_w34, MmuHtdDpMsffMacroStack50cWidth34
  port :reg_l15ctx_w34_din => [:reg_l15ctx_w34, :din]
  port :l2clk => [:reg_l15ctx_w34, :clk]
  port :reg_l15ctx_w34_en => [:reg_l15ctx_w34, :en]
  port :se => [:reg_l15ctx_w34, :se]
  port :reg_l15ctx_w34_scanin => [:reg_l15ctx_w34, :scan_in]
  port :siclk => [:reg_l15ctx_w34, :siclk]
  port :soclk => [:reg_l15ctx_w34, :soclk]
  port :pce_ov => [:reg_l15ctx_w34, :pce_ov]
  port :stop => [:reg_l15ctx_w34, :stop]
  port [:reg_l15ctx_w34, :dout] => :reg_l15ctx_w34_dout
  port [:reg_l15ctx_w34, :scan_out] => :reg_l15ctx_w34_scanout

  instance :reg_l15data_w49, MmuHtdDpMsffMacroStack50cWidth49
  port :reg_l15data_w49_din => [:reg_l15data_w49, :din]
  port :l2clk => [:reg_l15data_w49, :clk]
  port :reg_l15data_w49_en => [:reg_l15data_w49, :en]
  port :se => [:reg_l15data_w49, :se]
  port :reg_l15data_w49_scanin => [:reg_l15data_w49, :scan_in]
  port :siclk => [:reg_l15data_w49, :siclk]
  port :soclk => [:reg_l15data_w49, :soclk]
  port :pce_ov => [:reg_l15data_w49, :pce_ov]
  port :stop => [:reg_l15data_w49, :stop]
  port [:reg_l15data_w49, :dout] => :reg_l15data_w49_dout
  port [:reg_l15data_w49, :scan_out] => :reg_l15data_w49_scanout

  instance :mux1_vpn_hw1_w32, MmuHtdDpMuxMacroMuxAopePorts2Stack50cWidth32
  port :mux1_vpn_hw1_w32_din0 => [:mux1_vpn_hw1_w32, :din0]
  port :mux1_vpn_hw1_w32_din1 => [:mux1_vpn_hw1_w32, :din1]
  port :mux1_vpn_hw1_w32_sel0 => [:mux1_vpn_hw1_w32, :sel0]
  port [:mux1_vpn_hw1_w32, :dout] => :mux1_vpn_hw1_w32_dout

  instance :ptr_cmp0, MmuHtdDpCmpMacroDcmp8xWidth16
  port :ptr_cmp0_din0 => [:ptr_cmp0, :din0]
  port :ptr_cmp0_din1 => [:ptr_cmp0, :din1]
  port [:ptr_cmp0, :dout] => :htd_ptr_hit0_hw1

  instance :ctx_cmp, MmuHtdDpCmpMacroDcmp8xWidth16
  port :ctx_cmp_din0 => [:ctx_cmp, :din0]
  port :ctx_cmp_din1 => [:ctx_cmp, :din1]
  port [:ctx_cmp, :dout] => :htd_ctx_hit_hw1

  instance :rsvd_nor1, MmuHtdDpNorMacroPorts3Width3
  port :htd_tte_rsvd0_hw1 => [:rsvd_nor1, :din0]
  port :rsvd_nor1_din1 => [:rsvd_nor1, :din1]
  port :rsvd_nor1_din2 => [:rsvd_nor1, :din2]
  port [:rsvd_nor1, :dout] => :rsvd_nor1_dout

  instance :rsvd_nand1, MmuHtdDpNandMacroPorts3Width1
  port :rsvd_nand1_din0 => [:rsvd_nand1, :din0]
  port :rsvd_nand1_din1 => [:rsvd_nand1, :din1]
  port :rsvd_nand1_din2 => [:rsvd_nand1, :din2]
  port [:rsvd_nand1, :dout] => :tte_rsvd

  instance :pgsz_inv1, MmuHtdDpInvMacroWidth4
  port :tte_pgsz_hw1 => [:pgsz_inv1, :din]
  port [:pgsz_inv1, :dout] => :pgsz_inv1_dout

  instance :pgsz_nand1, MmuHtdDpNandMacroPorts3Width1
  port :pgsz_nand1_din0 => [:pgsz_nand1, :din0]
  port :pgsz_nand1_din1 => [:pgsz_nand1, :din1]
  port :pgsz_nand1_din2 => [:pgsz_nand1, :din2]
  port [:pgsz_nand1, :dout] => :pgsz_nand1_dout

  instance :pgsz_inv2, MmuHtdDpInvMacroWidth1
  port :pgsize_illegal_ => [:pgsz_inv2, :din]
  port [:pgsz_inv2, :dout] => :pgsz_inv2_dout

  instance :pgsz_nand2, MmuHtdDpNandMacroPorts2Width5
  port :pgsz_nand2_din0 => [:pgsz_nand2, :din0]
  port :pgsz_nand2_din1 => [:pgsz_nand2, :din1]
  port [:pgsz_nand2, :dout] => :pgsz_nand2_dout

  instance :pgsz_nand3, MmuHtdDpNandMacroPorts3Width2
  port :pgsz_nand3_din0 => [:pgsz_nand3, :din0]
  port :pgsz_nand3_din1 => [:pgsz_nand3, :din1]
  port :pgsz_nand3_din2 => [:pgsz_nand3, :din2]
  port [:pgsz_nand3, :dout] => :pgsz_nand3_dout

  instance :ptr_cmp1, MmuHtdDpCmpMacroDcmp8xWidth16
  port :ptr_cmp1_din0 => [:ptr_cmp1, :din0]
  port :ptr_cmp1_din1 => [:ptr_cmp1, :din1]
  port [:ptr_cmp1, :dout] => :htd_ptr_hit1_hw1

  instance :ptr_cmp2, MmuHtdDpCmpMacroDcmp8xWidth16
  port :ptr_cmp2_din0 => [:ptr_cmp2, :din0]
  port :ptr_cmp2_din1 => [:ptr_cmp2, :din1]
  port [:ptr_cmp2, :dout] => :htd_ptr_hit2_hw1

  instance :ra_zero, MmuHtdDpZeroMacroDcmp12xWidth16
  port :ra_zero_din => [:ra_zero, :din]
  port [:ra_zero, :dout] => :htd_razero_hw1

  instance :minbuf_tte_data_w39, MmuHtdDpBuffMacroMinbuff1Stack50cWidth39
  port :tte_data_hw1 => [:minbuf_tte_data_w39, :din]
  port [:minbuf_tte_data_w39, :dout] => :minbuf_tte_data_w39_dout

  instance :e0_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e0_tte_reg_w40_din => [:e0_tte_reg_w40, :din]
  port :l2clk => [:e0_tte_reg_w40, :clk]
  port :e0_tte_reg_w40_en => [:e0_tte_reg_w40, :en]
  port :se => [:e0_tte_reg_w40, :se]
  port :e0_tte_reg_w40_scanin => [:e0_tte_reg_w40, :scan_in]
  port :siclk => [:e0_tte_reg_w40, :siclk]
  port :soclk => [:e0_tte_reg_w40, :soclk]
  port :pce_ov => [:e0_tte_reg_w40, :pce_ov]
  port :stop => [:e0_tte_reg_w40, :stop]
  port [:e0_tte_reg_w40, :dout] => :e0_tte_reg_w40_dout
  port [:e0_tte_reg_w40, :scan_out] => :e0_tte_reg_w40_scanout

  instance :e1_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e1_tte_reg_w40_din => [:e1_tte_reg_w40, :din]
  port :l2clk => [:e1_tte_reg_w40, :clk]
  port :e1_tte_reg_w40_en => [:e1_tte_reg_w40, :en]
  port :se => [:e1_tte_reg_w40, :se]
  port :e1_tte_reg_w40_scanin => [:e1_tte_reg_w40, :scan_in]
  port :siclk => [:e1_tte_reg_w40, :siclk]
  port :soclk => [:e1_tte_reg_w40, :soclk]
  port :pce_ov => [:e1_tte_reg_w40, :pce_ov]
  port :stop => [:e1_tte_reg_w40, :stop]
  port [:e1_tte_reg_w40, :dout] => :e1_tte_reg_w40_dout
  port [:e1_tte_reg_w40, :scan_out] => :e1_tte_reg_w40_scanout

  instance :e2_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e2_tte_reg_w40_din => [:e2_tte_reg_w40, :din]
  port :l2clk => [:e2_tte_reg_w40, :clk]
  port :e2_tte_reg_w40_en => [:e2_tte_reg_w40, :en]
  port :se => [:e2_tte_reg_w40, :se]
  port :e2_tte_reg_w40_scanin => [:e2_tte_reg_w40, :scan_in]
  port :siclk => [:e2_tte_reg_w40, :siclk]
  port :soclk => [:e2_tte_reg_w40, :soclk]
  port :pce_ov => [:e2_tte_reg_w40, :pce_ov]
  port :stop => [:e2_tte_reg_w40, :stop]
  port [:e2_tte_reg_w40, :dout] => :e2_tte_reg_w40_dout
  port [:e2_tte_reg_w40, :scan_out] => :e2_tte_reg_w40_scanout

  instance :e3_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e3_tte_reg_w40_din => [:e3_tte_reg_w40, :din]
  port :l2clk => [:e3_tte_reg_w40, :clk]
  port :e3_tte_reg_w40_en => [:e3_tte_reg_w40, :en]
  port :se => [:e3_tte_reg_w40, :se]
  port :e3_tte_reg_w40_scanin => [:e3_tte_reg_w40, :scan_in]
  port :siclk => [:e3_tte_reg_w40, :siclk]
  port :soclk => [:e3_tte_reg_w40, :soclk]
  port :pce_ov => [:e3_tte_reg_w40, :pce_ov]
  port :stop => [:e3_tte_reg_w40, :stop]
  port [:e3_tte_reg_w40, :dout] => :e3_tte_reg_w40_dout
  port [:e3_tte_reg_w40, :scan_out] => :e3_tte_reg_w40_scanout

  instance :e4_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e4_tte_reg_w40_din => [:e4_tte_reg_w40, :din]
  port :l2clk => [:e4_tte_reg_w40, :clk]
  port :e4_tte_reg_w40_en => [:e4_tte_reg_w40, :en]
  port :se => [:e4_tte_reg_w40, :se]
  port :e4_tte_reg_w40_scanin => [:e4_tte_reg_w40, :scan_in]
  port :siclk => [:e4_tte_reg_w40, :siclk]
  port :soclk => [:e4_tte_reg_w40, :soclk]
  port :pce_ov => [:e4_tte_reg_w40, :pce_ov]
  port :stop => [:e4_tte_reg_w40, :stop]
  port [:e4_tte_reg_w40, :dout] => :e4_tte_reg_w40_dout
  port [:e4_tte_reg_w40, :scan_out] => :e4_tte_reg_w40_scanout

  instance :e5_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e5_tte_reg_w40_din => [:e5_tte_reg_w40, :din]
  port :l2clk => [:e5_tte_reg_w40, :clk]
  port :e5_tte_reg_w40_en => [:e5_tte_reg_w40, :en]
  port :se => [:e5_tte_reg_w40, :se]
  port :e5_tte_reg_w40_scanin => [:e5_tte_reg_w40, :scan_in]
  port :siclk => [:e5_tte_reg_w40, :siclk]
  port :soclk => [:e5_tte_reg_w40, :soclk]
  port :pce_ov => [:e5_tte_reg_w40, :pce_ov]
  port :stop => [:e5_tte_reg_w40, :stop]
  port [:e5_tte_reg_w40, :dout] => :e5_tte_reg_w40_dout
  port [:e5_tte_reg_w40, :scan_out] => :e5_tte_reg_w40_scanout

  instance :e6_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e6_tte_reg_w40_din => [:e6_tte_reg_w40, :din]
  port :l2clk => [:e6_tte_reg_w40, :clk]
  port :e6_tte_reg_w40_en => [:e6_tte_reg_w40, :en]
  port :se => [:e6_tte_reg_w40, :se]
  port :e6_tte_reg_w40_scanin => [:e6_tte_reg_w40, :scan_in]
  port :siclk => [:e6_tte_reg_w40, :siclk]
  port :soclk => [:e6_tte_reg_w40, :soclk]
  port :pce_ov => [:e6_tte_reg_w40, :pce_ov]
  port :stop => [:e6_tte_reg_w40, :stop]
  port [:e6_tte_reg_w40, :dout] => :e6_tte_reg_w40_dout
  port [:e6_tte_reg_w40, :scan_out] => :e6_tte_reg_w40_scanout

  instance :e7_tte_reg_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :e7_tte_reg_w40_din => [:e7_tte_reg_w40, :din]
  port :l2clk => [:e7_tte_reg_w40, :clk]
  port :e7_tte_reg_w40_en => [:e7_tte_reg_w40, :en]
  port :se => [:e7_tte_reg_w40, :se]
  port :e7_tte_reg_w40_scanin => [:e7_tte_reg_w40, :scan_in]
  port :siclk => [:e7_tte_reg_w40, :siclk]
  port :soclk => [:e7_tte_reg_w40, :soclk]
  port :pce_ov => [:e7_tte_reg_w40, :pce_ov]
  port :stop => [:e7_tte_reg_w40, :stop]
  port [:e7_tte_reg_w40, :dout] => :e7_tte_reg_w40_dout
  port [:e7_tte_reg_w40, :scan_out] => :e7_tte_reg_w40_scanout

  instance :pred_row0_w32, MmuHtdDpMsffMacroStack50cWidth32
  port :htd_newpred_hw2 => [:pred_row0_w32, :din]
  port :l2clk => [:pred_row0_w32, :clk]
  port :htc_wrpred0_hw2 => [:pred_row0_w32, :en]
  port :se => [:pred_row0_w32, :se]
  port :pred_row0_w32_scanin => [:pred_row0_w32, :scan_in]
  port :siclk => [:pred_row0_w32, :siclk]
  port :soclk => [:pred_row0_w32, :soclk]
  port :pce_ov => [:pred_row0_w32, :pce_ov]
  port :stop => [:pred_row0_w32, :stop]
  port [:pred_row0_w32, :dout] => :pred_row0_w32_dout
  port [:pred_row0_w32, :scan_out] => :pred_row0_w32_scanout

  instance :pred_row1_w32, MmuHtdDpMsffMacroStack50cWidth32
  port :htd_newpred_hw2 => [:pred_row1_w32, :din]
  port :l2clk => [:pred_row1_w32, :clk]
  port :htc_wrpred1_hw2 => [:pred_row1_w32, :en]
  port :se => [:pred_row1_w32, :se]
  port :pred_row1_w32_scanin => [:pred_row1_w32, :scan_in]
  port :siclk => [:pred_row1_w32, :siclk]
  port :soclk => [:pred_row1_w32, :soclk]
  port :pce_ov => [:pred_row1_w32, :pce_ov]
  port :stop => [:pred_row1_w32, :stop]
  port [:pred_row1_w32, :dout] => :pred_row1_w32_dout
  port [:pred_row1_w32, :scan_out] => :pred_row1_w32_scanout

  instance :pred_row2_w32, MmuHtdDpMsffMacroStack50cWidth32
  port :htd_newpred_hw2 => [:pred_row2_w32, :din]
  port :l2clk => [:pred_row2_w32, :clk]
  port :htc_wrpred2_hw2 => [:pred_row2_w32, :en]
  port :se => [:pred_row2_w32, :se]
  port :pred_row2_w32_scanin => [:pred_row2_w32, :scan_in]
  port :siclk => [:pred_row2_w32, :siclk]
  port :soclk => [:pred_row2_w32, :soclk]
  port :pce_ov => [:pred_row2_w32, :pce_ov]
  port :stop => [:pred_row2_w32, :stop]
  port [:pred_row2_w32, :dout] => :pred_row2_w32_dout
  port [:pred_row2_w32, :scan_out] => :pred_row2_w32_scanout

  instance :pred_row3_w32, MmuHtdDpMsffMacroStack50cWidth32
  port :htd_newpred_hw2 => [:pred_row3_w32, :din]
  port :l2clk => [:pred_row3_w32, :clk]
  port :htc_wrpred3_hw2 => [:pred_row3_w32, :en]
  port :se => [:pred_row3_w32, :se]
  port :pred_row3_w32_scanin => [:pred_row3_w32, :scan_in]
  port :siclk => [:pred_row3_w32, :siclk]
  port :soclk => [:pred_row3_w32, :soclk]
  port :pce_ov => [:pred_row3_w32, :pce_ov]
  port :stop => [:pred_row3_w32, :stop]
  port [:pred_row3_w32, :dout] => :pred_row3_w32_dout
  port [:pred_row3_w32, :scan_out] => :pred_row3_w32_scanout

  instance :mux_pred0_m0_w16, MmuHtdDpMuxMacroMuxAodecPorts8Stack50cWidth16
  port :mux_pred0_m0_w16_din0 => [:mux_pred0_m0_w16, :din0]
  port :mux_pred0_m0_w16_din1 => [:mux_pred0_m0_w16, :din1]
  port :mux_pred0_m0_w16_din2 => [:mux_pred0_m0_w16, :din2]
  port :mux_pred0_m0_w16_din3 => [:mux_pred0_m0_w16, :din3]
  port :mux_pred0_m0_w16_din4 => [:mux_pred0_m0_w16, :din4]
  port :mux_pred0_m0_w16_din5 => [:mux_pred0_m0_w16, :din5]
  port :mux_pred0_m0_w16_din6 => [:mux_pred0_m0_w16, :din6]
  port :mux_pred0_m0_w16_din7 => [:mux_pred0_m0_w16, :din7]
  port :mux_pred0_m0_w16_sel => [:mux_pred0_m0_w16, :sel]
  port [:mux_pred0_m0_w16, :dout] => :mux_pred0_m0_w16_dout

  instance :buf_pred0_m0_w16, MmuHtdDpBuffMacroStack50cWidth16
  port :htd_pred0_m0_prebuf => [:buf_pred0_m0_w16, :din]
  port [:buf_pred0_m0_w16, :dout] => :buf_pred0_m0_w16_dout

  instance :mux_pred1_m0_w16, MmuHtdDpMuxMacroMuxAodecPorts8Stack50cWidth16
  port :mux_pred1_m0_w16_din0 => [:mux_pred1_m0_w16, :din0]
  port :mux_pred1_m0_w16_din1 => [:mux_pred1_m0_w16, :din1]
  port :mux_pred1_m0_w16_din2 => [:mux_pred1_m0_w16, :din2]
  port :mux_pred1_m0_w16_din3 => [:mux_pred1_m0_w16, :din3]
  port :mux_pred1_m0_w16_din4 => [:mux_pred1_m0_w16, :din4]
  port :mux_pred1_m0_w16_din5 => [:mux_pred1_m0_w16, :din5]
  port :mux_pred1_m0_w16_din6 => [:mux_pred1_m0_w16, :din6]
  port :mux_pred1_m0_w16_din7 => [:mux_pred1_m0_w16, :din7]
  port :mux_pred1_m0_w16_sel => [:mux_pred1_m0_w16, :sel]
  port [:mux_pred1_m0_w16, :dout] => :mux_pred1_m0_w16_dout

  instance :buf_pred1_m0_w16, MmuHtdDpBuffMacroStack50cWidth16
  port :htd_pred1_m0_prebuf => [:buf_pred1_m0_w16, :din]
  port [:buf_pred1_m0_w16, :dout] => :buf_pred1_m0_w16_dout

  instance :mux_predhw2_w32, MmuHtdDpMuxMacroMuxAodecPorts4Stack50cWidth32
  port :pred_row0 => [:mux_predhw2_w32, :din0]
  port :pred_row1 => [:mux_predhw2_w32, :din1]
  port :pred_row2 => [:mux_predhw2_w32, :din2]
  port :pred_row3 => [:mux_predhw2_w32, :din3]
  port :mux_predhw2_w32_sel => [:mux_predhw2_w32, :sel]
  port [:mux_predhw2_w32, :dout] => :mux_predhw2_w32_dout

  instance :nand_newpredrow_w32, MmuHtdDpNandMacroPorts2Stack50cWidth32
  port :nand_newpredrow_w32_din0 => [:nand_newpredrow_w32, :din0]
  port :nand_newpredrow_w32_din1 => [:nand_newpredrow_w32, :din1]
  port [:nand_newpredrow_w32, :dout] => :nand_newpredrow_w32_dout

  instance :nand_oldpredrow_w32, MmuHtdDpNandMacroPorts2Stack50cWidth32
  port :htd_pred_hw2 => [:nand_oldpredrow_w32, :din0]
  port :nand_oldpredrow_w32_din1 => [:nand_oldpredrow_w32, :din1]
  port [:nand_oldpredrow_w32, :dout] => :nand_oldpredrow_w32_dout

  instance :nand_predrow_w32, MmuHtdDpNandMacroPorts2Stack50cWidth32
  port :new_row => [:nand_predrow_w32, :din0]
  port :old_row => [:nand_predrow_w32, :din1]
  port [:nand_predrow_w32, :dout] => :nand_predrow_w32_dout

  instance :mux_predrow_w32, MmuHtdDpMuxMacroMuxAopePorts2Stack50cWidth32
  port :mux_predrow_w32_din0 => [:mux_predrow_w32, :din0]
  port :mux_predrow_w32_din1 => [:mux_predrow_w32, :din1]
  port :mux_predrow_w32_sel0 => [:mux_predrow_w32, :sel0]
  port [:mux_predrow_w32, :dout] => :mux_predrow_w32_dout

  instance :mux_ttedata_hw3_w40, MmuHtdDpMuxMacroMuxAonpePorts8Stack50cWidth40
  port :thr0_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din0]
  port :mux_ttedata_hw3_w40_sel0 => [:mux_ttedata_hw3_w40, :sel0]
  port :thr1_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din1]
  port :mux_ttedata_hw3_w40_sel1 => [:mux_ttedata_hw3_w40, :sel1]
  port :thr2_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din2]
  port :mux_ttedata_hw3_w40_sel2 => [:mux_ttedata_hw3_w40, :sel2]
  port :thr3_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din3]
  port :mux_ttedata_hw3_w40_sel3 => [:mux_ttedata_hw3_w40, :sel3]
  port :thr4_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din4]
  port :mux_ttedata_hw3_w40_sel4 => [:mux_ttedata_hw3_w40, :sel4]
  port :thr5_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din5]
  port :mux_ttedata_hw3_w40_sel5 => [:mux_ttedata_hw3_w40, :sel5]
  port :thr6_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din6]
  port :mux_ttedata_hw3_w40_sel6 => [:mux_ttedata_hw3_w40, :sel6]
  port :thr7_tte_data_hw2 => [:mux_ttedata_hw3_w40, :din7]
  port :mux_ttedata_hw3_w40_sel7 => [:mux_ttedata_hw3_w40, :sel7]
  port [:mux_ttedata_hw3_w40, :dout] => :mux_ttedata_hw3_w40_dout

  instance :mux_ramask_w15, MmuHtdDpMuxMacroMuxAopePorts4Stack16rWidth15
  port :mux_ramask_w15_din0 => [:mux_ramask_w15, :din0]
  port :mux_ramask_w15_din1 => [:mux_ramask_w15, :din1]
  port :mux_ramask_w15_din2 => [:mux_ramask_w15, :din2]
  port :mux_ramask_w15_din3 => [:mux_ramask_w15, :din3]
  port :mux_ramask_w15_sel0 => [:mux_ramask_w15, :sel0]
  port :mux_ramask_w15_sel1 => [:mux_ramask_w15, :sel1]
  port :mux_ramask_w15_sel2 => [:mux_ramask_w15, :sel2]
  port [:mux_ramask_w15, :dout] => :mux_ramask_w15_dout

  instance :reg_ramaskhw4_w15, MmuHtdDpMsffMacroStack16rWidth15
  port :ra_mask_hw3 => [:reg_ramaskhw4_w15, :din]
  port :l2clk => [:reg_ramaskhw4_w15, :clk]
  port :htc_hw3_clken => [:reg_ramaskhw4_w15, :en]
  port :se => [:reg_ramaskhw4_w15, :se]
  port :reg_ramaskhw4_w15_scanin => [:reg_ramaskhw4_w15, :scan_in]
  port :siclk => [:reg_ramaskhw4_w15, :siclk]
  port :soclk => [:reg_ramaskhw4_w15, :soclk]
  port :pce_ov => [:reg_ramaskhw4_w15, :pce_ov]
  port :stop => [:reg_ramaskhw4_w15, :stop]
  port [:reg_ramaskhw4_w15, :dout] => :reg_ramaskhw4_w15_dout
  port [:reg_ramaskhw4_w15, :scan_out] => :reg_ramaskhw4_w15_scanout

  instance :reg_ttedatahw4_w40, MmuHtdDpMsffMacroStack50cWidth40
  port :tte_data_hw3 => [:reg_ttedatahw4_w40, :din]
  port :l2clk => [:reg_ttedatahw4_w40, :clk]
  port :htc_hw3_clken => [:reg_ttedatahw4_w40, :en]
  port :se => [:reg_ttedatahw4_w40, :se]
  port :reg_ttedatahw4_w40_scanin => [:reg_ttedatahw4_w40, :scan_in]
  port :siclk => [:reg_ttedatahw4_w40, :siclk]
  port :soclk => [:reg_ttedatahw4_w40, :soclk]
  port :pce_ov => [:reg_ttedatahw4_w40, :pce_ov]
  port :stop => [:reg_ttedatahw4_w40, :stop]
  port [:reg_ttedatahw4_w40, :dout] => :reg_ttedatahw4_w40_dout
  port [:reg_ttedatahw4_w40, :scan_out] => :reg_ttedatahw4_w40_scanout

  instance :reg_offsethw4_w27, MmuHtdDpMsffMacroStack58cWidth27
  port :reg_offsethw4_w27_din => [:reg_offsethw4_w27, :din]
  port :l2clk => [:reg_offsethw4_w27, :clk]
  port :htc_hw3_clken => [:reg_offsethw4_w27, :en]
  port :se => [:reg_offsethw4_w27, :se]
  port :reg_offsethw4_w27_scanin => [:reg_offsethw4_w27, :scan_in]
  port :siclk => [:reg_offsethw4_w27, :siclk]
  port :soclk => [:reg_offsethw4_w27, :soclk]
  port :pce_ov => [:reg_offsethw4_w27, :pce_ov]
  port :stop => [:reg_offsethw4_w27, :stop]
  port [:reg_offsethw4_w27, :dout] => :reg_offsethw4_w27_dout
  port [:reg_offsethw4_w27, :scan_out] => :reg_offsethw4_w27_scanout

  instance :reg_rangehw4_w55, MmuHtdDpMsffMacroStack58cWidth55
  port :reg_rangehw4_w55_din => [:reg_rangehw4_w55, :din]
  port :l2clk => [:reg_rangehw4_w55, :clk]
  port :htc_hw3_clken => [:reg_rangehw4_w55, :en]
  port :se => [:reg_rangehw4_w55, :se]
  port :reg_rangehw4_w55_scanin => [:reg_rangehw4_w55, :scan_in]
  port :siclk => [:reg_rangehw4_w55, :siclk]
  port :soclk => [:reg_rangehw4_w55, :soclk]
  port :pce_ov => [:reg_rangehw4_w55, :pce_ov]
  port :stop => [:reg_rangehw4_w55, :stop]
  port [:reg_rangehw4_w55, :dout] => :reg_rangehw4_w55_dout
  port [:reg_rangehw4_w55, :scan_out] => :reg_rangehw4_w55_scanout

  instance :inv1_w27, MmuHtdDpInvMacroStack36rWidth27
  port :ra_mask_hw4 => [:inv1_w27, :din]
  port [:inv1_w27, :dout] => :inv1_w27_dout

  instance :and1_w27, MmuHtdDpAndMacroPorts2Stack36rWidth27
  port :and1_w27_din0 => [:and1_w27, :din0]
  port :ra_mask_hw4_ => [:and1_w27, :din1]
  port [:and1_w27, :dout] => :and1_w27_dout

  instance :or1_w27, MmuHtdDpOrMacroPorts2Stack36rWidth27
  port :or1_w27_din0 => [:or1_w27, :din0]
  port :ra_mask_hw4 => [:or1_w27, :din1]
  port [:or1_w27, :dout] => :or1_w27_dout

  instance :inv2_w28, MmuHtdDpInvMacroStack36rWidth28
  port :inv2_w28_din => [:inv2_w28, :din]
  port [:inv2_w28, :dout] => :inv2_w28_dout

  instance :inv3_w28, MmuHtdDpInvMacroStack36rWidth28
  port :inv3_w28_din => [:inv3_w28, :din]
  port [:inv3_w28, :dout] => :inv3_w28_dout

  instance :gt_lb_cla_rg0, MmuHtdDpClaMacroWidth32
  port :gt_lb_cla_rg0_cin => [:gt_lb_cla_rg0, :cin]
  port :gt_lb_cla_rg0_din0 => [:gt_lb_cla_rg0, :din0]
  port :gt_lb_cla_rg0_din1 => [:gt_lb_cla_rg0, :din1]
  port [:gt_lb_cla_rg0, :dout] => :gt_lb_cla_rg0_dout
  port [:gt_lb_cla_rg0, :cout] => :ra_to_pa_lower_hit_

  instance :lt_ub_cla_rg0, MmuHtdDpClaMacroWidth32
  port :lt_ub_cla_rg0_cin => [:lt_ub_cla_rg0, :cin]
  port :lt_ub_cla_rg0_din0 => [:lt_ub_cla_rg0, :din0]
  port :lt_ub_cla_rg0_din1 => [:lt_ub_cla_rg0, :din1]
  port [:lt_ub_cla_rg0, :dout] => :lt_ub_cla_rg0_dout
  port [:lt_ub_cla_rg0, :cout] => :ra_to_pa_upper_hit_

  instance :cla0_ratopa, MmuHtdDpClaMacroWidth12
  port :cla0_ratopa_cin => [:cla0_ratopa, :cin]
  port :cla0_ratopa_din0 => [:cla0_ratopa, :din0]
  port :cla0_ratopa_din1 => [:cla0_ratopa, :din1]
  port [:cla0_ratopa, :dout] => :cla0_ratopa_dout
  port [:cla0_ratopa, :cout] => :cout0

  instance :cla1_ratopa, MmuHtdDpClaMacroWidth16
  port :cout0 => [:cla1_ratopa, :cin]
  port :cla1_ratopa_din0 => [:cla1_ratopa, :din0]
  port :cla1_ratopa_din1 => [:cla1_ratopa, :din1]
  port [:cla1_ratopa, :dout] => :cla1_ratopa_dout
  port [:cla1_ratopa, :cout] => :carry0_unused

  instance :mux_tlbdatainhw4_w27, MmuHtdDpMuxMacroMuxAopePorts2Stack36rWidth27
  port :pa_0_din => [:mux_tlbdatainhw4_w27, :din0]
  port :mux_tlbdatainhw4_w27_din1 => [:mux_tlbdatainhw4_w27, :din1]
  port :htc_ranotpa_hw4 => [:mux_tlbdatainhw4_w27, :sel0]
  port [:mux_tlbdatainhw4_w27, :dout] => :mux_tlbdatainhw4_w27_dout

  instance :reg_tlbdatainhw5_w39, MmuHtdDpMsffMacroStack50cWidth39
  port :htd_tlbdatain_hw4 => [:reg_tlbdatainhw5_w39, :din]
  port :l2clk => [:reg_tlbdatainhw5_w39, :clk]
  port :htc_hw4_clken => [:reg_tlbdatainhw5_w39, :en]
  port :se => [:reg_tlbdatainhw5_w39, :se]
  port :reg_tlbdatainhw5_w39_scanin => [:reg_tlbdatainhw5_w39, :scan_in]
  port :siclk => [:reg_tlbdatainhw5_w39, :siclk]
  port :soclk => [:reg_tlbdatainhw5_w39, :soclk]
  port :pce_ov => [:reg_tlbdatainhw5_w39, :pce_ov]
  port :stop => [:reg_tlbdatainhw5_w39, :stop]
  port [:reg_tlbdatainhw5_w39, :dout] => :reg_tlbdatainhw5_w39_dout
  port [:reg_tlbdatainhw5_w39, :scan_out] => :reg_tlbdatainhw5_w39_scanout

  instance :mux_vactx_w48, MmuHtdDpMuxMacroMuxAonpePorts8Stack50cWidth48
  port :mux_vactx_w48_din0 => [:mux_vactx_w48, :din0]
  port :mux_vactx_w48_sel0 => [:mux_vactx_w48, :sel0]
  port :mux_vactx_w48_din1 => [:mux_vactx_w48, :din1]
  port :mux_vactx_w48_sel1 => [:mux_vactx_w48, :sel1]
  port :mux_vactx_w48_din2 => [:mux_vactx_w48, :din2]
  port :mux_vactx_w48_sel2 => [:mux_vactx_w48, :sel2]
  port :mux_vactx_w48_din3 => [:mux_vactx_w48, :din3]
  port :mux_vactx_w48_sel3 => [:mux_vactx_w48, :sel3]
  port :mux_vactx_w48_din4 => [:mux_vactx_w48, :din4]
  port :mux_vactx_w48_sel4 => [:mux_vactx_w48, :sel4]
  port :mux_vactx_w48_din5 => [:mux_vactx_w48, :din5]
  port :mux_vactx_w48_sel5 => [:mux_vactx_w48, :sel5]
  port :mux_vactx_w48_din6 => [:mux_vactx_w48, :din6]
  port :mux_vactx_w48_sel6 => [:mux_vactx_w48, :sel6]
  port :mux_vactx_w48_din7 => [:mux_vactx_w48, :din7]
  port :mux_vactx_w48_sel7 => [:mux_vactx_w48, :sel7]
  port [:mux_vactx_w48, :dout] => :mux_vactx_w48_dout

  instance :buf_vactx_w48, MmuHtdDpBuffMacroStack50cWidth48
  port :htd_tagaccess_din_prebuf => [:buf_vactx_w48, :din]
  port [:buf_vactx_w48, :dout] => :buf_vactx_w48_dout

  behavior do
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    pid0_m0 <= htc_pid0_m0
    pid1_m0 <= htc_pid1_m0
    sun4v_unused <= reg_tsbconf_m2_w39_dout[7]
    hwtwen_unused <= reg_tsbconf_m2_w39_dout[38]
    cfg_ctlpkt_m2 <= cat(
      reg_tsbconf_m2_w39_dout[37..36], reg_tsbconf_m2_w39_dout[8], reg_tsbconf_m2_w39_dout[6..4],
      htc_zero_ctx_m2
    )
    htd_cfg_tsbbase <= tsb_conf_m2_39_13
    htd_pgsz_m2 <= reg_tsbconf_m2_w39_dout[6..4]
    htd_tsbsz_m2 <= reg_tsbconf_m2_w39_dout[3..0]
    l15_addr <= htd_tsbptr_m2
    htd_tsbptr <= htd_tsbptr_m2
    tte_data_valid <= reg_l15ctx_w34_dout[24]
    tte_pgsz_hw1 <= htd_tte_data_hw1_3_0
    htd_tte_ep_hw1 <= reg_l15data_w49_dout[1]
    htd_zeroctx_hw1 <= cfg_ctlpkt_hw1[0]
    tsb_pgsz_hw1 <= cfg_ctlpkt_hw1[3..1]
    htd_ranotpa_hw1 <= cfg_ctlpkt_hw1[4]
    htd_usectx1_hw1 <= cfg_ctlpkt_hw1[5]
    htd_usectx0_hw1 <= cfg_ctlpkt_hw1[6]
    tte_data_hw1 <= cat(
      reg_l15ctx_w34_dout[24], reg_l15ctx_w34_dout[23], asi_data_in_real, lit(0, width: 1),
      reg_l15data_w49_dout[29..3], reg_l15data_w49_dout[48], reg_l15data_w49_dout[47],
      reg_l15data_w49_dout[46], reg_l15data_w49_dout[2], reg_l15data_w49_dout[0],
      reg_l15vahw1_w36_dout[34..32]
    )
    ra_mask_hw4 <= cat(lit(0, width: 12), htc_ra_mask_hw4)
    htd_range_en_hw4 <= range0_hw4_63_63
    rg0_lo <= reg_rangehw4_w55_dout[26..0]
    htd_razero_hw4 <= tte_data_hw4[39]
    htd_tlbdatain_hw4 <= cat(tte_data_hw4[38..35], htd_tlbdatain, tte_data_hw4[7..0])
    htd_tlbdatain_din <= htd_tlbdatain_hw5
    lsu_tlu_dsfsr_ct_b_1_unused <= lsu_tlu_dsfsr_ct_b[1]
    l15_spc_data1_unused <= cat(l15_spc_data1[105..90], l15_spc_data1[61..56], l15_spc_data1[9], l15_spc_data1[5..3])
    l15_mmu_cpkt_unused <= l15_mmu_cpkt[2]
    reg_tlbmiss_w30_scanin <= scan_in
    reg0_vactx_w50_scanin <= reg_tlbmiss_w30_scanout
    reg1_vactx_w50_scanin <= reg0_vactx_w50_scanout
    reg2_vactx_w50_scanin <= reg1_vactx_w50_scanout
    reg3_vactx_w50_scanin <= reg2_vactx_w50_scanout
    reg4_vactx_w50_scanin <= reg3_vactx_w50_scanout
    reg5_vactx_w50_scanin <= reg4_vactx_w50_scanout
    reg6_vactx_w50_scanin <= reg5_vactx_w50_scanout
    reg7_vactx_w50_scanin <= reg6_vactx_w50_scanout
    reg_tsbconf_m2_w39_scanin <= reg7_vactx_w50_scanout
    reg0_tsbcfg_w28_scanin <= reg_tsbconf_m2_w39_scanout
    reg1_tsbcfg_w28_scanin <= reg0_tsbcfg_w28_scanout
    reg2_tsbcfg_w28_scanin <= reg1_tsbcfg_w28_scanout
    reg3_tsbcfg_w28_scanin <= reg2_tsbcfg_w28_scanout
    reg4_tsbcfg_w28_scanin <= reg3_tsbcfg_w28_scanout
    reg5_tsbcfg_w28_scanin <= reg4_tsbcfg_w28_scanout
    reg6_tsbcfg_w28_scanin <= reg5_tsbcfg_w28_scanout
    reg7_tsbcfg_w28_scanin <= reg6_tsbcfg_w28_scanout
    reg_q1addr_w36_scanin <= reg7_tsbcfg_w28_scanout
    reg_q0addr_ng_w36_scanin <= reg_q1addr_w36_scanout
    reg_q0addr_g_w36_scanin <= reg_q0addr_ng_w36_scanout
    reg_l15addr_w36_scanin <= reg_q0addr_g_w36_scanout
    reg_vpn_w40_scanin <= reg_l15addr_w36_scanout
    reg_tsbcfg_hw1_w30_scanin <= reg_vpn_w40_scanout
    reg_l15vahw1_w36_scanin <= reg_tsbcfg_hw1_w30_scanout
    reg_l15ctx_w34_scanin <= reg_l15vahw1_w36_scanout
    reg_l15data_w49_scanin <= reg_l15ctx_w34_scanout
    e0_tte_reg_w40_scanin <= reg_l15data_w49_scanout
    e1_tte_reg_w40_scanin <= e0_tte_reg_w40_scanout
    e2_tte_reg_w40_scanin <= e1_tte_reg_w40_scanout
    e3_tte_reg_w40_scanin <= e2_tte_reg_w40_scanout
    e4_tte_reg_w40_scanin <= e3_tte_reg_w40_scanout
    e5_tte_reg_w40_scanin <= e4_tte_reg_w40_scanout
    e6_tte_reg_w40_scanin <= e5_tte_reg_w40_scanout
    e7_tte_reg_w40_scanin <= e6_tte_reg_w40_scanout
    pred_row0_w32_scanin <= e7_tte_reg_w40_scanout
    pred_row1_w32_scanin <= pred_row0_w32_scanout
    pred_row2_w32_scanin <= pred_row1_w32_scanout
    pred_row3_w32_scanin <= pred_row2_w32_scanout
    reg_ramaskhw4_w15_scanin <= pred_row3_w32_scanout
    reg_ttedatahw4_w40_scanin <= reg_ramaskhw4_w15_scanout
    reg_offsethw4_w27_scanin <= reg_ttedatahw4_w40_scanout
    reg_rangehw4_w55_scanin <= reg_offsethw4_w27_scanout
    reg_tlbdatainhw5_w39_scanin <= reg_rangehw4_w55_scanout
    scan_out <= reg_tlbdatainhw5_w39_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    tlu_mmu_tl_gt_0_ <= inv_tgt_z_w8_dout
    tlb_miss_m <= or1_w8_dout
    reg_tlbmiss_w30_din <= cat(htc_va_rd_m2_in, tlb_miss_m, lsu_tlu_dsfsr_ct_b[0], lsu_context_b)
    reg_tlbmiss_w30_en <= lit(1, width: 1)
    lsu_context_w <= reg_tlbmiss_w30_dout[12..0]
    lsu_sec_ctx_w <= reg_tlbmiss_w30_dout[13]
    tlb_miss_m0 <= reg_tlbmiss_w30_dout[21..14]
    va_rd_m2 <= reg_tlbmiss_w30_dout[29..22]
    and_ictx0_w13_din1 <= tlu_mmu_tl_gt_0_[0].replicate(13)
    i_context_0 <= and_ictx0_w13_dout
    and_ictx1_w13_din1 <= tlu_mmu_tl_gt_0_[1].replicate(13)
    i_context_1 <= and_ictx1_w13_dout
    and_ictx2_w13_din1 <= tlu_mmu_tl_gt_0_[2].replicate(13)
    i_context_2 <= and_ictx2_w13_dout
    and_ictx3_w13_din1 <= tlu_mmu_tl_gt_0_[3].replicate(13)
    i_context_3 <= and_ictx3_w13_dout
    and_ictx4_w13_din1 <= tlu_mmu_tl_gt_0_[4].replicate(13)
    i_context_4 <= and_ictx4_w13_dout
    and_ictx5_w13_din1 <= tlu_mmu_tl_gt_0_[5].replicate(13)
    i_context_5 <= and_ictx5_w13_dout
    and_ictx6_w13_din1 <= tlu_mmu_tl_gt_0_[6].replicate(13)
    i_context_6 <= and_ictx6_w13_dout
    and_ictx7_w13_din1 <= tlu_mmu_tl_gt_0_[7].replicate(13)
    i_context_7 <= and_ictx7_w13_dout
    reg0_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_0_w, i_context_0)
    reg0_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg0_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd0_tag_access)
    reg0_vactx_w50_din3 <= cat(htd_sec_ctx_0_0, htd_dmiss_0_0, thr0_va_ff, htd_thr0_ctx_ff)
    reg0_vactx_w50_sel0 <= tlu_iht_request[0]
    reg0_vactx_w50_sel1 <= tlu_dht_request[0]
    reg0_vactx_w50_sel2 <= htc_tsbrd_valid_m0[0]
    reg0_vactx_w50_en <= htc_core_running[0]
    htd_thr0_ctx_ff <= reg0_vactx_w50_dout[12..0]
    thr0_va_ff <= reg0_vactx_w50_dout[47..13]
    reg1_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_0_w, i_context_1)
    reg1_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg1_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd0_tag_access)
    reg1_vactx_w50_din3 <= cat(htd_sec_ctx_1_1, htd_dmiss_1_1, thr1_va_ff, htd_thr1_ctx_ff)
    reg1_vactx_w50_sel0 <= tlu_iht_request[1]
    reg1_vactx_w50_sel1 <= tlu_dht_request[1]
    reg1_vactx_w50_sel2 <= htc_tsbrd_valid_m0[1]
    reg1_vactx_w50_en <= htc_core_running[1]
    htd_thr1_ctx_ff <= reg1_vactx_w50_dout[12..0]
    thr1_va_ff <= reg1_vactx_w50_dout[47..13]
    reg2_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_0_w, i_context_2)
    reg2_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg2_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd0_tag_access)
    reg2_vactx_w50_din3 <= cat(htd_sec_ctx_2_2, htd_dmiss_2_2, thr2_va_ff, htd_thr2_ctx_ff)
    reg2_vactx_w50_sel0 <= tlu_iht_request[2]
    reg2_vactx_w50_sel1 <= tlu_dht_request[2]
    reg2_vactx_w50_sel2 <= htc_tsbrd_valid_m0[2]
    reg2_vactx_w50_en <= htc_core_running[2]
    htd_thr2_ctx_ff <= reg2_vactx_w50_dout[12..0]
    thr2_va_ff <= reg2_vactx_w50_dout[47..13]
    reg3_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_0_w, i_context_3)
    reg3_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg3_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd0_tag_access)
    reg3_vactx_w50_din3 <= cat(htd_sec_ctx_3_3, htd_dmiss_3_3, thr3_va_ff, htd_thr3_ctx_ff)
    reg3_vactx_w50_sel0 <= tlu_iht_request[3]
    reg3_vactx_w50_sel1 <= tlu_dht_request[3]
    reg3_vactx_w50_sel2 <= htc_tsbrd_valid_m0[3]
    reg3_vactx_w50_en <= htc_core_running[3]
    htd_thr3_ctx_ff <= reg3_vactx_w50_dout[12..0]
    thr3_va_ff <= reg3_vactx_w50_dout[47..13]
    reg4_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_1_w, i_context_4)
    reg4_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg4_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd1_tag_access)
    reg4_vactx_w50_din3 <= cat(htd_sec_ctx_4_4, htd_dmiss_4_4, thr4_va_ff, htd_thr4_ctx_ff)
    reg4_vactx_w50_sel0 <= tlu_iht_request[4]
    reg4_vactx_w50_sel1 <= tlu_dht_request[4]
    reg4_vactx_w50_sel2 <= htc_tsbrd_valid_m0[4]
    reg4_vactx_w50_en <= htc_core_running[4]
    htd_thr4_ctx_ff <= reg4_vactx_w50_dout[12..0]
    thr4_va_ff <= reg4_vactx_w50_dout[47..13]
    reg5_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_1_w, i_context_5)
    reg5_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg5_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd1_tag_access)
    reg5_vactx_w50_din3 <= cat(htd_sec_ctx_5_5, htd_dmiss_5_5, thr5_va_ff, htd_thr5_ctx_ff)
    reg5_vactx_w50_sel0 <= tlu_iht_request[5]
    reg5_vactx_w50_sel1 <= tlu_dht_request[5]
    reg5_vactx_w50_sel2 <= htc_tsbrd_valid_m0[5]
    reg5_vactx_w50_en <= htc_core_running[5]
    htd_thr5_ctx_ff <= reg5_vactx_w50_dout[12..0]
    thr5_va_ff <= reg5_vactx_w50_dout[47..13]
    reg6_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_1_w, i_context_6)
    reg6_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg6_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd1_tag_access)
    reg6_vactx_w50_din3 <= cat(htd_sec_ctx_6_6, htd_dmiss_6_6, thr6_va_ff, htd_thr6_ctx_ff)
    reg6_vactx_w50_sel0 <= tlu_iht_request[6]
    reg6_vactx_w50_sel1 <= tlu_dht_request[6]
    reg6_vactx_w50_sel2 <= htc_tsbrd_valid_m0[6]
    reg6_vactx_w50_en <= htc_core_running[6]
    htd_thr6_ctx_ff <= reg6_vactx_w50_dout[12..0]
    thr6_va_ff <= reg6_vactx_w50_dout[47..13]
    reg7_vactx_w50_din0 <= cat(lit(0, width: 1), lit(0, width: 1), tlu_pc_1_w, i_context_7)
    reg7_vactx_w50_din1 <= cat(lsu_sec_ctx_w, lit(1, width: 1), ase_lsu_va_w, lsu_context_w)
    reg7_vactx_w50_din2 <= cat(lit(0, width: 1), lit(0, width: 1), asd1_tag_access)
    reg7_vactx_w50_din3 <= cat(htd_sec_ctx_7_7, htd_dmiss_7_7, thr7_va_ff, htd_thr7_ctx_ff)
    reg7_vactx_w50_sel0 <= tlu_iht_request[7]
    reg7_vactx_w50_sel1 <= tlu_dht_request[7]
    reg7_vactx_w50_sel2 <= htc_tsbrd_valid_m0[7]
    reg7_vactx_w50_en <= htc_core_running[7]
    htd_thr7_ctx_ff <= reg7_vactx_w50_dout[12..0]
    thr7_va_ff <= reg7_vactx_w50_dout[47..13]
    ctx0_zd_cmp_din <= cat(lit(0, width: 3), htd_thr0_ctx_ff)
    ctx1_zd_cmp_din <= cat(lit(0, width: 3), htd_thr1_ctx_ff)
    ctx2_zd_cmp_din <= cat(lit(0, width: 3), htd_thr2_ctx_ff)
    ctx3_zd_cmp_din <= cat(lit(0, width: 3), htd_thr3_ctx_ff)
    ctx4_zd_cmp_din <= cat(lit(0, width: 3), htd_thr4_ctx_ff)
    ctx5_zd_cmp_din <= cat(lit(0, width: 3), htd_thr5_ctx_ff)
    ctx6_zd_cmp_din <= cat(lit(0, width: 3), htd_thr6_ctx_ff)
    ctx7_zd_cmp_din <= cat(lit(0, width: 3), htd_thr7_ctx_ff)
    htd_zeroctx_m0 <= buf_ctx0_w8_dout
    mux_va_m00_w33_din0 <= cat(thr0_va_ff[34..15], htd_thr0_ctx_ff)
    mux_va_m00_w33_sel0 <= tlb_miss_m0[0]
    mux_va_m00_w33_din1 <= cat(thr1_va_ff[34..15], htd_thr1_ctx_ff)
    mux_va_m00_w33_sel1 <= tlb_miss_m0[1]
    mux_va_m00_w33_din2 <= cat(thr2_va_ff[34..15], htd_thr2_ctx_ff)
    mux_va_m00_w33_sel2 <= tlb_miss_m0[2]
    mux_va_m00_w33_din3 <= cat(thr3_va_ff[34..15], htd_thr3_ctx_ff)
    mux_va_m00_w33_sel3 <= tlb_miss_m0[3]
    ctx0_m0 <= mux_va_m00_w33_dout[12..0]
    va0_m0 <= mux_va_m00_w33_dout[32..13]
    mux_va_m01_w33_din0 <= cat(thr4_va_ff[34..15], htd_thr4_ctx_ff)
    mux_va_m01_w33_sel0 <= tlb_miss_m0[4]
    mux_va_m01_w33_din1 <= cat(thr5_va_ff[34..15], htd_thr5_ctx_ff)
    mux_va_m01_w33_sel1 <= tlb_miss_m0[5]
    mux_va_m01_w33_din2 <= cat(thr6_va_ff[34..15], htd_thr6_ctx_ff)
    mux_va_m01_w33_sel2 <= tlb_miss_m0[6]
    mux_va_m01_w33_din3 <= cat(thr7_va_ff[34..15], htd_thr7_ctx_ff)
    mux_va_m01_w33_sel3 <= tlb_miss_m0[7]
    ctx1_m0 <= mux_va_m01_w33_dout[12..0]
    va1_m0 <= mux_va_m01_w33_dout[32..13]
    xor0_0_w12_din0 <= cat(
      va0_m0[2], ctx0_m0[5], va0_m0[3], ctx0_m0[4], va0_m0[4], ctx0_m0[3], va0_m0[5], ctx0_m0[2],
      va0_m0[6], ctx0_m0[1], va0_m0[7], ctx0_m0[0]
    )
    xor0_0_w12_din1 <= cat(
      va0_m0[13], ctx0_m0[6], va0_m0[12], ctx0_m0[7], va0_m0[11], ctx0_m0[8], va0_m0[10], ctx0_m0[9],
      va0_m0[9], ctx0_m0[10], va0_m0[8], ctx0_m0[11]
    )
    xor0_0_w12_din2 <= cat(
      va0_m0[14], va0_m0[1], va0_m0[15], va0_m0[0], va0_m0[16], pid0_m0[2], va0_m0[17], pid0_m0[1],
      va0_m0[18], pid0_m0[0], va0_m0[19], ctx0_m0[12]
    )
    prty0_0_0 <= xor0_0_w12_dout[0]
    prty0_0_1 <= xor0_0_w12_dout[1]
    prty0_1_0 <= xor0_0_w12_dout[2]
    prty0_1_1 <= xor0_0_w12_dout[3]
    prty0_2_0 <= xor0_0_w12_dout[4]
    prty0_2_1 <= xor0_0_w12_dout[5]
    prty0_3_0 <= xor0_0_w12_dout[6]
    prty0_3_1 <= xor0_0_w12_dout[7]
    prty0_4_0 <= xor0_0_w12_dout[8]
    prty0_4_1 <= xor0_0_w12_dout[9]
    prty0_5_0 <= xor0_0_w12_dout[10]
    prty0_5_1 <= xor0_0_w12_dout[11]
    xor0_1_w6_din0 <= cat(prty0_5_0, prty0_4_0, prty0_3_0, prty0_2_0, prty0_1_0, prty0_0_0)
    xor0_1_w6_din1 <= cat(prty0_5_1, prty0_4_1, prty0_3_1, prty0_2_1, prty0_1_1, prty0_0_1)
    htd_pred0_idx_m0 <= xor0_1_w6_dout
    xor1_0_w12_din0 <= cat(
      va1_m0[2], ctx1_m0[5], va1_m0[3], ctx1_m0[4], va1_m0[4], ctx1_m0[3], va1_m0[5], ctx1_m0[2],
      va1_m0[6], ctx1_m0[1], va1_m0[7], ctx1_m0[0]
    )
    xor1_0_w12_din1 <= cat(
      va1_m0[13], ctx1_m0[6], va1_m0[12], ctx1_m0[7], va1_m0[11], ctx1_m0[8], va1_m0[10], ctx1_m0[9],
      va1_m0[9], ctx1_m0[10], va1_m0[8], ctx1_m0[11]
    )
    xor1_0_w12_din2 <= cat(
      va1_m0[14], va1_m0[1], va1_m0[15], va1_m0[0], va1_m0[16], pid1_m0[2], va1_m0[17], pid1_m0[1],
      va1_m0[18], pid1_m0[0], va1_m0[19], ctx1_m0[12]
    )
    prty1_0_0 <= xor1_0_w12_dout[0]
    prty1_0_1 <= xor1_0_w12_dout[1]
    prty1_1_0 <= xor1_0_w12_dout[2]
    prty1_1_1 <= xor1_0_w12_dout[3]
    prty1_2_0 <= xor1_0_w12_dout[4]
    prty1_2_1 <= xor1_0_w12_dout[5]
    prty1_3_0 <= xor1_0_w12_dout[6]
    prty1_3_1 <= xor1_0_w12_dout[7]
    prty1_4_0 <= xor1_0_w12_dout[8]
    prty1_4_1 <= xor1_0_w12_dout[9]
    prty1_5_0 <= xor1_0_w12_dout[10]
    prty1_5_1 <= xor1_0_w12_dout[11]
    xor1_1_w6_din0 <= cat(prty1_5_0, prty1_4_0, prty1_3_0, prty1_2_0, prty1_1_0, prty1_0_0)
    xor1_1_w6_din1 <= cat(prty1_5_1, prty1_4_1, prty1_3_1, prty1_2_1, prty1_1_1, prty1_0_1)
    htd_pred1_idx_m0 <= xor1_1_w6_dout
    mux0_mra_data_w40_din0 <= mra0_data[39..0]
    mux0_mra_data_w40_din1 <= mra1_data[39..0]
    mux1_mra_data_w42_din0 <= mra0_data[81..40]
    mux1_mra_data_w42_din1 <= mra1_data[81..40]
    mux3_mra_data_w39_din0 <= mux0_mra_data_w40_dout[38..0]
    mux3_mra_data_w39_din1 <= cat(mux1_mra_data_w42_dout[37..0], mux0_mra_data_w40_dout[39])
    reg_tsbconf_m2_w39_din <= cat(tsb_conf_63_61, tsb_conf_39_13, tsb_conf_8_0)
    mux_tsb_ctlpkt_w28_din0 <= cat(thrx_cfg3_ctlpkt, thrx_cfg2_ctlpkt, thrx_cfg1_ctlpkt, cfg_ctlpkt_m2)
    mux_tsb_ctlpkt_w28_din1 <= cat(thrx_cfg3_ctlpkt, thrx_cfg2_ctlpkt, cfg_ctlpkt_m2, thrx_cfg0_ctlpkt)
    mux_tsb_ctlpkt_w28_din2 <= cat(thrx_cfg3_ctlpkt, cfg_ctlpkt_m2, thrx_cfg1_ctlpkt, thrx_cfg0_ctlpkt)
    mux_tsb_ctlpkt_w28_din3 <= cat(cfg_ctlpkt_m2, thrx_cfg2_ctlpkt, thrx_cfg1_ctlpkt, thrx_cfg0_ctlpkt)
    thrx_cfg0_ctlpkt_in <= mux_tsb_ctlpkt_w28_dout[6..0]
    thrx_cfg1_ctlpkt_in <= mux_tsb_ctlpkt_w28_dout[13..7]
    thrx_cfg2_ctlpkt_in <= mux_tsb_ctlpkt_w28_dout[20..14]
    thrx_cfg3_ctlpkt_in <= mux_tsb_ctlpkt_w28_dout[27..21]
    reg0_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg0_tsbcfg_w28_en <= htc_vld_tsbptr_m2[0]
    thr0_cfg0_ctlpkt <= reg0_tsbcfg_w28_dout[6..0]
    thr0_cfg1_ctlpkt <= reg0_tsbcfg_w28_dout[13..7]
    thr0_cfg2_ctlpkt <= reg0_tsbcfg_w28_dout[20..14]
    thr0_cfg3_ctlpkt <= reg0_tsbcfg_w28_dout[27..21]
    reg1_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg1_tsbcfg_w28_en <= htc_vld_tsbptr_m2[1]
    thr1_cfg0_ctlpkt <= reg1_tsbcfg_w28_dout[6..0]
    thr1_cfg1_ctlpkt <= reg1_tsbcfg_w28_dout[13..7]
    thr1_cfg2_ctlpkt <= reg1_tsbcfg_w28_dout[20..14]
    thr1_cfg3_ctlpkt <= reg1_tsbcfg_w28_dout[27..21]
    reg2_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg2_tsbcfg_w28_en <= htc_vld_tsbptr_m2[2]
    thr2_cfg0_ctlpkt <= reg2_tsbcfg_w28_dout[6..0]
    thr2_cfg1_ctlpkt <= reg2_tsbcfg_w28_dout[13..7]
    thr2_cfg2_ctlpkt <= reg2_tsbcfg_w28_dout[20..14]
    thr2_cfg3_ctlpkt <= reg2_tsbcfg_w28_dout[27..21]
    reg3_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg3_tsbcfg_w28_en <= htc_vld_tsbptr_m2[3]
    thr3_cfg0_ctlpkt <= reg3_tsbcfg_w28_dout[6..0]
    thr3_cfg1_ctlpkt <= reg3_tsbcfg_w28_dout[13..7]
    thr3_cfg2_ctlpkt <= reg3_tsbcfg_w28_dout[20..14]
    thr3_cfg3_ctlpkt <= reg3_tsbcfg_w28_dout[27..21]
    reg4_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg4_tsbcfg_w28_en <= htc_vld_tsbptr_m2[4]
    thr4_cfg0_ctlpkt <= reg4_tsbcfg_w28_dout[6..0]
    thr4_cfg1_ctlpkt <= reg4_tsbcfg_w28_dout[13..7]
    thr4_cfg2_ctlpkt <= reg4_tsbcfg_w28_dout[20..14]
    thr4_cfg3_ctlpkt <= reg4_tsbcfg_w28_dout[27..21]
    reg5_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg5_tsbcfg_w28_en <= htc_vld_tsbptr_m2[5]
    thr5_cfg0_ctlpkt <= reg5_tsbcfg_w28_dout[6..0]
    thr5_cfg1_ctlpkt <= reg5_tsbcfg_w28_dout[13..7]
    thr5_cfg2_ctlpkt <= reg5_tsbcfg_w28_dout[20..14]
    thr5_cfg3_ctlpkt <= reg5_tsbcfg_w28_dout[27..21]
    reg6_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg6_tsbcfg_w28_en <= htc_vld_tsbptr_m2[6]
    thr6_cfg0_ctlpkt <= reg6_tsbcfg_w28_dout[6..0]
    thr6_cfg1_ctlpkt <= reg6_tsbcfg_w28_dout[13..7]
    thr6_cfg2_ctlpkt <= reg6_tsbcfg_w28_dout[20..14]
    thr6_cfg3_ctlpkt <= reg6_tsbcfg_w28_dout[27..21]
    reg7_tsbcfg_w28_din <= cat(thrx_cfg3_ctlpkt_in, thrx_cfg2_ctlpkt_in, thrx_cfg1_ctlpkt_in, thrx_cfg0_ctlpkt_in)
    reg7_tsbcfg_w28_en <= htc_vld_tsbptr_m2[7]
    thr7_cfg0_ctlpkt <= reg7_tsbcfg_w28_dout[6..0]
    thr7_cfg1_ctlpkt <= reg7_tsbcfg_w28_dout[13..7]
    thr7_cfg2_ctlpkt <= reg7_tsbcfg_w28_dout[20..14]
    thr7_cfg3_ctlpkt <= reg7_tsbcfg_w28_dout[27..21]
    mux_tsbcfg_m2_w28_din0 <= cat(thr0_cfg3_ctlpkt, thr0_cfg2_ctlpkt, thr0_cfg1_ctlpkt, thr0_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel0 <= htc_vld_tsbptr_m2[0]
    mux_tsbcfg_m2_w28_din1 <= cat(thr1_cfg3_ctlpkt, thr1_cfg2_ctlpkt, thr1_cfg1_ctlpkt, thr1_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel1 <= htc_vld_tsbptr_m2[1]
    mux_tsbcfg_m2_w28_din2 <= cat(thr2_cfg3_ctlpkt, thr2_cfg2_ctlpkt, thr2_cfg1_ctlpkt, thr2_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel2 <= htc_vld_tsbptr_m2[2]
    mux_tsbcfg_m2_w28_din3 <= cat(thr3_cfg3_ctlpkt, thr3_cfg2_ctlpkt, thr3_cfg1_ctlpkt, thr3_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel3 <= htc_vld_tsbptr_m2[3]
    mux_tsbcfg_m2_w28_din4 <= cat(thr4_cfg3_ctlpkt, thr4_cfg2_ctlpkt, thr4_cfg1_ctlpkt, thr4_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel4 <= htc_vld_tsbptr_m2[4]
    mux_tsbcfg_m2_w28_din5 <= cat(thr5_cfg3_ctlpkt, thr5_cfg2_ctlpkt, thr5_cfg1_ctlpkt, thr5_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel5 <= htc_vld_tsbptr_m2[5]
    mux_tsbcfg_m2_w28_din6 <= cat(thr6_cfg3_ctlpkt, thr6_cfg2_ctlpkt, thr6_cfg1_ctlpkt, thr6_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel6 <= htc_vld_tsbptr_m2[6]
    mux_tsbcfg_m2_w28_din7 <= cat(thr7_cfg3_ctlpkt, thr7_cfg2_ctlpkt, thr7_cfg1_ctlpkt, thr7_cfg0_ctlpkt)
    mux_tsbcfg_m2_w28_sel7 <= htc_vld_tsbptr_m2[7]
    thrx_cfg0_ctlpkt <= mux_tsbcfg_m2_w28_dout[6..0]
    thrx_cfg1_ctlpkt <= mux_tsbcfg_m2_w28_dout[13..7]
    thrx_cfg2_ctlpkt <= mux_tsbcfg_m2_w28_dout[20..14]
    thrx_cfg3_ctlpkt <= mux_tsbcfg_m2_w28_dout[27..21]
    mux_va_m2_w35_sel0 <= va_rd_m2[0]
    mux_va_m2_w35_sel1 <= va_rd_m2[1]
    mux_va_m2_w35_sel2 <= va_rd_m2[2]
    mux_va_m2_w35_sel3 <= va_rd_m2[3]
    mux_va_m2_w35_sel4 <= va_rd_m2[4]
    mux_va_m2_w35_sel5 <= va_rd_m2[5]
    mux_va_m2_w35_sel6 <= va_rd_m2[6]
    mux_va_m2_w35_sel7 <= va_rd_m2[7]
    htd_va_prebuf <= mux_va_m2_w35_dout
    htd_va <= buf_va_m2_w35_dout
    mux_vpn_w24_din0 <= cat(lit(0, width: 4), htd_va[34..15])
    mux_vpn_w24_din1 <= htd_va[32..9]
    mux_vpn_w24_din2 <= htd_va[26..3]
    mux_vpn_w24_din3 <= htd_va[23..0]
    mux_vpn_w24_sel0 <= htd_pgsz_m2[2]
    mux_vpn_w24_sel1 <= htd_pgsz_m2[1]
    mux_vpn_w24_sel2 <= htd_pgsz_m2[0]
    vpn_m2 <= mux_vpn_w24_dout
    mux_tsb0_7_w36_din0 <= cat(htd_cfg_tsbbase, vpn_m2[8..0])
    mux_tsb0_7_w36_din1 <= cat(htd_cfg_tsbbase[26..1], vpn_m2[9..0])
    mux_tsb0_7_w36_din2 <= cat(htd_cfg_tsbbase[26..2], vpn_m2[10..0])
    mux_tsb0_7_w36_din3 <= cat(htd_cfg_tsbbase[26..3], vpn_m2[11..0])
    mux_tsb0_7_w36_din4 <= cat(htd_cfg_tsbbase[26..4], vpn_m2[12..0])
    mux_tsb0_7_w36_din5 <= cat(htd_cfg_tsbbase[26..5], vpn_m2[13..0])
    mux_tsb0_7_w36_din6 <= cat(htd_cfg_tsbbase[26..6], vpn_m2[14..0])
    mux_tsb0_7_w36_din7 <= cat(htd_cfg_tsbbase[26..7], vpn_m2[15..0])
    mux_tsb0_7_w36_sel <= htd_tsbsz_m2[2..0]
    tsbptr0 <= mux_tsb0_7_w36_dout
    mux_tsb8_15_w36_din0 <= cat(htd_cfg_tsbbase[26..8], vpn_m2[16..0])
    mux_tsb8_15_w36_din1 <= cat(htd_cfg_tsbbase[26..9], vpn_m2[17..0])
    mux_tsb8_15_w36_din2 <= cat(htd_cfg_tsbbase[26..10], vpn_m2[18..0])
    mux_tsb8_15_w36_din3 <= cat(htd_cfg_tsbbase[26..11], vpn_m2[19..0])
    mux_tsb8_15_w36_din4 <= cat(htd_cfg_tsbbase[26..12], vpn_m2[20..0])
    mux_tsb8_15_w36_din5 <= cat(htd_cfg_tsbbase[26..13], vpn_m2[21..0])
    mux_tsb8_15_w36_din6 <= cat(htd_cfg_tsbbase[26..14], vpn_m2[22..0])
    mux_tsb8_15_w36_din7 <= cat(htd_cfg_tsbbase[26..15], vpn_m2)
    mux_tsb8_15_w36_sel <= htd_tsbsz_m2[2..0]
    tsbptr1 <= mux_tsb8_15_w36_dout
    mux_tsb_w36_sel0 <= htd_tsbsz_m2[3]
    htd_tsbptr_m2 <= mux_tsb_w36_dout
    q1_addr <= reg_q1addr_w36_dout
    q0_addr_in_nogrant <= mux_q0addr_ng_w36_dout
    reg_q0addr_ng_w36_en <= lit(1, width: 1)
    q0_addr_nogrant <= reg_q0addr_ng_w36_dout
    q0_addr_in_grant <= mux_q0addr_g_w36_dout
    reg_q0addr_g_w36_din <= cat(l15_mmu_grant, q0_addr_in_grant)
    reg_q0addr_g_w36_en <= lit(1, width: 1)
    q0_addr_grant <= reg_q0addr_g_w36_dout[35..0]
    l15_mmu_grant_lat <= reg_q0addr_g_w36_dout[36]
    q0_addr <= mux_q0addr_w36_dout
    mmu_l15_addr_in <= mux_l15addr_w36_dout
    mmu_l15_addr <= reg_l15addr_w36_dout
    mux_vpn_hw0_w40_din0 <= cat(htd_dmiss_0_0, thr0_va_ff[34..9], htd_thr0_ctx_ff)
    mux_vpn_hw0_w40_din1 <= cat(htd_dmiss_1_1, thr1_va_ff[34..9], htd_thr1_ctx_ff)
    mux_vpn_hw0_w40_din2 <= cat(htd_dmiss_2_2, thr2_va_ff[34..9], htd_thr2_ctx_ff)
    mux_vpn_hw0_w40_din3 <= cat(htd_dmiss_3_3, thr3_va_ff[34..9], htd_thr3_ctx_ff)
    mux_vpn_hw0_w40_din4 <= cat(htd_dmiss_4_4, thr4_va_ff[34..9], htd_thr4_ctx_ff)
    mux_vpn_hw0_w40_din5 <= cat(htd_dmiss_5_5, thr5_va_ff[34..9], htd_thr5_ctx_ff)
    mux_vpn_hw0_w40_din6 <= cat(htd_dmiss_6_6, thr6_va_ff[34..9], htd_thr6_ctx_ff)
    mux_vpn_hw0_w40_din7 <= cat(htd_dmiss_7_7, thr7_va_ff[34..9], htd_thr7_ctx_ff)
    mux_vpn_hw0_w40_sel <= l15_mmu_cpkt[5..3]
    ctx_hw0 <= mux_vpn_hw0_w40_dout[12..0]
    va_hw0 <= mux_vpn_hw0_w40_dout[38..13]
    htd_dmiss_hw0 <= mux_vpn_hw0_w40_dout[39]
    reg_vpn_w40_din <= cat(htd_dmiss_hw0, va_hw0, ctx_hw0)
    reg_vpn_w40_en <= lit(1, width: 1)
    ctx_hw1 <= reg_vpn_w40_dout[12..0]
    va_hw1 <= reg_vpn_w40_dout[38..13]
    htd_dmiss_hw1 <= reg_vpn_w40_dout[39]
    mux_tsbcfg_hw0_w28_din0 <= cat(thr0_cfg3_ctlpkt, thr0_cfg2_ctlpkt, thr0_cfg1_ctlpkt, thr0_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_din1 <= cat(thr1_cfg3_ctlpkt, thr1_cfg2_ctlpkt, thr1_cfg1_ctlpkt, thr1_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_din2 <= cat(thr2_cfg3_ctlpkt, thr2_cfg2_ctlpkt, thr2_cfg1_ctlpkt, thr2_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_din3 <= cat(thr3_cfg3_ctlpkt, thr3_cfg2_ctlpkt, thr3_cfg1_ctlpkt, thr3_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_din4 <= cat(thr4_cfg3_ctlpkt, thr4_cfg2_ctlpkt, thr4_cfg1_ctlpkt, thr4_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_din5 <= cat(thr5_cfg3_ctlpkt, thr5_cfg2_ctlpkt, thr5_cfg1_ctlpkt, thr5_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_din6 <= cat(thr6_cfg3_ctlpkt, thr6_cfg2_ctlpkt, thr6_cfg1_ctlpkt, thr6_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_din7 <= cat(thr7_cfg3_ctlpkt, thr7_cfg2_ctlpkt, thr7_cfg1_ctlpkt, thr7_cfg0_ctlpkt)
    mux_tsbcfg_hw0_w28_sel <= l15_mmu_cpkt[5..3]
    cfg0_ctlpkt_hw0 <= mux_tsbcfg_hw0_w28_dout[6..0]
    cfg1_ctlpkt_hw0 <= mux_tsbcfg_hw0_w28_dout[13..7]
    cfg2_ctlpkt_hw0 <= mux_tsbcfg_hw0_w28_dout[20..14]
    cfg3_ctlpkt_hw0 <= mux_tsbcfg_hw0_w28_dout[27..21]
    reg_tsbcfg_hw1_w30_din <= cat(l15_mmu_cpkt[1..0], cfg3_ctlpkt_hw0, cfg2_ctlpkt_hw0, cfg1_ctlpkt_hw0, cfg0_ctlpkt_hw0)
    reg_tsbcfg_hw1_w30_en <= lit(1, width: 1)
    cfg0_ctlpkt_hw1 <= reg_tsbcfg_hw1_w30_dout[6..0]
    cfg1_ctlpkt_hw1 <= reg_tsbcfg_hw1_w30_dout[13..7]
    cfg2_ctlpkt_hw1 <= reg_tsbcfg_hw1_w30_dout[20..14]
    cfg3_ctlpkt_hw1 <= reg_tsbcfg_hw1_w30_dout[27..21]
    l15_mmu_cpkt_hw1 <= reg_tsbcfg_hw1_w30_dout[29..28]
    cfg_ctlpkt_hw1 <= mux_tsbcfg_hw1_w7_dout
    reg_l15vahw1_w36_din <= cat(l15_spc_data1[3..0], l15_spc_data1[105..90], l15_spc_data1[79..64])
    reg_l15vahw1_w36_en <= lit(1, width: 1)
    reg_l15ctx_w34_din <= cat(
      l15_spc_data1[127..125], l15_spc_data1[111..106], l15_spc_data1[63..62],
      l15_spc_data1[124..112], l15_spc_data1[89..80]
    )
    reg_l15ctx_w34_en <= lit(1, width: 1)
    htd_tte_tag_ctx_hw1 <= reg_l15ctx_w34_dout[22..10]
    htd_tte_rsvd1_hw1 <= reg_l15ctx_w34_dout[30..25]
    htd_tte_rsvd0_hw1 <= reg_l15ctx_w34_dout[33..31]
    reg_l15data_w49_din <= cat(l15_spc_data1[12..10], l15_spc_data1[55..13], l15_spc_data1[8..6])
    reg_l15data_w49_en <= lit(1, width: 1)
    mux1_vpn_hw1_w32_din0 <= cat(va_hw1[15..6], lit(0, width: 6), reg_l15vahw1_w36_dout[15..6], lit(0, width: 6))
    mux1_vpn_hw1_w32_din1 <= cat(va_hw1[15..0], htd_tte_tag_ptr_hw1_15_0)
    mux1_vpn_hw1_w32_sel0 <= tte_data_hw1[2]
    ptr_cmp0_din0 <= thrx_vpn_hw1_15_0
    ptr_cmp0_din1 <= tte_tag_hw1_15_0
    ctx_cmp_din0 <= cat(lit(0, width: 3), ctx_hw1)
    ctx_cmp_din1 <= cat(lit(0, width: 3), htd_tte_tag_ctx_hw1)
    rsvd_nor1_din1 <= htd_tte_rsvd1_hw1[2..0]
    rsvd_nor1_din2 <= htd_tte_rsvd1_hw1[5..3]
    tte_rsvdx <= rsvd_nor1_dout
    rsvd_nand1_din0 <= tte_rsvdx[0]
    rsvd_nand1_din1 <= tte_rsvdx[1]
    rsvd_nand1_din2 <= tte_rsvdx[2]
    tte_pgsz_hw1_ <= pgsz_inv1_dout
    pgsz_nand1_din0 <= tte_pgsz_hw1_[2]
    pgsz_nand1_din1 <= tte_pgsz_hw1_[1]
    pgsz_nand1_din2 <= tsb_pgsz_hw1[1]
    pgsize_illegal_ <= pgsz_nand1_dout
    pgsz_nand2_din0 <= cat(tte_pgsz_hw1_[2], tte_pgsz_hw1_[0], tte_pgsz_hw1[2], tte_pgsz_hw1_[0], tte_pgsz_hw1_[0])
    pgsz_nand2_din1 <= cat(tsb_pgsz_hw1[2], tsb_pgsz_hw1[0], tte_pgsz_hw1[1], tte_pgsz_hw1[2], tte_pgsz_hw1[1])
    pg_illegal_0_1 <= pgsz_nand2_dout[0]
    pg_illegal_0_0 <= pgsz_nand2_dout[1]
    pg_illegal_1_2 <= pgsz_nand2_dout[2]
    pg_illegal_1_1 <= pgsz_nand2_dout[3]
    pg_illegal_1_0 <= pgsz_nand2_dout[4]
    pgsz_nand3_din0 <= cat(pg_illegal_1_0, pg_illegal_0_0)
    pgsz_nand3_din1 <= cat(pg_illegal_1_1, pg_illegal_0_1)
    pgsz_nand3_din2 <= cat(pg_illegal_1_2, tte_pgsz_hw1_[3])
    ptr_cmp1_din0 <= cat(lit(0, width: 3), lit(0, width: 1), lit(0, width: 1), lit(1, width: 1), thrx_vpn_hw1_25_16)
    ptr_cmp1_din1 <= cat(pgsize_illegal, lit(0, width: 1), tte_rsvd, tte_data_valid, htd_tte_tag_ptr_hw1_25_16)
    ptr_cmp2_din0 <= htd_tte_tag_ptr_hw1_25_16[9].replicate(16)
    ptr_cmp2_din1 <= htd_tte_tag_ptr_hw1_41_26
    ra_zero_din <= reg_l15data_w49_dout[45..30]
    minbuf_tte_data_hw1 <= minbuf_tte_data_w39_dout
    e0_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e0_tte_reg_w40_en <= trs_null_st[0]
    thr0_tte_data_hw2 <= e0_tte_reg_w40_dout
    e1_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e1_tte_reg_w40_en <= trs_null_st[1]
    thr1_tte_data_hw2 <= e1_tte_reg_w40_dout
    e2_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e2_tte_reg_w40_en <= trs_null_st[2]
    thr2_tte_data_hw2 <= e2_tte_reg_w40_dout
    e3_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e3_tte_reg_w40_en <= trs_null_st[3]
    thr3_tte_data_hw2 <= e3_tte_reg_w40_dout
    e4_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e4_tte_reg_w40_en <= trs_null_st[4]
    thr4_tte_data_hw2 <= e4_tte_reg_w40_dout
    e5_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e5_tte_reg_w40_en <= trs_null_st[5]
    thr5_tte_data_hw2 <= e5_tte_reg_w40_dout
    e6_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e6_tte_reg_w40_en <= trs_null_st[6]
    thr6_tte_data_hw2 <= e6_tte_reg_w40_dout
    e7_tte_reg_w40_din <= cat(htd_razero_hw1, minbuf_tte_data_hw1)
    e7_tte_reg_w40_en <= trs_null_st[7]
    thr7_tte_data_hw2 <= e7_tte_reg_w40_dout
    pred_row0 <= pred_row0_w32_dout
    pred_row1 <= pred_row1_w32_dout
    pred_row2 <= pred_row2_w32_dout
    pred_row3 <= pred_row3_w32_dout
    mux_pred0_m0_w16_din0 <= pred_row0[15..0]
    mux_pred0_m0_w16_din1 <= pred_row0[31..16]
    mux_pred0_m0_w16_din2 <= pred_row1[15..0]
    mux_pred0_m0_w16_din3 <= pred_row1[31..16]
    mux_pred0_m0_w16_din4 <= pred_row2[15..0]
    mux_pred0_m0_w16_din5 <= pred_row2[31..16]
    mux_pred0_m0_w16_din6 <= pred_row3[15..0]
    mux_pred0_m0_w16_din7 <= pred_row3[31..16]
    mux_pred0_m0_w16_sel <= htd_pred0_idx_m0[5..3]
    htd_pred0_m0_prebuf <= mux_pred0_m0_w16_dout
    htd_pred0_m0 <= buf_pred0_m0_w16_dout
    mux_pred1_m0_w16_din0 <= pred_row0[15..0]
    mux_pred1_m0_w16_din1 <= pred_row0[31..16]
    mux_pred1_m0_w16_din2 <= pred_row1[15..0]
    mux_pred1_m0_w16_din3 <= pred_row1[31..16]
    mux_pred1_m0_w16_din4 <= pred_row2[15..0]
    mux_pred1_m0_w16_din5 <= pred_row2[31..16]
    mux_pred1_m0_w16_din6 <= pred_row3[15..0]
    mux_pred1_m0_w16_din7 <= pred_row3[31..16]
    mux_pred1_m0_w16_sel <= htd_pred1_idx_m0[5..3]
    htd_pred1_m0_prebuf <= mux_pred1_m0_w16_dout
    htd_pred1_m0 <= buf_pred1_m0_w16_dout
    mux_predhw2_w32_sel <= htc_upd_pred_idx_hw2[2..1]
    htd_pred_hw2 <= mux_predhw2_w32_dout
    nand_newpredrow_w32_din0 <= htc_new_pred_bit.replicate(16)
    nand_newpredrow_w32_din1 <= cat(
      htc_upd_grp[7].replicate(2), htc_upd_grp[6].replicate(2), htc_upd_grp[5].replicate(2),
      htc_upd_grp[4].replicate(2), htc_upd_grp[3].replicate(2), htc_upd_grp[2].replicate(2),
      htc_upd_grp[1].replicate(2), htc_upd_grp[0].replicate(2), htc_upd_grp[7].replicate(2),
      htc_upd_grp[6].replicate(2), htc_upd_grp[5].replicate(2), htc_upd_grp[4].replicate(2),
      htc_upd_grp[3].replicate(2), htc_upd_grp[2].replicate(2), htc_upd_grp[1].replicate(2),
      htc_upd_grp[0].replicate(2)
    )
    new_row <= nand_newpredrow_w32_dout
    nand_oldpredrow_w32_din1 <= cat(
      htc_upd_grp_x[7].replicate(2), htc_upd_grp_x[6].replicate(2), htc_upd_grp_x[5].replicate(2),
      htc_upd_grp_x[4].replicate(2), htc_upd_grp_x[3].replicate(2), htc_upd_grp_x[2].replicate(2),
      htc_upd_grp_x[1].replicate(2), htc_upd_grp_x[0].replicate(2), htc_upd_grp_x[7].replicate(2),
      htc_upd_grp_x[6].replicate(2), htc_upd_grp_x[5].replicate(2), htc_upd_grp_x[4].replicate(2),
      htc_upd_grp_x[3].replicate(2), htc_upd_grp_x[2].replicate(2), htc_upd_grp_x[1].replicate(2),
      htc_upd_grp_x[0].replicate(2)
    )
    old_row <= nand_oldpredrow_w32_dout
    new_pred_row <= nand_predrow_w32_dout
    mux_predrow_w32_din0 <= cat(new_pred_row[31..16], htd_pred_hw2[15..0])
    mux_predrow_w32_din1 <= cat(htd_pred_hw2[31..16], new_pred_row[15..0])
    mux_predrow_w32_sel0 <= htc_upd_pred_idx_hw2[0]
    htd_newpred_hw2 <= mux_predrow_w32_dout
    mux_ttedata_hw3_w40_sel0 <= htc_thr_prevalid_hw3[0]
    mux_ttedata_hw3_w40_sel1 <= htc_thr_prevalid_hw3[1]
    mux_ttedata_hw3_w40_sel2 <= htc_thr_prevalid_hw3[2]
    mux_ttedata_hw3_w40_sel3 <= htc_thr_prevalid_hw3[3]
    mux_ttedata_hw3_w40_sel4 <= htc_thr_prevalid_hw3[4]
    mux_ttedata_hw3_w40_sel5 <= htc_thr_prevalid_hw3[5]
    mux_ttedata_hw3_w40_sel6 <= htc_thr_prevalid_hw3[6]
    mux_ttedata_hw3_w40_sel7 <= htc_thr_prevalid_hw3[7]
    tte_data_hw3 <= mux_ttedata_hw3_w40_dout
    mux_ramask_w15_din0 <= lit(0x7fff, width: 15)
    mux_ramask_w15_din1 <= lit(0x1ff, width: 15)
    mux_ramask_w15_din2 <= lit(7, width: 15)
    mux_ramask_w15_din3 <= lit(0, width: 15)
    mux_ramask_w15_sel0 <= tte_data_hw3[2]
    mux_ramask_w15_sel1 <= tte_data_hw3[1]
    mux_ramask_w15_sel2 <= tte_data_hw3[0]
    ra_mask_hw3 <= mux_ramask_w15_dout
    htc_ra_mask_hw4 <= reg_ramaskhw4_w15_dout
    tte_data_hw4 <= reg_ttedatahw4_w40_dout
    reg_offsethw4_w27_din <= mux0_mra_data_w40_dout[26..0]
    offset0_hw4 <= reg_offsethw4_w27_dout
    reg_rangehw4_w55_din <= cat(mux1_mra_data_w42_dout, mux0_mra_data_w40_dout[39..27])
    ra_mask_hw4_ <= inv1_w27_dout
    and1_w27_din0 <= tte_data_hw4[34..8]
    tte_lo <= and1_w27_dout
    or1_w27_din0 <= tte_data_hw4[34..8]
    tte_hi <= or1_w27_dout
    inv2_w28_din <= cat(ra_to_pa_upper_hit_, tte_lo)
    tte_lo_ <= inv2_w28_dout[26..0]
    htd_ra2pa_upper_hit_hw4 <= inv2_w28_dout[27]
    inv3_w28_din <= cat(ra_to_pa_lower_hit_, reg_rangehw4_w55_dout[53..27])
    rg0_hi_ <= inv3_w28_dout[26..0]
    htd_ra2pa_lower_hit_hw4 <= inv3_w28_dout[27]
    gt_lb_cla_rg0_cin <= lit(0, width: 1)
    gt_lb_cla_rg0_din0 <= cat(rg0_lo, lit(0, width: 5))
    gt_lb_cla_rg0_din1 <= cat(tte_lo_, lit(31, width: 5))
    sum0_unused <= gt_lb_cla_rg0_dout
    lt_ub_cla_rg0_cin <= lit(0, width: 1)
    lt_ub_cla_rg0_din0 <= cat(tte_hi, lit(0, width: 5))
    lt_ub_cla_rg0_din1 <= cat(rg0_hi_, lit(31, width: 5))
    sum1_unused <= lt_ub_cla_rg0_dout
    cla0_ratopa_cin <= lit(0, width: 1)
    cla0_ratopa_din0 <= offset0_hw4[11..0]
    cla0_ratopa_din1 <= tte_data_hw4[19..8]
    cla1_ratopa_din0 <= cat(lit(0, width: 1), offset0_hw4[26..12])
    cla1_ratopa_din1 <= cat(lit(0, width: 1), tte_data_hw4[34..20])
    sum_unused <= cla1_ratopa_dout[15]
    mux_tlbdatainhw4_w27_din1 <= tte_data_hw4[34..8]
    htd_tlbdatain <= mux_tlbdatainhw4_w27_dout
    htd_tlbdatain_hw5 <= reg_tlbdatainhw5_w39_dout
    mux_vactx_w48_din0 <= cat(thr0_va_ff, htd_thr0_ctx_ff)
    mux_vactx_w48_sel0 <= htc_rd_tteq[0]
    mux_vactx_w48_din1 <= cat(thr1_va_ff, htd_thr1_ctx_ff)
    mux_vactx_w48_sel1 <= htc_rd_tteq[1]
    mux_vactx_w48_din2 <= cat(thr2_va_ff, htd_thr2_ctx_ff)
    mux_vactx_w48_sel2 <= htc_rd_tteq[2]
    mux_vactx_w48_din3 <= cat(thr3_va_ff, htd_thr3_ctx_ff)
    mux_vactx_w48_sel3 <= htc_rd_tteq[3]
    mux_vactx_w48_din4 <= cat(thr4_va_ff, htd_thr4_ctx_ff)
    mux_vactx_w48_sel4 <= htc_rd_tteq[4]
    mux_vactx_w48_din5 <= cat(thr5_va_ff, htd_thr5_ctx_ff)
    mux_vactx_w48_sel5 <= htc_rd_tteq[5]
    mux_vactx_w48_din6 <= cat(thr6_va_ff, htd_thr6_ctx_ff)
    mux_vactx_w48_sel6 <= htc_rd_tteq[6]
    mux_vactx_w48_din7 <= cat(thr7_va_ff, htd_thr7_ctx_ff)
    mux_vactx_w48_sel7 <= htc_rd_tteq[7]
    htd_tagaccess_din_prebuf <= mux_vactx_w48_dout
    htd_tagaccess_din <= buf_vactx_w48_dout
    thrx_vpn_hw1_15_0 <= mux1_vpn_hw1_w32_dout[31..16]
    thrx_vpn_hw1_25_16 <= va_hw1[25..16]
    thrx_vpn_hw1 <= cat(thrx_vpn_hw1_25_16, thrx_vpn_hw1_15_0)
    tte_tag_hw1_15_0 <= mux1_vpn_hw1_w32_dout[15..0]
    tte_tag_hw1_41_16 <= cat(htd_tte_tag_ptr_hw1_41_26, htd_tte_tag_ptr_hw1_25_16)
    tte_tag_hw1 <= cat(tte_tag_hw1_41_16, tte_tag_hw1_15_0)
    htd_dmiss_0_0 <= reg0_vactx_w50_dout[48]
    htd_dmiss_1_1 <= reg1_vactx_w50_dout[48]
    htd_dmiss_2_2 <= reg2_vactx_w50_dout[48]
    htd_dmiss_3_3 <= reg3_vactx_w50_dout[48]
    htd_dmiss_4_4 <= reg4_vactx_w50_dout[48]
    htd_dmiss_5_5 <= reg5_vactx_w50_dout[48]
    htd_dmiss_6_6 <= reg6_vactx_w50_dout[48]
    htd_dmiss_7_7 <= reg7_vactx_w50_dout[48]
    htd_dmiss <= cat(
      htd_dmiss_7_7, htd_dmiss_6_6, htd_dmiss_5_5, htd_dmiss_4_4, htd_dmiss_3_3, htd_dmiss_2_2,
      htd_dmiss_1_1, htd_dmiss_0_0
    )
    htd_sec_ctx_0_0 <= reg0_vactx_w50_dout[49]
    htd_sec_ctx_1_1 <= reg1_vactx_w50_dout[49]
    htd_sec_ctx_2_2 <= reg2_vactx_w50_dout[49]
    htd_sec_ctx_3_3 <= reg3_vactx_w50_dout[49]
    htd_sec_ctx_4_4 <= reg4_vactx_w50_dout[49]
    htd_sec_ctx_5_5 <= reg5_vactx_w50_dout[49]
    htd_sec_ctx_6_6 <= reg6_vactx_w50_dout[49]
    htd_sec_ctx_7_7 <= reg7_vactx_w50_dout[49]
    htd_sec_ctx <= cat(
      htd_sec_ctx_7_7, htd_sec_ctx_6_6, htd_sec_ctx_5_5, htd_sec_ctx_4_4, htd_sec_ctx_3_3,
      htd_sec_ctx_2_2, htd_sec_ctx_1_1, htd_sec_ctx_0_0
    )
    htd_zeroctx_m0_prebuf <= cat(
      ctx7_zd_cmp_dout, ctx6_zd_cmp_dout, ctx5_zd_cmp_dout, ctx4_zd_cmp_dout, ctx3_zd_cmp_dout,
      ctx2_zd_cmp_dout, ctx1_zd_cmp_dout, ctx0_zd_cmp_dout
    )
    mra_data <= cat(mux1_mra_data_w42_dout, mux0_mra_data_w40_dout)
    tsb_conf_8_0 <= mux3_mra_data_w39_dout[8..0]
    tsb_conf_39_13 <= mux3_mra_data_w39_dout[35..9]
    tsb_conf_63_61 <= mux3_mra_data_w39_dout[38..36]
    tsb_conf <= cat(tsb_conf_63_61, lit(0, width: 21), tsb_conf_39_13, lit(0, width: 4), tsb_conf_8_0)
    tsb_conf_m2_8_0 <= reg_tsbconf_m2_w39_dout[8..0]
    tsb_conf_m2_39_13 <= reg_tsbconf_m2_w39_dout[35..9]
    tsb_conf_m2_63_61 <= reg_tsbconf_m2_w39_dout[38..36]
    tsb_conf_m2 <= cat(tsb_conf_m2_63_61, lit(0, width: 21), tsb_conf_m2_39_13, lit(0, width: 4), tsb_conf_m2_8_0)
    htd_tte_tag_ptr_hw1_15_0 <= reg_l15vahw1_w36_dout[15..0]
    htd_tte_tag_ptr_hw1_25_16 <= reg_l15ctx_w34_dout[9..0]
    htd_tte_tag_ptr_hw1_41_26 <= reg_l15vahw1_w36_dout[31..16]
    htd_tte_tag_ptr_hw1 <= cat(htd_tte_tag_ptr_hw1_41_26, htd_tte_tag_ptr_hw1_25_16, htd_tte_tag_ptr_hw1_15_0)
    htd_tte_data_hw1_3_0 <= reg_l15vahw1_w36_dout[35..32]
    htd_tte_data_hw1_8_6 <= reg_l15data_w49_dout[2..0]
    htd_tte_data_hw1_12_10 <= reg_l15data_w49_dout[48..46]
    htd_tte_data_hw1_55_13 <= reg_l15data_w49_dout[45..3]
    htd_tte_data_hw1_63_62 <= reg_l15ctx_w34_dout[24..23]
    htd_tte_data_hw1 <= cat(
      htd_tte_data_hw1_63_62, lit(0, width: 6), htd_tte_data_hw1_55_13, htd_tte_data_hw1_12_10,
      lit(0, width: 1), htd_tte_data_hw1_8_6, lit(0, width: 2), htd_tte_data_hw1_3_0
    )
    pgsize_illegal_0_0 <= pgsz_nand3_dout[0]
    pgsize_illegal_1_1 <= pgsz_nand3_dout[1]
    pgsize_illegal <= cat(pgsz_inv2_dout, pgsize_illegal_1_1, pgsize_illegal_0_0)
    range0_hw4_53_0 <= reg_rangehw4_w55_dout[53..0]
    range0_hw4_63_63 <= reg_rangehw4_w55_dout[54]
    range0_hw4 <= cat(range0_hw4_63_63, lit(0, width: 9), range0_hw4_53_0)
    pa_0_din_26_12 <= cla1_ratopa_dout[14..0]
    pa_0_din <= cat(pa_0_din_26_12, cla0_ratopa_dout)
  end
end
