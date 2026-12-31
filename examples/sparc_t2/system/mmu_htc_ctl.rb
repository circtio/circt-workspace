# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_htc_ctl.v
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

# design/sys/iop/spc/mmu/rtl/mmu_htc_ctl.v:35 (fixed configuration)
class MmuHtcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_htc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :scan_out
  input :lsu_mmu_pmen
  input :spc_core_running_status, width: 8
  input :l15_mmu_cpkt, width: 18
  input :l15_mmu_valid
  input :asi_tsb_ptr_req_valid
  input :asi_tsb_ptr_req, width: 3
  input :asi_tsb_ptr_number, width: 2
  input :asd0_zero_context
  input :asd1_zero_context
  input :asi_wr_partition_id, width: 8
  input :asi_wr_data, width: 3
  input :asi_hwtw_config_0, width: 2
  input :asi_hwtw_config_1, width: 2
  input :asi_hwtw_config_2, width: 2
  input :asi_hwtw_config_3, width: 2
  input :asi_hwtw_config_4, width: 2
  input :asi_hwtw_config_5, width: 2
  input :asi_hwtw_config_6, width: 2
  input :asi_hwtw_config_7, width: 2
  input :asi_tsb_hwtw_enable_0, width: 2
  input :asi_tsb_hwtw_enable_1, width: 2
  input :htd_ra2pa_lower_hit_hw4
  input :htd_ra2pa_upper_hit_hw4
  input :htd_razero_hw4
  input :htd_range_en_hw4
  input :htd_zeroctx_m0, width: 8
  input :htd_zeroctx_hw1
  input :htd_usectx0_hw1
  input :htd_usectx1_hw1
  input :htd_ranotpa_hw1
  input :htd_ptr_hit0_hw1
  input :htd_ptr_hit1_hw1
  input :htd_ptr_hit2_hw1
  input :htd_ctx_hit_hw1
  input :htd_tte_ep_hw1
  input :htd_dmiss_hw1
  input :htd_pred0_idx_m0, width: 6
  input :htd_pred1_idx_m0, width: 6
  input :htd_pred0_m0, width: 16
  input :htd_pred1_m0, width: 16
  input :htd_dmiss, width: 8
  input :htd_sec_ctx, width: 8
  input :tlu_iht_request, width: 8
  input :tlu_dht_request, width: 8
  input :l15_mmu_grant
  input :asi_mra_req_grant
  input :tsm_rqv, width: 8
  input :tsm_tsb_miss_hw2, width: 8
  input :trs_rqv, width: 8
  input :trs_null_st, width: 8
  input :trs_waitrr3_st, width: 8
  input :trs_ecc_err, width: 8
  input :trs_ep_err, width: 8
  input :mel0_parity_err
  input :mel1_parity_err
  input :trs0_err_type, width: 3
  input :trs1_err_type, width: 3
  input :trs2_err_type, width: 3
  input :trs3_err_type, width: 3
  input :trs4_err_type, width: 3
  input :trs5_err_type, width: 3
  input :trs6_err_type, width: 3
  input :trs7_err_type, width: 3
  input :trs0_err_index, width: 3
  input :trs1_err_index, width: 3
  input :trs2_err_index, width: 3
  input :trs3_err_index, width: 3
  input :trs4_err_index, width: 3
  input :trs5_err_index, width: 3
  input :trs6_err_index, width: 3
  input :trs7_err_index, width: 3
  input :tlu_cerer_hwtwl2
  input :tlu_cerer_hwtwmu
  output :htc_core_running, width: 8
  output :htc_m1_clken
  output :htc_hw3_clken
  output :htc_hw4_clken
  output :mmu_i_unauth_access, width: 8
  output :mmu_i_tsb_miss, width: 8
  output :mmu_d_tsb_miss, width: 8
  output :mmu_reload_done, width: 8
  output :mmu_use_context_0
  output :mmu_use_context_1
  output :mmu_sec_context
  output :htc_mra_addr_in, width: 5
  output :htc_mra_rd_en, width: 2
  output :htc_wr_itlb_data_in, width: 8
  output :htc_wr_dtlb_data_in, width: 8
  output :htc_dtlb_clken, width: 8
  output :htc_itlb_clken, width: 8
  output :htc_zero_ctx_m2
  output :htc_upd_pred_idx_hw2, width: 3
  output :htc_upd_grp, width: 8
  output :htc_upd_grp_x, width: 8
  output :htc_new_pred_bit, width: 2
  output :htc_wrpred0_hw2
  output :htc_wrpred1_hw2
  output :htc_wrpred2_hw2
  output :htc_wrpred3_hw2
  output :htc_tlb_miss_m, width: 8
  output :mmu_l15_cpkt, width: 5
  output :htc_l15_en
  output :mmu_l15_valid
  output :htc_wr_q0new_nogrant
  output :htc_wr_q0new_grant
  output :htc_wr_q1new
  output :htc_shift_q1_grant
  output :htc_wr_m3new
  output :htc_wr_m3q0
  output :htc_mra_sel_0
  output :htc_sel_mra_lo
  output :htc_conf_index_m2, width: 2
  output :htc_vld_tsbptr_m2, width: 8
  output :htc_rd_tteq, width: 8
  output :htc_ra2pahit_hw5, width: 8
  output :htc_ranotpax_hw5, width: 8
  output :htc_cindex_bit0, width: 8
  output :htc_cindex_bit1, width: 8
  output :htc_rrindex_bit0, width: 8
  output :htc_rrindex_bit1, width: 8
  output :htc_pid0_m0, width: 3
  output :htc_pid1_m0, width: 3
  output :htc_tsbrd_valid_m0, width: 8
  output :htc_thr_valid_hw3, width: 8
  output :htc_thr_prevalid_hw3, width: 8
  output :htc_va_rd_m2_in, width: 8
  output :htc_ranotpa_hw4
  output :htc_data_rcvd_hw1, width: 8
  output :htc_tsb_hit_hw1, width: 8
  output :htc_tsb_done_hw2, width: 8
  output :htc_thr_valid_m1, width: 8
  output :htc_thr_valid_m0, width: 8
  output :htc_hwtw_burst, width: 8
  output :mmu_i_tte_outofrange, width: 8
  output :mmu_d_tte_outofrange, width: 8
  output :rr_ecc_err_type, width: 2
  output :cfg_ecc_err_type, width: 2
  output :l2_ecc_err_type, width: 2
  output :rr_ecc_err_hw5, width: 8
  output :cfg_ecc_err_m3, width: 8
  output :l2_ecc_err_hw1, width: 8
  output :htc_ep_miss_hw1, width: 8
  output :cfg_ecc_err_index, width: 3
  output :rr_ecc_err_index, width: 3
  output :mmu_i_eccerr, width: 8
  output :mmu_d_eccerr, width: 8
  output :mmu_i_l2cerr, width: 8
  output :mmu_d_l2cerr, width: 8
  output :htc_thr0_err_type, width: 3
  output :htc_thr1_err_type, width: 3
  output :htc_thr2_err_type, width: 3
  output :htc_thr3_err_type, width: 3
  output :htc_thr4_err_type, width: 3
  output :htc_thr5_err_type, width: 3
  output :htc_thr6_err_type, width: 3
  output :htc_thr7_err_type, width: 3
  output :htc_thr0_err_index, width: 3
  output :htc_thr1_err_index, width: 3
  output :htc_thr2_err_index, width: 3
  output :htc_thr3_err_index, width: 3
  output :htc_thr4_err_index, width: 3
  output :htc_thr5_err_index, width: 3
  output :htc_thr6_err_index, width: 3
  output :htc_thr7_err_index, width: 3
  output :mmu_pmu_l2ret
  output :mmu_pmu_l2miss
  output :mmu_pmu_dtlb
  output :mmu_pmu_tid, width: 3
  input :spc_aclk_wmr
  input :wmr_scan_in
  output :wmr_scan_out

  wire :htc_hwtw_mode_0, width: 8
  wire :htc_hwtw_mode_1, width: 8
  wire :htc_hwtw_pred, width: 8
  wire :l1clk
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :pmen_reg_scanin
  wire :pmen_reg_scanout
  wire :htc_mmu_pmen
  wire :tlb_miss_lat_scanin
  wire :tlb_miss_lat_scanout
  wire :htc_tlb_miss_m0, width: 8
  wire :htd_dmiss_lat, width: 8
  wire :tlb_cerer_lat_scanin
  wire :tlb_cerer_lat_scanout
  wire :hwtwl2_en
  wire :hwtwmu_en
  wire :pid0_in, width: 3
  wire :pid0, width: 3
  wire :pid1_in, width: 3
  wire :pid1, width: 3
  wire :pid2_in, width: 3
  wire :pid2, width: 3
  wire :pid3_in, width: 3
  wire :pid3, width: 3
  wire :pid4_in, width: 3
  wire :pid4, width: 3
  wire :pid5_in, width: 3
  wire :pid5, width: 3
  wire :pid6_in, width: 3
  wire :pid6, width: 3
  wire :pid7_in, width: 3
  wire :pid7, width: 3
  wire :pid0_lat_wmr_scanin
  wire :pid0_lat_wmr_scanout
  wire :pid1_lat_wmr_scanin
  wire :pid1_lat_wmr_scanout
  wire :pid2_lat_wmr_scanin
  wire :pid2_lat_wmr_scanout
  wire :pid3_lat_wmr_scanin
  wire :pid3_lat_wmr_scanout
  wire :pid4_lat_wmr_scanin
  wire :pid4_lat_wmr_scanout
  wire :pid5_lat_wmr_scanin
  wire :pid5_lat_wmr_scanout
  wire :pid6_lat_wmr_scanin
  wire :pid6_lat_wmr_scanout
  wire :pid7_lat_wmr_scanin
  wire :pid7_lat_wmr_scanout
  wire :tsm_sel, width: 8
  wire :tsm_ptr0, width: 4
  wire :tsm_ptr1, width: 4
  wire :tg0_valid
  wire :tg1_valid
  wire :sel_tg1
  wire :favor_tg1
  wire :tsm_thrsel_m0, width: 8
  wire :trs_thrsel_hw2, width: 8
  wire :tsm_thrsel_v
  wire :trs_thrsel_v
  wire :tsm_valid_m0, width: 8
  wire :trs_valid_hw2, width: 8
  wire :tsm_tg0_selected
  wire :tsm_tg1_selected
  wire :favor_tg1_in
  wire :favour_bit_reg_scanin
  wire :favour_bit_reg_scanout
  wire :tsm_ptr0_in, width: 4
  wire :tsm_ptr1_in, width: 4
  wire :tsm_ptr0_in_0_
  wire :tsm_ptr1_in_4_
  wire :ptr0_reg_scanin
  wire :ptr0_reg_scanout
  wire :tsm_ptr0_0_
  wire :ptr1_reg_scanin
  wire :ptr1_reg_scanout
  wire :tsm_ptr1_4_
  wire :zero_ctx
  wire :incr_cindex_bit0, width: 8
  wire :incr_cindex_bit1, width: 8
  wire :next_cindex_bit0, width: 8
  wire :next_cindex_bit1, width: 8
  wire :conf_idx_reg_scanin
  wire :conf_idx_reg_scanout
  wire :incr_rrindex_bit0, width: 8
  wire :incr_rrindex_bit1, width: 8
  wire :next_rrindex_bit0, width: 8
  wire :next_rrindex_bit1, width: 8
  wire :rr_idx_reg_scanin
  wire :rr_idx_reg_scanout
  wire :conf_index, width: 2
  wire :cfg_done_m1, width: 8
  wire :conf_rd_en
  wire :conf_rd_thr_id, width: 3
  wire :conf_addr_in, width: 5
  wire :conf_mra_rd_en, width: 2
  wire :rr_addr_in, width: 5
  wire :rr_rd_en
  wire :rr_mra_rd_en, width: 2
  wire :thr_valid_miss_lo_m0
  wire :thr_valid_miss_hi_m0
  wire :tsbrd_valid_m0
  wire :m1_stg_lat_scanin
  wire :m1_stg_lat_scanout
  wire :zero_ctx_m1
  wire :conf_index_m1, width: 2
  wire :conf_addr_m1, width: 3
  wire :conf_prevalid_lat_scanin
  wire :conf_prevalid_lat_scanout
  wire :thr_prevalid_m1, width: 8
  wire :tsbrd_z_m0
  wire :tsbrd_nz_m0
  wire :tsbptr_lat_scanin
  wire :tsbptr_lat_scanout
  wire :tsbrd_tsbptr_m1
  wire :tsbrd_z_m1
  wire :tsbrd_nz_m1
  wire :htc_tsbrd_valid_m1, width: 8
  wire :asi_tsb_ptr_number_unused
  wire :predrow0_lat_scanin
  wire :predrow0_lat_scanout
  wire :htd_pred0_idx_m1, width: 6
  wire :htd_pred0_m1, width: 16
  wire :predrow1_lat_scanin
  wire :predrow1_lat_scanout
  wire :htd_pred1_idx_m1, width: 6
  wire :htd_pred1_m1, width: 16
  wire :tlbmiss_lat_scanin
  wire :tlbmiss_lat_scanout
  wire :htc_tlb_miss_m1, width: 8
  wire :tlbvalidmiss_lat_scanin
  wire :tlbvalidmiss_lat_scanout
  wire :thr_valid_miss_hi_m1
  wire :thr_valid_miss_lo_m1
  wire :pred0_bit_m1, width: 2
  wire :pred1_bit_m1, width: 2
  wire :pred_idx0_in, width: 6
  wire :pred_idx0, width: 6
  wire :pred_idx1_in, width: 6
  wire :pred_idx1, width: 6
  wire :pred_idx2_in, width: 6
  wire :pred_idx2, width: 6
  wire :pred_idx3_in, width: 6
  wire :pred_idx3, width: 6
  wire :pred_idx4_in, width: 6
  wire :pred_idx4, width: 6
  wire :pred_idx5_in, width: 6
  wire :pred_idx5, width: 6
  wire :pred_idx6_in, width: 6
  wire :pred_idx6, width: 6
  wire :pred_idx7_in, width: 6
  wire :pred_idx7, width: 6
  wire :pred_bit0_in, width: 2
  wire :pred_bit0, width: 2
  wire :pred_bit1_in, width: 2
  wire :pred_bit1, width: 2
  wire :pred_bit2_in, width: 2
  wire :pred_bit2, width: 2
  wire :pred_bit3_in, width: 2
  wire :pred_bit3, width: 2
  wire :pred_bit4_in, width: 2
  wire :pred_bit4, width: 2
  wire :pred_bit5_in, width: 2
  wire :pred_bit5, width: 2
  wire :pred_bit6_in, width: 2
  wire :pred_bit6, width: 2
  wire :pred_bit7_in, width: 2
  wire :pred_bit7, width: 2
  wire :pred0_lat_scanin
  wire :pred0_lat_scanout
  wire :pred1_lat_scanin
  wire :pred1_lat_scanout
  wire :pred2_lat_scanin
  wire :pred2_lat_scanout
  wire :pred3_lat_scanin
  wire :pred3_lat_scanout
  wire :pred4_lat_scanin
  wire :pred4_lat_scanout
  wire :pred5_lat_scanin
  wire :pred5_lat_scanout
  wire :pred6_lat_scanin
  wire :pred6_lat_scanout
  wire :pred7_lat_scanin
  wire :pred7_lat_scanout
  wire :room_avail_m1
  wire :cfg_read_tg0_m1
  wire :cfg_read_tg1_m1
  wire :htc_valid_m1
  wire :thr_valid_m2_in, width: 8
  wire :tsbrd_valid_m1
  wire :tsbrd_tg0_m1
  wire :tsbrd_tg1_m1
  wire :htc_mra_sel, width: 2
  wire :rr_read_tg1_hw3
  wire :rr_read_tg0_hw3
  wire :pred_en
  wire :pred_bit_m1
  wire :conf_sel_mra_lo
  wire :conf_sel_mra_up
  wire :tsbrd_sel_mra_lo
  wire :tsbrd_sel_mra_up
  wire :htc_sel_mra_up
  wire :conf_index_m2_in, width: 2
  wire :hwtw_en_tg0
  wire :hwtw_en_tg1
  wire :hwtw_en_m2_in
  wire :m2_stg_lat2_scanin
  wire :m2_stg_lat2_scanout
  wire :hwtw_en_m2
  wire :cfg_read_tg0_m2
  wire :cfg_read_tg1_m2
  wire :zero_ctx_m2
  wire :conf_addr_m2, width: 3
  wire :htc_thr_valid_m2, width: 8
  wire :vld_tsbptr_thr_id_m2, width: 3
  wire :vld_tsbptr_rdy_m2
  wire :htc_cfg_ecc_err_en_m2, width: 8
  wire :cfg_ecc_err_index_m2, width: 3
  wire :m3_stg_lat1_scanin
  wire :m3_stg_lat1_scanout
  wire :cfg_read_tg0_m3
  wire :cfg_read_tg1_m3
  wire :htc_cfg_ecc_err_en_m3, width: 8
  wire :mel0_parity_err_m3
  wire :mel1_parity_err_m3
  wire :mra0_ecc_err_lat
  wire :mra1_ecc_err_lat
  wire :mra0_err_type_lat, width: 2
  wire :mra1_err_type_lat, width: 2
  wire :req_m2
  wire :htc_l15_cpkt_15_13, width: 3
  wire :htc_l15_cpkt_9_8, width: 2
  wire :next_gkt_count, width: 2
  wire :gkt_grant
  wire :mmu_l15_valid_int
  wire :gkt_count, width: 2
  wire :gkt_count_reg_scanin
  wire :gkt_count_reg_scanout
  wire :gkt_full
  wire :v0_in
  wire :v0
  wire :v1
  wire :v1_in
  wire :qv_reg_scanin
  wire :qv_reg_scanout
  wire :q0_val
  wire :q1_val
  wire :htc_wr_q0new
  wire :htc_shift_q1
  wire :q1_cpkt_in, width: 5
  wire :q1_cpkt, width: 5
  wire :q1cpkt_reg_scanin
  wire :q1cpkt_reg_scanout
  wire :q0_cpkt_in, width: 5
  wire :q0_cpkt, width: 5
  wire :q0cpkt_reg_scanin
  wire :q0cpkt_reg_scanout
  wire :htc_l15_valid
  wire :mmu_l15_cpkt_in_15_13_in, width: 3
  wire :mmu_l15_cpkt_in_9_8_in, width: 2
  wire :cpkt_reg_scanin
  wire :cpkt_reg_scanout
  wire :load_ret_hw0
  wire :ret_tid_hw0, width: 8
  wire :l2_err_hw0
  wire :l2_ecc_err_type_hw0, width: 2
  wire :ret_tsbid_hw0, width: 2
  wire :l2miss_hw0
  wire :l2_cerr_hw0
  wire :gkt_hw0_lat0_scanin
  wire :gkt_hw0_lat0_scanout
  wire :l2_cerr_hw1
  wire :l2_err_hw1
  wire :load_ret_hw1
  wire :ret_tid_hw1, width: 8
  wire :ret_tsbid_hw1, width: 2
  wire :l2miss_hw1
  wire :mmutid_hw1, width: 3
  wire :htd_ptr_hit_hw1
  wire :ctx_hit
  wire :ep_hit
  wire :raw_tsb_hit_hw1
  wire :raw_ep_miss_hw1
  wire :tsb_done_hw1, width: 8
  wire :d_l2_cerr, width: 8
  wire :i_l2_cerr, width: 8
  wire :final_l2_cerr_lat_scanin
  wire :final_l2_cerr_lat_scanout
  wire :tsb_hit_lat_scanin
  wire :tsb_hit_lat_scanout
  wire :htc_tsb_hit_hw2, width: 8
  wire :ep_miss_lat_scanin
  wire :ep_miss_lat_scanout
  wire :htc_ep_miss_hw2, width: 8
  wire :tsb_done_lat_scanin
  wire :tsb_done_lat_scanout
  wire :tsb_done_nocfg_hw2, width: 8
  wire :cfg_ecc_lat_scanin
  wire :cfg_ecc_lat_scanout
  wire :cfg_ecc_err_m4, width: 8
  wire :tsbid_lat_scanin
  wire :tsbid_lat_scanout
  wire :ret_tsbid_hw2, width: 2
  wire :htd_ranotpa_in, width: 8
  wire :htd_ranotpa, width: 8
  wire :htd_zeroctx_in, width: 8
  wire :htd_zeroctx, width: 8
  wire :htd_usectx0_in, width: 8
  wire :htd_usectx0, width: 8
  wire :htd_usectx1_in, width: 8
  wire :htd_usectx1, width: 8
  wire :tsb0_lat_scanin
  wire :tsb0_lat_scanout
  wire :rr_index, width: 2
  wire :thr_valid_hw2, width: 8
  wire :rr_done_hw3, width: 8
  wire :rr_rd_thr_id, width: 3
  wire :upd_pred_idx, width: 6
  wire :upd_pred_bit, width: 2
  wire :ret_tsbnum_hw2, width: 2
  wire :inc_pred
  wire :dec_pred
  wire :pred_upd_en
  wire :rr_addr_hw2_lat_scanin
  wire :rr_addr_hw2_lat_scanout
  wire :rr_addr_hw3, width: 3
  wire :rr_index_hw2_lat_scanin
  wire :rr_index_hw2_lat_scanout
  wire :rr_index_hw3, width: 2
  wire :rr_prevalid_lat_scanin
  wire :rr_prevalid_lat_scanout
  wire :stg_hw3_lat_scanin
  wire :stg_hw3_lat_scanout
  wire :rr_read_tg0_hw4
  wire :rr_read_tg1_hw4
  wire :rr_addr_hw4, width: 3
  wire :thr_valid_hw3_lat_scanin
  wire :thr_valid_hw3_lat_scanout
  wire :htc_thr_valid_hw4, width: 8
  wire :ra2pahit_raw
  wire :htc_thr_ra_valid_hw4, width: 8
  wire :ra2pahit_thr_hw4, width: 8
  wire :disable_ra2pahit_st, width: 8
  wire :htc_ranotpax_hw4, width: 8
  wire :disable_ra2pahit_st_in, width: 8
  wire :htc_zeroctx_hw4
  wire :htc_usectx0_hw4
  wire :htc_usectx1_hw4
  wire :htc_sec_ctx_hw4
  wire :htc_new_use_ctx0_hw4
  wire :htc_new_use_ctx1_hw4
  wire :rr_ecc_err_index_hw4, width: 3
  wire :tlb_clken_hw4, width: 8
  wire :htc_dtlb_clken_hw4, width: 8
  wire :htc_itlb_clken_hw4, width: 8
  wire :rr_ranotpax_hw4_lat_scanin
  wire :rr_ranotpax_hw4_lat_scanout
  wire :htc_thr_ra_valid_hw5, width: 8
  wire :ra2pahit_st_lat_scanin
  wire :ra2pahit_st_lat_scanout
  wire :ra2pahit_lat_scanin
  wire :ra2pahit_lat_scanout
  wire :ra2pahit_hw5, width: 8
  wire :hw4_stg_lat1_scanin
  wire :hw4_stg_lat1_scanout
  wire :rr_read_tg0_hw5
  wire :rr_read_tg1_hw5
  wire :hw4_stg_lat2_scanin
  wire :hw4_stg_lat2_scanout
  wire :tlb_wr_en, width: 8
  wire :mmu_reload_done_din, width: 8
  wire :i_tte_outofrange, width: 8
  wire :d_tte_outofrange, width: 8
  wire :final_ecc_err_hw5, width: 8
  wire :i_ecc_err, width: 8
  wire :d_ecc_err, width: 8
  wire :stg_hw5_lat_scanin
  wire :stg_hw5_lat_scanout
  wire :outofrangemiss_lat_scanin
  wire :outofrangemiss_lat_scanout
  wire :final_ecc_err_lat_scanin
  wire :final_ecc_err_lat_scanout
  wire :err_type_lat_scanin
  wire :err_type_lat_scanout
  wire :err_index_lat_scanin
  wire :err_index_lat_scanout
  wire :i_unauth_access, width: 8
  wire :i_tsb_miss, width: 8
  wire :d_tsb_miss, width: 8
  wire :tsbmiss_lat_scanin
  wire :tsbmiss_lat_scanout
  wire :l15_mmu_cpkt_unused, width: 6
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :pmen_reg_din, width: 9
  wire :pmen_reg_dout, width: 9
  wire :tlb_miss_lat_din, width: 16
  wire :tlb_miss_lat_dout, width: 16
  wire :tlb_cerer_lat_din, width: 2
  wire :tlb_cerer_lat_dout, width: 2
  wire :pid0_lat_dout, width: 3
  wire :pid1_lat_dout, width: 3
  wire :pid2_lat_dout, width: 3
  wire :pid3_lat_dout, width: 3
  wire :pid4_lat_dout, width: 3
  wire :pid5_lat_dout, width: 3
  wire :pid6_lat_dout, width: 3
  wire :pid7_lat_dout, width: 3
  wire :ptr0_reg_din, width: 4
  wire :ptr0_reg_dout, width: 4
  wire :ptr1_reg_din, width: 4
  wire :ptr1_reg_dout, width: 4
  wire :conf_idx_reg_din, width: 16
  wire :conf_idx_reg_dout, width: 16
  wire :rr_idx_reg_din, width: 16
  wire :rr_idx_reg_dout, width: 16
  wire :m1_stg_lat_din, width: 6
  wire :m1_stg_lat_dout, width: 6
  wire :conf_prevalid_lat_dout, width: 8
  wire :tsbptr_lat_din, width: 11
  wire :tsbptr_lat_dout, width: 11
  wire :predrow0_lat_din, width: 22
  wire :predrow0_lat_dout, width: 22
  wire :predrow1_lat_din, width: 22
  wire :predrow1_lat_dout, width: 22
  wire :tlbmiss_lat_dout, width: 8
  wire :tlbvalidmiss_lat_din, width: 2
  wire :tlbvalidmiss_lat_dout, width: 2
  wire :pred0_lat_din, width: 8
  wire :pred0_lat_dout, width: 8
  wire :pred1_lat_din, width: 8
  wire :pred1_lat_dout, width: 8
  wire :pred2_lat_din, width: 8
  wire :pred2_lat_dout, width: 8
  wire :pred3_lat_din, width: 8
  wire :pred3_lat_dout, width: 8
  wire :pred4_lat_din, width: 8
  wire :pred4_lat_dout, width: 8
  wire :pred5_lat_din, width: 8
  wire :pred5_lat_dout, width: 8
  wire :pred6_lat_din, width: 8
  wire :pred6_lat_dout, width: 8
  wire :pred7_lat_din, width: 8
  wire :pred7_lat_dout, width: 8
  wire :m2_stg_lat2_din, width: 17
  wire :m2_stg_lat2_dout, width: 17
  wire :m3_stg_lat1_din, width: 13
  wire :m3_stg_lat1_dout, width: 13
  wire :gkt_count_reg_dout, width: 2
  wire :qv_reg_din, width: 2
  wire :qv_reg_dout, width: 2
  wire :q1cpkt_reg_dout, width: 5
  wire :q0cpkt_reg_dout, width: 5
  wire :cpkt_reg_din, width: 7
  wire :cpkt_reg_dout, width: 7
  wire :gkt_hw0_lat0_din, width: 19
  wire :gkt_hw0_lat0_dout, width: 19
  wire :final_l2_cerr_lat_din, width: 16
  wire :final_l2_cerr_lat_dout, width: 16
  wire :tsb_hit_lat_dout, width: 8
  wire :ep_miss_lat_dout, width: 8
  wire :tsb_done_lat_dout, width: 8
  wire :cfg_ecc_lat_dout, width: 8
  wire :tsbid_lat_dout, width: 2
  wire :tsb0_lat_din, width: 32
  wire :tsb0_lat_dout, width: 32
  wire :rr_addr_hw2_lat_din, width: 3
  wire :rr_addr_hw2_lat_dout, width: 3
  wire :rr_index_hw2_lat_dout, width: 2
  wire :rr_prevalid_lat_dout, width: 8
  wire :stg_hw3_lat_din, width: 5
  wire :stg_hw3_lat_dout, width: 5
  wire :thr_valid_hw3_lat_dout, width: 8
  wire :rr_ranotpax_hw4_lat_din, width: 16
  wire :rr_ranotpax_hw4_lat_dout, width: 16
  wire :ra2pahit_st_lat_dout, width: 8
  wire :ra2pahit_lat_dout, width: 8
  wire :hw4_stg_lat1_din, width: 8
  wire :hw4_stg_lat1_dout, width: 8
  wire :hw4_stg_lat2_din, width: 16
  wire :hw4_stg_lat2_dout, width: 16
  wire :stg_hw5_lat_dout, width: 8
  wire :outofrangemiss_lat_din, width: 16
  wire :outofrangemiss_lat_dout, width: 16
  wire :final_ecc_err_lat_din, width: 16
  wire :final_ecc_err_lat_dout, width: 16
  wire :err_type_lat_din, width: 24
  wire :err_type_lat_dout, width: 24
  wire :err_index_lat_din, width: 24
  wire :err_index_lat_dout, width: 24
  wire :tsbmiss_lat_din, width: 24
  wire :tsbmiss_lat_dout, width: 24
  wire :tsm_sel_0_0
  wire :tsm_sel_1_1
  wire :tsm_sel_2_2
  wire :tsm_sel_3_3
  wire :tsm_sel_4_4
  wire :tsm_sel_5_5
  wire :tsm_sel_6_6
  wire :tsm_sel_7_7
  wire :trs_thrsel_hw2_0_0
  wire :trs_thrsel_hw2_1_1
  wire :trs_thrsel_hw2_2_2
  wire :trs_thrsel_hw2_3_3
  wire :trs_thrsel_hw2_4_4
  wire :trs_thrsel_hw2_5_5
  wire :trs_thrsel_hw2_6_6
  wire :trs_thrsel_hw2_7_7
  wire :tsm_ptr0_0_0
  wire :tsm_ptr0_3_1, width: 3
  wire :tsm_ptr1_0_0
  wire :tsm_ptr1_3_1, width: 3
  wire :conf_rd_thr_id_0_0
  wire :conf_rd_thr_id_1_1
  wire :conf_rd_thr_id_2_2
  wire :conf_addr_in_0_0
  wire :conf_addr_in_1_1
  wire :conf_addr_in_4_3, width: 2
  wire :htc_tsbrd_valid_m0_0_0
  wire :htc_tsbrd_valid_m0_1_1
  wire :htc_tsbrd_valid_m0_2_2
  wire :htc_tsbrd_valid_m0_3_3
  wire :htc_tsbrd_valid_m0_4_4
  wire :htc_tsbrd_valid_m0_5_5
  wire :htc_tsbrd_valid_m0_6_6
  wire :htc_tsbrd_valid_m0_7_7
  wire :htc_mra_sel_0_0
  wire :htc_mra_sel_1_1
  wire :htc_vld_tsbptr_m2_0_0
  wire :htc_vld_tsbptr_m2_1_1
  wire :htc_vld_tsbptr_m2_2_2
  wire :htc_vld_tsbptr_m2_3_3
  wire :htc_vld_tsbptr_m2_4_4
  wire :htc_vld_tsbptr_m2_5_5
  wire :htc_vld_tsbptr_m2_6_6
  wire :htc_vld_tsbptr_m2_7_7
  wire :vld_tsbptr_thr_id_m2_0_0
  wire :vld_tsbptr_thr_id_m2_1_1
  wire :vld_tsbptr_thr_id_m2_2_2
  wire :htd_ranotpa_in_0_0
  wire :htd_ranotpa_in_1_1
  wire :htd_ranotpa_in_2_2
  wire :htd_ranotpa_in_3_3
  wire :htd_ranotpa_in_4_4
  wire :htd_ranotpa_in_5_5
  wire :htd_ranotpa_in_6_6
  wire :htd_ranotpa_in_7_7
  wire :htd_zeroctx_in_0_0
  wire :htd_zeroctx_in_1_1
  wire :htd_zeroctx_in_2_2
  wire :htd_zeroctx_in_3_3
  wire :htd_zeroctx_in_4_4
  wire :htd_zeroctx_in_5_5
  wire :htd_zeroctx_in_6_6
  wire :htd_zeroctx_in_7_7
  wire :htd_usectx0_in_0_0
  wire :htd_usectx0_in_1_1
  wire :htd_usectx0_in_2_2
  wire :htd_usectx0_in_3_3
  wire :htd_usectx0_in_4_4
  wire :htd_usectx0_in_5_5
  wire :htd_usectx0_in_6_6
  wire :htd_usectx0_in_7_7
  wire :htd_usectx1_in_0_0
  wire :htd_usectx1_in_1_1
  wire :htd_usectx1_in_2_2
  wire :htd_usectx1_in_3_3
  wire :htd_usectx1_in_4_4
  wire :htd_usectx1_in_5_5
  wire :htd_usectx1_in_6_6
  wire :htd_usectx1_in_7_7
  wire :rr_rd_thr_id_0_0
  wire :rr_rd_thr_id_1_1
  wire :rr_rd_thr_id_2_2
  wire :htc_upd_grp_0_0
  wire :htc_upd_grp_1_1
  wire :htc_upd_grp_2_2
  wire :htc_upd_grp_3_3
  wire :htc_upd_grp_4_4
  wire :htc_upd_grp_5_5
  wire :htc_upd_grp_6_6
  wire :htc_upd_grp_7_7
  wire :mmu_l15_cpkt_2_0, width: 3
  wire :mmu_l15_cpkt_4_3, width: 2

  instance :clkgen, MmuHtcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :pmen_reg, MmuHtcCtlMsffCtlMacroWidth9
  port :pmen_reg_din => [:pmen_reg, :din]
  port :l1clk => [:pmen_reg, :l1clk]
  port :pmen_reg_scanin => [:pmen_reg, :scan_in]
  port :siclk => [:pmen_reg, :siclk]
  port :soclk => [:pmen_reg, :soclk]
  port [:pmen_reg, :dout] => :pmen_reg_dout
  port [:pmen_reg, :scan_out] => :pmen_reg_scanout

  instance :tlb_miss_lat, MmuHtcCtlMsffCtlMacroWidth16
  port :tlb_miss_lat_din => [:tlb_miss_lat, :din]
  port :l1clk => [:tlb_miss_lat, :l1clk]
  port :tlb_miss_lat_scanin => [:tlb_miss_lat, :scan_in]
  port :siclk => [:tlb_miss_lat, :siclk]
  port :soclk => [:tlb_miss_lat, :soclk]
  port [:tlb_miss_lat, :dout] => :tlb_miss_lat_dout
  port [:tlb_miss_lat, :scan_out] => :tlb_miss_lat_scanout

  instance :tlb_cerer_lat, MmuHtcCtlMsffCtlMacroWidth2
  port :tlb_cerer_lat_din => [:tlb_cerer_lat, :din]
  port :l1clk => [:tlb_cerer_lat, :l1clk]
  port :tlb_cerer_lat_scanin => [:tlb_cerer_lat, :scan_in]
  port :siclk => [:tlb_cerer_lat, :siclk]
  port :soclk => [:tlb_cerer_lat, :soclk]
  port [:tlb_cerer_lat, :dout] => :tlb_cerer_lat_dout
  port [:tlb_cerer_lat, :scan_out] => :tlb_cerer_lat_scanout

  instance :pid0_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid0_in => [:pid0_lat, :din]
  port :l1clk => [:pid0_lat, :l1clk]
  port :pid0_lat_wmr_scanin => [:pid0_lat, :scan_in]
  port :spc_aclk_wmr => [:pid0_lat, :siclk]
  port :soclk => [:pid0_lat, :soclk]
  port [:pid0_lat, :dout] => :pid0_lat_dout
  port [:pid0_lat, :scan_out] => :pid0_lat_wmr_scanout

  instance :pid1_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid1_in => [:pid1_lat, :din]
  port :l1clk => [:pid1_lat, :l1clk]
  port :pid1_lat_wmr_scanin => [:pid1_lat, :scan_in]
  port :spc_aclk_wmr => [:pid1_lat, :siclk]
  port :soclk => [:pid1_lat, :soclk]
  port [:pid1_lat, :dout] => :pid1_lat_dout
  port [:pid1_lat, :scan_out] => :pid1_lat_wmr_scanout

  instance :pid2_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid2_in => [:pid2_lat, :din]
  port :l1clk => [:pid2_lat, :l1clk]
  port :pid2_lat_wmr_scanin => [:pid2_lat, :scan_in]
  port :spc_aclk_wmr => [:pid2_lat, :siclk]
  port :soclk => [:pid2_lat, :soclk]
  port [:pid2_lat, :dout] => :pid2_lat_dout
  port [:pid2_lat, :scan_out] => :pid2_lat_wmr_scanout

  instance :pid3_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid3_in => [:pid3_lat, :din]
  port :l1clk => [:pid3_lat, :l1clk]
  port :pid3_lat_wmr_scanin => [:pid3_lat, :scan_in]
  port :spc_aclk_wmr => [:pid3_lat, :siclk]
  port :soclk => [:pid3_lat, :soclk]
  port [:pid3_lat, :dout] => :pid3_lat_dout
  port [:pid3_lat, :scan_out] => :pid3_lat_wmr_scanout

  instance :pid4_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid4_in => [:pid4_lat, :din]
  port :l1clk => [:pid4_lat, :l1clk]
  port :pid4_lat_wmr_scanin => [:pid4_lat, :scan_in]
  port :spc_aclk_wmr => [:pid4_lat, :siclk]
  port :soclk => [:pid4_lat, :soclk]
  port [:pid4_lat, :dout] => :pid4_lat_dout
  port [:pid4_lat, :scan_out] => :pid4_lat_wmr_scanout

  instance :pid5_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid5_in => [:pid5_lat, :din]
  port :l1clk => [:pid5_lat, :l1clk]
  port :pid5_lat_wmr_scanin => [:pid5_lat, :scan_in]
  port :spc_aclk_wmr => [:pid5_lat, :siclk]
  port :soclk => [:pid5_lat, :soclk]
  port [:pid5_lat, :dout] => :pid5_lat_dout
  port [:pid5_lat, :scan_out] => :pid5_lat_wmr_scanout

  instance :pid6_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid6_in => [:pid6_lat, :din]
  port :l1clk => [:pid6_lat, :l1clk]
  port :pid6_lat_wmr_scanin => [:pid6_lat, :scan_in]
  port :spc_aclk_wmr => [:pid6_lat, :siclk]
  port :soclk => [:pid6_lat, :soclk]
  port [:pid6_lat, :dout] => :pid6_lat_dout
  port [:pid6_lat, :scan_out] => :pid6_lat_wmr_scanout

  instance :pid7_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :pid7_in => [:pid7_lat, :din]
  port :l1clk => [:pid7_lat, :l1clk]
  port :pid7_lat_wmr_scanin => [:pid7_lat, :scan_in]
  port :spc_aclk_wmr => [:pid7_lat, :siclk]
  port :soclk => [:pid7_lat, :soclk]
  port [:pid7_lat, :dout] => :pid7_lat_dout
  port [:pid7_lat, :scan_out] => :pid7_lat_wmr_scanout

  instance :favour_bit_reg, MmuHtcCtlMsffCtlMacroWidth1
  port :favor_tg1_in => [:favour_bit_reg, :din]
  port :l1clk => [:favour_bit_reg, :l1clk]
  port :favour_bit_reg_scanin => [:favour_bit_reg, :scan_in]
  port :siclk => [:favour_bit_reg, :siclk]
  port :soclk => [:favour_bit_reg, :soclk]
  port [:favour_bit_reg, :dout] => :favor_tg1
  port [:favour_bit_reg, :scan_out] => :favour_bit_reg_scanout

  instance :ptr0_reg, MmuHtcCtlMsffCtlMacroWidth4
  port :ptr0_reg_din => [:ptr0_reg, :din]
  port :l1clk => [:ptr0_reg, :l1clk]
  port :ptr0_reg_scanin => [:ptr0_reg, :scan_in]
  port :siclk => [:ptr0_reg, :siclk]
  port :soclk => [:ptr0_reg, :soclk]
  port [:ptr0_reg, :dout] => :ptr0_reg_dout
  port [:ptr0_reg, :scan_out] => :ptr0_reg_scanout

  instance :ptr1_reg, MmuHtcCtlMsffCtlMacroWidth4
  port :ptr1_reg_din => [:ptr1_reg, :din]
  port :l1clk => [:ptr1_reg, :l1clk]
  port :ptr1_reg_scanin => [:ptr1_reg, :scan_in]
  port :siclk => [:ptr1_reg, :siclk]
  port :soclk => [:ptr1_reg, :soclk]
  port [:ptr1_reg, :dout] => :ptr1_reg_dout
  port [:ptr1_reg, :scan_out] => :ptr1_reg_scanout

  instance :conf_idx_reg, MmuHtcCtlMsffCtlMacroWidth16
  port :conf_idx_reg_din => [:conf_idx_reg, :din]
  port :l1clk => [:conf_idx_reg, :l1clk]
  port :conf_idx_reg_scanin => [:conf_idx_reg, :scan_in]
  port :siclk => [:conf_idx_reg, :siclk]
  port :soclk => [:conf_idx_reg, :soclk]
  port [:conf_idx_reg, :dout] => :conf_idx_reg_dout
  port [:conf_idx_reg, :scan_out] => :conf_idx_reg_scanout

  instance :rr_idx_reg, MmuHtcCtlMsffCtlMacroWidth16
  port :rr_idx_reg_din => [:rr_idx_reg, :din]
  port :l1clk => [:rr_idx_reg, :l1clk]
  port :rr_idx_reg_scanin => [:rr_idx_reg, :scan_in]
  port :siclk => [:rr_idx_reg, :siclk]
  port :soclk => [:rr_idx_reg, :soclk]
  port [:rr_idx_reg, :dout] => :rr_idx_reg_dout
  port [:rr_idx_reg, :scan_out] => :rr_idx_reg_scanout

  instance :m1_stg_lat, MmuHtcCtlMsffCtlMacroWidth6
  port :m1_stg_lat_din => [:m1_stg_lat, :din]
  port :l1clk => [:m1_stg_lat, :l1clk]
  port :m1_stg_lat_scanin => [:m1_stg_lat, :scan_in]
  port :siclk => [:m1_stg_lat, :siclk]
  port :soclk => [:m1_stg_lat, :soclk]
  port [:m1_stg_lat, :dout] => :m1_stg_lat_dout
  port [:m1_stg_lat, :scan_out] => :m1_stg_lat_scanout

  instance :conf_prevalid_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :htc_thr_valid_m0 => [:conf_prevalid_lat, :din]
  port :l1clk => [:conf_prevalid_lat, :l1clk]
  port :conf_prevalid_lat_scanin => [:conf_prevalid_lat, :scan_in]
  port :siclk => [:conf_prevalid_lat, :siclk]
  port :soclk => [:conf_prevalid_lat, :soclk]
  port [:conf_prevalid_lat, :dout] => :conf_prevalid_lat_dout
  port [:conf_prevalid_lat, :scan_out] => :conf_prevalid_lat_scanout

  instance :tsbptr_lat, MmuHtcCtlMsffCtlMacroWidth11
  port :tsbptr_lat_din => [:tsbptr_lat, :din]
  port :l1clk => [:tsbptr_lat, :l1clk]
  port :tsbptr_lat_scanin => [:tsbptr_lat, :scan_in]
  port :siclk => [:tsbptr_lat, :siclk]
  port :soclk => [:tsbptr_lat, :soclk]
  port [:tsbptr_lat, :dout] => :tsbptr_lat_dout
  port [:tsbptr_lat, :scan_out] => :tsbptr_lat_scanout

  instance :predrow0_lat, MmuHtcCtlMsffCtlMacroWidth22
  port :predrow0_lat_din => [:predrow0_lat, :din]
  port :l1clk => [:predrow0_lat, :l1clk]
  port :predrow0_lat_scanin => [:predrow0_lat, :scan_in]
  port :siclk => [:predrow0_lat, :siclk]
  port :soclk => [:predrow0_lat, :soclk]
  port [:predrow0_lat, :dout] => :predrow0_lat_dout
  port [:predrow0_lat, :scan_out] => :predrow0_lat_scanout

  instance :predrow1_lat, MmuHtcCtlMsffCtlMacroWidth22
  port :predrow1_lat_din => [:predrow1_lat, :din]
  port :l1clk => [:predrow1_lat, :l1clk]
  port :predrow1_lat_scanin => [:predrow1_lat, :scan_in]
  port :siclk => [:predrow1_lat, :siclk]
  port :soclk => [:predrow1_lat, :soclk]
  port [:predrow1_lat, :dout] => :predrow1_lat_dout
  port [:predrow1_lat, :scan_out] => :predrow1_lat_scanout

  instance :tlbmiss_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :htc_tlb_miss_m0 => [:tlbmiss_lat, :din]
  port :l1clk => [:tlbmiss_lat, :l1clk]
  port :tlbmiss_lat_scanin => [:tlbmiss_lat, :scan_in]
  port :siclk => [:tlbmiss_lat, :siclk]
  port :soclk => [:tlbmiss_lat, :soclk]
  port [:tlbmiss_lat, :dout] => :tlbmiss_lat_dout
  port [:tlbmiss_lat, :scan_out] => :tlbmiss_lat_scanout

  instance :tlbvalidmiss_lat, MmuHtcCtlMsffCtlMacroWidth2
  port :tlbvalidmiss_lat_din => [:tlbvalidmiss_lat, :din]
  port :l1clk => [:tlbvalidmiss_lat, :l1clk]
  port :tlbvalidmiss_lat_scanin => [:tlbvalidmiss_lat, :scan_in]
  port :siclk => [:tlbvalidmiss_lat, :siclk]
  port :soclk => [:tlbvalidmiss_lat, :soclk]
  port [:tlbvalidmiss_lat, :dout] => :tlbvalidmiss_lat_dout
  port [:tlbvalidmiss_lat, :scan_out] => :tlbvalidmiss_lat_scanout

  instance :pred0_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred0_lat_din => [:pred0_lat, :din]
  port :l1clk => [:pred0_lat, :l1clk]
  port :pred0_lat_scanin => [:pred0_lat, :scan_in]
  port :siclk => [:pred0_lat, :siclk]
  port :soclk => [:pred0_lat, :soclk]
  port [:pred0_lat, :dout] => :pred0_lat_dout
  port [:pred0_lat, :scan_out] => :pred0_lat_scanout

  instance :pred1_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred1_lat_din => [:pred1_lat, :din]
  port :l1clk => [:pred1_lat, :l1clk]
  port :pred1_lat_scanin => [:pred1_lat, :scan_in]
  port :siclk => [:pred1_lat, :siclk]
  port :soclk => [:pred1_lat, :soclk]
  port [:pred1_lat, :dout] => :pred1_lat_dout
  port [:pred1_lat, :scan_out] => :pred1_lat_scanout

  instance :pred2_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred2_lat_din => [:pred2_lat, :din]
  port :l1clk => [:pred2_lat, :l1clk]
  port :pred2_lat_scanin => [:pred2_lat, :scan_in]
  port :siclk => [:pred2_lat, :siclk]
  port :soclk => [:pred2_lat, :soclk]
  port [:pred2_lat, :dout] => :pred2_lat_dout
  port [:pred2_lat, :scan_out] => :pred2_lat_scanout

  instance :pred3_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred3_lat_din => [:pred3_lat, :din]
  port :l1clk => [:pred3_lat, :l1clk]
  port :pred3_lat_scanin => [:pred3_lat, :scan_in]
  port :siclk => [:pred3_lat, :siclk]
  port :soclk => [:pred3_lat, :soclk]
  port [:pred3_lat, :dout] => :pred3_lat_dout
  port [:pred3_lat, :scan_out] => :pred3_lat_scanout

  instance :pred4_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred4_lat_din => [:pred4_lat, :din]
  port :l1clk => [:pred4_lat, :l1clk]
  port :pred4_lat_scanin => [:pred4_lat, :scan_in]
  port :siclk => [:pred4_lat, :siclk]
  port :soclk => [:pred4_lat, :soclk]
  port [:pred4_lat, :dout] => :pred4_lat_dout
  port [:pred4_lat, :scan_out] => :pred4_lat_scanout

  instance :pred5_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred5_lat_din => [:pred5_lat, :din]
  port :l1clk => [:pred5_lat, :l1clk]
  port :pred5_lat_scanin => [:pred5_lat, :scan_in]
  port :siclk => [:pred5_lat, :siclk]
  port :soclk => [:pred5_lat, :soclk]
  port [:pred5_lat, :dout] => :pred5_lat_dout
  port [:pred5_lat, :scan_out] => :pred5_lat_scanout

  instance :pred6_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred6_lat_din => [:pred6_lat, :din]
  port :l1clk => [:pred6_lat, :l1clk]
  port :pred6_lat_scanin => [:pred6_lat, :scan_in]
  port :siclk => [:pred6_lat, :siclk]
  port :soclk => [:pred6_lat, :soclk]
  port [:pred6_lat, :dout] => :pred6_lat_dout
  port [:pred6_lat, :scan_out] => :pred6_lat_scanout

  instance :pred7_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :pred7_lat_din => [:pred7_lat, :din]
  port :l1clk => [:pred7_lat, :l1clk]
  port :pred7_lat_scanin => [:pred7_lat, :scan_in]
  port :siclk => [:pred7_lat, :siclk]
  port :soclk => [:pred7_lat, :soclk]
  port [:pred7_lat, :dout] => :pred7_lat_dout
  port [:pred7_lat, :scan_out] => :pred7_lat_scanout

  instance :m2_stg_lat2, MmuHtcCtlMsffCtlMacroWidth17
  port :m2_stg_lat2_din => [:m2_stg_lat2, :din]
  port :l1clk => [:m2_stg_lat2, :l1clk]
  port :m2_stg_lat2_scanin => [:m2_stg_lat2, :scan_in]
  port :siclk => [:m2_stg_lat2, :siclk]
  port :soclk => [:m2_stg_lat2, :soclk]
  port [:m2_stg_lat2, :dout] => :m2_stg_lat2_dout
  port [:m2_stg_lat2, :scan_out] => :m2_stg_lat2_scanout

  instance :m3_stg_lat1, MmuHtcCtlMsffCtlMacroWidth13
  port :m3_stg_lat1_din => [:m3_stg_lat1, :din]
  port :l1clk => [:m3_stg_lat1, :l1clk]
  port :m3_stg_lat1_scanin => [:m3_stg_lat1, :scan_in]
  port :siclk => [:m3_stg_lat1, :siclk]
  port :soclk => [:m3_stg_lat1, :soclk]
  port [:m3_stg_lat1, :dout] => :m3_stg_lat1_dout
  port [:m3_stg_lat1, :scan_out] => :m3_stg_lat1_scanout

  instance :gkt_count_reg, MmuHtcCtlMsffCtlMacroWidth2
  port :next_gkt_count => [:gkt_count_reg, :din]
  port :l1clk => [:gkt_count_reg, :l1clk]
  port :gkt_count_reg_scanin => [:gkt_count_reg, :scan_in]
  port :siclk => [:gkt_count_reg, :siclk]
  port :soclk => [:gkt_count_reg, :soclk]
  port [:gkt_count_reg, :dout] => :gkt_count_reg_dout
  port [:gkt_count_reg, :scan_out] => :gkt_count_reg_scanout

  instance :qv_reg, MmuHtcCtlMsffCtlMacroWidth2
  port :qv_reg_din => [:qv_reg, :din]
  port :l1clk => [:qv_reg, :l1clk]
  port :qv_reg_scanin => [:qv_reg, :scan_in]
  port :siclk => [:qv_reg, :siclk]
  port :soclk => [:qv_reg, :soclk]
  port [:qv_reg, :dout] => :qv_reg_dout
  port [:qv_reg, :scan_out] => :qv_reg_scanout

  instance :q1cpkt_reg, MmuHtcCtlMsffCtlMacroWidth5
  port :q1_cpkt_in => [:q1cpkt_reg, :din]
  port :l1clk => [:q1cpkt_reg, :l1clk]
  port :q1cpkt_reg_scanin => [:q1cpkt_reg, :scan_in]
  port :siclk => [:q1cpkt_reg, :siclk]
  port :soclk => [:q1cpkt_reg, :soclk]
  port [:q1cpkt_reg, :dout] => :q1cpkt_reg_dout
  port [:q1cpkt_reg, :scan_out] => :q1cpkt_reg_scanout

  instance :q0cpkt_reg, MmuHtcCtlMsffCtlMacroWidth5
  port :q0_cpkt_in => [:q0cpkt_reg, :din]
  port :l1clk => [:q0cpkt_reg, :l1clk]
  port :q0cpkt_reg_scanin => [:q0cpkt_reg, :scan_in]
  port :siclk => [:q0cpkt_reg, :siclk]
  port :soclk => [:q0cpkt_reg, :soclk]
  port [:q0cpkt_reg, :dout] => :q0cpkt_reg_dout
  port [:q0cpkt_reg, :scan_out] => :q0cpkt_reg_scanout

  instance :cpkt_reg, MmuHtcCtlMsffCtlMacroWidth7
  port :cpkt_reg_din => [:cpkt_reg, :din]
  port :l1clk => [:cpkt_reg, :l1clk]
  port :cpkt_reg_scanin => [:cpkt_reg, :scan_in]
  port :siclk => [:cpkt_reg, :siclk]
  port :soclk => [:cpkt_reg, :soclk]
  port [:cpkt_reg, :dout] => :cpkt_reg_dout
  port [:cpkt_reg, :scan_out] => :cpkt_reg_scanout

  instance :gkt_hw0_lat0, MmuHtcCtlMsffCtlMacroWidth19
  port :gkt_hw0_lat0_din => [:gkt_hw0_lat0, :din]
  port :l1clk => [:gkt_hw0_lat0, :l1clk]
  port :gkt_hw0_lat0_scanin => [:gkt_hw0_lat0, :scan_in]
  port :siclk => [:gkt_hw0_lat0, :siclk]
  port :soclk => [:gkt_hw0_lat0, :soclk]
  port [:gkt_hw0_lat0, :dout] => :gkt_hw0_lat0_dout
  port [:gkt_hw0_lat0, :scan_out] => :gkt_hw0_lat0_scanout

  instance :final_l2_cerr_lat, MmuHtcCtlMsffCtlMacroWidth16
  port :final_l2_cerr_lat_din => [:final_l2_cerr_lat, :din]
  port :l1clk => [:final_l2_cerr_lat, :l1clk]
  port :final_l2_cerr_lat_scanin => [:final_l2_cerr_lat, :scan_in]
  port :siclk => [:final_l2_cerr_lat, :siclk]
  port :soclk => [:final_l2_cerr_lat, :soclk]
  port [:final_l2_cerr_lat, :dout] => :final_l2_cerr_lat_dout
  port [:final_l2_cerr_lat, :scan_out] => :final_l2_cerr_lat_scanout

  instance :tsb_hit_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :htc_tsb_hit_hw1 => [:tsb_hit_lat, :din]
  port :l1clk => [:tsb_hit_lat, :l1clk]
  port :tsb_hit_lat_scanin => [:tsb_hit_lat, :scan_in]
  port :siclk => [:tsb_hit_lat, :siclk]
  port :soclk => [:tsb_hit_lat, :soclk]
  port [:tsb_hit_lat, :dout] => :tsb_hit_lat_dout
  port [:tsb_hit_lat, :scan_out] => :tsb_hit_lat_scanout

  instance :ep_miss_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :htc_ep_miss_hw1 => [:ep_miss_lat, :din]
  port :l1clk => [:ep_miss_lat, :l1clk]
  port :ep_miss_lat_scanin => [:ep_miss_lat, :scan_in]
  port :siclk => [:ep_miss_lat, :siclk]
  port :soclk => [:ep_miss_lat, :soclk]
  port [:ep_miss_lat, :dout] => :ep_miss_lat_dout
  port [:ep_miss_lat, :scan_out] => :ep_miss_lat_scanout

  instance :tsb_done_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :tsb_done_hw1 => [:tsb_done_lat, :din]
  port :l1clk => [:tsb_done_lat, :l1clk]
  port :tsb_done_lat_scanin => [:tsb_done_lat, :scan_in]
  port :siclk => [:tsb_done_lat, :siclk]
  port :soclk => [:tsb_done_lat, :soclk]
  port [:tsb_done_lat, :dout] => :tsb_done_lat_dout
  port [:tsb_done_lat, :scan_out] => :tsb_done_lat_scanout

  instance :cfg_ecc_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :cfg_ecc_err_m3 => [:cfg_ecc_lat, :din]
  port :l1clk => [:cfg_ecc_lat, :l1clk]
  port :cfg_ecc_lat_scanin => [:cfg_ecc_lat, :scan_in]
  port :siclk => [:cfg_ecc_lat, :siclk]
  port :soclk => [:cfg_ecc_lat, :soclk]
  port [:cfg_ecc_lat, :dout] => :cfg_ecc_lat_dout
  port [:cfg_ecc_lat, :scan_out] => :cfg_ecc_lat_scanout

  instance :tsbid_lat, MmuHtcCtlMsffCtlMacroWidth2
  port :ret_tsbid_hw1 => [:tsbid_lat, :din]
  port :l1clk => [:tsbid_lat, :l1clk]
  port :tsbid_lat_scanin => [:tsbid_lat, :scan_in]
  port :siclk => [:tsbid_lat, :siclk]
  port :soclk => [:tsbid_lat, :soclk]
  port [:tsbid_lat, :dout] => :tsbid_lat_dout
  port [:tsbid_lat, :scan_out] => :tsbid_lat_scanout

  instance :tsb0_lat, MmuHtcCtlMsffCtlMacroWidth32
  port :tsb0_lat_din => [:tsb0_lat, :din]
  port :l1clk => [:tsb0_lat, :l1clk]
  port :tsb0_lat_scanin => [:tsb0_lat, :scan_in]
  port :siclk => [:tsb0_lat, :siclk]
  port :soclk => [:tsb0_lat, :soclk]
  port [:tsb0_lat, :dout] => :tsb0_lat_dout
  port [:tsb0_lat, :scan_out] => :tsb0_lat_scanout

  instance :rr_addr_hw2_lat, MmuHtcCtlMsffCtlMacroWidth3
  port :rr_addr_hw2_lat_din => [:rr_addr_hw2_lat, :din]
  port :l1clk => [:rr_addr_hw2_lat, :l1clk]
  port :rr_addr_hw2_lat_scanin => [:rr_addr_hw2_lat, :scan_in]
  port :siclk => [:rr_addr_hw2_lat, :siclk]
  port :soclk => [:rr_addr_hw2_lat, :soclk]
  port [:rr_addr_hw2_lat, :dout] => :rr_addr_hw2_lat_dout
  port [:rr_addr_hw2_lat, :scan_out] => :rr_addr_hw2_lat_scanout

  instance :rr_index_hw2_lat, MmuHtcCtlMsffCtlMacroWidth2
  port :rr_index => [:rr_index_hw2_lat, :din]
  port :l1clk => [:rr_index_hw2_lat, :l1clk]
  port :rr_index_hw2_lat_scanin => [:rr_index_hw2_lat, :scan_in]
  port :siclk => [:rr_index_hw2_lat, :siclk]
  port :soclk => [:rr_index_hw2_lat, :soclk]
  port [:rr_index_hw2_lat, :dout] => :rr_index_hw2_lat_dout
  port [:rr_index_hw2_lat, :scan_out] => :rr_index_hw2_lat_scanout

  instance :rr_prevalid_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :thr_valid_hw2 => [:rr_prevalid_lat, :din]
  port :l1clk => [:rr_prevalid_lat, :l1clk]
  port :rr_prevalid_lat_scanin => [:rr_prevalid_lat, :scan_in]
  port :siclk => [:rr_prevalid_lat, :siclk]
  port :soclk => [:rr_prevalid_lat, :soclk]
  port [:rr_prevalid_lat, :dout] => :rr_prevalid_lat_dout
  port [:rr_prevalid_lat, :scan_out] => :rr_prevalid_lat_scanout

  instance :stg_hw3_lat, MmuHtcCtlMsffCtlMacroWidth5
  port :stg_hw3_lat_din => [:stg_hw3_lat, :din]
  port :l1clk => [:stg_hw3_lat, :l1clk]
  port :stg_hw3_lat_scanin => [:stg_hw3_lat, :scan_in]
  port :siclk => [:stg_hw3_lat, :siclk]
  port :soclk => [:stg_hw3_lat, :soclk]
  port [:stg_hw3_lat, :dout] => :stg_hw3_lat_dout
  port [:stg_hw3_lat, :scan_out] => :stg_hw3_lat_scanout

  instance :thr_valid_hw3_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :htc_thr_valid_hw3 => [:thr_valid_hw3_lat, :din]
  port :l1clk => [:thr_valid_hw3_lat, :l1clk]
  port :thr_valid_hw3_lat_scanin => [:thr_valid_hw3_lat, :scan_in]
  port :siclk => [:thr_valid_hw3_lat, :siclk]
  port :soclk => [:thr_valid_hw3_lat, :soclk]
  port [:thr_valid_hw3_lat, :dout] => :thr_valid_hw3_lat_dout
  port [:thr_valid_hw3_lat, :scan_out] => :thr_valid_hw3_lat_scanout

  instance :rr_ranotpax_hw4_lat, MmuHtcCtlMsffCtlMacroWidth16
  port :rr_ranotpax_hw4_lat_din => [:rr_ranotpax_hw4_lat, :din]
  port :l1clk => [:rr_ranotpax_hw4_lat, :l1clk]
  port :rr_ranotpax_hw4_lat_scanin => [:rr_ranotpax_hw4_lat, :scan_in]
  port :siclk => [:rr_ranotpax_hw4_lat, :siclk]
  port :soclk => [:rr_ranotpax_hw4_lat, :soclk]
  port [:rr_ranotpax_hw4_lat, :dout] => :rr_ranotpax_hw4_lat_dout
  port [:rr_ranotpax_hw4_lat, :scan_out] => :rr_ranotpax_hw4_lat_scanout

  instance :ra2pahit_st_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :disable_ra2pahit_st_in => [:ra2pahit_st_lat, :din]
  port :l1clk => [:ra2pahit_st_lat, :l1clk]
  port :ra2pahit_st_lat_scanin => [:ra2pahit_st_lat, :scan_in]
  port :siclk => [:ra2pahit_st_lat, :siclk]
  port :soclk => [:ra2pahit_st_lat, :soclk]
  port [:ra2pahit_st_lat, :dout] => :ra2pahit_st_lat_dout
  port [:ra2pahit_st_lat, :scan_out] => :ra2pahit_st_lat_scanout

  instance :ra2pahit_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :ra2pahit_thr_hw4 => [:ra2pahit_lat, :din]
  port :l1clk => [:ra2pahit_lat, :l1clk]
  port :ra2pahit_lat_scanin => [:ra2pahit_lat, :scan_in]
  port :siclk => [:ra2pahit_lat, :siclk]
  port :soclk => [:ra2pahit_lat, :soclk]
  port [:ra2pahit_lat, :dout] => :ra2pahit_lat_dout
  port [:ra2pahit_lat, :scan_out] => :ra2pahit_lat_scanout

  instance :hw4_stg_lat1, MmuHtcCtlMsffCtlMacroWidth8
  port :hw4_stg_lat1_din => [:hw4_stg_lat1, :din]
  port :l1clk => [:hw4_stg_lat1, :l1clk]
  port :hw4_stg_lat1_scanin => [:hw4_stg_lat1, :scan_in]
  port :siclk => [:hw4_stg_lat1, :siclk]
  port :soclk => [:hw4_stg_lat1, :soclk]
  port [:hw4_stg_lat1, :dout] => :hw4_stg_lat1_dout
  port [:hw4_stg_lat1, :scan_out] => :hw4_stg_lat1_scanout

  instance :hw4_stg_lat2, MmuHtcCtlMsffCtlMacroWidth16
  port :hw4_stg_lat2_din => [:hw4_stg_lat2, :din]
  port :l1clk => [:hw4_stg_lat2, :l1clk]
  port :hw4_stg_lat2_scanin => [:hw4_stg_lat2, :scan_in]
  port :siclk => [:hw4_stg_lat2, :siclk]
  port :soclk => [:hw4_stg_lat2, :soclk]
  port [:hw4_stg_lat2, :dout] => :hw4_stg_lat2_dout
  port [:hw4_stg_lat2, :scan_out] => :hw4_stg_lat2_scanout

  instance :stg_hw5_lat, MmuHtcCtlMsffCtlMacroWidth8
  port :mmu_reload_done_din => [:stg_hw5_lat, :din]
  port :l1clk => [:stg_hw5_lat, :l1clk]
  port :stg_hw5_lat_scanin => [:stg_hw5_lat, :scan_in]
  port :siclk => [:stg_hw5_lat, :siclk]
  port :soclk => [:stg_hw5_lat, :soclk]
  port [:stg_hw5_lat, :dout] => :stg_hw5_lat_dout
  port [:stg_hw5_lat, :scan_out] => :stg_hw5_lat_scanout

  instance :outofrangemiss_lat, MmuHtcCtlMsffCtlMacroWidth16
  port :outofrangemiss_lat_din => [:outofrangemiss_lat, :din]
  port :l1clk => [:outofrangemiss_lat, :l1clk]
  port :outofrangemiss_lat_scanin => [:outofrangemiss_lat, :scan_in]
  port :siclk => [:outofrangemiss_lat, :siclk]
  port :soclk => [:outofrangemiss_lat, :soclk]
  port [:outofrangemiss_lat, :dout] => :outofrangemiss_lat_dout
  port [:outofrangemiss_lat, :scan_out] => :outofrangemiss_lat_scanout

  instance :final_ecc_err_lat, MmuHtcCtlMsffCtlMacroWidth16
  port :final_ecc_err_lat_din => [:final_ecc_err_lat, :din]
  port :l1clk => [:final_ecc_err_lat, :l1clk]
  port :final_ecc_err_lat_scanin => [:final_ecc_err_lat, :scan_in]
  port :siclk => [:final_ecc_err_lat, :siclk]
  port :soclk => [:final_ecc_err_lat, :soclk]
  port [:final_ecc_err_lat, :dout] => :final_ecc_err_lat_dout
  port [:final_ecc_err_lat, :scan_out] => :final_ecc_err_lat_scanout

  instance :err_type_lat, MmuHtcCtlMsffCtlMacroWidth24
  port :err_type_lat_din => [:err_type_lat, :din]
  port :l1clk => [:err_type_lat, :l1clk]
  port :err_type_lat_scanin => [:err_type_lat, :scan_in]
  port :siclk => [:err_type_lat, :siclk]
  port :soclk => [:err_type_lat, :soclk]
  port [:err_type_lat, :dout] => :err_type_lat_dout
  port [:err_type_lat, :scan_out] => :err_type_lat_scanout

  instance :err_index_lat, MmuHtcCtlMsffCtlMacroWidth24
  port :err_index_lat_din => [:err_index_lat, :din]
  port :l1clk => [:err_index_lat, :l1clk]
  port :err_index_lat_scanin => [:err_index_lat, :scan_in]
  port :siclk => [:err_index_lat, :siclk]
  port :soclk => [:err_index_lat, :soclk]
  port [:err_index_lat, :dout] => :err_index_lat_dout
  port [:err_index_lat, :scan_out] => :err_index_lat_scanout

  instance :tsbmiss_lat, MmuHtcCtlMsffCtlMacroWidth24
  port :tsbmiss_lat_din => [:tsbmiss_lat, :din]
  port :l1clk => [:tsbmiss_lat, :l1clk]
  port :tsbmiss_lat_scanin => [:tsbmiss_lat, :scan_in]
  port :siclk => [:tsbmiss_lat, :siclk]
  port :soclk => [:tsbmiss_lat, :soclk]
  port [:tsbmiss_lat, :dout] => :tsbmiss_lat_dout
  port [:tsbmiss_lat, :scan_out] => :tsbmiss_lat_scanout

  instance :spares, MmuHtcCtlSpareCtlMacroNum7
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    htc_hwtw_mode_0 <= cat(
      asi_hwtw_config_7[0], asi_hwtw_config_6[0], asi_hwtw_config_5[0], asi_hwtw_config_4[0],
      asi_hwtw_config_3[0], asi_hwtw_config_2[0], asi_hwtw_config_1[0], asi_hwtw_config_0[0]
    )
    htc_hwtw_mode_1 <= cat(
      asi_hwtw_config_7[1], asi_hwtw_config_6[1], asi_hwtw_config_5[1], asi_hwtw_config_4[1],
      asi_hwtw_config_3[1], asi_hwtw_config_2[1], asi_hwtw_config_1[1], asi_hwtw_config_0[1]
    )
    htc_hwtw_burst <= htc_hwtw_mode_0
    htc_hwtw_pred <= ((~htc_hwtw_mode_0) & htc_hwtw_mode_1)
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    pid0_in <= ((asi_wr_partition_id[0].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[0]).replicate(3) & pid0))
    pid1_in <= ((asi_wr_partition_id[1].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[1]).replicate(3) & pid1))
    pid2_in <= ((asi_wr_partition_id[2].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[2]).replicate(3) & pid2))
    pid3_in <= ((asi_wr_partition_id[3].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[3]).replicate(3) & pid3))
    pid4_in <= ((asi_wr_partition_id[4].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[4]).replicate(3) & pid4))
    pid5_in <= ((asi_wr_partition_id[5].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[5]).replicate(3) & pid5))
    pid6_in <= ((asi_wr_partition_id[6].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[6]).replicate(3) & pid6))
    pid7_in <= ((asi_wr_partition_id[7].replicate(3) & asi_wr_data) | ((~asi_wr_partition_id[7]).replicate(3) & pid7))
    htc_tlb_miss_m <= (tlu_iht_request | tlu_dht_request)
    _htc_pid0_m0_1 = (((htc_tlb_miss_m0[0].replicate(3) & pid0) | (htc_tlb_miss_m0[1].replicate(3) & pid1)) | (htc_tlb_miss_m0[2].replicate(3) & pid2))
    htc_pid0_m0 <= (_htc_pid0_m0_1 | (htc_tlb_miss_m0[3].replicate(3) & pid3))
    _htc_pid1_m0_2 = (((htc_tlb_miss_m0[4].replicate(3) & pid4) | (htc_tlb_miss_m0[5].replicate(3) & pid5)) | (htc_tlb_miss_m0[6].replicate(3) & pid6))
    htc_pid1_m0 <= (_htc_pid1_m0_2 | (htc_tlb_miss_m0[7].replicate(3) & pid7))
    tg0_valid <= reduce_or(tsm_rqv[3..0])
    tg1_valid <= reduce_or(tsm_rqv[7..4])
    sel_tg1 <= ((favor_tg1 & tg1_valid) | (~tg0_valid))
    tsm_thrsel_m0 <= mux(sel_tg1, cat(cat(tsm_sel_7_7, tsm_sel_6_6, tsm_sel_5_5, tsm_sel_4_4), lit(0, width: 4)), cat(lit(0, width: 4), cat(tsm_sel_3_3, tsm_sel_2_2, tsm_sel_1_1, tsm_sel_0_0)))
    tsm_thrsel_v <= (reduce_or(tsm_rqv) & (~reduce_or(trs_rqv)))
    trs_thrsel_v <= reduce_or(trs_rqv)
    tsm_valid_m0 <= (tsm_thrsel_m0 & tsm_thrsel_v.replicate(8))
    trs_valid_hw2 <= (trs_thrsel_hw2 & trs_thrsel_v.replicate(8))
    tsm_tg0_selected <= reduce_or(tsm_valid_m0[3..0])
    tsm_tg1_selected <= reduce_or(tsm_valid_m0[7..4])
    favor_tg1_in <= ((favor_tg1 & (~tsm_tg1_selected)) | tsm_tg0_selected)
    tsm_ptr0_in <= mux(tsm_tg0_selected, cat(tsm_valid_m0[2..0], tsm_valid_m0[3]), tsm_ptr0)
    tsm_ptr1_in <= mux(tsm_tg1_selected, cat(tsm_valid_m0[6..4], tsm_valid_m0[7]), tsm_ptr1)
    tsm_ptr0_in_0_ <= (~tsm_ptr0_in[0])
    tsm_ptr1_in_4_ <= (~tsm_ptr1_in[0])
    zero_ctx <= reduce_or((tsm_thrsel_m0 & htd_zeroctx_m0))
    incr_cindex_bit0 <= (~htc_cindex_bit0)
    incr_cindex_bit1 <= (htc_cindex_bit1 ^ htc_cindex_bit0)
    next_cindex_bit0 <= (((htc_thr_valid_m1 & incr_cindex_bit0) | (htc_tlb_miss_m0 & lit(0, width: 8))) | (((~htc_thr_valid_m1) & (~htc_tlb_miss_m0)) & htc_cindex_bit0))
    next_cindex_bit1 <= (((htc_thr_valid_m1 & incr_cindex_bit1) | (htc_tlb_miss_m0 & lit(0, width: 8))) | (((~htc_thr_valid_m1) & (~htc_tlb_miss_m0)) & htc_cindex_bit1))
    incr_rrindex_bit0 <= (~htc_rrindex_bit0)
    incr_rrindex_bit1 <= (htc_rrindex_bit1 ^ htc_rrindex_bit0)
    next_rrindex_bit0 <= (((htc_thr_valid_hw3 & incr_rrindex_bit0) | (trs_null_st & lit(0, width: 8))) | (((~htc_thr_valid_hw3) & (~trs_null_st)) & htc_rrindex_bit0))
    next_rrindex_bit1 <= (((htc_thr_valid_hw3 & incr_rrindex_bit1) | (trs_null_st & lit(0, width: 8))) | (((~htc_thr_valid_hw3) & (~trs_null_st)) & htc_rrindex_bit1))
    _conf_index_3 = ((cat(next_cindex_bit1[0], next_cindex_bit0[0]) & tsm_thrsel_m0[0].replicate(2)) | (cat(next_cindex_bit1[1], next_cindex_bit0[1]) & tsm_thrsel_m0[1].replicate(2)))
    _conf_index_4 = (_conf_index_3 | (cat(next_cindex_bit1[2], next_cindex_bit0[2]) & tsm_thrsel_m0[2].replicate(2)))
    _conf_index_5 = (_conf_index_4 | (cat(next_cindex_bit1[3], next_cindex_bit0[3]) & tsm_thrsel_m0[3].replicate(2)))
    _conf_index_6 = (_conf_index_5 | (cat(next_cindex_bit1[4], next_cindex_bit0[4]) & tsm_thrsel_m0[4].replicate(2)))
    _conf_index_7 = (_conf_index_6 | (cat(next_cindex_bit1[5], next_cindex_bit0[5]) & tsm_thrsel_m0[5].replicate(2)))
    _conf_index_8 = (_conf_index_7 | (cat(next_cindex_bit1[6], next_cindex_bit0[6]) & tsm_thrsel_m0[6].replicate(2)))
    conf_index <= (_conf_index_8 | (cat(next_cindex_bit1[7], next_cindex_bit0[7]) & tsm_thrsel_m0[7].replicate(2)))
    htc_thr_valid_m0 <= ((tsm_valid_m0 & (~htc_tsb_done_hw2)) & (~cfg_done_m1))
    conf_rd_en <= reduce_or(htc_thr_valid_m0)
    conf_mra_rd_en <= cat(conf_rd_thr_id_2_2, (~conf_rd_thr_id_2_2))
    htc_mra_addr_in <= ((conf_addr_in & conf_rd_en.replicate(5)) | (rr_addr_in & rr_rd_en.replicate(5)))
    htc_mra_rd_en <= ((conf_mra_rd_en & conf_rd_en.replicate(2)) | (rr_mra_rd_en & rr_rd_en.replicate(2)))
    thr_valid_miss_lo_m0 <= ((htc_thr_valid_m0[3..0] == htc_tlb_miss_m0[3..0]) & reduce_or(htc_thr_valid_m0[3..0]))
    thr_valid_miss_hi_m0 <= ((htc_thr_valid_m0[7..4] == htc_tlb_miss_m0[7..4]) & reduce_or(htc_thr_valid_m0[7..4]))
    tsbrd_valid_m0 <= asi_tsb_ptr_req_valid
    tsbrd_z_m0 <= (((asd0_zero_context & (~asi_tsb_ptr_req[2])) & tsbrd_valid_m0) | ((asd1_zero_context & asi_tsb_ptr_req[2]) & tsbrd_valid_m0))
    tsbrd_nz_m0 <= ((((~asd0_zero_context) & (~asi_tsb_ptr_req[2])) & tsbrd_valid_m0) | (((~asd1_zero_context) & asi_tsb_ptr_req[2]) & tsbrd_valid_m0))
    asi_tsb_ptr_number_unused <= asi_tsb_ptr_number[1]
    _pred0_bit_m1_9 = ((((~htd_pred0_idx_m1[2]) & (~htd_pred0_idx_m1[1])) & (~htd_pred0_idx_m1[0])).replicate(2) & htd_pred0_m1[1..0])
    _pred0_bit_m1_10 = ((((~htd_pred0_idx_m1[2]) & (~htd_pred0_idx_m1[1])) & htd_pred0_idx_m1[0]).replicate(2) & htd_pred0_m1[3..2])
    _pred0_bit_m1_11 = ((((~htd_pred0_idx_m1[2]) & htd_pred0_idx_m1[1]) & (~htd_pred0_idx_m1[0])).replicate(2) & htd_pred0_m1[5..4])
    _pred0_bit_m1_12 = ((((~htd_pred0_idx_m1[2]) & htd_pred0_idx_m1[1]) & htd_pred0_idx_m1[0]).replicate(2) & htd_pred0_m1[7..6])
    _pred0_bit_m1_13 = (((htd_pred0_idx_m1[2] & (~htd_pred0_idx_m1[1])) & (~htd_pred0_idx_m1[0])).replicate(2) & htd_pred0_m1[9..8])
    _pred0_bit_m1_14 = ((((_pred0_bit_m1_9 | _pred0_bit_m1_10) | _pred0_bit_m1_11) | _pred0_bit_m1_12) | _pred0_bit_m1_13)
    _pred0_bit_m1_15 = (((htd_pred0_idx_m1[2] & (~htd_pred0_idx_m1[1])) & htd_pred0_idx_m1[0]).replicate(2) & htd_pred0_m1[11..10])
    _pred0_bit_m1_16 = (((htd_pred0_idx_m1[2] & htd_pred0_idx_m1[1]) & (~htd_pred0_idx_m1[0])).replicate(2) & htd_pred0_m1[13..12])
    _pred0_bit_m1_17 = (((htd_pred0_idx_m1[2] & htd_pred0_idx_m1[1]) & htd_pred0_idx_m1[0]).replicate(2) & htd_pred0_m1[15..14])
    pred0_bit_m1 <= (((_pred0_bit_m1_14 | _pred0_bit_m1_15) | _pred0_bit_m1_16) | _pred0_bit_m1_17)
    _pred1_bit_m1_18 = ((((~htd_pred1_idx_m1[2]) & (~htd_pred1_idx_m1[1])) & (~htd_pred1_idx_m1[0])).replicate(2) & htd_pred1_m1[1..0])
    _pred1_bit_m1_19 = ((((~htd_pred1_idx_m1[2]) & (~htd_pred1_idx_m1[1])) & htd_pred1_idx_m1[0]).replicate(2) & htd_pred1_m1[3..2])
    _pred1_bit_m1_20 = ((((~htd_pred1_idx_m1[2]) & htd_pred1_idx_m1[1]) & (~htd_pred1_idx_m1[0])).replicate(2) & htd_pred1_m1[5..4])
    _pred1_bit_m1_21 = ((((~htd_pred1_idx_m1[2]) & htd_pred1_idx_m1[1]) & htd_pred1_idx_m1[0]).replicate(2) & htd_pred1_m1[7..6])
    _pred1_bit_m1_22 = (((htd_pred1_idx_m1[2] & (~htd_pred1_idx_m1[1])) & (~htd_pred1_idx_m1[0])).replicate(2) & htd_pred1_m1[9..8])
    _pred1_bit_m1_23 = ((((_pred1_bit_m1_18 | _pred1_bit_m1_19) | _pred1_bit_m1_20) | _pred1_bit_m1_21) | _pred1_bit_m1_22)
    _pred1_bit_m1_24 = (((htd_pred1_idx_m1[2] & (~htd_pred1_idx_m1[1])) & htd_pred1_idx_m1[0]).replicate(2) & htd_pred1_m1[11..10])
    _pred1_bit_m1_25 = (((htd_pred1_idx_m1[2] & htd_pred1_idx_m1[1]) & (~htd_pred1_idx_m1[0])).replicate(2) & htd_pred1_m1[13..12])
    _pred1_bit_m1_26 = (((htd_pred1_idx_m1[2] & htd_pred1_idx_m1[1]) & htd_pred1_idx_m1[0]).replicate(2) & htd_pred1_m1[15..14])
    pred1_bit_m1 <= (((_pred1_bit_m1_23 | _pred1_bit_m1_24) | _pred1_bit_m1_25) | _pred1_bit_m1_26)
    pred_idx0_in <= ((htc_tlb_miss_m1[0].replicate(6) & htd_pred0_idx_m1) | ((~htc_tlb_miss_m1[0]).replicate(6) & pred_idx0))
    pred_idx1_in <= ((htc_tlb_miss_m1[1].replicate(6) & htd_pred0_idx_m1) | ((~htc_tlb_miss_m1[1]).replicate(6) & pred_idx1))
    pred_idx2_in <= ((htc_tlb_miss_m1[2].replicate(6) & htd_pred0_idx_m1) | ((~htc_tlb_miss_m1[2]).replicate(6) & pred_idx2))
    pred_idx3_in <= ((htc_tlb_miss_m1[3].replicate(6) & htd_pred0_idx_m1) | ((~htc_tlb_miss_m1[3]).replicate(6) & pred_idx3))
    pred_idx4_in <= ((htc_tlb_miss_m1[4].replicate(6) & htd_pred1_idx_m1) | ((~htc_tlb_miss_m1[4]).replicate(6) & pred_idx4))
    pred_idx5_in <= ((htc_tlb_miss_m1[5].replicate(6) & htd_pred1_idx_m1) | ((~htc_tlb_miss_m1[5]).replicate(6) & pred_idx5))
    pred_idx6_in <= ((htc_tlb_miss_m1[6].replicate(6) & htd_pred1_idx_m1) | ((~htc_tlb_miss_m1[6]).replicate(6) & pred_idx6))
    pred_idx7_in <= ((htc_tlb_miss_m1[7].replicate(6) & htd_pred1_idx_m1) | ((~htc_tlb_miss_m1[7]).replicate(6) & pred_idx7))
    pred_bit0_in <= ((htc_tlb_miss_m1[0].replicate(2) & pred0_bit_m1) | ((~htc_tlb_miss_m1[0]).replicate(2) & pred_bit0))
    pred_bit1_in <= ((htc_tlb_miss_m1[1].replicate(2) & pred0_bit_m1) | ((~htc_tlb_miss_m1[1]).replicate(2) & pred_bit1))
    pred_bit2_in <= ((htc_tlb_miss_m1[2].replicate(2) & pred0_bit_m1) | ((~htc_tlb_miss_m1[2]).replicate(2) & pred_bit2))
    pred_bit3_in <= ((htc_tlb_miss_m1[3].replicate(2) & pred0_bit_m1) | ((~htc_tlb_miss_m1[3]).replicate(2) & pred_bit3))
    pred_bit4_in <= ((htc_tlb_miss_m1[4].replicate(2) & pred1_bit_m1) | ((~htc_tlb_miss_m1[4]).replicate(2) & pred_bit4))
    pred_bit5_in <= ((htc_tlb_miss_m1[5].replicate(2) & pred1_bit_m1) | ((~htc_tlb_miss_m1[5]).replicate(2) & pred_bit5))
    pred_bit6_in <= ((htc_tlb_miss_m1[6].replicate(2) & pred1_bit_m1) | ((~htc_tlb_miss_m1[6]).replicate(2) & pred_bit6))
    pred_bit7_in <= ((htc_tlb_miss_m1[7].replicate(2) & pred1_bit_m1) | ((~htc_tlb_miss_m1[7]).replicate(2) & pred_bit7))
    htc_thr_valid_m1 <= ((asi_mra_req_grant & room_avail_m1).replicate(8) & thr_prevalid_m1)
    cfg_done_m1 <= ((conf_index_m1[1] & conf_index_m1[0]).replicate(8) & htc_thr_valid_m1)
    cfg_read_tg0_m1 <= reduce_or(htc_thr_valid_m1[3..0])
    cfg_read_tg1_m1 <= reduce_or(htc_thr_valid_m1[7..4])
    htc_valid_m1 <= reduce_or(htc_thr_valid_m1)
    thr_valid_m2_in <= (htc_thr_valid_m1 & (~htc_tsb_done_hw2))
    tsbrd_valid_m1 <= (tsbrd_z_m1 | tsbrd_nz_m1)
    tsbrd_tg0_m1 <= ((~reduce_or(htc_tsbrd_valid_m1[7..4])) & tsbrd_valid_m1)
    tsbrd_tg1_m1 <= (reduce_or(htc_tsbrd_valid_m1[7..4]) & tsbrd_valid_m1)
    htc_va_rd_m2_in <= (htc_thr_valid_m1 | htc_tsbrd_valid_m1)
    htc_m1_clken <= (reduce_or(htc_va_rd_m2_in) | (~htc_mmu_pmen))
    pred_en <= reduce_or((htc_hwtw_pred & htc_thr_valid_m1))
    _pred_bit_m1_27 = (((thr_valid_miss_lo_m1 & pred0_bit_m1[1]) | (thr_valid_miss_hi_m1 & pred1_bit_m1[1])) | ((thr_prevalid_m1[0] & (~thr_valid_miss_lo_m1)) & pred_bit0[1]))
    _pred_bit_m1_28 = ((_pred_bit_m1_27 | ((thr_prevalid_m1[1] & (~thr_valid_miss_lo_m1)) & pred_bit1[1])) | ((thr_prevalid_m1[2] & (~thr_valid_miss_lo_m1)) & pred_bit2[1]))
    _pred_bit_m1_29 = ((_pred_bit_m1_28 | ((thr_prevalid_m1[3] & (~thr_valid_miss_lo_m1)) & pred_bit3[1])) | ((thr_prevalid_m1[4] & (~thr_valid_miss_hi_m1)) & pred_bit4[1]))
    _pred_bit_m1_30 = ((_pred_bit_m1_29 | ((thr_prevalid_m1[5] & (~thr_valid_miss_hi_m1)) & pred_bit5[1])) | ((thr_prevalid_m1[6] & (~thr_valid_miss_hi_m1)) & pred_bit6[1]))
    pred_bit_m1 <= (_pred_bit_m1_30 | ((thr_prevalid_m1[7] & (~thr_valid_miss_hi_m1)) & pred_bit7[1]))
    _conf_sel_mra_lo_31 = ((((~pred_en) & conf_index_m1[0]) | (conf_index_m1[1] & conf_index_m1[0])) | (((pred_en & (~pred_bit_m1)) & (~conf_index_m1[1])) & conf_index_m1[0]))
    conf_sel_mra_lo <= ((_conf_sel_mra_lo_31 | (((pred_en & pred_bit_m1) & (~conf_index_m1[1])) & (~conf_index_m1[0]))) & htc_valid_m1)
    _conf_sel_mra_up_32 = ((((~pred_en) & (~conf_index_m1[0])) | (conf_index_m1[1] & (~conf_index_m1[0]))) | (((pred_en & (~pred_bit_m1)) & (~conf_index_m1[1])) & (~conf_index_m1[0])))
    conf_sel_mra_up <= ((_conf_sel_mra_up_32 | (((pred_en & pred_bit_m1) & (~conf_index_m1[1])) & conf_index_m1[0])) & htc_valid_m1)
    tsbrd_sel_mra_lo <= (tsbrd_tsbptr_m1 & tsbrd_valid_m1)
    tsbrd_sel_mra_up <= ((~tsbrd_tsbptr_m1) & tsbrd_valid_m1)
    htc_sel_mra_lo <= (conf_sel_mra_lo | tsbrd_sel_mra_lo)
    htc_sel_mra_up <= (conf_sel_mra_up | tsbrd_sel_mra_up)
    conf_index_m2_in <= (htc_valid_m1.replicate(2) & conf_index_m1)
    hwtw_en_tg0 <= ((htc_sel_mra_lo & asi_tsb_hwtw_enable_0[1]) | (htc_sel_mra_up & asi_tsb_hwtw_enable_0[0]))
    hwtw_en_tg1 <= ((htc_sel_mra_lo & asi_tsb_hwtw_enable_1[1]) | (htc_sel_mra_up & asi_tsb_hwtw_enable_1[0]))
    hwtw_en_m2_in <= ((htc_mra_sel_0_0 & hwtw_en_tg0) | (htc_mra_sel_1_1 & hwtw_en_tg1))
    htc_mra_sel_0 <= htc_mra_sel_0_0
    htc_zero_ctx_m2 <= zero_ctx_m2
    vld_tsbptr_rdy_m2 <= reduce_or(htc_vld_tsbptr_m2)
    htc_cfg_ecc_err_en_m2 <= ((htc_thr_valid_m2 & (~htc_tsb_done_hw2)) & (~tsm_tsb_miss_hw2))
    cfg_ecc_err_index_m2 <= conf_addr_m2
    mel0_parity_err_m3 <= mel0_parity_err
    mel1_parity_err_m3 <= mel1_parity_err
    mra0_ecc_err_lat <= (mel0_parity_err_m3 & hwtwmu_en)
    mra1_ecc_err_lat <= (mel1_parity_err_m3 & hwtwmu_en)
    mra0_err_type_lat <= cat((mel0_parity_err_m3 & hwtwmu_en), lit(0, width: 1))
    mra1_err_type_lat <= cat((mel1_parity_err_m3 & hwtwmu_en), lit(0, width: 1))
    _cfg_ecc_err_m3_33 = (((cfg_read_tg0_m3 & mra0_ecc_err_lat) | (cfg_read_tg1_m3 & mra1_ecc_err_lat)).replicate(8) & htc_cfg_ecc_err_en_m3)
    cfg_ecc_err_m3 <= ((_cfg_ecc_err_m3_33 & (~htc_tsb_done_hw2)) & (~tsm_tsb_miss_hw2))
    cfg_ecc_err_type <= ((cfg_read_tg0_m3.replicate(2) & mra0_err_type_lat) | (cfg_read_tg1_m3.replicate(2) & mra1_err_type_lat))
    req_m2 <= vld_tsbptr_rdy_m2
    htc_l15_cpkt_15_13 <= vld_tsbptr_thr_id_m2
    htc_l15_cpkt_9_8 <= htc_conf_index_m2
    _next_gkt_count_34 = ((((~gkt_grant) & (~mmu_l15_valid_int)).replicate(2) & gkt_count) | ((gkt_grant & mmu_l15_valid_int).replicate(2) & gkt_count))
    _next_gkt_count_35 = (_next_gkt_count_34 | (((~gkt_grant) & mmu_l15_valid_int).replicate(2) & (gkt_count + lit(1, width: 2)).resize(2)))
    next_gkt_count <= (_next_gkt_count_35 | ((gkt_grant & (~mmu_l15_valid_int)).replicate(2) & (gkt_count - lit(1, width: 2))))
    gkt_full <= next_gkt_count[1]
    v0_in <= ((((gkt_full & req_m2) | (((v0 & (~v1)) & gkt_grant) & req_m2)) | (v0 & (~gkt_grant))) | (v1 & gkt_grant))
    v1_in <= ((((v0 & req_m2) & (~gkt_grant)) | (v1 & req_m2)) | (v1 & (~gkt_grant)))
    q0_val <= v0
    q1_val <= v1
    htc_wr_q1new <= req_m2
    htc_wr_q0new <= (((~v0) & req_m2) | (((v0 & (~v1)) & gkt_grant) & req_m2))
    htc_wr_q0new_nogrant <= ((~v0) & req_m2)
    htc_wr_q0new_grant <= (((~v0) & req_m2) | ((v0 & (~v1)) & req_m2))
    htc_shift_q1 <= (v1 & gkt_grant)
    htc_shift_q1_grant <= v1
    q1_cpkt_in <= ((htc_wr_q1new.replicate(5) & cat(htc_l15_cpkt_15_13, htc_l15_cpkt_9_8)) | ((~htc_wr_q1new).replicate(5) & q1_cpkt))
    _q0_cpkt_in_36 = ((htc_wr_q0new.replicate(5) & cat(htc_l15_cpkt_15_13, htc_l15_cpkt_9_8)) | (htc_shift_q1.replicate(5) & q1_cpkt))
    q0_cpkt_in <= (_q0_cpkt_in_36 | (((~htc_wr_q0new) & (~htc_shift_q1)).replicate(5) & q0_cpkt))
    htc_l15_valid <= ((req_m2 | q0_val) & (~gkt_full))
    htc_l15_en <= (req_m2 | q0_val)
    htc_wr_m3new <= ((~q0_val) & req_m2)
    htc_wr_m3q0 <= q0_val
    _mmu_l15_cpkt_in_9_8_in_37 = ((htc_wr_m3new.replicate(5) & cat(htc_l15_cpkt_15_13, htc_l15_cpkt_9_8)) | (htc_wr_m3q0.replicate(5) & q0_cpkt))
    mmu_l15_cpkt_in_9_8_in <= _mmu_l15_cpkt_in_9_8_in_37[1..0]
    mmu_l15_cpkt_in_15_13_in <= _mmu_l15_cpkt_in_9_8_in_37[4..2]
    gkt_grant <= l15_mmu_grant
    room_avail_m1 <= (((~gkt_count[1]) | ((~q0_val) & ((~mmu_l15_valid_int) | (~req_m2)))) | (((~q1_val) & (~mmu_l15_valid_int)) & (~req_m2)))
    load_ret_hw0 <= (l15_mmu_valid & (l15_mmu_cpkt[17..14] == lit(5, width: 4)))
    ret_tid_hw0 <= cat(
      ((l15_mmu_cpkt[8] & l15_mmu_cpkt[7]) & l15_mmu_cpkt[6]),
      ((l15_mmu_cpkt[8] & l15_mmu_cpkt[7]) & (~l15_mmu_cpkt[6])),
      ((l15_mmu_cpkt[8] & (~l15_mmu_cpkt[7])) & l15_mmu_cpkt[6]),
      ((l15_mmu_cpkt[8] & (~l15_mmu_cpkt[7])) & (~l15_mmu_cpkt[6])),
      (((~l15_mmu_cpkt[8]) & l15_mmu_cpkt[7]) & l15_mmu_cpkt[6]),
      (((~l15_mmu_cpkt[8]) & l15_mmu_cpkt[7]) & (~l15_mmu_cpkt[6])),
      (((~l15_mmu_cpkt[8]) & (~l15_mmu_cpkt[7])) & l15_mmu_cpkt[6]),
      (((~l15_mmu_cpkt[8]) & (~l15_mmu_cpkt[7])) & (~l15_mmu_cpkt[6]))
    )
    l2_err_hw0 <= (l15_mmu_cpkt[11] & hwtwl2_en)
    l2_ecc_err_type_hw0 <= cat(l15_mmu_cpkt[11], l15_mmu_cpkt[10])
    ret_tsbid_hw0 <= l15_mmu_cpkt[4..3]
    l2miss_hw0 <= l15_mmu_cpkt[13]
    l2_cerr_hw0 <= (((~l15_mmu_cpkt[11]) & l15_mmu_cpkt[10]) & hwtwl2_en)
    htd_ptr_hit_hw1 <= ((htd_ptr_hit2_hw1 & htd_ptr_hit1_hw1) & htd_ptr_hit0_hw1)
    ctx_hit <= (((~htd_zeroctx_hw1) & (htd_usectx0_hw1 | htd_usectx1_hw1)) | htd_ctx_hit_hw1)
    ep_hit <= (htd_dmiss_hw1 | htd_tte_ep_hw1)
    raw_tsb_hit_hw1 <= ((ctx_hit & htd_ptr_hit_hw1) & ep_hit)
    raw_ep_miss_hw1 <= ((ctx_hit & htd_ptr_hit_hw1) & (~ep_hit))
    htc_data_rcvd_hw1 <= (ret_tid_hw1 & load_ret_hw1.replicate(8))
    htc_tsb_hit_hw1 <= (htc_data_rcvd_hw1 & (raw_tsb_hit_hw1 & (~l2_err_hw1)).replicate(8))
    htc_ep_miss_hw1 <= (htc_data_rcvd_hw1 & (raw_ep_miss_hw1 & (~l2_err_hw1)).replicate(8))
    l2_ecc_err_hw1 <= (htc_data_rcvd_hw1 & l2_err_hw1.replicate(8))
    tsb_done_hw1 <= (htc_data_rcvd_hw1 & ((raw_tsb_hit_hw1 | raw_ep_miss_hw1) | l2_err_hw1).replicate(8))
    d_l2_cerr <= ((htc_data_rcvd_hw1 & l2_cerr_hw1.replicate(8)) & htd_dmiss_lat)
    i_l2_cerr <= ((htc_data_rcvd_hw1 & l2_cerr_hw1.replicate(8)) & (~htd_dmiss_lat))
    mmu_pmu_l2ret <= load_ret_hw1
    mmu_pmu_l2miss <= l2miss_hw1
    mmu_pmu_dtlb <= htd_dmiss_hw1
    mmu_pmu_tid <= mmutid_hw1
    htc_tsb_done_hw2 <= (tsb_done_nocfg_hw2 | cfg_ecc_err_m4)
    _rr_index_38 = ((cat(next_rrindex_bit1[0], next_rrindex_bit0[0]) & trs_thrsel_hw2_0_0.replicate(2)) | (cat(next_rrindex_bit1[1], next_rrindex_bit0[1]) & trs_thrsel_hw2_1_1.replicate(2)))
    _rr_index_39 = (_rr_index_38 | (cat(next_rrindex_bit1[2], next_rrindex_bit0[2]) & trs_thrsel_hw2_2_2.replicate(2)))
    _rr_index_40 = (_rr_index_39 | (cat(next_rrindex_bit1[3], next_rrindex_bit0[3]) & trs_thrsel_hw2_3_3.replicate(2)))
    _rr_index_41 = (_rr_index_40 | (cat(next_rrindex_bit1[4], next_rrindex_bit0[4]) & trs_thrsel_hw2_4_4.replicate(2)))
    _rr_index_42 = (_rr_index_41 | (cat(next_rrindex_bit1[5], next_rrindex_bit0[5]) & trs_thrsel_hw2_5_5.replicate(2)))
    _rr_index_43 = (_rr_index_42 | (cat(next_rrindex_bit1[6], next_rrindex_bit0[6]) & trs_thrsel_hw2_6_6.replicate(2)))
    rr_index <= (_rr_index_43 | (cat(next_rrindex_bit1[7], next_rrindex_bit0[7]) & trs_thrsel_hw2_7_7.replicate(2)))
    thr_valid_hw2 <= (trs_valid_hw2 & (~rr_done_hw3))
    rr_rd_en <= reduce_or(thr_valid_hw2)
    rr_addr_in <= cat(cat(rr_rd_thr_id_1_1, rr_rd_thr_id_0_0), lit(1, width: 1), rr_index)
    rr_mra_rd_en <= cat(rr_rd_thr_id_2_2, (~rr_rd_thr_id_2_2))
    _upd_pred_idx_44 = (((htc_tsb_hit_hw2[0].replicate(6) & pred_idx0) | (htc_tsb_hit_hw2[1].replicate(6) & pred_idx1)) | (htc_tsb_hit_hw2[2].replicate(6) & pred_idx2))
    _upd_pred_idx_45 = ((_upd_pred_idx_44 | (htc_tsb_hit_hw2[3].replicate(6) & pred_idx3)) | (htc_tsb_hit_hw2[4].replicate(6) & pred_idx4))
    _upd_pred_idx_46 = ((_upd_pred_idx_45 | (htc_tsb_hit_hw2[5].replicate(6) & pred_idx5)) | (htc_tsb_hit_hw2[6].replicate(6) & pred_idx6))
    upd_pred_idx <= (_upd_pred_idx_46 | (htc_tsb_hit_hw2[7].replicate(6) & pred_idx7))
    htc_upd_pred_idx_hw2 <= upd_pred_idx[5..3]
    _upd_pred_bit_47 = (((htc_tsb_hit_hw2[0].replicate(2) & pred_bit0) | (htc_tsb_hit_hw2[1].replicate(2) & pred_bit1)) | (htc_tsb_hit_hw2[2].replicate(2) & pred_bit2))
    _upd_pred_bit_48 = ((_upd_pred_bit_47 | (htc_tsb_hit_hw2[3].replicate(2) & pred_bit3)) | (htc_tsb_hit_hw2[4].replicate(2) & pred_bit4))
    _upd_pred_bit_49 = ((_upd_pred_bit_48 | (htc_tsb_hit_hw2[5].replicate(2) & pred_bit5)) | (htc_tsb_hit_hw2[6].replicate(2) & pred_bit6))
    upd_pred_bit <= (_upd_pred_bit_49 | (htc_tsb_hit_hw2[7].replicate(2) & pred_bit7))
    _ret_tsbnum_hw2_50 = (((upd_pred_bit[1] & (~ret_tsbid_hw2[1])) & (~ret_tsbid_hw2[0])).replicate(2) & lit(1, width: 2))
    ret_tsbnum_hw2 <= (((((~upd_pred_bit[1]) | ret_tsbid_hw2[1]).replicate(2) & ret_tsbid_hw2) | _ret_tsbnum_hw2_50) | (((upd_pred_bit[1] & (~ret_tsbid_hw2[1])) & ret_tsbid_hw2[0]).replicate(2) & lit(0, width: 2)))
    inc_pred <= ((ret_tsbnum_hw2 == lit(1, width: 2)) & (upd_pred_bit != lit(3, width: 2)))
    dec_pred <= ((ret_tsbnum_hw2 == lit(0, width: 2)) & (upd_pred_bit != lit(0, width: 2)))
    _htc_new_pred_bit_51 = ((inc_pred.replicate(2) & (upd_pred_bit + lit(1, width: 2)).resize(2)) | (dec_pred.replicate(2) & (upd_pred_bit - lit(1, width: 2))))
    htc_new_pred_bit <= (_htc_new_pred_bit_51 | (((~inc_pred) & (~dec_pred)).replicate(2) & upd_pred_bit))
    htc_upd_grp_x <= (~htc_upd_grp)
    pred_upd_en <= reduce_or((htc_tsb_hit_hw2 & htc_hwtw_pred))
    htc_wrpred0_hw2 <= (((~upd_pred_idx[5]) & (~upd_pred_idx[4])) & pred_upd_en)
    htc_wrpred1_hw2 <= (((~upd_pred_idx[5]) & upd_pred_idx[4]) & pred_upd_en)
    htc_wrpred2_hw2 <= ((upd_pred_idx[5] & (~upd_pred_idx[4])) & pred_upd_en)
    htc_wrpred3_hw2 <= ((upd_pred_idx[5] & upd_pred_idx[4]) & pred_upd_en)
    htc_thr_valid_hw3 <= (asi_mra_req_grant.replicate(8) & htc_thr_prevalid_hw3)
    rr_done_hw3 <= ((rr_index_hw3[1] & rr_index_hw3[0]).replicate(8) & htc_thr_valid_hw3)
    rr_read_tg0_hw3 <= reduce_or(htc_thr_valid_hw3[3..0])
    rr_read_tg1_hw3 <= reduce_or(htc_thr_valid_hw3[7..4])
    htc_hw3_clken <= (reduce_or(htc_thr_valid_hw3) | (~htc_mmu_pmen))
    ra2pahit_raw <= (((htd_ra2pa_lower_hit_hw4 & htd_ra2pa_upper_hit_hw4) & htd_razero_hw4) & htd_range_en_hw4)
    htc_thr_ra_valid_hw4 <= (htc_thr_valid_hw4 & htd_ranotpa)
    ra2pahit_thr_hw4 <= ((((htc_thr_valid_hw4 & htd_ranotpa) & ra2pahit_raw.replicate(8)) & (~rr_ecc_err_hw5)) & (~disable_ra2pahit_st))
    htc_ranotpax_hw4 <= ((((~htd_ranotpa) & htc_thr_valid_hw4) & (~disable_ra2pahit_st)) & (~rr_ecc_err_hw5))
    disable_ra2pahit_st_in <= ((((ra2pahit_thr_hw4 | htc_ranotpax_hw4) | disable_ra2pahit_st) | rr_ecc_err_hw5) & (~trs_null_st))
    htc_ranotpa_hw4 <= reduce_or((htd_ranotpa & htc_thr_valid_hw4))
    htc_zeroctx_hw4 <= reduce_or((htd_zeroctx & htc_thr_valid_hw4))
    htc_usectx0_hw4 <= reduce_or((htd_usectx0 & htc_thr_valid_hw4))
    htc_usectx1_hw4 <= reduce_or((htd_usectx1 & htc_thr_valid_hw4))
    htc_sec_ctx_hw4 <= reduce_or((htd_sec_ctx & htc_thr_valid_hw4))
    htc_new_use_ctx0_hw4 <= ((~htc_zeroctx_hw4) & htc_usectx0_hw4)
    htc_new_use_ctx1_hw4 <= (((~htc_zeroctx_hw4) & (~htc_usectx0_hw4)) & htc_usectx1_hw4)
    rr_ecc_err_index_hw4 <= rr_addr_hw4
    htc_hw4_clken <= (reduce_or(htc_thr_valid_hw4) | (~htc_mmu_pmen))
    tlb_clken_hw4 <= (ra2pahit_thr_hw4 | htc_ranotpax_hw4)
    htc_dtlb_clken_hw4 <= ((tlb_clken_hw4 & htd_dmiss_lat) | (~htc_mmu_pmen).replicate(8))
    htc_itlb_clken_hw4 <= ((tlb_clken_hw4 & (~htd_dmiss_lat)) | (~htc_mmu_pmen).replicate(8))
    rr_ecc_err_hw5 <= (((rr_read_tg0_hw5 & mra0_ecc_err_lat) | (rr_read_tg1_hw5 & mra1_ecc_err_lat)).replicate(8) & htc_thr_ra_valid_hw5)
    rr_ecc_err_type <= ((rr_read_tg0_hw5.replicate(2) & mra0_err_type_lat) | (rr_read_tg1_hw5.replicate(2) & mra1_err_type_lat))
    htc_ra2pahit_hw5 <= (ra2pahit_hw5 & (~rr_ecc_err_hw5))
    tlb_wr_en <= (htc_ra2pahit_hw5 | htc_ranotpax_hw5)
    htc_rd_tteq <= tlb_wr_en
    htc_wr_itlb_data_in <= ((~htd_dmiss_lat) & tlb_wr_en)
    htc_wr_dtlb_data_in <= (htd_dmiss_lat & tlb_wr_en)
    mmu_reload_done_din <= tlb_wr_en
    i_tte_outofrange <= (((trs_waitrr3_st & (~ra2pahit_hw5)) & (~rr_ecc_err_hw5)) & (~htd_dmiss_lat))
    d_tte_outofrange <= (((trs_waitrr3_st & (~ra2pahit_hw5)) & (~rr_ecc_err_hw5)) & htd_dmiss_lat)
    final_ecc_err_hw5 <= trs_ecc_err
    i_ecc_err <= (final_ecc_err_hw5 & (~htd_dmiss_lat))
    d_ecc_err <= (final_ecc_err_hw5 & htd_dmiss_lat)
    i_unauth_access <= trs_ep_err
    i_tsb_miss <= ((tsm_tsb_miss_hw2 & (~htd_dmiss_lat)) & (~htc_ep_miss_hw2))
    d_tsb_miss <= (tsm_tsb_miss_hw2 & htd_dmiss_lat)
    l15_mmu_cpkt_unused <= cat(l15_mmu_cpkt[2..0], l15_mmu_cpkt[5], l15_mmu_cpkt[9], l15_mmu_cpkt[12])
    pmen_reg_scanin <= scan_in
    tlb_miss_lat_scanin <= pmen_reg_scanout
    tlb_cerer_lat_scanin <= tlb_miss_lat_scanout
    favour_bit_reg_scanin <= tlb_cerer_lat_scanout
    ptr0_reg_scanin <= favour_bit_reg_scanout
    ptr1_reg_scanin <= ptr0_reg_scanout
    conf_idx_reg_scanin <= ptr1_reg_scanout
    rr_idx_reg_scanin <= conf_idx_reg_scanout
    m1_stg_lat_scanin <= rr_idx_reg_scanout
    conf_prevalid_lat_scanin <= m1_stg_lat_scanout
    tsbptr_lat_scanin <= conf_prevalid_lat_scanout
    predrow0_lat_scanin <= tsbptr_lat_scanout
    predrow1_lat_scanin <= predrow0_lat_scanout
    tlbmiss_lat_scanin <= predrow1_lat_scanout
    tlbvalidmiss_lat_scanin <= tlbmiss_lat_scanout
    pred0_lat_scanin <= tlbvalidmiss_lat_scanout
    pred1_lat_scanin <= pred0_lat_scanout
    pred2_lat_scanin <= pred1_lat_scanout
    pred3_lat_scanin <= pred2_lat_scanout
    pred4_lat_scanin <= pred3_lat_scanout
    pred5_lat_scanin <= pred4_lat_scanout
    pred6_lat_scanin <= pred5_lat_scanout
    pred7_lat_scanin <= pred6_lat_scanout
    m2_stg_lat2_scanin <= pred7_lat_scanout
    m3_stg_lat1_scanin <= m2_stg_lat2_scanout
    gkt_count_reg_scanin <= m3_stg_lat1_scanout
    qv_reg_scanin <= gkt_count_reg_scanout
    q1cpkt_reg_scanin <= qv_reg_scanout
    q0cpkt_reg_scanin <= q1cpkt_reg_scanout
    cpkt_reg_scanin <= q0cpkt_reg_scanout
    gkt_hw0_lat0_scanin <= cpkt_reg_scanout
    final_l2_cerr_lat_scanin <= gkt_hw0_lat0_scanout
    tsb_hit_lat_scanin <= final_l2_cerr_lat_scanout
    ep_miss_lat_scanin <= tsb_hit_lat_scanout
    tsb_done_lat_scanin <= ep_miss_lat_scanout
    cfg_ecc_lat_scanin <= tsb_done_lat_scanout
    tsbid_lat_scanin <= cfg_ecc_lat_scanout
    tsb0_lat_scanin <= tsbid_lat_scanout
    rr_addr_hw2_lat_scanin <= tsb0_lat_scanout
    rr_index_hw2_lat_scanin <= rr_addr_hw2_lat_scanout
    rr_prevalid_lat_scanin <= rr_index_hw2_lat_scanout
    stg_hw3_lat_scanin <= rr_prevalid_lat_scanout
    thr_valid_hw3_lat_scanin <= stg_hw3_lat_scanout
    rr_ranotpax_hw4_lat_scanin <= thr_valid_hw3_lat_scanout
    ra2pahit_st_lat_scanin <= rr_ranotpax_hw4_lat_scanout
    ra2pahit_lat_scanin <= ra2pahit_st_lat_scanout
    hw4_stg_lat1_scanin <= ra2pahit_lat_scanout
    hw4_stg_lat2_scanin <= hw4_stg_lat1_scanout
    stg_hw5_lat_scanin <= hw4_stg_lat2_scanout
    outofrangemiss_lat_scanin <= stg_hw5_lat_scanout
    final_ecc_err_lat_scanin <= outofrangemiss_lat_scanout
    err_type_lat_scanin <= final_ecc_err_lat_scanout
    err_index_lat_scanin <= err_type_lat_scanout
    tsbmiss_lat_scanin <= err_index_lat_scanout
    spares_scanin <= tsbmiss_lat_scanout
    scan_out <= spares_scanout
    pid0_lat_wmr_scanin <= wmr_scan_in
    pid1_lat_wmr_scanin <= pid0_lat_wmr_scanout
    pid2_lat_wmr_scanin <= pid1_lat_wmr_scanout
    pid3_lat_wmr_scanin <= pid2_lat_wmr_scanout
    pid4_lat_wmr_scanin <= pid3_lat_wmr_scanout
    pid5_lat_wmr_scanin <= pid4_lat_wmr_scanout
    pid6_lat_wmr_scanin <= pid5_lat_wmr_scanout
    pid7_lat_wmr_scanin <= pid6_lat_wmr_scanout
    wmr_scan_out <= pid7_lat_wmr_scanout
    clkgen_l1en <= lit(1, width: 1)
    pmen_reg_din <= cat(lsu_mmu_pmen, spc_core_running_status)
    htc_core_running <= pmen_reg_dout[7..0]
    htc_mmu_pmen <= pmen_reg_dout[8]
    tlb_miss_lat_din <= cat(htc_tlb_miss_m, htd_dmiss)
    htd_dmiss_lat <= tlb_miss_lat_dout[7..0]
    htc_tlb_miss_m0 <= tlb_miss_lat_dout[15..8]
    tlb_cerer_lat_din <= cat(tlu_cerer_hwtwl2, tlu_cerer_hwtwmu)
    hwtwmu_en <= tlb_cerer_lat_dout[0]
    hwtwl2_en <= tlb_cerer_lat_dout[1]
    pid0 <= pid0_lat_dout
    pid1 <= pid1_lat_dout
    pid2 <= pid2_lat_dout
    pid3 <= pid3_lat_dout
    pid4 <= pid4_lat_dout
    pid5 <= pid5_lat_dout
    pid6 <= pid6_lat_dout
    pid7 <= pid7_lat_dout
    ptr0_reg_din <= cat(tsm_ptr0_in[3..1], tsm_ptr0_in_0_)
    tsm_ptr0_0_ <= ptr0_reg_dout[0]
    ptr1_reg_din <= cat(tsm_ptr1_in[3..1], tsm_ptr1_in_4_)
    tsm_ptr1_4_ <= ptr1_reg_dout[0]
    conf_idx_reg_din <= cat(next_cindex_bit0, next_cindex_bit1)
    htc_cindex_bit1 <= conf_idx_reg_dout[7..0]
    htc_cindex_bit0 <= conf_idx_reg_dout[15..8]
    rr_idx_reg_din <= cat(next_rrindex_bit0, next_rrindex_bit1)
    htc_rrindex_bit1 <= rr_idx_reg_dout[7..0]
    htc_rrindex_bit0 <= rr_idx_reg_dout[15..8]
    m1_stg_lat_din <= cat(zero_ctx, conf_index, cat(lit(0, width: 1), conf_addr_in_1_1, conf_addr_in_0_0))
    conf_addr_m1 <= m1_stg_lat_dout[2..0]
    conf_index_m1 <= m1_stg_lat_dout[4..3]
    zero_ctx_m1 <= m1_stg_lat_dout[5]
    thr_prevalid_m1 <= conf_prevalid_lat_dout
    tsbptr_lat_din <= cat(asi_tsb_ptr_number[0], tsbrd_z_m0, tsbrd_nz_m0, htc_tsbrd_valid_m0)
    htc_tsbrd_valid_m1 <= tsbptr_lat_dout[7..0]
    tsbrd_nz_m1 <= tsbptr_lat_dout[8]
    tsbrd_z_m1 <= tsbptr_lat_dout[9]
    tsbrd_tsbptr_m1 <= tsbptr_lat_dout[10]
    predrow0_lat_din <= cat(htd_pred0_idx_m0, htd_pred0_m0)
    htd_pred0_m1 <= predrow0_lat_dout[15..0]
    htd_pred0_idx_m1 <= predrow0_lat_dout[21..16]
    predrow1_lat_din <= cat(htd_pred1_idx_m0, htd_pred1_m0)
    htd_pred1_m1 <= predrow1_lat_dout[15..0]
    htd_pred1_idx_m1 <= predrow1_lat_dout[21..16]
    htc_tlb_miss_m1 <= tlbmiss_lat_dout
    tlbvalidmiss_lat_din <= cat(thr_valid_miss_hi_m0, thr_valid_miss_lo_m0)
    thr_valid_miss_lo_m1 <= tlbvalidmiss_lat_dout[0]
    thr_valid_miss_hi_m1 <= tlbvalidmiss_lat_dout[1]
    pred0_lat_din <= cat(pred_idx0_in, pred_bit0_in)
    pred_bit0 <= pred0_lat_dout[1..0]
    pred_idx0 <= pred0_lat_dout[7..2]
    pred1_lat_din <= cat(pred_idx1_in, pred_bit1_in)
    pred_bit1 <= pred1_lat_dout[1..0]
    pred_idx1 <= pred1_lat_dout[7..2]
    pred2_lat_din <= cat(pred_idx2_in, pred_bit2_in)
    pred_bit2 <= pred2_lat_dout[1..0]
    pred_idx2 <= pred2_lat_dout[7..2]
    pred3_lat_din <= cat(pred_idx3_in, pred_bit3_in)
    pred_bit3 <= pred3_lat_dout[1..0]
    pred_idx3 <= pred3_lat_dout[7..2]
    pred4_lat_din <= cat(pred_idx4_in, pred_bit4_in)
    pred_bit4 <= pred4_lat_dout[1..0]
    pred_idx4 <= pred4_lat_dout[7..2]
    pred5_lat_din <= cat(pred_idx5_in, pred_bit5_in)
    pred_bit5 <= pred5_lat_dout[1..0]
    pred_idx5 <= pred5_lat_dout[7..2]
    pred6_lat_din <= cat(pred_idx6_in, pred_bit6_in)
    pred_bit6 <= pred6_lat_dout[1..0]
    pred_idx6 <= pred6_lat_dout[7..2]
    pred7_lat_din <= cat(pred_idx7_in, pred_bit7_in)
    pred_bit7 <= pred7_lat_dout[1..0]
    pred_idx7 <= pred7_lat_dout[7..2]
    m2_stg_lat2_din <= cat(
      hwtw_en_m2_in, cfg_read_tg0_m1, cfg_read_tg1_m1, zero_ctx_m1, conf_index_m2_in, conf_addr_m1,
      thr_valid_m2_in
    )
    htc_thr_valid_m2 <= m2_stg_lat2_dout[7..0]
    conf_addr_m2 <= m2_stg_lat2_dout[10..8]
    htc_conf_index_m2 <= m2_stg_lat2_dout[12..11]
    zero_ctx_m2 <= m2_stg_lat2_dout[13]
    cfg_read_tg1_m2 <= m2_stg_lat2_dout[14]
    cfg_read_tg0_m2 <= m2_stg_lat2_dout[15]
    hwtw_en_m2 <= m2_stg_lat2_dout[16]
    m3_stg_lat1_din <= cat(cfg_read_tg0_m2, cfg_read_tg1_m2, htc_cfg_ecc_err_en_m2, cfg_ecc_err_index_m2)
    cfg_ecc_err_index <= m3_stg_lat1_dout[2..0]
    htc_cfg_ecc_err_en_m3 <= m3_stg_lat1_dout[10..3]
    cfg_read_tg1_m3 <= m3_stg_lat1_dout[11]
    cfg_read_tg0_m3 <= m3_stg_lat1_dout[12]
    gkt_count <= gkt_count_reg_dout
    qv_reg_din <= cat(v0_in, v1_in)
    v1 <= qv_reg_dout[0]
    v0 <= qv_reg_dout[1]
    q1_cpkt <= q1cpkt_reg_dout
    q0_cpkt <= q0cpkt_reg_dout
    cpkt_reg_din <= cat(htc_l15_valid, htc_l15_valid, mmu_l15_cpkt_in_15_13_in, mmu_l15_cpkt_in_9_8_in)
    mmu_l15_valid_int <= cpkt_reg_dout[5]
    mmu_l15_valid <= cpkt_reg_dout[6]
    gkt_hw0_lat0_din <= cat(
      l2_cerr_hw0, l2_err_hw0, l2_ecc_err_type_hw0, load_ret_hw0, ret_tid_hw0, ret_tsbid_hw0,
      l2miss_hw0, l15_mmu_cpkt[8..6]
    )
    mmutid_hw1 <= gkt_hw0_lat0_dout[2..0]
    l2miss_hw1 <= gkt_hw0_lat0_dout[3]
    ret_tsbid_hw1 <= gkt_hw0_lat0_dout[5..4]
    ret_tid_hw1 <= gkt_hw0_lat0_dout[13..6]
    load_ret_hw1 <= gkt_hw0_lat0_dout[14]
    l2_ecc_err_type <= gkt_hw0_lat0_dout[16..15]
    l2_err_hw1 <= gkt_hw0_lat0_dout[17]
    l2_cerr_hw1 <= gkt_hw0_lat0_dout[18]
    final_l2_cerr_lat_din <= cat(i_l2_cerr, d_l2_cerr)
    mmu_d_l2cerr <= final_l2_cerr_lat_dout[7..0]
    mmu_i_l2cerr <= final_l2_cerr_lat_dout[15..8]
    htc_tsb_hit_hw2 <= tsb_hit_lat_dout
    htc_ep_miss_hw2 <= ep_miss_lat_dout
    tsb_done_nocfg_hw2 <= tsb_done_lat_dout
    cfg_ecc_err_m4 <= cfg_ecc_lat_dout
    ret_tsbid_hw2 <= tsbid_lat_dout
    tsb0_lat_din <= cat(htd_ranotpa_in, htd_zeroctx_in, htd_usectx0_in, htd_usectx1_in)
    htd_usectx1 <= tsb0_lat_dout[7..0]
    htd_usectx0 <= tsb0_lat_dout[15..8]
    htd_zeroctx <= tsb0_lat_dout[23..16]
    htd_ranotpa <= tsb0_lat_dout[31..24]
    rr_addr_hw2_lat_din <= cat(lit(1, width: 1), rr_index)
    rr_addr_hw3 <= rr_addr_hw2_lat_dout
    rr_index_hw3 <= rr_index_hw2_lat_dout
    htc_thr_prevalid_hw3 <= rr_prevalid_lat_dout
    stg_hw3_lat_din <= cat(rr_read_tg0_hw3, rr_read_tg1_hw3, rr_addr_hw3)
    rr_addr_hw4 <= stg_hw3_lat_dout[2..0]
    rr_read_tg1_hw4 <= stg_hw3_lat_dout[3]
    rr_read_tg0_hw4 <= stg_hw3_lat_dout[4]
    htc_thr_valid_hw4 <= thr_valid_hw3_lat_dout
    rr_ranotpax_hw4_lat_din <= cat(htc_ranotpax_hw4, htc_thr_ra_valid_hw4)
    htc_thr_ra_valid_hw5 <= rr_ranotpax_hw4_lat_dout[7..0]
    htc_ranotpax_hw5 <= rr_ranotpax_hw4_lat_dout[15..8]
    disable_ra2pahit_st <= ra2pahit_st_lat_dout
    ra2pahit_hw5 <= ra2pahit_lat_dout
    hw4_stg_lat1_din <= cat(
      rr_read_tg0_hw4, rr_read_tg1_hw4, rr_ecc_err_index_hw4, htc_new_use_ctx0_hw4,
      htc_new_use_ctx1_hw4, htc_sec_ctx_hw4
    )
    mmu_sec_context <= hw4_stg_lat1_dout[0]
    mmu_use_context_1 <= hw4_stg_lat1_dout[1]
    mmu_use_context_0 <= hw4_stg_lat1_dout[2]
    rr_ecc_err_index <= hw4_stg_lat1_dout[5..3]
    rr_read_tg1_hw5 <= hw4_stg_lat1_dout[6]
    rr_read_tg0_hw5 <= hw4_stg_lat1_dout[7]
    hw4_stg_lat2_din <= cat(htc_dtlb_clken_hw4, htc_itlb_clken_hw4)
    htc_itlb_clken <= hw4_stg_lat2_dout[7..0]
    htc_dtlb_clken <= hw4_stg_lat2_dout[15..8]
    mmu_reload_done <= stg_hw5_lat_dout
    outofrangemiss_lat_din <= cat(i_tte_outofrange, d_tte_outofrange)
    mmu_d_tte_outofrange <= outofrangemiss_lat_dout[7..0]
    mmu_i_tte_outofrange <= outofrangemiss_lat_dout[15..8]
    final_ecc_err_lat_din <= cat(i_ecc_err, d_ecc_err)
    mmu_d_eccerr <= final_ecc_err_lat_dout[7..0]
    mmu_i_eccerr <= final_ecc_err_lat_dout[15..8]
    err_type_lat_din <= cat(
      trs0_err_type, trs1_err_type, trs2_err_type, trs3_err_type, trs4_err_type, trs5_err_type,
      trs6_err_type, trs7_err_type
    )
    htc_thr7_err_type <= err_type_lat_dout[2..0]
    htc_thr6_err_type <= err_type_lat_dout[5..3]
    htc_thr5_err_type <= err_type_lat_dout[8..6]
    htc_thr4_err_type <= err_type_lat_dout[11..9]
    htc_thr3_err_type <= err_type_lat_dout[14..12]
    htc_thr2_err_type <= err_type_lat_dout[17..15]
    htc_thr1_err_type <= err_type_lat_dout[20..18]
    htc_thr0_err_type <= err_type_lat_dout[23..21]
    err_index_lat_din <= cat(
      trs0_err_index, trs1_err_index, trs2_err_index, trs3_err_index, trs4_err_index, trs5_err_index,
      trs6_err_index, trs7_err_index
    )
    htc_thr7_err_index <= err_index_lat_dout[2..0]
    htc_thr6_err_index <= err_index_lat_dout[5..3]
    htc_thr5_err_index <= err_index_lat_dout[8..6]
    htc_thr4_err_index <= err_index_lat_dout[11..9]
    htc_thr3_err_index <= err_index_lat_dout[14..12]
    htc_thr2_err_index <= err_index_lat_dout[17..15]
    htc_thr1_err_index <= err_index_lat_dout[20..18]
    htc_thr0_err_index <= err_index_lat_dout[23..21]
    tsbmiss_lat_din <= cat(i_unauth_access, i_tsb_miss, d_tsb_miss)
    mmu_d_tsb_miss <= tsbmiss_lat_dout[7..0]
    mmu_i_tsb_miss <= tsbmiss_lat_dout[15..8]
    mmu_i_unauth_access <= tsbmiss_lat_dout[23..16]
    _tsm_sel_0_0_52 = (((((ptr0_reg_dout[1] & (~tsm_rqv[1])) & (~tsm_rqv[2])) & (~tsm_rqv[3])) & tsm_rqv[0]) | (((ptr0_reg_dout[2] & (~tsm_rqv[2])) & (~tsm_rqv[3])) & tsm_rqv[0]))
    tsm_sel_0_0 <= ((_tsm_sel_0_0_52 | ((ptr0_reg_dout[3] & (~tsm_rqv[3])) & tsm_rqv[0])) | (tsm_ptr0_0_0 & tsm_rqv[0]))
    _tsm_sel_1_1_53 = (((((ptr0_reg_dout[2] & (~tsm_rqv[2])) & (~tsm_rqv[3])) & (~tsm_rqv[0])) & tsm_rqv[1]) | (((ptr0_reg_dout[3] & (~tsm_rqv[3])) & (~tsm_rqv[0])) & tsm_rqv[1]))
    tsm_sel_1_1 <= ((_tsm_sel_1_1_53 | ((tsm_ptr0_0_0 & (~tsm_rqv[0])) & tsm_rqv[1])) | (ptr0_reg_dout[1] & tsm_rqv[1]))
    _tsm_sel_2_2_54 = (((((ptr0_reg_dout[3] & (~tsm_rqv[3])) & (~tsm_rqv[0])) & (~tsm_rqv[1])) & tsm_rqv[2]) | (((tsm_ptr0_0_0 & (~tsm_rqv[0])) & (~tsm_rqv[1])) & tsm_rqv[2]))
    tsm_sel_2_2 <= ((_tsm_sel_2_2_54 | ((ptr0_reg_dout[1] & (~tsm_rqv[1])) & tsm_rqv[2])) | (ptr0_reg_dout[2] & tsm_rqv[2]))
    _tsm_sel_3_3_55 = (((((tsm_ptr0_0_0 & (~tsm_rqv[0])) & (~tsm_rqv[1])) & (~tsm_rqv[2])) & tsm_rqv[3]) | (((ptr0_reg_dout[1] & (~tsm_rqv[1])) & (~tsm_rqv[2])) & tsm_rqv[3]))
    tsm_sel_3_3 <= ((_tsm_sel_3_3_55 | ((ptr0_reg_dout[2] & (~tsm_rqv[2])) & tsm_rqv[3])) | (ptr0_reg_dout[3] & tsm_rqv[3]))
    _tsm_sel_4_4_56 = (((((ptr1_reg_dout[1] & (~tsm_rqv[5])) & (~tsm_rqv[6])) & (~tsm_rqv[7])) & tsm_rqv[4]) | (((ptr1_reg_dout[2] & (~tsm_rqv[6])) & (~tsm_rqv[7])) & tsm_rqv[4]))
    tsm_sel_4_4 <= ((_tsm_sel_4_4_56 | ((ptr1_reg_dout[3] & (~tsm_rqv[7])) & tsm_rqv[4])) | (tsm_ptr1_0_0 & tsm_rqv[4]))
    _tsm_sel_5_5_57 = (((((ptr1_reg_dout[2] & (~tsm_rqv[6])) & (~tsm_rqv[7])) & (~tsm_rqv[4])) & tsm_rqv[5]) | (((ptr1_reg_dout[3] & (~tsm_rqv[7])) & (~tsm_rqv[4])) & tsm_rqv[5]))
    tsm_sel_5_5 <= ((_tsm_sel_5_5_57 | ((tsm_ptr1_0_0 & (~tsm_rqv[4])) & tsm_rqv[5])) | (ptr1_reg_dout[1] & tsm_rqv[5]))
    _tsm_sel_6_6_58 = (((((ptr1_reg_dout[3] & (~tsm_rqv[7])) & (~tsm_rqv[4])) & (~tsm_rqv[5])) & tsm_rqv[6]) | (((tsm_ptr1_0_0 & (~tsm_rqv[4])) & (~tsm_rqv[5])) & tsm_rqv[6]))
    tsm_sel_6_6 <= ((_tsm_sel_6_6_58 | ((ptr1_reg_dout[1] & (~tsm_rqv[5])) & tsm_rqv[6])) | (ptr1_reg_dout[2] & tsm_rqv[6]))
    _tsm_sel_7_7_59 = (((((tsm_ptr1_0_0 & (~tsm_rqv[4])) & (~tsm_rqv[5])) & (~tsm_rqv[6])) & tsm_rqv[7]) | (((ptr1_reg_dout[1] & (~tsm_rqv[5])) & (~tsm_rqv[6])) & tsm_rqv[7]))
    tsm_sel_7_7 <= ((_tsm_sel_7_7_59 | ((ptr1_reg_dout[2] & (~tsm_rqv[6])) & tsm_rqv[7])) | (ptr1_reg_dout[3] & tsm_rqv[7]))
    tsm_sel <= cat(
      tsm_sel_7_7, tsm_sel_6_6, tsm_sel_5_5, tsm_sel_4_4, tsm_sel_3_3, tsm_sel_2_2, tsm_sel_1_1,
      tsm_sel_0_0
    )
    trs_thrsel_hw2_0_0 <= trs_rqv[0]
    trs_thrsel_hw2_1_1 <= (trs_rqv[1] & (~trs_rqv[0]))
    trs_thrsel_hw2_2_2 <= ((trs_rqv[2] & (~trs_rqv[1])) & (~trs_rqv[0]))
    trs_thrsel_hw2_3_3 <= (((trs_rqv[3] & (~trs_rqv[2])) & (~trs_rqv[1])) & (~trs_rqv[0]))
    trs_thrsel_hw2_4_4 <= ((((trs_rqv[4] & (~trs_rqv[3])) & (~trs_rqv[2])) & (~trs_rqv[1])) & (~trs_rqv[0]))
    trs_thrsel_hw2_5_5 <= (((((trs_rqv[5] & (~trs_rqv[4])) & (~trs_rqv[3])) & (~trs_rqv[2])) & (~trs_rqv[1])) & (~trs_rqv[0]))
    _trs_thrsel_hw2_6_6_60 = (((((trs_rqv[6] & (~trs_rqv[5])) & (~trs_rqv[4])) & (~trs_rqv[3])) & (~trs_rqv[2])) & (~trs_rqv[1]))
    trs_thrsel_hw2_6_6 <= (_trs_thrsel_hw2_6_6_60 & (~trs_rqv[0]))
    _trs_thrsel_hw2_7_7_61 = (((((trs_rqv[7] & (~trs_rqv[6])) & (~trs_rqv[5])) & (~trs_rqv[4])) & (~trs_rqv[3])) & (~trs_rqv[2]))
    trs_thrsel_hw2_7_7 <= ((_trs_thrsel_hw2_7_7_61 & (~trs_rqv[1])) & (~trs_rqv[0]))
    trs_thrsel_hw2 <= cat(
      trs_thrsel_hw2_7_7, trs_thrsel_hw2_6_6, trs_thrsel_hw2_5_5, trs_thrsel_hw2_4_4,
      trs_thrsel_hw2_3_3, trs_thrsel_hw2_2_2, trs_thrsel_hw2_1_1, trs_thrsel_hw2_0_0
    )
    tsm_ptr0_0_0 <= (~tsm_ptr0_0_)
    tsm_ptr0_3_1 <= ptr0_reg_dout[3..1]
    tsm_ptr0 <= cat(tsm_ptr0_3_1, tsm_ptr0_0_0)
    tsm_ptr1_0_0 <= (~tsm_ptr1_4_)
    tsm_ptr1_3_1 <= ptr1_reg_dout[3..1]
    tsm_ptr1 <= cat(tsm_ptr1_3_1, tsm_ptr1_0_0)
    conf_rd_thr_id_0_0 <= (((tsm_thrsel_m0[1] | tsm_thrsel_m0[3]) | tsm_thrsel_m0[5]) | tsm_thrsel_m0[7])
    conf_rd_thr_id_1_1 <= (((tsm_thrsel_m0[2] | tsm_thrsel_m0[3]) | tsm_thrsel_m0[6]) | tsm_thrsel_m0[7])
    conf_rd_thr_id_2_2 <= (((tsm_thrsel_m0[4] | tsm_thrsel_m0[5]) | tsm_thrsel_m0[6]) | tsm_thrsel_m0[7])
    conf_rd_thr_id <= cat(conf_rd_thr_id_2_2, conf_rd_thr_id_1_1, conf_rd_thr_id_0_0)
    conf_addr_in_0_0 <= conf_index[1]
    conf_addr_in_1_1 <= (~zero_ctx)
    conf_addr_in_4_3 <= cat(conf_rd_thr_id_1_1, conf_rd_thr_id_0_0)
    conf_addr_in <= cat(conf_addr_in_4_3, lit(0, width: 1), conf_addr_in_1_1, conf_addr_in_0_0)
    htc_tsbrd_valid_m0_0_0 <= ((((~asi_tsb_ptr_req[2]) & (~asi_tsb_ptr_req[1])) & (~asi_tsb_ptr_req[0])) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0_1_1 <= ((((~asi_tsb_ptr_req[2]) & (~asi_tsb_ptr_req[1])) & asi_tsb_ptr_req[0]) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0_2_2 <= ((((~asi_tsb_ptr_req[2]) & asi_tsb_ptr_req[1]) & (~asi_tsb_ptr_req[0])) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0_3_3 <= ((((~asi_tsb_ptr_req[2]) & asi_tsb_ptr_req[1]) & asi_tsb_ptr_req[0]) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0_4_4 <= (((asi_tsb_ptr_req[2] & (~asi_tsb_ptr_req[1])) & (~asi_tsb_ptr_req[0])) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0_5_5 <= (((asi_tsb_ptr_req[2] & (~asi_tsb_ptr_req[1])) & asi_tsb_ptr_req[0]) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0_6_6 <= (((asi_tsb_ptr_req[2] & asi_tsb_ptr_req[1]) & (~asi_tsb_ptr_req[0])) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0_7_7 <= (((asi_tsb_ptr_req[2] & asi_tsb_ptr_req[1]) & asi_tsb_ptr_req[0]) & tsbrd_valid_m0)
    htc_tsbrd_valid_m0 <= cat(
      htc_tsbrd_valid_m0_7_7, htc_tsbrd_valid_m0_6_6, htc_tsbrd_valid_m0_5_5, htc_tsbrd_valid_m0_4_4,
      htc_tsbrd_valid_m0_3_3, htc_tsbrd_valid_m0_2_2, htc_tsbrd_valid_m0_1_1, htc_tsbrd_valid_m0_0_0
    )
    htc_mra_sel_0_0 <= ((cfg_read_tg0_m1 | rr_read_tg0_hw3) | tsbrd_tg0_m1)
    htc_mra_sel_1_1 <= ((cfg_read_tg1_m1 | rr_read_tg1_hw3) | tsbrd_tg1_m1)
    htc_mra_sel <= cat(htc_mra_sel_1_1, htc_mra_sel_0_0)
    htc_vld_tsbptr_m2_0_0 <= ((htc_thr_valid_m2[0] & (~htc_tsb_done_hw2[0])) & hwtw_en_m2)
    htc_vld_tsbptr_m2_1_1 <= ((htc_thr_valid_m2[1] & (~htc_tsb_done_hw2[1])) & hwtw_en_m2)
    htc_vld_tsbptr_m2_2_2 <= ((htc_thr_valid_m2[2] & (~htc_tsb_done_hw2[2])) & hwtw_en_m2)
    htc_vld_tsbptr_m2_3_3 <= ((htc_thr_valid_m2[3] & (~htc_tsb_done_hw2[3])) & hwtw_en_m2)
    htc_vld_tsbptr_m2_4_4 <= ((htc_thr_valid_m2[4] & (~htc_tsb_done_hw2[4])) & hwtw_en_m2)
    htc_vld_tsbptr_m2_5_5 <= ((htc_thr_valid_m2[5] & (~htc_tsb_done_hw2[5])) & hwtw_en_m2)
    htc_vld_tsbptr_m2_6_6 <= ((htc_thr_valid_m2[6] & (~htc_tsb_done_hw2[6])) & hwtw_en_m2)
    htc_vld_tsbptr_m2_7_7 <= ((htc_thr_valid_m2[7] & (~htc_tsb_done_hw2[7])) & hwtw_en_m2)
    htc_vld_tsbptr_m2 <= cat(
      htc_vld_tsbptr_m2_7_7, htc_vld_tsbptr_m2_6_6, htc_vld_tsbptr_m2_5_5, htc_vld_tsbptr_m2_4_4,
      htc_vld_tsbptr_m2_3_3, htc_vld_tsbptr_m2_2_2, htc_vld_tsbptr_m2_1_1, htc_vld_tsbptr_m2_0_0
    )
    vld_tsbptr_thr_id_m2_0_0 <= (((htc_vld_tsbptr_m2_1_1 | htc_vld_tsbptr_m2_3_3) | htc_vld_tsbptr_m2_5_5) | htc_vld_tsbptr_m2_7_7)
    vld_tsbptr_thr_id_m2_1_1 <= (((htc_vld_tsbptr_m2_2_2 | htc_vld_tsbptr_m2_3_3) | htc_vld_tsbptr_m2_6_6) | htc_vld_tsbptr_m2_7_7)
    vld_tsbptr_thr_id_m2_2_2 <= (((htc_vld_tsbptr_m2_4_4 | htc_vld_tsbptr_m2_5_5) | htc_vld_tsbptr_m2_6_6) | htc_vld_tsbptr_m2_7_7)
    vld_tsbptr_thr_id_m2 <= cat(vld_tsbptr_thr_id_m2_2_2, vld_tsbptr_thr_id_m2_1_1, vld_tsbptr_thr_id_m2_0_0)
    htd_ranotpa_in_0_0 <= ((trs_null_st[0] & htd_ranotpa_hw1) | ((~trs_null_st[0]) & htd_ranotpa[0]))
    htd_ranotpa_in_1_1 <= ((trs_null_st[1] & htd_ranotpa_hw1) | ((~trs_null_st[1]) & htd_ranotpa[1]))
    htd_ranotpa_in_2_2 <= ((trs_null_st[2] & htd_ranotpa_hw1) | ((~trs_null_st[2]) & htd_ranotpa[2]))
    htd_ranotpa_in_3_3 <= ((trs_null_st[3] & htd_ranotpa_hw1) | ((~trs_null_st[3]) & htd_ranotpa[3]))
    htd_ranotpa_in_4_4 <= ((trs_null_st[4] & htd_ranotpa_hw1) | ((~trs_null_st[4]) & htd_ranotpa[4]))
    htd_ranotpa_in_5_5 <= ((trs_null_st[5] & htd_ranotpa_hw1) | ((~trs_null_st[5]) & htd_ranotpa[5]))
    htd_ranotpa_in_6_6 <= ((trs_null_st[6] & htd_ranotpa_hw1) | ((~trs_null_st[6]) & htd_ranotpa[6]))
    htd_ranotpa_in_7_7 <= ((trs_null_st[7] & htd_ranotpa_hw1) | ((~trs_null_st[7]) & htd_ranotpa[7]))
    htd_ranotpa_in <= cat(
      htd_ranotpa_in_7_7, htd_ranotpa_in_6_6, htd_ranotpa_in_5_5, htd_ranotpa_in_4_4,
      htd_ranotpa_in_3_3, htd_ranotpa_in_2_2, htd_ranotpa_in_1_1, htd_ranotpa_in_0_0
    )
    htd_zeroctx_in_0_0 <= ((trs_null_st[0] & htd_zeroctx_hw1) | ((~trs_null_st[0]) & htd_zeroctx[0]))
    htd_zeroctx_in_1_1 <= ((trs_null_st[1] & htd_zeroctx_hw1) | ((~trs_null_st[1]) & htd_zeroctx[1]))
    htd_zeroctx_in_2_2 <= ((trs_null_st[2] & htd_zeroctx_hw1) | ((~trs_null_st[2]) & htd_zeroctx[2]))
    htd_zeroctx_in_3_3 <= ((trs_null_st[3] & htd_zeroctx_hw1) | ((~trs_null_st[3]) & htd_zeroctx[3]))
    htd_zeroctx_in_4_4 <= ((trs_null_st[4] & htd_zeroctx_hw1) | ((~trs_null_st[4]) & htd_zeroctx[4]))
    htd_zeroctx_in_5_5 <= ((trs_null_st[5] & htd_zeroctx_hw1) | ((~trs_null_st[5]) & htd_zeroctx[5]))
    htd_zeroctx_in_6_6 <= ((trs_null_st[6] & htd_zeroctx_hw1) | ((~trs_null_st[6]) & htd_zeroctx[6]))
    htd_zeroctx_in_7_7 <= ((trs_null_st[7] & htd_zeroctx_hw1) | ((~trs_null_st[7]) & htd_zeroctx[7]))
    htd_zeroctx_in <= cat(
      htd_zeroctx_in_7_7, htd_zeroctx_in_6_6, htd_zeroctx_in_5_5, htd_zeroctx_in_4_4,
      htd_zeroctx_in_3_3, htd_zeroctx_in_2_2, htd_zeroctx_in_1_1, htd_zeroctx_in_0_0
    )
    htd_usectx0_in_0_0 <= ((trs_null_st[0] & htd_usectx0_hw1) | ((~trs_null_st[0]) & htd_usectx0[0]))
    htd_usectx0_in_1_1 <= ((trs_null_st[1] & htd_usectx0_hw1) | ((~trs_null_st[1]) & htd_usectx0[1]))
    htd_usectx0_in_2_2 <= ((trs_null_st[2] & htd_usectx0_hw1) | ((~trs_null_st[2]) & htd_usectx0[2]))
    htd_usectx0_in_3_3 <= ((trs_null_st[3] & htd_usectx0_hw1) | ((~trs_null_st[3]) & htd_usectx0[3]))
    htd_usectx0_in_4_4 <= ((trs_null_st[4] & htd_usectx0_hw1) | ((~trs_null_st[4]) & htd_usectx0[4]))
    htd_usectx0_in_5_5 <= ((trs_null_st[5] & htd_usectx0_hw1) | ((~trs_null_st[5]) & htd_usectx0[5]))
    htd_usectx0_in_6_6 <= ((trs_null_st[6] & htd_usectx0_hw1) | ((~trs_null_st[6]) & htd_usectx0[6]))
    htd_usectx0_in_7_7 <= ((trs_null_st[7] & htd_usectx0_hw1) | ((~trs_null_st[7]) & htd_usectx0[7]))
    htd_usectx0_in <= cat(
      htd_usectx0_in_7_7, htd_usectx0_in_6_6, htd_usectx0_in_5_5, htd_usectx0_in_4_4,
      htd_usectx0_in_3_3, htd_usectx0_in_2_2, htd_usectx0_in_1_1, htd_usectx0_in_0_0
    )
    htd_usectx1_in_0_0 <= ((trs_null_st[0] & htd_usectx1_hw1) | ((~trs_null_st[0]) & htd_usectx1[0]))
    htd_usectx1_in_1_1 <= ((trs_null_st[1] & htd_usectx1_hw1) | ((~trs_null_st[1]) & htd_usectx1[1]))
    htd_usectx1_in_2_2 <= ((trs_null_st[2] & htd_usectx1_hw1) | ((~trs_null_st[2]) & htd_usectx1[2]))
    htd_usectx1_in_3_3 <= ((trs_null_st[3] & htd_usectx1_hw1) | ((~trs_null_st[3]) & htd_usectx1[3]))
    htd_usectx1_in_4_4 <= ((trs_null_st[4] & htd_usectx1_hw1) | ((~trs_null_st[4]) & htd_usectx1[4]))
    htd_usectx1_in_5_5 <= ((trs_null_st[5] & htd_usectx1_hw1) | ((~trs_null_st[5]) & htd_usectx1[5]))
    htd_usectx1_in_6_6 <= ((trs_null_st[6] & htd_usectx1_hw1) | ((~trs_null_st[6]) & htd_usectx1[6]))
    htd_usectx1_in_7_7 <= ((trs_null_st[7] & htd_usectx1_hw1) | ((~trs_null_st[7]) & htd_usectx1[7]))
    htd_usectx1_in <= cat(
      htd_usectx1_in_7_7, htd_usectx1_in_6_6, htd_usectx1_in_5_5, htd_usectx1_in_4_4,
      htd_usectx1_in_3_3, htd_usectx1_in_2_2, htd_usectx1_in_1_1, htd_usectx1_in_0_0
    )
    rr_rd_thr_id_0_0 <= (((trs_thrsel_hw2_1_1 | trs_thrsel_hw2_3_3) | trs_thrsel_hw2_5_5) | trs_thrsel_hw2_7_7)
    rr_rd_thr_id_1_1 <= (((trs_thrsel_hw2_2_2 | trs_thrsel_hw2_3_3) | trs_thrsel_hw2_6_6) | trs_thrsel_hw2_7_7)
    rr_rd_thr_id_2_2 <= (((trs_thrsel_hw2_4_4 | trs_thrsel_hw2_5_5) | trs_thrsel_hw2_6_6) | trs_thrsel_hw2_7_7)
    rr_rd_thr_id <= cat(rr_rd_thr_id_2_2, rr_rd_thr_id_1_1, rr_rd_thr_id_0_0)
    htc_upd_grp_0_0 <= (((~upd_pred_idx[2]) & (~upd_pred_idx[1])) & (~upd_pred_idx[0]))
    htc_upd_grp_1_1 <= (((~upd_pred_idx[2]) & (~upd_pred_idx[1])) & upd_pred_idx[0])
    htc_upd_grp_2_2 <= (((~upd_pred_idx[2]) & upd_pred_idx[1]) & (~upd_pred_idx[0]))
    htc_upd_grp_3_3 <= (((~upd_pred_idx[2]) & upd_pred_idx[1]) & upd_pred_idx[0])
    htc_upd_grp_4_4 <= ((upd_pred_idx[2] & (~upd_pred_idx[1])) & (~upd_pred_idx[0]))
    htc_upd_grp_5_5 <= ((upd_pred_idx[2] & (~upd_pred_idx[1])) & upd_pred_idx[0])
    htc_upd_grp_6_6 <= ((upd_pred_idx[2] & upd_pred_idx[1]) & (~upd_pred_idx[0]))
    htc_upd_grp_7_7 <= ((upd_pred_idx[2] & upd_pred_idx[1]) & upd_pred_idx[0])
    htc_upd_grp <= cat(
      htc_upd_grp_7_7, htc_upd_grp_6_6, htc_upd_grp_5_5, htc_upd_grp_4_4, htc_upd_grp_3_3,
      htc_upd_grp_2_2, htc_upd_grp_1_1, htc_upd_grp_0_0
    )
    mmu_l15_cpkt_2_0 <= cpkt_reg_dout[4..2]
    mmu_l15_cpkt_4_3 <= cpkt_reg_dout[1..0]
    mmu_l15_cpkt <= cat(mmu_l15_cpkt_4_3, mmu_l15_cpkt_2_0)
  end
end
